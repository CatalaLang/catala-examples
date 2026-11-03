/* This is a template file following the expected interface and declarations to
 * implement the corresponding Catala module.
 *
 * You should replace all `Error.Impossible` place-holders with your
 * implementation and rename it to remove the ".template" suffix. */

import catala.runtime.*;
import catala.runtime.exception.*;
import catala.stdlib.*;

import org.yaml.snakeyaml.*;
import com.indvd00m.ascii.render.*;
import com.indvd00m.ascii.render.api.*;
import com.indvd00m.ascii.render.elements.PseudoText;

public class Testext {
    
    public static class Globals {
        
        public static final CatalaArray<CatalaPosition> loc =
            new CatalaArray<CatalaPosition>
             (new CatalaPosition("testext/testext.catala_en", 4, 13, 4, 16));
        
        public static final CatalaFunction<CatalaInteger,CatalaInteger> fun =
            x -> {
            IRender render = new Render();
            IContextBuilder builder = render.newBuilder();
            builder.width(120).height(20);
            builder.element(new PseudoText("Catala"));
            ICanvas canvas = render.render(builder.build());
            String s = canvas.getText();
            System.out.println(s);
            return x;
        };
    }
    
}
