/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0555.Cubes

/-!
# The internal Boolean topological group

A bounded separation for each ternary relation places both the group law
and the basis in the model. The Hausdorff and continuity tests reduce to
individual coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0555

open Forcing

local notation "W" => FilterModel.natDomain

open FilterModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {x y z U : ZFSet.{0}}

/-- The relation on reals given by a predicate on three reals. -/
def relation (M : Set ZFSet.{0}) [TransitiveModel M]
    (P : ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop) :=
  ZFSet.sep (fun t => ∃ a ∈ reals M, ∃ b ∈ reals M, ∃ c ∈ reals M,
    ∃ p ∈ ZFSet.prod (reals M) (reals M), p = ZFSet.pair b c ∧ t = ZFSet.pair a p ∧ P a b c)
    (ZFSet.prod (reals M) (ZFSet.prod (reals M) (reals M)))

theorem relation_mem {P : ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop}
    (hd : Delta0Pred M (fun ρ => P (ρ 3) (ρ 2) (ρ 1))) : relation M P ∈ M := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  have hm : reals M ∈ M := reals_mem
  have hp := TransitiveModel.prod_mem hm hm
  unfold relation
  apply TransitiveModel.sep_mem_of_definable _ (TransitiveModel.prod_mem hm hp)
  exact (Delta0Pred.bex_const t hm (Delta0Pred.bex_const t hm (Delta0Pred.bex_const t hm
    (Delta0Pred.bex_const t hp ((Delta0Pred.isPair t e 2 1 0).and
      ((Delta0Pred.isPair t e 3 0 4).and hd)))))).toDefinable

theorem trip_relation {P : ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop} (hx : x ∈ reals M)
    (hy : y ∈ reals M) (hz : z ∈ reals M) :
    Trip (relation M P) x y z ↔ P x y z := by
  rw [Trip, relation, ZFSet.mem_sep]
  have hp := ZFSet.pair_mem_prod.mpr ⟨hy, hz⟩
  constructor
  · rintro ⟨_, a, _, b, _, c, _, _, _, rfl, he, h⟩
    simp only [ZFSet.pair_inj] at he
    obtain ⟨rfl, rfl, rfl⟩ := he
    exact h
  exact fun h => ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hp⟩, _, hx, _, hy, _, hz, _, hp, rfl, rfl, h⟩

/-- Multiplication graph on the internal power set. -/
def law (M : Set ZFSet.{0}) [TransitiveModel M] :=
  relation M (fun x y z => ∀ i ∈ W, i ∈ z ↔ ¬(i ∈ x ↔ i ∈ y))

theorem law_mem : law M ∈ M := by
  have t := TransitiveModel.trans (M := M)
  have e := TransitiveModel.nonempty (M := M)
  apply relation_mem
  exact Delta0Pred.ball_const t TransitiveModel.omega_mem
    ((Delta0Pred.mem e 0 2).iff ((Delta0Pred.mem e 0 4).iff (Delta0Pred.mem e 0 3)).not)

theorem trip_law (hx : x ∈ reals M) (hy : y ∈ reals M) (hz : z ∈ reals M) :
    Trip (law M) x y z ↔ z = add x y := by
  rw [law, trip_relation hx hy hz]
  exact ⟨fun h => eq_of_bits hz (add_real hx hy) fun i hi => (h i hi).trans bit.symm,
    fun h i _ => by rw [h, bit]⟩

theorem group_law : GroupData (reals M) ∅ (law M) := by
  refine ⟨zero_real, ?_, ?_, ?_, ?_⟩
  · intro x hx y hy
    have h := add_real hx hy
    exact ⟨_, h, (trip_law hx hy h).mpr rfl, fun _ ht => (trip_law hx hy ht).mp⟩
  · intro x hx
    exact ⟨(trip_law zero_real hx hx).mpr (zero_add x).symm,
      (trip_law hx zero_real hx).mpr (add_zero x).symm⟩
  · intro x hx
    exact ⟨_, hx, (trip_law hx hx zero_real).mpr (add_eq_zero.mpr rfl).symm⟩
  intro x hx y hy z hz a ha b hb c hc hxy hyz hh
  rw [trip_law hx hy ha] at hxy
  rw [trip_law hy hz hb] at hyz
  rw [trip_law ha hz hc] at hh
  rw [trip_law hx hb hc, hh, hxy, hyz, add_assoc]

/-- The basic neighborhoods. Only indices in U will be used. -/
def tubes (M : Set ZFSet.{0}) [TransitiveModel M] := relation M Tube

