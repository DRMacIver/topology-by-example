/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ConeBasis
public import TopologyByExample.Forcing.Capture.Frame.Events.Region
public import TopologyByExample.Forcing.Capture.Iteration.Pure.GuideDecisions

/-!
# Guide decisions as Boolean points

When the conditions of a guide form a directed family, a decision
procedure for internal events is equivalent to a decision procedure
for the Boolean completion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel


open CaptureEvents Filter

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {R : ZFSet.{u} → Prop}
  (h : P.ConeBasis {p | p ∈ P.P ∧ R p})

/-- Guide decisions are precisely the pure decisions of the basis. -/
theorem GuideDecisions.iff_decides : GuideDecisions P R ↔ h.Decides := by
  constructor
  · intro hd a
    have hc := (P.openRegion a).code omega_mem
    obtain ⟨p, hp, hr, hy | hn⟩ := hd omega_mem hc ZFSet.omega_zero
    · left
      refine ⟨p, ⟨hp, hr⟩, fun x hx ↦ ?_⟩
      exact (x.property.happens_openCode a ZFSet.omega_zero).mp
        (hy.truth hc.mem (empty_mem _) x.property hx)
    right
    exact ⟨p, ⟨hp, hr⟩, fun x hx ha ↦ hn.false hc x.property.toIsFilter hx
      ((x.property.happens_openCode a ZFSet.omega_zero).mpr ha)⟩
  intro hd T E t ht he hx
  have hv := trans ht hx
  rcases hd (he.value hv) with ⟨p, ⟨hp, hr⟩, hy⟩ | ⟨p, ⟨hp, hr⟩, hn⟩
  · exact ⟨p, hp, hr, .inl ((CaptureEvents.forces_iff he hv).mpr fun G hg h ↦
      (he.point_value hv hg).mp (hy ⟨G, hg⟩ h))⟩
  refine ⟨p, hp, hr, .inr ?_⟩
  intro q hq hqp ha
  obtain ⟨G, hg, hqG⟩ := exists_generic M P hq
  exact hn ⟨G, hg⟩ (hg.upward hqG hp hqp) ((he.point_value hv hg).mpr ⟨q, hqG, ha⟩)

end TopologyByExample.Forcing.CaptureIteration
