/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Comparison
public import TopologyByExample.Forcing.Boolean.Embedding.Positive

/-!
# Naturality of the comparison

Regularisation of the direct image uses only the old order and graph.
Its effect on an old open is independent of the ground. The resulting
commuting square holds on the coded arrows, on Boolean homomorphisms
and on pullbacks of filters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open ZFSet ForcingPoset

variable {M N L : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel L]
  {P Q R : ForcingPoset M} {p q s t : ZFSet.{u}}

variable (i : CompleteEmbedding P Q) (h : M ⊆ N)

theorem over_mapCode (s : ZFSet.{u}) : (i.over h).mapCode s = i.mapCode s := rfl

theorem over_values (a : P.Values) : (i.over h).values a = i.values a := rfl

theorem groundHom_naturality :
    (Q.groundHom h).comp i.internalHom = (i.over h).internalHom.comp (P.groundHom h) := rfl

/-- Apply a complete embedding before or after recompleting, with the same result. -/
theorem recompletion_naturality :
    (Q.recompletion h).comp (i.onPositive.over h) =
      (i.over h).onPositive.comp (P.recompletion h) := by
  apply ext
  intro s hs
  have hs' : s ∈ P.positive := hs
  rw [comp_apply _ _ hs, comp_apply _ _ hs, recompletion_apply h hs',
    onPositive_apply _ (over_positive h hs'), over_mapCode]
  exact (recompletion_apply h (i.onPositive.apply_mem_P hs')).trans (i.onPositive_apply hs')

theorem recompletion_values :
    (Q.recompletion h).values.comp (i.onPositive.over h).values =
      (i.over h).onPositive.values.comp (P.recompletion h).values := by
  rw [← values_comp, recompletion_naturality, values_comp]

theorem recompletion_preimage (H : Set ZFSet.{u}) :
    i.onPositive.preimage ((Q.recompletion h).preimage H) =
      (P.recompletion h).preimage ((i.over h).onPositive.preimage H) := by
  rw [← over_preimage i.onPositive h, ← preimage_comp, recompletion_naturality, preimage_comp]

end TopologyByExample.Forcing.CompleteEmbedding
