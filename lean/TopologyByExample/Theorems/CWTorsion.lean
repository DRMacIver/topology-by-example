/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWTorsionLift
public import TopologyByExample.Theorems.CWTorsionIntermediate
public import TopologyByExample.Theorems.CWCoverVanishing
public import TopologyByExample.Theorems.CWCyclicHomology
import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup

/-!
# Fundamental groups of compact connected aspherical CW complexes

A nontrivial torsion element would give an intermediate cover with nonzero
integral homology in arbitrarily high degrees. This contradicts the homology
bound for covers of compact CW complexes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes

universe u

/-- Every compact connected aspherical CW complex has torsion-free fundamental group. -/
theorem cw_compact_connected_aspherical_torsionFree {X : Type u} [TopologicalSpace X]
    [CWComplexSpace X] [CompactSpace X] [PreconnectedSpace X] [AsphericalSpace X] :
    TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun x g n hn hg ↦ ?_⟩
  by_contra hne
  let a := MulOpposite.op g
  have ha : a ≠ 1 := fun he ↦ hne (congrArg MulOpposite.unop he)
  have hpow : a ^ n = 1 := by
    change MulOpposite.op g ^ n = 1
    rw [← MulOpposite.op_pow, hg, MulOpposite.op_one]
  have hf := isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, hpow⟩
  let H := Subgroup.zpowers a
  have : Finite H := hf.finite_zpowers
  have : Nontrivial H := H.nontrivial_iff_ne_bot.mpr (Subgroup.zpowers_ne_bot.mpr ha)
  have : Nonempty X := ⟨x⟩
  have := cw_locallyPathConnected (X := X)
  have := cw_connected_nonempty_pathConnected (X := X)
  have := contractible_pathCover x
  have hp := PathCover.quotientCover (x := x) cw_compact_semilocallySimple
  obtain ⟨B, t, q, r, hq, hr, _⟩ := intermediate_cover H hp
  obtain ⟨N, hN⟩ := covering_compact_cw_vanishing hr
  obtain ⟨m, hm, hnt⟩ := cyclic_quotient_unbounded hq N
  obtain ⟨a, b, hab⟩ := hnt.exists_pair_ne
  exact hab ((hN m hm).elim a b)

end TopologyByExample.CWComplexes
