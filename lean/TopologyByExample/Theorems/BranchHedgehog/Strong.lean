/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.Bisequential
public import TopologyByExample.Theorems.StrongFrechetUrysohn
import Mathlib.Tactic.TypeStar

/-!
# Bisequential spaces admit strong Fréchet selection

An ultrafilter can be chosen to contain the given decreasing
family and the neighbourhoods of the point. A decreasing
sequence of its members then gives a diagonal choice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped Filter

theorem Bisequential.strong {X : Type*} [TopologicalSpace X] (h : Bisequential X) :
    StronglyFrechetUrysohn X := by
  intro A x ha hx
  let F (n : ℕ) := 𝓝 x ⊓ 𝓟 (A n)
  have hm : Antitone F := fun _ _ hn ↦ inf_le_inf_left _ (principal_mono.mpr (ha hn))
  have hne : NeBot (⨅ n, F n) :=
    iInf_neBot_of_directed' hm.directed_ge fun n ↦ mem_closure_iff_clusterPt.mp (hx n)
  obtain ⟨u, hu⟩ := Ultrafilter.exists_le (⨅ n, F n)
  have hv (n : ℕ) : (u : Filter X) ≤ F n := hu.trans (iInf_le F n)
  obtain ⟨B, hb, hd, ht⟩ := h.decreasing x u ((hv 0).trans inf_le_left)
  have he (n : ℕ) : (B n ∩ A n).Nonempty :=
    nonempty_of_mem (inter_mem (show B n ∈ (u : Filter X) from hb n)
      (le_principal_iff.mp ((hv n).trans inf_le_right)))
  choose a ha' hb' using he
  refine ⟨a, hb', ?_⟩
  intro V hV
  obtain ⟨n, hn⟩ := ht V hV
  exact (eventually_ge_atTop n).mono fun k hk ↦ hn (hd hk (ha' k))

end TopologyByExample.BranchHedgehog
