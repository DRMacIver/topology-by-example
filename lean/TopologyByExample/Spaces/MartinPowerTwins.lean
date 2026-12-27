/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerStudy
public import TopologyByExample.Theorems.SmallDiagonalTests

/-!
# Twin pairs obstruct a small diagonal

A compact set of separated pairs is detected by finitely many
binary tests. Each such test separates at most one twin pair,
whereas there are uncountably many split bases.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

open SplitPower OpenProblems.Solutions.TbeOp0149

variable {X J : Type} [TopologicalSpace X]

theorem finite_tests (T : Tests X J) {K : Set (X × X)} (hk : IsCompact K)
    (h : K ⊆ (Set.diagonal X)ᶜ) :
    ∃ F : Finset J, ∀ p ∈ K, ∃ j ∈ F, T.read p.1 j ≠ T.read p.2 j := by
  let W (j : J) := {p : X × X | T.read p.1 j ≠ T.read p.2 j}
  have ho (j) : IsOpen (W j) :=
    (isClosed_eq ((T.at_bit j).comp continuous_fst)
      ((T.at_bit j).comp continuous_snd)).isOpen_compl
  have hs : K ⊆ ⋃ j, W j := fun p hp ↦
    mem_iUnion.mpr (Function.ne_iff.mp (T.injective.ne (show p.1 ≠ p.2 from h hp)))
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover W ho hs
  refine ⟨F, fun p hp ↦ ?_⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hf hp)
  exact ⟨j, hj, hj'⟩

variable (A : SplitSet)

/-- The ordered pair of points over one split base. -/
noncomputable def twins (y : A.Y) : A.Point × A.Point := (twin y false, twin y true)

theorem twins_ne (y : A.Y) : (twins A y).1 ≠ (twins A y).2 := by
  intro h
  have he := congrArg (fun p ↦ coord p y) h
  exact Bool.false_ne_true ((twin_self y false).symm.trans (he.trans (twin_self y true)))

theorem unique_cut (y : A.Y) (j : Coord A.Y)
    (h : (twins A y).1.val j ≠ (twins A y).2.val j) : j = .inr y := by
  rcases j with i | v
  · exact (h rfl).elim
  by_cases he : v = y
  · exact congrArg Sum.inr he
  exact (h ((twin_other he false).trans (twin_other he true).symm)).elim

theorem no_small_factor : ¬SmallDiagonal A.Point := by
  intro h
  have hinj : Injective (twins A) := by
    intro y z he
    exact Subtype.ext (congrArg (fun p : A.Point × A.Point ↦ base p.1) he)
  have hn : ¬(range (twins A)).Countable := by
    intro hc
    have : Countable (range (twins A)) := hc
    have h' : Injective (Set.rangeFactorization (twins A)) :=
      fun _ _ he ↦ hinj (congrArg Subtype.val he)
    exact A.uncountable h'.countable
  obtain ⟨S, hs, hu, hd⟩ := h _ hn (by rintro _ ⟨y, rfl⟩; exact twins_ne A y)
  obtain ⟨F, hf⟩ := finite_tests (bits A.Y) isClosed_closure.isCompact hd
  let Y := (Sum.inr : A.Y → Coord A.Y) ⁻¹' (F : Set (Coord A.Y))
  have hy : Y.Finite := F.finite_toSet.preimage Sum.inr_injective.injOn
  refine hu ((hy.image (twins A)).countable.mono ?_)
  intro p hp
  obtain ⟨y, rfl⟩ := hs hp
  obtain ⟨j, hj, he⟩ := hf _ (subset_closure hp)
  rw [unique_cut A y j he] at hj
  exact ⟨y, hj, rfl⟩

theorem no_small (I : Type) [Nonempty I] : ¬SmallDiagonal (I → A.Point) :=
  fun h ↦ no_small_factor A (SmallDiagonal.of_injective
    (A.diagonal I).continuous (A.diagonal I).injective h)

end TopologyByExample.MartinPower
