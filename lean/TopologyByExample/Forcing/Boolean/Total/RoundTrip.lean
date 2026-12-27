/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Naturality
public import TopologyByExample.Forcing.Boolean.Label.Comparison
public import TopologyByExample.Forcing.Boolean.Reflector.Density
public import TopologyByExample.Forcing.Boolean.Total.Generics
public import TopologyByExample.Forcing.Boolean.Total.ReturnLabels

/-!
# Returning from a named iteration to its Boolean presentation

The round trip embeds the original total order by checking just the
second coordinate. The particular ground selector used to totalize the
name has no effect. Both prefix maps and the comparison with the named
iteration commute as literal graphs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanStage

open CompleteEmbedding

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  (F : BooleanStage P L) {G H : Set ZFSet.{u}} {p q x y : ZFSet.{u}}

/-- The canonical dense map from a Boolean stage to its return via the named iteration. -/
def roundTrip : CompleteEmbedding F.total F.name.booleanStage.total :=
  F.name.totalProjection.comp F.embedding

theorem roundTrip_apply (hp : p ∈ P.P) (hx : x ∈ L.X) :
    apply F.roundTrip.fn (ZFSet.pair p x) = ZFSet.pair p (check P.one x) := by
  have hs : ZFSet.pair p x ∈ F.total.P := ZFSet.pair_mem_prod.mpr ⟨hp, hx⟩
  have he : apply F.embedding.fn (ZFSet.pair p x) = ZFSet.pair p (check P.one x) :=
    F.checkGraph_apply hp hx
  rw [roundTrip, comp_apply _ _ hs, he]
  exact F.name.totalProjection_fix (ZFSet.pair_mem_prod.mpr ⟨hp, F.check_mem_totalLabels hx⟩)

theorem roundTrip_le_iff (hp : p ∈ P.P) (hq : q ∈ P.P) (hx : x ∈ L.X) (hy : y ∈ L.X) :
    F.name.booleanStage.total.Le (ZFSet.pair p (check P.one x)) (ZFSet.pair q (check P.one y)) ↔
      F.total.Le (ZFSet.pair p x) (ZFSet.pair q y) := by
  rw [F.name.total_le_iff (ZFSet.pair_mem_prod.mpr ⟨hp, F.check_mem_totalLabels hx⟩)
    (ZFSet.pair_mem_prod.mpr ⟨hq, F.check_mem_totalLabels hy⟩), F.check_le_iff hp hq hx hy]

theorem roundTrip_dense : F.roundTrip.Dense :=
  F.name.totalProjection_dense.comp F.embedding_dense

theorem roundTrip_first :
    F.roundTrip.comp F.first = F.name.booleanStage.first := by
  rw [roundTrip, comp_assoc, F.embedding_first, F.name.totalProjection_first]

theorem roundTrip_inclusion : F.name.totalEmbedding.comp F.roundTrip = F.embedding := by
  refine CompleteEmbedding.ext fun s hs ↦ ?_
  rw [comp_apply _ _ hs, F.name.totalEmbedding_apply (F.roundTrip.apply_mem_P hs)]
  obtain ⟨p, hp, x, hx, rfl⟩ := ZFSet.mem_prod.mp hs
  exact (F.roundTrip_apply hp hx).trans (F.checkGraph_apply hp hx).symm

theorem roundTrip_fn : F.roundTrip.fn = F.checkGraph := by
  suffices F.roundTrip.fn = F.embedding.fn from this
  rw [← F.roundTrip_inclusion]
  exact ZFSet.ext fun z ↦ by
    constructor
    · intro hz
      obtain ⟨s, hs, _, _, rfl⟩ := ZFSet.mem_prod.mp (F.roundTrip.isFunc.1 hz)
      rw [← apply_eq_of_mem (isFunction_of_isFunc F.roundTrip.isFunc) hz]
      have he := (F.name.totalEmbedding.comp F.roundTrip).graph_pair hs
      rwa [comp_apply _ _ hs, F.name.totalEmbedding_apply (F.roundTrip.apply_mem_P hs)] at he
    · intro hz
      obtain ⟨s, hs, _, _, rfl⟩ :=
        ZFSet.mem_prod.mp ((F.name.totalEmbedding.comp F.roundTrip).isFunc.1 hz)
      rw [← apply_eq_of_mem (isFunction_of_isFunc
        (F.name.totalEmbedding.comp F.roundTrip).isFunc) hz,
        comp_apply _ _ hs, F.name.totalEmbedding_apply (F.roundTrip.apply_mem_P hs)]
      exact F.roundTrip.graph_pair hs

theorem roundTrip_onPositive : F.roundTrip.onPositive.IsIso :=
  F.roundTrip_dense.onPositive_isIso

theorem roundTrip_onPositive_first :
    F.roundTrip.onPositive.comp F.first.onPositive = F.name.booleanStage.first.onPositive := by
  rw [← onPositive_comp, F.roundTrip_first]

theorem mem_roundTrip_combine (hG : IsGeneric P G) :
    ZFSet.pair p x ∈ F.roundTrip.preimage
        (F.name.totalEmbedding.preimage (TwoStep.combine F.name hG H)) ↔
      p ∈ G ∧ x ∈ L.X ∧ x ∈ H := by
  change ZFSet.pair p x ∈ F.total.P ∧ apply F.roundTrip.fn (ZFSet.pair p x) ∈
    F.name.totalEmbedding.preimage (TwoStep.combine F.name hG H) ↔ _
  constructor
  · rintro ⟨hs, he⟩
    obtain ⟨hp, hx⟩ := ZFSet.pair_mem_prod.mp hs
    rw [F.roundTrip_apply hp hx, F.name.mem_total_combine hG] at he
    refine ⟨he.1, hx, ?_⟩
    have ht := he.2.2
    rwa [F.name.labelEmbedding_apply hG (F.check_mem_totalLabels hx),
      val_check hG.one_mem] at ht
  · rintro ⟨hp, hx, hh⟩
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨hG.subset hp, hx⟩, ?_⟩
    rw [F.roundTrip_apply (hG.subset hp) hx, F.name.mem_total_combine hG]
    refine ⟨hp, F.check_mem_totalLabels hx, ?_⟩
    rwa [F.name.labelEmbedding_apply hG (F.check_mem_totalLabels hx), val_check hG.one_mem]

end TopologyByExample.Forcing.BooleanStage
