import Engelking.Glossary.Ch8
import Engelking.Ch1.S1_4.I1_4_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.proximally-continuous-continuous. A proximally continuous map between proximity spaces is
continuous when each space carries the topology induced by its proximity. -/
theorem isProximallyContinuous_continuous_induced {X Y : Type u}
    {δ : Set X → Set X → Prop} {δ' : Set Y → Set Y → Prop} {f : X → Y}
    (hδ : IsProximity δ) (hδ' : IsProximity δ') (hf : IsProximallyContinuous δ δ' f) :
    @Continuous X Y (proxTopology hδ) (proxTopology hδ') f :=
  IsProximallyContinuous.continuous hδ hδ' hf

end Engelking
