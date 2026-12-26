/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Comparison
public import TopologyByExample.Forcing.Boolean.Factorization.Split
public import TopologyByExample.Forcing.Boolean.Extension

/-!
# Quantifying over the two-stage extension

A joint assertion can mention the prefix generic and both models.
Changing the presentation of the second stage leaves these data unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace BooleanStage

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  (F : BooleanStage P L) {p q r x y z : ZFSet.{u}}
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)


theorem forall_generic_iff (φ : Set ZFSet.{u} → CTM.{u} → CTM.{u} → Prop) :
    (∀ H (hH : IsGeneric F.total H), φ (F.first.preimage H)
      (M.extend P (F.first.preimage_isGeneric hH)) (M.extend F.total hH)) ↔
    ∀ G (hG : IsGeneric P G) H (hH : IsGeneric (F.eval hG) H),
      φ G (M.extend P hG) ((M.extend P hG).extend _ hH) := by
  have h := TwoStep.forall_generic_iff F.name (fun G _ => φ G)
  have e : ∀ G (hG : IsGeneric P G),
      (∀ H (hH : IsGeneric (F.name.eval hG) H),
        φ G (M.extend P hG) ((M.extend P hG).extend _ hH)) ↔
      ∀ H (hH : IsGeneric (F.eval hG) H),
        φ G (M.extend P hG) ((M.extend P hG).extend _ hH) := by
    intro G hG
    rw [F.name_eval hG]
  refine Iff.trans ?_ (h.trans (forall_congr' fun G => forall_congr' (e G)))
  have he : ∀ H, F.first.preimage (F.embedding.preimage H) =
      (twoStepFstEmbedding M P F.name).preimage H := by
    intro H
    rw [← CompleteEmbedding.preimage_comp, F.embedding_first]
  have step {G K : Set ZFSet.{u}} {hg : IsGeneric P G} {hk : IsGeneric P K} {N : CTM.{u}}
      (eq : G = K) (v : φ G (M.extend P hg) N) : φ K (M.extend P hk) N := by
    subst K
    exact v
  constructor
  · intro k H hH
    have v := k _ (F.embedding.preimage_isGeneric hH)
    rw [F.embedding_dense.extend_preimage hH] at v
    exact step (he H) v
  · intro k H hH
    have v := k _ (F.embedding_dense.push_isGeneric hH)
    rw [F.embedding_dense.extend_push hH] at v
    have e' := (he (F.embedding.push H)).symm.trans (congrArg F.first.preimage
      (F.embedding_dense.preimage_push hH))
    exact step e' v

end BooleanStage

end TopologyByExample.Forcing
