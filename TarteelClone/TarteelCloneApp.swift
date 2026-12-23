import SwiftUI

@main
struct TarteelCloneApp: App {
    var body: some Scene {
        WindowGroup { RootView() }
    }
}

enum Palette {
    static let ink = Color(red: 0.10, green: 0.15, blue: 0.13)
    static let green = Color(red: 0.10, green: 0.35, blue: 0.28)
    static let mint = Color(red: 0.79, green: 0.91, blue: 0.82)
    static let paper = Color(red: 0.97, green: 0.97, blue: 0.93)
    static let gold = Color(red: 0.83, green: 0.66, blue: 0.36)
}

struct RootView: View {
    @State private var selectedTab = 0
    var body: some View {
        TabView(selection: $selectedTab) {
            HomeView(selectedTab: $selectedTab).tabItem { Label("Bosh sahifa", systemImage: "house.fill") }.tag(0)
            QuranView().tabItem { Label("Qur’on", systemImage: "book.closed.fill") }.tag(1)
            PracticeView().tabItem { Label("Mashq", systemImage: "waveform") }.tag(2)
            ProgressViewScreen().tabItem { Label("O‘sish", systemImage: "chart.bar.fill") }.tag(3)
        }
        .tint(Palette.green)
    }
}

struct HomeView: View {
    @Binding var selectedTab: Int
    @State private var showGoal = false
    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 24) {
                    HStack {
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Assalomu alaykum").font(.subheadline).foregroundStyle(.secondary)
                            Text("Bugun qalbingizga nur oling").font(.title2.bold()).foregroundStyle(Palette.ink)
                        }
                        Spacer()
                        Image(systemName: "moon.stars.fill").font(.title3).foregroundStyle(Palette.green)
                            .frame(width: 46, height: 46).background(Palette.mint.opacity(0.55), in: Circle())
                    }
                    ZStack(alignment: .topLeading) {
                        RoundedRectangle(cornerRadius: 28).fill(LinearGradient(colors: [Palette.green, Color(red: 0.16, green: 0.46, blue: 0.36)], startPoint: .topLeading, endPoint: .bottomTrailing))
                        Circle().fill(.white.opacity(0.06)).frame(width: 190).offset(x: 220, y: -65)
                        VStack(alignment: .leading, spacing: 18) {
                            HStack(spacing: 8) { Image(systemName: "sparkle"); Text("DAVOM ETING") }.font(.caption.bold()).tracking(1.2).foregroundStyle(Palette.mint)
                            Text("Al-Baqara").font(.title.bold()).foregroundStyle(.white)
                            Text("2-sura  ·  21-oyat").font(.subheadline).foregroundStyle(.white.opacity(0.78))
                            Button { selectedTab = 1 } label: {
                                HStack { Text("O‘qishni davom ettirish"); Image(systemName: "arrow.right") }
                                    .font(.subheadline.bold()).foregroundStyle(Palette.green).padding(.horizontal, 18).padding(.vertical, 12)
                                    .background(.white, in: Capsule())
                            }
                        }.padding(24)
                    }.frame(height: 218).clipShape(RoundedRectangle(cornerRadius: 28))
                    HStack {
                        Text("Bugungi maqsad").font(.headline).foregroundStyle(Palette.ink)
                        Spacer()
                        Button("Tahrirlash") { showGoal = true }.font(.subheadline.weight(.semibold)).foregroundStyle(Palette.green)
                    }
                    HStack(spacing: 16) {
                        ZStack {
                            Circle().stroke(Palette.mint, lineWidth: 8)
                            Circle().trim(from: 0, to: 0.65).stroke(Palette.green, style: StrokeStyle(lineWidth: 8, lineCap: .round)).rotationEffect(.degrees(-90))
                            VStack(spacing: 0) { Text("13").font(.title3.bold()); Text("/ 20 daq").font(.system(size: 9)).foregroundStyle(.secondary) }
                        }.frame(width: 65, height: 65)
                        VStack(alignment: .leading, spacing: 5) {
                            Text("Yaxshi ketayapsiz!").font(.subheadline.bold())
                            Text("Yana 7 daqiqa tilovat qiling").font(.caption).foregroundStyle(.secondary)
                            Text("🔥  5 kunlik davomiylik").font(.caption.bold()).foregroundStyle(Palette.green).padding(.top, 3)
                        }
                    }.padding(16).frame(maxWidth: .infinity, alignment: .leading).background(.white, in: RoundedRectangle(cornerRadius: 20))
                    HStack { Text("Tezkor amallar").font(.headline).foregroundStyle(Palette.ink); Spacer() }
                    HStack(spacing: 12) {
                        QuickAction(title: "Yodlash", detail: "Mashqni boshlash", icon: "brain.head.profile", color: Palette.green) { selectedTab = 2 }
                        QuickAction(title: "Tinglash", detail: "Tilovatlar", icon: "headphones", color: Color(red: 0.68, green: 0.48, blue: 0.22)) { selectedTab = 1 }
                    }
                    HStack(spacing: 12) {
                        Image(systemName: "quote.opening").font(.title2).foregroundStyle(Palette.gold)
                        VStack(alignment: .leading, spacing: 5) { Text("Bugungi eslatma").font(.caption.bold()).foregroundStyle(Palette.green); Text("“Albatta, qalblar Allohni zikr qilish bilan orom olur.”").font(.subheadline).foregroundStyle(Palette.ink) }
                    }.padding(16).frame(maxWidth: .infinity, alignment: .leading).background(Palette.mint.opacity(0.34), in: RoundedRectangle(cornerRadius: 18))
                }.padding(20)
            }.background(Palette.paper).toolbar(.hidden, for: .navigationBar)
                .alert("Kunlik maqsad", isPresented: $showGoal) { Button("Tushunarli", role: .cancel) {} } message: { Text("Kuniga 20 daqiqa tilovat maqsadi belgilangan.") }
        }
    }
}

