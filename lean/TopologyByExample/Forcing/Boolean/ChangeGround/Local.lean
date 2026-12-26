/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ChangeGround.Comparison
public import TopologyByExample.Forcing.Boolean.Reflector.Localization

/-!
# When the old completion is still complete

A dense arrow into a local object is invertible precisely when its
source is local. For the comparison between the two positive cones,
this amounts to the absence of new regular open codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFSet

variable {M N L : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel L]
  {P Q R : ForcingPoset M} {p q s t : ZFSet.{u}}

namespace CompleteEmbedding

/-- Being local is inherited by a retract. -/
theorem local_of_retract {i : CompleteEmbedding P Q} {j : CompleteEmbedding Q P}
    (hq : Local Q) (he : j.comp i = id P) : Local P := by
  apply (local_iff P).mpr
  apply unit_isIso_of_retract (j := j.comp (i.descend ((local_iff Q).mp hq)))
  rw [comp_assoc, descend_comp_unit, he]

theorem RegularDense.isIso_iff_local {i : CompleteEmbedding P Q} (hi : i.RegularDense)
    (hq : Local Q) : i.IsIso ↔ Local P := by
  refine ⟨fun h => local_of_retract hq h.inv_comp, fun hp => ?_⟩
  obtain ⟨j, hj⟩ := (hi.orthogonal ((local_iff P).mp hp)).2 (id P)
  change j.comp i = id P at hj
  refine ⟨j, hj, (hi.orthogonal ((local_iff Q).mp hq)).1 ?_⟩
  change (i.comp j).comp i = (id Q).comp i
  rw [comp_assoc, hj, comp_id, id_comp]

end CompleteEmbedding

namespace ForcingPoset

open CompleteEmbedding

variable (P) (h : M ⊆ N)

theorem recompletion_isIso_iff_local :
    (P.recompletion h).IsIso ↔ Local (P.booleanPoset.over h) :=
  (P.recompletion_dense h).regularDense.isIso_iff_local (local_booleanPoset _)

/-- The comparison is invertible exactly when all the positive codes
of the larger ground are already in the smaller one. -/
theorem recompletion_isIso_iff :
    (P.recompletion h).IsIso ↔ ∀ s ∈ (P.over h).positive, s ∈ M := by
  constructor
  · intro hi s hs
    obtain ⟨t, ht, he⟩ := hi.orderBijection.surjective s hs
    have ht' : t ∈ P.positive := ht
    rw [recompletion_apply h ht'] at he
    exact he ▸ TransitiveModel.trans P.positive_mem ht'
  · intro hi
    apply OrderBijection.isIso
    constructor
    · intro p hp q hq he
      have hp' : p ∈ P.positive := hp
      have hq' : q ∈ P.positive := hq
      rw [recompletion_apply h hp', recompletion_apply h hq'] at he
      exact (over_boolean_le h hp' hq').mp he
    · intro p hp q hq he
      exact (recompletion_apply (P := P) h hp).symm.trans
        (he.trans (recompletion_apply (P := P) h hq))
    · intro s hs
      have hs' := (mem_over_positive (P := P) h).mpr ⟨hs, hi s hs⟩
      exact ⟨s, hs', recompletion_apply h hs'⟩

theorem recompletion_isIso_iff_groundHom :
    (P.recompletion h).IsIso ↔ Function.Surjective (P.groundHom h) := by
  rw [recompletion_isIso_iff]
  constructor
  · intro hi a
    apply (groundHom_range h a).mpr
    by_cases ha : a.val = ⊥
    · rw [ha, openCode_bot]
      exact TransitiveModel.empty_mem M
    exact hi _ ((P.over h).mem_positive.mpr ⟨_, a.property, ha, rfl⟩)
  · intro hi s hs
    obtain ⟨a, ha, _, rfl⟩ := (P.over h).mem_positive.mp hs
    exact (groundHom_range h ⟨a, ha⟩).mp (hi ⟨a, ha⟩)

theorem recompletion_isIso_of_no_new_subsets (hs : ∀ s ∈ N, s ⊆ P.P → s ∈ M) :
    (P.recompletion h).IsIso :=
  (P.recompletion_isIso_iff h).mpr fun s he =>
    hs s (TransitiveModel.trans (P.over h).positive_mem he) ((P.over h).positive_subset he)

end ForcingPoset

end TopologyByExample.Forcing
