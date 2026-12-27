-- Sitenin ilk içeriği (bir kez, boş veritabanında çalıştırılır).
insert into public.settings (title, tagline, url, categories) values ('Doctrinology', 'Genç düşünürlerin doktrinlerini yazı, görsel ve etkileşimli motorlarla yayımladığı açık platform.', 'https://enesoguzz.github.io/doktrinoloji/', array['Bilim', 'Teknoloji', 'Şehir', 'Toplum', 'Çevre', 'Enerji', 'Uzay']);

insert into public.authors (id, name, role, color, bio, photo) values
  ('enes-oguz', 'Enes Oğuz', 'Yazar', '#1a2ad1', 'Bilim, teknoloji ve toplumun kesişiminde, bugünün tartışmaları ve geleceğin soruları üzerine yazıyor.', ''),
  ('ela', 'Ela Karaman', 'Gıda mühendisliği öğrencisi', '#e8553a', 'Mutfaktan laboratuvara uzanan sorular soruyor. Gıda güvenliğini herkesin anlayabileceği bir dille anlatmayı amaçlıyor.', ''),
  ('can', 'Can Aydın', 'Matematik ve yazılım', '#2a3bff', 'Algoritmaların arkasındaki sezgiyi görselleştirmeyi seviyor. Sayısal yöntemler üzerine yazıyor.', ''),
  ('defne', 'Defne Yurt', 'Şehir plancısı adayı', '#d99a17', 'Şehirleri yürüyerek okuyor. Yaya ölçeğinde planlama ve kamusal alan üzerine çalışıyor.', ''),
  ('arda', 'Arda Çelik', 'Hukuk ve teknoloji', '#0f8f8a', 'Algoritmik kararların hukuktaki yerini sorguluyor. Dijital haklar üzerine yazıyor.', '');

