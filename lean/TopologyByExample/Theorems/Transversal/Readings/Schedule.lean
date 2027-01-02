/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Readings.Lists
import all TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.TinyBundle047

/-!
# Combining the three roles of a test

Each graph monitors a labelled array, catches a prescribed height
function and has a geometric bound on every earlier small array.
Only the last task uses the size of an initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter MeasureTheory
open scoped ENNReal

namespace TopologyByExample.Alpha.Transversal.Readings

open Forcing PartitionTight FairBits OldReals

open Cardinal hiding univ
open CardinalCharacteristics

variable {D : Set (Set ℕ)}

/-- All the tests for the grid, indexed in order of construction. -/
structure Schedule (D : Set (Set ℕ)) where
  /-- The graphs. -/
  T : BoundingIndex → Test D
  /-- Each old array has a test. -/
  monitors : ∀ U, Coded D U → ∃ a, Monitors (T a) U
  /-- Each proposed height is met. -/
  high : ∀ f : ℕ → ℕ, ∃ a, ∀ i, f ((T a).t i).1 ≤ ((T a).t i).2
  /-- Every small old array becomes cheap along every later graph. -/
  late : ∀ E, Coded D E → Small E → ∃ a, ∀ b > a,
    ∀ᶠ i in atTop, bits (E ((T b).t i)) ≤ 2⁻¹ ^ i

private theorem cutoffs {E : ℕ × ℕ → Set Stream} (h : Small E) :
    ∃ f g : ℕ → ℕ, ∀ i n m, f i ≤ n → g (Nat.pair i n) ≤ m →
      bits (E (n, m)) ≤ 2⁻¹ ^ i := by
  choose f hf using fun i ↦ eventually_atTop.mp (h i)
  have e (p : ℕ) : ∃ l, ∀ m ≥ l, f p.unpair.1 ≤ p.unpair.2 →
      bits (E (p.unpair.2, m)) ≤ 2⁻¹ ^ p.unpair.1 := by
    by_cases h : f p.unpair.1 ≤ p.unpair.2
    · obtain ⟨l, hl⟩ := eventually_atTop.mp (hf _ _ h)
      exact ⟨l, fun m hm _ ↦ hl m hm⟩
    exact ⟨0, fun _ _ h' ↦ (h h').elim⟩
  choose g hg using e
  exact ⟨f, g, fun i n m hn hm ↦ by simpa using hg (Nat.pair i n) m hm (by simpa using hn)⟩

private theorem old_bound (hD : ArithClosed D) (hd : Dominates D) (a : BoundingIndex)
    (f : BoundingIndex → ℕ → ℕ) (k : ℕ → ℕ) :
    ∃ g, Ar D (Graph g) ∧ (∀ n, k n ≤ g n) ∧ ∀ b < a, ∀ᶠ n in atTop, f b n ≤ g n := by
  obtain ⟨u, -, hku, hu⟩ := BoundingScale.exists_next a (fun i ↦ f i.val) k
  obtain ⟨g, hg, hug⟩ := hd.pointwise hD u
  exact ⟨g, hg, fun n ↦ (hku n).trans (hug n), fun b hb ↦
    (hu ⟨b, hb⟩).mono fun n hn ↦ hn.le.trans (hug n)⟩

/-- The three roles can be assigned simultaneously. -/
theorem schedule (hD : ArithClosed D) (hd : Dominates D) (hc : boundingNumber = 𝔠) :
    Nonempty (Schedule D) := by
  obtain ⟨U, hu, hU⟩ := coded_list (ι := Label) hD hc (fun _ ↦ True) trivial
  obtain ⟨E, he, hE⟩ := coded_list hD hc Small (by simp [Small])
  choose f g hfg using fun a ↦ cutoffs (he a).2
  obtain ⟨v⟩ : Nonempty (BoundingIndex ≃ (ℕ → ℕ)) :=
    Cardinal.eq.mp (by rw [cardinal_boundingIndex, hc, mk_arrow, lift_id, mk_nat,
      aleph0_power_aleph0])
  have ex (a : BoundingIndex) : ∃ T : Test D, Monitors T (U a) ∧
      (∀ i, v a (T.t i).1 ≤ (T.t i).2) ∧
      ∀ b < a, ∀ᶠ i in atTop, bits (E b (T.t i)) ≤ 2⁻¹ ^ i := by
    obtain ⟨u, hu', -, hu₁⟩ := old_bound hD hd a f (fun _ ↦ 0)
    obtain ⟨w, hw, hw₀, hw₁⟩ := old_bound hD hd a g (fun p ↦ v a p.unpair.2)
    obtain ⟨T, ht, h⟩ := monitor hD (hu a).1 hu' hw
    refine ⟨T, ht, fun i ↦ ?_, fun b hb ↦ ?_⟩
    · exact le_trans (by simpa using hw₀ (Nat.pair i (T.t i).1)) (h i).2
    obtain ⟨N, hn⟩ := eventually_atTop.mp (hw₁ b hb)
    filter_upwards [eventually_ge_atTop N, hu₁ b hb] with i hi hi'
    exact hfg b i _ _ (hi'.trans (h i).1)
      ((hn _ (hi.trans (Nat.left_le_pair _ _))).trans (h i).2)
  choose T ht hv hl using ex
  refine ⟨⟨T, fun V h ↦ ?_, fun k ↦ ?_, fun A h hs ↦ ?_⟩⟩
  · obtain ⟨a, rfl⟩ := hU V h trivial
    exact ⟨a, ht a⟩
  · obtain ⟨a, rfl⟩ := v.surjective k
    exact ⟨a, hv a⟩
  obtain ⟨a, rfl⟩ := hE A h hs
  exact ⟨a, fun b hb ↦ hl b a hb⟩

end TopologyByExample.Alpha.Transversal.Readings
