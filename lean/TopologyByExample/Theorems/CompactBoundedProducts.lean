/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBounded
import all TopologyByExample.Theorems.PseudocompactSelectionsProducts
import all TopologyByExample.Theorems.PracompactnessProducts
import Mathlib.Tactic.TypeStar

/-!
# Compact-boundedness in products

A sequence of basic boxes involves only countably many coordinates.
In the weak case we arrange for one common subsequence before taking
the product of the compact witnesses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

variable {ι : Type*} {A : ι → Type*} [∀ i, TopologicalSpace (A i)]

/-- Compact-boundedness passes to arbitrary products. -/
theorem CompactBoundedSpace.pi (h : ∀ i, CompactBoundedSpace (A i)) :
    CompactBoundedSpace (∀ i, A i) := by
  intro W ho hn
  obtain ⟨U, hu, hm, hs, -⟩ := boxes ho hn
  choose K hk hi using fun i ↦ h i (fun n ↦ U n i) (fun n ↦ hu n i) (fun n ↦ hm n i)
  refine ⟨_, isCompact_univ_pi hk, fun n ↦ ?_⟩
  choose x hx hx' using fun i ↦ hi i n
  exact ⟨x, hs n x hx, fun i _ ↦ hx' i⟩

/-- Weak compact-boundedness passes to arbitrary products. -/
theorem WeaklyCompactBoundedSpace.pi (h : ∀ i, WeaklyCompactBoundedSpace (A i)) :
    WeaklyCompactBoundedSpace (∀ i, A i) := by
  intro W ho hn
  obtain ⟨U, hu, hm, hs, hj⟩ := boxes ho hn
  let p (i : ι) (φ : ℕ → ℕ) :=
    ∃ K : Set (A i), IsCompact K ∧ ∀ n, (U (φ n) i ∩ K).Nonempty
  have thin (i : ι) (φ : ℕ → ℕ) (_ : StrictMono φ) :
      ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ p i (φ ∘ ψ) := by
    obtain ⟨K, hk, hi⟩ := h i (fun n ↦ U (φ n) i)
      (fun n ↦ hu (φ n) i) (fun n ↦ hm (φ n) i)
    obtain ⟨ψ, hψ, hh⟩ := extraction_of_frequently_atTop hi
    exact ⟨ψ, hψ, K, hk, hh⟩
  have stable (i : ι) (φ ψ : ℕ → ℕ) (_ : StrictMono φ) (_ : StrictMono ψ)
      (he : ∀ᶠ n in atTop, ψ n ∈ range φ) (hp : p i φ) : p i ψ := by
    obtain ⟨K, hk, hi⟩ := hp
    obtain ⟨m, hge⟩ := eventually_atTop.mp he
    choose u hu using fun n ↦ hm (ψ n) i
    refine ⟨_, hk.union ((finite_Iio m).image u).isCompact, fun n ↦ ?_⟩
    rcases lt_or_ge n m with hlt | hle
    · exact ⟨u n, hu n, .inr ⟨n, hlt, rfl⟩⟩
    obtain ⟨k, hk⟩ := hge n hle
    rw [← hk]
    exact (hi k).mono (inter_subset_inter Subset.rfl subset_union_left)
  obtain ⟨φ, hφ, hh⟩ := diagonal hj p thin stable
  have hall (i : ι) : p i φ := by
    by_cases hi : ∃ n, U n i ≠ univ
    · exact hh i hi
    obtain ⟨x, -⟩ := hm 0 i
    refine ⟨{x}, isCompact_singleton, fun n ↦ ?_⟩
    rw [not_not.mp ((not_exists.mp hi) (φ n))]
    exact ⟨x, mem_univ _, rfl⟩
  unfold p at hall
  choose K hk hi using hall
  refine ⟨_, isCompact_univ_pi hk, hφ.tendsto_atTop.frequently
    (Eventually.of_forall fun n ↦ ?_).frequently⟩
  choose x hx hx' using fun i ↦ hi i n
  exact ⟨x, hs _ x hx, fun i _ ↦ hx' i⟩

