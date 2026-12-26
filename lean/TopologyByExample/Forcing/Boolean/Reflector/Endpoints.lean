/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reflector.Initial
public import TopologyByExample.Forcing.Boolean.Extension

/-!
# What generic endpoints forget

For every regularly dense arrow the endpoint can be read off after
generic pullback. The converse fails even on positive Boolean objects.
A choice between two ground atoms records a genuine distinction of
generic filters with no change in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R S : ForcingPoset M}

open ForcingPoset

variable {i : CompleteEmbedding P Q} {H : Set ZFSet.{u}}

/-- Regular density already gives equality of endpoints. -/
theorem CompleteEmbedding.RegularDense.extension_preimage (h : i.RegularDense)
    (hh : IsGeneric Q H) :
    genericExtension M P.P (i.preimage H) = genericExtension M Q.P H := by
  have he := (CompleteEmbedding.regularDense_iff.mp h).extension_preimage
    (Q.booleanEmbedding_dense.push_isGeneric hh)
  rw [i.preimage_boolean_push hh, P.booleanEmbedding_dense.extension_push
    (i.preimage_isGeneric hh), Q.booleanEmbedding_dense.extension_push hh] at he
  exact he

theorem CompleteEmbedding.RegularDense.extend_preimage {N : CTM.{u}}
    {A B : ForcingPoset N.carrier} {j : CompleteEmbedding A B}
    (h : j.RegularDense) (hh : IsGeneric B H) :
    N.extend A (j.preimage_isGeneric hh) = N.extend B hh :=
  CTM.eq_of_carrier_eq (h.extension_preimage hh)

namespace ForcingPoset

open TransitiveModel CompleteEmbedding

/-- A chain of length two sees the distinction between density and
regular density. Its bottom condition has no preimage below it. -/
theorem exists_regularDense_not_dense (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ (P Q : ForcingPoset M) (i : CompleteEmbedding P Q), i.onPositive.IsIso ∧ ¬ i.Dense := by
  have ha := singleton_mem (empty_mem M)
  let T := atomicChoice ha
  have hp : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := mem_singleton.mpr rfl
  have ht : (∅ : ZFSet.{u}) ∈ T.P := mem_insert_of_mem _ hp
  have he {q} (hq : q ∈ T.P) : T.Le ∅ q :=
    (atomicChoice_le ha).mpr ⟨ht,
      (mem_insert_iff.mp hq).elim Or.inr fun h => Or.inl (mem_singleton.mp h).symm⟩
  refine ⟨_, T, T.fromInitial, (fromInitial_isIso_iff T).mpr fun _ hx _ hy =>
    ⟨∅, ht, he hx, he hy⟩, fun hd => ?_⟩
  obtain ⟨r, hr, hle⟩ := hd ∅ ht
  rw [fromInitial_apply hr] at hle
  have h : ({∅} : ZFSet.{u}) = ∅ := atomicChoice_of_le ha hp hle
  rw [h] at hp
  exact ZFSet.notMem_empty ∅ hp

theorem atomicChoice_boolean_extension {A : ZFSet.{u}} (ha : A ∈ M)
    (hg : IsGeneric (atomicChoice ha).booleanPoset H) :
    genericExtension M (atomicChoice ha).booleanPoset.P H = M := by
  rw [← (atomicChoice ha).booleanEmbedding_dense.extension_preimage hg]
  exact atomicChoice_extension ha ((atomicChoice ha).booleanEmbedding.preimage_isGeneric hg)

/-- A two-atom forcing and the trivial forcing both have only the ground
as an endpoint. Even between their positive Boolean completions the
connecting map fails to be invertible. -/
theorem exists_same_endpoints_not_isIso (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ (P Q : ForcingPoset M) (i : CompleteEmbedding P Q),
      Local P ∧ Local Q ∧ ¬ i.IsIso ∧
      (∀ G, IsGeneric P G → genericExtension M P.P G = M) ∧
      ∀ H, IsGeneric Q H → genericExtension M Q.P H = M := by
  have ha := insert_mem (empty_mem M) (singleton_mem (singleton_mem (empty_mem M)))
  let T := atomicChoice ha
  refine ⟨_, _, T.fromInitial.onPositive, local_booleanPoset _, local_booleanPoset _,
    fun hi => ?_, fun _ hg => atomicChoice_boolean_extension (empty_mem M) hg,
    fun _ hh => atomicChoice_boolean_extension ha hh⟩
  have hx : (∅ : ZFSet.{u}) ∈ insert ∅ ({{∅}} : ZFSet.{u}) := mem_insert _ _
  have hy : ({∅} : ZFSet.{u}) ∈ insert ∅ ({{∅}} : ZFSet.{u}) :=
    mem_insert_of_mem _ (mem_singleton.mpr rfl)
  have hn : (∅ : ZFSet.{u}) ≠ {∅} := by
    intro h
    have hp : ∅ ∈ ({∅} : ZFSet.{u}) := mem_singleton.mpr rfl
    rw [← h] at hp
    exact notMem_empty ∅ hp
  exact atomicChoice_incompat ha hx hy hn ((fromInitial_isIso_iff T).mp hi
    _ (mem_insert_of_mem _ hx) _ (mem_insert_of_mem _ hy))

end ForcingPoset

end TopologyByExample.Forcing