struct QuickAction: View {
    let title: String; let detail: String; let icon: String; let color: Color; let action: () -> Void
    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 13) {
                Image(systemName: icon).font(.title3).foregroundStyle(color).frame(width: 40, height: 40).background(color.opacity(0.12), in: RoundedRectangle(cornerRadius: 13))
                VStack(alignment: .leading, spacing: 3) { Text(title).font(.subheadline.bold()).foregroundStyle(Palette.ink); Text(detail).font(.caption).foregroundStyle(.secondary) }
            }.frame(maxWidth: .infinity, alignment: .leading).padding(16).background(.white, in: RoundedRectangle(cornerRadius: 19))
        }.buttonStyle(.plain)
    }
}

struct QuranView: View {
    @State private var query = ""
    @State private var selectedSurah: Surah? = nil
    private let surahs = [Surah(number: 1, name: "Al-Fotiha", arabic: "الفاتحة", meaning: "Ochuvchi", verses: 7, type: "Makkiy"), Surah(number: 2, name: "Al-Baqara", arabic: "البقرة", meaning: "Sigir", verses: 286, type: "Madaniy"), Surah(number: 3, name: "Oli Imron", arabic: "آل عمران", meaning: "Imron oilasi", verses: 200, type: "Madaniy"), Surah(number: 18, name: "Al-Kahf", arabic: "الكهف", meaning: "G‘or", verses: 110, type: "Makkiy"), Surah(number: 36, name: "Yosin", arabic: "يس", meaning: "Yosin", verses: 83, type: "Makkiy"), Surah(number: 55, name: "Ar-Rahmon", arabic: "الرحمن", meaning: "Mehribon", verses: 78, type: "Madaniy"), Surah(number: 67, name: "Al-Mulk", arabic: "الملك", meaning: "Mulk", verses: 30, type: "Makkiy"), Surah(number: 112, name: "Al-Ixlos", arabic: "الإخلاص", meaning: "Ixlos", verses: 4, type: "Makkiy")]
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    Text("Qur’on Karim").font(.largeTitle.bold()).foregroundStyle(Palette.ink)
                    Text("Suralar va oyatlarni izlang").font(.subheadline).foregroundStyle(.secondary)
                    HStack { Image(systemName: "magnifyingglass").foregroundStyle(.secondary); TextField("Sura nomini yozing", text: $query) }.padding(14).background(.white, in: RoundedRectangle(cornerRadius: 14))
                    HStack { Text("Suralar").font(.headline); Spacer(); Text("114 ta sura").font(.caption).foregroundStyle(.secondary) }
                    ForEach(surahs.filter { query.isEmpty || $0.name.localizedCaseInsensitiveContains(query) || $0.meaning.localizedCaseInsensitiveContains(query) }) { surah in
                        Button { selectedSurah = surah } label: {
                            HStack(spacing: 14) {
                                Text("\(surah.number)").font(.caption.bold()).foregroundStyle(Palette.green).frame(width: 38, height: 38).background(Palette.mint.opacity(0.5), in: RoundedRectangle(cornerRadius: 12))
                                VStack(alignment: .leading, spacing: 4) { Text(surah.name).font(.subheadline.bold()).foregroundStyle(Palette.ink); Text("\(surah.meaning) · \(surah.verses) oyat · \(surah.type)").font(.caption).foregroundStyle(.secondary) }
                                Spacer(); Text(surah.arabic).font(.system(size: 21, weight: .medium, design: .serif)).foregroundStyle(Palette.green)
                            }.padding(13).background(.white, in: RoundedRectangle(cornerRadius: 16))
                        }.buttonStyle(.plain)
                    }
                }.padding(20)
            }.background(Palette.paper).toolbar(.hidden, for: .navigationBar)
                .sheet(item: $selectedSurah) { surah in SurahDetailView(surah: surah).presentationDetents([.medium, .large]) }
        }
    }
}

