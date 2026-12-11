# Oak Stool yerleştirme prototipi

Bu sayfa, Oak Stool’un ilk izole 26.3 prototipini kaydeder. Oak Stool ve Carpenter Bench’in sonraki test sürümü doğrudan FurniCraft datapack’inde etkin. Oak Stool için Carpenter Bench’e oak plank koy, slot 3’teki sonucu al. Bench’in kendisi mevcut shaped tariften çıkar ve kırıldığında aynı bench item’ı geri gelir. [Carpenter Bench tarifi](../../../data/minecraft/recipe/bench_craft.json)

Datapack’e alınan sürüm ayrı bir 26.3 sunucuda da doğrulandı. Bench tarifi ve drop’u aynı bileşenleri üretti. Açık menüyle kırma testinde bir Bench ve kullanılmamış oak plank düştü. Yere önceden bırakılmış Oak Stool korunurken menüdeki Oak Stool kopyası temizlendi. [Entegrasyon test logu](../../../../.migration-26.3/oak-stool-pilot/integrated-2/logs/latest.log)

## Kurulum

İlk izole prototipi yeniden üretmek için head tabanlı kaynak kopyasını kullan. Komutları workspace kökünden çalıştır. Her test dünyasında tek bir FurniCraft kopyası bulunmalı.

```powershell
$oldPack = '.migration-26.3/oak-stool-pilot/baseline-4/baseline_world/datapacks/FurniCraft'
python FurniCraft/docs/prototypes/oak-stool/prepare.py .migration-26.3/oak-stool-pilot/manual-baseline/world/datapacks/FurniCraft --source $oldPack --baseline
python FurniCraft/docs/prototypes/oak-stool/prepare.py .migration-26.3/oak-stool-pilot/manual-pilot/world/datapacks/FurniCraft --source $oldPack
```

Kaynak mobilya loot ve modifier çiftlerinin SHA-256 manifestini yeni bir dosyaya almak için hazırlama komutuna `--manifest <yol>` eklenebilir.

## Model ve kullanım

- Item, vanilla `minecraft:player_head` modelini ve mevcut Oak Stool profilini taşıyan `minecraft:item_frame`. Frame, item’ın `custom_data` değerini ve `fc.oak_pending` tag’ını alır.
- `item_used_on_block` ödül fonksiyonu oyuncu bağlamında çalışır. Dar pilot varsayımı, bu eşzamanlı çağrı sırasında oyuncuya yedi blok içinde erişilebilir, yeni ve tek işaretli frame olmasıdır. Frame’in blok hücresi eski mobilya tabanına çevrilir. Oak Stool simetrik olduğu için model oyuncu yaw’ına bağlı değildir.
- Üst ve yan yüz işlemleri yer kontrolünden geçer. Alt yüz veya dolu hücre reddedildiğinde survival iadesi aynı loot tablosundan yapılır. Creative stack’i vanilla korur. İşlenen boş frame `kill` ile temizlenir.
- Aynı anda birden fazla aday varsa fonksiyon işlem yapmaz. Sonraki tick, bekleyen frame’leri `fc.oak_unresolved` ile işaretler. Chunk yüklenmesi veya yarım kalmış işlem sonrası tek başına kalan bir adayın yerleştirene kesin bağlanabildiği henüz gösterilmedi. Bu nedenle kapsam tek mobilyalı test kopyasıyla sınırlı. Unresolved frame’ler otomatik iade veya temizlik için kullanılmaz.

## 26.3 sunucu testleri

Baseline ve pilot, ayrı yeni dünyalarda 26.3 dedicated server üzerinde çalıştırıldı. Test sürücüsü iki OP olmayan gömülü `ServerPlayer` kullanarak vanilla `useItemOn` yolunu, mevcut kırma fonksiyonunu ve gerçek Carpenter Bench tick’ini çalıştırdı. Sunucu logları ve test girdileri yerel çalışma alanında duruyor.

| Deneme | Gözlem |
| --- | --- |
| Baseline | `player_head` girişi eski hücre merkezine bir interaction, altı model parçası ve bir oturma display’i kurdu. Survival kırma tek kanonik item düşürdü. |
| Bileşen aktarımı | Pilot loot’u frame ID’sini, vanilla head modelini, eski profil ve adı taşıdı. OP olmayan oyuncunun yerleştirdiği frame’de `custom_data`, geçici tag, hücre ve yüz okundu. Komutla kaldırma item düşürmedi. |
| Yerleştirme | Son survival item’ı tüketildi. Aynı tick’te survival ve creative/offhand bitişik yerleşimler ayrı işlendi. Dört yatay yüz negatif X’te doğru pivotu verdi. |
| Reddedilen kullanım | Dolu mobilya hücresi ve alt yüz survival’da bir kez iade verdi. Creative’de adet korundu. Yakın vanilla frame’in üzerine denemede vanilla tüketim veya iade oluşmadı, frame yerinde kaldı. |
| Bench ve kırma | Loot, bench slot 3 ve tek survival kırma drop’u aynı item ID ve component setini üretti. Slot 9 ve slot 10 girdilerinde bir plank tüketildi. |
| Eşleşmeyen frame | Olay dışından doğrudan yerleştirilen bir frame sonraki tick’te unresolved olarak işaretlendi. Bu deneme yeniden başlatma, chunk yükleme sırası veya aynı tick’teki eski tek aday için sahiplik garantisi vermez. |

Kaynak manifestinde 178 mobilya yolu var. Baseline ve pilot karşılaştırmasında, 182 loot tablosu ve 182 modifier arasından yalnız `chairs/chair1/oak` çifti değişti. [Manifest](../../../../.migration-26.3/oak-stool-pilot/baseline-manifest.json) · [Baseline logu](../../../../.migration-26.3/oak-stool-pilot/baseline-4/logs/latest.log) · [Pilot logu](../../../../.migration-26.3/oak-stool-pilot/pilot-4/logs/latest.log)

## İstemci kontrolü

Baseline ve pilot dünyalarında aşağıdaki komut aynı loot yolundan bir Oak Stool verir. Hotbar ve envanter ikonunu, elde taşınan modeli ve yere bırakılan item’ı aynı 26.3 istemcide karşılaştır. İsim ve özel doku iki kopyada da aynı görünmeli.

```mcfunction
/loot give @s loot ketket_furnitures:chairs/chair1/oak
/data get entity @s SelectedItem
```

Yol haritasındaki oyun içi matris, destek yüzleri, model yönü, oyuncu eşlemesi ve yeniden yükleme durumlarını kapsar. Toplu dönüşüm kararı, istemci görünümü ve açık oyuncu eşlemesi senaryoları doğrulandıktan sonra verilmeli. [Revizyon yol haritası](../../../../FURNICRAFT_ITEM_SYSTEM_REVISION_ROADMAP.md)
