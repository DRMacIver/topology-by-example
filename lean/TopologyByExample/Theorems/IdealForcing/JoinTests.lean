/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealForcing.JoinRepresentation
import TopologyByExample.Theorems.SplittingCategory

/-!
# Two tests for idealized forcing

Positive singletons give particularly simple factors. A map to Baire
space witnessing nonmeagreness on all positive conditions witnesses
both failure of bounding and the addition of a splitting real.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.IdealForcing

open CardinalCharacteristics Representation

variable {Z : Type} [TopologicalSpace Z] {I : Set (Set Z)}

/-- The three hypotheses on a factor in the non-splitting question. -/
@[expose] def ProperBoundingNonSplitting (Z : Type) [TopologicalSpace Z] (I : Set (Set Z)) :
    Prop := IsProperIdealForcing Z I ∧ IsBoundingIdealForcing Z I ∧ AddsNoSplitting Z I

/-- If every positive Borel set contains a positive singleton, passing
to one of these singletons suffices for each of the three tests. -/
theorem of_dense_points [T1Space Z] (hi : IsSigmaIdealOn I) (hd : DensePoints I) :
    ProperBoundingNonSplitting Z I := by
  let := borel Z
  have : BorelSpace Z := ⟨rfl⟩
  refine ⟨?_, ?_, ?_⟩
  · let P := IdealPoset Z I
    choose pt hpt hm using fun p : P ↦ hd p.val p.property.1 p.property.2
    let a (p : P) : P :=
      ⟨{pt p}, borel_iff.mpr (measurableSet_singleton _), hm p⟩
    have le {p q : P} (h : p.val ⊆ q.val) : IdealLe p q :=
      hi.2.2.1 _ _ hi.1 fun _ hx ↦ hx.2 (h hx.1)
    have ha (p q : P) (h : IdealLe q (a p)) : IdealLe (a p) q := by
      have he : pt q = pt p := by
        by_contra hn
        exact hm q (hi.2.2.1 _ _ h (singleton_subset_iff.mpr ⟨hpt q, hn⟩))
      exact le (singleton_subset_iff.mpr (he ▸ hpt q))
    intro D hD
    let F : List (P ⊕ Set P) → P ⊕ Set P
      | [.inl p] => .inl (a p)
      | _ => .inr ∅
    refine ⟨F, fun M _ hM p hpM ↦ ⟨a p, le (singleton_subset_iff.mpr (hpt p)), ?_⟩⟩
    intro d hd' _ r hr
    obtain ⟨q, hq, hle⟩ := (hD d hd').1 (a p)
    have hm' : Sum.inl (a p) ∈ M := hM [.inl p] (by simpa)
    exact ⟨a p, (hD d hd').2 _ hq _ (ha p q hle), hm', r, le Subset.rfl, hr⟩
  · intro B hb hp f _
    obtain ⟨x, hx, hxb⟩ := hd B hb hp
    refine ⟨{x}, borel_iff.mpr (measurableSet_singleton x), singleton_subset_iff.mpr hx,
      hxb, f x, ?_⟩
    rintro _ rfl _
    exact le_rfl
  · intro B hb hp f _
    obtain ⟨x, hx, hxb⟩ := hd B hb hp
    by_cases h : (f x).Finite
    · refine ⟨univ, infinite_univ, {x}, borel_iff.mpr (measurableSet_singleton x),
        singleton_subset_iff.mpr hx, hxb, ?_⟩
      rintro _ rfl
      exact .inl (h.subset inter_subset_right)
    refine ⟨f x, h, {x}, borel_iff.mpr (measurableSet_singleton x), singleton_subset_iff.mpr hx,
      hxb, ?_⟩
    rintro _ rfl
    exact .inr (by simp)

/-- A pointwise bounded family of natural-valued sequences is meagre. -/
theorem bounded_meagre {E : Set (ℕ → ℕ)} (g : ℕ → ℕ) (h : ∀ x ∈ E, ∀ n, x n ≤ g n) :
    IsMeagre E := by
  apply (isNowhereDense_omit_on_infinite infinite_univ (fun n ↦ g n + 1) 0).isMeagre.mono
  exact fun x hx n _ _ ↦ (Nat.lt_succ_of_le (h x hx n)).ne

/-- On any quotient where positive conditions have nonmeagre projection
to Baire space, the projection and its zero sets witness both failures. -/
theorem failure_of_nonmeagre_projection (hp : univ ∉ I) {π : Z → (ℕ → ℕ)}
    (hπ : Continuous π)
    (large : ∀ E : Set Z, IsBorelSet E → E ∉ I → ¬ IsMeagre (π '' E)) :
    ¬IsBoundingIdealForcing Z I ∧ ¬AddsNoSplitting Z I := by
  let := borel Z
  have : BorelSpace Z := ⟨rfl⟩
  have hb (n k : ℕ) : IsBorelSet {z | π z n = k} :=
    borel_iff.mpr (isClosed_eq ((continuous_apply n).comp hπ) continuous_const).measurableSet
  constructor
  · intro hw
    obtain ⟨E, he, _, hp', g, hg⟩ := hw univ (borel_iff.mpr MeasurableSet.univ) hp π hb
    apply large E he hp'
    apply bounded_meagre g
    rintro _ ⟨z, hz, rfl⟩
    exact hg z hz
  intro hw
  obtain ⟨A, ha, E, he, _, hp', hg⟩ :=
    hw univ (borel_iff.mpr MeasurableSet.univ) hp (fun z ↦ {n | π z n = 0}) (fun n ↦ hb n 0)
  obtain ⟨_, ⟨_, ⟨z, hz, rfl⟩, rfl⟩, hs, ht⟩ :=
    isSplitting_of_not_isMeagre (large E he hp') A ha
  exact (hg z hz).elim hs ht

end TopologyByExample.IdealForcing
