/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGameBounds
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CompactTraceSelection
import Mathlib.Tactic.TypeStar

/-!
# Single selections for compact traces in k-Menger spaces

Each open set selected in the k-Menger problem gives one index
that it misses. The resulting finite blocks have no common compact
bound, so k-Lindelöfness lets us thin to a single choice per turn.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- In a k-Lindelöf space, a selection of finite blocks with unbounded
union gives a selection of single indices with unbounded image. -/
theorem compactTraces.select_of_blocks (h : CountableSubcover .compact X) {f : ℕ → X}
    {F : ℕ → Set ℕ} (hf : ∀ n, (F n).Finite) (hu : (⋃ n, F n) ∉ compactTraces f)
    (P : ℕ → Set ℕ) (hs : ∀ n, F n ⊆ P n) (hp : ∀ n, (P n).Nonempty) :
    ∃ g : ℕ → ℕ, (∀ n, g n ∈ P n) ∧ range g ∉ compactTraces f := by
  classical
  let D (n) := f '' F n
  let A := {U : Set X | IsOpen U ∧ ¬ ∀ᶠ n in atTop, D n ⊆ U}
  have ha : Covers .compact A := by
    intro C hc
    have he : ¬∀ U : Set X, IsOpen U → C ⊆ U → ∀ᶠ n in atTop, D n ⊆ U := by
      intro hU
      refine hu ⟨C ∪ ⋃ n, D n, ?_, by rw [image_iUnion]; exact subset_union_right⟩
      refine isCompact_of_finite_subcover fun W hw hcov ↦ ?_
      obtain ⟨s, hs⟩ := (show IsCompact C from hc).elim_finite_subcover W hw
        (subset_union_left.trans hcov)
      obtain ⟨b, hb⟩ := eventually_atTop.mp (hU _ (isOpen_biUnion fun i _ ↦ hw i) hs)
      have hf' : (⋃ n ∈ Iio b, D n).Finite :=
        (finite_Iio b).biUnion fun n _ ↦ (hf n).image f
      obtain ⟨t, ht⟩ := hf'.isCompact.elim_finite_subcover W hw
        ((iUnion₂_subset fun n _ ↦ subset_iUnion D n).trans (subset_union_right.trans hcov))
      refine ⟨s ∪ t, ?_⟩
      rw [Finset.set_biUnion_union]
      refine union_subset (hs.trans subset_union_left) (iUnion_subset fun n ↦ ?_)
      rcases lt_or_ge n b with h | h
      · exact (subset_iUnion₂ (s := fun n _ ↦ D n) n h).trans (ht.trans subset_union_right)
      exact (hb n h).trans subset_union_left
    push Not at he
    obtain ⟨U, ho, hC, hu⟩ := he
    exact ⟨U, ⟨ho, fun h ↦ hu (h.mono fun _ hx ↦ not_not.mpr hx)⟩, hC⟩
  obtain ⟨W, hw, -⟩ := ha _ isCompact_empty
  have hl : Legal .compact A := ⟨⟨W, hw⟩, fun _ h ↦ h.1,
    fun _ h ↦ h.2 (Eventually.of_forall fun _ ↦ subset_univ _), ha⟩
  obtain ⟨V, hv, hc, hd⟩ := h.out _ hl
  obtain ⟨W, hw, -⟩ := hd _ isCompact_empty
  obtain ⟨U, rfl⟩ := hc.exists_eq_range ⟨W, hw⟩
  have miss (m b : ℕ) : ∃ n ≥ b, ¬ D n ⊆ U m := by
    by_contra! hn
    exact (hv (mem_range_self m)).2 (eventually_atTop.mpr ⟨b, hn⟩)
  choose next hle hmiss using miss
  let a : ℕ → ℕ := Nat.rec (next 0 0) fun m n ↦ next (m + 1) (n + 1)
  have hi : StrictMono a := strictMono_nat_of_lt_succ fun m ↦ hle (m + 1) (a m + 1)
  have pick (m : ℕ) : ∃ i ∈ P (a m), f i ∉ U m := by
    have hn : ¬ D (a m) ⊆ U m := by
      cases m with
      | zero => exact hmiss 0 0
      | succ m => exact hmiss (m + 1) (a m + 1)
    obtain ⟨_, ⟨i, hi, rfl⟩, hn'⟩ := not_subset.mp hn
    exact ⟨i, hs _ hi, hn'⟩
  choose i hi' hn using pick
  choose j hj using hp
  have valid (n : ℕ) : Function.extend a i j n ∈ P n := by
    rcases em (∃ m, a m = n) with ⟨m, rfl⟩ | he
    · rw [hi.injective.extend_apply]
      exact hi' m
    rw [Function.extend_apply' _ _ _ he]
    exact hj n
  refine ⟨Function.extend a i j, valid, ?_⟩
  rintro ⟨C, hk, hC⟩
  obtain ⟨_, ⟨m, rfl⟩, hm⟩ := hd _ hk
  exact hn m (hm (hC (mem_image_of_mem f ⟨a m, hi.injective.extend_apply _ _ _⟩)))

namespace compactTraces

variable {f : ℕ → X}

/-- In a k-Menger space each sequence of positive sets of indices has a
selector with positive range for the ideal of compact traces. -/
theorem select_of_kMenger (h : Wins .compact .fin .sequence X)
    (P : ℕ → Set ℕ) (hp : ∀ n, P n ∉ compactTraces f) :
    ∃ g : ℕ → ℕ, (∀ n, g n ∈ P n) ∧ range g ∉ compactTraces f := by
  classical
  let U (n : ℕ) := avoiding (f '' P n)
  obtain ⟨F, -, hw⟩ := h.out
  obtain ⟨hr, hc⟩ := hw U fun n ↦ legal_avoiding (hp n)
  have missed (n) (V : F U n) : ∃ i ∈ P n, f i ∉ V.val := by
    obtain ⟨_, ⟨i, hi, rfl⟩, hm⟩ := not_subset.mp ((hr n).1 V.property).2
    exact ⟨i, hi, hm⟩
  choose a ha hm using missed
  let B (n : ℕ) := range (a n)
  have hf (n) : (B n).Finite := by
    have := (show (F U n).Finite from (hr n).2).to_subtype
    exact finite_range _
  have hu : (⋃ n, B n) ∉ compactTraces f := by
    rintro ⟨K, hk, hs⟩
    obtain ⟨V, hv, hV⟩ := hc K hk
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    have hi : a n ⟨V, hn⟩ ∈ B n := mem_range_self _
    exact hm n ⟨V, hn⟩ (hV (hs (mem_image_of_mem f (mem_iUnion.mpr ⟨n, hi⟩))))
  refine select_of_blocks h.countable hf hu P (fun n ↦ range_subset_iff.mpr (ha n)) ?_
  intro n
  exact Set.Infinite.nonempty fun hfin ↦ hp n (finite _ hfin)

end compactTraces

/-- In a strategically k-Menger space every sequence with a tall ideal of
compact traces has a compact bound. -/
theorem compact_of_tall_traces_menger (hm : Wins .compact .fin .history X) (f : ℕ → X)
    (ht : ∀ s : Set ℕ, s.Infinite → ∃ t ⊆ s, t.Infinite ∧ t ∈ compactTraces f) :
    ∃ C : Set X, IsCompact C ∧ range f ⊆ C := by
  obtain ⟨K, hsub, hher, hcov, hcl⟩ := ideal_layers hm f
  have hi : Ideals.IdealData (compactTraces f) K :=
    ⟨compactTraces.finite, compactTraces.mono, compactTraces.union,
      compactTraces.select_of_kMenger hm.selection,
      hsub, hher, hcov, hcl⟩
  obtain ⟨C, hc, hs⟩ := hi.univ ht
  exact ⟨C, hc, by rwa [image_univ] at hs⟩

end TopologyByExample.CoverGames
