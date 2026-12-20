###### Class com.gilla.launcher.PayloadManager (com.gilla.launcher.PayloadManager)
.class final Lcom/gilla/launcher/PayloadManager;
.super Ljava/lang/Object;
.source "PayloadManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gilla/launcher/PayloadManager$Progress;,
        Lcom/gilla/launcher/PayloadManager$EnsureResult;
    }
.end annotation


# static fields
.field private static final ASSET_NAME:Ljava/lang/String; = "payload.zip"

.field private static final GILLA_MENU_DIR:Ljava/lang/String; = "/data/user/0/com.playgilla.gilla/files/gilla-menu"

.field private static final GILLA_PACKAGE:Ljava/lang/String; = "com.playgilla.gilla"

.field static final GILLA_VERSION:I = 0x7bd12

.field static final PAYLOAD_VERSION:Ljava/lang/String; = "2.7-507154"

.field private static final REMOTE_DIR:Ljava/lang/String; = "/data/adb/gilla"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static checkInstalled(Ljava/util/Properties;)Ljava/lang/String;
    .registers 11

    .line 110
    const-string v0, "version"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 111
    const-string v2, "menu_sha256"

    invoke-virtual {p0, v2, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 112
    const-string v3, "frida_sha256"

    invoke-virtual {p0, v3, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 113
    const-string v4, "launch_sha256"

    invoke-virtual {p0, v4, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 114
    const-string v5, "control_sha256"

    invoke-virtual {p0, v5, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 115
    const-string v6, "listener_sha256"

    invoke-virtual {p0, v6, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 116
    const-string v7, "native_name"

    invoke-virtual {p0, v7, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 117
    const-string v8, "native_sha256"

    invoke-virtual {p0, v8, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 118
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const-string v8, "MISSING"

    if-nez v1, :cond_15b

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15b

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15b

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15b

    .line 119
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15b

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15b

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15b

    .line 120
    const-string v1, "/"

    invoke-virtual {v7, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_15b

    const-string v1, ".."

    invoke-virtual {v7, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_76

    goto/16 :goto_15b

    .line 123
    :cond_76
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "V="

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/gilla/launcher/PayloadManager;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; M="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v2}, Lcom/gilla/launcher/PayloadManager;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; F="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v3}, Lcom/gilla/launcher/PayloadManager;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; L="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 124
    invoke-static {v4}, Lcom/gilla/launcher/PayloadManager;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; C="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v5}, Lcom/gilla/launcher/PayloadManager;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; N="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {v6}, Lcom/gilla/launcher/PayloadManager;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "; S="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 125
    invoke-static {p0}, Lcom/gilla/launcher/PayloadManager;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "; SN="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {v7}, Lcom/gilla/launcher/PayloadManager;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "; if [ \"$(cat "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/data/adb/gilla"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/payload.version 2>/dev/null)\" = \"$V\" ] && [ \"$(sha256sum "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/menu.js 2>/dev/null | cut -d\' \' -f1)\" = \"$M\" ] && [ \"$(sha256sum "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/frida-inject 2>/dev/null | cut -d\' \' -f1)\" = \"$F\" ] && [ \"$(sha256sum "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/launch.sh 2>/dev/null | cut -d\' \' -f1)\" = \"$L\" ] && [ \"$(sha256sum "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/control.sh 2>/dev/null | cut -d\' \' -f1)\" = \"$C\" ] && [ \"$(sha256sum "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/listener.sh 2>/dev/null | cut -d\' \' -f1)\" = \"$N\" ] && [ \"$(sha256sum "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/data/user/0/com.playgilla.gilla/files/gilla-menu"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/$SN 2>/dev/null | cut -d\' \' -f1)\" = \"$S\" ]; then echo READY; else echo MISSING; fi"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 134
    const/16 v0, 0x3c

    invoke-static {p0, v0}, Lcom/gilla/launcher/RootLink;->runSu(Ljava/lang/String;I)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object p0

    .line 135
    iget-object v0, p0, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    const-string v1, "READY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_150

    return-object v1

    .line 136
    :cond_150
    iget-object p0, p0, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {p0, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_159

    return-object v8

    .line 137
    :cond_159
    const/4 p0, 0x0

    return-object p0

    .line 121
    :cond_15b
    :goto_15b
    return-object v8
.end method

.method private static deleteRecursively(Ljava/io/File;)V
    .registers 5

    .line 184
    if-eqz p0, :cond_1f

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_1f

    .line 185
    :cond_9
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 186
    if-eqz v0, :cond_1b

    .line 187
    array-length v1, v0

    const/4 v2, 0x0

    :goto_11
    if-ge v2, v1, :cond_1b

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/gilla/launcher/PayloadManager;->deleteRecursively(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_11

    .line 190
    :cond_1b
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 191
    return-void

    .line 184
    :cond_1f
    :goto_1f
    return-void
.end method

.method static ensureReady(Landroid/content/Context;Lcom/gilla/launcher/PayloadManager$Progress;)Lcom/gilla/launcher/PayloadManager$EnsureResult;
    .registers 11

    .line 57
    const-string v0, "Payload installed."

    const-string v1, " "

    const-string v2, "Checking installed payload..."

    invoke-interface {p1, v2}, Lcom/gilla/launcher/PayloadManager$Progress;->onProgress(Ljava/lang/String;)V

    .line 60
    const/4 v2, 0x0

    :try_start_a
    invoke-static {p0}, Lcom/gilla/launcher/PayloadManager;->loadIntegrity(Landroid/content/Context;)Ljava/util/Properties;

    move-result-object v3
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_e} :catch_115

    .line 63
    nop

    .line 64
    invoke-static {v3}, Lcom/gilla/launcher/PayloadManager;->checkInstalled(Ljava/util/Properties;)Ljava/lang/String;

    move-result-object v4

    .line 65
    if-nez v4, :cond_1d

    .line 66
    new-instance p0, Lcom/gilla/launcher/PayloadManager$EnsureResult;

    const-string p1, "Root access is required. Allow Gilla Mod in SukiSU/Magisk; if it is already allowed, set its mount namespace to Global and retry."

    invoke-direct {p0, v2, p1}, Lcom/gilla/launcher/PayloadManager$EnsureResult;-><init>(ZLjava/lang/String;)V

    return-object p0

    .line 68
    :cond_1d
    const-string v5, "READY"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_33

    .line 69
    const-string p0, "Payload ready."

    invoke-interface {p1, p0}, Lcom/gilla/launcher/PayloadManager$Progress;->onProgress(Ljava/lang/String;)V

    .line 70
    new-instance p0, Lcom/gilla/launcher/PayloadManager$EnsureResult;

    const-string p1, "Payload already installed."

    invoke-direct {p0, v6, p1}, Lcom/gilla/launcher/PayloadManager$EnsureResult;-><init>(ZLjava/lang/String;)V

    return-object p0

    .line 73
    :cond_33
    const-string v4, "Extracting payload..."

    invoke-interface {p1, v4}, Lcom/gilla/launcher/PayloadManager$Progress;->onProgress(Ljava/lang/String;)V

    .line 74
    invoke-static {p0}, Lcom/gilla/launcher/PayloadManager;->stagingDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    .line 76
    :try_start_3c
    invoke-static {v4}, Lcom/gilla/launcher/PayloadManager;->deleteRecursively(Ljava/io/File;)V

    .line 77
    invoke-static {p0, v4}, Lcom/gilla/launcher/PayloadManager;->extractAssets(Landroid/content/Context;Ljava/io/File;)V

    .line 78
    const-string p0, "Installing payload with root..."

    invoke-interface {p1, p0}, Lcom/gilla/launcher/PayloadManager$Progress;->onProgress(Ljava/lang/String;)V

    .line 79
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "sh "

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    new-instance v7, Ljava/io/File;

    const-string v8, "deploy.sh"

    invoke-direct {v7, v4, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/gilla/launcher/PayloadManager;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 80
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/gilla/launcher/PayloadManager;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "2.7-507154"

    .line 81
    invoke-static {v1}, Lcom/gilla/launcher/PayloadManager;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 82
    const/16 v1, 0xf0

    invoke-static {p0, v1}, Lcom/gilla/launcher/RootLink;->runSu(Ljava/lang/String;I)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object p0

    .line 83
    iget-object v1, p0, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    if-nez v1, :cond_94

    const-string v1, ""

    goto :goto_9a

    :cond_94
    iget-object v1, p0, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 84
    :goto_9a
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_a3

    invoke-interface {p1, v1}, Lcom/gilla/launcher/PayloadManager$Progress;->onProgress(Ljava/lang/String;)V

    .line 85
    :cond_a3
    invoke-virtual {p0}, Lcom/gilla/launcher/RootLink$SuResult;->ok()Z

    move-result v7

    if-nez v7, :cond_dd

    .line 86
    new-instance p1, Lcom/gilla/launcher/PayloadManager$EnsureResult;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Payload install failed. "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 87
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "su exit "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget p0, p0, Lcom/gilla/launcher/RootLink$SuResult;->code:I

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_d1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v2, p0}, Lcom/gilla/launcher/PayloadManager$EnsureResult;-><init>(ZLjava/lang/String;)V

    .line 86
    return-object p1

    .line 89
    :cond_dd
    invoke-static {v3}, Lcom/gilla/launcher/PayloadManager;->checkInstalled(Ljava/util/Properties;)Ljava/lang/String;

    move-result-object p0

    .line 90
    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_f3

    .line 91
    invoke-static {v4}, Lcom/gilla/launcher/PayloadManager;->deleteRecursively(Ljava/io/File;)V

    .line 92
    invoke-interface {p1, v0}, Lcom/gilla/launcher/PayloadManager$Progress;->onProgress(Ljava/lang/String;)V

    .line 93
    new-instance p0, Lcom/gilla/launcher/PayloadManager$EnsureResult;

    invoke-direct {p0, v6, v0}, Lcom/gilla/launcher/PayloadManager$EnsureResult;-><init>(ZLjava/lang/String;)V

    return-object p0

    .line 95
    :cond_f3
    new-instance p0, Lcom/gilla/launcher/PayloadManager$EnsureResult;

    const-string p1, "Payload files are incomplete or failed integrity verification after install."

    invoke-direct {p0, v2, p1}, Lcom/gilla/launcher/PayloadManager$EnsureResult;-><init>(ZLjava/lang/String;)V
    :try_end_fa
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_fa} :catch_fb

    return-object p0

    .line 96
    :catch_fb
    move-exception p0

    .line 97
    new-instance p1, Lcom/gilla/launcher/PayloadManager$EnsureResult;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Payload setup failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v2, p0}, Lcom/gilla/launcher/PayloadManager$EnsureResult;-><init>(ZLjava/lang/String;)V

    return-object p1

    .line 61
    :catch_115
    move-exception p0

    .line 62
    new-instance p1, Lcom/gilla/launcher/PayloadManager$EnsureResult;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Integrity manifest is missing or unreadable: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v2, p0}, Lcom/gilla/launcher/PayloadManager$EnsureResult;-><init>(ZLjava/lang/String;)V

    return-object p1
.end method

.method private static extractAssets(Landroid/content/Context;Ljava/io/File;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 141
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    .line 142
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "payload.zip"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 143
    new-instance v0, Ljava/util/zip/ZipInputStream;

    new-instance v1, Ljava/io/BufferedInputStream;

    const/high16 v2, 0x10000

    invoke-direct {v1, p0, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v0, v1}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    .line 144
    new-array p0, v2, [B

    .line 147
    :cond_1b
    :goto_1b
    :try_start_1b
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v1

    if-eqz v1, :cond_89

    .line 148
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v2

    .line 149
    if-eqz v2, :cond_1b

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2e

    goto :goto_1b

    .line 150
    :cond_2e
    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_70

    const-string v3, ".."

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_70

    .line 153
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 154
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_4d

    .line 155
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 156
    goto :goto_1b

    .line 158
    :cond_4d
    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 159
    if-eqz v1, :cond_56

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 160
    :cond_56
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5b
    .catchall {:try_start_1b .. :try_end_5b} :catchall_90

    .line 163
    :goto_5b
    :try_start_5b
    invoke-virtual {v0, p0}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_66

    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Ljava/io/OutputStream;->write([BII)V
    :try_end_65
    .catchall {:try_start_5b .. :try_end_65} :catchall_6b

    goto :goto_5b

    .line 165
    :cond_66
    :try_start_66
    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 166
    nop

    .line 167
    goto :goto_1b

    .line 165
    :catchall_6b
    move-exception p0

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 166
    throw p0

    .line 151
    :cond_70
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unsafe payload path: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_89
    .catchall {:try_start_66 .. :try_end_89} :catchall_90

    .line 170
    :cond_89
    :try_start_89
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_8c
    .catch Ljava/lang/Exception; {:try_start_89 .. :try_end_8c} :catch_8d

    .line 171
    goto :goto_8f

    :catch_8d
    move-exception p0

    .line 172
    nop

    .line 173
    :goto_8f
    return-void

    .line 169
    :catchall_90
    move-exception p0

    .line 170
    :try_start_91
    invoke-virtual {v0}, Ljava/util/zip/ZipInputStream;->close()V
    :try_end_94
    .catch Ljava/lang/Exception; {:try_start_91 .. :try_end_94} :catch_95

    .line 171
    :goto_94
    goto :goto_97

    :catch_95
    move-exception p1

    goto :goto_94

    .line 172
    :goto_97
    throw p0
.end method

.method static gillaProblem(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    .line 45
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "com.playgilla.gilla"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 46
    iget v0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    const v1, 0x7bd12

    if-eq v0, v1, :cond_2e

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Gilla 507154 required; found "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_2d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_2d} :catch_30

    return-object p0

    .line 49
    :cond_2e
    const/4 p0, 0x0

    return-object p0

    .line 50
    :catch_30
    move-exception p0

    .line 51
    const-string p0, "Gilla is not installed."

    return-object p0
.end method

.method private static loadIntegrity(Landroid/content/Context;)Ljava/util/Properties;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 102
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    .line 103
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v1, "integrity.properties"

    invoke-virtual {p0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 104
    :try_start_f
    invoke-virtual {v0, p0}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_12
    .catchall {:try_start_f .. :try_end_12} :catchall_18

    .line 105
    if-eqz p0, :cond_17

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 106
    :cond_17
    return-object v0

    .line 103
    :catchall_18
    move-exception v0

    if-eqz p0, :cond_23

    :try_start_1b
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_1f

    goto :goto_23

    :catchall_1f
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_23
    :goto_23
    throw v0
.end method

.method private static quote(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 180
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\'\\\'\'"

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static stagingDir(Landroid/content/Context;)Ljava/io/File;
    .registers 3

    .line 176
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "payload"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

###### Class com.gilla.launcher.PayloadManager.EnsureResult (com.gilla.launcher.PayloadManager$EnsureResult)
.class final Lcom/gilla/launcher/PayloadManager$EnsureResult;
.super Ljava/lang/Object;
.source "PayloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gilla/launcher/PayloadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "EnsureResult"
.end annotation


# instance fields
.field final message:Ljava/lang/String;

.field final ok:Z


# direct methods
.method constructor <init>(ZLjava/lang/String;)V
    .registers 3

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    iput-boolean p1, p0, Lcom/gilla/launcher/PayloadManager$EnsureResult;->ok:Z

    .line 36
    if-nez p2, :cond_9

    const-string p2, ""

    :cond_9
    iput-object p2, p0, Lcom/gilla/launcher/PayloadManager$EnsureResult;->message:Ljava/lang/String;

    .line 37
    return-void
.end method

###### Class com.gilla.launcher.PayloadManager.Progress (com.gilla.launcher.PayloadManager$Progress)
.class interface abstract Lcom/gilla/launcher/PayloadManager$Progress;
.super Ljava/lang/Object;
.source "PayloadManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gilla/launcher/PayloadManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Progress"
.end annotation


# virtual methods
.method public abstract onProgress(Ljava/lang/String;)V
.end method
