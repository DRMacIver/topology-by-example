/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.GammaPairTower
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# Generic ultrafilters under the continuum hypothesis

A transfinite recursion along the countable ordinals gives, under the continuum hypothesis, a free
ultrafilter on the natural numbers that meets any given `𝔠` dense families of infinite sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.TowerRecursion

/-- Recursion along a well-founded order with a requirement at every stage. -/
theorem exists_transfinite {ι β : Type*} [Preorder ι] [WellFoundedLT ι] [Nonempty β]
    (R : (a : ι) → (Iio a → β) → β → Prop)
    (h : ∀ a (prev : Iio a → β),
      (∀ b : Iio a, R b.val (fun c ↦ prev ⟨c.val, c.property.trans b.property⟩) (prev b)) →
        ∃ y, R a prev y) :
    ∃ f : ι → β, ∀ a, R a (fun b ↦ f b.val) (f a) := by
  classical
  have step (a : ι) (prev : ∀ b, b < a → β) :
      ∃ y, (∃ z, R a (fun b ↦ prev b.val b.property) z) →
        R a (fun b ↦ prev b.val b.property) y := by
    by_cases hz : ∃ z, R a (fun b ↦ prev b.val b.property) z
    · exact hz.imp fun z hz _ ↦ hz
    · exact ⟨Classical.arbitrary β, fun hc ↦ (hz hc).elim⟩
  let f : ι → β := wellFounded_lt.fix fun a prev ↦ (step a prev).choose
  have hf (a : ι) : f a = (step a fun b _ ↦ f b).choose := wellFounded_lt.fix_eq _ a
  refine ⟨f, fun a ↦ ?_⟩
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rw [hf a]
    exact (step a fun b _ ↦ f b).choose_spec (h a (fun b ↦ f b.val) fun b ↦ ih b b.property)

/-- Recursion along a well-order for a property `P a f` that depends only on the values of `f` up to
`a`: if the value at `a` can always be adjusted, then all requirements can be met. -/
theorem exists_recursion {ι β : Type*} [LinearOrder ι] [WellFoundedLT ι] [Nonempty β]
    (P : ι → (ι → β) → Prop) (hP : ∀ a f g, (∀ b ≤ a, f b = g b) → P a f → P a g)
    (h : ∀ a f, (∀ b < a, P b f) → ∃ y, P a (Function.update f a y)) : ∃ f, ∀ a, P a f := by
  classical
  let ext (a : ι) (prev : Iio a → β) (y : β) (c : ι) : β := if h : c < a then prev ⟨c, h⟩ else y
  have hext (a : ι) (prev : Iio a → β) (y : β) (c : ι) (h : c < a) :
      ext a prev y c = prev ⟨c, h⟩ := dite_eq_left h
  have hself (a : ι) (prev : Iio a → β) (y : β) : ext a prev y a = y := dite_eq_right (lt_irrefl a)
  obtain ⟨f, hf⟩ := exists_transfinite (fun a prev y ↦ P a (ext a prev y)) fun a prev hprev ↦ by
    obtain ⟨y, hy⟩ := h a (ext a prev (Classical.arbitrary β)) fun b hb ↦ by
      refine hP b _ _ (fun c hc ↦ ?_) (hprev ⟨b, hb⟩)
      rw [hext a _ _ c (hc.trans_lt hb)]
      rcases hc.eq_or_lt with hcb | hcb
      · subst hcb
        exact hself c (fun d ↦ prev ⟨d.val, d.property.trans hb⟩) (prev ⟨c, hb⟩)
      · exact hext b (fun d ↦ prev ⟨d.val, d.property.trans hb⟩) (prev ⟨b, hb⟩) c hcb
    refine ⟨y, hP a _ _ (fun c hc ↦ ?_) hy⟩
    rcases hc.eq_or_lt with hca | hca
    · subst hca
      rw [Function.update_self]
      exact (hself _ _ _).symm
    · rw [Function.update_of_ne hca.ne, hext a _ _ c hca, hext a _ _ c hca]
  refine ⟨f, fun a ↦ hP a _ _ (fun c hc ↦ ?_) (hf a)⟩
  rcases hc.eq_or_lt with hca | hca
  · subst hca
    exact hself c (fun b ↦ f b.val) (f c)
  · exact hext a (fun b ↦ f b.val) (f a) c hca

