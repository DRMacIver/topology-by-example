/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraShrink
public import TopologyByExample.Theorems.RadialMore

/-!
# Countable closed partitions of left deletion lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

theorem sigma_connected (I : Rule) : RadialMore.SigmaConnected (Line I) := by
  constructor
  intro f hf
  let P := {p : Line I × Line I // p.1.val ≤ p.2.val ∧ f p.1 ≠ f p.2}
  let K (p : P) := Icc p.val.1.val p.val.2.val
  have hs (n : ℕ) (p : P) :
      ∃ q : P, K q ⊆ K p ∧ ∀ t ∈ K q, f ⟨t⟩ ≠ n := by
    obtain ⟨x, y, h, he, hm, ht⟩ := shrink_colour hf p.property.1 p.property.2 n
    exact ⟨⟨(x, y), h, he⟩, hm, fun t ↦ ht ⟨t⟩⟩
  choose g hg ht using hs
  have hn (p : P) : False := by
    let u (n : ℕ) : P := Nat.rec p g n
    obtain ⟨t, hm⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ K (u n)) (fun n ↦ hg n (u n))
      (fun n ↦ nonempty_Icc.mpr (u n).property.1) isCompact_Icc (fun _ ↦ isClosed_Icc)
    let k := f ⟨t⟩
    exact ht k (u k) t (mem_iInter.mp hm (k + 1)) rfl
  intro x y
  by_contra he
  rcases le_total x.val y.val with h | h
  · exact hn ⟨(x, y), h, he⟩
  exact hn ⟨(y, x), h, Ne.symm he⟩

end TopologyByExample.LeftDeletion.Line
