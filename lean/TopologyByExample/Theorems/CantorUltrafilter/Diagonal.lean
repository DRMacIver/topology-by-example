/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.SeparationMore

/-!
# Gδ sets and diagonals under countable closed covers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CantorUltrafilter

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A condition tested on the domain of a closed map can be imposed
on its range while leaving the complement unrestricted. -/
theorem extend_condition {f : Y → X} (hf : IsClosedMap f) {S : Set X}
    (hs : IsGδ (f ⁻¹' S)) : IsGδ ((range f)ᶜ ∪ S) := by
  obtain ⟨U, hu, he⟩ := hs.eq_iInter_nat
  have h : (range f)ᶜ ∪ S = ⋂ n, (f '' (U n)ᶜ)ᶜ := by
    apply Subset.antisymm
    · intro x hx
      refine mem_iInter.mpr fun n ↦ ?_
      rintro ⟨y, hy, rfl⟩
      have hm : y ∈ f ⁻¹' S := hx.resolve_left (fun ht ↦ ht (mem_range_self y))
      exact hy (mem_iInter.mp (he ▸ hm) n)
    intro x hx
    refine or_iff_not_imp_left.mpr fun h ↦ ?_
    obtain ⟨y, rfl⟩ := not_not.mp h
    change y ∈ f ⁻¹' S
    rw [he]
    exact mem_iInter.mpr fun n ↦ by_contra fun hn ↦ mem_iInter.mp hx n ⟨y, hn, rfl⟩
  rw [h]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hf _ (hu n).isClosed_compl).isOpen_compl

universe v w

variable {ι : Type v} [Countable ι] {A : ι → Type w} [∀ i, TopologicalSpace (A i)]
    {f : ∀ i, A i → X}

/-- A set is Gδ if it passes the test on a countable family of
closed maps whose images cover the space. -/
theorem gdelta_cover (hf : ∀ i, IsClosedMap (f i)) (hc : ∀ x, ∃ i, x ∈ range (f i))
    {S : Set X} (hs : ∀ i, IsGδ (f i ⁻¹' S)) : IsGδ S := by
  have he : S = ⋂ i, (range (f i))ᶜ ∪ S := by
    apply Subset.antisymm (subset_iInter fun _ ↦ subset_union_right)
    intro x hx
    obtain ⟨i, hi⟩ := hc x
    exact (mem_iInter.mp hx i).resolve_left (not_not.mpr hi)
  rw [he]
  exact IsGδ.iInter fun i ↦ extend_condition (hf i) (hs i)

theorem gdelta_space (hf : ∀ i, IsClosedEmbedding (f i)) (hc : ∀ x, ∃ i, x ∈ range (f i))
    (hg : ∀ i, GDeltaSpace (A i)) : GDeltaSpace X := by
  constructor
  intro S hs
  exact gdelta_cover (fun i ↦ (hf i).isClosedMap) hc fun i ↦
    (hg i).out (hs.preimage (hf i).continuous)

/-- The diagonal test needs only the covering pieces, rather than
every closed set, to be Gδ. -/
theorem diagonal_cover (hf : ∀ i, IsClosedEmbedding (f i))
    (hc : ∀ x, ∃ i, x ∈ range (f i)) (hg : ∀ i, IsGδ (range (f i)))
    (hd : ∀ i, IsGδ (diagonal (A i))) : IsGδ (diagonal X) := by
  let P (i : ι) := Prod.map (f i) (f i)
  let U (i : ι) := (range (P i))ᶜ ∪ diagonal X
  let V (i : ι) : Set (X × X) := Prod.fst ⁻¹' (range (f i))ᶜ ∪
    Prod.snd ⁻¹' range (f i)
  have hu (i) : IsGδ (U i) := by
    refine extend_condition ((hf i).prodMap (hf i)).isClosedMap ?_
    have eq : P i ⁻¹' diagonal X = diagonal (A i) := Set.ext fun _ ↦ (hf i).injective.eq_iff
    exact eq.symm ▸ hd i
  have hv (i) : IsGδ (V i) :=
    (((hf i).isClosed_range.isOpen_compl.preimage continuous_fst).isGδ).union
      ((hg i).preimage continuous_snd)
  have he : diagonal X = ⋂ i, U i ∩ V i := by
    apply Subset.antisymm
    · rintro ⟨x, y⟩ (rfl : x = y)
      refine mem_iInter.mpr fun i ↦ ⟨.inr rfl, ?_⟩
      exact or_iff_not_imp_left.mpr not_not.mp
    rintro ⟨x, y⟩ h
    obtain ⟨i, a, rfl⟩ := hc x
    obtain ⟨h₁, h₂⟩ := mem_iInter.mp h i
    obtain ⟨b, rfl⟩ : y ∈ range (f i) :=
      h₂.resolve_left (not_not.mpr (mem_range_self a))
    exact h₁.resolve_left (not_not.mpr (mem_range_self (f := P i) (a, b)))
  rw [he]
  exact IsGδ.iInter fun i ↦ (hu i).inter (hv i)

end TopologyByExample.CantorUltrafilter
