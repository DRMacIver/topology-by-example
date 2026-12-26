/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingFunctions
public import TopologyByExample.Theorems.Collectionwise
import Mathlib.Tactic.TypeStar

/-!
# The cylinder obstruction along the principal evaluations

Bing's finite specifications argument applies to every family of open
sets meeting the principal evaluations. With uncountably many labels
it prevents disjoint expansion of a closed discrete subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.BingFunctions

variable {A : Type*}

/-- Every disjoint family of open sets meeting the principal evaluations is countable. -/
theorem countable_meeting {ι : Type*} (a : ι → A) (U : ι → Set (Space A))
    (ho : ∀ i, IsOpen (U i)) (ha : ∀ i, point (a i) ∈ U i)
    (hd : Pairwise (fun i j ↦ Disjoint (U i) (U j))) : Countable ι := by
  classical
  choose F e he hsub using fun i ↦ exists_tube ((ho i).mem_nhds (ha i))
  have hf (n : ℕ) : {i | (F i).card = n}.Finite := by
    by_contra! hn
    obtain ⟨B, hB⟩ := BingExampleG.compatible_of_bounded (fun i ↦ {s : Set A | a i ∈ s})
      n hn F (fun _ h ↦ le_of_eq h)
    have hm (i) (hi : ∀ s ∈ F i, s ∈ B ↔ a i ∈ s) : binary B ∈ U i := by
      apply hsub i
      intro s hs
      simpa [hi s hs] using he i
    apply hB
    apply Set.Subsingleton.finite
    intro i hi j hj
    exact not_ne_iff.mp fun h ↦ disjoint_left.mp (hd h) (hm i hi.2) (hm j hj.2)
  apply countable_univ_iff.mp
  exact (countable_iUnion fun n ↦ (hf n).countable).mono fun i _ ↦
    mem_iUnion.mpr ⟨(F i).card, rfl⟩

/-- A closed discrete subspace without pairwise disjoint open expansions. -/
theorem not_collectionwiseHausdorff [Uncountable A] :
    ¬ CollectionwiseHausdorffSpace (Space A) := by
  intro h
  obtain ⟨U, ho, hm, hd⟩ := h.expand _ isClosed_points isDiscrete_points
  let i : A → range (point (A := A)) := fun a ↦ ⟨point a, mem_range_self _⟩
  have hi : Function.Injective i :=
    fun _ _ he ↦ point_injective (congrArg Subtype.val he)
  exact not_countable (countable_meeting id (U ∘ i) (fun a ↦ ho (i a)) (fun a ↦ hm (i a))
    fun _ _ hn ↦ hd (hi.ne hn))

/-- Failure even of the weaker expansion property precludes a diagonal square root. -/
theorem not_stronglyCollectionwiseNormal [Uncountable A] :
    ¬ StronglyCollectionwiseNormalSpace (Space A) := by
  intro h
  have : CollectionwiseNormalSpace (Space A) := collectionwise_of_strongCollectionwise
  exact not_collectionwiseHausdorff (A := A) collectionwiseHausdorff_of_collectionwise

end TopologyByExample.BingFunctions
