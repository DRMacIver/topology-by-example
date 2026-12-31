/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Fixed

/-!
# The register and perfectness at later levels

A registered set carries a constant request for whole fibres over its own points.
Every neighbourhood in its lift therefore contains a point with a different
projection. This keeps the full lift perfect at every stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

/-- A registered perfect subset and its associated request. -/
def Plate (V : Set ZFSet.{u}) [TransitiveModel V] (a H Q j : ZFSet.{u}) : Prop :=
  j = ZFSet.pair (fst j) (snd j) ∧ fst j ∈ a ∧ snd j ⊆ apply H (fst j) ∧
    Perfect V (fst j) (snd j) ∧ fixed V (fst j) (snd j) (snd j) ∈ Q

/-- At most one entry at each earlier rank. -/
structure Register (V : Set ZFSet.{u}) [TransitiveModel V] (a H Q J : ZFSet.{u}) : Prop where
  mem : J ∈ V
  plate : ∀ j ∈ J, Plate V a H Q j
  unique : ∀ i ∈ J, ∀ j ∈ J, fst i = fst j → i = j

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {a b c H H' R Q Q' J j x : ZFSet.{u}}

theorem Plate.rank (h : Plate V a H Q j) : fst j ∈ a := h.2.1

theorem Plate.sub (h : Plate V a H Q j) : snd j ⊆ apply H (fst j) := h.2.2.1

theorem Plate.perfect (h : Plate V a H Q j) : Perfect V (fst j) (snd j) := h.2.2.2.1

theorem Plate.req (h : Plate V a H Q j) : fixed V (fst j) (snd j) (snd j) ∈ Q := h.2.2.2.2

theorem Plate.mono (h : Plate V a H Q j) (hl : a ⊆ b)
    (he : ∀ d ∈ a, apply H d = apply H' d) (hs : Q ⊆ Q') : Plate V b H' Q' j := by
  refine ⟨h.1, hl h.rank, ?_, h.perfect, hs h.req⟩
  rw [← he _ h.rank]
  exact h.sub

theorem Register.count (h : Register V a H Q J) (ha : a ∈ V) (hc : IsCountableIn V a) :
    IsCountableIn V J :=
  SouslinPair.countable_of_relation h.mem ha hc (R := fun j d ↦ d = fst j)
    (definable_fst.app (.var 1) (.var 0))
    (fun j hj ↦ ⟨_, (h.plate j hj).rank, rfl⟩)
    (fun i hi j hj _ _ he he' ↦ h.unique i hi j hj (he.symm.trans he'))

theorem Register.lift_closed (h : Register V a H Q J) (hf : Frame V a H)
    (hj : j ∈ J) (hb : b ∈ insert a a) (hl : fst j ⊆ b) :
    Closed V b (lift H b j) := by
  have hp := h.plate j hj
  have hi := before_last hp.rank
  refine ⟨fun _ hm ↦ (hf.closed _ hb).1 (mem_lift.mp hm).1, fun x hx hh ↦ ?_⟩
  have hx' : x ∈ apply H b := (hf.closed _ hb).2 x hx fun U hu ht ↦ by
    obtain ⟨y, hy, hy'⟩ := hh _ hu ht
    exact ⟨y, (mem_lift.mp hy).1, hy'⟩
  have hm := (hf.closed _ hi).1 (hf.down _ hi _ hb hl x hx')
  exact mem_lift.mpr ⟨hx', hp.perfect.1.2 _ hm
    (projected_adh (hf.at_mem hi) (hf.at_mem hb) hl hh (fun _ h ↦ (mem_lift.mp h).2))⟩

theorem Register.lift_ne (h : Register V a H Q J) (hf : Frame V a H)
    (hj : j ∈ J) (hb : b ∈ insert a a) (hl : fst j ⊆ b) : ∃ x, x ∈ lift H b j := by
  have hp := h.plate j hj
  obtain ⟨x, hx⟩ := hp.perfect.2.1
  obtain ⟨y, hy, he⟩ := hf.onto _ (before_last hp.rank) _ hb hl x (hp.sub hx)
  exact ⟨y, mem_lift.mpr ⟨hy, he ▸ hx⟩⟩

theorem Register.lifted (h : Register V a H Q J) (hw : Working V a H Q R)
    (hj : j ∈ J) (hb : b ∈ insert a a) (hl : fst j ⊆ b) :
    Perfect V b (lift H b j) := by
  have hp := h.plate _ hj
  have hf := hw.frame
  have hi := before_last hp.rank
  refine ⟨h.lift_closed hf hj hb hl, h.lift_ne hf hj hb hl, ?_⟩
  intro x hx U hu hh
  obtain ⟨hx, hx'⟩ := mem_lift.mp hx
  obtain ⟨z, hz, he⟩ := hf.project hb hx
  have hs := basic_support (hf.at_mem hb) hu
  have hz' : Hits z U := (inter_hits hs).mp (he ▸ hh)
  have hu' := basic_mono (hf.at_mem hb) hf.am (hf.below hb) hu
  have hD := hf.bound hi (snd_mem (trans h.mem hj)) hp.sub
  obtain ⟨d, hd, hne, hd'⟩ := hw.fixed_hit hp.req hD hx' hu' ⟨z, hz, cut_eq he hl, hz'⟩
  obtain ⟨y, hy, hy'⟩ := hf.project hi (hp.sub hd)
  have hcut : y ∩ b ∩ fst j = d := (cut_cut hl).trans hy'
  refine ⟨_, mem_lift.mpr ⟨hf.drop hb hy, hcut ▸ hd⟩, ?_, (inter_hits hs).mpr (hd' y hy hy')⟩
  exact fun he ↦ hne (hcut.symm.trans (congrArg (fun x ↦ x ∩ fst j) he))

theorem lift_congr (j : ZFSet.{u}) (he : apply H b = apply H' b) :
    lift H b j = lift H' b j := by rw [lift, lift, he]

end TopologyByExample.Forcing.SplittingLimit.Build
