/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.Keys
public import TopologyByExample.Forcing.Cichon.Alephs.Cube

/-!
# A precise lookup test for five universe properties

Each vertex has exactly one of the six signatures. This test
checks agreement on the selected five fields. It is a necessary
condition for a full realisation at the vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Thinning

namespace Five

/-- Extract the five selected fields. The last one is negated CH. -/
def key (v : UniverseProfile) : Key :=
  (v.largeBounding, v.largeUniformity, v.largeCovering, v.largeDominating, !v.ch)

theorem key_project (e : Pattern 4) (v : UniverseProfile) :
    key (projectProfile e v) = read e := by
  simp [key, projectProfile, read, large]

theorem fixed_iff (e : Pattern 4) (v : UniverseProfile) :
    projectProfile e v = v ↔ e ∈ fibre (key v) := by
  change _ ↔ read e = key v
  rw [← key_project e v]
  refine ⟨congrArg key, fun h => ?_⟩
  simp only [key, Prod.mk.injEq, Bool.not_inj_iff] at h
  obtain ⟨hb, hn, hc, hd, ht⟩ := h
  simp only [projectProfile] at hb hn hc hd ht ⊢
  rw [hb, hn, hc, hd, ht]

theorem exists_fixed_iff (v : UniverseProfile) :
    (∃ e, projectProfile e v = v) ↔ key v ∈ keys := by
  simp only [fixed_iff]
  exact nonempty_iff _

theorem key_eq {N : Set ZFSet.{u}} [TransitiveModel N] {v w : UniverseProfile}
    (h : Projected N v) (g : Projected N w) : key v = key w := by
  simp only [key, Prod.mk.injEq, Bool.not_inj_iff]
  exact ⟨Bool.eq_iff_iff.mpr (h.largeBounding.trans g.largeBounding.symm),
    Bool.eq_iff_iff.mpr (h.largeUniformity.trans g.largeUniformity.symm),
    Bool.eq_iff_iff.mpr (h.largeCovering.trans g.largeCovering.symm),
    Bool.eq_iff_iff.mpr (h.largeDominating.trans g.largeDominating.symm),
    Bool.eq_iff_iff.mpr (h.ch.trans g.ch.symm)⟩

end Five

open Five

variable {M : CTM.{u}} {D : ForcingDiagram M (Pattern 4)} (h : Cube D)

include h

/-- Exact test at any vertex, for every choice of generic there. -/
theorem Cube.projected_iff {e : Pattern 4} {N : CTM.{u}} (hr : D.Reachable e N)
    (v : UniverseProfile) : Projected N.carrier v ↔ e ∈ fibre (key v) := by
  have hp : Projected N.carrier (projectProfile e v) := by
    simpa only [Indices.pattern_consecutive] using h.2.projected h.1.codes hr v
  refine ⟨fun hv => (key_project e v).symm.trans (key_eq hp hv), fun he => ?_⟩
  rwa [(fixed_iff e v).mpr he] at hp

/-- For a fixed master generic, search its vertices by signature. -/
theorem Cube.lookup {G} (hg : IsGeneric D.full G) (v : UniverseProfile) :
    (∃ e, Projected (D.model hg e).carrier v) ↔ key v ∈ keys := by
  simp only [h.projected_iff (D.reachable hg _) v]
  exact nonempty_iff _

end TopologyByExample.Forcing.Cichon
