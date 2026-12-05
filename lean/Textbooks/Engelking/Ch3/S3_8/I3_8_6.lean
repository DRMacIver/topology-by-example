import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- A sum of regular spaces is regular: near a point of a summand, a closed neighbourhood inside the
summand is closed in the sum, since each summand is open and closed in the sum. -/
private theorem regularSpace_sigma_of {S : Type u} (X : S → Type u) [∀ s, TopologicalSpace (X s)]
    [∀ s, RegularSpace (X s)] : RegularSpace (Σ s, X s) := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset ?_
  rintro ⟨s, x⟩ W hW
  have hpre : (Sigma.mk s) ⁻¹' W ∈ 𝓝 x :=
    (continuous_sigmaMk (i := s)).continuousAt.preimage_mem_nhds hW
  obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset (X := X s) hpre
  refine ⟨Sigma.mk s '' t, (Topology.IsOpenEmbedding.sigmaMk (i := s)).isOpenMap.image_mem_nhds ht,
    (Topology.IsClosedEmbedding.sigmaMk (i := s)).isClosedMap t htc, ?_⟩
  exact Set.image_subset_iff.2 hts

/-- A sum of T₃ spaces is T₃. -/
private theorem t3Space_sigma {S : Type u} (X : S → Type u) [∀ s, TopologicalSpace (X s)]
    [∀ s, T3Space (X s)] : T3Space (Σ s, X s) := by
  have : ∀ s, RegularSpace (X s) := fun s => inferInstance
  have : ∀ s, T2Space (X s) := fun s => inferInstance
  have := regularSpace_sigma_of X
  infer_instance

/-- Engelking 3.8.6. The sum `⊕_{s∈S} X_s` of a family of nonempty spaces has the Lindelöf
property if and only if every summand has the Lindelöf property and the index set `S` is countable.
The sum carries the sum (Sigma) topology, and each `X_s` is assumed nonempty as in the book. -/
theorem isLindelofSpace_sigma_iff {S : Type u} (X : S → Type u) [∀ s, TopologicalSpace (X s)]
    (hne : ∀ s, Nonempty (X s)) :
    IsLindelofSpace (Σ s, X s) ↔ (∀ s, IsLindelofSpace (X s)) ∧ Countable S := by
  constructor
  · intro h
    rw [isLindelofSpace_iff_mathlib] at h
    obtain ⟨hT3, hL⟩ := h
    -- Each summand is a closed embedded copy of `X s` in the sum, so it inherits both properties.
    refine ⟨fun s => ?_, ?_⟩
    · rw [isLindelofSpace_iff_mathlib]
      exact ⟨(Topology.IsClosedEmbedding.sigmaMk (i := s)).isEmbedding.t3Space,
        (Topology.IsClosedEmbedding.sigmaMk (i := s)).LindelofSpace⟩
    -- Countability: the summands are open and cover the sum, so a countable subcover of the
    -- whole sum must meet each summand, and therefore contains each index.
    · have hcov : (univ : Set (Σ s, X s)) ⊆ ⋃ s, range (@Sigma.mk S X s) := by
        intro p _
        obtain ⟨s, x⟩ := p
        exact mem_iUnion.2 ⟨s, x, rfl⟩
      obtain ⟨r, hr, hsub⟩ :=
        (LindelofSpace.isLindelof_univ (X := Σ s, X s)).elim_countable_subcover
          (fun s => range (@Sigma.mk S X s)) (fun s => isOpen_range_sigmaMk) hcov
      have hS : (univ : Set S) ⊆ r := fun s _ => by
        obtain ⟨t, ht, hm⟩ := mem_iUnion₂.1 (hsub (mem_univ (⟨s, (hne s).some⟩ : Σ s, X s)))
        obtain ⟨y, hy⟩ := Set.mem_range.1 hm
        have hts : t = s := (Sigma.mk.inj_iff.1 hy).1
        rw [← hts]
        exact ht
      exact Set.countable_univ_iff.1 (hr.mono hS)
  · rintro ⟨hL, hC⟩
    rw [isLindelofSpace_iff_mathlib]
    have hT3 : ∀ s, T3Space (X s) := fun s => ((isLindelofSpace_iff_mathlib).1 (hL s)).1
    have hLi : ∀ s, LindelofSpace (X s) := fun s => ((isLindelofSpace_iff_mathlib).1 (hL s)).2
    have := t3Space_sigma X
    exact ⟨inferInstance, inferInstance⟩

end Engelking
