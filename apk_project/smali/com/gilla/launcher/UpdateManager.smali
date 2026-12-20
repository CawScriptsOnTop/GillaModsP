###### Class com.gilla.launcher.UpdateManager (com.gilla.launcher.UpdateManager)
.class final Lcom/gilla/launcher/UpdateManager;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gilla/launcher/UpdateManager$Progress;,
        Lcom/gilla/launcher/UpdateManager$Info;
    }
.end annotation


# static fields
.field static final EXPECTED_SIGNER_SHA256:Ljava/lang/String; = "84d4af5bf7853dc71404cb4ff9c6f0bed0d9989c402fcab6ecc74c2ddf14fa33"

.field static final MANIFEST_URL:Ljava/lang/String; = "https://github.com/Pastebinsasd/-/releases/latest/download/update.txt"

.field private static final MAX_APK_BYTES:J = 0x10000000L

.field private static final MAX_MANIFEST_BYTES:I = 0x8000

.field private static final MAX_REDIRECTS:I = 0x6


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static digest(Landroid/content/pm/Signature;)Ljava/lang/String;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 189
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 190
    new-instance v0, Ljava/lang/StringBuilder;

    array-length v1, p0

    mul-int/lit8 v1, v1, 0x2

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 191
    array-length v1, p0

    const/4 v2, 0x0

    :goto_18
    if-ge v2, v1, :cond_34

    aget-byte v3, p0, v2

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%02x"

    invoke-static {v4, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_18

    .line 192
    :cond_34
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static download(Landroid/content/Context;Lcom/gilla/launcher/UpdateManager$Info;Lcom/gilla/launcher/UpdateManager$Progress;)Ljava/io/File;
    .registers 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "updates"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 102
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-nez p0, :cond_20

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result p0

    if-eqz p0, :cond_18

    goto :goto_20

    .line 103
    :cond_18
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not create update directory."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 105
    :cond_20
    :goto_20
    new-instance p0, Ljava/io/File;

    const-string v1, "GillaMod-update.apk"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 106
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_34

    goto :goto_3c

    .line 107
    :cond_34
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Could not clear previous update file."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 109
    :cond_3c
    :goto_3c
    iget-object p1, p1, Lcom/gilla/launcher/UpdateManager$Info;->apkUrl:Ljava/lang/String;

    const/16 v0, 0x2710

    const v1, 0xea60

    invoke-static {p1, v0, v1}, Lcom/gilla/launcher/UpdateManager;->open(Ljava/lang/String;II)Ljava/net/HttpURLConnection;

    move-result-object p1

    .line 111
    :try_start_47
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 112
    const/16 v1, 0xc8

    if-ne v0, v1, :cond_ed

    .line 115
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v0

    .line 116
    const-wide/32 v2, 0x10000000

    cmp-long v2, v0, v2

    if-gtz v2, :cond_e5

    .line 119
    nop

    .line 120
    nop

    .line 121
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v2
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_60} :catch_108
    .catchall {:try_start_47 .. :try_end_60} :catchall_106

    .line 122
    :try_start_60
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_65
    .catchall {:try_start_60 .. :try_end_65} :catchall_d9

    .line 123
    const/high16 v4, 0x10000

    :try_start_67
    new-array v4, v4, [B

    const-wide/16 v5, 0x0

    const/16 v7, -0xa

    move-wide v8, v5

    .line 125
    :cond_6e
    :goto_6e
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I

    move-result v10

    const/4 v11, -0x1

    if-eq v10, v11, :cond_a9

    .line 126
    const/4 v11, 0x0

    invoke-virtual {v3, v4, v11, v10}, Ljava/io/FileOutputStream;->write([BII)V

    .line 127
    int-to-long v10, v10

    add-long/2addr v8, v10

    .line 128
    if-eqz p2, :cond_6e

    cmp-long v10, v0, v5

    if-lez v10, :cond_6e

    .line 129
    const-wide/16 v10, 0x64

    mul-long/2addr v10, v8

    div-long/2addr v10, v0

    long-to-int v10, v10

    .line 130
    add-int/lit8 v11, v7, 0xa

    if-lt v10, v11, :cond_a8

    .line 131
    nop

    .line 132
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Downloading update: "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, "%"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {p2, v7}, Lcom/gilla/launcher/UpdateManager$Progress;->onProgress(Ljava/lang/String;)V
    :try_end_a7
    .catchall {:try_start_67 .. :try_end_a7} :catchall_cf

    move v7, v10

    .line 134
    :cond_a8
    goto :goto_6e

    .line 136
    :cond_a9
    :try_start_a9
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_ac
    .catchall {:try_start_a9 .. :try_end_ac} :catchall_d9

    if-eqz v2, :cond_b1

    :try_start_ae
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 137
    :cond_b1
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x400

    cmp-long v0, v0, v2

    if-ltz v0, :cond_c7

    .line 140
    if-eqz p2, :cond_c2

    const-string v0, "Download complete."

    invoke-interface {p2, v0}, Lcom/gilla/launcher/UpdateManager$Progress;->onProgress(Ljava/lang/String;)V
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_ae .. :try_end_c2} :catch_108
    .catchall {:try_start_ae .. :try_end_c2} :catchall_106

    .line 141
    :cond_c2
    nop

    .line 146
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 141
    return-object p0

    .line 138
    :cond_c7
    :try_start_c7
    new-instance p2, Ljava/io/IOException;

    const-string v0, "Downloaded APK is too small."

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_cf
    .catch Ljava/lang/Exception; {:try_start_c7 .. :try_end_cf} :catch_108
    .catchall {:try_start_c7 .. :try_end_cf} :catchall_106

    .line 121
    :catchall_cf
    move-exception p2

    :try_start_d0
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_d3
    .catchall {:try_start_d0 .. :try_end_d3} :catchall_d4

    goto :goto_d8

    :catchall_d4
    move-exception v0

    :try_start_d5
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d8
    throw p2
    :try_end_d9
    .catchall {:try_start_d5 .. :try_end_d9} :catchall_d9

    :catchall_d9
    move-exception p2

    if-eqz v2, :cond_e4

    :try_start_dc
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_df
    .catchall {:try_start_dc .. :try_end_df} :catchall_e0

    goto :goto_e4

    :catchall_e0
    move-exception v0

    :try_start_e1
    invoke-virtual {p2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_e4
    :goto_e4
    throw p2

    .line 117
    :cond_e5
    new-instance p2, Ljava/io/IOException;

    const-string v0, "APK is unexpectedly large."

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 113
    :cond_ed
    new-instance p2, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "APK download returned HTTP "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
    :try_end_106
    .catch Ljava/lang/Exception; {:try_start_e1 .. :try_end_106} :catch_108
    .catchall {:try_start_e1 .. :try_end_106} :catchall_106

    .line 146
    :catchall_106
    move-exception p0

    goto :goto_113

    .line 142
    :catch_108
    move-exception p2

    .line 143
    :try_start_109
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_112

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 144
    :cond_112
    throw p2
    :try_end_113
    .catchall {:try_start_109 .. :try_end_113} :catchall_106

    .line 146
    :goto_113
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 147
    throw p0
.end method

.method static fetchManifest(Lcom/gilla/launcher/UpdateManager$Progress;)Lcom/gilla/launcher/UpdateManager$Info;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 71
    if-eqz p0, :cond_7

    const-string v0, "Checking for updates..."

    invoke-interface {p0, v0}, Lcom/gilla/launcher/UpdateManager$Progress;->onProgress(Ljava/lang/String;)V

    .line 72
    :cond_7
    const/16 p0, 0x1f40

    const/16 v0, 0x2ee0

    const-string v1, "https://github.com/Pastebinsasd/-/releases/latest/download/update.txt"

    invoke-static {v1, p0, v0}, Lcom/gilla/launcher/UpdateManager;->open(Ljava/lang/String;II)Ljava/net/HttpURLConnection;

    move-result-object p0

    .line 74
    :try_start_11
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0

    .line 75
    const/16 v1, 0xc8

    if-ne v0, v1, :cond_a4

    .line 79
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_1d
    .catchall {:try_start_11 .. :try_end_1d} :catchall_bd

    .line 80
    const v1, 0x8000

    :try_start_20
    invoke-static {v0, v1}, Lcom/gilla/launcher/UpdateManager;->readLimited(Ljava/io/InputStream;I)[B

    move-result-object v1
    :try_end_24
    .catchall {:try_start_20 .. :try_end_24} :catchall_98

    .line 81
    if-eqz v0, :cond_29

    :try_start_26
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 82
    :cond_29
    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    .line 83
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v0, v2}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V

    .line 84
    const-string v1, "versionCode"

    invoke-static {v0, v1}, Lcom/gilla/launcher/UpdateManager;->requiredInt(Ljava/util/Properties;Ljava/lang/String;)I

    move-result v1

    .line 85
    const-string v2, "minVersionCode"

    invoke-static {v0, v2}, Lcom/gilla/launcher/UpdateManager;->requiredInt(Ljava/util/Properties;Ljava/lang/String;)I

    move-result v2

    .line 86
    if-gt v2, v1, :cond_90

    .line 89
    const-string v3, "apkUrl"

    invoke-static {v0, v3}, Lcom/gilla/launcher/UpdateManager;->value(Ljava/util/Properties;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 90
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_88

    .line 91
    const-string v4, "https://"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_80

    .line 92
    const-string v4, "versionName"

    invoke-static {v0, v4}, Lcom/gilla/launcher/UpdateManager;->value(Ljava/util/Properties;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_77

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "v"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 94
    :cond_77
    new-instance v4, Lcom/gilla/launcher/UpdateManager$Info;

    invoke-direct {v4, v1, v0, v2, v3}, Lcom/gilla/launcher/UpdateManager$Info;-><init>(ILjava/lang/String;ILjava/lang/String;)V
    :try_end_7c
    .catchall {:try_start_26 .. :try_end_7c} :catchall_bd

    .line 96
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 94
    return-object v4

    .line 91
    :cond_80
    :try_start_80
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Update manifest apkUrl must be HTTPS."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 90
    :cond_88
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Update manifest is missing apkUrl."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 87
    :cond_90
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid update manifest: minimum version is newer than latest."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_98
    .catchall {:try_start_80 .. :try_end_98} :catchall_bd

    .line 79
    :catchall_98
    move-exception v1

    if-eqz v0, :cond_a3

    :try_start_9b
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_9e
    .catchall {:try_start_9b .. :try_end_9e} :catchall_9f

    goto :goto_a3

    :catchall_9f
    move-exception v0

    :try_start_a0
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a3
    :goto_a3
    throw v1

    .line 76
    :cond_a4
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Update manifest returned HTTP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_bd
    .catchall {:try_start_a0 .. :try_end_bd} :catchall_bd

    .line 96
    :catchall_bd
    move-exception v0

    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 97
    throw v0
.end method

.method static install(Ljava/io/File;)Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "rm -f /data/local/tmp/gilla-update.apk; cp "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 178
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/gilla/launcher/UpdateManager;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " /data/local/tmp/gilla-update.apk; chmod 644 /data/local/tmp/gilla-update.apk; /system/bin/pm install -r /data/local/tmp/gilla-update.apk"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 181
    const/16 v0, 0xf0

    invoke-static {p0, v0}, Lcom/gilla/launcher/RootLink;->runSu(Ljava/lang/String;I)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object p0

    .line 182
    invoke-virtual {p0}, Lcom/gilla/launcher/RootLink$SuResult;->ok()Z

    move-result v0

    if-eqz v0, :cond_3e

    iget-object v0, p0, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    const-string v1, "Success"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3e

    .line 185
    iget-object p0, p0, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 183
    :cond_3e
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Update install failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p0, p0, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static installedVersionCode(Landroid/content/Context;)J
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 61
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 62
    invoke-virtual {p0}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    return-wide v0
.end method

.method static installedVersionName(Landroid/content/Context;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 66
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p0

    .line 67
    iget-object v0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    if-nez v0, :cond_14

    const-string p0, ""

    goto :goto_16

    :cond_14
    iget-object p0, p0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    :goto_16
    return-object p0
.end method

.method private static open(Ljava/lang/String;II)Ljava/net/HttpURLConnection;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 196
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 197
    const/4 p0, 0x0

    move v1, p0

    :goto_7
    const/4 v2, 0x6

    if-gt v1, v2, :cond_75

    .line 198
    const-string v2, "https"

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6d

    .line 201
    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;

    .line 202
    invoke-virtual {v2, p0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 203
    invoke-virtual {v2, p1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 204
    invoke-virtual {v2, p2}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 205
    const-string v3, "User-Agent"

    const-string v4, "GillaModUpdater/1.0"

    invoke-virtual {v2, v3, v4}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 206
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v3

    .line 207
    const/16 v4, 0x12d

    if-eq v3, v4, :cond_46

    const/16 v4, 0x12e

    if-eq v3, v4, :cond_46

    const/16 v4, 0x12f

    if-eq v3, v4, :cond_46

    const/16 v4, 0x133

    if-eq v3, v4, :cond_46

    const/16 v4, 0x134

    if-ne v3, v4, :cond_45

    goto :goto_46

    .line 216
    :cond_45
    return-object v2

    .line 208
    :cond_46
    :goto_46
    const-string v3, "Location"

    invoke-virtual {v2, v3}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 209
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 210
    if-eqz v3, :cond_65

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_65

    .line 213
    new-instance v2, Ljava/net/URL;

    invoke-direct {v2, v0, v3}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 214
    nop

    .line 197
    add-int/lit8 v1, v1, 0x1

    move-object v0, v2

    goto :goto_7

    .line 211
    :cond_65
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Update redirect is missing a Location header."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 199
    :cond_6d
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Update URL must use HTTPS."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 218
    :cond_75
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Too many redirects while fetching the update."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static quote(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 251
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

.method private static readLimited(Ljava/io/InputStream;I)[B
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 222
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 223
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 224
    const/4 v2, 0x0

    move v3, v2

    .line 226
    :goto_b
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_21

    .line 227
    add-int/2addr v3, v4

    .line 228
    if-gt v3, p1, :cond_19

    .line 229
    invoke-virtual {v0, v1, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_b

    .line 228
    :cond_19
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Update manifest is too large."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 231
    :cond_21
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static requiredInt(Ljava/util/Properties;Ljava/lang/String;)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 235
    invoke-static {p0, p1}, Lcom/gilla/launcher/UpdateManager;->value(Ljava/util/Properties;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 237
    :try_start_4
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    .line 238
    if-lez p0, :cond_b

    .line 239
    return p0

    .line 238
    :cond_b
    new-instance p0, Ljava/lang/NumberFormatException;

    invoke-direct {p0}, Ljava/lang/NumberFormatException;-><init>()V

    throw p0
    :try_end_11
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_11} :catch_11

    .line 240
    :catch_11
    move-exception p0

    .line 241
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Invalid "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " in update manifest."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static value(Ljava/util/Properties;Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 246
    const-string v0, ""

    invoke-virtual {p0, p1, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 247
    if-nez p0, :cond_9

    goto :goto_d

    :cond_9
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_d
    return-object v0
.end method

.method static verifyArchive(Landroid/content/Context;Ljava/io/File;Lcom/gilla/launcher/UpdateManager$Info;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 151
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 152
    nop

    .line 153
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    const v1, 0x8000040

    invoke-virtual {v0, p1, v1}, Landroid/content/pm/PackageManager;->getPackageArchiveInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object p1

    .line 154
    if-eqz p1, :cond_82

    .line 155
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 158
    invoke-virtual {p1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    iget p2, p2, Lcom/gilla/launcher/UpdateManager$Info;->versionCode:I

    int-to-long v2, p2

    cmp-long p2, v0, v2

    if-nez p2, :cond_72

    .line 161
    invoke-virtual {p1}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    move-result-wide v0

    invoke-static {p0}, Lcom/gilla/launcher/UpdateManager;->installedVersionCode(Landroid/content/Context;)J

    move-result-wide v2

    cmp-long p0, v0, v2

    if-lez p0, :cond_6a

    .line 164
    nop

    .line 165
    iget-object p0, p1, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 166
    if-eqz p0, :cond_3f

    invoke-virtual {p0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    move-result-object p0

    goto :goto_40

    :cond_3f
    const/4 p0, 0x0

    .line 167
    :goto_40
    if-nez p0, :cond_44

    iget-object p0, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 168
    :cond_44
    if-eqz p0, :cond_62

    array-length p1, p0

    const/4 p2, 0x1

    if-ne p1, p2, :cond_62

    .line 171
    const/4 p1, 0x0

    aget-object p0, p0, p1

    invoke-static {p0}, Lcom/gilla/launcher/UpdateManager;->digest(Landroid/content/pm/Signature;)Ljava/lang/String;

    move-result-object p0

    const-string p1, "84d4af5bf7853dc71404cb4ff9c6f0bed0d9989c402fcab6ecc74c2ddf14fa33"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5a

    .line 174
    return-void

    .line 172
    :cond_5a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Downloaded APK signing certificate does not match."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 169
    :cond_62
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Downloaded APK signing certificate count is unexpected."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 162
    :cond_6a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Downloaded APK is not newer than the installed version."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 159
    :cond_72
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Downloaded APK version does not match update manifest."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 156
    :cond_7a
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Downloaded APK has the wrong package name."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 154
    :cond_82
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Downloaded APK could not be parsed."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

###### Class com.gilla.launcher.UpdateManager.Info (com.gilla.launcher.UpdateManager$Info)
.class final Lcom/gilla/launcher/UpdateManager$Info;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gilla/launcher/UpdateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Info"
.end annotation


# instance fields
.field final apkUrl:Ljava/lang/String;

.field final minVersionCode:I

.field final versionCode:I

.field final versionName:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;ILjava/lang/String;)V
    .registers 5

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput p1, p0, Lcom/gilla/launcher/UpdateManager$Info;->versionCode:I

    .line 44
    iput-object p2, p0, Lcom/gilla/launcher/UpdateManager$Info;->versionName:Ljava/lang/String;

    .line 45
    iput p3, p0, Lcom/gilla/launcher/UpdateManager$Info;->minVersionCode:I

    .line 46
    iput-object p4, p0, Lcom/gilla/launcher/UpdateManager$Info;->apkUrl:Ljava/lang/String;

    .line 47
    return-void
.end method


# virtual methods
.method newer(J)Z
    .registers 5

    .line 54
    iget v0, p0, Lcom/gilla/launcher/UpdateManager$Info;->versionCode:I

    int-to-long v0, v0

    cmp-long p1, p1, v0

    if-gez p1, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    return p1
.end method

.method required(J)Z
    .registers 5

    .line 50
    iget v0, p0, Lcom/gilla/launcher/UpdateManager$Info;->minVersionCode:I

    int-to-long v0, v0

    cmp-long p1, p1, v0

    if-gez p1, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    return p1
.end method

###### Class com.gilla.launcher.UpdateManager.Progress (com.gilla.launcher.UpdateManager$Progress)
.class interface abstract Lcom/gilla/launcher/UpdateManager$Progress;
.super Ljava/lang/Object;
.source "UpdateManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gilla/launcher/UpdateManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Progress"
.end annotation


# virtual methods
.method public abstract onProgress(Ljava/lang/String;)V
.end method
