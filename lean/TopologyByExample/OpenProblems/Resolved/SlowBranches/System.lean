/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SlowBranches.Limit
public import TopologyByExample.OpenProblems.Resolved.IntervalBranches.Closure
import all TopologyByExample.OpenProblems.Resolved.IntervalBranches.Closure

/-!
# A reflecting chart with oscillating labels

Use one family of splitting rows for reflection of pairs of subsets, and
the same rows on the slot relation to prevent converging subsequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting work directed by Deklan Webster.
-/

open Set Filter Topology Function TopologicalSpace

@[expose] public noncomputable section

namespace TopologyByExample.IntervalSplitting.Slow

open Cardinal
open BinarySplitting (Code Rows SplitsImage)

/-- Data for the connected label space. -/
structure System where
  /-- The colouring of the interval tree. -/
  D : Colouring
  /-- Cardinal arithmetic for the size bound. -/
  power : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠
  /-- Countable simultaneous reflection for the branch readings. -/
  reflects : D.chart.Reflection
  /-- No infinite set of indices yields convergence. -/
  diverges : ∀ {A : Set ℕ}, A.Infinite → ∀ c : Cube, ¬ Tendsto (seed D) (atTop ⊓ 𝓟 A) (𝓝 c)

/-- Existence in the splitting model. -/
theorem system_of_rows (S : Rows) (hs : S.Splitting)
    (hc : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) : Nonempty System := by
  obtain ⟨⟨bc⟩, ⟨e⟩, ⟨pool⟩⟩ := exists_codes hc
  obtain ⟨D, r, hlab, hfresh⟩ := assign_pair S e pool
  refine ⟨⟨D, hc, fun A B ↦ ?_, fun hA ↦ no_limit D S hs pool r hlab
    (fun t ↦ hfresh t true) hA⟩⟩
  obtain ⟨L, hl, hA, hB, hsplit⟩ := closed_codes e bc pool S hs A B
  have cap (Y : Set Branch) (hY : Repeats e bc L Y)
      (hsY : ∀ R : Set (Code × ℕ), R.Countable → ∀ i ∉ L, i ∉ S.bad R →
        SplitsImage (S.row i) R (observed e Y ∩ L)) :
      D.chart.Captures Y (selected bc Y L) (nodes e L) :=
    ⟨(hl.small.preimage bc.injective).mono (fun _ h ↦ h.2), fun _ h ↦ h.1,
      Colouring.splits (splitter S D r hlab (fun t ↦ hfresh t false) hl hY hsY),
      recurrent D hl hY⟩
  refine ⟨selected bc A L, selected bc B L, nodes e L, nodes_countable e hl.small,
    fun x i j hi hj ↦ hl.down (path x i) hi ⟨j, hj⟩,
    cap A hA (fun R hR i hi h ↦ (hsplit R hR i hi h).1),
    cap B hB (fun R hR i hi h ↦ (hsplit R hR i hi h).2), ?_⟩
  rintro x ⟨_, hx⟩ y ⟨_, hy⟩ heq
  by_contra hn
  obtain ⟨i, hi, he, hne⟩ := hl.diff x hx y hy hn
  apply hne
  have h := heq (path x i) hi
  change D.read x (path x i) = D.read y (path x i) at h
  rw [D.along, he, D.along] at h
  exact h

end TopologyByExample.IntervalSplitting.Slow
