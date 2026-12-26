/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Product
public import TopologyByExample.Forcing.Boolean.Label.Graph
public import TopologyByExample.Forcing.Boolean.Embedding.Families
public import TopologyByExample.Forcing.Boolean.Embedding.Values
public import TopologyByExample.Forcing.Boolean.Embedding.Composition

/-!
# The Boolean stage as a standard iteration

The comparison sending each label to its check name reflects the
order, has dense range and preserves the first-stage embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace CompleteEmbedding

variable {M : Set ZFSet.{u}} [TransitiveModel M] (P Q : ForcingPoset M)

/-- A coded order-reflecting map with dense image gives a complete embedding. -/
def ofDenseOrder (f : ZFSet.{u}) (hf : f ∈ M) (h : ZFSet.IsFunc P.P Q.P f)
    (ho : apply f P.one = Q.one)
    (hle : ∀ a ∈ P.P, ∀ b ∈ P.P, Q.Le (apply f a) (apply f b) ↔ P.Le a b)
    (hd : ∀ b ∈ Q.P, ∃ a ∈ P.P, Q.Le (apply f a) b) : CompleteEmbedding P Q where
  fn := f
  fn_mem := hf
  isFunc := h
  map_one := ho
  mono := fun a ha b hb => (hle a ha b hb).mpr
  incompat := by
    rintro a ha b hb hn ⟨q, hq, hqa, hqb⟩
    obtain ⟨c, hc, h'⟩ := hd q hq
    exact hn ⟨_, hc, (hle c hc a ha).mp (h'.trans hqa), (hle c hc b hb).mp (h'.trans hqb)⟩
  reduction := by
    intro q hq
    obtain ⟨a, ha, h'⟩ := hd q hq
    exact ⟨a, ha, fun b hb hl => .of_le (((hle b hb a ha).mpr hl).trans h')⟩

end CompleteEmbedding

namespace BooleanStage

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  (F : BooleanStage P L) {p q r x y z : ZFSet.{u}}
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)


theorem checkGraph_dense (t : ZFSet.{u}) (ht : t ∈ (twoStepPoset M P F.name).P) :
    ∃ s ∈ F.total.P, (twoStepPoset M P F.name).Le (apply F.checkGraph s) t := by
  obtain ⟨r, hr, x, hx, h⟩ := F.exists_check_le ht
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hr, hx⟩, by rwa [F.checkGraph_apply hr hx]⟩

/-- The comparison with the usual iteration using names for labels. -/
def embedding : CompleteEmbedding F.total (twoStepPoset M P F.name) :=
  CompleteEmbedding.ofDenseOrder _ _ F.checkGraph F.checkGraph_mem F.checkGraph_func
    (F.checkGraph_apply P.one_mem_P L.one_mem) (by
      intro a ha b hb
      obtain ⟨p, hp, x, hx, rfl⟩ := ZFSet.mem_prod.mp ha
      obtain ⟨q, hq, y, hy, rfl⟩ := ZFSet.mem_prod.mp hb
      rw [F.checkGraph_apply hp hx, F.checkGraph_apply hq hy, F.check_le_iff hp hq hx hy])
    F.checkGraph_dense

theorem embedding_dense : F.embedding.Dense := F.checkGraph_dense

theorem embedding_first :
    F.embedding.comp F.first = twoStepFstEmbedding M P F.name := by
  refine CompleteEmbedding.ext fun p hp => ?_
  rw [CompleteEmbedding.comp_apply _ _ hp, F.first_apply hp, twoStepFstEmbedding_apply hp]
  exact F.checkGraph_apply hp L.one_mem

/-- The ground-model comparison. -/
def internalIso : F.total.completion ≃o (twoStepPoset M P F.name).completion :=
  F.embedding_dense.internalIso

/-- The comparison on all external regular opens. -/
def valuesIso : F.total.Values ≃o (twoStepPoset M P F.name).Values :=
  F.embedding_dense.valuesIso

end BooleanStage

end TopologyByExample.Forcing
