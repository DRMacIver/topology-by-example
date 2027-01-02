/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Readings.Basic
import Mathlib.Probability.Independence.InfinitePi

/-!
# Selecting rows by the odd digits

The codes of the initial segments of the odd digits give infinitely many
row labels. For each point of the grid the union over the selected rows up
to the prescribed bound is still coded. Disjointness of the row events and
independence from the odd digits give a uniform estimate for the contribution
of long words. Only finitely many short words remain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter MeasureTheory ProbabilityTheory Encodable
open scoped ENNReal

namespace TopologyByExample.Alpha.Transversal.Readings

open Forcing PartitionTight FairBits OldReals

/-- The digits reserved for choosing labels. -/
private def oddBits (y : Stream) (i : ℕ) := y (2 * i + 1)

/-- Keep a row event when the odd digits start with a word coding its label. -/
private def selection (U : Label → Set Stream) (g : ℕ × ℕ → ℕ) (d : ℕ × ℕ) : Set Stream :=
  {y | ∃ s : Str, encode s ≤ g d ∧ y ∈ U (encode s, d) ∧ oddBits y ∈ cyl s}

variable {D : Set (Set ℕ)} {U : Label → Set Stream} {g : ℕ × ℕ → ℕ}

/-- Filling a prefix does not change any digit in that prefix. -/
private theorem prefix_bit {z : Stream} {i l : ℕ} (hi : i < l) : fill (seg z l) i = z i := by
  rw [fill, List.getD_eq_getElem?_getD, List.getElem?_eq_getElem (by rwa [length_seg])]
  simp only [Option.getD_some, seg, List.getElem_map, List.getElem_range]

/-- Membership can be tested by inspecting the individual odd digits. -/
private theorem odd_cyl_iff {y : Stream} {s : Str} :
    oddBits y ∈ cyl s ↔ ∀ i, i < s.length → y (2 * i + 1) = fill s i := by
  rw [mem_cyl]
  constructor
  · intro h i hi
    exact (prefix_bit (z := oddBits y) hi).symm.trans (congrArg (fun t ↦ fill t i) h)
  intro h
  refine List.ext_getElem (length_seg _ _) fun i _ hi ↦ ?_
  simpa only [seg, List.getElem_map, List.getElem_range, oddBits, fill,
    List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some] using h i hi

/-- The graph of the bound and the original code suffice to test the selected event. -/
private theorem selection_ar (hD : ArithClosed D) (hu : Coded D U)
    (hg : Ar D (fun p : (ℕ × ℕ) × ℕ ↦ g p.1 = p.2)) :
    Ar D (fun p : (ℕ × ℕ) × Str ↦ fill p.2 ∈ selection U g p.1) := by
  obtain ⟨G, hG, eG⟩ : ∃ G : (ℕ × ℕ) × ℕ → Prop, Ar D G ∧ ∀ d b, g d = b ↔ G (d, b) :=
    ⟨_, hg, fun _ _ ↦ Iff.rfl⟩
  obtain ⟨V, hV, eV⟩ : ∃ V : Label × Str → Prop, Ar D V ∧
      ∀ p t, fill t ∈ U p ↔ V (p, t) := ⟨_, hu.ar, fun _ _ ↦ Iff.rfl⟩
  have h : Ar D fun p : (ℕ × ℕ) × Str ↦ ∃ (s : Str) (b : ℕ),
      G (p.1, b) ∧ encode s ≤ b ∧ V ((encode s, p.1), p.2) ∧
      ∀ i, i < s.length → fill p.2 (2 * i + 1) = fill s i := by
    simp only [fill, List.getD_eq_getElem?_getD, two_mul]
    arith hD [hG, hV]
  exact h.of_iff fun p ↦ by
    simp only [← eG, ← eV, selection, mem_ofPred_eq, odd_cyl_iff]
    exact exists_congr fun _ ↦ ⟨fun ⟨_, rfl, h⟩ ↦ h, fun h ↦ ⟨_, rfl, h⟩⟩

/-- The bound on the label also bounds the length of the word to check. -/
private theorem selection_coded (hD : ArithClosed D) (hu : Coded D U)
    (hg : Ar D (fun p : (ℕ × ℕ) × ℕ ↦ g p.1 = p.2)) : Coded D (selection U g) := by
  refine ⟨selection_ar hD hu hg, fun d ↦ ?_⟩
  choose l hl using hu.level
  let b := (Finset.range (g d + 1)).sup fun r ↦ l (r, d)
  refine ⟨max b (2 * g d), fun y z he ↦ exists_congr fun s ↦ and_congr_right fun hs ↦ ?_⟩
  refine and_congr (hl (encode s, d) y z ?_) ?_
  · have hb : l (encode s, d) ≤ b :=
      Finset.le_sup (f := fun r ↦ l (r, d)) (Finset.mem_range.mpr (Nat.lt_succ_of_le hs))
    simpa only [take_seg (hb.trans (le_max_left _ (2 * g d)))] using
      congrArg (List.take (l (encode s, d))) he
  rw [odd_cyl_iff, odd_cyl_iff]
  refine forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
  have hlt : 2 * i + 1 < max b (2 * g d) := by
    have := (PartitionTight.length_le_encode s).trans hs
    omega
  have hbit : y (2 * i + 1) = z (2 * i + 1) := by
    simpa only [prefix_bit hlt] using congrArg (fun t ↦ fill t (2 * i + 1)) he
  rw [hbit]

