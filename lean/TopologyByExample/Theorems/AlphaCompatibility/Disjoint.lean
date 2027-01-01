/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompatibility.Independent

/-!
# Disjointness as an α₄ product test

Allow a neutral label in every factor and forbid each other label
to occur twice. For a family of sets, every choice of labels avoids
repetition exactly when the sets are pairwise disjoint. The neutral
label keeps even the factor for the empty set in the fourth gap.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Compatibility

open Companion CompactSum

variable {U J : Type}

/-- The labels for which repetition matters. -/
def active (U : Type) : Set (Option U) := {i | i ≠ none}

/-- Include the neutral label with every choice. -/
def marked (E : Set U) : Set (Option U) := insert none (some '' E)

theorem none_mem (E : Set U) : none ∈ marked E := mem_insert _ _

theorem some_mem {E : Set U} {i : U} : some i ∈ marked E ↔ i ∈ E := by
  rw [marked, mem_insert_iff, or_iff_right (Option.some_ne_none i)]
  exact (Option.some_injective _).mem_set_image

/-- An encoding with one free label does not increase the cardinal bound. -/
theorem option_bound (hu : #U ≤ 2 ^ 𝔠) : #(Option U) ≤ 2 ^ 𝔠 := by
  rw [mk_option]
  exact (add_le_add hu le_rfl).trans_eq
    (add_one_eq (aleph0_le_continuum.trans (Cardinal.cantor _).le))

/-- The purely set-theoretic reason that disjointness is the product criterion. -/
theorem disjoint_iff (F : J → Set U) :
    Pairwise (Disjoint on F) ↔
      ∀ g : ∀ j, ↥(marked (F j)), InjOn (fun j ↦ (g j).val)
        ((fun j ↦ (g j).val) ⁻¹' active U) := by
  classical
  constructor
  · intro h g i hi j _ he
    change (g i).val = (g j).val at he
    have hm : (g i).val ∈ marked (F j) := he.symm ▸ (g j).property
    by_contra hn
    obtain hi' | ⟨u, hu, he'⟩ := (g i).property
    · exact hi hi'
    exact disjoint_left.mp (h hn) hu (some_mem.mp (he'.symm ▸ hm))
  intro h i j hn
  refine disjoint_left.mpr ?_
  intro u hi hj
  let g (k) : ↥(marked (F k)) :=
    if hu : u ∈ F k then ⟨some u, some_mem.mpr hu⟩ else ⟨none, none_mem _⟩
  have he (k) (hk : u ∈ F k) : (g k).val = some u := by simp only [g, dite_eq_left hk]
  have ha (k) (hk : u ∈ F k) : (g k).val ∈ active U :=
    (he k hk).symm ▸ (show some u ∈ active U from Option.some_ne_none _)
  exact hn (h g (ha i hi) (ha j hj) ((he i hi).trans (he j hj).symm))

variable {K : Option U → Type} [∀ i, TopologicalSpace (K i)]

/-- One factor for each subset. -/
abbrev Block (K : Option U → Type) (E : Set U) := Factor K (marked E)

/-- The exact product formula for all the blocks, including the empty block. -/
theorem block_product (h : ∀ i, CompactWitness (K i))
    (hp : ∀ (J : Type) (f : J → Option U),
      Space .four (∀ i, K (f i)) ↔ #J < 𝔠 ∧ InjOn f (f ⁻¹' active U))
    (F : J → Set U) :
    Space .four (∀ i, Block K (F i)) ↔ #J < 𝔠 ∧ Pairwise (Disjoint on F) := by
  have hc i := (h i).compact
  have ht i := (h i).hausdorff
  have hi (i) : Infinite (K i) := aleph0_le_mk_iff.mp
    ((h i).size.symm ▸ aleph0_le_continuum)
  have : ∀ i, Nonempty (marked (F i)) := fun _ ↦ ⟨none, none_mem _⟩
  rw [four_pi (P := fun j (a : marked (F j)) ↦ K a.val), disjoint_iff]
  refine ⟨fun hx ↦ ⟨((hp _ _).mp (hx (fun _ ↦ ⟨none, none_mem _⟩))).1,
    fun g ↦ ((hp _ _).mp (hx g)).2⟩, fun ⟨hs, hh⟩ g ↦
      (hp _ (fun j ↦ (g j).val)).mpr ⟨hs, hh g⟩⟩

/-- Against any external partner, the test splits into one condition per label. -/
theorem block_tests (h : ∀ i, CompactWitness (K i)) (E : Set U) (Z : Type*)
    [TopologicalSpace Z] :
    Space .four (Z × Block K E) ↔
      Space .four (Z × K none) ∧ ∀ i ∈ E, Space .four (Z × K (some i)) := by
  have hc i := (h i).compact
  have ht i := (h i).hausdorff
  have hi (i) : Infinite (K i) := aleph0_le_mk_iff.mp
    ((h i).size.symm ▸ aleph0_le_continuum)
  have : Nonempty (marked E) := ⟨none, none_mem _⟩
  rw [stable (k := .four) (K := fun a : marked E ↦ K a.val) nofun]
  refine ⟨fun hs ↦ ⟨hs ⟨none, none_mem _⟩, fun i hi ↦ hs ⟨some i, some_mem.mpr hi⟩⟩, ?_⟩
  rintro ⟨hs, hh⟩ ⟨(_ | i), hi⟩
  · exact hs
  exact hh i (some_mem.mp hi)

end TopologyByExample.Alpha.Compatibility
