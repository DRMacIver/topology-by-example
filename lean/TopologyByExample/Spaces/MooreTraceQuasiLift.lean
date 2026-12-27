/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceQuasi
public import TopologyByExample.Spaces.MooreTraceTopology

/-!
# Quasi-developments from a suitable base

Give a whole level the same cutoff. At an original point with a unique
member of the level, a single trimming makes its star small.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces.Data

open Set Space Topology

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem quasi {D : ℕ → Set (Set X)} (h : UniqueLevels D) (hd : ∀ n, D n ⊆ M.base) :
    QuasiDevelopable M.Space := by
  let i (n : ℕ) (V : D n) : M.base := ⟨V.val, hd n V.property⟩
  let F (p : ℕ × ℕ) := range (fun V ↦ M.patch (i p.1 V) p.2)
  let G : ℕ → Set (Set M.Space)
    | 0 => range (fun n ↦ {added n})
    | p + 1 => F (Nat.unpair p)
  refine ⟨G, ?_, ?_⟩
  · rintro (_ | p) _ ⟨V, rfl⟩
    · exact M.singleton_open _
    exact M.patch_open _ _
  rintro (x | n) U hu hp
  · obtain ⟨j, k, hx, hs⟩ := patch_of_open hu hp
    obtain ⟨m, W, hw, hwx, ht, he⟩ := h.2 x _ (M.basis.isOpen j.property) hx
    let a : D m := ⟨W, hw⟩
    obtain ⟨l, hl⟩ := patch_inside (i := i m a) (j := j) ht k
    refine ⟨Nat.pair m l + 1, ?_⟩
    simp only [G, Nat.unpair_pair]
    dsimp only [F]
    refine ⟨⟨M.patch (i m a) l, ⟨a, rfl⟩, old_patch.mpr hwx⟩, ?_⟩
    rintro _ ⟨V, rfl⟩ hv
    have ha : V = a := Subtype.ext (he _ V.property (old_patch.mp hv))
    rw [ha]
    exact hl.trans hs
  refine ⟨0, ⟨_, mem_range_self n, rfl⟩, ?_⟩
  rintro _ ⟨m, rfl⟩ hm
  exact singleton_subset_iff.mpr ((mem_singleton_iff.mp hm) ▸ hp)

end TopologyByExample.MooreTraces.Data
