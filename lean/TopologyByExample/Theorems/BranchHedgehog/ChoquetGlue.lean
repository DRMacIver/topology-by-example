/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BranchHedgehog.ChoquetStarts
public import TopologyByExample.Theorems.ChoquetCharacterization
import Mathlib.Tactic.TypeStar

/-!
# Gluing strong Choquet strategies on arbitrary pieces

Suppose every nonempty closed subspace has a nonempty open
part in a strongly Choquet subspace of the ambient space.
The rank description of scattering yields a winning strategy.
Play on all tails at once, including the one starting at a
mark with least rank.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

namespace Choquet

variable {X : Type*} [TopologicalSpace X]

/-- A space is strongly Choquet if every nonempty closed set has a nonempty relatively
open part inside a strongly Choquet subspace. -/
theorem glue (h : ScatteredBy (fun S : Set X ↦ StronglyChoquetSpace S)) :
    StronglyChoquetSpace X := by
  obtain ⟨r, hr⟩ := scatteredBy_iff_rank.mp h
  choose W hw S hs hm using hr
  have hx (x) : x ∈ S x := hm _ _ (mem_of_mem_nhds (hw x)) le_rfl
  choose V hv ht using fun x ↦ track (hs x) ⟨x, hx x⟩
  have ha := legal V hv
  refine ⟨fun n t p ↦ W p.1 ∩ simultaneous V n t p, fun n t p hp ↦
    ⟨inter_mem (hw _) (ha n t p hp).1, inter_subset_right.trans (ha n t p hp).2⟩,
    fun p hp hn ↦ ?_⟩
  have hf : Follows (simultaneous V) p := fun n ↦ (hn n).trans inter_subset_right
  have hd : Antitone (fun n ↦ (p n).2) :=
    antitone_nat_of_succ_le fun n ↦ (hf n).trans (ha _ _ _ (hp n)).2
  let a (n : ℕ) := r (p n).1
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := Ordinal.lt_wf.has_min (range a) (range_nonempty _)
  have he (n : ℕ) : (p (n + i)).1 ∈ S (p i).1 := by
    apply hm _ _ _ (not_lt.mp (hi _ (mem_range_self (f := a) (n + i))))
    cases n with
    | zero => simpa using mem_of_mem_nhds (hw (p i).1)
    | succ n =>
      exact (hn i (hd (show i + 1 ≤ n + 1 + i by omega)
        (mem_of_mem_nhds (hp _)))).1
  obtain ⟨x, hx'⟩ := ht _ _ (fun n ↦ hp (n + i)) (tail V hf i) he
  exact ⟨x, fun n ↦ hd (Nat.le_add_right n i) (hx' n)⟩

end Choquet

end TopologyByExample.BranchHedgehog
