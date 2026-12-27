/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointIdeal
public import TopologyByExample.Theorems.SmallHull

/-!
# Closing a countable set of coordinates under basic conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.IdealPoint

variable {D Y ι : Type}

/-- A finite list of conditions on the discrete part. -/
def tests (M : Set D) (B : Set (Set Y)) : Set (Set (D × Set Y)) :=
  {P | P.Finite ∧ P ⊆ M ×ˢ B}

/-- There are countably many tests over a countable set of coordinates
with a countable family of target open sets. -/
theorem countable_tests {M : Set D} {B : Set (Set Y)} (hm : M.Countable) (hb : B.Countable) :
    (tests M B).Countable :=
  countable_ofPred_finite_subset (hm.prod hb)

/-- Require the prescribed conditions on the discrete part and the
same condition at the special point and each point of a finite set. -/
def basic (P : Set (D × Set Y)) (V : Set Y) (T : Set D) : Set (Option D → Y) :=
  {f | (∀ p ∈ P, f (some p.1) ∈ p.2) ∧ f none ∈ V ∧ ∀ d ∈ T, f (some d) ∈ V}

/-- The possible external sets that give a refinement of a cover. -/
def choices (U : ι → Set (Option D → Y)) (P : Set (D × Set Y)) (V : Set Y) :=
  {T : Set D | T.Finite ∧ ∃ i, basic P V T ⊆ U i}

/-- Choose a countable set of coordinates closed under all instances
of the avoidance lemma using conditions from the given countable base. -/
theorem System.hull (I : System D) (hl : LindelofSpace I.bits)
    (U : ι → Set (Option D → Y)) {B : Set (Set Y)} (hb : B.Countable) :
    ∃ M : Set D, M.Countable ∧ ∀ P ∈ tests M B, ∀ V ∈ B,
      ∀ T ∈ choices U P V, Disjoint T M → ∀ A, I.Small A →
        ∃ S ∈ choices U P V, S ⊆ M ∧ Disjoint S A := by
  classical
  choose C hc h using fun P V ↦ I.avoidance hl (choices U P V) (fun _ h ↦ h.1)
  let R (K : Finset D) := ⋃ P ∈ tests (↑K) B, ⋃ V ∈ B, C P V
  have hr (K : Finset D) : (R K).Countable :=
    (countable_tests K.countable_toSet hb).biUnion fun P _ ↦ hb.biUnion fun _ _ ↦ hc _ _
  obtain ⟨M, -, hm, he⟩ := countable_hull countable_empty R hr
  refine ⟨M, hm, fun P hp V hv T ht hd A ha ↦ ?_⟩
  let F := Prod.fst '' P
  have hf : F.Finite := hp.1.image _
  have hs : (↑hf.toFinset : Set D) ⊆ M := by
    rw [hf.coe_toFinset]
    exact image_subset_iff.mpr fun _ hx ↦ (hp.2 hx).1
  have hp' : P ∈ tests (↑hf.toFinset) B := by
    rw [hf.coe_toFinset]
    exact ⟨hp.1, fun _ hx ↦ ⟨mem_image_of_mem _ hx, (hp.2 hx).2⟩⟩
  have hsub : C P V ⊆ M := fun _ hx ↦ he _ hs (mem_biUnion hp' (mem_biUnion hv hx))
  obtain ⟨S, hs, hs', hA⟩ := h P V T ht (hd.mono_right hsub) A ha
  exact ⟨S, hs, hs'.trans hsub, hA⟩

end TopologyByExample.IdealPoint
