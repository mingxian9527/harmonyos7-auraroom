// 流光书房 AuraRoom：HarmonyOS 7 沉浸光感视觉实验
// 只用 ArkUI 的渐变、模糊、阴影和一段本地节律动画，不申请任何权限，也不访问网络。
interface LightMode {
  name: string;
  en: string;
  glow: string;
  mid: string;
  accent: string;
  note: string;
  kelvin: number;
}

const MODES: LightMode[] = [
  {
    name: '晨雾',
    en: 'MIST',
    glow: '#5FC8FF',
    mid: '#B9ECFF',
    accent: '#8EDBFF',
    note: '偏冷的清晨光，屏幕像刚拉开一条窗帘缝，主光晕保持大面积低透明度，让画面有空气感。',
    kelvin: 5600
  },
  {
    name: '暮金',
    en: 'DUSK',
    glow: '#FF9A4D',
    mid: '#FFD29A',
    accent: '#FFB86B',
    note: '橙色主光配暖白灯芯，桌面反射拉长一点，像傍晚房间里只留一盏台灯。',
    kelvin: 3200
  },
  {
    name: '霓虹',
    en: 'NEON',
    glow: '#FF4FA3',
    mid: '#FF9AD2',
    accent: '#C88CFF',
    note: '高饱和粉紫叠色，光晕边缘带一点蓝紫偏色，适合夜间首页或活动弹层的氛围底。',
    kelvin: 4300
  },
  {
    name: '深海',
    en: 'DEEP',
    glow: '#3D7BFF',
    mid: '#9FC0FF',
    accent: '#62E0D2',
    note: '深蓝色主光加青色边光，透明度压低，适合长时间停留的专注场景。',
    kelvin: 4800
  }
];

const BG_TOP: string = '#080D18';
const BG_MID: string = '#121C32';
const BG_BOTTOM: string = '#070B14';
const INK: string = '#F2F6FF';
const MUTED: string = '#93A4C3';
const CARD: string = '#121B2E';
const CARD_LINE: string = '#263553';

@Entry
@Component
struct Index {
  @State modeIndex: number = 0;
  @State lightLevel: number = 78;
  @State kelvin: number = 5600;
  @State breathOn: boolean = true;
  @State pulse: number = 0;
  @State savedCount: number = 0;
  private pulseTimer: number = -1;

  aboutToAppear(): void {
    this.kelvin = MODES[this.modeIndex].kelvin;
    this.pulseTimer = setInterval(() => {
      if (this.breathOn) {
        this.pulse = (this.pulse + 1) % 72;
      }
    }, 80);
  }

  aboutToDisappear(): void {
    if (this.pulseTimer >= 0) {
      clearInterval(this.pulseTimer);
    }
  }

  private currentMode(): LightMode {
    return MODES[this.modeIndex];
  }

  private pulseFactor(): number {
    if (!this.breathOn) {
      return 1;
    }
    return 1 + Math.sin(this.pulse / 72 * Math.PI * 2) * 0.028;
  }

  private glowOpacity(): number {
    const base: number = 0.34 + (this.lightLevel - 30) / 70 * 0.4;
    const wave: number = this.breathOn ? Math.sin(this.pulse / 72 * Math.PI * 2) * 0.035 : 0;
    return base + wave;
  }

  private warmthLabel(): string {
    if (this.kelvin <= 3500) {
      return '暖白';
    }
    if (this.kelvin <= 5000) {
      return '自然';
    }
    return '冷白';
  }

  @Builder
  HeaderBlock() {
    Row() {
      Column({ space: 4 }) {
        Text('AURA ROOM / 流光书房')
          .fontSize(10)
          .letterSpacing(2)
          .fontColor(this.currentMode().accent)
        Text('让一束光，慢下来')
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor(INK)
      }
      .alignItems(HorizontalAlign.Start)

      Blank()

      Text('沉浸光感 · 01')
        .fontSize(10)
        .fontColor('#DDE9FF')
        .padding({ left: 10, right: 10, top: 6, bottom: 6 })
        .backgroundColor('#1CFFFFFF')
        .border({ width: 1, color: '#2DFFFFFF' })
        .borderRadius(15)
    }
    .width('100%')
    .alignItems(VerticalAlign.Top)
  }

