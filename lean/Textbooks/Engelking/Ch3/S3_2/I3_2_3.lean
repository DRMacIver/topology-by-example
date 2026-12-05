import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_2.I2_2_7
import Engelking.Ch3.S3_1.I3_1_4
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.2.3. A topological sum of a family of nonempty spaces is compact if and only if
every summand is compact and the index set is finite. -/
theorem isCompactSpace_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (_hne : ∀ s, Nonempty (X s)) :
    IsCompactSpace (Σ s, X s) ↔ (∀ s, IsCompactSpace (X s)) ∧ Finite S := by
  constructor
  · intro h
    obtain ⟨hT2, hcpt⟩ := isCompactSpace_iff.1 h
    -- each summand is a closed subspace of the sum, hence compact and Hausdorff
    have hfib : ∀ s, IsCompactSpace (X s) := by
      intro s
      refine isCompactSpace_iff.2 ⟨?_, ?_⟩
      · exact (Topology.IsClosedEmbedding.sigmaMk (i := s)).isEmbedding.t2Space
      · exact (Topology.IsClosedEmbedding.sigmaMk (i := s)).compactSpace
    refine ⟨hfib, ?_⟩
    -- the open sets `range (Sigma.mk s)` cover the sum; a finite subcover meets every summand
    obtain ⟨T, hT⟩ := (isCompact_univ_iff.2 hcpt).elim_finite_subcover
      (fun s : S => Set.range (Sigma.mk s : X s → Σ s, X s))
      (fun s => isOpen_range_sigmaMk)
      (fun p _ => Set.mem_iUnion.2 ⟨p.1, ⟨p.2, rfl⟩⟩)
    have hsub : (Set.univ : Set S) ⊆ (T : Set S) := by
      intro s _
      by_contra hs
      obtain ⟨x⟩ := _hne s
      have hmem : (⟨s, x⟩ : Σ s, X s) ∈ ⋃ i ∈ T, Set.range (Sigma.mk i : X i → Σ s, X s) := by
        exact hT (Set.mem_univ _)
      obtain ⟨i, hi, j, hj⟩ := Set.mem_iUnion₂.1 hmem
      have his : i = s := congrArg Sigma.fst hj
      subst his
      exact hs hi
    rw [← Set.finite_univ_iff]
    exact (T.finite_toSet).subset hsub
  · rintro ⟨hfib, hfin⟩
    have : Finite S := hfin
    have : ∀ s, CompactSpace (X s) := fun s => (isCompactSpace_iff.1 (hfib s)).2
    have : ∀ s, T2Space (X s) := fun s => (isCompactSpace_iff.1 (hfib s)).1
    exact isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩

end Engelking
