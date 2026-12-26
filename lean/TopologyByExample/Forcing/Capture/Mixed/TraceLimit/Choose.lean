/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Realizes

/-!
# Choosing the next model condition and a reduction

Meet a dense trace with a condition that still admits the current
trace. Then choose a reduction at the next cut with the same
property. Both choices use the masterhood of any lower bound of the
trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

open CaptureStages CaptureIteration

variable {O : ZFSet.{u}}

/-- Within a model dense set, select a strengthening which is still
compatible with the prescribed trace. -/
theorem Equipped.pick_dense (h : Equipped P Q θ K) (hc : Cut P Q)
    (ht : Trace P K g) (hb : ∃ r, r ∈ bounds P g) (hp : p ∈ K)
    (hr : Ready P Q g p) (hd : D ∈ K) (hs : D ⊆ Q.P) (hh : Q.IsDense D) :
    ∃ q ∈ D, q ∈ K ∧ Q.Le q p ∧ Ready P Q g q := by
  let A := ZFSet.sep (fun q ↦ Q.Le q p) D
  have ha : A ∈ K := h.model.sep hd (PureDelta0.pair_mem 0 1 2) [p, Q.le]
    (by simp [hp, h.relation]) fun _ _ ↦ Iff.rfl
  obtain ⟨d, hd, hd'⟩ := hr
  obtain ⟨hdp, hd'⟩ := mem_shadow.mp hd'
  have hdA : d ∈ cover P Q A := by
    refine mem_cover.mpr ⟨hdp, fun r hr hl ↦ ?_⟩
    obtain ⟨w, hw, hwr, hwp⟩ := hd' _ hr hl
    obtain ⟨q, hq, hqw⟩ := hh _ hw
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hq, hqw.trans hwp⟩, q, hs hq, hqw.trans hwr, .refl (hs hq)⟩
  obtain ⟨r, hb⟩ := hb
  obtain ⟨q, hq, hk, hr⟩ := h.pick hc ha ht hb ⟨_, hd, hdA⟩
  exact ⟨_, (ZFSet.mem_sep.mp hq).1, hk, (ZFSet.mem_sep.mp hq).2, hr⟩

namespace Site

variable (s : Site Λ X)

/-- The two orders read at the endpoint are complete suborders there. -/
theorem far_cut (ha : a ∈ s.I) : Cut (s.far ha) (Λ.order s.hg) :=
  between (Λ.old_live s.hg (s.indices ha) (s.below ha)) (Λ.live s.hg)
    (s.indices ha) s.hi (s.below ha)

/-- A listed order and the final order belong to the lifted base model. -/
theorem far_model (ha : a ∈ s.I) :
    Equipped (s.far ha) (Λ.order s.hg) s.θ (Λ.view s.hg s.K) :=
  equipped s.data.base s.hg s.data.model s.data.sub s.endpoint (s.indices ha)
    (s.member ha) (s.below ha)

/-- A condition of the smaller order has the same shadow at a listed
cut when computed from the final order. -/
theorem same_shadow (ha : a ∈ s.I) (hp : p ∈ s.U) :
    shadow (s.far ha) (Λ.order s.hg) p = shadow (s.old ha) s.ambient p := by
  have h := between (Λ.old_live s.hg (s.indices ha) (s.below ha))
    (Λ.old_live s.hg s.hσ s.le) (s.indices ha) s.hσ (s.inside ha)
  have h' := between (Λ.old_live s.hg s.hσ s.le) (Λ.live s.hg) s.hσ s.hi s.le
  rw [h.shadow_later h' (s.bound hp)]
  change shadow (s.far ha) (Λ.old s.hg s.hσ s.le) p = _
  rw [s.unchanged ha, Λ.old_eq s.hg s.hσ s.le]
  rfl

/-- Meeting a duty and preparing the next intermediate extension. -/
theorem choose (ha : a ∈ s.I) (hb : b ∈ s.I) (hab : a ∈ b)
    (hs : s.board.Start ha g p) (hz : z ∈ s.Z) :
    ∃ q ∈ s.U, q ∈ z ∧ (Λ.order s.hg).Le q p ∧
      ∃ d ∈ (s.far hb).P, d ∈ Λ.view (s.local_gen hb) s.K ∧
        Ready (s.far ha) (s.far hb) g d ∧ d ∈ shadow (s.far hb) (Λ.order s.hg) q := by
  have h := s.seed ha hs
  have ht := s.data.old_trace s.hg s.transfer (s.indices ha) (s.member ha) s.endpoint
    (s.below ha) (s.local_gen ha) h.trace h.bound
  have hv : ∃ r, r ∈ bounds (s.far ha) g := by
    unfold far
    rw [Λ.old_eq]
    exact h.bound
  obtain ⟨D, hd, hD, hh, rfl⟩ := (s.duties z).mp hz
  have hr : Ready (s.far ha) (Λ.order s.hg) g p := by
    unfold Ready
    rw [s.same_shadow ha hs.point]
    exact hs.ready
  obtain ⟨q, hq, hk, hqp, hr'⟩ := (s.far_model ha).pick_dense (s.far_cut ha) ht hv
    (ZFSet.mem_inter.mp hs.point).2 hr hd hD hh
  refine ⟨_, ZFSet.mem_inter.mpr ⟨hD hq, hk⟩, ZFSet.mem_inter.mpr ⟨hq, hk⟩, hqp, ?_⟩
  have hu := s.far_model ha
  have hu' := s.far_model hb
  have he : Equipped (s.far ha) (s.far hb) s.θ (Λ.view s.hg s.K) :=
    ⟨hu.model, hu.first, hu.le, hu'.first, hu'.le⟩
  have hc := (Λ.old_live s.hg (s.indices hb) (s.below hb)).cut hab
    (Λ.old_live s.hg (s.indices ha) (s.below ha)).code
  obtain ⟨r, hv⟩ := hv
  obtain ⟨d, hd', hdk, hrd⟩ := he.pick hc (hu'.shadow_mem hk) ht hv (by
    rw [hc.project_shadow (s.far_cut hb)]
    exact hr')
  have hdP := (mem_shadow.mp hd').1
  have hdk' := (s.transfer _ s.hg _ (s.indices hb) (s.below hb) _ _
    s.data.model s.data.sub s.endpoint (s.member hb)).2.1 _ hdP hdk
  exact ⟨_, hdP, hdk', hrd, hd'⟩

end Site

end TopologyByExample.Forcing.CaptureNoNew
