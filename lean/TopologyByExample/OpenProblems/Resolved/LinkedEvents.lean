/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import Mathlib.Probability.Distributions.Uniform
import Mathlib.Probability.ProductMeasure

/-!
# A measured poset with no countable linked cover

Take the positive measurable events of a product of more than continuum many fair coins,
ordered by inclusion. A linked family cannot force opposite values at any one coordinate.
Each pair of coordinates can be assigned opposite values on a positive event. Hence a
countable linked cover would distinguish all coordinates by subsets of the naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open MeasureTheory Set

namespace TopologyByExample.OpenProblems.Resolved.LinkedEvents

private abbrev Index := Set (Set ℕ)

private noncomputable def coin : Measure Bool := Measure.uniformOfFinset Finset.univ

private instance : IsProbabilityMeasure coin := by
  constructor
  rw [coin, Measure.uniformOfFinset_apply]
  simp [ENNReal.div_self]

private noncomputable def μ : Measure (Index → Bool) :=
  Measure.infinitePi fun _ ↦ coin

private instance : IsProbabilityMeasure μ := by
  unfold μ
  infer_instance

private abbrev Event := {s : Set (Index → Bool) // MeasurableSet s ∧ μ s ≠ 0}

private instance : Nonempty Event := ⟨⟨univ, MeasurableSet.univ, by simp⟩⟩

/-- Incompatible positive events have null intersection. -/
private theorem antichain (F : Finset Event)
    (h : ∀ p ∈ F, ∀ q ∈ F, p ≠ q → ¬ ∃ r : Event, r ≤ p ∧ r ≤ q) :
    (∑ p ∈ F, μ.real p.val) ≤ 1 := by
  have hd : Set.Pairwise (↑F) (fun p q : Event ↦ AEDisjoint μ p.val q.val) := by
    intro p hp q hq hpq
    by_contra hn
    exact h p hp q hq hpq
      ⟨⟨_, p.property.1.inter q.property.1, hn⟩, inter_subset_left, inter_subset_right⟩
  rw [← measureReal_biUnion_finset₀ (f := Subtype.val) hd
    (fun p _ ↦ p.property.1.nullMeasurableSet)]
  exact measureReal_le_one

/-- Two distinct coordinates have opposite values on some positive event. -/
private theorem distinguish {i j : Index} (h : i ≠ j) :
    ∃ p : Event, ∀ x ∈ p.val, x i = true ∧ x j = false := by
  classical
  let F : Finset Index := {i, j}
  let U (k : Index) : Set Bool := {decide (k = i)}
  have hm (k : Index) (_ : k ∈ F) : MeasurableSet (U k) := measurableSet_singleton _
  have hpos : μ (Set.pi F U) ≠ 0 := by
    rw [μ, Measure.infinitePi_pi _ hm]
    apply Finset.prod_ne_zero_iff.mpr
    intro k _
    simp [coin, U]
  refine ⟨⟨Set.pi F U, MeasurableSet.pi F.countable_toSet hm, hpos⟩, fun x hx ↦ ?_⟩
  exact ⟨by simpa [U] using hx i (by simp [F]), by simpa [U, h.symm] using hx j (by simp [F])⟩

/-- Recording the linked classes that force a positive bit would encode each coordinate. -/
private theorem no_cover (A : ℕ → Set Event) (hA : (⋃ n, A n) = univ)
    (h : ∀ n, ∀ p ∈ A n, ∀ q ∈ A n, ∃ r : Event, r ≤ p ∧ r ≤ q) : False := by
  let code (i : Index) : Set ℕ := {n | ∃ p ∈ A n, ∀ x ∈ p.val, x i = true}
  apply Function.cantor_injective code
  intro i j heq
  by_contra hij
  obtain ⟨p, hp⟩ := distinguish hij
  obtain ⟨n, hn⟩ := mem_iUnion.mp (hA.symm ▸ mem_univ p : p ∈ ⋃ n, A n)
  have hni : n ∈ code i := ⟨p, hn, fun x hx ↦ (hp x hx).1⟩
  obtain ⟨q, hq, hqj⟩ := show n ∈ code j from heq ▸ hni
  obtain ⟨r, hrp, hrq⟩ := h n p hn q hq
  obtain ⟨x, hx⟩ := nonempty_of_measure_ne_zero r.property.2
  exact Bool.false_ne_true ((hp x (hrp hx)).2.symm.trans (hqj x (hrq hx)))

/-- TBE-OP-1248 fails already for linked pairs, even for positive measurable events. -/
public theorem disproved :
    ¬ EncyclopediaAndHandbook.HornTarskiPositiveMeasureImpliesSigmaMLinked := by
  classical
  intro h
  have hm : EncyclopediaAndHandbook.HasStrictlyPositiveAntichainMeasure Event :=
    ⟨fun p ↦ μ.real p.val,
      fun p ↦ ENNReal.toReal_pos p.property.2 (measure_ne_top _ _),
      fun _ _ hpq ↦ measureReal_mono hpq, antichain⟩
  obtain ⟨A, hA, hl⟩ := h Event hm 2 le_rfl
  apply no_cover A hA
  intro n p hp q hq
  obtain ⟨r, hr⟩ := hl n {p, q} (by simp [insert_subset_iff, hp, hq])
    ((Finset.card_insert_le _ _).trans (by simp))
  exact ⟨r, hr p (by simp), hr q (by simp)⟩

end TopologyByExample.OpenProblems.Resolved.LinkedEvents