theorem tubes_mem : tubes M ∈ M := relation_mem (tube_def M 3 2 1)

theorem trip_tubes (hx : x ∈ reals M) (hy : y ∈ reals M) (hz : z ∈ reals M) :
    Trip (tubes M) x y z ↔ Tube x y z := trip_relation hx hy hz

theorem basis_tubes (h : DiagonalBase M U) : BasisData (reals M) U (tubes M) := by
  refine ⟨⟨_, h.full, rfl⟩, ?_, ?_, ?_⟩
  · exact fun _ ha _ hx => (trip_tubes (h.real _ ha) hx hx).mpr (tube_self _ _)
  · intro a ha b hb x hx
    have hc := h.inter a ha b hb
    refine ⟨_, hc, fun y hy hh => ?_⟩
    obtain ⟨hf, hs⟩ := tube_iff.mp ((trip_tubes (h.real _ hc) hx hy).mp hh)
    exact ⟨(trip_tubes (h.real _ ha) hx hy).mpr (tube_iff.mpr
      ⟨hf, fun _ hi => (ZFSet.mem_inter.mp (hs hi)).1⟩),
      (trip_tubes (h.real _ hb) hx hy).mpr (tube_iff.mpr
        ⟨hf, fun _ hi => (ZFSet.mem_inter.mp (hs hi)).2⟩)⟩
  intro a ha x hx y hy hxy
  have hr := h.real a ha
  exact ⟨_, ha, fun _ hz hyz => (trip_tubes hr hx hz).mpr <|
    tube_union ((trip_tubes hr hx hy).mp hxy) ((trip_tubes hr hy hz).mp hyz) delta_tri⟩

theorem continuous_law (h : DiagonalBase M U) :
    ContinuousData (reals M) ∅ (law M) U (tubes M) := by
  constructor
  · intro x hx y hy z hz hxy a ha
    have hr := h.real a ha
    refine ⟨_, ha, _, ha, fun s hs t ht w hw hxs hyt hst => ?_⟩
    rw [trip_tubes hr hz hw, (trip_law hx hy hz).mp hxy, (trip_law hs ht hw).mp hst]
    exact tube_union ((trip_tubes hr hx hs).mp hxs) ((trip_tubes hr hy ht).mp hyt) delta_add
  intro x hx y hy hxy a ha
  have he := add_eq_zero.mp ((trip_law hy hx zero_real).mp hxy).symm
  subst y
  refine ⟨_, ha, fun s hs t ht hh hst => ?_⟩
  rwa [add_eq_zero.mp ((trip_law ht hs zero_real).mp hst).symm]

theorem separate_tubes (h : DiagonalBase M U) (hx : x ∈ reals M) (hy : y ∈ reals M)
    (hne : x ≠ y) :
    ∃ a ∈ U, ∃ b ∈ U, ∀ z ∈ reals M, Trip (tubes M) a x z → ¬Trip (tubes M) b y z := by
  obtain ⟨i, hi⟩ := Set.ne_empty_iff_nonempty.mp
    (show delta x y ≠ ∅ from fun he => hne (delta_empty hx hy he))
  have ha := h.avoids i
  have hr := h.real _ ha
  refine ⟨_, ha, _, ha, fun z hz hxz hyz => ?_⟩
  have miss {s} (hs : s ∈ reals M) (hh : Trip (tubes M) (W \ {zfNat i}) s z) :
      zfNat i ∈ s ↔ zfNat i ∈ z := by
    have H := (tube_iff.mp ((trip_tubes hr hs hz).mp hh)).2
    exact of_not_not fun he =>
      (ZFSet.mem_sdiff.mp (H (delta_bit.mpr he))).2 (ZFSet.mem_singleton.mpr rfl)
  exact (delta_bit.mp hi) ((miss hx hxz).trans (miss hy hyz).symm)

theorem nondiscrete_tubes (h : DiagonalBase M U) {a} (ha : a ∈ U) :
    ∃ x ∈ reals M, Trip (tubes M) a ∅ x ∧ x ≠ ∅ := by
  obtain ⟨i, hi⟩ := (h.infinite _ ha).nonempty
  have hr : ({zfNat i} : ZFSet.{0}) ∈ reals M := single_real (zfNat_mem_omega i)
  have ht := tube_one ∅ (a := a) hi
  rw [zero_add] at ht
  exact ⟨_, hr, (trip_tubes (h.real _ ha) zero_real hr).mpr ht,
    fun he => (ZFSet.eq_empty _).mp he _ (ZFSet.mem_singleton.mpr rfl)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0555