/-- An event determined by a finite prefix is measurable. -/
private theorem measurable_event (hu : Coded D U) (p : Label) : MeasurableSet (U p) := by
  obtain ⟨l, hl⟩ := hu.level p
  have e : U p = {y | ∃ z ∈ U p, seg z l = seg y l} := by
    ext y
    exact ⟨fun h ↦ ⟨y, h, rfl⟩, fun ⟨z, h, he⟩ ↦ (hl z y he).mp h⟩
  rw [e]
  exact measurableSet_seg l (fun s ↦ ∃ z ∈ U p, seg z l = s)

/-- The two subsequences use disjoint sets of coordinates of the product measure. -/
private theorem independent_bits : IndepFun evens oddBits bits := by
  let S := range fun i : ℕ ↦ 2 * i
  let T := range fun i : ℕ ↦ 2 * i + 1
  have hst : Disjoint S T := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨i, rfl⟩ ⟨j, h⟩
    change 2 * j + 1 = 2 * i at h
    omega
  have hi : iIndepFun (fun (i : ℕ) (y : Stream) ↦ y i) bits :=
    iIndepFun_infinitePi (P := fun _ : ℕ ↦ fairCoin) (X := fun _ x ↦ x) fun _ ↦ measurable_id
  let f (x : S → Bool) (i : ℕ) := x ⟨2 * i, mem_range_self i⟩
  let g (x : T → Bool) (i : ℕ) := x ⟨2 * i + 1, mem_range_self i⟩
  exact (hi.indepFun_set S T hst fun i ↦ measurable_pi_apply i).comp (φ := f) (ψ := g)
    (measurable_pi_iff.mpr fun _ ↦ measurable_pi_apply _)
    (measurable_pi_iff.mpr fun _ ↦ measurable_pi_apply _)

/-- Requiring an odd prefix of length j multiplies an even event's probability by 2⁻ʲ. -/
private theorem measure_selected {A : Set Stream} (ha : MeasurableSet A) (he : EvenEvent A)
    (s : Str) : bits (A ∩ oddBits ⁻¹' cyl s) = bits A * 2⁻¹ ^ s.length := by
  let f (x : Stream) (n : ℕ) := x (n / 2)
  have hf : Measurable f := measurable_pi_iff.mpr fun _ ↦ measurable_pi_apply _
  have hA : evens ⁻¹' (f ⁻¹' A) = A := by
    ext y
    exact he (f (evens y)) y (funext fun i ↦ congrArg (evens y)
      (Nat.mul_div_cancel_left _ (by decide : 0 < 2)))
  have hmap : bits.map oddBits = bits :=
    Measure.map_infinitePi_infinitePi_of_inj (P := fun _ : ℕ ↦ fairCoin)
      (f := fun i ↦ 2 * i + 1) (by
        intro i j h
        change 2 * i + 1 = 2 * j + 1 at h
        omega)
  have ho : Measurable oddBits := measurable_pi_iff.mpr fun _ ↦ measurable_pi_apply _
  have h := independent_bits.measure_inter_preimage_eq_mul _ _ (ha.preimage hf)
    (measurableSet_cyl s)
  rwa [hA, ← Measure.map_apply ho (measurableSet_cyl s), hmap, measure_cyl] at h

