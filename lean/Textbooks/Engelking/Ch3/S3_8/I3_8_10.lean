import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_8.I3_8_9
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.10. The product of a Lindelöf space and a compact space is a Lindelöf space.
The product carries the ordinary product topology. -/
theorem isLindelofSpace_prod_of_isLindelofSpace_of_isCompactSpace {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsLindelofSpace X) (hY : IsCompactSpace Y) :
    IsLindelofSpace (X × Y) := by
  -- The book's route: project onto the Lindelöf factor `X` along the compact factor `Y`, then use
  -- the closed-mapping lemma 3.8.8 with `Z = X`.
  obtain ⟨hXT3, hXL⟩ := isLindelofSpace_iff_mathlib.mp hX
  have hYcs : CompactSpace Y := hY.2
  have : T2Space Y := hY.1
  -- `Y` is compact and Hausdorff, hence regular, so `X × Y` is regular.
  have : T3Space X := hXT3
  have hPT3 : T3Space (X × Y) := inferInstance
  have hPreg : IsRegularSpace (X × Y) := isRegularSpace_iff_t3Space.mpr hPT3
  -- The projection onto `X` is closed, since `Y` is compact.
  have hcl : IsClosedMapping (Prod.fst : X × Y → X) :=
    ⟨continuous_fst, isClosedMap_fst_of_compactSpace⟩
  -- Every fibre `{x} × Y` is compact, hence Lindelöf.
  have hfibres : ∀ x : X, IsLindelofSpace ↥((Prod.fst : X × Y → X) ⁻¹' {x}) := by
    intro x
    have hset : (Prod.fst : X × Y → X) ⁻¹' {x} = {x} ×ˢ (univ : Set Y) := by
      ext p
      simp
    have hc : IsCompact ((Prod.fst : X × Y → X) ⁻¹' {x}) := by
      rw [hset]
      exact isCompact_singleton.prod isCompact_univ
    have hcS : CompactSpace ↥((Prod.fst : X × Y → X) ⁻¹' {x}) := isCompact_iff_compactSpace.mp hc
    exact isLindelofSpace_iff_mathlib.mpr ⟨inferInstance, inferInstance⟩
  -- The whole space `X` is Lindelöf as a subspace of itself.
  have hZ : IsLindelofSpace ↥(univ : Set X) :=
    isLindelofSpace_iff_mathlib.mpr ⟨inferInstance, isLindelof_iff_lindelofSpace.mp (isLindelof_univ_iff.mpr hXL)⟩
  -- Apply 3.8.8 with `Z = univ`.
  have hmain := isLindelofSpace_preimage_of_isClosedMapping Prod.fst hcl hPreg hfibres univ hZ
  rw [Set.preimage_univ] at hmain
  have h1 : IsLindelof (univ : Set (X × Y)) := isLindelof_iff_lindelofSpace.mpr (isLindelofSpace_iff_mathlib.mp hmain).2
  exact isLindelofSpace_iff_mathlib.mpr ⟨hPT3, isLindelof_univ_iff.mp h1⟩

end Engelking
