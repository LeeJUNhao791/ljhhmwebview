import { webview } from '@kit.ArkWeb';
import { router } from '@kit.ArkUI';

interface BannerInfo{
  imageUrl: string
  linkUrl: string
}

@Extend(Button)
function ButtonSty(callback:()=>void){
  .width(40)
  .height(40)
  .backgroundColor('#FFFFFF')
  .onClick(callback)
}

@Entry
@Component
struct MainPage {
  @State message: string = 'Hello World';

  @State isPressed: boolean = false // 按压状态控制

  @State private hoverState: boolean = false

  private backIcon = $r('app.media.return')

  private webviewController : webview.WebviewController = new webview.WebviewController();

  data:BannerInfo[] = [{
    "imageUrl":"app.media.course_cover_3",
    "linkUrl":"baidu.com"
  },
    {
      "imageUrl":"app.media.course_cover_1",
      "linkUrl":"https://developer.huawei.com/consumer/cn/training/course/live/C301743583014691001"
    },
    {
      "imageUrl":"app.media.course_cover_2",
      "linkUrl":"https://developer.huawei.com/consumer/cn/training/course/live/C301743583014691001"
    }]

  build() {
    Scroll(){
      Column(){
        Row({space:8}){
          //返回按钮
          /*Image(this.backIcon)
            .width(28)
            .height(28)
            .margin({ right: 6 })
            .objectFit(ImageFit.Contain)
            .renderMode(ImageRenderMode.Template)
            .foregroundColor(this.isPressed ?
              Color.Blue :
              (this.hoverState ? Color.Red : Color.Black)
            )
            .onClick(()=>{
              router.back()
            })*/
          Button("返回")
            .fontSize(24)
            .fontColor(Color.Orange)
            .backgroundColor('#000000')
            .border({ width: 0 })
            .onClick(() => {
              //返回上一页
              router.back()
            })

          Button({type:ButtonType.Circle}){
            Image($r("app.media.backward"))
              .width(24)
              .height(24)
          }
          .ButtonSty(()=>{
            this.webviewController.backward()
          })
          Button({type:ButtonType.Circle}){
            Image($r("app.media.refresh"))
              .width(24)
              .height(24)
          }
          .ButtonSty(()=>{
            this.webviewController.refresh()
          })

          Button({type:ButtonType.Circle}){
            Image($r("app.media.foreword"))
              .width(24)
              .height(24)
          }
          .ButtonSty(()=>{
            this.webviewController.forward()
          })

          /*Button({type:ButtonType.Circle}){
            Text("返回上一页")
          }
          .width(80)
          .height(80)
          .backgroundColor('#FFFFFF')
          .onClick(()=>{
            router.back()
          })*/

        }
        .alignItems(VerticalAlign.Center)
        .justifyContent(FlexAlign.Center)
        .height(56)
        .width("100%")
        .backgroundColor('#F1F3F5')
        .padding({left:16})

        Swiper(){
          ForEach(this.data,(item:BannerInfo,index)=>{
            Image($r(item.imageUrl))
              .width("100%")
              .height(200)
          })
        }
        .autoPlay(true)
        Web({src:$rawfile("index.html"),controller:this.webviewController})
        //开启DomStorage 存储
        //当需要加载的网页使用的Dom Storage(sessionStorage与localStorage)时
        //需要配置属性接口domStorageAccess(true)
          .domStorageAccess(true)
      }
      .justifyContent(FlexAlign.Start)
      .height('100%')
    }
  }
}