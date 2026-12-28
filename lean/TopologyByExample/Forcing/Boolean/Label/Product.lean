/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Total
public import TopologyByExample.Forcing.Poset.CompleteEmbedding

/-!
# Prefix of a two-stage Boolean order

A first condition embeds by adding the weakest label. Forgetting
the label gives a reduction for any stronger pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace BooleanStage

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} {L : GroundLabels M}
  (F : BooleanStage P L) {p q r x y z : ZFSet.{u}}

/-- The graph sending a condition to the same condition with the weakest label. -/
def initialGraph (P : ForcingPoset M) (L : GroundLabels M) : ZFSet.{u} :=
  ZFSet.pairSep (fun p q => q = ZFSet.pair p L.one) P.P (ZFSet.prod P.P L.X)

theorem initialGraph_mem (P : ForcingPoset M) (L : GroundLabels M) :
    initialGraph P L ∈ M :=
  pairSep_mem (P := fun p q => q = ZFSet.pair p L.one)
    ((Delta0Pred.isPair trans nonempty 1 0 2).spec (trans L.mem L.one_mem)).toDefinable
    P.P_mem (prod_mem P.P_mem L.mem)

theorem mem_initialGraph (L : GroundLabels M) (hp : p ∈ P.P) :
    ZFSet.pair p (ZFSet.pair p L.one) ∈ initialGraph P L :=
  ZFSet.mem_pairSep.mpr ⟨p, hp, _, ZFSet.pair_mem_prod.mpr ⟨hp, L.one_mem⟩, rfl, rfl⟩

theorem initialGraph_func (P : ForcingPoset M) (L : GroundLabels M) :
    ZFSet.IsFunc P.P (ZFSet.prod P.P L.X) (initialGraph P L) := by
  constructor
  · intro w hw
    obtain ⟨_, ha, _, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp hw
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · intro p hp
    refine ⟨_, mem_initialGraph L hp, ?_⟩
    intro y hy
    obtain ⟨_, _, _, _, he, h⟩ := ZFSet.mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h

theorem initialGraph_apply (L : GroundLabels M) (hp : p ∈ P.P) :
    apply (initialGraph P L) p = ZFSet.pair p L.one :=
  apply_eq_of_mem (isFunction_of_isFunc (initialGraph_func P L)) (mem_initialGraph L hp)

/-- First-stage complete embedding into the order on pairs. -/
def first : CompleteEmbedding P F.total where
  fn := initialGraph P L
  fn_mem := initialGraph_mem P L
  isFunc := initialGraph_func P L
  map_one := initialGraph_apply L P.one_mem_P
  mono := by
    intro p hp q hq h
    rw [initialGraph_apply L hp, initialGraph_apply L hq, F.le_iff]
    exact ⟨h, L.one_mem, L.one_mem, F.entry_refl hp L.one_mem⟩
  incompat := by
    intro p hp q hq h
    rw [initialGraph_apply L hp, initialGraph_apply L hq]
    rintro ⟨w, hw, hwp, hwq⟩
    obtain ⟨r, hr, z, _, rfl⟩ := ZFSet.mem_prod.mp hw
    exact h ⟨r, hr, (F.le_iff.mp hwp).1, (F.le_iff.mp hwq).1⟩
  reduction := by
    intro w hw
    obtain ⟨p, hp, x, hx, rfl⟩ := ZFSet.mem_prod.mp hw
    refine ⟨p, hp, fun r hr h => ?_⟩
    rw [initialGraph_apply L hr]
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hr, hx⟩,
      F.le_iff.mpr ⟨P.le_refl r hr, hx, L.one_mem, F.entry_one hr hx⟩,
      F.le_iff.mpr ⟨h, hx, hx, F.entry_refl hr hx⟩⟩

theorem first_apply (hp : p ∈ P.P) : apply F.first.fn p = ZFSet.pair p L.one :=
  initialGraph_apply L hp

end BooleanStage

end TopologyByExample.Forcing
