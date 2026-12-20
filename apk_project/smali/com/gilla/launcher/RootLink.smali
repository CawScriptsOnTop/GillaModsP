###### Class com.gilla.launcher.RootLink (com.gilla.launcher.RootLink)
.class final Lcom/gilla/launcher/RootLink;
.super Ljava/lang/Object;
.source "RootLink.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/gilla/launcher/RootLink$SuResult;
    }
.end annotation


# static fields
.field static final PORT:I = 0x69a3

.field static final REMOTE_HELPER:Ljava/lang/String; = "/data/adb/gilla/control.sh"

.field private static final SU_CANDIDATES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    .line 76
    const-string v7, "/data/adb/su/su"

    const-string v8, "su"

    const-string v0, "/system/bin/su"

    const-string v1, "/system/xbin/su"

    const-string v2, "/sbin/su"

    const-string v3, "/debug_ramdisk/su"

    const-string v4, "/data/adb/ksu/bin/su"

    const-string v5, "/data/adb/ap/bin/su"

    const-string v6, "/data/adb/magisk/su"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/gilla/launcher/RootLink;->SU_CANDIDATES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static isMountOptionError(Lcom/gilla/launcher/RootLink$SuResult;)Z
    .registers 4

    .line 69
    invoke-virtual {p0}, Lcom/gilla/launcher/RootLink$SuResult;->ok()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_47

    iget v0, p0, Lcom/gilla/launcher/RootLink$SuResult;->code:I

    const/4 v2, -0x2

    if-ne v0, v2, :cond_d

    goto :goto_47

    .line 70
    :cond_d
    iget-object p0, p0, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 71
    const-string v0, "unknown option"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_45

    const-string v0, "invalid option"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 72
    const-string v0, "unrecognized option"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_45

    const-string v0, "unknown flag"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_45

    .line 73
    const-string v0, "mount-master"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_45

    const-string v0, "usage: su"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_46

    :cond_45
    const/4 v1, 0x1

    .line 71
    :cond_46
    return v1

    .line 69
    :cond_47
    :goto_47
    return v1
.end method

