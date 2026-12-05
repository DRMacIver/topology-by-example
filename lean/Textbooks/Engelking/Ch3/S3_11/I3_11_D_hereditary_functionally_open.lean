import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_11.I3_11_8
import Engelking.Ch3.S3_11.I3_11_12

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.hereditary-functionally-open. Realcompactness passes to every functionally open
subspace: if `X` is realcompact and `M ⊆ X` is functionally open, then the subspace `M` is realcompact. -/
theorem isRealcompactSpace_of_isFunctionallyOpen {X : Type u} [TopologicalSpace X]
    (hX : IsRealcompactSpace X) {M : Set X} (hM : IsFunctionallyOpen M) :
    IsRealcompactSpace M := by
  -- a functionally open set is the non-vanishing set of a continuous real function `g`
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hM
  -- the real line placed in the universe of `X`
  let f : X → ULift.{u} ℝ := fun x => ULift.up (g x)
  have hf : Continuous f := continuous_uliftUp.comp hg
  -- the subspace of nonzero reals is Lindelöf (second countable), hence realcompact by 3.11.12
  let B : Set (ULift.{u} ℝ) := {y | y.down ≠ 0}
  have hB : IsRealcompactSpace B :=
    isRealcompactSpace_of_isLindelofSpace
      (isLindelofSpace_iff_mathlib.2 ⟨inferInstance, inferInstance⟩)
  -- the preimage of `B` under `f` is exactly the set `g⁻¹(ℝ \ {0})`
  have hpre : f ⁻¹' B = g ⁻¹' {0}ᶜ := by
    ext x
    simp [f, B]
  rw [← hpre]
  exact isRealcompactSpace_preimage_of_continuous hX hf hB

end Engelking
