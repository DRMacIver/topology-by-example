/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GateParameters
public import TopologyByExample.Theorems.ReversiblePebbles
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Sequences
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Tactic.NormNum

/-!
# Compactness for parameter-dependent crossing labels

A level function on a cylinder separates its ends. The middle level
carries a sequence of weights which cover it strictly at a fixed threshold.
Each label bounds the first parameter. Simultaneous labels also bound
the parameter indexed by the earlier label.

The positions relevant to the obstruction are finite sets of labels
attaining the threshold together, with a bound on every earlier parameter.
They form a hereditary family with no infinite increasing chain. A second
compactness argument bounds the first label beyond a gap on a coordinate
face.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Finset Filter Topology
open scoped NNReal unitInterval

noncomputable section

namespace TopologyByExample.Gate

/-- A level separating the ends of the cylinder, with locally continuous
weights at each crossing. Label `j` refers to parameter `j+1`. -/
structure Labels where
  /-- Height separating the two ends of the cylinder. -/
  z : Parameters × I → ℝ
  /-- Weight assigned to each label. -/
  p : ℕ → Parameters × I → ℝ
  cont : Continuous z
  start : ∀ x, z (x, 0) = 0
  finish : ∀ x, z (x, 1) = 1
  localCont : ∀ w, z w = 1/2 → ∀ i, ContinuousAt (p i) w
  cover : ∀ w, z w = 1/2 → ∃ i, 1/2 < p i w
  finite : ∀ w, z w = 1/2 → ∃ N : ℕ, ∀ i ≥ N, p i w < 1/2
  base : ∀ w, z w = 1/2 → ∀ j, 0 < p j w → w.1 0 < (j+1 : ℕ)
  pair : ∀ w, z w = 1/2 → ∀ i j, i < j → 0 < p i w → 0 < p j w →
    w.1 (i+1) < (j+1 : ℕ)
  first : ∀ w, w.1 0 = 0 → p 0 w = 1

namespace Labels

/-- A coordinatewise eventually bounded sequence of parameters and times
has a convergent subsequence. -/
theorem subsequence (u : ℕ → Parameters × I)
    (h : ∀ i, ∃ c, ∀ᶠ n in atTop, (u n).1 i ≤ c) :
    ∃ w, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 w) := by
  have hb (i : ℕ) : ∃ a : ℝ≥0, ∀ n, (u n).1 i ≤ a := by
    obtain ⟨c, hc⟩ := h i
    obtain ⟨N, hn⟩ := eventually_atTop.1 hc
    refine ⟨max c ((range N).sup fun n ↦ (u n).1 i), fun n ↦ ?_⟩
    rcases le_or_gt N n with hle | hlt
    · exact le_max_of_le_left (hn n hle)
    · exact le_max_of_le_right (le_sup (f := fun n ↦ (u n).1 i) (mem_range.mpr hlt))
  choose a ha using hb
  let K := Set.univ.pi (fun i ↦ Set.Icc (0 : ℝ≥0) (a i))
  have hk : IsCompact K := isCompact_univ_pi fun _ ↦ isCompact_Icc
  have hu : ∀ n, u n ∈ K ×ˢ (Set.univ : Set I) :=
    fun n ↦ ⟨fun i _ ↦ ⟨zero_le, ha i n⟩, Set.mem_univ _⟩
  obtain ⟨w, _, φ, hφ, hw⟩ := (hk.prod isCompact_univ).tendsto_subseq hu
  exact ⟨w, φ, hφ, hw⟩

variable (L : Labels)

/-- A position has a simultaneous crossing at which every parameter
before each label lies below the corresponding integer bound. -/
def possible (A : Finset ℕ) : Prop :=
  ∃ w, L.z w = 1/2 ∧ ∀ j ∈ A, 1/2 ≤ L.p j w ∧ ∀ i ≤ j, w.1 i < (j+1 : ℕ)

/-- The first label occurs at a crossing over the origin. -/
theorem first_possible : L.possible {0} := by
  have hc : Continuous (fun t : I ↦ L.z (0, t)) :=
    L.cont.comp (continuous_const.prodMk continuous_id)
  obtain ⟨t, ht⟩ := intermediate_value_univ 0 1 hc
    (show (1/2 : ℝ) ∈ Set.Icc (L.z (0, 0)) (L.z (0, 1)) by
      rw [L.start, L.finish]; constructor <;> norm_num)
  refine ⟨(0, t), ht, ?_⟩
  intro j hj
  obtain rfl := mem_singleton.mp hj
  rw [L.first _ rfl]
  norm_num

private theorem large_label (A : ℕ → Finset ℕ)
    (ha : ∀ n, (A n).card < (A (n + 1)).card) (i : ℕ) : ∃ j ∈ A (i+1), i ≤ j := by
  by_contra! h
  have hs : A (i+1) ⊆ range i := fun j hj ↦ mem_range.mpr (h j hj)
  have hc := card_le_card hs
  rw [card_range] at hc
  have hm : ∀ n, n ≤ (A n).card := by
    intro n
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact Nat.succ_le_of_lt (ih.trans_lt (ha n))
  exact (Nat.not_succ_le_self i) ((hm _).trans hc)

