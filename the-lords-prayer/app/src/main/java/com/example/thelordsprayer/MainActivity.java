package com.example.thelordsprayer;

import android.app.Activity;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Bundle;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

public class MainActivity extends Activity {
    private static final Prayer[] PRAYERS = {
            new Prayer("The Prayer of Jabez", "1 Chronicles 4:10",
                    "And Jabez called on the God of Israel, saying, Oh that thou wouldest bless me indeed, and enlarge my coast, and that thine hand might be with me, and that thou wouldest keep me from evil, that it may not grieve me! And God granted him that which he requested."),
            new Prayer("Hannah's Prayer", "1 Samuel 2:1-2, 6-8, 10",
                    "And Hannah prayed, and said, My heart rejoiceth in the LORD, mine horn is exalted in the LORD: my mouth is enlarged over mine enemies; because I rejoice in thy salvation.\n\nThere is none holy as the LORD: for there is none beside thee: neither is there any rock like our God.\n\nThe LORD killeth, and maketh alive: he bringeth down to the grave, and bringeth up.\n\nThe LORD maketh poor, and maketh rich: he bringeth low, and lifteth up.\n\nHe raiseth up the poor out of the dust, and lifteth up the beggar from the dunghill, to set them among princes, and to make them inherit the throne of glory: for the pillars of the earth are the LORD'S, and he hath set the world upon them.\n\nThe adversaries of the LORD shall be broken to pieces; out of heaven shall he thunder upon them: the LORD shall judge the ends of the earth; and he shall give strength unto his king, and exalt the horn of his anointed."),
            new Prayer("Solomon's Prayer", "1 Kings 8:23-24, 27-30",
                    "And he said, LORD God of Israel, there is no God like thee, in heaven above, or on earth beneath, who keepest covenant and mercy with thy servants that walk before thee with all their heart:\n\nWho hast kept with thy servant David my father that thou promisedst him: thou spakest also with thy mouth, and hast fulfilled it with thine hand, as it is this day.\n\nBut will God indeed dwell on the earth? behold, the heaven and heaven of heavens cannot contain thee; how much less this house that I have builded?\n\nYet have thou respect unto the prayer of thy servant, and to his supplication, O LORD my God, to hearken unto the cry and to the prayer, which thy servant prayeth before thee to day:\n\nThat thine eyes may be open toward this house night and day, even toward the place of which thou hast said, My name shall be there: that thou mayest hearken unto the prayer which thy servant shall make toward this place.\n\nAnd hearken thou to the supplication of thy servant, and of thy people Israel, when they shall pray toward this place: and hear thou in heaven thy dwelling place: and when thou hearest, forgive."),
            new Prayer("David's Prayer of Repentance", "Psalm 51:1-4, 10-12",
                    "Have mercy upon me, O God, according to thy lovingkindness: according unto the multitude of thy tender mercies blot out my transgressions.\n\nWash me throughly from mine iniquity, and cleanse me from my sin.\n\nFor I acknowledge my transgressions: and my sin is ever before me.\n\nAgainst thee, thee only, have I sinned, and done this evil in thy sight: that thou mightest be justified when thou speakest, and be clear when thou judgest.\n\nCreate in me a clean heart, O God; and renew a right spirit within me.\n\nCast me not away from thy presence; and take not thy holy spirit from me.\n\nRestore unto me the joy of thy salvation; and uphold me with thy free spirit."),
            new Prayer("Jonah's Prayer", "Jonah 2:2-9",
                    "And said, I cried by reason of mine affliction unto the LORD, and he heard me; out of the belly of hell cried I, and thou heardest my voice.\n\nFor thou hadst cast me into the deep, in the midst of the seas; and the floods compassed me about: all thy billows and thy waves passed over me.\n\nThen I said, I am cast out of thy sight; yet I will look again toward thy holy temple.\n\nThe waters compassed me about, even to the soul: the depth closed me round about, the weeds were wrapped about my head.\n\nI went down to the bottoms of the mountains; the earth with her bars was about me for ever: yet hast thou brought up my life from corruption, O LORD my God.\n\nWhen my soul fainted within me I remembered the LORD: and my prayer came in unto thee, into thine holy temple.\n\nThey that observe lying vanities forsake their own mercy.\n\nBut I will sacrifice unto thee with the voice of thanksgiving; I will pay that that I have vowed. Salvation is of the LORD."),
            new Prayer("Jesus' Prayer for His Disciples", "John 17:1, 9-11, 15, 20-21, 24-26",
                    "These words spake Jesus, and lifted up his eyes to heaven, and said, Father, the hour is come; glorify thy Son, that thy Son also may glorify thee:\n\nI pray for them: I pray not for the world, but for them which thou hast given me; for they are thine.\n\nAnd all mine are thine, and thine are mine; and I am glorified in them.\n\nAnd now I am no more in the world, but these are in the world, and I come to thee. Holy Father, keep through thine own name those whom thou hast given me, that they may be one, as we are.\n\nI pray not that thou shouldest take them out of the world, but that thou shouldest keep them from the evil.\n\nNeither pray I for these alone, but for them also which shall believe on me through their word;\n\nThat they all may be one; as thou, Father, art in me, and I in thee, that they also may be one in us: that the world may believe that thou hast sent me.\n\nFather, I will that they also, whom thou hast given me, be with me where I am; that they may behold my glory, which thou hast given me: for thou lovedst me before the foundation of the world.\n\nO righteous Father, the world hath not known thee: but I have known thee, and these have known that thou hast sent me.\n\nAnd I have declared unto them thy name, and will declare it: that the love wherewith thou hast loved me may be in them, and I in them."),
            new Prayer("Jesus in Gethsemane", "Matthew 26:39, 42",
                    "And he went a little further, and fell on his face, and prayed, saying, O my Father, if it be possible, let this cup pass from me: nevertheless not as I will, but as thou wilt.\n\nHe went away again the second time, and prayed, saying, O my Father, if this cup may not pass away from me, except I drink it, thy will be done."),
            new Prayer("The Priestly Blessing", "Numbers 6:24-26",
                    "The LORD bless thee, and keep thee:\n\nThe LORD make his face shine upon thee, and be gracious unto thee:\n\nThe LORD lift up his countenance upon thee, and give thee peace.")
    };

