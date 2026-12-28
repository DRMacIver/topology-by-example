/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRows
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.ScottChains

/-!
# Long chains of truncations

Truncating a fixed row at every stage produces a chain for specialization.
Its first point of uncountable length witnesses uncountable tightness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] {D : Set (L → Bool)}

theorem longer (y : D) {i j : L} (h : i ≤ j) : truncate j y ⤳ truncate i y := by
  refine specializes_iff.mpr ⟨h, fun k hk ↦ ?_⟩
  change k < i at hk
  exact (ite_eq_left (hk.trans_le h)).trans (ite_eq_left hk).symm

theorem not_countableDimensional [Uncountable L] (hd : D.Nonempty) :
    ¬ CountableDimensionalSpace (Point D) := by
  obtain ⟨y, hy⟩ := hd
  exact not_countableDimensional_of_spec_chain
    (fun a ↦ truncate a (⟨y, hy⟩ : D)) (fun _ _ he ↦ congrArg Point.ht he)
    (fun _ _ h ↦ specLE_iff_specializes.mpr (longer _ h))

private theorem below_bound [WellFoundedLT L] (hh : ∃ a : L, ¬(Iio a).Countable) :
    ∃ a : L, ∀ S ⊆ Iio a, S.Countable → ∃ b < a, ∀ i ∈ S, i < b := by
  let T := {a : L | ¬ (Iio a).Countable}
  let a := wellFounded_lt.min T hh
  have hn : ¬ (Iio a).Countable := wellFounded_lt.min_mem T hh
  refine ⟨a, fun S hs hc ↦ ?_⟩
  have hf (i : L) (hi : i ∈ S) : (Iic i).Countable := by
    rw [← insert_Iio]
    have h : (Iio i).Countable :=
      Classical.byContradiction fun hx ↦
        wellFounded_lt.not_lt_min T (show i ∈ T from hx) (hs hi)
    exact h.insert i
  obtain ⟨b, hb, h⟩ := not_subset.mp (fun he ↦ hn ((hc.biUnion hf).mono he))
  exact ⟨b, hb, fun i hi ↦ lt_of_not_ge fun hle ↦ h (mem_iUnion₂.mpr ⟨i, hi, hle⟩)⟩

theorem not_tight [WellFoundedLT L] (hd : D.Nonempty)
    (hh : ∃ a : L, ¬(Iio a).Countable) : ¬ CountablyTightSpace (Point D) := by
  intro h
  obtain ⟨a, ha⟩ := below_bound hh
  obtain ⟨v, hv⟩ := hd
  let y : D := ⟨v, hv⟩
  let p := truncate a y
  let S := (fun i ↦ truncate i y) '' Iio a
  have hp : p ∈ closure S := by
    refine mem_closure_iff.mpr fun U hu hp ↦ ?_
    obtain ⟨F, hF, hf⟩ := window_mem (hu.mem_nhds hp)
    obtain ⟨b, hb, hs⟩ := ha F (fun _ hi ↦ hF _ hi) F.countable_toSet
    refine ⟨truncate b y, hf ?_, mem_image_of_mem _ hb⟩
    intro i hi
    exact ⟨hs i hi, (ite_eq_left (hs i hi)).trans
      (ite_eq_left ((hs i hi).trans hb)).symm⟩
  obtain ⟨C, hc, hc', he⟩ := h.out S p hp
  have hs : Point.ht '' C ⊆ Iio a := image_subset_iff.mpr fun q hq ↦ by
    obtain ⟨i, hi, rfl⟩ := hc hq
    exact hi
  obtain ⟨b, hb, hB⟩ := ha _ hs (hc'.image _)
  have hb' : Below p {b} := by simpa [Below, p, truncate]
  obtain ⟨q, hq, hq'⟩ := mem_closure_iff.mp he _ (window_open _ _) (self_mem hb')
  exact (hB _ (mem_image_of_mem _ hq')).not_ge
    (hq b (Finset.mem_singleton_self b)).1.le

end TopologyByExample.InitialRows
