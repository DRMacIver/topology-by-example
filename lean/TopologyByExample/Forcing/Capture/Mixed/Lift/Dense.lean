/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Lift.Model
public import TopologyByExample.Forcing.Capture.Mixed.Lift.Through
public import TopologyByExample.Forcing.NoNewReals.Codes

/-!
# Dense sets of the tagged presentation

Untag the downward closure of a dense set. This gives an ordinary
two-step dense set whose swapped name is dense at the second stage.
Each hit by the model names has an original witness in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLift

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureStages

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier} {R : ForcedPosetData M P}
  {A B C D E F H I K L N Q T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}
  {Tg : Tags P (target R) i (first R)}

/-- Ordinary pairs extending a member of the given set. -/
def pull (t : Presented R i) (D : ZFSet.{u}) :=
  ZFSet.sep (fun a ↦ ∃ d ∈ D, t.poset.Le (ZFSet.pair i a) d) (twoStepP M P R)

/-- The pulled set is dense even with the original ordering. -/
theorem pull_dense {t₀ : Presented R i} (hd : t₀.poset.IsDense D) :
    (twoStepPoset M P R).IsDense (pull t₀ D) := by
  intro x hx
  obtain ⟨d, hD, hl⟩ := hd _ (t₀.tag hx)
  have h := t₀.mono hl
  rw [t₀.read_new hx] at h
  obtain ⟨b, hb, hbd, hbx⟩ := (sat_le.mp h).2.2 _ h.mem_left (.refl h.mem_left)
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hb, _, hD, t₀.tag_le hl.mem_left (sat_le.mpr (below hbd))⟩,
    hbx⟩

namespace Tagged

variable {t₀ : Presented R i} (h : Tagged t₀ θ K)
include h

/-- The pullback belongs to the elementary model. -/
theorem pull_mem (hd : D ∈ K) : pull t₀ D ∈ K :=
  h.model.sep h.pairs (PureDelta0.bex 1 (rnd_pureDelta0_pairPairMem 3 1 0 4))
    [D, i, t₀.poset.le] (by simp [hd, h.label, h.relation]) fun _ _ ↦ Iff.rfl

/-- Recover an original witness inside the model. -/
theorem witness (hd : D ∈ K) (ha : a ∈ K) (hh : a ∈ pull t₀ D) :
    ∃ d ∈ K, d ∈ D ∧ t₀.poset.Le (ZFSet.pair i a) d :=
  h.model.witness hd (PureDelta0.pair_mem 1 0 2) [ZFSet.pair i a, t₀.poset.le]
    (by simp [h.model.pair h.label ha, h.relation]) (fun _ _ ↦ Iff.rfl)
    (ZFSet.mem_sep.mp hh).2

/-- A model name for the entire second order, recovered solely from
the set of conditions. -/
theorem name :
    ∃ C ∈ K, IsName P.P C ∧ ∀ G, ∀ hg : IsGeneric P G, val G C = (R.eval hg).P := by
  have hd : (twoStepPoset M P R).IsDense (twoStepP M P R) :=
    fun _ hp ↦ ⟨_, hp, .refl hp⟩
  obtain ⟨C, -, hn, -, hc, hs, hv⟩ := twoStep_swapDense_name M P R h.model.mem
    h.model.regular h.model.omega h.model.elem h.pairs (fun _ h ↦ h) hd
  refine ⟨_, hc, hn, fun G hg ↦ ZFSet.ext fun r ↦ ⟨fun h ↦ (hv _ hg).1 h, fun hr ↦ ?_⟩⟩
  obtain ⟨p, hp, σ, ha, he⟩ := pair_for hg hr
  exact mem_val.mpr ⟨_, _, (hs _).mpr ⟨_, _, ha, rfl⟩, hp, he⟩

/-- A hit in the lifted inner model supplies an actual tagged pair in
the model with first coordinate in the prefix generic. -/
theorem lift (hP : P.P ∈ K) (hL : P.le ∈ K)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hg : IsGeneric P G) (hg' : NoNewReals.GenFor P K G)
    (hd : D ∈ K) (hD : t₀.poset.IsDense D)
    (hx : X ⊆ NoNewReals.names P K)
    (hm : ∀ E ∈ genericSubmodel P K G, E ⊆ (R.eval hg).P → (R.eval hg).IsDense E →
      ∃ σ ∈ X, val G σ ∈ E) :
    ∃ d ∈ K, d ∈ D ∧ ∃ a ∈ G, a ∈ K ∧ ∃ b ∈ NoNewReals.names P K,
      t₀.poset.Le (ZFSet.pair i (ZFSet.pair a b)) d ∧ ∃ σ ∈ X, val G b = val G σ := by
  have hk := h.model
  obtain ⟨E, he, hn, -, hE, hs, hv⟩ := twoStep_swapDense_name M P R hk.mem
    hk.regular hk.omega hk.elem (h.pull_mem hd) ZFSet.sep_subset (pull_dense hD)
  obtain ⟨σ, hσ, hvσ⟩ := hm _ ((mem_genericSubmodel_iff P hg.one_mem).mpr
    ⟨_, hE, hn, rfl⟩) (hv _ hg).1 (hv _ hg).2
  obtain ⟨q, hq, hq'⟩ := hg'
  obtain ⟨hσk, hσn⟩ := NoNewReals.mem_names.mp (hx hσ)
  obtain ⟨u, hu, a, b, hp, hab, hle, hb, heq⟩ := twoStep_witness_pair_in_submodel M P R
    hk.mem hk.regular hk.omega hpow hk.elem hP hL (h.pull_mem hd) ZFSet.sep_subset
    he hn hE hs hq' hg hq hσk hσn hvσ
  obtain ⟨d, hdk, hdD, hld⟩ := h.witness hd hab hp
  obtain ⟨ha, hbk⟩ := hk.unpair hab
  exact ⟨_, hdk, hdD, _, hg.upward hu hle.mem_right hle, ha, _,
    NoNewReals.mem_names.mpr ⟨hbk, R.B_names _ hb⟩, hld, _, hσ, heq⟩

end Tagged

end TopologyByExample.Forcing.CaptureLift
