/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.Bisequential
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Tactic.TypeStar

/-!
# Every bisequential space has property α₃

Use an ultrafilter containing every set that contains almost
all points of almost all rows. Its decreasing sequence then
meets infinitely many rows in infinitely many points at each
step, giving the required amalgamation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

namespace Bisequential

variable {X : Type*}

private def rows (s : ℕ → Set X) : Filter X where
  sets := {U | ∀ᶠ n in atTop, (s n \ U).Finite}
  univ_sets := Eventually.of_forall fun _ ↦ by simp
  sets_of_superset {U V} hu hv := by
    change ∀ᶠ n in atTop, (s n \ U).Finite at hu
    exact hu.mono fun _ hn ↦ hn.subset (sdiff_subset_sdiff Subset.rfl hv)
  inter_sets {U V} hu hv := by
    change ∀ᶠ n in atTop, (s n \ U).Finite at hu
    change ∀ᶠ n in atTop, (s n \ V).Finite at hv
    exact (hu.and hv).mono fun n hn ↦ (hn.1.union hn.2).subset (by grind)

private theorem many {s : ℕ → Set X} {u : Ultrafilter X} (hu : (u : Filter X) ≤ rows s)
    {B : Set X} (hb : B ∈ u) (k : ℕ) : ∃ i ≥ k, (s i ∩ B).Infinite := by
  by_contra! h
  have hc : Bᶜ ∈ (u : Filter X) := by
    apply hu
    change ∀ᶠ n in atTop, (s n \ Bᶜ).Finite
    exact (eventually_ge_atTop k).mono fun n hn ↦ (h n hn).subset (by grind)
  exact (Filter.nonempty_of_mem (inter_mem hb hc)).ne_empty (inter_compl_self B)

theorem alpha_three [TopologicalSpace X] (h : Bisequential X) : Alpha.Space .three X := by
  constructor
  intro x s hs _
  have hne : NeBot (rows s) := by
    rw [neBot_iff, Ne, ← empty_mem_iff_bot]
    intro he
    change ∀ᶠ n in atTop, (s n \ ∅).Finite at he
    obtain ⟨n, hn⟩ := he.exists
    exact (hs n).2.1 (by simpa using hn)
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (rows s)
  obtain ⟨B, hb, hm, ht⟩ := h.decreasing x u (hu.trans (by
    intro V hv
    change ∀ᶠ n in atTop, (s n \ V).Finite
    exact Eventually.of_forall fun n ↦ (hs n).2.2 V hv))
  choose i hi ha using fun n ↦ many hu (hb n) n
  let A := ⋃ n, s (i n) ∩ B n
  have he (n : ℕ) : (s (i n) ∩ A).Infinite :=
    (ha n).mono fun z (hz : z ∈ s (i n) ∩ B n) ↦ ⟨hz.1, mem_iUnion.mpr ⟨n, hz⟩⟩
  refine ⟨A, iUnion_subset fun n ↦ inter_subset_left.trans (subset_iUnion _ _),
    countable_iUnion fun n ↦ (hs (i n)).1.mono inter_subset_left,
    (he 0).mono inter_subset_right, ?_, ?_⟩
  · intro V hv
    obtain ⟨n, hn⟩ := ht V hv
    refine ((finite_Iio n).biUnion (fun j _ ↦ (hs (i j)).2.2 V hv)).subset ?_
    rintro z ⟨hz, hv⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hz
    exact mem_iUnion₂.mpr ⟨j, lt_of_not_ge fun h ↦ hv (hn (hm h hj.2)), hj.1, hv⟩
  change {n | (s n ∩ A).Infinite}.Infinite
  intro hf
  obtain ⟨m, hm⟩ := hf.bddAbove
  exact (Nat.not_succ_le_self m) ((hi _).trans (hm (he (m + 1))))

end Bisequential

end TopologyByExample.BranchHedgehog
