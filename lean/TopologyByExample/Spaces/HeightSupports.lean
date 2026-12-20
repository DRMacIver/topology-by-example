/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Refinements

/-!
# Countable supports with heights

A real centre sees all sufficiently high points whose countable support contains that
centre. Raising the height threshold gives open refinements of order one eventually at
each point. In a single refinement separating centres, an infinite set of centres with
the same threshold forces infinite order at some point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.HeightSupports

/-- Real centres with isolated points indexed by a countable support and a height. -/
inductive Space
  /-- A centre. -/
  | centre (i : ℝ)
  /-- An isolated point. -/
  | dot (M : {S : Set ℝ // S.Countable}) (n : ℕ)

open Space

/-- A centre and an isolated point give two different points. -/
instance : Nontrivial Space := ⟨centre 0, dot ⟨∅, countable_empty⟩ 0, by nofun⟩

/-- The basic neighbourhood of a point for a given height threshold. -/
def basic : Space → ℕ → Set Space
  | centre i, k => {x | match x with
    | centre j => j = i
    | dot M n => i ∈ M.val ∧ k ≤ n}
  | dot M n, _ => {dot M n}

private theorem self (x : Space) (k : ℕ) : x ∈ basic x k := by
  cases x <;> rfl

private theorem nested {k l : ℕ} (x : Space) (h : k ≤ l) : basic x l ⊆ basic x k := by
  cases x with
  | dot => exact Subset.rfl
  | centre i =>
    rintro (j | ⟨M, n⟩) hx
    · exact hx
    · exact ⟨hx.1, h.trans hx.2⟩

/-- Each open set contains a tail of incident isolated points at every centre in it. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ k, basic x k ⊆ U
  isOpen_univ := fun x _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨k, hk⟩ := hU x hx.1
    obtain ⟨l, hl⟩ := hV x hx.2
    exact ⟨max k l, subset_inter ((nested x (le_max_left k l)).trans hk)
      ((nested x (le_max_right k l)).trans hl)⟩
  isOpen_sUnion S hS := by
    rintro x ⟨U, hU, hx⟩
    obtain ⟨k, hk⟩ := hS U hU x hx
    exact ⟨k, hk.trans (subset_sUnion_of_mem hU)⟩

/-- The basic neighbourhoods are open. -/
theorem open_basic (x : Space) (k : ℕ) : IsOpen (basic x k) := by
  rintro (i | ⟨M, n⟩) h
  · cases x with
    | centre j =>
      change i = j at h
      exact ⟨k, h ▸ Subset.rfl⟩
    | dot => cases h
  · exact ⟨0, singleton_subset_iff.mpr h⟩

private def level : Space → ℕ
  | centre _ => 0
  | dot _ n => n + 1

private theorem unique {x y : Space} {k : ℕ} (hx : x ∈ basic y k) (hk : level x ≤ k) :
    x = y := by
  cases y with
  | dot => exact hx
  | centre i =>
    cases x with
    | centre j => exact congrArg centre hx
    | dot M n => exact ((Nat.not_succ_le_self n) (hk.trans hx.2)).elim

private def neighbours : Space → Set Space
  | centre i => {centre i}
  | dot M n => insert (dot M n) (centre '' M.val)

private theorem countable_neighbours (x : Space) : (neighbours x).Countable := by
  cases x with
  | centre i => exact countable_singleton _
  | dot M n => exact (M.property.image centre).insert _

private theorem neighbour {x y : Space} {k : ℕ} (hx : x ∈ basic y k) :
    y ∈ neighbours x := by
  cases x with
  | centre i => exact (unique hx (Nat.zero_le k)).symm
  | dot M n =>
    cases y with
    | centre i => exact Or.inr (mem_image_of_mem _ hx.1)
    | dot N m => exact Or.inl (show dot M n = dot N m from hx).symm

private theorem refinements {U : Set (Set Space)} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) :
    ∃ V : ℕ → Space → Set Space, (∀ m, OpenRefinement U (range (V m))) ∧
      ∀ m y, V m y ⊆ basic y m := by
  choose u hu hx using Refinements.member hc
  choose k hk using fun x ↦ ho _ (hu x) x (hx x)
  refine ⟨fun m y ↦ basic y (max (k y) m), fun m ↦ ⟨?_, ?_, ?_⟩,
    fun m y ↦ nested y (le_max_right _ _)⟩
  · exact forall_mem_range.mpr fun y ↦ open_basic _ _
  · apply eq_univ_of_forall
    exact fun x ↦ mem_sUnion_of_mem (self x _) (mem_range_self x)
  · rintro _ ⟨y, rfl⟩
    exact ⟨u y, hu y, (nested y (le_max_left _ _)).trans (hk y)⟩

/-- At a dot the centres of incident neighbourhoods belong to its countable support. -/
theorem metaLindelof : MetaLindelofSpace Space := by
  constructor
  intro U ho hc
  obtain ⟨V, hV, hs⟩ := refinements ho hc
  refine ⟨fun m ↦ range (V m), hV, fun x ↦ ((countable_neighbours x).image (V 0)).mono ?_⟩
  rintro _ ⟨⟨y, rfl⟩, hx⟩
  exact mem_image_of_mem _ (neighbour (hs 0 y hx))

/-- Above its height a point lies only in the member chosen for itself. -/
theorem subpara : SubparacompactSpace Space := by
  constructor
  intro U ho hc
  obtain ⟨V, hV, hs⟩ := refinements ho hc
  refine ⟨fun m ↦ range (V m), hV, fun x ↦ ⟨level x, ?_⟩⟩
  rintro _ ⟨⟨y, rfl⟩, hy⟩ _ ⟨⟨z, rfl⟩, hz⟩
  exact congrArg _ ((unique (hs _ y hy) le_rfl).symm.trans (unique (hs _ z hz) le_rfl))

private def layer (m : ℕ) := {s : Set Space | ∃ y, level y = m ∧ s = {y}}

private theorem meets_layer {x : Space} {m : ℕ} {b : layer m}
    (h : (b.val ∩ basic x m).Nonempty) : b.val = {x} := by
  obtain ⟨y, hy, he⟩ := b.property
  rw [he, singleton_inter_nonempty] at h
  exact he.trans (congrArg (fun z ↦ ({z} : Set Space)) (unique h hy.le))

/-- The layers of singletons, by level, form a σ-locally finite network. -/
theorem network : SigmaLocallyFiniteNetwork Space := by
  refine ⟨layer, ?_, fun m x ↦ ⟨basic x m, (open_basic x m).mem_nhds (self x m), ?_⟩⟩
  · intro x U _ hx
    exact ⟨{x}, mem_iUnion.mpr ⟨level x, x, rfl, rfl⟩, rfl, singleton_subset_iff.mpr hx⟩
  · apply Set.Subsingleton.finite
    intro b hb c hc
    exact Subtype.ext ((meets_layer hb).trans (meets_layer hc).symm)

private theorem constant_threshold (k : ℝ → ℕ) : ∃ n, {i | k i = n}.Infinite := by
  by_contra! h
  apply not_countable_univ (α := ℝ)
  exact (countable_iUnion fun n ↦ (h n).countable).mono fun i _ ↦ mem_iUnion.mpr ⟨k i, rfl⟩

/-- A separating cover forces infinite order at a dot supported on centres having
the same height threshold. -/
theorem not_metacompact : ¬MetacompactSpace Space := by
  intro _
  let U := range (fun x ↦ basic x 0)
  have ho : ∀ u ∈ U, IsOpen u := forall_mem_range.mpr fun x ↦ open_basic x 0
  have hc : ⋃₀ U = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion_of_mem (self x 0) (mem_range_self x)
  obtain ⟨V, hV, hf⟩ := finite_refinement ho hc
  choose W hw hcW using fun i ↦ Refinements.member hV.cover (centre i)
  have hinj : Function.Injective W := by
    intro i j he
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hV.refines _ (hw i)
    have hi := unique (hx (hcW i)) le_rfl
    have hj := unique (hx (he.symm ▸ hcW j : centre j ∈ W i)) le_rfl
    exact centre.inj (hi.trans hj.symm)
  choose k hk using fun i ↦ hV.isOpen _ (hw i) _ (hcW i)
  obtain ⟨n, hn⟩ := constant_threshold k
  obtain ⟨M, hM, hcnt, hinf⟩ := hn.exists_subset_countable_infinite
  apply hinf
  apply ((hf (dot ⟨M, hcnt⟩ n)).preimage hinj.injOn).subset
  exact fun i hi ↦ ⟨hw i, hk i ⟨hi, (show k i = n from hM hi).le⟩⟩

end TopologyByExample.HeightSupports
