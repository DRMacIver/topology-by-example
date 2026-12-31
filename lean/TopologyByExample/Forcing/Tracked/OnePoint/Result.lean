/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.OnePoint.Good
public import TopologyByExample.Forcing.Tracked.Selections.Result
public import TopologyByExample.Forcing.OstaszewskiTrees.CompactBridge
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.SubOstaszewski.Preserve
import TopologyByExample.Forcing.OstaszewskiFull.Ground
import TopologyByExample.Forcing.Constructible.Consequences
import TopologyByExample.Forcing.Combinatorics.Club

/-!
# The thinning principle and a countably compact dense system under GCH

Start with a full system from diamond. The preparatory stages use
the thinning test for its one-point compactification. In the final
model every uncountable set reaches all the ordinal tails. Countable
witnesses at the extra point and saturation give density at all
sufficiently late points of the original system.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SubOstaszewski

namespace Tracked.OnePoint

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {H : ZFSet.{u}}

/-- The retained closure property implies density in the extension. -/
theorem dense (hH : H ∈ V) (h : IsDenseSystemIn V H) (ho : aleph1In W = aleph1In V)
    (hg : (space V H).Good W) (hc : (space V H).Close W) : IsDenseIn W H := by
  intro D hD hs hn
  have hs' : D ⊆ aleph1In V := ho ▸ hs
  have hp : aleph1In V ∈ (space V H).R := ZFSet.mem_singleton.mpr rfl
  obtain ⟨d, hd, hsub, hcnt, had⟩ := hc D hD hs' _ hp fun a ha ↦ by
    obtain ⟨x, hx, hax⟩ := unbounded_of_uncountable_aleph1 hD hs hn a ha
    exact ⟨x, hx, at_iff.mpr ⟨rfl, ho ▸ ha, hs' hx, hax⟩⟩
  obtain ⟨a, ha, ht⟩ := hg.sat d hd (hsub.trans hs') hcnt _ hp had
  refine ⟨a, ha, fun x hx hax ↦ ?_⟩
  have hx' : x ∈ aleph1In V := ho ▸ hx
  exact (adh_iff h hH hx').mp ((ht x hx' (at_iff.mpr ⟨rfl, ho ▸ ha, hx', hax⟩)).mono hsub)

end Tracked.OnePoint

namespace UniverseProfile

open Tracked.OnePoint

/-- The thinning principle and a countably compact dense system hold in one model of GCH. -/
theorem exists_gch_normal_dense :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ ExistsCompactDenseSystemIn N.carrier ∧
      Tracked.Selections.Principle N.carrier := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨H, hH, h, hf⟩ := exists_fullSystem_of_diamondIn hd
  have hh : IsHitIn 1 M.carrier H := (isHitIn_top.mpr hf).mono_width le_top
  obtain ⟨N, hg', hp, hs, ho, hn, hT, hc⟩ := Tracked.Selections.exists_last (M := M) hg
    (good hH h hh) rfl (open_subspace h hH) (close hH h) (stable hH h hh)
  exact ⟨N, hg', ⟨H, hs hH, h.mono hs ho (dense hH h ho hT hc),
    compact_in (h.isCompactIn hf) ho hn⟩, hp⟩

assert_standard_axioms exists_gch_normal_dense

end UniverseProfile

end TopologyByExample.Forcing
