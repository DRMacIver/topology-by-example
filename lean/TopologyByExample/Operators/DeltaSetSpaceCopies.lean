/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpaceRank
public import TopologyByExample.Operators.PrivateCocountableExtension
import Mathlib.Tactic.TypeStar

/-!
# The Δ property in co-countable extensions

The private extension admits separate bounds over each point of the
original space. Free copies in the larger extension force one common
bound over the whole original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology

namespace TopologyByExample

open LadderTree (I)

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N]

private theorem closed_sublevel_max {f : N → ℕ} (hc : ∀ n, IsClosed {x | f x ≤ n}) (m n : ℕ) :
    IsClosed {x | max m (f x) ≤ n} := by
  by_cases h : m ≤ n
  · simpa only [max_le_iff, h, true_and] using hc n
  simp [max_le_iff, h]

namespace PrivateCocountableExtension

/-- The private co-countable extension of two Δ-spaces is a Δ-space. -/
theorem deltaSet (hx : DeltaSetSpace X) (hn : DeltaSetSpace N) :
    DeltaSetSpace (PrivateCocountableExtension X N) := by
  refine DeltaSetSpace.iff_majorants.mpr fun u ↦ ?_
  obtain ⟨g, hg, hc⟩ := DeltaSetSpace.iff_majorants.mp hx (u ∘ base)
  choose w hw ho using fun j ↦ DeltaSetSpace.iff_majorants.mp hn (u ∘ copy j)
  let v : PrivateCocountableExtension X N → ℕ
    | base x => g x
    | copy j y => max (g j.1) (w j y)
  refine ⟨v, ?_, fun n ↦ isOpen_compl_iff.mp (isOpen_iff.mpr ⟨(hc n).isOpen_compl,
    fun j ↦ (closed_sublevel_max (ho j) (g j.1) n).isOpen_compl, ?_⟩)⟩
  · rintro (x | ⟨j, y⟩)
    · exact hg x
    exact (hw j y).trans (le_max_right _ _)
  intro x hx
  refine ⟨_, (hc n).isOpen_compl, hx, countable_empty.mono ?_⟩
  rintro j ⟨hj, y, hy⟩
  exact (hy (fun h ↦ hj ((le_max_left (g j.1) (w j y)).trans h))).elim

/-- A nonempty original space ensures there is a copy of the second space. -/
theorem deltaSet_iff [Nonempty X] :
    DeltaSetSpace (PrivateCocountableExtension X N) ↔ DeltaSetSpace X ∧ DeltaSetSpace N := by
  let j := Classical.arbitrary (X × I)
  refine ⟨fun h ↦ ⟨DeltaSetSpace.of_injective continuous_base isClosedEmbedding_base.injective h,
    DeltaSetSpace.of_injective (continuous_copy j) (isOpenEmbedding_copy j).injective h⟩,
    fun h ↦ deltaSet h.1 h.2⟩

end PrivateCocountableExtension

namespace CocountableExtension

/-- The original space must be finite if the free copies are nonempty. -/
theorem finite_of_deltaSet [Nonempty N] (h : DeltaSetSpace (CocountableExtension X N)) :
    Finite X := by
  by_contra! hinf
  let e := (base : X → CocountableExtension X N) ∘ Infinite.natEmbedding X
  have hi : Injective e := isClosedEmbedding_base.injective.comp (Infinite.natEmbedding X).injective
  obtain ⟨g, hg, hc⟩ := DeltaSetSpace.iff_majorants.mp h (invFun e)
  have hm (n : ℕ) : {a : I | (none, a) ∈ missed {y | g y ≤ n}ᶜ}.Countable := by
    have hn : e (n + 1) ∈ {y | g y ≤ n}ᶜ := by
      have hk := hg (e (n + 1))
      rw [leftInverse_invFun hi] at hk
      exact fun hle ↦ Nat.not_succ_le_self n (hk.trans hle)
    obtain ⟨W, -, -, hw⟩ := (hc n).isOpen_compl.2.2 ((Infinite.natEmbedding X) (n + 1)) hn
    have hs : (missed {y | g y ≤ n}ᶜ ∩ over W).Countable := hw
    apply (countable_slice hs none).mono
    intro a ha
    change (none, a) ∈ missed {y | g y ≤ n}ᶜ ∩ over W
    exact ⟨ha, mem_over_none⟩
  apply not_countable_univ
  refine (countable_iUnion hm).mono fun a _ ↦ ?_
  let y := Classical.arbitrary N
  exact mem_iUnion.mpr ⟨g (copy (none, a) y), y, fun h ↦ h (le_refl (g (copy (none, a) y)))⟩

/-- A common finite bound on the original space lets the remaining
bounds be chosen separately on each copy. -/
theorem deltaSet [Finite X] (hn : DeltaSetSpace N) :
    DeltaSetSpace (CocountableExtension X N) := by
  refine DeltaSetSpace.iff_majorants.mpr fun u ↦ ?_
  obtain ⟨m, hm⟩ := (finite_range (u ∘ base)).bddAbove
  choose w hw ho using fun j ↦ DeltaSetSpace.iff_majorants.mp hn (u ∘ copy j)
  let v : CocountableExtension X N → ℕ
    | base _ => m
    | copy j y => max m (w j y)
  refine ⟨v, ?_, fun n ↦ isOpen_compl_iff.mp ?_⟩
  · rintro (x | ⟨j, y⟩)
    · exact hm (mem_range_self x)
    exact (hw j y).trans (le_max_right _ _)
  by_cases hmn : m ≤ n
  · exact isOpen_of_subset_copies (fun _ h ↦ h hmn)
      fun j ↦ (closed_sublevel_max (ho j) m n).isOpen_compl
  have hv (z) : m ≤ v z := by cases z with
    | base _ => exact le_rfl
    | copy _ _ => exact le_max_left _ _
  rw [show {z | v z ≤ n}ᶜ = univ from eq_univ_of_forall fun z hz ↦ hmn ((hv z).trans hz)]
  exact isOpen_univ

/-- The Δ property of a co-countable extension with nonempty copies. -/
theorem deltaSet_iff [Nonempty N] :
    DeltaSetSpace (CocountableExtension X N) ↔ Finite X ∧ DeltaSetSpace N := by
  let j := Classical.arbitrary (Index X)
  refine ⟨fun h ↦ ⟨finite_of_deltaSet h,
    DeltaSetSpace.of_injective (continuous_copy j) (isClosedEmbedding_copy j).injective h⟩, ?_⟩
  rintro ⟨_, h⟩
  exact deltaSet h

end CocountableExtension

end TopologyByExample
