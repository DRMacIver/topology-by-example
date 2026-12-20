/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.ApproxSafe
public import TopologyByExample.Forcing.Miller.ScheduleStep

/-!
# Realising the approximation requirement at one node

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

namespace MillerApprox

open TransitiveModel

attribute [local instance] millerTreeIteration

namespace Site

/-- Thin the Miller tree, make the chosen continuations dense by
strengthening the prefix, then mix their tails over the successor stage. -/
theorem step (a : Site.{u}) {x : ZFSet.{u}} (hxm : x ∈ a.M.carrier)
    (hxn : IsName a.R.P x) : Step a x := by
  intro s hs n p hp ha L hL r hr
  obtain ⟨K, hK, hrK⟩ := exists_generic a.M a.P hr.mem_left
  have hg := hK.upward hrK hr.mem_right hr
  obtain ⟨T, hT, U, hu, V, hv, l, hl, hn, C, hC, hc, hpC, hcand, b, hconv⟩ :=
    a.convergence hK hp ha hg hxm hxn hs n L hL
  have hpost := post_active ha
  rw [← post_apply hp ha] at hT
  obtain ⟨u, hup, hug, heq, hur, hkeep⟩ := a.lift_keep hK (post_mem hp) hpost
    (by rwa [post_prev]) (zfNat_mem_omega n) hT hrK
  have hua := active_post hup hpost
  have hle (c) (h : c ∈ C) := (hcand c h).1
  have hsm := a.M.model.trans (finSeqs_mem_of_mem omega_mem) hs
  have hum := a.M.model.trans a.pool_mem hu
  have hvm := a.M.model.trans a.pool_mem hv
  have hlm := a.M.model.trans omega_mem hl
  have hsafe := a.safe_def hxm hxn hsm hum hvm hlm
  have hready (t) (ht : a.Q.Le t u) (htg : restrict t a.α ∈ K) :
      ¬ ¬ a.Ready x s U V l C t := by
    have hsub := (millerPoset_le_iff.mp (a.post_order hK ht hua htg)).2.2
    rw [heq] at hsub
    exact not_not.mpr (a.ready_of_converges hK ha hxm hxn hs hum hvm hlm
      hpC hle hconv (ht.trans hup) htg hsub)
  obtain ⟨u', hu', -, -, hd, he⟩ := a.avoid_post hK hup.mem_left hua hug
    (D := fun t ↦ ¬ a.Ready x s U V l C t) (a.ready_def hC hsafe).not hready
  obtain ⟨q, hq, hres, hkp, hall⟩ := treeIter_mix_range a.M a.hi a.top a.upper n L hL hp
    (hu'.trans hup) hC hc hle (fun c h ↦ (hcand c h).2) hsafe (by
      intro t ht
      obtain ⟨w, -, hw, hwc⟩ := not_not.mp (hd t ht)
      exact ⟨w, hw, hwc⟩)
  have hr' := csIter_le_restrict a.S a.lo a.hi hu'
  have hprev : restrict q a.α = restrict u' a.α := by rw [← hres, post_prev]
  refine ⟨q, ⟨hq, hkp⟩, hprev.symm ▸ hr'.trans hur, ?_, U, hu, V, hv, l, hl, hn, ?_⟩
  · intro G hG hqg
    rw [hprev] at hqg
    have huk := hkeep G hG (hG.upward hqg hr'.mem_right hr')
    rw [post_apply hp ha] at huk
    rw [← post_apply hq.mem_left (active hq ha), hres, he G hG hqg]
    exact huk
  intro v _ hvq
  obtain ⟨w, hw, t, -, c, -, hwc, hwt, hgood⟩ := hall v hvq
  exact ⟨w, hw.mem_left, hw, fun h ↦ hgood _ hwt.mem_left hwt (h.mono hwc)⟩

end Site

end MillerApprox

end TopologyByExample.Forcing
