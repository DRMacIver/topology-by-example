/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.PredictedPool
public import TopologyByExample.Forcing.Capture.Signs.Small.Prompts
import TopologyByExample.Forcing.Internal.Selector

/-!
# A common schedule of markers for the sign laws

Each stage and guide gets a sequence of triples. At a row where
the stage has a unique predicted number, supply the corresponding
tag, the predicted pool, and the sign assignment of that row.
For any fixed proper cut and any numbering of it, the sequences are
correct simultaneously on its model trace at stationary many heights.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Elementary CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S w Z H e A d p b δ α i g y J : ZFSet.{u}}

/-- What each guide receives at the height of a model. -/
def Markers (S w Z H e A δ : ZFSet.{u}) :=
  ∀ i ∈ A, ∀ g ∈ S, apply (apply H (ZFSet.pair i g)) δ =
    Levels.mark (tag w e i g) (FreshPool S w e (A ∩ i)) (apply Z δ)

/-- A schedule with the correct markers at every proper target cut,
on a stationary set depending on that cut and its numbering. -/
structure MarkerSchedule (V : Set ZFSet.{u}) [TransitiveModel V] (S w Z H : ZFSet.{u}) : Prop where
  /-- The schedule itself belongs to the ground model. -/
  mem : H ∈ V
  /-- One more parameter r in the model suffices to calculate all tags and pools. -/
  targets : ∀ j ∈ aleph2In V, ∀ e ∈ V, IsInjection j (aleph1In V) e →
    ∃ r ∈ V, ∃ σ ∈ V, IsStationaryIn V σ ∧
      ∀ θ K, ElemModel V θ K → r ∈ K → e ∈ K → K ∩ aleph1In V ∈ σ →
        Markers S w Z H e (K ∩ j) (K ∩ aleph1In V)

namespace StageCodes

/-- A marker subject to the lookup at its row. -/
private def At (S w Z d p b i g δ y : ZFSet.{u}) :=
  ∀ α ∈ δ, assigned d p b i δ α →
    y = Levels.mark (ZFSet.pair (apply w α) g) (predictedPool S w d p δ α) (apply Z δ)

variable (h : StageCodes V d p b) (hs : S ∈ V) (hw : w ∈ V) (hz : Z ∈ V)
include h hs hw hz

private theorem guide (hi : i ∈ V) (hg : g ∈ V) :
    ∃ J ∈ V, ∀ δ ∈ aleph1In V, At S w Z d p b i g δ (apply J δ) := by
  have hd := h.sequence
  have hp := h.pairing
  have hr : Definable2 V (At S w Z d p b i g) := by
    unfold At Levels.mark
    zfdef [def_app, app_mem, def_assigned hd hp h.labels, predictedPool.mem hd hp hs hw,
      predictedPool.defn hd hp hs hw]
  obtain ⟨Y, hy, hy'⟩ := collection_of_definable hr aleph1In_mem fun δ hδ ↦ by
    by_cases ha : ∃ α ∈ δ, assigned d p b i δ α
    · obtain ⟨α, hα, ha⟩ := ha
      have hm := trans aleph1In_mem hδ
      have hk := pair_mem (apply_mem hw (trans hm hα)) hg
      refine ⟨_, pair_mem hk (pair_mem (predictedPool.mem hd hp hs hw _ hm _ (trans hm hα))
        (apply_mem hz hm)), fun β hβ hb ↦ ?_⟩
      rw [ha.2 β hβ hb.1]
      rfl
    exact ⟨∅, empty_mem V, fun α hα ht ↦ (ha ⟨α, hα, ht⟩).elim⟩
  obtain ⟨J, hj, -, hJ⟩ := exists_selector_of_definable aleph1In_mem hy hr hy'
  exact ⟨J, hj, hJ⟩

/-- Assemble the sequences for all stages and guides at once. -/
theorem schedule : ∃ H, MarkerSchedule V S w Z H := by
  have hd := h.sequence
  have hp := h.pairing
  have ho := aleph1In_mem (M := V)
  have hk := aleph2In_mem (M := V)
  let R (u J : ZFSet.{u}) := ∃ i ∈ aleph2In V, ∃ g ∈ S, u = ZFSet.pair i g ∧
    ∀ δ ∈ aleph1In V, At S w Z d p b i g δ (apply J δ)
  have hr : Definable2 V R := by
    have ht : Definable3 V fun i g J ↦ ∀ δ ∈ aleph1In V, At S w Z d p b i g δ (apply J δ) := by
      unfold At Levels.mark
      zfdef [def_app, app_mem, def_assigned hd hp h.labels, predictedPool.mem hd hp hs hw,
        predictedPool.defn hd hp hs hw]
    unfold R
    zfdef [ht]
  obtain ⟨Y, hy, hy'⟩ := collection_of_definable hr (prod_mem hk hs) fun u hu ↦ by
    obtain ⟨i, hi, g, hg, rfl⟩ := ZFSet.mem_prod.mp hu
    obtain ⟨J, hj, hJ⟩ := h.guide hs hw hz (trans hk hi) (trans hs hg)
    exact ⟨J, hj, i, hi, g, hg, rfl, hJ⟩
  obtain ⟨H, hH, -, hh⟩ := exists_selector_of_definable (prod_mem hk hs) hy hr hy'
  refine ⟨H, hH, fun j hj e he hi ↦ ?_⟩
  obtain ⟨σ, hm, hσ, hguess⟩ := h.guess_cut hj he hi
  refine ⟨_, pair_mem hp h.labels, σ, hm, hσ, fun θ K hK hpb he' hδ i hi' g hg ↦ ?_⟩
  obtain ⟨hp', hb⟩ := hK.unpair hpb
  have hc := hguess θ K hK hp' hb he' hδ
  have hi'' := isOrdinal_aleph2In.isTransitive _ hj (ZFSet.mem_inter.mp hi').2
  obtain ⟨i', -, g', -, heq, ht⟩ := hh _ (ZFSet.pair_mem_prod.mpr ⟨hi'', hg⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  rw [ht _ (hσ.1 hδ) _ (hc.range _ hi') (hc.assigned hi'), hc.pool hi']
  rfl

end StageCodes

/-- Choose all sign schedules once, before the coherent preparation. -/
theorem exists_markerSchedule (hd : DiamondIn V) (hs : S ∈ V) (hw : w ∈ V) (hz : Z ∈ V) :
    ∃ H, MarkerSchedule V S w Z H := by
  obtain ⟨d, p, b, h⟩ := exists_stageCodes hd
  exact h.schedule hs hw hz

end TopologyByExample.Forcing.CaptureSmall
