/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Pieces
public import TopologyByExample.Forcing.RandomSouslin.RandomMeasure
import TopologyByExample.Forcing.ColumnModels.RandomDensity
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure

/-!
# Independent fair bits

The probability measure of a sequence of independent fair bits, and the probabilities of events
given by finitely many values or by initial segments.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FairBits

open MeasureTheory PartitionTight Filter

/-- A shorter initial segment is an initial segment of a longer one. -/
theorem take_seg {y : ℕ → Bool} {i l : ℕ} (h : i ≤ l) : (seg y l).take i = seg y i := by
  have := eq_seg (x := y) (k := l) (List.take_prefix i (seg y l))
  rwa [List.length_take, length_seg, min_eq_left h] at this

/-- Independent fair bits, one for each natural number. -/
def bits : Measure (ℕ → Bool) := Measure.infinitePi fun _ ↦ fairCoin

instance : IsProbabilityMeasure bits := by
  unfold bits
  infer_instance

/-- The points which extend the string. -/
def cyl (s : Str) : Set (ℕ → Bool) := {y | seg y s.length = s}

theorem mem_cyl {s : Str} {y : ℕ → Bool} : y ∈ cyl s ↔ seg y s.length = s := Iff.rfl

/-- The probability of prescribed values at finitely many places. -/
theorem bits_values (F : Finset ℕ) (v : ℕ → Bool) :
    bits.real {y | ∀ i ∈ F, y i = v i} = 2⁻¹ ^ F.card := by
  have h : {y : ℕ → Bool | ∀ i ∈ F, y i = v i} = Set.pi (F : Set ℕ) fun i ↦ {v i} := by
    ext y
    simp [Set.mem_pi]
  rw [h, measureReal_def, bits, Measure.infinitePi_pi _ fun _ _ ↦ (Set.toFinite _).measurableSet]
  simp [fairCoin_singleton]

theorem measurableSet_values (F : Finset ℕ) (v : ℕ → Bool) :
    MeasurableSet {y : ℕ → Bool | ∀ i ∈ F, y i = v i} := by
  have h : {y : ℕ → Bool | ∀ i ∈ F, y i = v i} = Set.pi (F : Set ℕ) fun i ↦ {v i} := by
    ext y
    simp [Set.mem_pi]
  exact h ▸ .pi F.countable_toSet fun _ _ ↦ (Set.toFinite _).measurableSet

private theorem cyl_eq (s : Str) :
    cyl s = {y | ∀ i ∈ Finset.range s.length, y i = s.getD i false} := by
  ext y
  simp only [cyl, Set.mem_ofPred_eq, Finset.mem_range]
  constructor
  · intro h i hi
    have := congrArg (fun t : Str ↦ t.getD i false) h
    simpa [seg, hi] using this
  · intro h
    refine List.ext_getElem (by simp) fun i h1 h2 ↦ ?_
    simpa [seg, h2] using h i h2

theorem measurableSet_cyl (s : Str) : MeasurableSet (cyl s) := cyl_eq s ▸ measurableSet_values _ _

/-- The probability of an initial segment. -/
theorem bits_cyl (s : Str) : bits.real (cyl s) = 2⁻¹ ^ s.length := by
  rw [cyl_eq, bits_values, Finset.card_range]

/-- The initial segments of a given length are measurable. -/
theorem measurableSet_seg (L : ℕ) (D : Str → Prop) : MeasurableSet {y | D (seg y L)} := by
  have h : {y : ℕ → Bool | D (seg y L)} = ⋃ s ∈ {s : Str | s.length = L ∧ D s}, cyl s := by
    ext y
    simp only [Set.mem_ofPred_eq, Set.mem_iUnion, cyl]
    exact ⟨fun h ↦ ⟨seg y L, ⟨by simp, h⟩, by simp⟩, fun ⟨s, ⟨hl, h⟩, hs⟩ ↦ by rwa [← hl, hs]⟩
  rw [h]
  exact .biUnion (Set.to_countable _) fun s _ ↦ measurableSet_cyl s

/-- The probability of an event given by a list of initial segments. -/
theorem bits_list {l : List Str} (hl : l.Nodup) {L : ℕ} (h : ∀ s ∈ l, s.length = L) :
    bits.real {y | seg y L ∈ l} = l.length / 2 ^ L := by
  classical
  have he : {y : ℕ → Bool | seg y L ∈ l} = ⋃ s ∈ l.toFinset, cyl s := by
    ext y
    simp only [Set.mem_ofPred_eq, Set.mem_iUnion, List.mem_toFinset, cyl, exists_prop]
    exact ⟨fun hy ↦ ⟨_, hy, by simp⟩, fun ⟨s, hs, hy⟩ ↦ by rw [h s hs] at hy; rwa [hy]⟩
  rw [he, measureReal_biUnion_finset (fun s hs t ht hst ↦ ?_) fun s _ ↦ measurableSet_cyl s]
  · rw [Finset.sum_congr rfl fun s hs ↦ (bits_cyl s).trans
      (by rw [h s (List.mem_toFinset.mp hs)]), Finset.sum_const,
      List.toFinset_card_of_nodup hl, nsmul_eq_mul, inv_pow, div_eq_mul_inv]
  · refine Set.disjoint_left.mpr fun y hy hy' ↦ hst ?_
    have h1 := h s (by simpa using hs)
    have h2 := h t (by simpa using ht)
    simp only [cyl, Set.mem_ofPred_eq, h1, h2] at hy hy'
    exact hy.symm.trans hy'

/-- The coin tosses indexed by the natural numbers are independent fair bits. -/
theorem map_coinMeasure : coinMeasure.{u}.map (fun x i ↦ x (zfNat i)) = bits := by
  classical
  have hm : Measurable fun (x : ZFSet.{u} → Bool) (i : ℕ) ↦ x (zfNat i) :=
    measurable_pi_iff.mpr fun i ↦ measurable_pi_apply _
  refine Measure.eq_infinitePi _ fun s t ht ↦ ?_
  rw [Measure.map_apply hm (.pi s.countable_toSet fun i _ ↦ ht i)]
  have h : (fun (x : ZFSet.{u} → Bool) (i : ℕ) ↦ x (zfNat i)) ⁻¹' Set.pi s t =
      Set.pi (s.image zfNat : Finset ZFSet.{u}) fun z ↦ t (Function.invFun zfNat z) := by
    ext x
    simp [Set.mem_pi, Function.leftInverse_invFun zfNat_injective _]
  rw [h, coinMeasure, Measure.infinitePi_pi _ fun _ _ ↦ (Set.toFinite _).measurableSet,
    Finset.prod_image fun i _ j _ h ↦ zfNat_injective h]
  simp [Function.leftInverse_invFun zfNat_injective _]

end TopologyByExample.Forcing.FairBits
