import SwiftUI

@main
struct TheLordsPrayerApp: App {
    var body: some Scene {
        WindowGroup {
            PrayerTabsView()
                .preferredColorScheme(.dark)
        }
    }
}

private enum PrayerStyle {
    static let background = Color(red: 21 / 255, green: 34 / 255, blue: 51 / 255)
    static let surface = Color(red: 29 / 255, green: 43 / 255, blue: 62 / 255)
    static let ink = Color(red: 253 / 255, green: 236 / 255, blue: 193 / 255)
    static let gold = Color(red: 233 / 255, green: 189 / 255, blue: 114 / 255)
    static let border = Color(red: 98 / 255, green: 86 / 255, blue: 67 / 255)
}

private struct ScripturePrayer: Identifiable, Hashable {
    let title: String
    let reference: String
    let text: String

    var id: String { title }

    static let collection: [ScripturePrayer] = [
        ScripturePrayer(
            title: "The Prayer of Jabez",
            reference: "1 Chronicles 4:10",
            text: """
            And Jabez called on the God of Israel, saying, Oh that thou wouldest bless me indeed, and enlarge my coast, and that thine hand might be with me, and that thou wouldest keep me from evil, that it may not grieve me! And God granted him that which he requested.
            """
        ),
        ScripturePrayer(
            title: "Hannah's Prayer",
            reference: "1 Samuel 2:1-2, 6-8, 10",
            text: """
            And Hannah prayed, and said, My heart rejoiceth in the LORD, mine horn is exalted in the LORD: my mouth is enlarged over mine enemies; because I rejoice in thy salvation.

            There is none holy as the LORD: for there is none beside thee: neither is there any rock like our God.

            The LORD killeth, and maketh alive: he bringeth down to the grave, and bringeth up.

            The LORD maketh poor, and maketh rich: he bringeth low, and lifteth up.

            He raiseth up the poor out of the dust, and lifteth up the beggar from the dunghill, to set them among princes, and to make them inherit the throne of glory: for the pillars of the earth are the LORD'S, and he hath set the world upon them.

            The adversaries of the LORD shall be broken to pieces; out of heaven shall he thunder upon them: the LORD shall judge the ends of the earth; and he shall give strength unto his king, and exalt the horn of his anointed.
            """
        ),
        ScripturePrayer(
            title: "Solomon's Prayer",
            reference: "1 Kings 8:23-24, 27-30",
            text: """
            And he said, LORD God of Israel, there is no God like thee, in heaven above, or on earth beneath, who keepest covenant and mercy with thy servants that walk before thee with all their heart:

            Who hast kept with thy servant David my father that thou promisedst him: thou spakest also with thy mouth, and hast fulfilled it with thine hand, as it is this day.

            But will God indeed dwell on the earth? behold, the heaven and heaven of heavens cannot contain thee; how much less this house that I have builded?

            Yet have thou respect unto the prayer of thy servant, and to his supplication, O LORD my God, to hearken unto the cry and to the prayer, which thy servant prayeth before thee to day:

            That thine eyes may be open toward this house night and day, even toward the place of which thou hast said, My name shall be there: that thou mayest hearken unto the prayer which thy servant shall make toward this place.

            And hearken thou to the supplication of thy servant, and of thy people Israel, when they shall pray toward this place: and hear thou in heaven thy dwelling place: and when thou hearest, forgive.
            """
        ),
        ScripturePrayer(
            title: "David's Prayer of Repentance",
            reference: "Psalm 51:1-4, 10-12",
            text: """
            Have mercy upon me, O God, according to thy lovingkindness: according unto the multitude of thy tender mercies blot out my transgressions.

            Wash me throughly from mine iniquity, and cleanse me from my sin.

            For I acknowledge my transgressions: and my sin is ever before me.

            Against thee, thee only, have I sinned, and done this evil in thy sight: that thou mightest be justified when thou speakest, and be clear when thou judgest.

            Create in me a clean heart, O God; and renew a right spirit within me.

            Cast me not away from thy presence; and take not thy holy spirit from me.

            Restore unto me the joy of thy salvation; and uphold me with thy free spirit.
            """
        ),
        ScripturePrayer(
            title: "Jonah's Prayer",
            reference: "Jonah 2:2-9",
            text: """
            And said, I cried by reason of mine affliction unto the LORD, and he heard me; out of the belly of hell cried I, and thou heardest my voice.

            For thou hadst cast me into the deep, in the midst of the seas; and the floods compassed me about: all thy billows and thy waves passed over me.

            Then I said, I am cast out of thy sight; yet I will look again toward thy holy temple.

            The waters compassed me about, even to the soul: the depth closed me round about, the weeds were wrapped about my head.

            I went down to the bottoms of the mountains; the earth with her bars was about me for ever: yet hast thou brought up my life from corruption, O LORD my God.

            When my soul fainted within me I remembered the LORD: and my prayer came in unto thee, into thine holy temple.

            They that observe lying vanities forsake their own mercy.

            But I will sacrifice unto thee with the voice of thanksgiving; I will pay that that I have vowed. Salvation is of the LORD.
            """
        ),
        ScripturePrayer(
            title: "Jesus' Prayer for His Disciples",
            reference: "John 17:1, 9-11, 15, 20-21, 24-26",
            text: """
            These words spake Jesus, and lifted up his eyes to heaven, and said, Father, the hour is come; glorify thy Son, that thy Son also may glorify thee:

            I pray for them: I pray not for the world, but for them which thou hast given me; for they are thine.

            And all mine are thine, and thine are mine; and I am glorified in them.

            And now I am no more in the world, but these are in the world, and I come to thee. Holy Father, keep through thine own name those whom thou hast given me, that they may be one, as we are.

            I pray not that thou shouldest take them out of the world, but that thou shouldest keep them from the evil.

            Neither pray I for these alone, but for them also which shall believe on me through their word;

            That they all may be one; as thou, Father, art in me, and I in thee, that they also may be one in us: that the world may believe that thou hast sent me.

            Father, I will that they also, whom thou hast given me, be with me where I am; that they may behold my glory, which thou hast given me: for thou lovedst me before the foundation of the world.

            O righteous Father, the world hath not known thee: but I have known thee, and these have known that thou hast sent me.

            And I have declared unto them thy name, and will declare it: that the love wherewith thou hast loved me may be in them, and I in them.
            """
        ),
        ScripturePrayer(
            title: "Jesus in Gethsemane",
            reference: "Matthew 26:39, 42",
            text: """
            And he went a little further, and fell on his face, and prayed, saying, O my Father, if it be possible, let this cup pass from me: nevertheless not as I will, but as thou wilt.

            He went away again the second time, and prayed, saying, O my Father, if this cup may not pass away from me, except I drink it, thy will be done.
            """
        ),
        ScripturePrayer(
            title: "The Priestly Blessing",
            reference: "Numbers 6:24-26",
            text: """
            The LORD bless thee, and keep thee:

            The LORD make his face shine upon thee, and be gracious unto thee:

            The LORD lift up his countenance upon thee, and give thee peace.
            """
        )
    ]
}

