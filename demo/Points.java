import com.model.*;
import com.util.TypeUtil;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;

public class Points {
    static int recorded;
    public static void main(String[] args) throws Exception {
        User user = new User();
        user.setUserDouble(10.0);
        Sjshaochu bin = new Sjshaochu();
        bin.setSjshaochuZong1(6);
        int[] types = {1,2,1,1,1,1};
        double[] scores = {2,2,2.5,2.5,1,1};
        double[] balances = {12,12,14.5,17,18,19};
        int[] counts = {5,5,4,3,2,1}, totals = {2,2,4,6,7,8};
        for(int i=0;i<6;i++){
            Sjlaiyuan source=new Sjlaiyuan();
            source.setSjlaiyuanType1(1);
            Sjpinglun event=new Sjpinglun();
            event.setSjleixingId(types[i]);
            Sjleixing category=new Sjleixing();
            category.setSjleixingDouble(scores[i]);
            double before=user.getUserDouble();
            int spaces=bin.getSjshaochuZong1();
            boolean accepted=source.getSjlaiyuanType1().intValue()==event.getSjleixingId().intValue();
            // 在内存中重放 SjpinglunAction 的新增分支，不调用持久化服务。
            if(accepted){
                event.setSjpinglunType(TypeUtil.toInt(category.getSjleixingDouble()));
                recorded+=event.getSjpinglunType();
                user.setUserDouble(user.getUserDouble()+category.getSjleixingDouble());
                bin.setSjshaochuZong1(bin.getSjshaochuZong1()-1);
            }
            if(user.getUserDouble()!=balances[i] || counts[i]!=bin.getSjshaochuZong1() || recorded!=totals[i])throw new AssertionError(i);
            String html="<meta charset=utf-8><style>body{background:#eff5fa;color:#14344e;margin:55px;font:27px 'Microsoft YaHei'}h1{font-size:54px}header,em{color:#136671;font-style:normal}section{padding:25px 44px;background:white;border-radius:24px;margin-top:40px}p{padding:12px 0;border-bottom:1px solid #deeaf4}b{float:right}</style>"
                +"<header>垃圾分类　 /　 模拟投放记录　　　　　第 "+(i+1)+" 次</header>"
                +"<h1>"+(accepted?"类型匹配，计入积分":"类型不符，本次不计分")+"</h1>"
                +"物品类型 1　　　 桶类型 "+types[i]+"　　　 设定分值 "+scores[i]
                +"<section><p>账户积分<b>"+before+" → "+user.getUserDouble()+"</b></p>"
                +"<p>本次记录分值<b>"+(accepted?event.getSjpinglunType():"未写入")+"</b></p>"
                +"<p>剩余计数<b>"+spaces+" → "+bin.getSjshaochuZong1()+"</b></p>"
                +"<p>累计账户增量<b>"+(user.getUserDouble()-10)+"</b></p>"
                +"<p>记录分值合计<b>"+recorded+"</b></p>"
                +"<em>两者相差　"+(user.getUserDouble()-10-recorded)+" 分</em></section>";
            Files.write(Paths.get("result"+(i+1)+".html"),html.getBytes(StandardCharsets.UTF_8));
            System.out.println((i+1)+" "+user.getUserDouble()+" "+recorded+" "+bin.getSjshaochuZong1());
        }
    }
}
