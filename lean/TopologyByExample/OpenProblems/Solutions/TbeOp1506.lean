/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.Morita.LemmaG

/-!
# TBE-OP-1506: subgroups of a `Σ`-product of copies of `ℤ` have countable cellularity

We prove `ArhangelskiiTkachenkoGroups1.At547SigmaProductDiscreteIntSubgroupsCcc` (Open Problem
5.4.7 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*): every subgroup
`H` of the `Σ`-product of copies of the discrete group `ℤ` (the elements of `ℤ ^ I` with countable
support, with the product topology) has countable cellularity. The printed wording of the problem
was checked against the book. The book proves the corresponding statement for `σ`-products of
second-countable groups (Exercise 5.4.b) and records a subgroup of the full product `ℤ ^ 𝔠` of
cellularity `𝔠` (Problem 5.4.D, due to Uspenskij). For the question as printed the answer is
elementary: a `Δ`-system argument.

## Proof

Suppose `H` has an uncountable family of pairwise disjoint nonempty open sets `U`. Choose `x_U ∈ U`
and a finite set `F_U` of coordinates such that every element of `H` that agrees with `x_U` on
`F_U` lies in `U`. Passing to an uncountable subfamily, the `F_U` form a `Δ`-system with root `R`
(`TopologyByExample.Morita.exists_deltaSystem`) and all `x_U` agree on `R`.

Fix one member `U = i` of the subfamily. For each of the countably many patterns `t : F_i → ℤ`
that some element of `H` realises, choose such an element `h_t`. The supports of the `h_t` are
countable, so their union `S` is countable. As the sets `F_U \ R` are pairwise disjoint, some
`j ≠ i` in the subfamily has `F_j \ R` disjoint from `S`. Let `h` be the chosen element realising
the pattern of `x_i - x_j` on `F_i`; it vanishes on `R` and off `S`. Then `x_j + h ∈ H` agrees with
`x_i` on `F_i` and with `x_j` on `F_j`, so it lies in both `i` and `j`, a contradiction.

The countability of supports is used only to make `S` countable. The argument works for any
countable group in place of `ℤ`, with any topology on it (`countable_of_pairwiseDisjoint`).

The proof route was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. No published source recording this answer was found; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1506

open Set Cardinal TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

variable {I Z : Type} [TopologicalSpace Z]

/-- An open set of a subspace of `Z ^ I` contains, with each of its points `x`, all points of the
subspace that agree with `x` on some finite set of coordinates. -/
theorem exists_finset_of_isOpen {A : Set (I → Z)} {U : Set A}
    (hU : IsOpen U) {x : A} (hx : x ∈ U) :
    ∃ F : Finset I, ∀ y : A, (∀ k ∈ F, y.val k = x.val k) → y ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.1 hV _ hx
  refine ⟨F, fun y hy ↦ hsub fun k hk ↦ ?_⟩
  change y.val k ∈ u k
  rw [hy k hk]
  exact (hu k hk).2