  @Builder
  HeroScene() {
    Stack() {
      // 场景主画面：大光晕、灯芯、桌面反射
      Stack({ alignContent: Alignment.Center }) {
        Column()
          .width('100%')
          .height('100%')
          .linearGradient({
            angle: 155,
            colors: [['#0B1222', 0], ['#16233E', 0.55], ['#080D18', 1]]
          })

        // 背后的纵向墙板线条
        Row({ space: 42 }) {
          ForEach([0, 1, 2, 3, 4], (item: number) => {
            Column()
              .width(1)
              .height(250)
              .backgroundColor('#12FFFFFF')
          })
        }
        .offset({ x: 0, y: -18 })

        // 主光晕
        Circle()
          .width(285)
          .height(285)
          .radialGradient({
            center: [142, 142],
            radius: 142,
            colors: [[this.currentMode().glow, 0], ['#22' + this.currentMode().glow.substring(1), 0.45], ['#00000000', 1]]
          })
          .blur(34)
          .opacity(this.glowOpacity())
          .scale({ x: this.pulseFactor(), y: this.pulseFactor() })
          .offset({ x: -8, y: -24 })

        // 灯罩外圈
        Circle()
          .width(136)
          .height(136)
          .fill('#101B30')
          .opacity(0.92)
          .offset({ x: -8, y: -26 })

        // 灯芯
        Stack({ alignContent: Alignment.TopStart }) {
          Circle()
            .width(88)
            .height(88)
            .fill(this.currentMode().mid)
          Circle()
            .width(22)
            .height(22)
            .fill('#BFFFFFFF')
            .blur(7)
            .position({ x: 17, y: 15 })
        }
        .width(88)
        .height(88)
        .offset({ x: -8, y: -26 })

        // 桌面反射
        Row()
          .width(255)
          .height(16)
          .borderRadius(8)
          .linearGradient({
            angle: 90,
            colors: [[this.currentMode().glow, 0], [this.currentMode().mid, 0.5], [this.currentMode().glow, 0]]
          })
          .opacity(0.58)
          .blur(7)
          .offset({ x: -8, y: 122 })
      }
      .width('100%')
      .height('100%')
      .clip(true)

      Column() {
        Row() {
          Text('SCENE 02 / 夜读角')
            .fontSize(10)
            .letterSpacing(1)
            .fontColor('#C8D8F5')
          Blank()
          Row({ space: 6 }) {
            Circle()
              .width(6)
              .height(6)
              .fill(this.currentMode().accent)
            Text(this.breathOn ? '呼吸中' : '静态光')
              .fontSize(10)
              .fontColor('#C8D8F5')
          }
        }
        .width('100%')
        .padding({ left: 18, right: 18, top: 16 })

        Blank()

        Row() {
          Column({ space: 4 }) {
            Text(this.currentMode().name + ' / ' + this.currentMode().en)
              .fontSize(22)
              .fontWeight(FontWeight.Bold)
              .fontColor(INK)
            Text('亮度 ' + this.lightLevel + '%  ·  ' + this.kelvin + 'K ' + this.warmthLabel())
              .fontSize(11)
              .fontColor('#C9D7F2')
          }
          .alignItems(HorizontalAlign.Start)
          Blank()
          Column({ space: 2 }) {
            Text('光晕半径')
              .fontSize(9)
              .fontColor('#9DB0D0')
            Text(this.lightLevel + ' vp')
              .fontSize(15)
              .fontWeight(FontWeight.Bold)
              .fontColor(this.currentMode().accent)
          }
          .alignItems(HorizontalAlign.End)
        }
        .width('100%')
        .padding({ left: 18, right: 18, top: 14, bottom: 16 })
        .backgroundColor('#66070C17')
      }
      .width('100%')
      .height('100%')
    }
    .width('100%')
    .height(358)
    .borderRadius(28)
    .border({ width: 1, color: '#2BFFFFFF' })
    .clip(true)
  }

  @Builder
  ModeChips() {
    Row({ space: 8 }) {
      ForEach(MODES, (item: LightMode, index: number) => {
        Column({ space: 3 }) {
          Text(item.name)
            .fontSize(13)
            .fontWeight(index === this.modeIndex ? FontWeight.Bold : FontWeight.Regular)
            .fontColor(index === this.modeIndex ? '#07101D' : '#D4E1F8')
          Text(item.en)
            .fontSize(8)
            .letterSpacing(1)
            .fontColor(index === this.modeIndex ? '#33435F' : '#7F93B5')
        }
        .layoutWeight(1)
        .padding({ top: 11, bottom: 10 })
        .backgroundColor(index === this.modeIndex ? item.mid : '#121B2E')
        .border({
          width: 1,
          color: index === this.modeIndex ? item.mid : '#263553'
        })
        .borderRadius(16)
        .onClick(() => {
          this.modeIndex = index;
          this.kelvin = item.kelvin;
        })
      })
    }
    .width('100%')
  }

