/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocallyFreeFundamentalGroups
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.ChartSquareLifts
import all TopologyByExample.Theorems.LocallyFreeFundamentalGroups
import all TopologyByExample.Theorems.EscapeCover
import Mathlib.Tactic.TypeStar

/-!
# Countable subgroups of fundamental groups in dimension one

A point-countable refinement of an open cover has only countably many
members meeting a separable image. Countable paracompactness therefore
allows an order-two refinement over the loops and product homotopies for
a countable subgroup. Developing paths in these charts lifts that subgroup
into a free group.

The path argument adapts the global freeness proof written by Gemini
(Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [CountablyParacompactSpace X]
  [DimAtMostOneSpace X]

private theorem shrink_countable_cover (W : ℕ → Set X) (ho : ∀ k, IsOpen (W k))
    (hc : (⋃ k, W k) = univ) :
    ∃ U : ℕ → Set X, (∀ k, IsOpen (U k)) ∧ (∀ k, U k ⊆ W k) ∧
      (⋃ k, U k) = univ ∧ ∀ x, {k | x ∈ U k}.Finite ∧ {k | x ∈ U k}.ncard ≤ 2 := by
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyParacompactSpace.locallyFinite_refinement (range W)
    (countable_range W) (forall_mem_range.mpr ho) (by rw [sUnion_range, hc])
  have sub (v : V) : ∃ k, v.val ⊆ W k := by
    obtain ⟨_, ⟨k, rfl⟩, h⟩ := hVU v v.property
    exact ⟨k, h⟩
  choose i hi using sub
  let B (k : ℕ) := ⋃ v : V, ⋃ _ : i v = k, v.val
  have hb (k : ℕ) : B k ⊆ W k :=
    iUnion₂_subset fun v he ↦ he ▸ hi v
  have hcov : (⋃ k, B k) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hV.symm ▸ mem_univ x : x ∈ ⋃₀ V)
    exact mem_iUnion.mpr ⟨i ⟨v, hv⟩, mem_iUnion₂.mpr ⟨⟨v, hv⟩, rfl, hx⟩⟩
  have hlf : LocallyFinite B := by
    intro x
    obtain ⟨t, ht, hf⟩ := hVf x
    refine ⟨t, ht, (hf.image i).subset ?_⟩
    rintro k ⟨y, hy, hyt⟩
    obtain ⟨v, he, hyv⟩ := mem_iUnion₂.mp hy
    exact ⟨v, ⟨y, hyv, hyt⟩, he⟩
  obtain ⟨U, hU, hs, hc', hm⟩ := exists_shrinking_of_locallyFinite_nat
    DimAtMostOneSpace.out B (fun _ ↦ isOpen_iUnion fun v ↦
      isOpen_iUnion fun _ ↦ hVo _ v.property) hcov hlf
  exact ⟨U, hU, fun k ↦ (hs k).trans (hb k), hc', hm⟩

variable [MetaLindelofSpace X]

/-- An order-two open refinement over the image of a second countable space. -/
theorem orderTwo_of_secondCountable_image {M : Type*} [TopologicalSpace M]
    [SecondCountableTopology M] [Nonempty M] {f : M → X} (hf : Continuous f)
    (W : X → Set X) (ho : ∀ x, IsOpen (W x)) (hw : ∀ x, x ∈ W x) :
    ∃ (U : ℕ → Set X) (r : ℕ → X), (∀ n, IsOpen (U n)) ∧
      (∀ n, U n ⊆ W (r n)) ∧ (∀ m, ∃ i, f m ∈ U i) ∧
      ∀ z i j k, z ∈ U i → z ∈ U j → z ∈ U k → i = j ∨ i = k ∨ j = k := by
  obtain ⟨S, hs, hc⟩ := Escape.cover_indices hf W ho hw
  obtain ⟨m⟩ := ‹Nonempty M›
  obtain ⟨a, ha, -⟩ := hc _ (subset_closure (mem_range_self m))
  obtain ⟨r, rfl⟩ := hs.exists_eq_range ⟨a, ha⟩
  let B : ℕ → Set X
    | 0 => (closure (range f))ᶜ
    | n + 1 => W (r n)
  have hbo : ∀ n, IsOpen (B n)
    | 0 => isClosed_closure.isOpen_compl
    | n + 1 => ho (r n)
  have hbc : (⋃ n, B n) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ closure (range f)
    · obtain ⟨_, ⟨n, rfl⟩, h⟩ := hc x hx
      exact mem_iUnion.mpr ⟨n + 1, h⟩
    exact mem_iUnion.mpr ⟨0, hx⟩
  obtain ⟨U, hu, hub, hcov, hord⟩ := shrink_countable_cover B hbo hbc
  refine ⟨fun n ↦ U (n + 1), r, fun _ ↦ hu _, fun _ ↦ hub _, fun y ↦ ?_, ?_⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ (f y) : f y ∈ ⋃ n, U n)
    cases n with
    | zero => exact (hub 0 hn (subset_closure (mem_range_self y))).elim
    | succ n => exact ⟨n, hn⟩
  intro z i j k hi hj hk
  simpa only [Nat.succ.injEq] using orderTwo_of_ncard_le_two
    (fun y ↦ (hord y).1) (fun y ↦ (hord y).2) z (i + 1) (j + 1) (k + 1) hi hj hk

/-- Every countable subgroup of a fundamental group is free under countable
paracompactness, the meta-Lindelöf property, dimension at most one and
local control of parallel paths. -/
theorem isFreeGroup_countable_subgroup_fundamental
    (hs : CWComplexes.SemilocallySimple X) (x : X)
    (H : Subgroup (FundamentalGroup X x)) [Countable H] : IsFreeGroup H := by
  classical
  choose p hp using fun a : H ↦ Path.Homotopic.Quotient.mk_surjective a.val.toPath
  have rel (a b : H) : (p (a * b)).Homotopic ((p b).trans (p a)) := by
    apply Path.Homotopic.Quotient.eq.mp
    rw [hp, Path.Homotopic.Quotient.mk_trans, hp, hp]
    rfl
  let F (a b : H) : Path.Homotopy (p (a * b)) ((p b).trans (p a)) := (rel a b).some
  let : TopologicalSpace (H × H) := ⊥
  let : DiscreteTopology (H × H) := ⟨rfl⟩
  let f (z : (H × H) × I × I) := F z.1.1 z.1.2 z.2
  have hf : Continuous f :=
    continuous_prod_of_discrete_left.mpr fun z ↦ (F z.1 z.2).continuous
  obtain ⟨W, g, v, ho, hw, hg, ht, hl, -, hh⟩ := FreeCharts.routes x hs
  obtain ⟨U, r, hu, hr, hc, hord⟩ := orderTwo_of_secondCountable_image hf W ho hw
  exact FreeCharts.free_of_squares p F v
    (fun a ↦ (hl (p a)).trans (congrArg FundamentalGroup.fromPath (hp a))) ht hh
    U (g ∘ r) hu (fun i {_ _} q h ↦ hg _ q fun s ↦ hr i (h s))
    (fun a b z ↦ hc ((a, b), z)) hord

end TopologyByExample
