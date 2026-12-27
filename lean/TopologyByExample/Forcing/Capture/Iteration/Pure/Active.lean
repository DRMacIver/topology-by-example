/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Pattern
public import TopologyByExample.Forcing.Capture.Iteration.Pure.ProjectedDecision
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Stable

/-!
# The countable part of a product antichain seen on one pattern

After forcing the suffix pattern, the projections of the compatible
members form an antichain of the old prefix. This gives an old countable
family covering exactly those choices that matter on the pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i j k f p q r w z y a b t s E A X Y : ZFSet.{u}}

open CaptureEvents CapturePatterns CaptureStart

variable {I : C.Iter f i} {B : ZFSet.{u}}

namespace Iter.Decision

variable (D : I.Decision E t A)
include D

/-- Count the members of a product antichain which are contained in a
fixed suffix assignment in a larger model. -/
theorem count_in {W : Set ZFSet.{u}} [TransitiveModel W] (h : V ⊆ W)
    (hc : ThinIn W I.poset) (hs : IsFunction s) (hb : B ∈ W) (hba : B ⊆ A)
    (hw : ∀ p w, ZFSet.pair p w ∈ B → w ⊆ s) : IsCountableIn W B := by
  have hdom {p} (hp : p ∈ dom B) : p ∈ I.poset.P :=
    (ZFSet.pair_mem_prod.mp (D.max.1.1 (hba (mem_dom.mp hp).choose_spec))).1
  have ht : IsCountableIn W (dom B) := by
    refine hc _ (dom_mem hb) (fun _ hp ↦ hdom hp) ?_
    intro p hp q hq hn h
    obtain ⟨w, hw'⟩ := mem_dom.mp hp
    obtain ⟨z, hz'⟩ := mem_dom.mp hq
    exact hn (ZFSet.pair_inj.mp (D.unique hs (hba hw') (hba hz') (hw _ _ hw')
      (hw _ _ hz') h)).1
  have hv := h (C.sys.tail I.mem).P_mem
  refine SouslinPair.countable_of_relation hb (dom_mem hb) ht
    (R := fun z p ↦ ∃ w ∈ (C.sys.tail I.mem).P, z = ZFSet.pair p w) (by zfdef) ?_ ?_
  · intro z hz
    obtain ⟨p, -, w, hw, rfl⟩ := ZFSet.mem_prod.mp (D.max.1.1 (hba hz))
    exact ⟨_, mem_dom.mpr ⟨w, hz⟩, _, hw, rfl⟩
  rintro _ hz _ hz' _ hp ⟨_, -, rfl⟩ ⟨_, -, rfl⟩
  exact D.unique hs (hba hz) (hba hz') (hw _ _ hz) (hw _ _ hz')
    ⟨_, hdom hp, .refl (hdom hp), .refl (hdom hp)⟩


/-- There is one old countable bound for all members which match. -/
theorem active (hs : C.Pattern i s) (hc : C.Sound f i) :
    ∃ B ∈ V, B ⊆ A ∧ IsCountableIn V B ∧
      ∀ p w, ZFSet.pair p w ∈ A → w ⊆ s → ZFSet.pair p w ∈ B := by
  cases wide
  · exact ⟨A, D.mem, fun _ h ↦ h, D.countable hc, fun _ _ h _ ↦ h⟩
  have hH := hs.generic rfl I.mem
  obtain ⟨h, ht⟩ := hc.stable rfl I _ hH
  let W := genericExtension V (C.tails i) (C.follows i s)
  let : TransitiveModel W := transitiveModel_genericExtension hH
  let B := ZFSet.sep (fun u ↦ ∃ p ∈ dom A, ∃ w ∈ ran A,
    u = ZFSet.pair p w ∧ w ⊆ System.total hH) A
  have hA : A ∈ W := h.sub D.mem
  have hd : dom A ∈ W := dom_mem hA
  have hr : ran A ∈ W := ran_mem hA
  have hm : System.total hH ∈ W := System.total_mem hH
  have hb : B ∈ W := sep_mem_of_definable (by zfdef) hA
  have hw : IsCountableIn W B := by
    refine D.count_in h.sub ht hs.fn hb ZFSet.sep_subset ?_
    intro p w hw
    obtain ⟨ha, _, _, _, _, he, hu⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ((System.mem_iff_sub_total hH (ZFSet.pair_mem_prod.mp (D.max.1.1 ha)).2).mpr hu).2
  have hB := h.old _ D.mem _ hb ZFSet.sep_subset hw
  refine ⟨_, hB, ZFSet.sep_subset, h.down hB hw, fun p w hp hu ↦ ?_⟩
  exact ZFSet.mem_sep.mpr ⟨hp, p, mem_dom.mpr ⟨w, hp⟩, w, mem_ran.mpr ⟨p, hp⟩, rfl,
    System.sub_total hH (show w ∈ C.follows i s from
      ⟨(ZFSet.pair_mem_prod.mp (D.max.1.1 hp)).2, hu⟩)⟩

/-- The prefix supports that can matter form an old countable set. -/
theorem active_support (hs : C.Pattern i s) (hc : C.Sound f i) :
    ∃ X ∈ V, X ⊆ i ∧ IsCountableIn V X ∧
      ∀ p w, ZFSet.pair p w ∈ A → w ⊆ s → dom p ⊆ X := by
  obtain ⟨B, hb, hsub, hcnt, h⟩ := D.active hs hc
  have hp {p} (h : p ∈ dom B) :=
    I.mem_iff.mp (ZFSet.pair_mem_prod.mp (D.max.1.1 (hsub (mem_dom.mp h).choose_spec))).1
  refine ⟨_, support_mem (dom_mem hb), ?_,
    hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      (dom_mem hb) (dom_countable hb hcnt) (fun _ h ↦ (hp h).countable), ?_⟩
  · intro k hk
    obtain ⟨p, h, hk⟩ := mem_support.mp hk
    exact (hp h).bound hk
  exact fun _ _ h' hs _ hk ↦ mem_support.mpr ⟨_, mem_dom.mpr ⟨_, h _ _ h' hs⟩, hk⟩

end Iter.Decision

end Plan

end TopologyByExample.Forcing.CaptureIteration
