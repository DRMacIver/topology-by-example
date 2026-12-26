/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Values

/-!
# The dense comparison with the recomputed completion

The old positive codes give a dense family among the new ones because
they contain every basic open. The resulting complete embedding acts
by the identity and commutes with the units and successive enlargements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

variable {M N L : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel L]
  {P Q R : ForcingPoset M} {p q s t : ZFSet.{u}}

open CompleteEmbedding

/-- The inclusion of old positive codes is dense. Any new common
refinement of two old codes has a further basic refinement, already
present in the smaller ground. -/
theorem recompletion_denseMap (P : ForcingPoset M) (h : M ⊆ N) :
    DenseMap (P.booleanPoset.over h) (P.over h).booleanPoset (fun s => s) where
  definable := (Delta0Pred.eq TransitiveModel.nonempty 1 0).toDefinable
  maps := fun _ hs => over_positive h hs
  one := rfl
  mono := fun he => (over_boolean_le h he.mem_left he.mem_right).mpr he
  compatible := by
    intro s hs t ht he
    obtain ⟨r, hr, hrs, hrt⟩ := he
    obtain ⟨p, hp, hpr⟩ := basicOpen_dense hr
    have hu : P.basicOpen p ∈ P.positive := basicOpen_mem hp
    exact ⟨_, hu, (over_boolean_le h hu hs).mp (hpr.trans hrs),
      (over_boolean_le h hu ht).mp (hpr.trans hrt)⟩
  dense := by
    intro s hs
    obtain ⟨p, hp, hps⟩ := basicOpen_dense hs
    exact ⟨P.basicOpen p, basicOpen_mem (P := P) hp, hps⟩

/-- Compare the unchanged old poset of Boolean conditions with the
positive completion computed after enlarging the model. -/
def recompletion (P : ForcingPoset M) (h : M ⊆ N) :
    CompleteEmbedding (P.booleanPoset.over h) (P.over h).booleanPoset :=
  (P.recompletion_denseMap h).embedding

theorem recompletion_dense (P : ForcingPoset M) (h : M ⊆ N) : (P.recompletion h).Dense :=
  (P.recompletion_denseMap h).embedding_dense

theorem recompletion_apply (h : M ⊆ N) (hs : s ∈ P.positive) :
    apply (P.recompletion h).fn s = s :=
  (P.recompletion_denseMap h).apply_graph hs

theorem recompletion_unit (P : ForcingPoset M) (h : M ⊆ N) :
    (P.recompletion h).comp (P.booleanEmbedding.over h) = (P.over h).booleanEmbedding := by
  apply CompleteEmbedding.ext
  intro p hp
  rw [comp_apply _ _ hp, booleanEmbedding_apply hp]
  exact (recompletion_apply h (P.booleanEmbedding.apply_mem_P hp)).trans (booleanEmbedding_apply hp)

theorem recompletion_refl (P : ForcingPoset M) :
    P.recompletion (Set.Subset.refl M) = CompleteEmbedding.id P.booleanPoset := by
  apply CompleteEmbedding.ext
  intro s hs
  exact (recompletion_apply _ hs).trans (id_apply hs).symm

theorem recompletion_trans (P : ForcingPoset M) (h : M ⊆ N) (k : N ⊆ L) :
    P.recompletion (h.trans k) =
      ((P.over h).recompletion k).comp ((P.recompletion h).over k) := by
  apply CompleteEmbedding.ext
  intro s hs
  have hs' : s ∈ P.positive := hs
  refine (recompletion_apply (h.trans k) hs').trans (Eq.symm ?_)
  exact (comp_apply ((P.over h).recompletion k) ((P.recompletion h).over k) hs).trans
    ((recompletion_apply k ((P.recompletion h).apply_mem_P hs')).trans
      (recompletion_apply h hs'))

end TopologyByExample.Forcing.ForcingPoset
