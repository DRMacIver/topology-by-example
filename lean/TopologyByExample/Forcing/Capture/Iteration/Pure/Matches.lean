/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Chains
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Joint
public import TopologyByExample.Forcing.Capture.Frame.Events.Connectives
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Restriction
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Suffix
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Projection

/-!
# Pure truth after a fixed pattern has been chosen

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k ℓ f p q r a b u w s t T E F Z d : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G H : Set ZFSet.{u}}

/-- The guide of a condition on the indicated interval is contained in `s`. -/
def Matches (i j s p : ZFSet.{u}) (Y : ZFSet.{u} := ZFSet.omega) : Prop :=
  restrict (guide p Y) (j \ i) ⊆ s

variable {Y : ZFSet.{u}}

/-- Matching on a segment persists under enlargement of the pattern. -/
theorem Matches.mono (h : Matches i j s p Y) (hs : s ⊆ w) : Matches i j w p Y :=
  fun _ hz ↦ hs (h hz)

/-- The pattern prescribes the guide at any coordinate in the segment. -/
theorem Matches.entry (h : Matches i j s p Y) (hk : k ∈ j) (hi : k ∉ i)
    (hp : ZFSet.pair k a ∈ guide p Y) : ZFSet.pair k a ∈ s :=
  h (pair_mem_restrict.mpr ⟨hp, ZFSet.mem_sdiff.mpr ⟨hk, hi⟩⟩)

/-- The restriction of a matching condition still matches. -/
theorem Matches.cut (h : Matches i k s p Y) (hjk : j ⊆ k) :
    Matches i j s (restrict p j) Y := by
  unfold Matches
  rw [guide_restrict]
  intro z hz
  obtain ⟨hp, ℓ, hℓ, a, rfl⟩ := mem_restrict.mp hz
  obtain ⟨hℓ, hi⟩ := ZFSet.mem_sdiff.mp hℓ
  exact h.entry (hjk hℓ) hi (pair_mem_restrict.mp hp).1

/-- The remaining segment also matches. -/
theorem Matches.tail (h : Matches i k s p Y) (hij : i ⊆ j) : Matches j k s p Y := by
  intro z hz
  obtain ⟨hp, ℓ, hℓ, a, rfl⟩ := mem_restrict.mp hz
  obtain ⟨hℓ, hj⟩ := ZFSet.mem_sdiff.mp hℓ
  exact h.entry hℓ (fun he ↦ hj (hij he)) hp

/-- Matching passes across a cut. -/
theorem Matches.join (h : Matches i j s (restrict p j) Y) (h' : Matches j k s p Y) :
    Matches i k s p Y := by
  intro z hz
  obtain ⟨hp, ℓ, hℓ, a, rfl⟩ := mem_restrict.mp hz
  obtain ⟨hℓ, hi⟩ := ZFSet.mem_sdiff.mp hℓ
  by_cases hj : ℓ ∈ j
  · exact h.entry hj hi (by rw [guide_restrict]; exact pair_mem_restrict.mpr ⟨hp, hj⟩)
  exact h'.entry hℓ hj hp

/-- Compatible preassigned guides agree on their common domain. -/
theorem Matches.agree (hp : Matches i j s p Y) (hq : Matches i j s q Y) (hs : IsFunction s) :
    Agree (restrict (guide p Y) (j \ i)) (restrict (guide q Y) (j \ i)) :=
  fun k m n h₁ h₂ ↦ hs.2 k m n (hp h₁) (hq h₂)

/-- At an empty segment every guide matches. -/
theorem matches_refl : Matches i i s p Y := by
  intro z hz
  obtain ⟨-, _, h, -⟩ := mem_restrict.mp hz
  exact ((ZFSet.mem_sdiff.mp h).2 (ZFSet.mem_sdiff.mp h).1).elim

namespace Iter

variable (I : C.Iter f i) (J : C.Iter f j)

/-- At this prefix a condition forces the event together with some part of the given
remaining pattern. -/
def Supported (I : C.Iter f i) (s E p t : ZFSet.{u}) : Prop :=
  ∃ b ∈ (C.sys.tail I.mem).P, b ⊆ s ∧
    CaptureEvents.Forces I.augmented E (ZFSet.pair p b) t

variable {I} in
/-- Strengthening the condition or adding to the pattern preserves support. -/
theorem Supported.mono (h : I.Supported s E p t) (hl : I.poset.Le q p) (hs : s ⊆ w) :
    I.Supported w E q t := by
  obtain ⟨b, hb, hbs, hf⟩ := h
  exact ⟨b, hb, fun _ hz ↦ hs (hbs hz), hf.mono (prodPoset_le_iff.mpr ⟨hl, .refl hb⟩)⟩

/-- Matching witness over a given prefix filter and remaining pattern. -/
def Witness (J : C.Iter f j) (i : ZFSet.{u}) (G : Set ZFSet.{u}) (s E t : ZFSet.{u}) : Prop :=
  ∃ a ∈ J.poset.P, restrict a i ∈ G ∧ Matches i j s a C.indices ∧ J.Supported s E a t

include I J

/-- Reading the projected relation after choosing a pattern. -/
theorem happens_rho (hij : i ⊆ j) (hG : IsGeneric I.poset G)
    (hH : IsGeneric (C.sys.tail I.mem) H) (ht : t ∈ T) :
    Happens (C.rho f i j T E) (joint G H) t ↔ J.Witness i G (System.total hH) E t := by
  constructor
  · rintro ⟨_, ⟨u, hu, w, hw, rfl⟩, ha⟩
    have hp : ZFSet.pair u w ∈ I.augmented.P :=
      ZFSet.pair_mem_prod.mpr ⟨hG.subset hu, hH.subset hw⟩
    obtain ⟨a, ha, b, hb, hf, hl, hs, hm⟩ := (I.at_rho J hp ht).mp ha
    exact ⟨a, ha, hG.upward hu hl.mem_right hl, Matches.mono hm (System.sub_total hH hw),
      b, hb, fun _ hz ↦ System.sub_total hH hw (hs hz), hf⟩
  rintro ⟨a, ha, hg, hm, b, hb, hs, hf⟩
  have hb' := System.mono (sdiff_mem C.sys.coords I.mem)
    (interval_sub hij (fun _ h ↦ h : C.κ ⊆ C.κ)) hb
  have hm' := System.mono (sdiff_mem C.sys.coords I.mem)
    (interval_sub (fun _ h ↦ h : i ⊆ i) J.sub) ((J.mem_iff.mp ha).suffix J.mem I.mem)
  obtain ⟨w, hw, hw₁, hw₂⟩ := hH.directed ((System.mem_iff_sub_total hH hb').mpr hs)
    ((System.mem_iff_sub_total hH hm').mpr hm)
  exact ⟨_, mem_joint.mpr ⟨hg, hw⟩,
    (I.at_rho J (ZFSet.pair_mem_prod.mpr ⟨hG.subset hg, hH.subset hw⟩) ht).mpr
      ⟨a, ha, b, hb, hf, .refl (hG.subset hg), (System.le_iff.mp hw₁).2.2,
        (System.le_iff.mp hw₂).2.2⟩⟩

end Iter

end Plan

end TopologyByExample.Forcing.CaptureIteration
