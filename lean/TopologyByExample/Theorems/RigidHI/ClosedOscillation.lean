/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.Oscillation

/-!
# The closed graph of a radial oscillation

Include the entire cluster continuum over radius zero. At a
positive radius use continuity, and at zero separate a point
outside the continuum from a neighborhood of the continuum.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open scoped unitInterval
open Filter

namespace Oscillation

variable {Y : Type*} [TopologicalSpace Y] {S : Set Y} (W : Oscillation S)

/-- The graph at positive radii with the limiting continuum added at zero. -/
def Allowed (r : ℝ) (y : Y) : Prop :=
  (r = 0 ∧ y ∈ S) ∨ (0 < r ∧ y = W.w r)

theorem zero (y : Y) : W.Allowed 0 y ↔ y ∈ S := by simp [Allowed]

theorem pos {r : ℝ} (hr : 0 < r) (y : Y) : W.Allowed r y ↔ y = W.w r := by
  simp [Allowed, hr.ne', hr]

theorem closed [T3Space Y] (hS : IsClosed S) {X : Type*} [TopologicalSpace X]
    {r : X → ℝ} {g : X → Y} (hr : Continuous r) (hg : Continuous g) :
    IsClosed {x | W.Allowed (r x) (g x)} := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_)
  intro x hx
  change ¬ W.Allowed (r x) (g x) at hx
  rcases lt_trichotomy (r x) 0 with h | h | h
  · filter_upwards [hr.continuousAt (gt_mem_nhds h)] with z hz
    exact fun e ↦ e.elim (fun e ↦ (show r z < 0 from hz).ne e.1)
      (fun e ↦ (show r z < 0 from hz).asymm e.1)
  · have h' : g x ∈ Sᶜ := fun e ↦ hx (.inl ⟨h, e⟩)
    obtain ⟨V, hv, hc, hd⟩ := exists_mem_nhds_isClosed_subset
      (hS.isOpen_compl.mem_nhds h')
    obtain ⟨δ, hδ, hu⟩ := W.near Vᶜ hc.isOpen_compl (fun _ hs hv' ↦ hd hv' hs)
    filter_upwards [hg.continuousAt hv, hr.continuousAt (gt_mem_nhds (h.trans_lt hδ))]
      with z hz hz'
    rintro (⟨_, he⟩ | ⟨hr', he⟩)
    · exact hd hz he
    · exact hu _ ⟨hr', hz'⟩ (he ▸ hz)
  · have hw : ContinuousAt (W.w ∘ r) x :=
      (W.cont.continuousAt (Ioi_mem_nhds h)).comp hr.continuousAt
    have hne : g x ≠ (W.w ∘ r) x := fun e ↦ hx (.inr ⟨h, e⟩)
    filter_upwards [hr.continuousAt (lt_mem_nhds h),
      (hg.continuousAt.prodMk_nhds hw) (isClosed_diagonal.isOpen_compl.mem_nhds hne)]
      with z hz hz'
    exact fun he ↦ hz' ((W.pos hz _).mp he)

end Oscillation

end TopologyByExample.RigidHI
