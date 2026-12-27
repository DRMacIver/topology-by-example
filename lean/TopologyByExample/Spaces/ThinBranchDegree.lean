/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchLevels
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Clopen partitions giving the exact Lindelöf degree

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP Cardinals

variable {I : Type} [Nonempty I] {B : Set (ℕ → I)} {κ : Cardinal.{0}}

theorem found {S : Set I} (hs : S.Countable) {C : Set (Space B)}
    (hd : Dense (⋃ x ∈ C, box x (over S))) : #(confined B S) ≤ #C := by
  let x (a : confined B S) := branch (B := B) ⟨a.val, a.property.1⟩
  have hit (a : confined B S) : ∃ y : C, Agree (path a.val) y.val.val (over S) := by
    obtain ⟨z, hz, ho⟩ := mem_closure_iff.mp (hd (x a)) _
      (box_clopen (x a) (over_countable hs)).isOpen mem_box
    obtain ⟨y, hy, he⟩ := mem_iUnion₂.mp ho
    exact ⟨⟨y, hy⟩, (Agree.symm hz).trans he⟩
  choose g hg using hit
  apply mk_le_of_injective (f := g)
  intro a b he
  apply Subtype.ext
  apply path_sub
  intro t ht
  have h := path_over a.property.2 ht
  exact (hg b t h).mpr (he ▸ (hg a t h).mp ht)

theorem degree (hk : ℵ₀ ≤ κ) : lindelofDegree (Space B) ≤ κ ↔ Bound B κ := by
  constructor
  · intro h S hs
    obtain ⟨C, hc, hv⟩ := coverBound_iff.mpr ((le_max_right _ _).trans h)
      (fun x ↦ box x (over S)) (fun x ↦ (box_clopen x (over_countable hs)).isOpen)
      (fun x ↦ ⟨x, mem_box⟩)
    exact (found hs (C := C) fun x ↦ subset_closure (mem_iUnion₂.mpr (by
      obtain ⟨i, hi, hx⟩ := hv x
      exact ⟨_, hi, hx⟩))).trans hc
  exact fun h ↦ max_le hk (coverBound_iff.mp (h.cover hk))

theorem weak_iff : WeaklyLindelofSpace (Space B) ↔ Thin B := by
  constructor
  · intro h S hs
    obtain ⟨C, hc, hd⟩ := WeaklyLindelofSpace.elim (fun x : Space B ↦ box x (over S))
      (fun x ↦ (box_clopen x (over_countable hs)).isOpen) (fun x ↦ ⟨x, mem_box⟩)
    exact le_aleph0_iff_set_countable.mp ((found hs hd).trans hc.le_aleph0)
  intro h
  have := lindelof_iff.mpr h
  exact WeaklyLindelofSpace.of_lindelof

end TopologyByExample.ThinBranch