private enum PrayerTab: Hashable {
    case home
    case library
    case about
}

private struct PrayerTabsView: View {
    @State private var selectedTab: PrayerTab = .home

    var body: some View {
        TabView(selection: $selectedTab) {
            NavigationStack {
                HomeView {
                    selectedTab = .library
                }
            }
            .tabItem {
                Label("Today", systemImage: "sun.max")
            }
            .tag(PrayerTab.home)

            NavigationStack {
                PrayerLibraryView()
            }
            .tabItem {
                Label("Prayers", systemImage: "book.closed")
            }
            .tag(PrayerTab.library)

            NavigationStack {
                AboutView()
            }
            .tabItem {
                Label("About", systemImage: "info.circle")
            }
            .tag(PrayerTab.about)
        }
        .tint(PrayerStyle.gold)
    }
}

private struct HomeView: View {
    let openLibrary: () -> Void

    private let prayerText = """
    Our Father which art in heaven, Hallowed be thy name.

    Thy kingdom come. Thy will be done in earth, as it is in heaven.

    Give us this day our daily bread.

    And forgive us our debts, as we forgive our debtors.

    And lead us not into temptation, but deliver us from evil: For thine is the kingdom, and the power, and the glory, for ever. Amen.
    """

    var body: some View {
        ZStack {
            PrayerStyle.background.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 26) {
                    VStack(spacing: 14) {
                        Image(systemName: "cross.fill")
                            .font(.system(size: 30, weight: .regular))
                            .foregroundStyle(PrayerStyle.gold)
                            .frame(width: 62, height: 62)
                            .background(PrayerStyle.surface, in: Circle())
                            .overlay(Circle().stroke(PrayerStyle.border, lineWidth: 1))
                            .accessibilityHidden(true)

                        Text("PRAYERS FROM SCRIPTURE")
                            .font(.system(size: 13, weight: .semibold, design: .rounded))
                            .tracking(2.2)
                            .foregroundStyle(PrayerStyle.gold)

                        Text("A moment of stillness")
                            .font(.system(size: 30, weight: .medium, design: .serif))
                            .foregroundStyle(PrayerStyle.ink)
                            .multilineTextAlignment(.center)

                        Text("Words of faith for your everyday.")
                            .font(.system(size: 15))
                            .foregroundStyle(PrayerStyle.ink.opacity(0.7))
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.top, 24)

                    HStack(spacing: 8) {
                        Image(systemName: "sparkle")
                        Text("A PRAYER TO BEGIN")
                            .tracking(1.6)
                    }
                    .font(.system(size: 11, weight: .bold))
                    .foregroundStyle(PrayerStyle.gold)

                    VStack(alignment: .leading, spacing: 0) {
                        Text("The Lord’s Prayer")
                            .font(.system(size: 27, weight: .semibold, design: .serif))
                            .foregroundStyle(PrayerStyle.ink)

                        Text("MATTHEW 6:9–13  ·  KING JAMES VERSION")
                            .font(.system(size: 10, weight: .semibold))
                            .tracking(1)
                            .foregroundStyle(PrayerStyle.gold)
                            .padding(.top, 9)

                        Rectangle()
                            .fill(PrayerStyle.border)
                            .frame(height: 1)
                            .padding(.vertical, 19)

                        Text(prayerText)
                            .font(.system(size: 19, weight: .regular, design: .serif))
                            .foregroundStyle(PrayerStyle.ink)
                            .lineSpacing(8)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(22)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(PrayerStyle.surface, in: RoundedRectangle(cornerRadius: 22))
                    .overlay(RoundedRectangle(cornerRadius: 22).stroke(PrayerStyle.border, lineWidth: 1))

                    Button(action: openLibrary) {
                        HStack(spacing: 12) {
                            Image(systemName: "book.closed")
                                .font(.system(size: 16, weight: .semibold))
                            Text("Explore prayers from Scripture")
                                .font(.system(size: 15, weight: .semibold))
                            Spacer(minLength: 0)
                            Image(systemName: "arrow.right")
                                .font(.system(size: 14, weight: .semibold))
                        }
                        .foregroundStyle(PrayerStyle.background)
                        .padding(.horizontal, 18)
                        .frame(minHeight: 56)
                        .background(PrayerStyle.gold, in: RoundedRectangle(cornerRadius: 16))
                    }
                    .buttonStyle(.plain)

                    Text("Take a breath. Read slowly. Return whenever you need a quiet moment.")
                        .font(.system(size: 13))
                        .foregroundStyle(PrayerStyle.ink.opacity(0.65))
                        .multilineTextAlignment(.center)
                        .frame(maxWidth: .infinity)
                        .padding(.bottom, 16)
                }
                .padding(.horizontal, 22)
                .padding(.bottom, 18)
            }
            .scrollIndicators(.hidden)
        }
        .toolbar(.hidden, for: .navigationBar)
    }
}

