import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_10
import Engelking.Ch3.S3_7.I3_7_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.7. The image of a Lindelöf space under a continuous surjection onto a regular space
is a Lindelöf space. The target is assumed regular in Engelking's sense (so `T₁` included), as the
statement requires. -/
theorem isLindelofSpace_of_continuous_surjection_onto_regular {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f)
    (hX : IsLindelofSpace X) (hY : IsRegularSpace Y) :
    IsLindelofSpace Y := by
  -- Unpack the Lindelöf hypothesis on `X` into Mathlib's `T3Space` and `LindelofSpace`.
  have hX' : T3Space X ∧ LindelofSpace X := isLindelofSpace_iff_mathlib.mp hX
  -- The target is regular by hypothesis, hence `T3Space` in Mathlib's sense.
  have hYreg : T3Space Y := isRegularSpace_iff_t3Space.mp hY
  -- Continuous images of Lindelöf sets are Lindelöf; the image of `univ` is the range of `f`, i.e. `univ`.
  have hYL : LindelofSpace Y := by
    have hXu : IsLindelof (univ : Set X) := isLindelof_univ_iff.mpr hX'.2
    have himg := hXu.image hf
    rw [Set.image_univ, hsurj.range_eq] at himg
    exact isLindelof_univ_iff.mp himg
  -- Repackage as an Engelking Lindelöf space.
  exact isLindelofSpace_iff_mathlib.mpr ⟨hYreg, hYL⟩

end Engelking
