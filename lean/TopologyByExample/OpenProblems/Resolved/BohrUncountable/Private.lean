/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrUncountable.Boxes

/-!
# Private coordinates

The additional group in the target is countable, as is the set of
possible restrictions of Boolean vectors to finitely many coordinates.
Injectivity leaves uncountably many vectors with a change outside the
root. Such a change is invisible on all the other summands.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrUncountable

open BohrEmbedding

variable {A D I G : Type} [AddCommGroup D] {f : D → Two I} {g : D → G}

/-- Each summand changes its own coordinate, and all other summands
lie in a subgroup where that coordinate is fixed. -/
structure Separate (f : D → Two I) (u : A → D) (t : A → I) (L : A → AddSubgroup D) :
    Prop where
  changes : ∀ i, f (u i) (t i) ≠ f 0 (t i)
  other : ∀ i j, i ≠ j → u j ∈ L i
  fixed : ∀ i x, x ∈ L i → f x (t i) = f 0 (t i)

theorem many_changes [Countable G] (hi : ∀ x y, f x = f y → g x = g y → x = y)
    {S : Set A} (hs : Uncountable S) (R : Finset I) {u : A → D} (hu : Injective u) :
    ∃ B ⊆ S, Uncountable B ∧ ∀ i ∈ B, ∃ k ∉ R, f (u i) k ≠ f 0 k := by
  classical
  let P (i) := ∃ k ∉ R, f (u i) k ≠ f 0 k
  obtain ⟨B, hbs, hb, a, ha⟩ := tagged hs (fun i ↦
    (g (u i), (fun k : R ↦ f (u i) k), decide (P i)))
  refine ⟨B, hbs, hb, fun i hiB ↦ ?_⟩
  obtain ⟨j, hj⟩ := exists_ne (⟨i, hiB⟩ : B)
  obtain ⟨hg, h⟩ := Prod.mk.inj ((ha i hiB).trans (ha j j.property).symm)
  obtain ⟨he, hp⟩ := Prod.mk.inj h
  change P i
  by_contra hn
  have hn' : ¬ P j := by simpa only [decide_eq_true_eq] using
    (show ¬ decide (P j) = true from by rw [← hp]; simpa using hn)
  refine hj (Subtype.ext (hu (hi _ _ ?_ hg)).symm)
  ext k
  by_cases hk : k ∈ R
  · exact congrFun he (⟨k, hk⟩ : R)
  have e₁ : f (u i) k = f 0 k := by_contra fun h ↦ hn ⟨k, hk, h⟩
  have e₂ : f (u j) k = f 0 k := by_contra fun h ↦ hn' ⟨k, hk, h⟩
  exact e₁.trans e₂.symm

theorem separate [Uncountable A] [Countable G] (hD : ∀ x : D, 4 • x = 0) (hf : Matches f)
    (hi : ∀ x y, f x = f y → g x = g y → x = y) {v : A → D} (hv : Injective v) :
    ∃ (B : Set A) (a : A) (t : B → I) (L : B → AddSubgroup D), Uncountable B ∧
      Separate f (fun i : B ↦ v i - v a) t L := by
  classical
  obtain ⟨S, T, R, hs, hR, hL⟩ := separation hD hf v
  let a := Classical.arbitrary S
  let u (i) := v i - v a
  obtain ⟨B, hbs, hb, h⟩ := many_changes hi hs (R ∪ T a) (u := u)
    (fun _ _ he ↦ hv (sub_left_inj.mp he))
  choose t hout ht using fun i : B ↦ h i i.property
  choose L hL hfL using hL
  have hn (i : B) : t i ∉ R ∧ t i ∉ T a := by simpa using hout i
  have hin (i : B) : t i ∈ T i := by
    by_contra hi
    exact ht i (hfL _ _ (hL _ i (hbs i.property) a a.property hi (hn i).2))
  refine ⟨B, a, t, L ∘ t, hb, ht, fun i j hij ↦ ?_, fun i ↦ hfL (t i)⟩
  exact hL _ j (hbs j.property) a a.property
    (fun hm ↦ (hn i).1 (hR i (hbs i.property) j (hbs j.property)
      (fun e ↦ hij (Subtype.ext e)) _ (hin i) hm)) (hn i).2

end TopologyByExample.OpenProblems.Resolved.BohrUncountable
