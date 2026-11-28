.class public final Lcom/datpc207/vdmaper/HotPlugHelper;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/hardware/input/InputManager$InputDeviceListener;
.implements Ljava/lang/Runnable;


# static fields
.field private static sInstance:Lcom/datpc207/vdmaper/HotPlugHelper;

.field private static sRegistered:Z


# instance fields
.field private mContext:Landroid/content/Context;

.field private final mDevices:Ljava/util/HashMap;

.field private final mHandler:Landroid/os/Handler;

.field private mInputManager:Landroid/hardware/input/InputManager;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p1, v0

    :cond_0
    iput-object p1, p0, Lcom/datpc207/vdmaper/HotPlugHelper;->mContext:Landroid/content/Context;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/datpc207/vdmaper/HotPlugHelper;->mHandler:Landroid/os/Handler;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/datpc207/vdmaper/HotPlugHelper;->mDevices:Ljava/util/HashMap;

    return-void
.end method

.method private static isPhysicalPeripheral(Landroid/view/InputDevice;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/InputDevice;->isVirtual()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Landroid/view/InputDevice;->getKeyboardType()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v1, v2, :cond_0

    invoke-virtual {p0}, Landroid/view/InputDevice;->getSources()I

    move-result v1

    const/16 v2, 0x101

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    invoke-virtual {p0}, Landroid/view/InputDevice;->getSources()I

    move-result v2

    const/16 v4, 0x2002

    and-int/2addr v2, v4

    if-eq v2, v4, :cond_2

    invoke-virtual {p0}, Landroid/view/InputDevice;->getSources()I

    move-result v2

    const v4, 0x20004

    and-int/2addr v2, v4

    if-ne v2, v4, :cond_1

    goto :goto_1

    :cond_1
    move v2, v0

    goto :goto_2

    :cond_2
    :goto_1
    move v2, v3

    :goto_2
    if-nez v1, :cond_4

    if-eqz v2, :cond_3

    goto :goto_3

    :cond_3
    return v0

    :cond_4
    :goto_3
    return v3
.end method

.method public static declared-synchronized register(Landroid/content/Context;)V
    .locals 8

    const-class v0, Lcom/datpc207/vdmaper/HotPlugHelper;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/datpc207/vdmaper/HotPlugHelper;->sRegistered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    if-nez p0, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    :try_start_1
    const-string v1, "input"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Landroid/hardware/input/InputManager;

    if-nez v2, :cond_2

    monitor-exit v0

    return-void

    :cond_2
    check-cast v1, Landroid/hardware/input/InputManager;

    sget-object v2, Lcom/datpc207/vdmaper/HotPlugHelper;->sInstance:Lcom/datpc207/vdmaper/HotPlugHelper;

    if-nez v2, :cond_3

    new-instance v2, Lcom/datpc207/vdmaper/HotPlugHelper;

    invoke-direct {v2, p0}, Lcom/datpc207/vdmaper/HotPlugHelper;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/datpc207/vdmaper/HotPlugHelper;->sInstance:Lcom/datpc207/vdmaper/HotPlugHelper;

    :cond_3
    iput-object v1, v2, Lcom/datpc207/vdmaper/HotPlugHelper;->mInputManager:Landroid/hardware/input/InputManager;

    iget-object p0, v2, Lcom/datpc207/vdmaper/HotPlugHelper;->mDevices:Ljava/util/HashMap;

    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    invoke-static {}, Landroid/view/InputDevice;->getDeviceIds()[I

    move-result-object p0

    if-eqz p0, :cond_5

    array-length v3, p0

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_5

    aget v5, p0, v4

    invoke-static {v5}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v6

    invoke-static {v6}, Lcom/datpc207/vdmaper/HotPlugHelper;->isPhysicalPeripheral(Landroid/view/InputDevice;)Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v6}, Landroid/view/InputDevice;->getName()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_4

    iget-object v7, v2, Lcom/datpc207/vdmaper/HotPlugHelper;->mDevices:Ljava/util/HashMap;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v7, v5, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    iget-object p0, v2, Lcom/datpc207/vdmaper/HotPlugHelper;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, p0}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    const/4 p0, 0x1

    sput-boolean p0, Lcom/datpc207/vdmaper/HotPlugHelper;->sRegistered:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private triggerHotplugRestart()V
    .locals 2

    new-instance v0, Ljava/lang/Thread;

    const-string v1, "DHA-HotPlug"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static declared-synchronized unregister(Landroid/content/Context;)V
    .locals 3

    const-class p0, Lcom/datpc207/vdmaper/HotPlugHelper;

    monitor-enter p0

    :try_start_0
    sget-boolean v0, Lcom/datpc207/vdmaper/HotPlugHelper;->sRegistered:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/datpc207/vdmaper/HotPlugHelper;->sInstance:Lcom/datpc207/vdmaper/HotPlugHelper;

    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/datpc207/vdmaper/HotPlugHelper;->mInputManager:Landroid/hardware/input/InputManager;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Landroid/hardware/input/InputManager;->unregisterInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;)V

    iput-object v2, v0, Lcom/datpc207/vdmaper/HotPlugHelper;->mInputManager:Landroid/hardware/input/InputManager;

    :cond_0
    iget-object v0, v0, Lcom/datpc207/vdmaper/HotPlugHelper;->mDevices:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/datpc207/vdmaper/HotPlugHelper;->sRegistered:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method


# virtual methods
.method public onInputDeviceAdded(I)V
    .locals 3

    invoke-static {p1}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v0

    invoke-static {v0}, Lcom/datpc207/vdmaper/HotPlugHelper;->isPhysicalPeripheral(Landroid/view/InputDevice;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/view/InputDevice;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    iget-object v1, p0, Lcom/datpc207/vdmaper/HotPlugHelper;->mDevices:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lcom/datpc207/vdmaper/HotPlugHelper;->mContext:Landroid/content/Context;

    const v1, 0x7f100099

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    invoke-direct {p0}, Lcom/datpc207/vdmaper/HotPlugHelper;->triggerHotplugRestart()V

    :cond_1
    return-void
.end method

.method public onInputDeviceChanged(I)V
    .locals 2

    invoke-static {p1}, Landroid/view/InputDevice;->getDevice(I)Landroid/view/InputDevice;

    move-result-object v0

    invoke-static {v0}, Lcom/datpc207/vdmaper/HotPlugHelper;->isPhysicalPeripheral(Landroid/view/InputDevice;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/view/InputDevice;->getName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    iget-object v1, p0, Lcom/datpc207/vdmaper/HotPlugHelper;->mDevices:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lcom/datpc207/vdmaper/HotPlugHelper;->triggerHotplugRestart()V

    :cond_1
    return-void
.end method

.method public onInputDeviceRemoved(I)V
    .locals 2

    iget-object v0, p0, Lcom/datpc207/vdmaper/HotPlugHelper;->mDevices:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/datpc207/vdmaper/HotPlugHelper;->mContext:Landroid/content/Context;

    const v1, 0x7f10009a

    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    invoke-direct {p0}, Lcom/datpc207/vdmaper/HotPlugHelper;->triggerHotplugRestart()V

    :cond_0
    return-void
.end method

.method public run()V
    .locals 2

    :try_start_0
    sget-object v0, Llz;->k:Lcom/datpc207/vdmaper/IVDMapperService;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/datpc207/vdmaper/IVDMapperService;->isActive()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "__dha_hotplug_restart__"

    invoke-interface {v0, v1}, Lcom/datpc207/vdmaper/IVDMapperService;->executeCommand(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method