/-- In a subgroup of `Z ^ I`, with `Z` a countable group carrying any topology (the discrete one
being the finest), whose elements have countable support, every family of pairwise disjoint
nonempty open sets is countable. -/
theorem countable_of_pairwiseDisjoint [AddCommGroup Z] [Countable Z]
    (H : AddSubgroup (I → Z)) (hH : ∀ f ∈ H, {i : I | f i ≠ 0}.Countable)
    (𝒰 : Set (Set ↥(H : Set (I → Z))))
    (h𝒰 : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) (hdisj : 𝒰.PairwiseDisjoint id) : 𝒰.Countable := by
  classical
  by_contra hc
  -- a point and a finite support of a basic neighbourhood in each member
  have hx : ∀ U : Set ↥(H : Set (I → Z)), ∃ x : ↥(H : Set (I → Z)), ∃ F : Finset I, U ∈ 𝒰 →
      x ∈ U ∧ ∀ y : ↥(H : Set (I → Z)), (∀ k ∈ F, y.val k = x.val k) → y ∈ U := by
    intro U
    by_cases hU : U ∈ 𝒰
    · obtain ⟨x, hxU⟩ := (h𝒰 U hU).2
      obtain ⟨F, hF⟩ := exists_finset_of_isOpen (h𝒰 U hU).1 hxU
      exact ⟨x, F, fun _ ↦ ⟨hxU, hF⟩⟩
    · exact ⟨0, ∅, fun h ↦ (hU h).elim⟩
  choose x F hxF using hx
  -- a `Δ`-system
  have h𝒰1 : ℵ_ 1 ≤ #𝒰 := by
    rw [← succ_aleph0]
    exact Order.succ_le_of_lt (lt_of_not_ge (mt le_aleph0_iff_set_countable.1 hc))
  obtain ⟨T, hT𝒰, hT1, R, hRF, hTdisj⟩ :=
    TopologyByExample.Morita.exists_deltaSystem isRegular_aleph_one aleph0_lt_aleph_one h𝒰1 F
  have hTc : ¬ T.Countable := fun h ↦
    (le_aleph0_iff_set_countable.2 h).not_gt (aleph0_lt_aleph_one.trans_le hT1)
  -- the points agree on the root
  obtain ⟨r, hr⟩ : ∃ r : ↥R → Z, ¬ {U ∈ T | (fun k : ↥R ↦ (x U).val k) = r}.Countable := by
    by_contra! h
    refine hTc ((countable_iUnion h).mono fun U hU ↦ ?_)
    exact mem_iUnion.2 ⟨fun k : ↥R ↦ (x U).val k, hU, rfl⟩
  set T' := {U ∈ T | (fun k : ↥R ↦ (x U).val k) = r}
  obtain ⟨i, hi⟩ : T'.Nonempty := by
    by_contra h
    exact hr (not_nonempty_iff_eq_empty.1 h ▸ countable_empty)
  -- representatives of the patterns on `F i`
  have hrep : ∀ t : ↥(F i) → Z, ∃ h ∈ H, (∃ h' ∈ H, ∀ k : ↥(F i), h' k = t k) →
      ∀ k : ↥(F i), h k = t k := by
    intro t
    by_cases ht : ∃ h' ∈ H, ∀ k : ↥(F i), h' k = t k
    · obtain ⟨h', hh'H, hh'⟩ := ht
      exact ⟨h', hh'H, fun _ ↦ hh'⟩
    · exact ⟨0, H.zero_mem, fun h ↦ (ht h).elim⟩
  choose g hgH hg using hrep
  set S := ⋃ t, {k : I | g t k ≠ 0}
  have hSc : S.Countable := countable_iUnion fun t ↦ hH _ (hgH t)
  -- the members whose new coordinates meet `S`
  set B := {U ∈ T' | ∃ k ∈ S, k ∈ F U ∧ k ∉ R}
  have hBc : B.Countable := by
    refine (hSc.biUnion fun k _ ↦ (?_ : {U ∈ T | k ∈ F U ∧ k ∉ R}.Subsingleton).countable).mono ?_
    · rintro U ⟨hUT, hkU, hkR⟩ V ⟨hVT, hkV, hkR'⟩
      by_contra hUV
      exact Finset.disjoint_left.1 (hTdisj hUT hVT hUV) (Finset.mem_sdiff.2 ⟨hkU, hkR⟩)
        (Finset.mem_sdiff.2 ⟨hkV, hkR'⟩)
    · rintro U ⟨hUT', k, hkS, hkU, hkR⟩
      exact mem_biUnion hkS ⟨hUT'.1, hkU, hkR⟩
  obtain ⟨j, hjT', hjB⟩ : ∃ j ∈ T', j ∉ B ∪ {i} := by
    by_contra! h
    exact hr ((hBc.union (countable_singleton i)).mono h)
  have hji : j ≠ i := fun h ↦ hjB (Or.inr h)
  have hi𝒰 : i ∈ 𝒰 := hT𝒰 hi.1
  have hj𝒰 : j ∈ 𝒰 := hT𝒰 hjT'.1
  -- the common point
  set d : I → Z := (x i).val - (x j).val
  have hdR : ∀ k ∈ R, d k = 0 := by
    intro k hk
    have h := congrFun (hi.2.trans hjT'.2.symm) ⟨k, hk⟩
    simp only at h
    simp [d, h]
  set t : ↥(F i) → Z := fun k ↦ d k
  have hgt : ∀ k : ↥(F i), g t k = d k :=
    hg t ⟨d, H.sub_mem (x i).property (x j).property, fun _ ↦ rfl⟩
  let y : ↥(H : Set (I → Z)) := ⟨(x j).val + g t, H.add_mem (x j).property (hgH t)⟩
  have hyi : y ∈ i := (hxF i hi𝒰).2 y fun k hk ↦ by
    change (x j).val k + g t k = (x i).val k
    rw [hgt ⟨k, hk⟩]
    simp [d]
  have hyj : y ∈ j := (hxF j hj𝒰).2 y fun k hk ↦ by
    change (x j).val k + g t k = (x j).val k
    suffices g t k = 0 by rw [this, add_zero]
    by_contra hne
    by_cases hkR : k ∈ R
    · exact hne ((hgt ⟨k, hRF i hi.1 hkR⟩).trans (hdR k hkR))
    · exact hjB (Or.inl ⟨hjT', k, mem_iUnion.2 ⟨t, hne⟩, hk, hkR⟩)
  exact Set.disjoint_left.1 (hdisj hj𝒰 hi𝒰 hji) hyj hyi

end TopologyByExample.OpenProblems.Solutions.TbeOp1506

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1506

open Cardinal TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-- Every subgroup of the `Σ`-product of copies of the discrete group `ℤ` has countable
cellularity. -/
theorem proved : At547SigmaProductDiscreteIntSubgroupsCcc := by
  let _ : TopologicalSpace ℤ := ⊥
  intro I H hH
  refine csSup_le' ?_
  rintro κ ⟨𝒰, h𝒰, hdisj, rfl⟩
  exact le_aleph0_iff_set_countable.2 (countable_of_pairwiseDisjoint H hH 𝒰 h𝒰 hdisj)

end TopologyByExample.OpenProblems.Solutions.TbeOp1506