private theorem no_chain (A : ℕ → Finset ℕ) (h : ∀ n, L.possible (A n))
    (hs : Monotone A) (ha : ∀ n, (A n).card < (A (n + 1)).card) : False := by
  unfold possible at h
  choose u hu hv using h
  have hb (i : ℕ) : ∃ c, ∀ᶠ n in atTop, (u n).1 i ≤ c := by
    obtain ⟨j, hj, hij⟩ := large_label A ha i
    refine ⟨(j+1 : ℕ), ?_⟩
    filter_upwards [eventually_ge_atTop (i+1)] with n hn
    exact ((hv n j (hs hn hj)).2 i hij).le
  obtain ⟨w, φ, hφ, hw⟩ := subsequence u hb
  have hz : L.z w = 1/2 := tendsto_nhds_unique_of_eventuallyEq
    (L.cont.continuousAt.tendsto.comp hw) tendsto_const_nhds
    (Eventually.of_forall fun n ↦ hu (φ n))
  obtain ⟨i, hi⟩ := L.finite w hz
  obtain ⟨j, hj, hij⟩ := large_label A ha i
  have hp : 1/2 ≤ L.p j w := by
    apply ge_of_tendsto ((L.localCont w hz j).tendsto.comp hw)
    filter_upwards [hφ.tendsto_atTop.eventually (eventually_ge_atTop (i+1))] with n hn
    exact (hv (φ n) j (hs hn hj)).1
  exact (hi j hij).not_ge hp

/-- The possible positions form a hereditary family without any infinite
increasing chain. -/
theorem family : PebbleFamily L.possible := by
  constructor
  · rintro A D ⟨w, hz, hw⟩ hd
    exact ⟨w, hz, fun j hj ↦ hw j (hd hj)⟩
  · rintro P ⟨A, hA, hp⟩
    by_contra! h
    let X := {D : Finset ℕ // L.possible D ∧ P D}
    have ht (x : X) : ∃ y : X, x.val ⊆ y.val ∧ x.val.card < y.val.card := by
      obtain ⟨q, hq, hd, he⟩ := h x.val x.property.1 x.property.2
      exact ⟨⟨insert q x.val, hd, he⟩, subset_insert .., by simp [card_insert_of_notMem hq]⟩
    choose f hf hg using ht
    let a : ℕ → X := Nat.rec ⟨A, hA, hp⟩ (fun _ x ↦ f x)
    exact L.no_chain (fun n ↦ (a n).val) (fun n ↦ (a n).property.1)
      (monotone_nat_of_le_succ fun n ↦ hf (a n)) (fun n ↦ hg (a n))

/-- A bounded initial segment followed by a sufficiently long zero block
forces an early label above threshold. -/
theorem gap (q : ℕ) :
    ∃ b : ℕ, ∀ w, L.z w = 1/2 → (∀ i ≤ q, w.1 i < (q+1 : ℕ)) →
      (∀ i, q < i → i ≤ b → w.1 i = 0) → ∃ i ≤ b, 1/2 < L.p i w := by
  by_contra! h
  choose u hu ha hb hp using h
  have hbd (i : ℕ) : ∃ c, ∀ᶠ n in atTop, (u n).1 i ≤ c := by
    rcases le_or_gt i q with hle | hlt
    · exact ⟨(q+1 : ℕ), Eventually.of_forall fun n ↦ (ha n i hle).le⟩
    · refine ⟨0, ?_⟩
      filter_upwards [eventually_ge_atTop i] with n hn
      exact (hb n i hlt hn).le
  obtain ⟨w, φ, hφ, hw⟩ := subsequence u hbd
  have hz : L.z w = 1/2 := tendsto_nhds_unique_of_eventuallyEq
    (L.cont.continuousAt.tendsto.comp hw) tendsto_const_nhds
    (Eventually.of_forall fun n ↦ hu (φ n))
  obtain ⟨j, hj⟩ := L.cover w hz
  apply hj.not_ge
  apply le_of_tendsto ((L.localCont w hz j).tendsto.comp hw)
  filter_upwards [hφ.tendsto_atTop.eventually (eventually_ge_atTop j)] with n hn
  exact hp (φ n) j hn

/-- On any bounded box the strictly active labels have a finite subcover. -/
theorem bounded_cover (N : ℕ) :
    ∃ M : ℕ, 0 < M ∧ ∀ w, L.z w = 1/2 → (∀ i, w.1 i ≤ N) → ∃ i < M, 1/2 < L.p i w := by
  by_contra! h
  choose u hu ha hp using fun n : ℕ ↦ h (n + 1) (Nat.succ_pos _)
  obtain ⟨w, φ, hφ, hw⟩ := subsequence u
    (fun i ↦ ⟨N, Eventually.of_forall fun n ↦ ha n i⟩)
  have hz : L.z w = 1/2 := tendsto_nhds_unique_of_eventuallyEq
    (L.cont.continuousAt.tendsto.comp hw) tendsto_const_nhds
    (Eventually.of_forall fun n ↦ hu (φ n))
  obtain ⟨j, hj⟩ := L.cover w hz
  apply hj.not_ge
  apply le_of_tendsto ((L.localCont w hz j).tendsto.comp hw)
  filter_upwards [hφ.tendsto_atTop.eventually (eventually_ge_atTop j)] with n hn
  exact hp (φ n) j (Nat.lt_succ_of_le hn)

end Labels

end TopologyByExample.Gate
