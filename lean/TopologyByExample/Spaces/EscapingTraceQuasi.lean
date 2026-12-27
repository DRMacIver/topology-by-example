/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceTopology
public import TopologyByExample.Spaces.MooreTraceQuasi

/-!
# Quasi-developments without avoidance

Use separate levels for integer singletons, tails, and lifted families
with a common cutoff. Only selected levels need to cover each point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space MooreTraces

variable {X : Type} [TopologicalSpace X] (M : EscapingTraces.Data X)

theorem quasi {D : ℕ → Set (Set X)} (h : UniqueLevels D)
    (hd : ∀ n, D n ⊆ M.core.base) : QuasiDevelopable M.Space := by
  let i (n : ℕ) (V : D n) : M.core.base := ⟨V.val, hd n V.property⟩
  let F : ℕ × ℕ → Set (Set M.Space)
    | (0, k) => range (fun a ↦ M.tail a k)
    | (n + 1, k) => range (fun V ↦ M.patch (i n V) k)
  let G : ℕ → Set (Set M.Space)
    | 0 => range (fun n ↦ {added n})
    | p + 1 => F (Nat.unpair p)
  refine ⟨G, ?_, ?_⟩
  · rintro (_ | p) U hu
    · obtain ⟨n, rfl⟩ := hu
      exact M.singleton_open _
    simp only [G] at hu
    generalize Nat.unpair p = a at hu
    rcases a with ⟨_ | n, k⟩
    · obtain ⟨a, rfl⟩ := hu
      exact M.tail_open _ _
    obtain ⟨V, rfl⟩ := hu
    exact M.patch_open _ _
  rintro (x | n | a) U hu hp
  · obtain ⟨j, k, hx, hs⟩ := patch_of_open hu hp
    obtain ⟨m, W, hw, hwx, ht, he⟩ := h.2 x _ (M.core.basis.isOpen j.property) hx
    let a : D m := ⟨W, hw⟩
    obtain ⟨l, hl⟩ := patch_inside (M := M) (i := i m a) (j := j) ht k
    refine ⟨Nat.pair (m + 1) l + 1, ?_⟩
    simp only [G, Nat.unpair_pair, F]
    refine ⟨⟨M.patch (i m a) l, ⟨a, rfl⟩, old_patch.mpr hwx⟩, ?_⟩
    rintro _ ⟨V, rfl⟩ hv
    have ha : V = a := Subtype.ext (he _ V.property (old_patch.mp hv))
    rw [ha]
    exact hl.trans hs
  · refine ⟨0, ⟨_, mem_range_self n, rfl⟩, ?_⟩
    rintro _ ⟨m, rfl⟩ hm
    exact singleton_subset_iff.mpr ((mem_singleton_iff.mp hm) ▸ hp)
  obtain ⟨k, hk⟩ := tail_of_open hu hp
  refine ⟨Nat.pair 0 k + 1, ?_⟩
  simp only [G, Nat.unpair_pair, F]
  refine ⟨⟨_, mem_range_self a, limit_tail.mpr rfl⟩, ?_⟩
  rintro _ ⟨b, rfl⟩ hb
  obtain rfl := limit_tail.mp hb
  exact hk

end TopologyByExample.EscapingTraces.Data