/-- A countable family of infinite sets that is a chain modulo finite sets has an infinite
pseudointersection. -/
theorem exists_pseudointersection {ι : Type*} [Countable ι] (B : ι → Set ℕ)
    (hB : ∀ i, (B i).Infinite) (hc : ∀ i j, (B i \ B j).Finite ∨ (B j \ B i).Finite) :
    ∃ A : Set ℕ, A.Infinite ∧ ∀ i, (A \ B i).Finite := by
  rcases isEmpty_or_nonempty ι with he | he
  · exact ⟨univ, infinite_univ, fun i ↦ isEmptyElim i⟩
  have hmono {i j : ι} (h : (B i \ B j).Finite) :
      (atTop : Filter ℕ) ⊓ 𝓟 (B i) ≤ atTop ⊓ 𝓟 (B j) := by
    refine le_inf inf_le_left (le_principal_iff.mpr (mem_inf_principal.mpr ?_))
    filter_upwards [Nat.cofinite_eq_atTop ▸ h.compl_mem_cofinite] with n hn hi
    by_contra hj
    exact hn ⟨hi, hj⟩
  have hdir : Directed (· ≥ ·) fun i ↦ (atTop : Filter ℕ) ⊓ 𝓟 (B i) := fun i j ↦
    (hc i j).elim (fun h ↦ ⟨i, le_rfl, hmono h⟩) fun h ↦ ⟨j, hmono h, le_rfl⟩
  have hne : (⨅ i, (atTop : Filter ℕ) ⊓ 𝓟 (B i)).NeBot := iInf_neBot_of_directed hdir fun i ↦ by
    rw [← frequently_mem_iff_neBot]
    exact Nat.frequently_atTop_iff_infinite.mpr (hB i)
  obtain ⟨x, hx⟩ := (⨅ i, (atTop : Filter ℕ) ⊓ 𝓟 (B i)).exists_seq_tendsto
  have hxc : Tendsto x atTop atTop := hx.mono_right ((iInf_le _ he.some).trans inf_le_left)
  refine ⟨range x, ?_, fun i ↦ ?_⟩
  · refine infinite_of_not_bddAbove fun ⟨N, hN⟩ ↦ ?_
    obtain ⟨n, hn⟩ := (hxc.eventually_gt_atTop N).exists
    exact absurd (hN (mem_range_self n)) (not_le.mpr hn)
  have hle : (⨅ i, (atTop : Filter ℕ) ⊓ 𝓟 (B i)) ≤ 𝓟 (B i) :=
    (iInf_le (fun i ↦ (atTop : Filter ℕ) ⊓ 𝓟 (B i)) i).trans inf_le_right
  have h1 : ∀ᶠ n in atTop, x n ∈ B i := hx.eventually (hle (mem_principal_self (B i)))
  rw [← Nat.cofinite_eq_atTop] at h1
  refine (Finite.image x h1).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, hn, rfl⟩

