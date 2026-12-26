/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakPPoints.Refinement

/-!
# Resolving a complete requirement in one step

If adjoining all sets of the requirement destroys independence, add a
witnessing box instead. No proper extension can then contain the entire
requirement. Otherwise a single unused row provides all the refinements.
Consequently it suffices to visit each requirement once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function Order

namespace TopologyByExample.WeakPPoints

open Filter
open LinkedFilters

variable {κ : Cardinal.{0}} {C L I X : Type}
  {A : Matrix I X L C} {H : Hat L C} {F G : Filter X} {K : Set I}

/-- Every proper extension containing the given family has a refinement. -/
def Resolved (κ : Cardinal.{0}) (H : Hat L C) (F : Filter X) (B : Finset C → Set X) : Prop :=
  ∀ U : Filter X, U ≤ F → U.NeBot → (∀ t, B t ∈ U) →
    ∃ D, (∀ a, D a ∈ U) ∧ Refines κ H B D

theorem le_adjoin {B : C → Set X} (h : G ≤ F) (hb : ∀ t, B t ∈ G) :
    G ≤ adjoinFamily F B :=
  le_iInf fun _ ↦ le_inf h (le_principal_iff.mpr ((biInter_finset_mem _).mpr
    fun s _ ↦ hb s))

theorem Matrix.Active.resolve (h : A.Active H F K) (ha : A.Independent κ H)
    (hk : K.Nonempty) (B : Finset C → Set X) :
    ∃ G : Filter X, ∃ D : Finset I,
      G ≤ F ∧ A.Active H G (K \ D) ∧ Resolved κ H G B := by
  by_cases hb : A.Active H (adjoinFamily F B) K
  · obtain ⟨i, hi⟩ := hk
    let R := A.refined i B
    let U := adjoinFamily F B
    refine ⟨adjoinFamily U R, {i}, (adjoinFamily_le U R).trans (adjoinFamily_le F B),
      hb.add_refined hi (mem_adjoinFamily F B), ?_⟩
    exact fun G hg _ _ ↦ ⟨R, fun a ↦ hg (mem_adjoinFamily U R a), ha.refines i B⟩
  · unfold Matrix.Active at hb
    push Not at hb
    obtain ⟨D, hd, g, he⟩ := hb
    refine ⟨_, D, inf_le_left, h.add_box D hd g, ?_⟩
    intro G hg hn hb
    have ht : (adjoinFamily F B ⊓ 𝓟 (A.box D g)).NeBot :=
      hn.mono (le_inf (le_adjoin (hg.trans inf_le_left) hb) (hg.trans inf_le_right))
    exact (ht.ne he).elim

end TopologyByExample.WeakPPoints