/-- All long words together cost at most the probability of a single prefix of
the threshold length, since their corresponding row events are disjoint. -/
private theorem long_le (hu : Coded D U) (he : ∀ p, EvenEvent (U p))
    (hd : ∀ d : ℕ × ℕ, Pairwise (Disjoint on fun r ↦ U (r, d))) (d : ℕ × ℕ) (k : ℕ) :
    bits (⋃ s : {s : Str // k ≤ s.length}, U (encode s.val, d) ∩ oddBits ⁻¹' cyl s.val) ≤
      2⁻¹ ^ k := by
  let T := {s : Str // k ≤ s.length}
  let A (s : T) := U (encode s.val, d)
  have hm (s : T) : MeasurableSet (A s) := measurable_event hu _
  have hdis : Pairwise (Disjoint on A) := fun s t h ↦
    hd d (fun e ↦ h (Subtype.ext (encode_injective e)))
  calc
    _ ≤ ∑' s : T, bits (A s ∩ oddBits ⁻¹' cyl s.val) := measure_iUnion_le _
    _ ≤ ∑' s : T, bits (A s) * 2⁻¹ ^ k := by
      refine tsum_le_tsum fun s ↦ ?_
      rw [measure_selected (hm s) (he _) s.val]
      exact mul_le_mul_of_nonneg_left (pow_le_pow_of_le_one zero_le (by simp) s.property) zero_le
    _ = bits (⋃ s : T, A s) * 2⁻¹ ^ k := by rw [ENNReal.tsum_mul_right, measure_iUnion hdis hm]
    _ ≤ _ := (mul_le_mul_of_nonneg_right prob_le_one zero_le).trans_eq (one_mul _)

/-- Two bounds at the next exponent suffice for the desired bound on a union. -/
private theorem union_le {A B : Set Stream} {k : ℕ} (ha : bits A ≤ 2⁻¹ ^ (k + 1))
    (hb : bits B ≤ 2⁻¹ ^ (k + 1)) : bits (A ∪ B) ≤ 2⁻¹ ^ k := by
  refine (measure_union_le _ _).trans ((add_le_add ha hb).trans_eq ?_)
  rw [pow_succ, ← mul_two, mul_assoc, ENNReal.inv_mul_cancel (by simp) (by simp), mul_one]

/-- Smallness passes to a finite union of row events. -/
private theorem finite_small (hs : ∀ r : ℕ, Small (fun d ↦ U (r, d)))
    {F : Set Str} (hf : F.Finite) : Small (fun d ↦ ⋃ s ∈ F, U (encode s, d)) := by
  induction F, hf using Set.Finite.induction_on with
  | empty =>
    intro k
    refine Eventually.of_forall fun n ↦ Eventually.of_forall fun m ↦ ?_
    simp only [biUnion_empty, measure_empty]
    exact zero_le
  | @insert s F _ _ ih =>
    intro k
    filter_upwards [hs (encode s) (k + 1), ih (k + 1)] with n hn hn'
    filter_upwards [hn, hn'] with m hm hm'
    rw [biUnion_insert]
    exact union_le hm hm'

/-- The short words have small contribution eventually and the long words uniformly. -/
private theorem selection_small (hu : Coded D U) (he : ∀ p, EvenEvent (U p))
    (hd : ∀ d : ℕ × ℕ, Pairwise (Disjoint on fun r ↦ U (r, d)))
    (hs : ∀ r : ℕ, Small (fun d ↦ U (r, d))) : Small (selection U g) := by
  intro k
  filter_upwards [finite_small hs (RandomGuess.finite_length_lt (k + 1)) (k + 1)] with n hn
  filter_upwards [hn] with m hm
  refine (measure_mono ?_).trans (union_le hm (long_le hu he hd (n, m) (k + 1)))
  rintro y ⟨s, -, hy, ho⟩
  rcases lt_or_ge s.length (k + 1) with h | h
  · exact .inl (mem_iUnion₂.mpr ⟨s, h, hy⟩)
  exact .inr (mem_iUnion.mpr ⟨⟨s, h⟩, hy, ho⟩)

/-- A coded small event can capture all the bounded hits on infinitely many
labels selected by the odd digits, provided the row events use only even digits. -/
theorem select {D : Set (Set ℕ)} (hD : ArithClosed D) {U : Label → Set Stream}
    (hu : Coded D U) (he : ∀ p, EvenEvent (U p))
    (hd : ∀ d : ℕ × ℕ, Pairwise (Disjoint on fun r ↦ U (r, d)))
    (hs : ∀ r : ℕ, Small (fun d ↦ U (r, d)))
    {g : ℕ × ℕ → ℕ} (hg : Ar D (fun p : (ℕ × ℕ) × ℕ ↦ g p.1 = p.2))
    (z : Stream) :
    ∃ E, Coded D E ∧ Small E ∧ ∃ L : Set ℕ, L.Infinite ∧
      ∀ r ∈ L, ∀ d, r ≤ g d → z ∈ U (r, d) → z ∈ E d := by
  let label (j : ℕ) := encode (seg (oddBits z) j)
  have hi : Injective label := by
    intro i j h
    simpa only [length_seg] using congrArg List.length (encode_injective h)
  refine ⟨selection U g, selection_coded hD hu hg, selection_small hu he hd hs,
    range label, infinite_range_of_injective hi, ?_⟩
  rintro _ ⟨j, rfl⟩ d hj hz
  exact ⟨seg (oddBits z) j, hj, hz, mem_cyl.mpr (by rw [length_seg])⟩

end TopologyByExample.Alpha.Transversal.Readings
