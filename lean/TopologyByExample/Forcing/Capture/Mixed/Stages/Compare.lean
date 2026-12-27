/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Stages.Pairs
public import TopologyByExample.Forcing.Capture.Mixed.Stages.Record
public import TopologyByExample.Forcing.Capture.Mixed.Stages.Step

/-!
# Uniform formulas for two-step orders and their separative preorder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

/-- From the codes of an order and three names, form the two-step order. -/
def Two (V : Set ZFSet.{u}) [TransitiveModel V] (U T Z : ZFSet.{u}) :=
  Read V U fun A L o ↦ Read V T fun a l t ↦
    ∃ B ∈ V, ∃ X ∈ V, ∃ Y ∈ V, Stock V A a t B ∧ Pairs V A L B a X ∧
      Compares V A L o B l X Y ∧ Z = triple X Y (ZFSet.pair o t)

/-- One formula suffices in all intermediate models. -/
theorem two : Uniform.{u} fun V _ ρ ↦ Two V (ρ 0) (ρ 1) (ρ 2) := by
  unfold Two Read triple
  uform [stock, pairs, compares]

/-- Formation of an order from its three names is exact. -/
theorem two_iff {P Q : ForcingPoset M.carrier} {R : ForcedPosetData M P} (h : Uses Φ Q R) :
    Two M.carrier (record P) (named R) Z ↔ Z = record (twoStepPoset M P R) := by
  rw [Two, read_record, named, read_iff R.Q_P_mem R.Q_le_mem R.Q_one_mem]
  constructor
  · rintro ⟨B, hb, X, hx, Y, hy, h₁, h₂, h₃, hv⟩
    rw [(stock_iff P.P_mem R.Q_P_mem R.Q_one_mem hb).mp h₁, ← h.pool] at h₂ h₃
    obtain rfl := (pairs_iff R hx).mp h₂
    obtain rfl := (compares_iff R hy).mp h₃
    exact hv
  rintro rfl
  exact ⟨_, R.B_mem, _, (twoStepPoset M P R).P_mem, _, (twoStepPoset M P R).le_mem,
    (stock_iff P.P_mem R.Q_P_mem R.Q_one_mem R.B_mem).mpr h.pool,
    (pairs_iff R (twoStepP_mem _ _ _)).mpr rfl, (compares_iff R (twoStepLe_mem _ _ _)).mpr rfl,
    rfl⟩

/-- Construct the saturated relation on a fixed set. -/
def Saturates (V : Set ZFSet.{u}) (U Z : ZFSet.{u}) :=
  Read V U fun A L o ↦ ∃ J ∈ V, Z = triple A J o ∧
    Lists V J fun z ↦ ∃ p ∈ A, ∃ q ∈ A, z = ZFSet.pair p q ∧
      ∀ r ∈ A, ZFSet.pair r p ∈ L → ∃ u ∈ A, ZFSet.pair u r ∈ L ∧ ZFSet.pair u q ∈ L

/-- Uniformity of separative comparison. -/
theorem saturates : Uniform.{u} fun V _ ρ ↦ Saturates V (ρ 0) (ρ 1) := by
  unfold Saturates Read triple Lists
  uform

/-- The formula produces exactly the separative order. -/
theorem saturates_iff (P : ForcingPoset V) :
    Saturates V (record P) Z ↔ Z = record (saturated P) := by
  rw [Saturates, read_record]
  have hv (z : ZFSet.{u}) : z ∈ (saturated P).le ↔ ∃ p ∈ P.P, ∃ q ∈ P.P, z = ZFSet.pair p q ∧
      ∀ r ∈ P.P, ZFSet.pair r p ∈ P.le → ∃ u ∈ P.P,
        ZFSet.pair u r ∈ P.le ∧ ZFSet.pair u q ∈ P.le := by
    rw [show (saturated P).le = ZFSet.pairSep (Below P) P.P P.P from rfl, ZFSet.mem_pairSep]
    exact exists_congr fun _ ↦ and_congr_right fun hp ↦ exists_congr fun _ ↦
      and_congr_right fun hq ↦ and_congr_right fun _ ↦
        (and_iff_right hp).trans (and_iff_right hq)
  refine ⟨?_, fun h ↦ ⟨_, (saturated P).le_mem, h, fun z _ ↦ hv z⟩⟩
  rintro ⟨J, hj, rfl, ht⟩
  rw [(lists_iff hj (saturated P).le_mem (fun z _ ↦ hv z)).mp ht]
  rfl

/-- The intermediate order used at successors, before tagging. -/
def Prepared (Φ : Recipe.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (U T A Y : ZFSet.{u}) :=
  Names Φ V U T A ∧ ∃ Z ∈ V, Two V U A Z ∧ Saturates V Z Y

/-- Uniformity of the intermediate order. -/
theorem prepared (Φ : Recipe.{u}) (U T A Y : ℕ) :
    Uniform.{u} fun V _ ρ ↦ Prepared Φ V (ρ U) (ρ T) (ρ A) (ρ Y) := by
  unfold Prepared
  uform [names Φ, two, saturates]

/-- Exact identification of both the names and the intermediate order. -/
theorem prepared_iff {P Q : ForcingPoset M.carrier} {R : ForcedPosetData M P} (h : Uses Φ Q R) :
    Prepared Φ M.carrier (record P) (record Q) A Y ↔ A = named R ∧ Y = record (target R) := by
  rw [Prepared, names_iff h]
  refine and_congr_right fun he ↦ ?_
  subst A
  simp only [two_iff h]
  exact ⟨fun ⟨_, _, he, hv⟩ ↦ (saturates_iff _).mp (he ▸ hv),
    fun hv ↦ ⟨_, record_mem _, rfl, (saturates_iff _).mpr hv⟩⟩

end TopologyByExample.Forcing.CaptureStages
