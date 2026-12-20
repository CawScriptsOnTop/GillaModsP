###### Class com.gilla.launcher.BootReceiver (com.gilla.launcher.BootReceiver)
.class public Lcom/gilla/launcher/BootReceiver;
.super Landroid/content/BroadcastReceiver;
.source "BootReceiver.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    .line 11
    invoke-virtual {p0}, Lcom/gilla/launcher/BootReceiver;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object p1

    .line 12
    new-instance p2, Ljava/lang/Thread;

    new-instance v0, Lcom/gilla/launcher/BootReceiver$1;

    invoke-direct {v0, p0, p1}, Lcom/gilla/launcher/BootReceiver$1;-><init>(Lcom/gilla/launcher/BootReceiver;Landroid/content/BroadcastReceiver$PendingResult;)V

    const-string p1, "gilla-boot-listener"

    invoke-direct {p2, v0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 22
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 23
    return-void
.end method

###### Class com.gilla.launcher.BootReceiver.AnonymousClass1 (com.gilla.launcher.BootReceiver$1)
.class Lcom/gilla/launcher/BootReceiver$1;
.super Ljava/lang/Object;
.source "BootReceiver.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/gilla/launcher/BootReceiver;->onReceive(Landroid/content/Context;Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/gilla/launcher/BootReceiver;

.field final synthetic val$pending:Landroid/content/BroadcastReceiver$PendingResult;


# direct methods
.method constructor <init>(Lcom/gilla/launcher/BootReceiver;Landroid/content/BroadcastReceiver$PendingResult;)V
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

    .line 12
    iput-object p2, p0, Lcom/gilla/launcher/BootReceiver$1;->val$pending:Landroid/content/BroadcastReceiver$PendingResult;

    iput-object p1, p0, Lcom/gilla/launcher/BootReceiver$1;->this$0:Lcom/gilla/launcher/BootReceiver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 15
    :try_start_0
    invoke-static {}, Lcom/gilla/launcher/RootLink;->listenerPing()Z

    move-result v0

    if-nez v0, :cond_d

    .line 16
    const-string v0, "sh /data/adb/gilla/control.sh ensure-listener"

    const/16 v1, 0x28

    invoke-static {v0, v1}, Lcom/gilla/launcher/RootLink;->runSu(Ljava/lang/String;I)Lcom/gilla/launcher/RootLink$SuResult;
    :try_end_d
    .catchall {:try_start_0 .. :try_end_d} :catchall_14

    .line 19
    :cond_d
    iget-object v0, p0, Lcom/gilla/launcher/BootReceiver$1;->val$pending:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v0}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 20
    nop

    .line 21
    return-void

    .line 19
    :catchall_14
    move-exception v0

    iget-object v1, p0, Lcom/gilla/launcher/BootReceiver$1;->val$pending:Landroid/content/BroadcastReceiver$PendingResult;

    invoke-virtual {v1}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 20
    throw v0
.end method
