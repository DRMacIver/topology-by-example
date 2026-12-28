/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Constructions
public import Mathlib.Data.Set.Countable
import TopologyByExample.Theorems.SierpinskiRationals
import TopologyByExample.Theorems.BanachCK.Pairs
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.SetTheory.Cardinal.SchroederBernstein

/-!
# Scattered subsets of the Cantor set and bijections preserving them

A subset of the Cantor set is scattered if each of its nonempty subsets has an isolated point. The
scattered sets form an ideal which contains no uncountable set. If `D` and `E` are countable
sets which are not scattered, then there is a bijection of the Cantor set onto itself which maps `D`
onto `E` and preserves scattered sets in both directions: by Sierpiński's characterization of the
rational numbers each of the two sets embeds in the other, the same holds for their complements, and
the bijection obtained from a pair of embeddings by the Schröder–Bernstein argument is piecewise an
embedding or the inverse of one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ScatteredIdeal

/-- The Cantor set. -/
abbrev C : Type := ℕ → Bool

instance uncountable_cantor : Uncountable C := by
  rw [← Cardinal.aleph0_lt_mk_iff, ← Cardinal.power_def, Cardinal.mk_nat, Cardinal.mk_bool]
  exact Cardinal.cantor Cardinal.aleph0

/-- Every nonempty subset has an isolated point. -/
def Scat (A : Set C) : Prop :=
  ∀ B ⊆ A, B.Nonempty → ∃ x ∈ B, ∃ U : Set C, IsOpen U ∧ U ∩ B = {x}

theorem Scat.mono {A B : Set C} (hA : Scat A) (h : B ⊆ A) : Scat B :=
  fun D hD hne ↦ hA D (hD.trans h) hne

theorem scat_empty : Scat ∅ := fun _ hB ⟨_, hx⟩ ↦ (hB hx).elim

theorem Scat.union {A₁ A₂ : Set C} (h₁ : Scat A₁) (h₂ : Scat A₂) : Scat (A₁ ∪ A₂) := by
  intro B hB hne
  by_cases hB₁ : (B ∩ A₁).Nonempty
  · obtain ⟨x, hx, U, hU, hUx⟩ := h₁ _ inter_subset_right hB₁
    have hxU : x ∈ U := (hUx.symm.subset rfl).1
    by_cases hr : ((U ∩ B) \ {x}).Nonempty
    · obtain ⟨y, hy, W, hW, hWy⟩ := h₂ ((U ∩ B) \ {x}) (fun z hz ↦ by
        refine (hB hz.1.2).resolve_left fun hz₁ ↦ hz.2 ?_
        exact hUx.subset ⟨hz.1.1, hz.1.2, hz₁⟩) hr
      refine ⟨y, hy.1.2, W ∩ (U ∩ {x}ᶜ), hW.inter (hU.inter isOpen_compl_singleton), ?_⟩
      rw [← hWy]
      ext z
      constructor
      · rintro ⟨⟨h1, h2, h3⟩, h4⟩
        exact ⟨h1, ⟨h2, h4⟩, h3⟩
      · rintro ⟨h1, ⟨h2, h4⟩, h3⟩
        exact ⟨⟨h1, h2, h3⟩, h4⟩
    · refine ⟨x, hx.1, U, hU, ?_⟩
      refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.2 ⟨hxU, hx.1⟩)
      by_contra hne
      exact hr ⟨z, hz, hne⟩
  · refine h₂ B (fun z hz ↦ (hB hz).resolve_left fun hz₁ ↦ hB₁ ⟨z, hz, hz₁⟩) hne

