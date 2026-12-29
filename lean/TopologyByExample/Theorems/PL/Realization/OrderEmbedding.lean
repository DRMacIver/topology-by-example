/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderRealizationMap
import TopologyByExample.Theorems.OrderRealizationCW

/-!
# Order embeddings and closed subcomplexes

An order embedding realizes to the inclusion of the subcomplex on the
chosen vertices. Its inverse there simply reads off their coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.McCord.Realization

open Set

variable {P Q : Type*} [PartialOrder P] [Fintype P] [PartialOrder Q] [Fintype Q]

/-- Pushing weights along an injective monotone map preserves each individual mass. -/
theorem map_weight_apply {f : P →o Q} (hf : Function.Injective f) (w : Realization P) (p : P) :
    (map f w).weight (f p) = w.weight p := by
  classical
  rw [map_weight]
  simp only [hf.eq_iff, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]

theorem injective_map {f : P →o Q} (hf : Function.Injective f) :
    Function.Injective (map f) := by
  intro w x h
  refine Subtype.ext (funext fun p ↦ ?_)
  exact (map_weight_apply hf w p).symm.trans
    ((congrArg (fun z ↦ weight z (f p)) h).trans (map_weight_apply hf x p))

/-- A point belongs to the realized suborder precisely when it is supported there. -/
theorem mem_range_map_embedding (e : P ↪o Q) (x : Realization Q) :
    x ∈ range (map e.toOrderHom) ↔ ∀ q, 0 < x.weight q → q ∈ range e := by
  classical
  constructor
  · rintro ⟨w, rfl⟩ q hq
    obtain ⟨p, _, hp⟩ := (map_weight_pos e.toOrderHom w q).mp hq
    exact ⟨p, hp⟩
  · intro hs
    have hz (q : Q) (hq : q ∉ range e) : x.weight q = 0 :=
      (le_of_not_gt fun hp ↦ hq (hs q hp)).antisymm (x.weight_nonneg q)
    let w : Realization P :=
      ⟨fun p ↦ x.weight (e p), fun _ ↦ x.weight_nonneg _,
        (Fintype.sum_of_injective e e.injective _ x.weight hz (fun _ ↦ rfl)).trans x.sum_weight,
        fun _ _ hp hp' ↦ (x.weight_comparable hp hp').imp e.le_iff_le.mp e.le_iff_le.mp⟩
    refine ⟨w, Subtype.ext (funext fun q ↦ ?_)⟩
    change (map e.toOrderHom w).weight q = x.weight q
    by_cases hq : q ∈ range e
    · obtain ⟨p, rfl⟩ := hq
      exact map_weight_apply (f := e.toOrderHom) e.injective w p
    rw [hz q hq, map_weight]
    exact Finset.sum_eq_zero fun p _ ↦ ite_eq_right fun he ↦ hq ⟨p, he⟩

/-- The realization of a suborder is a closed subspace. -/
theorem isClosedEmbedding_map {f : P →o Q} (hf : Function.Injective f) :
    Topology.IsClosedEmbedding (map f) := by
  have : CompactSpace (Realization P) := compactSpace_realization
  have : T2Space (Realization Q) := t2Space
  exact (map f).continuous.isClosedEmbedding (injective_map hf)

end TopologyByExample.McCord.Realization
