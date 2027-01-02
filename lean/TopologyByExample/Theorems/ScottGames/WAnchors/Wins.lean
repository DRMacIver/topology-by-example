/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.NoPrepare

/-!
# Winning at the additional minimal points

Each old point has all its old moves. At an added point corresponding
to a compact target K the player uses the strategy around K, interpreting
a reply at the new point itself as a fixed member of K. A finite target
in a W-space is handled by combining strategies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.WAnchors

open ScottGame

namespace Add

variable {X I : Type} [TopologicalSpace X] {Q : I → Set X}

theorem win_atom {i : I} (h : WinsAround (Q i)) :
    WinsAround ({atom i} : Set (Add Q)) := by
  rcases (Q i).eq_empty_or_nonempty with hq | ⟨q, hq⟩
  · exact WinsAround.of_open (by
      simpa [hq] using (open_one (Q := Q) (i := i) (V := ∅) isOpen_empty hq.subset))
  let r (y : Add Q) := match y with
    | old x => x
    | atom _ => q
  apply h.transfer r (fun U ↦ insert (atom i) (old '' U))
  · intro U ho hs
    refine ⟨open_one ho hs, singleton_subset_iff.mpr (mem_insert _ _), ?_⟩
    rintro _ (rfl | ⟨x, hx, rfl⟩)
    · exact hs hq
    exact hx
  intro V hv hs
  have hm := singleton_subset_iff.mp hs
  refine ⟨_, hv.1, hv.2 _ hm, fun _ ↦ ?_⟩
  rintro _ ⟨(rfl | ⟨x, _, rfl⟩), hx⟩
  · exact hm
  exact hx

theorem win (h : WSpace X) (hq : ∀ i, WinsAround (Q i)) :
    WSpace (Add Q) := by
  apply wSpace_iff.mpr
  rintro (x | i)
  · have : Nonempty X := ⟨x⟩
    simpa only [image_singleton] using
      ((wSpace_iff.mp h x).image (continuous_old (Q := Q)) (fun _ _ eq ↦ old.inj eq)
        fun _ hh ↦ open_old hh)
  exact win_atom (hq i)

end Add

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

theorem win_Y : WSpace Y := by
  exact Add.win w_space fun i ↦ compact_wins (compact_family (by_cut i))

theorem win_core : WinsAround Prep.core := by
  have he : IsOpenEmbedding up := IsOpenEmbedding.of_continuous_injective_isOpenMap
    Add.continuous_old (fun _ _ h ↦ Add.old.inj h) (fun _ h ↦ Add.open_old h)
  have hs : Prep.core ⊆ range up := by
    rintro y hy
    obtain ⟨u, e⟩ := in_piece hy.1
    exact ⟨_, e.symm⟩
  have ht := image_preimage_eq_of_subset hs
  have hk : IsCompact (up ⁻¹' Prep.core) := he.toIsEmbedding.isCompact_iff.mpr
    (ht.symm ▸ Prep.compact_core)
  exact ht ▸ (compact_wins hk).image he.continuous he.injective he.isOpenMap

theorem win_Z : WSpace Prep.Z := by
  have : WSpace Prep.First := Add.win win_Y fun _ ↦ win_core
  exact Add.win this fun _ ↦ WinsAround.finite ((finite_singleton _).insert _)

end TopologyByExample.WAnchors
