/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Group

/-!
# One-coordinate changes at closure points

At each point of the closure of an internal open set, almost every one-point
change stays in this closure. Otherwise diagonalization gives a basic
neighborhood avoiding the open set, by removing the first change.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

local notation "W" => FilterModel.natDomain

open FilterModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {U O x y i : ZFSet.{0}}

/-- Closure at a point for the internal power set topology. -/
def Near (M : Set ZFSet.{0}) [TransitiveModel M] (U O x : ZFSet.{0}) : Prop :=
  ∀ a ∈ U, ∃ y ∈ reals M, Tube a x y ∧ y ∈ O

theorem close_iff (h : DiagonalBase M U) (hx : x ∈ reals M) :
    CloseData (reals M) U (tubes M) O x ↔ Near M U O x := by
  refine forall_congr' fun a => forall_congr' fun ha => exists_congr fun y =>
    and_congr_right fun hy => and_congr (trip_tubes (h.real _ ha) hx hy) Iff.rfl

theorem near_def (h : DiagonalBase M U) (ho : O ∈ M) (x : ℕ) :
    Delta0Pred M (fun ρ => Near M U O (ρ x)) := by
  have t := TransitiveModel.trans (M := M)
  exact Delta0Pred.ball_const t h.mem (Delta0Pred.bex_const t reals_mem
    ((tube_def M 1 (x+2) 0).and (Delta0Pred.mem_const ho 0)))

/-- Toggle exactly one coordinate. -/
def Step (x i y : ZFSet.{0}) : Prop :=
  ∀ j ∈ W, (j ∈ x ↔ j ∈ y) ↔ j ≠ i

theorem step_def (M : Set ZFSet.{0}) [TransitiveModel M] (x i y : ℕ) :
    Delta0Pred M (fun ρ => Step (ρ x) (ρ i) (ρ y)) := by
  have e := TransitiveModel.nonempty (M := M)
  exact Delta0Pred.ball_const TransitiveModel.trans TransitiveModel.omega_mem
    (((Delta0Pred.mem e 0 (x+1)).iff (Delta0Pred.mem e 0 (y+1))).iff
      (Delta0Pred.eq e 0 (i+1)).not)

theorem step_iff (hx : x ∈ reals M) (hi : i ∈ W) (hy : y ∈ reals M) :
    Step x i y ↔ y = add x {i} := by
  constructor
  · intro h
    apply eq_of_bits hy (add_real hx (single_real hi))
    intro j hj
    rw [bit, ZFSet.mem_singleton]
    specialize h j hj
    tauto
  · rintro rfl j _
    rw [bit, ZFSet.mem_singleton]
    tauto

/-- One-point changes which remain in the closure. -/
def hitsClosure (M : Set ZFSet.{0}) [TransitiveModel M] (U O x : ZFSet.{0}) :=
  ZFSet.sep (fun i => ∀ y ∈ reals M, Step x i y → Near M U O y) W

theorem hits_definable (h : DiagonalBase M U) (ho : O ∈ M) (hx : x ∈ reals M) :
    hitsClosure M U O x ∈ reals M := by
  have t := TransitiveModel.trans (M := M)
  apply real_iff.mpr
  refine ⟨?_, ZFSet.sep_subset⟩
  unfold hitsClosure
  apply TransitiveModel.sep_mem_of_definable _ TransitiveModel.omega_mem
  exact ((Delta0Pred.ball_const t reals_mem
    ((step_def M 1 2 0).imp (near_def h ho 0))).spec (real_iff.mp hx).1).toDefinable

theorem step_member (hx : x ∈ reals M) (hi : i ∈ W) :
    i ∈ hitsClosure M U O x ↔ Near M U O (add x {i}) := by
  rw [hitsClosure, ZFSet.mem_sep]
  exact ⟨fun h => h.2 _ (add_real hx (single_real hi))
    ((step_iff hx hi (add_real hx (single_real hi))).mpr rfl),
    fun h => ⟨hi, fun _ hy he => ((step_iff hx hi hy).mp he).symm ▸ h⟩⟩

