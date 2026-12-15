/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PseudocompactCovers
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.UniformSpace.Uniformizable
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs

/-!
# Completely regular pseudocompact spaces are Baire

A completely regular pseudocompact space is a Baire space
(`TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegularSpace`). Given dense open
sets `f n` and a nonempty open set `W`, regularity gives nonempty open sets
`V 0 = W ⊇ V 1 ⊇ ⋯` with `closure (V (n + 1)) ⊆ V n ∩ f n`. If the closures had empty
intersection, the family `V` would be locally finite, and a completely regular pseudocompact space
has no infinite locally finite family of nonempty open sets. So the closures meet, and any common
point lies in `W` and in every `f n`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A completely regular pseudocompact space is a Baire space. -/
theorem PseudocompactSpace.baireSpace_of_completelyRegularSpace [CompletelyRegularSpace X]
    [PseudocompactSpace X] : BaireSpace X where
  baire_property f hfo hfd := by
    rw [dense_iff_inter_open]
    intro W hWo hWne
    have key : ∀ (n : ℕ) (U : Set X), IsOpen U → U.Nonempty →
        ∃ V, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ U ∩ f n := by
      intro n U hU hUne
      obtain ⟨x, hxU, hxf⟩ := (hfd n).inter_open_nonempty U hU hUne
      obtain ⟨C, hC, hCc, hCsub⟩ :=
        exists_mem_nhds_isClosed_subset ((hU.inter (hfo n)).mem_nhds ⟨hxU, hxf⟩)
      exact ⟨interior C, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.2 hC⟩,
        (closure_minimal interior_subset hCc).trans hCsub⟩
    choose! g hgo hgne hgsub using key
    let V : ℕ → Set X := fun n ↦ Nat.rec W (fun k Vk ↦ g k Vk) n
    have hV : ∀ n, IsOpen (V n) ∧ (V n).Nonempty := by
      intro n
      induction n with
      | zero => exact ⟨hWo, hWne⟩
      | succ k ih => exact ⟨hgo k _ ih.1 ih.2, hgne k _ ih.1 ih.2⟩
    have hVsucc : ∀ n, closure (V (n + 1)) ⊆ V n ∩ f n := fun n ↦
      hgsub n _ (hV n).1 (hV n).2
    have hanti : Antitone V := antitone_nat_of_succ_le fun n ↦
      subset_closure.trans ((hVsucc n).trans inter_subset_left)
    by_contra hcon
    have hempty : ∀ x, ∃ n, x ∉ closure (V (n + 1)) := by
      intro x
      by_contra hx
      push Not at hx
      exact hcon ⟨x, (hVsucc 0 (hx 0)).1, mem_iInter.2 fun n ↦ (hVsucc n (hx n)).2⟩
    have hlf : LocallyFinite V := by
      intro x
      obtain ⟨n, hn⟩ := hempty x
      refine ⟨(closure (V (n + 1)))ᶜ, isClosed_closure.isOpen_compl.mem_nhds hn, ?_⟩
      refine (finite_lt_nat (n + 1)).subset ?_
      rintro k ⟨y, hyk, hy⟩
      by_contra hk
      exact hy (subset_closure (hanti (not_lt.1 hk) hyk))
    exact infinite_univ ((finite_nonempty_locallyFinite_open hlf fun n ↦ (hV n).1).subset
      fun n _ ↦ (hV n).2)

end TopologyByExample
