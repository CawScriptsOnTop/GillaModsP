###### Class com.gilla.launcher.MainActivity (com.gilla.launcher.MainActivity)
.class public Lcom/gilla/launcher/MainActivity;
.super Landroid/app/Activity;
.source "MainActivity.java"


# static fields
.field private static final AMBER:I

.field private static final BG:I

.field private static final EXPECTED_SIGNER_SHA256:Ljava/lang/String; = "84d4af5bf7853dc71404cb4ff9c6f0bed0d9989c402fcab6ecc74c2ddf14fa33"

.field private static final GREEN:I

.field private static final MUTED:I

.field private static final PANEL:I

.field private static final TEXT:I


# instance fields
.field private final busy:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final clock:Ljava/text/SimpleDateFormat;

.field private final copyBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private launchButton:Landroid/widget/Button;

.field private logView:Landroid/widget/TextView;

.field private statusView:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;

.field private updateButton:Landroid/widget/Button;

.field private final worker:Ljava/util/concurrent/ExecutorService;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    .line 42
    const/16 v0, 0x12

    const/16 v1, 0x12

    const/16 v2, 0x12

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/gilla/launcher/MainActivity;->BG:I

    .line 43
    const/16 v0, 0x1e

    const/16 v1, 0x1e

    const/16 v2, 0x1e

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/gilla/launcher/MainActivity;->PANEL:I

    .line 44
    const/16 v0, 0xb4

    const/16 v1, 0xb4

    const/16 v2, 0xb4

    invoke-static {v1, v2, v0}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/gilla/launcher/MainActivity;->GREEN:I

    .line 45
    const/16 v0, 0xdc

    const/16 v1, 0xdc

    const/16 v3, 0xdc

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/gilla/launcher/MainActivity;->TEXT:I

    .line 46
    const/16 v0, 0x78

    const/16 v1, 0x78

    const/16 v3, 0x78

    invoke-static {v3, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/gilla/launcher/MainActivity;->MUTED:I

    .line 47
    const/16 v0, 0xc8

    const/16 v1, 0xc8

    const/16 v2, 0xc8

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Lcom/gilla/launcher/MainActivity;->AMBER:I

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 41
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 51
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/gilla/launcher/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    .line 52
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/gilla/launcher/MainActivity;->ui:Landroid/os/Handler;

    .line 53
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/gilla/launcher/MainActivity;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 54
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/gilla/launcher/MainActivity;->copyBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 55
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm:ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Lcom/gilla/launcher/MainActivity;->clock:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method static synthetic access$000(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;Z)V
    .registers 3

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/gilla/launcher/MainActivity;->runAction(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$100(Lcom/gilla/launcher/MainActivity;)V
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/gilla/launcher/MainActivity;->copyLogToClipboard()V

    return-void
.end method

.method static synthetic access$1000(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 41
    invoke-direct {p0, p1}, Lcom/gilla/launcher/MainActivity;->executeCommand(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1100(Lcom/gilla/launcher/MainActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/gilla/launcher/MainActivity;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/gilla/launcher/MainActivity;)Landroid/widget/Button;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/gilla/launcher/MainActivity;->launchButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/gilla/launcher/MainActivity;)Landroid/widget/Button;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/gilla/launcher/MainActivity;->updateButton:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$200(Lcom/gilla/launcher/MainActivity;)Landroid/widget/TextView;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/gilla/launcher/MainActivity;->statusView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300()I
    .registers 1

    .line 41
    sget v0, Lcom/gilla/launcher/MainActivity;->AMBER:I

    return v0
.end method

.method static synthetic access$400(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;I)V
    .registers 3

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$500(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 41
    invoke-direct {p0, p1}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$600()I
    .registers 1

    .line 41
    sget v0, Lcom/gilla/launcher/MainActivity;->GREEN:I

    return v0
.end method

.method static synthetic access$700(Lcom/gilla/launcher/MainActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/gilla/launcher/MainActivity;->copyBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method static synthetic access$800(Lcom/gilla/launcher/MainActivity;)Landroid/os/Handler;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/gilla/launcher/MainActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$900(Lcom/gilla/launcher/MainActivity;)Landroid/widget/TextView;
    .registers 1

    .line 41
    iget-object p0, p0, Lcom/gilla/launcher/MainActivity;->logView:Landroid/widget/TextView;

    return-object p0
.end method

.method private allowLaunchAfterUpdateCheck()Z
    .registers 10

    .line 351
    const/4 v0, 0x0

    const/4 v1, 0x0

    const/16 v2, 0xff

    const/16 v3, 0x78

    :try_start_6
    invoke-static {v0}, Lcom/gilla/launcher/UpdateManager;->fetchManifest(Lcom/gilla/launcher/UpdateManager$Progress;)Lcom/gilla/launcher/UpdateManager$Info;

    move-result-object v0

    .line 352
    invoke-static {p0}, Lcom/gilla/launcher/UpdateManager;->installedVersionCode(Landroid/content/Context;)J

    move-result-wide v4

    .line 353
    invoke-virtual {v0, v4, v5}, Lcom/gilla/launcher/UpdateManager$Info;->required(J)Z

    move-result v6
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_12} :catch_a9

    const-string v7, ")."

    if-eqz v6, :cond_5e

    .line 354
    :try_start_16
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "UPDATE REQUIRED: installed versionCode "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", minimum "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v0, Lcom/gilla/launcher/UpdateManager$Info;->minVersionCode:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " (latest "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/gilla/launcher/UpdateManager$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", versionCode "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v0, v0, Lcom/gilla/launcher/UpdateManager$Info;->versionCode:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 357
    const-string v0, "Update required - tap CHECK FOR UPDATES"

    invoke-static {v2, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-direct {p0, v0, v4}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 358
    return v1

    .line 360
    :cond_5e
    invoke-virtual {v0, v4, v5}, Lcom/gilla/launcher/UpdateManager$Info;->newer(J)Z

    move-result v6

    if-eqz v6, :cond_8d

    .line 361
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Update available: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v0, Lcom/gilla/launcher/UpdateManager$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " (versionCode "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v0, v0, Lcom/gilla/launcher/UpdateManager$Info;->versionCode:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    goto :goto_a7

    .line 363
    :cond_8d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Update check: up to date (versionCode "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_a7} :catch_a9

    .line 365
    :goto_a7
    const/4 v0, 0x1

    return v0

    .line 366
    :catch_a9
    move-exception v0

    .line 367
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ERROR: update check failed: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 368
    const-string v0, "Update check failed - connect and retry"

    invoke-static {v2, v3, v3}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-direct {p0, v0, v2}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 369
    return v1
.end method

.method private appendLog(Ljava/lang/String;)V
    .registers 5

    .line 276
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/gilla/launcher/MainActivity;->clock:Ljava/text/SimpleDateFormat;

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 277
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/gilla/launcher/MainActivity$8;

    invoke-direct {v1, p0, p1}, Lcom/gilla/launcher/MainActivity$8;-><init>(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 290
    return-void
.end method

.method private buildUi()Landroid/view/View;
    .registers 15

    .line 96
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 97
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 98
    sget v2, Lcom/gilla/launcher/MainActivity;->BG:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 99
    const/16 v2, 0x18

    invoke-direct {p0, v2}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v2

    .line 100
    const/16 v3, 0x12

    invoke-direct {p0, v3}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v3

    invoke-virtual {v0, v2, v4, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 102
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 103
    const-string v3, "Jett\'s Gilla Mods \ud83e\udd2f"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    sget v3, Lcom/gilla/launcher/MainActivity;->GREEN:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 105
    const/high16 v3, 0x41f00000    # 30.0f

    const/4 v4, 0x2

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 106
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 107
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 110
    const-string v3, "Gilla MODDED BY JETT  \u2022  Root required"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    sget v3, Lcom/gilla/launcher/MainActivity;->MUTED:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 112
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 113
    const/16 v3, 0xa

    invoke-direct {p0, v3}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v2, v6, v6, v6, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 114
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 116
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/gilla/launcher/MainActivity;->statusView:Landroid/widget/TextView;

    .line 117
    iget-object v2, p0, Lcom/gilla/launcher/MainActivity;->statusView:Landroid/widget/TextView;

    sget v5, Lcom/gilla/launcher/MainActivity;->AMBER:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 118
    iget-object v2, p0, Lcom/gilla/launcher/MainActivity;->statusView:Landroid/widget/TextView;

    const/high16 v5, 0x41880000    # 17.0f

    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 119
    iget-object v2, p0, Lcom/gilla/launcher/MainActivity;->statusView:Landroid/widget/TextView;

    sget-object v5, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 120
    iget-object v2, p0, Lcom/gilla/launcher/MainActivity;->statusView:Landroid/widget/TextView;

    sget v5, Lcom/gilla/launcher/MainActivity;->PANEL:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 121
    iget-object v2, p0, Lcom/gilla/launcher/MainActivity;->statusView:Landroid/widget/TextView;

    const/16 v5, 0xe

    invoke-direct {p0, v5}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v7

    const/16 v8, 0xc

    invoke-direct {p0, v8}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v9

    invoke-direct {p0, v5}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v10

    invoke-direct {p0, v8}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v11

    invoke-virtual {v2, v7, v9, v10, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 122
    iget-object v2, p0, Lcom/gilla/launcher/MainActivity;->statusView:Landroid/widget/TextView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    sget v2, Lcom/gilla/launcher/MainActivity;->GREEN:I

    const/16 v7, 0x16

    const/16 v11, 0x8

    invoke-static {v11, v7, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    const/16 v12, 0x15

    const-string v13, "LAUNCH GILLA MODDED BY JETT"

    invoke-direct {p0, v13, v2, v7, v12}, Lcom/gilla/launcher/MainActivity;->makeButton(Ljava/lang/String;III)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, p0, Lcom/gilla/launcher/MainActivity;->launchButton:Landroid/widget/Button;

    .line 126
    iget-object v2, p0, Lcom/gilla/launcher/MainActivity;->launchButton:Landroid/widget/Button;

    const/16 v7, 0x44

    invoke-direct {p0, v7}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/Button;->setMinHeight(I)V

    .line 127
    iget-object v2, p0, Lcom/gilla/launcher/MainActivity;->launchButton:Landroid/widget/Button;

    new-instance v7, Lcom/gilla/launcher/MainActivity$2;

    invoke-direct {v7, p0}, Lcom/gilla/launcher/MainActivity$2;-><init>(Lcom/gilla/launcher/MainActivity;)V

    invoke-virtual {v2, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 132
    invoke-direct {p0, v8}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 133
    iget-object v7, p0, Lcom/gilla/launcher/MainActivity;->launchButton:Landroid/widget/Button;

    invoke-virtual {v0, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    sget v2, Lcom/gilla/launcher/MainActivity;->PANEL:I

    sget v7, Lcom/gilla/launcher/MainActivity;->TEXT:I

    const/16 v8, 0x10

    const-string v12, "CHECK FOR UPDATES"

    invoke-direct {p0, v12, v2, v7, v8}, Lcom/gilla/launcher/MainActivity;->makeButton(Ljava/lang/String;III)Landroid/widget/Button;

    move-result-object v2

    iput-object v2, p0, Lcom/gilla/launcher/MainActivity;->updateButton:Landroid/widget/Button;

    .line 136
    iget-object v2, p0, Lcom/gilla/launcher/MainActivity;->updateButton:Landroid/widget/Button;

    const/16 v7, 0x30

    invoke-direct {p0, v7}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/Button;->setMinHeight(I)V

    .line 137
    iget-object v2, p0, Lcom/gilla/launcher/MainActivity;->updateButton:Landroid/widget/Button;

    new-instance v7, Lcom/gilla/launcher/MainActivity$3;

    invoke-direct {v7, p0}, Lcom/gilla/launcher/MainActivity$3;-><init>(Lcom/gilla/launcher/MainActivity;)V

    invoke-virtual {v2, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 140
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 142
    invoke-direct {p0, v11}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 143
    iget-object v7, p0, Lcom/gilla/launcher/MainActivity;->updateButton:Landroid/widget/Button;

    invoke-virtual {v0, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 146
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 147
    invoke-direct {p0, v3}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v3}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v8

    invoke-virtual {v2, v6, v7, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 148
    const-string v7, "STATUS"

    const-string v8, "status"

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {p0, v7, v8, v12}, Lcom/gilla/launcher/MainActivity;->makeActionButton(Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 149
    const-string v7, "ensure-listener"

    const v8, 0x3faccccd    # 1.35f

    const-string v13, "START LISTENER"

    invoke-direct {p0, v13, v7, v8}, Lcom/gilla/launcher/MainActivity;->makeActionButton(Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 150
    const-string v7, "stop"

    const v8, 0x3f99999a    # 1.2f

    const-string v13, "STOP INJECTOR"

    invoke-direct {p0, v13, v7, v8}, Lcom/gilla/launcher/MainActivity;->makeActionButton(Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 151
    const-string v7, "log"

    const v8, 0x3f4ccccd    # 0.8f

    const-string v13, "LOG"

    invoke-direct {p0, v13, v7, v8}, Lcom/gilla/launcher/MainActivity;->makeActionButton(Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 154
    sget v2, Lcom/gilla/launcher/MainActivity;->PANEL:I

    sget v7, Lcom/gilla/launcher/MainActivity;->TEXT:I

    const-string v8, "COPY LOG"

    invoke-direct {p0, v8, v2, v7, v5}, Lcom/gilla/launcher/MainActivity;->makeButton(Ljava/lang/String;III)Landroid/widget/Button;

    move-result-object v2

    .line 155
    new-instance v5, Lcom/gilla/launcher/MainActivity$4;

    invoke-direct {v5, p0}, Lcom/gilla/launcher/MainActivity$4;-><init>(Lcom/gilla/launcher/MainActivity;)V

    invoke-virtual {v2, v5}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 158
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 160
    invoke-direct {p0, v4}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 161
    invoke-direct {p0, v11}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 162
    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 165
    const-string v5, "Output"

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 166
    sget v5, Lcom/gilla/launcher/MainActivity;->MUTED:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 167
    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v2, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 168
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 171
    const/16 v7, 0x9

    const/16 v8, 0xd

    const/4 v10, 0x6

    invoke-static {v10, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v2, v7}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 172
    invoke-direct {p0, v3}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v7

    invoke-direct {p0, v11}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v8

    invoke-direct {p0, v3}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v3

    invoke-direct {p0, v11}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v10

    invoke-virtual {v2, v7, v8, v3, v10}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 173
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/gilla/launcher/MainActivity;->logView:Landroid/widget/TextView;

    .line 174
    iget-object v3, p0, Lcom/gilla/launcher/MainActivity;->logView:Landroid/widget/TextView;

    const/16 v7, 0xd4

    const/16 v8, 0xe2

    const/16 v10, 0xc4

    invoke-static {v10, v7, v8}, Landroid/graphics/Color;->rgb(III)I

    move-result v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 175
    iget-object v3, p0, Lcom/gilla/launcher/MainActivity;->logView:Landroid/widget/TextView;

    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 176
    iget-object v3, p0, Lcom/gilla/launcher/MainActivity;->logView:Landroid/widget/TextView;

    sget-object v4, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 177
    iget-object v3, p0, Lcom/gilla/launcher/MainActivity;->logView:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 178
    iget-object v1, p0, Lcom/gilla/launcher/MainActivity;->logView:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 179
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 181
    const/4 v3, 0x4

    invoke-direct {p0, v3}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 182
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 183
    return-object v0
.end method

.method private copyLogToClipboard()V
    .registers 4

    .line 221
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity;->copyBusy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_12

    .line 222
    const-string v0, "Copy already in progress..."

    sget v1, Lcom/gilla/launcher/MainActivity;->AMBER:I

    invoke-direct {p0, v0, v1}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 223
    return-void

    .line 225
    :cond_12
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity;->logView:Landroid/widget/TextView;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/gilla/launcher/MainActivity;->logView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_1f

    goto :goto_2a

    .line 226
    :cond_1f
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity;->logView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2c

    :cond_2a
    :goto_2a
    const-string v0, ""

    .line 227
    :goto_2c
    const-string v1, "Collecting log..."

    sget v2, Lcom/gilla/launcher/MainActivity;->AMBER:I

    invoke-direct {p0, v1, v2}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 228
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/gilla/launcher/MainActivity$7;

    invoke-direct {v2, p0, v0}, Lcom/gilla/launcher/MainActivity$7;-><init>(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V

    const-string v0, "gilla-copy-log"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 272
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 273
    return-void
.end method

.method private debug(Ljava/lang/String;)V
    .registers 3

    .line 293
    invoke-virtual {p0}, Lcom/gilla/launcher/MainActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_12

    .line 294
    const-string v0, "JettsGillaMods"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    invoke-direct {p0, p1}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 297
    :cond_12
    return-void
.end method

.method private dp(I)I
    .registers 4

    .line 542
    int-to-float p1, p1

    invoke-virtual {p0}, Lcom/gilla/launcher/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private executeCommand(Ljava/lang/String;)V
    .registers 18

    .line 415
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Lcom/gilla/launcher/MainActivity;->signatureProblem()Ljava/lang/String;

    move-result-object v2

    .line 416
    const-string v3, "ERROR: "

    const/16 v4, 0xff

    const/16 v5, 0x78

    if-eqz v2, :cond_2e

    .line 417
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 418
    const-string v1, "Ready to mod!"

    invoke-static {v4, v5, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 419
    return-void

    .line 421
    :cond_2e
    const-string v2, "update"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3a

    .line 422
    invoke-direct/range {p0 .. p0}, Lcom/gilla/launcher/MainActivity;->performUpdate()V

    .line 423
    return-void

    .line 425
    :cond_3a
    const-string v2, "launch"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_49

    invoke-direct/range {p0 .. p0}, Lcom/gilla/launcher/MainActivity;->allowLaunchAfterUpdateCheck()Z

    move-result v6

    if-nez v6, :cond_49

    .line 426
    return-void

    .line 430
    :cond_49
    const-string v6, "Asking for root access..."

    sget v7, Lcom/gilla/launcher/MainActivity;->AMBER:I

    invoke-direct {v0, v6, v7}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 431
    const-string v6, "Requesting root (Jett\'s Gilla Mods)..."

    invoke-direct {v0, v6}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 432
    const/16 v6, 0x3c

    invoke-static {v6}, Lcom/gilla/launcher/RootLink;->requestRoot(I)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object v6

    .line 433
    iget-object v7, v6, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_70

    iget-object v7, v6, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 434
    :cond_70
    invoke-virtual {v6}, Lcom/gilla/launcher/RootLink$SuResult;->ok()Z

    move-result v7

    if-eqz v7, :cond_2ed

    iget-object v6, v6, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    const-string v7, "uid=0"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_82

    goto/16 :goto_2ed

    .line 440
    :cond_82
    const-string v6, "Root granted."

    invoke-direct {v0, v6}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 442
    invoke-static/range {p0 .. p0}, Lcom/gilla/launcher/PayloadManager;->gillaProblem(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 443
    if-eqz v6, :cond_a9

    .line 444
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 445
    invoke-static {v4, v5, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-direct {v0, v6, v1}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 446
    return-void

    .line 448
    :cond_a9
    const-string v3, "Preparing payload (root)..."

    sget v6, Lcom/gilla/launcher/MainActivity;->AMBER:I

    invoke-direct {v0, v3, v6}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 449
    new-instance v3, Lcom/gilla/launcher/MainActivity$11;

    invoke-direct {v3, v0}, Lcom/gilla/launcher/MainActivity$11;-><init>(Lcom/gilla/launcher/MainActivity;)V

    invoke-static {v0, v3}, Lcom/gilla/launcher/PayloadManager;->ensureReady(Landroid/content/Context;Lcom/gilla/launcher/PayloadManager$Progress;)Lcom/gilla/launcher/PayloadManager$EnsureResult;

    move-result-object v3

    .line 454
    iget-object v6, v3, Lcom/gilla/launcher/PayloadManager$EnsureResult;->message:Ljava/lang/String;

    invoke-direct {v0, v6}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 455
    iget-boolean v3, v3, Lcom/gilla/launcher/PayloadManager$EnsureResult;->ok:Z

    if-nez v3, :cond_cc

    .line 456
    const-string v1, "Payload setup failed - see output below."

    invoke-static {v4, v5, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 457
    return-void

    .line 460
    :cond_cc
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v6, "Jett\'s Gilla Mods is starting! Wait for GillaOS to load."

    const/4 v8, 0x0

    const/16 v9, 0x4b

    const-string v10, "sh /data/adb/gilla/control.sh launch"

    const-string v11, "OK:"

    if-eqz v3, :cond_136

    .line 465
    const-string v3, "Starting Gilla via fresh root shell..."

    invoke-direct {v0, v3}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 466
    const-string v3, "Starting Gilla via fresh root..."

    sget v12, Lcom/gilla/launcher/MainActivity;->AMBER:I

    invoke-direct {v0, v3, v12}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 467
    invoke-static {v10, v9}, Lcom/gilla/launcher/RootLink;->runSu(Ljava/lang/String;I)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object v3

    .line 469
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "fresh-root launch exit="

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    iget v13, v3, Lcom/gilla/launcher/RootLink$SuResult;->code:I

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v12}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 470
    iget-object v12, v3, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_118

    iget-object v12, v3, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v12}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 471
    :cond_118
    invoke-virtual {v3}, Lcom/gilla/launcher/RootLink$SuResult;->ok()Z

    move-result v12

    if-eqz v12, :cond_128

    iget-object v3, v3, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v3, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_128

    const/4 v3, 0x1

    goto :goto_129

    :cond_128
    move v3, v8

    .line 472
    :goto_129
    if-eqz v3, :cond_131

    .line 473
    sget v1, Lcom/gilla/launcher/MainActivity;->GREEN:I

    invoke-direct {v0, v6, v1}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 474
    return-void

    .line 476
    :cond_131
    const-string v3, "Fresh-root launch failed; trying root listener..."

    invoke-direct {v0, v3}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 479
    :cond_136
    invoke-static {}, Lcom/gilla/launcher/RootLink;->listenerPing()Z

    move-result v3

    .line 480
    const-string v12, "Launch requested via root. Watch the GillaOS screen!"

    const-string v13, "su launch exit="

    const-string v14, "Launch failed - see output below."

    if-nez v3, :cond_200

    .line 481
    const-string v3, "Root listener not answering on 127.0.0.1:27043 - starting it via su..."

    invoke-direct {v0, v3}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 482
    const-string v3, "Root listener offline - asking the root manager..."

    sget v15, Lcom/gilla/launcher/MainActivity;->AMBER:I

    invoke-direct {v0, v3, v15}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 483
    const-string v3, "sh /data/adb/gilla/control.sh ensure-listener"

    const/16 v15, 0x28

    invoke-static {v3, v15}, Lcom/gilla/launcher/RootLink;->runSu(Ljava/lang/String;I)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object v3

    .line 484
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "su ensure-listener exit="

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget v15, v3, Lcom/gilla/launcher/RootLink$SuResult;->code:I

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 485
    iget-object v7, v3, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_183

    iget-object v3, v3, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 486
    :cond_183
    invoke-static {}, Lcom/gilla/launcher/RootLink;->listenerPing()Z

    move-result v3

    .line 487
    if-nez v3, :cond_1fb

    .line 488
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1ec

    .line 490
    const-string v1, "Trying direct root launch..."

    sget v2, Lcom/gilla/launcher/MainActivity;->AMBER:I

    invoke-direct {v0, v1, v2}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 491
    const-string v1, "Listener still down - trying direct su launch."

    invoke-direct {v0, v1}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 492
    invoke-static {v10, v9}, Lcom/gilla/launcher/RootLink;->runSu(Ljava/lang/String;I)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object v1

    .line 493
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lcom/gilla/launcher/RootLink$SuResult;->code:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 494
    iget-object v2, v1, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1ca

    iget-object v2, v1, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 495
    :cond_1ca
    invoke-virtual {v1}, Lcom/gilla/launcher/RootLink$SuResult;->ok()Z

    move-result v2

    if-eqz v2, :cond_1da

    iget-object v1, v1, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v1, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1da

    const/4 v7, 0x1

    goto :goto_1db

    :cond_1da
    move v7, v8

    .line 496
    :goto_1db
    if-eqz v7, :cond_1de

    goto :goto_1df

    :cond_1de
    move-object v12, v14

    .line 497
    :goto_1df
    if-eqz v7, :cond_1e4

    sget v1, Lcom/gilla/launcher/MainActivity;->GREEN:I

    goto :goto_1e8

    :cond_1e4
    invoke-static {v4, v5, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    .line 496
    :goto_1e8
    invoke-direct {v0, v12, v1}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 498
    goto :goto_1fa

    .line 499
    :cond_1ec
    const-string v1, "ERROR: root listener unavailable. If a root prompt appeared, approve root for Gilla Mod and retry."

    invoke-direct {v0, v1}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 500
    const-string v1, "Listener unavailable (root denied?)"

    invoke-static {v4, v5, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 502
    :goto_1fa
    return-void

    .line 504
    :cond_1fb
    const-string v3, "Root listener is up."

    invoke-direct {v0, v3}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 507
    :cond_200
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20a

    const v3, 0x124f8

    goto :goto_20c

    :cond_20a
    const/16 v3, 0x3a98

    .line 508
    :goto_20c
    invoke-static {v1, v3}, Lcom/gilla/launcher/RootLink;->socketCommand(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 509
    if-nez v3, :cond_289

    .line 510
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ERROR: listener connection failed for "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 511
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_27f

    .line 512
    invoke-static {v10, v9}, Lcom/gilla/launcher/RootLink;->runSu(Ljava/lang/String;I)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object v1

    .line 513
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lcom/gilla/launcher/RootLink$SuResult;->code:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 514
    iget-object v2, v1, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_25d

    iget-object v2, v1, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 515
    :cond_25d
    invoke-virtual {v1}, Lcom/gilla/launcher/RootLink$SuResult;->ok()Z

    move-result v2

    if-eqz v2, :cond_26d

    iget-object v1, v1, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v1, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_26d

    const/4 v7, 0x1

    goto :goto_26e

    :cond_26d
    move v7, v8

    .line 516
    :goto_26e
    if-eqz v7, :cond_271

    goto :goto_272

    :cond_271
    move-object v12, v14

    .line 517
    :goto_272
    if-eqz v7, :cond_277

    sget v1, Lcom/gilla/launcher/MainActivity;->GREEN:I

    goto :goto_27b

    :cond_277
    invoke-static {v4, v5, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    .line 516
    :goto_27b
    invoke-direct {v0, v12, v1}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 518
    goto :goto_288

    .line 519
    :cond_27f
    const-string v1, "Connection failed"

    invoke-static {v4, v5, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 521
    :goto_288
    return-void

    .line 524
    :cond_289
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 525
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_296

    invoke-direct {v0, v7}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 527
    :cond_296
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2b1

    .line 528
    invoke-virtual {v3, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    .line 529
    if-eqz v1, :cond_2a3

    goto :goto_2a4

    .line 530
    :cond_2a3
    move-object v6, v14

    .line 531
    :goto_2a4
    if-eqz v1, :cond_2a9

    sget v1, Lcom/gilla/launcher/MainActivity;->GREEN:I

    goto :goto_2ad

    :cond_2a9
    invoke-static {v4, v5, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    .line 529
    :goto_2ad
    invoke-direct {v0, v6, v1}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 532
    goto :goto_2ec

    :cond_2b1
    const-string v2, "ping"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2e5

    const-string v2, "status"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2c2

    goto :goto_2e5

    .line 534
    :cond_2c2
    const-string v2, "ensure-listener"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2dd

    .line 535
    const-string v1, "listener"

    invoke-virtual {v3, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2d5

    const-string v1, "Listener ready."

    goto :goto_2d7

    :cond_2d5
    const-string v1, "Listener start issue - see output."

    :goto_2d7
    sget v2, Lcom/gilla/launcher/MainActivity;->GREEN:I

    invoke-direct {v0, v1, v2}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    goto :goto_2ec

    .line 537
    :cond_2dd
    const-string v1, "Done."

    sget v2, Lcom/gilla/launcher/MainActivity;->GREEN:I

    invoke-direct {v0, v1, v2}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    goto :goto_2ec

    .line 533
    :cond_2e5
    :goto_2e5
    const-string v1, "Listener is up. Ready to launch Gilla Mod."

    sget v2, Lcom/gilla/launcher/MainActivity;->GREEN:I

    invoke-direct {v0, v1, v2}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 539
    :goto_2ec
    return-void

    .line 435
    :cond_2ed
    :goto_2ed
    nop

    .line 436
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "Root permission not granted. Open SukiSU/Magisk -> Superuser, allow Gilla Mod (com.gilla.launcher), then press Launch again."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 437
    const-string v1, "Root required - allow Jett\'s Gilla Mods in SukiSU"

    invoke-static {v4, v5, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 438
    return-void
.end method

.method private makeActionButton(Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/Button;
    .registers 7

    .line 187
    sget v0, Lcom/gilla/launcher/MainActivity;->PANEL:I

    sget v1, Lcom/gilla/launcher/MainActivity;->TEXT:I

    const/16 v2, 0xd

    invoke-direct {p0, p1, v0, v1, v2}, Lcom/gilla/launcher/MainActivity;->makeButton(Ljava/lang/String;III)Landroid/widget/Button;

    move-result-object p1

    .line 188
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 190
    const/4 p3, 0x4

    invoke-direct {p0, p3}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result v1

    invoke-direct {p0, p3}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result p3

    invoke-virtual {v0, v1, v2, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 191
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    new-instance p3, Lcom/gilla/launcher/MainActivity$5;

    invoke-direct {p3, p0, p2}, Lcom/gilla/launcher/MainActivity$5;-><init>(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 195
    return-object p1
.end method

.method private makeButton(Ljava/lang/String;III)Landroid/widget/Button;
    .registers 6

    .line 199
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 200
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 201
    invoke-virtual {v0, p3}, Landroid/widget/Button;->setTextColor(I)V

    .line 202
    const/4 p1, 0x2

    int-to-float p3, p4

    invoke-virtual {v0, p1, p3}, Landroid/widget/Button;->setTextSize(IF)V

    .line 203
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 204
    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 205
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 206
    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setGravity(I)V

    .line 207
    const/16 p1, 0xc

    invoke-direct {p0, p1}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result p2

    invoke-direct {p0, p1}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result p3

    invoke-direct {p0, p1}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result p4

    invoke-direct {p0, p1}, Lcom/gilla/launcher/MainActivity;->dp(I)I

    move-result p1

    invoke-virtual {v0, p2, p3, p4, p1}, Landroid/widget/Button;->setPadding(IIII)V

    .line 208
    return-object v0
.end method

.method private performUpdate()V
    .registers 10

    .line 375
    const-string v0, "Checking for updates..."

    const/16 v1, 0xff

    const/16 v2, 0x78

    :try_start_6
    invoke-direct {p0, v0}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 376
    sget v3, Lcom/gilla/launcher/MainActivity;->AMBER:I

    invoke-direct {p0, v0, v3}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 377
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/gilla/launcher/UpdateManager;->fetchManifest(Lcom/gilla/launcher/UpdateManager$Progress;)Lcom/gilla/launcher/UpdateManager$Info;

    move-result-object v0

    .line 378
    invoke-static {p0}, Lcom/gilla/launcher/UpdateManager;->installedVersionCode(Landroid/content/Context;)J

    move-result-wide v3

    .line 379
    invoke-virtual {v0, v3, v4}, Lcom/gilla/launcher/UpdateManager$Info;->newer(J)Z

    move-result v5
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1b} :catch_102

    const-string v6, ")."

    const-string v7, " (versionCode "

    if-nez v5, :cond_68

    .line 380
    :try_start_21
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Already up to date: "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v0, v0, Lcom/gilla/launcher/UpdateManager$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 381
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Already up to date (v"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p0}, Lcom/gilla/launcher/UpdateManager;->installedVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ")"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget v3, Lcom/gilla/launcher/MainActivity;->GREEN:I

    invoke-direct {p0, v0, v3}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 382
    return-void

    .line 384
    :cond_68
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Update available: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v0, Lcom/gilla/launcher/UpdateManager$Info;->versionName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v0, Lcom/gilla/launcher/UpdateManager$Info;->versionCode:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 385
    const/16 v3, 0x3c

    invoke-static {v3}, Lcom/gilla/launcher/RootLink;->requestRoot(I)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object v3

    .line 386
    iget-object v4, v3, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a9

    iget-object v4, v3, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 387
    :cond_a9
    invoke-virtual {v3}, Lcom/gilla/launcher/RootLink$SuResult;->ok()Z

    move-result v4

    if-eqz v4, :cond_f3

    iget-object v3, v3, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    const-string v4, "uid=0"

    invoke-virtual {v3, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_ba

    goto :goto_f3

    .line 392
    :cond_ba
    const-string v3, "Downloading update..."

    sget v4, Lcom/gilla/launcher/MainActivity;->AMBER:I

    invoke-direct {p0, v3, v4}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 393
    new-instance v3, Lcom/gilla/launcher/MainActivity$10;

    invoke-direct {v3, p0}, Lcom/gilla/launcher/MainActivity$10;-><init>(Lcom/gilla/launcher/MainActivity;)V

    .line 399
    invoke-static {p0, v0, v3}, Lcom/gilla/launcher/UpdateManager;->download(Landroid/content/Context;Lcom/gilla/launcher/UpdateManager$Info;Lcom/gilla/launcher/UpdateManager$Progress;)Ljava/io/File;

    move-result-object v3

    .line 400
    const-string v4, "Verifying update APK..."

    invoke-direct {p0, v4}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 401
    invoke-static {p0, v3, v0}, Lcom/gilla/launcher/UpdateManager;->verifyArchive(Landroid/content/Context;Ljava/io/File;Lcom/gilla/launcher/UpdateManager$Info;)V

    .line 402
    const-string v0, "Update APK verified. Installing..."

    invoke-direct {p0, v0}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 403
    const-string v0, "Installing update..."

    sget v4, Lcom/gilla/launcher/MainActivity;->AMBER:I

    invoke-direct {p0, v0, v4}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 404
    invoke-static {v3}, Lcom/gilla/launcher/UpdateManager;->install(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    .line 405
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_eb

    invoke-direct {p0, v0}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 406
    :cond_eb
    const-string v0, "Update installed. Reopen Gilla Mod."

    sget v3, Lcom/gilla/launcher/MainActivity;->GREEN:I

    invoke-direct {p0, v0, v3}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 410
    goto :goto_126

    .line 388
    :cond_f3
    :goto_f3
    const-string v0, "ERROR: root is required to install the update."

    invoke-direct {p0, v0}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 389
    const-string v0, "Root required to update"

    invoke-static {v1, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v3

    invoke-direct {p0, v0, v3}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V
    :try_end_101
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_101} :catch_102

    .line 390
    return-void

    .line 407
    :catch_102
    move-exception v0

    .line 408
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ERROR: update failed: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 409
    const-string v0, "Update failed - see output"

    invoke-static {v1, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 411
    :goto_126
    return-void
.end method

.method private runAction(Ljava/lang/String;Z)V
    .registers 6

    .line 300
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity;->busy:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_21

    .line 301
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "busy, ignoring "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/gilla/launcher/MainActivity;->debug(Ljava/lang/String;)V

    .line 302
    return-void

    .line 304
    :cond_21
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity;->launchButton:Landroid/widget/Button;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/gilla/launcher/MainActivity;->launchButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 305
    :cond_2a
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity;->updateButton:Landroid/widget/Button;

    if-eqz v0, :cond_33

    iget-object v0, p0, Lcom/gilla/launcher/MainActivity;->updateButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 306
    :cond_33
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "> "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p2, :cond_47

    const-string p2, " (auto)"

    goto :goto_49

    :cond_47
    const-string p2, ""

    :goto_49
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 307
    const-string p2, "launch"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5f

    const-string p2, "Starting Jett\'s Gilla Mods..."

    goto :goto_78

    :cond_5f
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Running "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, "..."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_78
    sget v0, Lcom/gilla/launcher/MainActivity;->AMBER:I

    invoke-direct {p0, p2, v0}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 309
    iget-object p2, p0, Lcom/gilla/launcher/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lcom/gilla/launcher/MainActivity$9;

    invoke-direct {v0, p0, p1}, Lcom/gilla/launcher/MainActivity$9;-><init>(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 324
    return-void
.end method

.method private setStatus(Ljava/lang/String;I)V
    .registers 5

    .line 212
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lcom/gilla/launcher/MainActivity$6;

    invoke-direct {v1, p0, p1, p2}, Lcom/gilla/launcher/MainActivity$6;-><init>(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 218
    return-void
.end method

.method private signatureProblem()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 64
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 65
    invoke-virtual {p0}, Lcom/gilla/launcher/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 66
    invoke-direct {p0}, Lcom/gilla/launcher/MainActivity;->buildUi()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/gilla/launcher/MainActivity;->setContentView(Landroid/view/View;)V

    .line 68
    invoke-virtual {p0}, Lcom/gilla/launcher/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x0

    if-eqz p1, :cond_27

    invoke-virtual {p0}, Lcom/gilla/launcher/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "no_launch"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_27

    const/4 v0, 0x1

    .line 69
    :cond_27
    if-nez v0, :cond_36

    .line 70
    iget-object p1, p0, Lcom/gilla/launcher/MainActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lcom/gilla/launcher/MainActivity$1;

    invoke-direct {v0, p0}, Lcom/gilla/launcher/MainActivity$1;-><init>(Lcom/gilla/launcher/MainActivity;)V

    const-wide/16 v1, 0x1c2

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_42

    .line 76
    :cond_36
    const-string p1, "UI test mode (no auto-launch)."

    invoke-direct {p0, p1}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 77
    const-string p1, "Ready. Tap Launch."

    sget v0, Lcom/gilla/launcher/MainActivity;->MUTED:I

    invoke-direct {p0, p1, v0}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 79
    :goto_42
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    .line 91
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 92
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity;->worker:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 93
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 3

    .line 83
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 84
    invoke-virtual {p0, p1}, Lcom/gilla/launcher/MainActivity;->setIntent(Landroid/content/Intent;)V

    .line 85
    const-string p1, "Helper reopened. Use LOG / COPY LOG, or LAUNCH to restart Gilla."

    invoke-direct {p0, p1}, Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V

    .line 86
    const-string p1, "Ready. Tap LAUNCH to restart."

    sget v0, Lcom/gilla/launcher/MainActivity;->MUTED:I

    invoke-direct {p0, p1, v0}, Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V

    .line 87
    return-void
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass1 (com.gilla.launcher.MainActivity$1)
.class Lcom/gilla/launcher/MainActivity$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gilla/launcher/MainActivity;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 70
    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$1;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 72
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$1;->this$0:Lcom/gilla/launcher/MainActivity;

    const-string v1, "launch"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/gilla/launcher/MainActivity;->access$000(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;Z)V

    .line 73
    return-void
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass10 (com.gilla.launcher.MainActivity$10)
.class Lcom/gilla/launcher/MainActivity$10;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/gilla/launcher/UpdateManager$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity;->performUpdate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gilla/launcher/MainActivity;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 393
    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$10;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(Ljava/lang/String;)V
    .registers 4

    .line 395
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$10;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0, p1}, Lcom/gilla/launcher/MainActivity;->access$500(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V

    .line 396
    const-string v0, "Downloading update: "

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$10;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {}, Lcom/gilla/launcher/MainActivity;->access$300()I

    move-result v1

    invoke-static {v0, p1, v1}, Lcom/gilla/launcher/MainActivity;->access$400(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;I)V

    .line 397
    :cond_16
    return-void
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass11 (com.gilla.launcher.MainActivity$11)
.class Lcom/gilla/launcher/MainActivity$11;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/gilla/launcher/PayloadManager$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity;->executeCommand(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gilla/launcher/MainActivity;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 449
    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$11;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(Ljava/lang/String;)V
    .registers 3

    .line 451
    if-eqz p1, :cond_11

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$11;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0, p1}, Lcom/gilla/launcher/MainActivity;->access$500(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V

    .line 452
    :cond_11
    return-void
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass2 (com.gilla.launcher.MainActivity$2)
.class Lcom/gilla/launcher/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity;->buildUi()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gilla/launcher/MainActivity;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 127
    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$2;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 128
    iget-object p1, p0, Lcom/gilla/launcher/MainActivity$2;->this$0:Lcom/gilla/launcher/MainActivity;

    const-string v0, "launch"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/gilla/launcher/MainActivity;->access$000(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;Z)V

    return-void
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass3 (com.gilla.launcher.MainActivity$3)
.class Lcom/gilla/launcher/MainActivity$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity;->buildUi()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gilla/launcher/MainActivity;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 137
    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$3;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 138
    iget-object p1, p0, Lcom/gilla/launcher/MainActivity$3;->this$0:Lcom/gilla/launcher/MainActivity;

    const-string v0, "update"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/gilla/launcher/MainActivity;->access$000(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;Z)V

    return-void
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass4 (com.gilla.launcher.MainActivity$4)
.class Lcom/gilla/launcher/MainActivity$4;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity;->buildUi()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gilla/launcher/MainActivity;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$4;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 156
    iget-object p1, p0, Lcom/gilla/launcher/MainActivity$4;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {p1}, Lcom/gilla/launcher/MainActivity;->access$100(Lcom/gilla/launcher/MainActivity;)V

    return-void
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass5 (com.gilla.launcher.MainActivity$5)
.class Lcom/gilla/launcher/MainActivity$5;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity;->makeActionButton(Ljava/lang/String;Ljava/lang/String;F)Landroid/widget/Button;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gilla/launcher/MainActivity;

.field final synthetic val$cmd:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 192
    iput-object p2, p0, Lcom/gilla/launcher/MainActivity$5;->val$cmd:Ljava/lang/String;

    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$5;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 193
    iget-object p1, p0, Lcom/gilla/launcher/MainActivity$5;->this$0:Lcom/gilla/launcher/MainActivity;

    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$5;->val$cmd:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/gilla/launcher/MainActivity;->access$000(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;Z)V

    return-void
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass6 (com.gilla.launcher.MainActivity$6)
.class Lcom/gilla/launcher/MainActivity$6;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity;->setStatus(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gilla/launcher/MainActivity;

.field final synthetic val$color:I

.field final synthetic val$text:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 212
    iput-object p2, p0, Lcom/gilla/launcher/MainActivity$6;->val$text:Ljava/lang/String;

    iput p3, p0, Lcom/gilla/launcher/MainActivity$6;->val$color:I

    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$6;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 214
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$6;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$200(Lcom/gilla/launcher/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/gilla/launcher/MainActivity$6;->val$text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 215
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$6;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$200(Lcom/gilla/launcher/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget v1, p0, Lcom/gilla/launcher/MainActivity$6;->val$color:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 216
    return-void
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass7 (com.gilla.launcher.MainActivity$7)
.class Lcom/gilla/launcher/MainActivity$7;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity;->copyLogToClipboard()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gilla/launcher/MainActivity;

.field final synthetic val$helperLog:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 228
    iput-object p2, p0, Lcom/gilla/launcher/MainActivity$7;->val$helperLog:Ljava/lang/String;

    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 230
    const-string v0, ""

    .line 232
    :try_start_2
    const-string v1, "tail -n 200 /data/adb/gilla/last-run.log 2>/dev/null"

    const/16 v2, 0xa

    invoke-static {v1, v2}, Lcom/gilla/launcher/RootLink;->runSu(Ljava/lang/String;I)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object v1

    .line 234
    invoke-virtual {v1}, Lcom/gilla/launcher/RootLink$SuResult;->ok()Z

    move-result v2

    if-eqz v2, :cond_16

    iget-object v1, v1, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_16} :catch_17

    .line 236
    :cond_16
    goto :goto_18

    .line 235
    :catch_17
    move-exception v1

    .line 237
    :goto_18
    nop

    .line 238
    iget-object v1, p0, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v1}, Lcom/gilla/launcher/MainActivity;->access$800(Lcom/gilla/launcher/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/gilla/launcher/MainActivity$7$1;

    iget-object v3, p0, Lcom/gilla/launcher/MainActivity$7;->val$helperLog:Ljava/lang/String;

    invoke-direct {v2, p0, v3, v0}, Lcom/gilla/launcher/MainActivity$7$1;-><init>(Lcom/gilla/launcher/MainActivity$7;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 270
    return-void
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass7.AnonymousClass1 (com.gilla.launcher.MainActivity$7$1)
.class Lcom/gilla/launcher/MainActivity$7$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity$7;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gilla/launcher/MainActivity$7;

.field final synthetic val$helperLog:Ljava/lang/String;

.field final synthetic val$remote:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity$7;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 238
    iput-object p2, p0, Lcom/gilla/launcher/MainActivity$7$1;->val$helperLog:Ljava/lang/String;

    iput-object p3, p0, Lcom/gilla/launcher/MainActivity$7$1;->val$remote:Ljava/lang/String;

    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 241
    const/16 v0, 0xff

    const/16 v1, 0x78

    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lcom/gilla/launcher/MainActivity$7$1;->val$helperLog:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_37

    iget-object v3, p0, Lcom/gilla/launcher/MainActivity$7$1;->val$remote:Ljava/lang/String;

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_37

    .line 242
    iget-object v3, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    iget-object v3, v3, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    const-string v4, "No log text to copy yet"

    invoke-static {}, Lcom/gilla/launcher/MainActivity;->access$300()I

    move-result v5

    invoke-static {v3, v4, v5}, Lcom/gilla/launcher/MainActivity;->access$400(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;I)V

    .line 243
    iget-object v3, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    iget-object v3, v3, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    const-string v4, "No helper or Gilla log found yet."

    invoke-static {v3, v4}, Lcom/gilla/launcher/MainActivity;->access$500(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_2b} :catch_d1
    .catchall {:try_start_5 .. :try_end_2b} :catchall_cf

    .line 266
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    iget-object v0, v0, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$700(Lcom/gilla/launcher/MainActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 244
    return-void

    .line 246
    :cond_37
    :try_start_37
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 247
    const-string v4, "===== Gilla Mod helper =====\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 248
    iget-object v4, p0, Lcom/gilla/launcher/MainActivity$7$1;->val$helperLog:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 249
    iget-object v4, p0, Lcom/gilla/launcher/MainActivity$7$1;->val$remote:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_5e

    .line 250
    const-string v4, "\n===== Gilla last-run.log =====\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 251
    iget-object v4, p0, Lcom/gilla/launcher/MainActivity$7$1;->val$remote:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 253
    :cond_5e
    iget-object v4, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    iget-object v4, v4, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    const-string v5, "clipboard"

    invoke-virtual {v4, v5}, Lcom/gilla/launcher/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/ClipboardManager;

    .line 254
    if-nez v4, :cond_85

    .line 255
    iget-object v3, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    iget-object v3, v3, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    const-string v4, "Clipboard unavailable"

    invoke-static {v0, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v5

    invoke-static {v3, v4, v5}, Lcom/gilla/launcher/MainActivity;->access$400(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;I)V
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_37 .. :try_end_79} :catch_d1
    .catchall {:try_start_37 .. :try_end_79} :catchall_cf

    .line 266
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    iget-object v0, v0, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$700(Lcom/gilla/launcher/MainActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 256
    return-void

    .line 258
    :cond_85
    :try_start_85
    const-string v5, "Jett\'s Gilla Mods log"

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 259
    iget-object v4, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    iget-object v4, v4, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    iget-object v5, p0, Lcom/gilla/launcher/MainActivity$7$1;->val$remote:Ljava/lang/String;

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_a1

    const-string v5, "Copied helper log (Gilla log unavailable)"

    goto :goto_a3

    .line 260
    :cond_a1
    const-string v5, "Copied helper + Gilla log"

    :goto_a3
    invoke-static {}, Lcom/gilla/launcher/MainActivity;->access$600()I

    move-result v6

    .line 259
    invoke-static {v4, v5, v6}, Lcom/gilla/launcher/MainActivity;->access$400(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;I)V

    .line 261
    iget-object v4, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    iget-object v4, v4, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Copied "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " characters to clipboard."

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/gilla/launcher/MainActivity;->access$500(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V
    :try_end_ce
    .catch Ljava/lang/Exception; {:try_start_85 .. :try_end_ce} :catch_d1
    .catchall {:try_start_85 .. :try_end_ce} :catchall_cf

    goto :goto_f9

    .line 266
    :catchall_cf
    move-exception v0

    goto :goto_106

    .line 262
    :catch_d1
    move-exception v3

    .line 263
    :try_start_d2
    iget-object v4, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    iget-object v4, v4, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    const-string v5, "Copy failed"

    invoke-static {v0, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-static {v4, v5, v0}, Lcom/gilla/launcher/MainActivity;->access$400(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;I)V

    .line 264
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    iget-object v0, v0, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Copy failed: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/gilla/launcher/MainActivity;->access$500(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V
    :try_end_f9
    .catchall {:try_start_d2 .. :try_end_f9} :catchall_cf

    .line 266
    :goto_f9
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    iget-object v0, v0, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$700(Lcom/gilla/launcher/MainActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 267
    nop

    .line 268
    return-void

    .line 266
    :goto_106
    iget-object v1, p0, Lcom/gilla/launcher/MainActivity$7$1;->this$1:Lcom/gilla/launcher/MainActivity$7;

    iget-object v1, v1, Lcom/gilla/launcher/MainActivity$7;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v1}, Lcom/gilla/launcher/MainActivity;->access$700(Lcom/gilla/launcher/MainActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 267
    throw v0
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass8 (com.gilla.launcher.MainActivity$8)
.class Lcom/gilla/launcher/MainActivity$8;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity;->appendLog(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gilla/launcher/MainActivity;

.field final synthetic val$stamped:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 277
    iput-object p2, p0, Lcom/gilla/launcher/MainActivity$8;->val$stamped:Ljava/lang/String;

    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$8;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 279
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$8;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$900(Lcom/gilla/launcher/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/gilla/launcher/MainActivity$8;->val$stamped:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->append(Ljava/lang/CharSequence;)V

    .line 280
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$8;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$900(Lcom/gilla/launcher/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/gilla/launcher/MainActivity$8$1;

    invoke-direct {v1, p0}, Lcom/gilla/launcher/MainActivity$8$1;-><init>(Lcom/gilla/launcher/MainActivity$8;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    .line 288
    return-void
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass8.AnonymousClass1 (com.gilla.launcher.MainActivity$8$1)
.class Lcom/gilla/launcher/MainActivity$8$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gilla/launcher/MainActivity$8;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity$8;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 280
    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$8$1;->this$1:Lcom/gilla/launcher/MainActivity$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 282
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$8$1;->this$1:Lcom/gilla/launcher/MainActivity$8;

    iget-object v0, v0, Lcom/gilla/launcher/MainActivity$8;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$900(Lcom/gilla/launcher/MainActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 283
    instance-of v1, v0, Landroid/widget/ScrollView;

    if-eqz v1, :cond_19

    .line 284
    check-cast v0, Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    .line 286
    :cond_19
    return-void
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass9 (com.gilla.launcher.MainActivity$9)
.class Lcom/gilla/launcher/MainActivity$9;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity;->runAction(Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gilla/launcher/MainActivity;

.field final synthetic val$cmd:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010
        }
        names = {
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 309
    iput-object p2, p0, Lcom/gilla/launcher/MainActivity$9;->val$cmd:Ljava/lang/String;

    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$9;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 312
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/gilla/launcher/MainActivity$9;->this$0:Lcom/gilla/launcher/MainActivity;

    iget-object v2, p0, Lcom/gilla/launcher/MainActivity$9;->val$cmd:Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/gilla/launcher/MainActivity;->access$1000(Lcom/gilla/launcher/MainActivity;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_21

    .line 314
    iget-object v1, p0, Lcom/gilla/launcher/MainActivity$9;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v1}, Lcom/gilla/launcher/MainActivity;->access$1100(Lcom/gilla/launcher/MainActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 315
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$9;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$800(Lcom/gilla/launcher/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/gilla/launcher/MainActivity$9$1;

    invoke-direct {v1, p0}, Lcom/gilla/launcher/MainActivity$9$1;-><init>(Lcom/gilla/launcher/MainActivity$9;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 321
    nop

    .line 322
    return-void

    .line 314
    :catchall_21
    move-exception v1

    iget-object v2, p0, Lcom/gilla/launcher/MainActivity$9;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v2}, Lcom/gilla/launcher/MainActivity;->access$1100(Lcom/gilla/launcher/MainActivity;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 315
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$9;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$800(Lcom/gilla/launcher/MainActivity;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lcom/gilla/launcher/MainActivity$9$1;

    invoke-direct {v2, p0}, Lcom/gilla/launcher/MainActivity$9$1;-><init>(Lcom/gilla/launcher/MainActivity$9;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 321
    throw v1
.end method

###### Class com.gilla.launcher.MainActivity.AnonymousClass9.AnonymousClass1 (com.gilla.launcher.MainActivity$9$1)
.class Lcom/gilla/launcher/MainActivity$9$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/MainActivity$9;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/gilla/launcher/MainActivity$9;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/MainActivity$9;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 315
    iput-object p1, p0, Lcom/gilla/launcher/MainActivity$9$1;->this$1:Lcom/gilla/launcher/MainActivity$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 317
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$9$1;->this$1:Lcom/gilla/launcher/MainActivity$9;

    iget-object v0, v0, Lcom/gilla/launcher/MainActivity$9;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$1200(Lcom/gilla/launcher/MainActivity;)Landroid/widget/Button;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$9$1;->this$1:Lcom/gilla/launcher/MainActivity$9;

    iget-object v0, v0, Lcom/gilla/launcher/MainActivity$9;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$1200(Lcom/gilla/launcher/MainActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 318
    :cond_16
    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$9$1;->this$1:Lcom/gilla/launcher/MainActivity$9;

    iget-object v0, v0, Lcom/gilla/launcher/MainActivity$9;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$1300(Lcom/gilla/launcher/MainActivity;)Landroid/widget/Button;

    move-result-object v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Lcom/gilla/launcher/MainActivity$9$1;->this$1:Lcom/gilla/launcher/MainActivity$9;

    iget-object v0, v0, Lcom/gilla/launcher/MainActivity$9;->this$0:Lcom/gilla/launcher/MainActivity;

    invoke-static {v0}, Lcom/gilla/launcher/MainActivity;->access$1300(Lcom/gilla/launcher/MainActivity;)Landroid/widget/Button;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 319
    :cond_2b
    return-void
.end method