/-- Two embeddings of a space in the Cantor set map the same sets to scattered sets. -/
theorem Scat.transfer {T : Type*} [TopologicalSpace T] {g₁ g₂ : T → C} (h₁ : IsEmbedding g₁)
    (h₂ : IsEmbedding g₂) {A : Set T} (hA : Scat (g₁ '' A)) : Scat (g₂ '' A) := by
  intro B hB ⟨b, hb⟩
  obtain ⟨t, ht, rfl⟩ := hB hb
  obtain ⟨x, hx, U, hU, hUx⟩ := hA (g₁ '' (g₂ ⁻¹' B ∩ A)) (image_mono inter_subset_right)
    ⟨_, mem_image_of_mem _ ⟨hb, ht⟩⟩
  obtain ⟨s, hs, rfl⟩ := hx
  obtain ⟨V, hV, hVU⟩ := h₂.isInducing.isOpen_iff.1 (hU.preimage h₁.continuous)
  refine ⟨g₂ s, hs.1, V, hV, Subset.antisymm ?_ ?_⟩
  · rintro z ⟨hzV, hzB⟩
    obtain ⟨r, hr, rfl⟩ := hB hzB
    have h3 : r ∈ g₁ ⁻¹' U := hVU ▸ hzV
    have h4 : g₁ r ∈ U ∩ g₁ '' (g₂ ⁻¹' B ∩ A) := ⟨h3, mem_image_of_mem _ ⟨hzB, hr⟩⟩
    rw [hUx] at h4
    rw [h₁.injective h4]
    rfl
  · refine singleton_subset_iff.2 ⟨?_, hs.1⟩
    have h5 : g₁ s ∈ U := (hUx.symm.subset rfl).1
    have h6 : s ∈ g₂ ⁻¹' V := hVU ▸ h5
    exact h6

/-- An uncountable set has a countable subset which is not scattered. -/
theorem exists_countable_not_scat {S : Set C} (hS : ¬ S.Countable) :
    ∃ Q ⊆ S, Q.Countable ∧ ¬ Scat Q := by
  let S' : Set C := S \ {x ∈ S | ∃ U : Set C, IsOpen U ∧ x ∈ U ∧ (U ∩ S).Countable}
  have hc := countable_locally_countable_points S
  have hS' (x : C) (hx : x ∈ S') (U : Set C) (hU : IsOpen U) (hxU : x ∈ U) :
      ¬ (U ∩ S').Countable := by
    intro h
    refine hx.2 ⟨hx.1, U, hU, hxU, (h.union hc).mono fun y hy ↦ ?_⟩
    by_cases hy' : y ∈ {x ∈ S | ∃ U : Set C, IsOpen U ∧ x ∈ U ∧ (U ∩ S).Countable}
    · exact Or.inr hy'
    · exact Or.inl ⟨hy.1, hy.2, hy'⟩
  have hne : S'.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
    exact hS (hc.mono h)
  obtain ⟨Q, hQc, hQd⟩ := exists_countable_dense S'
  have hQS : (Subtype.val '' Q : Set C) ⊆ S' := by
    rintro _ ⟨x, -, rfl⟩
    exact x.property
  have hcl : S' ⊆ closure (Subtype.val '' Q) := Subtype.dense_iff.1 hQd
  refine ⟨Subtype.val '' Q, hQS.trans sdiff_subset, hQc.image _, fun h ↦ ?_⟩
  obtain ⟨x, hx, U, hU, hUx⟩ := h _ Subset.rfl (by
    obtain ⟨x, hx⟩ := hne
    exact closure_nonempty_iff.1 ⟨x, hcl hx⟩)
  have hxU : x ∈ U := (hUx.symm.subset rfl).1
  obtain ⟨y, hy, hyx⟩ : ∃ y ∈ U ∩ S', y ≠ x := by
    by_contra hall
    push Not at hall
    exact hS' x (hQS hx) U hU hxU ((countable_singleton x).mono fun y hy ↦ hall y hy)
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.1 (hcl hy.2) _ (hU.inter isOpen_compl_singleton)
    ⟨hy.1, hyx⟩
  exact hz.2 (hUx.subset ⟨hz.1, hz'⟩)

/-- A countable set embeds in every countable set which is not scattered. -/
theorem exists_embedding {D E : Set C} (hD : D.Countable) (hDne : D.Nonempty) (hE : E.Countable)
    (hEs : ¬ Scat E) : ∃ f : D → C, IsEmbedding f ∧ ∀ x, f x ∈ E := by
  unfold Scat at hEs
  push Not at hEs
  obtain ⟨P, hPE, hPne, hP⟩ := hEs
  have h1 : Countable P := (hE.mono hPE).to_subtype
  have h2 : Nonempty P := hPne.to_subtype
  have h3 : Countable D := hD.to_subtype
  have h4 : Nonempty D := hDne.to_subtype
  obtain ⟨φ⟩ := SierpinskiRationals.nonempty_homeomorph_rat (X := P) (fun x hx ↦ by
    obtain ⟨U, hU, hUx⟩ := isOpen_induced_iff.1 hx
    refine hP x x.property U hU (Subset.antisymm ?_ ?_)
    · rintro z ⟨hzU, hzP⟩
      have : (⟨z, hzP⟩ : P) ∈ ({x} : Set P) := hUx ▸ hzU
      exact congrArg Subtype.val this
    · refine singleton_subset_iff.2 ⟨?_, x.property⟩
      have : x ∈ Subtype.val ⁻¹' U := hUx.symm ▸ mem_singleton x
      exact this)
  obtain ⟨ψ⟩ := SierpinskiRationals.nonempty_homeomorph_rat (X := D × ℚ) (fun x hx ↦ by
    have h : IsOpen ({x.2} : Set ℚ) := by
      have h5 := hx.preimage (Continuous.prodMk_right x.1)
      convert h5 using 1
      ext q
      simp [Prod.ext_iff]
    exact not_isOpen_singleton x.2 h)
  refine ⟨fun d ↦ (φ.symm (ψ (d, 0)) : C), ?_, fun x ↦ hPE (φ.symm _).property⟩
  exact IsEmbedding.subtypeVal.comp (φ.symm.isEmbedding.comp
    (ψ.isEmbedding.comp (isEmbedding_prodMkLeft 0)))

/-- The Cantor set embeds in the complement of every countable set. -/
theorem exists_embedding_compl {E : Set C} (hE : E.Countable) :
    ∃ f : C → C, IsEmbedding f ∧ ∀ x, f x ∉ E := by
  obtain ⟨a, ha⟩ : ∃ a : C, a ∉ (fun e : C ↦ fun n ↦ e (2 * n)) '' E := by
    by_contra h
    push Not at h
    exact not_countable (α := C) (countable_univ_iff.1 ((hE.image _).mono fun a _ ↦ h a))
  refine ⟨fun x n ↦ if n % 2 = 0 then a (n / 2) else x (n / 2), ?_, fun x hx ↦ ha ⟨_, hx, ?_⟩⟩
  · refine (Continuous.isClosedEmbedding ?_ fun x y hxy ↦ ?_).isEmbedding
    · refine continuous_pi fun n ↦ ?_
      split_ifs
      · exact continuous_const
      · exact continuous_apply _
    · funext n
      have := congrFun hxy (2 * n + 1)
      simpa [show (2 * n + 1) % 2 = 1 by omega, show (2 * n + 1) / 2 = n by omega] using this
  · funext n
    simp

private theorem image_of_rel {D E : Set C} {f : D → C} (hf : IsEmbedding f) {g : E → C}
    (hg : IsEmbedding g) (h : D ≃ E) (hR : ∀ a, (h a : C) = f a ∨ (a : C) = g (h a)) {A : Set D}
    (hA : Scat (Subtype.val '' A)) : Scat (Subtype.val '' (h '' A)) := by
  let A₁ := {a ∈ A | (h a : C) = f a}
  let A₂ := {a ∈ A | (a : C) = g (h a)}
  have h1 : Scat (Subtype.val '' (h '' A₁)) := by
    have : (Subtype.val '' (h '' A₁) : Set C) = f '' A₁ := by
      rw [image_image]
      exact image_congr fun a ha ↦ ha.2
    rw [this]
    exact (hA.mono (image_mono (sep_subset _ _))).transfer IsEmbedding.subtypeVal hf
  have h2 : Scat (Subtype.val '' (h '' A₂)) := by
    have : (g '' (h '' A₂) : Set C) = Subtype.val '' A₂ := by
      rw [image_image]
      exact image_congr fun a ha ↦ ha.2.symm
    exact Scat.transfer hg IsEmbedding.subtypeVal
      (this ▸ hA.mono (image_mono (sep_subset _ _)))
  refine (h1.union h2).mono ?_
  rw [← image_union, ← image_union]
  refine image_mono (image_mono fun a ha ↦ ?_)
  exact (hR a).imp (fun h ↦ ⟨ha, h⟩) fun h ↦ ⟨ha, h⟩

/-- A pair of embeddings gives a bijection preserving scattered sets in both directions. -/
theorem exists_equiv {D E : Set C} {f : D → C} (hf : IsEmbedding f) (hfE : ∀ x, f x ∈ E)
    {g : E → C} (hg : IsEmbedding g) (hgD : ∀ x, g x ∈ D) :
    ∃ h : D ≃ E, (∀ A : Set D, Scat (Subtype.val '' A) → Scat (Subtype.val '' (h '' A))) ∧
      ∀ B : Set E, Scat (Subtype.val '' B) → Scat (Subtype.val '' (h.symm '' B)) := by
  obtain ⟨h, hb, hR⟩ := Function.Embedding.schroeder_bernstein_of_rel
    (f := fun x : D ↦ (⟨f x, hfE x⟩ : E)) (g := fun x : E ↦ (⟨g x, hgD x⟩ : D))
    (fun x y hxy ↦ hf.injective (congrArg Subtype.val hxy))
    (fun x y hxy ↦ hg.injective (congrArg Subtype.val hxy))
    (fun a b ↦ (b : C) = f a ∨ (a : C) = g b) (fun _ ↦ Or.inl rfl) fun _ ↦ Or.inr rfl
  let e := Equiv.ofBijective h hb
  refine ⟨e, fun A hA ↦ image_of_rel hf hg e hR hA, fun B hB ↦
    image_of_rel hg hf e.symm (fun b ↦ ?_) hB⟩
  have := hR (e.symm b)
  rw [show h (e.symm b) = b from e.apply_symm_apply b] at this
  exact this.symm

/-- A bijection of the Cantor set which maps one countable nonscattered set onto another and
preserves scattered sets in both directions. -/
theorem exists_perm {D E : Set C} (hD : D.Countable) (hDs : ¬ Scat D) (hE : E.Countable)
    (hEs : ¬ Scat E) : ∃ h : C ≃ C, h '' D = E ∧ (∀ A, Scat A → Scat (h '' A)) ∧
      ∀ A, Scat A → Scat (h.symm '' A) := by
  classical
  have hne {D : Set C} (hDs : ¬ Scat D) : D.Nonempty := by
    by_contra h
    exact hDs (not_nonempty_iff_eq_empty.1 h ▸ scat_empty)
  obtain ⟨f, hf, hfE⟩ := exists_embedding hD (hne hDs) hE hEs
  obtain ⟨g, hg, hgD⟩ := exists_embedding hE (hne hEs) hD hDs
  obtain ⟨u, hu, hu'⟩ := exists_equiv hf hfE hg hgD
  obtain ⟨f', hf', hfE'⟩ := exists_embedding_compl hE
  obtain ⟨g', hg', hgD'⟩ := exists_embedding_compl hD
  obtain ⟨v, hv, hv'⟩ := exists_equiv (D := Dᶜ) (E := Eᶜ) (f := fun x ↦ f' x)
    (hf'.comp IsEmbedding.subtypeVal) (fun x ↦ hfE' x) (g := fun x ↦ g' x)
    (hg'.comp IsEmbedding.subtypeVal) fun x ↦ hgD' x
  let h : C ≃ C := (Equiv.Set.sumCompl D).symm.trans ((u.sumCongr v).trans (Equiv.Set.sumCompl E))
  have h1 (x : D) : h x = u x := by
    simp only [h, Equiv.trans_apply, Equiv.Set.sumCompl_symm_apply, Equiv.sumCongr_apply,
      Sum.map_inl, Equiv.Set.sumCompl_apply_inl]
  have h2 (x : (Dᶜ : Set C)) : h x = v x := by
    simp only [h, Equiv.trans_apply, Equiv.Set.sumCompl_symm_apply_compl, Equiv.sumCongr_apply,
      Sum.map_inr, Equiv.Set.sumCompl_apply_inr]
  have h1' (x : E) : h.symm x = u.symm x := by
    rw [Equiv.symm_apply_eq, h1, Equiv.apply_symm_apply]
  have h2' (x : (Eᶜ : Set C)) : h.symm x = v.symm x := by
    rw [Equiv.symm_apply_eq, h2, Equiv.apply_symm_apply]
  have key {D E : Set C} (h : C ≃ C) (u : D ≃ E) (v : (Dᶜ : Set C) ≃ (Eᶜ : Set C))
      (h1 : ∀ x : D, h x = u x) (h2 : ∀ x : (Dᶜ : Set C), h x = v x)
      (hu : ∀ A : Set D, Scat (Subtype.val '' A) → Scat (Subtype.val '' (u '' A)))
      (hv : ∀ A : Set (Dᶜ : Set C), Scat (Subtype.val '' A) → Scat (Subtype.val '' (v '' A)))
      (A : Set C) (hA : Scat A) : Scat (h '' A) := by
    refine ((hu (Subtype.val ⁻¹' A) (hA.mono (image_preimage_subset _ _))).union
      (hv (Subtype.val ⁻¹' A) (hA.mono (image_preimage_subset _ _)))).mono ?_
    rintro _ ⟨a, ha, rfl⟩
    by_cases haD : a ∈ D
    · exact Or.inl ⟨_, ⟨⟨a, haD⟩, ha, rfl⟩, (h1 ⟨a, haD⟩).symm⟩
    · exact Or.inr ⟨_, ⟨⟨a, haD⟩, ha, rfl⟩, (h2 ⟨a, haD⟩).symm⟩
  refine ⟨h, Subset.antisymm ?_ ?_, key h u v h1 h2 hu hv, key h.symm u.symm v.symm h1' h2' hu' hv'⟩
  · rintro _ ⟨x, hx, rfl⟩
    rw [h1 ⟨x, hx⟩]
    exact (u _).property
  · intro y hy
    refine ⟨u.symm ⟨y, hy⟩, (u.symm _).property, ?_⟩
    rw [h1, Equiv.apply_symm_apply]

end TopologyByExample.OpenProblems.Resolved.ScatteredIdeal
