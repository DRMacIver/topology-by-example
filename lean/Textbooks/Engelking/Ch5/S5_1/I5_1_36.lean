import Engelking.Glossary.Ch5
import Engelking.Ch3.S3_7.I3_7_1
import Engelking.Ch5.S5_1.I5_1_35
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.36. The product of a paracompact space with a compact space is paracompact. -/
theorem isParacompact_prod_of_isParacompact_of_isCompactSpace
    {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsParacompact X) (hY : IsCompactSpace Y) :
    IsParacompact (X × Y) := by
  have hX2 : T2Space X := hX.1
  have hY2 : T2Space Y := hY.1
  have hYc : CompactSpace Y := hY.2
  have : T2Space (X × Y) := inferInstance
  refine isParacompact_iff.2 ⟨inferInstance, ?_⟩
  by_cases hne : Nonempty Y
  · -- The projection `X × Y → X` along the compact factor is perfect (as in 3.7.1),
    -- and paracompactness is an inverse invariant of perfect mappings (5.1.35).
    have := hne
    have hclosed : IsClosedMapping (Prod.fst : X × Y → X) :=
      isClosedMapping_iff.2 ⟨continuous_fst, isClosedMap_fst_of_compactSpace⟩
    have hfib : ∀ x : X, IsCompact ((Prod.fst : X × Y → X) ⁻¹' {x}) := by
      intro x
      have h : ((Prod.fst : X × Y → X) ⁻¹' {x} : Set (X × Y)) = {x} ×ˢ univ := by
        ext p
        simp
      rw [h]
      exact isCompact_singleton.prod isCompact_univ
    have hperf : IsPerfectMapping (Prod.fst : X × Y → X) :=
      ⟨inferInstance, hclosed, hfib⟩
    have key := isInverseInvariantOf_isParacompact_perfectMappingClass (X × Y) X Prod.fst
      hperf continuous_fst Prod.fst_surjective hX
    exact (isParacompact_iff.1 key).2
  · -- If `Y` is empty, so is `X × Y`, which is trivially compact and hence paracompact.
    have hE : IsEmpty Y := not_nonempty_iff.1 hne
    have hEP : IsEmpty (X × Y) := inferInstance
    have : CompactSpace (X × Y) := ⟨Set.univ_eq_empty_iff.2 hEP ▸ isCompact_empty⟩
    infer_instance

end Engelking