namespace CompactBoundedSpace

/-- A pair of compact-bounded spaces has compact-bounded product. -/
theorem prod (hx : CompactBoundedSpace X) (hy : CompactBoundedSpace Y) :
    CompactBoundedSpace (X × Y) := by
  intro W ho hn
  obtain ⟨U, V, hu, hU, hv, hV, hs⟩ := rectangles ho hn
  obtain ⟨K, hk, hm⟩ := hx U hu hU
  obtain ⟨L, hl, hi⟩ := hy V hv hV
  refine ⟨_, hk.prod hl, fun n ↦ ?_⟩
  obtain ⟨x, hx, hx'⟩ := hm n
  obtain ⟨y, hy, hy'⟩ := hi n
  exact ⟨(x, y), hs _ ⟨hx, hy⟩, hx', hy'⟩

/-- A nonempty product is compact-bounded if and only if its factors are. -/
theorem prod_iff [Nonempty X] [Nonempty Y] : CompactBoundedSpace (X × Y) ↔
    CompactBoundedSpace X ∧ CompactBoundedSpace Y :=
  ⟨fun h ↦ ⟨h.dense_image continuous_fst Prod.fst_surjective.denseRange,
    h.dense_image continuous_snd Prod.snd_surjective.denseRange⟩, fun ⟨hx, hy⟩ ↦ hx.prod hy⟩

/-- Compact-boundedness of a countable power. -/
theorem power_iff : CompactBoundedSpace (ℕ → X) ↔ CompactBoundedSpace X :=
  ⟨fun h ↦ h.dense_image (continuous_apply 0)
    (Function.Surjective.denseRange fun x ↦ ⟨fun _ ↦ x, rfl⟩), fun h ↦ pi fun _ ↦ h⟩

end CompactBoundedSpace

namespace WeaklyCompactBoundedSpace

/-- Weak compact-boundedness of a binary product. -/
theorem prod (hx : WeaklyCompactBoundedSpace X) (hy : WeaklyCompactBoundedSpace Y) :
    WeaklyCompactBoundedSpace (X × Y) := by
  intro W ho hn
  obtain ⟨U, V, hu, hU, hv, hV, hs⟩ := rectangles ho hn
  obtain ⟨K, hk, hm⟩ := hx U hu hU
  obtain ⟨φ, hφ, hp⟩ := extraction_of_frequently_atTop hm
  obtain ⟨L, hl, hi⟩ := hy (V ∘ φ) (fun n ↦ hv _) (fun n ↦ hV _)
  refine ⟨_, hk.prod hl, hφ.tendsto_atTop.frequently (hi.mono ?_)⟩
  rintro n ⟨y, hy, hy'⟩
  obtain ⟨x, hx, hx'⟩ := hp n
  exact ⟨(x, y), hs _ ⟨hx, hy⟩, hx', hy'⟩

/-- For a nonempty product the projections give the converse. -/
theorem prod_iff [Nonempty X] [Nonempty Y] : WeaklyCompactBoundedSpace (X × Y) ↔
    WeaklyCompactBoundedSpace X ∧ WeaklyCompactBoundedSpace Y :=
  ⟨fun h ↦ ⟨h.dense_image continuous_fst Prod.fst_surjective.denseRange,
    h.dense_image continuous_snd Prod.snd_surjective.denseRange⟩, fun ⟨hx, hy⟩ ↦ hx.prod hy⟩

/-- Weak compact-boundedness of a countable power. -/
theorem power_iff : WeaklyCompactBoundedSpace (ℕ → X) ↔ WeaklyCompactBoundedSpace X :=
  ⟨fun h ↦ h.dense_image (continuous_apply 0)
    (Function.Surjective.denseRange fun x ↦ ⟨fun _ ↦ x, rfl⟩), fun h ↦ pi fun _ ↦ h⟩

end WeaklyCompactBoundedSpace

end TopologyByExample
