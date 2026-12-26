/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reflector.Density

/-!
# A second Boolean completion is canonically the first

The positive regular opens of the positive completion are principal.
Their generators are obtained by taking the union of their codes.
Both directions are complete embeddings with graphs in the ground.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R S : ForcingPoset M}

open CompleteEmbedding

variable {s t : ZFSet.{u}}

/-- The image of s under the completed unit is the principal regular open
of s. Every positive refinement of s has a basic refinement coming from s. -/
theorem mapCode_booleanEmbedding (hs : s ∈ P.positive) :
    P.booleanEmbedding.mapCode s = P.booleanPoset.basicOpen s := by
  ext x
  rw [mapCode, basicOpen, mem_hull, mem_hull]
  refine and_congr_right fun _ => ?_
  constructor
  · intro h q hq hqx
    obtain ⟨u, hu, r, hr, hrq, hru⟩ := h q hq hqx
    obtain ⟨_, p, hp, hpu⟩ := P.booleanEmbedding.mem_imageCode.mp hu
    have hp' := P.positive_subset hs hp
    have he := apply_eq_of_mem (isFunction_of_isFunc P.booleanEmbedding.isFunc) hpu
    rw [booleanEmbedding_apply hp'] at he
    subst u
    exact ⟨s, mem_singleton.mpr rfl, r, hr, hrq, hru.trans ((basicOpen_le_iff hp' hs).mpr hp)⟩
  · intro h q hq hqx
    obtain ⟨u, hu, r, hr, hrq, hru⟩ := h q hq hqx
    obtain rfl := mem_singleton.mp hu
    obtain ⟨p, hp, hpr⟩ := basicOpen_dense hr
    have hps := (basicOpen_le_iff hp hs).mp (hpr.trans hru)
    have hf := P.booleanEmbedding.graph_pair hp
    rw [booleanEmbedding_apply hp] at hf
    exact ⟨P.basicOpen p, P.booleanEmbedding.mem_imageCode.mpr
      ⟨basicOpen_mem hp, p, hps, hf⟩, _, basicOpen_mem hp, hpr.trans hrq, .refl (basicOpen_mem hp)⟩

/-- The two comparisons from one completion to two coincide. -/
theorem booleanEmbedding_onPositive (P : ForcingPoset M) :
    P.booleanEmbedding.onPositive = P.booleanPoset.booleanEmbedding := by
  apply CompleteEmbedding.ext
  intro s hs
  rw [onPositive_apply _ hs, mapCode_booleanEmbedding hs,
    booleanEmbedding_apply (P := P.booleanPoset) hs]

/-- Idempotence at the level of ground posets and complete embeddings. -/
theorem booleanEmbedding_isIso (P : ForcingPoset M) :
    P.booleanPoset.booleanEmbedding.IsIso :=
  P.booleanEmbedding_onPositive ▸ P.booleanEmbedding_dense.onPositive_isIso

/-- Pass from positive values of the positive completion to positive values. -/
def flatten (P : ForcingPoset M) :
    CompleteEmbedding P.booleanPoset.booleanPoset P.booleanPoset :=
  P.booleanEmbedding_isIso.inv

@[simp]
theorem flatten_comp (P : ForcingPoset M) :
    P.flatten.comp P.booleanPoset.booleanEmbedding = CompleteEmbedding.id P.booleanPoset :=
  P.booleanEmbedding_isIso.inv_comp

@[simp]
theorem comp_flatten (P : ForcingPoset M) :
    P.booleanPoset.booleanEmbedding.comp P.flatten =
      CompleteEmbedding.id P.booleanPoset.booleanPoset :=
  P.booleanEmbedding_isIso.comp_inv

theorem basicOpen_positive_iff (hs : s ∈ P.positive) (ht : t ∈ P.positive) :
    t ∈ P.booleanPoset.basicOpen s ↔ P.booleanPoset.Le t s := by
  rw [← basicOpen_le_iff (P := P.booleanPoset) ht (basicOpen_mem (P := P.booleanPoset) hs),
    ← booleanEmbedding_apply (P := P.booleanPoset) ht,
    ← booleanEmbedding_apply (P := P.booleanPoset) hs]
  exact ⟨P.booleanEmbedding_isIso.orderBijection.reflect t ht s hs,
    P.booleanPoset.booleanEmbedding.mono t ht s hs⟩

theorem flatten_basicOpen (hs : s ∈ P.positive) :
    apply P.flatten.fn (P.booleanPoset.basicOpen s) = s := by
  rw [← booleanEmbedding_apply (P := P.booleanPoset) hs]
  exact P.booleanEmbedding_isIso.inv_apply hs

theorem basicOpen_flatten (ht : t ∈ P.booleanPoset.positive) :
    P.booleanPoset.basicOpen (apply P.flatten.fn t) = t := by
  rw [← booleanEmbedding_apply (P.flatten.apply_mem_P ht)]
  exact P.booleanEmbedding_isIso.apply_inv ht

/-- Every internally coded positive regular open of BP is uniquely principal. -/
theorem existsUnique_principal (ht : t ∈ P.booleanPoset.positive) :
    ∃! s, s ∈ P.positive ∧ P.booleanPoset.basicOpen s = t := by
  refine ⟨_, ⟨P.flatten.apply_mem_P ht, basicOpen_flatten ht⟩, ?_⟩
  rintro s ⟨hs, rfl⟩
  exact (flatten_basicOpen hs).symm

/-- On the actual codes the inverse takes the union of the family. -/
theorem flatten_eq_sUnion (ht : t ∈ P.booleanPoset.positive) :
    apply P.flatten.fn t = sUnion t := by
  obtain ⟨s, ⟨hs, rfl⟩, _⟩ := existsUnique_principal ht
  rw [flatten_basicOpen hs]
  ext x
  constructor
  · exact fun hx => mem_sUnion.mpr ⟨s, mem_basicOpen (P := P.booleanPoset) hs, hx⟩
  · intro hx
    obtain ⟨u, hu, hx⟩ := mem_sUnion.mp hx
    have hu' := P.booleanPoset.positive_subset (basicOpen_mem (P := P.booleanPoset) hs) hu
    exact (P.boolean_le.mp ((basicOpen_positive_iff hs hu').mp hu)).2.2 hx

end TopologyByExample.Forcing.ForcingPoset