  @Builder
  ControlBlock() {
    Column({ space: 14 }) {
      Row() {
        Text('调光台')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(INK)
        Blank()
        Text('亮度与色温会同步到光晕')
          .fontSize(10)
          .fontColor(MUTED)
      }
      .width('100%')

      Column({ space: 7 }) {
        Row() {
          Text('亮度')
            .fontSize(12)
            .fontColor('#B9C8E4')
          Blank()
          Text(this.lightLevel + '%')
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor(this.currentMode().accent)
        }
        .width('100%')

        Slider({
          value: this.lightLevel,
          min: 30,
          max: 100,
          step: 1,
          style: SliderStyle.InSet
        })
          .selectedColor(this.currentMode().accent)
          .trackColor('#253554')
          .blockColor('#F4F7FF')
          .width('100%')
          .onChange((value: number) => {
            this.lightLevel = Math.round(value);
          })
      }
      .width('100%')

      Column({ space: 7 }) {
        Row() {
          Text('色温')
            .fontSize(12)
            .fontColor('#B9C8E4')
          Blank()
          Text(this.kelvin + 'K · ' + this.warmthLabel())
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor(this.currentMode().accent)
        }
        .width('100%')

        Slider({
          value: this.kelvin,
          min: 2700,
          max: 6500,
          step: 100,
          style: SliderStyle.InSet
        })
          .selectedColor(this.currentMode().accent)
          .trackColor('#253554')
          .blockColor('#F4F7FF')
          .width('100%')
          .onChange((value: number) => {
            this.kelvin = Math.round(value);
          })
      }
      .width('100%')

      Row({ space: 10 }) {
        Row({ space: 8 }) {
          Circle()
            .width(8)
            .height(8)
            .fill(this.breathOn ? '#7CF2C5' : '#64748B')
          Column({ space: 2 }) {
            Text(this.breathOn ? '呼吸已开启' : '呼吸已暂停')
              .fontSize(12)
              .fontWeight(FontWeight.Medium)
              .fontColor(INK)
            Text('约 5.8 秒一次的明暗起伏')
              .fontSize(9)
              .fontColor(MUTED)
          }
          .alignItems(HorizontalAlign.Start)
        }
        .layoutWeight(1)
        .padding({ left: 12, right: 12, top: 10, bottom: 10 })
        .backgroundColor('#0D1525')
        .borderRadius(14)
        .border({ width: 1, color: '#223252' })
        .onClick(() => {
          this.breathOn = !this.breathOn;
        })

        Text('记下这束光')
          .fontSize(12)
          .fontWeight(FontWeight.Bold)
          .fontColor('#07101D')
          .padding({ left: 14, right: 14, top: 15, bottom: 15 })
          .backgroundColor(this.currentMode().mid)
          .borderRadius(14)
          .onClick(() => {
            this.savedCount = this.savedCount + 1;
          })
      }
      .width('100%')

      Text(this.savedCount === 0 ? '还没有收藏的光感读数，点一下“记下这束光”试试。' : '已记下 ' + this.savedCount + ' 次光感读数，最近一次是 ' + this.currentMode().name + ' · ' + this.lightLevel + '% · ' + this.kelvin + 'K。')
        .fontSize(10)
        .fontColor(this.savedCount > 0 ? '#A7E8D2' : MUTED)
        .width('100%')
    }
    .width('100%')
    .padding(16)
    .backgroundColor(CARD)
    .border({ width: 1, color: CARD_LINE })
    .borderRadius(22)
  }

