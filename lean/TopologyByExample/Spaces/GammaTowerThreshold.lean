/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerPaths
public import TopologyByExample.Spaces.GammaTowerDiagonal
public import TopologyByExample.Spaces.OrdinalPatchRecursion

/-!
# Thresholds for the binary tree construction

At each countable ordinal choose a threshold rising slowly enough
for every earlier branch. Its gap from each earlier threshold can
also absorb the error in comparing scores.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter GammaTowers.Tree


variable (C : Chain)

/-- Requirements on the threshold f at a stage i in a family F. -/
def Suitable (F : OmegaOne → ℕ → ℕ) (i : OmegaOne) (f : ℕ → ℕ) : Prop :=
  Tendsto f atTop atTop ∧
  (∀ᶠ n in atTop, f n ≤ score (C.part i) (node (fun _ ↦ true) n)) ∧
  ∀ j < i, ∀ᶠ n in atTop, f n ≤ score (C.part i) (node (C.path j) n) ∧
    f n + (C.part j \ C.part i).ncard ≤ F j n

theorem next_threshold (F : OmegaOne → ℕ → ℕ) (i : OmegaOne)
    (hf : ∀ j < i, Tendsto (F j) atTop atTop) : ∃ f, C.Suitable F i f := by
  have := (OmegaOne.countable_Iio i).to_subtype
  let d (j : Iio i) := (C.part j \ C.part i).ncard
  let H : Option (Iio i) → ℕ → ℕ
    | none => fun n ↦ score (C.part i) (node (fun _ ↦ true) n)
    | some j => fun n ↦ min (score (C.part i) (node (C.path j) n)) (F j n - d j)
  have ht : ∀ j, Tendsto (H j) atTop atTop := by
    rintro (_ | j)
    · exact C.full_scores i
    refine tendsto_atTop.mpr fun m ↦ ?_
    filter_upwards [(scores_unbounded (C.path_early j.property)).eventually
      (eventually_ge_atTop m), (hf j j.property).eventually (eventually_ge_atTop (m + d j))]
      with n hn hn'
    exact le_min hn (Nat.le_sub_of_add_le hn')
  obtain ⟨g, hg, hh⟩ := slow_growth H ht
  refine ⟨g, hg, hh none, fun j hj ↦ ?_⟩
  let u : Iio i := ⟨j, hj⟩
  filter_upwards [hh (some u), (hf j hj).eventually (eventually_ge_atTop (d u))]
    with n hn hd
  change g n ≤ min (score (C.part i) (node (C.path j) n)) (F j n - d u) at hn
  exact ⟨(le_min_iff.mp hn).1, (Nat.le_sub_iff_add_le hd).mp (le_min_iff.mp hn).2⟩

theorem thresholds : ∃ F, ∀ i, C.Suitable F i (F i) := by
  refine OrdinalPatches.Construction.recursion (X := fun _ ↦ ℕ → ℕ) (fun _ _ ↦ 0)
    C.Suitable ?_ ?_
  · intro F G i f he hs
    refine ⟨hs.1, hs.2.1, fun j hj ↦ ?_⟩
    rw [← he j hj]
    exact hs.2.2 j hj
  exact fun F i hf ↦ C.next_threshold F i fun j hj ↦ (hf j hj).1

/-- A simultaneous choice of thresholds. -/
def cut : OmegaOne → ℕ → ℕ := C.thresholds.choose

theorem cut_spec (i : OmegaOne) : C.Suitable C.cut i (C.cut i) :=
  C.thresholds.choose_spec i

end TopologyByExample.GammaTowers.Chain
