/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemMetric
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Countable families of tips and small subspaces

A countable family allows each ladder to avoid all its predecessors.
More generally, a bound on the size of a subspace gives the same
bound on the number of its tips.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Data

open Set Cardinal TopologicalSpace Space

variable {I N : Type} (A : Data I N) {S : Set I}

theorem separated_countable (h : S.Countable) : A.Separated S := by
  obtain ⟨f, hf⟩ := countable_iff_exists_injOn.mp h
  have aux (i : I) : ∃ k, ∀ j ∈ S, f j < f i → ∀ n ≥ k, A.s i n ∉ range (A.s j) := by
    let B := {j ∈ S | f j < f i}
    have hb : B.Finite := Set.Finite.of_injOn (f := f) (fun _ h ↦ h.2)
      (hf.mono fun _ h ↦ h.1) (finite_lt_nat (f i))
    have : Finite B := hb
    choose k hk using fun j : B ↦ A.apart (show i ≠ j.val from
      fun he ↦ j.property.2.ne' (congrArg f he))
    obtain ⟨l, hl⟩ := (finite_range k).bddAbove
    refine ⟨l, fun j hj he n hn ↦ ?_⟩
    let a : B := ⟨j, hj, he⟩
    exact hk a n ((hl (mem_range_self a)).trans hn)
  choose k hk using aux
  refine ⟨k, fun i hi j hj n hn m hm he ↦ ?_⟩
  rcases lt_trichotomy (f i) (f j) with h | h | h
  · exact (hk j i hi h m hm ⟨n, he⟩).elim
  · exact hf hi hj h
  exact (hk i j hj h n hn ⟨m, he.symm⟩).elim

/-- Every set of at most κ tips can be given disjoint tails. -/
def SmallCuts (κ : Cardinal) : Prop := ∀ B : Set I, #B ≤ κ → A.Separated B

theorem smallCuts_aleph0 : A.SmallCuts ℵ₀ :=
  fun _ h ↦ A.separated_countable (le_aleph0_iff_set_countable.mp h)

variable {A} {κ : Cardinal} {Y : Set A.Space}

theorem mk_labels_le (Y : Set A.Space) : #(labels Y) ≤ #Y :=
  ⟨⟨fun i ↦ ⟨tip i.val, i.property⟩, fun _ _ h ↦
    Subtype.ext (tip.inj (congrArg (fun y : Y ↦ y.val) h))⟩⟩

theorem SmallCuts.metrizable (h : A.SmallCuts κ) (hy : #Y ≤ κ) : MetrizableSpace Y :=
  (h (labels Y) ((mk_labels_le Y).trans hy)).metrizable

theorem SmallCuts.pointCountable (h : A.SmallCuts κ) (hy : #Y ≤ κ) :
    HasPointCountableBase Y :=
  pointCountable_subspace_iff.mpr (h.metrizable hy)

end TopologyByExample.LadderSystems.Data
