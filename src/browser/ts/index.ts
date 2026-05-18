import { ScrollbarHandler } from "./ScrollBarHandler.ts";
import { AntiPollution } from "./AntiPollution.ts";
(()=>{
    ScrollbarHandler.registerCenteredElement(document.getElementById('root') as HTMLElement);

const ck = new AntiPollution();
ck.assert(4 === 2+2);
// console.log(ck);
})();
