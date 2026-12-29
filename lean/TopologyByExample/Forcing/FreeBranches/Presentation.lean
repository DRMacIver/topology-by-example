/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Dense
import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer
import TopologyByExample.Forcing.Poset.Inclusion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A common carrier for small forcing orders

Pull the order back along a surjection taking zero to the greatest
condition. The projection gives a complete embedding with dense image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Present a preorder on any large enough carrier containing the empty
set, with the empty set as its top. The map need not be one-to-one. -/
theorem exists_dense_presentation {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) {W : ZFSet.{u}} (hw : W ∈ V) (hz : ∅ ∈ W)
    (hs : HasInjectionIn V P.P W) :
    ∃ T : ForcingPoset V, T.P = W ∧ T.one = ∅ ∧ ∃ i : CompleteEmbedding T P, i.Dense := by
  obtain ⟨π, hπ, hf, ht, hs⟩ := exists_surjection_map_empty P hw hz hs
  have hl := P.le_mem
  let T := ForcingPoset.ofRelation (R := fun a b ↦ P.Le (apply π a) (apply π b))
    hw hz (by unfold ForcingPoset.Le; zfdef)
    (fun _ ha ↦ P.le_refl _ (apply_mem_codomain hf ha))
    (fun _ _ _ _ _ _ h k ↦ P.le_trans h k) (fun _ ha ↦ by
      rw [ht]
      exact P.le_one _ (apply_mem_codomain hf ha))
  have le {a b} (ha : a ∈ T.P) (hb : b ∈ T.P) :
      T.Le a b ↔ P.Le (apply π a) (apply π b) :=
    ForcingPoset.mem_relation.trans (and_iff_right ha |>.trans (and_iff_right hb))
  have inc (a) (ha : a ∈ T.P) (b) (hb : b ∈ T.P) (hn : T.Incompat a b) :
      P.Incompat (apply π a) (apply π b) := by
    rintro ⟨p, hp, hpa, hpb⟩
    obtain ⟨c, hc, rfl⟩ := hs _ hp
    exact hn ⟨c, hc, (le hc ha).mpr hpa, (le hc hb).mpr hpb⟩
  refine ⟨T, rfl, rfl, ⟨π, hπ, hf, ht, fun _ ha _ hb ↦ (le ha hb).mp, inc, ?_⟩, ?_⟩
  · intro p hp
    obtain ⟨a, ha, rfl⟩ := hs _ hp
    exact ⟨a, ha, fun b hb h ↦ ⟨_, apply_mem_codomain hf hb,
      P.le_refl _ (apply_mem_codomain hf hb), (le hb ha).mp h⟩⟩
  intro p hp
  obtain ⟨a, ha, rfl⟩ := hs _ hp
  exact ⟨a, ha, P.le_refl _ hp⟩

end TopologyByExample.Forcing
