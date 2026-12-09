/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered

/-!
# Matveev's `(a)`-version of Jones's lemma

A separable space with property `(a)` has no closed discrete subset of cardinality at least the
continuum (`mk_lt_continuum_of_hasPropertyA`).

The argument is the proof of Theorem 4.1 (the relative version of Matveev's `(a)`-Jones lemma)
in S. Gomes da Silva, *Closed discrete subsets of separable spaces and relative versions of
normality, countable paracompactness and property (a)*, Comment. Math. Univ. Carolin. 52 (2011),
no. 3, 435–444, specialised to spaces with property `(a)`. Fix a countable dense set `D` and a
closed discrete set `H` with `|H| ≥ 𝔠`, which after removing `D` misses `D`. Index the subsets
of `D` that are closed and discrete in `X` by the points `x ∈ H` as `G x`, and cover `X` by
`X \ H` and the open sets `U x = X \ ((H \ {x}) ∪ G x)`. Each `x ∈ H` lies in no member of the
cover other than `U x`, which misses `G x`; so no closed discrete subset of `D` has star equal to
the whole space. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4756

open TopologyByExample.OpenProblems.GeneralAndOrdered

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every subset of a closed discrete set is closed. -/
theorem isClosed_of_subset_of_isDiscrete {H A : Set X} (hHc : IsClosed H) (hHd : IsDiscrete H)
    (hAH : A ⊆ H) : IsClosed A := by
  have := isDiscrete_iff_discreteTopology.1 hHd
  have h := hHc.isClosedMap_subtypeVal _ (isClosed_discrete (Subtype.val ⁻¹' A : Set H))
  rwa [image_preimage_eq_of_subset (by simpa using hAH)] at h

/-- **Matveev's `(a)`-Jones lemma.** In a separable space with property `(a)`, every closed
discrete subset has cardinality less than the continuum. -/
theorem mk_lt_continuum_of_hasPropertyA [SeparableSpace X] (ha : HasPropertyA X) {H : Set X}
    (hHc : IsClosed H) (hHd : IsDiscrete H) : #H < 𝔠 := by
  classical
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  by_contra hlt
  push Not at hlt
  have hDle : #D ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.2 hDc.to_subtype
  -- Remove `D` from `H`.
  set H' : Set X := H \ D with hH'
  have hH'c : IsClosed H' := isClosed_of_subset_of_isDiscrete hHc hHd sdiff_subset
  have hH'big : 𝔠 ≤ #H' := by
    by_contra h
    push Not at h
    have hsub : H ⊆ H' ∪ D := fun x hx ↦ by
      by_cases hxD : x ∈ D
      · exact Or.inr hxD
      · exact Or.inl ⟨hx, hxD⟩
    have : #H < 𝔠 := (Cardinal.mk_le_mk_of_subset hsub).trans_lt
      ((Cardinal.mk_union_le _ _).trans_lt
        (Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum h
          (hDle.trans_lt Cardinal.aleph0_lt_continuum)))
    exact this.not_ge hlt
  -- The closed discrete subsets of `D`.
  let 𝒮 : Set (Set X) := {G | G ⊆ D ∧ IsClosed G ∧ IsDiscrete G}
  have h𝒮 : #𝒮 ≤ #H' := by
    refine le_trans ?_ hH'big
    have hinj : Function.Injective fun G : 𝒮 ↦ (Subtype.val ⁻¹' G.val : Set D) := by
      intro G G' h
      apply Subtype.ext
      have e1 := image_preimage_eq_of_subset (f := (Subtype.val : D → X))
        (s := G.val) (by simpa using G.property.1)
      have e2 := image_preimage_eq_of_subset (f := (Subtype.val : D → X))
        (s := G'.val) (by simpa using G'.property.1)
      rw [← e1, ← e2]
      exact congrArg _ h
    calc #𝒮 ≤ #(Set D) := Cardinal.mk_le_of_injective hinj
      _ = 2 ^ #D := Cardinal.mk_set
      _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero hDle
      _ = 𝔠 := Cardinal.two_power_aleph0
  have h𝒮ne : Nonempty 𝒮 := ⟨⟨∅, empty_subset _, isClosed_empty,
    isDiscrete_iff_discreteTopology.2 inferInstance⟩⟩
  obtain ⟨e⟩ := Cardinal.le_def _ _ |>.1 h𝒮
  let g : H' → 𝒮 := Function.invFun e
  have hg : Function.Surjective g := Function.invFun_surjective e.injective
  let U : H' → Set X := fun x ↦ ((H' \ {x.val}) ∪ (g x).val)ᶜ
  let 𝒰 : Set (Set X) := insert H'ᶜ (range U)
  have hopen : ∀ V ∈ 𝒰, IsOpen V := by
    rintro V (rfl | ⟨x, rfl⟩)
    · exact hH'c.isOpen_compl
    · exact ((isClosed_of_subset_of_isDiscrete hHc hHd
        (sdiff_subset.trans sdiff_subset)).union (g x).property.2.1).isOpen_compl
  have hcover : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : y ∈ H'
    · refine mem_sUnion.2 ⟨U ⟨y, hy⟩, Or.inr ⟨_, rfl⟩, ?_⟩
      rintro (⟨-, hne⟩ | hyG)
      · exact hne rfl
      · exact hy.2 ((g ⟨y, hy⟩).property.1 hyG)
    · exact mem_sUnion.2 ⟨H'ᶜ, Or.inl rfl, hy⟩
  obtain ⟨E, hED, hEc, hEd, hstar⟩ := ha 𝒰 hopen hcover D hDd
  obtain ⟨z, hz⟩ := hg ⟨E, hED, hEc, hEd⟩
  have hzE : (g z).val = E := congrArg Subtype.val hz
  have hzmem : z.val ∈ starSet E 𝒰 := hstar.symm ▸ mem_univ _
  obtain ⟨V, ⟨hV, hEV⟩, hzV⟩ := mem_sUnion.1 hzmem
  rcases hV with rfl | ⟨x, rfl⟩
  · exact hzV z.property
  · have hxz : x = z := by
      by_contra hne
      exact hzV (Or.inl ⟨z.property, fun h ↦ hne (Subtype.ext h.symm)⟩)
    subst hxz
    obtain ⟨w, hwE, hwU⟩ := hEV
    exact hwU (Or.inr (hzE ▸ hwE))

end TopologyByExample.OpenProblems.Solutions.TbeOp4756
