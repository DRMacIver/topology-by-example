/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Positive
public import TopologyByExample.Forcing.Poset.CompleteEmbedding

/-!
# The canonical complete embedding into the Boolean completion

We first give a constructor for complete embeddings which takes a definable
map on conditions and its order properties. The embedding into the completion
has dense range for every preorder.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}

namespace CompleteEmbedding

/-- Density of the range in the target poset. -/
def Dense (i : CompleteEmbedding P Q) : Prop :=
  ∀ q ∈ Q.P, ∃ p ∈ P.P, Q.Le (apply i.fn p) q

/-- Order conditions on a map of forcing preorders with dense range. -/
structure DenseMap (P Q : ForcingPoset M) (f : ZFSet.{u} → ZFSet.{u}) : Prop where
  definable : Definable2 M (fun p q => q = f p)
  maps : ∀ p ∈ P.P, f p ∈ Q.P
  one : f P.one = Q.one
  mono : ∀ {p q}, P.Le p q → Q.Le (f p) (f q)
  compatible : ∀ p ∈ P.P, ∀ q ∈ P.P, Q.Compat (f p) (f q) → P.Compat p q
  dense : ∀ q ∈ Q.P, ∃ p ∈ P.P, Q.Le (f p) q

namespace DenseMap

variable {f : ZFSet.{u} → ZFSet.{u}} (h : DenseMap P Q f)

include h in
theorem isFunc : ZFSet.IsFunc P.P Q.P (ZFSet.pairSep (fun p q => q = f p) P.P Q.P) := by
  constructor
  · intro _ hs
    obtain ⟨p, hp, q, hq, rfl, _⟩ := ZFSet.mem_pairSep.mp hs
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  · intro p hp
    refine ⟨_, ZFSet.mem_pairSep.mpr ⟨p, hp, _, h.maps p hp, rfl, rfl⟩, ?_⟩
    intro _ hx
    obtain ⟨x, _, y, _, he, hy⟩ := ZFSet.mem_pairSep.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hy

include h in
theorem apply_graph {p} (hp : p ∈ P.P) :
    apply (ZFSet.pairSep (fun p q => q = f p) P.P Q.P) p = f p :=
  apply_eq_of_mem (isFunction_of_isFunc h.isFunc)
    (ZFSet.mem_pairSep.mpr ⟨_, hp, _, h.maps p hp, rfl, rfl⟩)

/-- Package the graph into a complete embedding in the ground model. -/
def embedding : CompleteEmbedding P Q where
  fn := ZFSet.pairSep (fun p q => q = f p) P.P Q.P
  fn_mem := pairSep_mem h.definable P.P_mem Q.P_mem
  isFunc := h.isFunc
  map_one := (h.apply_graph P.one_mem_P).trans h.one
  mono := by
    intro p hp q hq hpq
    rw [h.apply_graph hp, h.apply_graph hq]
    exact h.mono hpq
  incompat := by
    intro p hp q hq hne
    rw [h.apply_graph hp, h.apply_graph hq]
    exact fun hc => hne (h.compatible p hp q hq hc)
  reduction := by
    intro q hq
    obtain ⟨p, hp, hpq⟩ := h.dense q hq
    refine ⟨p, hp, fun r hr hrp => ?_⟩
    rw [h.apply_graph hr]
    exact ForcingPoset.Compat.of_le ((h.mono hrp).trans hpq)

theorem embedding_dense : h.embedding.Dense := by
  intro q hq
  obtain ⟨p, hp, hpq⟩ := h.dense q hq
  refine ⟨p, hp, ?_⟩
  simpa only [embedding, h.apply_graph hp] using hpq

end DenseMap

end CompleteEmbedding

namespace ForcingPoset

theorem basicOpen_definable (P : ForcingPoset M) :
    Definable2 M (fun p q => q = P.basicOpen p) := by
  have hs : Delta0Pred M (fun ρ => ρ 0 = ({ρ 1} : ZFSet.{u})) := by
    refine ((Delta0Pred.mem TransitiveModel.nonempty 1 0).and
      (Delta0Pred.ball TransitiveModel.trans 0
        (Delta0Pred.eq TransitiveModel.nonempty 0 2))).of_iff fun ρ _ => ?_
    change (ρ 1 ∈ ρ 0 ∧ ∀ x ∈ ρ 0, x = ρ 1) ↔ _
    constructor
    · rintro ⟨ha, h⟩
      exact ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_singleton.mpr (h x hx),
        fun hx => (ZFSet.mem_singleton.mp hx).symm ▸ ha⟩
    · intro h
      rw [h]
      exact ⟨ZFSet.mem_singleton.mpr rfl, fun _ => ZFSet.mem_singleton.mp⟩
  refine (DefinablePred.ex (hs.and (P.delta0_eq_hull 2 0)).toDefinable).of_iff
    fun ρ hρ => ?_
  change (∃ s ∈ M, s = {ρ 0} ∧ ρ 1 = P.hull s) ↔ _
  exact ⟨fun ⟨_, _, hs, h⟩ => h.trans (congrArg P.hull hs),
    fun h => ⟨_, singleton_mem (hρ 0), rfl, h⟩⟩

theorem basicOpen_denseMap (P : ForcingPoset M) :
    CompleteEmbedding.DenseMap P P.booleanPoset P.basicOpen where
  definable := P.basicOpen_definable
  maps := fun _ => basicOpen_mem
  one := P.basicOpen_one
  mono := basicOpen_mono
  compatible := fun _ hp _ hq => basicOpen_compat hp hq
  dense := fun _ => basicOpen_dense

/-- The canonical complete embedding into the Boolean completion. -/
def booleanEmbedding (P : ForcingPoset M) : CompleteEmbedding P P.booleanPoset :=
  P.basicOpen_denseMap.embedding

theorem booleanEmbedding_dense (P : ForcingPoset M) : P.booleanEmbedding.Dense :=
  P.basicOpen_denseMap.embedding_dense

theorem booleanEmbedding_apply {p : ZFSet.{u}} (hp : p ∈ P.P) :
    apply P.booleanEmbedding.fn p = P.basicOpen p :=
  P.basicOpen_denseMap.apply_graph hp

end ForcingPoset

end TopologyByExample.Forcing