    private LinearLayout homeContent;
    private LinearLayout detailContent;
    private ScrollView screenScroll;
    private TextView detailTitle;
    private TextView detailReference;
    private TextView detailText;
    private int homeScrollPosition;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        homeContent = findViewById(R.id.home_content);
        detailContent = findViewById(R.id.detail_content);
        screenScroll = findViewById(R.id.screen_scroll);
        detailTitle = findViewById(R.id.detail_title);
        detailReference = findViewById(R.id.detail_reference);
        detailText = findViewById(R.id.detail_text);
        populatePrayerMenu();
        setupMainMenu();

        findViewById(R.id.back_to_menu).setOnClickListener(view -> showHome());
    }

    @Override
    public void onBackPressed() {
        if (detailContent.getVisibility() == View.VISIBLE) {
            showHome();
        } else {
            super.onBackPressed();
        }
    }

    private void populatePrayerMenu() {
        LinearLayout list = findViewById(R.id.prayer_list);
        for (Prayer prayer : PRAYERS) {
            LinearLayout card = new LinearLayout(this);
            card.setOrientation(LinearLayout.VERTICAL);
            card.setPadding(dp(18), dp(14), dp(18), dp(14));
            card.setBackground(cardBackground());
            card.setClickable(true);
            card.setFocusable(true);
            card.setContentDescription(prayer.title + ", " + prayer.reference);

            TextView title = new TextView(this);
            title.setText(prayer.title);
            title.setTextColor(getColor(R.color.ink));
            title.setTextSize(18);
            title.setTypeface(Typeface.SERIF, Typeface.BOLD);
            card.addView(title);

            TextView reference = new TextView(this);
            reference.setText(prayer.reference);
            reference.setTextColor(getColor(R.color.accent));
            reference.setTextSize(14);
            LinearLayout.LayoutParams referenceParams =
                    new LinearLayout.LayoutParams(-2, -2);
            referenceParams.topMargin = dp(4);
            card.addView(reference, referenceParams);

            LinearLayout.LayoutParams cardParams =
                    new LinearLayout.LayoutParams(-1, -2);
            cardParams.bottomMargin = dp(12);
            list.addView(card, cardParams);
            card.setOnClickListener(view -> showPrayer(prayer));
        }
    }

    private void setupMainMenu() {
        LinearLayout menu = findViewById(R.id.main_menu);
        addMenuItem(menu, R.string.menu_lords_prayer,
                view -> scrollTo(R.id.lords_prayer_heading));
        addMenuItem(menu, R.string.menu_prayer_library,
                view -> scrollTo(R.id.more_prayers_heading));
        addMenuItem(menu, R.string.menu_about,
                view -> showDetail(getString(R.string.about_title),
                        getString(R.string.about_subtitle),
                        getString(R.string.about_text)));
    }

    private void addMenuItem(LinearLayout menu, int labelResource,
                             View.OnClickListener onClickListener) {
        TextView item = new TextView(this);
        item.setText(labelResource);
        item.setTextColor(getColor(R.color.accent));
        item.setTextSize(13);
        item.setGravity(android.view.Gravity.CENTER);
        item.setPadding(dp(6), dp(12), dp(6), dp(12));
        item.setBackground(cardBackground());
        item.setClickable(true);
        item.setFocusable(true);
        item.setOnClickListener(onClickListener);

        LinearLayout.LayoutParams params = new LinearLayout.LayoutParams(0, -2, 1);
        params.setMarginEnd(dp(6));
        menu.addView(item, params);
    }

    private void scrollTo(int viewId) {
        View target = findViewById(viewId);
        screenScroll.smoothScrollTo(0, target.getTop());
    }

    private void showPrayer(Prayer prayer) {
        showDetail(prayer.title, prayer.reference, prayer.text);
    }

    private void showDetail(String title, String reference, String text) {
        homeScrollPosition = screenScroll.getScrollY();
        detailTitle.setText(title);
        detailReference.setText(reference);
        detailText.setText(text);
        homeContent.setVisibility(View.GONE);
        detailContent.setVisibility(View.VISIBLE);
        screenScroll.post(() -> screenScroll.scrollTo(0, 0));
    }

    private void showHome() {
        detailContent.setVisibility(View.GONE);
        homeContent.setVisibility(View.VISIBLE);
        screenScroll.post(() -> screenScroll.scrollTo(0, homeScrollPosition));
    }

    private GradientDrawable cardBackground() {
        GradientDrawable background = new GradientDrawable();
        background.setColor(getColor(R.color.surface));
        background.setCornerRadius(dp(12));
        background.setStroke(dp(1), getColor(R.color.card_border));
        return background;
    }

    private int dp(int value) {
        return Math.round(value * getResources().getDisplayMetrics().density);
    }

    private static final class Prayer {
        final String title;
        final String reference;
        final String text;

        Prayer(String title, String reference, String text) {
            this.title = title;
            this.reference = reference;
            this.text = text;
        }
    }
}