struct Surah: Identifiable { var id: Int { number }; let number: Int; let name: String; let arabic: String; let meaning: String; let verses: Int; let type: String }

struct SurahDetailView: View {
    let surah: Surah
    var body: some View {
        VStack(spacing: 20) {
            Capsule().fill(.secondary.opacity(0.25)).frame(width: 38, height: 5).padding(.top, 10)
            Text(surah.arabic).font(.system(size: 38, design: .serif)).foregroundStyle(Palette.green)
            Text(surah.name).font(.title2.bold()).foregroundStyle(Palette.ink)
            Text("\(surah.meaning) · \(surah.verses) oyat · \(surah.type)").font(.subheadline).foregroundStyle(.secondary)
            Text(surah.number == 1 ? "بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ" : "Qur’on matnini o‘qish uchun tasdiqlangan matn manbasini ulang.")
                .font(.system(size: 25, design: .serif)).multilineTextAlignment(.center).foregroundStyle(Palette.ink).padding(.vertical, 24)
            Button {} label: { Label("O‘qishni boshlash", systemImage: "book.fill").font(.headline).foregroundStyle(.white).frame(maxWidth: .infinity).padding(16).background(Palette.green, in: Capsule()) }
            Spacer()
        }.padding(24).frame(maxWidth: .infinity).background(Palette.paper)
    }
}