/-- If a change leaves the closure, a certifies its failure. -/
def Avoid (M : Set ZFSet.{0}) [TransitiveModel M] (U O x i a : ZFSet.{0}) : Prop :=
  ∀ y ∈ reals M, Step x i y →
    Near M U O y ∨ ∀ z ∈ reals M, Tube a y z → z ∉ O

theorem avoid_def (h : DiagonalBase M U) (ho : O ∈ M) (hx : x ∈ reals M) :
    Definable3 M (fun i _ A => A ∈ U ∧ Avoid M U O x i A) := by
  have t := TransitiveModel.trans (M := M)
  exact ((Delta0Pred.mem_const h.mem 2).and
    ((Delta0Pred.ball_const t reals_mem ((step_def M 1 2 0).imp
      ((near_def h ho 0).or (Delta0Pred.ball_const t reals_mem
        ((tube_def M 5 1 0).imp (Delta0Pred.mem_const ho 0).not))))).spec
          (real_iff.mp hx).1)).toDefinable

theorem avoid_exists (h : DiagonalBase M U) (hx : x ∈ reals M) (hi : i ∈ W) :
    ∃ a ∈ U, Avoid M U O x i a := by
  by_cases hn : Near M U O (add x {i})
  · refine ⟨_, h.full, fun y hy hstep => Or.inl ?_⟩
    rwa [(step_iff hx hi hy).mp hstep]
  unfold Near at hn
  push Not at hn
  obtain ⟨a, ha, hh⟩ := hn
  refine ⟨_, ha, fun y hy hstep => Or.inr ?_⟩
  rwa [(step_iff hx hi hy).mp hstep]

/-- The one-step lemma, proved with witnesses chosen in the model. -/
theorem hits_large (h : DiagonalBase M U) (ho : O ∈ M) (hx : x ∈ reals M)
    (hop : OpenData (reals M) U (tubes M) O) (hc : Near M U O x) :
    hitsClosure M U O x ∈ U := by
  classical
  rcases h.decide _ (hits_definable h ho hx) with he | hb
  · exact he
  have hno : x ∉ O := by
    intro hxo
    obtain ⟨a, ha, ht⟩ := hop x hx hxo
    obtain ⟨n, hn⟩ := (h.infinite _ (h.inter _ ha _ hb)).nonempty
    have hi := zfNat_mem_omega.{0} n
    have hr := add_real hx (single_real hi)
    have hin := ht _ hr ((trip_tubes (h.real _ ha) hx hr).mpr
      (tube_one x (ZFSet.mem_inter.mp hn).1))
    apply (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hn).2).2
    exact (step_member hx hi).mpr fun a _ => ⟨_, hr, tube_self a _, hin⟩
  obtain ⟨D, hd, H⟩ := h.choose (P := Avoid M U O x) (avoid_def h ho hx)
    (fun _ hi => avoid_exists h hx hi)
  obtain ⟨y, hy, ht, hyo⟩ := hc _ (h.inter _ hd _ hb)
  obtain ⟨hf, hs⟩ := tube_iff.mp ht
  have hne : delta x y ≠ ∅ := fun he => hno ((delta_empty hx hy he).symm ▸ hyo)
  obtain ⟨n, hn, hmin⟩ := Set.exists_min_image (delta x y) id hf
    (Set.ne_empty_iff_nonempty.mp hne)
  have hi := zfNat_mem_omega.{0} n
  have hr := add_real hx (single_real hi)
  obtain ⟨hnD, hnb⟩ := ZFSet.mem_inter.mp (hs hn)
  obtain ⟨a, _, ha, hall⟩ := H _ hnD
  rcases ha _ hr ((step_iff hx hi hr).mpr rfl) with hh | hh
  · exact ((ZFSet.mem_sdiff.mp hnb).2 ((step_member hx hi).mpr hh)).elim
  exfalso
  refine hh _ hy (tube_iff.mpr ?_) hyo
  rw [delta_step hn]
  refine ⟨hf.sdiff, fun j hj => ?_⟩
  exact hall _ (ZFSet.mem_inter.mp (hs hj.1)).1
    (zfNat_mem_iff.mpr (lt_of_le_of_ne (hmin _ hj.1) (Ne.symm hj.2)))

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
