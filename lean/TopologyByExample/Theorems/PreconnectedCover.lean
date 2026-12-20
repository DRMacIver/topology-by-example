/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Clopen
public import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.TypeStar

/-!
# Counting open pieces against preconnected pieces

If a space is covered by `m` pairwise disjoint nonempty open sets and also by `n` preconnected
sets, then `m ≤ n` (`card_le_of_open_disjoint_and_preconnected_cover`): each open set is clopen,
so each preconnected set meets at most one of them.

The lemma was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, as a private lemma of `Spaces/RigidDendrite.lean`, where
`Spaces/RigidAttachments.lean` had a copy. Claude Opus 5.5 (Anthropic's AI model), working under
the direction of Deklan Webster, moved it here unchanged and removed both copies.
-/

@[expose] public section

open Set Function

namespace TopologyByExample

/-- If a space `Y` is covered by `m` pairwise disjoint nonempty open sets and also covered by `n`
preconnected sets, then `m ≤ n`. -/
theorem card_le_of_open_disjoint_and_preconnected_cover {Y : Type*} [TopologicalSpace Y]
    {m n : ℕ} (U : Fin m → Set Y) (hUo : ∀ i, IsOpen (U i))
    (hUne : ∀ i, (U i).Nonempty) (hUdisj : Pairwise (Disjoint on U)) (hUcov : (⋃ i, U i) = univ)
    (V : Fin n → Set Y) (hVc : ∀ j, IsPreconnected (V j)) (hVcov : (⋃ j, V j) = univ) :
    m ≤ n := by
  have hUcl : ∀ i, IsClopen (U i) := fun i ↦ by
    refine ⟨?_, hUo i⟩
    have hcomp : (U i)ᶜ = ⋃ (k : Fin m) (_ : k ≠ i), U k := by
      ext y
      simp only [mem_compl_iff, mem_iUnion, exists_prop]
      constructor
      · intro hy
        obtain ⟨k, hk⟩ := mem_iUnion.1 (hUcov ▸ mem_univ y)
        exact ⟨k, fun h ↦ hy (h ▸ hk), hk⟩
      · rintro ⟨k, hki, hk⟩ hy
        exact Set.disjoint_left.1 (hUdisj hki) hk hy
    rw [← isOpen_compl_iff, hcomp]
    exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hUo k
  have hpick : ∀ i : Fin m, ∃ j : Fin n, (U i ∩ V j).Nonempty := fun i ↦ by
    obtain ⟨y, hy⟩ := hUne i
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hVcov ▸ mem_univ y)
    exact ⟨j, y, hy, hj⟩
  choose f hf using hpick
  have hfinj : Injective f := fun i₁ i₂ hfeq ↦ by
    obtain ⟨y₁, hy₁U, hy₁V⟩ := hf i₁
    obtain ⟨y₂, hy₂U, hy₂V⟩ := hf i₂
    rw [← hfeq] at hy₂V
    by_contra hne12
    have hy₂c : y₂ ∈ (U i₁)ᶜ := fun hy₂U1 ↦ Set.disjoint_left.1 (hUdisj hne12) hy₂U1 hy₂U
    obtain ⟨z, -, hz1, hz2⟩ := hVc (f i₁) (U i₁) (U i₁)ᶜ
      (hUcl i₁).isOpen (hUcl i₁).isClosed.isOpen_compl
      (by rw [union_compl_self]; exact subset_univ _)
      ⟨y₁, hy₁V, hy₁U⟩ ⟨y₂, hy₂V, hy₂c⟩
    exact hz2 hz1
  simpa only [ge_iff_le, Fintype.card_fin] using Fintype.card_le_of_injective f hfinj

end TopologyByExample
