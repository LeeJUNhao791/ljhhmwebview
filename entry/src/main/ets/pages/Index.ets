import { router } from "@kit.ArkUI";

@Entry
@Component
export struct Index {
  @State message: string = 'Hello World';
  @State timer : number = 30
  timeId : number = -1
  @State isActive : boolean = true

  aboutToAppear(): void {
    // setTimeout  定时器只运行一次
    // setInterval 定时器会一直运行
    // this.timeId = setInterval(() => {
    //   this.timer--
    //   if (this.timer <= 0) {
    //     router.pushUrl({
    //       url:"pages/MainPage"
    //     })
    //     clearInterval(this.timeId)
    //   }
    // },1000)
  }

  onPageShow(): void {
    // if (!this.timeId && this.isActive) {
    //   this.startTimer()
    // }
    this.resetTimer()
    this.startTimer()
  }

  onPageHide(): void {
    this.clearTimer()
  }

  // aboutToDisappear(): void {
  //   if (this.timeId != 0) {
  //     clearInterval(this.timeId)
  //     this.timeId = 0
  //   }
  //   if (this.isActive && this.timeId === 0) {
  //     this.startTimer()
  //   }
  // }

  onBackPress() {
    // this.isActive = true
    this.clearTimer()
    return false//允许正常返回
  }

  private resetTimer(){
    this.timer = 30
    this.clearTimer()
  }

  private clearTimer(){
    if (this.timeId) {
      clearInterval(this.timeId)
      this.timeId = 0
    }
  }

  private startTimer() {
    // this.timeId = setInterval(() => {
    //   if (this.timer > 0) {
    //     this.timer -= 1
    //   } else {
    //     clearInterval(this.timeId)
    //     this.timeId = 0
    //   }
    // }, 1000)
    this.timeId = setInterval(() => {
      this.timer--
      if (this.timer <= 0) {
        router.pushUrl({
          url:"pages/MainPage"
        })
        clearInterval(this.timeId)
      }
    },1000)
  }

  build() {
    Stack({alignContent:Alignment.TopEnd}){
      Image($r("app.media.knowledge_map_banner"))
        .width("100%")
        .objectFit(ImageFit.Fill)
        .height("100%")


      Text(this.timer + "跳过")
        .backgroundColor(Color.Orange)
        .fontColor(Color.White)
        .textAlign(TextAlign.Center)
        .width(200)
        .padding(10)
        .borderRadius(20)
        .onClick(() => {
          clearInterval(this.timeId)
          router.pushUrl({
            url: "pages/MainPage"
          })
        })
        .margin({ top: 20 })
    }
    .height('100%')
    .width('100%')
  }
}