.method static listenerPing()Z
    .registers 2

    .line 21
    const-string v0, "ping"

    const/16 v1, 0xbb8

    invoke-static {v0, v1}, Lcom/gilla/launcher/RootLink;->socketCommand(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    .line 22
    if-eqz v0, :cond_14

    const-string v1, "pong"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    goto :goto_15

    :cond_14
    const/4 v0, 0x0

    :goto_15
    return v0
.end method

.method private static readAll(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 128
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 130
    :goto_11
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_21

    .line 131
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_11

    .line 133
    :cond_21
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static requestRoot(I)Lcom/gilla/launcher/RootLink$SuResult;
    .registers 3

    .line 54
    const-string v0, "id"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Lcom/gilla/launcher/RootLink;->runSuInternal(Ljava/lang/String;ILjava/lang/String;)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object p0

    return-object p0
.end method

.method static runSu(Ljava/lang/String;I)Lcom/gilla/launcher/RootLink$SuResult;
    .registers 4

    .line 61
    const-string v0, "--mount-master"

    invoke-static {p0, p1, v0}, Lcom/gilla/launcher/RootLink;->runSuInternal(Ljava/lang/String;ILjava/lang/String;)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object v0

    .line 62
    invoke-virtual {v0}, Lcom/gilla/launcher/RootLink$SuResult;->ok()Z

    move-result v1

    if-nez v1, :cond_2d

    invoke-static {v0}, Lcom/gilla/launcher/RootLink;->isMountOptionError(Lcom/gilla/launcher/RootLink$SuResult;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_2d

    .line 63
    :cond_13
    const-string v0, "-M"

    invoke-static {p0, p1, v0}, Lcom/gilla/launcher/RootLink;->runSuInternal(Ljava/lang/String;ILjava/lang/String;)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object v0

    .line 64
    invoke-virtual {v0}, Lcom/gilla/launcher/RootLink$SuResult;->ok()Z

    move-result v1

    if-nez v1, :cond_2c

    invoke-static {v0}, Lcom/gilla/launcher/RootLink;->isMountOptionError(Lcom/gilla/launcher/RootLink$SuResult;)Z

    move-result v1

    if-nez v1, :cond_26

    goto :goto_2c

    .line 65
    :cond_26
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/gilla/launcher/RootLink;->runSuInternal(Ljava/lang/String;ILjava/lang/String;)Lcom/gilla/launcher/RootLink$SuResult;

    move-result-object p0

    return-object p0

    .line 64
    :cond_2c
    :goto_2c
    return-object v0

    .line 62
    :cond_2d
    :goto_2d
    return-object v0
.end method

.method private static runSuInternal(Ljava/lang/String;ILjava/lang/String;)Lcom/gilla/launcher/RootLink$SuResult;
    .registers 14

    .line 89
    const-string v0, "su failed: "

    .line 90
    nop

    .line 92
    const/4 v1, -0x1

    const/4 v2, 0x0

    :try_start_5
    sget-object v3, Lcom/gilla/launcher/RootLink;->SU_CANDIDATES:[Ljava/lang/String;

    array-length v4, v3
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_8} :catch_ae
    .catchall {:try_start_5 .. :try_end_8} :catchall_ac

    const/4 v5, 0x0

    move-object v6, v2

    move-object v7, v6

    :goto_b
    if-ge v5, v4, :cond_52

    :try_start_d
    aget-object v8, v3, v5

    .line 93
    const-string v9, "su"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_23

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v9
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_20} :catch_4f
    .catchall {:try_start_d .. :try_end_20} :catchall_4b

    if-nez v9, :cond_23

    goto :goto_48

    .line 95
    :cond_23
    const-string v9, "-c"

    if-nez p2, :cond_31

    .line 96
    :try_start_27
    new-instance v10, Ljava/lang/ProcessBuilder;

    filled-new-array {v8, v9, p0}, [Ljava/lang/String;

    move-result-object v8

    invoke-direct {v10, v8}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    goto :goto_3a

    .line 97
    :cond_31
    new-instance v10, Ljava/lang/ProcessBuilder;

    filled-new-array {v8, p2, v9, p0}, [Ljava/lang/String;

    move-result-object v8

    invoke-direct {v10, v8}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 98
    :goto_3a
    const/4 v8, 0x1

    invoke-virtual {v10, v8}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    .line 99
    invoke-virtual {v10}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p0
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_42} :catch_44
    .catchall {:try_start_27 .. :try_end_42} :catchall_4b

    .line 100
    move-object v2, p0

    goto :goto_53

    .line 101
    :catch_44
    move-exception v6

    move-object v7, v6

    .line 102
    nop

    .line 103
    move-object v6, v2

    .line 92
    :goto_48
    add-int/lit8 v5, v5, 0x1

    goto :goto_b

    .line 120
    :catchall_4b
    move-exception p0

    move-object v2, v6

    goto/16 :goto_cd

    .line 117
    :catch_4f
    move-exception p0

    move-object v2, v6

    goto :goto_af

    .line 92
    :cond_52
    move-object v2, v6

    .line 106
    :goto_53
    if-nez v2, :cond_77

    .line 107
    :try_start_55
    new-instance p0, Lcom/gilla/launcher/RootLink$SuResult;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-nez v7, :cond_64

    const-string v7, "no su binary found"

    :cond_64
    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Lcom/gilla/launcher/RootLink$SuResult;-><init>(ILjava/lang/String;)V
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_6f} :catch_ae
    .catchall {:try_start_55 .. :try_end_6f} :catchall_ac

    .line 120
    if-eqz v2, :cond_76

    .line 121
    :try_start_71
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_71 .. :try_end_74} :catch_75

    goto :goto_76

    :catch_75
    move-exception p1

    .line 107
    :cond_76
    :goto_76
    return-object p0

    .line 109
    :cond_77
    int-to-long p0, p1

    :try_start_78
    sget-object p2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v2, p0, p1, p2}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result p0

    .line 110
    if-nez p0, :cond_93

    .line 111
    invoke-virtual {v2}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 112
    new-instance p0, Lcom/gilla/launcher/RootLink$SuResult;

    const-string p1, "Timed out waiting for root command (approve the root prompt for Gilla Mod)."

    const/4 p2, -0x2

    invoke-direct {p0, p2, p1}, Lcom/gilla/launcher/RootLink$SuResult;-><init>(ILjava/lang/String;)V
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_8b} :catch_ae
    .catchall {:try_start_78 .. :try_end_8b} :catchall_ac

    .line 120
    if-eqz v2, :cond_92

    .line 121
    :try_start_8d
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_8d .. :try_end_90} :catch_91

    goto :goto_92

    :catch_91
    move-exception p1

    .line 112
    :cond_92
    :goto_92
    return-object p0

    .line 114
    :cond_93
    :try_start_93
    invoke-virtual {v2}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object p0

    invoke-static {p0}, Lcom/gilla/launcher/RootLink;->readAll(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    .line 115
    invoke-virtual {v2}, Ljava/lang/Process;->exitValue()I

    move-result p1

    .line 116
    new-instance p2, Lcom/gilla/launcher/RootLink$SuResult;

    invoke-direct {p2, p1, p0}, Lcom/gilla/launcher/RootLink$SuResult;-><init>(ILjava/lang/String;)V
    :try_end_a4
    .catch Ljava/lang/Exception; {:try_start_93 .. :try_end_a4} :catch_ae
    .catchall {:try_start_93 .. :try_end_a4} :catchall_ac

    .line 120
    if-eqz v2, :cond_ab

    .line 121
    :try_start_a6
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_a9
    .catch Ljava/lang/Exception; {:try_start_a6 .. :try_end_a9} :catch_aa

    goto :goto_ab

    :catch_aa
    move-exception p0

    .line 116
    :cond_ab
    :goto_ab
    return-object p2

    .line 120
    :catchall_ac
    move-exception p0

    goto :goto_cd

    .line 117
    :catch_ae
    move-exception p0

    .line 118
    :goto_af
    :try_start_af
    new-instance p1, Lcom/gilla/launcher/RootLink$SuResult;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, v1, p0}, Lcom/gilla/launcher/RootLink$SuResult;-><init>(ILjava/lang/String;)V
    :try_end_c5
    .catchall {:try_start_af .. :try_end_c5} :catchall_ac

    .line 120
    if-eqz v2, :cond_cc

    .line 121
    :try_start_c7
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_ca
    .catch Ljava/lang/Exception; {:try_start_c7 .. :try_end_ca} :catch_cb

    goto :goto_cc

    :catch_cb
    move-exception p0

    .line 118
    :cond_cc
    :goto_cc
    return-object p1

    .line 120
    :goto_cd
    if-eqz v2, :cond_d4

    .line 121
    :try_start_cf
    invoke-virtual {v2}, Ljava/lang/Process;->destroy()V
    :try_end_d2
    .catch Ljava/lang/Exception; {:try_start_cf .. :try_end_d2} :catch_d3

    goto :goto_d4

    :catch_d3
    move-exception p1

    .line 123
    :cond_d4
    :goto_d4
    throw p0
