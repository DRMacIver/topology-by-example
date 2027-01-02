/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Readings.Schedule
public import TopologyByExample.Theorems.Transversal.Readings.Reading
public import TopologyByExample.Theorems.Transversal.Readings.Selector

/-!
# Capturing disjoint rows by a small name

Use old bounds twice, first to bound the label of each point and
then to exclude all late hits of each individual row on its monitor.
The odd digits now select infinitely many whole rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter MeasureTheory
open scoped ENNReal

namespace TopologyByExample.Alpha.Transversal.Readings

open Forcing PartitionTight FairBits OldReals

open CardinalCharacteristics

variable {D : Set (Set ℕ)} {s : ℕ → Set (ℕ × ℕ)}

theorem Test.injective (T : Test D) : Injective T.t :=
  fun _ _ e ↦ T.strict.injective (congrArg Prod.fst e)

private theorem bound_labels (hD : ArithClosed D) (hd : Dominates D)
    (hp : Pairwise (Disjoint on s)) :
    ∃ g : ℕ × ℕ → ℕ, Ar D (Graph g) ∧ ∀ r d, d ∈ s r → r ≤ g d := by
  have hb (d) : ∃ R : ℕ, ∀ r, d ∈ s r → r ≤ R := by
    by_cases he : ∃ r, d ∈ s r
    · obtain ⟨R, hR⟩ := he
      exact ⟨R, fun r h ↦ le_of_eq (Classical.byContradiction fun hn ↦
        disjoint_left.mp (hp hn) h hR)⟩
    exact ⟨0, fun r hr ↦ (he ⟨r, hr⟩).elim⟩
  choose f hf using hb
  obtain ⟨g, hg, h⟩ := hd.pointwise hD (fun n ↦ f n.unpair)
  refine ⟨fun d ↦ g (Nat.pair d.1 d.2), ?_, fun r d hr ↦ (hf d r hr).trans ?_⟩
  · exact hg.comp hD (f := fun p : (ℕ × ℕ) × ℕ ↦ (Nat.pair p.1.1 p.1.2, p.2))
      (by arith hD [Primrec₂.natPair])
  simpa using h (Nat.pair d.1 d.2)

private theorem bound_indices (hD : ArithClosed D) (hd : Dominates D) (T : Test D)
    (hs : ∀ r, (s r ∩ range T.t).Finite) :
    ∃ g : ℕ → ℕ, Ar D (Graph g) ∧ ∀ r i, g r ≤ i → T.t i ∉ s r := by
  have h (r) : ∀ᶠ i in atTop, T.t i ∉ s r := by
    rw [← Nat.cofinite_eq_atTop]
    exact ((hs r).preimage T.injective.injOn).eventually_cofinite_notMem.mono
      fun i hi he ↦ hi ⟨he, mem_range_self i⟩
  choose f hf using fun r ↦ eventually_atTop.mp (h r)
  obtain ⟨g, hg, hf'⟩ := hd.pointwise hD f
  exact ⟨g, hg, fun r i hi ↦ hf r i ((hf' r).trans hi)⟩

/-- The selected union passes all sufficiently late tests. -/
theorem Schedule.combine (S : Schedule D) (hD : ArithClosed D) (hd : Dominates D)
    (hr : Reads D univ) (hp : Pairwise (Disjoint on s))
    (hs : ∀ r a, (s r ∩ range (S.T a).t).Finite) :
    ∃ L : Set ℕ, L.Infinite ∧ ∃ a, ∀ b > a,
      ((⋃ r ∈ L, s r) ∩ range (S.T b).t).Finite := by
  obtain ⟨z, U, hz, hu, he, hp', hu'⟩ := disjoint_reading hD hr s hp
  obtain ⟨a, ha⟩ := S.monitors U hu
  obtain ⟨g, hg, h⟩ := bound_indices hD hd (S.T a) (s := s) (fun r ↦ hs r a)
  obtain ⟨f, hf, hf'⟩ := bound_labels hD hd hp
  have hc := coded_restricted (T := S.T a) hD hu hg
  have hdis (d) : Pairwise (Disjoint on fun r ↦ restricted (S.T a) U g (r, d)) :=
    fun _ _ hn ↦ (hp' d hn).mono inter_subset_left inter_subset_left
  obtain ⟨E, hcE, hsE, L, hl, hm⟩ := select hD hc (even_restricted he) hdis
    (small_restricted hu ha g) hf z
  obtain ⟨b, hb⟩ := S.late E hcE hsE
  refine ⟨L, hl, b, fun c hc ↦ ?_⟩
  refine ((hcE.avoids hD hz _ (hb c hc)).image (S.T c).t).subset ?_
  rintro _ ⟨hy, i, rfl⟩
  obtain ⟨r, hL, hi⟩ := mem_iUnion₂.mp hy
  refine ⟨i, hm r hL _ (hf' _ _ hi) ⟨(hu' _ _).mp hi, ?_⟩, rfl⟩
  rintro _ ⟨j, hj, rfl⟩ hmem
  exact h r j hj.1 ((hu' _ _).mpr hmem)

end TopologyByExample.Alpha.Transversal.Readings
