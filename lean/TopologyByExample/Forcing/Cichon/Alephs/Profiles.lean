/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.Lookup
public import TopologyByExample.Forcing.UniverseSpectrum.Rows.Snapshot

/-!
# Comparing two families of universes

The old profiles with a matching projection in the cube can be counted
without choosing a generic. A match is only on the five specified fields.
A mismatch rules out the entire profile at every vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Thinning UniverseProfile

namespace Five

/-- The profiles agreeing on the selected five fields with some gap pattern. -/
def candidates : List UniverseProfile := snapshot.filter (fun v => decide (key v ∈ keys))

theorem candidates_length : candidates.length = 53 := by
  rw [candidates, ← listed_eq_snapshot]
  decide +kernel

theorem groups :
    keys.map (fun k => (snapshot.filter fun v => decide (key v = k)).length) =
      [15, 12, 6, 6, 12, 2] := by
  rw [← listed_eq_snapshot]
  decide +kernel

theorem mem_candidates {v : UniverseProfile} :
    v ∈ candidates ↔ v ∈ snapshot ∧ ∃ e, projectProfile e v = v := by
  rw [candidates, List.mem_filter, decide_eq_true_iff, exists_fixed_iff]

end Five

open Five

variable {M : CTM.{u}} {D : ForcingDiagram M (Pattern 4)} (h : Cube D)

include h

theorem Cube.candidates_iff {G} (hg : IsGeneric D.full G) (v : UniverseProfile) :
    v ∈ candidates ↔ v ∈ snapshot ∧ ∃ e, Projected (D.model hg e).carrier v := by
  rw [mem_candidates, exists_fixed_iff, h.lookup hg v]

/-- A rejected profile fails at every vertex, including when reached by a quotient. -/
theorem Cube.reject {v : UniverseProfile} (hv : v ∈ snapshot) (hn : v ∉ candidates)
    {e : Pattern 4} {N : CTM.{u}} (hr : D.Reachable e N) : ¬ v.Holds N.carrier := by
  intro hN
  have hp : Projected N.carrier v := ⟨hN.ch, hN.largeBounding, hN.largeDominating,
    hN.largeCovering, hN.largeUniformity⟩
  exact hn (mem_candidates.mpr ⟨hv, e, (fixed_iff e v).mpr ((h.projected_iff hr v).mp hp)⟩)

end TopologyByExample.Forcing.Cichon
