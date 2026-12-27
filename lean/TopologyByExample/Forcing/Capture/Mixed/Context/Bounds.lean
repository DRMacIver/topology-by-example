/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Recipe
public import TopologyByExample.Forcing.Capture.Mixed.Stages.Pairs

/-!
# A common bound for parameters of the horizontal extensions

The power sets needed for the master arguments are taken in the
current extension. A name for a double power set of a fixed rank
segment provides a single parameter at each horizontal cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- Two power sets of the indicated rank segment. -/
def bound (V : Set ZFSet.{u}) [TransitiveModel V] (α : ZFSet.{u}) :=
  powersetIn V (powersetIn V (vStageIn V α))

/-- The bound exists. -/
theorem bound_mem (hα : α ∈ V) : bound V α ∈ V :=
  powersetIn_mem (powersetIn_mem (vStageIn_mem hα))

/-- The uniform defining property. -/
def boundRule : Requirement.{u} where
  test V _ X α _ _ := Lists V X fun y ↦ ∀ z ∈ y, ∀ u ∈ z, u.rank < α.rank
  uniform := by
    unfold Lists
    uform
    exact lower.reindex (fun | 0 => 0 | _ => 4)

/-- Identification with the actual power sets of the current universe. -/
theorem bound_iff (hx : X ∈ V) (hα : α ∈ V) (ho : α.IsOrdinal) :
    boundRule.test V X α b c ↔ X = bound V α := by
  refine lists_iff hx (bound_mem hα) fun y hy ↦ ?_
  have hv := vStageIn_mem hα
  rw [bound, mem_powersetIn (powersetIn_mem hv), and_iff_right hy]
  exact ⟨fun hs z hz u hu ↦ ((mem_vStageIn_iff hα ho).mp
    (((mem_powersetIn hv).mp (hs hz)).2 hu)).2,
    fun hh z hz ↦ (mem_powersetIn hv).mpr ⟨trans hy hz, fun u hu ↦
      (mem_vStageIn_iff hα ho).mpr ⟨trans (trans hy hz) hu, hh z hz u hu⟩⟩⟩

/-- A power set is bounded whenever its base has small rank. -/
theorem power_sub (ha : a ∈ V) (hα : α ∈ V) (ho : α.IsOrdinal) (hr : a.rank < α.rank) :
    powersetIn V a ⊆ bound V α := by
  intro b hb
  obtain ⟨hm, hs⟩ := (mem_powersetIn ha).mp hb
  refine (bound_iff (bound_mem hα) hα ho (b := ∅) (c := ∅)).mpr rfl _ hm |>.mpr ?_
  exact fun z hz u hu ↦ (ZFSet.rank_lt_of_mem hu).trans ((ZFSet.rank_lt_of_mem (hs hz)).trans hr)

/-- The power set of a power set is also bounded. -/
theorem double_sub (ha : a ∈ V) (hα : α ∈ V) (ho : α.IsOrdinal) (hr : a.rank < α.rank) :
    powersetIn V (powersetIn V a) ⊆ bound V α := by
  intro b hb
  obtain ⟨hm, hs⟩ := (mem_powersetIn (powersetIn_mem ha)).mp hb
  refine (bound_iff (bound_mem hα) hα ho (b := ∅) (c := ∅)).mpr rfl _ hm |>.mpr ?_
  exact fun z hz u hu ↦ (ZFSet.rank_lt_of_mem (((mem_powersetIn ha).mp (hs hz)).2 hu)).trans hr

/-- A name for the bound. -/
def BoundName (P : ForcingPoset V) (α a : ZFSet.{u}) :=
  Canonical boundRule V P.P P.le P.one (check ∅ α) (check ∅ α) (check ∅ α) a

/-- The bound is available in the lift if the name is available in the model. -/
theorem BoundName.lift {P : ForcingPoset M.carrier} (h : BoundName P α a)
    (hm : Model M.carrier θ K) (ha : a ∈ K) (hα : α ∈ M.carrier) (ho : α.IsOrdinal)
    (ht : P.one = ∅) (hg : IsGeneric P G) :
    bound (M.extend P hg).carrier α ∈ genericSubmodel P K G := by
  have hn := check_name ht hα
  have he (J) (hj : IsGeneric P J) :
      Defines boundRule (M.extend P hj).carrier (val J (check ∅ α)) (val J (check ∅ α))
        (val J (check ∅ α)) (bound (M.extend P hj).carrier α) := by
    rw [val_check (show ∅ ∈ J from ht ▸ hj.one_mem)]
    exact fun _ hx ↦ bound_iff hx (subset_genericExtension _ hj.one_mem hα) ho
  exact (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨a, ha, Canonical.name h (hm.trans ha),
    interpret hn hn hn (hm.trans ha) h (fun J hj ↦
      ⟨_, bound_mem (subset_genericExtension _ hj.one_mem hα), he J hj⟩) hg (he G hg)⟩

end TopologyByExample.Forcing.CaptureMixed
