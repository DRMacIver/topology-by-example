import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_D_distance_properties
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.D.diameter-ball. The diameter of a ball `B(x, V)` of an entourage `V` of the
diagonal is less than `2V = V + V`: any two points of the ball are `V + V`-close. -/
theorem diamLT_ballOf_two_mul {X : Type u} (x : X) (V : Set (X × X)) (hV : IsDiagEntourage V) :
    DiamLT (ballOf x V) (SetRel.comp V V) := by
  -- Take `a, b` in the ball. Then `|a - x| < V` by symmetry, and `|x - b| < V`, so the
  -- composition step (3) with midpoint `x` gives `|a - b| < V + V`.
  rintro ⟨a, b⟩ ⟨ha, hb⟩
  have hV' : V ∈ diagEntourages X := hV
  have h1 : DistLT V a x := (distLT_comm_iff_of_mem_diagEntourages V hV' x a).1 ha
  exact distLT_comp_of_distLT V V hV' hV' a x b h1 hb

end Engelking
