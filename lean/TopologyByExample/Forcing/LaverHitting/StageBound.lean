/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CH
public import TopologyByExample.Forcing.Examples.LaverModel

/-!
# Small power sets in the initial Laver extensions

As for the Miller iteration, properness preserves ω₁ and each initial
stage still satisfies CH. Thus an early family of reals has size at most
ℵ₁ even in the full extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The initial Laver extension at an index strictly below the full length. -/
abbrev laverReflectStage (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverIterPoset M) G) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :=
  M.extend (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hα))
    (csIter_generic_restrict (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hα)
      (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hα) hG)

namespace LaverReflect

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G)

/-- The full generic extension. -/
abbrev finalModel := M.extend (laverIterPoset M) hG

/-- Ground sets remain in the full extension. -/
theorem ground_subset : M.carrier ⊆ (finalModel M hG).carrier :=
  subset_genericExtension _ hG.one_mem

/-- Each initial stage is included in the full model. -/
theorem stage_subset {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    (laverReflectStage M hG hα).carrier ⊆ (finalModel M hG).carrier := by
  have h := (csIterInclEmbedding M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hα)).genericExtension_subset G
  rw [csIterInclEmbedding_preimage] at h
  exact h

/-- The final ω₂ agrees with the length of the iteration. -/
theorem length_eq (hCH : CHIn M.carrier) :
    aleph2In (finalModel M hG).carrier = aleph2In M.carrier :=
  proper_and_aleph2CC_preserves_alephNat M _ (laverIterPoset_isProper M)
    (laverIterPoset_hasAleph2CC M hCH) hG 2

/-- A power set of a countable ground set computed at an early stage
still has size at most ℵ₁ in the full extension. -/
theorem small (hCH : CHIn M.carrier) {α Z : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hz : Z ∈ M.carrier) (hc : IsCountableIn M.carrier Z) :
    HasInjectionIn (finalModel M hG).carrier
      (powersetIn (laverReflectStage M hG hα).carrier Z) (aleph1In (finalModel M hG).carrier) := by
  let P := csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hα)
  have hk := csIter_generic_restrict (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert _ _) (isOrdinal_aleph2In.isTransitive _ hα) hG
  let A := (laverReflectStage M hG hα).carrier
  have : TransitiveModel A := (laverReflectStage M hG hα).model
  have hg : M.carrier ⊆ A := subset_genericExtension P hk.one_mem
  have hp := csIter_isProper_of_shelahIH (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hα)
    (csIter_shelah_extension _ (laverIterSpec_allProper M) _)
  have he : aleph1In (finalModel M hG).carrier = aleph1In A :=
    (proper_preserves_aleph1 M _ (laverIterPoset_isProper M) hG).trans
      (proper_preserves_aleph1 M P hp hk).symm
  obtain ⟨f, hf, hfi⟩ := hc
  have hu : HasInjectionIn A Z ZFSet.omega := ⟨f, hg hf, hfi⟩
  obtain ⟨e, hem, hei⟩ := hasInjectionIn_trans (powersetIn_mem (hg hz))
    (powersetIn_mem omega_mem) aleph1In_mem
    (hasInjectionIn_powersetIn_of_hasInjectionIn (hg hz) omega_mem hu)
    (csIter_ch _ hCH (laverIterSpec_allProper M) (laverIterSpec_isoFixed M) hα hk)
  rw [he]
  exact ⟨e, stage_subset M hG hα hem, hei⟩

end LaverReflect

end TopologyByExample.Forcing