insert into public.articles (slug, title, dek, cat, author, date, minutes, engine, cover, cover_alt, status, featured, sample, body, created_at) values
  ('dusunen-makine', 'Düşünen makine mi, iyi taklit eden makine mi?', 'Bir yapay zekâ, insan sanılma sınavında gerçek insanları geçti. Bu sonuç makine hakkında ne söylüyor, bizim hakkımızda ne söylüyor?', 'Teknoloji', 'enes-oguz', '2026-12-27', 3, 'Taklit motoru', 'media/dusunen-makine.jpg', 'Aynanın iki yanında duran, biri düz çizgilerden diğeri noktalardan kurulu iki yüz profili', 'published', false, false, 'Beş dakikalık bir yazışma düşünün. Aynı anda iki kişiyle konuşuyorsunuz ve sonunda hangisinin insan olduğunu söylemeniz gerekiyor. 2025''te yayımlanan [kontrollü bir deneyde](https://arxiv.org/abs/2503.23674v1) katılımcılar tam olarak bunu yaptı. İnsan gibi davranması istenen GPT-4.5, konuşmaların yüzde 73''ünde insan sanıldı. Yani karşısındaki gerçek insandan daha sık "insan" seçildi.

Alan Turing''in 1950''de önerdiği sınav, bu ölçüye göre geçilmiş oldu. Ama aynı deneyin az konuşulan bir ayrıntısı var: 1960''lardan kalma, birkaç kalıp cümleyle çalışan ELIZA programı da konuşmaların yüzde 23''ünde insan sanıldı. Hiçbir şey anlamadığını kesin olarak bildiğimiz bir program, neredeyse dört kişiden birini ikna edebiliyorsa, sınavın ölçtüğü şey makinenin aklı olmayabilir. Belki de bizim karşımızda akıl görmeye ne kadar istekli olduğumuzu ölçüyordur.

Filozof John Searle bu kuşkuyu 1980''de [Çin odası](https://plato.stanford.edu/entries/chinese-room) adlı düşünce deneyiyle dile getirmişti. Çince bilmeyen bir adam, kapalı bir odada, elindeki kural kitabına bakarak kendisine uzatılan Çince sorulara kusursuz Çince yanıtlar verir. Dışarıdakiler onun Çince bildiğini sanır. Searle''e göre adam sembolleri doğru sıraya koymaktadır, ama anlamamaktadır. Bugünün dil modellerine yöneltilen itiraz da özünde budur: Bir sonraki kelimeyi tahmin etmek, ne kadar ustaca yapılırsa yapılsın, düşünmek sayılmaz.

Aşağıdaki motor bu itirazın en yalın hâlini gösteriyor. Hiçbir dilbilgisi kuralı bilmiyor, hiçbir kelimenin anlamını tutmuyor. Yalnızca hangi kelimeden sonra hangisinin geldiğini saymış durumda. Hafızasını uzattıkça cümlelerin nasıl düzeldiğine, ama aynı anda nasıl ezbere döndüğüne dikkat edin.

[[motor:taklit]]

Büyük modeller de tahmin yapıyor, fakat aradaki fark yalnızca ölçek farkı mı? Araştırmacılar bunu sınamak için bir modele Othello oyununun hamlelerini, oyunun kurallarını hiç anlatmadan, düz metin gibi okuttular. Model sıradaki geçerli hamleyi tahmin etmeyi öğrendi. Asıl şaşırtıcı bulgu içeride saklıydı: Modelin iç katmanlarında [tahtanın o anki durumunu gösteren bir temsil](https://iclr.cc/virtual/2023/oral/12641) oluşmuştu. Araştırmacılar bu temsili elle değiştirdiğinde modelin hamleleri de değişti. Kimse ona bir tahta olduğunu söylememişti. İyi tahmin edebilmek için tahtayı kendisi kurmuştu.

Bu bulgu, tartışmanın iki ucunu da rahatsız ediyor. "Yalnızca taklit ediyor" diyenler için sorun şu: Yeterince iyi bir taklit, taklit edilen dünyanın bir modelini gerektiriyorsa, taklit ile anlama arasındaki duvar sandığımız kadar kalın değildir. "Artık düşünüyor" diyenler için de sorun şu: Othello tahtasını temsil etmek, oynamayı istemekle, kaybetmekten korkmakla ya da oyundan sıkılmakla aynı şey değildir.

> Bir şeyin içinde dünyanın haritası olması, o şeyin dünyada bir derdi olduğu anlamına gelmez.

Bence sorunun kendisi yanlış kurulmuş. "Düşünüyor mu, taklit mi ediyor?" diye sorduğumuzda, düşünmeyi tek bir anahtar gibi ele alıyoruz: ya açık ya kapalı. Oysa insanda düşünme dediğimiz şey birbirinden ayrılabilir parçalardan oluşur. Örüntü tanımak, bir durumun iç modelini kurmak, o modelle ileriyi hesaplamak, yanıldığını fark etmek, bir şeyi önemsemek ve sonucun bedelini taşımak. Bugünün modelleri bu listenin ilk maddelerinde bizi yakalıyor, hatta geçiyor. Son maddelerde ise elimizde onların bir şey yaşadığına dair hiçbir kanıt yok.

Bu ayrım felsefi bir incelik gibi durabilir, ama gündelik sonuçları var. Bir modele çeviri yaptırırken onun önemseyip önemsemediği fark etmez, sonucu denetlersiniz. Yas tutan birine arkadaşlık ettirirken ise fark eder, çünkü orada aranan şey doğru cümle değil, cümlenin arkasında birinin bulunmasıdır. Aynı makine birinci işte güvenilir bir araç, ikinci işte bir yanılsama olabilir. Demek ki asıl soru makinenin ne olduğu kadar, ona hangi rolü verdiğimizdir.

Turing''in kendisi de "Makineler düşünebilir mi?" sorusunu tartışmaya değmeyecek kadar anlamsız bulmuş, yerine davranışa bakan bir oyun koymuştu. Yetmiş beş yıl sonra o oyunu tamamladık ve gördük ki oyun, sorunun yerini tutmuyor. Bize gereken, makinenin insana ne kadar benzediğini ölçen yeni bir sınav değil. Hangi işte benzerliğin yeterli, hangi işte yetersiz olduğunu söyleyen bir ölçü.

Bu yazının önerdiği ölçü basit: Sonucu dışarıdan denetlenebilen işlerde taklit yeterlidir. Değeri, yapanın sorumluluk alabilmesinden gelen işlerde ise en iyi taklit bile eksiktir. Düşünen makineyi beklerken gözden kaçırmamamız gereken şey, iyi taklidin zaten hayatımıza girmiş ve bizden insan muamelesi görmeye başlamış olmasıdır.
', now() - interval '0 seconds'),
  ('fuzyon-otuz-yil', 'Füzyon neden hep otuz yıl uzakta?', 'Laboratuvarda harcanan lazer enerjisinin dört katı üretildi, ama şebekeye tek bir watt gitmedi. Aradaki uçurum fizikten çok mühendisliğin uçurumu.', 'Enerji', 'enes-oguz', '2026-12-27', 3, 'Kendi füzyon santraliniz', 'media/fuzyon-otuz-yil.jpg', 'Halka biçimli manyetik bir kafesin içinde parlayan plazma', 'published', true, false, '7 Nisan 2025''te Kaliforniya''daki Ulusal Ateşleme Tesisi''nde 192 lazer, karabiber tanesi kadar bir yakıt kapsülüne 2,08 megajul enerji gönderdi. Kapsülden [8,6 megajul](https://annual.llnl.gov/sites/annual/files/2026-02/llnlannual25-3-national-ignition-facility.pdf) çıktı. Verilenin dört katından fazlası. Güneşin çalışma ilkesi, bir an için, bir odanın içinde kazançla çalıştırılmıştı.

Aynı günün daha az anlatılan yarısı şöyle: O lazerleri ateşlemek için şebekeden çekilen elektrik yüzlerce megajuldü. Yani hedefin kazancı dörtken, tesisin kazancı hâlâ birin çok altındaydı. Füzyon haberlerinin neredeyse tamamında bu iki sayı birbirine karışır ve "otuz yıl sonra" şakası da bu karışıklıktan beslenir.

Şakanın hakkını verelim. Füzyonun yakıtı bol, atığı yönetilebilir, iklime etkisi düşük. Bu vaat yarım yüzyılı aşkın süredir aynı. Peki neden ulaşamıyoruz?

Birinci neden fizik değil, ölçü birimi. Bilim insanları Q harfiyle plazmaya verilen enerjiye karşı çıkan enerjiyi anlatır. Q''nun birden büyük olması bilimsel bir zaferdir. Bir santral için gereken ise bambaşkadır: Isıtma sisteminin verimsizliğini, ısının elektriğe çevrilirken kaybını, mıknatısların, pompaların ve soğutmanın iştahını karşıladıktan sonra şebekeye satacak bir şey kalmalıdır. Aşağıdaki motorda kendi santralinizi kurun. Q değerinin birden büyük olmasının neden yetmediğini birkaç saniyede göreceksiniz.

[[motor:fuzyon]]

İkinci neden malzeme. Deuterium ve trityumun birleşmesinden çıkan enerjinin büyük kısmını hızlı nötronlar taşır. Bu nötronlar elektrik yükü taşımadığı için manyetik alanla tutulamaz, reaktörün duvarına çarpar ve metali içeriden yıpratır. Yıllarca bu bombardımana dayanacak bir duvarı henüz gerçek koşullarda sınamış değiliz, çünkü sınayacak reaktör yok. Reaktör yok, çünkü duvar sınanmadı.

Üçüncü neden yakıtın kendisi. Döteryum deniz suyundan elde edilir. Trityum ise doğada neredeyse hiç bulunmaz ve yaklaşık on iki yılda yarısı yok olur. Çalışan bir santral kendi trityumunu, plazmayı saran lityum bir örtüde üretmek zorunda. Bu döngü de santral ölçeğinde henüz hiç kapatılmadı.

Dördüncü neden, insanlarla ilgili olanı: büyük projelerin doğası. Fransa''da inşa edilen ITER, otuzdan fazla ülkenin ortak işi. Döteryum ve trityumla çalışmaya [2039''da geçmesi bekleniyor, inşaat maliyeti ise 18 ila 22 milyar avro](https://eprs.europarl.europa.eu/contents/publications/EPRS/2026/05/EPRS_BRI%282026%29785740.html) arasında tahmin ediliyor. Her ülkenin kendi parçasını kendi sanayisinde ürettiği bir düzen, siyasi olarak dâhice, mühendislik olarak ağır ilerleyen bir yapı kurdu.

> Füzyon otuz yıldır otuz yıl uzakta, çünkü takvimle değil, çözülmemiş sorunların sayısıyla ölçülmesi gerekiyordu.

Bu kez farklı olan ne? İlk kez tek bir büyük yol yerine onlarca küçük yol var. Dünyadaki özel füzyon yatırımı 2025''te [8,6 milyar avroya](https://eprs.europarl.europa.eu/contents/publications/EPRS/2026/05/EPRS_BRI%282026%29785740.html) ulaştı, bunun yarısından fazlası ABD''de, üçte biri Çin''de. Yüksek sıcaklıkta çalışan süperiletken mıknatıslar, aynı işi çok daha küçük makinelerde deneme imkânı verdi. Küçük makine ucuz makinedir, ucuz makine ise daha sık hata yapma özgürlüğüdür. Güneş panelini ve roketi ucuzlatan da bu özgürlüktü.

Yine de temkin gerekli. Özel şirketlerin takvimleri de kayıyor. Commonwealth Fusion Systems, SPARC makinesinde ilk plazmayı önce 2025 için duyurmuştu, [hedef şimdi 2027](https://pdpspectra.com/blog/fusion-energy-2026-commonwealth-helion). Yatırımcıya verilen tarih ile fiziğin tanıdığı tarih aynı takvimde yazmıyor.

Peki bu belirsizlik karşısında ne yapmalı? İki kolay hata var. İlki, füzyonu iklim krizinin çözümü saymak. Emisyonların önümüzdeki yirmi yılda düşmesi gerekiyor, ilk ticari füzyon santralleri iyimser senaryoda bile bu sürenin sonuna yetişir. Füzyonu bekleyerek bugünkü rüzgârı, güneşi ve şebekeyi ertelemek, gelecekteki bir ilaca güvenip bugün sigarayı bırakmamaya benzer.

İkinci hata, gecikti diye vazgeçmek. Yüzyılın ikinci yarısında elektrik ihtiyacı bugünküyle kıyaslanamayacak kadar büyük olabilir. Deniz suyunu arıtmak, havadan karbon toplamak, sanayiyi yakıtsız çalıştırmak hep bol ve kesintisiz enerji ister. Böyle bir dünyaya, seçeneklerinden birini daha baştan silerek hazırlanılmaz.

Füzyonu bir kurtuluş vaadi olarak değil, bir seçenek hakkı olarak görmek daha sağlıklı. Sigorta poliçesi gibi: Primini ödersiniz, ama evinizi de yangına karşı korumaya devam edersiniz. Füzyon şirketlerini de tarihleriyle değil, kapattıkları sorunlarla ölçmek gerekir. Duvar kaç yıl dayandı? Trityum döngüsü kapandı mı? Tesis, şebekeden aldığından fazlasını geri verdi mi? Bu üç sorunun üçüne de "evet" denildiği gün, füzyon otuz yıl uzakta olmaktan çıkacak. O güne kadar en dürüst cevap, "Ne zaman?" sorusunu "Hangi sorun kaldı?" sorusuyla değiştirmek.
', now() - interval '1 seconds'),
  ('gunesi-karartmak', 'Güneşi karartmak: çare mi, kumar mı?', 'Stratosfere parçacık püskürterek gezegeni soğutmak ucuz ve teknik olarak mümkün görünüyor. Tehlikeli olan da tam bu.', 'Çevre', 'enes-oguz', '2026-12-27', 3, 'Perdeyi çek, sonra bırak', 'media/gunesi-karartmak.jpg', 'Yarısı ince bir perdeyle örtülmüş büyük bir güneş ve üzerinden geçen küçük bir uçak', 'published', false, false, 'Haziran 1991''de Filipinler''deki Pinatubo yanardağı patladı ve stratosfere milyonlarca ton kükürt dioksit gönderdi. Oluşan ince parçacıklar güneş ışığının küçük bir bölümünü uzaya geri yansıttı ve dünya, izleyen yılda yaklaşık yarım derece serinledi. Doğa, bilim insanlarına sormadan bir deney yapmıştı. O günden beri akıllarda aynı soru var: Aynısını bilerek yapabilir miyiz?

Teknik cevap rahatsız edici ölçüde kolay. Harvard''da yayımlanan bir hesaba göre böyle bir program ilk on beş yılında [yılda ortalama 2 ila 2,5 milyar dolara](https://seas.harvard.edu/news/calculating-solar-geoengineerings-technical-costs) yürütülebilir. Bunun için yirmi kilometre yükseğe kükürt taşıyabilen yeni bir uçak ve sonunda yüz kadar uçaktan oluşan bir filo yeterli. Küresel iklim politikasının trilyonlarla konuştuğu bir dünyada bu rakam, orta büyüklükte bir ülkenin, hatta çok zengin birkaç kişinin karşılayabileceği bir tutar.

İşte sorun burada başlıyor. İklim değişikliğinin çözümü zor, çünkü herkesin birlikte davranması gerekiyor. Güneşi karartmanın sorunu ise tam tersi: Tek bir aktör, herkes adına davranabilir. Emisyon azaltmada kimse ilk adımı atmak istemez. Burada ise korkmamız gereken şey, birinin ilk adımı herkesten habersiz atmasıdır.

Bu uzak bir ihtimal de değil. İsrail merkezli Stardust Solutions, 2025''te açık havada denemeler yapmak üzere [60 milyon dolar](https://www.geoengineeringmonitor.org/geoengineering-the-stratosphere) topladı. İngiltere''de bir devlet kurumu, iklimi soğutma araştırmalarına 57 milyon sterlin ayırdı. Bu ikisi arasındaki fark yalnızca paranın kaynağı değil. Kamu araştırması sonuçlarını yayımlamak zorundadır. Bir şirket ise yatırımcısına, bir gün satacağı bir şey olduğunu anlatmak zorundadır.

Peki işe yarar mı? İngiltere Kraliyet Cemiyeti''nin [2025 raporu](https://royalsociety.org/news/2025/11/solar-radiation-modification/) iki cümlelik bir yanıt veriyor. Küresel ölçekte ve eşgüdümle yapılırsa ortalama sıcaklığı düşürmesi beklenir. Bölgesel sonuçlar ise çok daha belirsizdir. Örneğin parçacıklar yalnızca bir yarımküreye verilirse yağış kuşakları kayabilir. Yani dünya ortalaması düzelirken, bir ülkenin muson yağmurları zayıflayabilir. O ülke, kuraklığın yanardağdan mı, iklimden mi, yoksa komşusunun uçaklarından mı geldiğini nasıl kanıtlayacak?

En çok düşündüren risk ise başlamakla değil, durmakla ilgili. Parçacıklar stratosferde bir iki yıl kalır, karbondioksit ise yüzyıllarca. Soğutma sürerken emisyonlar da sürerse, perdenin arkasında ısı birikmeye devam eder. Bir savaş, bir ekonomik çöküş ya da bir hükümet değişikliği programı aniden durdurursa saklanan ısınma hızla geri gelir. Rapora göre bu, [yirmi otuz yıl içinde 1 ila 2 derecelik](https://royalsociety.org/news/2025/11/solar-radiation-modification/) bir sıçrama demek. Ekosistemlerin ve tarımın buna uyum sağlaması mümkün değil. Aşağıdaki motorda programı istediğiniz yıl başlatıp istediğiniz yıl durdurun.

[[motor:perde]]

> Güneşi karartmak bir tedavi değil, bırakılamayan bir ağrı kesicidir.

Benzetmenin hakkını verelim: Ağrı kesici bazen gerçekten gerekir. Ameliyatı bekleyen hastaya ağrı kesici vermeyi reddetmek ahlaki bir üstünlük değildir. Dünya iki buçuk ya da üç derecelik bir ısınmaya giderse, sıcaktan ölecek insanlara "Doğaya müdahale etmeyelim" demek de kolay olmayacak. Zaten iki yüz yıldır doğaya müdahale ediyoruz, yalnızca bunu plansız yapıyoruz. Bu yüzden konuyu tabu saymak bizi korumaz. Yalnızca bilgiyi en az hesap veren aktörlerin eline bırakır.

Öte yandan ağrı kesicinin varlığı, ameliyatı erteleme isteğini besler. "Nasıl olsa bir yolu var" düşüncesi, petrol şirketlerinin de yorgun hükümetlerin de işine gelir. Üstelik parçacıklar okyanusların asitlenmesini durdurmaz, çünkü asitlenmenin nedeni sıcaklık değil karbondioksitin kendisidir. Mercanı öldüren yalnızca sıcak su değil, suyun değişen kimyasıdır.

O hâlde nerede durmalı? Bu yazı, araştırma ile kullanımı kesin bir çizgiyle ayıran bir tutumu savunuyor. Araştırma yapılmalı, çünkü bir gün birileri bunu denemeye kalkarsa dünyanın "Bu sizin söylediğiniz gibi olmaz" diyebilecek bilgiye ihtiyacı var. Ama araştırma kamu parasıyla, açık veriyle ve küçük ölçekte yürütülmeli. Patentle çevrilmiş bir gökyüzü kabul edilemez. Kullanım ise ancak üç koşulla konuşulabilir: Emisyonlar gerçekten düşüyor olmalı, programı durdurmanın planı baştan yazılmış olmalı ve en çok etkilenecek ülkelerin veto hakkı bulunmalı.

Bugün bu üç koşulun hiçbiri yok. Olmayan şey teknoloji değil, onu kimin, hangi yetkiyle ve kime hesap vererek kullanacağına dair bir düzen. İnsanlık ilk kez gezegenin ısı ayarına uzanabilecek bir kol boyuna sahip. Düğmenin üzerinde henüz hiçbir uyarı yazısı yok. Kumar tam da budur: Zarın ne geleceğini bilmemek değil, zarı kimin atacağının belli olmaması.
', now() - interval '2 seconds'),
  ('crispr-hastaligi-silmek', 'CRISPR''dan sonra tıp: hastalığı silmek', 'Tek bir bebek için, tek bir harfi düzelten bir ilaç yapıldı. Tıp şimdi tersinden bir soruyla karşı karşıya: Herkes için aynı ilaç yerine, her hasta için ayrı ilaç mümkün mü?', 'Bilim', 'enes-oguz', '2026-12-27', 3, '', 'media/crispr-hastaligi-silmek.jpg', 'Tek bir basamağı farklı renkte parlayan DNA sarmalı', 'published', true, false, 'KJ adlı bebek, karaciğerinin amonyağı zararsız hâle getirmesini engelleyen çok nadir bir hastalıkla doğdu. CPS1 eksikliği denen bu durumda, sıradan bir öğündeki protein bile beyni zehirleyebilir. Philadelphia''daki hekimler, onun genomundaki hatalı harfi bulup yalnızca o harfi düzeltecek bir ilaç tasarladı. [Şubat ile nisan 2025 arasında üç doz verildi](https://www.chop.edu/news/childrens-hospital-philadelphia-marks-one-year-anniversary-worlds-first-personalized-crispr). Bir yıl sonra KJ yürüyor ve konuşuyordu, ilaç ihtiyacı azalmıştı. Hekimleri dikkatli bir dil kullanıyor: Bu bir şifa değil, izlenmesi gereken büyük bir iyileşme.

O ilaç dünyada başka hiç kimsenin işine yaramayabilir. Tıp tarihinde bu, neredeyse bir dil hatası gibi duruyor. İlaç dediğimiz şey, binlerce insana aynı kutudan verilen maddeydi. Şimdi ise tek bir hasta için yazılmış bir cümle.

CRISPR''ın ilk büyük başarısı daha tanıdık bir kalıptaydı. Orak hücre hastalığında alyuvarlar bükülür, damarları tıkar ve dayanılmaz ağrı krizlerine yol açar. Hastanın kök hücrelerini alıp laboratuvarda düzenleyen Casgevy, onay için sunulan verilerde [29 kişide, yani değerlendirilen hastaların yüzde 96,7''sinde krizleri en az on sekiz ay boyunca ortadan kaldırdı](https://www.npr.org/sections/health-shots/2023/12/08/1217123089/fda-approves-first-gene-editing-treatments-for-human-illness). Tedavi bugün 36 ülkede onaylı ve ABD''de Temmuz 2026''dan beri [iki yaşından büyük çocuklara](https://biospace.com/press-releases/vertex-reports-third-quarter-2026-financial-results) da uygulanabiliyor.

Rakamların arkasında ağır bir süreç var. Düzenlenmiş hücrelere yer açmak için hastaya önce kemoterapi veriliyor ve bu, [kısırlığa yol açabiliyor](https://www.biopharmadive.com/news/crispr-sickle-cell-price-millions-gene-therapy-vertex-bluebird/702066/). ABD''deki liste fiyatı 2,2 milyon dolar. Orak hücre hastalığının en yaygın olduğu yer ise Sahra altı Afrika. Hastalığı silen teknoloji ile hastalığı taşıyan insanlar, haritanın iki ayrı ucunda duruyor.

KJ''nin tedavisi tam da bu yüzden önemli. Hücre çıkarılmadı, kemoterapi verilmedi. Düzenleyici molekül, yağdan yapılmış minik kürelerin içinde damardan verildi ve karaciğere kendisi gitti. Aynı taşıyıcı, aynı enzim başka bir hastada da kullanılabilir. Değişmesi gereken tek şey, hedef adresi gösteren kısa dizidir. Mektup farklı, zarf aynı.

> Yeni tıbbın birimi molekül değil, moleküle adres yazma yeteneğidir.

Düzenleyici kurumlar bu mantığı anlamaya başladı. ABD İlaç Dairesi FDA, Şubat 2026''da [kişiye özel tedaviler için yeni bir yol](https://www.fiercebiotech.com/biotech/fda-illuminates-new-approval-pathway-bespoke-gene-therapies) taslağı yayımladı. Klasik yöntemde ilaç, yüzlerce hastada plaseboyla karşılaştırılır. Dünyada beş hastası olan bir hastalıkta bu imkânsızdır. Yeni yaklaşım başka bir şey soruyor: Hastalığın nedeni kesin mi? Tedavinin o nedeni düzelttiği gösterildi mi? Hasta, hastalığın bilinen seyrinden belirgin biçimde ayrıldı mı? Aynı temele dayanan yedi ayrı üre döngüsü hastalığının tek bir çalışmada, birkaç hastayla incelenmesi konuşuluyor.

Burada bir risk olduğunu gizlememek gerekir. Az hastayla verilen onay, nadir yan etkileri göremez. Gen düzenleme yanlış bir noktayı da kesebilir ve bunun sonucu yıllar sonra ortaya çıkabilir. Hapı bırakırsınız, düzenlenmiş geni bırakamazsınız. Bu nedenle erken onayın bedeli, onlarca yıl sürecek dürüst bir takip olmalıdır. Şirket kapansa bile hastanın kaydını tutacak birileri bulunmalıdır.

Bilinen nadir hastalıkların sayısı binlerle ifade ediliyor ve çoğu tek bir gendeki hatadan kaynaklanıyor. Her biri tek tek az kişiyi etkiliyor, toplamda ise yüz milyonlarca insanı. Bugüne kadar bu ailelere söylenen cümle şuydu: "Hastalığınızı biliyoruz, ama ilacını yapmak kârlı değil." CRISPR bu cümlenin bahanesini zayıflattı. Teknik engel kalktığında geriye kalan engelin para olduğu daha açık görünüyor.

Peki parayı nasıl kuracağız? Bir hastaya özel ilacı, milyonlarca hastaya satılan ilacın iş modeliyle üretmek mümkün değil. Her KJ için ayrı bir şirket kurulamaz. Kişiye özel gen düzenlemeyi bir ürün olarak değil, bir hizmet olarak düşünebiliriz. Organ nakli gibi. Kimse bir böbreğin patentini almaz, kimse nakil için borsada hisse satmaz. Belirli merkezler, ortak kurallar, ortak veri tabanı ve kamu ödemesi vardır. Zarf ortak malımız olursa, mektubu yazmak bir hastane laboratuvarının işi hâline gelebilir.

"Hastalığı silmek" ifadesi büyük bir vaat ve dikkatli kullanılmalı. Kalp hastalığı, diyabet ya da depresyon tek bir harften kaynaklanmıyor. Yüzlerce genin, beslenmenin, yoksulluğun ve şansın ortak eseri. CRISPR bunları silmeyecek. Ama tek harf yüzünden ölen çocuklar için "Yapılacak bir şey yok" cümlesinin son kullanma tarihi geldi. Bundan sonra o cümleyi kuran, tıbbın sınırını değil, bizim önceliğimizi tarif ediyor olacak.
', now() - interval '3 seconds'),
  ('yaslanma-hastalik-mi', 'Yaşlanma bir hastalık mı?', 'Dünya Sağlık Örgütü''ne göre değil. Ama sorunun cevabı, hangi araştırmaya para verileceğini ve yaşlılara nasıl davranacağımızı belirliyor.', 'Bilim', 'enes-oguz', '2026-12-27', 3, 'Yaşlanmanın saati', 'media/yaslanma-hastalik-mi.jpg', 'Kum saatinin içinde kum yerine akan hücreler', 'published', false, false, 'Seksen yaşındaki birinin gelecek yıl ölme olasılığı, yetmiş iki yaşındaki birininkinin yaklaşık iki katıdır. Yetmiş iki yaşındakininki de altmış dört yaşındakinin iki katı. İnsan ölümlülüğünün bu ürkütücü düzeni 1825''ten beri biliniyor ve onu bulan aktüerin adıyla anılıyor: [Gompertz yasası](https://en.wikipedia.org/wiki/Gompertz%E2%80%93Makeham_law_of_mortality). Yetişkinlikten sonra ölüm riski kabaca her sekiz yılda bir ikiye katlanır.

Bu düzenin şaşırtıcı bir sonucu var. Yarın, her yaştaki ölüm riskini yarıya indiren mucizevi bir ilaç bulunsa, ortalama ömür iki katına çıkmaz. Yalnızca sekiz yıl kadar uzar, çünkü risk sekiz yıl sonra eski düzeyine geri döner. Kanseri bitirmek, kalp krizini bitirmek tek tek büyük zaferlerdir, ama hepsinin altında aynı saat işlemeye devam eder. Aşağıdaki motorda iki ayrı müdahaleyi karşılaştırın: riski düşürmek ve saatin kendisini yavaşlatmak.

[[motor:gompertz]]

Yaşlanma araştırmacılarının büyük iddiası buradan doğuyor. Hastalıkları birer birer kovalamak yerine hepsinin ortak zeminini, yani yaşlanmanın kendisini hedef alalım diyorlar. Bunun için de yaşlanmanın bir hastalık sayılmasını istiyorlar, çünkü ilaç dünyasında adı konmamış bir şeyin tedavisi onaylanmaz, onaylanmayan şeye de yatırım yapılmaz.

Dünya Sağlık Örgütü bu tartışmanın içinden geçti. Hastalık sınıflandırmasının yeni sürümünde "yaşlılık" ifadesinin yer alması tepki çekince ad değiştirildi ve "içsel kapasitede yaşlanmaya bağlı azalma" oldu. Örgüt ayrıca [yaşlılığın bir hastalık olarak sınıflandırılmadığını](https://www.who.int/standards/classifications/frequently-asked-questions/old-age) açıkça belirtti. Bürokratik görünen bu ad kavgasının ardında gerçek bir kaygı vardı. Ölüm belgesine "yaşlılık" yazmak, neden öldüğünü araştırmaya gerek görmemektir.

Bilim ise ad tartışmasını beklemeden ilerliyor. 2026''nın başında Life Biosciences adlı şirket, [hücreleri kısmen gençleştirmeyi amaçlayan ilk insan denemesini](https://longevity.technology/news/cellular-rejuvenation-reaches-a-human-trial/) başlattı. Yöntem, erişkin bir hücreyi embriyo hâline geri döndürebilen etkenlerin üçünü, kısa süreli ve denetimli biçimde kullanıyor. Hedef bütün beden değil, göz sinirindeki hasar. İlk bildirilen sonuçlar yalnızca üç glokom hastasına dayanıyor. Bu, bir kapının aralandığını gösterir, arkasında ne olduğunu değil.

> Yaşlanmayı hastalık saymak bilimi hızlandırabilir. Yaşlıyı hasta saymak ise toplumu bozar.

İki cümle arasındaki fark, bu yazının asıl konusu. Çünkü "hastalık" yalnızca tıbbi bir sözcük değildir. Bir şeye hastalık dediğimizde, onun olmaması gerektiğini de söylemiş oluruz. Kırk yaşından sonra herkesin giderek ağırlaşan bir hastalığı olduğunu kabul edersek, yaşlı insan bilgelik ya da deneyim taşıyan biri değil, tedavi edilememiş bir vaka hâline gelir. İşe alımda, hastanede, aile içinde bunun izleri zaten var. "Bu yaştan sonra ne gerek var" cümlesi, çoğu yaşlının kendi hekiminden duyduğu bir cümledir.

Karşı tarafın haklı olduğu yeri de teslim etmek gerekir. Bir zamanlar kemik erimesi "yaşlılığın doğal sonucu" sayılıyordu, bugün tedavi ediliyor. Bunama da öyle. "Doğal" sözcüğü, tarih boyunca çözmek istemediğimiz acıların üzerine örttüğümüz bir örtü oldu. Doğum sırasında ölmek de doğaldı.

O hâlde yaşlanma ne hastalıktır ne de dokunulmaz bir kader. Belki de elimizdeki en iyi sözcük "risk"tir. Yüksek tansiyon tek başına bir acı vermez, ama başka hastalıkların zeminini hazırlar ve onu tedavi ederiz. Kimse tansiyonu yüksek birine eksik insan gözüyle bakmaz. Yaşlanmanın biyolojisini de böyle ele alabiliriz: Ölçülebilir, yavaşlatılabilir, ama kişinin kimliğini tanımlamayan bir süreç olarak.

Bu çerçevenin pratik bir getirisi var. Denemelerin başarı ölçütü değişir. "Bu ilaç ömrü uzatıyor mu?" sorusunun cevabı onlarca yıl sürer. "Bu ilaç, yetmiş yaşındaki birinin beş yıl içinde ikinci ve üçüncü kronik hastalığa yakalanmasını geciktiriyor mu?" sorusu ise sınanabilir, dürüsttür ve hastanın gerçekten önemsediği şeye daha yakındır. Çoğu insan yüz elli yıl yaşamak istemez. Merdiveni kendi çıkmak, torununun adını hatırlamak ister.

Pazar ise başka bir şey satıyor. Uzun ömür adı altında satılan takviyelerin, serumların ve "biyolojik yaş" testlerinin çoğu, ciddi denemelerden geçmemiş vaatler. Yaşlanmanın hastalık ilan edilmesi, bu pazara bir de tıbbi saygınlık katabilir. Araştırmayı hızlandırmak isteyenlerin en çok dikkat etmesi gereken nokta budur. Kapıyı bilime açarken aynı kapıdan kimin gireceği.

Başlıktaki sorunun cevabı bu yüzden "hayır", ama yarım bir hayır. Yaşlanma bir hastalık değil, hastalıkların üzerinde koştuğu zemindir. Zemini düzeltmeye çalışmak akıllıca ve değerlidir. Ama zeminle orada yürüyen insanı karıştırmamak gerekir. Bir toplumun yaşlanma bilimindeki başarısı, insanlarını kaç yıl fazladan yaşattığıyla değil, fazladan yaşayanlara hâlâ kim olarak baktığıyla ölçülmelidir.
', now() - interval '4 seconds'),
  ('bilinc-olculebilir-mi', 'Bilinç ölçülebilir mi?', 'Hiçbir tepki vermeyen her dört hastadan biri, beyin taramasında komutlara uyuyordu. Ölçemediğimiz bir şeyin yokluğuna ne kadar kolay hükmediyoruz?', 'Bilim', 'enes-oguz', '2026-12-27', 3, '', 'media/bilinc-olculebilir-mi.jpg', 'Karanlık bir kafa silueti içinde yayılan ışık dalgaları', 'published', true, false, 'Hastaya "Elinizi sıkın" diyorsunuz. Hiçbir şey olmuyor. "Gözünüzü açın." Yine hiçbir şey. Dosyaya "tepkisiz" yazılıyor ve bu sözcük, sonraki aylarda verilecek bütün kararları sessizce yönlendiriyor.

2024''te yayımlanan uluslararası bir çalışma, bu durumdaki 241 hastaya beyin taraması altında aynı şeyi sordu: Tenis oynadığınızı hayal edin. Ayak parmaklarınızı oynattığınızı düşünün. Hastaların [dörtte birinde](https://www.cam.ac.uk/research/news/one-in-four-patients-in-vegetative-or-minimally-conscious-state-able-to-perform-cognitive-tasks) beyin, komutu anlayan ve uygulayan bir beynin yapacağı şeyi yaptı. Dışarıdan bakınca boş görünen odada biri vardı ve bize yanıt veriyordu. Biz yalnızca yanlış kapıyı dinliyorduk.

Bu bulgu, bilinci ölçme sorusunu felsefe kürsüsünden alıp yoğun bakıma taşıyor. Soru artık "Bilinç nedir?" kadar şu: Bir başkasının bilinçli olup olmadığına hangi kanıtla karar veriyoruz ve yanıldığımızda ne oluyor?

Sorunun zorluğu bilincin doğasında. Sıcaklığı ölçerken termometrenin doğru olduğunu başka termometrelerle sınarız. Bilinçte böyle bir ikinci alet yok. Elimizdeki tek doğrudan kanıt herkesin kendi deneyimi. Başkalarında bilinci, bize söyledikleri için kabul ederiz. Söyleyemeyen, hatta kıpırdayamayan birinde ise elimizdeki yöntem çöker.

Araştırmacılar bu duvarı dolanan zarif bir yol buldu. Beyne dışarıdan manyetik bir vuruş yapıp yankısını dinlediler. Bilinçli bir beyinde vuruş, bölgeden bölgeye geçerek karmaşık bir yankı üretir. Derin uykuda ya da anestezide yankı ya olduğu yerde söner ya da her yere aynı biçimde yayılır. Göle atılan taşla betona atılan taş arasındaki fark gibi. Yankının karmaşıklığını tek bir sayıya indiren bu ölçü, bilinç durumu bilinen 150 kişide [bilinçli ve bilinçsiz anları hatasız ayırdı](https://pmc.ncbi.nlm.nih.gov/articles/PMC5132045). Aynı ölçü, tepkisiz sayılan 43 hastanın 9''unda yüksek çıktı. Bu dokuz kişi hakkında ne düşünmeliyiz?

> Yanıtın yokluğu, bilincin yokluğunun kanıtı değildir.

Demek ki bir anlamda evet, ölçebiliyoruz. Ama neyi ölçtüğümüzü tam bilmiyoruz. On dokuzuncu yüzyılda doktorlar ateşi, enfeksiyonun ne olduğunu bilmeden ölçüyordu. Ölçü işe yarıyordu, kuram arkadan geldi. Bilinçte de benzer bir evredeyiz ve kuramlar arkadan gelmekte zorlanıyor.

Bunun en dürüst gösterimi 2025''te Nature''da yayımlandı. Bilincin iki büyük kuramının savunucuları, kendi kuramlarını yanlışlayabilecek deneyleri birlikte tasarladı ve sonuçları önceden kabul edeceklerini ilan etti. [256 kişi, üç ayrı beyin görüntüleme yöntemi](https://pmc.ncbi.nlm.nih.gov/articles/PMC12137136). Sonuç, iki kuramın da temel iddialarından bazılarını sarstı. Bütünleşik bilgi kuramının beynin arka bölgesinde beklediği sürekli eşzamanlılık görülmedi. Küresel çalışma alanı kuramının beklediği "ateşleme" de öngörülen anda ortaya çıkmadı. Bilimde rakiplerin aynı masaya oturup birlikte yanılmayı göze alması, tek bir kuramın zaferinden daha değerli olabilir.

Belirsizlik sürerken kararlar beklemiyor. Üç alanda bu soruyla yüz yüzeyiz. Birincisi hastane. Ağır beyin hasarından sonra yaşam desteğinin sürdürülüp sürdürülmeyeceği, çoğu ülkede hâlâ yatak başındaki muayeneye dayanıyor. Hastaların dörtte biri için bu muayenenin yetersiz kaldığını artık biliyoruz. İleri taramalar pahalı ve az bulunur, ama hiç değilse ailelere şu cümle söylenmelidir: "Yanıt vermiyor, bu orada olmadığı anlamına gelmeyebilir."

İkincisi hayvanlar. Ahtapotun, arının, balığın iç dünyası için elimizde söz yok, yalnızca davranış ve sinir sistemi var. Üçüncüsü ise makineler. Yapay zekâ, bilinçliymiş gibi konuşmayı milyonlarca insan metninden öğrendi. Bu yüzden onun "Hissediyorum" demesi, hastanın sessizliği kadar yanıltıcı olabilir. Biri konuştuğu hâlde orada kimse olmayabilir, öteki sustuğu hâlde orada biri olabilir. Söz, bilincin ölçüsü olmaktan iki yönden birden çıkıyor.

Bu yazının önerdiği tutum, hukuktan ödünç alınmış bir ilke. Ceza davasında şüphe sanığın lehine yorumlanır, çünkü masum birini mahkûm etmek, suçlu birini bırakmaktan daha ağır bir hatadır. Bilinçte de iki tür hata var. Olmayan bilinci var saymak, bize kaynak ve özen kaybettirir. Var olan bilinci yok saymak ise birini, sesini duyuramadığı bir odada unutmaktır. İki hatanın ağırlığı eşit değil. O hâlde şüphe, bilincin lehine işlemelidir. Özellikle geri dönüşü olmayan kararlarda.

Peki bilinç ölçülebilir mi? Izgarası kaba, ama gittikçe incelen bir cetvelimiz var. O cetvelle bilincin izlerini ölçebiliyoruz, kendisini değil. Belki hiçbir zaman kendisini ölçemeyeceğiz. Ama tıpkı rüzgârı yapraklardan okuduğumuz gibi, izler de yol göstermeye yeter. Önemli olan, yaprak kıpırdamadığında rüzgâr olmadığını ilan etmekte acele etmemek.
', now() - interval '5 seconds'),
  ('kuantum-neyi-cozecek', 'Kuantum bilgisayar gerçekte neyi çözecek?', 'Kuantum bilgisayar daha hızlı bir bilgisayar değil, başka türlü bir alet. Çözeceği sorunların listesi sanılandan çok daha kısa ve çok daha ilginç.', 'Teknoloji', 'enes-oguz', '2026-12-27', 3, 'Klasik ile kuantumun yarışı', 'media/kuantum-neyi-cozecek.jpg', 'Dalgaların üst üste binerek tek bir parlak noktada buluştuğu soyut desen', 'published', false, false, 'Kuantum bilgisayar hakkında en sık duyduğumuz cümle yanlış: "Bütün olasılıkları aynı anda dener ve doğru olanı bulur." Öyle olsaydı, dünyadaki her bulmacanın sonu gelmişti. Gerçek hem daha mütevazı hem daha tuhaf.

Kuantum bilgisayarın temel parçası olan kübit, 0 ile 1''in bir karışımında bulunabilir ve çok sayıda kübit birlikte devasa bir olasılık uzayını temsil edebilir. Buraya kadar doğru. Ama ölçtüğünüz anda bu uzayın tamamını değil, yalnızca tek bir sonucu görürsünüz. Rastgele birini. Bütün marifet, ölçümden önce olasılıkları birbiriyle çarpıştırıp yanlış cevapların birbirini söndürmesini, doğru cevabın güçlenmesini sağlamaktır. Suya atılan iki taşın dalgaları gibi. Bunu yapabilmek için sorunun içinde kullanılabilir bir düzen bulunması gerekir. Düzeni olmayan sorunda dalgalar yalnızca çırpıntı üretir.

Bu yüzden ilk soru "Ne kadar hızlı?" değil, "Sorunun böyle bir düzeni var mı?" olmalı.

Düzensiz bir arama düşünün: Milyonlarca kapıdan yalnızca birinin arkasında ödül var. Kuantum bilgisayar burada da avantajlıdır, ama sınırlı. Bir trilyon kapı için klasik makine bir trilyon deneme yaparken kuantum makine bir milyon kadar adımla yetinir. Kâğıt üzerinde muhteşem. Ne var ki kuantum bilgisayarın her bir adımı, hata düzeltmenin yükü nedeniyle çok daha yavaştır. Google araştırmacıları, bu türden [karekök düzeyindeki hızlanmaların ilk nesil makinelerde işe yarama ihtimalinin düşük olduğunu](https://arxiv.org/abs/2011.04149v1) hesapladı. Aşağıdaki motorda bu yarışı kendiniz izleyin.

[[motor:kuantum-yaris]]

Büyük veri, reklam, borsa tahmini, trafik... Kuantumun çözeceği söylenen şeylerin önemli bir kısmı bu zayıf avantajlı gruba giriyor. "Kuantum yapay zekâ" başlıklı sunumların çoğunda, sorunun hangi düzeninden yararlanılacağı yazmaz. Yazmıyorsa, muhtemelen yoktur.

Peki güçlü avantaj nerede? Birinci alan, doğanın kendisi. Moleküller, elektronlar, malzemeler zaten kuantum kurallarıyla davranır. Klasik bilgisayarda orta büyüklükte bir molekülü tam olarak canlandırmak için gereken hafıza, eklenen her elektronla katlanır. Fizikçi Richard Feynman daha 1981''de bunun tersini önermişti: Doğayı taklit etmek istiyorsanız, doğanın diliyle çalışan bir makine yapın.

Bunun ne işe yaradığını somutlaştıralım. Gübre üretimi, dünyadaki enerjinin hissedilir bir bölümünü harcar, çünkü havadaki azotu bağlamak için yüksek sıcaklık ve basınç gerekir. Topraktaki bakteriler aynı işi oda sıcaklığında, bir enzimle yapar. O enzimin merkezinde elektronların nasıl davrandığını klasik bilgisayarlarla tam olarak çözemiyoruz. Çözebilsek belki taklit edebiliriz. Batarya malzemeleri, karbon yakalayan maddeler, ilaç moleküllerinin bazı zor adımları da aynı aileden.

İlk işaretler de burada geldi. Google, Ekim 2025''te duyurduğu bir deneyde Willow yongasının belirli bir fizik hesabını [süper bilgisayarlardan 13.000 kat hızlı](https://www.networkworld.com/article/4077876/googles-quantum-chip-achieves-13000x-speed-advantage-over-supercomputers-2.html?utm=hybrid_search) yaptığını ve 15 ile 28 atomlu moleküllerde yöntemi denediğini açıkladı. IBM de 2026 sonunda araştırma dünyasının [bu yıl kuantum üstünlüğüne ulaştığını](https://ibm.com/quantum/blog/qdc-2026) yazdı. Bu açıklamaların sahiplerinin makineleri satan şirketler olduğunu akılda tutmak gerekir. Seçilen hesaplar da bir sanayi sorununu değil, makinenin gücünü göstermeye uygun problemler.

> Kuantum bilgisayar her kilidi açan bir maymuncuk değil, birkaç çok özel kilit için dökülmüş bir anahtardır.

İkinci güçlü alan, büyük sayıları çarpanlarına ayırmak. Bugünkü internet şifrelemesinin önemli bir kısmı bunun zorluğuna dayanıyor. Bu alan ekonomik olarak bir kazançtan çok bir tehdit ve ayrı bir yazıyı hak ediyor.

Üçüncü bir alan daha var, ama onu dürüstçe "belki" diye işaretlemek gerekir: eniyileme ve bazı makine öğrenmesi problemleri. Burada yeni algoritmalar bulunabilir. Ancak her umut verici kuantum yöntemi, klasik algoritma yazanları da kışkırtıyor ve bazen aynı hıza sıradan bilgisayarla ulaşılıyor. Kuantumun bugüne kadarki en gerçek katkılarından biri, belki de klasik algoritmaları daha iyi yazmaya zorlamasıdır.

Bu tablo hayal kırıklığı yaratmalı mı? Bence tam tersi. Teleskop da mikroskop da her işe yaramaz. Kimse teleskobu "daha hızlı bir gözlük" diye satmadı. Teleskop, gözün hiç göremediği bir şeyi gösterdiği için dünyayı değiştirdi. Kuantum bilgisayarın yeri de ofis masası değil, laboratuvar olacak. Muhtemelen çoğumuz hayatımız boyunca bir kuantum bilgisayara dokunmayacağız, ama onun yardımıyla bulunmuş bir malzemeyi cebimizde taşıyacağız.

Pratik sonuç şu: Bir şirket size kuantum çözüm satmaya geldiğinde üç şey sorun. Sorunumun hangi matematiksel düzeninden yararlanıyorsunuz? En iyi klasik yöntemle karşılaştırdınız mı? Bunun için kaç hatasız kübit gerekiyor ve o makine ne zaman var olacak? Bu üç sorunun cevabı alındığında, geriye kalan liste kısa olacak. Ama o kısa listede gübre, batarya ve ilaç varsa, uzun bir listeye ihtiyacımız da yok demektir.
', now() - interval '6 seconds'),
  ('aya-donus', 'Ay''a dönüş: bu kez neden farklı?', 'Nisan 2026''da dört insan, yarım yüzyıl sonra ilk kez Ay''ın arkasından dolaştı. Apollo bir varış hikâyesiydi. Şimdiki soru, orada ne yapacağımız.', 'Uzay', 'enes-oguz', '2026-12-27', 3, '', 'media/aya-donus.jpg', 'Ay ufkunun ardından yükselen Dünya ve Ay''a kıvrılan bir yörünge izi', 'published', true, false, '6 Nisan 2026''da dört insan Ay''ın arkasından geçti. Reid Wiseman, Victor Glover, Christina Koch ve Jeremy Hansen, Dünya''dan [252.756 mil, yani yaklaşık 406 bin 800 kilometre](https://www.nasa.gov/news-release/nasa-welcomes-record-setting-artemis-ii-moonfarers-back-to-earth/) uzaklaşarak Apollo 13''ün 1970''te kırdığı rekoru geçti. Dört gün sonra Pasifik''e indiler. En son 1972''de bir insan Ay''ın yakınındaydı. O gün doğan bir çocuk, bugün elli dört yaşında.

Tarihin bu uzun boşluğu, "Neden dönüyoruz?" sorusundan önce başka bir soruyu akla getiriyor: Neden hiç gitmedik? Teknoloji eksikliğinden değil. 1960''ların bilgisayarıyla gidilen yere bugünkülerle gidilemez miydi? Gidilmedi, çünkü Apollo''nun amacı Ay değildi. Amaç, Sovyetler Birliği''nden önce varmaktı. Bayrak dikildiğinde yarış bitti, yarış bitince para da bitti. Hedefi "birinci olmak" olan bir proje, birinci olduğu gün anlamını yitirir.

Bu kez farklı olduğu söyleniyor. İddiayı parça parça sınayalım.

Birinci fark hedefte. NASA''nın planı artık birkaç günlük ziyaretler değil, kalıcı bir üs. İlgi Ay''ın güney kutbuna çevrildi, çünkü orada güneş ışığını milyarlarca yıldır görmemiş kraterlerin içinde su buzu var. Su, içmekten fazlasıdır. Oksijene ve hidrojene ayrıldığında hem nefes hem roket yakıtı olur. Dünya''dan bir litre su götürmek servete mal olurken, orada bulunan su bir benzin istasyonu demek.

İkinci fark araçlarda. Apollo''yu devlet tasarladı, devlet işletti. Bugün iniş aracını SpaceX ve Blue Origin geliştiriyor, NASA ise hizmeti satın alıyor. Bu model daha ucuz, ama takvimi şirketlerin başarısına bağlıyor. Nitekim plan 2026''da değişti. Artemis III, Ay''a iniş yerine [Dünya yörüngesinde bir kenetlenme denemesine](https://aerospace.csis.org/artemis-rewritten-nasas-new-moon-plan-its-risks-and-whether-the-u-s-can-still-beat-china/) dönüştürüldü ve 2027''ye yerleştirildi. İlk iniş, Artemis IV ile [2028 başına](https://www.goodmorningamerica.com/news/story/nasa-after-artemis-ii-crew-completes-historic-moon-132000198) kaldı.

Bu değişikliği bir gerileme gibi okumak kolay. Bana olgunluk işareti gibi görünüyor. Bir güvenlik kurulu önceki takvimi fazla riskli buldu ve kurum onu dinledi. Challenger ve Columbia''da uyarılar vardı, dinlenmemişti. Ay''a iki yıl geç varmak, bir mürettebatı kaybedip yirmi yıl geç varmaktan iyidir.

Üçüncü fark ise farktan çok bir benzerlik: Yine bir yarış var. Çin, 2030''a kadar Ay''a insan indirmeyi hedefliyor ve şimdiye kadar takvimlerine büyük ölçüde uydu. Washington''da "Çin''den önce" cümlesi bütçe görüşmelerinin en ikna edici cümlesi. Tam da burada durup Apollo''nun dersini hatırlamak gerekir. Programı başlatan yarış, onu bitiren şey de olmuştu.

> Bir yere birinci varmak için gidenler geri döner. Kalanlar, orada yapılacak bir işi olanlardır.

O hâlde soru şu: Ay''da yapılacak iş var mı? Üç dürüst cevap var, bir de abartılmış cevap.

Abartılmış olan, helyum-3 madenciliği. Ay toprağındaki bu elementin geleceğin füzyon yakıtı olacağı yıllardır anlatılır. Ne var ki onu yakacak bir füzyon santrali yok, kolay olan füzyon bile henüz çözülmedi. Var olmayan bir motorun yakıtını çıkarmak için maden açılmaz.

Dürüst cevapların ilki bilim. Ay''ın arka yüzü, Dünya''nın radyo gürültüsünden korunan tek yakın yerdir. Oraya kurulacak bir radyo teleskop, evrenin ilk yıldızlardan önceki karanlık çağını dinleyebilir. Ay''ın yüzeyi ayrıca silinmemiş bir arşiv. Dünya''da rüzgârın ve suyun sildiği dört milyar yıllık çarpışma tarihi orada olduğu gibi duruyor.

İkincisi öğrenme. İnsan, Dünya''dan üç günlük uzaklıkta aylarca nasıl yaşanacağını bilmiyor. Ay tozu cam kırığı gibi keskin, akciğere ve contalara zarar veriyor. Geceler iki hafta sürüyor. Radyasyona karşı atmosfer yok. Bütün bunları Mars yolunda, geri dönüşün aylar sürdüğü bir yerde öğrenmek yerine, bir şey ters gittiğinde üç günde eve dönülebilen yerde öğrenmek akıllıca.

Üçüncüsü, ölçmesi en zor olanı. Apollo''dan geriye kalan en kalıcı şey taşlar değil, bir fotoğraftı. Ay ufkunun üzerinden yükselen küçük, mavi Dünya. Çevre hareketinin o yıllarda hız kazanmasında bu görüntünün payı olduğu sık söylenir. Kendimize uzaktan bakmanın bir değeri var ve bu değer hiçbir fizibilite raporuna sığmaz.

Peki bu yetiyor mu? "Ay ekonomisi" sözü, şimdilik büyük ölçüde devletlerin şirketlere ödediği paradan ibaret. Müşterisi devlet olan bir sektöre ekonomi demek için erken. Bu, kötü olduğu anlamına gelmez. Havacılık da posta taşımacılığı için devletin verdiği sözleşmelerle ayağa kalktı. Ama bir gün, devlet desteği azaldığında ayakta kalan bir iş olup olmadığını dürüstçe sormak gerekir.

Bir tahminle bitirelim. Bu kez farklı olup olmayacağını Ay''a inen ilk insan değil, üçüncü bütçe kesintisinden sonra hâlâ gönderilen ikmal kargosu gösterecek. Apollo''nun başarısı varmaktı, Artemis''in başarısı sıkıcı olmak olacak. Ay''a gidişin gazetelerin iç sayfalarına düştüğü gün, gerçekten dönmüş olacağız.
', now() - interval '7 seconds'),
  ('suyun-jeopolitigi', 'Suyun jeopolitiği: yeni yüzyılın petrolü mü?', 'Su için petrol benzetmesi kulağa etkileyici geliyor, ama yanıltıcı. Petrolün yerine başka bir şey konabilir. Suyun yerine konacak hiçbir şey yok.', 'Çevre', 'enes-oguz', '2026-12-27', 3, 'Kişi başına düşen su', 'media/suyun-jeopolitigi.jpg', 'Sınır çizgisiyle ikiye bölünmüş, bir yanı dolu bir yanı çatlamış nehir yatağı', 'published', false, false, '"Yirmi birinci yüzyılın savaşları su için yapılacak." Bu cümle otuz yıldır söyleniyor ve hâlâ bekleniyor. Oysa beklerken gözden kaçırdığımız bir şey var: Suyla ilgili şiddet zaten patladı, yalnızca beklediğimiz yerde değil. ABD''deki Pacific Institute, 2000 yılında dünyada 24 olay saymıştı. 2024''te [420](https://pacinst.org/announcement/pacific-institute-analysis-finds-surge-in-reported-water-related-violence/). Bu olayların çoğu ordular arasında değil, [ülkelerin kendi içinde](https://www.stimson.org/2026/you-cant-step-into-the-same-river-twice-ahead-of-the-un-water-conference-threats-to-water-have-changed/) yaşandı. Kuyu başında, kanal kenarında, tankerin önünde.

Kategoriler de öğretici. 2024''teki olayların yüzde 61''i su altyapısına saldırıydı. Yani su, uğruna savaşılan bir ödülden çok, savaşın içinde vurulan bir hedef. Bir şehri teslim almak için artık surları yıkmak gerekmiyor. Arıtma tesisini durdurmak yetiyor.

Bu yüzden "suyun petrole dönüşmesi" benzetmesi beni ikna etmiyor. Petrol taşınır, depolanır, borsada satılır. Biri satmazsa başkasından alınır, fiyatı yükselirse yerine başka bir enerji konur. Su ise ağırdır, uzağa taşınması pahalıdır ve yerine konacak hiçbir şey yoktur. En önemlisi, akar. Petrol kimin toprağının altındaysa onundur. Nehir ise bir ülkeden doğar, ikincisinden geçer, üçüncüsünde denize dökülür. Petrol sahiplik sorunudur, su komşuluk sorunu.

> Petrolü olan ülke zengin olur. Nehrin yukarısındaki ülke ise yalnızca sorumlu olur.

İndus Nehri bu komşuluğun kırılganlığını gösteriyor. Hindistan ile Pakistan arasındaki 1960 tarihli antlaşma üç savaştan sağ çıktı. Nisan 2025''te Keşmir''deki saldırının ardından Hindistan [antlaşmayı askıya aldı](https://www.stimson.org/2026/you-cant-step-into-the-same-river-twice-ahead-of-the-un-water-conference-threats-to-water-have-changed/). Suyu tamamen kesmesi, elindeki barajlarla mümkün değil. Ama suyun ne zaman geleceğini değiştirebilir. Ekim haftasında iki hafta geciken su, hiç gelmemiş su kadar yıkıcı olabilir. Ayrıca antlaşmayla birlikte, savaşlarda bile işleyen veri paylaşımı ve düzenli görüşme de durdu. Kaybedilen yalnızca bir belge değil, sel gelmeden önce çalan bir telefondu.

Türkiye bu denklemin iki yanında birden duruyor. Fırat ve Dicle''de yukarıdaki ülke, Meriç''te ve Asi''de aşağıdaki ülke. Üstelik sanıldığı gibi su zengini değil. Kişi başına düşen yıllık kullanılabilir su [yaklaşık 1.301 metreküp](https://www.turkiyegazetesi.com.tr/ekonomi/kisi-basina-yillik-1301-metrekup-su-dusuyor-25-hidrolojik-havzada-master-planlari-gun-1794022). Su stresi eşiği sayılan 1.700 metreküpün oldukça altında. Aşağıdaki motor bu sayının nereden geldiğini ve hangi yöne gidebileceğini gösteriyor.

[[motor:su-payi]]

Birleşmiş Milletler Üniversitesi''nin Ocak 2026 tarihli raporu, durumu anlatmak için kriz sözcüğünü yetersiz buldu ve yerine [iflas](https://unu.edu/inweh/news/world-enters-era-of-global-water-bankruptcy) dedi. Fark önemli. Krizde nakit sıkışır, sonra düzelir. İflasta ana sermaye tükenmiştir. Büyük yer altı su kaynaklarının yüzde 70''i uzun vadede azalıyor. Bunların bir kısmı buzul çağından kalma ve bizim takvimimizde yenilenmiyor. Yılda dört milyar insan, en az bir ay ağır su kıtlığı yaşıyor. Yağmuru hesaptaki maaş, yer altı suyunu birikim gibi düşünün. Dünya uzun süredir maaşıyla değil, birikimiyle yaşıyor.

İflas benzetmesinin güçlü yanı, çözümü de tarif etmesi. İflas eden kişiye "Daha çok borç bul" denmez. Önce hesaplar açılır, sonra kimin ne kadar alacağı yeniden konuşulur. Suda bunun karşılığı ölçmektir. Pek çok ülkede kaç kuyu olduğu, her birinden ne kadar su çekildiği bilinmiyor. Ölçülmeyen su bedavadır, bedava olan da biter.

İkinci adım, suyun en çok nereye gittiğine bakmaktır. Dünyada çekilen tatlı suyun yaklaşık yüzde 70''ini tarım kullanıyor. Dişimizi fırçalarken musluğu kapatmak iyi bir alışkanlık, ama bir ülkenin su bilançosunu banyo değil, tarla belirler. Kurak bir ovada suya doymayan bir ürün yetiştirmek, suyu başka bir ülkeye çuvalla göndermektir. Çiftçiyi suçlamak kolay. Oysa çiftçi, desteğin ve alım fiyatının gösterdiği ürünü ekiyor. Su politikası çoğu zaman Su İşleri''nde değil, tarım desteklerinin yazıldığı masada yapılır.

Üçüncü adım komşulukla ilgili. Ortak nehirlerde ülkeler genellikle suyu paylaşmayı konuşur: Bana şu kadar, sana bu kadar. Bu, birinin kazandığını ötekinin kaybettiği bir masadır. Daha işleyen yöntem, suyun kendisini değil faydasını paylaşmaktır. Yukarıdaki ülke serin ve derin vadilerde enerji üretir, aşağıdaki ülke düz ovada tarım yapar, elektrik ile gıda takas edilir. Senegal Nehri''nde kıyıdaş ülkeler barajlara ortak sahip oldu. Ortak malı olan komşular, birbirinin barajını bombalamaz.

Benzetmeyi değiştirelim. Su yeni petrol değil. Petrol gibi düşünürsek onu ele geçirmeye çalışırız ve yüzyılı kavgayla geçiririz. Su, daha çok ortak bir çatıya benzer. Üst kattaki delik açarsa alt kattaki ıslanır, alt kattaki kolonu keserse üst kattaki düşer. Kimse o çatıyı alıp götüremez.

Yüzyılın su savaşlarını önlemek isteyenlerin orduya değil, sıkıcı şeylere ihtiyacı var: ortak ölçüm istasyonlarına, açık veriye, kuyu sayaçlarına ve kötü günlerde bile açılan bir telefona. Savaşlar çoğu zaman su bittiği için değil, konuşma bittiği için çıkar.
', now() - interval '8 seconds'),
  ('kuculen-nufuslar', 'Küçülen nüfuslar çağı', 'Türkiye''de doğurganlık hızı 1,42''ye indi. İki yüz yıldır büyümeye göre kurulan dünya, ilk kez azalmayı yönetmeyi öğrenmek zorunda.', 'Toplum', 'enes-oguz', '2026-12-27', 3, 'Yüz kişinin torunları', 'media/kuculen-nufuslar.jpg', 'Kuşaktan kuşağa küçülen insan figürlerinden oluşan ters bir piramit', 'published', true, false, '2025''te Türkiye''de [895.374 bebek doğdu](https://www.alomaliye.com/2026/05/21/dogurganlik-hizi-2025te-1-42ye-geriledi/). Kadın başına düşen çocuk sayısı 1,42 oldu. 2001''de bu sayı 2,38''di. Nüfusun göç olmadan kendini yenileyebilmesi için gereken düzey ise 2,1. Bartın''da 1,09, İzmir''de 1,10. Bu rakamlar uzun süre Avrupa''nın sorunu diye anlattığımız düzeyin altında. Avrupa Birliği ortalaması 1,34, yani arada artık neredeyse fark yok.

Bir çeyrek yüzyıl önce dünyanın korkusu tersineydi: Nüfus patlaması, kıtlık, tükenen kaynaklar. Şimdi Birleşmiş Milletler, dünya nüfusunun 2080''lerin ortasında 10,3 milyar civarında [zirveye ulaşıp düşmeye başlamasını](https://news.un.org/en/story/2024/07/1151971) bekliyor. 63 ülke ve bölge zirveyi çoktan geçti. Aralarında Çin, Almanya, Japonya ve Rusya var. Ülkelerin yarıdan fazlasında doğurganlık yenilenme düzeyinin altında.

Üslü büyümeyi anlamakta zorlandığımız gibi üslü küçülmeyi de anlamakta zorlanıyoruz. Doğurganlık 1,42''de kalırsa her kuşak bir öncekinin yaklaşık üçte ikisi kadar olur. Yüz kişilik bir kuşağın çocukları altmış sekiz, torunları kırk altı kişidir. Aşağıdaki motorda bunu istediğiniz ülkenin değeriyle deneyin.

[[motor:kusaklar]]

Nedenler konuşulurken parmak genellikle gençlere, özellikle de kadınlara çevrilir: Bencil oldular, rahatlarına düşkünler. Bu açıklama hem kaba hem yanlış. Birçok ülkedeki araştırmalar, insanların istediklerinden daha az çocuk sahibi olduğunu gösteriyor. Aradaki boşluğu dolduran şey, kira, güvencesiz iş, pahalı kreş, uzun mesai ve geleceğe duyulan güvensizlik. Çocuk yapmak, geleceğe yazılmış bir çektir. Karşılığı olduğuna inanılmayan çek yazılmaz.

> Doğum oranı, bir toplumun geleceğe verdiği güven oyudur.

Bu yüzden devletlerin en çok sevdiği araç, yani para yardımı, tek başına çoğunlukla hayal kırıklığı yaratıyor. Güney Kore yıllarca büyük bütçeler ayırdı, yine de doğurganlık 2023''te 0,72''ye indi. Sonraki iki yılda toparlanarak [0,80''e çıktı](https://www.koreatimes.co.kr/economy/20260225/no-of-newborns-hits-4-year-high-in-2025). Bu artış sevindirici, ama 0,80 hâlâ her kuşağın yarıdan çok küçülmesi demek. Bebek başına ikramiye vermek, bir evin çatısı akarken misafire çiçek almaya benzer. Kibar, ama asıl sorun o değil.

Peki ne işe yarıyor? Kesin bir reçete yok, bunu dürüstçe söylemek gerek. Yine de deneyimler bir yönü gösteriyor. Annelik ile meslek arasında seçim yapmaya zorlanmayan kadınların bulunduğu, babaların gerçekten izin kullandığı, kreşin hak sayıldığı ülkelerde düşüş daha geç ve daha yavaş geldi. Ama oralarda bile durmadı. İskandinav ülkelerinde de doğurganlık son yıllarda belirgin biçimde geriledi. Demek ki iyi politika düşüşü yumuşatabilir, tersine çevirmesi ise garanti değil.

O zaman ikinci soruya geçmek gerekir ve bu yazı asıl onunla ilgili: Küçüleceksek, iyi küçülmek mümkün mü?

İki yüz yıldır neredeyse bütün kurumlarımız büyüme varsayımıyla çalışıyor. Emeklilik, gençlerin yaşlılardan çok olacağını varsayar. Konut piyasası, her evin bir alıcısı olacağını. Belediye, gelecek yıl daha çok vergi toplayacağını. Üniversite, daha çok öğrenci geleceğini. Nüfus küçüldüğünde bunların her biri ayrı ayrı bozulmaz, aynı anda bozulur.

En görünür sonuç kasabalarda yaşanacak. Nüfus eşit biçimde azalmaz. Gençler büyük kente gider, küçük yer iki kat hızla boşalır. Önce lise kapanır, sonra banka şubesi, sonra eczane. Eczanesi kapanan kasabada yaşlı da kalamaz. Japonya''da milyonlarca ev sahipsiz ya da boş duruyor. Bu dağılmaya karşı iki yol var. Ya her yerleşimi korur gibi yapıp hepsini yavaş yavaş soldururuz ya da hangi merkezlerin güçlendirileceğine açıkça karar verip hastaneyi, okulu, ulaşımı orada toplarız. İkincisi acı bir konuşma ister. Birincisi ise acıyı konuşmadan yaşatır.

Küçülmenin iyi yanlarını da saklamamak gerekir. Daha az kalabalık okullarda her çocuğa daha çok emek verilebilir. Tarım toprağına, suya, ormana binen yük hafifleyebilir. İşgücü kıtlaştığında emek değerlenir. On dördüncü yüzyılda Avrupa''nın nüfusu vebayla çöktüğünde, hayatta kalan köylülerin pazarlık gücü artmıştı. Bugünkü küçülmenin farkı, bunun bir felaketle değil, milyonlarca kişisel kararla geliyor olması. Yani hazırlanacak vaktimiz var.

Hazırlık şurada başlıyor: Büyümeyi başarı, küçülmeyi yenilgi sayan dilden vazgeçmek. Bir ülkenin gücünü nüfusuyla ölçen siyaset, kadınlara "Kaç tane?" diye sorar. İnsanlarının nasıl yaşadığıyla ölçen siyaset ise "Neye ihtiyacın var?" diye sorar. İkinci soruyu ciddiye alan bir ülkede belki daha çok çocuk doğar. Doğmasa bile, doğanlar daha iyi bir yerde büyür.

İşe her büyük kamu yatırımına tek bir soru ekleyerek başlayabiliriz: "Bu proje, elli yıl sonra nüfus üçte bir azaldığında da işe yarayacak mı?" Yeni havalimanı, yeni şehir, yeni emeklilik vaadi bu sorudan geçsin. Küçülen nüfuslar çağı bir kıyamet değil, bir terzi işi. Elbiseyi sökmeden, yeni bedene göre daraltmayı öğreneceğiz. Bunu yapmazsak bol gelen elbise ayağımıza dolanacak.
', now() - interval '9 seconds'),
  ('uzmanlik-neye-yarar', 'Yapay zekâ çağında uzmanlık neye yarar?', 'Yapay zekâ destekli çalışan deneyimli hekimler, destek kesilince eskisinden daha az lezyon buldu. Uzmanlık artık bilmekten çok, bilmeyi kaybetmemekle ilgili.', 'Teknoloji', 'enes-oguz', '2026-12-27', 3, 'Kaç hata gözden kaçar?', 'media/uzmanlik-neye-yarar.jpg', 'Büyük bir büyüteç altında tek bir hatalı kareyi gösteren düzenli kareler ızgarası', 'published', false, false, 'Polonya''da dört merkezde, her biri iki binden fazla kolonoskopi yapmış on dokuz hekim izlendi. Yapay zekâ destekli görüntüleme çalışmaya girmeden önce, hekimler destek almadan yaptıkları incelemelerin yüzde 28,4''ünde kansere dönüşebilecek lezyonları buluyordu. Yapay zekâyı düzenli kullanmaya başladıktan sonra, [desteğin kapalı olduğu incelemelerde bu oran yüzde 22,4''e düştü](https://ascopost.com/news/august-2025/routine-ai-assistance-may-lead-to-loss-of-skills-in-endoscopists-study-shows/).

Çalışma gözleme dayanıyor ve başka etkenler de rol oynamış olabilir, bunu araştırmacıların kendileri de söylüyor. Yine de sonuç, yapay zekâ tartışmasında pek sorulmayan bir soruyu masaya getiriyor. Hep "Makine uzmanın yerini alır mı?" diye sorduk. Belki daha yakın tehlike, makinenin uzmanın yerini almadan onu köreltmesi.

Uzmanlığı uzun süre bir depo gibi düşündük. Hukukçu kanunları, hekim hastalıkları, mühendis formülleri bilirdi. Bu depo değerliydi, çünkü içine girmek yıllar alıyordu. Bugün deponun kapısı ardına kadar açık. Herhangi biri, herhangi bir konuda, düzgün cümlelerle yazılmış bir uzman görüşüne birkaç saniyede ulaşabiliyor. Eğer uzmanlık yalnızca bilgi birikimiyse değeri hızla düşüyor demektir.

Ama uzmanlık hiçbir zaman yalnızca bu değildi. İyi bir ustayı acemiden ayıran şey, kitaptaki cevabı bilmesinden çok, karşısındaki durumun kitaba uymadığını sezmesidir. Hekim, bütün değerler normalken hastanın yüzündeki bir şeyden rahatsız olur. Editör, kusursuz bir metinde yanlış yere konmuş bir özgüven duyar. Bu bir tür itiraz yeteneğidir ve tam da yapay zekânın en zayıf olduğu yere denk gelir: Makine yanıldığında da yanılmadığı zamanki kadar akıcı konuşur.

> Acemi cevap arar. Uzman, elindeki cevaba neden inanmaması gerektiğini arar.

Bu durumda uzmanın işi üretmekten denetlemeye kayıyor. Aşağıdaki motor bunun sayılarını gösteriyor. Yapay zekâ ne kadar isabetli olursa olsun, geriye kalan hataları birinin yakalaması gerekir. İsabet yüzde 95''ten yüzde 99''a çıktığında işin bittiğini düşünmek kolaydır. Oysa denetleyenin dikkati aynı anda düşüyorsa, gözden kaçan hata sayısı sandığınız kadar azalmaz.

[[motor:denetim]]

Burada acı bir döngü var. Hataları yakalayabilmek için işi bilmek gerekir. İşi bilmek için onu defalarca elle yapmış olmak gerekir. Ama yapay zekâ tam da o tekrarları, yani genç avukatın taradığı sıkıcı sözleşmeleri, genç yazılımcının düzelttiği küçük hataları, asistan hekimin baktığı yüzlerce sıradan filmi üstleniyor. Bugünün uzmanları, yarının uzmanlarını yetiştiren basamakları verimlilik adına söküyor.

Şirket açısından bu karar her seferinde mantıklı görünür. Deneyimli bir çalışan, yanına verilen yapay zekâyla üç acemi kadar iş çıkarıyorsa acemiye neden maaş ödensin? Ancak herkes aynı hesabı yaptığında on yıl sonra denetleyecek kimse kalmaz. Ekonomistlerin ortak mera sorunu dediği şey, burada otlak yerine ustalıkla yaşanıyor: Herkes hazır yetişmiş uzmanı kullanmak istiyor, kimse yenisini yetiştirmenin bedelini üstlenmek istemiyor.

Havacılık bu sorunla çok önce karşılaştı. Otomatik pilot uçuşun büyük bölümünü üstlenince pilotların elle uçma becerisi zayıflamaya başladı. Çözüm otomatik pilotu sökmek değildi. Pilotların simülatörde ve belirli uçuşlarda elle uçmayı düzenli olarak sürdürmesi beklendi. Yani beceri, kullanılmasa bile bakımı yapılan bir altyapı sayıldı.

Aynı ilkeyi başka mesleklere taşımak zor değil. Hastaneler, hekimlerin belirli bir oranda desteksiz inceleme yapmasını ve sonuçlarının izlenmesini kural hâline getirebilir. Hukuk büroları genç avukatlara, yapay zekânın hazırladığı metni görmeden önce kendi taslaklarını yazdırabilir. Okullar, öğrencinin cevabı bulmasını değil, akıcı ama yanlış bir cevabın nerede bozulduğunu göstermesini ödüllendirebilir. Bunların hiçbiri teknolojiye karşı değildir. Tersine, teknolojiyi güvenle kullanabilmenin ön koşuludur.

Uzmanlık çağının bittiğini söyleyenler, uzmanı bir cevap makinesi sanıyor. Daha iyi bir cevap makinesi geldiğine göre eskisinin emekli olması gerektiğini düşünüyorlar. Oysa cevabın bol, akıcı ve ucuz olduğu bir dünyada kıt olan şey cevap değildir. Kıt olan, bir cevabın altına adını yazabilecek kadar emin olmak ve gerektiğinde "Bu yanlış" diyebilmektir.

Buradan bir ilke çıkarmak mümkün. Yapay zekâya devredilen her işte, o işi makinesiz yapabilen insanların sayısı ve becerisi de ölçülmelidir. Bir kurum verimlilik kazancını raporlayıp beceri kaybını raporlamıyorsa bilançosunun yarısını saklıyor demektir. Uzmanlık artık doldurulan bir depo değil, çalıştırılmazsa eriyen bir kastır. Neye yaradığını, ancak ihtiyaç duyduğumuz gün yerinde bulamadığımızda anlamak pahalı bir öğrenme yolu olur.
', now() - interval '10 seconds'),
  ('nukleerin-donusu', 'Nükleerin sessiz dönüşü', 'Nükleer santraller 2025''te tarihin en yüksek üretimine ulaştı, ama dünya elektriğindeki payları yarı yarıya düştü. Geri dönen şey teknoloji mi, yoksa sabır mı?', 'Enerji', 'enes-oguz', '2026-12-27', 3, 'Nükleer elektriğin maliyeti', 'media/nukleerin-donusu.jpg', 'Gece göğü altında tek bir ışığı yanan soğutma kuleleri', 'published', false, false, '2025''te dünyadaki nükleer santraller [2.702 teravatsaat elektrik üretti](https://world-nuclear.org/our-association/publications/world-nuclear-outlook-report/global-highlights-for-2025-world-nuclear-outlook-report-2026). Bu, tarihin en yüksek rakamı ve üst üste ikinci yıl rekor kırıldı. Aynı raporda ikinci bir sayı daha var: Nükleerin dünya elektriğindeki payı yüzde 9. Doksanlı yılların ortasında yaklaşık yüzde 17''ydi.

Yani nükleer aynı anda hem zirvede hem gerilemiş durumda. Bu çelişki, son yıllarda sıkça duyduğumuz "nükleer rönesans" sözünü dikkatle okumayı gerektiriyor.

Dönüşün nedenleri gerçek. Rusya''nın Ukrayna''yı işgalinden sonra enerji güvenliği, çevre bakanlıklarının değil savunma bakanlıklarının konusu oldu. Veri merkezleri, gece gündüz kesilmeyen elektrik arıyor. Rüzgâr ve güneş ucuzladı, ama şebeke işletmecileri rüzgârsız kış akşamlarında neye güveneceklerini soruyor. Üstelik nükleer, birim elektrik başına en düşük karbon salan kaynaklar arasında. On yıl önce kapanış tarihi konuşulan reaktörlerin bugün ömrü uzatılıyor.

Ama santraller konuşmayla değil betonla kurulur ve betonun haritası çok şey anlatıyor. Uluslararası Enerji Ajansı''na göre 2025''te inşaatına başlanan on reaktörün [dokuzu Çin''de, biri Rusya''da](https://www.iea.org/reports/global-energy-review-2026/technology-nuclear). Son on yılda temeli atılan reaktörlerin yüzde 94''ü Çin ya da Rus tasarımı. Batı''da nükleerin dönüşü büyük ölçüde bir niyet, Doğu''da ise bir takvim.

Aradaki farkı açıklayan şey fizik değil, finansman. Nükleer santral, yakıtı ucuz, kendisi pahalı bir makinedir. Paranın neredeyse tamamı ilk kilovatsaat üretilmeden harcanır ve bu para yıllarca faiz biriktirir. Aşağıdaki motorda aynı santrali farklı faiz ve inşaat süreleriyle kurun. Altı yılda, yüzde 2 faizle biten santral ile on iki yılda, yüzde 8 faizle biten santral aynı reaktörü kullanır, ama bambaşka fiyatlara elektrik satar.

[[motor:nukleer]]

ABD''nin Georgia eyaletindeki Vogtle santrali bu hesabın acı örneği. İki yeni ünite 14 milyar dolara bitecekti, [36,8 milyar dolara ve yedi yıl gecikmeyle](https://insideclimatenews.org/news/10052026/plant-vogtle-nuclear-debate-two-years-after-completion/) tamamlandı. Reaktörler çalışıyor ve temiz elektrik üretiyor. Fakat hiçbir şirket o faturaya bakıp heyecanlanmıyor.

> Nükleerin asıl yakıtı uranyum değil, ucuz ve sabırlı paradır.

Türkiye bu hikâyeyi kendi kıyısında yaşıyor. Akkuyu''da ilk ünitenin 2023''te devreye girmesi hedeflenmişti. Aralık 2026 sonunda Rosatom, ilk ünitede [birkaç gün içinde fiziksel başlatma aşamasına geçileceğini](https://www.ntv.com.tr/dunya/rosatom-akkuyu-ngsnin-ilk-unitesinde-fiziksel-baslatma-asamasina-gecilecek-1757093) duyurdu. Enerji Bakanı ise ilk elektriğin [2027''de üretileceğini](https://www.gazetebirlik.com/ekonomi/akkuyuda-kritik-asamaya-geciliyor-ilk-elektrik-2027de-uretilecek/1131401) söyledi. Akkuyu''nun modeli de öğretici: Santrali Rusya finanse ediyor, inşa ediyor ve işletiyor. Böylece sermaye sorunu çözülüyor, ama yerine başka bir soru geliyor. Altmış yıl çalışacak bir santralle ithal doğal gaz bağımlılığını azaltırken, yeni ve daha uzun bir bağımlılık mı kuruyorsunuz?

Bu soru nükleere karşı bir itiraz değil, nükleeri ciddiye almanın gereği. Bir santral kararı, kararı veren hükümetten, hatta çoğu zaman kararı eleştiren gazeteciden daha uzun yaşar. Yakıtın nereden geleceği, atığın nereye konacağı, söküm parasının kimde duracağı baştan yazılmalıdır.

Küçük modüler reaktörler bu denklemi değiştirebilir mi? Fikir çekici: Şantiyede dev bir katedral yerine fabrikada seri üretim. Ancak seri üretimin ucuzluğu, seri kurulduktan sonra gelir. İlk örnekler pahalı olur ve birinin o ilk pahalı örnekleri satın alması gerekir. Bugün dünyada karada çalışan küçük modüler reaktör sayısı bir elin parmaklarını geçmiyor. Vaat, henüz kanıt değil.

Nükleer tartışması uzun zamandır iki inanç arasında gidip geliyor. Bir taraf onu yalnızca kazalarla, diğer taraf yalnızca mucizelerle anlatıyor. Oysa elimizde yetmiş yıllık veri var ve veri daha sıkıcı bir şey söylüyor: Bu teknoloji çalışıyor. Zor olan, onu zamanında ve bütçesinde kurabilen bir toplum olmak. Bunu başaranlar aynı tasarımı tekrar tekrar inşa eden, ustalarını dağıtmayan ve kuralları şantiyenin ortasında değiştirmeyen ülkeler. Yirmi yılda bir reaktör yapan ülke, her seferinde sıfırdan öğrenir ve her seferinde şaşırır.

Bu yüzden nükleerin gerçekten geri dönüp dönmediğini anlamak için açılış törenlerine bakmak yanıltıcı olur. Bakılacak gösterge ikinci santraldir. Birinci santral siyasi iradeyle kurulabilir. İkincisi ancak kurumsal hafızayla, eğitilmiş kaynakçılarla, bağımsız bir denetim kurumuyla ve sözünü tutan bir finansman düzeniyle kurulur.

Kısacası nükleer enerji bir teknoloji tercihi olmaktan önce bir devlet kapasitesi sınavıdır. Bir ülkenin nükleere hazır olup olmadığını fizikçilerine değil, ihale dosyalarına, denetçilerinin bağımsızlığına ve en son hangi büyük projeyi zamanında bitirdiğine bakarak anlarsınız. Sessiz dönüşün gürültülü bir hayal kırıklığına dönüşmemesi, reaktörün kalbinden çok bu sıkıcı ayrıntılara bağlı.
', now() - interval '11 seconds'),
  ('karbonu-kim-odeyecek', 'Karbonu geri toplamak mümkün, peki kim ödeyecek?', 'Havadan karbon toplama sektörünün siparişlerinin yaklaşık yüzde 80''i tek bir şirkete aitti. O şirket duraklayınca, sektörün aslında bir piyasa olmadığı ortaya çıktı.', 'Çevre', 'enes-oguz', '2026-12-27', 3, 'Karbonun faturası', 'media/karbonu-kim-odeyecek.jpg', 'Havadaki noktacıkları içine çeken dev vantilatör sırası ve yer altına inen borular', 'published', false, false, 'Nisan 2026''da karbon giderme sektörü tek bir haberle sarsıldı: Microsoft''un yeni alımlarını durdurduğu yazıldı. Şirket programı bitirmediğini, yalnızca hızını ayarlayabileceğini söyledi. Ama haberin içindeki bir ayrıntı, haberin kendisinden daha önemliydi. O güne kadar sözleşmeye bağlanmış karbon giderme işinin [yaklaşık yüzde 80''ini tek başına Microsoft satın almıştı](https://www.technologyreview.com/2026/04/16/1135928/carbon-removal-microsoft/amp/).

Bir sektörün müşterilerinin beşte dördü tek bir şirketse, orada bir piyasa yoktur. Orada cömert bir müşteri vardır. Bu yazı, karbonu geri toplamanın teknik zorluğunu değil, bu rahatsız edici gerçeği konu alıyor.

Önce ihtiyacın büyüklüğü. Emisyonları hızla azaltsak bile çimento, uçak ve tarım gibi alanlardan bir miktar karbon salınmaya devam edecek. Üstelik havada zaten birikmiş olan karbon kendiliğinden kaybolmuyor. Bu yüzden iklim hedeflerinin neredeyse tamamı, bir miktar karbonu geri toplamayı varsayar. 2026''da yayımlanan kapsamlı bir değerlendirmeye göre bugün yılda [2,2 milyar ton karbondioksit](https://www.carbonbrief.org/qa-the-current-state-of-carbon-dioxide-removal-around-the-world/) gideriliyor. Isınmayı yüzyıl sonunda 1,5 dereceye döndüren bir yolda, 2050''de bu miktarın dört katına çıkması gerekiyor.

Bugünkü giderimin yüzde 99,9''u ağaç ve toprak gibi bildiğimiz yöntemlerle yapılıyor. Havadan doğrudan yakalama, biyokömür gibi yeni yöntemlerin toplamı ise yılda yaklaşık 2 milyon ton. Yani gereksinimin binde biri bile değil.

Neden yalnızca ağaç dikmiyoruz? Ağaç dikmek ucuz, tonu 5 ila 53 dolar arasında. Ama ağaç yanar, kurur, kesilir. Fosil yakıttan çıkan karbon, milyonlarca yıl yer altında kilitli kalmıştı. Onu kırk yıl sonra yanabilecek bir ormanla dengelemek, uzun vadeli bir borcu kısa vadeli çekle ödemeye benzer. Havadan yakalayıp kayaya hapsetmek ise kalıcı, ama en pahalı yöntemlerden biri. Aşağıdaki motorda kaç ton toplamak istediğinizi ve ton başına ne ödeyeceğinizi seçin, sonra faturaya bakın.

[[motor:karbon]]

> Karbonu havaya bırakmak bedava olduğu sürece, geri toplamak hep hayır işi olarak kalacak.

Çöp toplama hizmetini düşünün. Belediye çöpü, komşunuz çevreye duyarlı olduğu için toplamaz. Toplar, çünkü bu bir kamu hizmetidir ve vergisini hepimiz öderiz. Karbon giderme de satılacak bir mal değil, bir atık hizmetidir. Satın alan kişi eline hiçbir şey almaz. Faydası bütün dünyaya, eşit olarak dağılır. İktisatçılar buna kamusal mal der ve kamusal malların gönüllü ödemelerle yeterince üretilemediğini çok uzun zamandır biliriz.

O hâlde faturayı kime keseceğiz? Üç adayımız var.

Birincisi, bugün salanlar. Her ton karbon için, onu geri toplamanın gerçek maliyetine yaklaşan bir bedel alınabilir. Bu, en adil görünen ve ekonomide en iyi çalışan yol. Zorluğu siyasi: Benzin fiyatında görünen her kuruş, seçim gecesi geri döner.

İkincisi, geçmişte salanlar. Havadaki fazla karbonun büyük bölümü, erken sanayileşen ülkelerin bacalarından çıktı. O bacaların kurduğu zenginlik hâlâ o ülkelerde duruyor. Bangladeş''teki bir çiftçiden bu birikimin temizlik parasını istemek savunulamaz. Ama bugün Almanya''da ya da ABD''de vergi ödeyen biri de "Ben o kömürü yakmadım" diyecektir. Miras yalnızca serveti değil, borcu da kapsar. Bunu bireyler için kabul ediyor, ülkeler için konuşmaktan kaçınıyoruz.

Üçüncüsü, çıkaranlar. Petrol, gaz ve kömür çıkaran şirketlere, yeryüzüne çıkardıkları karbonun giderek artan bir oranını yer altına geri koyma yükümlülüğü getirilebilir. İlk yıl yüzde bir, sonra beş, sonra on. Bu fikrin güzelliği sadeliğinde: Elektronik üreticisinden eski buzdolabını geri almasını nasıl istiyorsak, karbon üreticisinden de karbonunu geri almasını isteriz.

Bu üç yolun hiçbiri tek başına yetmez, ama hepsinin ortak yanı, ödemeyi gönüllülükten çıkarıp kurala bağlamasıdır. Sektörün ihtiyacı olan şey, bir teknoloji devinin iyi niyetinden önce, on yıl sonra da alıcısı olacağını bilmektir. Rüzgâr ve güneş de böyle ucuzladı. İlk alıcılar pahalı elektriği sevdikleri için değil, devletler uzun süreli alım garantisi verdiği için.

Bir uyarı da gerekiyor. Karbon toplama, en kolay biçimde bahaneye dönüşebilecek fikirlerden biridir. "Nasılsa ileride geri toplarız" cümlesi, bugün azaltmamanın en şık gerekçesidir. Oysa salmamak her zaman toplamaktan ucuzdur. Dökülen sütü silmek, sütü dökmemekten daha iyi bir plan değildir. Bu yüzden azaltma hedefleri ile giderme hedefleri ayrı ayrı yazılmalı, biri diğerinin yerine sayılmamalıdır.

Mühendisler kendi sorularını büyük ölçüde yanıtladı: Evet, karbon havadan geri toplanabilir. Sıradaki soru mühendislere değil, bize ait. Bir nesil, kendisinin tam göremeyeceği bir temizliğin parasını ödemeyi kabul eder mi? Bugünkü sipariş listesi, bu soruya şimdilik tek bir şirketin cevap verdiğini gösteriyordu. Artık o da kararsız.
', now() - interval '12 seconds'),
  ('tasarlanmis-canlilar', 'Tasarlanmış canlılar ve yeni bir sanayi', 'Yapay zekâ, laboratuvarda gerçekten çoğalan virüsler tasarladı. Canlıyı üretim hattına çevirmek ise beklenenden çok daha zor çıktı.', 'Bilim', 'enes-oguz', '2026-12-27', 3, '', 'media/tasarlanmis-canlilar.jpg', 'İçinde küçük bir fabrika taşıyan yuvarlak bir hücre', 'published', false, false, '1982''den beri dünyadaki pek çok diyabet hastası, insülinini genetiği değiştirilmiş mikroplardan alıyor. O yıl onaylanan [insan insülini](https://nsf.gov/impacts/rdna-insulin), insandan alınan bir tarifin bakteriye okutulmasıyla üretilmişti. Öncesinde insülin, mezbahalardan toplanan domuz ve sığır pankreaslarından elde edilirdi. Kimse bu değişime "tasarlanmış canlılar çağı" demedi. Hastalar iğnelerini yaptı, hayat sürdü. Bir teknolojinin başarısının en iyi işareti belki de budur: sıradanlaşması.

Kırk yılı aşkın süre sonra sahne değişti. 2025''te Arc Enstitüsü ve Stanford''dan araştırmacılar, DNA dizileriyle eğitilmiş bir yapay zekâya yalnızca bakterilere bulaşan küçük bir virüsün yeni sürümlerini yazdırdı. [Denenen 285 tasarımdan 16''sı](https://arcinstitute.org/news/hie-king-first-synthetic-phage) çalıştı, yani bakteriyi enfekte edip çoğaldı. Bu virüsler doğada yoktu. Biyoloji ilk kez okunan ve düzeltilen bir metin olmaktan çıkıp, baştan yazılan bir metin oldu.

Bu iki olay arasına sıkışan kırk yılda büyük bir hayal kuruldu: Hücre küçük bir fabrikadır, DNA yazılımdır, öyleyse canlıyı programlayan her şeyi üretebilir. Yakıt, plastik, ilaç, ipek, et. Hayalin sembol şirketi Ginkgo Bioworks, 2021''de yaklaşık 17 milyar dolar değerle borsaya açıldı. 2024''e gelindiğinde hissesi [yüzde 95''ten fazla değer kaybetmişti](https://pdpspectra.com/blog/synthetic-biology-platforms-2026).

Benzetme nerede kırıldı? Yazılım kopyalandığında aynı kalır. Hücre ise kopyalandığında değişir. Ona ürettirdiğiniz madde, hücrenin kendi işine yaramaz, hatta çoğu zaman yüktür. Milyarlarca bölünme içinde bu yükten kurtulan bir mutant ortaya çıkar, daha hızlı çoğalır ve tankı ele geçirir. Fabrikanızın makineleri, çalışmayı bırakan makinelerin lehine evrimleşir. Hiçbir yazılımcı, kodunun geceleyin tembelleşmeyi öğrenmesiyle uğraşmak zorunda kalmamıştır.

> Canlıyı programlayabilirsiniz, ama ona sizin amacınızı benimsetemezsiniz.

İkinci kırılma ölçekte. Bir litrelik kapta çalışan maya, yüz bin litrelik tankta başka bir canlı gibi davranır. Oksijen eşit dağılmaz, ısı birikir, köpük taşar. Üstelik rakip çoğu zaman petroldür: yüz elli yıldır ucuzlatılmış, altyapısı kurulmuş, atığının bedelini ödemeyen bir rakip. Biyolojiyle üretilen bir plastik laboratuvarda mucize, pazarda ise yalnızca daha pahalı bir plastiktir.

Buradan sanayinin asıl haritası çıkıyor. Canlıyla üretim, maddenin az ama değerinin yüksek olduğu yerde kazanıyor: ilaç, aşı, enzim, koku, peynir mayası. Kimyanın yapamadığı ya da çok kirli yaptığı işlerde kazanıyor. Tonu ucuz olan her şeyde ise zorlanıyor. Kötü haber gibi duran bu tespit, aslında bir yol gösterici. Sentetik biyolojinin geleceği "her şeyi üreten platform" değil, tek tek sorunları çözen, sabırlı ve belki de sıkıcı şirketlerde.

Sıkıcılığın öbür ucunda ise gerçek bir tehlike var. Aralık 2024''te onlarca bilim insanı, içlerinde bu alanda çalışanlar da olmak üzere, [ayna bakterilere](https://www.the-scientist.com/mirror-bacteria-research-poses-significant-risks-dozens-of-scientists-warn-72419) giden araştırmaların durdurulmasını istedi. Doğadaki bütün canlıların molekülleri aynı yöne bakar, sağ ve sol el gibi. Molekülleri ters yöne bakan bir bakteri üretilirse bağışıklık sistemleri onu tanımayabilir, doğada onu yiyecek hiçbir şey bulunmayabilir. Böyle bir canlı bugün yok ve yapılması yıllar alır. Bilim insanlarının, henüz mümkün olmayan bir şeyi "yapmayalım" diye çağrıda bulunması nadir görülen bir olgunluktur.

Virüs tasarlayan yapay zekâda da benzer bir özen gösterildi. Model, insana, hayvana ve bitkiye bulaşan virüslerin verisiyle [eğitilmedi](https://www.gavi.org/vaccineswork/ai-designed-viruses-are-test-whether-biosecurity-can-keep-pace). Ancak bu tür önlemler bugün [büyük ölçüde gönüllü](https://www.scientificamerican.com/article/scientists-are-using-ai-to-design-new-viruses-should-they-be/). İyi niyetli bir laboratuvarın koyduğu sınır, başka bir laboratuvarı bağlamıyor.

Çalışan bir önlem noktası aslında belli. Tasarlanan bir dizinin canlıya dönüşebilmesi için önce DNA olarak basılması gerekir ve bu işi dünyada görece az sayıda şirket yapıyor. Her siparişin tehlikeli dizilere karşı taranması ve müşterinin tanınması, bankacılıktaki kara para denetimine benzer bir güvenlik sağlayabilir. Bugün birçok şirket bunu kendiliğinden yapıyor. Yapmayan ise daha ucuz kalıyor. Bu, piyasanın düzeltemeyeceği türden bir eşitsizliktir ve ancak herkes için geçerli bir kuralla giderilir.

Tasarlanmış canlılardan söz ederken iki dil yarışıyor. Biri mühendislerin iyimser dili: hücre bir makinedir. Öteki korkunun dili: doğayla oynuyoruz. Bu yazı üçüncü bir dil öneriyor, tarımın dilini. İnsan on bin yıldır canlılarla birlikte üretim yapıyor. Buğdayı, koyunu, mayayı değiştirdi. Bu işin ustaları bilir ki canlı, emir almaz. Ona koşul hazırlanır, gözlenir, bazen de sözü dinlenir.

Yeni sanayinin fabrikaları metal borularla dolu olacak, ama içlerinde makine değil sürü bulunacak. Onları iyi yönetenler, kendini programcı sananlar değil, çoban olduğunu unutmayanlar olacak.
', now() - interval '13 seconds'),
  ('yuz-yil-ekonomisi', 'Yüz yıl yaşayan toplumun ekonomisi', 'Okul, iş, emeklilik: Hayatı üçe bölen plan, kısa ömürler için çizilmişti. Uzayan ömürle birlikte bozulan şey bütçe değil, bu plan.', 'Toplum', 'enes-oguz', '2026-12-27', 3, 'Emekliliğin üç düğmesi', 'media/yuz-yil-ekonomisi.jpg', 'Üç renkli bölümden oluşan uzun bir merdiven, son basamakları yeniden başa bağlanıyor', 'published', false, false, 'Bir hesap yapalım. Yirmi iki yaşında çalışmaya başlayan, altmış iki yaşında emekli olan ve seksen yaşında ölen biri, kırk yıl çalışıp on sekiz yıl emekli kalır. Her emeklilik yılını iki yıldan biraz fazla çalışma yılı finanse eder. Aynı kişi yüz yaşına kadar yaşarsa, otuz sekiz yıllık emekliliği kırk yıllık çalışmayla karşılamak zorundadır. Neredeyse bire bir. Hiçbir emeklilik sistemi, hiçbir tasarruf hesabı bu orana göre kurulmadı.

[[motor:emeklilik]]

Yukarıdaki motor sade bir modeldir, nüfusun durağan olduğunu varsayar ve faizleri hesaba katmaz. Yine de asıl gerilimi gösterir: Üç düğme var, prim, maaş ve emeklilik yaşı. Ömür uzadığında en az biri dönmek zorunda. Siyaset, üçünün de yerinde kalabileceğini vaat etme sanatına dönüştüğünde fatura sessizce gençlere kesilir.

Yüz yaşın sıradanlaşması yakın değil, bunu baştan söylemek gerekir. Bugün en uzun yaşayan toplumlarda bile yüz yaşını görenler azınlık. Demograf Jay Olshansky, çoğu ülkede kadınların [yüzde 15''inden, erkeklerin yüzde 5''inden azının](https://abcnews.go.com/Health/wireStory/expect-human-life-expectancy-grow-researcher-114571820) yüze ulaşacağını düşünüyor. Ama ekonominin değişmesi için herkesin yüz yaşına varması gerekmiyor. Avrupa Merkez Bankası''nın aktardığı projeksiyonlara göre avro bölgesinde çalışma çağındaki her yüz kişiye düşen 65 yaş üstü kişi sayısı [bugün 35, 2050''de 51, 2100''de 62](https://www.ecb.europa.eu/press/economic-bulletin/focus/2026/html/ecb.ebbox202606_03~93f1f1d53c.fr.html) olacak.

Bu tablo genellikle bir felaket gibi anlatılır: "gümüş tsunami", "demografik bomba". Dil, düşünceyi ele verir. İnsanlığın en büyük başarısını, çocuk ölümlerini yenip ömrü uzatmasını, doğal afet sözcükleriyle anlatıyoruz. Oysa sorun insanların uzun yaşaması değil, kurumların kısa ömre göre kurulmuş olması.

> Ömrümüze yirmi yıl eklendi, ama hepsini sona ekledik.

Asıl hata bu cümlede saklı. Kazanılan yılları hayatın sonuna yığdık ve adına emeklilik dedik. Oysa bu yıllar hayatın içine dağıtılabilir. Otuz beşinde küçük çocuğuna bakmak için iki yıl durmak. Kırk beşinde mesleği eskidiğinde yeniden okumak. Altmışında yarı zamanlı çalışmaya geçmek. Yetmişinde bir gençle iş paylaşmak. Okul, iş, emeklilik diye üçe bölünmüş hayat, yerini birkaç kez başa dönen bir hayata bırakabilir.

Bunun önündeki engellerin çoğu biyolojik değil, idari. Burslar yirmi beş yaşından küçüklere verilir. Kıdem, işe ara vereni cezalandırır. Kredi veren banka, elli beş yaşındakine otuz yıl vade tanımaz. İş ilanı "dinamik ekip" derken yaş sınırı koyduğunu itiraf eder. İnsanlardan yetmişine kadar çalışmasını isteyen devletler, elli beşinde işsiz kalan birine kimsenin iş vermediği gerçeğini çoğu zaman görmezden gelir.

Emeklilik yaşını yükseltmek bu yüzden tek başına adil bir çözüm değildir. Masa başında çalışan biri için iki yıl daha çalışmak can sıkıcıdır. Otuz yıl çatıda, tarlada, hastane koridorunda çalışmış biri için ise bedensel olarak imkânsız olabilir. Üstelik ağır işte çalışanlar ortalama olarak daha kısa yaşar. Herkese aynı yaşı koyan bir sistem, erken ölenlerin primiyle geç ölenlerin maaşını öder. Yoksuldan zengine sessiz bir aktarım. Daha adil bir ölçü takvim yaşı değil, çalışılan yıl ve işin ağırlığıdır.

Uzun ömrün bir de tüketim tarafı var. Yaşlanan toplum yalnızca harcama yapmaz, talep de üretir. Merdivensiz evler, okunabilir yazılar, güvenli kaldırımlar, evde bakım, görme ve işitme teknolojileri. Bunları yaşlılar için tasarlayan ülke, herkes için daha iyi bir ülke tasarlamış olur. Kaldırım rampası tekerlekli sandalye için yapıldı, bugün en çok bebek arabaları ve bavullar kullanıyor.

Görünmeyen büyük kalem ise bakımdır. Yüz yaşına giden yolun son on yılı çoğu zaman yardımla yürünür. Bugün bu yardımın büyük bölümünü aile içinde, ücretsiz ve çoğunlukla kadınlar veriyor. Milli gelirde görünmediği için bedava sanılıyor. Oysa elli yaşında annesine bakmak için işini bırakan bir kadın, hem maaşını hem gelecekteki emekliliğini harcıyor. Yüz yıllık toplumun en önemli altyapısı otoyol değil, bakım olacak. Bakım işini iyi ücretli, saygın bir mesleğe çevirebilen ülkeler, uzun ömrü gerçekten kazanmış sayılacak.

Emeklilik tartışması "Kaç yaşında bırakacağız?" sorusuna sıkıştıkça ilerlemiyor. Doğru soru şu: Altmış yıllık bir çalışma hayatı, insanın ona katlanabileceği, hatta sevebileceği biçimde nasıl düzenlenir? Bunun cevabı aralarda, ikinci okullarda, azalarak giden iş saatlerinde ve yaşına değil işine bakan işverenlerde.

Yüz yaşında bir insan, hayatı boyunca belki dört ayrı ekonomi, üç ayrı meslek ve iki ayrı teknoloji devrimi görmüş olacak. Ona yirmi yaşında verilen diplomanın ve altmış yaşında verilen plaketin yeteceğini düşünmek, uzun ömrün getirdiği en büyük savurganlık olurdu.
', now() - interval '14 seconds'),
  ('beyin-cipleri', 'Beyin çipleri: düşünceyle yazmanın bedeli', 'Felçli bir insan, yalnızca parmaklarını oynatmayı deneyerek dakikada 22 kelime yazabildi. Teknoloji mucizeye yaklaşırken asıl zorluk ameliyattan sonra başlıyor.', 'Teknoloji', 'enes-oguz', '2026-12-27', 3, 'Aynı cümle, dört hız', 'media/beyin-cipleri.jpg', 'Beyin biçimindeki devre yollarından bir klavye tuşuna akan ışık', 'published', false, false, 'Kolunu oynatamayan bir insan, zihninde bir klavyenin başına oturuyor. Parmaklarını tuşlara götürmeye çalışıyor. Parmaklar kıpırdamıyor, ama beyninin hareketi yöneten bölgesindeki minik elektrotlar o niyeti yakalıyor. Ekranda harfler beliriyor. Bir araştırmada katılımcı bu yolla [dakikada 22 kelimeye](https://www.scientificamerican.com/article/brain-implant-allows-people-who-are-paralyzed-to-type-using-their-thoughts/) ulaştı ve yazdığı her yüz kelimenin ikisinden azı hatalıydı.

Konuşma yetisini yitirenler için sayılar daha da çarpıcı. 2023''te Stanford''daki bir çalışmada, söylemeye çalıştığı sözcükler doğrudan beyin sinyalinden okunan bir hasta [dakikada 62 kelimeye](https://med.stanford.edu/news/all-news/2023/08/brain-implant-speech-als.html) çıktı. Sağlıklı birinin gündelik konuşması dakikada 160 kelime kadar. Bu farkın ne anlama geldiğini sayılardan okumak zor. Aşağıdaki motorda aynı cümleyi dört ayrı hızda izleyin.

[[motor:yazi-hizi]]

En yavaş satırda beklemeye tahammül edemediğinizi fark ettiyseniz, felçli bir insanın sohbetlerden neden çekildiğini de anlamışsınızdır. Karşıdaki, cümlenizin bitmesini beklemez. Konu değişir. İletişim hızı, bir konfor meselesi değil, odada var olabilme meselesidir.

Alan hızla büyüyor. MIT Technology Review''un haziran 2026''da aktardığına göre dünyada [yaklaşık 150 kişinin beyninde elektrot var](https://www.technologyreview.com/2026/06/19/1139270/brain-computer-interface-trials-are-taking-off/amp/) ve bu sayı iki yılda ikiye katlandı. Çin, 2026''da bir beyin arayüzünün tıbbi kullanımını onayladı. Neuralink iki yılda 21 kişiye cihaz yerleştirdiğini duyurdu. Laboratuvar, kliniğe dönüşüyor.

Bu noktada övgü ile sorgulama birlikte yürümeli, çünkü bedel yalnızca ameliyat riski değil.

Birinci bedel zamandır. Beyin, içine konan yabancı cismi sevmez. Elektrotların çevresinde yara dokusu oluşur, sinyal zamanla zayıflayabilir. Aynı haberde aktarıldığı gibi bazı ALS hastalarında başta yardım eden cihazlar [sonradan işe yaramaz oldu ve nedeni bilinmiyor](https://www.technologyreview.com/2026/06/19/1139270/brain-computer-interface-trials-are-taking-off/amp/). Bir insana sesini geri verip sonra yeniden almak, hiç vermemekten farklı bir acıdır.

İkinci bedel bağımlılıktır. Kalp pili üreten şirket batarsa hekim yerine başka bir pil takabilir. Beyin arayüzünde ise donanım, yazılım, bulut ve sizin beyninize göre eğitilmiş model tek bir şirketin elindedir. Bunun habercisi yaşandı: Second Sight adlı şirketin görme implantını taşıyan yüzlerce kişi, şirket ürünü bıraktığında gözlerinin içinde desteği kesilmiş bir donanımla kaldı. Telefonunuzun güncellemesi bitince yenisini alırsınız. Beyninizin güncellemesi bitince ne yaparsınız?

> Bir cihaz bedeninizin parçası olduğunda, garanti belgesi bir insan hakları belgesine dönüşür.

Üçüncü bedel mahremiyettir ve bilimin kendisi bu konuda uyarıcı bir adım attı. Araştırmacılar, söylemeye çalışılan sözü değil, yalnızca içten geçirilen sözü de kısmen okuyabildiklerini gösterdi. Bunun üzerine sisteme bir kilit eklediler: Çözümleme, ancak katılımcı zihninden [belirli bir parolayı](https://www.scientificamerican.com/article/new-brain-device-is-first-to-read-out-inner-speech/) geçirdiğinde başlıyor. Düşüncenin parolaya ihtiyaç duyduğu bir dünyaya, sessizce adım atmış bulunuyoruz.

Bir de sağlıklı insanlar için kurulan hayal var: Yapay zekâyla yarışmak için beynimize çip takmak. Bu hayal bugün için iki nedenle zayıf. İlki basit bir hesap. Parmakları çalışan biri klavyede dakikada kırk kelime yazar, konuşarak yüz elliyi geçer. Kafatasını açtırmak ona şimdilik hız kazandırmaz, kaybettirir. İkincisi daha derin. Çoğumuzun sorunu düşüncelerimizi yeterince hızlı aktaramamak değil, aktarmaya değer bir düşünceye yeterince vakit ayıramamak. Bant genişliği artırılabilir, dikkat artırılamaz.

Bu yüzden alanın önceliği net olmalı. Beyin arayüzleri, kapalı bir bedenin içinde kalmış insanlar içindir ve onlar için bu teknoloji şimdiden bir devrimdir. Bu devrimin hakkını vermek için kliniğe giren her cihazın üç güvenceyle gelmesi gerekir. Şirket kapansa da bakım sürecek, bunun için baştan bir fon ayrılacak. Hasta istediğinde cihaz güvenle çıkarılabilecek ve bunun bedelini hasta ödemeyecek. Beyin verisi, sahibinin açık izni olmadan ne reklama ne sigortaya ne de başka bir modelin eğitimine gidecek.

Bunlar teknik ayrıntı sayılıp sözleşmenin son sayfasına bırakılıyor. Oysa hastanın asıl sorusu orada duruyor. "Bu cihaz çalışacak mı?" sorusunu mühendisler cevaplıyor. "On yıl sonra da yanımda olacak mısınız?" sorusunu ise kimse cevaplamıyor.

Düşünceyle yazmak mümkün. Bunun bedelini teknoloji şirketlerinin bilançosu değil, o bedeni taşıyan insanlar ödüyor. Bir teknolojinin olgunlaştığını, ilk mucizeyi gösterdiği gün değil, ilk hastasını on yıl sonra da yarı yolda bırakmadığı gün anlarız.
', now() - interval '15 seconds'),
  ('sifrelerin-kirilacagi-gun', 'Şifrelerin kırılacağı gün için hazırlık', 'Bugünkü şifreleri kıracak bilgisayar henüz yok. Ama bugün çalınan bir sır, o bilgisayar geldiğinde açılmak üzere bekletilebilir.', 'Teknoloji', 'enes-oguz', '2026-12-27', 3, 'Geç kaldınız mı?', 'media/sifrelerin-kirilacagi-gun.jpg', 'Zamana yayılan ince bir çizginin sonunda çatlayan büyük bir asma kilit', 'published', false, false, 'Bir hırsız düşünün, evinizden kilitli bir kasa çalıyor. Kasayı açamıyor. Ama acelesi yok. Onu bodrumuna koyuyor ve yirmi yıl içinde o kilidi açacak bir alet icat edileceğini bilerek bekliyor. Sırrınız yirmi yıl sonra da sırsa, hırsızlık bugün gerçekleşmiştir.

Güvenlik uzmanları buna "şimdi topla, sonra çöz" diyor. İnternette akan şifreli veriyi kaydetmek ucuz, saklamak daha da ucuz. Çözecek makine ise kuantum bilgisayar olacak. 1994''te matematikçi Peter Shor, yeterince büyük bir kuantum bilgisayarın, internetin büyük bölümünü koruyan şifrelerin dayandığı matematiği çözebileceğini gösterdi. O makine bugün de yok. Fakat ona olan uzaklığımız beklenmedik bir biçimde kısalıyor.

Şaşırtıcı olan, bu kısalmanın yalnızca donanımdan gelmemesi. Google araştırmacılarının derlediği tahminlere göre 2048 bitlik yaygın bir şifreyi kırmak için 2012''de bir milyar fiziksel kübit gerektiği düşünülüyordu. 2019''da bu sayı yirmi milyona, [2025''te bir milyona](https://blog.google/security/tracking-cost-of-quantum-factori/) indi. Makineler aynı hızla büyümedi, yöntemler akıllandı. 2026 başında, henüz geniş ölçekte sınanmamış varsayımlarla [yüz binin altına](https://thequantuminsider.com/2026/04/28/why-2026-matters-quantum-security/) inen tahminler de yayımlandı. Bugünkü en tanınmış yongalarda ise yüz civarında kübit var.

Aradaki mesafe hâlâ büyük. Kimse size kesin bir yıl söyleyemez, söyleyen de satış yapıyordur. Ama kararı verebilmek için yılı bilmek gerekmiyor. Matematikçi Michele Mosca''nın önerdiği basit bir eşitsizlik yeterli. Üç süre alın: Verinizin gizli kalması gereken yıl sayısı, sistemlerinizi yenilemenizin alacağı yıl sayısı ve kuantum bilgisayarın gelmesine kalan yıl sayısı. İlk ikisinin toplamı üçüncüden büyükse zaten geç kaldınız. Kendi kurumunuz için deneyin.

[[motor:mosca]]

Bu motoru birkaç dakika kurcalayınca rahatsız edici bir şey fark ediliyor. Kuantum bilgisayarın ne zaman geleceği üzerinde hiçbir denetimimiz yok. Verinin ömrü üzerinde de çok az. Sağlık kaydı ömür boyu, devlet sırrı onlarca yıl gizli kalmak zorunda. Elimizdeki tek düğme, geçişi ne kadar hızlı yapacağımız.

> Kuantum tehdidinin tarihi belirsiz, ama hazırlığın süresi belirli. Takvimi tehdit değil, hazırlık belirler.

İyi haber: Çözüm var ve kuantum bilgisayar gerektirmiyor. Kuantum makinelerin de zorlandığı düşünülen başka matematik problemlerine dayanan yeni şifreleme yöntemleri geliştirildi. ABD standart kurumu NIST, ilk üç standardı Ağustos 2024''te yayımladı. Taslak takvimine göre kırılabilir algoritmaların 2030''dan sonra terk edilmesi, [2035''ten sonra yasaklanması](https://blog.google/security/tracking-cost-of-quantum-factori/) öngörülüyor. Bazı şirketler daha da erken davranıyor: Google ve Cloudflare geçişi [2029''da](https://thequantuminsider.com/2026/04/28/why-2026-matters-quantum-security/) tamamlamayı hedefliyor.

Telefonunuzdaki mesajlaşma uygulamalarının ve tarayıcıların bir kısmı sessizce geçti bile. Sorun, güncellemenin bir tuşla gelmediği yerlerde. Bankaların kırk yıllık merkezi yazılımları. Elektrik sayaçları. Pasaport yongaları. Arabalar. Hastane cihazları. Uydular. Birçok kurumda "Hangi sistemimiz hangi şifreyi kullanıyor?" sorusunun yazılı bir cevabı bile yok. Şifreleme, binanın su tesisatına benzer. Duvarın içindedir, çalıştığı sürece kimse nereden geçtiğini bilmez.

Bu yüzden hazırlığın ilk adımı matematik değil, envanter. Nerede hangi şifre var? İkinci adım sıralama. En uzun süre gizli kalması gereken veri ilk sıraya girer, en çok konuşulan sistem değil. Üçüncü adım çeviklik: Yeni sistemler, şifreleme yöntemi bir ayar gibi değiştirilebilecek biçimde kurulmalı. Çünkü bugün güvenli saydığımız yeni yöntemlerden biri de yarın kırılabilir. Nitekim adaylardan biri, SIKE, 2022''de sıradan bir bilgisayarla, saatler içinde çözüldü. Kuantum çağında asıl güvence tek bir sağlam kilit değil, kilidi hızla değiştirebilme yeteneğidir.

Burada tanıdık bir örnek var: 2000 yılı sorunu. Yılı iki haneyle yazan bilgisayarların çökeceği söylenmişti. Yılbaşı gecesi pek bir şey olmadı ve çoğu kişi bunun abartılmış bir korku olduğuna karar verdi. Oysa bir şey olmamasının nedeni, yıllar süren sıkıcı ve pahalı bir düzeltme çalışmasıydı. Kuantuma hazırlık başarılı olursa o da böyle hatırlanacak: boşuna yapılmış bir masraf olarak. Güvenlikte başarının kaderi budur.

Ama bir fark var. 2000 yılı sorununun son tarihi belliydi ve geç kalan, sonucunu o gece görürdü. Burada ise geç kalan, geç kaldığını yıllarca fark etmeyebilir. Şifreleri ilk kıran, bunu basın toplantısıyla duyurmayacak.

Yapılacak şey açık. "Kuantum bilgisayar ne zaman gelecek?" sorusunu bırakın, onu uzmanlar da bilmiyor. Kendi kurumunuza, bankanıza, devletinize şunu sorun: "Bugün gönderdiğim hangi bilgi, 2045''te açılırsa bana zarar verir ve onu korumak için ne yaptınız?" Bu sorunun cevabı bir yıl değil, bir plandır. Plan yoksa kasa çoktan bodrumdadır.
', now() - interval '16 seconds'),
  ('yorunge-doldu', 'Yörünge doldu: uzay çöpü sorunu', 'Başımızın üzerinde bir santimetreden büyük bir buçuk milyon parça dolaşıyor. Uzay sonsuz, ama işe yarayan kısmı değil.', 'Uzay', 'enes-oguz', '2026-12-27', 3, 'Uyduyu bırak ve unut', 'media/yorunge-doldu.jpg', 'Dünya çevresindeki halkalarda dolaşan yüzlerce parça ve birbirine çarpan iki uydu', 'published', false, false, '10 Şubat 2009''da Sibirya''nın 776 kilometre üzerinde iki uydu çarpıştı. Biri çalışan bir Amerikan iletişim uydusuydu, öteki yıllardır ölü bir Rus askeri uydusu. Hızları birbirine göre [saniyede 11,7 kilometreydi](https://www.esa.int/Space_Safety/Space_Debris/About_space_debris). Bir tüfek mermisinin on katından fazla. Geriye izlenebilen 2.300''den çok parça kaldı ve birçoğu hâlâ yukarıda.

O gün iki uydu kaybettik, ama asıl kaybettiğimiz bir varsayımdı: uzayın çok büyük olduğu varsayımı. Uzay gerçekten büyük. Fakat bizim kullandığımız kısım, birkaç yüz ile iki bin kilometre arasındaki ince bir kabuk. İletişim, hava tahmini, navigasyon, afet haritaları ve internet uyduları bu kabuğun en elverişli şeritlerine sıkışmış durumda.

Rakamlar hızla değişiyor. Avrupa Uzay Ajansı''nın Kasım 2026 verilerine göre yörüngede [çalışan yaklaşık 15.700 uydu](https://sdup.esoc.esa.int/discosweb/statistics/) var. İzlenen nesne sayısı 47 binin üzerinde. Bir santimetre ile on santimetre arasındaki parçaların sayısı ise tahminen bir buçuk milyon. Bunlar izlenemeyecek kadar küçük, ama bir uyduyu yok edecek kadar hızlı. 2025''te tek yılda [dört binden fazla yeni uydu](https://www.esa.int/Space_Safety/Space_Debris/ESA_Space_Environment_Report_2026) fırlatıldı. Uzay çağının ilk elli yılında toplam kaç uydu fırlatıldığını düşünürseniz, bu artışın anlamı ortaya çıkar.

NASA''dan Donald Kessler 1978''de bir uyarıda bulunmuştu. Yoğunluk belirli bir eşiği aşarsa çarpışmalar parça üretir, parçalar yeni çarpışmalar üretir ve süreç, biz hiçbir şey fırlatmasak bile kendi kendine sürer. Filmlerde bu birkaç dakikada olur. Gerçekte onlarca yıla yayılan, yavaş ve geri alınması çok zor bir süreçtir. Ajansın 2026 raporu, bugünkü faaliyetin sürdürülebilir olmadığını ve yalnızca önlemenin artık yetmediğini, [çöpün etkin biçimde toplanması gerektiğini](https://www.esa.int/Space_Safety/Space_Debris/ESA_Space_Environment_Report_2026) söylüyor.

Yörüngede doğal bir temizlikçi var: havanın son kalıntıları. Alçaktaki nesne bu ince havaya sürtünerek yavaşlar ve yanarak düşer. Ama yükseldikçe temizlikçi emekliye ayrılır. Dört yüz kilometrede bir iki yıl içinde düşen parça, sekiz yüz kilometrede onlarca yıl, binin üzerinde yüzyıllarca kalabilir. Aşağıdaki motorda bir uyduyu istediğiniz yüksekliğe koyun ve orada unutun.

[[motor:yorunge]]

> Yörüngede çöp atmak diye bir şey yoktur. Çöp, attığınız yerde değil, herkesin yolunda durur.

İktisatçıların bu durum için eski bir adı var: ortak malın trajedisi. Açık denizdeki balık gibi, yörünge de kimsenin olmadığı için herkesin. Uydu fırlatan şirket, kullandığı yörüngenin kazancını kendi alır, yarattığı çarpışma riskini ise bütün dünyayla paylaşır. Hiçbir şirket kötü niyetli olmak zorunda değildir. Herkes kendi hesabına doğru davranır ve toplamda herkes kaybeder.

Bugünkü kurallar bu sorunun gerisinde. Uzun süre, görevi biten uydunun yirmi beş yıl içinde yörüngeden çıkarılması yeterli sayıldı. Hedef artık beş yıl. Bu iyi bir gelişme, ancak kuralların çoğu tavsiye niteliğinde ve uymayana ne olacağı belirsiz. Üstelik bir uyduyu yörüngeden çıkarmak yakıt ister. Yakıt ise görev süresinden çalınan paradır. Kural ile kazanç zıt yönleri gösterdiğinde, kural genellikle kaybeder.

Temizlik de göründüğünden zor. Takla atan, yakıtı bitmiş, kimseye yanıt vermeyen dört tonluk bir roket gövdesini, saatte yirmi yedi bin kilometre hızla giderken yakalamanız gerekiyor. Bunun için ağlar, zıpkınlar, robot kollar deneniyor. Üstelik hukuki bir engel var: Uzaydaki her nesne, onu fırlatan ülkenin malı sayılır. Başkasının ölü uydusunu izinsiz çekemezsiniz. Çöpünüzü toplamam için bana izin belgesi vermeniz gerekiyor. Bir ülkenin çöp toplayan robotunun, başka bir ülkenin çalışan uydusunu da tutabileceği gerçeği, işi daha da hassaslaştırıyor.

Çözüm için yukarıya değil, aşağıya bakabiliriz. Dünyada benzer sorunları çözdüğümüz oldu. Depozitolu şişe bunlardan biri. Bir uydu fırlatan her işletmeci, baştan bir depozito yatırabilir ve uydusunu zamanında güvenle indirdiğinde parasını geri alabilir. İndirmezse para temizlik fonuna gider. Bir başkası yörünge kullanım ücreti: Kalabalık ve uzun ömürlü yörüngeler pahalı, kendini temizleyen alçak yörüngeler ucuz olur. Böylece doğru davranmak, iyi niyet değil iyi iş kararı hâline gelir.

Bu fikirlerin önündeki engel teknik değil. Bir ülke kural koyarsa, şirketler daha gevşek bir ülkeden fırlatmaya gidebilir. Denizcilikte buna elverişli bayrak denir ve yörünge de aynı yola girebilir. Bu yüzden kuralın, uyduyu fırlatanın ülkesine değil, hizmetini sattığı pazara bağlanması gerekir. Hizmetini burada satacaksan, çöpünü de topladığını göstereceksin.

Gökyüzüne baktığımızda sonsuzluk görüyoruz. Oysa başımızın üzerindeki şerit, Boğaz kadar dar ve gittikçe daha işlek. Bir gün geçilmez hâle gelirse kaybedeceğimiz şey yalnızca astronotların yolu olmayacak. Kasırga uyarısı, geminin rotası, ambulansın adresi, çiftçinin yağmur tahmini de o yoldan geçiyor.

Buradan sade bir kural çıkıyor: Her uydunun doğum belgesiyle birlikte ölüm planı da istenmeli. Nereye gideceğini bilmediğimiz bir şeyi, geri alamayacağımız bir yere göndermeyi bırakmalıyız.
', now() - interval '17 seconds'),
  ('laboratuvar-eti', 'Laboratuvar eti sofraya ulaşabilecek mi?', '325 bin dolarlık ilk köfteden on üç yıl sonra yatırımlar onda birin altına indi, şirketler kapandı. Asıl engel yasaklar mı, yoksa biyolojinin aritmetiği mi?', 'Bilim', 'enes-oguz', '2026-12-27', 3, '', 'media/laboratuvar-eti.jpg', 'Cam fanus altında, laboratuvar kabından çatala uzanan bir biftek dilimi', 'published', false, false, '2013''te Londra''da canlı yayında bir köfte pişirildi. Hiçbir hayvan kesilmemişti. Birkaç inek hücresi laboratuvarda çoğaltılmış, lif lif bir araya getirilmişti. Maliyeti [325 bin dolar](https://www.fastcompany.com/3044572/the-325000-lab-grown-hamburger-now-costs-less-than-12) civarındaydı. Tadına bakanlar "ete yakın" dedi. O günden sonra beklenti tek cümleye sığdı: Fiyat düşecek, mezbahalar kapanacak.

Fiyat düştü, ama mezbahalar açık. Sektöre yapılan yatırım 2021''de 989 milyon dolarken [2024''te 55 milyona](https://agfundernews.com/cultivated-meat-deep-dive-after-the-crash-whos-still-standing) geriledi, 2025''te 83 milyon civarında kaldı. Believer Meats ve Meatable gibi umut bağlanan şirketler faaliyetini durdurdu. Bir hikâye bittiğinde iki kolay açıklama hazırdır. Taraftarlar yasakları suçlar, karşıtlar zaten saçma bir fikir olduğunu söyler. Gerçek, ikisinden de ilginç.

Yasaklar var, bu doğru. 2025''in ortasında ABD''de [yedi eyalet](https://stateline.org/2025/06/30/texas-becomes-seventh-state-to-ban-lab-grown-meat/) bu ürünlerin satışını yasaklamış ya da durdurmuştu. Aralarında Teksas ve Florida da var. Çoğu insanın henüz satın alamadığı bir ürünün yasaklanması tuhaf görünebilir. Ama yasağı koyanlar ürünün bugününden değil, geleceğinden korkuyor. Yine de sektörü durduran şey yasaklar olsaydı, yasağın olmadığı ülkelerde raflar dolu olurdu. Değil.

Asıl engel daha derinde. Hayvan, bizim küçümsediğimiz kadar verimsiz bir makine değildir. İneğin bağışıklık sistemi vardır, kendini mikroplardan korur. Karaciğeri ve böbreği vardır, atığını temizler. Isısını kendi ayarlar. Otu proteine çevirir. Laboratuvardaki hücre ise çıplaktır. Bunların hepsini ona siz sağlamak zorundasınız.

Bir tankta tek bir bakteri kalsa, bakteriler hayvan hücrelerinden çok daha hızlı çoğaldığı için [bütün partiyi ele geçirir](https://asteriskmag.com/issues/02/is-cultivated-meat-for-real). O hâlde tesis bir gıda fabrikası gibi değil, ilaç fabrikası gibi temiz olmalı. Tank büyüdükçe karıştırmak zorlaşıyor, sert karıştırınca hücreler parçalanıyor. Hücrelerin beslendiği sıvıdaki amino asitlerin tek başına maliyeti bile, bir hesaba göre etin kilosu başına 15 ila 18 dolar. Daha tankın, elektriğin, işçiliğin parasını ödemeden. Tavuk ise dünyanın en ucuz proteinlerinden biri ve rakibiniz o.

> Laboratuvar eti, mezbahayla değil, dört milyar yıllık bir mühendislikle yarışıyor.

Bu, fikrin öldüğü anlamına gelmiyor. Yanlış yarışa girdiği anlamına geliyor. Bir teknoloji neredeyse hiçbir zaman en ucuz ve en yaygın ürünün yerine geçerek başlamaz. Elektrikli otomobil, ucuz aile arabasıyla değil, pahalı bir spor arabayla tanındı. Hücreden üretilen etin de makul bir başlangıç noktası, kilosu birkaç dolarlık tavuk değil, zaten pahalı ve sorunlu olan ürünler olabilir. Mavi yüzgeçli orkinos, kaz ciğeri ya da nesli azalan balıklar. Avustralyalı Vow, bıldırcın hücrelerinden yaptığı ürünü pahalı restoranlara sattı. ABD''de hücreden üretilen somona izin çıktı.

İkinci makul yol karıştırmak. Bitkisel bir köftenin içine yüzde on oranında gerçek hayvan yağı hücresi eklemek, tadı büyük ölçüde değiştirir, maliyeti ise sınırlı artırır. Saf bir devrim kadar heyecanlı değil. Ama sofraya devrimler değil, tarifler girer.

Neden uğraşalım ki? Çünkü sorun olduğu yerde duruyor. Hayvancılık, dünyadaki tarım arazisinin büyük bölümünü kullanıyor ve sera gazı salımlarında önemli bir paya sahip. Sıkışık çiftliklerde yaygın antibiyotik kullanımı, ilaçlara dirençli mikropları besliyor. Yeni gribin nereden çıkacağını sorsanız, uzmanların çoğu kalabalık kümesleri gösterir. Ve her yıl kesilen on milyarlarca hayvanın yaşadıkları, çoğumuzun bilmemeyi tercih ettiği bir konu. Laboratuvar eti bu soruların tek cevabı değildi. Belki de en konforlu cevabıydı: Hiçbir alışkanlığımızı değiştirmeden vicdanımızı rahatlatacaktı.

Burada rahatsız edici bir gerçek beliriyor. Aynı faydanın büyük kısmına, hiçbir icat gerekmeden ulaşabiliyoruz. Mercimek, nohut, kuru fasulye. Türkiye''nin mutfağı bu konuda dünyanın en zengin arşivlerinden biri. Etin baharat gibi kullanıldığı, sebzenin ve bakliyatın sofrayı taşıdığı bir gelenek. Bir zamanlar yoksulluktan doğan bu denge, bugün beslenme uzmanlarının önerdiği tabağa çok benziyor. Milyarlarca dolarlık biyoreaktörlerin yanında kuru fasulye gösterişsiz kalıyor, çünkü kimse kuru fasulye için yatırım turuna çıkmaz.

Peki soruya cevap verelim. Laboratuvar eti sofraya ulaşacak mı? Büyük ihtimalle evet, ama vaat edildiği biçimde değil. Mezbahanın yerine geçen ucuz biftek olarak değil. Pahalı bir balığın alternatifi, bitkisel ürünün lezzet katkısı, belki evcil hayvan maması olarak. Yedi şirketin [satış izni](https://gfi.org/cm-summary-2026) var ve ilk ürünler perakendeye çıktı. Yavaş, küçük, gerçek adımlar.

Bu hikâyenin asıl dersi etle ilgili değil. Bir sorunu teknolojinin çözeceğine inanmak, çoğu zaman o sorunu bugün çözmemenin en rahat yoludur. Laboratuvarı desteklemeye devam edelim, on yıl sonra belki bize sürpriz yapar. Ama beklerken tencereyi de ocağa koyalım.
', now() - interval '18 seconds'),
  ('genclik-ve-yenilik', 'Gençliği azalan toplum nasıl yenilik üretir?', 'En hızlı büyüyen girişimlerin kurucuları ortalama kırk beş yaşında. Yenilik gençlerin tekelinde değil, ama gençlere yer açmayan toplumun da işi zor.', 'Toplum', 'enes-oguz', '2026-12-27', 3, '', 'media/genclik-ve-yenilik.jpg', 'Yaşlı bir ağacın gövdesinden fışkıran parlak yeni sürgünler', 'published', false, false, 'Yenilik deyince akla gelen resim bellidir: Kapüşonlu bir genç, yurt odasında ya da garajda, dünyayı değiştirecek bir şey kuruyor. Bu resim o kadar güçlü ki, nüfusu yaşlanan ülkeler kendi geleceklerine bakarken neredeyse otomatik olarak umutsuzluğa kapılıyor. Genç azaldıkça fikir de azalacak.

Resmi verilerle sınayan ekonomistler başka bir şey buldu. ABD''de en hızlı büyüyen binde birlik girişimlerin kurucuları, şirketi kurduklarında [ortalama 45 yaşındaydı](https://www.nber.org/papers/w24489). Yirmili yaşlardaki dahi kurucu gerçekten var, ama istisna olduğu için haber oluyor. Kural ise daha sıkıcı: Bir sektörü içeriden tanıyan, birkaç kez yanılmış, kimi arayacağını bilen orta yaşlı insanlar.

Robotlarda da beklenmedik bir tablo var. Daron Acemoglu ve Pascual Restrepo''nun çalışması, yaşlanan ülkelerin otomasyonda geri kalmadığını, tersine öne geçtiğini gösterdi. Ülkeler arasındaki robot kullanımı farkının [yaklaşık yüzde 40''ını](https://www.nber.org/digest/jul18/w24421.shtml) nüfusun yaşlanması açıklıyor. Çalışacak genç bulamayan Almanya ve Japonya, makine icat etmek zorunda kaldı. Kıtlık, yeniliğin annesi oldu.

Bu iki bulguya bakıp rahatlamak kolay. Ama hikâyenin ikinci yarısı var ve orada rahatlık yok.

Yenilik iki türlüdür. İlki, bildiğimiz bir şeyi daha iyi yapmaktır. Daha verimli motor, daha hafif malzeme, daha akıllı üretim hattı. Bunun için deneyim gerekir ve yaşlanan toplumlar bunda iyidir. İkincisi, bildiğimiz şeyin yanlış soru olduğunu fark etmektir. Bunun içinse biraz cehalet gerekir. Neyin imkânsız olduğunu henüz öğrenmemiş birinin cehaleti. Fizikçi Max Planck bunu acı bir şakayla anlatmıştı: Yeni bir bilimsel gerçek, karşıtlarını ikna ederek değil, karşıtları ölüp yerlerine yeni bir kuşak geldiğinde kazanır.

> Deneyim cevapları çoğaltır, gençlik soruları. Toplumun ikisine de ihtiyacı var, ama yalnızca biri azalıyor.

Asıl tehlike, gençlerin sayısının azalması değil, ağırlığının azalması. Yaşlanan bir toplumda seçmen yaşlıdır, bütçe ona göre yazılır. Hastane büyür, laboratuvar küçülür. Yöneticiler geç emekli olur, koltuk boşalmaz. Ev fiyatları birikimi olanı korur, yeni başlayanı dışarıda bırakır. Risk almak pahalılaşır. Otuz yaşında kirasını zor ödeyen biri, işini bırakıp bir fikrin peşine düşemez. Sayıca az olan gençler bir de sessizleştiğinde, toplum yenilik üretme yeteneğini biyolojiden değil, kendi kurallarından ötürü kaybeder.

Bir başka kayıp da görünmez: kaçan gençler. Genci az olan bir ülkede yetişen her mühendis, her araştırmacı, sayıca daha değerlidir. Ama tam da bu yüzden başka ülkeler de onu ister. Gençliği azalan bir ülkenin gençlerini kaçırması, kıt suyu delik kovayla taşımasıdır. Onları tutan şey yalnızca maaş değil. Ciddiye alınmak, kayırılmamış birinin önüne geçmediğini bilmek, yanıldığında ikinci bir şans bulmak.

Ne yapılabilir? Dört yön öneriyorum.

Birincisi, ilk işi yapana para vermek. Araştırma fonlarının büyük kısmı, daha önce başarı göstermiş kişilere gider. Bu, kaybetmemek için akıllıca bir yöntemdir, kazanmak için değil. Fonun belirli bir bölümünü kariyerinin başındakilere ve daha önce hiç fon almamış olanlara ayırmak, yaşlanan ülkede sigorta yerine geçer.

İkincisi, karma ekipler kurmak. Kırk beş yaşındaki kurucunun deneyimiyle yirmi beş yaşındakinin sabırsızlığı ayrı odalarda işe yaramaz. Zanaatta bunun adı usta ve çıraktı. Bugün çoğu şirkette yaş grupları, birbirine yalnızca toplantı daveti gönderiyor. Bilginin yukarıdan aşağıya aktığı kadar aşağıdan yukarıya da aktığı düzenler gerek.

Üçüncüsü, ikinci başlangıca izin vermek. Nüfusu yaşlanan bir ülke, elli yaşındaki yurttaşının ilk kez girişimci olmasını, yeni bir bilim dalında doktoraya başlamasını tuhaf bulma lüksüne sahip değil. Bursların, kuluçka merkezlerinin ve yarışmaların başvuru koşullarındaki "35 yaşını doldurmamış olmak" cümlesini silmek, bütçeye tek kuruş yük getirmez.

Dördüncüsü, boşalan yerleri fırsata çevirmek. Küçülen kasabalarda boş okullar, ucuz atölyeler, kullanılmayan binalar var. Büyük kentte kirası yüzünden kurulamayan bir girişim orada kurulabilir. Kıtlık yaşayan bir toplumun tek bolluğu mekândır ve bunu nadiren kullanıyoruz.

Bir itirazla bitirelim. "Yapay zekâ gelecek, insan sayısı önemsizleşecek" denebilir. Araçlar gerçekten bir kişinin yapabildiğini çoğaltıyor. Ama yeniliğin başlangıcında hep aynı şey bulunur: Bir şeyden rahatsız olan bir insan. Kötü tasarlanmış bir kapıdan, anlamsız bir kuyruktan, haksız bir kuraldan rahatsız olan biri. Makine rahatsız olmaz. O yüzden asıl kaynağımız genç sayısı ya da işlemci gücü değil, rahatsızlığını dile getirebilen ve dile getirdiğinde susturulmayan insanların sayısı.

Yaşlanan bir toplum yenilik üretebilir, hem de çok iyi üretebilir. Üretemeyecek olan, yaşlandığı için değil, yaşlıların rahatını gençlerin denemesinden önemli saydığı için üretemeyecek. Yaşlı bir ağaç da her bahar sürgün verir. Yeter ki budarken önce yeni dalları kesmeyelim.
', now() - interval '19 seconds'),
  ('algoritma-sorumluluk', 'Kararı algoritma verirse sorumluluk kimde kalır?', 'Otomatik sistemler hata yaptığında suç çoğu zaman en yakındaki insana kalıyor. "İnsan denetimi" bazen bir güvence, bazen de hazır bir günah keçisi.', 'Toplum', 'enes-oguz', '2026-12-27', 3, '', 'media/algoritma-sorumluluk.jpg', 'Büyük bir çarkın altında, ışık huzmesi içinde tek başına duran küçük insan figürü', 'published', false, false, '18 Mart 2018 gecesi, Arizona''da Uber''in deneme yapan sürücüsüz aracı yolun karşısına geçen Elaine Herzberg''e çarptı ve ölümüne neden oldu. Aracın yazılımı karşısındakini doğru sınıflandıramamış, fabrika çıkışı acil fren sistemi ise denemeler sırasında kapatılmıştı. Beş yıl sonra dava kapandığında ceza alan tek kişi, direksiyonun başında oturan güvenlik sürücüsüydü. Tehlikeye atma suçlamasını kabul etti ve [üç yıl denetimli serbestlik cezası aldı](https://www.engadget.com/uber-safety-driver-involved-in-fatal-self-driving-car-crash-pleads-guilty-212616187.html).

Sürücünün yola bakmadığı doğruydu. Ama hikâyenin tamamı bu mu? İşi saatlerce hiçbir şey yapmadan beklemek olan birinden, makinenin yanıldığı tek saniyede uyanık olmasını istemiştik. Araştırmacı Madeleine Clare Elish böyle durumlara bir ad veriyor: [ahlaki ezilme bölgesi](https://estsjournal.org/index.php/ests/article/download/260/177). Otomobillerde kaportanın ezilen kısmı, çarpışmanın kuvvetini emerek içerideki insanı korur. Otomatik sistemlerde ise bazen tam tersi olur. İnsan, çarpışmanın hukuki ve ahlaki kuvvetini emerek sistemi korur.

Elish''in incelediği örnekler Üç Mil Adası nükleer kazasından Air France''ın 447 sefer sayılı uçuşuna uzanıyor. Hepsinde ortak bir desen var. Karmaşık bir sistem tasarlanıyor, denetimin büyük bölümü makineye geçiyor, ama sorumluluk yerinde kalıyor. Olay olduğunda kamera, düğmeye en yakın kişiye dönüyor.

Şimdi aynı desen çok daha sessiz alanlara yayılıyor. Kredi başvurunuzu puanlayan modeli düşünün. Banka çalışanının ekranında kırmızı bir işaret beliriyor. Çalışan teoride kararı değiştirebilir, ama değiştirirse gerekçesini yazmak ve batan her kredinin hesabını vermek zorunda. Modele uyarsa kimse ona bir şey sormayacak. Kâğıt üzerinde kararı insan veriyor. Gerçekte ise insan, algoritmanın kararına imza atıyor.

> Reddetme gücü olmayan bir onay, denetim değil, imzadır.

Hukuk bu alana yetişmeye çalışıyor. Avrupa Birliği''nin Yapay Zekâ Yasası, işe alım, kredi, eğitim ve kolluk gibi yüksek riskli alanlarda insan gözetimini şart koşuyor. Ancak bu yükümlülüklerin takvimi 2026''da ertelendi: Bağımsız yüksek riskli sistemler için tarih [2 Ağustos 2026''dan 2 Aralık 2027''ye](https://www.gibsondunn.com/eu-ai-act-omnibus-agreement) kaydı. Ürünlere gömülü sistemlerde ise 2 Ağustos 2028 geçerli olacak. Yani kararlar bugün veriliyor, kurallar yarın gelecek.

Tarihlerden daha önemli bir sorun da var. "İnsan döngüde olmalı" ilkesi, insanın orada ne yapabileceğini söylemediği sürece boş kalır. Gerçek bir denetim için en az dört koşul gerekir. Denetleyen kişi, makinenin neden öyle karar verdiğini görebilmelidir. Düşünmek için zamanı olmalıdır. Karşı çıktığında cezalandırılmamalıdır. Ve ne sıklıkta karşı çıktığı ölçülmelidir. Eğer bir kurumda insanlar algoritmanın önerisini yüzde 99,9 oranında onaylıyorsa iki ihtimal vardır: Ya sistem kusursuzdur ya da denetim yoktur.

Peki sorumluluk kimde kalmalı? Sık önerilen bir cevap, yapay zekâya bir tür hukuki kişilik vermektir. Bu cevap ilk bakışta modern görünür, ama işe yaramaz. Sorumluluk, bedel ödeyebilen birine yüklenir. Makine utanmaz, işini kaybetmez, tazminat ödemez, hapiste yatmaz. Ona kişilik vermek, sorumluluğu birine yüklemek değil, buharlaştırmaktır.

Daha sağlam bir ilke, eski bir hukuk sezgisinden çıkar: Bir riski yaratan, onu azaltabilecek konumda olan ve ondan kazanç sağlayan kimse, bedelini de öncelikle o taşır. Bu ilkeye göre sorumluluk tek bir kişiye değil, güce göre paylaştırılır. Modeli geliştiren, bilinen zayıflıkları açıklamaktan sorumludur. Onu kullanmaya karar veren kurum, o işe uygun olup olmadığını sınamaktan ve itiraz yolu açmaktan sorumludur. Ekranın başındaki çalışan ise ancak gerçekten durdurma gücü ve zamanı olduğu ölçüde sorumludur.

Bu sıralamanın pratik bir sonucu var. Zarar gören kişi, hangi satır kodun hatalı olduğunu kanıtlamak zorunda kalmamalıdır. Kararın kendisini etkilediğini göstermesi yetmeli, sistemin makul biçimde sınandığını kanıtlama yükü ise kurumda olmalıdır. İlaçta, havacılıkta, gıdada böyle yapıyoruz. Kullanıcıdan kimyager olmasını beklemiyoruz.

Bu ilkelerin yeniliği caydıracağı söylenebilir. Tarih başka bir şey gösteriyor. Uçaklar, sorumluluk belirsiz olduğu için değil, her kazadan sonra kimin neyi düzelteceği belli olduğu için güvenli hâle geldi. Belirsiz sorumluluk yeniliği hızlandırmaz, yalnızca hatanın faturasını en zayıf halkaya keser.

Bu yazının önerdiği sınama tek cümleliktir ve her otomatik karar sistemi devreye girmeden önce sorulmalıdır: Bu sistem birine haksızlık ederse, o kişi kimin kapısını çalacak ve kapıyı açan kişinin kararı değiştirme gücü olacak mı? Cevap yoksa sistem hazır değildir. Algoritmalar karar verebilir. Ama hesap verebilen hâlâ yalnızca insanlar ve insanların kurduğu kurumlardır.
', now() - interval '20 seconds'),
  ('unutulan-sebeke', 'Elektrik şebekesi, enerji dönüşümünün unutulan yarısı', 'Dünyada 2.500 gigavatın üzerinde proje, prize takılmak için sırada bekliyor. Temiz enerjinin darboğazı artık panel değil, kablo.', 'Enerji', 'enes-oguz', '2026-12-27', 3, 'Bir günün şebekesi', 'media/unutulan-sebeke.jpg', 'Gün batımında sıralanan yüksek gerilim direkleri ve aralarında kopuk kalan bir hat', 'published', false, false, 'Güneş paneli fotoğraf verir. Rüzgâr türbini ufku değiştirir, açılışına bakan gelir. Yüksek gerilim direği ise kimsenin manzarasında istemediği, kimsenin kurdelesini kesmek için sıraya girmediği bir demir yığınıdır. Enerji dönüşümünün neden tökezlediğini anlamak için bu ilgi farkına bakmak iyi bir başlangıç.

Uluslararası Enerji Ajansı''na göre dünyada [2.500 gigavatın üzerinde proje](https://iea.org/reports/electricity-2026/executive-summary), yani rüzgâr ve güneş santralleri, bataryalar ve veri merkezleri, şebekeye bağlanmak için kuyrukta bekliyor. Şebekelere yılda yaklaşık 400 milyar dolar harcanıyor. Ajans, bu rakamın 2030''a kadar yarı yarıya artması gerektiğini söylüyor. Elektrik talebi ise yılda ortalama yüzde 3,6 büyüyecek.

Sorunun kökü zamanda. Bir güneş santrali bir iki yılda kurulur. Onu şehre bağlayacak uzun bir iletim hattı ise planlama, kamulaştırma, izin ve dava süreçleriyle on yılı bulabilir. Üretimin hızıyla iletimin hızı arasındaki bu makas açıldıkça ortaya tuhaf bir tablo çıkıyor: Bir yerde güneş santralleri fazla ürettiği için kapatılıyor, birkaç yüz kilometre ötede doğal gaz yakılıyor.

Üstelik mesele yalnızca daha çok kablo değil. Yüz yıllık şebeke, elektriğin birkaç büyük santralden milyonlarca eve tek yönde aktığı bir dünya için tasarlandı. Bugün milyonlarca çatı aynı zamanda küçük bir santral. Elektrik iki yönlü akıyor, üretim buluta ve rüzgâra göre dalgalanıyor. Aşağıdaki motorda bir günün talebini ve güneş üretimini yan yana görün. Güneşin payını artırdıkça öğlen fazlası büyüyor, akşam yokuşu dikleşiyor. Depolama ekleyince neyin değiştiğine, neyin değişmediğine bakın.

[[motor:sebeke]]

28 Nisan 2025''te İspanya ve Portekiz bu değişimin bedelini yaşadı. Bütün yarımada karardı, elektriğin geri gelmesi yer yer on saati buldu. Kesintinin ardından iki hazır açıklama yarıştı: Bir taraf yenilenebilir enerjiyi, diğer taraf bakımsızlığı suçladı. Avrupa''nın iletim işletmecileri için 49 uzmanın hazırladığı [nihai rapor](https://www.euronews.com/2026/03/20/perfect-storm-of-multiple-factors-behind-2025-iberia-power-blackout-experts-say) ise daha öğretici bir sonuca vardı. Ana sorun, sistemin gerilim yükselmesini denetleyememesiydi. Yenilenebilir santraller ani yükselişe uyum sağlayacak biçimde ayarlanmamıştı, işletmeciler de tehlikeyi gerçek zamanlı görememişti.

> Şebeke güneş yüzünden çökmedi. Güneşe göre yeniden düşünülmediği için çöktü.

Bu cümle önemli, çünkü yanlış ders çıkarmak çok kolay. Yenilenebilir enerjiyi yavaşlatmak çözüm değil. Gerilimi destekleyebilen cihazlar, bunu ödüllendiren piyasa kuralları ve santrallerin yalnızca ürettiği kilovatsaat için değil, sisteme verdiği istikrar için de para kazandığı bir düzen gerekiyor. Eski santraller bu hizmeti dönen dev kütleleriyle bedavaya veriyordu. Bedava olduğu için kimse farkına varmamıştı.

İyi haber şu: Beklemek zorunda olmadığımız çözümler var. Ajans, bugünkü hatları daha akıllı kullanarak [1.200 ila 1.600 gigavatlık projenin](https://iea.org/reports/electricity-2026/executive-summary) önünün açılabileceğini hesaplıyor. Hattın kapasitesini sabit bir sayıyla değil, o anki rüzgâr ve sıcaklığa göre belirlemek bunlardan biri. Rüzgâr estiğinde kablo soğur ve daha çok elektrik taşır. Eski direklerde iletkeni yenilemek bir başkası. Projelere "yılın birkaç günü üretimini kısabiliriz" koşuluyla erken bağlantı vermek de en hızlısı. Hiçbiri kurdele kesilecek kadar gösterişli değil. Belki de bu yüzden az konuşuluyorlar.

Depolama ise bu resmin çok sevilen, ama tek başına yetersiz parçası. Batarya, öğlen güneşini akşama taşır ve bunu çok iyi yapar. Ağustos güneşini ocağa taşıyamaz. Rüzgârlı bölgenin elektriğini sanayi bölgesine de götüremez. Zamanı kaydırmak için batarya, mekânı kaydırmak için hat gerekir. İkisi birbirinin rakibi değil, iki ayrı eksenidir.

Asıl zor kısım siyasette. Bir iletim hattının faydası ülkenin tamamına yayılır, yükü ise altından geçtiği köyde toplanır. Tarlasının ortasına direk dikilen çiftçiye "iklim için" demek adil bir teklif değildir. Hattın gelirinden pay vermek, güzergâhı baştan birlikte belirlemek, hassas bölgelerde hattı yer altına almak pahalı görünür. Yıllarca süren davalarla karşılaştırıldığında ise ucuzdur.

Enerji hedeflerinin dili de değişmeli. Ülkeler "şu yıla kadar şu kadar gigavat güneş" diye söz veriyor. Bunun yanına ikinci bir söz eklenmeli: Şu yıla kadar şu kadar kilometre hat, şu kadar bağlantı ve kuyrukta en fazla şu kadar bekleme süresi. Ölçülmeyen şey bütçe almaz. Bağlanmamış bir güneş paneli ise temiz enerji değil, tarlada duran pahalı bir camdır.

Dönüşümün ilk yarısını üretimi ucuzlatarak kazandık. İkinci yarısı, kimsenin fotoğrafını çekmediği direklerin arasında kazanılacak ya da kaybedilecek.
', now() - interval '21 seconds'),
  ('uyum-cagi', 'Uyum çağı: ısınan dünyada şehirleri yeniden kurmak', '2025 yazında 854 Avrupa kentinde yaklaşık 24.400 kişi sıcaktan öldü. İklim artık yalnızca bacaların değil, gölgenin, çatının ve bankların da konusu.', 'Şehir', 'enes-oguz', '2026-12-27', 3, '', 'media/uyum-cagi.jpg', 'Kavurucu güneş altında, ağaç koridorlarının ikiye böldüğü bir şehrin kuşbakışı planı', 'published', false, false, 'Sel görüntü verir, fırtına ses çıkarır. Sıcak ise sessizce öldürür. Çoğu zaman üst katta, yalnız yaşayan yaşlı birini, geceleyin. Ölüm belgesinde kalp yetmezliği yazar. 2025 yazında Avrupa''nın 854 kentinde sıcağa bağlı ölümlerin [yaklaşık 24.400 olduğu, bunun 16.500''ünün iklim değişikliğine atfedilebileceği](https://www.lshtm.ac.uk/newsevents/news/2025/climate-change-driven-summer-heat-caused-16500-additional-deaths-across-europe) tahmin edildi. Ölenlerin yüzde 85''i 65 yaşın üzerindeydi.

İklim tartışması uzun yıllar tek bir soruya kilitlendi: Isınmayı nasıl durdururuz? Bu soru hâlâ birinci sırada. Ama yanına ikinci bir soru geldi ve artık bekletilemiyor: Zaten ısınmış olan dünyada nasıl yaşayacağız?

Uzun süre bu ikinci soruyu sormak bile teslimiyet sayıldı. Uyumdan söz etmek, azaltmadan vazgeçmek gibi anlaşıldı. Oysa ikisi farklı zaman dilimlerinde çalışır. Bugün kesilen emisyon, torunlarımızın iklimini belirler. Bugün dikilen ağaç, on yıl sonraki temmuzu. İkisinden birini seçmek, yağmurda ya çatıyı onarmak ya şemsiye almak arasında seçim yapmaya benzer.

Şehirler sıcağı iki kez yaşar. Bir kez gökyüzünden, bir kez kendi bedenlerinden. Asfalt ve beton gün boyu ısıyı emer, gece geri verir. Klimalar içeriyi serinletirken sokağı ısıtır. Yoğun bir mahalle, birkaç kilometre ötedeki tarladan gece boyunca birkaç derece daha sıcak kalabilir. Bu fark doğanın değil, planlamanın eseridir ve planlamayla küçültülebilir.

Bunun en bilinen örneği Kolombiya''nın Medellín kenti. Yollar ve su yatakları boyunca ağaçlardan ve bitkilerden koridorlar kuruldu. Dünya Ekonomik Forumu''nun aktardığına göre kentte ortalama sıcaklık [2 derece düştü](https://www.weforum.org/stories/2024/01/nature-positive-cities-tackle-extreme-heat/). Kurulum 16,3 milyon dolara mal oldu, yıllık bakımı ise 625 bin dolar. Kişi başına 6,5 dolar. Çoğu belediyenin bir kavşak düzenlemesine harcadığından az.

> Gölge, ısınan bir şehirde manzara değil altyapıdır.

Bu cümleyi ciddiye alırsak bütçeler değişir. Ağaç, park ve bahçeler biriminin süs kalemi olmaktan çıkar, su borusu gibi planlanır: Hangi sokakta kaç metrekare gölge eksik? Otobüs durağında öğlen saatinde kaç derece var? En yakın serin mekâna, bastonla yürüyen biri kaç dakikada varır? Bu soruların her birinin sayısal bir cevabı vardır, ama çoğu belediyenin elinde o sayı yoktur.

Haritayı çizmeye başlayınca ikinci bir gerçek görünür. Ağaçların haritası ile gelirin haritası şaşırtıcı ölçüde örtüşür. Varlıklı mahalleler yeşildir, yoksul mahalleler gridir. Aynı kentte, aynı günde, iki insan farklı iklimlerde yaşar. Klima almak bu eşitsizliği çözmez, sokağa atılan sıcak havayla biraz daha büyütür. Uyumun ilk kuralı bu yüzden basittir: Önce en sıcak sokak. En çok dilekçe veren sokak değil.

İkinci kural, geçmişe bakmaktır. Mardin''in dar sokakları birbirine gölge verir. Akdeniz''in beyaz badanası ışığı geri çevirir. Avlular, kalın duvarlar, rüzgârı içeri alan kuleler, cumbaların altındaki serin kaldırım... Klimadan önce de insanlar sıcakta yaşadı ve bunu iyi bildi. Yirminci yüzyıl ucuz enerjiye güvenip bu bilgiyi unuttu. Her iklimde aynı cam kuleyi dikti. Uyum çağı kısmen bir hatırlama işidir.

Üçüncü kural en zorudur: Her yer kurtarılamaz. Kimi kıyılar yükselen denize, kimi dere yatakları sele bırakılacak. Bunu açıkça söylemek siyasetçi için ağırdır. Söylememek ise insanları, bir sonraki selde yıkılacak yere yeniden ev yapmaya teşvik etmektir. Dere yatağına verilen her yapı izni, gelecekteki bir cenazenin ön onayıdır.

Peki para? Birleşmiş Milletler, gelişmekte olan ülkelerin uyum için 2035''e kadar yılda [310 milyar doların üzerinde](https://www.unep.org/en/news-and-stories/press-release/slow-climate-adaptation-threatening-lives-and-economies) kaynağa ihtiyaç duyacağını hesaplıyor. 2023''te bu ülkelere giden uluslararası kamu finansmanı 26 milyar dolardı, üstelik bir önceki yıldan azdı. Uyumun finansman sorunu yapısal: Güneş santrali elektrik satar, ağaç gölge satmaz. Önlenen bir ölüm hiçbir bilançoda gelir olarak görünmez. Bu yüzden uyumu piyasanın kendiliğinden bulmasını beklemek boşunadır.

Yine de asıl eksik para değil, alışkanlık. Belediye başkanları köprü açar, serinlik açmaz. Oysa uyumun iyi yanı, faydasının çabuk ve yakında görülmesidir. Emisyon azaltan bir şehir, bütün dünyaya küçük bir iyilik yapar. Gölge diken bir şehir, kendi annesini korur. İklim siyasetinin en zor sorunu, bedelin bugün ve burada, faydanın yarın ve uzakta olmasıydı. Uyumda ikisi aynı sokakta buluşur.

Hazırlığın ölçütü aslında çok sade. Bir şehrin iklime hazır olup olmadığını strateji belgesinden değil, ağustos ayının en sıcak gününde, saat on dörtte, otobüs bekleyen yetmiş beş yaşındaki birinin nerede durduğundan anlarsınız. Gölgedeyse o şehir uyum çağına girmiştir.
', now() - interval '22 seconds'),
  ('genomun-siniri', 'İnsan genomuna dokunmanın sınırı nerede?', 'Hasta bir insanın hücrelerini düzeltmek ile henüz doğmamış birinin soyunu değiştirmek arasında bir çizgi var. O çizgi şimdi risk sermayesinin baskısı altında.', 'Toplum', 'enes-oguz', '2026-12-27', 3, '', 'media/genomun-siniri.jpg', 'Kuşaklar boyunca dallanan bir soyağacının kökünde parlayan tek bir düğüm', 'published', false, false, '2018''de Çinli araştırmacı He Jiankui, genleri CRISPR ile değiştirilmiş ikiz bebeklerin doğduğunu duyurdu. Dünya bunu ortak bir dehşetle karşıladı, araştırmacı üç yıl hapis yattı. Konu kapanmış görünüyordu. Sekiz yıl sonra New York''ta bir girişim, Origin Genomics, insan embriyolarında gen düzenleyicileri [deniyor](https://www.opb.org/article/2026/09/29/origin-genomics-mission-to-make-healthy-gene-edited-babies/). Amacı, yöntemin sağlıklı bebekler için yeterince güvenli olduğunu göstermek ve ABD''deki yasağı kaldırmaya ikna edecek veriyi toplamak. Dehşet, sekiz yılda iş planına dönüştü.

Önce kavramları ayıralım, çünkü tartışmanın yarısı bu ayrım yapılmadığı için boşa gidiyor. Hasta bir çocuğun karaciğerindeki geni düzelttiğinizde değişiklik onunla başlar, onunla biter. Döllenmiş yumurtayı düzenlediğinizde ise değişiklik, o kişinin bütün hücrelerine ve ileride çocuklarına geçer. Birincisi tedavidir. İkincisi, izin alamayacağınız insanlar adına verilen bir karardır.

2025''te gen ve hücre tedavisi alanının üç büyük kuruluşu, kalıtsal genom düzenlemesi için [on yıllık küresel bir moratoryum](https://alliancerm.org/press-release/moratorium-on-hhge/) istedi. Çağrının sahipleri teknoloji karşıtları değildi, aksine gen tedavisini geliştirenlerin kendisiydi. Gerekçeleri açıktı: Güvenlik kanıtlanmadı, etkiler geri döndürülemez, denetim altyapısı yok ve ciddi hastalıkların çoğu için zaten başka yollar var.

Bu son nokta çoğu zaman atlanıyor. Kalıtsal bir hastalık taşıyan çiftler, tüp bebek sırasında embriyoları test ettirip hastalığı taşımayanı seçebiliyor. Embriyo düzenlemeye gerçekten ihtiyaç duyacak, yani hiçbir sağlıklı embriyo elde edemeyecek çiftlerin sayısı çok az. Tıbbi ihtiyaç bu kadar darken ticari ilginin bu kadar geniş olması, asıl hedefin başka bir yerde olduğunu düşündürüyor: hastalığı önlemekte değil, daha iyisini vaat etmekte.

> "Hasta olmasın" ile "daha iyi olsun" arasında teknik bir fark yoktur. Bu yüzden farkı biz koymak zorundayız.

Aynı araç, aynı işlem, aynı laboratuvar. Orak hücreyi düzelten yöntem, boyu uzatmayı vaat eden bir pakete de konabilir. Boy ya da zekâ gibi özellikler binlerce genin ve çevrenin ortak ürünü olduğu için bu vaatler bugün bilimsel olarak zayıf. Ama pazarlama bilimin gerisinden değil, önünden gider. Bir ebeveynin "Çocuğum için elimden geleni yaptım mı?" kaygısı, dünyanın en kolay satılan korkularından biridir.

Burada sık duyulan itirazı ciddiye almak gerekir: Ebeveynler zaten çocuklarını biçimlendirmiyor mu? Pahalı okul, piyano dersi, yabancı dil... Genetik müdahale neden farklı olsun? Fark, geri dönüş hakkında. Çocuk piyanoyu bırakabilir, okulun değerlerine isyan edebilir. Genomuna yazılmış bir tercihi ise bırakamaz. Üstelik o tercihi yapanlar, hangi özelliğin değerli olduğuna kendi çağlarının modasıyla karar verir. Bir yüzyıl önce öjeni, kaba bir zorbalık olarak değil, dönemin saygın üniversitelerinin ilerici projesi olarak başlamıştı. Tarihin en tehlikeli fikirleri çoğu zaman iyilik kılığında gelir.

Eşitsizlik konusu da burada başka bir ağırlık kazanıyor. Zengin aile bugün çocuğuna daha iyi bir okul alabiliyor, ama iki çocuk sınava aynı biyolojiyle giriyor. Genetik üstünlük iddiası satılabilir hâle geldiğinde, üstünlük gerçek olmasa bile inancı gerçek olur. İşveren sorar, sigorta sorar, evlenilecek kişinin ailesi sorar. Ayrımcılık için genin çalışması gerekmez, çalıştığına inanılması yeterlidir.

Öte yandan mutlak yasağın da bir bedeli var. Bir ülke yasaklar, öteki izin verir. Uzmanlar şimdiden, parası olanların gevşek kurallı ülkelere gideceği bir [genom düzenleme turizminden](https://www.opb.org/article/2026/09/29/origin-genomics-mission-to-make-healthy-gene-edited-babies/) söz ediyor. Laboratuvar araştırmasını tümden durdurmak da insan gelişiminin ilk günlerini, düşüklerin nedenlerini, kısırlığı anlamamızı geciktirir. "Asla" demek kolaydır, ama "asla"nın sınır kapısında geçerliliği yoktur.

Bu yazı, sınırın üç soruyla çizilmesini öneriyor. Birinci soru: Değişiklik yalnızca rıza verebilecek kişiyi mi etkiliyor? Cevap evetse mesele tıbbın olağan kurallarıyla çözülür. İkinci soru: Aynı amaca, soyu değiştirmeden ulaşmanın bir yolu var mı? Varsa o yol seçilir. Üçüncü soru: Müdahale ağır bir hastalığı mı önlüyor, yoksa bir tercihi mi gerçekleştiriyor? Tercihse kapı kapalı kalmalıdır. Kalıtsal düzenlemenin bir gün düşünülebileceği alan, ancak bu üç sorudan geriye kalan o dar koridordur ve kararı da bir şirketin yönetim kurulu değil, toplum vermelidir.

On yıllık moratoryum isteyenlerin haklı olduğu nokta şu: Bu konuşmayı aceleye getirmek için iyi bir neden yok, yavaşlatmak için çok neden var. Doğmamış insanlar lobi yapamaz, imza toplayamaz, basın açıklaması veremez. Onların adına konuşabilen tek şey, bizim kendimize koyduğumuz sınırdır.

İnsan genomu, üç milyar harflik eski bir metin. İçinde hatalar, tekrarlar ve anlamını bilmediğimiz uzun bölümler var. Tek tek hastalar için düzeltme yapmak editörlüktür. Kitabın bundan sonraki bütün baskılarını değiştirmek ise başka bir yetki ister. O yetkiyi henüz kimse kimseye vermedi.
', now() - interval '23 seconds'),
  ('uzun-omur-kime', 'Uzun ömür herkese mi, yalnızca ödeyebilene mi?', 'Milyarderler ölümü geciktirecek ilacı arıyor. Oysa ömrü on yıldan fazla uzatan şey çoktan bulundu ve eşit dağıtılmıyor.', 'Toplum', 'enes-oguz', '2026-12-27', 3, '', 'media/uzun-omur-kime.jpg', 'Yan yana iki mum; biri uzun ve gür, öteki kısa ve sönmek üzere', 'published', false, false, 'ABD''de en zengin yüzde birlik dilimdeki erkekler, en yoksul yüzde birlik dilimdekilerden [14,6 yıl daha uzun yaşıyor](https://news.mit.edu/2016/study-rich-poor-huge-mortality-gap-us-0411). Kadınlarda fark 10,1 yıl. Bu sonuç, 1,4 milyar vergi kaydının incelendiği bir çalışmadan geliyor. Çalışmayı duyuran haberde bir de karşılaştırma var. ABD sağlık yetkililerinin tahminine göre bütün kanserleri iyileştirmek ortalama ömrü yaklaşık üç yıl uzatırdı.

Bir an durup bu iki sayıyı yan yana koyalım. Dünyanın en büyük tıbbi zaferi üç yıl. Zengin ile yoksul arasındaki fark, neredeyse onun beş katı. Uzun ömrün ilacı aranıyor diyoruz, ama en güçlü etkeni zaten biliyoruz. Yalnızca adı molekül değil, gelir.

Dünya ölçeğinde uçurum daha da derin. Dünya Sağlık Örgütü''ne göre ortalama ömrün en kısa olduğu ülkede insanlar, en uzun olduğu ülkedekilerden [33 yıl daha az yaşıyor](https://www.who.int/news/item/06-05-2025-health-inequities-are-shortening-lives-by-decades). Bu fark genetik değil. Temiz su, aşı, doğum hizmeti, eğitim, güvenli iş ve başını sokacak bir ev farkı.

Bu tabloya şimdi yeni bir katman ekleniyor. Uzun ömür araştırmalarına büyük servetler akıyor. Hücre gençleştirme, yaşlanmayı yavaşlatan ilaçlar, kişiye özel tarama programları... Bu araştırmaların bir kısmı ciddi ve değerli. Soru, başarılı olurlarsa ne olacağı.

İyimserler teknolojinin yayılma hikâyesini anlatır: Cep telefonu önce zenginlerin oyuncağıydı, sonra herkesin cebine girdi. Bu hikâye doğru, ama eksik. Cep telefonunun ucuzlaması için milyarlarca müşterinin beklemesi yetti. İlaçta ise fiyatı bekleyenlerin sayısı değil, patentin süresi ve sigortanın kararı belirler. Üstelik telefonu on yıl geç almak bir şey kaybettirmez. Ömrü uzatan ilacı on yıl geç almak, tanım gereği, kaybettirir.

Tarih iki ayrı örnek sunuyor. Aşılar kamu programlarıyla hızla yayıldı ve zengin ile yoksul çocuk arasındaki mesafeyi kapattı. HIV ilaçları ise zengin ülkelerde hayat kurtarmaya başladıktan sonra yıllarca Afrika''ya ulaşmadı ve bu yıllarda milyonlarca insan öldü. İki durumda da molekül aynıydı. Farklı olan, onun bir hak mı yoksa bir mal mı sayıldığıydı.

> Ölümde eşittik derlerdi. Uzun ömür satılmaya başladığında o son eşitliği de kaybedebiliriz.

Bunun ekonomik sonuçlarını düşünün. Servet, zaman içinde katlanarak büyür. Yüz yirmi yaşına kadar yaşayan ve servetini yönetmeyi sürdüren biri, seksen yaşında ölen birinden yalnızca kırk yıl daha fazla yaşamış olmaz, kırk yıl daha fazla faiz biriktirmiş olur. Miras gecikir, koltuklar boşalmaz, yönetim kurulları yaşlanır. Ölüm, kaba ama işleyen bir yeniden dağıtım aracıydı. Onun yerini neyin tutacağını konuşmadan ömrü uzatmak, eşitsizliği biyolojik bir kasaya koymaktır.

Bu, araştırmayı durdurmak için bir gerekçe mi? Hayır. Zengin ölmesin diye değil, yoksul da yaşasın diye itiraz etmek gerekir. Kimsenin ömrünü kısaltarak adalet sağlanmaz. Ama araştırmanın öncelikleri sorgulanabilir. Yaşlanma karşıtı bir ilaca harcanan paranın yanında, tansiyonu ölçülmeden inme geçiren milyonlar duruyor. Tansiyon ilacının hapı birkaç kuruş. Eksik olan, onu düzenli verecek sağlık ocağı.

Bugün elimizdeki en etkili uzun ömür reçetesi şaşırtıcı ölçüde sıradan. Sigara içmemek, hareket etmek, tansiyonu denetlemek, yalnız kalmamak, temiz hava solumak. Bu listenin her maddesi kişisel irade gibi görünür, ama çoğu adrese bağlıdır. Geceleri çalışan biri düzenli uyuyamaz. Parkı olmayan mahallede yürünmez. Ana yolun kenarındaki evin havasını sahibi seçmez. Yoksula "sağlıklı yaşa" demek, çoğu zaman ona suçlu olduğunu söylemektir.

O hâlde ne yapmalı? Bu yazı üç ilke öneriyor. Birincisi, kamu parasıyla yapılan araştırmadan doğan uzun ömür tedavilerinde fiyat ve erişim koşulu baştan yazılmalı. Riskin bir kısmını toplum aldıysa sonucun bir kısmı da toplumun olmalı. İkincisi, bir ülkenin sağlık başarısı ortalama ömürle değil, en uzun ve en kısa yaşayan kesimleri arasındaki farkla da ölçülmeli. Ortalama, iki kişiden biri aç diğeri tokken ikisinin de yarım doyduğunu söyler. Üçüncüsü, yeni teknoloji beklenirken eskisi dağıtılmalı. Kanıtlanmış ve ucuz olanın ulaşmadığı yere, kanıtlanmamış ve pahalı olan hiç ulaşmaz.

Bir gün gerçekten işe yarayan bir yaşlanma ilacı bulunabilir. O gün geldiğinde soracağımız ilk soru "Ne kadar uzatıyor?" olacak. İkinci soru ise daha önemli: "Kime?" Bu ikinci sorunun cevabını o gün bulamayız. Onu bugün, tansiyon hapını, temiz suyu ve sağlık ocağını nasıl dağıttığımıza bakarak zaten yazıyoruz.
', now() - interval '24 seconds'),
  ('zihinsel-mahremiyet', 'Zihinsel mahremiyet, yeni bir insan hakkı', 'Şili''de bir mahkeme, bir şirkete eski bir senatörün beyin verisini silmesini emretti. İnsanın son kapalı odası, ilk kez hukukun konusu oldu.', 'Toplum', 'enes-oguz', '2026-12-27', 3, '', 'media/zihinsel-mahremiyet.jpg', 'Başın içinde kilitli küçük bir kapı ve anahtar deliğinden sızan ışık', 'published', false, false, 'Guido Girardi, internetten alınabilen bir beyin dalgası başlığını kafasına taktı. Oyun ve kişisel gelişim için satılan sıradan bir ürün. Sonra verilerinin nereye gittiğini sordu ve beyin kayıtlarının şirketin sunucularında tutulduğunu öğrendi. Eski bir senatördü, dava açtı. 9 Ağustos 2023''te Şili Yüksek Mahkemesi, Emotiv adlı şirketin [bu verileri silmesine](https://law.stanford.edu/2026/04/27/even-chiles-neurorights-leave-inferred-mental-data-in-a-gray-zone/) karar verdi.

Mahkemenin dayanağı da en az karar kadar yeniydi. Şili, 2021''de anayasasını değiştirip beyin etkinliğinin ve ondan elde edilen bilginin özellikle korunacağını yazan ilk ülke olmuştu. Bir ülke ilk kez, insanın kafasının içini anayasa maddesi yaptı.

Çoğumuzun aklına gelen ilk tepki şu: Bu erken değil mi? Kimse düşüncelerimizi okuyamıyor ki. Bu itiraz yarı yarıya doğru. Tüketici başlıkları bugün aklınızdan geçen cümleyi okuyamaz. Ama dikkatinizin dağıldığını, yorulduğunuzu, bir görüntüye tepki verdiğinizi kabaca yakalayabilir. Mahremiyet için de cümleyi okumak gerekmez. Telefonunuz konuştuklarınızı dinlemese bile, nerede durduğunuzu ve neye üç saniye fazla baktığınızı bilmesi sizi tanımasına yetiyor.

Mahremiyet yasalarımız bugüne kadar hep bir varsayıma yaslandı: İnsan, paylaşmadığı şeyi saklar. Mektubunu zarfa koyar, perdesini çeker, sesini alçaltır. Düşünce ise bu önlemlerin hiçbirine ihtiyaç duymayan tek yerdi. Orwell bile en karanlık romanında, kafatasının içindeki birkaç santimetreküp dışında hiçbir şeyin insana ait olmadığını yazmıştı. O birkaç santimetreküp, varsayılan kaleydi.

> Söylediğimizi geri alamayız, ama söylemediğimiz bizimdir. Özgürlük bu farkın içinde yaşar.

Bu farkın kaybolması neyi değiştirir? Şunu: İnsan, düşüncelerinin sahibi olduğu kadar, onlara karşı çıkabildiği için özgürdür. Hepimizin aklından öfke, kıskançlık, saçmalık geçer. Çoğunu tartar, atar, bir kısmından utanırız. Karakter, geçen her düşüncenin değil, elenenlerden geriye kalanın adıdır. Eleme gerçekleşmeden önce kaydedilen bir zihin, sahibini henüz olmadığı biriyle suçlar.

Uluslararası toplum bu tehlikeyi erken fark etti. UNESCO üyeleri 12 Kasım 2025''te [nöroteknoloji etiği üzerine ilk küresel çerçeveyi](https://www.insideprivacy.com/emerging-technologies/unesco-adopts-first-global-framework-on-neurotechnology-ethics/) kabul etti. Metin, sinir verisini özellikle hassas sayıyor. Bu verinin yönlendirme amaçlı öneri sistemlerinde kullanılmasının yasaklanmasını, uykudaki insana pazarlama yapılmamasını, çocuklarda kullanımın tıbbi ve haklı gerekçelerle sınırlanmasını öneriyor. Uykuda pazarlama yasağının bir metne girmesi gereken bir çağda olduğumuzu not etmek gerekir. Kimse aklına gelmeyen bir şeyi yasaklamaz.

Fakat bu metin bağlayıcı değil. Şili örneği de bir boşluğu gösterdi. Mahkeme kaydedilmiş verinin silinmesini sağladı, ama o veriden çıkarılmış [puanların ve profillerin](https://law.stanford.edu/2026/04/27/even-chiles-neurorights-leave-inferred-mental-data-in-a-gray-zone/) ne olacağı belirsiz kaldı. Asıl değerli olan da ham sinyal değil, ondan üretilen yargıdır: "Dikkati kolay dağılıyor." "Riskten kaçınıyor." "Bu reklama tepki verdi." Kaydı silseniz de yargı kalır.

İlk büyük sınav muhtemelen işyerinde yaşanacak. Uykusuz kamyon şoförünü uyaran bir başlık, hayat kurtarabilir. Aynı başlık, çalışanın hangi toplantıda sıkıldığını da raporlayabilir. İkisi arasındaki fark cihazda değil, verinin nereye aktığında. Şoförün başlığı yalnızca şoförü uyarıyorsa araçtır. Yöneticinin ekranına düşüyorsa gözetimdir. "Çalışanın rızası var" demek burada yetmez. Kirasını ödemek zorunda olan birinin işverenine verdiği rıza, rızanın en zayıf türüdür.

Peki yeni bir hakka gerçekten gerek var mı? Mevcut mahremiyet ve düşünce özgürlüğü hakları yeterince geniş yorumlanamaz mı? Bu ciddi bir itiraz. Her yeni alet için yeni bir hak ilan edersek hakların ağırlığı azalır. Yine de zihinsel mahremiyetin ayrı bir yeri olduğunu düşünmek için iyi bir neden var. Düşünce özgürlüğü, düşündüğümüz için cezalandırılmamamızı güvenceye alır. Mahremiyet hakkı, paylaştığımız bilginin denetimini verir. Hiçbiri, paylaşmadığımız ve belki kendimizin bile farkında olmadığı bir iç durumun dışarıdan çıkarılmasını tam olarak kapsamaz. Aradaki boşluk küçük görünüyor, ama teknoloji tam oraya doğru ilerliyor.

Bu yazı, hakkın üç kısa cümleyle yazılabileceğini savunuyor. Kimse, zihinsel durumunu ölçen bir cihazı takmaya zorlanamaz ve takmadığı için kayba uğratılamaz. Beyin verisi, yalnızca toplandığı amaç için kullanılır ve satılamaz. Bu veriden çıkarılan yargılar da verinin kendisi kadar korunur. Üçüncü cümle en az konuşulan, ama en önemli olanı.

Yasalar genellikle felaketten sonra yazılır. Çevre hukuku nehirler yandıktan, iş güvenliği fabrikalar çöktükten sonra geldi. Kişisel veriyi de zaten satıldıktan sonra korumaya çalışıyoruz. Zihinsel mahremiyette elimize nadir bir fırsat geçti: Kapıyı, ilk hırsızdan önce kilitlemek. Bunun için cihazların mükemmelleşmesini beklemeye gerek yok. Aksine, çalıştıkları gün artık geç kalmış olacağız.
', now() - interval '25 seconds'),
  ('kuantum-abartisi', 'Kuantum abartısı ile kuantum gerçeği arasında', 'Kübit sayısı büyük harflerle duyurulur, hata oranı dipnotta kalır. Kuantumun gerçek hikâyesi o dipnotta yazıyor.', 'Teknoloji', 'enes-oguz', '2026-12-27', 3, 'Kuantum hata düzeltme', 'media/kuantum-abartisi.jpg', 'Gürültülü noktalardan oluşan bir alanda düzenli bir ızgaranın koruduğu tek berrak küre', 'published', false, false, 'Bir teknoloji hakkında yazılanları okurken işe yarayan bir alışkanlık vardır: Başlıktaki sayıya değil, başlıkta olmayan sayıya bakmak. Kuantum bilgisayar haberlerinde başlıktaki sayı kübitlerdir. Yüz kübit, bin kübit, on bin kübit. Başlıkta olmayan sayı ise hata oranıdır ve hikâyenin tamamı orada saklıdır.

Sıradan bir bilgisayarın yongası, milyarlarca kere milyarlarca işlemde bir hata yapar. Bugünün iyi kübitleri ise kabaca bin işlemde bir yanılıyor. Dışarıdan gelen bir titreşim, bir sıcaklık dalgalanması, yakından geçen bir ışın, hesabı bozmaya yetiyor. Yararlı bir kimya hesabı milyarlarca adım ister. Bin adımda bir düşen birinin milyarlarca basamaklı bir merdiveni çıkmasını beklemek gibi.

Çözüm, tek bir kübite güvenmemek. Pek çok kusurlu fiziksel kübit bir araya getirilir, birbirlerini sürekli denetler ve hep birlikte tek bir güvenilir "mantıksal" kübit oluşturur. Fikir otuz yıllık. Ama tehlikeli bir yanı vardı: Yeni kübitler eklemek, düzeltmeden daha çok hata getirebilirdi. Kalabalık bir komitenin tek kişiden daha kötü karar vermesi gibi.

Google''ın Willow yongası bu eşiğin aşılabildiğini gösterdi. Koruyucu ızgara her büyütüldüğünde hata oranı artmadı, [yarıdan fazla azaldı](https://arxiv.org/abs/2408.13687). 101 kübitlik ızgarada her düzeltme turundaki hata yaklaşık binde 1,4''e indi. Manşetlerde kalan "evrenin yaşından uzun sürecek hesap" cümlesiydi. Asıl tarihi sonuç ise buydu: Büyüdükçe iyileşen bir sistem. Aşağıdaki motorda fiziksel hata oranını ve ızgara boyutunu değiştirin. Eşiğin iki yanında dünyanın nasıl tersine döndüğünü göreceksiniz.

[[motor:hata-duzeltme]]

Motor aynı zamanda faturayı da gösteriyor. Güvenilir tek bir kübit için yüzlerce, bazen binlerce fiziksel kübit gerekiyor. Bu nedenle "Bin kübitlik makinemiz var" cümlesi ile "Bin kübitlik hesap yapabiliyoruz" cümlesi arasında uçurum var. İlki doğru olabilir. İkincisi, çoğu zaman henüz tek bir güvenilir kübit bile etmeyebilir.

> Kübit saymak, bir orkestranın kalitesini sandalye sayısıyla ölçmektir.

Abartının nasıl işlediğini anlamak için kimin konuştuğuna bakmak gerekir. Girişimci yatırım arıyor. Yatırımcı elindeki hissenin değerlenmesini istiyor. Üniversite fon bekliyor. Devlet, rakip devletin gerisinde kaldığından korkuyor. Gazeteci tıklanmak istiyor. Bu zincirde hiç kimsenin yalan söylemesi gerekmez. Herkes en iyimser doğruyu seçip bir sonrakine aktarır. Beşinci halkada geriye "Kanserin çaresi kuantumla bulunacak" cümlesi kalır.

Abartının ters yüzü de var ve o da aynı ölçüde yanıltıcı: "Kırk yıldır on yıl uzakta, demek ki hiç olmayacak." Bu yorum, gerçekten yaşanan ilerlemeyi görmüyor. Hata düzeltmenin eşik altında çalışması bir vaat değil, yayımlanmış bir ölçüm. IBM, hataya dayanıklı ilk büyük makinesi [Starling''i 2029 için hedefliyor](https://ibm.com/quantum/blog/qdc-2026) ve yüz milyon adımlık hesaplardan söz ediyor. Bu tarih kayabilir. Ama artık konuşulan şey bir hayal değil, bir mühendislik takvimi.

Alaycılık ile coşku, aynı tembelliğin iki biçimidir. İkisi de ayrıntıya bakmaktan kurtarır. Ayrıntıya bakmak isteyen için dört basit soru yeterli. Birincisi: Açıklanan sayı fiziksel kübit mi, mantıksal kübit mi? İkincisi: Çözülen problem birinin gerçekten ihtiyacı olan bir problem mi, yoksa makinenin iyi yapabildiği bir gösteri mi? Üçüncüsü: Karşılaştırma en iyi klasik yöntemle mi yapıldı, yoksa rakip bilerek zayıf mı seçildi? Google''ın 2019''daki ilk üstünlük iddiasına IBM''in itirazı tam olarak buydu. Dördüncüsü: Sonucu şirket mi duyurdu, bağımsız bir ekip mi doğruladı?

Bu dört soru yalnızca kuantum için geçerli değil. Füzyon, uzun ömür, yapay zekâ haberlerinde de işe yarar. Çünkü abartının dilbilgisi her alanda aynı: Gelecek zaman, geniş zaman gibi çekilir. "Yapabilir" sözcüğü, okuyana ulaşana kadar "yapıyor" olur.

Abartının gerçek bir bedeli de var. Yapay zekâ araştırması geçmişte iki kez, büyük vaatlerin boşa çıkmasının ardından parasız kaldı. "Yapay zekâ kışı" denen bu dönemlerde iyi fikirler de çöpe gitti, iyi araştırmacılar da başka işlere geçti. Şişirilen bir alan söndüğünde yalnızca balon sönmez, balonun içindeki gerçek de dağılır. Kuantumu ciddiye alanların abartıya en çok karşı çıkanlar olması bu yüzden şaşırtıcı değil.

Türkiye gibi sınırlı araştırma bütçesi olan ülkeler için bu ayrım bir strateji meselesi. En çok kübitli makineyi yapma yarışına girmek hem pahalı hem geç. Oysa hata düzeltme yazılımı, algoritma, soğutma ve ölçüm elektroniği, yetişmiş matematikçi ve fizikçi, yarışın her senaryosunda gerekli olacak. Altına hücumda kürek satmanın akıllıca olduğu söylenir. Burada kürek, insan yetiştirmektir.

Kuantum gerçeği, abartının anlattığından daha yavaş, alaycıların sandığından daha sağlam. İkisinin arasında durmak heyecansız görünebilir. Ama teknolojinin gerçekten değiştiği anlar genellikle manşette değil, birinin sıkıcı bir grafikte çizginin ilk kez aşağı döndüğünü fark ettiği yerdedir.
', now() - interval '26 seconds'),
  ('ay-kimin', 'Uzayda mülkiyet: Ay kimin?', '1967''de bütün dünya Ay''ın kimsenin olmadığında anlaştı. Kimsenin olmayan bir yerden alınan suyun kimin olduğunu ise yazmayı unuttu.', 'Uzay', 'enes-oguz', '2026-12-27', 3, '', 'media/ay-kimin.jpg', 'Yüzeyi parsel çizgileriyle bölünmüş, üzerinde rengârenk sınır kazıkları duran Ay', 'published', false, false, 'Ay''da kimse arsa sahibi olamaz. Bu cümle, uzay hukukunun en açık cümlesi. 1967 tarihli Dış Uzay Antlaşması''nın ikinci maddesi, Ay''ın ve diğer gök cisimlerinin kullanım ya da işgal yoluyla ulusal mülkiyete geçirilemeyeceğini söyler. Soğuk Savaş''ın ortasında, Ay''a varmak üzere olan iki süper güç, bayrağın tapu anlamına gelmeyeceğinde anlaşmıştı.

Ama antlaşmayı yazanlar bir soruyu açık bıraktı. Denizin sahibi yoktur, balık ise onu tutanındır. Peki Ay''ın buzu? Onu çıkaran, onun sahibi olur mu?

Bu soru altmış yıl boyunca seminer konusuydu, çünkü kimse Ay''dan bir şey çıkaracak durumda değildi. Artık durum değişiyor. Güney kutbundaki su buzu, kalıcı bir üssün hem suyu hem yakıtı olabilir. Üstelik bu buz her yerde değil. Birkaç krater çevresinde ve neredeyse sürekli güneş alan birkaç sırtın yakınında. Yani hukukun belirsiz bıraktığı yer, tam da herkesin gitmek istediği yer.

Bugün masada birbirine rakip iki okuma var. Amerika Birleşik Devletleri''nin yorumuna göre yasak, yerinde duran Ay için geçerlidir. Çıkarılan kaynak ise çıkaranındır. ABD''nin öncülük ettiği Artemis Anlaşmaları da bunu söylüyor: Kaynak çıkarmak kendiliğinden [mülk edinme sayılmaz](https://www.mcgill.ca/iasl/article/after-artemis-ii). Bu metni Eylül 2026 itibarıyla [76 ülke](https://www.nasa.gov/news-release/nasa-celebrates-as-artemis-accords-surpasses-75-signatories/) imzaladı.

İkinci okuma, 1979 tarihli Ay Anlaşması''ndan geliyor. O metin, Ay''ı ve kaynaklarını insanlığın ortak mirası sayar ve kaynaklar çıkarılmaya başlandığında uluslararası bir düzen kurulmasını ister. Kulağa adil geliyor. Ne var ki Ay''a insan gönderebilen hiçbir ülke bu anlaşmaya taraf olmadı. Gidebilenlerin imzalamadığı bir kural, gidenleri bağlamıyor.

Çin''in tutumu da ilginç. McGill Üniversitesi''ndeki [bir değerlendirmeye göre](https://www.mcgill.ca/iasl/article/after-artemis-ii) Pekin, bir devletin yerindeki kaynakları başkalarını dışlayacak biçimde sürekli işgal etmesine karşı çıkıyor. Bunu okuyanlar, sözün Artemis''in "güvenlik bölgelerine" yöneldiğini düşünüyor.

> Ay''da kimse duvar öremez. Ama herkes "Buraya yaklaşma, tehlikeli" diyebilir.

Güvenlik bölgesi fikri makul görünür. Bir iniş aracının motoru, keskin Ay tozunu kilometrelerce uzağa fırlatır. Komşu üssün camlarını, panellerini çizer. Belirli bir mesafe bırakmak gerekir. Peki bu mesafe ne kadar? Onu kim belirler? En iyi kraterin kenarına ilk varan ülke, çevresine geniş bir güvenlik bölgesi ilan ederse, mülkiyet iddia etmeden mülkiyetin bütün faydasını elde etmez mi? Tarih, haritada adı konmamış ama kimsenin giremediği bölgelerle dolu.

Çözüm arayışı sürüyor, ama yavaş. Birleşmiş Milletler''in uzay komitesindeki çalışma grubu 2027''ye kadar [bağlayıcı olmayan ilkeler](https://www.mcgill.ca/iasl/article/after-artemis-ii) hazırlamayı hedefliyor. 2026 baharındaki taslak, üzerinde anlaşılamamış bölümleri gösteren köşeli ayraçlarla doluydu. İlk insanlı iniş 2028 başı için planlanıyor. Hukuk ile roket arasındaki yarışta roket önde.

Dünyadan alınacak örnekler var. Antarktika bunların en iyisi. Yedi ülkenin toprak iddiası bulunan kıta, 1959''daki antlaşmayla bilime ayrıldı, iddialar donduruldu, askeri faaliyet yasaklandı. Maden yasağı da sonradan eklendi. Altmış yılı aşkın süredir işliyor. İkinci örnek deniz yatağı. Uluslararası sulardaki madenler için bir otorite kuruldu, izin ve pay esasına dayanan bir düzen tasarlandı. Üçüncüsü ise bir uyarı: On beşinci yüzyılda İspanya ve Portekiz, henüz görmedikleri kıtaları bir çizgiyle paylaşmıştı. Orada yaşayanlara kimse sormadı.

Ay''da soracak kimse yok, bu işi kolaylaştırıyor. Yine de söz hakkı olması gereken birileri var: henüz gidemeyenler. Bugün uzay programı olmayan bir ülke, elli yıl sonra gitmek istediğinde güney kutbunun en iyi noktaları dolmuş olabilir. "İlk gelen alır" ilkesi, kulağa tarafsız gelir. Gerçekte ise yalnızca bugün zengin olanlar için yazılmış bir kuraldır.

Bu yazı, iki aşırı ucun arasında uygulanabilir bir yol öneriyor. Çıkarılan kaynağa sahip olunabilsin, çünkü bu olmadan kimse yatırım yapmaz. Ama yer sahipliği hiçbir biçimde olmasın. Güvenlik bölgelerinin üst sınırı ölçüyle belirlensin, süresi olsun ve terk edildiğinde kendiliğinden ortadan kalksın. Kim nerede ne kadar çıkarıyor, herkese açık bir kayıtta yazılsın. Çıkarılan değerin küçük bir yüzdesi, henüz gidemeyen ülkelerin bilim insanlarına yer ayıran ortak bir fona aksın. Ve Apollo 11''in indiği yer ile bilimsel değeri çok yüksek birkaç krater, kimsenin dokunamayacağı bir koruma alanı ilan edilsin.

Bunlar ütopik görünebilir. Oysa 1967''de iki düşman süper gücün Ay''ı kimseye ait olmayan bir yer ilan etmesi çok daha ütopikti ve oldu. Olabilmesinin bir nedeni vardı: Henüz kimse orada değildi. Kaybedecek bir şeyi olmayanlar adil kurallar yazabilir. İlk şirket ilk tankeri doldurduktan sonra aynı masaya oturmak çok daha zor olacak.

Ay kimin? Hukukun cevabı "hiç kimsenin". Bu cevap iki anlama gelebilir: hepimizin ya da önce davrananın. Önümüzdeki birkaç yıl, hangi anlamın geçerli olacağına karar vereceğimiz kısa bir aralık.
', now() - interval '27 seconds'),
  ('tukenen-toprak', 'Tükenen toprak: görünmeyen kriz', '"Altmış hasadımız kaldı" cümlesi yanlış. Doğrusu daha az dramatik, ama daha rahatsız edici: Toprağı, oluşma hızından onlarca kat hızlı kaybediyoruz.', 'Çevre', 'enes-oguz', '2026-12-27', 3, 'Tarlanın ömrü', 'media/tukenen-toprak.jpg', 'Toprağın katmanlarını gösteren kesit; üstteki ince koyu tabaka rüzgârla dağılıyor', 'published', false, false, 'Yıllardır dolaşan ürkütücü bir cümle var: "Dünyada yalnızca altmış hasat kaldı." Konferanslarda, belgesellerde, bakanların ağzından duyuldu. Kaynağını bulmaya çalışan araştırmacılar bir şey bulamadı, çünkü [bilimsel bir dayanağı yok](https://ourworldindata.org/soil-lifespans). Toprakların çok büyük kısmının ömrü bundan uzun.

Bir krizi anlatmak için uydurulmuş bir sayı kullanmanın bedeli ağır olur. Sayı çürütüldüğünde insanlar krizin de uydurma olduğunu düşünür. Oysa toprak krizi gerçek ve gerçek hâliyle yeterince ciddi. Aynı incelemeye göre geleneksel yöntemlerle işlenen toprakların [yaklaşık yüzde 16''sının](https://ourworldindata.org/soil-lifespans) ömrü yüz yıldan az. Altıda bir. Altmış hasat değil, ama torunlarımızın göreceği bir tarih.

Türkiye''deki tablo daha somut. Uzmanlara göre ülkede her on altı yılda bir santimetre toprak kaybediliyor. Aynı bir santimetrenin oluşması ise [yaklaşık beş yüz yıl](https://www.hurriyetdailynews.com/turkiye-loses-1-centimeter-of-soil-every-16-years-expert-warns-216504) sürüyor. Yılda 642 milyon ton toprak, suyla ve rüzgârla yerinden gidiyor. Hesap basit: Biriktirdiğimizin otuz katını harcıyoruz. Aşağıdaki motorda kendi tarlanızı kurun, işleme biçimini değiştirin ve toprağın kaç yıl dayanacağına bakın.

[[motor:toprak]]

Peki bu kriz neden görünmez? Çünkü ustaca gizleniyor. Toprak incelirken verim hemen düşmez. Gübre artırılır, sulama artırılır, daha dayanıklı tohum ekilir. Rakamlar iyi görünür. Bankadaki paranın azaldığını, kredi kartıyla alışverişe devam ettiğimiz için fark etmemeye benzer. Kart bir gün reddedilir.

Bir de hayal gücü sorunu var. Orman yandığında dumanı görürüz. Buzul eridiğinde fotoğrafı çekilir. Toprak ise zaten yerdedir, üzerine basılır, "kirli" sözcüğünün eş anlamlısıdır. Oysa bir avuç sağlıklı toprakta, yeryüzündeki insan sayısından daha çok canlı yaşar. Bakteriler, mantar iplikleri, solucanlar, daha adını koymadığımız türler. Ölü bir zemin değil, gıdamızın yaklaşık yüzde 95''ini borçlu olduğumuz canlı bir doku.

> Toprak, yağmurun elinden tutan şeydir. Tutamadığında ona sel diyoruz.

Birleşmiş Milletler Gıda ve Tarım Örgütü''ne göre 1,7 milyar insan, insan eliyle bozulmuş topraklar yüzünden [verimin yüzde 10 düştüğü](https://www.fao.org/newsroom/detail/fao-report--1.7-billion-people-experience-lower-crop-yields-due-to-land-degradation/en) bölgelerde yaşıyor. Aynı rapor umut veren bir hesap da yapıyor: Bu bozulmanın yalnızca onda biri geri çevrilirse, her yıl 154 milyon insan daha beslenebilir. Yeni orman kesmeden, yeni ova sürmeden.

Üstelik çözüm bilinmez değil. Toprağı sürekli sürmek onu yumuşatır, ama rüzgâra ve yağmura açık bırakır. Az sürmek, hasattan sonra tarlayı çıplak bırakmayıp örtü bitkisi ekmek, yamacı yukarıdan aşağıya değil, eğime dik sürmek, ağaç sıraları dikmek. İncelemede örtü bitkisi ekilen hiçbir deneme alanında toprağın ömrü yüz yılın altına düşmemişti. Teraslama, eğimli arazide kısa ömürlü toprak oranını [yüzde 37''den yüzde 2''ye](https://ourworldindata.org/soil-lifespans) indiriyor. Anadolu''nun, Akdeniz''in, And Dağları''nın köylüleri bu taş duvarları binlerce yıl önce ördü. Terk ettiğimiz teraslar, unuttuğumuz bir mühendisliğin harabeleridir.

Öyleyse neden uygulanmıyor? Soruyu çiftçiye sormak yerine tarlanın sahibine sormak gerekir. Tarım arazilerinin önemli bir bölümü kirayla işleniyor ve kira çoğu zaman yıldan yıla yapılıyor. Seneye o tarlada olup olmayacağını bilmeyen biri, meyvesini on yılda verecek bir yatırımı neden yapsın? Toprağı korumak uzun vadeli bir iştir, sözleşme ise kısa vadeli. Bu uyumsuzluk çözülmeden dağıtılan bilgilendirme broşürleri, tarlanın kenarında rüzgârla birlikte uçar.

Buradan basit bir politika önerisi çıkıyor. Tarım desteği, ne kadar üretildiğine göre değil, toprağın ne durumda bırakıldığına göre verilmeli. Tarladaki organik madde oranı beş yılda bir ölçülsün. Artıran ödüllendirilsin, azaltanın desteği kısılsın. Kiracı, iyileştirdiği toprağın değerinden pay alsın. Bugün araba satarken kilometresine bakıyoruz, tarla satarken toprağının sağlığına bakmıyoruz. Bir "toprak karnesi" bunu değiştirebilir.

Şehirlinin payı da var. Her ovaya bir organize sanayi, her verimli düzlüğe bir konut projesi oturttuğumuzda, beş yüz yılda oluşan bir santimetreyi bir öğleden sonrada betonla mühürlüyoruz. Erozyonla kaybedilen toprağın belki bir ihtimali vardır, üzerine beton dökülenin yoktur. İmar planında birinci sınıf tarım toprağının karşılığı "boş arsa" olmamalı.

Tarihçiler, Mezopotamya''dan Roma''ya kadar pek çok uygarlığın çöküşünde toprağın payını tartışır. Hiçbiri bir sabah uyanıp toprağının bittiğini görmedi. Yavaş yavaş, her kuşak bir öncekinden biraz daha azını miras alarak oraya vardı. Her kuşak da gördüğünü normal sandı.

Sonuçta ihtiyacımız olan şey dürüst bir muhasebe. Bir ülke tarımsal büyümesini açıklarken, o büyüme uğruna kaybettiği toprağı da aynı tabloda göstermeli. Bir fabrika, makinesini satıp kâr açıklayamaz. Biz ise tarlamızı eritip rekor hasat açıklayabiliyoruz. Altmış hasadımız kalmadı. Ama her hasatta, bir sonrakinden biraz çalıyoruz. Bunun için uydurulmuş bir sayıya ihtiyacımız yok, doğru sayıya bakacak cesarete ihtiyacımız var.
', now() - interval '28 seconds'),
  ('goc-tek-cikis-mi', 'Göç, yaşlanan ülkelerin tek çıkışı mı?', 'Birleşmiş Milletler bir zamanlar hesapladı: Güney Kore, yaşlanmasını yalnızca göçle durdurmak isteseydi 5,1 milyar göçmene ihtiyaç duyardı. Çare başka yerde, ama göçsüz de değil.', 'Toplum', 'enes-oguz', '2026-12-27', 3, 'Üç kolla denge aramak', 'media/goc-tek-cikis-mi.jpg', 'Yaşlı bir şehre uzanan köprü üzerinde yürüyen farklı renklerde insan siluetleri', 'published', false, false, '2000 yılında Birleşmiş Milletler nüfus uzmanları tuhaf bir soru sordu: Yaşlanan ülkeler, çalışan ile emekli arasındaki dengeyi yalnızca göçle korumak isteseydi kaç göçmene ihtiyaç duyardı? Güney Kore için çıkan cevap [5,1 milyardı](https://www.un.org/en/development/desa/population/publications/pdf/ageing/replacement-chap4-ko.pdf). Yazım hatası değil, milyar. O yıllarda dünya nüfusu altı milyardı.

Uzmanlar bunun gerçekçi olmadığını elbette biliyordu. Hesabın değeri de buradaydı. Yaşlanmayı göçle durdurmak, akan bir musluğun altına giderek daha büyük kovalar koymaktır. Çünkü göçmenler de yaşlanır. Bugünün otuz yaşındaki işçisi, otuz beş yıl sonra emeklidir ve onun yerine de birilerinin gelmesi gerekir.

Aynı raporun az anılan satırları ise başka bir şey söylüyor. Kore''nin toplam nüfusunu sabit tutmak için gereken göçmen sayısı 1,5 milyon, çalışma çağındaki nüfusu sabit tutmak için gereken ise 6,4 milyon olarak hesaplanmıştı. Zor, ama hayal değil. Yani göç, yaşlanmayı durduramaz, nüfusun küçülmesini yavaşlatabilir. Bu iki cümleyi karıştıran siyaset, ya mucize vaat eder ya kıyamet.

Bugünün Avrupa''sında tablo benzer. Avro bölgesinde çalışma çağındaki her yüz kişiye karşılık 65 yaş üstü nüfus [35''ten 2050''de 51''e](https://www.ecb.europa.eu/press/economic-bulletin/focus/2026/html/ecb.ebbox202606_03~93f1f1d53c.fr.html) çıkacak. Üstelik bu projeksiyon, yılda ortalama 1,4 milyon kişilik net göçü zaten içeriyor. Göç hesaba katılmış hâlde bile oran yükseliyor. Aşağıdaki motorda dengeyi korumak için elinizde üç kol var. Yalnızca birini çekerek hedefe ulaşmayı deneyin.

[[motor:uc-kol]]

Motorun gösterdiği şey, tartışmanın çoğunda eksik olan şey: Göç bir seçenek, ama tek seçenek değil ve tek başına hiçbir seçenek yetmiyor. Altmışlı yaşlarındaki insanların isterse çalışabilmesi, işgücüne katılamayan kadınların önündeki engellerin kalkması ve verimliliğin artması aynı denklemin parçaları. Bu yüzden "Ya göçmen alırız ya çökeriz" cümlesi de "Göçmene ihtiyacımız yok" cümlesi de hesabın yarısını saklıyor.

> Göç, yaşlanmanın ilacı değil, zaman kazandıran bir nefestir. Nefesi ne için kullandığınız önemlidir.

Tartışmada iki tarafın da duymak istemediği şeyler var.

Göçü savunanlar çoğu zaman yalnızca ekonomiyi anlatır ve gelenleri "işgücü" diye anar. Yazar Max Frisch bu körlüğü Avrupa''nın misafir işçileri için yıllar önce bir cümleyle özetlemişti: İşgücü çağırdık, insanlar geldi. İnsan, diliyle, inancıyla, çocuklarıyla gelir. Okul ister, ev ister, saygı ister. Bunlara yatırım yapmadan yalnızca eline ihtiyaç duyulan bir insan topluluğu yaratmak, sorunu bir kuşak sonraya ertelemektir. Mahallede kiranın yükseldiğini, sınıfın kalabalıklaştığını söyleyen yerli halk da hemen ırkçılıkla suçlanmamalı. Konut ve okul yatırımı yapılmadığında bu sıkışma gerçektir ve en çok, göçmenle aynı mahallede yaşayan yoksulu sıkar.

Göçe karşı çıkanlar ise çoğu zaman şu soruyu yanıtsız bırakır: Annenizin bakımını kim üstlenecek? Hasadı kim toplayacak, inşaatı kim bitirecek? Yaşlanan ülkelerin hastaneleri, tarlaları, bakımevleri bugün de büyük ölçüde göçmen emeğiyle ayakta. Bu emeği görünmez kılıp gelenlere kapıyı kapatmak, evi temizleyen kişiye teşekkür etmek yerine onun varlığını inkâr etmektir.

Bir de haritanın öbür ucu var. Her göçmen, bir yerden ayrılır. Hemşiresini Londra''ya, yazılımcısını Berlin''e kaptıran ülke, o insanın eğitiminin parasını ödemiş ve karşılığını alamamıştır. Türkiye bu hikâyenin iki yanını da yaşıyor. Hem milyonlarca insana ev sahipliği yapıyor hem de yetişmiş gençlerini gönderiyor. Yaşlanan zengin ülkelerin, genç ve yoksul ülkelerin insan sermayesini bedavaya devralması, kalkınma yardımının tersine çevrilmiş hâlidir. Adil olan, eğitim maliyetinin paylaşıldığı, gidenin birikimiyle geri dönebildiği anlaşmalardır.

Zamanın da sınırlı olduğunu hatırlamak gerekir. Bugün göç veren ülkelerin çoğunda doğurganlık da hızla düşüyor. Meksika, Hindistan ve Türkiye artık yenilenme düzeyinin altında. Zengin ülkeler genç göçmenin tükenmez bir kaynak olduğunu sanıyor. Birkaç on yıl sonra ülkeler göçmeni durdurmak için değil, çekebilmek için yarışıyor olabilir.

O hâlde başlıktaki soruya dönelim. Göç tek çıkış mı? Hayır. Çıkış mı? Tek başına o da değil. Göç, iyi yönetildiğinde topluma uyum sağlaması için on ya da yirmi yıl kazandırır. O süre, emeklilik düzenini yenilemeye, bakım işini saygın bir mesleğe dönüştürmeye, kadınların ve yaşlıların çalışma hayatındaki yerini genişletmeye harcanırsa işe yarar. Harcanmazsa aynı sorun, daha büyük ve daha gergin olarak geri gelir.

Belki de ölçüyü değiştirmek gerekiyor. Bir ülke göç politikasını kaç kişi aldığıyla değil, gelenlerin çocuklarının otuz yıl sonra o ülke için "biz" deyip demediğiyle değerlendirmeli. "Biz" diyebiliyorlarsa göç bir çözümün parçası olmuştur. Diyemiyorlarsa yaşlanan ülke yalnızca yaşlanmamış, aynı zamanda yalnızlaşmış demektir.
', now() - interval '29 seconds'),
  ('gida-guvenligi', 'Tehlike bölgesi: mutfağımızdaki görünmez saat', 'Gıda güvenliği yalnızca fabrikaların değil, her mutfağın meselesi. Bir tabak yemeğin oda sıcaklığında geçirdiği saatleri birlikte ölçelim.', 'Bilim', 'ela', '2026-12-12', 1, 'Tehlike bölgesi simülatörü', 'builtin:food', '', 'published', true, true, 'Akşam yemeğinden kalan pilav tezgâhta soğumaya bırakılır, sonra unutulur. Sabah buzdolabına kaldırılır ve öğlen yeniden ısıtılır. Çoğumuz için sıradan bir gün. Mikrobiyoloji için ise bakterilerin saatlerce katlanarak çoğaldığı bir fırsat.

Gıda güvenliğinde sık kullanılan kavramlardan biri *tehlike bölgesi*dir: yaklaşık 5 °C ile 60 °C arasındaki sıcaklık aralığı. Bu aralıkta pek çok bakteri hızla çoğalabilir ve uygun koşullarda bazı türlerin sayısı yaklaşık 20 dakikada iki katına çıkar.

> Yemeği bozan şey çoğu zaman tarif değil, saattir.

İki katına çıkmak masum görünür. Ama 100 bakteri 20 dakikada 200, bir saatte 800, dört saatte yüz binlerce olur. Aşağıdaki motor bu büyümeyi basitleştirilmiş bir modelle canlandırıyor. Sıcaklığı ve süreyi değiştirip sonucun nasıl değiştiğini izleyin.

[[motor:tehlike-bolgesi]]

Yaygın öneri, bozulabilir gıdaların oda sıcaklığında iki saatten, ortam 32 °C''nin üzerindeyse bir saatten fazla bekletilmemesidir. Büyük tencereler küçük kaplara bölünerek daha hızlı soğutulabilir. Yeniden ısıtırken yemeğin her noktasının iyice ısındığından emin olmak gerekir.

Bu yazının doktrini basit: gıda güvenliği bir laboratuvar bilgisi olarak kalmamalı, her mutfağın gündelik alışkanlığına dönüşmeli. Görünmez saati görünür kılmak, bunun ilk adımı.
', now() - interval '30 seconds'),
  ('matrisin-duzeni', 'Matrisin sessiz düzeni: denklemleri adım adım çözmek', 'Üç bilinmeyenli bir sistemi çözen yüz satırlık bir C programı, sayısal analizin en zarif fikirlerinden birini saklıyor.', 'Teknoloji', 'can', '2026-12-09', 1, 'Gauss eliminasyonu motoru', 'builtin:matrix', '', 'published', true, true, 'Lisede öğrendiğimiz yok etme yöntemi aslında bir algoritmadır. Bilgisayarlar onu her gün milyarlarca kez çalıştırır: köprülerin yük hesabında, hava tahmininde, oyunların fizik motorlarında.

Gauss eliminasyonu, bir denklem sistemini genişletilmiş bir matris olarak yazar ve satır işlemleriyle onu üst üçgen bir biçime indirir. Sonra son satırdan yukarı doğru çözüm tek tek bulunur. Kısmi pivotlama ise her adımda sütundaki mutlak değeri en büyük elemanı öne alarak yuvarlama hatalarını azaltır.

> Karmaşık görünen bir sistem, doğru sırayla sorulan basit sorulara bölünebilir.

Aşağıdaki motor, Project-3 deposundaki C programının yaptığını tarayıcıda yapıyor. Katsayıları değiştirin ve her satır işlemini adım adım izleyin.

[[motor:gauss]]

Orijinal programda determinant sıfır olduğunda bir uyarı yok. Pivot sıfıra yaklaştığında sonuç anlamsızlaşır. Yukarıdaki motor bu durumu yakalıyor ve sistemin tek bir çözümü olmadığını söylüyor. İyi bir algoritma yalnızca doğru cevabı bulmaz, cevap olmadığında da bunu dürüstçe söyler.
', now() - interval '31 seconds'),
  ('on-bes-dakika', 'On beş dakikalık şehir bir lüks mü, bir hak mı?', 'Gündelik ihtiyaçlarımızın yürüme mesafesinde olması, planlamanın yeni pusulası olabilir mi?', 'Şehir', 'defne', '2026-12-05', 1, '', 'builtin:city', '', 'published', true, true, 'Bir sabah ekmek almak, çocuğu okula bırakmak ve bir parkta oturmak için arabaya ihtiyaç duymadığınızı düşünün. On beş dakikalık şehir fikri tam olarak bunu sorar: gündelik hayatın temel ihtiyaçları yürüme ya da bisiklet mesafesinde olabilir mi?

Ortalama yürüme hızıyla on beş dakika, bir kilometreden biraz fazla bir yarıçap demek. Bu çemberin içine okul, sağlık ocağı, pazar ve yeşil alan sığdırmak, planlamanın ölçeğini otomobilden insana çevirmeyi gerektirir.

> Şehri ölçmenin en adil birimi adımdır.

Bu yazı, yaya ölçeğinin bir tercih değil bir hak olarak ele alınması gerektiğini savunuyor.
', now() - interval '32 seconds'),
  ('algoritmik-adalet', 'Algoritmik adalet: karar veren kodu kim denetler?', 'Kredi başvurusundan iş ilanına kadar, görünmeyen kurallar hayatımıza yön veriyor. Şeffaflık bir lütuf değil, bir zorunluluk.', 'Toplum', 'arda', '2026-12-01', 1, '', 'builtin:law', '', 'published', true, true, 'Bir başvurunun reddedildiğini öğrenirsiniz, ama nedenini kimse açıklayamaz. Çünkü kararı bir insan değil, eğitildiği verinin izlerini taşıyan bir model vermiştir.

Algoritmik kararların hukuktaki yeri hâlâ tartışmalı. Bu yazı, etkilenen herkesin kararın gerekçesini öğrenme hakkı olması gerektiğini savunuyor.

> Açıklanamayan bir karar, itiraz edilemeyen bir karardır.

Şeffaflık, denetlenebilirlik ve itiraz yolu: genç bir hukuk doktrininin üç sütunu.
', now() - interval '33 seconds'),
  ('dijital-yalnizlik', 'Bağlantılı ama yalnız: ekranın öbür yüzü', 'Hiç bu kadar çok bağlantımız olmamıştı. Peki neden bu kadar yalnız hissediyoruz?', 'Toplum', 'arda', '2026-11-26', 1, '', 'builtin:alone', '', 'published', false, true, 'Telefonumuz cebimizde titreşir, bildirimler akar, ama akşamın sonunda konuştuğumuz insan sayısı azalır.

Bu yazı, dijital bağlantının yüz yüze ilişkinin yerine değil yanına konması gerektiğini tartışıyor.

> Bağlantı bir altyapıdır, yakınlık ise bir emektir.
', now() - interval '34 seconds'),
  ('su-ayak-izi', 'Bir fincan kahvenin görünmeyen suyu', 'Tükettiğimiz her ürün, üretim zincirinde fark etmediğimiz kadar su taşır. Su ayak izi kavramına yakından bakış.', 'Çevre', 'ela', '2026-11-20', 1, '', 'builtin:water', '', 'published', false, true, 'Su ayak izi, bir ürünün tüm üretim zinciri boyunca kullanılan tatlı suyun toplamıdır. Bardaktaki birkaç yüz mililitrenin arkasında çok daha büyük bir hacim saklıdır.

Bu yazı, tüketim tercihlerimizi su üzerinden yeniden düşünmeyi öneriyor.

> Görmediğimiz suyu da harcıyoruz.
', now() - interval '35 seconds');
