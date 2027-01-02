/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib.Analysis.Complex.Tietze
import Engelking.Glossary.Ch6
import Engelking.Ch2.Part1
import Engelking.Ch3.Part1
import Engelking.Ch4.Part1

/-!
# `Engelking.Ch6.Part1` (part 1 of 2)

This module consolidates 64 items of the library, each in its own section, in dependency order:

* `Engelking.Ch6.S6_1.I6_1_1`
* `Engelking.Ch6.S6_1.I6_1_10`
* `Engelking.Ch6.S6_1.I6_1_7`
* `Engelking.Ch6.S6_1.I6_1_8`
* `Engelking.Ch6.S6_1.I6_1_9`
* `Engelking.Ch6.S6_1.I6_1_11`
* `Engelking.Ch6.S6_1.I6_1_12`
* `Engelking.Ch6.S6_1.I6_1_13`
* `Engelking.Ch6.S6_1.I6_1_3`
* `Engelking.Ch6.S6_1.I6_1_15`
* `Engelking.Ch6.S6_1.I6_1_16`
* `Engelking.Ch6.S6_1.I6_1_18`
* `Engelking.Ch6.S6_1.I6_1_19`
* `Engelking.Ch6.S6_1.I6_1_2`
* `Engelking.Ch6.S6_1.I6_1_20`
* `Engelking.Ch6.S6_1.I6_1_21`
* `Engelking.Ch6.S6_1.I6_1_22`
* `Engelking.Ch6.S6_1.I6_1_23`
* `Engelking.Ch6.S6_1.I6_1_24`
* `Engelking.Ch6.S6_1.I6_1_25`
* `Engelking.Ch6.S6_1.I6_1_26`
* `Engelking.Ch6.S6_1.I6_1_27`
* `Engelking.Ch6.S6_1.I6_1_28`
* `Engelking.Ch6.S6_1.I6_1_29`
* `Engelking.Ch6.S6_1.I6_1_4`
* `Engelking.Ch6.S6_1.I6_1_5`
* `Engelking.Ch6.S6_1.I6_1_D_component_closed`
* `Engelking.Ch6.S6_1.I6_1_D_components_of_space`
* `Engelking.Ch6.S6_1.I6_1_D_monotone_real_line`
* `Engelking.Ch6.S6_1.I6_1_D_nontrivial_sum`
* `Engelking.Ch6.S6_1.I6_1_D_open_version`
* `Engelking.Ch6.S6_1.I6_1_D_quasi_component_closed`
* `Engelking.Ch6.S6_1.I6_1_D_quasi_components_of_space`
* `Engelking.Ch6.S6_1.I6_1_D_quotient`
* `Engelking.Ch6.S6_2.I6_2_1`
* `Engelking.Ch6.S6_2.I6_2_2`
* `Engelking.Ch6.S6_2.I6_2_6`
* `Engelking.Ch6.S6_2.I6_2_7`
* `Engelking.Ch6.S6_2.I6_2_9`
* `Engelking.Ch6.S6_2.I6_2_4`
* `Engelking.Ch6.S6_2.I6_2_11`
* `Engelking.Ch6.S6_2.I6_2_13`
* `Engelking.Ch6.S6_2.I6_2_14`
* `Engelking.Ch6.S6_2.I6_2_15`
* `Engelking.Ch6.S6_2.I6_2_19`
* `Engelking.Ch6.S6_2.I6_2_21`
* `Engelking.Ch6.S6_2.I6_2_23`
* `Engelking.Ch6.S6_2.I6_2_24`
* `Engelking.Ch6.S6_2.I6_2_25`
* `Engelking.Ch6.S6_2.I6_2_26`
* `Engelking.Ch6.S6_2.I6_2_30`
* `Engelking.Ch6.S6_2.I6_2_5`
* `Engelking.Ch6.S6_2.I6_2_D_ext_disc_examples`
* `Engelking.Ch6.S6_2.I6_2_D_ext_disc_product`
* `Engelking.Ch6.S6_2.I6_2_D_hd_T1`
* `Engelking.Ch6.S6_2.I6_2_D_hd_components`
* `Engelking.Ch6.S6_2.I6_2_D_hereditarily_meaning_remark`
* `Engelking.Ch6.S6_2.I6_2_D_light_monotone_remark`
* `Engelking.Ch6.S6_2.I6_2_D_refinement_functionally_open`
* `Engelking.Ch6.S6_2.I6_2_D_strong_zd_not_hereditary`
* `Engelking.Ch6.S6_2.I6_2_D_strong_zd_product_limit`
* `Engelking.Ch6.S6_2.I6_2_D_totally_disconnected_implications`
* `Engelking.Ch6.S6_2.I6_2_D_zd_mapping_light`
* `Engelking.Ch6.S6_2.I6_2_D_zd_tychonoff`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I6_1_1

open Set Topology
namespace Engelking

universe u

/-- A cover of `X` by two separated sets `X₁`, `X₂` makes `X₁` clopen. -/
private lemma isClopen_of_cover_areSeparated {X : Type u} [TopologicalSpace X] {X₁ X₂ : Set X}
    (hcov : X₁ ∪ X₂ = univ) (hsep : AreSeparated X₁ X₂) : IsClopen X₁ := by
  rw [areSeparated_iff_disjoint] at hsep
  obtain ⟨h1, h2⟩ := hsep
  -- The closure of `X₁` misses `X₂`, so it lies in `X₁`; symmetrically for `X₂`.
  have hX1 : closure X₁ ⊆ X₁ := by
    intro x hx
    have hx' : x ∈ X₁ ∪ X₂ := by rw [hcov]; exact mem_univ x
    rcases hx' with hx' | hx'
    · exact hx'
    · exact absurd hx' (Set.disjoint_left.mp h2 hx)
  have hX2 : closure X₂ ⊆ X₂ := by
    intro x hx
    have hx' : x ∈ X₁ ∪ X₂ := by rw [hcov]; exact mem_univ x
    rcases hx' with hx' | hx'
    · exact absurd hx' (Set.disjoint_left.mp h1 · hx)
    · exact hx'
  have hc1 : IsClosed X₁ := closure_subset_iff_isClosed.mp hX1
  have hc2 : IsClosed X₂ := closure_subset_iff_isClosed.mp hX2
  -- The two sets are complementary.
  have hcompl : X₁ = X₂ᶜ := by
    ext x
    constructor
    · intro hx hx2
      exact Set.disjoint_left.mp h1 hx (subset_closure hx2)
    · intro hx
      have hx' : x ∈ X₁ ∪ X₂ := by rw [hcov]; exact mem_univ x
      rcases hx' with hx' | hx'
      · exact hx'
      · exact absurd hx' hx
  exact ⟨hc1, by rw [hcompl]; exact hc2.isOpen_compl⟩

/-- Engelking 6.1.1. For a topological space `X`, the following are equivalent: `X` is connected;
the only clopen subsets of `X` are `∅` and `X`; whenever `X` is the union of two separated sets,
one of them is empty; every continuous map from `X` to the two-point discrete space `D` is constant. -/
theorem preconnectedSpace_tfae {X : Type u} [TopologicalSpace X] :
    List.TFAE
      [ PreconnectedSpace X,
        ∀ U : Set X, IsClopen U → U = ∅ ∨ U = univ,
        ∀ X₁ X₂ : Set X, X₁ ∪ X₂ = univ → AreSeparated X₁ X₂ → X₁ = ∅ ∨ X₂ = ∅,
        ∀ f : X → TwoPoint, Continuous f →
          Set.range f ⊆ {false} ∨ Set.range f ⊆ {true} ] := by
  tfae_have 1 → 2 := by
    intro h U hU
    exact preconnectedSpace_iff_clopen.mp h U hU
  tfae_have 2 → 3 := by
    intro h X₁ X₂ hcov hsep
    rcases h X₁ (isClopen_of_cover_areSeparated hcov hsep) with h1 | h1
    · exact Or.inl h1
    · right
      rw [areSeparated_iff_disjoint] at hsep
      have h2 : Disjoint univ (closure X₂) := h1 ▸ hsep.1
      have h3 : closure X₂ = ∅ := Set.disjoint_univ.mp h2.symm
      exact Set.eq_empty_of_subset_empty fun x hx => by
        have := subset_closure hx
        rw [h3] at this
        exact this
  tfae_have 3 → 4 := by
    intro h f hf
    have hcov : f ⁻¹' {false} ∪ f ⁻¹' {true} = univ := by
      ext x
      simp only [mem_union, mem_preimage, mem_univ, iff_true]
      exact Or.comm.mp (Bool.eq_false_or_eq_true (f x))
    have hd0 : IsClosed (f ⁻¹' {false}) := (isClosed_discrete _).preimage hf
    have hd1 : IsClosed (f ⁻¹' {true}) := (isClosed_discrete _).preimage hf
    have hdisj : Disjoint (f ⁻¹' {false}) (f ⁻¹' {true}) := by
      refine Set.disjoint_left.mpr fun x h0 h1 => ?_
      have a : f x = false := h0
      have b : f x = true := h1
      exact Bool.false_ne_true (a.symm.trans b)
    have hsep : AreSeparated (f ⁻¹' {false}) (f ⁻¹' {true}) := by
      rw [areSeparated_iff_disjoint, hd0.closure_eq, hd1.closure_eq]
      exact ⟨hdisj, hdisj⟩
    rcases h _ _ hcov hsep with h1 | h1
    · right
      rintro _ ⟨x, rfl⟩
      have hx : x ∉ f ⁻¹' {false} := by rw [h1]; exact notMem_empty x
      have hfx : f x ≠ false := hx
      exact (Bool.eq_false_or_eq_true (f x)).resolve_right hfx
    · left
      rintro _ ⟨x, rfl⟩
      have hx : x ∉ f ⁻¹' {true} := by rw [h1]; exact notMem_empty x
      have hfx : f x ≠ true := hx
      exact (Bool.eq_false_or_eq_true (f x)).resolve_left hfx
  tfae_have 4 → 1 := by
    intro h
    rw [preconnectedSpace_iff_clopen]
    intro U hU
    classical
    obtain ⟨f, hfU⟩ : ∃ f : X → TwoPoint, ∀ x, f x = true ↔ x ∈ U :=
      ⟨fun x => decide (x ∈ U), fun x => decide_eq_true_iff⟩
    have hfU' : ∀ x, f x = false ↔ x ∉ U := by
      intro x
      constructor
      · intro hf0 hx
        have ht := (hfU x).mpr hx
        rw [hf0] at ht
        exact Bool.false_ne_true ht
      · intro hx
        exact (Bool.eq_false_or_eq_true (f x)).resolve_left fun ht => hx ((hfU x).mp ht)
    have e1 : f ⁻¹' {true} = U := by
      ext x
      exact hfU x
    have e0 : f ⁻¹' {false} = Uᶜ := by
      ext x
      exact hfU' x
    have hT0 : IsOpen (f ⁻¹' {false}) := by
      rw [e0]; exact hU.isClosed.isOpen_compl
    have hT1 : IsOpen (f ⁻¹' {true}) := by
      rw [e1]; exact hU.isOpen
    have hf : Continuous f := by
      rw [continuous_discrete_rng]
      intro b
      cases b
      · exact hT0
      · exact hT1
    rcases h f hf with h1 | h1
    · left
      refine Set.eq_empty_of_subset_empty fun x hx => ?_
      exact absurd hx ((hfU' x).mp (h1 (mem_range_self x)))
    · right
      exact eq_univ_of_forall fun x => (hfU x).mp (h1 (mem_range_self x))
  tfae_finish

end Engelking

end I6_1_1

section I6_1_10

open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.1.10. If a family of connected subspaces of a space has a common point, then the union
of the family is connected. -/
theorem isPreconnected_iUnion_of_nonempty_iInter {X : Type u} [TopologicalSpace X] {S : Type v}
    (C : S → Set X) (hC : ∀ s : S, IsPreconnected (C s))
    (h : (⋂ s : S, C s).Nonempty) :
    IsPreconnected (⋃ s : S, C s) := by
  -- Take a point x common to all the C s. Each C s is connected and contains x, so the union
  -- of the family is connected (the standard "chain of connected sets through a point" argument,
  -- packaged in Mathlib as `isPreconnected_iUnion`).
  exact isPreconnected_iUnion h hC

end Engelking

end I6_1_10

section I6_1_7

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.7. A subspace `C` of a topological space is connected if and only if, whenever `C` is
the union of two separated subsets `X₁` and `X₂` of the space, one of them is empty. -/
theorem isPreconnected_iff_of_areSeparated_union {X : Type u} [TopologicalSpace X] (C : Set X) :
    IsPreconnected C ↔
      ∀ X₁ X₂ : Set X, AreSeparated X₁ X₂ → C = X₁ ∪ X₂ → X₁ = ∅ ∨ X₂ = ∅ := by
  constructor
  · -- Connected implies no separation: the complements of the closures of `X₂` and `X₁`
    -- are open sets that split `C`, and the intersection of those two open sets misses `C`.
    intro hC X₁ X₂ hsep hcov
    by_contra hne
    rw [not_or] at hne
    obtain ⟨⟨x1, hx1⟩, ⟨x2, hx2⟩⟩ := hne.imp Set.ne_empty_iff_nonempty.mp Set.ne_empty_iff_nonempty.mp
    obtain ⟨d1, d2⟩ := areSeparated_iff_disjoint.mp hsep
    have hU : IsOpen (closure X₂)ᶜ := isClosed_closure.isOpen_compl
    have hV : IsOpen (closure X₁)ᶜ := isClosed_closure.isOpen_compl
    have hsub : C ⊆ (closure X₂)ᶜ ∪ (closure X₁)ᶜ := by
      intro x hx
      rw [hcov] at hx
      rcases hx with hx | hx
      · exact Or.inl (fun h => Set.disjoint_left.mp d1 hx h)
      · exact Or.inr (fun h => Set.disjoint_left.mp d2 h hx)
    have hx1C : x1 ∈ C := by rw [hcov]; exact Or.inl hx1
    have hx2C : x2 ∈ C := by rw [hcov]; exact Or.inr hx2
    obtain ⟨x, hxC, hxU, hxV⟩ :=
      hC _ _ hU hV hsub ⟨x1, hx1C, Set.disjoint_left.mp d1 hx1⟩
        ⟨x2, hx2C, Set.disjoint_right.mp d2 hx2⟩
    rw [hcov] at hxC
    rcases hxC with h | h
    · exact hxV (subset_closure h)
    · exact hxU (subset_closure h)
  · -- Separation implies connectedness: if `C ∩ (U ∩ V)` were empty, the traces `C ∩ U` and
    -- `C ∩ V` would be separated sets covering `C`.
    intro h u v hu hv hsub hx1 hx2
    obtain ⟨x1, hx1C, hx1u⟩ := hx1
    obtain ⟨x2, hx2C, hx2v⟩ := hx2
    by_contra hne
    have hempty : C ∩ (u ∩ v) = ∅ := Set.not_nonempty_iff_eq_empty.mp hne
    have hsep : AreSeparated (C ∩ u) (C ∩ v) := by
      show (C ∩ u) ∩ closure (C ∩ v) = ∅ ∧ closure (C ∩ u) ∩ (C ∩ v) = ∅
      constructor
      · rw [Set.eq_empty_iff_forall_notMem]
        rintro y ⟨⟨_, hyu⟩, hycl⟩
        obtain ⟨z, hzu, hzC, hzv⟩ := mem_closure_iff.mp hycl u hu hyu
        have hz : z ∈ C ∩ (u ∩ v) := ⟨hzC, hzu, hzv⟩
        rw [hempty] at hz
        exact notMem_empty z hz
      · rw [Set.eq_empty_iff_forall_notMem]
        rintro y ⟨hycl, hyC, hyv⟩
        obtain ⟨z, hzv, hzC, hzu⟩ := mem_closure_iff.mp hycl v hv hyv
        have hz : z ∈ C ∩ (u ∩ v) := ⟨hzC, hzu, hzv⟩
        rw [hempty] at hz
        exact notMem_empty z hz
    have hcov : C = (C ∩ u) ∪ (C ∩ v) := by
      ext y
      constructor
      · intro hy
        rcases hsub hy with hyu | hyv
        · exact Or.inl ⟨hy, hyu⟩
        · exact Or.inr ⟨hy, hyv⟩
      · rintro (hy | hy)
        · exact hy.1
        · exact hy.1
    rcases h (C ∩ u) (C ∩ v) hsep hcov with e | e
    · have hm : x1 ∈ C ∩ u := ⟨hx1C, hx1u⟩
      rw [e] at hm
      exact notMem_empty x1 hm
    · have hm : x2 ∈ C ∩ v := ⟨hx2C, hx2v⟩
      rw [e] at hm
      exact notMem_empty x2 hm

end Engelking

end I6_1_7

section I6_1_8

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.8. If a subspace `C` is connected and lies in the union of two separated sets
`X₁` and `X₂`, then `C` lies in one of them. -/
theorem subset_of_isPreconnected_of_areSeparated {X : Type u} [TopologicalSpace X]
    {C X₁ X₂ : Set X} (hC : IsPreconnected C) (hsep : AreSeparated X₁ X₂)
    (hcover : C ⊆ X₁ ∪ X₂) : C ⊆ X₁ ∨ C ⊆ X₂ := by
  -- The traces `C ∩ X₁` and `C ∩ X₂` are separated and cover `C`, so by 6.1.7 one is empty.
  have hsep' : AreSeparated (C ∩ X₁) (C ∩ X₂) :=
    hsep.mono (fun x hx => hx.2) (fun x hx => hx.2)
  have hcov : C = (C ∩ X₁) ∪ (C ∩ X₂) := by
    ext x
    constructor
    · intro hx
      rcases hcover hx with h | h
      · exact Or.inl ⟨hx, h⟩
      · exact Or.inr ⟨hx, h⟩
    · rintro (h | h)
      · exact h.1
      · exact h.1
  rcases (isPreconnected_iff_of_areSeparated_union C).mp hC (C ∩ X₁) (C ∩ X₂) hsep' hcov with e | e
  · -- `C ∩ X₁` is empty, so `C ⊆ X₂`.
    right
    intro x hx
    rcases hcover hx with h | h
    · have hm : x ∈ C ∩ X₁ := ⟨hx, h⟩
      rw [e] at hm
      exact (notMem_empty x hm).elim
    · exact h
  · -- `C ∩ X₂` is empty, so `C ⊆ X₁`.
    left
    intro x hx
    rcases hcover hx with h | h
    · exact h
    · have hm : x ∈ C ∩ X₂ := ⟨hx, h⟩
      rw [e] at hm
      exact (notMem_empty x hm).elim

end Engelking

end I6_1_8

section I6_1_9

open Set Topology
namespace Engelking

universe u v

/-- If `C s₀` lies in the first of two separated sets covering the union, then so does every
`C s`, and hence the second set is empty. -/
private theorem empty_right_of_subset_left {X : Type u} [TopologicalSpace X] {S : Type v}
    {C : S → Set X} (hC : ∀ s : S, IsPreconnected (C s)) {s₀ : S}
    (hs : ∀ s : S, ¬ AreSeparated (C s₀) (C s)) {X₁ X₂ : Set X} (hsep : AreSeparated X₁ X₂)
    (hcov : (⋃ s : S, C s) = X₁ ∪ X₂) (h0 : C s₀ ⊆ X₁) : X₂ = ∅ := by
  -- Each `C s` is a connected set covered by `X₁ ∪ X₂`, so it lies in one of the two sets.
  -- If it lay in `X₂`, it would be separated from `C s₀ ⊆ X₁`, which is excluded.
  have hall : ∀ s : S, C s ⊆ X₁ := by
    intro s
    have hcover : C s ⊆ X₁ ∪ X₂ := by
      rw [← hcov]
      exact subset_iUnion C s
    rcases subset_of_isPreconnected_of_areSeparated (hC s) hsep hcover with h1 | h2
    · exact h1
    · -- `C s₀ ⊆ X₁` and `C s ⊆ X₂` would make `C s₀` and `C s` separated.
      have hsep₀ : AreSeparated (C s₀) (C s) := by
        constructor
        · apply Set.eq_empty_of_subset_empty
          intro x hx
          have h1 : x ∈ X₁ ∩ closure X₂ := ⟨h0 hx.1, closure_mono h2 hx.2⟩
          rw [hsep.1] at h1
          exact h1
        · apply Set.eq_empty_of_subset_empty
          intro x hx
          have h1 : x ∈ closure X₁ ∩ X₂ := ⟨closure_mono h0 hx.1, h2 hx.2⟩
          rw [hsep.2] at h1
          exact h1
      exact (hs s hsep₀).elim
  -- Hence `X₂ ⊆ ⋃ C s ⊆ X₁`, and `X₁` misses the closure of `X₂`, forcing `X₂` to be empty.
  have hsub : X₂ ⊆ X₁ := by
    intro x hx
    have hx' : x ∈ ⋃ s : S, C s := by
      rw [hcov]
      exact Or.inr hx
    obtain ⟨s, hs'⟩ := mem_iUnion.1 hx'
    exact hall s hs'
  apply Set.eq_empty_iff_forall_notMem.2
  intro x hx
  have hmem : x ∈ X₁ ∩ closure X₂ := ⟨hsub hx, subset_closure hx⟩
  rw [hsep.1] at hmem
  exact notMem_empty x hmem

/-- Engelking 6.1.9. Let a family of connected subspaces of a space be given. If some member of the
family is not separated from any member of the family, then the union of the family is connected. -/
theorem isPreconnected_iUnion_of_exists_not_areSeparated {X : Type u} [TopologicalSpace X] {S : Type v}
    (C : S → Set X) (hC : ∀ s : S, IsPreconnected (C s))
    (h : ∃ s₀ : S, ∀ s : S, ¬ AreSeparated (C s₀) (C s)) :
    IsPreconnected (⋃ s : S, C s) := by
  obtain ⟨s₀, hs⟩ := h
  rw [isPreconnected_iff_of_areSeparated_union]
  intro X₁ X₂ hsep hcov
  have hcover : C s₀ ⊆ X₁ ∪ X₂ := by
    rw [← hcov]
    exact subset_iUnion C s₀
  -- The connected set `C s₀` lies in one of the two separated sets; treat both cases symmetrically.
  rcases subset_of_isPreconnected_of_areSeparated (hC s₀) hsep hcover with h0 | h0
  · exact Or.inr (empty_right_of_subset_left hC hs hsep hcov h0)
  · have hsep' : AreSeparated X₂ X₁ :=
      ⟨by rw [inter_comm]; exact hsep.2, by rw [inter_comm]; exact hsep.1⟩
    refine Or.inl (empty_right_of_subset_left hC hs hsep' ?_ h0)
    rw [hcov, union_comm]

end Engelking

end I6_1_9

section I6_1_11

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.11. If a subspace `C` of `X` is connected, then every subspace `A` with
`C ⊆ A ⊆ cl C` is connected. Here `IsPreconnected` is connectedness of a subspace, and `closure` is
the closure in `X`. -/
theorem isPreconnected_of_between_connected_closure {X : Type u} [TopologicalSpace X]
    {C A : Set X} (hC : IsPreconnected C) (hCA : C ⊆ A) (hAC : A ⊆ closure C) :
    IsPreconnected A := by
  -- If `C` is empty, then so is `A`, which is trivially connected.
  by_cases hCne : C.Nonempty
  · -- The family consists of `C` together with the singletons `{x}` for `x ∈ A`,
    -- indexed by `Option A` (`none` gives `C`, `some x` gives `{x}`).
    let F : Option A → Set X := fun o => Option.elim o C (fun x => {x.1})
    have hF : ∀ o, IsPreconnected (F o) := by
      intro o
      cases o with
      | none => exact hC
      | some x => exact isPreconnected_singleton
    -- `C` is not separated from any `{x}` with `x ∈ A ⊆ cl C`.
    have hs : ∀ o, ¬ AreSeparated (F none) (F o) := by
      intro o
      cases o with
      | none =>
        -- `C` is not separated from itself since `C ≠ ∅`.
        rintro ⟨h1, _⟩
        change C ∩ closure C = ∅ at h1
        obtain ⟨c, hc⟩ := hCne
        have hmem : c ∈ C ∩ closure C := ⟨hc, subset_closure hc⟩
        rw [h1] at hmem
        exact notMem_empty c hmem
      | some x =>
        rintro ⟨_, h2⟩
        have hmem : x.1 ∈ closure C ∩ {x.1} := ⟨hAC x.2, rfl⟩
        change closure C ∩ {x.1} = ∅ at h2
        rw [h2] at hmem
        exact notMem_empty x.1 hmem
    -- The union of the family is exactly `A`.
    have hunion : (⋃ o, F o) = A := by
      ext x
      constructor
      · intro hx
        obtain ⟨o, ho⟩ := mem_iUnion.1 hx
        cases o with
        | none => exact hCA (show x ∈ C from ho)
        | some y =>
          have hxy : x = y.1 := show x ∈ {y.1} from ho
          rw [hxy]
          exact y.2
      · intro hx
        exact mem_iUnion.2 ⟨some ⟨x, hx⟩, Set.mem_singleton x⟩
    rw [← hunion]
    exact isPreconnected_iUnion_of_exists_not_areSeparated F hF ⟨none, hs⟩
  · have hCe : C = ∅ := Set.not_nonempty_iff_eq_empty.1 hCne
    subst hCe
    rw [closure_empty] at hAC
    have hAe : A = ∅ := Set.subset_empty_iff.1 hAC
    subst hAe
    exact isPreconnected_empty

end Engelking

end I6_1_11

section I6_1_12

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.12. If a topological space contains a connected dense subspace, then the space itself
is connected. Here the subspace is a connected subset `A` that is dense in `X`, and "connected" is
`PreconnectedSpace` for the space and `IsPreconnected` for the subset. -/
theorem preconnectedSpace_of_isPreconnected_dense {X : Type u} [TopologicalSpace X] (A : Set X)
    (hA : IsPreconnected A) (hdense : Dense A) :
    PreconnectedSpace X := by
  -- The closure of a dense set is the whole space, and the closure of a connected set is connected.
  rw [preconnectedSpace_iff_univ, ← hdense.closure_eq]
  exact hA.closure

end Engelking

end I6_1_12

section I6_1_13

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.13. If every two points of a space `X` lie in a common connected subspace of `X`,
then `X` is connected. -/
theorem preconnectedSpace_of_forall_exists_isPreconnected {X : Type u} [TopologicalSpace X]
    (h : ∀ x y : X, ∃ C : Set X, IsPreconnected C ∧ x ∈ C ∧ y ∈ C) :
    PreconnectedSpace X := by
  rcases isEmpty_or_nonempty X with hX | ⟨⟨x₀⟩⟩
  · rw [preconnectedSpace_iff_univ, Set.univ_eq_empty_iff.mpr hX]
    exact isPreconnected_empty
  -- Fix a base point `x₀`; for each `x` pick a connected set `C x` containing `x₀` and `x`.
  choose C hC h0 hx using fun x => h x₀ x
  -- Every `C x` contains `x₀`, so the family has a common point.
  have hI : (⋂ x : X, C x).Nonempty := ⟨x₀, Set.mem_iInter.mpr h0⟩
  -- The union of the family covers `X`, since each `x` lies in `C x`.
  have hU : (⋃ x : X, C x) = univ :=
    Set.eq_univ_of_forall fun y => Set.mem_iUnion.mpr ⟨y, hx y⟩
  rw [preconnectedSpace_iff_univ, ← hU]
  exact isPreconnected_iUnion_of_nonempty_iInter C hC hI

end Engelking

end I6_1_13

section I6_1_3

open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.1.3. Connectedness is preserved by continuous mappings: the image of a connected subspace
under a continuous map is connected. -/
theorem isPreconnected_image_of_continuous {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) {C : Set X} (hC : IsPreconnected C) :
    IsPreconnected (f '' C) :=
  hC.image f hf.continuousOn

/-- Engelking 6.1.3. Connectedness is an invariant of continuous mappings: if the space `X` is connected
and `f : X → Y` is continuous, then the image `f(X)` is connected. -/
theorem isPreconnected_range_of_continuous {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) (hX : PreconnectedSpace X) :
    IsPreconnected (Set.range f) :=
  isPreconnected_range hf

end Engelking

end I6_1_3

section I6_1_15

open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.1.15. For a family of non-empty spaces `X s` indexed by `S`, the Cartesian product
`∀ s, X s` (with the Tychonoff topology, Mathlib's `Pi` topology) is connected if and only if every
factor `X s` is connected. -/
theorem preconnectedSpace_pi_iff_forall_preconnectedSpace {S : Type u} {X : S → Type v}
    [∀ s, TopologicalSpace (X s)] (hne : ∀ s, Nonempty (X s)) :
    PreconnectedSpace (∀ s, X s) ↔ ∀ s, PreconnectedSpace (X s) := by
  constructor
  · intro hX s
    -- Each factor is the image of the connected product under the continuous projection,
    -- and the projection is onto because all factors are non-empty.
    have := hX
    have hsurj : Function.Surjective (fun f : ∀ t, X t => f s) := by
      have : ∀ t, Nonempty (X t) := hne
      exact Function.surjective_eval s
    have h := isPreconnected_range (f := fun f : ∀ t, X t => f s) (continuous_apply s)
    rw [hsurj.range_eq] at h
    exact preconnectedSpace_iff_univ.mpr h
  · intro h
    -- Cartesian products of connected spaces are connected (Mathlib's `Pi` instance).
    have : ∀ s, PreconnectedSpace (X s) := h
    exact inferInstance

end Engelking

end I6_1_15

section I6_1_16

open Set Topology
namespace Engelking

universe u

/-- A nonempty open subset of the Alexandroff two-point space contains the open point `0`. -/
private theorem alexandroffF_nonempty_open_contains_zero {s : Set AlexandroffF}
    (hs : IsOpen s) (hne : s.Nonempty) : alexZero ∈ s := by
  rcases isOpen_alexandroffF_iff.1 hs with rfl | rfl | rfl
  · obtain ⟨x, hx⟩ := hne
    exact absurd hx (notMem_empty x)
  · exact mem_singleton _
  · exact mem_univ _

/-- The Alexandroff two-point space is connected: two nonempty open sets both contain `0`. -/
private local instance alexandroffF_preconnectedSpace : PreconnectedSpace AlexandroffF := by
  refine ⟨fun u v hu hv _ hu_ne hv_ne => ?_⟩
  obtain ⟨x, hx⟩ := hu_ne
  obtain ⟨y, hy⟩ := hv_ne
  have h0u := alexandroffF_nonempty_open_contains_zero hu ⟨x, hx.2⟩
  have h0v := alexandroffF_nonempty_open_contains_zero hv ⟨y, hy.2⟩
  exact ⟨alexZero, trivial, h0u, h0v⟩

/-- Engelking 6.1.16. Euclidean `n`-space `ℝ^n` is connected. -/
theorem preconnectedSpace_euclidean (n : ℕ) : PreconnectedSpace (Fin n → ℝ) := by
  infer_instance

/-- Engelking 6.1.16. The Tychonoff cube `I^m` is connected, for every cardinal `m`. -/
theorem preconnectedSpace_tychonoffCube (m : Cardinal.{u}) : PreconnectedSpace (TychonoffCube m) := by
  unfold TychonoffCube
  infer_instance

/-- Engelking 6.1.16. The Alexandroff cube `F^m` is connected, for every cardinal `m`. -/
theorem preconnectedSpace_alexandroffCube (m : Cardinal.{u}) : PreconnectedSpace (AlexandroffCube m) := by
  unfold AlexandroffCube
  infer_instance

end Engelking

end I6_1_16

section I6_1_18

open Set Topology
namespace Engelking

universe u v

/-- Auxiliary form of 6.1.18 for a compact Hausdorff space `K`. A downward directed family of
closed connected subsets of `K` has a connected intersection. This follows the book's argument:
a separation of the intersection by two disjoint open sets is pushed down to a finite stage
(3.1.5) and then contradicts the connectedness of that stage. -/
private theorem isPreconnected_iInter_of_directed_closed {K : Type u} [TopologicalSpace K]
    {S : Type v} [Nonempty S] (hK : Engelking.IsCompactSpace K) (F : S → Set K)
    (hF : ∀ s, IsClosed (F s)) (hFc : ∀ s, IsPreconnected (F s))
    (hdir : ∀ s₁ s₂ : S, ∃ s₃ : S, F s₃ ⊆ F s₁ ∩ F s₂) :
    IsPreconnected (⋂ s, F s) := by
  classical
  obtain ⟨hT2, hCS⟩ := Engelking.isCompactSpace_iff.1 hK
  have := hT2
  have := hCS
  -- A finite subfamily is dominated by a single member of the family.
  have hfin : ∀ T : Finset S, ∃ s : S, F s ⊆ ⋂ t ∈ T, F t := by
    intro T
    induction T using Finset.induction_on with
    | empty => exact ⟨Classical.arbitrary S, by simp⟩
    | @insert a T ha ih =>
      obtain ⟨s, hs⟩ := ih
      obtain ⟨s', hs'⟩ := hdir a s
      refine ⟨s', fun x hx => ?_⟩
      rw [Finset.set_biInter_insert]
      obtain ⟨h1, h2⟩ := hs' hx
      exact ⟨h1, hs h2⟩
  intro U V hU hV hsub hUne hVne
  obtain ⟨a, haC, haU⟩ := hUne
  obtain ⟨b, hbC, hbV⟩ := hVne
  by_contra hne
  -- The book's closed sets `X₁`, `X₂`: the parts of the intersection on either side.
  have hA_closed : IsClosed ((⋂ s, F s) ∩ Vᶜ) :=
    (isClosed_iInter hF).inter hV.isClosed_compl
  have hB_closed : IsClosed ((⋂ s, F s) ∩ Uᶜ) :=
    (isClosed_iInter hF).inter hU.isClosed_compl
  have hAB : Disjoint ((⋂ s, F s) ∩ Vᶜ) ((⋂ s, F s) ∩ Uᶜ) := by
    rw [Set.disjoint_left]
    rintro x ⟨hxC, hxV⟩ ⟨_, hxU⟩
    rcases hsub hxC with h | h
    · exact hxU h
    · exact hxV h
  -- Disjoint closed sets in a normal space are separated by disjoint open sets (3.1.9).
  obtain ⟨U₁, U₂, hU₁, hU₂, hA₁, hB₂, hd⟩ := normal_separation hA_closed hB_closed hAB
  have hcov : (⋂ s, F s) ⊆ U₁ ∪ U₂ := by
    intro x hx
    by_cases hxU : x ∈ U
    · exact Or.inl (hA₁ ⟨hx, fun hxV => hne ⟨x, hx, hxU, hxV⟩⟩)
    · have hxV : x ∈ V := (hsub hx).resolve_left hxU
      exact Or.inr (hB₂ ⟨hx, hxU⟩)
  -- By compactness (3.1.5) finitely many members already lie inside `U₁ ∪ U₂`.
  obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace (hU₁.union hU₂) hK F hF hcov
  obtain ⟨s, hs⟩ := hfin T
  have hFsub : F s ⊆ U₁ ∪ U₂ := hs.trans hT
  have haA : a ∈ (⋂ s, F s) ∩ Vᶜ := ⟨haC, fun haV => hne ⟨a, haC, haU, haV⟩⟩
  have hbB : b ∈ (⋂ s, F s) ∩ Uᶜ := ⟨hbC, fun hbU => hne ⟨b, hbC, hbU, hbV⟩⟩
  have haF : a ∈ F s := (Set.mem_iInter.1 haC) s
  have hbF : b ∈ F s := (Set.mem_iInter.1 hbC) s
  -- The connected set `F s` meets both `U₁` and `U₂` but lies in their union: contradiction.
  obtain ⟨x, hxF, hx1, hx2⟩ :=
    hFc s U₁ U₂ hU₁ hU₂ hFsub ⟨a, haF, hA₁ haA⟩ ⟨b, hbF, hB₂ hbB⟩
  exact Set.disjoint_left.1 hd hx1 hx2

/-- Engelking 6.1.18. Let `(C s)_{s ∈ S}` be a family of continua, each a subspace of the space `X`.
If the family is directed by inclusion reversed, i.e. any two members contain a third one, then the
intersection of the family is a continuum. The index set is assumed nonempty, as the book's proof
fixes some `s₀ ∈ S`. -/
theorem isContinuum_iInter_of_directed_superset {X : Type u} [TopologicalSpace X]
    {S : Type v} [Nonempty S] (C : S → Set X)
    (hC : ∀ s : S, IsContinuum ↥(C s))
    (hdir : ∀ s₁ s₂ : S, ∃ s₃ : S, C s₃ ⊆ C s₁ ∩ C s₂) :
    IsContinuum ↥(⋂ s : S, C s) := by
  -- Reduction to compact `X`: fix `s₀` and replace each `C s` by some `C (σ s) ⊆ C s₀ ∩ C s`.
  have s₀ : S := Classical.arbitrary S
  choose σ hσ using fun s : S => hdir s₀ s
  have hT2 : T2Space ↥(C s₀) := (isContinuum_iff.1 (hC s₀)).1
  have hCS : CompactSpace ↥(C s₀) := (isContinuum_iff.1 (hC s₀)).2.1
  have hK : Engelking.IsCompactSpace ↥(C s₀) := Engelking.isCompactSpace_iff.2 ⟨hT2, hCS⟩
  -- The members of the reduced family, viewed as closed subsets of the compact space `C s₀`.
  have himg : ∀ s : S, (Subtype.val : C s₀ → X) '' ((Subtype.val : C s₀ → X) ⁻¹' C (σ s))
      = C (σ s) := by
    intro s
    rw [Subtype.image_preimage_coe]
    exact inter_eq_right.2 (fun x hx => (hσ s hx).1)
  have hFcl : ∀ s : S, IsClosed ((Subtype.val : C s₀ → X) ⁻¹' C (σ s)) := by
    intro s
    have hcpt : IsCompact (C (σ s)) :=
      isCompact_iff_compactSpace.2 (isContinuum_iff.1 (hC (σ s))).2.1
    have : IsCompact ((Subtype.val : C s₀ → X) ⁻¹' C (σ s)) := by
      rw [Topology.IsEmbedding.subtypeVal.isCompact_iff, himg s]
      exact hcpt
    exact this.isClosed
  have hFc : ∀ s : S, IsPreconnected ((Subtype.val : C s₀ → X) ⁻¹' C (σ s)) := by
    intro s
    have hpre : IsPreconnected (C (σ s)) :=
      isPreconnected_iff_preconnectedSpace.2 (isContinuum_iff.1 (hC (σ s))).2.2
    exact Topology.IsInducing.subtypeVal.isPreconnected_image.1 (by rw [himg s]; exact hpre)
  have hdirF : ∀ s₁ s₂ : S, ∃ s₃ : S,
      (Subtype.val : C s₀ → X) ⁻¹' C (σ s₃) ⊆
        ((Subtype.val : C s₀ → X) ⁻¹' C (σ s₁)) ∩ ((Subtype.val : C s₀ → X) ⁻¹' C (σ s₂)) := by
    intro s₁ s₂
    obtain ⟨s₃, h₃⟩ := hdir (σ s₁) (σ s₂)
    refine ⟨s₃, fun x hx => ?_⟩
    have hx' : (x : X) ∈ C s₃ := (hσ s₃ hx).2
    have := h₃ hx'
    exact ⟨this.1, this.2⟩
  -- The connectedness of the intersection in `C s₀`.
  have hD : IsPreconnected (⋂ s, (Subtype.val : C s₀ → X) ⁻¹' C (σ s)) :=
    isPreconnected_iInter_of_directed_closed (F := fun s => (Subtype.val : C s₀ → X) ⁻¹' C (σ s))
      hK (fun s => hFcl s) (fun s => hFc s) hdirF
  -- The intersections of the two families agree.
  have hInter : (⋂ s, C (σ s)) = ⋂ s, C s := by
    apply Set.Subset.antisymm
    · intro x hx
      exact mem_iInter.2 fun s => ((hσ s) (mem_iInter.1 hx s)).2
    · intro x hx
      exact mem_iInter.2 fun s => mem_iInter.1 hx (σ s)
  have hsetD : (⋂ s, (Subtype.val : C s₀ → X) ⁻¹' C (σ s))
      = (Subtype.val : C s₀ → X) ⁻¹' (⋂ s, C s) := by
    rw [← Set.preimage_iInter, hInter]
  have himage : (Subtype.val : C s₀ → X) '' (⋂ s, (Subtype.val : C s₀ → X) ⁻¹' C (σ s))
      = ⋂ s, C s := by
    rw [hsetD, Subtype.image_preimage_coe]
    exact inter_eq_right.2 (Set.iInter_subset C s₀)
  -- Transport preconnectedness and compactness back to `X`.
  have hpre : IsPreconnected (⋂ s, C s) := by
    rw [← himage]
    exact hD.image _ continuous_subtypeVal.continuousOn
  have hcpt : IsCompact (⋂ s, C s) := by
    have := ((isClosed_iInter hFcl).isCompact).image (continuous_subtypeVal)
    rw [himage] at this
    exact this
  -- Hausdorffness is inherited from `C s₀` through the embedding of `⋂ s, C s`.
  have hsub : (⋂ s, C s) ⊆ C s₀ := Set.iInter_subset C s₀
  have hemb : Topology.IsEmbedding (Set.inclusion hsub) :=
    (Topology.IsEmbedding.of_comp_iff Topology.IsEmbedding.subtypeVal).1
      Topology.IsEmbedding.subtypeVal
  have : T2Space ↥(⋂ s, C s) := hemb.t2Space
  exact isContinuum_iff.2
    ⟨inferInstance, isCompact_iff_compactSpace.1 hcpt, isPreconnected_iff_preconnectedSpace.1 hpre⟩

end Engelking

end I6_1_18

section I6_1_19

open Set Topology
namespace Engelking

universe u

/-- Helper (the book's compactness-and-connectedness argument, in a compact Hausdorff space `Y`). If
`D 0 ⊇ D 1 ⊇ …` are compact connected subsets of `Y`, their intersection is connected. Suppose the
intersection is split by two disjoint open sets. Separate the two closed pieces by disjoint open sets
`U'`, `V'`. The compact pieces of `D i` outside `U' ∪ V'` decrease to the empty set, so one of them is
empty, and then `D n` is covered by `U'` and `V'`, which contradicts connectedness of `D n`. -/
private theorem isPreconnected_iInter_of_compact_t2 {Y : Type u} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] (D : ℕ → Set Y) (hD : ∀ i, IsCompact (D i))
    (hconn : ∀ i, IsPreconnected (D i)) (hdec : ∀ i, D (i + 1) ⊆ D i) :
    IsPreconnected (⋂ i, D i) := by
  have hAcl : IsClosed (⋂ i, D i) := isClosed_iInter fun i => (hD i).isClosed
  rw [isPreconnected_iff_subset_of_disjoint]
  intro U V hU hV hcov hdisj
  by_contra hcon
  rw [not_or, Set.not_subset, Set.not_subset] at hcon
  obtain ⟨⟨x, hxA, hxU⟩, ⟨y, hyA, hyV⟩⟩ := hcon
  have hF1 : IsClosed ((⋂ i, D i) ∩ Vᶜ) := hAcl.inter hV.isClosed_compl
  have hF2 : IsClosed ((⋂ i, D i) ∩ Uᶜ) := hAcl.inter hU.isClosed_compl
  have hdisjF : Disjoint ((⋂ i, D i) ∩ Vᶜ) ((⋂ i, D i) ∩ Uᶜ) := by
    rw [Set.disjoint_left]
    rintro z ⟨hzA, hzV⟩ ⟨_, hzU⟩
    rcases hcov hzA with h | h
    · exact hzU h
    · exact hzV h
  obtain ⟨U', V', hU', hV', hF1U, hF2V, hU'V'⟩ := normal_separation hF1 hF2 hdisjF
  have hKc : ∀ i, IsCompact (D i ∩ (U' ∪ V')ᶜ) := fun i =>
    (hD i).inter_right (hU'.union hV').isClosed_compl
  have hKdec : ∀ i, D (i + 1) ∩ (U' ∪ V')ᶜ ⊆ D i ∩ (U' ∪ V')ᶜ := fun i z hz =>
    ⟨hdec i hz.1, hz.2⟩
  have hKcl : ∀ i, IsClosed (D i ∩ (U' ∪ V')ᶜ) := fun i => (hKc i).isClosed
  have hex : ∃ n, D n ∩ (U' ∪ V')ᶜ = ∅ := by
    by_contra hne
    have hne' : ∀ n, D n ∩ (U' ∪ V')ᶜ ≠ ∅ := fun n h => hne ⟨n, h⟩
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun i => D i ∩ (U' ∪ V')ᶜ) hKdec (fun i => Set.ne_empty_iff_nonempty.1 (hne' i))
      (hKc 0) hKcl
    rw [mem_iInter] at hz
    have hzA : z ∈ ⋂ i, D i := mem_iInter.2 fun i => (hz i).1
    have hzN : z ∉ U' ∪ V' := (hz 0).2
    apply hzN
    by_cases hzV : z ∈ V
    · have hzU : z ∉ U := by
        intro hzU
        have hmem : z ∈ (⋂ i, D i) ∩ (U ∩ V) := ⟨hzA, hzU, hzV⟩
        rw [hdisj] at hmem
        simp at hmem
      exact Set.mem_union_right _ (hF2V ⟨hzA, hzU⟩)
    · exact Set.mem_union_left _ (hF1U ⟨hzA, hzV⟩)
  obtain ⟨n, hn⟩ := hex
  have hDcov : D n ⊆ U' ∪ V' := fun z hz => by
    by_contra h
    have hmem : z ∈ D n ∩ (U' ∪ V')ᶜ := ⟨hz, h⟩
    rw [hn] at hmem
    simp at hmem
  have hyU' : y ∈ U' := hF1U ⟨hyA, hyV⟩
  have hxV' : x ∈ V' := hF2V ⟨hxA, hxU⟩
  have hU'V'' : D n ∩ (U' ∩ V') = ∅ := by
    rw [Set.disjoint_iff_inter_eq_empty.1 hU'V', Set.inter_empty]
  rcases (isPreconnected_iff_subset_of_disjoint.1 (hconn n)) U' V' hU' hV' hDcov hU'V'' with
    h | h
  · exact Set.disjoint_left.1 hU'V' (h (mem_iInter.1 hxA n)) hxV'
  · exact Set.disjoint_left.1 hU'V' hyU' (h (mem_iInter.1 hyA n))

/-- Engelking 6.1.19. For a decreasing sequence `C 0 ⊇ C 1 ⊇ …` of subsets of a space `X`, each of which is a
continuum (as a subspace), the intersection of the sequence is again a continuum. Continua are
`IsContinuum` on the subtype `↥(C i)`. The sequence is indexed from `0`, not `1`, which is only a reindexing. -/
theorem isContinuum_iInter_of_antitone_isContinuum {X : Type u} [TopologicalSpace X] (C : ℕ → Set X)
    (hC : ∀ i, IsContinuum ↥(C i)) (hdec : ∀ i, C (i + 1) ⊆ C i) :
    IsContinuum ↥(⋂ i, C i) := by
  -- The sequence is decreasing, so every member lies in `C 0`.
  have hsub : ∀ i, C i ⊆ C 0 := fun i => antitone_nat_of_succ_le hdec (Nat.zero_le i)
  -- `C 0` is a compact Hausdorff space; everything is carried out inside it.
  obtain ⟨hT2, hcpt, -⟩ := isContinuum_iff.1 (hC 0)
  have himg : ∀ i, (Subtype.val : ↥(C 0) → X) '' (Subtype.val ⁻¹' C i) = C i := fun i => by
    rw [Subtype.image_preimage_coe, Set.inter_eq_right.2 (hsub i)]
  have hDc : ∀ i, IsCompact (Subtype.val ⁻¹' C i : Set ↥(C 0)) := by
    intro i
    obtain ⟨-, hc, -⟩ := isContinuum_iff.1 (hC i)
    apply (Topology.IsEmbedding.subtypeVal.isCompact_iff).2
    rw [himg i]
    exact isCompact_iff_compactSpace.2 hc
  have hconnD : ∀ i, IsPreconnected (Subtype.val ⁻¹' C i : Set ↥(C 0)) := by
    intro i
    have h1 : IsPreconnected (C i) :=
      isPreconnected_iff_preconnectedSpace.2 (isContinuum_iff.1 (hC i)).2.2
    have h2 : IsPreconnected ((Subtype.val : ↥(C 0) → X) '' (Subtype.val ⁻¹' C i)) := by
      rw [himg i]
      exact h1
    exact Topology.IsInducing.subtypeVal.isPreconnected_image.1 h2
  have hdecD : ∀ i, (Subtype.val ⁻¹' C (i + 1) : Set ↥(C 0)) ⊆ Subtype.val ⁻¹' C i :=
    fun i => Set.preimage_mono (hdec i)
  have hY := isPreconnected_iInter_of_compact_t2 (fun i => (Subtype.val ⁻¹' C i : Set ↥(C 0)))
    hDc hconnD hdecD
  have hSc : IsClosed (⋂ i, (Subtype.val ⁻¹' C i : Set ↥(C 0))) :=
    isClosed_iInter fun i => (hDc i).isClosed
  have hSimg : (Subtype.val : ↥(C 0) → X) '' (⋂ i, (Subtype.val ⁻¹' C i : Set ↥(C 0))) =
      ⋂ i, C i := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact mem_iInter.2 fun i => mem_iInter.1 hy i
    · intro hx
      exact ⟨⟨x, mem_iInter.1 hx 0⟩, mem_iInter.2 fun i => mem_iInter.1 hx i, rfl⟩
  have hXc : IsCompact (⋂ i, C i) := by
    rw [← hSimg]
    exact hSc.isCompact.image continuous_subtypeVal
  have hXconn : IsPreconnected (⋂ i, C i) := by
    rw [← hSimg]
    exact Topology.IsInducing.subtypeVal.isPreconnected_image.2 hY
  -- Hausdorffness of `⋂ C i` comes from an embedding into the Hausdorff space `C 0`.
  have hT2A : T2Space ↥(⋂ i, C i) := by
    have hemb : Topology.IsEmbedding
        (fun x : ↥(⋂ i, C i) => (⟨x.1, mem_iInter.1 x.2 0⟩ : ↥(C 0))) := by
      refine ⟨?_, ?_⟩
      · exact (Topology.IsInducing.subtypeVal.of_comp_iff).1 Topology.IsInducing.subtypeVal
      · intro a b h
        apply Subtype.ext
        have h' := congrArg Subtype.val h
        exact h'
    exact hemb.t2Space
  exact isContinuum_iff.2
    ⟨hT2A, isCompact_iff_compactSpace.1 hXc, isPreconnected_iff_preconnectedSpace.1 hXconn⟩

end Engelking

end I6_1_19

section I6_1_2

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.2. A space is connected if and only if it is not the union of two non-empty disjoint
closed subsets. Connected is `PreconnectedSpace` (the empty space counts as connected, as in 6.1.5). -/
theorem preconnectedSpace_iff_not_exists_disjoint_closed_cover {X : Type u} [TopologicalSpace X] :
    PreconnectedSpace X ↔
      ¬ ∃ X₁ X₂ : Set X, X₁.Nonempty ∧ X₂.Nonempty ∧ Disjoint X₁ X₂ ∧
        IsClosed X₁ ∧ IsClosed X₂ ∧ X₁ ∪ X₂ = univ := by
  rw [preconnectedSpace_iff_univ, isPreconnected_iff_subset_of_disjoint_closed]
  constructor
  · intro h ⟨X₁, X₂, ⟨x, hx⟩, ⟨y, hy⟩, hdisj, hc₁, hc₂, hcov⟩
    have hsub : univ ⊆ X₁ ∪ X₂ := by rw [hcov]
    have hinter : univ ∩ (X₁ ∩ X₂) = ∅ := by
      rw [univ_inter]
      exact Set.disjoint_iff_inter_eq_empty.mp hdisj
    rcases h X₁ X₂ hc₁ hc₂ hsub hinter with h1 | h2
    · exact Set.disjoint_left.mp hdisj (h1 (mem_univ y)) hy
    · exact Set.disjoint_left.mp hdisj hx (h2 (mem_univ x))
  · intro hnot u v hu hv hcov hinter
    by_cases hu' : univ ⊆ u
    · exact Or.inl hu'
    by_cases hv' : univ ⊆ v
    · exact Or.inr hv'
    exfalso
    obtain ⟨x, -, hxu⟩ := Set.not_subset.mp hu'
    obtain ⟨y, -, hyv⟩ := Set.not_subset.mp hv'
    have hxv : x ∈ v := (hcov (mem_univ x)).resolve_left hxu
    have hyu : y ∈ u := (hcov (mem_univ y)).resolve_right hyv
    have hdisj : Disjoint u v := by
      rw [Set.disjoint_iff_inter_eq_empty]
      simpa using hinter
    exact hnot ⟨u, v, ⟨y, hyu⟩, ⟨x, hxv⟩, hdisj, hu, hv, Set.univ_subset_iff.mp hcov⟩

end Engelking

end I6_1_2

section I6_1_20

open Set Topology
namespace Engelking

universe u v

/-- The set `Z_ρ` of the book: the threads of the system restricted to the part of the index set
below `ρ`, i.e. the points `x` with `x τ = π^ρ_τ (x ρ)` for all `τ ≤ ρ`. -/
private def zSet_I6_1_20 {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (ρ : Idx) : Set (∀ σ, X σ) :=
  {x | ∀ τ, τ ≤ ρ → S.bond ρ τ (x ρ) = x τ}

open Classical in
/-- The parametrisation of `Z_ρ` by the whole product: coordinates below `ρ` are read off from the
`ρ`-th coordinate, the others are taken as they are. -/
private noncomputable def zParam {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (ρ : Idx) (y : ∀ σ, X σ) : ∀ σ, X σ :=
  fun σ => if σ ≤ ρ then S.bond ρ σ (y ρ) else y σ

private lemma iInter_zSet_eq {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) :
    (⋂ ρ, zSet_I6_1_20 S ρ) = {x | S.IsThread x} := by
  ext x
  simp only [Set.mem_iInter, Set.mem_ofPred_eq, zSet_I6_1_20, InverseSystem.IsThread]

private lemma zSet_anti {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) {ρ τ : Idx} (h : ρ ≤ τ) :
    zSet_I6_1_20 S τ ⊆ zSet_I6_1_20 S ρ := by
  intro x hx
  have hx' : ∀ σ, σ ≤ τ → S.bond τ σ (x τ) = x σ := hx
  show ∀ σ, σ ≤ ρ → S.bond ρ σ (x ρ) = x σ
  intro σ hσ
  have hρ : S.bond τ ρ (x τ) = x ρ := hx' ρ h
  have hσ' : S.bond τ σ (x τ) = x σ := hx' σ (hσ.trans h)
  rw [← hρ, ← hσ']
  exact congrFun (S.bond_comp τ ρ σ hσ h) (x τ)

private lemma range_zParam_eq {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (ρ : Idx) :
    Set.range (zParam S ρ) = zSet_I6_1_20 S ρ := by
  ext x
  simp only [Set.mem_range, zSet_I6_1_20, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨y, rfl⟩ σ hσ
    simp [zParam, hσ, S.bond_self]
  · intro hx
    refine ⟨x, ?_⟩
    funext σ
    by_cases h : σ ≤ ρ
    · simp [zParam, h, hx σ h]
    · simp [zParam, h]

private lemma continuous_zParam {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (ρ : Idx) :
    Continuous (zParam S ρ) := by
  apply continuous_pi
  intro σ
  by_cases h : σ ≤ ρ
  · simp only [zParam, h, ite_true]
    exact (S.continuous_bond ρ σ h).comp (continuous_apply ρ)
  · simp only [zParam, h, ite_false]
    exact continuous_apply σ

private lemma isContinuum_zSet {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (hX : ∀ σ, IsContinuum (X σ))
    (ρ : Idx) : IsContinuum ↥(zSet_I6_1_20 S ρ) := by
  have hT2 : ∀ σ, T2Space (X σ) := fun σ => (isContinuum_iff.mp (hX σ)).1
  have hCpt : ∀ σ, CompactSpace (X σ) := fun σ => (isContinuum_iff.mp (hX σ)).2.1
  have hPre : ∀ σ, PreconnectedSpace (X σ) := fun σ => (isContinuum_iff.mp (hX σ)).2.2
  have : ∀ σ, T2Space (X σ) := hT2
  have : ∀ σ, CompactSpace (X σ) := hCpt
  have : ∀ σ, PreconnectedSpace (X σ) := hPre
  have hcpt : IsCompact (zSet_I6_1_20 S ρ) := by
    rw [← range_zParam_eq S ρ]
    exact isCompact_range (continuous_zParam S ρ)
  have hconn : IsPreconnected (zSet_I6_1_20 S ρ) := by
    rw [← range_zParam_eq S ρ]
    exact isPreconnected_range (continuous_zParam S ρ)
  exact isContinuum_iff.mpr
    ⟨inferInstance, isCompact_iff_compactSpace.mp hcpt, isPreconnected_iff_preconnectedSpace.mp hconn⟩

/-- Engelking 6.1.20. The limit of an inverse system of continua is a continuum: if every `X σ`
of an inverse system `S` over a preorder is a continuum, then so is `S.Limit`. -/
theorem isContinuum_limit_of_isContinuum {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (hX : ∀ σ, IsContinuum (X σ)) :
    IsContinuum S.Limit := by
  rcases isEmpty_or_nonempty Idx with hI | hI
  · -- With no indices the limit is a single point (the empty thread).
    have : Subsingleton S.Limit :=
      ⟨fun x y => Subtype.ext (funext fun σ => isEmptyElim σ)⟩
    exact isContinuum_iff.mpr ⟨inferInstance, inferInstance, inferInstance⟩
  · have hdir : ∀ ρ₁ ρ₂ : Idx, ∃ ρ₃ : Idx, zSet_I6_1_20 S ρ₃ ⊆ zSet_I6_1_20 S ρ₁ ∩ zSet_I6_1_20 S ρ₂ := by
      intro ρ₁ ρ₂
      obtain ⟨τ, h1, h2⟩ := S.directed ρ₁ ρ₂
      exact ⟨τ, Set.subset_inter (zSet_anti S h1) (zSet_anti S h2)⟩
    have hcont := isContinuum_iInter_of_directed_superset (zSet_I6_1_20 S)
      (fun ρ => isContinuum_zSet S hX ρ) hdir
    rw [iInter_zSet_eq S] at hcont
    exact hcont

end Engelking

end I6_1_20

section I6_1_21

open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.1.21. The component of a point `x` in a Cartesian product `∏ X s` is the Cartesian
product `∏ C s` of the components `C s` of the coordinates `x s` in the factors `X s`. -/
theorem connectedComponent_pi_eq_pi {S : Type u} {X : S → Type v} [∀ s, TopologicalSpace (X s)]
    (x : ∀ s, X s) :
    connectedComponent x = Set.pi univ (fun s => connectedComponent (x s)) := by
  apply Set.Subset.antisymm
  · -- The component `C` of `x` is mapped by each projection into the component of `x s`,
    -- since a continuous image of a connected set through `x` stays in one component.
    intro y hy
    rw [Set.mem_univ_pi]
    intro s
    exact (continuous_apply s).mapsTo_connectedComponent x hy
  · -- The product of the components `C s` is connected (Theorem 6.1.15) and contains `x`,
    -- so it lies in the component of `x`.
    have hconn : IsPreconnected (Set.pi univ (fun s => connectedComponent (x s))) :=
      isPreconnected_univ_pi (fun s => isPreconnected_connectedComponent)
    have hx : x ∈ Set.pi univ (fun s => connectedComponent (x s)) := by
      rw [Set.mem_univ_pi]
      intro s
      exact mem_connectedComponent
    exact hconn.subset_connectedComponent hx

end Engelking

end I6_1_21

section I6_1_22

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.22. For every point `x` of a topological space `X`, the connected component of `x`
is contained in the quasi-component of `x`. -/
theorem connectedComponent_subset_quasiComponent_of_point {X : Type u} [TopologicalSpace X]
    (x : X) :
    connectedComponent x ⊆ quasiComponent x := by
  intro y hy
  rw [mem_quasiComponent]
  intro F hF hxF
  -- Let `C` be the component of `x` and `F` a closed-and-open set containing `x`.
  -- The pieces `C ∩ F` and `C \ F` are separated, and cover the connected set `C`.
  set C := connectedComponent x with hCdef
  have hxC : x ∈ C := mem_connectedComponent
  have hFclosed : IsClosed F := hF.isClosed
  have hFopen : IsOpen F := hF.isOpen
  have hsep : AreSeparated (C ∩ F) (C \ F) := by
    constructor
    · -- `closure (C \ F)` lies in the closed set `Fᶜ`, so it misses `C ∩ F`.
      rw [Set.eq_empty_iff_forall_notMem]
      rintro z ⟨hz1, hz2⟩
      have hsub : closure (C \ F) ⊆ Fᶜ :=
        closure_minimal (fun _ hw => hw.2) hFopen.isClosed_compl
      exact hsub hz2 hz1.2
    · -- `closure (C ∩ F)` lies in the closed set `F`, so it misses `C \ F`.
      rw [Set.eq_empty_iff_forall_notMem]
      rintro z ⟨hz1, hz2⟩
      have hsub : closure (C ∩ F) ⊆ F :=
        closure_minimal Set.inter_subset_right hFclosed
      exact hz2.2 (hsub hz1)
  have hcov : C = (C ∩ F) ∪ (C \ F) := (Set.inter_union_sdiff C F).symm
  rcases (isPreconnected_iff_of_areSeparated_union C).mp
      (isPreconnected_connectedComponent (x := x)) (C ∩ F) (C \ F) hsep hcov with h | h
  · -- `x` lies in `C ∩ F`, so this piece is nonempty.
    have hmem : x ∈ C ∩ F := ⟨hxC, hxF⟩
    simp [h] at hmem
  · -- Hence `C \ F` is empty, so every point of `C` lies in `F`.
    by_contra hyF
    have hmem : y ∈ C \ F := ⟨hy, hyF⟩
    simp [h] at hmem

end Engelking

end I6_1_22

section I6_1_23

open Set Topology
namespace Engelking

universe u

/-- Key step of 6.1.23: if the quasi-component `Q` of `x` is covered by two open sets `u`, `v`
with `x ∈ u` and no point of `Q` lying in both, then `Q` misses `v`. This is the book's argument:
the two pieces of `Q` are closed and disjoint, so normality and the finite reduction (3.1.5)
give a clopen set `F ⊇ Q` inside `U ∪ V`, and `U ∩ F` is a clopen set containing `x`. -/
private theorem quasiComponent_disjoint_piece {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (x : X) (u v : Set X) (hu : IsOpen u) (hv : IsOpen v)
    (hcov : quasiComponent x ⊆ u ∪ v) (hxu : x ∈ u)
    (hdisj : quasiComponent x ∩ (u ∩ v) = ∅) :
    ∀ y ∈ quasiComponent x, y ∉ v := by
  have : T2Space X := hX.1
  have : CompactSpace X := hX.2
  have hQc : IsClosed (quasiComponent x) := isClosed_quasiComponent x
  have hxQ : x ∈ quasiComponent x := mem_quasiComponent_self x
  have hxv : x ∉ v := fun hxv =>
    (Set.eq_empty_iff_forall_notMem.1 hdisj) x ⟨hxQ, hxu, hxv⟩
  -- The two pieces of the quasi-component: closed, disjoint, and covering it.
  have hX1 : IsClosed (quasiComponent x ∩ vᶜ) := hQc.inter hv.isClosed_compl
  have hX2 : IsClosed (quasiComponent x ∩ uᶜ) := hQc.inter hu.isClosed_compl
  have hdisj12 : Disjoint (quasiComponent x ∩ vᶜ) (quasiComponent x ∩ uᶜ) := by
    rw [Set.disjoint_left]
    rintro y ⟨_, hyv⟩ ⟨hyQ, hyu⟩
    rcases hcov hyQ with h | h
    · exact hyu h
    · exact hyv h
  -- Normality gives disjoint open sets `U ⊇ X₁` and `V ⊇ X₂`.
  obtain ⟨U, V, hUo, hVo, hX1U, hX2V, hUV⟩ := normal_separation hX1 hX2 hdisj12
  -- Hence `Q ⊆ U ∪ V`.
  have hQUV : quasiComponent x ⊆ U ∪ V := by
    intro y hy
    by_cases hyv : y ∈ v
    · by_cases hyu : y ∈ u
      · exact absurd ⟨hy, hyu, hyv⟩ (Set.eq_empty_iff_forall_notMem.1 hdisj y)
      · exact Or.inr (hX2V ⟨hy, hyu⟩)
    · exact Or.inl (hX1U ⟨hy, hyv⟩)
  -- Corollary 3.1.5: finitely many clopen sets containing `x` have intersection inside `U ∪ V`.
  have hinter : (⋂ s : {F : Set X // IsClopen F ∧ x ∈ F}, s.1) ⊆ U ∪ V := by
    intro y hy
    apply hQUV
    rw [mem_quasiComponent]
    intro F hF hxF
    exact mem_iInter.1 hy ⟨F, hF, hxF⟩
  obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace (hUo.union hVo) hX
    (fun s : {F : Set X // IsClopen F ∧ x ∈ F} => s.1) (fun s => s.2.1.isClosed) hinter
  have hFcl : IsClopen (⋂ s ∈ T, s.1) :=
    isClopen_biInter_finset (f := fun s : {F : Set X // IsClopen F ∧ x ∈ F} => s.1)
      (fun s _ => s.2.1)
  have hxF : x ∈ ⋂ s ∈ T, s.1 := mem_iInter₂.2 fun s _ => s.2.2
  generalize hFdef : (⋂ s ∈ T, s.1) = F at hFcl hxF hT
  -- `U ∩ F` is clopen: it equals `F ∩ V ᶜ` because `F ⊆ U ∪ V` and `U ∩ V = ∅`.
  have hWeq : U ∩ F = F ∩ Vᶜ := by
    ext y
    constructor
    · rintro ⟨hyU, hyF⟩
      exact ⟨hyF, fun hyV => Set.disjoint_left.1 hUV hyU hyV⟩
    · rintro ⟨hyF, hyV⟩
      rcases hT hyF with h | h
      · exact ⟨h, hyF⟩
      · exact absurd h hyV
  have hWclopen : IsClopen (U ∩ F) := by
    constructor
    · rw [hWeq]
      exact hFcl.isClosed.inter hVo.isClosed_compl
    · exact hUo.inter hFcl.isOpen
  have hxW : x ∈ U ∩ F := ⟨hX1U ⟨hxQ, hxv⟩, hxF⟩
  have hQW : quasiComponent x ⊆ U ∩ F := fun y hy =>
    (mem_quasiComponent.1 hy) (U ∩ F) hWclopen hxW
  -- Conclude: a point of `Q` in `V` would lie in `X₂ ⊆ U ∩ V = ∅`.
  intro y hy hyv
  by_cases hyu : y ∈ u
  · exact (Set.eq_empty_iff_forall_notMem.1 hdisj) y ⟨hy, hyu, hyv⟩
  · have hyV : y ∈ V := hX2V ⟨hy, hyu⟩
    have hyU : y ∈ U := (hQW hy).1
    exact Set.disjoint_left.1 hUV hyU hyV

/-- Engelking 6.1.23. In a compact space, the component of a point coincides with its
quasi-component. Compactness is Engelking's `IsCompactSpace` (Hausdorff and quasi-compact). -/
theorem connectedComponent_eq_quasiComponent_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (x : X) :
    connectedComponent x = quasiComponent x := by
  refine Subset.antisymm (connectedComponent_subset_quasiComponent_of_point x) ?_
  -- By 6.1.22 it suffices that the quasi-component is preconnected: then it lies in the component.
  have hpre : IsPreconnected (quasiComponent x) := by
    rw [isPreconnected_iff_subset_of_disjoint]
    intro u v hu hv hcov hdisj
    by_cases hxu : x ∈ u
    · left
      intro y hy
      rcases hcov hy with h | h
      · exact h
      · exact absurd h (quasiComponent_disjoint_piece hX x u v hu hv hcov hxu hdisj y hy)
    · have hxv : x ∈ v := (hcov (mem_quasiComponent_self x)).resolve_left hxu
      have hcov' : quasiComponent x ⊆ v ∪ u := fun y hy => by
        rcases hcov hy with h | h
        · exact Or.inr h
        · exact Or.inl h
      have hdisj' : quasiComponent x ∩ (v ∩ u) = ∅ := by
        rw [Set.inter_comm v u]
        exact hdisj
      right
      intro y hy
      rcases hcov hy with h | h
      · exact absurd h (quasiComponent_disjoint_piece hX x v u hv hu hcov' hxv hdisj' y hy)
      · exact h
  exact hpre.subset_connectedComponent (mem_quasiComponent_self x)

end Engelking

end I6_1_23

section I6_1_24

open Set Topology Filter
namespace Engelking

universe u

/-! ### Helpers

`seg i` is the segment `[0,1] × {1/i}`. Both spaces of the item (`example624Set` and
`example624ReplacedSet`) contain every segment, and every other point of them lies on the line `y = 0`.
The helpers are stated for an arbitrary set `S` with these two properties. -/

private noncomputable def seg (i : ℕ+) : Set (ℝ × ℝ) := Icc (0 : ℝ) 1 ×ˢ {1 / (i : ℝ)}

private lemma mem_seg {i : ℕ+} {r : ℝ × ℝ} :
    r ∈ seg i ↔ r.1 ∈ Icc (0 : ℝ) 1 ∧ r.2 = 1 / (i : ℝ) := by
  simp [seg]

private lemma isClosed_seg (i : ℕ+) : IsClosed (seg i) :=
  isClosed_Icc.prod isClosed_singleton

private lemma isPreconnected_seg (i : ℕ+) : IsPreconnected (seg i) :=
  isPreconnected_Icc.prod isPreconnected_singleton

private lemma one_div_pos_nat (i : ℕ+) : (0 : ℝ) < 1 / (i : ℝ) :=
  one_div_pos.2 (Nat.cast_pos.mpr i.pos)

private lemma succPNat_cast (n : ℕ) : ((n.succPNat : ℕ+) : ℝ) = (n : ℝ) + 1 := by
  simp [Nat.succPNat_coe]

private lemma exists_nat_of_pnat (j : ℕ+) : ∃ n : ℕ, (j : ℝ) = (n : ℝ) + 1 :=
  ⟨j.natPred, by exact_mod_cast (PNat.natPred_add_one j).symm⟩

/-- The window `(1/(i+1), 1/i + 1/(i(i+1)))` contains `1/j` only when `j = i`. -/
private lemma idx_eq_of_window (i j : ℕ+)
    (h1 : 1 / ((i : ℝ) + 1) < 1 / (j : ℝ))
    (h2 : 1 / (j : ℝ) < 1 / (i : ℝ) + 1 / ((i : ℝ) * ((i : ℝ) + 1))) : j = i := by
  have hi : (0 : ℝ) < (i : ℝ) := Nat.cast_pos.mpr i.pos
  have hj : (0 : ℝ) < (j : ℝ) := Nat.cast_pos.mpr j.pos
  have hjle : (j : ℝ) < (i : ℝ) + 1 := (one_div_lt_one_div (by positivity) hj).1 h1
  have hjle' : (j : ℕ) ≤ (i : ℕ) := by
    have : (j : ℕ) < (i : ℕ) + 1 := by exact_mod_cast hjle
    omega
  rcases lt_or_eq_of_le hjle' with hlt | heq
  · exfalso
    have hlt' : (j : ℝ) + 1 ≤ (i : ℝ) := by
      have : (j : ℕ) + 1 ≤ (i : ℕ) := hlt
      exact_mod_cast this
    have hsum : 1 / (i : ℝ) + 1 / ((i : ℝ) * ((i : ℝ) + 1))
        = ((i : ℝ) + 2) / ((i : ℝ) * ((i : ℝ) + 1)) := by
      have hi' : (i : ℝ) ≠ 0 := hi.ne'
      have hi1 : (i : ℝ) + 1 ≠ 0 := by positivity
      field_simp
      ring
    have hle : ((i : ℝ) + 2) / ((i : ℝ) * ((i : ℝ) + 1)) ≤ 1 / (j : ℝ) := by
      rw [div_le_div_iff₀ (mul_pos hi (by linarith)) hj]
      nlinarith [mul_le_mul_of_nonneg_left hlt' hi.le]
    linarith
  · exact PNat.coe_injective heq

/-- The segment `I_i` is clopen in any `S` whose points have the shape of the item's spaces. -/
private lemma seg_isClopen (S : Set (ℝ × ℝ))
    (hcov : ∀ r ∈ S, r.1 ∈ Icc (0 : ℝ) 1 ∧ (r.2 = 0 ∨ ∃ j : ℕ+, r.2 = 1 / (j : ℝ)))
    (i : ℕ+) : IsClopen (Subtype.val ⁻¹' seg i : Set S) := by
  have hiR : (0 : ℝ) < (i : ℝ) := Nat.cast_pos.mpr i.pos
  have hlo : (0 : ℝ) < 1 / ((i : ℝ) + 1) := one_div_pos.2 (by linarith)
  have hpos : (0 : ℝ) < 1 / ((i : ℝ) * ((i : ℝ) + 1)) :=
    one_div_pos.2 (mul_pos hiR (by linarith))
  have hlt : 1 / ((i : ℝ) + 1) < 1 / (i : ℝ) := one_div_lt_one_div_of_lt hiR (by linarith)
  have hwin : 1 / (i : ℝ) < 1 / (i : ℝ) + 1 / ((i : ℝ) * ((i : ℝ) + 1)) := by linarith
  have hset : (Subtype.val ⁻¹' seg i : Set S) =
      Subtype.val ⁻¹' (Prod.snd ⁻¹' Ioo (1 / ((i : ℝ) + 1))
        (1 / (i : ℝ) + 1 / ((i : ℝ) * ((i : ℝ) + 1)))) := by
    ext r
    constructor
    · intro hr
      have hr' : (r : ℝ × ℝ) ∈ seg i := hr
      have h2 := (mem_seg.1 hr').2
      show (r : ℝ × ℝ).2 ∈ Ioo _ _
      rw [mem_Ioo, h2]
      exact ⟨hlt, hwin⟩
    · intro hr
      have hr' : (r : ℝ × ℝ).2 ∈ Ioo (1 / ((i : ℝ) + 1))
          (1 / (i : ℝ) + 1 / ((i : ℝ) * ((i : ℝ) + 1))) := hr
      rw [mem_Ioo] at hr'
      obtain ⟨hlo', hhi'⟩ := hr'
      rcases (hcov (r : ℝ × ℝ) r.property).2 with h0 | ⟨j, hj⟩
      · exfalso
        rw [h0] at hlo'
        linarith
      · rw [hj] at hlo' hhi'
        have hji : j = i := idx_eq_of_window i j hlo' hhi'
        subst hji
        exact mem_seg.2 ⟨(hcov (r : ℝ × ℝ) r.property).1, hj⟩
  unfold IsClopen
  refine ⟨(isClosed_seg i).preimage continuous_subtypeVal, ?_⟩
  rw [hset]
  exact IsOpen.preimage continuous_subtypeVal (IsOpen.preimage continuous_snd isOpen_Ioo)

private lemma seg_preconnected_sub (S : Set (ℝ × ℝ)) (i : ℕ+) (hi : seg i ⊆ S) :
    IsPreconnected (Subtype.val ⁻¹' seg i : Set S) := by
  rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
    inter_eq_right.2 hi]
  exact isPreconnected_seg i

/-- The component of a point of a segment is the whole segment (inside the subspace). -/
private lemma seg_component (S : Set (ℝ × ℝ))
    (hcov : ∀ r ∈ S, r.1 ∈ Icc (0 : ℝ) 1 ∧ (r.2 = 0 ∨ ∃ j : ℕ+, r.2 = 1 / (j : ℝ)))
    (i : ℕ+) (hi : seg i ⊆ S) (p : S) (hp : (p : ℝ × ℝ) ∈ seg i) :
    connectedComponent p = Subtype.val ⁻¹' seg i := by
  apply Subset.antisymm
  · exact (seg_isClopen S hcov i).connectedComponent_subset hp
  · exact (seg_preconnected_sub S i hi).subset_connectedComponent hp

/-- A point of the component of a point on the line `y = 0` also lies on `y = 0`. -/
private lemma snd_zero_of_mem_comp (S : Set (ℝ × ℝ))
    (hcov : ∀ r ∈ S, r.1 ∈ Icc (0 : ℝ) 1 ∧ (r.2 = 0 ∨ ∃ j : ℕ+, r.2 = 1 / (j : ℝ)))
    (x q : S) (hx : (x : ℝ × ℝ).2 = 0) (hq : q ∈ connectedComponent x) :
    (q : ℝ × ℝ).2 = 0 := by
  rcases (hcov (q : ℝ × ℝ) q.property).2 with h0 | ⟨i, hi⟩
  · exact h0
  · exfalso
    have hqi : (q : ℝ × ℝ) ∈ seg i := mem_seg.2 ⟨(hcov (q : ℝ × ℝ) q.property).1, hi⟩
    have hxC : x ∈ connectedComponent q := by
      rw [← connectedComponent_eq hq]
      exact mem_connectedComponent
    have hxF : (x : ℝ × ℝ) ∈ seg i :=
      (seg_isClopen S hcov i).connectedComponent_subset hqi hxC
    have h2 := (mem_seg.1 hxF).2
    rw [hx] at h2
    linarith [one_div_pos_nat i]

/-- Components of points on the line `y = 0` are separated by the line `x = 1/2`. -/
private lemma sep_of_comp (S : Set (ℝ × ℝ))
    (hcov : ∀ r ∈ S, r.1 ∈ Icc (0 : ℝ) 1 ∧ (r.2 = 0 ∨ ∃ j : ℕ+, r.2 = 1 / (j : ℝ)))
    (hmid : ∀ r ∈ S, r.2 = 0 → r.1 ≠ 1 / 2)
    (x : S) (hx : (x : ℝ × ℝ).2 = 0) (q : S) (hq : q ∈ connectedComponent x) :
    ((q : ℝ × ℝ).1 < 1 / 2 ↔ (x : ℝ × ℝ).1 < 1 / 2) := by
  have hU : IsOpen {r : S | (r : ℝ × ℝ).1 < 1 / 2} :=
    isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const
  have hV : IsOpen {r : S | 1 / 2 < (r : ℝ × ℝ).1} :=
    isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)
  have hdisj : Disjoint {r : S | (r : ℝ × ℝ).1 < 1 / 2} {r : S | 1 / 2 < (r : ℝ × ℝ).1} := by
    rw [Set.disjoint_left]
    intro r h1 h2
    have h1' : (r : ℝ × ℝ).1 < 1 / 2 := h1
    have h2' : 1 / 2 < (r : ℝ × ℝ).1 := h2
    exact lt_asymm h1' h2'
  have hcover : connectedComponent x ⊆
      {r : S | (r : ℝ × ℝ).1 < 1 / 2} ∪ {r : S | 1 / 2 < (r : ℝ × ℝ).1} := by
    intro r hr
    have h0 := snd_zero_of_mem_comp S hcov x r hx hr
    rcases lt_or_gt_of_ne (hmid (r : ℝ × ℝ) r.property h0) with h | h
    · exact Or.inl h
    · exact Or.inr h
  have hxC : x ∈ connectedComponent x := mem_connectedComponent
  rcases (isPreconnected_connectedComponent (x := x)).subset_or_subset hU hV hdisj hcover with
    hsub | hsub
  · have hxU : (x : ℝ × ℝ).1 < 1 / 2 := hsub hxC
    exact ⟨fun _ => hxU, fun _ => hsub hq⟩
  · have hxV : 1 / 2 < (x : ℝ × ℝ).1 := hsub hxC
    have hqV : 1 / 2 < (q : ℝ × ℝ).1 := hsub hq
    exact ⟨fun h => (lt_asymm h hqV).elim, fun h => (lt_asymm h hxV).elim⟩

/-- Every clopen set containing `x = (0,0)` contains `y = (1,0)`: it contains the segments `I_{n+1}`
for large `n`, hence their limit `y`. -/
private lemma quasi_bottom (S : Set (ℝ × ℝ)) (hseg : ∀ i : ℕ+, seg i ⊆ S)
    (x y : S) (hx : (x : ℝ × ℝ) = (0, 0)) (hy : (y : ℝ × ℝ) = (1, 0))
    (F : Set S) (hF : IsClopen F) (hxF : x ∈ F) : y ∈ F := by
  have hu_mem : ∀ n : ℕ, ((0 : ℝ), 1 / ((n : ℝ) + 1)) ∈ S := fun n =>
    hseg n.succPNat (mem_seg.2 ⟨⟨le_refl _, zero_le_one⟩, by rw [succPNat_cast]⟩)
  have hv_mem : ∀ n : ℕ, ((1 : ℝ), 1 / ((n : ℝ) + 1)) ∈ S := fun n =>
    hseg n.succPNat (mem_seg.2 ⟨⟨zero_le_one, le_refl _⟩, by rw [succPNat_cast]⟩)
  let u : ℕ → S := fun n => ⟨((0 : ℝ), 1 / ((n : ℝ) + 1)), hu_mem n⟩
  let v : ℕ → S := fun n => ⟨((1 : ℝ), 1 / ((n : ℝ) + 1)), hv_mem n⟩
  have hu : Tendsto u atTop (𝓝 x) := by
    rw [tendsto_subtype_rng, hx]
    exact Tendsto.prodMk_nhds tendsto_const_nhds
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  have hv : Tendsto v atTop (𝓝 y) := by
    rw [tendsto_subtype_rng, hy]
    exact Tendsto.prodMk_nhds tendsto_const_nhds
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  have hkey : ∀ n : ℕ, u n ∈ F → v n ∈ F := by
    intro n hn
    have hT := seg_preconnected_sub S n.succPNat (hseg n.succPNat)
    have hun : ((u n : S) : ℝ × ℝ) ∈ seg n.succPNat :=
      mem_seg.2 ⟨⟨le_refl _, zero_le_one⟩, by rw [succPNat_cast]⟩
    have hsub := hT.subset_isClopen hF ⟨u n, hun, hn⟩
    have hvn : ((v n : S) : ℝ × ℝ) ∈ seg n.succPNat :=
      mem_seg.2 ⟨⟨zero_le_one, le_refl _⟩, by rw [succPNat_cast]⟩
    exact hsub hvn
  have hev : ∀ᶠ n in atTop, u n ∈ F := hu.eventually (hF.2.mem_nhds hxF)
  exact hF.1.mem_of_tendsto hv (hev.mono fun n hn => hkey n hn)

/-! ### The space `example624Set` -/

private lemma hseg_X : ∀ i : ℕ+, seg i ⊆ example624Set := by
  intro i
  unfold example624Set
  exact (subset_iUnion (fun j : ℕ+ => seg j) i).trans subset_union_left

private lemma hcov_X : ∀ r ∈ example624Set,
    r.1 ∈ Icc (0 : ℝ) 1 ∧ (r.2 = 0 ∨ ∃ j : ℕ+, r.2 = 1 / (j : ℝ)) := by
  intro r hr
  unfold example624Set at hr
  rcases hr with hr | hr
  · obtain ⟨j, hm1, hm2⟩ := mem_iUnion.1 hr
    exact ⟨hm1, Or.inr ⟨j, hm2⟩⟩
  · rcases hr with rfl | rfl
    · exact ⟨⟨le_refl _, zero_le_one⟩, Or.inl rfl⟩
    · exact ⟨⟨zero_le_one, le_refl _⟩, Or.inl rfl⟩

private lemma bottom_X : ∀ r ∈ example624Set, r.2 = 0 →
    r = ((0 : ℝ), (0 : ℝ)) ∨ r = ((1 : ℝ), (0 : ℝ)) := by
  intro r hr h0
  unfold example624Set at hr
  rcases hr with hr | hr
  · exfalso
    obtain ⟨j, _, hm2⟩ := mem_iUnion.1 hr
    have h3 : r.2 = 1 / (j : ℝ) := hm2
    linarith [one_div_pos_nat j]
  · rcases hr with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr rfl

private lemma hmid_X : ∀ r ∈ example624Set, r.2 = 0 → r.1 ≠ 1 / 2 := by
  intro r hr h0 h1
  rcases bottom_X r hr h0 with h | h <;> rw [h] at h1 <;> norm_num at h1

/-- Engelking 6.1.24. For each `i : ℕ+`, every point of the segment `[0,1] × {1/i}` that lies in the
space `example624Set` has as its component the whole of that segment, viewed inside the subspace. -/
theorem connectedComponent_example624_segment (i : ℕ+) (p : ↥example624Set)
    (hp : (p : ℝ × ℝ) ∈ Icc (0 : ℝ) 1 ×ˢ {1 / (i : ℝ)}) :
    connectedComponent p = Subtype.val ⁻¹' (Icc (0 : ℝ) 1 ×ˢ {1 / (i : ℝ)}) :=
  seg_component example624Set hcov_X i (hseg_X i) p hp

/-- Engelking 6.1.24. The point `p₀ = (0,0)` of the space `example624Set` is its own component. -/
theorem connectedComponent_example624_p0 (p : ↥example624Set) (hp : (p : ℝ × ℝ) = (0, 0)) :
    connectedComponent p = {p} := by
  apply Subset.antisymm
  · intro q hq
    have h0 : (q : ℝ × ℝ).2 = 0 :=
      snd_zero_of_mem_comp example624Set hcov_X p q (by simp [hp]) hq
    have hsep := sep_of_comp example624Set hcov_X hmid_X p (by simp [hp]) q hq
    have hp1 : (p : ℝ × ℝ).1 < 1 / 2 := by rw [hp]; norm_num
    have hq1 : (q : ℝ × ℝ).1 < 1 / 2 := hsep.2 hp1
    rcases bottom_X q q.property h0 with hq' | hq'
    · rw [mem_singleton_iff]
      exact Subtype.ext (hq'.trans hp.symm)
    · exfalso
      rw [hq'] at hq1
      norm_num at hq1
  · exact singleton_subset_iff.2 mem_connectedComponent

/-- Engelking 6.1.24. The point `p₁ = (1,0)` of the space `example624Set` is its own component. -/
theorem connectedComponent_example624_p1 (p : ↥example624Set) (hp : (p : ℝ × ℝ) = (1, 0)) :
    connectedComponent p = {p} := by
  apply Subset.antisymm
  · intro q hq
    have h0 : (q : ℝ × ℝ).2 = 0 :=
      snd_zero_of_mem_comp example624Set hcov_X p q (by simp [hp]) hq
    have hsep := sep_of_comp example624Set hcov_X hmid_X p (by simp [hp]) q hq
    have hp1 : ¬ (p : ℝ × ℝ).1 < 1 / 2 := by rw [hp]; norm_num
    rcases bottom_X q q.property h0 with hq' | hq'
    · exfalso
      have hq1 : (q : ℝ × ℝ).1 < 1 / 2 := by rw [hq']; norm_num
      exact hp1 (hsep.1 hq1)
    · rw [mem_singleton_iff]
      exact Subtype.ext (hq'.trans hp.symm)
  · exact singleton_subset_iff.2 mem_connectedComponent

private lemma cc_p0_eq (p : ↥example624Set) (hp : (p : ℝ × ℝ) = (0, 0)) :
    connectedComponent p = Subtype.val ⁻¹' {((0 : ℝ), (0 : ℝ))} := by
  rw [connectedComponent_example624_p0 p hp]
  ext q
  simp only [mem_singleton_iff, mem_preimage]
  constructor
  · rintro rfl
    exact hp
  · intro h
    exact Subtype.ext (h.trans hp.symm)

private lemma cc_p1_eq (p : ↥example624Set) (hp : (p : ℝ × ℝ) = (1, 0)) :
    connectedComponent p = Subtype.val ⁻¹' {((1 : ℝ), (0 : ℝ))} := by
  rw [connectedComponent_example624_p1 p hp]
  ext q
  simp only [mem_singleton_iff, mem_preimage]
  constructor
  · rintro rfl
    exact hp
  · intro h
    exact Subtype.ext (h.trans hp.symm)

/-- Engelking 6.1.24. The components of the space `example624Set` are exactly the segments
`[0,1] × {1/i}` (`i : ℕ+`) and the two singletons `{p₀}` and `{p₁}`, each taken inside the subspace. -/
theorem range_connectedComponent_example624 :
    Set.range (fun p : ↥example624Set => connectedComponent p) =
      Set.range (fun i : ℕ+ => Subtype.val ⁻¹' (Icc (0 : ℝ) 1 ×ˢ {1 / (i : ℝ)})) ∪
        {Subtype.val ⁻¹' {((0 : ℝ), (0 : ℝ))}, Subtype.val ⁻¹' {((1 : ℝ), (0 : ℝ))}} := by
  ext C
  simp only [mem_union, mem_range, mem_insert_iff, mem_singleton_iff]
  constructor
  · rintro ⟨p, rfl⟩
    by_cases h0 : (p : ℝ × ℝ).2 = 0
    · rcases bottom_X p p.property h0 with hp | hp
      · exact Or.inr (Or.inl (cc_p0_eq p hp))
      · exact Or.inr (Or.inr (cc_p1_eq p hp))
    · obtain ⟨i, hi⟩ := (hcov_X p p.property).2.resolve_left h0
      exact Or.inl ⟨i, (seg_component example624Set hcov_X i (hseg_X i) p
        (mem_seg.2 ⟨(hcov_X p p.property).1, hi⟩)).symm⟩
  · have hX0 : ((0 : ℝ), (0 : ℝ)) ∈ example624Set := by
      unfold example624Set
      exact Or.inr (mem_insert _ _)
    have hX1 : ((1 : ℝ), (0 : ℝ)) ∈ example624Set := by
      unfold example624Set
      exact Or.inr (mem_insert_of_mem _ (mem_singleton _))
    rintro (⟨i, rfl⟩ | rfl | rfl)
    · have hmem : ((0 : ℝ), 1 / (i : ℝ)) ∈ seg i :=
        mem_seg.2 ⟨⟨le_refl _, zero_le_one⟩, rfl⟩
      let pt : ↥example624Set := ⟨((0 : ℝ), 1 / (i : ℝ)), hseg_X i hmem⟩
      exact ⟨pt, seg_component example624Set hcov_X i (hseg_X i) pt hmem⟩
    · exact ⟨⟨((0 : ℝ), (0 : ℝ)), hX0⟩, cc_p0_eq _ rfl⟩
    · exact ⟨⟨((1 : ℝ), (0 : ℝ)), hX1⟩, cc_p1_eq _ rfl⟩

/-- Engelking 6.1.24. In the space `example624Set`, the quasi-component of the point `p₀ = (0,0)`
is the two-point set `{p₀, p₁}`, where `p₁ = (1,0)`. -/
theorem quasiComponent_example624_p0 (p : ↥example624Set) (hp : (p : ℝ × ℝ) = (0, 0)) :
    quasiComponent p = {q : ↥example624Set | (q : ℝ × ℝ) = (0, 0) ∨ (q : ℝ × ℝ) = (1, 0)} := by
  ext q
  constructor
  · intro hq
    by_cases h0 : (q : ℝ × ℝ).2 = 0
    · exact bottom_X q q.property h0
    · exfalso
      obtain ⟨j, hj⟩ := (hcov_X q q.property).2.resolve_left h0
      have hqj : (q : ℝ × ℝ) ∈ seg j := mem_seg.2 ⟨(hcov_X q q.property).1, hj⟩
      have hpF : p ∈ (Subtype.val ⁻¹' seg j : Set ↥example624Set)ᶜ := by
        intro hp'
        have hp'' : (p : ℝ × ℝ) ∈ seg j := hp'
        have h2 := (mem_seg.1 hp'').2
        rw [hp] at h2
        have h3 : (0 : ℝ) = 1 / (j : ℝ) := h2
        linarith [one_div_pos_nat j]
      have hcontra := mem_quasiComponent.1 hq _ (seg_isClopen example624Set hcov_X j).compl hpF
      exact hcontra hqj
  · intro h
    refine mem_quasiComponent.2 fun F hF hpF => ?_
    rcases h with h | h
    · have hqp : q = p := Subtype.ext (h.trans hp.symm)
      rw [hqp]
      exact hpF
    · exact quasi_bottom example624Set hseg_X p q hp h F hF hpF

/-! ### The replaced space `example624ReplacedSet` -/

/-- Engelking 6.1.24, closing remark: the space obtained by replacing the points `p₀` and `p₁` by the intervals
`[0,1/2) × {0}` and `(1/2,1] × {0}` (the transcription had `[0,1/2]`; corrected against the scan, D4). -/
noncomputable def example624ReplacedSet : Set (ℝ × ℝ) :=
  (Ico (0 : ℝ) (1 / 2) ×ˢ {(0 : ℝ)}) ∪ (Ioc (1 / 2 : ℝ) 1 ×ˢ {(0 : ℝ)}) ∪
    (⋃ i : ℕ+, Icc (0 : ℝ) 1 ×ˢ {1 / (i : ℝ)})

private lemma hseg_R : ∀ i : ℕ+, seg i ⊆ example624ReplacedSet := by
  intro i
  unfold example624ReplacedSet
  exact (subset_iUnion (fun j : ℕ+ => seg j) i).trans subset_union_right

private lemma hcov_R : ∀ r ∈ example624ReplacedSet,
    r.1 ∈ Icc (0 : ℝ) 1 ∧ (r.2 = 0 ∨ ∃ j : ℕ+, r.2 = 1 / (j : ℝ)) := by
  intro r hr
  unfold example624ReplacedSet at hr
  rcases hr with (hr | hr) | hr
  · obtain ⟨⟨h1a, h1b⟩, h2⟩ := hr
    exact ⟨⟨h1a, by linarith⟩, Or.inl h2⟩
  · obtain ⟨⟨h1a, h1b⟩, h2⟩ := hr
    exact ⟨⟨by linarith, h1b⟩, Or.inl h2⟩
  · obtain ⟨j, hm1, hm2⟩ := mem_iUnion.1 hr
    exact ⟨hm1, Or.inr ⟨j, hm2⟩⟩

private lemma hmid_R : ∀ r ∈ example624ReplacedSet, r.2 = 0 → r.1 ≠ 1 / 2 := by
  intro r hr h0 h1
  unfold example624ReplacedSet at hr
  rcases hr with (hr | hr) | hr
  · obtain ⟨⟨_, h1b⟩, _⟩ := hr
    linarith
  · obtain ⟨⟨h1a, _⟩, _⟩ := hr
    linarith
  · obtain ⟨j, _, hm2⟩ := mem_iUnion.1 hr
    have h3 : r.2 = 1 / (j : ℝ) := hm2
    linarith [one_div_pos_nat j]

private lemma replaced_eq :
    example624ReplacedSet =
      {((1 : ℝ) / 2, (0 : ℝ))}ᶜ ∩
        (Icc (0 : ℝ) 1 ×ˢ insert (0 : ℝ) (Set.range (fun n : ℕ => 1 / ((n : ℝ) + 1)))) := by
  ext r
  constructor
  · intro hr
    have hcR := hcov_R r hr
    refine ⟨?_, hcR.1, ?_⟩
    · intro h
      rw [mem_singleton_iff] at h
      exact hmid_R r hr (by rw [h]) (by rw [h])
    · rcases hcR.2 with h0 | ⟨j, hj⟩
      · exact Or.inl h0
      · obtain ⟨n, hn⟩ := exists_nat_of_pnat j
        exact Or.inr ⟨n, by rw [hj, hn]⟩
  · rintro ⟨hU, hr1, hr2⟩
    rcases hr2 with h0 | ⟨n, hn⟩
    · have hne : r.1 ≠ 1 / 2 := by
        intro h1
        apply hU
        rw [mem_singleton_iff]
        exact Prod.ext h1 h0
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · exact Or.inl (Or.inl ⟨⟨hr1.1, hlt⟩, h0⟩)
      · exact Or.inl (Or.inr ⟨⟨hgt, hr1.2⟩, h0⟩)
    · exact Or.inr (mem_iUnion.2 ⟨n.succPNat, mem_seg.2 ⟨hr1, by rw [succPNat_cast]; exact hn.symm⟩⟩)

/-- Engelking 6.1.24, closing remark: the replaced space is locally compact. -/
theorem locallyCompactSpace_example624_replaced :
    LocallyCompactSpace ↥example624ReplacedSet := by
  have hT : IsClosed (insert (0 : ℝ) (Set.range (fun n : ℕ => 1 / ((n : ℝ) + 1)))) :=
    (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).isCompact_insert_range.isClosed
  have hZ : IsClosed (Icc (0 : ℝ) 1 ×ˢ insert (0 : ℝ) (Set.range (fun n : ℕ => 1 / ((n : ℝ) + 1)))) :=
    isClosed_Icc.prod hT
  have hloc : IsLocallyClosed example624ReplacedSet :=
    ⟨_, _, isOpen_compl_singleton, hZ, replaced_eq⟩
  exact hloc.locallyCompactSpace

/-- Engelking 6.1.24, closing remark ("with similar properties"): in the replaced space, too, components and
quasi-components differ. The quasi-component of `(0,0)` contains `(1,0)`, but the component of `(0,0)` does not. -/
theorem example624Replaced_quasiComponent_ne_component (p q : ↥example624ReplacedSet)
    (hp : (p : ℝ × ℝ) = (0, 0)) (hq : (q : ℝ × ℝ) = (1, 0)) :
    q ∈ quasiComponent p ∧ q ∉ connectedComponent p := by
  refine ⟨mem_quasiComponent.2 fun F hF hpF =>
    quasi_bottom example624ReplacedSet hseg_R p q hp hq F hF hpF, fun hmem => ?_⟩
  have hsep := sep_of_comp example624ReplacedSet hcov_R hmid_R p (by simp [hp]) q hmem
  rw [hp, hq] at hsep
  norm_num at hsep

end Engelking

end I6_1_24

section I6_1_25

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.25. Let `A` be a closed, non-empty, proper subset of a continuum `X`. Then every
component of the subspace `A` meets the boundary `Fr A` of `A` in `X`. -/
theorem component_inter_frontier_nonempty {X : Type u} [TopologicalSpace X] (hX : IsContinuum X)
    {A : Set X} (hA : IsClosed A) (hne : A.Nonempty) (hproper : A ≠ univ) :
    ∀ C ∈ Set.range (fun x : ↥A => connectedComponent x),
      ((Subtype.val '' C) ∩ frontier A).Nonempty := by
  -- Non-emptiness of `A` is already witnessed by the point `x`, so `hne` is not needed.
  have _hAne := hne
  rintro C ⟨x, rfl⟩
  obtain ⟨hT2, hCS, hPC⟩ := isContinuum_iff.1 hX
  -- `A` is compact, so the subspace `A` is a compact space in Engelking's sense.
  have hAc : IsCompact A := hA.isCompact
  have : CompactSpace A := isCompact_iff_compactSpace.1 hAc
  have hAE : Engelking.IsCompactSpace A := ⟨inferInstance, inferInstance⟩
  -- By 6.1.23 in the compact space `A`, the component of `x` is its quasi-component.
  have hQ := connectedComponent_eq_quasiComponent_of_isCompactSpace hAE x
  by_contra hcon
  -- No point of the component of `x` lies in the frontier of `A`.
  have hdisj : ∀ y ∈ quasiComponent x, (y : X) ∉ frontier A := by
    intro y hy hfr
    rw [← hQ] at hy
    exact hcon ⟨(y : X), ⟨y, hy, rfl⟩, hfr⟩
  -- The frontier, viewed inside `A`, is closed and hence compact.
  have hFc : IsClosed (Subtype.val ⁻¹' frontier A : Set A) :=
    isClosed_frontier.preimage continuous_subtypeVal
  -- The clopen sets of `A` containing `x` have intersection quasi-component, which misses
  -- the frontier; compactness gives a single clopen set `K ∋ x` missing the frontier.
  have hsub : (⋂ s : {F : Set A // IsClopen F ∧ x ∈ F}, s.1) ⊆
      (Subtype.val ⁻¹' frontier A : Set A)ᶜ := by
    intro y hy hyF
    exact hdisj y (mem_quasiComponent.2 fun F hF hxF => mem_iInter.1 hy ⟨F, hF, hxF⟩) hyF
  obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace hFc.isOpen_compl hAE
    (fun s : {F : Set A // IsClopen F ∧ x ∈ F} => s.1) (fun s => s.2.1.isClosed) hsub
  have hKc : IsClopen (⋂ s ∈ T, s.1) :=
    isClopen_biInter_finset (f := fun s : {F : Set A // IsClopen F ∧ x ∈ F} => s.1)
      (fun s _ => s.2.1)
  have hxK : x ∈ ⋂ s ∈ T, s.1 := mem_iInter₂.2 fun s _ => s.2.2
  generalize hKdef : (⋂ s ∈ T, s.1) = K at hKc hxK hT
  -- `K` is open in `A`: `K = O ∩ A` for some open `O ⊆ X`.
  obtain ⟨O, hO, hOK⟩ := isOpen_induced_iff.1 hKc.isOpen
  -- Points of `K` avoid the frontier, so they lie in the interior of `A`.
  have himg : Subtype.val '' K = O ∩ interior A := by
    ext z
    constructor
    · rintro ⟨y, hy, rfl⟩
      have hyO : (y : X) ∈ O := by
        rw [← hOK] at hy
        exact hy
      have hyI : (y : X) ∈ interior A := by
        by_contra h
        have hyF : (y : X) ∈ frontier A := by
          rw [hA.frontier_eq]
          exact ⟨y.2, h⟩
        exact hT hy hyF
      exact ⟨hyO, hyI⟩
    · rintro ⟨hzO, hzI⟩
      have hzA : z ∈ A := interior_subset hzI
      have hmem : (⟨z, hzA⟩ : A) ∈ K := by
        rw [← hOK]
        exact hzO
      exact ⟨⟨z, hzA⟩, hmem, rfl⟩
  -- The image of `K` in `X` is compact, hence closed; it is open by the display above.
  have hWc : IsClopen (Subtype.val '' K : Set X) := by
    constructor
    · exact (hKc.isClosed.isCompact.image continuous_subtypeVal).isClosed
    · rw [himg]
      exact hO.inter isOpen_interior
  -- `X` is connected and the image is non-empty (it contains `x`), so it is all of `X`.
  have hW : Subtype.val '' K = univ := by
    rcases isClopen_iff.1 hWc with h | h
    · exact absurd (mem_image_of_mem Subtype.val hxK) (by rw [h]; exact notMem_empty _)
    · exact h
  have hAu : A = univ := by
    apply eq_univ_of_forall
    intro z
    have hz : z ∈ Subtype.val '' K := by
      rw [hW]
      exact mem_univ z
    obtain ⟨y, _, rfl⟩ := hz
    exact y.2
  exact hproper hAu

end Engelking

end I6_1_25

section I6_1_26

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.26. Let `Z` be a continuum covered by a sequence `X 0, X 1, …` of pairwise disjoint closed
sets, at least two of which are non-empty. Then for every index `i` there is a continuum `C ⊆ Z` with
`C ∩ X i = ∅` such that at least two of the sets `C ∩ X j` are non-empty. -/
theorem exists_continuum_avoiding_piece_meeting_two_pieces {Z : Type u} [TopologicalSpace Z]
    (hZ : IsContinuum Z) (X : ℕ → Set Z) (hclosed : ∀ n, IsClosed (X n))
    (hdisj : Pairwise fun m n => Disjoint (X m) (X n))
    (hcover : ⋃ n, X n = univ)
    (hnonempty : ∃ m n, m ≠ n ∧ (X m).Nonempty ∧ (X n).Nonempty) :
    ∀ i : ℕ, ∃ C : Set Z, IsContinuum ↥C ∧ C ∩ X i = ∅ ∧
      ∃ j k, j ≠ k ∧ (C ∩ X j).Nonempty ∧ (C ∩ X k).Nonempty := by
  -- Pass to Mathlib's classes: Z is Hausdorff, compact and connected.
  obtain ⟨hT2, hCS, hPC⟩ := isContinuum_iff.1 hZ
  intro i
  by_cases hXi : (X i).Nonempty
  · -- Pick `j ≠ i` with `X j` non-empty; it exists since two pieces are non-empty.
    obtain ⟨j, hji, hXj⟩ : ∃ j, j ≠ i ∧ (X j).Nonempty := by
      obtain ⟨m, n, hmn, hm, hn⟩ := hnonempty
      by_cases h : m = i
      · exact ⟨n, fun e => hmn (h.trans e.symm), hn⟩
      · exact ⟨m, h, hm⟩
    -- `X i` and `X j` are disjoint closed sets in the compact Hausdorff (hence normal) space `Z`.
    have hdij : Disjoint (X i) (X j) := hdisj (Ne.symm hji)
    obtain ⟨U, V, hUo, hVo, hUi, hVj, hUV⟩ := normal_separation (hclosed i) (hclosed j) hdij
    -- The closure of `V` misses `U`, since `U` is open and disjoint from `V`.
    have hdisjUA : Disjoint U (closure V) := hUV.closure_right hUo
    obtain ⟨a, ha⟩ := hXi
    obtain ⟨x, hx⟩ := hXj
    -- `A = cl V` is closed, non-empty and proper (it misses the point `a` of `X i`).
    have hA : IsClosed (closure V) := isClosed_closure
    have hne : (closure V).Nonempty := ⟨x, subset_closure (hVj hx)⟩
    have hproper : closure V ≠ univ := by
      intro h
      have haA : a ∈ closure V := by
        rw [h]
        exact mem_univ a
      exact Set.disjoint_left.1 hdisjUA (hUi ha) haA
    -- The component of `x` in the subspace `cl V`, viewed inside `Z`.
    have hAc : IsCompact (closure V) := hA.isCompact
    have : CompactSpace ↥(closure V) := isCompact_iff_compactSpace.1 hAc
    let xA : ↥(closure V) := ⟨x, subset_closure (hVj hx)⟩
    let C : Set Z := Subtype.val '' connectedComponent xA
    -- `C` is a continuum: the component is closed in the compact space `cl V`, and its image is
    -- compact and connected.
    have hCcomp : IsCompact C := (isClosed_connectedComponent (x := xA)).isCompact.image
      continuous_subtypeVal
    have hCconn : IsPreconnected C := isPreconnected_connectedComponent.image _
      continuous_subtypeVal.continuousOn
    have hCcont : IsContinuum ↥C := by
      refine isContinuum_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hCcomp,
        isPreconnected_iff_preconnectedSpace.1 hCconn⟩
    -- `C` misses `X i`, because `C ⊆ cl V` and `cl V` misses `U ⊇ X i`.
    have hCXi : C ∩ X i = ∅ := by
      rw [Set.eq_empty_iff_forall_notMem]
      rintro y ⟨⟨p, _, rfl⟩, hyi⟩
      exact Set.disjoint_left.1 hdisjUA (hUi hyi) p.2
    -- `C` meets `X j`, at the point `x`.
    have hxC : x ∈ C := ⟨xA, mem_connectedComponent, rfl⟩
    -- By 6.1.25 the component `C` meets the frontier of `cl V` in `Z`.
    have hfr : ((Subtype.val '' connectedComponent xA) ∩ frontier (closure V)).Nonempty :=
      component_inter_frontier_nonempty hZ hA hne hproper (connectedComponent xA) ⟨xA, rfl⟩
    obtain ⟨p, hpC, hpFr⟩ := hfr
    -- The frontier point `p` lies in some piece `X k`.
    have hpU : p ∈ ⋃ n, X n := by
      rw [hcover]
      exact mem_univ p
    obtain ⟨k, hk⟩ := Set.mem_iUnion.1 hpU
    -- Such a `k` differs from `j`: `X j ⊆ V` lies in the interior of `cl V`, which misses the frontier.
    have hkj : k ≠ j := by
      intro e
      rw [e] at hk
      exact hpFr.2 (interior_maximal subset_closure hVo (hVj hk))
    refine ⟨C, hCcont, hCXi, j, k, Ne.symm hkj, ⟨x, hxC, hx⟩, ⟨p, hpC, hk⟩⟩
  · -- If `X i` is empty, take `C = Z`.
    have hXe : X i = ∅ := Set.not_nonempty_iff_eq_empty.1 hXi
    refine ⟨univ, ?_, ?_, ?_⟩
    · exact isContinuum_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_univ,
        isPreconnected_iff_preconnectedSpace.1 isPreconnected_univ⟩
    · rw [hXe, Set.inter_empty]
    · obtain ⟨m, n, hmn, hm, hn⟩ := hnonempty
      exact ⟨m, n, hmn, by rw [univ_inter]; exact hm, by rw [univ_inter]; exact hn⟩

end Engelking

end I6_1_26

section I6_1_27

open Set Topology
namespace Engelking

universe u

/-- A continuum of a subspace `D` is a continuum of the ambient space (its image in `X`). -/
private theorem isContinuum_image_val {X : Type u} [TopologicalSpace X] [T2Space X] {D : Set X}
    {C : Set ↥D} (hC : IsContinuum ↥C) : IsContinuum ↥(Subtype.val '' C) := by
  obtain ⟨_, hCc, hPc⟩ := isContinuum_iff.1 hC
  have hcomp : IsCompact (Subtype.val '' C) :=
    (isCompact_iff_compactSpace.2 hCc).image continuous_subtypeVal
  have hconn : IsPreconnected (Subtype.val '' C) :=
    (isPreconnected_iff_preconnectedSpace.2 hPc).image _ continuous_subtypeVal.continuousOn
  exact isContinuum_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcomp,
    isPreconnected_iff_preconnectedSpace.1 hconn⟩

/-- One step of the book's argument: from a continuum `D` meeting two of the pieces, Lemma 6.1.26
gives a smaller continuum `D'` that misses the piece with index `i` and still meets two pieces. -/
private theorem exists_step_I6_1_27 {X : Type u} [TopologicalSpace X] [T2Space X] (A : ℕ → Set X)
    (hcover : ⋃ i, A i = univ) (hdisj : ∀ i j, i ≠ j → Disjoint (A i) (A j))
    (hclosed : ∀ i, IsClosed (A i)) (D : Set X)
    (hD : IsContinuum ↥D ∧ ∃ j k, j ≠ k ∧ (D ∩ A j).Nonempty ∧ (D ∩ A k).Nonempty) (i : ℕ) :
    ∃ D' : Set X, (IsContinuum ↥D' ∧ ∃ j k, j ≠ k ∧ (D' ∩ A j).Nonempty ∧ (D' ∩ A k).Nonempty) ∧
      D' ⊆ D ∧ D' ∩ A i = ∅ := by
  obtain ⟨hZ, j, k, hjk, ⟨p, hpD, hpj⟩, ⟨q, hqD, hqk⟩⟩ := hD
  have hcl' : ∀ n, IsClosed (Subtype.val ⁻¹' A n : Set ↥D) := fun n =>
    (hclosed n).preimage continuous_subtypeVal
  have hdisj' : Pairwise fun m n =>
      Disjoint (Subtype.val ⁻¹' A m : Set ↥D) (Subtype.val ⁻¹' A n : Set ↥D) :=
    fun m n hmn => (hdisj m n hmn).preimage Subtype.val
  have hcover' : ⋃ n, (Subtype.val ⁻¹' A n : Set ↥D) = univ := by
    rw [← preimage_iUnion, hcover, preimage_univ]
  have hnon' : ∃ m n, m ≠ n ∧ (Subtype.val ⁻¹' A m : Set ↥D).Nonempty ∧
      (Subtype.val ⁻¹' A n : Set ↥D).Nonempty :=
    ⟨j, k, hjk, ⟨⟨p, hpD⟩, hpj⟩, ⟨⟨q, hqD⟩, hqk⟩⟩
  obtain ⟨C, hCc, hCi, j', k', hj'k', ⟨c1, hc1C, hc1⟩, ⟨c2, hc2C, hc2⟩⟩ :=
    exists_continuum_avoiding_piece_meeting_two_pieces hZ (fun n => Subtype.val ⁻¹' A n) hcl'
      hdisj' hcover' hnon' i
  refine ⟨Subtype.val '' C, ⟨isContinuum_image_val hCc, j', k', hj'k',
    ⟨c1.1, ⟨c1, hc1C, rfl⟩, hc1⟩, ⟨c2.1, ⟨c2, hc2C, rfl⟩, hc2⟩⟩, ?_, ?_⟩
  · rintro _ ⟨c, _, rfl⟩
    exact c.2
  · refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro x ⟨⟨c, hcC, rfl⟩, hxA⟩
    exact (Set.eq_empty_iff_forall_notMem.1 hCi) c ⟨hcC, hxA⟩

/-- Engelking 6.1.27 (the Sierpiński theorem). If a continuum `X` is covered by countably many
pairwise disjoint closed sets `A 0, A 1, …` (indexed by `ℕ`, so the book's `i = 1, 2, …` is shifted
to start at `0`), then at most one of these sets is non-empty. -/
theorem at_most_one_nonempty_of_countable_disjoint_closed_cover {X : Type u} [TopologicalSpace X]
    (hX : IsContinuum X) (A : ℕ → Set X)
    (hcover : ⋃ i, A i = univ)
    (hdisj : ∀ i j, i ≠ j → Disjoint (A i) (A j))
    (hclosed : ∀ i, IsClosed (A i)) :
    ∀ i j, (A i).Nonempty → (A j).Nonempty → i = j := by
  intro i j hi hj
  by_contra hij
  obtain ⟨hT2, hXc, hXp⟩ := isContinuum_iff.1 hX
  -- The whole space is a continuum meeting two pieces.
  have hunivC : IsContinuum ↥(univ : Set X) :=
    isContinuum_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_univ,
      isPreconnected_iff_preconnectedSpace.1 isPreconnected_univ⟩
  have hinit : IsContinuum ↥(univ : Set X) ∧
      ∃ j' k', j' ≠ k' ∧ (univ ∩ A j').Nonempty ∧ (univ ∩ A k').Nonempty :=
    ⟨hunivC, i, j, hij, by rwa [univ_inter], by rwa [univ_inter]⟩
  classical
  -- The book's decreasing sequence, built by recursion. If the current set is not as required,
  -- the choice is irrelevant and we just use `univ`.
  let next : ℕ → Set X → Set X := fun n D =>
    if h : (IsContinuum ↥D ∧ ∃ j k, j ≠ k ∧ (D ∩ A j).Nonempty ∧ (D ∩ A k).Nonempty) then
      Classical.choose (exists_step_I6_1_27 A hcover hdisj hclosed D h n)
    else univ
  obtain ⟨seq, hseq0, hseqS⟩ : ∃ seq : ℕ → Set X, seq 0 = univ ∧
      ∀ n, seq (n + 1) = next n (seq n) :=
    ⟨fun n => Nat.rec (motive := fun _ => Set X) univ (fun k D => next k D) n, rfl, fun n => rfl⟩
  have hspec : ∀ n (D : Set X)
      (h : IsContinuum ↥D ∧ ∃ j k, j ≠ k ∧ (D ∩ A j).Nonempty ∧ (D ∩ A k).Nonempty),
      (IsContinuum ↥(next n D) ∧ ∃ j k, j ≠ k ∧ ((next n D) ∩ A j).Nonempty ∧
        ((next n D) ∩ A k).Nonempty) ∧ next n D ⊆ D ∧ next n D ∩ A n = ∅ := by
    intro n D h
    have hnext : next n D = Classical.choose (exists_step_I6_1_27 A hcover hdisj hclosed D h n) := by
      simp [next, h]
    rw [hnext]
    exact Classical.choose_spec (exists_step_I6_1_27 A hcover hdisj hclosed D h n)
  have hP : ∀ n, (IsContinuum ↥(seq n) ∧ ∃ j k, j ≠ k ∧ (seq n ∩ A j).Nonempty ∧
      (seq n ∩ A k).Nonempty) := by
    intro n
    induction n with
    | zero => rw [hseq0]; exact hinit
    | succ n ih => rw [hseqS]; exact (hspec n (seq n) ih).1
  have hsub : ∀ n, seq (n + 1) ⊆ seq n := by
    intro n
    rw [hseqS]
    exact (hspec n (seq n) (hP n)).2.1
  have hsepn : ∀ n, seq (n + 1) ∩ A n = ∅ := by
    intro n
    rw [hseqS]
    exact (hspec n (seq n) (hP n)).2.2
  have hcompact : ∀ n, IsCompact (seq n) := fun n =>
    isCompact_iff_compactSpace.2 (isContinuum_iff.1 (hP n).1).2.1
  have hnonemp : ∀ n, (seq n).Nonempty := by
    intro n
    obtain ⟨_, j', k', _, ⟨x, hx⟩, _⟩ := hP n
    exact ⟨x, hx.1⟩
  have hclosedseq : ∀ n, IsClosed (seq n) := fun n => (hcompact n).isClosed
  obtain ⟨x, hx⟩ :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed seq hsub hnonemp
      (hcompact 0) hclosedseq
  have hxU : x ∈ ⋃ m, A m := by
    rw [hcover]
    exact mem_univ x
  obtain ⟨m, hm⟩ := mem_iUnion.1 hxU
  have hx' : x ∈ seq (m + 1) := mem_iInter.1 hx (m + 1)
  exact (Set.eq_empty_iff_forall_notMem.1 (hsepn m)) x ⟨hx', hm⟩

end Engelking

end I6_1_27

section I6_1_28

open Set Topology
namespace Engelking

universe u v

/-- Helper for 6.1.28 (the case of the book's proof where the target is connected): if a quotient
mapping has all fibres connected and its target is connected, then its domain is connected.
The argument: a clopen subset of the domain is a union of fibres, so its image is clopen in the
target. -/
private theorem preconnectedSpace_of_quotient_fibres {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hq : IsQuotientMap f)
    (hfib : ∀ y : Y, IsPreconnected (f ⁻¹' {y})) (hY : PreconnectedSpace Y) :
    PreconnectedSpace X := by
  rw [preconnectedSpace_iff_clopen]
  intro U hU
  -- `U` is saturated: each fibre meeting `U` is connected and clopen in `X`, so lies in `U`.
  have hsat : f ⁻¹' (f '' U) = U := by
    ext x
    constructor
    · rintro ⟨y, hy, hyx⟩
      have hyfib : y ∈ f ⁻¹' {f x} := Set.mem_preimage.2 (Set.mem_singleton_iff.2 hyx)
      have hsub := (hfib (f x)).subset_isClopen hU ⟨y, hyfib, hy⟩
      exact hsub (Set.mem_preimage.2 (Set.mem_singleton (f x)))
    · intro hx
      exact ⟨x, hx, rfl⟩
  have hopen : IsOpen (f '' U) :=
    hq.isCoinducing.isOpen_preimage.1 (by rw [hsat]; exact hU.isOpen)
  have hclosed : IsClosed (f '' U) :=
    hq.isCoinducing.isClosed_preimage.1 (by rw [hsat]; exact hU.isClosed)
  rcases (preconnectedSpace_iff_clopen.1 hY) (f '' U) ⟨hclosed, hopen⟩ with h | h
  · left
    rw [← hsat, h, Set.preimage_empty]
  · right
    rw [← hsat, h, Set.preimage_univ]

/-- Engelking 6.1.28. Let `f` be a monotone quotient mapping. If `C` is a connected subset of the
target which is closed or open, then the preimage `f ⁻¹' C` is connected. -/
theorem isPreconnected_preimage_of_isMonotoneQuotientMapping
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsMonotoneQuotientMapping f)
    {C : Set Y} (hC : IsPreconnected C) (hCcl : IsClosed C ∨ IsOpen C) :
    IsPreconnected (f ⁻¹' C) := by
  obtain ⟨⟨_, hfib⟩, hq⟩ := hf
  -- By 2.4.15, the restriction `f⁻¹(C) → C` is again a quotient mapping. Its fibres are fibres
  -- of `f` (viewed inside `f⁻¹(C)`), hence connected.
  have hg : IsQuotientMapping (C.restrictPreimage f) :=
    isQuotientMapping_restrictPreimage_of_isClosed_or_isOpen f hq C hCcl
  have hgq : IsQuotientMap (C.restrictPreimage f) := (isQuotientMapping_iff.1 hg).2
  have hgfib : ∀ b : ↥C, IsPreconnected ((C.restrictPreimage f) ⁻¹' {b}) := by
    intro b
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    have himg : Subtype.val '' ((C.restrictPreimage f) ⁻¹' {b}) = f ⁻¹' {(b : Y)} := by
      ext x
      constructor
      · rintro ⟨⟨x', hx'⟩, hmem, rfl⟩
        have h1 : f x' = b.1 := congrArg Subtype.val (Set.mem_singleton_iff.1 hmem)
        exact Set.mem_preimage.2 (Set.mem_singleton_iff.2 h1)
      · intro hx
        have hfx : f x = b.1 := hx
        have hxC : x ∈ f ⁻¹' C := by
          rw [Set.mem_preimage, hfx]
          exact b.2
        refine ⟨⟨x, hxC⟩, ?_, rfl⟩
        exact Set.mem_preimage.2 (Set.mem_singleton_iff.2 (Subtype.ext hfx))
    rw [himg]
    exact hfib b.1
  have hYc : PreconnectedSpace ↥C := isPreconnected_iff_preconnectedSpace.1 hC
  have hX : PreconnectedSpace ↥(f ⁻¹' C) :=
    preconnectedSpace_of_quotient_fibres hgq hgfib hYc
  exact isPreconnected_iff_preconnectedSpace.2 hX

end Engelking

end I6_1_28

section I6_1_29

open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.1.29. A monotone surjection that is either a closed or an open mapping pulls back every
connected subset of the target to a connected subset of the source. -/
theorem isPreconnected_preimage_of_isMonotoneMapping_surjective_closed_or_open
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsMonotoneMapping f) (hsurj : Function.Surjective f)
    (hcl : IsClosedMapping f ∨ IsOpenMapping f)
    {C : Set Y} (hC : IsPreconnected C) :
    IsPreconnected (f ⁻¹' C) := by
  -- Following the book: restrict `f` to `f⁻¹(C) → C`. This restriction is again closed or open
  -- (2.1.4), monotone and onto, hence a monotone quotient mapping. Its target `C` is connected,
  -- so 6.1.28 with the whole target gives connectedness of its domain `f⁻¹(C)`.
  obtain ⟨hcont, hfib⟩ := hf
  set g : f ⁻¹' C → C := Set.MapsTo.restrict f (f ⁻¹' C) C (Set.mapsTo_preimage f C)
  -- The restriction is closed or open, and continuous.
  have hgcl : IsClosedMapping g ∨ IsOpenMapping g := by
    rcases hcl with h | h
    · exact Or.inl (isClosedMapping_restrict_preimage_of_isClosedMapping h C)
    · exact Or.inr (isOpenMapping_restrict_preimage_of_isOpenMapping h C)
  have hgcont : Continuous g := by
    rcases hgcl with h | h <;> exact h.1
  -- Surjectivity of the restriction.
  have hgsurj : Function.Surjective g := by
    intro b
    obtain ⟨x, hfx⟩ := hsurj (b : Y)
    have hxC : x ∈ f ⁻¹' C := by
      rw [Set.mem_preimage, hfx]
      exact b.2
    exact ⟨⟨x, hxC⟩, Subtype.ext hfx⟩
  -- The restriction is a quotient mapping.
  have hgq : IsQuotientMap g := by
    rcases hgcl with h | h
    · exact IsClosedMap.isQuotientMap h.2 hgcont hgsurj
    · exact IsOpenMap.isQuotientMap h.2 hgcont hgsurj
  -- Its fibres are fibres of `f`, hence connected.
  have hgfib : ∀ b : ↥C, IsPreconnected (g ⁻¹' {b}) := by
    intro b
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    have himg : Subtype.val '' (g ⁻¹' {b}) = f ⁻¹' {(b : Y)} := by
      ext x
      constructor
      · rintro ⟨⟨x', hx'⟩, hmem, rfl⟩
        have h1 : f x' = b.1 := congrArg Subtype.val (Set.mem_singleton_iff.1 hmem)
        exact Set.mem_preimage.2 (Set.mem_singleton_iff.2 h1)
      · intro hx
        have hfx : f x = b.1 := hx
        have hxC : x ∈ f ⁻¹' C := by
          rw [Set.mem_preimage, hfx]
          exact b.2
        refine ⟨⟨x, hxC⟩, ?_, rfl⟩
        exact Set.mem_preimage.2 (Set.mem_singleton_iff.2 (Subtype.ext hfx))
    rw [himg]
    exact hfib b.1
  have hgmq : IsMonotoneQuotientMapping g :=
    ⟨⟨hgcont, hgfib⟩, isQuotientMapping_iff.2 ⟨hgcont, hgq⟩⟩
  -- The target `C` is connected, so `univ` is a connected subset of it.
  have hYc : PreconnectedSpace ↥C := isPreconnected_iff_preconnectedSpace.1 hC
  have hu : IsPreconnected (univ : Set ↥C) := isPreconnected_univ
  have hpre : IsPreconnected (g ⁻¹' (univ : Set ↥C)) :=
    isPreconnected_preimage_of_isMonotoneQuotientMapping hgmq hu (Or.inl isClosed_univ)
  rw [Set.preimage_univ] at hpre
  have hX : PreconnectedSpace ↥(f ⁻¹' C) := preconnectedSpace_iff_univ.2 hpre
  exact isPreconnected_iff_preconnectedSpace.2 hX

end Engelking

end I6_1_29

section I6_1_4

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.4. A connected Tychonoff space with at least two points has cardinality at least
the continuum `𝔠`. -/
theorem continuum_le_mk_of_preconnected_tychonoff {X : Type u} [TopologicalSpace X]
    (hT : IsTychonoff X) (hc : PreconnectedSpace X) (h2 : ∃ x₁ x₂ : X, x₁ ≠ x₂) :
    Cardinal.continuum ≤ Cardinal.mk X := by
  obtain ⟨x₁, x₂, hne⟩ := h2
  have : T1Space X := hT.1
  -- a Tychonoff function separating the two points
  obtain ⟨f, hf, hf0, hf1⟩ := hT.2 x₁ {x₂} isClosed_singleton (by simpa using hne)
  have h1 : f x₂ = 1 := hf1 x₂ (mem_singleton x₂)
  -- the composite with the inclusion into `ℝ` is continuous and its range is connected
  set g : X → ℝ := fun x => ((f x : unitInterval) : ℝ) with hg_def
  have hg : Continuous g := continuous_subtypeVal.comp hf
  have hrange : IsPreconnected (Set.range g) := isPreconnected_range hg
  have h0mem : (0 : ℝ) ∈ Set.range g := ⟨x₁, by simp [hg_def, hf0]⟩
  have h1mem : (1 : ℝ) ∈ Set.range g := ⟨x₂, by simp [hg_def, h1]⟩
  have hIcc : Icc (0 : ℝ) 1 ⊆ Set.range g := hrange.Icc_subset h0mem h1mem
  -- hence `f` is surjective onto the unit interval
  have hsurj : Function.Surjective (fun x => f x) := by
    intro u
    obtain ⟨y, hy⟩ := hIcc u.2
    refine ⟨y, Subtype.ext ?_⟩
    exact hy
  have hle := Cardinal.lift_mk_le_lift_mk_of_surjective hsurj
  have key : Cardinal.continuum.{u} = Cardinal.lift.{u} (Cardinal.mk unitInterval) := by
    rw [Cardinal.mk_unitInterval, Cardinal.lift_continuum]
  rw [key]
  exact hle.trans (le_of_eq (Cardinal.lift_id' _))

end Engelking

end I6_1_4

section I6_1_5

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.5. A discrete space with at least two points is not connected. -/
theorem not_preconnectedSpace_of_discrete {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (hX : ∃ x y : X, x ≠ y) : ¬ PreconnectedSpace X := by
  intro hp
  obtain ⟨x, y, hxy⟩ := hX
  -- the identity map into the discrete space `X` is continuous, hence constant on a connected space
  have hc := (continuous_id (X := X)).isConst_of_preconnectedSpace
  exact hxy (hc x y)

/-- A small open-set criterion for the Sorgenfrey line: a set is open as soon as each of its points
has a half-open neighbourhood `[x, q)` (`q` rational) inside it. Points are read as reals. -/
private theorem isOpen_sorgenfreyLine_of_local (U : Set SorgenfreyLine)
    (h : ∀ x : ℝ, x ∈ U → ∃ q : ℚ, x < (q : ℝ) ∧ Set.Ico x (q : ℝ) ⊆ U) : IsOpen U := by
  refine (isOpen_sorgenfreyLine_iff U).2 ⟨{V | V ∈ sorgenfreyBase ∧ V ⊆ U}, fun V hV => hV.1,
    Set.Subset.antisymm ?_ ?_⟩
  · intro x hx
    obtain ⟨q, hxq, hsub⟩ := h x hx
    exact ⟨Set.Ico x (q : ℝ), ⟨⟨x, q, hxq, rfl⟩, hsub⟩, ⟨le_rfl, hxq⟩⟩
  · rintro _ ⟨V, hV, hxV⟩
    exact hV.2 hxV

/-- Engelking 6.1.5. The Sorgenfrey line is not connected. -/
theorem not_preconnectedSpace_sorgenfreyLine : ¬ PreconnectedSpace SorgenfreyLine := by
  intro hp
  -- the half-line `[0, ∞)` is clopen in the Sorgenfrey line
  let S : Set SorgenfreyLine := {x : ℝ | 0 ≤ x}
  have hcl : IsClosed S := by
    rw [← isOpen_compl_iff]
    apply isOpen_sorgenfreyLine_of_local
    intro x hx
    have hx' : ¬ (0 : ℝ) ≤ x := hx
    refine ⟨0, by simpa using not_le.1 hx', fun y hy => ?_⟩
    have hy0 : y < 0 := by simpa using hy.2
    show ¬ (0 : ℝ) ≤ y
    exact not_le.2 hy0
  have hop : IsOpen S := by
    apply isOpen_sorgenfreyLine_of_local
    intro x hx
    have hx' : (0 : ℝ) ≤ x := hx
    obtain ⟨q, hq⟩ := exists_rat_gt x
    exact ⟨q, hq, fun y hy => le_trans hx' hy.1⟩
  rcases preconnectedSpace_iff_clopen.1 hp S ⟨hcl, hop⟩ with h | h
  · have hm : (0 : ℝ) ∈ S := le_refl (0 : ℝ)
    rw [h] at hm
    exact hm
  · have hm : (-1 : ℝ) ∈ S := by rw [h]; exact Set.mem_univ _
    have hm' : (0 : ℝ) ≤ -1 := hm
    norm_num at hm'

/-- Engelking 6.1.5. The real line is connected. -/
theorem preconnectedSpace_real : PreconnectedSpace ℝ := inferInstance

/-- Engelking 6.1.5. Every open interval of the real line, with its natural topology, is connected. -/
theorem preconnectedSpace_Ioo_real (a b : ℝ) : PreconnectedSpace ↥(Set.Ioo a b) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioo

/-- Engelking 6.1.5. Every closed interval of the real line, with its natural topology, is connected. -/
theorem preconnectedSpace_Icc_real (a b : ℝ) : PreconnectedSpace ↥(Set.Icc a b) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Icc

/-- Engelking 6.1.5. Every half-open interval `[a, b)` of the real line is connected. -/
theorem preconnectedSpace_Ico_real (a b : ℝ) : PreconnectedSpace ↥(Set.Ico a b) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ico

/-- Engelking 6.1.5. Every half-open interval `(a, b]` of the real line is connected. -/
theorem preconnectedSpace_Ioc_real (a b : ℝ) : PreconnectedSpace ↥(Set.Ioc a b) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioc

/-- Engelking 6.1.5. Every unbounded interval `(a, ∞)` of the real line is connected. -/
theorem preconnectedSpace_Ioi_real (a : ℝ) : PreconnectedSpace ↥(Set.Ioi a) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioi

/-- Engelking 6.1.5. Every unbounded interval `[a, ∞)` of the real line is connected. -/
theorem preconnectedSpace_Ici_real (a : ℝ) : PreconnectedSpace ↥(Set.Ici a) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ici

/-- Engelking 6.1.5. Every unbounded interval `(-∞, b)` of the real line is connected. -/
theorem preconnectedSpace_Iio_real (b : ℝ) : PreconnectedSpace ↥(Set.Iio b) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Iio

/-- Engelking 6.1.5. Every unbounded interval `(-∞, b]` of the real line is connected. -/
theorem preconnectedSpace_Iic_real (b : ℝ) : PreconnectedSpace ↥(Set.Iic b) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Iic

/-- Engelking 6.1.5. The empty space is connected. -/
theorem preconnectedSpace_of_isEmpty {X : Type u} [TopologicalSpace X] [IsEmpty X] :
    PreconnectedSpace X :=
  ⟨Set.Subsingleton.isPreconnected (by intro a _ _ _; exact isEmptyElim a)⟩

/-- Engelking 6.1.5. A one-point space is connected. -/
theorem preconnectedSpace_of_unique {X : Type u} [TopologicalSpace X] [Unique X] :
    PreconnectedSpace X :=
  ⟨Set.Subsingleton.isPreconnected (by intro a _ b _; exact Subsingleton.elim a b)⟩

/-- The two points of `AlexandroffF` are distinct. -/
private theorem alexOne_ne_alexZero : alexOne ≠ alexZero := fun h => Bool.noConfusion h

/-- Engelking 6.1.5. The two-point space `F = {0, 1}` with open sets `∅`, `{0}` and the whole space
is connected. -/
theorem preconnectedSpace_alexandroffF : PreconnectedSpace AlexandroffF := by
  rw [preconnectedSpace_iff_clopen]
  intro s ⟨hcl, hop⟩
  rcases isOpen_alexandroffF_iff.1 hop with h | h | h
  · exact Or.inl h
  · exfalso
    subst h
    -- the complement `{1}` of `{0}` would have to be open, but it is none of `∅`, `{0}`, `F`
    have hc := isOpen_alexandroffF_iff.1 hcl.isOpen_compl
    have h1 : alexOne ∈ ({alexZero}ᶜ : Set AlexandroffF) := alexOne_ne_alexZero
    have h2 : alexZero ∉ ({alexZero}ᶜ : Set AlexandroffF) := by simp
    rcases hc with h' | h' | h'
    · rw [h'] at h1
      simp at h1
    · rw [h'] at h1
      exact alexOne_ne_alexZero h1
    · rw [h'] at h2
      exact h2 (Set.mem_univ _)
  · exact Or.inr h

end Engelking

end I6_1_5

section I6_1_D_component_closed

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.D.component-closed. The component of a point is a connected subspace: it is
`IsPreconnected`, which admits the empty set. -/
theorem isPreconnected_component_of_point {X : Type u} [TopologicalSpace X] (x : X) :
    IsPreconnected (connectedComponent x) :=
  -- The component is the union of all connected subspaces through `x`, which share the point `x`.
  isPreconnected_connectedComponent

/-- Engelking 6.1.D.component-closed. The component of a point is a closed subset of the space. -/
theorem isClosed_component_of_point {X : Type u} [TopologicalSpace X] (x : X) :
    IsClosed (connectedComponent x) := by
  -- The component `C` is connected, and by 6.1.11 so is its closure, since `C ⊆ cl C ⊆ cl C`.
  have hC : IsPreconnected (connectedComponent x) := isPreconnected_component_of_point x
  have hcl : IsPreconnected (closure (connectedComponent x)) :=
    isPreconnected_of_between_connected_closure hC (subset_closure) (subset_refl _)
  -- A connected set containing `x` lies in the component of `x`, and `x ∈ cl C`.
  have hsub : closure (connectedComponent x) ⊆ connectedComponent x :=
    hcl.subset_connectedComponent (subset_closure (mem_connectedComponent))
  exact isClosed_of_closure_subset hsub

end Engelking

end I6_1_D_component_closed

section I6_1_D_components_of_space

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.D.components-of-space. The components of two points of a space either coincide or are
disjoint. -/
theorem components_eq_or_disjoint {X : Type u} [TopologicalSpace X] (x y : X) :
    connectedComponent x = connectedComponent y ∨
      Disjoint (connectedComponent x) (connectedComponent y) := by
  -- If the two components differ, they are disjoint; otherwise they coincide.
  by_cases h : connectedComponent x = connectedComponent y
  · exact Or.inl h
  · exact Or.inr (connectedComponent_disjoint h)

/-- Engelking 6.1.D.components-of-space. Each component of a space is a connected subset. -/
theorem isPreconnected_components_of_space {X : Type u} [TopologicalSpace X] (x : X) :
    IsPreconnected (connectedComponent x) :=
  isPreconnected_connectedComponent

/-- Engelking 6.1.D.components-of-space. Each component of a space is a closed subset. -/
theorem isClosed_components_of_space {X : Type u} [TopologicalSpace X] (x : X) :
    IsClosed (connectedComponent x) :=
  isClosed_connectedComponent

/-- Engelking 6.1.D.components-of-space. Two distinct components of a space are disjoint. -/
theorem components_pairwise_disjoint {X : Type u} [TopologicalSpace X] :
    ∀ C₁ ∈ Set.range (connectedComponent (α := X)), ∀ C₂ ∈ Set.range (connectedComponent (α := X)),
      C₁ ≠ C₂ → Disjoint C₁ C₂ := by
  rintro _ ⟨_, rfl⟩ _ ⟨_, rfl⟩ hne
  exact connectedComponent_disjoint hne

/-- Engelking 6.1.D.components-of-space. The components of a space cover the whole space, so together they
form a decomposition of the space. -/
theorem iUnion_connectedComponent_eq_univ {X : Type u} [TopologicalSpace X] :
    (⋃ x : X, connectedComponent x) = Set.univ :=
  Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 ⟨x, mem_connectedComponent⟩

end Engelking

end I6_1_D_components_of_space

section I6_1_D_monotone_real_line

open Set Topology
namespace Engelking

-- Item 6.1.D.monotone-real-line has a single claim: a continuous self-map of the real line has all
-- fibres connected if and only if it is nondecreasing or nonincreasing. The book's proof is Exercise
-- 6.1.H, which is outside the formalized scope (decision D2), so the claim is `Cited`.
--
-- That `Cited` proposition already exists in the glossary as `Engelking.Cited.monotone_real_line`
-- (Engelking/Glossary/S6_1.lean), with the statement of the book's claim for continuous `f : ℝ → ℝ`.
-- It is not redeclared here, so this file has no new declarations: the claim is referenced by that
-- glossary name. Any future item that needs the fact takes `Engelking.Cited.monotone_real_line` as a
-- hypothesis.

end Engelking

end I6_1_D_monotone_real_line

section I6_1_D_nontrivial_sum

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.D.nontrivial-sum. A sum of topological spaces in which at least two summands are
non-empty is not connected. The hypothesis is that two distinct indices `s ≠ t` have non-empty spaces
`X s` and `X t`; the book's "non-trivial" is read this way. This is weaker than assuming every summand is
non-empty and that the index set has two elements, so it covers both readings. The sum is Mathlib's
`Sigma` type (the sum topology, glossary 2.2), and connected is `PreconnectedSpace`. -/
theorem not_preconnectedSpace_sigma_of_nontrivial {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (s t : S) (hst : s ≠ t) (hs : Nonempty (X s))
    (ht : Nonempty (X t)) :
    ¬ PreconnectedSpace (Σ s, X s) := by
  intro h
  obtain ⟨x⟩ := hs
  obtain ⟨y⟩ := ht
  -- The image of the inclusion of the summand `s` is clopen in the sum.
  rcases isClopen_iff.mp (_root_.isClopen_range_sigmaMk (X := X) (i := s)) with h1 | h1
  · -- It cannot be empty, since it contains the point `⟨s, x⟩`.
    have hmem : (⟨s, x⟩ : Σ s, X s) ∈ range (Sigma.mk s) := ⟨x, rfl⟩
    rw [h1] at hmem
    exact hmem
  · -- Otherwise it is everything, so the point `⟨t, y⟩` lies in the image of summand `s`.
    have hmem : (⟨t, y⟩ : Σ s, X s) ∈ range (Sigma.mk s) := by
      rw [h1]
      exact Set.mem_univ _
    obtain ⟨z, hz⟩ := hmem
    exact hst (congrArg Sigma.fst hz)

end Engelking

end I6_1_D_nontrivial_sum

section I6_1_D_open_version

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.D.open-version. A space is connected if and only if it is not the union of two
non-empty disjoint open subsets. This is the open analogue of the closed-set characterisation in
Corollary 6.1.2. The connected notion is Mathlib's `PreconnectedSpace`, which admits the empty space. -/
theorem preconnectedSpace_iff_not_exists_open_union {X : Type u} [TopologicalSpace X] :
    PreconnectedSpace X ↔
      ¬ ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧ Disjoint U V ∧ U ∪ V = univ := by
  -- Pass to the cover formulation of connectedness for the whole space, with open covers.
  rw [preconnectedSpace_iff_univ, isPreconnected_iff_subset_of_disjoint]
  constructor
  · -- A separation by open sets forces one of the two pieces to be the whole space.
    intro h ⟨U, V, hUo, hVo, ⟨x, hx⟩, ⟨y, hy⟩, hdisj, hcov⟩
    have hsub : univ ⊆ U ∪ V := by rw [hcov]
    have hinter : univ ∩ (U ∩ V) = ∅ := by
      rw [univ_inter]
      exact Set.disjoint_iff_inter_eq_empty.mp hdisj
    rcases h U V hUo hVo hsub hinter with h1 | h2
    · exact Set.disjoint_left.mp hdisj (h1 (mem_univ y)) hy
    · exact Set.disjoint_left.mp hdisj hx (h2 (mem_univ x))
  · -- If the space is covered by two open sets that are disjoint on the space, one of them is all
    -- of it; otherwise the two proper pieces give a separation.
    intro hnot u v hu hv hcov hinter
    by_cases hu' : univ ⊆ u
    · exact Or.inl hu'
    by_cases hv' : univ ⊆ v
    · exact Or.inr hv'
    exfalso
    obtain ⟨x, -, hxu⟩ := Set.not_subset.mp hu'
    obtain ⟨y, -, hyv⟩ := Set.not_subset.mp hv'
    have hxv : x ∈ v := (hcov (mem_univ x)).resolve_left hxu
    have hyu : y ∈ u := (hcov (mem_univ y)).resolve_right hyv
    have hdisj : Disjoint u v := by
      rw [Set.disjoint_iff_inter_eq_empty]
      simpa using hinter
    exact hnot ⟨u, v, hu, hv, ⟨y, hyu⟩, ⟨x, hxv⟩, hdisj, Set.univ_subset_iff.mp hcov⟩

end Engelking

end I6_1_D_open_version

section I6_1_D_quasi_component_closed

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.D.quasi-component-closed. Every quasi-component of a topological space is a closed
subset of the space. Here `quasiComponent x` is the glossary's quasi-component of the point `x`. -/
theorem quasiComponent_isClosed_forall {X : Type u} [TopologicalSpace X] :
    ∀ x : X, IsClosed (quasiComponent x) := by
  -- The quasi-component of `x` is the intersection of the clopen sets containing `x`,
  -- and each of those is closed, so the intersection is closed.
  intro x
  exact isClosed_sInter fun _ hF => hF.1.isClosed

end Engelking

end I6_1_D_quasi_component_closed

section I6_1_D_quasi_components_of_space

open Set Topology
namespace Engelking

universe u

/-- If `y` lies in the quasi-component of `x`, then `x` lies in the quasi-component of `y`: a clopen set
containing `y` but not `x` would have a clopen complement containing `x` but not `y`. -/
private theorem mem_quasiComponent_symm {X : Type u} [TopologicalSpace X] {x y : X}
    (h : y ∈ quasiComponent x) : x ∈ quasiComponent y := by
  rw [mem_quasiComponent] at h ⊢
  intro F hF hyF
  by_contra hxF
  have h' := h Fᶜ hF.compl (Set.mem_compl hxF)
  exact (Set.mem_compl_iff F y).1 h' hyF

/-- If `y` lies in the quasi-component of `x`, then the quasi-component of `y` is contained in that of
`x`. -/
private theorem quasiComponent_subset_of_mem {X : Type u} [TopologicalSpace X] {x y : X}
    (h : y ∈ quasiComponent x) : quasiComponent y ⊆ quasiComponent x := by
  intro w hw
  rw [mem_quasiComponent] at h hw ⊢
  intro F hF hxF
  exact hw F hF (h F hF hxF)

/-- Engelking 6.1.D.quasi-components-of-space. Two quasi-components of a space are either equal or
disjoint. -/
theorem quasiComponent_eq_or_disjoint {X : Type u} [TopologicalSpace X] (x y : X) :
    quasiComponent x = quasiComponent y ∨ Disjoint (quasiComponent x) (quasiComponent y) := by
  by_cases h : ∃ z, z ∈ quasiComponent x ∧ z ∈ quasiComponent y
  · obtain ⟨z, hzx, hzy⟩ := h
    left
    apply Set.Subset.antisymm
    · exact (quasiComponent_subset_of_mem (mem_quasiComponent_symm hzx)).trans
        (quasiComponent_subset_of_mem hzy)
    · exact (quasiComponent_subset_of_mem (mem_quasiComponent_symm hzy)).trans
        (quasiComponent_subset_of_mem hzx)
  · right
    exact Set.disjoint_left.2 fun z hzx hzy => h ⟨z, hzx, hzy⟩

/-- Engelking 6.1.D.quasi-components-of-space. The quasi-components of a space cover it: every point
lies in its own quasi-component, so the quasi-components of the space decompose it. -/
theorem iUnion_quasiComponent_eq_univ {X : Type u} [TopologicalSpace X] :
    ⋃ x : X, quasiComponent x = univ :=
  Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 ⟨x, mem_quasiComponent_self x⟩

/-- Engelking 6.1.D.quasi-components-of-space. Every quasi-component of a space is a closed subset of
the space, so the quasi-components of the space are pairwise disjoint closed sets. -/
theorem quasiComponents_isClosed {X : Type u} [TopologicalSpace X] :
    ∀ C ∈ Set.range (quasiComponent : X → Set X), IsClosed C := by
  rintro C ⟨x, rfl⟩
  exact isClosed_quasiComponent x

end Engelking

end I6_1_D_quasi_components_of_space

section I6_1_D_quotient

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.D.quotient. A quotient space of a connected space is connected. Here the quotient
space `X/E` of a space `X` by an equivalence relation `E` carries the quotient topology (Mathlib's
`Quotient E`), and connectedness is Mathlib's `PreconnectedSpace`, which admits the empty space. -/
theorem preconnectedSpace_quotient {X : Type u} [TopologicalSpace X] (E : Setoid X)
    (hX : PreconnectedSpace X) : PreconnectedSpace (Quotient E) := by
  -- The quotient map is continuous and surjective, so its image (the whole quotient) is
  -- connected, being the continuous image of a connected space.
  rw [preconnectedSpace_iff_univ]
  have h : IsPreconnected (Set.range (Quotient.mk E)) :=
    isPreconnected_range continuous_quotient_mk'
  rwa [Quotient.mk_surjective.range_eq] at h

end Engelking

end I6_1_D_quotient

section I6_2_1

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.1. A zero-dimensional space is hereditarily disconnected, i.e. it is Mathlib's
`TotallyDisconnectedSpace`: every connected subset has at most one point. -/
theorem totallyDisconnectedSpace_of_isZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsZeroDimensional X) : TotallyDisconnectedSpace X := by
  -- Every connected set is a subsingleton: if `x₁ ≠ x₂` lie in `A`, a clopen set separates them
  -- and splits `A` into two relatively open pieces, contradicting connectedness.
  obtain ⟨_, _, B, hB, hcl⟩ := hX
  rw [hereditarilyDisconnected_iff]
  intro A hA x1 hx1 x2 hx2
  by_contra hne
  have hbase := isBase_iff_isTopologicalBasis.1 hB
  obtain ⟨U, hUB, hx1U, hUsub⟩ :=
    hbase.exists_subset_of_mem_open (mem_compl_singleton_iff.2 hne) isOpen_compl_singleton
  have hUcl : IsClopen U := hcl U hUB
  have hsub : A ⊆ U ∨ A ⊆ Uᶜ :=
    hA.subset_or_subset hUcl.isOpen hUcl.isClosed.isOpen_compl disjoint_compl_right
      (fun x _ => (em (x ∈ U)).elim Or.inl Or.inr)
  rcases hsub with h | h
  · exact hUsub (h hx2) (mem_singleton x2)
  · exact h hx1 hx1U

end Engelking

end I6_2_1

section I6_2_2

open Set Topology
namespace Engelking

universe u

/-- The set where a continuous map to `I` is nonzero is functionally open. -/
private lemma isFunctionallyOpen_setOf_ne_zero {X : Type u} [TopologicalSpace X] (g : X → unitInterval)
    (hg : Continuous g) : IsFunctionallyOpen {x | g x ≠ 0} := by
  unfold IsFunctionallyOpen IsFunctionallyClosed
  refine ⟨g, hg, ?_⟩
  ext x
  simp

private lemma unitInterval_symm_ne_zero_iff (y : unitInterval) : unitInterval.symm y ≠ 0 ↔ y ≠ 1 := by
  constructor
  · intro h h'
    apply h
    rw [h']
    simp
  · intro h h'
    apply h
    have := congrArg unitInterval.symm h'
    simpa using this

/-- The two-element family `{f ≠ 0}`, `{f ≠ 1}` used in the argument. -/
private def sepCover {X : Type u} (f : X → unitInterval) : Fin 2 → Set X :=
  ![{x | f x ≠ 0}, {x | f x ≠ 1}]

private lemma sepCover_zero {X : Type u} (f : X → unitInterval) : sepCover f 0 = {x | f x ≠ 0} := rfl

private lemma sepCover_one {X : Type u} (f : X → unitInterval) : sepCover f 1 = {x | f x ≠ 1} := rfl

private lemma isFunctionallyOpenCover_sepCover {X : Type u} [TopologicalSpace X] {f : X → unitInterval}
    (hf : Continuous f) : IsFunctionallyOpenCover (sepCover f) := by
  unfold IsFunctionallyOpenCover IsCover
  refine ⟨eq_univ_of_forall fun x => mem_iUnion.2 ?_, fun s => ?_⟩
  · by_cases h : f x = 0
    · exact ⟨1, by rw [sepCover_one]; show f x ≠ 1; rw [h]; exact zero_ne_one⟩
    · exact ⟨0, by rw [sepCover_zero]; exact h⟩
  · fin_cases s
    · exact isFunctionallyOpen_setOf_ne_zero f hf
    · have h := isFunctionallyOpen_setOf_ne_zero (fun x => unitInterval.symm (f x))
        (unitInterval.continuous_symm.comp hf)
      simpa [sepCover_one, unitInterval_symm_ne_zero_iff] using h

/-- Engelking 6.2.2. In a strongly zero-dimensional space, any two completely separated sets
are separated by a clopen set: for completely separated `A` and `B` there is a clopen `U` with
`A ⊆ U` and `U` disjoint from `B`. -/
theorem exists_isClopen_between_of_completelySeparated {X : Type u} [TopologicalSpace X]
    (hX : IsStronglyZeroDimensional X) {A B : Set X} (hAB : CompletelySeparated A B) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ Bᶜ := by
  obtain ⟨f, hfc, hA0, hB1⟩ := hAB
  obtain ⟨-, -, hzd⟩ := hX
  obtain ⟨m, V, hVcov, hVref, hVdisj⟩ :=
    hzd 2 (sepCover f) (isFunctionallyOpenCover_sepCover hfc)
  obtain ⟨hVcov', hVopen⟩ := hVcov
  have hcov : ∀ x, ∃ j, x ∈ V j := fun x => mem_iUnion.1 (eq_univ_iff_forall.1 hVcov' x)
  have hVclopen : ∀ i, IsClopen (V i) := by
    intro i
    have hcompl : (V i)ᶜ = ⋃ j : {j : Fin m // j ≠ i}, V j.1 := by
      ext x
      rw [mem_compl_iff, mem_iUnion]
      constructor
      · intro hx
        obtain ⟨j, hj⟩ := hcov x
        have hji : j ≠ i := fun h => hx (h ▸ hj)
        exact ⟨⟨j, hji⟩, hj⟩
      · rintro ⟨⟨j, hji⟩, hj⟩ hx
        have hmem : x ∈ V j ∩ V i := ⟨hj, hx⟩
        rw [hVdisj j i hji] at hmem
        simp at hmem
    have hopen : IsOpen (V i)ᶜ := by
      rw [hcompl]
      exact isOpen_iUnion fun j => hVopen j.1
    unfold IsClopen
    exact ⟨isOpen_compl_iff.1 hopen, hVopen i⟩
  have hUclopen : IsClopen (⋃ i : {i : Fin m // (A ∩ V i).Nonempty}, V i.1) :=
    isClopen_iUnion_of_finite fun i => hVclopen i.1
  refine ⟨_, hUclopen, ?_, ?_⟩
  · intro x hx
    obtain ⟨j, hj⟩ := hcov x
    exact mem_iUnion.2 ⟨⟨j, ⟨x, hx, hj⟩⟩, hj⟩
  · intro x hx
    obtain ⟨⟨i, ⟨a, haA, haV⟩⟩, hxi⟩ := mem_iUnion.1 hx
    obtain ⟨k, hk⟩ := hVref i
    intro hxB
    fin_cases k
    · have h0 : f a ≠ 0 := hk haV
      exact h0 (hA0 a haA)
    · have h1 : f x ≠ 1 := hk hxi
      exact h1 (hB1 x hxB)

end Engelking

end I6_2_2

section I6_2_6

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.6. Every strongly zero-dimensional space is zero-dimensional. -/
theorem isZeroDimensional_of_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsStronglyZeroDimensional X) : IsZeroDimensional X := by
  have hX0 := hX
  obtain ⟨hne, htych, -⟩ := hX0
  refine ⟨hne, htych.1, {U | IsClopen U}, ?_, fun U hU => hU⟩
  refine isBase_iff_isTopologicalBasis.2
    (TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun U hU => hU.isOpen) ?_)
  intro a u ha hu
  -- Tychonoff: the point `a` and the closed set `uᶜ` are completely separated.
  obtain ⟨f, hfc, hf0, hf1⟩ := htych.2 a uᶜ hu.isClosed_compl (by simpa using ha)
  have hcs : CompletelySeparated ({a} : Set X) uᶜ :=
    ⟨f, hfc, fun x hx => by rw [mem_singleton_iff.1 hx]; exact hf0, hf1⟩
  -- Lemma 6.2.2 gives a clopen set between `{a}` and `u`.
  obtain ⟨U, hUc, haU, hUu⟩ := exists_isClopen_between_of_completelySeparated hX hcs
  exact ⟨U, hUc, haU (mem_singleton a), fun x hx => by simpa using hUu hx⟩

end Engelking

end I6_2_6

section I6_2_7

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.7. A zero-dimensional space that has the Lindelöf property is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace {X : Type u} [TopologicalSpace X]
    (hZ : IsZeroDimensional X) (hL : IsLindelofSpace X) :
    IsStronglyZeroDimensional X := by
  -- Unpack the hypotheses: non-emptiness, `T₁`, a clopen base, regularity and the Lindelöf property.
  obtain ⟨hne, ht1, hZd⟩ := isZeroDimensional_iff.1 hZ
  obtain ⟨hreg, hLs⟩ := isLindelofSpace_iff_mathlib.1 hL
  have : LindelofSpace X := hLs
  have : T3Space X := hreg
  -- A regular Lindelöf space is normal, hence completely regular (and `T₁` gives Tychonoff).
  have : NormalSpace X := inferInstance
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZd
  refine ⟨hne, isTychonoff_iff.2 ⟨ht1, inferInstance⟩, ?_⟩
  intro k U hU
  obtain ⟨hcov, hfo⟩ := hU
  have hcov' : ∀ x : X, ∃ s, x ∈ U s := isCover_iff_forall_exists.1 hcov
  -- Each `U s` is open, being functionally open.
  have hUo : ∀ s, IsOpen (U s) := by
    intro s
    obtain ⟨g, hg, hgs⟩ := isFunctionallyOpen_iff_exists_real.1 (hfo s)
    rw [hgs]
    exact isOpen_compl_singleton.preimage hg
  -- Every point has a clopen neighbourhood inside some member of the cover.
  have hcl : ∀ x : X, ∃ W : Set X, IsClopen W ∧ x ∈ W ∧ ∃ s, W ⊆ U s := by
    intro x
    obtain ⟨s, hs⟩ := hcov' x
    obtain ⟨W, hWB, hxW, hWU⟩ := hB.exists_subset_of_mem_open hs (hUo s)
    exact ⟨W, hWB, hxW, s, hWU⟩
  choose W hWc hxW σ hσ using hcl
  -- By the Lindelöf property, countably many of these clopen sets cover `X`.
  have hLs' : IsLindelof (univ : Set X) := isLindelof_univ_iff.2 hLs
  obtain ⟨r, hrc, hrcov⟩ :=
    hLs'.elim_countable_subcover W (fun x => (hWc x).isOpen) (fun x _ => mem_iUnion.2 ⟨x, hxW x⟩)
  have hrne : r.Nonempty := by
    obtain ⟨x0⟩ := hne
    obtain ⟨i, hi, _⟩ := mem_iUnion₂.1 (hrcov (mem_univ x0))
    exact ⟨i, hi⟩
  obtain ⟨f, hf⟩ := hrc.exists_eq_range hrne
  have hcover : ∀ x : X, ∃ n, x ∈ W (f n) := by
    intro x
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hrcov (mem_univ x))
    rw [hf] at hi
    obtain ⟨n, rfl⟩ := hi
    exact ⟨n, hxi⟩
  -- Disjointify the countable clopen cover: `D n` is the part of `W (f n)` not met by earlier sets.
  obtain ⟨D, hD⟩ : ∃ D : ℕ → Set X,
      ∀ n, D n = W (f n) ∩ (⋃ m ∈ Finset.range n, W (f m))ᶜ := ⟨_, fun n => rfl⟩
  have hDc : ∀ n, IsClopen (D n) := by
    intro n
    rw [hD]
    exact (hWc (f n)).inter (isClopen_biUnion_finset (fun m _ => hWc (f m))).compl
  have hDsub : ∀ n, D n ⊆ W (f n) := by
    intro n
    rw [hD]
    exact inter_subset_left
  have hDlt : ∀ m n, m < n → ∀ x, x ∈ D n → x ∉ W (f m) := by
    intro m n hmn x hx hxm
    rw [hD] at hx
    apply hx.2
    exact mem_iUnion₂.2 ⟨m, Finset.mem_range.2 hmn, hxm⟩
  have hDdisj : ∀ m n, m ≠ n → ∀ x, x ∈ D m → x ∉ D n := by
    intro m n hmn x hxm hxn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hDlt m n h x hxn (hDsub m hxm)
    · exact hDlt n m h x hxm (hDsub n hxn)
  have hDcov : ∀ x : X, ∃ n, x ∈ D n := by
    intro x
    classical
    have hex := hcover x
    refine ⟨Nat.find hex, ?_⟩
    rw [hD]
    refine ⟨Nat.find_spec hex, ?_⟩
    intro hx
    obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.1 hx
    have hlt : m < Nat.find hex := Finset.mem_range.1 hm
    exact Nat.find_min hex hlt hxm
  -- Group the disjoint pieces by the member of the cover they are assigned to.
  obtain ⟨V, hV⟩ : ∃ V : Fin k → Set X, ∀ i, V i = ⋃ n, ⋃ (_ : σ (f n) = i), D n :=
    ⟨_, fun i => rfl⟩
  have hVo : ∀ i, IsOpen (V i) := by
    intro i
    rw [hV]
    exact isOpen_iUnion fun n => isOpen_iUnion fun _ => (hDc n).isOpen
  refine ⟨k, V, ⟨?_, hVo⟩, ?_, ?_⟩
  · show ⋃ i, V i = univ
    apply eq_univ_of_forall
    intro x
    obtain ⟨n, hn⟩ := hDcov x
    exact mem_iUnion.2 ⟨σ (f n), by rw [hV]; exact mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨rfl, hn⟩⟩⟩
  · intro i
    refine ⟨i, ?_⟩
    rw [hV]
    refine iUnion_subset fun n => iUnion_subset fun hn => ?_
    subst hn
    exact (hDsub n).trans (hσ (f n))
  · intro i j hij
    refine eq_empty_iff_forall_notMem.2 fun x hx => ?_
    obtain ⟨hxi, hxj⟩ := hx
    rw [hV] at hxi hxj
    obtain ⟨n, hn⟩ := mem_iUnion.1 hxi
    obtain ⟨hn1, hn2⟩ := mem_iUnion.1 hn
    obtain ⟨m, hm⟩ := mem_iUnion.1 hxj
    obtain ⟨hm1, hm2⟩ := mem_iUnion.1 hm
    have hnm : n ≠ m := by
      rintro rfl
      exact hij (hn1.symm.trans hm1)
    exact hDdisj n m hnm x hn2 hm2

end Engelking

end I6_2_7

section I6_2_9

open Set Topology
namespace Engelking

universe u

/-- Key step of 6.2.9: inside a neighbourhood `U` of `x` with compact closure, the clopen
subsets of `closure U` containing `x` (in the subspace) meet in `{x}` only, because the component of
`x` is a point (`X` is hereditarily disconnected) and 6.1.23 identifies it with the quasi-component.
Finite reduction (3.1.5) then gives a clopen set inside any open `V ∋ x`. -/
private theorem exists_clopen_between_of_compact_closure {X : Type u} [TopologicalSpace X]
    (hTD : TotallyDisconnectedSpace X) {U : Set X} (hUo : IsOpen U)
    (hUc : IsCompactSpace ↥(closure U)) (x : X) (hxU : x ∈ U) (V : Set X) (hV : IsOpen V)
    (hxV : x ∈ V) : ∃ C : Set X, IsClopen C ∧ x ∈ C ∧ C ⊆ V := by
  have hWo : IsOpen (U ∩ V) := hUo.inter hV
  have hWU : U ∩ V ⊆ closure U := fun y hy => subset_closure hy.1
  obtain ⟨x', hx'⟩ : ∃ x' : ↥(closure U), x'.1 = x :=
    ⟨⟨x, subset_closure hxU⟩, rfl⟩
  -- The open set `U ∩ V` pulled back to the compact space `closure U`.
  have hW'o : IsOpen (Subtype.val ⁻¹' (U ∩ V) : Set ↥(closure U)) :=
    hWo.preimage continuous_subtypeVal
  have hx'W' : x' ∈ (Subtype.val ⁻¹' (U ∩ V) : Set ↥(closure U)) := by
    show x'.1 ∈ U ∩ V
    rw [hx']
    exact ⟨hxU, hxV⟩
  -- 6.1.23 with hereditary disconnectedness: the quasi-component of `x'` is `{x'}`.
  have hqc : quasiComponent x' = {x'} := by
    rw [← connectedComponent_eq_quasiComponent_of_isCompactSpace hUc x']
    exact (totallyDisconnectedSpace_iff_connectedComponent_singleton.1 inferInstance) x'
  -- Every clopen set containing `x'` meets the family in a set containing `x'` only.
  have hinter : (⋂ s : {F : Set ↥(closure U) // IsClopen F ∧ x' ∈ F}, s.1)
      ⊆ (Subtype.val ⁻¹' (U ∩ V) : Set ↥(closure U)) := by
    intro y hy
    have hyq : y ∈ quasiComponent x' := by
      rw [mem_quasiComponent]
      intro F hF hxF
      exact mem_iInter.1 hy ⟨F, hF, hxF⟩
    rw [hqc, mem_singleton_iff] at hyq
    rw [hyq]
    exact hx'W'
  -- Corollary 3.1.5 in the compact space `closure U`.
  obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace hW'o hUc
    (fun s : {F : Set ↥(closure U) // IsClopen F ∧ x' ∈ F} => s.1)
    (fun s => s.2.1.isClosed) hinter
  have hFcl : IsClopen (⋂ s ∈ T, s.1) :=
    isClopen_biInter_finset (f := fun s : {F : Set ↥(closure U) // IsClopen F ∧ x' ∈ F} => s.1)
      (fun s _ => s.2.1)
  have hxF : x' ∈ ⋂ s ∈ T, s.1 := mem_iInter₂.2 fun s _ => s.2.2
  generalize hFdef : (⋂ s ∈ T, s.1) = F at hFcl hxF hT
  -- Transfer back to `X`: `F` is the trace of an open set `O`, and `val '' F = O ∩ (U ∩ V)`.
  obtain ⟨O, hO, hOF⟩ := isOpen_induced_iff.1 hFcl.isOpen
  have hC_eq : Subtype.val '' F = O ∩ (U ∩ V) := by
    ext y
    constructor
    · rintro ⟨f, hf, rfl⟩
      have hfO : (f : X) ∈ O := by
        rw [← hOF] at hf
        exact hf
      exact ⟨hfO, hT hf⟩
    · rintro ⟨hyO, hyW⟩
      refine ⟨⟨y, hWU hyW⟩, ?_, rfl⟩
      rw [← hOF]
      exact hyO
  have hclosed : IsClosed (Subtype.val '' F) :=
    (isClosed_closure.isClosedEmbedding_subtypeVal).isClosedMap F hFcl.isClosed
  have hxC : x ∈ O ∩ (U ∩ V) := by
    refine ⟨?_, hxU, hxV⟩
    rw [← hOF] at hxF
    rw [← hx']
    exact hxF
  refine ⟨O ∩ (U ∩ V), ⟨?_, hO.inter hWo⟩, hxC, fun y hy => hy.2.2⟩
  rw [← hC_eq]
  exact hclosed

/-- Engelking 6.2.9. A non-empty, hereditarily disconnected, locally compact space is zero-dimensional. -/
theorem isZeroDimensional_of_nonempty_totallyDisconnected_isLocallyCompact {X : Type u}
    [TopologicalSpace X] (hne : Nonempty X) (hX : TotallyDisconnectedSpace X)
    (hL : IsLocallyCompactSpace X) : IsZeroDimensional X := by
  -- T1: the closure of a point is connected, hence a single point.
  have ht1 : T1Space X := by
    refine ⟨fun x => isClosed_of_closure_subset fun z hz => ?_⟩
    have hsub : (closure ({x} : Set X)).Subsingleton :=
      (hereditarilyDisconnected_iff.1 hX) _ (isPreconnected_singleton (x := x)).closure
    have hxz := hsub (subset_closure (mem_singleton x)) hz
    rw [mem_singleton_iff]
    exact hxz.symm
  -- Clopen base.
  have hbase : ∀ x : X, ∀ V : Set X, IsOpen V → x ∈ V →
      ∃ C : Set X, IsClopen C ∧ x ∈ C ∧ C ⊆ V := by
    intro x V hV hxV
    obtain ⟨U, ⟨hUo, hxU⟩, hUc⟩ := hL x
    exact exists_clopen_between_of_compact_closure hX hUo hUc x hxU V hV hxV
  refine ⟨hne, ht1, {C : Set X | IsClopen C}, ⟨fun C hC => hC.isOpen, ?_⟩, fun C hC => hC⟩
  intro V hV _
  refine ⟨{C : Set X | IsClopen C ∧ C ⊆ V}, fun C hC => hC.1, ?_⟩
  ext y
  constructor
  · intro hy
    obtain ⟨C, hC, hyC, hCV⟩ := hbase y V hV hy
    exact ⟨C, ⟨hC, hCV⟩, hyC⟩
  · rintro ⟨C, ⟨_, hCV⟩, hyC⟩
    exact hCV hyC

end Engelking

end I6_2_9

section I6_2_4

open Set Topology
namespace Engelking

universe u

/-- A real-valued continuous function `d` that is `0` exactly on a clopen set `D` and is non-negative. -/
private lemma exists_real_indicator {X : Type u} [TopologicalSpace X] {D : Set X} (hD : IsClopen D) :
    ∃ d : X → ℝ, Continuous d ∧ ∀ x, 0 ≤ d x ∧ (d x = 0 ↔ x ∈ D) := by
  classical
  refine ⟨fun x => if x ∈ D then 0 else 1, ?_, fun x => ?_⟩
  · refine Continuous.if (fun a ha => ?_) continuous_const continuous_const
    simp [hD.frontier_eq] at ha
  · by_cases hx : x ∈ D <;> simp [hx]

/-- Engelking 6.2.3 style partition, for functionally open covers: inside a clopen set `D` covered by
finitely many functionally open sets `U i`, there are pairwise disjoint clopen sets `W i ⊆ U i`
covering `D`, each contained in `D`. Proved by induction on the number of sets, peeling off one set at a time
using the separation hypothesis. -/
private lemma exists_clopen_partition_aux {X : Type u} [TopologicalSpace X]
    (hsep : ∀ A B : Set X, CompletelySeparated A B → ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ Bᶜ) :
    ∀ (k : ℕ) (D : Set X), IsClopen D → ∀ U : Fin k → Set X, (∀ i, IsFunctionallyOpen (U i)) →
      D ⊆ ⋃ i, U i → ∃ W : Fin k → Set X, (∀ i, IsClopen (W i)) ∧ (∀ i, W i ⊆ D) ∧
        (∀ i, W i ⊆ U i) ∧ (∀ i j, i ≠ j → W i ∩ W j = ∅) ∧ D ⊆ ⋃ i, W i := by
  intro k
  induction k with
  | zero =>
    intro D _ U _ hDU
    refine ⟨fun i => Fin.elim0 i, fun i => Fin.elim0 i, fun i => Fin.elim0 i, fun i => Fin.elim0 i,
      fun i => Fin.elim0 i, ?_⟩
    intro x hx
    have := hDU hx
    simp at this
  | succ k ih =>
    intro D hD U hU hDU
    have hfun : ∀ j, ∃ f : X → unitInterval, Continuous f ∧ ∀ x, x ∈ U j ↔ f x ≠ 0 := by
      intro j
      obtain ⟨f, hf, heq⟩ := hU j
      refine ⟨f, hf, fun x => ?_⟩
      have h : x ∈ (U j)ᶜ ↔ x ∈ f ⁻¹' {0} := by rw [heq]
      simp only [mem_compl_iff, mem_preimage, mem_singleton_iff] at h
      constructor
      · intro hx h0
        exact h.2 h0 hx
      · intro hne
        by_contra hx
        exact hne (h.1 hx)
    choose f hfc hfU using hfun
    obtain ⟨d, hdc, hd⟩ := exists_real_indicator hD
    obtain ⟨a, ha_def⟩ : ∃ a : X → ℝ, ∀ x, a x = d x + ∑ i : Fin k, ((f i.castSucc x : unitInterval) : ℝ) :=
      ⟨fun x => d x + ∑ i : Fin k, ((f i.castSucc x : unitInterval) : ℝ), fun x => rfl⟩
    obtain ⟨b, hb_def⟩ : ∃ b : X → ℝ, ∀ x, b x = ((f (Fin.last k) x : unitInterval) : ℝ) :=
      ⟨fun x => ((f (Fin.last k) x : unitInterval) : ℝ), fun x => rfl⟩
    have hcoe : ∀ t : unitInterval, (t : ℝ) = 0 ↔ t = 0 := fun t =>
      ⟨fun h => Subtype.ext h, fun h => by rw [h]; rfl⟩
    have hterm : ∀ j x, ((f j x : unitInterval) : ℝ) = 0 ↔ x ∉ U j := by
      intro j x
      rw [hcoe, hfU j x]
      exact ⟨fun h hne => hne h, fun h => by by_contra h'; exact h h'⟩
    have ha_nn : ∀ x, 0 ≤ a x := fun x => by
      rw [ha_def x]
      exact add_nonneg (hd x).1 (Finset.sum_nonneg fun i _ => unitInterval.nonneg _)
    have hb_nn : ∀ x, 0 ≤ b x := fun x => by
      rw [hb_def x]
      exact unitInterval.nonneg _
    have hbz : ∀ x, b x = 0 ↔ x ∉ U (Fin.last k) := fun x => by
      rw [hb_def x]
      exact hterm _ x
    have ha_zero : ∀ x, a x = 0 ↔ x ∈ D ∧ ∀ i : Fin k, x ∉ U i.castSucc := by
      intro x
      have hsnn : 0 ≤ ∑ i : Fin k, ((f i.castSucc x : unitInterval) : ℝ) :=
        Finset.sum_nonneg fun i _ => unitInterval.nonneg _
      have hsum : ∑ i : Fin k, ((f i.castSucc x : unitInterval) : ℝ) = 0 ↔
          ∀ i : Fin k, x ∉ U i.castSucc := by
        rw [Finset.sum_eq_zero_iff_of_nonneg fun i _ => unitInterval.nonneg _]
        constructor
        · intro h i
          exact (hterm _ _).1 (h i (Finset.mem_univ i))
        · intro h i _
          exact (hterm _ _).2 (h i)
      rw [ha_def x]
      constructor
      · intro h
        have hd_zero : d x = 0 := by linarith [(hd x).1]
        have hs_zero : ∑ i : Fin k, ((f i.castSucc x : unitInterval) : ℝ) = 0 := by
          linarith [(hd x).1]
        exact ⟨(hd x).2.mp hd_zero, hsum.mp hs_zero⟩
      · rintro ⟨hxD, hno⟩
        rw [(hd x).2.mpr hxD, hsum.mpr hno, zero_add]
    have hlast : ∀ x, a x = 0 → x ∈ U (Fin.last k) := by
      intro x hx
      obtain ⟨hxD, hno⟩ := (ha_zero x).1 hx
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hDU hxD)
      rcases Fin.eq_castSucc_or_eq_last j with ⟨i, rfl⟩ | rfl
      · exact absurd hj (hno i)
      · exact hj
    have hac : Continuous a := by
      have : a = fun x => d x + ∑ i : Fin k, ((f i.castSucc x : unitInterval) : ℝ) := funext ha_def
      rw [this]
      exact hdc.add (continuous_finsetSum _ fun i _ => (hfc _).subtypeVal)
    have hbc : Continuous b := by
      have : b = fun x => ((f (Fin.last k) x : unitInterval) : ℝ) := funext hb_def
      rw [this]
      exact (hfc _).subtypeVal
    have hpos : ∀ x, a x + b x ≠ 0 := by
      intro x h
      have ha0 : a x = 0 := by linarith [ha_nn x, hb_nn x]
      have hb0 : b x = 0 := by linarith [ha_nn x, hb_nn x]
      exact (hbz x).1 hb0 (hlast x ha0)
    have hφ : ∀ x, 0 ≤ a x / (a x + b x) ∧ a x / (a x + b x) ≤ 1 := by
      intro x
      have hp : 0 < a x + b x :=
        lt_of_le_of_ne (add_nonneg (ha_nn x) (hb_nn x)) (fun h => hpos x h.symm)
      exact ⟨div_nonneg (ha_nn x) hp.le, (div_le_one hp).2 (by linarith [hb_nn x])⟩
    let φ : X → unitInterval := fun x => ⟨a x / (a x + b x), hφ x⟩
    have hφc : Continuous φ := Continuous.subtype_mk (hac.div (hac.add hbc) hpos) _
    have hCS : CompletelySeparated {x | a x = 0} (U (Fin.last k))ᶜ := by
      unfold CompletelySeparated Separates
      refine ⟨φ, hφc, fun x hx => ?_, fun x hx => ?_⟩
      · apply Subtype.ext
        show a x / (a x + b x) = 0
        rw [show a x = 0 from hx, zero_div]
      · have hb0 : b x = 0 := (hbz x).2 hx
        have ha0 : a x ≠ 0 := fun h => hx (hlast x h)
        apply Subtype.ext
        show a x / (a x + b x) = 1
        rw [hb0, add_zero, div_self ha0]
    obtain ⟨W0, hW0cl, hAW0, hW0B⟩ := hsep _ _ hCS
    have hW0B' : W0 ⊆ U (Fin.last k) := fun x hx => not_not.1 (hW0B hx)
    have hW0D : IsClopen (W0 ∩ D) := hW0cl.inter hD
    have hAW0D : ∀ x, a x = 0 → x ∈ W0 ∩ D := fun x hx => ⟨hAW0 hx, ((ha_zero x).1 hx).1⟩
    have hD' : IsClopen (D ∩ (W0 ∩ D)ᶜ) := hD.inter hW0D.compl
    have hD'U : D ∩ (W0 ∩ D)ᶜ ⊆ ⋃ i : Fin k, U i.castSucc := by
      rintro x ⟨hxD, hxW⟩
      by_contra hno
      have hno' : ∀ i : Fin k, x ∉ U i.castSucc := fun i hi => hno (mem_iUnion.2 ⟨i, hi⟩)
      exact hxW (hAW0D x ((ha_zero x).2 ⟨hxD, hno'⟩))
    obtain ⟨W', hW'cl, hW'D, hW'sub, hW'disj, hW'cov⟩ :=
      ih (D ∩ (W0 ∩ D)ᶜ) hD' (fun i => U i.castSucc) (fun i => hU _) hD'U
    obtain ⟨W, hWlast, hWcast⟩ : ∃ W : Fin (k + 1) → Set X,
        W (Fin.last k) = W0 ∩ D ∧ ∀ j : Fin k, W j.castSucc = W' j :=
      ⟨Fin.lastCases (motive := fun _ => Set X) (W0 ∩ D) W', by simp, fun j => by simp⟩
    refine ⟨W, ?_, ?_, ?_, ?_, ?_⟩
    · intro i
      rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
      · rw [hWcast]
        exact hW'cl j
      · rw [hWlast]
        exact hW0D
    · intro i
      rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
      · rw [hWcast]
        exact fun x hx => (hW'D j hx).1
      · rw [hWlast]
        exact inter_subset_right
    · intro i
      rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
      · rw [hWcast]
        exact hW'sub j
      · rw [hWlast]
        exact fun x hx => hW0B' hx.1
    · intro i i' hne
      rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
      · rcases Fin.eq_castSucc_or_eq_last i' with ⟨j', rfl⟩ | rfl
        · rw [hWcast, hWcast]
          exact hW'disj j j' (fun h => hne (by rw [h]))
        · rw [hWcast, hWlast]
          ext x
          simp only [mem_inter_iff, mem_empty_iff_false, iff_false]
          exact fun hx => (hW'D j hx.1).2 hx.2
      · rcases Fin.eq_castSucc_or_eq_last i' with ⟨j', rfl⟩ | rfl
        · rw [hWlast, hWcast]
          ext x
          simp only [mem_inter_iff, mem_empty_iff_false, iff_false]
          exact fun hx => (hW'D j' hx.2).2 hx.1
        · exact absurd rfl hne
    · intro x hx
      by_cases hW0x : x ∈ W0 ∩ D
      · exact mem_iUnion.2 ⟨Fin.last k, by rw [hWlast]; exact hW0x⟩
      · obtain ⟨j, hj⟩ := mem_iUnion.1 (hW'cov ⟨hx, hW0x⟩)
        exact mem_iUnion.2 ⟨j.castSucc, by rw [hWcast]; exact hj⟩

/-- Engelking 6.2.4. For a non-empty Tychonoff space, strong zero-dimensionality is equivalent to the
following separation property: any two completely separated sets are separated by a clopen set. -/
theorem isStronglyZeroDimensional_iff_clopen_between {X : Type u} [TopologicalSpace X]
    (hne : Nonempty X) (hT : IsTychonoff X) :
    IsStronglyZeroDimensional X ↔
      ∀ A B : Set X, CompletelySeparated A B →
        ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ U ⊆ Bᶜ := by
  constructor
  · intro hX A B hAB
    exact exists_isClopen_between_of_completelySeparated hX hAB
  · intro hsep
    refine ⟨hne, hT, fun k U hU => ?_⟩
    have hcov : (⋃ i, U i) = univ := hU.1
    obtain ⟨W, hWcl, -, hWsub, hWdisj, hWcov⟩ :=
      exists_clopen_partition_aux hsep k univ isClopen_univ U (fun i => hU.2 i)
        (fun x _ => by rw [hcov]; exact mem_univ x)
    have hWcov' : (⋃ i, W i) = univ := eq_univ_of_forall fun x => hWcov (mem_univ x)
    exact ⟨k, W, ⟨hWcov', fun i => (hWcl i).isOpen⟩, fun i => ⟨i, hWsub i⟩, hWdisj⟩

end Engelking

end I6_2_4

section I6_2_11

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.11. Hereditary disconnectedness passes to every subspace. -/
theorem totallyDisconnectedSpace_subtype_of_totallyDisconnectedSpace {X : Type u} [TopologicalSpace X]
    (hX : TotallyDisconnectedSpace X) (M : Set X) :
    TotallyDisconnectedSpace ↥M := by
  have :=hX
  infer_instance

/-- Engelking 6.2.11. Zero-dimensionality passes to every non-empty subspace. -/
theorem isZeroDimensional_subtype_of_isZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsZeroDimensional X) (M : Set X) (hM : M.Nonempty) :
    IsZeroDimensional ↥M := by
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hX
  have :=ht1
  have :=hZ
  refine isZeroDimensional_iff.2 ⟨hM.to_subtype, inferInstance, ?_⟩
  refine ZeroDimensionalSpace.of_isTopologicalBasis
    (u := (preimage Subtype.val) '' {s : Set X | IsClopen s}) ?_ ?_
  · rintro _ ⟨C, hC, rfl⟩
    exact hC.preimage continuous_subtypeVal
  · exact Topology.IsInducing.subtypeVal.isTopologicalBasis isTopologicalBasis_isClopen

/-- Engelking 6.2.11. If a strongly zero-dimensional space `X` has a non-empty subspace `M` such that every
continuous map from `M` to the unit interval extends continuously over `X`, then `M` is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_subtype_of_extendable {X : Type u} [TopologicalSpace X]
    (hX : IsStronglyZeroDimensional X) (M : Set X) (hM : M.Nonempty)
    (hext : ∀ f : ↥M → unitInterval, Continuous f → IsContinuouslyExtendable M f) :
    IsStronglyZeroDimensional ↥M := by
  have hXne : Nonempty X := hX.1
  have hXT : IsTychonoff X := hX.2.1
  have hXsep := (isStronglyZeroDimensional_iff_clopen_between hXne hXT).1 hX
  have hMne : Nonempty ↥M := hM.to_subtype
  have hMT : IsTychonoff ↥M := by
    obtain ⟨h1, h2⟩ := isTychonoff_iff.1 hXT
    have :=h1
    have :=h2
    exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  refine (isStronglyZeroDimensional_iff_clopen_between hMne hMT).2 ?_
  intro A B hAB
  obtain ⟨f, hfc, hf0, hf1⟩ := hAB
  obtain ⟨F, hF, hFM⟩ := hext f hfc
  have hFA : CompletelySeparated (Subtype.val '' A) (Subtype.val '' B) := by
    refine ⟨F, hF, ?_, ?_⟩
    · rintro _ ⟨a, ha, rfl⟩
      have h := congrFun hFM a
      rw [Set.domRestrict_apply] at h
      rw [h]
      exact hf0 a ha
    · rintro _ ⟨b, hb, rfl⟩
      have h := congrFun hFM b
      rw [Set.domRestrict_apply] at h
      rw [h]
      exact hf1 b hb
  obtain ⟨U, hUc, hAU, hUB⟩ := hXsep _ _ hFA
  refine ⟨Subtype.val ⁻¹' U, hUc.preimage continuous_subtypeVal, ?_, ?_⟩
  · intro a ha
    exact hAU ⟨a, ha, rfl⟩
  · intro a ha haB
    exact hUB ha ⟨a, haB, rfl⟩

/-- Engelking 6.2.11. In a normal space, a strongly zero-dimensional space has the property that each of its
non-empty closed subspaces is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_subtype_of_isClosed_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hN : IsNormalSpace X) (hX : IsStronglyZeroDimensional X) (M : Set X) (hMc : IsClosed M)
    (hM : M.Nonempty) :
    IsStronglyZeroDimensional ↥M := by
  have :=(isNormalSpace_iff.1 hN).2
  refine isStronglyZeroDimensional_subtype_of_extendable hX M hM ?_
  intro f hf
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq (X := X) hMc ⟨f, hf⟩
  refine ⟨g, g.continuous, ?_⟩
  funext x
  have h := DFunLike.congr_fun hg x
  simpa [Set.domRestrict_apply] using h

end Engelking

end I6_2_11

section I6_2_13

open Set Topology
namespace Engelking

universe u

-- Injectivity of the canonical inclusion of a summand into the sum.
private lemma sigmaMk_injective_aux {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] (s : S) :
    Function.Injective (Sigma.mk s : X s → Σ t, X t) :=
  (Topology.IsEmbedding.sigmaMk (i := s)).injective

-- A function on the sum that is `F` on the summand `s` and constant `c` on the other summands.
open scoped Classical in
private noncomputable def sigmaGlue {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (s : S) (F : X s → unitInterval) (c : unitInterval) : (Σ t, X t) → unitInterval :=
  fun p => if h : p.1 = s then F (cast (congrArg X h) p.2) else c

private lemma sigmaGlue_continuous {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (s : S) {F : X s → unitInterval} (hF : Continuous F) (c : unitInterval) :
    Continuous (sigmaGlue s F c) := by
  refine continuous_sigma fun t => ?_
  by_cases h : t = s
  · subst h
    convert hF using 1
    funext y
    simp [sigmaGlue]
  · have hfun : (fun y : X t => sigmaGlue s F c ⟨t, y⟩) = fun _ => c := by
      funext y
      simp [sigmaGlue, h]
    rw [hfun]
    exact continuous_const

private lemma sigmaGlue_mk {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (s : S) (F : X s → unitInterval) (c : unitInterval) (y : X s) :
    sigmaGlue s F c ⟨s, y⟩ = F y := by
  simp [sigmaGlue]

private lemma sigmaGlue_ne {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {s t : S} (h : t ≠ s) (F : X s → unitInterval) (c : unitInterval) (y : X t) :
    sigmaGlue s F c ⟨t, y⟩ = c := by
  simp [sigmaGlue, h]

-- The image of a clopen subset of a summand is clopen in the sum.
private lemma isClopen_sigmaMk_image {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {s : S} {V : Set (X s)} (hV : IsClopen V) : IsClopen (Sigma.mk s '' V : Set (Σ t, X t)) := by
  refine ⟨?_, ?_⟩
  · rw [isClosed_sigma_iff]
    intro t
    by_cases h : t = s
    · subst h
      rw [(sigmaMk_injective_aux _).preimage_image]
      exact hV.isClosed
    · have hempty : Sigma.mk t ⁻¹' (Sigma.mk s '' V : Set (Σ t, X t)) = ∅ := by
        ext y
        simp [Ne.symm h]
      rw [hempty]
      exact isClosed_empty
  · exact (Topology.IsOpenEmbedding.sigmaMk (i := s)).isOpenMap V hV.isOpen

-- A set in the sum that meets each summand in a clopen set is clopen.
private lemma isClopen_sigma_of {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {U : ∀ s, Set (X s)} (hU : ∀ s, IsClopen (U s)) :
    IsClopen {p : Σ s, X s | p.2 ∈ U p.1} := by
  refine ⟨?_, ?_⟩
  · exact isClosed_sigma_iff.2 fun t => (hU t).isClosed
  · exact isOpen_sigma_iff.2 fun t => (hU t).isOpen

/-- Engelking 6.2.13. For a non-empty index set and non-empty summands, the sum of the family is hereditarily
disconnected if and only if every summand is hereditarily disconnected. -/
theorem totallyDisconnectedSpace_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hS : Nonempty S) (hX : ∀ s, Nonempty (X s)) :
    TotallyDisconnectedSpace (Σ s, X s) ↔ ∀ s, TotallyDisconnectedSpace (X s) := by
  have _ := hS
  have _ := hX
  constructor
  · intro h s
    rw [hereditarilyDisconnected_iff]
    have hsum := hereditarilyDisconnected_iff.1 h
    intro A hA x hx y hy
    have himg : IsPreconnected (Sigma.mk s '' A : Set (Σ t, X t)) :=
      hA.image _ (continuous_sigmaMk (i := s)).continuousOn
    exact sigmaMk_injective_aux s
      (hsum _ himg (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
  · intro h
    have : ∀ s, TotallyDisconnectedSpace (X s) := h
    infer_instance

/-- Engelking 6.2.13. For a non-empty index set and non-empty summands, the sum of the family is zero-dimensional
if and only if every summand is zero-dimensional. -/
theorem isZeroDimensional_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hS : Nonempty S) (hX : ∀ s, Nonempty (X s)) :
    IsZeroDimensional (Σ s, X s) ↔ ∀ s, IsZeroDimensional (X s) := by
  constructor
  · intro h s
    obtain ⟨_, hT1, hZ⟩ := isZeroDimensional_iff.1 h
    rw [isZeroDimensional_iff]
    refine ⟨hX s, (Topology.IsEmbedding.sigmaMk (i := s)).t1Space, ?_⟩
    refine ZeroDimensionalSpace.of_isTopologicalBasis
      (u := (fun C : Set (Σ t, X t) => Sigma.mk s ⁻¹' C) '' {C : Set (Σ t, X t) | IsClopen C}) ?_ ?_
    · rintro _ ⟨C, hC, rfl⟩
      exact hC.preimage continuous_sigmaMk
    · apply TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
      · rintro _ ⟨C, hC, rfl⟩
        exact hC.isOpen.preimage continuous_sigmaMk
      · intro a U haU hUo
        have hopen : IsOpen (Sigma.mk s '' U : Set (Σ t, X t)) :=
          (Topology.IsOpenEmbedding.sigmaMk (i := s)).isOpenMap U hUo
        obtain ⟨C, hC, haC, hCU⟩ := exists_isClopen_mem_of_isOpen hopen ⟨a, haU, rfl⟩
        refine ⟨Sigma.mk s ⁻¹' C, ⟨C, hC, rfl⟩, haC, ?_⟩
        intro y hy
        obtain ⟨z, hz, hzy⟩ := hCU hy
        obtain rfl := sigmaMk_injective_aux s hzy
        exact hz
  · intro h
    have hZ : ∀ s, ZeroDimensionalSpace (X s) := fun s => (isZeroDimensional_iff.1 (h s)).2.2
    have hT1 : ∀ s, T1Space (X s) := fun s => (isZeroDimensional_iff.1 (h s)).2.1
    obtain ⟨s0⟩ := hS
    rw [isZeroDimensional_iff]
    refine ⟨?_, ?_, ?_⟩
    · obtain ⟨x0⟩ := hX s0
      exact ⟨⟨s0, x0⟩⟩
    · have : ∀ s, T1Space (X s) := hT1
      infer_instance
    · have hZ' : ∀ s, ZeroDimensionalSpace (X s) := hZ
      refine ZeroDimensionalSpace.of_isTopologicalBasis
        (u := {C : Set (Σ t, X t) | ∃ (s : S) (V : Set (X s)), IsClopen V ∧ C = Sigma.mk s '' V}) ?_ ?_
      · rintro C ⟨s, V, hV, rfl⟩
        exact isClopen_sigmaMk_image hV
      · apply TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
        · rintro C ⟨s, V, hV, rfl⟩
          exact (isClopen_sigmaMk_image hV).isOpen
        · rintro ⟨s, a⟩ U haU hUo
          have := hZ' s
          have hpre : IsOpen (Sigma.mk s ⁻¹' U : Set (X s)) := hUo.preimage continuous_sigmaMk
          obtain ⟨V, hV, haV, hVU⟩ := exists_isClopen_mem_of_isOpen hpre haU
          refine ⟨Sigma.mk s '' V, ⟨s, V, hV, rfl⟩, ⟨a, haV, rfl⟩, ?_⟩
          rintro _ ⟨y, hy, rfl⟩
          exact hVU hy

/-- Engelking 6.2.13. For a non-empty index set and non-empty summands, the sum of the family is strongly
zero-dimensional if and only if every summand is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_sigma_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hS : Nonempty S) (hX : ∀ s, Nonempty (X s)) :
    IsStronglyZeroDimensional (Σ s, X s) ↔ ∀ s, IsStronglyZeroDimensional (X s) := by
  constructor
  · intro hsum s
    have hsT : IsTychonoff (Σ t, X t) := hsum.2.1
    have hXT : IsTychonoff (X s) := by
      obtain ⟨h1, h2⟩ := isTychonoff_iff.1 hsT
      exact isTychonoff_iff.2
        ⟨(Topology.IsEmbedding.sigmaMk (i := s)).t1Space,
          (Topology.IsEmbedding.sigmaMk (i := s)).isInducing.completelyRegularSpace⟩
    refine (isStronglyZeroDimensional_iff_clopen_between (hX s) hXT).2 ?_
    intro A B hAB
    obtain ⟨F, hF, hF0, hF1⟩ := hAB
    have hsep : CompletelySeparated (Sigma.mk s '' A : Set (Σ t, X t)) (Sigma.mk s '' B) := by
      refine ⟨sigmaGlue s F 0, sigmaGlue_continuous s hF 0, ?_, ?_⟩
      · rintro _ ⟨a, ha, rfl⟩
        rw [sigmaGlue_mk]
        exact hF0 a ha
      · rintro _ ⟨b, hb, rfl⟩
        rw [sigmaGlue_mk]
        exact hF1 b hb
    obtain ⟨U', hU'c, hU'A, hU'B⟩ :=
      (isStronglyZeroDimensional_iff_clopen_between hsum.1 hsT).1 hsum _ _ hsep
    refine ⟨Sigma.mk s ⁻¹' U', hU'c.preimage continuous_sigmaMk, ?_, ?_⟩
    · intro a ha
      show Sigma.mk s a ∈ U'
      exact hU'A (mem_image_of_mem _ ha)
    · intro a ha hb
      have ha' : Sigma.mk s a ∈ U' := ha
      exact hU'B ha' (mem_image_of_mem _ hb)
  · intro h
    have hXne : ∀ s, Nonempty (X s) := fun s => (h s).1
    have hXT : ∀ s, IsTychonoff (X s) := fun s => (h s).2.1
    have hsne : Nonempty (Σ t, X t) := by
      obtain ⟨s0⟩ := hS
      obtain ⟨x0⟩ := hX s0
      exact ⟨⟨s0, x0⟩⟩
    have hsT : IsTychonoff (Σ t, X t) := by
      have hT1 : ∀ t, T1Space (X t) := fun t => (isTychonoff_iff.1 (hXT t)).1
      have hCR : ∀ t, CompletelyRegularSpace (X t) := fun t => (isTychonoff_iff.1 (hXT t)).2
      refine isTychonoff_iff.2 ⟨inferInstance, ⟨fun p K hK hpK => ?_⟩⟩
      obtain ⟨s, y⟩ := p
      have hKs : IsClosed (Sigma.mk s ⁻¹' K : Set (X s)) := hK.preimage continuous_sigmaMk
      obtain ⟨g, hg, hgy, hgK⟩ := (hCR s).completely_regular y _ hKs hpK
      refine ⟨sigmaGlue s g 1, sigmaGlue_continuous s hg 1, ?_, ?_⟩
      · rw [sigmaGlue_mk]
        exact hgy
      · rintro ⟨t, z⟩ hq
        show sigmaGlue s g 1 ⟨t, z⟩ = 1
        by_cases h' : t = s
        · subst h'
          rw [sigmaGlue_mk]
          exact hgK hq
        · exact sigmaGlue_ne h' g 1 z
    refine (isStronglyZeroDimensional_iff_clopen_between hsne hsT).2 ?_
    intro A B hAB
    obtain ⟨G, hG, hG0, hG1⟩ := hAB
    have hloc : ∀ s, ∃ U : Set (X s), IsClopen U ∧ {x : X s | Sigma.mk s x ∈ A} ⊆ U ∧
        U ⊆ {x : X s | Sigma.mk s x ∈ B}ᶜ := by
      intro s
      have hsep : CompletelySeparated {x : X s | Sigma.mk s x ∈ A} {x : X s | Sigma.mk s x ∈ B} := by
        refine ⟨fun x => G (Sigma.mk s x), hG.comp continuous_sigmaMk, ?_, ?_⟩
        · intro x hx
          exact hG0 _ hx
        · intro x hx
          exact hG1 _ hx
      exact (isStronglyZeroDimensional_iff_clopen_between (hXne s) (hXT s)).1 (h s) _ _ hsep
    choose U hUc hUA hUB using hloc
    refine ⟨{p : Σ t, X t | p.2 ∈ U p.1}, isClopen_sigma_of hUc, ?_, ?_⟩
    · rintro ⟨s, x⟩ hx
      show x ∈ U s
      exact hUA s hx
    · rintro ⟨s, x⟩ hx hb
      have hx' : x ∈ U s := hx
      exact hUB s hx' hb

end Engelking

end I6_2_13

section I6_2_14

open Set Topology
namespace Engelking

universe u

/-- A point of a product, with coordinate `s` replaced by a variable, embeds the factor `X s`. -/
private theorem isEmbedding_update_aux_I6_2_14 {S : Type u} [DecidableEq S] {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (x : ∀ s, X s) (s : S) :
    Topology.IsEmbedding (fun y : X s => Function.update x s y) :=
  Function.LeftInverse.isEmbedding (f := fun z : (∀ t, X t) => z s) (by intro y; simp)
    (continuous_apply s) (continuous_const.update s continuous_id)

/-- Zero-dimensionality is invariant under homeomorphisms. -/
private theorem isZeroDimensional_of_homeomorph_aux {A : Type u} {B : Type u}
    [TopologicalSpace A] [TopologicalSpace B] (e : A ≃ₜ B) (hA : IsZeroDimensional A) :
    IsZeroDimensional B := by
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hA
  have hT1 : T1Space B := e.symm.isEmbedding.t1Space
  refine isZeroDimensional_iff.2 ⟨⟨e hne.some⟩, hT1, ?_⟩
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (e.symm.isInducing.isTopologicalBasis (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZ))
  rintro _ ⟨C, hC, rfl⟩
  exact IsClopen.preimage hC e.symm.continuous

/-- Engelking 6.2.14. A product of a nonempty family of nonempty spaces is hereditarily disconnected
exactly when each factor is hereditarily disconnected. (Hereditary disconnectedness is Mathlib's
`TotallyDisconnectedSpace`.) -/
theorem hereditarilyDisconnected_pi_iff {S : Type u} (hS : Nonempty S) (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] (hX : ∀ s, Nonempty (X s)) :
    TotallyDisconnectedSpace (∀ s, X s) ↔ ∀ s, TotallyDisconnectedSpace (X s) := by
  have _ := hS
  classical
  constructor
  · intro h s
    let x : ∀ t, X t := fun t => (hX t).some
    have hg := isEmbedding_update_aux_I6_2_14 x s
    have hsub := totallyDisconnectedSpace_subtype_of_totallyDisconnectedSpace h
      (Set.range (fun y : X s => Function.update x s y))
    exact Homeomorph.totallyDisconnectedSpace hg.toHomeomorph.symm
  · intro h
    exact Pi.totallyDisconnectedSpace

/-- Engelking 6.2.14. A product of a nonempty family of nonempty spaces is zero-dimensional
exactly when each factor is zero-dimensional (in the glossary sense, `Engelking.IsZeroDimensional`). -/
theorem isZeroDimensional_pi_iff {S : Type u} (hS : Nonempty S) (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] (hX : ∀ s, Nonempty (X s)) :
    IsZeroDimensional (∀ s, X s) ↔ ∀ s, IsZeroDimensional (X s) := by
  have _ := hS
  classical
  constructor
  · intro h s
    let x : ∀ t, X t := fun t => (hX t).some
    have hg := isEmbedding_update_aux_I6_2_14 x s
    have hsub := isZeroDimensional_subtype_of_isZeroDimensional h
      (Set.range (fun y : X s => Function.update x s y)) (Set.range_nonempty _)
    exact isZeroDimensional_of_homeomorph_aux hg.toHomeomorph.symm hsub
  · intro h
    have hcl : ∀ s, ZeroDimensionalSpace (X s) := fun s => (isZeroDimensional_iff.1 (h s)).2.2
    have ht1 : ∀ s, T1Space (X s) := fun s => (isZeroDimensional_iff.1 (h s)).2.1
    have hne : Nonempty (∀ s, X s) := ⟨fun s => (hX s).some⟩
    refine isZeroDimensional_iff.2 ⟨hne, inferInstance, ?_⟩
    refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
      (isTopologicalBasis_pi (T := fun s => {C : Set (X s) | IsClopen C})
        (fun s => zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 (hcl s)))
    rintro S ⟨U, F, hU, rfl⟩
    have hU' : ∀ a ∈ F, IsClopen (U a) := fun a ha => hU a ha
    exact ⟨isClosed_set_pi fun a ha => (hU' a (Finset.mem_coe.1 ha)).isClosed,
      isOpen_set_pi F.finite_toSet fun a ha => (hU' a (Finset.mem_coe.1 ha)).isOpen⟩

end Engelking

end I6_2_14

section I6_2_15

open Set Topology
namespace Engelking

universe u v

/-- A product of zero-dimensional spaces, each nonempty, is zero-dimensional. This is the second half of
Engelking 6.2.14, stated without the non-emptiness of the index set. -/
private theorem isZeroDimensional_pi_aux {S : Type v} (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] (hX : ∀ s, IsZeroDimensional (X s)) (hne : ∀ s, Nonempty (X s)) :
    IsZeroDimensional (∀ s, X s) := by
  have hcl : ∀ s, ZeroDimensionalSpace (X s) := fun s => (isZeroDimensional_iff.1 (hX s)).2.2
  have ht1 : ∀ s, T1Space (X s) := fun s => (isZeroDimensional_iff.1 (hX s)).2.1
  have hn : Nonempty (∀ s, X s) := ⟨fun s => (hne s).some⟩
  refine isZeroDimensional_iff.2 ⟨hn, inferInstance, ?_⟩
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (isTopologicalBasis_pi (T := fun s => {C : Set (X s) | IsClopen C})
      (fun s => zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 (hcl s)))
  rintro _ ⟨U, F, hU, rfl⟩
  have hU' : ∀ a ∈ F, IsClopen (U a) := fun a ha => hU a ha
  exact ⟨isClosed_set_pi fun a ha => (hU' a (Finset.mem_coe.1 ha)).isClosed,
    isOpen_set_pi F.finite_toSet fun a ha => (hU' a (Finset.mem_coe.1 ha)).isOpen⟩

/-- Engelking 6.2.15. The limit of an inverse system whose spaces are all hereditarily disconnected
is hereditarily disconnected. -/
theorem totallyDisconnectedSpace_limit_inverseSystem {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X)
    (hX : ∀ σ, TotallyDisconnectedSpace (X σ)) :
    TotallyDisconnectedSpace S.Limit := by
  -- The limit is a subspace of the product, and a product of hereditarily disconnected spaces is
  -- hereditarily disconnected (Theorem 6.1.21 via Mathlib's `Pi` instance).
  have : ∀ σ, TotallyDisconnectedSpace (X σ) := hX
  have : TotallyDisconnectedSpace (∀ σ, X σ) := Pi.totallyDisconnectedSpace
  exact totallyDisconnectedSpace_subtype_of_totallyDisconnectedSpace inferInstance {x | S.IsThread x}

/-- Engelking 6.2.15. The limit of an inverse system whose spaces are all zero-dimensional is either
empty or zero-dimensional. -/
theorem isEmpty_or_isZeroDimensional_limit_inverseSystem {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X)
    (hX : ∀ σ, IsZeroDimensional (X σ)) :
    IsEmpty S.Limit ∨ IsZeroDimensional S.Limit := by
  by_cases hemp : ∃ σ, IsEmpty (X σ)
  · -- Some factor is empty, so the product is empty and so is its subspace `S.Limit`.
    obtain ⟨σ, hσ⟩ := hemp
    left
    have : IsEmpty (∀ τ, X τ) := ⟨fun f => hσ.false (f σ)⟩
    exact ⟨fun x => IsEmpty.false x.1⟩
  · -- All factors are nonempty, so the product is zero-dimensional.
    have hne : ∀ σ, Nonempty (X σ) := fun σ => not_isEmpty_iff.1 (fun h => hemp ⟨σ, h⟩)
    have hprod : IsZeroDimensional (∀ σ, X σ) := isZeroDimensional_pi_aux X hX hne
    by_cases hL : Nonempty S.Limit
    · obtain ⟨x⟩ := hL
      right
      exact isZeroDimensional_subtype_of_isZeroDimensional hprod {x | S.IsThread x} ⟨x.1, x.2⟩
    · exact Or.inl (not_nonempty_iff.1 hL)

end Engelking

end I6_2_15

section I6_2_19

open Set Topology
namespace Engelking

-- A coordinate of `z - w` is bounded by the Hilbert distance of `z` and `w`.
private lemma coord_abs_le_dist (z w : HilbertSpace) (i : ℕ) : |z i - w i| ≤ dist z w := by
  rw [hilbert_dist_eq, ← Real.sqrt_sq_eq_abs]
  exact Real.sqrt_le_sqrt ((summable_hilbert_sq_sub z w).le_tsum i (fun j _ => sq_nonneg _))

-- A real sequence whose squares are summable is square-summable.
private lemma memℓp_two_of_summable {f : ℕ → ℝ} (hf : Summable fun i => f i ^ 2) :
    Memℓp f 2 := by
  apply memℓp_gen
  simpa [Real.rpow_two, Real.norm_eq_abs, sq_abs] using hf

-- The first `n` coordinates of a rational sequence `s`, all other coordinates zero.
private noncomputable def trFun (n : ℕ) (s : ℕ → ℚ) : ℕ → ℝ :=
  fun i => if i < n then ((s i : ℚ) : ℝ) else 0

private lemma trFun_summable (n : ℕ) (s : ℕ → ℚ) : Summable fun i => trFun n s i ^ 2 := by
  refine summable_of_ne_finset_zero (s := Finset.range n) (fun i hi => ?_)
  have : ¬ i < n := fun h => hi (Finset.mem_range.2 h)
  simp [trFun, this]

private noncomputable def tr (n : ℕ) (s : ℕ → ℚ) : HilbertSpace :=
  ⟨trFun n s, memℓp_two_of_summable (trFun_summable n s)⟩

private lemma tr_apply (n : ℕ) (s : ℕ → ℚ) (i : ℕ) :
    tr n s i = if i < n then ((s i : ℚ) : ℝ) else 0 := rfl

private lemma tr_mem (n : ℕ) (s : ℕ → ℚ) : tr n s ∈ example619Set := by
  show ∀ i, ∃ q : ℚ, tr n s i = q
  intro i
  by_cases h : i < n
  · exact ⟨s i, by simp [tr_apply, h]⟩
  · exact ⟨0, by simp [tr_apply, h]⟩

private noncomputable def ptX (n : ℕ) (s : ℕ → ℚ) : ↥example619Set := ⟨tr n s, tr_mem n s⟩

private lemma tr_zero (s : ℕ → ℚ) : tr 0 s = 0 := by
  apply lp.ext
  funext i
  simp [tr_apply]

private lemma tr_succ_of_zero (s : ℕ → ℚ) (n : ℕ) (h : s n = 0) : tr (n + 1) s = tr n s := by
  apply lp.ext
  funext i
  by_cases hi : i < n
  · simp [tr_apply, hi, Nat.lt_succ_of_lt hi]
  · by_cases hin : i = n
    · simp [tr_apply, hin, h]
    · have h2 : ¬ i < n + 1 := by omega
      simp [tr_apply, hi, h2]

-- A point `x` of `example619Set` at distance at least one from the origin on coordinate `i`
-- cannot lie in the open unit ball about the origin.
private lemma abs_coord_lt_one (x₀ z : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (hz : z ∈ Metric.ball x₀ 1) (i : ℕ) : |(z : HilbertSpace) i| < 1 := by
  have h1 := coord_abs_le_dist (z : HilbertSpace) (x₀ : HilbertSpace) i
  have h2 : dist (z : HilbertSpace) (x₀ : HilbertSpace) < 1 := by
    rw [← Subtype.dist_eq]
    exact Metric.mem_ball.1 hz
  rw [hx₀] at h1 h2
  simp only [lp.coeFn_zero, Pi.zero_apply, sub_zero] at h1
  exact lt_of_le_of_lt h1 h2

-- The step predicates of the book's construction. `Gset U n s q` says that the point whose
-- first `n + 1` coordinates are those of `s`, with coordinate `n` replaced by `q / (n+1)`, lies in `U`.
-- `Wstep U n s k` says that `k` is a good index for the next coordinate.
private abbrev Gset (U : Set ↥example619Set) (n : ℕ) (s : ℕ → ℚ) (q : ℚ) : Prop :=
  ptX (n + 1) (Function.update s n (q / ((n : ℚ) + 1))) ∈ U

private abbrev Wstep (U : Set ↥example619Set) (n : ℕ) (s : ℕ → ℚ) (k : ℕ) : Prop :=
  Gset U n s (k : ℚ) ∧ ¬ Gset U n s ((k : ℚ) + 1)

open Classical in
private noncomputable def stepCoord (U : Set ↥example619Set) (n : ℕ) (s : ℕ → ℚ) : ℚ :=
  if h : ∃ k : ℕ, Wstep U n s k then ((Classical.choose h : ℕ) : ℚ) / ((n : ℚ) + 1) else 0

private noncomputable def seqP (U : Set ↥example619Set) : ℕ → ℕ → ℚ
  | 0 => fun _ => 0
  | n + 1 => Function.update (seqP U n) n (stepCoord U n (seqP U n))

private lemma seqP_support (U : Set ↥example619Set) : ∀ n i, n ≤ i → seqP U n i = 0 := by
  intro n
  induction n with
  | zero => intro i _; rfl
  | succ n ih =>
    intro i hi
    show Function.update (seqP U n) n (stepCoord U n (seqP U n)) i = 0
    rw [Function.update_of_ne (show i ≠ n by omega), ih i (by omega)]

private lemma seqP_coh (U : Set ↥example619Set) (k m i : ℕ) (hi : i < k) (hkm : k ≤ m) :
    seqP U m i = seqP U k i := by
  induction hkm with
  | refl => rfl
  | @step m h ih =>
    have hne : i ≠ m := Nat.ne_of_lt (lt_of_lt_of_le hi h)
    show Function.update (seqP U m) m (stepCoord U m (seqP U m)) i = seqP U k i
    rw [Function.update_of_ne hne, ih]

private noncomputable def aSeq (U : Set ↥example619Set) (i : ℕ) : ℚ := seqP U (i + 1) i

private lemma seqP_eq_aSeq (U : Set ↥example619Set) {i m : ℕ} (h : i < m) :
    seqP U m i = aSeq U i :=
  seqP_coh U (i + 1) m i (Nat.lt_succ_self i) h

-- Some index `k` is good, provided the current point lies in `U`: the least `j` at which the
-- point leaves `U` gives the witness.
private lemma exists_wstep (x₀ : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (U : Set ↥example619Set) (hUV : U ⊆ Metric.ball x₀ 1) (n : ℕ) (s : ℕ → ℚ)
    (hs : ∀ i, n ≤ i → s i = 0) (hin : ptX n s ∈ U) : ∃ k : ℕ, Wstep U n s k := by
  classical
  have hG0 : Gset U n s ((0 : ℕ) : ℚ) := by
    show ptX (n + 1) (Function.update s n (((0 : ℕ) : ℚ) / ((n : ℚ) + 1))) ∈ U
    have e : Function.update s n (((0 : ℕ) : ℚ) / ((n : ℚ) + 1)) = s := by
      rw [Nat.cast_zero, zero_div, ← hs n le_rfl, Function.update_eq_self]
    rw [e]
    have e2 : ptX (n + 1) s = ptX n s := Subtype.ext (tr_succ_of_zero s n (hs n le_rfl))
    rw [e2]
    exact hin
  have hGn : ¬ Gset U n s ((n + 1 : ℕ) : ℚ) := by
    intro hmem
    have hc := abs_coord_lt_one x₀ _ hx₀ (hUV hmem) n
    have hv : (ptX (n + 1) (Function.update s n (((n + 1 : ℕ) : ℚ) / ((n : ℚ) + 1))) :
        HilbertSpace) n = 1 := by
      have h1 : ((n + 1 : ℕ) : ℚ) / ((n : ℚ) + 1) = 1 := by
        push_cast
        exact div_self (by positivity)
      show (if n < n + 1 then ((Function.update s n (((n + 1 : ℕ) : ℚ) / ((n : ℚ) + 1)) n : ℚ) : ℝ)
        else 0) = 1
      simp only [lt_add_one, ↓reduceIte, Function.update_self, h1, Rat.cast_one]
    rw [hv] at hc
    norm_num at hc
  have hex : ∃ j : ℕ, ¬ Gset U n s (j : ℚ) := ⟨n + 1, hGn⟩
  have hm0 : Nat.find hex ≠ 0 := fun h => Nat.find_spec hex (by rw [h]; exact hG0)
  obtain ⟨k, hk⟩ : ∃ k, Nat.find hex = k + 1 := ⟨Nat.find hex - 1, by omega⟩
  refine ⟨k, ?_, ?_⟩
  · exact not_not.1 (Nat.find_min hex (show k < Nat.find hex by omega))
  · have h := Nat.find_spec hex
    rw [hk] at h
    push_cast at h
    exact h

private lemma seqP_succ (x₀ : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (U : Set ↥example619Set) (hUV : U ⊆ Metric.ball x₀ 1) (n : ℕ)
    (hin : ptX n (seqP U n) ∈ U) :
    ∃ k : ℕ, Wstep U n (seqP U n) k ∧
      seqP U (n + 1) = Function.update (seqP U n) n ((k : ℚ) / ((n : ℚ) + 1)) := by
  have hex := exists_wstep x₀ hx₀ U hUV n (seqP U n) (seqP_support U n) hin
  refine ⟨Classical.choose hex, Classical.choose_spec hex, ?_⟩
  show Function.update (seqP U n) n (stepCoord U n (seqP U n)) = _
  simp only [stepCoord, hex, ↓reduceDIte]

private lemma inv_all (x₀ : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (U : Set ↥example619Set) (hxU : x₀ ∈ U) (hUV : U ⊆ Metric.ball x₀ 1) (n : ℕ) :
    ptX n (seqP U n) ∈ U := by
  induction n with
  | zero =>
    have e : ptX 0 (seqP U 0) = x₀ := by
      apply Subtype.ext
      rw [hx₀]
      exact tr_zero _
    rw [e]
    exact hxU
  | succ n ih =>
    obtain ⟨k, hk, hseq⟩ := seqP_succ x₀ hx₀ U hUV n ih
    rw [hseq]
    exact hk.1

-- Partial sums of the squares of the limit sequence are bounded by the squared radius.
private lemma partial_sq_le (x₀ : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (U : Set ↥example619Set) (hUV : U ⊆ Metric.ball x₀ 1) (N : ℕ)
    (hN : ptX N (seqP U N) ∈ U) :
    ∑ i ∈ Finset.range N, ((aSeq U i : ℚ) : ℝ) ^ 2 ≤ 1 := by
  have hball : dist (tr N (seqP U N)) (0 : HilbertSpace) < 1 := by
    have h := hUV hN
    rw [Metric.mem_ball, Subtype.dist_eq, hx₀] at h
    exact h
  rw [hilbert_dist_eq] at hball
  have hsum : ∑' i, (tr N (seqP U N) i - (0 : HilbertSpace) i) ^ 2 < 1 := by
    have h := (Real.sqrt_lt' one_pos).1 hball
    simpa using h
  calc ∑ i ∈ Finset.range N, ((aSeq U i : ℚ) : ℝ) ^ 2
      = ∑ i ∈ Finset.range N, (tr N (seqP U N) i - (0 : HilbertSpace) i) ^ 2 := by
        apply Finset.sum_congr rfl
        intro i hi
        have hi' : i < N := Finset.mem_range.1 hi
        simp [tr_apply, hi', seqP_eq_aSeq U hi']
    _ ≤ ∑' i, (tr N (seqP U N) i - (0 : HilbertSpace) i) ^ 2 :=
        (summable_hilbert_sq_sub _ _).sum_le_tsum _ (fun i _ => sq_nonneg _)
    _ ≤ 1 := hsum.le

-- The truncations of the limit sequence converge to it in `H`.
private lemma tail_tendsto (U : Set ↥example619Set) (A : HilbertSpace)
    (hA : ∀ i, A i = ((aSeq U i : ℚ) : ℝ)) :
    Filter.Tendsto (fun N => dist A (tr N (seqP U N))) Filter.atTop (nhds 0) := by
  have hlim := tendsto_sum_nat_add (fun i => (A i - (0 : HilbertSpace) i) ^ 2)
  have hsqrt := (Real.continuous_sqrt.tendsto 0).comp hlim
  rw [Real.sqrt_zero] at hsqrt
  refine Filter.Tendsto.congr (fun N => ?_) hsqrt
  show Real.sqrt (∑' k, (A (k + N) - (0 : HilbertSpace) (k + N)) ^ 2)
    = dist A (tr N (seqP U N))
  rw [hilbert_dist_eq]
  congr 1
  have hg : Summable fun i => (A i - tr N (seqP U N) i) ^ 2 :=
    summable_hilbert_sq_sub A (tr N (seqP U N))
  rw [← hg.sum_add_tsum_nat_add N]
  have h0 : ∑ i ∈ Finset.range N, (A i - tr N (seqP U N) i) ^ 2 = 0 := by
    apply Finset.sum_eq_zero
    intro i hi
    have hi' : i < N := Finset.mem_range.1 hi
    simp [tr_apply, hi', hA, seqP_eq_aSeq U hi']
  rw [h0, zero_add]
  apply tsum_congr
  intro k
  have hk : ¬ (k + N < N) := by omega
  simp [tr_apply, hk]

-- The point of the step with a bumped coordinate is at distance `1/(n+1)` from the next truncation.
private lemma dist_update_step (n k : ℕ) (s : ℕ → ℚ) :
    dist (tr (n + 1) (Function.update s n (((k : ℚ) + 1) / ((n : ℚ) + 1))) : HilbertSpace)
      (tr (n + 1) (Function.update s n ((k : ℚ) / ((n : ℚ) + 1)))) ≤ 1 / ((n : ℝ) + 1) := by
  rw [hilbert_dist_eq]
  have hsum : ∑' i, (tr (n + 1) (Function.update s n (((k : ℚ) + 1) / ((n : ℚ) + 1))) i
      - tr (n + 1) (Function.update s n ((k : ℚ) / ((n : ℚ) + 1))) i) ^ 2
      = (1 / ((n : ℝ) + 1)) ^ 2 := by
    rw [tsum_eq_single n]
    · have hv : tr (n + 1) (Function.update s n (((k : ℚ) + 1) / ((n : ℚ) + 1))) n
          - tr (n + 1) (Function.update s n ((k : ℚ) / ((n : ℚ) + 1))) n
          = 1 / ((n : ℝ) + 1) := by
        simp only [tr_apply, lt_add_one, ↓reduceIte, Function.update_self]
        push_cast
        field_simp
        ring
      simp only [hv]
    · intro b hb
      simp [tr_apply, Function.update_of_ne hb]
  rw [hsum, Real.sqrt_sq (by positivity)]

private lemma compl_point (x₀ : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (U : Set ↥example619Set) (hUV : U ⊆ Metric.ball x₀ 1) (n : ℕ)
    (hin : ptX n (seqP U n) ∈ U) :
    ∃ z : ↥example619Set, z ∉ U ∧
      dist (z : HilbertSpace) (tr (n + 1) (seqP U (n + 1))) ≤ 1 / ((n : ℝ) + 1) := by
  obtain ⟨k, hk, hseq⟩ := seqP_succ x₀ hx₀ U hUV n hin
  refine ⟨ptX (n + 1) (Function.update (seqP U n) n (((k : ℚ) + 1) / ((n : ℚ) + 1))), hk.2, ?_⟩
  rw [hseq]
  exact dist_update_step n k (seqP U n)

/-- Engelking 6.2.19. The space `example619Set` of rational-coordinate points of the Hilbert space is
hereditarily disconnected (in the glossary sense, Mathlib's `TotallyDisconnectedSpace`). -/
theorem example619Set_totallyDisconnectedSpace :
    TotallyDisconnectedSpace ↥example619Set := by
  rw [hereditarilyDisconnected_iff]
  intro A hA x hx y hy
  by_contra hxy
  have hne : (x : HilbertSpace) ≠ (y : HilbertSpace) := fun h => hxy (Subtype.ext h)
  obtain ⟨i, hi⟩ : ∃ i, (x : HilbertSpace) i ≠ (y : HilbertSpace) i := by
    by_contra h
    simp only [not_exists, ne_eq, not_not] at h
    exact hne (lp.ext (funext h))
  -- Along coordinate `i` the set `A` maps onto a preconnected subset of `ℝ`, which cannot contain
  -- an irrational number between two of its values since its values are rational.
  have key : ∀ p q : ↥example619Set, p ∈ A → q ∈ A →
      (p : HilbertSpace) i < (q : HilbertSpace) i → False := by
    intro p q hp hq hpq
    have hc : Continuous (fun z : ↥example619Set => (z : HilbertSpace) i) := by
      refine (LipschitzWith.of_dist_le_mul (K := 1) fun z w => ?_).continuous
      simpa [Real.dist_eq, Subtype.dist_eq] using coord_abs_le_dist (z : HilbertSpace) (w : HilbertSpace) i
    have hpc : IsPreconnected ((fun z : ↥example619Set => (z : HilbertSpace) i) '' A) :=
      hA.image _ hc.continuousOn
    obtain ⟨t, ht, ht1, ht2⟩ := exists_irrational_btwn hpq
    have hmem : t ∈ (fun z : ↥example619Set => (z : HilbertSpace) i) '' A :=
      hpc.Icc_subset ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩ ⟨ht1.le, ht2.le⟩
    obtain ⟨z, _, hzt⟩ := hmem
    obtain ⟨r, hr⟩ : ∃ r : ℚ, (z : HilbertSpace) i = r :=
      (z.2 : ∀ j, ∃ r : ℚ, (z : HilbertSpace) j = r) i
    exact ht ⟨r, hr.symm.trans hzt⟩
  rcases lt_or_gt_of_ne hi with h | h
  · exact key x y hx hy h
  · exact key y x hy hx h

/-- Engelking 6.2.19. Let `x₀` be the origin of `example619Set`. Any open neighbourhood `U` of `x₀`
that lies in the open ball of radius `1` about `x₀` has non-empty frontier, so no such `U` is
open-and-closed. -/
theorem example619Set_frontier_nonempty_of_isNbhd_subset_ball
    (x₀ : ↥example619Set) (hx₀ : (x₀ : HilbertSpace) = 0)
    (U : Set ↥example619Set) (hU : IsNbhd x₀ U) (hUV : U ⊆ Metric.ball x₀ 1) :
    (frontier U).Nonempty := by
  classical
  have hxU : x₀ ∈ U := hU.2
  have hinv : ∀ n, ptX n (seqP U n) ∈ U := fun n => inv_all x₀ hx₀ U hxU hUV n
  have hbound : ∀ N, ∑ i ∈ Finset.range N, ((aSeq U i : ℚ) : ℝ) ^ 2 ≤ 1 :=
    fun N => partial_sq_le x₀ hx₀ U hUV N (hinv N)
  have hsum : Summable fun i => ((aSeq U i : ℚ) : ℝ) ^ 2 :=
    summable_of_sum_range_le (fun i => sq_nonneg _) hbound
  obtain ⟨A, hA⟩ : ∃ A : HilbertSpace, ∀ i, A i = ((aSeq U i : ℚ) : ℝ) :=
    ⟨⟨fun i => ((aSeq U i : ℚ) : ℝ), memℓp_two_of_summable hsum⟩, fun i => rfl⟩
  have hAX : A ∈ example619Set := by
    show ∀ i, ∃ q : ℚ, A i = q
    intro i
    exact ⟨aSeq U i, hA i⟩
  have hT := tail_tendsto U A hA
  rw [frontier_eq_closure_inter_closure]
  refine ⟨⟨A, hAX⟩, ?_, ?_⟩
  · rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨N, hN⟩ := ((tendsto_order.1 hT).2 ε hε).exists
    exact ⟨ptX N (seqP U N), hinv N, by rw [Subtype.dist_eq]; exact hN⟩
  · rw [Metric.mem_closure_iff]
    intro ε hε
    have h1 : Filter.Tendsto (fun n : ℕ => dist A (tr (n + 1) (seqP U (n + 1))))
        Filter.atTop (nhds 0) :=
      hT.comp (Filter.tendsto_add_atTop_nat 1)
    have h2 : Filter.Tendsto (fun n : ℕ => (1 : ℝ) / ((n : ℝ) + 1)) Filter.atTop (nhds 0) :=
      tendsto_one_div_add_atTop_nhds_zero_nat
    obtain ⟨n, hn1, hn2⟩ := (((tendsto_order.1 h1).2 (ε / 2) (half_pos hε)).and
      ((tendsto_order.1 h2).2 (ε / 2) (half_pos hε))).exists
    obtain ⟨z, hzU, hz⟩ := compl_point x₀ hx₀ U hUV n (hinv n)
    refine ⟨z, hzU, ?_⟩
    have hz' : dist (tr (n + 1) (seqP U (n + 1))) (z : HilbertSpace) < ε / 2 := by
      rw [dist_comm]
      exact lt_of_le_of_lt hz hn2
    rw [Subtype.dist_eq]
    calc dist A (z : HilbertSpace)
        ≤ dist A (tr (n + 1) (seqP U (n + 1))) + dist (tr (n + 1) (seqP U (n + 1)))
            (z : HilbertSpace) := dist_triangle _ _ _
      _ < ε / 2 + ε / 2 := add_lt_add hn1 hz'
      _ = ε := add_halves ε

/-- Engelking 6.2.19. The space `example619Set` is not zero-dimensional (in the glossary sense,
`IsZeroDimensional`). -/
theorem example619Set_not_isZeroDimensional :
    ¬ IsZeroDimensional ↥example619Set := by
  rintro ⟨_, _, B, hB, hcl⟩
  have hx0mem : (0 : HilbertSpace) ∈ example619Set := by
    show ∀ i, ∃ q : ℚ, (0 : HilbertSpace) i = q
    intro i
    exact ⟨0, by simp⟩
  let x₀ : ↥example619Set := ⟨0, hx0mem⟩
  have hx₀ : (x₀ : HilbertSpace) = 0 := rfl
  obtain ⟨U, hUB, hxU, hUsub⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x₀ (Metric.ball x₀ 1)
    ⟨Metric.isOpen_ball, Metric.mem_ball_self one_pos⟩
  have hfr := example619Set_frontier_nonempty_of_isNbhd_subset_ball x₀ hx₀ U
    ⟨(hcl U hUB).isOpen, hxU⟩ hUsub
  rw [(hcl U hUB).frontier_eq] at hfr
  exact Set.not_nonempty_empty hfr

end Engelking

end I6_2_19

section I6_2_21

open Set Topology
namespace Engelking

universe u v

/-- In a compact Hausdorff space, a point `z` and an open set `U` containing the component of `z`
are separated by a clopen set: some clopen `K` contains `z` and lies inside `U`. The component is
the intersection of the clopen sets containing `z`, and compactness reduces this to a finite
intersection, which is again clopen. -/
private lemma exists_clopen_between_component {Z : Type u} [TopologicalSpace Z] [T2Space Z]
    [CompactSpace Z] (z : Z) (U : Set Z) (hU : IsOpen U) (hC : connectedComponent z ⊆ U) :
    ∃ K : Set Z, IsClopen K ∧ z ∈ K ∧ K ⊆ U := by
  have hI : (⋂ s : {s : Set Z // IsClopen s ∧ z ∈ s}, s.1) ⊆ U := by
    rw [← connectedComponent_eq_iInter_isClopen]
    exact hC
  have hcl : IsCompact Uᶜ := hU.isClosed_compl.isCompact
  obtain ⟨T, hT⟩ := hcl.elim_finite_subfamily_closed
    (fun s : {s : Set Z // IsClopen s ∧ z ∈ s} => s.1) (fun s => s.2.1.isClosed)
    (Set.disjoint_left.2 fun y hy1 hy2 => hy1 (hI hy2))
  refine ⟨⋂ s ∈ T, s.1, isClopen_biInter_finset (fun s _ => s.2.1), mem_iInter₂.2 fun s _ => s.2.2, ?_⟩
  intro k hk
  by_contra hkU
  exact Set.disjoint_left.1 hT hkU hk

/-- Core step of 6.2.21. Let `A` be closed in `X` and `x ∉ A` be such that no point of `A` lies in
the fibre-component of `x`. Then some open neighbourhood `V` of `x` has no point whose
fibre-component meets `A`. The book's argument: the component `C` of `x` in its fibre `F` is
cut out of `F` by a clopen piece `K` inside `X \ A`; the two compact pieces of `F` are separated
by open sets, and since `f` is closed the separation extends to a neighbourhood of the fibre.
Components of fibres are connected, so they cannot cross between the two separated sets. -/
private lemma exists_nbhd_avoid {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) (A : Set X) (hA : IsClosed A) (x : X)
    (hx : ∀ a ∈ A, ¬ fiberComponentRel f a x) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∀ z ∈ V, ∀ a ∈ A, ¬ fiberComponentRel f a z := by
  have : T2Space X := hf.1
  have hfc : Continuous f := hf.2.1.1
  have hFc : IsCompact (f ⁻¹' {f x}) := hf.2.2 (f x)
  have hxF : x ∈ f ⁻¹' {f x} := Set.mem_singleton (f x)
  -- The component of `x` in its fibre avoids `A`.
  have hCU : connectedComponentIn (f ⁻¹' {f x}) x ⊆ Aᶜ := by
    intro w hw hwA
    exact hx w hwA (fiberComponentRel_symm f hw)
  have : CompactSpace (f ⁻¹' {f x}) := isCompact_iff_compactSpace.1 hFc
  have hsub : connectedComponent (⟨x, hxF⟩ : (f ⁻¹' {f x})) ⊆ Subtype.val ⁻¹' Aᶜ := by
    intro w hw
    have hpc : IsPreconnected (Subtype.val '' connectedComponent (⟨x, hxF⟩ : (f ⁻¹' {f x}))) :=
      isPreconnected_connectedComponent.image _ continuous_subtypeVal.continuousOn
    have hsubs : Subtype.val '' connectedComponent (⟨x, hxF⟩ : (f ⁻¹' {f x}))
        ⊆ connectedComponentIn (f ⁻¹' {f x}) x := by
      refine hpc.subset_connectedComponentIn (mem_image_of_mem _ mem_connectedComponent) ?_
      rintro _ ⟨w', -, rfl⟩
      exact w'.2
    exact hCU (hsubs (mem_image_of_mem _ hw))
  obtain ⟨K, hK, hxK, hKU⟩ := exists_clopen_between_component (⟨x, hxF⟩ : (f ⁻¹' {f x}))
    (Subtype.val ⁻¹' Aᶜ) (hA.isOpen_compl.preimage continuous_subtypeVal) hsub
  -- The two compact pieces of the fibre.
  have hPc : IsCompact (Subtype.val '' K) := (hK.isClosed.isCompact).image continuous_subtypeVal
  have hQc : IsCompact (Subtype.val '' Kᶜ) :=
    (hK.compl.isClosed.isCompact).image continuous_subtypeVal
  have hPQ : Subtype.val '' K ∩ Subtype.val '' Kᶜ = ∅ := by
    refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro w ⟨⟨k1, hk1, rfl⟩, ⟨k2, hk2, hk⟩⟩
    have hk21 : k2 = k1 := Subtype.ext hk
    exact hk2 (by rw [hk21]; exact hk1)
  obtain ⟨U1, U2, hU1, hU2, hPU1, hQU2, hU12⟩ :=
    isCompact_isCompact_separated_of_t2Space hPc hQc hPQ
  have hPA : Subtype.val '' K ⊆ Aᶜ := by
    rintro _ ⟨k, hk, rfl⟩
    exact hKU hk
  have hxA : x ∈ Aᶜ := hCU (mem_connectedComponentIn hxF)
  -- Enlarge the fibre-piece so that its first set lies in `X \ A`.
  have hG : IsOpen ((U1 ∩ Aᶜ) ∪ U2) := (hU1.inter hA.isOpen_compl).union hU2
  have hcov : f ⁻¹' {f x} ⊆ (U1 ∩ Aᶜ) ∪ U2 := by
    intro w hw
    by_cases hwK : (⟨w, hw⟩ : (f ⁻¹' {f x})) ∈ K
    · exact Or.inl ⟨hPU1 ⟨_, hwK, rfl⟩, hPA ⟨_, hwK, rfl⟩⟩
    · exact Or.inr (hQU2 ⟨_, hwK, rfl⟩)
  -- Closedness of `f` gives an open neighbourhood `W` of `f x` whose preimage is covered.
  have hfT : IsClosed (f '' ((U1 ∩ Aᶜ) ∪ U2)ᶜ) := hf.2.1.2 _ hG.isClosed_compl
  have hyW : f x ∈ (f '' ((U1 ∩ Aᶜ) ∪ U2)ᶜ)ᶜ := by
    rintro ⟨t, ht, hft⟩
    exact ht (hcov (show t ∈ f ⁻¹' {f x} from hft))
  have hWo : IsOpen (f '' ((U1 ∩ Aᶜ) ∪ U2)ᶜ)ᶜ := isOpen_compl_iff.2 hfT
  have hWG : ∀ z, f z ∈ (f '' ((U1 ∩ Aᶜ) ∪ U2)ᶜ)ᶜ → z ∈ (U1 ∩ Aᶜ) ∪ U2 := by
    intro z hz
    by_contra hzG
    exact hz ⟨z, hzG, rfl⟩
  refine ⟨(U1 ∩ Aᶜ) ∩ f ⁻¹' (f '' ((U1 ∩ Aᶜ) ∪ U2)ᶜ)ᶜ,
    (hU1.inter hA.isOpen_compl).inter (hWo.preimage hfc), ⟨⟨hPU1 ⟨⟨x, hxF⟩, hxK, rfl⟩, hxA⟩, hyW⟩,
    ?_⟩
  -- Saturation: a component meeting `V` cannot reach `A`.
  rintro z ⟨⟨hzU1, hzA⟩, hzW⟩ a ha hrel
  have hrel' : a ∈ connectedComponentIn (f ⁻¹' {f z}) z := fiberComponentRel_symm f hrel
  have hsubG : connectedComponentIn (f ⁻¹' {f z}) z ⊆ (U1 ∩ Aᶜ) ∪ U2 := by
    intro w hw
    apply hWG w
    have hfw : f w = f z := connectedComponentIn_subset _ _ hw
    show f w ∈ (f '' ((U1 ∩ Aᶜ) ∪ U2)ᶜ)ᶜ
    rw [hfw]
    exact hzW
  have hdisj : Disjoint (U1 ∩ Aᶜ) U2 :=
    (Set.disjoint_iff_inter_eq_empty.2 hU12).mono_left Set.inter_subset_left
  have hconn := isPreconnected_connectedComponentIn.subset_left_of_subset_union
    (hU1.inter hA.isOpen_compl) hU2 hdisj hsubG
    ⟨z, mem_connectedComponentIn (show z ∈ f ⁻¹' {f z} from Set.mem_singleton (f z)), hzU1, hzA⟩
  exact (hconn hrel').2 ha

/-- Engelking 6.2.21. For a perfect mapping `f`, the equivalence relation that identifies two points
exactly when they lie in the same connected component of a fibre of `f` is a closed equivalence
relation (in the sense of 2.4.D). -/
theorem isClosedEquivalence_fiberComponentSetoid {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsPerfectMapping f) :
    IsClosedEquivalence (fiberComponentSetoid f) := by
  rw [isClosedEquivalence_iff_union]
  intro A hA
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  simp only [Set.mem_compl_iff, Set.mem_ofPred_eq] at hx
  obtain ⟨V, hVo, hxV, hV⟩ := exists_nbhd_avoid hf A hA x (fun a ha h => hx ⟨a, ha, h⟩)
  refine ⟨V, fun z hz hzS => ?_, hVo, hxV⟩
  obtain ⟨a, ha, hza⟩ := hzS
  exact hV z hz a ha hza

end Engelking

end I6_2_21

section I6_2_23

open Set Topology
namespace Engelking

universe u v

/-- A preconnected subset of a fibre of a light mapping is a single point or empty. -/
private lemma subsingleton_of_preconnected_subset_fibre {Z : Type u} {Y : Type v} [TopologicalSpace Z]
    [TopologicalSpace Y] {h : Z → Y} (hh : IsLightMapping h) (y : Y) {S : Set Z} (hS : IsPreconnected S)
    (hST : S ⊆ h ⁻¹' {y}) : S.Subsingleton := by
  have hT : TotallyDisconnectedSpace ↥(h ⁻¹' {y}) := hh.2 y
  have himage : Subtype.val '' (Subtype.val ⁻¹' S : Set ↥(h ⁻¹' {y})) = S := by
    apply Subset.antisymm
    · rintro _ ⟨t, ht, rfl⟩
      exact ht
    · intro s hs
      exact ⟨⟨s, hST hs⟩, hs, rfl⟩
  have hS' : IsPreconnected (Subtype.val ⁻¹' S : Set ↥(h ⁻¹' {y})) :=
    Topology.IsInducing.subtypeVal.isPreconnected_image.1 (by rw [himage]; exact hS)
  intro a ha b hb
  have hpre := hS'.subsingleton (show (⟨a, hST ha⟩ : ↥(h ⁻¹' {y})) ∈ Subtype.val ⁻¹' S from ha)
    (show (⟨b, hST hb⟩ : ↥(h ⁻¹' {y})) ∈ Subtype.val ⁻¹' S from hb)
  exact congrArg Subtype.val hpre

/-- If `g₁` has connected fibres and `h₂ ∘ g₂ = h₁ ∘ g₁` with `h₂` light, then `g₂` is constant on the fibres of `g₁`. -/
private lemma fibre_const_of_factorization {X : Type u} {Y : Type v} {Z₁ Z₂ : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z₁] [TopologicalSpace Z₂]
    {f : X → Y} {g₁ : X → Z₁} {h₁ : Z₁ → Y} {g₂ : X → Z₂} {h₂ : Z₂ → Y}
    (hg₁ : IsMonotoneMapping g₁) (hg₂ : Continuous g₂) (hh₂ : IsLightMapping h₂)
    (hfac₁ : h₁ ∘ g₁ = f) (hfac₂ : h₂ ∘ g₂ = f) :
    ∀ x x', g₁ x = g₁ x' → g₂ x = g₂ x' := by
  intro x x' hxx'
  have hA : IsPreconnected (g₁ ⁻¹' {g₁ x}) := hg₁.2 (g₁ x)
  have himg : IsPreconnected (g₂ '' (g₁ ⁻¹' {g₁ x})) := hA.image g₂ hg₂.continuousOn
  have hsub : g₂ '' (g₁ ⁻¹' {g₁ x}) ⊆ h₂ ⁻¹' {h₁ (g₁ x)} := by
    rintro _ ⟨y, hy, rfl⟩
    have hy' : g₁ y = g₁ x := hy
    show h₂ (g₂ y) = h₁ (g₁ x)
    calc h₂ (g₂ y) = f y := congrFun hfac₂ y
      _ = h₁ (g₁ y) := (congrFun hfac₁ y).symm
      _ = h₁ (g₁ x) := by rw [hy']
  have hsingle := subsingleton_of_preconnected_subset_fibre hh₂ (h₁ (g₁ x)) himg hsub
  have hmem₁ : g₂ x ∈ g₂ '' (g₁ ⁻¹' {g₁ x}) := ⟨x, rfl, rfl⟩
  have hmem₂ : g₂ x' ∈ g₂ '' (g₁ ⁻¹' {g₁ x}) := ⟨x', hxx'.symm, rfl⟩
  exact hsingle hmem₁ hmem₂

/-- A quotient map `g₁` and a map `g₂` constant on the fibres of `g₁` induce a continuous `H` with `H ∘ g₁ = g₂`. -/
private lemma induced_map_of_quotient {X : Type u} {Z₁ Z₂ : Type u}
    [TopologicalSpace X] [TopologicalSpace Z₁] [TopologicalSpace Z₂]
    {g₁ : X → Z₁} {g₂ : X → Z₂} (hq : Topology.IsQuotientMap g₁) (hc : Continuous g₂)
    (hconst : ∀ x x', g₁ x = g₁ x' → g₂ x = g₂ x') :
    ∃ H : Z₁ → Z₂, Continuous H ∧ ∀ x, H (g₁ x) = g₂ x := by
  have happ : ∀ x, g₂ (Function.surjInv hq.surjective (g₁ x)) = g₂ x := fun x =>
    hconst _ _ (Function.surjInv_eq hq.surjective (g₁ x))
  refine ⟨fun z => g₂ (Function.surjInv hq.surjective z), ?_, fun x => happ x⟩
  rw [hq.continuous_iff]
  have hcomp : (fun z => g₂ (Function.surjInv hq.surjective z)) ∘ g₁ = g₂ := funext happ
  rw [hcomp]
  exact hc

/-- Engelking 6.2.23. Suppose a continuous mapping `f : X → Y` factors, in two ways, as `f = h₁ ∘ g₁` and
`f = h₂ ∘ g₂`, where each `gᵢ` is a monotone quotient mapping and each `hᵢ` is a light mapping. Then there is
a homeomorphism `h : Z₁ → Z₂` with `h ∘ g₁ = g₂` and `h₂ ∘ h = h₁`, so that the factorisations are
identified by `h`. -/
theorem exists_homeomorph_commute_of_monotoneQuotient_light_factorization
    {X : Type u} {Y : Type v} {Z₁ Z₂ : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z₁] [TopologicalSpace Z₂]
    (f : X → Y) (hf : Continuous f)
    (g₁ : X → Z₁) (h₁ : Z₁ → Y)
    (hg₁ : IsMonotoneQuotientMapping g₁) (hh₁ : IsLightMapping h₁) (hfac₁ : h₁ ∘ g₁ = f)
    (g₂ : X → Z₂) (h₂ : Z₂ → Y)
    (hg₂ : IsMonotoneQuotientMapping g₂) (hh₂ : IsLightMapping h₂) (hfac₂ : h₂ ∘ g₂ = f) :
    ∃ h : Z₁ ≃ₜ Z₂, (⇑h ∘ g₁ = g₂) ∧ (h₂ ∘ ⇑h = h₁) := by
  -- Continuity of `f` follows from the factorisations and is not needed for the argument.
  have _hf' := hf
  obtain ⟨hmono₁, hquot₁⟩ := hg₁
  obtain ⟨hmono₂, hquot₂⟩ := hg₂
  have hqm₁ : Topology.IsQuotientMap g₁ := (isQuotientMapping_iff.1 hquot₁).2
  have hqm₂ : Topology.IsQuotientMap g₂ := (isQuotientMapping_iff.1 hquot₂).2
  have hc₁ : ∀ x x', g₁ x = g₁ x' → g₂ x = g₂ x' :=
    fibre_const_of_factorization hmono₁ hmono₂.1 hh₂ hfac₁ hfac₂
  have hc₂ : ∀ x x', g₂ x = g₂ x' → g₁ x = g₁ x' :=
    fibre_const_of_factorization hmono₂ hmono₁.1 hh₁ hfac₂ hfac₁
  obtain ⟨H, hHc, hH⟩ := induced_map_of_quotient hqm₁ hmono₂.1 hc₁
  obtain ⟨H', hH'c, hH'⟩ := induced_map_of_quotient hqm₂ hmono₁.1 hc₂
  refine ⟨{ toFun := H, invFun := H'
            left_inv := fun z => ?_
            right_inv := fun w => ?_
            continuous_toFun := hHc
            continuous_invFun := hH'c }, ?_, ?_⟩
  · obtain ⟨x, rfl⟩ := hqm₁.surjective z
    show H' (H (g₁ x)) = g₁ x
    rw [hH x, hH' x]
  · obtain ⟨y, rfl⟩ := hqm₂.surjective w
    show H (H' (g₂ y)) = g₂ y
    rw [hH' y, hH y]
  · funext x
    exact hH x
  · funext z
    obtain ⟨x, rfl⟩ := hqm₁.surjective z
    show h₂ (H (g₁ x)) = h₁ (g₁ x)
    rw [hH x]
    exact (congrFun hfac₂ x).trans (congrFun hfac₁ x).symm

end Engelking

end I6_2_23

section I6_2_24

open Set Topology
namespace Engelking

universe u

/-- A point `a` lies in the quasi-component of `x` exactly when `a` and `x` are related by
the component decomposition. -/
private lemma connectedComponentSetoid_rel_iff_mem_quasiComponent {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (a x : X) :
    connectedComponentSetoid X a x ↔ a ∈ quasiComponent x := by
  change connectedComponent a = connectedComponent x ↔ a ∈ quasiComponent x
  rw [quasiComponent_eq_connectedComponent hX x, connectedComponent_eq_iff_mem]

/-- Compactness step: if the quasi-component of `x` misses a closed set `A`, some clopen set
containing `x` misses `A`. The quasi-component is the intersection of the clopen sets containing
`x`, and the finite-intersection property of a compact set gives a finite sub-intersection. -/
private lemma exists_clopen_avoiding {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (x : X) (A : Set X) (hA : IsClosed A) (hxA : quasiComponent x ∩ A = ∅) :
    ∃ F : Set X, IsClopen F ∧ x ∈ F ∧ F ∩ A = ∅ := by
  have hI : (⋂ s : {F : Set X // IsClopen F ∧ x ∈ F}, s.1) = quasiComponent x := by
    ext y
    constructor
    · intro hy
      rw [mem_quasiComponent]
      intro F hF hxF
      exact mem_iInter.1 hy ⟨F, hF, hxF⟩
    · intro hy
      rw [mem_quasiComponent] at hy
      refine mem_iInter.2 fun s => hy s.1 s.2.1 s.2.2
  have hdisj : Disjoint A (⋂ s : {F : Set X // IsClopen F ∧ x ∈ F}, s.1) := by
    rw [hI, Set.disjoint_left]
    intro a ha haq
    exact (Set.eq_empty_iff_forall_notMem.1 hxA) a ⟨haq, ha⟩
  have hAc : IsCompact A := hA.isCompact
  obtain ⟨T, hT⟩ := hAc.elim_finite_subfamily_closed
    (fun s : {F : Set X // IsClopen F ∧ x ∈ F} => s.1) (fun s => s.2.1.isClosed) hdisj
  refine ⟨⋂ s ∈ T, s.1, isClopen_biInter_finset (fun s _ => s.2.1), mem_iInter₂.2 fun s _ => s.2.2, ?_⟩
  exact Set.disjoint_iff_inter_eq_empty.1 hT.symm

/-- Engelking 6.2.24. For a compact space `X`, the decomposition of `X` into quasi-components gives the
same partition as the decomposition into components: two points lie in the same component exactly when
they lie in the same quasi-component. -/
theorem mem_connectedComponent_iff_mem_quasiComponent_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (x y : X) :
    y ∈ connectedComponent x ↔ y ∈ quasiComponent x := by
  rw [quasiComponent_eq_connectedComponent hX x]

/-- Engelking 6.2.24. For a compact space `X`, the relation of lying in the same component is a closed
equivalence relation on `X`: the natural quotient mapping `X → X/E` is a closed mapping. -/
theorem isClosedEquivalence_connectedComponentSetoid_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    IsClosedEquivalence (connectedComponentSetoid X) := by
  have : CompactSpace X := hX.2
  rw [isClosedEquivalence_iff_union]
  intro A hA
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hxA : quasiComponent x ∩ A = ∅ := by
    refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro a ⟨haq, ha⟩
    exact hx ⟨a, ha, (connectedComponentSetoid_rel_iff_mem_quasiComponent hX a x).2 haq⟩
  obtain ⟨F, hF, hxF, hFA⟩ := exists_clopen_avoiding (X := X) x A hA hxA
  refine ⟨F, ?_, hF.isOpen, hxF⟩
  rintro z hz ⟨a, ha, hza⟩
  have hq := (connectedComponentSetoid_rel_iff_mem_quasiComponent hX a z).1 hza
  have haF : a ∈ F := mem_quasiComponent.1 hq F hF hz
  exact Set.eq_empty_iff_forall_notMem.1 hFA a ⟨haF, ha⟩

/-- Engelking 6.2.24. For a compact space `X`, the quotient space `X/E` of the component decomposition
is compact (in Engelking's sense, so Hausdorff as well). -/
theorem isCompactSpace_connectedComponents_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    IsCompactSpace (ConnectedComponents X) := by
  have : CompactSpace X := hX.2
  have : T2Space X := hX.1
  exact ⟨inferInstance, inferInstanceAs (CompactSpace (Quotient (connectedComponentSetoid X)))⟩

/-- Engelking 6.2.24. For a compact, non-empty space `X`, the quotient space `X/E` of the component
decomposition is zero-dimensional. The hypothesis `Nonempty X` is needed because the book's
zero-dimensional spaces are non-empty, and the quotient of the empty space is empty. -/
theorem isZeroDimensional_connectedComponents_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (hne : Nonempty X) :
    IsZeroDimensional (ConnectedComponents X) := by
  have : T2Space X := hX.1
  have : CompactSpace X := hX.2
  have : Nonempty (ConnectedComponents X) := by
    have := hne
    infer_instance
  
  have : CompactSpace (ConnectedComponents X) := (isCompactSpace_connectedComponents_of_isCompactSpace hX).2
  have : LocallyCompactSpace (ConnectedComponents X) := inferInstance
  exact isZeroDimensional_of_nonempty_totallyDisconnected_isLocallyCompact inferInstance inferInstance
    (isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance)

end Engelking

end I6_2_24

section I6_2_25

open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u} [TopologicalSpace X]

/-- In an extremally disconnected space the closure of an open set is clopen. -/
private lemma isClopen_closure_of_isOpen (hED : ∀ U : Set X, IsOpen U → IsOpen (closure U))
    {U : Set X} (hU : IsOpen U) : IsClopen (closure U) :=
  ⟨isClosed_closure, hED U hU⟩

/-- The indicator function of a clopen set is continuous. -/
private lemma continuous_indicator_clopen {C : Set X} (hC : IsClopen C) :
    Continuous (C.indicator (fun _ => (1 : ℝ))) := by
  classical
  have h : Continuous (C.piecewise (fun _ => (1 : ℝ)) (fun _ => (0 : ℝ))) := by
    refine Continuous.piecewise ?_ continuous_const continuous_const
    intro a ha
    rw [hC.frontier_eq] at ha
    exact absurd ha (Set.notMem_empty a)
  convert h using 1
  funext x
  by_cases hx : x ∈ C <;> simp [Set.indicator, Set.piecewise, hx]

/-- A continuous function which is `< 1/2` on `A` yields a clopen set containing `A` on which it is `≤ 1/2`. -/
private lemma exists_clopen_of_lt (hED : ∀ U : Set X, IsOpen U → IsOpen (closure U))
    {φ : X → ℝ} (hφ : Continuous φ) {A : Set X} (hA : ∀ x ∈ A, φ x < 1 / 2) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ ∀ x ∈ U, φ x ≤ 1 / 2 := by
  have hO : IsOpen {x | φ x < 1 / 2} := isOpen_lt hφ continuous_const
  have hsub : closure {x | φ x < 1 / 2} ⊆ {x | φ x ≤ 1 / 2} :=
    closure_minimal (fun x hx => show φ x ≤ 1 / 2 from le_of_lt hx) (isClosed_le hφ continuous_const)
  exact ⟨closure {x | φ x < 1 / 2}, isClopen_closure_of_isOpen hED hO,
    fun x hx => subset_closure (hA x hx), fun x hx => hsub hx⟩

/-- In a regular space, a point off a closed set has a clopen neighbourhood missing the set. -/
private lemma exists_clopen_nhd_disjoint (hED : ∀ U : Set X, IsOpen U → IsOpen (closure U))
    (hreg : IsRegularSpace X) {x : X} {F : Set X} (hF : IsClosed F) (hx : x ∉ F) :
    ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ U ⊆ Fᶜ := by
  obtain ⟨U₁, U₂, h1, h2, hx1, hF2, hdis⟩ := hreg.2 x F hF hx
  have hdis' : Disjoint U₁ U₂ := Set.disjoint_iff_inter_eq_empty.2 hdis
  have hsub : closure U₁ ⊆ U₂ᶜ :=
    closure_minimal (fun y hy hy2 => Set.disjoint_left.1 hdis' hy hy2) h2.isClosed_compl
  refine ⟨closure U₁, isClopen_closure_of_isOpen hED h1, subset_closure hx1, ?_⟩
  intro y hy hyF
  exact hsub hy (hF2 hyF)

/-- Shrinking lemma: for finitely many nonnegative continuous functions and a clopen set `F` covered by the
cozero sets of those functions, there are pairwise disjoint clopen sets inside the cozero sets covering `F`. -/
private lemma shrink_clopen (hED : ∀ U : Set X, IsOpen U → IsOpen (closure U))
    {ι : Type*} [DecidableEq ι] (g : ι → X → ℝ) (hg : ∀ i, Continuous (g i))
    (hnn : ∀ i x, 0 ≤ g i x) (s : Finset ι) :
    ∀ F : Set X, IsClopen F → (∀ x ∈ F, ∃ i ∈ s, g i x ≠ 0) →
      ∃ C : ι → Set X, (∀ i ∈ s, IsClopen (C i) ∧ C i ⊆ F ∧ C i ⊆ {x | g i x ≠ 0}) ∧
        (∀ i ∈ s, ∀ j ∈ s, i ≠ j → Disjoint (C i) (C j)) ∧ F ⊆ ⋃ i ∈ s, C i := by
  induction s using Finset.induction_on with
  | empty =>
    intro F _ hcov
    refine ⟨fun _ => ∅, by simp, by simp, ?_⟩
    intro x hx
    obtain ⟨i, hi, -⟩ := hcov x hx
    exact absurd hi (Finset.notMem_empty i)
  | insert a s ha ih =>
    intro F hF hcov
    obtain ⟨q, hq⟩ : ∃ q : X → ℝ, ∀ x, q x = ∑ i ∈ s, g i x := ⟨fun x => ∑ i ∈ s, g i x, fun x => rfl⟩
    obtain ⟨ind, hind⟩ : ∃ ind : X → ℝ, ∀ x, ind x = Fᶜ.indicator (fun _ => (1 : ℝ)) x :=
      ⟨_, fun x => rfl⟩
    have hqc : Continuous q := by
      have : q = fun x => ∑ i ∈ s, g i x := funext hq
      rw [this]
      exact continuous_finsetSum _ (fun i _ => hg i)
    have hind_c : Continuous ind := by
      have : ind = Fᶜ.indicator (fun _ => (1 : ℝ)) := funext hind
      rw [this]
      exact continuous_indicator_clopen hF.compl
    have hq_nn : ∀ x, 0 ≤ q x := fun x => by
      rw [hq]; exact Finset.sum_nonneg (fun i _ => hnn i x)
    have hind0 : ∀ x ∈ F, ind x = 0 := fun x hx => by
      rw [hind, Set.indicator_of_notMem (show x ∉ Fᶜ from fun h => h hx)]
    have hind1 : ∀ x, x ∉ F → ind x = 1 := fun x hx => by
      rw [hind, Set.indicator_of_mem (show x ∈ Fᶜ from hx)]
    have hind_nn : ∀ x, 0 ≤ ind x := fun x => by
      by_cases hx : x ∈ F
      · rw [hind0 x hx]
      · rw [hind1 x hx]; norm_num
    have hd_pos : ∀ x, 0 < g a x + q x + ind x := by
      intro x
      have hpn := hnn a x
      have hqn := hq_nn x
      by_cases hx : x ∈ F
      · obtain ⟨i, hi, hne⟩ := hcov x hx
        have hpos := lt_of_le_of_ne (hnn i x) (Ne.symm hne)
        rcases Finset.mem_insert.1 hi with rfl | hi'
        · rw [hind0 x hx]; linarith
        · have h1 : g i x ≤ q x := by
            rw [hq]; exact Finset.single_le_sum (fun j _ => hnn j x) hi'
          rw [hind0 x hx]; linarith
      · rw [hind1 x hx]; linarith [hind_nn x]
    obtain ⟨φ, hφdef⟩ : ∃ φ : X → ℝ, ∀ x, φ x = q x / (g a x + q x + ind x) :=
      ⟨fun x => q x / (g a x + q x + ind x), fun x => rfl⟩
    have hφc : Continuous φ := by
      have : φ = fun x => q x / (g a x + q x + ind x) := funext hφdef
      rw [this]
      exact hqc.div (((hg a).add hqc).add hind_c) (fun x => (hd_pos x).ne')
    -- the clopen set `U` separating the closed piece `F ∩ {q = 0}` from `F ∩ {g a = 0}`
    have hK : ∀ x ∈ F ∩ {x | q x = 0}, φ x < 1 / 2 := by
      intro x hx
      have hq0 : q x = 0 := hx.2
      rw [hφdef, hq0, zero_div]
      norm_num
    obtain ⟨U, hU, hKU, hUφ⟩ := exists_clopen_of_lt hED hφc hK
    have hC0 : IsClopen (U ∩ F) := hU.inter hF
    have hC0g : U ∩ F ⊆ {x | g a x ≠ 0} := by
      intro x hx
      by_contra hga
      have hga0 : g a x = 0 := not_not.1 hga
      obtain ⟨i, hi, hne⟩ := hcov x hx.2
      rcases Finset.mem_insert.1 hi with rfl | hi'
      · exact hne hga0
      · have hqpos : 0 < q x := by
          rw [hq]
          exact lt_of_lt_of_le (lt_of_le_of_ne (hnn i x) (Ne.symm hne))
            (Finset.single_le_sum (fun j _ => hnn j x) hi')
        have h1 : φ x = 1 := by
          rw [hφdef, hga0, hind0 x hx.2, zero_add, add_zero, div_self hqpos.ne']
        have := hUφ x hx.1
        linarith
    have hF'' : IsClopen (F ∩ (U ∩ F)ᶜ) := hF.inter hC0.compl
    have hcov'' : ∀ x ∈ F ∩ (U ∩ F)ᶜ, ∃ i ∈ s, g i x ≠ 0 := by
      intro x hx
      by_contra hno
      simp only [not_exists, not_and, ne_eq, not_not] at hno
      have hq0 : q x = 0 := by
        rw [hq]; exact Finset.sum_eq_zero (fun i hi => hno i hi)
      exact hx.2 ⟨hKU ⟨hx.1, hq0⟩, hx.1⟩
    obtain ⟨C', hC', hdisj', hcov'⟩ := ih (F ∩ (U ∩ F)ᶜ) hF'' hcov''
    refine ⟨Function.update C' a (U ∩ F), ?_, ?_, ?_⟩
    · intro i hi
      rcases Finset.mem_insert.1 hi with rfl | hi
      · rw [Function.update_self]
        exact ⟨hC0, inter_subset_right, hC0g⟩
      · have hia : i ≠ a := fun h => ha (h ▸ hi)
        rw [Function.update_of_ne hia]
        exact ⟨(hC' i hi).1, (hC' i hi).2.1.trans inter_subset_left, (hC' i hi).2.2⟩
    · intro i hi j hj hij
      rcases Finset.mem_insert.1 hi with hia | hi' <;> rcases Finset.mem_insert.1 hj with hja | hj'
      · exact absurd (hia.trans hja.symm) hij
      · rw [hia, Function.update_self, Function.update_of_ne (show j ≠ a from fun h => ha (h ▸ hj'))]
        exact Set.disjoint_left.2 (fun y hy1 hy2 => ((hC' j hj').2.1 hy2).2 hy1)
      · rw [hja, Function.update_self, Function.update_of_ne (show i ≠ a from fun h => ha (h ▸ hi'))]
        exact Set.disjoint_left.2 (fun y hy1 hy2 => ((hC' i hi').2.1 hy1).2 hy2)
      · rw [Function.update_of_ne (show i ≠ a from fun h => ha (h ▸ hi')),
          Function.update_of_ne (show j ≠ a from fun h => ha (h ▸ hj'))]
        exact hdisj' i hi' j hj' hij
    · intro x hx
      by_cases hxC : x ∈ U ∩ F
      · exact Set.mem_iUnion₂.2 ⟨a, Finset.mem_insert_self a s, by rw [Function.update_self]; exact hxC⟩
      · obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.1 (hcov' ⟨hx, hxC⟩)
        refine Set.mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, ?_⟩
        have hia : i ≠ a := fun h => ha (h ▸ hi)
        rw [Function.update_of_ne hia]
        exact hxi

end Helpers

/-- Engelking 6.2.25. Every non-empty extremally disconnected regular space is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_of_nonempty_extremallyDisconnected_regular
    {X : Type u} [TopologicalSpace X]
    (hne : Nonempty X) (hED : IsExtremallyDisconnected X) (hreg : IsRegularSpace X) :
    IsStronglyZeroDimensional X := by
  have hT2 : T2Space X := (isExtremallyDisconnected_iff.1 hED).1
  have hED' : ∀ U : Set X, IsOpen U → IsOpen (closure U) := (isExtremallyDisconnected_iff.1 hED).2
  have := hT2
  have hT : IsTychonoff X := by
    refine ⟨inferInstance, fun x F hF hx => ?_⟩
    obtain ⟨U, hU, hxU, hUF⟩ := exists_clopen_nhd_disjoint hED' hreg hF hx
    have hr : Continuous (Uᶜ.indicator (fun _ => (1 : ℝ))) := continuous_indicator_clopen hU.compl
    have hr01 : ∀ y, 0 ≤ Uᶜ.indicator (fun _ => (1 : ℝ)) y ∧ Uᶜ.indicator (fun _ => (1 : ℝ)) y ≤ 1 := by
      intro y
      by_cases hy : y ∈ Uᶜ
      · simp [Set.indicator_of_mem hy]
      · simp [Set.indicator_of_notMem hy]
    refine ⟨fun y => ⟨Uᶜ.indicator (fun _ => (1 : ℝ)) y, hr01 y⟩, hr.subtype_mk (fun y => hr01 y), ?_, ?_⟩
    · apply Subtype.ext
      simp [Set.indicator_of_notMem (show x ∉ Uᶜ from fun h => h hxU)]
    · intro y hy
      apply Subtype.ext
      simp [Set.indicator_of_mem (show y ∈ Uᶜ from fun h => hUF h hy)]
  refine ⟨hne, hT, ?_⟩
  intro k U hU
  obtain ⟨hcovU, hfo⟩ := hU
  have hfo' : ∀ i, ∃ f : X → unitInterval, Continuous f ∧ (U i)ᶜ = f ⁻¹' {0} := fun i => hfo i
  choose f hfc hfeq using hfo'
  have hgc : ∀ i, Continuous (fun x => (f i x : ℝ)) := fun i => continuous_subtypeVal.comp (hfc i)
  have hgnn : ∀ i x, 0 ≤ (f i x : ℝ) := fun i x => (f i x).2.1
  have hzero : ∀ i x, ((f i x : unitInterval) : ℝ) = 0 ↔ f i x = 0 := fun i x =>
    ⟨fun h => Subtype.ext h, fun h => by rw [h]; rfl⟩
  have hmem : ∀ i x, x ∈ U i ↔ (f i x : ℝ) ≠ 0 := by
    intro i x
    have hiff := Set.ext_iff.1 (hfeq i) x
    rw [Set.mem_compl_iff, Set.mem_preimage, Set.mem_singleton_iff] at hiff
    rw [Ne]
    constructor
    · intro hx h0
      exact hiff.2 ((hzero i x).1 h0) hx
    · intro hne0
      by_contra hx
      exact hne0 ((hzero i x).2 (hiff.1 hx))
  have hcovg : ∀ x ∈ (Set.univ : Set X), ∃ i ∈ (Finset.univ : Finset (Fin k)), (f i x : ℝ) ≠ 0 := by
    intro x _
    have hx : x ∈ ⋃ i, U i := by rw [hcovU]; exact Set.mem_univ x
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
    exact ⟨i, Finset.mem_univ i, (hmem i x).1 hi⟩
  obtain ⟨C, hC, hdisj, hcovC⟩ :=
    shrink_clopen hED' (fun i x => (f i x : ℝ)) hgc hgnn Finset.univ Set.univ isClopen_univ hcovg
  refine ⟨k, C, ⟨?_, fun i => (hC i (Finset.mem_univ i)).1.isOpen⟩, ?_, ?_⟩
  · refine Set.eq_univ_of_forall (fun x => ?_)
    have := hcovC (Set.mem_univ x)
    simpa using this
  · intro t
    exact ⟨t, fun x hx => (hmem t x).2 ((hC t (Finset.mem_univ t)).2.2 hx)⟩
  · intro i j hij
    exact Set.disjoint_iff_inter_eq_empty.1 (hdisj i (Finset.mem_univ i) j (Finset.mem_univ j) hij)

end Engelking

end I6_2_25

section I6_2_26

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.26. A Hausdorff space is extremally disconnected if and only if the closures of
any two disjoint open sets are disjoint. -/
theorem isExtremallyDisconnected_iff_closure_inter_closure_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : T2Space X) :
    IsExtremallyDisconnected X ↔
      ∀ U V : Set X, IsOpen U → IsOpen V → U ∩ V = ∅ → closure U ∩ closure V = ∅ := by
  constructor
  · -- Forward: closures of open sets are open, so the disjoint open set `V` misses `closure U`,
    -- and then `closure U` (open) misses `closure V`.
    rintro ⟨_, hED⟩ U V hU hV hUV
    have hdisj : Disjoint U V := Set.disjoint_iff_inter_eq_empty.2 hUV
    have hcl : IsOpen (closure U) := hED.open_closure U hU
    have h1 : Disjoint (closure U) V := hdisj.closure_left hV
    have h2 : Disjoint (closure U) (closure V) := h1.closure_right hcl
    exact Set.disjoint_iff_inter_eq_empty.1 h2
  · intro h
    refine ⟨hX, ?_⟩
    -- Backward: for open `U`, apply the hypothesis to `U` and the open set `(closure U)ᶜ`.
    -- This gives `closure U ⊆ (closure V)ᶜ`, and conversely `(closure V)ᶜ ⊆ closure U`,
    -- so `closure U` equals the open set `(closure V)ᶜ`.
    refine { open_closure := ?_ }
    intro U hU
    set V : Set X := (closure U)ᶜ with hVdef
    have hV : IsOpen V := isClosed_closure.isOpen_compl
    have hUV : U ∩ V = ∅ := by
      ext x
      simp only [mem_inter_iff, hVdef, mem_compl_iff, mem_empty_iff_false, iff_false, not_and]
      intro hxU hxc
      exact hxc (subset_closure hxU)
    have hint := h U V hU hV hUV
    have heq : closure U = (closure V)ᶜ := by
      apply Set.Subset.antisymm
      · intro x hx hcl
        have hdisj : Disjoint (closure U) (closure V) := Set.disjoint_iff_inter_eq_empty.2 hint
        exact Set.disjoint_left.1 hdisj hx hcl
      · intro x hx
        by_contra hn
        have hxV : x ∈ V := hn
        exact hx (subset_closure hxV)
    rw [heq]
    exact isClosed_closure.isOpen_compl

end Engelking

end I6_2_26

section I6_2_30

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.30. A topological sum (disjoint union, with the sum topology) of a family of spaces
is extremally disconnected exactly when each summand is extremally disconnected. -/
theorem isExtremallyDisconnected_sigma_iff {S : Type u} (X : S → Type u) [∀ s, TopologicalSpace (X s)] :
    IsExtremallyDisconnected (Σ s, X s) ↔ ∀ s, IsExtremallyDisconnected (X s) := by
  constructor
  · intro h s
    rw [isExtremallyDisconnected_iff] at h ⊢
    obtain ⟨ht, hcl⟩ := h
    refine ⟨Topology.IsEmbedding.sigmaMk.t2Space, ?_⟩
    intro U hU
    have hV : IsOpen (Sigma.mk s '' U) := isOpenMap_sigmaMk U hU
    have key : closure U = Sigma.mk s ⁻¹' closure (Sigma.mk s '' U) := by
      rw [isOpenMap_sigmaMk.preimage_closure_eq_closure_preimage continuous_sigmaMk,
        Set.preimage_image_eq _ sigma_mk_injective]
    rw [key]
    exact (hcl _ hV).preimage continuous_sigmaMk
  · intro h
    have hT : ∀ s, T2Space (X s) := fun s => (isExtremallyDisconnected_iff.mp (h s)).1
    have hC : ∀ s, ∀ U : Set (X s), IsOpen U → IsOpen (closure U) :=
      fun s => (isExtremallyDisconnected_iff.mp (h s)).2
    have : ∀ s, T2Space (X s) := hT
    rw [isExtremallyDisconnected_iff]
    refine ⟨inferInstance, ?_⟩
    intro U hU
    rw [isOpen_sigma_iff] at hU ⊢
    intro s
    have e : Sigma.mk s ⁻¹' closure U = closure (Sigma.mk s ⁻¹' U) :=
      isOpenMap_sigmaMk.preimage_closure_eq_closure_preimage continuous_sigmaMk U
    rw [e]
    exact hC s _ (hU s)

end Engelking

end I6_2_30

section I6_2_5

open Set Topology
namespace Engelking

universe u

/-- A set that is functionally open is open: its complement is the zero set of a continuous map. -/
private lemma isOpen_of_isFunctionallyOpen_I6_2_5 {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsFunctionallyOpen A) : IsOpen A := by
  unfold IsFunctionallyOpen IsFunctionallyClosed at hA
  obtain ⟨g, hg, hAg⟩ := hA
  have hcl : IsClosed Aᶜ := by
    rw [hAg]
    exact isClosed_singleton.preimage hg
  simpa using hcl.isOpen_compl

/-- Urysohn's lemma in the form with values in `I`: disjoint closed sets in a normal space are
separated by a continuous `f : X → I`. -/
private lemma exists_unitInterval_zero_one {X : Type u} [TopologicalSpace X] [NormalSpace X]
    {s t : Set X} (hs : IsClosed s) (ht : IsClosed t) (hd : Disjoint s t) :
    ∃ f : X → unitInterval, Continuous f ∧ (∀ x ∈ s, f x = 0) ∧ ∀ x ∈ t, f x = 1 := by
  obtain ⟨g, hg0, hg1, hgI⟩ := exists_continuous_zero_one_of_isClosed hs ht hd
  refine ⟨fun x => ⟨g x, hgI x⟩, Continuous.subtype_mk g.continuous _, fun x hx => ?_,
    fun x hx => ?_⟩
  · exact Subtype.ext (by simpa using hg0 hx)
  · exact Subtype.ext (by simpa using hg1 hx)

/-- In a normal space, a finite open cover `U` has a functionally open cover `W` refining it
(`W i ⊆ U i`). The shrinking of `U` is obtained from Mathlib's shrinking lemma, and each shrunken
set is cut out by a Urysohn function. -/
private lemma exists_functionallyOpen_shrink {X : Type u} [TopologicalSpace X] [NormalSpace X]
    {k : ℕ} (U : Fin k → Set X) (hU : IsOpenCover U) :
    ∃ W : Fin k → Set X, IsFunctionallyOpenCover W ∧ IsRefinement W U := by
  obtain ⟨v, hvcov, hvo, hvcl⟩ :=
    exists_iUnion_eq_closure_subset (fun i => hU.2 i) (fun x => Set.toFinite _) hU.1
  have hsep : ∀ i : Fin k, ∃ f : X → unitInterval, Continuous f ∧
      (∀ x ∈ (U i)ᶜ, f x = 0) ∧ ∀ x ∈ closure (v i), f x = 1 := by
    intro i
    refine exists_unitInterval_zero_one (hU.2 i).isClosed_compl isClosed_closure ?_
    exact Set.disjoint_left.2 fun x hx hy => hx (hvcl i hy)
  choose f hfc hf0 hf1 using hsep
  have hcov : ⋃ i, {x | f i x ≠ 0} = univ := by
    refine eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ i, v i := by
      rw [hvcov]
      trivial
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    exact mem_iUnion.2 ⟨i, by simp [hf1 i x (subset_closure hi)]⟩
  refine ⟨fun i => {x | f i x ≠ 0}, ?_, ?_⟩
  · unfold IsFunctionallyOpenCover IsCover
    refine ⟨hcov, fun i => ?_⟩
    unfold IsFunctionallyOpen IsFunctionallyClosed
    exact ⟨f i, hfc i, by ext y; simp⟩
  · unfold IsRefinement
    intro i
    refine ⟨i, fun x hx => ?_⟩
    by_contra hxU
    exact hx (hf0 i x hxU)

/-- Engelking 6.2.5. For a non-empty normal space `X`, strong zero-dimensionality is equivalent to the
following: every finite open cover of `X` has a finite open refinement whose distinct members are disjoint. -/
theorem isStronglyZeroDimensional_iff_finite_open_cover_refinement_disjoint
    {X : Type u} [TopologicalSpace X] (hne : Nonempty X) (hX : IsNormalSpace X) :
    IsStronglyZeroDimensional X ↔
      ∀ (k : ℕ) (U : Fin k → Set X), IsOpenCover U →
        ∃ (m : ℕ) (V : Fin m → Set X), IsOpenCover V ∧ IsRefinement V U ∧
          ∀ i j : Fin m, i ≠ j → V i ∩ V j = ∅ := by
  obtain ⟨ht1, hN⟩ := isNormalSpace_iff.1 hX
  have : NormalSpace X := hN
  constructor
  · rintro ⟨-, -, hzd⟩ k U hU
    obtain ⟨W, hW, hWU⟩ := exists_functionallyOpen_shrink U hU
    obtain ⟨m, V, hVcov, hVref, hVdisj⟩ := hzd k W hW
    refine ⟨m, V, hVcov, ?_, hVdisj⟩
    unfold IsRefinement at hVref hWU ⊢
    intro t
    obtain ⟨s, hs⟩ := hVref t
    obtain ⟨s', hs'⟩ := hWU s
    exact ⟨s', hs.trans hs'⟩
  · intro H
    unfold IsStronglyZeroDimensional IsTychonoff
    refine ⟨hne, ⟨ht1, fun x F hF hxF => ?_⟩, fun k U hU => ?_⟩
    · obtain ⟨f, hfc, hs, ht⟩ :=
        exists_unitInterval_zero_one (s := {x}) (t := F) isClosed_singleton hF
          (Set.disjoint_singleton_left.2 hxF)
      exact ⟨f, hfc, hs x rfl, ht⟩
    · obtain ⟨hUc, hUf⟩ := hU
      exact H k U ⟨hUc, fun s => isOpen_of_isFunctionallyOpen_I6_2_5 (hUf s)⟩

end Engelking

end I6_2_5

section I6_2_D_ext_disc_examples

open Set Topology
namespace Engelking

universe u

/-- A functionally open set is open: its complement is the zero set of a continuous function. -/
private lemma isOpen_of_isFunctionallyOpen_I6_2_D_ext_disc_examples {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsFunctionallyOpen A) : IsOpen A := by
  unfold IsFunctionallyOpen IsFunctionallyClosed at hA
  obtain ⟨f, hf, hfA⟩ := hA
  have hA' : A = (f ⁻¹' {0})ᶜ := by rw [← hfA, compl_compl]
  rw [hA']
  exact (isClosed_singleton.preimage hf).isOpen_compl

/-- Engelking 6.2.D.ext-disc-examples. The space of rational numbers is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_rat : IsStronglyZeroDimensional ℚ := by
  classical
  refine ⟨inferInstance, isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩, ?_⟩
  intro k U hU
  obtain ⟨hcov, hfo⟩ := hU
  have hUo : ∀ s, IsOpen (U s) := fun s => isOpen_of_isFunctionallyOpen_I6_2_D_ext_disc_examples (hfo s)
  have hcov' : ⋃ s, U s = univ := hcov
  -- Enumerate the rationals and pick, for each `e n`, a clopen neighbourhood inside some `U s`.
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  have hB : TopologicalSpace.IsTopologicalBasis {C : Set ℚ | IsClopen C} := isTopologicalBasis_isClopen
  have hn : ∀ n : ℕ, ∃ s : Fin k, ∃ C : Set ℚ, IsClopen C ∧ e n ∈ C ∧ C ⊆ U s := by
    intro n
    have hmem : e n ∈ ⋃ s, U s := by rw [hcov']; exact mem_univ _
    obtain ⟨s, hs⟩ := mem_iUnion.1 hmem
    obtain ⟨C, hC, hxC, hCU⟩ := hB.exists_subset_of_mem_open hs (hUo s)
    exact ⟨s, C, hC, hxC, hCU⟩
  choose σ C hC hmem hsub using hn
  -- Disjointify: `D n` is the part of `C n` not met by any earlier `C m`.
  obtain ⟨D, hDdef⟩ : ∃ D : ℕ → Set ℚ, ∀ n, D n = C n ∩ ⋂ m ∈ Finset.range n, (C m)ᶜ :=
    ⟨_, fun n => rfl⟩
  have hDopen : ∀ n, IsOpen (D n) := by
    intro n
    rw [hDdef]
    exact (hC n).isOpen.inter (isOpen_biInter_finset fun m _ => (hC m).isClosed.isOpen_compl)
  have hDsub : ∀ n, D n ⊆ C n := by
    intro n
    rw [hDdef]
    exact inter_subset_left
  have hdisj : ∀ a b, a < b → ∀ x, x ∈ D a → x ∉ D b := by
    intro a b hab x hxa hxb
    rw [hDdef] at hxb
    have h1 : x ∈ ⋂ m ∈ Finset.range b, (C m)ᶜ := hxb.2
    have h2 := mem_iInter₂.1 h1 a (Finset.mem_range.2 hab)
    exact h2 (hDsub a hxa)
  have hdisjne : ∀ a b, a ≠ b → ∀ x, x ∈ D a → x ∉ D b := by
    intro a b hne x hxa hxb
    rcases lt_or_gt_of_ne hne with h | h
    · exact hdisj a b h x hxa hxb
    · exact hdisj b a h x hxb hxa
  have hDcover : ∀ x : ℚ, ∃ n, x ∈ D n := by
    intro x
    obtain ⟨n0, hn0⟩ := he x
    have hex : ∃ n, x ∈ C n := ⟨n0, hn0 ▸ hmem n0⟩
    refine ⟨Nat.find hex, ?_⟩
    rw [hDdef]
    refine ⟨Nat.find_spec hex, mem_iInter₂.2 fun m hm => ?_⟩
    exact fun hxm => Nat.find_min hex (Finset.mem_range.1 hm) hxm
  -- The refinement: merge the disjoint pieces according to the index `σ`.
  obtain ⟨V, hV⟩ : ∃ V : Fin k → Set ℚ, ∀ i, V i = ⋃ n, ⋃ (_ : σ n = i), D n :=
    ⟨_, fun i => rfl⟩
  refine ⟨k, V, ⟨?_, fun i => ?_⟩, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨n, hxn⟩ := hDcover x
    rw [mem_iUnion]
    refine ⟨σ n, ?_⟩
    rw [hV]
    exact mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨rfl, hxn⟩⟩
  · rw [hV]
    exact isOpen_iUnion fun n => isOpen_iUnion fun _ => hDopen n
  · intro i
    refine ⟨i, ?_⟩
    rw [hV]
    refine iUnion_subset fun n => iUnion_subset fun (h : σ n = i) => ?_
    subst h
    exact (hDsub n).trans (hsub n)
  · intro i j hij
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨hxi, hxj⟩ := hx
    rw [hV] at hxi hxj
    obtain ⟨n, hn⟩ := mem_iUnion.1 hxi
    obtain ⟨n', hn'⟩ := mem_iUnion.1 hxj
    obtain ⟨hσn, hxn⟩ := mem_iUnion.1 hn
    obtain ⟨hσn', hxn'⟩ := mem_iUnion.1 hn'
    have hne : n ≠ n' := by
      intro h
      subst h
      exact hij (hσn.symm.trans hσn')
    exact hdisjne n n' hne x hxn hxn'

/-- Engelking 6.2.D.ext-disc-examples. The space of rational numbers is not extremally disconnected. -/
theorem not_isExtremallyDisconnected_rat : ¬ IsExtremallyDisconnected ℚ := by
  rintro ⟨_, hED⟩
  have hU : IsOpen (Iio (0 : ℚ)) := isOpen_Iio
  have hcl := hED.open_closure _ hU
  rw [closure_Iio' ⟨-1, by norm_num⟩] at hcl
  have h := hcl.interior_eq
  rw [interior_Iic] at h
  have h0 : (0 : ℚ) ∈ Iic (0 : ℚ) := Set.mem_Iic.2 le_rfl
  rw [← h] at h0
  exact lt_irrefl (0 : ℚ) (Set.mem_Iio.1 h0)

/-- Engelking 6.2.D.ext-disc-examples. Every extremally disconnected space is hereditarily disconnected
(Mathlib's `TotallyDisconnectedSpace`). The book states this as a remark with a pointer to Problem 6.3.18. -/
theorem totallyDisconnectedSpace_of_isExtremallyDisconnected {X : Type u} [TopologicalSpace X]
    (hX : IsExtremallyDisconnected X) : TotallyDisconnectedSpace X := by
  obtain ⟨hT2, hED⟩ := hX
  have := hT2
  rw [hereditarilyDisconnected_iff]
  intro A hA x hx y hy
  by_contra hne
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := t2_separation hne
  have hcl : IsOpen (closure u) := hED.open_closure u hu
  have hyc : y ∉ closure u := by
    intro h
    obtain ⟨z, hzv, hzu⟩ := mem_closure_iff.1 h v hv hyv
    exact Set.disjoint_left.1 huv hzu hzv
  have hsub : A ⊆ closure u ∪ (closure u)ᶜ := fun z _ => by
    by_cases h : z ∈ closure u
    · exact Or.inl h
    · exact Or.inr h
  have hdisj' : A ∩ (closure u ∩ (closure u)ᶜ) = ∅ := by simp
  rcases isPreconnected_iff_subset_of_disjoint.1 hA (closure u) (closure u)ᶜ hcl
    isClosed_closure.isOpen_compl hsub hdisj' with h | h
  · exact hyc (h hy)
  · exact (h hx) (subset_closure hxu)

end Engelking

end I6_2_D_ext_disc_examples

section I6_2_D_ext_disc_product

open Set Topology
namespace Engelking

universe u

/-! Auxiliary facts. A discrete space is extremally disconnected, since every set is clopen. The
product `ℕ → E` over a discrete `E` with two distinct points `a ≠ b` is not extremally
disconnected: the sets `cylA a b n` (the points that take value `a` at `n` and `b` below `n`)
are open, pairwise disjoint for distinct `n`, and the constant `b` sequence is a limit of
points from the even-indexed and from the odd-indexed families. -/

/-- A discrete space is extremally disconnected. -/
private theorem isExtremallyDisconnected_of_discrete {E : Type*} [TopologicalSpace E]
    [DiscreteTopology E] : IsExtremallyDisconnected E :=
  ⟨inferInstance, ⟨fun U _ => by rw [(isClosed_discrete _).closure_eq]; exact isOpen_discrete _⟩⟩

/-- The points `x` with `x n = a` and `x k = b` for `k < n`. -/
private def cylA {E : Type*} (a b : E) (n : ℕ) : Set (ℕ → E) :=
  Set.pi (Set.Iic n) (fun k => {if k = n then a else b})

private theorem cylA_isOpen {E : Type*} [TopologicalSpace E] [DiscreteTopology E] (a b : E) (n : ℕ) :
    IsOpen (cylA a b n) :=
  isOpen_set_pi (Set.finite_Iic n) (fun _ _ => isOpen_discrete _)

private theorem mem_cylA {E : Type*} (a b : E) (n : ℕ) :
    (fun k => if k = n then a else b) ∈ cylA a b n :=
  fun _ _ => Set.mem_singleton _

private theorem cylA_disj {E : Type*} (a b : E) (hab : a ≠ b) {n n' : ℕ} (hne : n ≠ n')
    {x : ℕ → E} (hx : x ∈ cylA a b n) (hx' : x ∈ cylA a b n') : False := by
  rcases lt_or_gt_of_ne hne with h | h
  · have h1 : x n = a := by
      have := hx n (Set.mem_Iic.2 le_rfl)
      simpa using this
    have h2 : x n = b := by
      have := hx' n (Set.mem_Iic.2 h.le)
      simpa [hne] using this
    exact hab (h1.symm.trans h2)
  · have h1 : x n' = a := by
      have := hx' n' (Set.mem_Iic.2 le_rfl)
      simpa using this
    have h2 : x n' = b := by
      have := hx n' (Set.mem_Iic.2 h.le)
      simpa [Ne.symm hne] using this
    exact hab (h1.symm.trans h2)

/-- If a sequence of points of the form `k ↦ (if k = f m then a else b)` lies in `S`, and each
coordinate is eventually `b`, then the constant point `b` lies in `closure S`. -/
private theorem const_mem_closure_of_index {E : Type*} [TopologicalSpace E] (a b : E) (f : ℕ → ℕ)
    (hf : ∀ k, ∀ᶠ m in Filter.atTop, f m ≠ k) (S : Set (ℕ → E))
    (hS : ∀ m, (fun k => if k = f m then a else b) ∈ S) :
    (fun _ => b) ∈ closure S := by
  refine mem_closure_of_tendsto (f := fun m => fun k => if k = f m then a else b)
    (b := Filter.atTop) ?_ (Filter.Eventually.of_forall hS)
  rw [tendsto_pi_nhds]
  intro k
  refine Filter.Tendsto.congr' ?_ tendsto_const_nhds
  filter_upwards [hf k] with m hm
  have hk : k ≠ f m := fun h => hm h.symm
  simp [hk]

private theorem not_isExtremallyDisconnected_pi {E : Type*} [TopologicalSpace E]
    [DiscreteTopology E] (a b : E) (hab : a ≠ b) : ¬ ExtremallyDisconnected (ℕ → E) := by
  intro hED
  have hUo : IsOpen (⋃ m : ℕ, cylA a b (2 * m + 2)) :=
    isOpen_iUnion fun m => cylA_isOpen a b _
  have hVo : IsOpen (⋃ m : ℕ, cylA a b (2 * m + 1)) :=
    isOpen_iUnion fun m => cylA_isOpen a b _
  have hpU : (fun _ => b) ∈ closure (⋃ m : ℕ, cylA a b (2 * m + 2)) :=
    const_mem_closure_of_index a b (fun m => 2 * m + 2)
      (fun k => Filter.eventually_atTop.2 ⟨k, fun m hm => by show 2 * m + 2 ≠ k; omega⟩)
      _ (fun m => mem_iUnion.2 ⟨m, mem_cylA a b _⟩)
  have hpV : (fun _ => b) ∈ closure (⋃ m : ℕ, cylA a b (2 * m + 1)) :=
    const_mem_closure_of_index a b (fun m => 2 * m + 1)
      (fun k => Filter.eventually_atTop.2 ⟨k, fun m hm => by show 2 * m + 1 ≠ k; omega⟩)
      _ (fun m => mem_iUnion.2 ⟨m, mem_cylA a b _⟩)
  obtain ⟨z, hzU, hzV⟩ := mem_closure_iff.1 hpV _ (hED.open_closure _ hUo) hpU
  obtain ⟨w, hwV, hwU⟩ := mem_closure_iff.1 hzU _ hVo hzV
  obtain ⟨m, hm⟩ := mem_iUnion.1 hwU
  obtain ⟨m', hm'⟩ := mem_iUnion.1 hwV
  exact cylA_disj a b hab (by omega) hm hm'

/-- Engelking 6.2.D.ext-disc-product. The two-point discrete space `D` is extremally disconnected. This is the
factor used in the example of the remark (the remark presupposes it). -/
theorem twoPoint_isExtremallyDisconnected : IsExtremallyDisconnected TwoPoint :=
  isExtremallyDisconnected_of_discrete

/-- Engelking 6.2.D.ext-disc-product. The Cantor set `D^{ℵ₀}`, the countable power of the two-point discrete space,
is not extremally disconnected, even though each factor is. -/
theorem cantorSet_not_isExtremallyDisconnected : ¬ IsExtremallyDisconnected CantorSet :=
  fun h => not_isExtremallyDisconnected_pi (show TwoPoint from false) (show TwoPoint from true)
    Bool.false_ne_true h.2

/-- Engelking 6.2.D.ext-disc-product. The general form of the remark: there is a family of extremally disconnected
spaces whose Cartesian product is not extremally disconnected. The Cantor set gives the witness. -/
theorem exists_product_not_isExtremallyDisconnected :
    ∃ (ι : Type) (X : ι → Type u) (_ : ∀ i, TopologicalSpace (X i)),
      (∀ i, IsExtremallyDisconnected (X i)) ∧ ¬ IsExtremallyDisconnected (∀ i, X i) := by
  refine ⟨ℕ, fun _ => ULift.{u} TwoPoint, fun _ => inferInstance, fun _ => isExtremallyDisconnected_of_discrete, ?_⟩
  intro h
  exact not_isExtremallyDisconnected_pi (ULift.up (show TwoPoint from false))
    (ULift.up (show TwoPoint from true))
    (fun h' => absurd (congrArg ULift.down h') Bool.false_ne_true) h.2

end Engelking

end I6_2_D_ext_disc_product

section I6_2_D_hd_T1

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.hd-T1. Every hereditarily disconnected space (Mathlib's `TotallyDisconnectedSpace`,
the glossary form of 6.2.D.hereditarily-disconnected) is a `T₁`-space. -/
theorem t1Space_of_hereditarilyDisconnected {X : Type u} [TopologicalSpace X]
    (h : TotallyDisconnectedSpace X) : T1Space X := by
  -- Hereditary disconnectedness makes every connected component a singleton,
  -- and components are always closed.
  refine ⟨fun x => ?_⟩
  have hsing : connectedComponent x = {x} :=
    (totallyDisconnectedSpace_iff_connectedComponent_singleton.mp h) x
  rw [← hsing]
  exact isClosed_connectedComponent

end Engelking

end I6_2_D_hd_T1

section I6_2_D_hd_components

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.hd-components. A space is hereditarily disconnected (Mathlib's
`TotallyDisconnectedSpace`) if and only if the component of every point is the singleton of that point. -/
theorem totallyDisconnectedSpace_iff_connectedComponent_eq_singleton
    {X : Type u} [TopologicalSpace X] :
    TotallyDisconnectedSpace X ↔ ∀ x : X, connectedComponent x = {x} := by
  -- Mathlib's `TotallyDisconnectedSpace` is the book's hereditary disconnectedness,
  -- and its characterisation through singleton components is exactly the claim.
  exact totallyDisconnectedSpace_iff_connectedComponent_singleton

end Engelking

end I6_2_D_hd_components

section I6_2_D_hereditarily_meaning_remark

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.hereditarily-meaning-remark. In the disconnectedness context, "hereditarily" does not carry
its general meaning (every subspace has the property). Under that general meaning, no space is disconnected in
the sense of every subspace being disconnected: for every space `X` some subset of `X` is connected. -/
theorem not_forall_subspace_disconnected {X : Type u} [TopologicalSpace X] :
    ¬ (∀ A : Set X, ¬ IsPreconnected A) := by
  -- The empty subset is connected in Mathlib's sense, so the universal claim fails.
  intro h
  exact h ∅ isPreconnected_empty

end Engelking

end I6_2_D_hereditarily_meaning_remark

section I6_2_D_light_monotone_remark

open Set Topology
namespace Engelking

universe u v

/-! ## Auxiliary facts

The third statement is proved by hand (Theorem 6.2.22 is not imported: it comes later in the book). The
construction is the quotient of `X` by the decomposition of the fibres into components (glossary
`FiberComponentSpace`). The fibres of the quotient map are the components of fibres of `f`, hence connected.
Zero-dimensionality of the fibres over `Y` is obtained from clopen separations inside the compact fibres of `f`,
pushed down through the closedness of `f`. -/

section Aux

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

private lemma perfect_t2_I6_2_D_light_monotone_remark {f : X → Y} (hf : IsPerfectMapping f) : T2Space X := hf.1

private lemma perfect_cont_I6_2_D_light_monotone_remark {f : X → Y} (hf : IsPerfectMapping f) : Continuous f :=
  (hf.2.1 : Continuous f ∧ ∀ A : Set X, IsClosed A → IsClosed (f '' A)).1

private lemma perfect_closed_I6_2_D_light_monotone_remark {f : X → Y} (hf : IsPerfectMapping f) :
    ∀ A : Set X, IsClosed A → IsClosed (f '' A) :=
  (hf.2.1 : Continuous f ∧ ∀ A : Set X, IsClosed A → IsClosed (f '' A)).2

private lemma perfect_compact_I6_2_D_light_monotone_remark {f : X → Y} (hf : IsPerfectMapping f) (y : Y) :
    IsCompact (f ⁻¹' {y}) :=
  hf.2.2 y

private lemma fiber_compactSpace_I6_2_D_light_monotone_remark {f : X → Y} (hf : IsPerfectMapping f) (y : Y) :
    CompactSpace ↥(f ⁻¹' {y}) :=
  isCompact_iff_compactSpace.1 (perfect_compact_I6_2_D_light_monotone_remark hf y)

/-- The fibre-component class of a point is closed in `X`. -/
private lemma isClosed_fiberComponentIn_I6_2_D_light_monotone_remark {f : X → Y} (hf : IsPerfectMapping f) (x : X) :
    IsClosed (connectedComponentIn (f ⁻¹' {f x}) x) := by
  have := perfect_t2_I6_2_D_light_monotone_remark hf
  have := fiber_compactSpace_I6_2_D_light_monotone_remark hf (f x)
  have hx : x ∈ f ⁻¹' {f x} := Set.mem_singleton (f x)
  rw [connectedComponentIn_eq_image hx]
  exact ((isClosed_connectedComponent (x := (⟨x, hx⟩ : ↥(f ⁻¹' {f x})))).isCompact.image
    continuous_subtypeVal).isClosed

/-- The quotient map onto the fibre-component space. -/
private abbrev qmk_I6_2_D_light_monotone_remark (f : X → Y) : X → FiberComponentSpace f :=
  Quotient.mk (fiberComponentSetoid f)

omit [TopologicalSpace Y] in
private lemma continuous_qmk_I6_2_D_light_monotone_remark (f : X → Y) : Continuous (qmk_I6_2_D_light_monotone_remark f) :=
  continuous_quotient_mk'

/-- The induced map from the fibre-component space to `Y`. -/
private def qlift_I6_2_D_light_monotone_remark (f : X → Y) : FiberComponentSpace f → Y :=
  Quotient.lift f (fun _ _ hab => (fiberComponentRel_fiber f hab).symm)

omit [TopologicalSpace Y] in
private lemma qmk_preimage_I6_2_D_light_monotone_remark {f : X → Y} (x : X) :
    qmk_I6_2_D_light_monotone_remark f ⁻¹' {qmk_I6_2_D_light_monotone_remark f x} = connectedComponentIn (f ⁻¹' {f x}) x := by
  ext x'
  rw [Set.mem_preimage, Set.mem_singleton_iff, Quotient.eq]
  exact ⟨fun h => fiberComponentRel_symm f h, fun h => fiberComponentRel_symm f h⟩

omit [TopologicalSpace Y] in
private lemma isMonotone_qmk_I6_2_D_light_monotone_remark (f : X → Y) : IsMonotoneMapping (qmk_I6_2_D_light_monotone_remark f) := by
  unfold IsMonotoneMapping
  refine ⟨continuous_qmk_I6_2_D_light_monotone_remark f, fun z => ?_⟩
  refine Quotient.inductionOn z (fun x => ?_)
  rw [qmk_preimage_I6_2_D_light_monotone_remark]
  exact isPreconnected_connectedComponentIn

private lemma continuous_qlift_I6_2_D_light_monotone_remark {f : X → Y} (hf : IsPerfectMapping f) : Continuous (qlift_I6_2_D_light_monotone_remark f) :=
  (perfect_cont_I6_2_D_light_monotone_remark hf).quotient_lift (fun _ _ hab => (fiberComponentRel_fiber f hab).symm)

-- Saturated sets are exactly the preimages of their images under the quotient map.
omit [TopologicalSpace Y] in
private lemma preimage_image_qmk_I6_2_D_light_monotone_remark {f : X → Y} {V : Set X}
    (hV : ∀ v ∈ V, ∀ x', fiberComponentRel f v x' → x' ∈ V) :
    qmk_I6_2_D_light_monotone_remark f ⁻¹' (qmk_I6_2_D_light_monotone_remark f '' V) = V := by
  ext x
  constructor
  · rintro ⟨v, hv, hvx⟩
    exact hV v hv x (Quotient.exact hvx)
  · intro hx
    exact ⟨x, hx, rfl⟩

-- A connected set around a point of a clopen decomposition of a fibre stays on the same side.
omit [TopologicalSpace Y] in
private lemma sat_of_clopen_I6_2_D_light_monotone_remark {f : X → Y} {A B : Set X} {W : Set Y} (hA : IsOpen A) (hB : IsOpen B)
    (hAB : Disjoint A B) (hsub : f ⁻¹' W ⊆ A ∪ B) {v : X} (hvA : v ∈ A) (hvW : f v ∈ W) :
    ∀ x', fiberComponentRel f v x' → x' ∈ A := by
  intro x' hr
  have hsubF : connectedComponentIn (f ⁻¹' {f v}) v ⊆ A := by
    refine IsPreconnected.subset_left_of_subset_union hA hB hAB ?_ ?_ isPreconnected_connectedComponentIn
    · intro a ha
      apply hsub
      show f a ∈ W
      have h1 : f a = f v := connectedComponentIn_subset _ _ ha
      rw [h1]
      exact hvW
    · exact ⟨v, mem_connectedComponentIn (Set.mem_singleton (f v)), hvA⟩
  exact hsubF (show x' ∈ connectedComponentIn (f ⁻¹' {f v}) v from hr)

/-- Clopen decomposition of a compact fibre around the component of `x0` inside an open saturated set. -/
private lemma exists_clopen_in_fiber_I6_2_D_light_monotone_remark {f : X → Y} (hf : IsPerfectMapping f) {x0 : X} {U : Set X}
    (hU : IsOpen U) (hsat : ∀ x ∈ U, ∀ x', fiberComponentRel f x x' → x' ∈ U) (hx0 : x0 ∈ U) :
    ∃ K : Set X, K ⊆ f ⁻¹' {f x0} ∧ x0 ∈ K ∧ K ⊆ U ∧ IsCompact K ∧ IsCompact (f ⁻¹' {f x0} \ K) := by
  have := perfect_t2_I6_2_D_light_monotone_remark hf
  have := fiber_compactSpace_I6_2_D_light_monotone_remark hf (f x0)
  have hx0F : x0 ∈ f ⁻¹' {f x0} := Set.mem_singleton (f x0)
  let x0' : ↥(f ⁻¹' {f x0}) := ⟨x0, hx0F⟩
  have hU' : IsOpen (Subtype.val ⁻¹' U : Set ↥(f ⁻¹' {f x0})) := hU.preimage continuous_subtypeVal
  have hcc' : connectedComponent x0' ⊆ (Subtype.val ⁻¹' U : Set ↥(f ⁻¹' {f x0})) := by
    intro w hw
    have hw' : (w : X) ∈ connectedComponentIn (f ⁻¹' {f x0}) x0 := by
      rw [connectedComponentIn_eq_image hx0F]
      exact ⟨w, hw, rfl⟩
    exact hsat x0 hx0 w hw'
  have hdisj : Disjoint (Subtype.val ⁻¹' U : Set ↥(f ⁻¹' {f x0}))ᶜ
      (⋂ s : {s : Set ↥(f ⁻¹' {f x0}) // IsClopen s ∧ x0' ∈ s}, s.1) := by
    rw [← connectedComponent_eq_iInter_isClopen x0']
    exact Set.disjoint_left.2 fun w hw hw' => hw (hcc' hw')
  have : Nonempty {s : Set ↥(f ⁻¹' {f x0}) // IsClopen s ∧ x0' ∈ s} :=
    ⟨⟨Set.univ, isClopen_univ, Set.mem_univ _⟩⟩
  have hdir : Directed (· ⊇ ·)
      (fun s : {s : Set ↥(f ⁻¹' {f x0}) // IsClopen s ∧ x0' ∈ s} => s.1) := by
    intro s1 s2
    exact ⟨⟨s1.1 ∩ s2.1, s1.2.1.inter s2.2.1, ⟨s1.2.2, s2.2.2⟩⟩, Set.inter_subset_left,
      Set.inter_subset_right⟩
  obtain ⟨i, hi⟩ := IsCompact.elim_directed_family_closed hU'.isClosed_compl.isCompact
    (fun s : {s : Set ↥(f ⁻¹' {f x0}) // IsClopen s ∧ x0' ∈ s} => s.1) (fun s => s.2.1.isClosed)
    hdisj hdir
  have hsub : i.1 ⊆ (Subtype.val ⁻¹' U : Set ↥(f ⁻¹' {f x0})) := disjoint_compl_left_iff_subset.1 hi
  have hiC : IsClopen i.1 := i.2.1
  have hKc : IsCompact (Subtype.val '' i.1) := (hiC.isClosed.isCompact).image continuous_subtypeVal
  have hdiff : f ⁻¹' {f x0} \ Subtype.val '' i.1 = Subtype.val '' i.1ᶜ := by
    ext w
    constructor
    · rintro ⟨hwF, hwK⟩
      exact ⟨⟨w, hwF⟩, fun hm => hwK ⟨_, hm, rfl⟩, rfl⟩
    · rintro ⟨w', hw', rfl⟩
      refine ⟨w'.2, ?_⟩
      rintro ⟨k, hk, hkeq⟩
      obtain rfl : k = w' := Subtype.ext hkeq
      exact hw' hk
  have hLc : IsCompact (f ⁻¹' {f x0} \ Subtype.val '' i.1) := by
    rw [hdiff]
    exact (hiC.compl.isClosed.isCompact).image continuous_subtypeVal
  refine ⟨Subtype.val '' i.1, ?_, ⟨x0', i.2.2, rfl⟩, ?_, hKc, hLc⟩
  · rintro _ ⟨w, -, rfl⟩
    exact w.2
  · rintro _ ⟨w, hw, rfl⟩
    exact hsub hw

/-- Separation of the clopen piece from its complement in the fibre, pushed through the closed map `f`. -/
private lemma exists_separation_I6_2_D_light_monotone_remark {f : X → Y} (hf : IsPerfectMapping f) {x0 : X} {U : Set X}
    (hU : IsOpen U) (hsat : ∀ x ∈ U, ∀ x', fiberComponentRel f x x' → x' ∈ U) (hx0 : x0 ∈ U) :
    ∃ W1 W2 : Set X, ∃ W : Set Y, IsOpen W1 ∧ IsOpen W2 ∧ Disjoint W1 W2 ∧ x0 ∈ W1 ∧
      IsOpen W ∧ f x0 ∈ W ∧ f ⁻¹' W ⊆ W1 ∪ W2 ∧ ∀ x, f x = f x0 → x ∈ W1 → x ∈ U := by
  have := perfect_t2_I6_2_D_light_monotone_remark hf
  obtain ⟨K, hKF, hx0K, hKU, hKc, hLc⟩ := exists_clopen_in_fiber_I6_2_D_light_monotone_remark hf hU hsat hx0
  obtain ⟨W1, W2, hW1, hW2, hKW1, hLW2, hW12⟩ :=
    SeparatedNhds.of_isCompact_isCompact hKc hLc Set.disjoint_sdiff_right
  have hFcov : ∀ x, f x = f x0 → x ∈ W1 ∪ W2 := by
    intro x hx
    by_cases hxK : x ∈ K
    · exact Or.inl (hKW1 hxK)
    · exact Or.inr (hLW2 ⟨show x ∈ f ⁻¹' {f x0} from hx, hxK⟩)
  have hNc : IsClosed (W1 ∪ W2)ᶜ := (hW1.union hW2).isClosed_compl
  have hfc : IsClosed (f '' (W1 ∪ W2)ᶜ) := perfect_closed_I6_2_D_light_monotone_remark hf _ hNc
  refine ⟨W1, W2, (f '' (W1 ∪ W2)ᶜ)ᶜ, hW1, hW2, hW12, hKW1 hx0K, hfc.isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨x, hx, hfx⟩
    exact hx (hFcov x hfx)
  · intro x hx
    by_contra hn
    exact hx ⟨x, hn, rfl⟩
  · intro x hx hxW1
    by_cases hxK : x ∈ K
    · exact hKU hxK
    · exact absurd (hLW2 ⟨show x ∈ f ⁻¹' {f x0} from hx, hxK⟩) (Set.disjoint_left.1 hW12 hxW1)

/-- Clopen neighbourhoods in the fibre over `y` of points of the fibre-component space. -/
private lemma fiber_nbhd_I6_2_D_light_monotone_remark {f : X → Y} (hf : IsPerfectMapping f) {x0 : X}
    {O : Set (FiberComponentSpace f)} (hO : IsOpen O) (hx0O : qmk_I6_2_D_light_monotone_remark f x0 ∈ O) {y : Y} (hy : f x0 = y) :
    ∃ P Q : Set (FiberComponentSpace f), IsOpen P ∧ IsOpen Q ∧ qmk_I6_2_D_light_monotone_remark f x0 ∈ P ∧
      (∀ w ∈ qlift_I6_2_D_light_monotone_remark f ⁻¹' {y}, w ∈ P → w ∈ O) ∧ (∀ w ∈ qlift_I6_2_D_light_monotone_remark f ⁻¹' {y}, (w ∈ P ↔ w ∉ Q)) := by
  subst hy
  have hU : IsOpen (qmk_I6_2_D_light_monotone_remark f ⁻¹' O) := hO.preimage (continuous_qmk_I6_2_D_light_monotone_remark f)
  have hsatU : ∀ x ∈ qmk_I6_2_D_light_monotone_remark f ⁻¹' O, ∀ x', fiberComponentRel f x x' → x' ∈ qmk_I6_2_D_light_monotone_remark f ⁻¹' O := by
    intro x hx x' hr
    have hq : qmk_I6_2_D_light_monotone_remark f x = qmk_I6_2_D_light_monotone_remark f x' := Quotient.sound (s := fiberComponentSetoid f) (a := x) (b := x') hr
    show qmk_I6_2_D_light_monotone_remark f x' ∈ O
    rw [← hq]
    exact hx
  obtain ⟨W1, W2, W, hW1, hW2, hW12, hx0W1, hW, hfW, hsubW, hlast⟩ :=
    exists_separation_I6_2_D_light_monotone_remark hf hU hsatU hx0O
  have hcont : Continuous f := perfect_cont_I6_2_D_light_monotone_remark hf
  have hV1 : IsOpen (W1 ∩ f ⁻¹' W) := hW1.inter (hW.preimage hcont)
  have hV2 : IsOpen (W2 ∩ f ⁻¹' W) := hW2.inter (hW.preimage hcont)
  have hsub' : f ⁻¹' W ⊆ W2 ∪ W1 := by
    rw [Set.union_comm]
    exact hsubW
  have hsat1 : ∀ v ∈ W1 ∩ f ⁻¹' W, ∀ x', fiberComponentRel f v x' → x' ∈ W1 ∩ f ⁻¹' W := by
    rintro v ⟨hvW1, hvW⟩ x' hr
    have hfx : f x' = f v := fiberComponentRel_fiber f hr
    refine ⟨sat_of_clopen_I6_2_D_light_monotone_remark hW1 hW2 hW12 hsubW hvW1 hvW x' hr, ?_⟩
    show f x' ∈ W
    rw [hfx]
    exact hvW
  have hsat2 : ∀ v ∈ W2 ∩ f ⁻¹' W, ∀ x', fiberComponentRel f v x' → x' ∈ W2 ∩ f ⁻¹' W := by
    rintro v ⟨hvW2, hvW⟩ x' hr
    have hfx : f x' = f v := fiberComponentRel_fiber f hr
    refine ⟨sat_of_clopen_I6_2_D_light_monotone_remark hW2 hW1 hW12.symm hsub' hvW2 hvW x' hr, ?_⟩
    show f x' ∈ W
    rw [hfx]
    exact hvW
  have hmemP : ∀ x', qmk_I6_2_D_light_monotone_remark f x' ∈ qmk_I6_2_D_light_monotone_remark f '' (W1 ∩ f ⁻¹' W) ↔ x' ∈ W1 ∩ f ⁻¹' W :=
    fun x' => Set.ext_iff.1 (preimage_image_qmk_I6_2_D_light_monotone_remark hsat1) x'
  have hmemQ : ∀ x', qmk_I6_2_D_light_monotone_remark f x' ∈ qmk_I6_2_D_light_monotone_remark f '' (W2 ∩ f ⁻¹' W) ↔ x' ∈ W2 ∩ f ⁻¹' W :=
    fun x' => Set.ext_iff.1 (preimage_image_qmk_I6_2_D_light_monotone_remark hsat2) x'
  have hmemP' : ∀ x', f x' = f x0 → (qmk_I6_2_D_light_monotone_remark f x' ∈ qmk_I6_2_D_light_monotone_remark f '' (W1 ∩ f ⁻¹' W) ↔ x' ∈ W1) := by
    intro x' hx'
    rw [hmemP x']
    constructor
    · intro h
      exact h.1
    · intro h
      exact ⟨h, by show f x' ∈ W; rw [hx']; exact hfW⟩
  have hmemQ' : ∀ x', f x' = f x0 → (qmk_I6_2_D_light_monotone_remark f x' ∈ qmk_I6_2_D_light_monotone_remark f '' (W2 ∩ f ⁻¹' W) ↔ x' ∈ W2) := by
    intro x' hx'
    rw [hmemQ x']
    constructor
    · intro h
      exact h.1
    · intro h
      exact ⟨h, by show f x' ∈ W; rw [hx']; exact hfW⟩
  refine ⟨qmk_I6_2_D_light_monotone_remark f '' (W1 ∩ f ⁻¹' W), qmk_I6_2_D_light_monotone_remark f '' (W2 ∩ f ⁻¹' W), ?_, ?_, ?_, ?_, ?_⟩
  · have hP1 : IsOpen (qmk_I6_2_D_light_monotone_remark f ⁻¹' (qmk_I6_2_D_light_monotone_remark f '' (W1 ∩ f ⁻¹' W))) := by
      rw [preimage_image_qmk_I6_2_D_light_monotone_remark hsat1]
      exact hV1
    exact isOpen_coinduced.2 hP1
  · have hP2 : IsOpen (qmk_I6_2_D_light_monotone_remark f ⁻¹' (qmk_I6_2_D_light_monotone_remark f '' (W2 ∩ f ⁻¹' W))) := by
      rw [preimage_image_qmk_I6_2_D_light_monotone_remark hsat2]
      exact hV2
    exact isOpen_coinduced.2 hP2
  · exact ⟨x0, ⟨hx0W1, hfW⟩, rfl⟩
  · rintro w hw hwP
    obtain ⟨x', rfl⟩ := Quotient.exists_rep w
    have hfx' : f x' = f x0 := hw
    exact hlast x' hfx' ((hmemP' x' hfx').1 hwP)
  · rintro w hw
    obtain ⟨x', rfl⟩ := Quotient.exists_rep w
    have hfx' : f x' = f x0 := hw
    have hx'W : x' ∈ f ⁻¹' W := by
      show f x' ∈ W
      rw [hfx']
      exact hfW
    rw [hmemP' x' hfx', hmemQ' x' hfx']
    constructor
    · intro h1 h2
      exact Set.disjoint_left.1 hW12 h1 h2
    · intro h2
      rcases hsubW hx'W with h1 | h1
      · exact h1
      · exact absurd h1 h2

/-- The fibre-component space is a `T₁`-space. -/
private lemma t1_fiberComponentSpace_I6_2_D_light_monotone_remark {f : X → Y} (hf : IsPerfectMapping f) :
    T1Space (FiberComponentSpace f) := by
  refine ⟨fun z => ?_⟩
  refine Quotient.inductionOn z (fun x => ?_)
  have h : IsClosed (qmk_I6_2_D_light_monotone_remark f ⁻¹' {qmk_I6_2_D_light_monotone_remark f x}) := by
    rw [qmk_preimage_I6_2_D_light_monotone_remark]
    exact isClosed_fiberComponentIn_I6_2_D_light_monotone_remark hf x
  exact isClosed_coinduced.2 h

/-- Each non-empty fibre of `qlift f` is zero-dimensional. -/
private lemma zeroDim_of_nonempty_I6_2_D_light_monotone_remark {f : X → Y} (hf : IsPerfectMapping f) (y : Y)
    (hne : (qlift_I6_2_D_light_monotone_remark f ⁻¹' {y}).Nonempty) : IsZeroDimensional ↥(qlift_I6_2_D_light_monotone_remark f ⁻¹' {y}) := by
  have := t1_fiberComponentSpace_I6_2_D_light_monotone_remark hf
  have hzd : ZeroDimensionalSpace ↥(qlift_I6_2_D_light_monotone_remark f ⁻¹' {y}) := by
    refine ZeroDimensionalSpace.of_isTopologicalBasis
      (u := {A : Set ↥(qlift_I6_2_D_light_monotone_remark f ⁻¹' {y}) | IsClopen A}) (fun A hA => hA) ?_
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun A hA => hA.isOpen) ?_
    intro a A ha hA
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hA
    obtain ⟨x0, hx0⟩ : ∃ x0, qmk_I6_2_D_light_monotone_remark f x0 = a.1 := Quotient.exists_rep a.1
    have hmk : qmk_I6_2_D_light_monotone_remark f x0 ∈ O := by
      rw [hx0]
      exact ha
    have hy : f x0 = y := by
      have h2 := a.2
      rw [← hx0] at h2
      exact h2
    obtain ⟨P, Q, hP, hQ, hPz, hPO, hPQ⟩ := fiber_nbhd_I6_2_D_light_monotone_remark hf hO hmk hy
    have hcompl : (Subtype.val ⁻¹' P : Set ↥(qlift_I6_2_D_light_monotone_remark f ⁻¹' {y}))ᶜ = Subtype.val ⁻¹' Q := by
      ext b
      have h := hPQ b.1 b.2
      simp only [Set.mem_compl_iff, Set.mem_preimage]
      tauto
    have hclosed : IsClosed (Subtype.val ⁻¹' P : Set ↥(qlift_I6_2_D_light_monotone_remark f ⁻¹' {y})) := by
      apply isOpen_compl_iff.1
      rw [hcompl]
      exact hQ.preimage continuous_subtypeVal
    have hclopen : IsClopen (Subtype.val ⁻¹' P : Set ↥(qlift_I6_2_D_light_monotone_remark f ⁻¹' {y})) :=
      ⟨hclosed, hP.preimage continuous_subtypeVal⟩
    refine ⟨Subtype.val ⁻¹' P, hclopen, ?_, fun b hb => hPO b.1 b.2 hb⟩
    show a.1 ∈ P
    rw [← hx0]
    exact hPz
  exact isZeroDimensional_iff.2 ⟨hne.to_subtype, inferInstance, hzd⟩

end Aux

section Light

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Engelking 6.2.D.light-monotone-remark. A monotone light mapping has subsingleton fibres: each fibre is
connected (by monotonicity) and hereditarily disconnected (by lightness), so it has at most one point. This is
the formal content of the book's "exact opposite" remark about fibres. -/
theorem subsingleton_fiber_of_isMonotoneMapping_of_isLightMapping
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hm : IsMonotoneMapping f) (hl : IsLightMapping f) (y : Y) :
    (f ⁻¹' {y}).Subsingleton := by
  have : PreconnectedSpace ↥(f ⁻¹' {y}) :=
    isPreconnected_iff_preconnectedSpace.1 ((hm : Continuous f ∧ ∀ y : Y, IsPreconnected (f ⁻¹' {y})).2 y)
  have : TotallyDisconnectedSpace ↥(f ⁻¹' {y}) :=
    (hl : Continuous f ∧ ∀ y : Y, TotallyDisconnectedSpace ↥(f ⁻¹' {y})).2 y
  have := subsingleton_of_preconnected_totallyDisconnected (α := ↥(f ⁻¹' {y}))
  intro a ha b hb
  exact congrArg Subtype.val (Subsingleton.elim (⟨a, ha⟩ : ↥(f ⁻¹' {y})) ⟨b, hb⟩)

/-- Engelking 6.2.D.light-monotone-remark. A monotone zero-dimensional mapping has subsingleton fibres: each
fibre is connected (by monotonicity) and is either empty or zero-dimensional, and a connected zero-dimensional
`T₁`-space has at most one point. This is the formal content of the book's "exact opposite" remark about
fibres. -/
theorem subsingleton_fiber_of_isMonotoneMapping_of_isZeroDimensionalMapping
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hm : IsMonotoneMapping f) (hz : IsZeroDimensionalMapping f) (y : Y) :
    (f ⁻¹' {y}).Subsingleton := by
  rcases (hz : Continuous f ∧ ∀ y : Y, f ⁻¹' {y} = ∅ ∨ IsZeroDimensional ↥(f ⁻¹' {y})).2 y with hempty | hzd
  · rw [hempty]
    exact Set.subsingleton_empty
  · obtain ⟨-, ht1, hzd'⟩ := isZeroDimensional_iff.1 hzd
    have := ht1
    have : ZeroDimensionalSpace ↥(f ⁻¹' {y}) := hzd'
    have : PreconnectedSpace ↥(f ⁻¹' {y}) :=
      isPreconnected_iff_preconnectedSpace.1 ((hm : Continuous f ∧ ∀ y : Y, IsPreconnected (f ⁻¹' {y})).2 y)
    intro a ha b hb
    by_contra hab
    let p : ↥(f ⁻¹' {y}) := ⟨a, ha⟩
    let q : ↥(f ⁻¹' {y}) := ⟨b, hb⟩
    have hpq : p ≠ q := fun h => hab (congrArg Subtype.val h)
    have hp : p ∈ ({q}ᶜ : Set ↥(f ⁻¹' {y})) := fun h => hpq (Set.mem_singleton_iff.1 h)
    obtain ⟨s, ⟨hs, hps⟩, hsub⟩ := (nhds_basis_isClopen p).mem_iff.1 (isOpen_compl_singleton.mem_nhds hp)
    rcases isClopen_iff.1 hs with h0 | h1
    · rw [h0] at hps
      exact hps
    · have hqs : q ∈ s := by
        rw [h1]
        exact Set.mem_univ q
      exact hsub hqs (Set.mem_singleton q)

/-- Engelking 6.2.D.light-monotone-remark. Every perfect mapping `f : X → Y` can be written as a composition
`f = h ∘ g` of a monotone mapping `g : X → Z` and a zero-dimensional mapping `h : Z → Y`, for some space `Z`.
The book proves this in Theorem 6.2.22, which is not restated here. -/
theorem exists_factorization_monotone_zeroDimensional
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsPerfectMapping f) :
    ∃ (Z : Type u) (_ : TopologicalSpace Z) (g : X → Z) (h : Z → Y),
      f = h ∘ g ∧ IsMonotoneMapping g ∧ IsZeroDimensionalMapping h := by
  refine ⟨FiberComponentSpace f, inferInstance, qmk_I6_2_D_light_monotone_remark f, qlift_I6_2_D_light_monotone_remark f, rfl, isMonotone_qmk_I6_2_D_light_monotone_remark f, ?_⟩
  unfold IsZeroDimensionalMapping
  refine ⟨continuous_qlift_I6_2_D_light_monotone_remark hf, fun y => ?_⟩
  by_cases hne : (qlift_I6_2_D_light_monotone_remark f ⁻¹' {y}).Nonempty
  · exact Or.inr (zeroDim_of_nonempty_I6_2_D_light_monotone_remark hf y hne)
  · exact Or.inl (Set.not_nonempty_iff_eq_empty.1 hne)

end Light

end Engelking

end I6_2_D_light_monotone_remark

section I6_2_D_refinement_functionally_open

open Set Topology
namespace Engelking

universe u

/-- A member of a finite open cover by pairwise disjoint sets is closed: its complement is the union of the others. -/
private lemma isClosed_of_disjoint_open_cover {X : Type u} [TopologicalSpace X] {m : ℕ} (V : Fin m → Set X)
    (hV : IsOpenCover V) (hdisj : ∀ i j : Fin m, i ≠ j → V i ∩ V j = ∅) (i : Fin m) :
    IsClosed (V i) := by
  have hcompl : (V i)ᶜ = ⋃ j ∈ {j : Fin m | j ≠ i}, V j := by
    ext x
    simp only [mem_compl_iff, mem_iUnion, mem_ofPred_eq, exists_prop]
    constructor
    · intro hx
      have hcov : x ∈ ⋃ j, V j := by rw [hV.1]; exact mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 hcov
      refine ⟨j, ?_, hj⟩
      rintro rfl
      exact hx hj
    · rintro ⟨j, hji, hxj⟩ hxi
      have hx : x ∈ V i ∩ V j := ⟨hxi, hxj⟩
      rw [hdisj i j hji.symm] at hx
      exact hx
  rw [← isOpen_compl_iff, hcompl]
  exact isOpen_biUnion fun j _ => hV.2 j

/-- Engelking 6.2.D.refinement-functionally-open. Let `X` be strongly zero-dimensional and let `U` be a finite
functionally open cover of `X`. Every refinement `V` of `U` that the definition of strong zero-dimensionality
supplies for `U` (a finite open cover refining `U` whose distinct members are disjoint) consists of clopen sets. -/
theorem isClopen_refinement_of_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsStronglyZeroDimensional X) {k m : ℕ} (U : Fin k → Set X) (hU : IsFunctionallyOpenCover U)
    (V : Fin m → Set X) (hV : IsOpenCover V) (hVU : IsRefinement V U)
    (hdisj : ∀ i j : Fin m, i ≠ j → V i ∩ V j = ∅) :
    ∀ i : Fin m, IsClopen (V i) := by
  have _ := hX
  have _ := hU
  have _ := hVU
  intro i
  exact ⟨isClosed_of_disjoint_open_cover V hV hdisj i, hV.2 i⟩

/-- Engelking 6.2.D.refinement-functionally-open. Let `X` be strongly zero-dimensional and let `U` be a finite
functionally open cover of `X`. Every refinement `V` of `U` that the definition of strong zero-dimensionality
supplies for `U` is a functionally open cover of `X`. -/
theorem isFunctionallyOpenCover_refinement_of_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsStronglyZeroDimensional X) {k m : ℕ} (U : Fin k → Set X) (hU : IsFunctionallyOpenCover U)
    (V : Fin m → Set X) (hV : IsOpenCover V) (hVU : IsRefinement V U)
    (hdisj : ∀ i j : Fin m, i ≠ j → V i ∩ V j = ∅) :
    IsFunctionallyOpenCover V := by
  have _ := hX
  have _ := hU
  have _ := hVU
  refine ⟨hV.1, fun i => ?_⟩
  -- Each member is clopen, so its indicator function is continuous and vanishes exactly off the member.
  have hcl : IsClopen (V i) := ⟨isClosed_of_disjoint_open_cover V hV hdisj i, hV.2 i⟩
  rw [isFunctionallyOpen_iff_exists_real]
  refine ⟨(V i).indicator (fun _ => (1 : ℝ)), ?_, ?_⟩
  · exact Continuous.indicator (by rw [hcl.frontier_eq]; simp) continuous_const
  · ext x
    by_cases hx : x ∈ V i <;> simp [hx, indicator]

end Engelking

end I6_2_D_refinement_functionally_open

section I6_2_D_strong_zd_not_hereditary

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.strong-zd-not-hereditary (cited from the last paragraph of Example 6.2.20 and
Problem 7.4.6, not proved here). Strong zero-dimensionality is not a hereditary property: some
strongly zero-dimensional space has a non-empty subspace that is not strongly zero-dimensional.
Hereditary is read over non-empty subsets, since strong zero-dimensionality already requires
non-emptiness. -/
def Cited.isStronglyZeroDimensional_not_hereditary : Prop :=
  ¬ ∀ (X : Type u) [TopologicalSpace X], IsStronglyZeroDimensional X →
      ∀ A : Set X, A.Nonempty → IsStronglyZeroDimensional ↥A

end Engelking

end I6_2_D_strong_zd_not_hereditary

section I6_2_D_strong_zd_product_limit

open Set Topology
namespace Engelking

universe u

-- Item 6.2.D.strong-zd-product-limit is a remark with two claims. Both are existence claims whose
-- justification is Problem 6.3.25, which the book does not prove in the text, so both are `Cited`.

/-- Engelking 6.2.D.strong-zd-product-limit (cited: Problem 6.3.25). The Cartesian product of two strongly
zero-dimensional spaces need not be strongly zero-dimensional: there are strongly zero-dimensional spaces
`X` and `Y` whose product `X × Y` is not strongly zero-dimensional. -/
def Cited.exists_isStronglyZeroDimensional_prod_not_isStronglyZeroDimensional : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y),
    IsStronglyZeroDimensional X ∧ IsStronglyZeroDimensional Y ∧ ¬ IsStronglyZeroDimensional (X × Y)

/-- Engelking 6.2.D.strong-zd-product-limit (cited: Problem 6.3.25). The limit of an inverse sequence of
strongly zero-dimensional spaces need not be strongly zero-dimensional or empty: there is an inverse sequence
`S` indexed by the positive integers, with every term strongly zero-dimensional, whose limit `S.Limit` is
neither strongly zero-dimensional nor empty. -/
def Cited.exists_inverseSequence_limit_not_isStronglyZeroDimensional_nor_empty : Prop :=
  ∃ (X : ℕ+ → Type u) (_ : ∀ i, TopologicalSpace (X i)) (S : InverseSequence X),
    (∀ i, IsStronglyZeroDimensional (X i)) ∧
      ¬ IsStronglyZeroDimensional S.Limit ∧ ¬ IsEmpty S.Limit

end Engelking

end I6_2_D_strong_zd_product_limit

section I6_2_D_totally_disconnected_implications

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.totally-disconnected-implications. Every zero-dimensional space is totally disconnected
(in the book's quasi-component sense). -/
theorem isTotallyDisconnectedQC_of_isZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsZeroDimensional X) : IsTotallyDisconnectedQC X := by
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hX
  rw [isTotallyDisconnectedQC_iff]
  intro x y hy
  by_contra hxy
  have hopen : IsOpen ({y}ᶜ : Set X) := isOpen_compl_singleton
  obtain ⟨V, hV, hxV, hVsub⟩ :=
    exists_isClopen_mem_of_isOpen hopen (show x ∈ ({y}ᶜ : Set X) from fun h => hxy h.symm)
  exact hVsub (hy V hV hxV) (Set.mem_singleton y)

/-- Engelking 6.2.D.totally-disconnected-implications. Every totally disconnected space (in the book's
quasi-component sense) is hereditarily disconnected, that is Mathlib's `TotallyDisconnectedSpace`. -/
theorem totallyDisconnectedSpace_of_isTotallyDisconnectedQC {X : Type u} [TopologicalSpace X]
    (hX : IsTotallyDisconnectedQC X) : TotallyDisconnectedSpace X := by
  refine hereditarilyDisconnected_iff.2 ?_
  intro A hA x hx y hy
  have key : ∀ F : Set X, IsClopen F → x ∈ F → y ∈ F :=
    fun F hF hxF => hA.subset_isClopen hF ⟨x, hx, hxF⟩ hy
  exact ((isTotallyDisconnectedQC_iff.1 hX) x y key).symm

/-- Engelking 6.2.D.totally-disconnected-implications. Every hereditarily disconnected space (Mathlib's
`TotallyDisconnectedSpace`) is punctiform. -/
theorem isPunctiform_of_totallyDisconnectedSpace {X : Type u} [TopologicalSpace X]
    (hX : TotallyDisconnectedSpace X) : IsPunctiform X := by
  intro C hC
  obtain ⟨_, hpc⟩ := hC
  exact hereditarilyDisconnected_iff.1 hX C (isPreconnected_iff_preconnectedSpace.2 hpc)

end Engelking

end I6_2_D_totally_disconnected_implications

section I6_2_D_zd_mapping_light

open Set Topology
namespace Engelking

universe u v

/-- Helper: in a compact space whose quasi-components are singletons, the points are closed and every open set is
a union of clopen sets (the space is zero-dimensional). -/
private theorem t1_zeroDimensional_of_compact_qc {X : Type u} [TopologicalSpace X] [CompactSpace X]
    (h : ∀ x : X, quasiComponent x = {x}) : T1Space X ∧ ZeroDimensionalSpace X := by
  have key : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U → ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
    intro x U hU hxU
    have hF' : ∀ y : X, ∃ F : Set X, IsClopen F ∧ x ∈ F ∧ (y ≠ x → y ∉ F) := by
      intro y
      by_cases hyx : y = x
      · exact ⟨univ, isClopen_univ, mem_univ x, fun h' => (h' hyx).elim⟩
      · have hy : y ∉ quasiComponent x := by
          rw [h x]
          exact fun hm => hyx (Set.mem_singleton_iff.1 hm)
        rw [mem_quasiComponent] at hy
        simp only [not_forall] at hy
        obtain ⟨F, hFc, hxF, hyF⟩ := hy
        exact ⟨F, hFc, hxF, fun _ => hyF⟩
    choose F hFc hFx hFy using hF'
    have hcov : Uᶜ ⊆ ⋃ y, (F y)ᶜ := by
      intro z hz
      have hne : z ≠ x := fun hzx => hz (by rw [hzx]; exact hxU)
      exact mem_iUnion.2 ⟨z, fun hzF => hFy z hne hzF⟩
    obtain ⟨t, ht⟩ := (hU.isClosed_compl.isCompact).elim_finite_subcover (fun y => (F y)ᶜ)
      (fun y => isOpen_compl_iff.2 (hFc y).isClosed) hcov
    refine ⟨⋂ y ∈ t, F y, isClopen_biInter_finset (fun y _ => hFc y), mem_iInter₂.2 fun y _ => hFx y, ?_⟩
    intro z hz
    by_contra hzU
    obtain ⟨y, hyt, hzy⟩ := mem_iUnion₂.1 (ht hzU)
    exact hzy (mem_iInter₂.1 hz y hyt)
  have hbasis : TopologicalSpace.IsTopologicalBasis {s : Set X | IsClopen s} :=
    TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hs => hs.isOpen) fun a U haU hU => by
      obtain ⟨V, hV, haV, hVU⟩ := key a U hU haU
      exact ⟨V, hV, haV, hVU⟩
  exact ⟨⟨fun x => by rw [← h x]; exact isClosed_quasiComponent x⟩,
    zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2 hbasis⟩

/-- Engelking 6.2.D.zd-mapping-light. Every zero-dimensional mapping is light. -/
theorem isLightMapping_of_isZeroDimensionalMapping {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] (f : X → Y) (hf : IsZeroDimensionalMapping f) :
    IsLightMapping f := by
  refine ⟨hf.1, fun y => ?_⟩
  rcases hf.2 y with h | h
  · rw [h]
    infer_instance
  · obtain ⟨_, _, _⟩ := isZeroDimensional_iff.1 h
    infer_instance

/-- Engelking 6.2.D.zd-mapping-light. For a mapping all of whose fibres are compact spaces, being light
is equivalent to being zero-dimensional. -/
theorem isLightMapping_iff_isZeroDimensionalMapping_of_compactFibres {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hcompact : ∀ y : Y, IsCompactSpace ↥(f ⁻¹' {y})) :
    IsLightMapping f ↔ IsZeroDimensionalMapping f := by
  constructor
  · intro hl
    refine ⟨hl.1, fun y => ?_⟩
    by_cases hne : (f ⁻¹' {y}).Nonempty
    · right
      have htd : TotallyDisconnectedSpace ↥(f ⁻¹' {y}) := hl.2 y
      have : CompactSpace ↥(f ⁻¹' {y}) := (hcompact y).2
      have hqc : ∀ x : ↥(f ⁻¹' {y}), quasiComponent x = {x} := by
        intro x
        rw [quasiComponent_eq_connectedComponent (hcompact y) x]
        exact connectedComponent_eq_singleton x
      obtain ⟨hT1, hZ⟩ := t1_zeroDimensional_of_compact_qc hqc
      exact isZeroDimensional_iff.2 ⟨hne.to_subtype, hT1, hZ⟩
    · left
      exact not_nonempty_iff_eq_empty.1 hne
  · intro hz
    exact isLightMapping_of_isZeroDimensionalMapping f hz

end Engelking

end I6_2_D_zd_mapping_light

section I6_2_D_zd_tychonoff

open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.zd-tychonoff. Every zero-dimensional space is a Tychonoff space. -/
theorem isTychonoff_of_isZeroDimensional {X : Type u} [TopologicalSpace X]
    (hX : IsZeroDimensional X) : IsTychonoff X := by
  -- A zero-dimensional space is `T₁` by definition, and it is completely regular,
  -- because a base of clopen sets gives the required functions to `I`.
  obtain ⟨_, ht1, hZ⟩ := isZeroDimensional_iff.1 hX
  rw [isTychonoff_iff]
  exact ⟨ht1, inferInstance⟩

end Engelking

end I6_2_D_zd_tychonoff