.end method

.method static socketCommand(Ljava/lang/String;I)Ljava/lang/String;
    .registers 7

    .line 27
    nop

    .line 29
    const/4 v0, 0x0

    :try_start_2
    new-instance v1, Ljava/net/Socket;

    invoke-direct {v1}, Ljava/net/Socket;-><init>()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_7} :catch_74
    .catchall {:try_start_2 .. :try_end_7} :catchall_6b

    .line 30
    :try_start_7
    new-instance v2, Ljava/net/InetSocketAddress;

    const-string v3, "127.0.0.1"

    const/16 v4, 0x69a3

    invoke-direct {v2, v3, v4}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v3, 0x5dc

    invoke-virtual {v1, v2, v3}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 31
    invoke-virtual {v1, p1}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 32
    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object p1

    .line 33
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/OutputStream;->write([B)V

    .line 34
    invoke-virtual {p1}, Ljava/io/OutputStream;->flush()V

    .line 35
    new-instance p0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 36
    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    .line 37
    const/16 v2, 0x1000

    new-array v2, v2, [B

    .line 39
    :goto_48
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_54

    .line 40
    const/4 v4, 0x0

    invoke-virtual {p0, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_48

    .line 42
    :cond_54
    new-instance p1, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_5f} :catch_69
    .catchall {:try_start_7 .. :try_end_5f} :catchall_66

    .line 46
    nop

    .line 47
    :try_start_60
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_63} :catch_64

    goto :goto_65

    :catch_64
    move-exception p0

    .line 42
    :goto_65
    return-object p1

    .line 46
    :catchall_66
    move-exception p0

    move-object v0, v1

    goto :goto_6c

    .line 43
    :catch_69
    move-exception p0

    goto :goto_76

    .line 46
    :catchall_6b
    move-exception p0

    :goto_6c
    if-eqz v0, :cond_73

    .line 47
    :try_start_6e
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_6e .. :try_end_71} :catch_72

    goto :goto_73

    :catch_72
    move-exception p1

    .line 49
    :cond_73
    :goto_73
    throw p0

    .line 43
    :catch_74
    move-exception p0

    move-object v1, v0

    .line 44
    :goto_76
    nop

    .line 46
    if-eqz v1, :cond_7e

    .line 47
    :try_start_79
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_79 .. :try_end_7c} :catch_7d

    goto :goto_7e

    :catch_7d
    move-exception p0

    .line 44
    :cond_7e
    :goto_7e
    return-object v0
.end method

###### Class com.gilla.launcher.RootLink.SuResult (com.gilla.launcher.RootLink$SuResult)
.class final Lcom/gilla/launcher/RootLink$SuResult;
.super Ljava/lang/Object;
.source "RootLink.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/gilla/launcher/RootLink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "SuResult"
.end annotation


# instance fields
.field final code:I

.field final output:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .registers 3

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    iput p1, p0, Lcom/gilla/launcher/RootLink$SuResult;->code:I

    .line 142
    if-nez p2, :cond_9

    const-string p2, ""

    :cond_9
    iput-object p2, p0, Lcom/gilla/launcher/RootLink$SuResult;->output:Ljava/lang/String;

    .line 143
    return-void
.end method


# virtual methods
.method ok()Z
    .registers 2

    .line 146
    iget v0, p0, Lcom/gilla/launcher/RootLink$SuResult;->code:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method
