/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Extension
public import TopologyByExample.Forcing.Capture.Mixed.Lift.Pairs

/-!
# Lifting a generic through a prescribed bound

A condition of the interpreted order can be named by an ordinary
pair with first component in the prefix generic. A generic containing
the tagged representative then contains every pair above the prescribed
bound in the interpretation.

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

/-- Each actual second value is represented over the prefix generic. -/
theorem pair_for (hg : IsGeneric P G) (hr : r ∈ (R.eval hg).P) :
    ∃ p ∈ G, ∃ σ, ZFSet.pair p σ ∈ twoStepP M P R ∧ val G σ = r := by
  obtain ⟨τ, ht, hn, he⟩ := (M.extend _ hg).model.trans (R.eval hg).P_mem hr
  obtain ⟨p, hp, hf⟩ := (truth_mem hg ht R.Q_P_mem hn R.Q_P_name).mp
    (by rw [he, ← R.eval_P hg]; exact hr)
  obtain ⟨σ, hs, hh⟩ := R.B_full _ (hg.subset hp) τ ht hn hf
  have hv := trans R.B_mem hs
  have hσ := R.B_names _ hs
  have he' := ((truth_eq hg hv ht hσ hn).mpr ⟨_, hp, hh⟩).trans he
  obtain ⟨q, hq, hf⟩ := (truth_mem hg hv R.Q_P_mem hσ R.Q_P_name).mp
    (by rw [he', ← R.eval_P hg]; exact hr)
  exact ⟨_, hq, _, mem_twoStepP.mpr ⟨hg.subset hq, hs, hf⟩, he'⟩

/-- Strengthening the second value can be witnessed on the first coordinates. -/
theorem compare (hg : IsGeneric P G) (hp : p ∈ G)
    (ha : ZFSet.pair p σ ∈ twoStepP M P R) (hq : q ∈ G)
    (hb : ZFSet.pair q τ ∈ twoStepP M P R) (hl : (R.eval hg).Le (val G σ) (val G τ)) :
    ∃ u ∈ G, P.Le u p ∧ (twoStepPoset M P R).Le (ZFSet.pair u σ) (ZFSet.pair q τ) := by
  have hs := (mem_twoStepP.mp ha).2.1
  have ht := (mem_twoStepP.mp hb).2.1
  obtain ⟨v, hv, hle⟩ := (truth_mem hg
    (opairName_mem P.one_mem (trans R.B_mem hs) (trans R.B_mem ht)) R.Q_le_mem
    (isName_opairName P.one_mem_P (R.B_names _ hs) (R.B_names _ ht)) R.Q_le_name).mp
    (by rw [val_opairName hg.one_mem, ← R.eval_le hg]; exact hl)
  obtain ⟨w, hw, hwp, hwq⟩ := hg.directed hp hq
  obtain ⟨u, hu, huw, huv⟩ := hg.directed hw hv
  exact ⟨_, hu, huw.trans hwp, twoStepPoset_le_iff.mpr
    ⟨(change_first ha (huw.trans hwp)).mem_left, hb, huw.trans hwq, hle.mono huv⟩⟩

/-- Sharing a pair and an old condition forces membership of the pair
with the stronger prefix. -/
theorem pair_in_image (t : Presented R i) (hj : IsGeneric t.poset J)
    (ha : ZFSet.pair i (ZFSet.pair p σ) ∈ J) (hu : u ∈ J)
    (hp : ZFSet.pair p σ ∈ twoStepP M P R) (hl : P.Le u p) :
    ZFSet.pair u σ ∈ t.dense.image J := by
  have him := sat_generic.mp (t.dense.image_generic hj)
  have h₁ := t.dense.mem_image hj ha
  have h₂ := t.dense.mem_image hj hu
  rw [t.read_new hp] at h₁
  rw [t.read_old hl.mem_left] at h₂
  obtain ⟨x, hx, hx₁, hx₂⟩ := him.directed h₁ h₂
  obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp
    (ZFSet.sep_subset (show x ∈ twoStepP M P R from him.subset hx))
  have he := (change_first hp hl).mem_left
  exact him.upward hx he (twoStepPoset_le_iff.mpr ⟨him.subset hx, he,
    (twoStepPoset_le_iff.mp hx₂).2.2.1, (twoStepPoset_le_iff.mp hx₁).2.2.2⟩)

/-- A generic lift through the given bound sees every named pair above it. -/
theorem through (t : Presented R i) (hn : Normal P) (hg : IsGeneric P G)
    (hr : r ∈ (R.eval hg).P) :
    ∃ J, IsGeneric t.poset J ∧ part P J = G ∧
      ∀ q ∈ G, ∀ τ, ZFSet.pair q τ ∈ twoStepP M P R → (R.eval hg).Le r (val G τ) →
        ZFSet.pair i (ZFSet.pair q τ) ∈ J := by
  obtain ⟨p, hp, σ, ha, rfl⟩ := pair_for hg hr
  obtain ⟨J, hj, hjp, he⟩ := (cut t hn).extend hg (t.tag ha) ⟨_, hp, reduction t ha⟩
  refine ⟨_, hj, he, fun q hq τ hb hl ↦ ?_⟩
  obtain ⟨u, hu, hup, hut⟩ := compare hg hp ha hq hb hl
  have hu' := (mem_part.mp (show u ∈ part P J by rwa [he])).2
  have hi := pair_in_image t hj hjp hu' ha hup
  have hh := (sat_generic.mp (t.dense.image_generic hj)).upward hi hb hut
  rw [← t.dense.inverse_image hj]
  exact ⟨t.tag hb, by rw [t.read_new hb]; exact hh⟩

end TopologyByExample.Forcing.CaptureLift
