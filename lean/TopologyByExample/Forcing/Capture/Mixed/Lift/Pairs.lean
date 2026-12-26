/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Stages.Step
public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Common

/-!
# Projections at a tagged successor

The first coordinate of a pair is a reduction to the preceding cut.
All representatives with a fixed second coordinate may be strengthened
at the first coordinate without further requirements.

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

/-- The tagged presentation of a two-step order. -/
abbrev Presented {M : CTM.{u}} {P : ForcingPoset M.carrier} (R : ForcedPosetData M P)
    (i : ZFSet.{u}) := Tags P (target R) i (first R)

/-- The new presentation contains the old order as a complete suborder. -/
theorem cut (t : Presented R i) (hn : Normal P) : Cut P t.poset :=
  CaptureStages.cut R t.mem t.fresh hn

/-- In a prefix generic, a pair with first coordinate in the filter has
a valid second value. -/
theorem eval_mem (hg : IsGeneric P G) (hp : p ∈ G) (h : ZFSet.pair p σ ∈ twoStepP M P R) :
    val G σ ∈ (R.eval hg).P := by
  obtain ⟨-, hs, he⟩ := mem_twoStepP.mp h
  rw [R.eval_P hg]
  exact (truth_mem hg (trans R.B_mem hs) R.Q_P_mem (R.B_names _ hs) R.Q_P_name).mpr
    ⟨_, hp, he⟩

/-- Strengthen only the first coordinate. -/
theorem change_first (h : ZFSet.pair p σ ∈ twoStepP M P R) (hl : P.Le q p) :
    (twoStepPoset M P R).Le (ZFSet.pair q σ) (ZFSet.pair p σ) := by
  obtain ⟨-, hs, he⟩ := mem_twoStepP.mp h
  have h' := mem_twoStepP.mpr ⟨hl.mem_left, hs, he.mono hl⟩
  have hv := trans R.B_mem hs
  have hn := R.B_names _ hs
  refine twoStepPoset_le_iff.mpr ⟨h', h, hl, ?_⟩
  rw [forcesMem_iff_forall_generic M P hl.mem_left (opairName_mem P.one_mem hv hv) R.Q_le_mem
    (isName_opairName P.one_mem_P hn hn) R.Q_le_name]
  intro G hg hq
  rw [val_opairName hg.one_mem, ← R.eval_le hg]
  exact (R.eval hg).le_refl _ (eval_mem hg hq h')

/-- The pair extends the embedding of its first coordinate. -/
theorem below_first (h : ZFSet.pair p σ ∈ twoStepP M P R) :
    (twoStepPoset M P R).Le (ZFSet.pair p σ) (first R p) := by
  obtain ⟨hp, hs, -⟩ := mem_twoStepP.mp h
  refine twoStepPoset_le_iff.mpr ⟨h, pair_one_mem_twoStepP hp, .refl hp, ?_⟩
  rw [forcesMem_iff_forall_generic M P hp (opairName_mem P.one_mem
    (trans R.B_mem hs) R.Q_one_mem) R.Q_le_mem
    (isName_opairName P.one_mem_P (R.B_names _ hs) R.Q_one_name) R.Q_le_name]
  intro G hg hp
  rw [val_opairName hg.one_mem, ← R.eval_le hg, ← R.eval_one hg]
  exact (R.eval hg).le_one _ (eval_mem hg hp h)

/-- A tagged point is below its first coordinate. -/
theorem tag_below (t : Presented R i) (h : ZFSet.pair p σ ∈ twoStepP M P R) :
    t.poset.Le (ZFSet.pair i (ZFSet.pair p σ)) p := by
  have hp := (mem_twoStepP.mp h).1
  exact t.tag_le (t.old hp) (by rw [t.read_old hp]; exact sat_le.mpr (below (below_first h)))

/-- The first coordinate is a reduction of the tagged pair. -/
theorem reduction (t : Presented R i) (h : ZFSet.pair p σ ∈ twoStepP M P R) :
    p ∈ shadow P t.poset (ZFSet.pair i (ZFSet.pair p σ)) := by
  refine mem_shadow.mpr ⟨(mem_twoStepP.mp h).1, fun q hq hl ↦ ?_⟩
  have he := change_first h hl
  exact ⟨_, t.tag he.mem_left, tag_below t he.mem_left,
    t.tag_le (t.tag h) (by rw [t.read_new h]; exact sat_le.mpr (below he))⟩

end TopologyByExample.Forcing.CaptureLift
