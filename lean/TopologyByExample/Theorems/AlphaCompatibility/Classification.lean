/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompatibility.Compact

/-!
# Classification of arbitrary product patterns

Assuming 𝔭 = 𝔠, families of nonempty sets on a set of size continuum
give all possible α₄ product patterns of non-indiscrete α₄ spaces.
A single system of compacta handles every pattern, with no restriction
on the cardinality of the index set or of the original spaces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Compatibility

open Companion CompactSum CardinalCharacteristics

variable {K : Choice → Type} [∀ i, TopologicalSpace (K i)]

/-- An intersection in every choice of summands. -/
theorem factor_product (h : ∀ i, CompactWitness (K i))
    (hp : ∀ (J : Type) (f : J → Choice),
      Space .four (∀ j, K (f j)) ↔ #J < 𝔠 ∧ ∃ t, ∀ j, t ∈ (f j).val)
    {J : Type} (F : J → Set Choice) (hf : ∀ j, (F j).Nonempty) :
    Space .four (∀ j, Factor K (F j)) ↔ #J < 𝔠 ∧ Intersects F := by
  have hc i := (h i).compact
  have ht i := (h i).hausdorff
  have hi (i) : Infinite (K i) := aleph0_le_mk_iff.mp
    ((h i).size.symm ▸ aleph0_le_continuum)
  have : ∀ i, Nonempty (F i) := fun i ↦ (hf i).to_subtype
  rw [four_pi (P := fun j (a : F j) ↦ K a.val)]
  exact ⟨fun hx ↦ ⟨((hp _ _).mp (hx (fun i ↦ Classical.arbitrary (F i)))).1,
    fun g ↦ ((hp _ _).mp (hx g)).2⟩, fun ⟨hs, hr⟩ g ↦
      (hp _ (fun j ↦ (g j).val)).mpr ⟨hs, hr g⟩⟩

/-- The same family of closed retracts realizes every intersection test. -/
theorem universal (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (K : Choice → Type) (_ : ∀ i, TopologicalSpace (K i)),
      Fourth (SumSpace K) ∧
      (∀ F : Set Choice, F.Nonempty → Fourth (Factor K F) ∧
        ∃ (e : Factor K F → SumSpace K) (r : SumSpace K → Factor K F),
          IsClosedEmbedding e ∧ Continuous r ∧ LeftInverse r e) ∧
      ∀ (J : Type) (F : J → Set Choice), (∀ i, (F i).Nonempty) →
        (Space .four (∀ i, Factor K (F i)) ↔ #J < 𝔠 ∧ Intersects F) := by
  obtain ⟨K, t, hw, hp⟩ := compact h
  have : Nonempty Choice := ⟨univ, univ_nonempty⟩
  exact ⟨K, t, sum choice_size hw, fun _ ↦ factor hw, fun _ ↦ factor_product hw hp⟩

variable {V : Type*}

/-- Realize the given criterion with all other listed properties fixed. -/
theorem realize (h : pseudoIntersectionNumber = 𝔠) {Q : ∀ J : Type, (J → V) → Prop}
    (hq : ByIntersections Q) :
    ∃ (Y : V → Type) (_ : ∀ v, TopologicalSpace (Y v)), (∀ v, Fourth (Y v)) ∧
      ∀ (J : Type) (f : J → V), ProductFacts J (∀ j, Y (f j)) ∧
        (Space .four (∀ j, Y (f j)) ↔ Q J f) := by
  obtain ⟨F, hf, he⟩ := hq
  obtain ⟨K, t, _, hw, hp⟩ := universal h
  have hw' (v) := (hw _ (hf v)).1
  exact ⟨fun v ↦ Factor K (F v), fun _ ↦ inferInstance, hw', fun J f ↦
    ⟨Fourth.products (fun j ↦ hw' (f j)),
      (hp _ (F ∘ f) (fun j ↦ hf (f j))).trans (he J f).symm⟩⟩

/-- Exact classification, without a cardinality hypothesis on the family. -/
theorem classify (h : pseudoIntersectionNumber = 𝔠) (Q : ∀ J : Type, (J → V) → Prop) :
    (∃ (Y : V → Type) (_ : ∀ v, TopologicalSpace (Y v)), (∀ v, Fourth (Y v)) ∧
      ∀ (J : Type) (f : J → V), ProductFacts J (∀ j, Y (f j)) ∧
        (Space .four (∀ j, Y (f j)) ↔ Q J f)) ↔ ByIntersections Q := by
  refine ⟨?_, realize h⟩
  rintro ⟨Y, t, hw, hp⟩
  have ht v := (hw v).hausdorff
  have hi v := (hw v).infinite
  exact of_products (X := Y) (fun v ↦ (hw v).four) (fun J f ↦ (hp J f).2)

/-- Preserve exactly the pattern of an arbitrary system of non-indiscrete
α₄ spaces on compact fourth-gap examples. -/
theorem simulate (h : pseudoIntersectionNumber = 𝔠) {X : V → Type*}
    [∀ v, TopologicalSpace (X v)] [∀ v, NontrivialTopology (X v)]
    (hx : ∀ v, Space .four (X v)) :
    ∃ (Y : V → Type) (_ : ∀ v, TopologicalSpace (Y v)), (∀ v, Fourth (Y v)) ∧
      ∀ (J : Type) (f : J → V), ProductFacts J (∀ j, Y (f j)) ∧
        (Space .four (∀ j, Y (f j)) ↔ Space .four (∀ j, X (f j))) :=
  realize h (of_products hx fun _ _ ↦ Iff.rfl)

end TopologyByExample.Alpha.Compatibility
