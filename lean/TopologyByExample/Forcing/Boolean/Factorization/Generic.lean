/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Naturality
public import TopologyByExample.Forcing.Boolean.Extension
public import TopologyByExample.Forcing.Boolean.Factorization.Embedding

/-!
# Generics of the factorization and their extensions

The two dense comparisons identify generics, preserving both the prefix
and the final transitive model. At a valid pair the identification is
exactly simultaneous truth of its two coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding.PresentsQuotient

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {i : CompleteEmbedding P Q}
  {D : ForcedPosetData M P} (h : i.PresentsQuotient D) {H : Set ZFSet.{u}}

/-- Send a large generic to its corresponding two-step generic. -/
def pairs (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  h.embedding.preimage (Q.booleanEmbedding.push H)

theorem pairs_isGeneric (hH : IsGeneric Q H) :
    IsGeneric (twoStepPoset M P D) (h.pairs H) :=
  h.embedding.preimage_isGeneric (Q.booleanEmbedding_dense.push_isGeneric hH)

theorem pairs_first (hH : IsGeneric Q H) :
    (twoStepFstEmbedding M P D).preimage (h.pairs H) = i.preimage H := by
  rw [pairs, ← preimage_comp, h.embedding_first, preimage_comp,
    Q.booleanEmbedding_dense.preimage_push hH]

theorem pairs_extend (hH : IsGeneric Q H) :
    M.extend _ (h.pairs_isGeneric hH) = M.extend Q hH :=
  (h.embedding_dense.extend_preimage (Q.booleanEmbedding_dense.push_isGeneric hH)).trans
    (Q.booleanEmbedding_dense.extend_push hH)

theorem mem_pairs (hH : IsGeneric Q H) {p σ : ZFSet.{u}} :
    ZFSet.pair p σ ∈ h.pairs H ↔ ZFSet.pair p σ ∈ twoStepP M P D ∧
      p ∈ i.preimage H ∧ val (i.preimage H) σ ∈ H := by
  unfold pairs preimage
  refine and_congr_right fun hs ↦ ?_
  rw [h.embedding_apply hs, mem_boolean_push hH (h.positive hs)]
  exact i.point_factorPair hH hs

/-- The actual second filter in `twoStep_generic_split` is the given filter on `Q`. -/
theorem pairs_second (hH : IsGeneric Q H) :
    {y | ∃ p ∈ i.preimage H, ∃ σ, ZFSet.pair p σ ∈ h.pairs H ∧
      val (i.preimage H) σ = y} = H := by
  ext y
  constructor
  · rintro ⟨p, -, σ, hs, rfl⟩
    exact ((h.mem_pairs hH).mp hs).2.2
  · intro hy
    obtain ⟨p, hp, σ, hs, rfl⟩ := TwoStep.exists_pair_of_eval_mem (i.preimage_isGeneric hH)
      ((h.generic hH).subset hy)
    exact ⟨p, hp, σ, (h.mem_pairs hH).mpr ⟨hs, hp, hy⟩, rfl⟩

/-- The dense comparison and the Boolean unit induce inverse bijections. -/
def genericEquiv :
    {H : Set ZFSet.{u} // IsGeneric Q H} ≃
      {K : Set ZFSet.{u} // IsGeneric (twoStepPoset M P D) K} where
  toFun H := ⟨_, h.pairs_isGeneric H.property⟩
  invFun K := ⟨_, Q.booleanEmbedding.preimage_isGeneric
    (h.embedding_dense.push_isGeneric K.property)⟩
  left_inv H := by
    apply Subtype.ext
    exact (congrArg Q.booleanEmbedding.preimage (h.embedding_dense.push_preimage
      (Q.booleanEmbedding_dense.push_isGeneric H.property))).trans
      (Q.booleanEmbedding_dense.preimage_push H.property)
  right_inv K := by
    apply Subtype.ext
    exact (congrArg h.embedding.preimage (Q.booleanEmbedding_dense.push_preimage
      (h.embedding_dense.push_isGeneric K.property))).trans
      (h.embedding_dense.preimage_push K.property)

theorem genericEquiv_extend (H : {H : Set ZFSet.{u} // IsGeneric Q H}) :
    M.extend _ (h.genericEquiv H).property = M.extend _ H.property :=
  h.pairs_extend H.property

include h in
theorem forall_generic_iff (φ : CTM.{u} → Prop) :
    (∀ K (hK : IsGeneric (twoStepPoset M P D) K), φ (M.extend _ hK)) ↔
      ∀ H (hH : IsGeneric Q H), φ (M.extend _ hH) :=
  (h.embedding_dense.forall_generic_iff φ).trans
    (Q.booleanEmbedding_dense.forall_generic_iff φ).symm

end TopologyByExample.Forcing.CompleteEmbedding.PresentsQuotient
