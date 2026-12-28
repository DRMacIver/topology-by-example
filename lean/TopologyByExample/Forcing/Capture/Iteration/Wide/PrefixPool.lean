/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Compare
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Models

/-!
# Conditions on a prefix in the smaller preparation

The anchors of a restricted preparation are exactly the anchors supported
there. No additional countable graphs appear in the larger preparation,
so both the conditions and the comparison of conditions can be computed
using just the smaller preparation and the earlier rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A partial function between old sets whose domain is countable is old. -/
theorem CaptureStart.FixedCounts.old_partial {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] {D E p : ZFSet.{u}}
    (h : CaptureStart.FixedCounts V W) (hd : D ∈ V) (he : E ∈ V)
    (hp : p ∈ W) (hs : p ⊆ ZFSet.prod D E) (hf : IsFunction p)
    (hc : IsCountableIn W (dom p)) : p ∈ V :=
  h.old _ (prod_mem hd he) _ hp hs
    (CaptureStart.graph_countable (dom_mem hp) hc hp hf.isFunc_dom_ran)

namespace CaptureWide

open CapturePatterns CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {D E F j f p : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The wide plan on the prepared family of anchors. -/
def widePlan {hd : D ∈ M.carrier} (hg : IsGeneric (prep hd true) G) (ho : D.IsOrdinal) :
    Plan (M.extend _ hg).carrier true :=
  ⟨D, anchors hg, generic_system hg, ho⟩

namespace Division

variable (d : Division M.carrier D E F) (hg : IsGeneric (prep d.whole true) G)
  (ho : D.IsOrdinal) (he : E.IsOrdinal)
include d hg ho he

/-- The validity test at an earlier cut uses only the preparation through that cut. -/
theorem valid_iff (hj : j ⊆ E) :
    (widePlan hg ho).Valid j p ↔ (widePlan (d.first hg) he).Valid j p := by
  have h := (d.over hg).fixed
  have hi : (widePlan hg ho).indices = (widePlan (d.first hg) he).indices := h.aleph1
  have ha : entries (M.extend _ hg).carrier true = entries (d.earlier hg).carrier true := by
    change ZFSet.prod (aleph1In _) (aleph1In _) = ZFSet.prod (aleph1In _) (aleph1In _)
    rw [h.aleph1]
  constructor
  · intro hp
    have hs : p ⊆ ZFSet.prod E (entries (d.earlier hg).carrier true) := by
      rw [← ha]
      intro z hz
      obtain ⟨k, -, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hp.sub hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hj (hp.bound (mem_dom.mpr ⟨_, hz⟩)), ha⟩
    refine ⟨h.old_partial ((d.earlier_fixed hg).sub d.left) (entries_mem true)
      hp.mem hs hp.fn hp.countable, hs, hp.fn, hp.bound, ?_⟩
    have hv : guide p (widePlan hg ho).indices ∈ anchors hg :=
      (patterns_eq_anchors hg) ▸ hp.pattern
    rw [← hi]
    change guide p _ ∈ patterns (d.earlier hg).carrier E (anchors (d.first hg)) true
    rw [patterns_eq_anchors (d.first hg), mem_anchors_project hg d.left d.sub_left]
    refine ⟨hv, ?_⟩
    obtain ⟨hm, hp', hf, hc⟩ := (mem_assignments d.whole).mp (anchors_sub hg hv)
    refine (mem_assignments d.left).mpr ⟨hm, ?_, hf, hc⟩
    intro z hz
    obtain ⟨k, -, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hp' hz)
    have hk : k ∈ dom p := hp.dom_eq ▸ mem_dom.mpr ⟨a, hz⟩
    exact ZFSet.pair_mem_prod.mpr ⟨hj (hp.bound hk), ha⟩
  intro hp
  refine ⟨h.sub hp.mem, ?_, hp.fn, hp.bound, ?_⟩
  · rw [ha]
    intro z hz
    obtain ⟨k, hk, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hp.sub hz)
    exact ZFSet.pair_mem_prod.mpr ⟨d.sub_left hk, ha⟩
  have hv : guide p (widePlan (d.first hg) he).indices ∈ anchors (d.first hg) :=
    (patterns_eq_anchors (d.first hg)) ▸ hp.pattern
  rw [hi]
  exact (generic_system hg).anchor ((mem_anchors_project hg d.left d.sub_left).mp hv).1

/-- Equality of the actual sets of conditions, without any change of coding. -/
theorem pool_eq (hj : j ⊆ E) :
    (widePlan hg ho).pool j = (widePlan (d.first hg) he).pool j := by
  ext p
  rw [mem_pool, mem_pool, d.valid_iff hg ho he hj]

/-- Equality of the order relations at an earlier cut. -/
theorem rel_eq (hj : j ⊆ E) :
    (widePlan hg ho).rel f j = (widePlan (d.first hg) he).rel f j := by
  rw [rel, rel, d.pool_eq hg ho he hj]

end Division

end CaptureWide

end TopologyByExample.Forcing