/-- Under CH any nonempty family of size at most the continuum
can be enumerated by the countable ordinals with repetition. -/
theorem exists_enumeration (hCH : continuum.{0} = aleph 1) {ι : Type} [Nonempty ι]
    (hι : #ι ≤ continuum) : ∃ f : OmegaOne → ι, Function.Surjective f := by
  have h : #ι ≤ #OmegaOne := by
    rw [show #OmegaOne = aleph 1 by simp only [OmegaOne, mk_toType, Ordinal.card_omega]]
    exact hι.trans hCH.le
  obtain ⟨g⟩ := h
  exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩

/-- Under the continuum hypothesis there is a free ultrafilter that meets every member of a
family of at most `𝔠` dense collections of infinite sets of natural numbers. -/
theorem exists_generic_ultrafilter (hCH : continuum.{0} = aleph 1) {ι : Type} [Nonempty ι]
    (hι : #ι ≤ continuum) (D : ι → Set (Set ℕ))
    (hD : ∀ i (B : Set ℕ), B.Infinite → ∃ B' ⊆ B, B'.Infinite ∧ B' ∈ D i) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ cofinite ∧ ∀ i, ∃ B ∈ p, B ∈ D i := by
  classical
  obtain ⟨e, he⟩ := exists_enumeration hCH hι
  obtain ⟨B, hB⟩ := exists_transfinite
    (fun (a : OmegaOne) (prev : Iio a → Set ℕ) (y : Set ℕ) ↦
      y.Infinite ∧ y ∈ D (e a) ∧ ∀ b, (y \ prev b).Finite) fun a prev hprev ↦ by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    obtain ⟨A, hA, hAB⟩ := exists_pseudointersection prev (fun b ↦ (hprev b).1) fun b c ↦ by
      rcases lt_trichotomy b.val c.val with h | h | h
      · exact Or.inr ((hprev c).2.2 ⟨b.val, h⟩)
      · rw [Subtype.ext h]
        simp only [_root_.sdiff_self, bot_eq_empty, finite_empty, or_self]
      · exact Or.inl ((hprev b).2.2 ⟨c.val, h⟩)
    obtain ⟨A', hA', hinf, hmem⟩ := hD (e a) A hA
    exact ⟨A', hinf, hmem, fun b ↦ (hAB b).subset (sdiff_subset_sdiff_left hA')⟩
  have hmono {a b : OmegaOne} (hab : a ≤ b) :
      (cofinite : Filter ℕ) ⊓ 𝓟 (B b) ≤ cofinite ⊓ 𝓟 (B a) := by
    rcases hab.eq_or_lt with rfl | hab
    · exact le_rfl
    refine le_inf inf_le_left (le_principal_iff.mpr (mem_inf_principal.mpr ?_))
    filter_upwards [((hB b).2.2 ⟨a, hab⟩).compl_mem_cofinite] with n hn hi
    by_contra hj
    exact hn ⟨hi, hj⟩
  have hdir : Directed (· ≥ ·) fun a ↦ (cofinite : Filter ℕ) ⊓ 𝓟 (B a) := fun a b ↦
    (le_total a b).elim (fun h ↦ ⟨b, hmono h, le_rfl⟩) fun h ↦ ⟨a, le_rfl, hmono h⟩
  have hO : Nonempty OmegaOne := ⟨(he (Classical.arbitrary ι)).choose⟩
  have hne : (⨅ a, (cofinite : Filter ℕ) ⊓ 𝓟 (B a)).NeBot :=
    iInf_neBot_of_directed hdir fun a ↦ by
      rw [← frequently_mem_iff_neBot]
      exact frequently_cofinite_iff_infinite.mpr (hB a).1
  refine ⟨Ultrafilter.of (⨅ a, (cofinite : Filter ℕ) ⊓ 𝓟 (B a)),
    (Ultrafilter.of_le _).trans ((iInf_le _ hO.some).trans inf_le_left), fun i ↦ ?_⟩
  obtain ⟨a, rfl⟩ := he i
  have hle : (⨅ a, (cofinite : Filter ℕ) ⊓ 𝓟 (B a)) ≤ 𝓟 (B a) :=
    (iInf_le (fun a ↦ (cofinite : Filter ℕ) ⊓ 𝓟 (B a)) a).trans inf_le_right
  exact ⟨B a, ((Ultrafilter.of_le _).trans hle) (mem_principal_self (B a)), (hB a).2.1⟩

end TopologyByExample.TowerRecursion