struct PracticeView: View {
    @State private var isRecording = false
    @State private var hideText = true
    var body: some View {
        NavigationStack {
            VStack(spacing: 22) {
                HStack { VStack(alignment: .leading, spacing: 5) { Text("Yodlash mashqi").font(.largeTitle.bold()).foregroundStyle(Palette.ink); Text("Bugun oz-ozdan, lekin davomli").font(.subheadline).foregroundStyle(.secondary) }; Spacer() }
                HStack { Label("Al-Fotiha", systemImage: "book.closed"); Spacer(); Text("1–7 oyatlar") }.font(.subheadline.bold()).foregroundStyle(Palette.green).padding(15).background(Palette.mint.opacity(0.35), in: RoundedRectangle(cornerRadius: 14))
                VStack(spacing: 18) {
                    Text("بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ").font(.system(size: 29, design: .serif)).multilineTextAlignment(.center).foregroundStyle(Palette.ink)
                    if hideText { Text("••••••••••••••••••••••••••").font(.title3).foregroundStyle(Palette.green.opacity(0.7)) }
                    else { Text("Mehribon va rahmli Alloh nomi bilan.").font(.subheadline).foregroundStyle(.secondary) }
                    Button(hideText ? "Matnni ko‘rsatish" : "Matnni yashirish") { hideText.toggle() }.font(.caption.bold()).foregroundStyle(Palette.green)
                }.frame(maxWidth: .infinity).padding(.vertical, 30).padding(.horizontal, 20).background(.white, in: RoundedRectangle(cornerRadius: 23))
                HStack(spacing: 6) { ForEach(0..<7) { i in Capsule().fill(i == 0 ? Palette.green : Palette.mint).frame(height: 5) } }
                Spacer()
                Text(isRecording ? "Tinglayapman…" : "Tayyor bo‘lsangiz, boshlang").font(.subheadline).foregroundStyle(.secondary)
                Button { isRecording.toggle() } label: {
                    Image(systemName: isRecording ? "stop.fill" : "mic.fill").font(.system(size: 25, weight: .semibold)).foregroundStyle(.white).frame(width: 76, height: 76).background(isRecording ? Color.red.opacity(0.85) : Palette.green, in: Circle()).shadow(color: Palette.green.opacity(0.22), radius: 14, y: 6)
                }
                Text("Mikrofon mashq holatini belgilash uchun ishlaydi").font(.caption2).foregroundStyle(.tertiary).multilineTextAlignment(.center)
                Spacer(minLength: 6)
            }.padding(22).background(Palette.paper).toolbar(.hidden, for: .navigationBar)
        }
    }
}

struct ProgressViewScreen: View {
    private let bars: [CGFloat] = [0.42, 0.68, 0.52, 0.85, 0.63, 0.76, 0.58]
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    Text("Sizning o‘sishingiz").font(.largeTitle.bold()).foregroundStyle(Palette.ink)
                    Text("Har bir qadam qadrli").font(.subheadline).foregroundStyle(.secondary)
                    HStack(spacing: 12) { MetricCard(value: "5", label: "kunlik zanjir", icon: "flame.fill"); MetricCard(value: "2.4", label: "soat tilovat", icon: "clock.fill") }
                    VStack(alignment: .leading, spacing: 18) {
                        HStack { Text("Bu hafta").font(.headline); Spacer(); Text("12–18 may").font(.caption).foregroundStyle(.secondary) }
                        HStack(alignment: .bottom, spacing: 10) {
                            ForEach(Array(bars.enumerated()), id: \.offset) { index, height in
                                VStack(spacing: 8) { Capsule().fill(index == 4 ? Palette.green : Palette.mint).frame(maxWidth: .infinity).frame(height: 105 * height); Text(["Du", "Se", "Cho", "Pa", "Ju", "Sha", "Ya"][index]).font(.caption2).foregroundStyle(.secondary) }
                            }
                        }.frame(height: 132)
                    }.padding(18).background(.white, in: RoundedRectangle(cornerRadius: 20))
                    VStack(alignment: .leading, spacing: 13) { Text("Maqsadlar").font(.headline); GoalRow(title: "Har kuni tilovat", progress: "5 / 7 kun", value: 0.71); GoalRow(title: "Al-Fotiha yodlash", progress: "4 / 7 oyat", value: 0.57) }.padding(18).background(.white, in: RoundedRectangle(cornerRadius: 20))
                }.padding(20)
            }.background(Palette.paper).toolbar(.hidden, for: .navigationBar)
        }
    }
}

struct MetricCard: View { let value: String; let label: String; let icon: String
    var body: some View { VStack(alignment: .leading, spacing: 12) { Image(systemName: icon).foregroundStyle(Palette.green); Text(value).font(.title.bold()).foregroundStyle(Palette.ink); Text(label).font(.caption).foregroundStyle(.secondary) }.frame(maxWidth: .infinity, alignment: .leading).padding(16).background(.white, in: RoundedRectangle(cornerRadius: 18)) }
}
struct GoalRow: View { let title: String; let progress: String; let value: CGFloat
    var body: some View { VStack(spacing: 8) { HStack { Text(title).font(.subheadline.weight(.medium)); Spacer(); Text(progress).font(.caption).foregroundStyle(.secondary) }; ProgressView(value: value).tint(Palette.green) } }
}