  @Builder
  AnatomyBlock() {
    Column({ space: 12 }) {
      Row() {
        Text('光感解剖')
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(INK)
        Blank()
        Text('3 LAYERS')
          .fontSize(9)
          .letterSpacing(1)
          .fontColor('#7F93B5')
      }
      .width('100%')

      Row({ space: 10 }) {
        Column({ space: 4 }) {
          Text('01')
            .fontSize(10)
            .fontColor(this.currentMode().accent)
          Text('主光晕')
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor(INK)
          Text('radialGradient + blur(34)，随亮度调整透明度')
            .fontSize(10)
            .fontColor(MUTED)
            .lineHeight(15)
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
        .padding(12)
        .backgroundColor('#0E1626')
        .borderRadius(14)
      }
      .width('100%')

      Row({ space: 10 }) {
        Column({ space: 4 }) {
          Text('02')
            .fontSize(10)
            .fontColor(this.currentMode().accent)
          Text('灯芯轮廓')
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor(INK)
          Text('双层圆 + 高光偏移，让中心有“亮起来”的层次')
            .fontSize(10)
            .fontColor(MUTED)
            .lineHeight(15)
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
        .padding(12)
        .backgroundColor('#0E1626')
        .borderRadius(14)
      }
      .width('100%')

      Row({ space: 10 }) {
        Column({ space: 4 }) {
          Text('03')
            .fontSize(10)
            .fontColor(this.currentMode().accent)
          Text('桌面反射')
            .fontSize(13)
            .fontWeight(FontWeight.Bold)
            .fontColor(INK)
          Text('linearGradient + blur(7)，把光从中心向两端拉开')
            .fontSize(10)
            .fontColor(MUTED)
            .lineHeight(15)
        }
        .alignItems(HorizontalAlign.Start)
        .layoutWeight(1)
        .padding(12)
        .backgroundColor('#0E1626')
        .borderRadius(14)
      }
      .width('100%')
    }
    .width('100%')
    .padding(16)
    .backgroundColor(CARD)
    .border({ width: 1, color: CARD_LINE })
    .borderRadius(22)
  }

  @Builder
  RecipeBlock() {
    Column({ space: 12 }) {
      Row() {
        Column({ space: 3 }) {
          Text('当前光感配方')
            .fontSize(16)
            .fontWeight(FontWeight.Bold)
            .fontColor(INK)
          Text('MODE ' + (this.modeIndex + 1) + ' / ' + this.currentMode().en)
            .fontSize(9)
            .letterSpacing(1)
            .fontColor('#7F93B5')
        }
        .alignItems(HorizontalAlign.Start)
        Blank()
        Row({ space: 6 }) {
          ForEach([this.currentMode().glow, this.currentMode().mid, this.currentMode().accent], (color: string) => {
            Column()
              .width(20)
              .height(20)
              .borderRadius(7)
              .backgroundColor(color)
          })
        }
      }
      .width('100%')

      Text(this.currentMode().note)
        .fontSize(12)
        .fontColor('#BCCBE6')
        .lineHeight(19)
        .width('100%')

      Row() {
        Text('亮度 ' + this.lightLevel + '%')
          .fontSize(10)
          .fontColor('#D2E0F8')
        Blank()
        Text('色温 ' + this.kelvin + 'K')
          .fontSize(10)
          .fontColor('#D2E0F8')
        Blank()
        Text(this.breathOn ? '节律 开' : '节律 关')
          .fontSize(10)
          .fontColor('#D2E0F8')
      }
      .width('100%')
      .padding({ left: 12, right: 12, top: 9, bottom: 9 })
      .backgroundColor('#0C1422')
      .borderRadius(12)
    }
    .width('100%')
    .padding(16)
    .backgroundColor(CARD)
    .border({ width: 1, color: CARD_LINE })
    .borderRadius(22)
  }

  @Builder
  NotesBlock() {
    Column({ space: 8 }) {
      Text('为什么不是直接铺一张渐变图')
        .fontSize(13)
        .fontWeight(FontWeight.Bold)
        .fontColor(INK)
      Text('把光拆成主光晕、灯芯、桌面反射三层，每一层都能单独调节：亮度控制光晕的透明度，色温控制整体偏暖还是偏冷，节律只改变最外层的大小和呼吸幅度。这样在同一个场景里切换四种光源时，不会所有元素一起变色，画面仍然保留房间的层次。')
        .fontSize(11)
        .fontColor(MUTED)
        .lineHeight(18)
    }
    .width('100%')
    .alignItems(HorizontalAlign.Start)
    .padding({ left: 2, right: 2, top: 4 })
  }

  build() {
    Stack({ alignContent: Alignment.TopStart }) {
      Scroll() {
        Column({ space: 14 }) {
          this.HeaderBlock()
          this.HeroScene()
          this.ModeChips()
          this.ControlBlock()
          this.AnatomyBlock()
          this.RecipeBlock()
          this.NotesBlock()
          Text('AuraRoom · HarmonyOS 7 · API 20 · 本地光感实验')
            .fontSize(9)
            .letterSpacing(0.5)
            .fontColor('#60749A')
            .width('100%')
            .textAlign(TextAlign.Center)
            .padding({ top: 4, bottom: 18 })
        }
        .width('100%')
        .padding({ left: 16, right: 16, top: 54, bottom: 26 })
      }
      .width('100%')
      .height('100%')
      .scrollBar(BarState.Off)

      // 顶部固定条，盖住状态栏下方的滚动内容
      Row()
        .width('100%')
        .height(38)
        .backgroundColor(BG_TOP)
        .zIndex(10)
    }
    .width('100%')
    .height('100%')
    .linearGradient({
      angle: 180,
      colors: [[BG_TOP, 0], [BG_MID, 0.52], [BG_BOTTOM, 1]]
    })
  }
}