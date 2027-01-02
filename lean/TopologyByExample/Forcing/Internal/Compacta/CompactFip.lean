/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Part
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The finite intersection property for indexed closed conditions

The conditions are specified by one definable predicate of an index and a point.
Their codes need not be collected into a function. A finite number of indices
can always be collected in the model from individual membership proofs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M} {I : ZFSet.{u}}

/-- Collect witnesses for a finite family of existential assertions. -/
theorem finite_collect (hI : I ∈ M) {F : Set ZFSet.{u}} (hf : F.Finite)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (he : ∀ x ∈ F, ∃ i ∈ I, P x i) :
    ∃ E ∈ finSubsetsIn M I, ∀ x ∈ F, ∃ i ∈ E, P x i := by
  induction F, hf using Set.Finite.induction_on with
  | empty => exact ⟨_, empty_mem_finSubsetsIn hI, fun _ h ↦ (Set.notMem_empty _ h).elim⟩
  | @insert y F _ _ ih =>
    obtain ⟨i, hi, hy⟩ := he y (Set.mem_insert _ _)
    obtain ⟨E, hE, he⟩ := ih fun x hx ↦ he x (Set.mem_insert_of_mem _ hx)
    refine ⟨_, insert_mem_finSubsetsIn hI hi hE, fun x hx ↦ ?_⟩
    rcases Set.mem_insert_iff.mp hx with rfl | hx
    · exact ⟨_, ZFSet.mem_insert _ _, hy⟩
    · obtain ⟨j, hj, h⟩ := he x hx
      exact ⟨j, ZFSet.mem_insert_of_mem _ hj, h⟩

/-- The compactness test for closed indexed conditions, with internal witnesses. -/
theorem Compact.fip (hc : Compact M S.carrier S.opens) (hI : I ∈ M)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 M P)
    (ho : ∀ i ∈ I, ∀ x ∈ S.carrier, ¬ P i x →
      ∃ U ∈ S.opens, x ∈ U ∧ ∀ y ∈ U, ¬ P i y)
    (hf : ∀ F ∈ finSubsetsIn M I, ∃ x ∈ S.carrier, ∀ i ∈ F, P i x) :
    ∃ x ∈ S.carrier, ∀ i ∈ I, P i x := by
  by_contra! hn
  let 𝒰 := ZFSet.sep (fun U ↦ ∃ i ∈ I, ∀ x ∈ U, ¬ P i x) S.opens
  have hm : 𝒰 ∈ M := sep_mem_of_definable (by zfdef [hd]) S.opens_mem
  have he : Covers S.carrier 𝒰 := by
    intro x hx
    obtain ⟨i, hi, hix⟩ := hn x hx
    obtain ⟨U, hu, hxu, hU⟩ := ho i hi x hx hix
    exact ⟨U, ZFSet.mem_sep.mpr ⟨hu, i, hi, hU⟩, hxu⟩
  obtain ⟨G, hg, hcov⟩ := hc _ ((mem_powersetIn S.opens_mem).mpr
    ⟨hm, ZFSet.sep_subset⟩) he
  obtain ⟨F, hF, hF'⟩ := finite_collect hI (P := fun U i ↦ ∀ x ∈ U, ¬ P i x)
    (finite_of_mem_finSubsetsIn hm hg) fun _ hu ↦
      (ZFSet.mem_sep.mp (subset_of_mem_finSubsetsIn hm hg hu)).2
  obtain ⟨x, hx, h⟩ := hf F hF
  obtain ⟨U, hu, hxU⟩ := hcov x hx
  obtain ⟨i, hi, he⟩ := hF' U hu
  exact he x hxU (h i hi)

end TopologyByExample.Forcing.Internal
