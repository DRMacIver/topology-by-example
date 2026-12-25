/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Composition

/-!
# Ground posets viewed in larger transitive models

The conditions, order and maps are unchanged. Completeness of an
embedding is absolute here because the reduction property only
quantifies over conditions. A generic over a larger model meets all
old dense sets, and the larger extension contains the smaller one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

variable {V W X : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] [TransitiveModel X]

namespace ForcingPoset

/-- Regard a ground poset as a forcing in a larger model. -/
def over (P : ForcingPoset V) (h : V ⊆ W) : ForcingPoset W where
  P := P.P
  le := P.le
  one := P.one
  P_mem := h P.P_mem
  le_mem := h P.le_mem
  one_mem := h P.one_mem
  one_mem_P := P.one_mem_P
  le_subset := P.le_subset
  le_refl := P.le_refl
  le_trans := P.le_trans
  le_one := P.le_one

theorem over_self (P : ForcingPoset V) : P.over (Set.Subset.refl V) = P := rfl

theorem over_trans (P : ForcingPoset V) (h : V ⊆ W) (k : W ⊆ X) :
    (P.over h).over k = P.over (h.trans k) := rfl

end ForcingPoset

variable {P Q R : ForcingPoset V} {G : Set ZFSet.{u}}

theorem IsGeneric.ground {h : V ⊆ W} (hg : IsGeneric (P.over h) G) : IsGeneric P G where
  subset := hg.subset
  one_mem := hg.one_mem
  upward := hg.upward
  directed := hg.directed
  meets_dense D hd := hg.meets_dense D (h hd)

theorem genericExtension_subset_over (h : V ⊆ W) (P : ForcingPoset V) (G : Set ZFSet.{u}) :
    genericExtension V P.P G ⊆ genericExtension W (P.over h).P G := by
  rintro _ ⟨a, ha, hn, rfl⟩
  exact ⟨a, h ha, hn, rfl⟩

theorem IsGeneric.base_subset {M : CTM.{u}} {R : ForcingPoset M.carrier}
    (hg : IsGeneric R G) : M.carrier ⊆ (M.extend R hg).carrier :=
  subset_genericExtension R hg.one_mem

namespace CompleteEmbedding

/-- Complete embeddings between old orders are still complete. -/
def over (i : CompleteEmbedding P Q) (h : V ⊆ W) : CompleteEmbedding (P.over h) (Q.over h) where
  fn := i.fn
  fn_mem := h i.fn_mem
  isFunc := i.isFunc
  map_one := i.map_one
  mono := i.mono
  incompat := i.incompat
  reduction := i.reduction

theorem over_id (P : ForcingPoset V) (h : V ⊆ W) : (id P).over h = id (P.over h) := rfl

theorem over_comp (i : CompleteEmbedding P Q) (j : CompleteEmbedding Q R) (h : V ⊆ W) :
    (j.comp i).over h = (j.over h).comp (i.over h) := rfl

theorem over_preimage (i : CompleteEmbedding P Q) (h : V ⊆ W) (G : Set ZFSet.{u}) :
    (i.over h).preimage G = i.preimage G := rfl

end CompleteEmbedding

end TopologyByExample.Forcing