private struct PrayerLibraryView: View {
    var body: some View {
        ZStack {
            PrayerStyle.background.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VStack(alignment: .leading, spacing: 7) {
                        Text("The prayer library")
                            .font(.system(size: 32, weight: .semibold, design: .serif))
                            .foregroundStyle(PrayerStyle.ink)
                        Text("Eight prayers and blessings from the King James Bible.")
                            .font(.system(size: 15))
                            .foregroundStyle(PrayerStyle.ink.opacity(0.7))
                    }
                    .padding(.top, 18)

                    VStack(spacing: 11) {
                        ForEach(Array(ScripturePrayer.collection.enumerated()), id: \.element.id) { index, prayer in
                            NavigationLink(value: prayer) {
                                PrayerRow(prayer: prayer, number: index + 1)
                            }
                            .buttonStyle(.plain)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 28)
            }
            .scrollIndicators(.hidden)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(PrayerStyle.background, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .navigationDestination(for: ScripturePrayer.self) { prayer in
            PrayerDetailView(prayer: prayer)
        }
    }
}

private struct PrayerRow: View {
    let prayer: ScripturePrayer
    let number: Int

    var body: some View {
        HStack(spacing: 14) {
            Text(String(format: "%02d", number))
                .font(.system(size: 13, weight: .semibold, design: .rounded))
                .foregroundStyle(PrayerStyle.gold)
                .frame(width: 42, height: 42)
                .background(PrayerStyle.background, in: RoundedRectangle(cornerRadius: 13))

            VStack(alignment: .leading, spacing: 5) {
                Text(prayer.title)
                    .font(.system(size: 17, weight: .semibold, design: .serif))
                    .foregroundStyle(PrayerStyle.ink)
                    .multilineTextAlignment(.leading)
                Text(prayer.reference)
                    .font(.system(size: 13, weight: .medium))
                    .foregroundStyle(PrayerStyle.gold)
            }

            Spacer(minLength: 0)

            Image(systemName: "chevron.right")
                .font(.system(size: 12, weight: .semibold))
                .foregroundStyle(PrayerStyle.ink.opacity(0.45))
        }
        .padding(14)
        .background(PrayerStyle.surface, in: RoundedRectangle(cornerRadius: 17))
        .overlay(RoundedRectangle(cornerRadius: 17).stroke(PrayerStyle.border.opacity(0.8), lineWidth: 1))
        .contentShape(RoundedRectangle(cornerRadius: 17))
    }
}

private struct PrayerDetailView: View {
    let prayer: ScripturePrayer

    var body: some View {
        ZStack {
            PrayerStyle.background.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    Image(systemName: "quote.opening")
                        .font(.system(size: 28, weight: .medium))
                        .foregroundStyle(PrayerStyle.gold)
                        .padding(.bottom, 18)
                        .accessibilityHidden(true)

                    Text(prayer.title)
                        .font(.system(size: 32, weight: .semibold, design: .serif))
                        .foregroundStyle(PrayerStyle.ink)
                        .fixedSize(horizontal: false, vertical: true)

                    Text(prayer.reference.uppercased() + "  ·  KING JAMES VERSION")
                        .font(.system(size: 11, weight: .semibold))
                        .tracking(1)
                        .foregroundStyle(PrayerStyle.gold)
                        .padding(.top, 10)
                        .padding(.bottom, 24)

                    Rectangle()
                        .fill(PrayerStyle.border)
                        .frame(height: 1)
                        .padding(.bottom, 23)

                    Text(prayer.text)
                        .font(.system(size: 20, weight: .regular, design: .serif))
                        .foregroundStyle(PrayerStyle.ink)
                        .lineSpacing(9)
                        .fixedSize(horizontal: false, vertical: true)

                    Text("Read in context · \(prayer.reference)")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundStyle(PrayerStyle.gold)
                        .padding(.top, 28)
                        .padding(.bottom, 24)
                }
                .padding(.horizontal, 24)
                .padding(.top, 30)
            }
            .scrollIndicators(.hidden)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(PrayerStyle.background, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }
}

private struct AboutView: View {
    var body: some View {
        ZStack {
            PrayerStyle.background.ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: 22) {
                    VStack(spacing: 15) {
                        Image(systemName: "cross.fill")
                            .font(.system(size: 30))
                            .foregroundStyle(PrayerStyle.gold)
                            .frame(width: 66, height: 66)
                            .background(PrayerStyle.surface, in: Circle())
                            .overlay(Circle().stroke(PrayerStyle.border, lineWidth: 1))

                        Text("Prayers from Scripture")
                            .font(.system(size: 28, weight: .semibold, design: .serif))
                            .foregroundStyle(PrayerStyle.ink)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 20)

                    VStack(alignment: .leading, spacing: 15) {
                        Text("A quiet companion for prayer")
                            .font(.system(size: 21, weight: .semibold, design: .serif))
                            .foregroundStyle(PrayerStyle.ink)

                        Text("This app brings together the complete Lord’s Prayer and selected prayers from the King James Version of the Bible.")
                            .font(.system(size: 16))
                            .foregroundStyle(PrayerStyle.ink.opacity(0.82))
                            .lineSpacing(5)

                        Text("Browse the Prayer Library to read prayers from Scripture. Each entry includes its Bible reference so you can explore the passage in context.")
                            .font(.system(size: 16))
                            .foregroundStyle(PrayerStyle.ink.opacity(0.82))
                            .lineSpacing(5)

                        Label("Available offline", systemImage: "wifi.slash")
                            .font(.system(size: 14, weight: .medium))
                            .foregroundStyle(PrayerStyle.gold)
                            .padding(.top, 5)
                    }
                    .padding(20)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .background(PrayerStyle.surface, in: RoundedRectangle(cornerRadius: 20))
                    .overlay(RoundedRectangle(cornerRadius: 20).stroke(PrayerStyle.border, lineWidth: 1))
                }
                .padding(.horizontal, 22)
                .padding(.top, 12)
            }
            .scrollIndicators(.hidden)
        }
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(PrayerStyle.background, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
    }
}
