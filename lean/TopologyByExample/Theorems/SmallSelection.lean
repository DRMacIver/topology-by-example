/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualBounds
public import TopologyByExample.Theorems.GammaSelections
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Selection properties below the bounding and dominating numbers

Every Lindelöf space smaller than the bounding number is Hurewicz, and every
Lindelöf space smaller than the dominating number is Menger. Countable
subcovers assign a natural-valued function to each point. An eventual bound,
or a function missed by domination, then chooses the required finite sets.
These are the lower-bound halves of the corresponding critical-cardinality
equalities; no converse or existence of a counterexample is assumed here.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.SelectionPrinciples

open CardinalCharacteristics

variable {X : Type}

/-- Every open cover of a Lindelöf space has an enumerated subcover. -/
theorem IsOpenCover.exists_enumeration [TopologicalSpace X] [LindelofSpace X]
    {𝒰 : Set (Set X)} (h𝒰 : IsOpenCover 𝒰) :
    ∃ U : ℕ → Set X, (∀ n, U n ∈ 𝒰) ∧ ∀ x, ∃ n, x ∈ U n := by
  let : Nonempty 𝒰 := h𝒰.nonempty.to_subtype
  obtain ⟨f, hf⟩ := isLindelof_univ.indexed_countable_subcover
    (fun U : 𝒰 ↦ U.val) (fun U ↦ h𝒰.isOpen U U.property) (by
      intro x _
      obtain ⟨U, hU, hx⟩ := h𝒰.covers x
      exact mem_iUnion.mpr ⟨⟨U, hU⟩, hx⟩)
  exact ⟨fun n ↦ (f n).val, fun n ↦ (f n).property,
    fun x ↦ mem_iUnion.mp (hf (mem_univ x))⟩

/-- An initial finite part of an enumerated cover. -/
def initialSelection (U : ℕ → Set X) (k : ℕ) : Finset (Set X) := by
  classical
  exact (Finset.range (k + 1)).image U

/-- Every selected member belongs to its source family. -/
theorem initialSelection_subset {𝒰 : Set (Set X)} {U : ℕ → Set X}
    (hU : ∀ n, U n ∈ 𝒰) (k : ℕ) : (↑(initialSelection U k) : Set (Set X)) ⊆ 𝒰 := by
  classical
  rintro V hV
  obtain ⟨n, _, rfl⟩ := Finset.mem_image.mp hV
  exact hU n

/-- A point covered before the cutoff belongs to the selected finite union. -/
theorem mem_sUnion_initialSelection {U : ℕ → Set X} {x : X} {j k : ℕ}
    (hjk : j ≤ k) (hx : x ∈ U j) : x ∈ ⋃₀ (↑(initialSelection U k) : Set (Set X)) := by
  classical
  exact ⟨U j, Finset.mem_image.mpr
    ⟨j, Finset.mem_range.mpr (Nat.lt_succ_of_le hjk), rfl⟩, hx⟩

variable [TopologicalSpace X] [LindelofSpace X]

/-- A Lindelöf space smaller than b is Hurewicz. -/
theorem hurewicz_of_cardinal_lt_boundingNumber (hX : #X < boundingNumber) : Hurewicz X := by
  classical
  intro 𝒰 h𝒰 hn
  choose U hU hc using fun n ↦ (h𝒰 n).exists_enumeration
  choose f hf using fun (x : X) (n : ℕ) ↦ hc n x
  have hsmall : #(range f) < boundingNumber := mk_range_le.trans_lt hX
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hsmall
  let F : ℕ → Finset (Set X) := fun n ↦ initialSelection (U n) (g n)
  have hF : ∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n :=
    fun n ↦ initialSelection_subset (hU n) (g n)
  refine ⟨F, hF, gammaCovers_of_eventual_finite_selections h𝒰 hn F hF ?_⟩
  intro x
  filter_upwards [hg (f x) (mem_range_self x)] with n hn
  exact mem_sUnion_initialSelection hn (hf x n)

/-- A Lindelöf space smaller than d is Menger. -/
theorem menger_of_cardinal_lt_dominatingNumber (hX : #X < dominatingNumber) : Menger X := by
  classical
  intro 𝒰 h𝒰
  let : Nonempty X := (h𝒰 0).toIsCover.nonempty_type
  choose U hU hc using fun n ↦ (h𝒰 n).exists_enumeration
  choose f hf using fun (x : X) (n : ℕ) ↦ hc n x
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt (mk_range_le.trans_lt hX :
    #(range f) < dominatingNumber)
  let F : ℕ → Finset (Set X) := fun n ↦ initialSelection (U n) (g n)
  have hF : ∀ n, (↑(F n) : Set (Set X)) ⊆ 𝒰 n :=
    fun n ↦ initialSelection_subset (hU n) (g n)
  refine ⟨F, hF, isOpenCover_iUnion_selections h𝒰 F hF ?_⟩
  intro x
  have hex : ∃ n, f x n ≤ g n := by
    by_contra! h
    exact hg (f x) (mem_range_self x) (Eventually.of_forall (fun n ↦ (h n).le))
  obtain ⟨n, hn⟩ := hex
  obtain ⟨V, hV, hxV⟩ := mem_sUnion_initialSelection hn (hf x n)
  exact ⟨n, V, hV, hxV⟩

end TopologyByExample.SelectionPrinciples
