/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Sobrification
public import TopologyByExample.Spaces.InitialSegmentRowsCompact
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.CoverGames

/-!
# Sobrification of the initial-segment rows

The countable topology passes to the sobrification and all irreducible
closed sets now have generic points. Open covers truncating one row
still witness failure of the k-Menger property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

namespace Sobrification

variable {X : Type*} [TopologicalSpace X]

/-- Different closed sets are distinguished by the open complement of one of them. -/
theorem t0 : T0Space (Sobrification X) := by
  have incl (K L : Sobrification X) (h : Inseparable K L) :
      (K.block : Set X) ⊆ (L.block : Set X) := by
    intro x hx
    by_contra hn
    have hL := (h.mem_open_iff (isOpen_meeting L.block.isClosed.isOpen_compl)).mp
      ⟨x, hx, hn⟩
    obtain ⟨y, hy, hny⟩ := hL
    exact hny hy
  refine (t0Space_iff_inseparable _).mpr fun K L h ↦ ?_
  exact congrArg Sobrification.mk
    (IrreducibleCloseds.ext ((incl K L h).antisymm (incl L K h.symm)))

/-- Sobrification preserves countability of the topology. -/
theorem countableOpens [CountablyManyOpenSets X] : CountablyManyOpenSets (Sobrification X) := by
  let f (U : Opens X) : Opens (Sobrification X) := ⟨_, isOpen_meeting U.isOpen⟩
  refine Surjective.countable (f := f) ?_
  rintro ⟨_, V, hv, rfl⟩
  exact ⟨⟨V, hv⟩, rfl⟩

/-- A point in the sobrification is determined by an open set. -/
theorem countable [CountablyManyOpenSets X] : Countable (Sobrification X) := by
  let f (K : Sobrification X) : Opens X := ⟨_, K.block.isClosed.isOpen_compl⟩
  refine Injective.countable (f := f) fun _ _ he ↦ ?_
  exact congrArg Sobrification.mk
    (IrreducibleCloseds.ext (compl_injective (congrArg SetLike.coe he)))

end Sobrification

namespace SoberRows

open Sobrification CoverGames

/-- The sobrification of the countable space of initial-segment rows. -/
abbrev Space := Sobrification InitialSegmentRows.Space

theorem nontrivial : Nontrivial Space := by
  have := InitialSegmentRows.t0
  exact isEmbedding_point.injective.nontrivial

theorem nonempty : Nonempty Space := nontrivial.to_nonempty

theorem t0 : T0Space Space := Sobrification.t0

theorem countableOpens : CountablyManyOpenSets Space := by
  have := InitialSegmentRows.countableOpens
  exact Sobrification.countableOpens

theorem countable : Countable Space := by
  have := InitialSegmentRows.countableOpens
  exact Sobrification.countable

/-- No infinite discrete subspace can carry a countable topology. -/
theorem completelyBaire : CompletelyBaire Space := by
  have := countableOpens
  have : NoInfiniteDiscreteSubspace Space := NoInfiniteDiscreteSubspace.of_countablyManyOpenSets
  exact NoInfiniteDiscreteSubspace.completelyBaire

private def cut (i m : ℕ) : Set Space := meeting (InitialSegmentRows.cut i m)

private theorem open_cut (i m : ℕ) : IsOpen (cut i m) :=
  isOpen_meeting (InitialSegmentRows.open_cut _ _)

private theorem below {i m : ℕ} {x : InitialSegmentRows.Space} :
    point x ∈ cut i m ↔ x ∈ InitialSegmentRows.cut i m :=
  Set.ext_iff.mp (preimage_meeting (InitialSegmentRows.open_cut i m)) x

private theorem bounded {K : Set Space} (hk : IsCompact K) (i : ℕ) : ∃ m, K ⊆ cut i m := by
  have hm : Monotone (cut i) := by
    rintro m n h V ⟨x, hx, hm⟩
    exact ⟨x, hx, fun hr ↦ (hm hr).trans_le h⟩
  have hc : K ⊆ ⋃ m, cut i m := by
    intro V _
    obtain ⟨x, hx⟩ := V.block.isIrreducible.nonempty
    exact mem_iUnion.mpr ⟨x.col + 1, x, hx, fun _ ↦ Nat.lt_succ_self _⟩
  exact hk.elim_directed_cover _ (open_cut i) hc hm.directed_le

/-- Compact sets miss some original point in each row. -/
theorem nowhereLocallyCompact : NowhereLocallyCompactSpace Space := by
  refine ⟨fun K hk ↦ Set.not_nonempty_iff_eq_empty.mp fun h ↦ ?_⟩
  obtain ⟨U, hu, he⟩ := isOpen_interior (s := K)
  rw [← he] at h
  obtain ⟨_, x, -, hx⟩ := h
  obtain ⟨i, hi⟩ := hu.2 ⟨x, hx⟩
  obtain ⟨m, hm⟩ := bounded hk i
  let y : InitialSegmentRows.Space := ⟨i, m⟩
  have hy : point y ∈ interior K := by
    rw [← he]
    exact (Set.ext_iff.mp (preimage_meeting hu) y).mpr (hi i le_rfl m)
  exact lt_irrefl m (below.mp (hm (interior_subset hy)) rfl)

private theorem legal (i : ℕ) : Legal .compact (range (cut i)) := by
  refine ⟨range_nonempty _, forall_mem_range.mpr (open_cut i), fun _ ↦ ?_, ?_⟩
  · rintro ⟨m, hm⟩
    have hx : point (⟨i, m⟩ : InitialSegmentRows.Space) ∈ cut i m := hm.ge (mem_univ _)
    exact lt_irrefl m (below.mp hx rfl)
  · intro K hk
    obtain ⟨m, hm⟩ := bounded hk i
    exact ⟨_, mem_range_self m, hm⟩

/-- A compact diagonal evades every finite selection of the lifted cuts. -/
theorem not_kMenger : ¬ Wins .compact .fin .sequence Space := by
  intro h
  let U : ℕ → Set (Set Space) := fun i ↦ range (cut i)
  obtain ⟨F, -, hF⟩ := h.out
  obtain ⟨hs, hc⟩ := hF U legal
  have hm (i : ℕ) :
      ∃ j : ℕ, point (⟨i, j⟩ : InitialSegmentRows.Space) ∉ ⋃₀ F U i := by
    have hsel : ∀ V ∈ F U i, ∃ m, cut i m = V := fun _ hv ↦ (hs i).1 hv
    choose! m he using hsel
    obtain ⟨j, hj⟩ := ((hs i).2.image m).bddAbove
    refine ⟨j, fun hh ↦ ?_⟩
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp hh
    rw [← he V hv] at hx
    exact Nat.not_lt_of_ge (hj (mem_image_of_mem m hv)) (below.mp hx rfl)
  choose f hf using hm
  have hk := (InitialSegmentRows.tendsto_diagonal f ⟨0, 0⟩).isCompact_insert_range
  obtain ⟨V, hv, he⟩ := hc _ (hk.image isInducing_point.continuous)
  obtain ⟨i, hi⟩ := mem_iUnion.mp hv
  exact hf i (mem_sUnion.mpr ⟨V, hi, he
    (mem_image_of_mem point (mem_insert_of_mem _ (mem_range_self i)))⟩)

end SoberRows

end TopologyByExample
