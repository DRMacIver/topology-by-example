/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerPieces

/-!
# Finite patterns for the intervals of an increasing chain

On a finite set of endpoints, every sufficiently late integer gives
the membership pattern of a single ordinal. This verifies the finite
cover and disjointness conditions on the integer traces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Topology CompactTraces MooreTraces

variable (C : Chain)

theorem patterns {S : Set OmegaOne} (hs : S.Finite) :
    ∀ᶠ n in atTop, ∃ x, ∀ i ∈ S, n ∈ C.part i ↔ x ≤ i := by
  have hmono : ∀ᶠ n in atTop, ∀ i ∈ S, ∀ j ∈ S, i ≤ j → n ∈ C.part i → n ∈ C.part j := by
    rw [← Nat.cofinite_eq_atTop]
    refine hs.eventually_all.mpr fun i _ ↦ hs.eventually_all.mpr fun j _ ↦ ?_
    by_cases h : i ≤ j
    · exact (C.mono h).eventually_cofinite_notMem.mono fun _ hn _ hi ↦
        by_contra fun hj ↦ hn ⟨hi, hj⟩
    exact Eventually.of_forall fun _ he ↦ (h he).elim
  filter_upwards [hmono] with n hn
  by_cases h : {i ∈ S | n ∈ C.part i}.Nonempty
  · obtain ⟨x, ⟨hx, hm⟩, hu⟩ := Set.exists_min_image _ id (hs.sep _) h
    exact ⟨x, fun i hi ↦ ⟨fun hh ↦ hu i ⟨hi, hh⟩, fun he ↦ hn x hx i hi he hm⟩⟩
  obtain ⟨y, hy⟩ := hs.bddAbove
  obtain ⟨z, hz⟩ := exists_gt y
  exact ⟨z, fun i hi ↦ iff_of_false (fun hm ↦ h ⟨i, hi, hm⟩) ((hy hi).trans_lt hz).not_ge⟩

/-- Choose endpoints for a basic interval. -/
def ends (i : usual.base) : OmegaOne × OmegaOne := i.property.choose

theorem piece_ends (i : usual.base) : usual.piece (ends i) = i.val :=
  i.property.choose_spec

/-- Trace indexed by the member of the base. -/
def trace (i : usual.base) := C.label (ends i)

theorem models {S : Set usual.base} (hs : S.Finite) :
    ∀ᶠ n in atTop, ∃ y, ∀ i ∈ S, n ∈ C.trace i ↔ y ∈ i.val := by
  let T := ((fun i ↦ (ends i).1) '' S) ∪ ((fun i ↦ (ends i).2) '' S)
  have ht : T.Finite := (hs.image _).union (hs.image _)
  filter_upwards [C.patterns ht] with n hn
  obtain ⟨x, hx⟩ := hn
  refine ⟨usual.point x, fun i hi ↦ ?_⟩
  have ha := hx (ends i).1 (Or.inl (mem_image_of_mem _ hi))
  have hb := hx (ends i).2 (Or.inr (mem_image_of_mem _ hi))
  rw [← piece_ends i, piece_test]
  simp only [trace, label, mem_ofPred_eq, interval, ha, hb, not_le]

theorem valid : Traces (fun i : usual.base ↦ i.val) C.trace := by
  constructor
  · intro i _ m
    obtain ⟨n, hn, h⟩ := (C.label_infinite (ends i)).exists_gt m
    exact ⟨n, h.le, hn⟩
  · intro i j hd
    filter_upwards [C.models (finite_singleton j |>.insert i)] with n h
    obtain ⟨x, hx⟩ := h
    exact fun hi hj ↦ disjoint_left.mp hd ((hx i (mem_insert _ _)).mp hi)
      ((hx j (.inr rfl)).mp hj)
  intro S hs i hi
  filter_upwards [C.models (hs.insert i)] with n h
  obtain ⟨x, hx⟩ := h
  intro hn
  obtain ⟨j, hj, he⟩ := mem_iUnion₂.mp (hi ((hx i (mem_insert _ _)).mp hn))
  exact ⟨j, hj, (hx j (.inr hj)).mpr he⟩

end TopologyByExample.GammaTowers.Chain
