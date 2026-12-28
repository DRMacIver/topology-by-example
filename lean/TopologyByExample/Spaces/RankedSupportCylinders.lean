/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportAvoidance
import all TopologyByExample.Spaces.RankedSupports

/-!
# Choosing cylinders in products of spaces of ranked supports

Use a countable set of labels for all the factors at once.
When a basic cylinder uses additional negative coordinates,
replace those coordinates by internal ones while continuing to
avoid the prescribed supports.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.RankedSupports.Power

variable {J ι : Type} (V : J → Label → Prop)

/-- Flatten a tuple of labels to a single array of bits. -/
def array (a : J → Label) (d : J × Label) := code (a d.1) d.2

/-- Coordinates at which the array is one. -/
def support (a : J → Label) := {d : J × Label | d.2 ∈ supp (a d.1)}

/-- All the arrays representing points of the product. -/
def arrays := array '' {a : J → Label | ∀ j, V j (a j)}

/-- Finite tests with labels in the specified set. -/
def testsOn (J : Type) (M : Set Label) :=
  {T : Set (J × Label) | T.Finite ∧ T ⊆ univ ×ˢ M}

/-- Countably many labels in countably many factors give countably many finite tests. -/
theorem countable_tests [Countable J] {M : Set Label} (hm : M.Countable) :
    (testsOn J M).Countable := countable_ofPred_finite_subset (countable_univ.prod hm)

variable (U : ι → Set (J × Label → Bool))

/-- A cylinder defines a refinement on the product, with coordinates
in the first set required and those in the second forbidden. -/
def Refines (P N : Set (J × Label)) (i : ι) : Prop :=
  ∀ a, (∀ j, V j (a j)) → P ⊆ support a → Disjoint N (support a) → array a ∈ U i

/-- Allowable new negative coordinates in the factors indexed by a finite list. -/
def candidates (P N : Set (J × Label)) {m : ℕ} (s : Fin m → J) :=
  {t : Fin m → Label | (∀ k, V (s k) (t k)) ∧
    ∃ i, Refines V U P (N ∪ range fun k ↦ (s k, t k)) i}

private theorem plan (hv : ∀ j, Rules (V j)) (P N : Set (J × Label)) {m : ℕ}
    (s : Fin m → J) :
    ∃ C : Set Label, C.Countable ∧ ∀ t ∈ candidates V U P N s, (∀ k, t k ∉ C) →
      ∀ a : J → Label, (∀ j, V j (a j)) → ∃ u ∈ candidates V U P N s,
        range u ⊆ C ∧ ∀ k, u k ∉ supp (a (s k)) := by
  obtain ⟨C, hc, h⟩ := avoid (F := candidates V U P N s) (V := V ∘ s)
    (fun k ↦ hv (s k)) (fun _ ht ↦ ht.1)
  refine ⟨C, hc, fun t ht hm a ha ↦ ?_⟩
  choose H hf hg hh using fun k ↦ (hv (s k)).pieces (ha (s k))
  obtain ⟨u, hu, hus, he⟩ := h t ht hm H hf hg
  refine ⟨u, hu, hus, fun k hk ↦ ?_⟩
  obtain ⟨P, hp, hpk⟩ := hh k _ hk
  exact he k P hp hpk

/-- Close a countable set under all finite patterns and choices of factors. -/
theorem cylinder_hull [Countable J] (hv : ∀ j, Rules (V j)) :
    ∃ M : Set Label, M.Countable ∧ ∀ P ∈ testsOn J M, ∀ N ∈ testsOn J M,
      ∀ (m : ℕ) (s : Fin m → J), ∀ t ∈ candidates V U P N s, (∀ k, t k ∉ M) →
        ∀ a : J → Label, (∀ j, V j (a j)) → ∃ u ∈ candidates V U P N s,
          range u ⊆ M ∧ ∀ k, u k ∉ supp (a (s k)) := by
  choose C hc hs using fun P N m (s : Fin m → J) ↦ plan V U hv P N s
  let f (K : Set Label) :=
    ⋃ P ∈ testsOn J K, ⋃ N ∈ testsOn J K, ⋃ m, ⋃ s, C P N m s
  have hf (K : Set Label) (hk : K.Finite) : (f K).Countable := by
    have h := countable_tests (J := J) hk.countable
    exact h.biUnion fun _ _ ↦ h.biUnion fun _ _ ↦
      countable_iUnion fun _ ↦ countable_iUnion fun _ ↦ hc _ _ _ _
  obtain ⟨M, hm, h⟩ := countable_hull f hf
  refine ⟨M, hm, fun P hp N hn m s t ht ht' a ha ↦ ?_⟩
  let K := Prod.snd '' (P ∪ N)
  have hk : K.Finite := (hp.1.union hn.1).image _
  have hkm : K ⊆ M := image_subset_iff.mpr fun _ hd ↦ (union_subset hp.2 hn.2 hd).2
  have hp' : P ∈ testsOn J K :=
    ⟨hp.1, fun _ hd ↦ ⟨trivial, mem_image_of_mem _ (Or.inl hd)⟩⟩
  have hn' : N ∈ testsOn J K :=
    ⟨hn.1, fun _ hd ↦ ⟨trivial, mem_image_of_mem _ (Or.inr hd)⟩⟩
  have sub : C P N m s ⊆ M := fun _ hx ↦
    h K hk hkm (mem_biUnion hp' (mem_biUnion hn'
      (mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨s, hx⟩⟩)))
  obtain ⟨u, hu, hum, he⟩ := hs P N m s t ht (fun k hk ↦ ht' k (sub hk)) a ha
  exact ⟨u, hu, hum.trans sub, he⟩

end TopologyByExample.RankedSupports.Power
