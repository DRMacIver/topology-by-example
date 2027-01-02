/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPairedFour
public import TopologyByExample.Theorems.AlphaAnalyticTests
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Sequence convergence on a countable support

The range has to converge as a set. In addition, a value omitted by some
neighbourhood may occur only finitely often. The latter constraint is
Borel, without any assumptions on the space or on the enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- Sequences of indices giving convergence to x. -/
@[expose] def convergentSequences (x : X) (f : ℕ → X) : Set (ℕ → ℕ) :=
  {u | Tendsto (f ∘ u) atTop (𝓝 x)}

/-- Values omitted by a neighbourhood have finite fibres in the sequence. -/
def finiteVisits (x : X) (f : ℕ → X) : Set (ℕ → ℕ) :=
  {u | ∀ i, ∀ᶠ n in atTop, f (u n) = f i → ∀ U ∈ 𝓝 x, f i ∈ U}

/-- Passing from sets to sequences only adds a condition on repeated values. -/
theorem convergentSequences_eq (x : X) (f : ℕ → X) :
    convergentSequences x f = {u | Converges x (range (f ∘ u))} ∩ finiteVisits x f := by
  ext u
  constructor
  · intro h
    have ht : Tendsto (f ∘ u) atTop (𝓝 x) := h
    refine ⟨converges_range_of_tendsto ht, fun i ↦ ?_⟩
    by_cases hi : ∀ U ∈ 𝓝 x, f i ∈ U
    · exact Eventually.of_forall fun _ _ ↦ hi
    push Not at hi
    obtain ⟨U, hu, hi⟩ := hi
    filter_upwards [ht.eventually hu] with n hn he
    exact (hi (he ▸ (show f (u n) ∈ U from hn))).elim
  rintro ⟨hr, hv⟩
  refine tendsto_def.mpr fun U hu ↦ ?_
  have he : ∀ᶠ n in atTop, ∀ z ∈ range (f ∘ u) \ U, f (u n) ≠ z := by
    refine (eventually_all_finite (hr U hu)).mpr ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    exact (hv (u m)).mono fun _ h he ↦ hm (h he U hu)
  exact he.mono fun n hn ↦ by_contra fun h ↦ hn _ ⟨mem_range_self n, h⟩ rfl

/-- The repetition condition is Fσδ. -/
theorem measurableSet_finiteVisits (x : X) (f : ℕ → X) :
    MeasurableSet (finiteVisits x f) := by
  let S (i k n : ℕ) := {m | k ≤ n → f m = f i → ∀ U ∈ 𝓝 x, f i ∈ U}
  have he : finiteVisits x f =
      ⋂ i, ⋃ k, ⋂ n, (fun u : ℕ → ℕ ↦ u n) ⁻¹' (S i k n) := by
    ext u
    simp only [finiteVisits, mem_ofPred_eq, eventually_atTop, mem_iInter, mem_iUnion,
      mem_preimage, S]
  rw [he]
  exact MeasurableSet.iInter fun i ↦ MeasurableSet.iUnion fun k ↦ MeasurableSet.iInter fun n ↦
    ((isClosed_discrete (S i k n)).preimage (continuous_apply n)).measurableSet

namespace Tests

/-- Binary intersections of analytic sets. -/
theorem analytic_inter {Y : Type*} [TopologicalSpace Y] [T2Space Y] {A B : Set Y}
    (ha : AnalyticSet A) (hb : AnalyticSet B) : AnalyticSet (A ∩ B) := by
  let S : Bool → Set Y := fun b ↦ if b then A else B
  rw [show A ∩ B = ⋂ b, S b from by ext; simp [S, and_comm]]
  exact AnalyticSet.iInter fun b ↦ by cases b <;> assumption

/-- Binary unions of analytic sets. -/
theorem analytic_union {Y : Type*} [TopologicalSpace Y] {A B : Set Y}
    (ha : AnalyticSet A) (hb : AnalyticSet B) : AnalyticSet (A ∪ B) := by
  let S : Bool → Set Y := fun b ↦ if b then A else B
  rw [show A ∪ B = ⋃ b, S b from by ext; simp [S, or_comm]]
  exact AnalyticSet.iUnion fun b ↦ by cases b <;> assumption

end Tests

/-- An analytic range condition transfers to sequences of indices. -/
theorem analytic_sequences_of_range {x : X} {f : ℕ → X}
    (h : AnalyticSet {u : ℕ → ℕ | Converges x (range (f ∘ u))}) :
    AnalyticSet (convergentSequences x f) := by
  rw [convergentSequences_eq]
  exact Tests.analytic_inter h (measurableSet_finiteVisits x f).analyticSet

/-- The same transfer works for a coanalytic range condition. -/
theorem analytic_compl_sequences_of_range {x : X} {f : ℕ → X}
    (h : AnalyticSet {u : ℕ → ℕ | ¬ Converges x (range (f ∘ u))}) :
    AnalyticSet (convergentSequences x f)ᶜ := by
  rw [convergentSequences_eq, compl_inter]
  exact Tests.analytic_union h (measurableSet_finiteVisits x f).compl.analyticSet

end TopologyByExample.Alpha
