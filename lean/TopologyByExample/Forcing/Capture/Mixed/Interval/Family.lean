/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Interval.Transport
public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Lists

/-!
# Forcing masterhood over a lifted family of models

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages
open NoNewReals (IsChain)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P Q R : ForcingPoset V} {Φ : Recipe.{u}} {G J H' : Set ZFSet.{u}}
  {A B C D E F H I K L N S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

open CaptureLift CaptureNoNew

variable {P : ForcingPoset M.carrier} {R : ForcedPosetData M P} {t₀ : Presented R i}

/-- A single name for a countable family of lifted models. -/
theorem family_name (P : ForcingPoset M.carrier) (ht : IsChain M.carrier θ T) :
    ∃ Y, CaptureIteration.Name P Y ∧
      ∀ G, IsGeneric P G → val G Y = family P G T :=
  ⟨_, ⟨familyName_mem _ ht.mem ht.countable, familyName_name _⟩, fun _ hg ↦ familyName_val hg _⟩

/-- A bounded formula for meeting every model's dense sets. -/
def allMasters : Requirement.{u} where
  test _ _ A L S t := ∀ K ∈ S, CaptureMarks.Predense A L K t
  uniform := Uniform.bounded (PureDelta0.ball 2 (CaptureMarks.pure_predense 1 2 0 4))

/-- One condition secures all the required masterhood assertions at once. -/
theorem secure (ht : IsChain M.carrier θ T)
    (hg : IsGeneric P G) (hs : σ ∈ R.B)
    (hm : val G σ ∈ masters (R.eval hg) (family P G T)) :
    ∃ p ∈ G, ∀ J, ∀ hj : IsGeneric P J, p ∈ J →
      ∀ N ∈ T, IsNGenericIn (M.extend P hj).carrier (R.eval hj)
        (genericSubmodel P N J) (val J σ) := by
  have hc : CaptureIteration.Name P R.qP := ⟨R.Q_P_mem, R.Q_P_name⟩
  have hl : CaptureIteration.Name P R.qLe := ⟨R.Q_le_mem, R.Q_le_name⟩
  have hn : CaptureIteration.Name P σ := ⟨trans R.B_mem hs, R.B_names _ hs⟩
  obtain ⟨Y, hy, he⟩ := family_name P ht
  have hv : allMasters.test (M.extend P hg).carrier
      (val G R.qP) (val G R.qLe) (val G Y) (val G σ) := by
    rw [← R.eval_P hg, ← R.eval_le hg, he G hg]
    exact fun N hN ↦ CaptureMarks.predense_iff.mpr ((mem_masters.mp hm).2 N hN)
  obtain ⟨p, hp, hf⟩ := (allMasters.truth hc hl hy hn hg).mp hv
  refine ⟨_, hp, fun J hj hpj N hN ↦ ?_⟩
  have hu := (allMasters.forced_iff hc hl hy hn (hg.subset hp)).mp hf J hj hpj
  rw [← R.eval_P hj, ← R.eval_le hj, he J hj] at hu
  exact CaptureMarks.predense_iff.mp (hu _ ((lifts_family _ _ _ _).mpr ⟨_, hN, rfl⟩))

end TopologyByExample.Forcing.CaptureMixed
