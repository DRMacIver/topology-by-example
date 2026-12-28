/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsDomain
public import Mathlib.Topology.Algebra.Indicator

/-!
# Joining successive labels in a cube

At coordinate α the starting cut of an edge is the cut at α + 1, with finitely
many isolated points changed to make the ends agree along the chosen paths.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TowerPaths.Paths

open Set Filter Topology TopologicalSpace

variable {A : OmegaOne → Set ℕ} (P : Paths A)

/-- The labels which occur on at least one walk. -/
def used : Set ℕ := {n | ∃ i, n ∈ P.walk i}

/-- Labels preceding n on its chosen walk. -/
def earlier (n : ℕ) (hn : n ∈ P.used) : Finset ℕ :=
  (P.walk (Classical.choose hn)).filter (· < n)

/-- If the label is not first on its chosen walk, take the preceding label. -/
def prev (n : ℕ) (hn : n ∈ P.used) : Option ℕ :=
  if h : (P.earlier n hn).Nonempty then some ((P.earlier n hn).max' h) else none

/-- Passing to the predecessor strictly decreases the label. -/
theorem prev_lt {n m : ℕ} {hn : n ∈ P.used} (he : P.prev n hn = some m) :
    m ∈ P.used ∧ m < n := by
  unfold prev at he
  split at he
  · obtain rfl := Option.some.inj he
    obtain ⟨hm, hmn⟩ := Finset.mem_filter.mp
      (Finset.max'_mem (P.earlier n hn) ‹_›)
    exact ⟨⟨_, hm⟩, hmn⟩
  contradiction

/-- Low-side membership at the previous label, taking the origin for the first. -/
def startsLow (α : OmegaOne) (n : ℕ) (hn : n ∈ P.used) : Prop :=
  ∀ m, P.prev n hn = some m → m ∈ A α

private theorem correct (α : OmegaOne) (n : ℕ) (hn : n ∈ P.used)
    (h : ∃ k ∈ P.walk (Classical.choose hn), ∀ j ∈ P.walk (Classical.choose hn),
      (j ∈ A α ↔ j < k) ∧ (j ∈ A (Order.succ α) ↔ j ≤ k)) :
    P.startsLow α n hn ↔ n ∈ A (Order.succ α) := by
  obtain ⟨k, hk, h⟩ := h
  rw [(h n (Classical.choose_spec hn)).2]
  constructor
  · intro hl
    by_contra! hn'
    have hke : k ∈ P.earlier n hn := Finset.mem_filter.mpr ⟨hk, hn'⟩
    have he : (P.earlier n hn).Nonempty := ⟨k, hke⟩
    have hm := hl _ (by rw [prev, dite_eq_left he])
    have hm' := (Finset.mem_filter.mp (Finset.max'_mem (P.earlier n hn) he)).1
    exact ((h _ hm').1.mp hm).not_ge (Finset.le_max' _ _ hke)
  intro hnk m hm
  unfold prev at hm
  split at hm
  · obtain rfl := Option.some.inj hm
    obtain ⟨hi, hl⟩ := Finset.mem_filter.mp (Finset.max'_mem (P.earlier n hn) ‹_›)
    exact (h _ hi).1.mpr (hl.trans_le hnk)
  contradiction

open Classical in
/-- The low side of the starting cut, with isolated labels adjusted. -/
def start (α : OmegaOne) : Set (Base A) :=
  {x | if hx : x ∈ pt A '' P.used then
    P.startsLow α (Classical.choose hx) (Classical.choose_spec hx).1
    else x ∈ low A (Order.succ α)}

private theorem start_pt (α : OmegaOne) {n : ℕ} (hn : n ∈ P.used) :
    pt A n ∈ P.start α ↔ P.startsLow α n hn := by
  have hx : pt A n ∈ pt A '' P.used := mem_image_of_mem _ hn
  simp only [start, mem_ofPred_eq, dite_eq_left hx]
  exact (show ∀ k (hk : k ∈ P.used), k = n → (P.startsLow α k hk ↔ P.startsLow α n hn)
    from fun _ _ e ↦ by subst e; rfl) _ _ (pt_injective (Classical.choose_spec hx).2)

private theorem start_other (α : OmegaOne) {x : Base A} (hx : x ∉ range (pt A)) :
    x ∈ P.start α ↔ x ∈ low A (Order.succ α) := by
  have hn : x ∉ pt A '' P.used := fun h ↦ hx (image_subset_range _ _ h)
  simp only [start, mem_ofPred_eq, dite_eq_right hn]

open Classical in
/-- The end vector of the edge labelled by x. -/
def vertex (x : Base A) : OmegaOne → ℝ := fun α ↦ if x ∈ low A α then 0 else 1

open Classical in
/-- The starting vector. -/
def source (x : Base A) : OmegaOne → ℝ := fun α ↦ if x ∈ P.start α then 0 else 1

/-- Every coordinate is the indicator of a clopen set. -/
theorem continuous_vertex (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    [T2Space (Base A)] : Continuous (vertex (A := A)) := by
  classical
  apply continuous_pi
  intro α
  refine ((low_clopen h α).compl.continuous_indicator (continuous_const (y := (1 : ℝ)))).congr ?_
  intro x
  simp [vertex, indicator, mem_compl_iff]

/-- Each starting coordinate changes a clopen cut at finitely many isolated points. -/
theorem continuous_source (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    [T2Space (Base A)] : Continuous P.source := by
  classical
  apply continuous_pi
  intro α
  obtain ⟨k, hk⟩ := eventually_atTop.mp (P.crosses α)
  let D := (Finset.range k).biUnion P.walk
  let E := pt A '' (D : Set ℕ)
  have hc : IsClosed E := (D.finite_toSet.image _).isClosed
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : x ∈ E
  · obtain ⟨n, -, rfl⟩ := hx
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp (pt_open h n)]
    exact tendsto_pure_nhds _ _
  have he : (fun x ↦ P.source x α) =ᶠ[𝓝 x] (fun x : Base A ↦ vertex x (Order.succ α)) := by
    filter_upwards [hc.isOpen_compl.mem_nhds hx] with y hy
    have heq : y ∈ P.start α ↔ y ∈ low A (Order.succ α) := by
      by_cases hu : y ∈ pt A '' P.used
      · obtain ⟨n, hn, rfl⟩ := hu
        have hki : k ≤ Classical.choose hn := by
          by_contra! hi
          exact hy (mem_image_of_mem _ (show n ∈ (D : Set ℕ) from Finset.mem_biUnion.mpr
            ⟨_, Finset.mem_range.mpr hi, Classical.choose_spec hn⟩))
        exact (P.start_pt α hn).trans ((P.correct α n hn (hk _ hki)).trans pt_low.symm)
      simp only [start, mem_ofPred_eq, dite_eq_right hu]
    simp only [source, vertex, heq]
  exact ((continuous_apply _ |>.comp (continuous_vertex h)).continuousAt).congr he.symm

/-- The continuous family of line segments in the cube. -/
def edge (z : Base A × unitInterval) : OmegaOne → ℝ :=
  fun α ↦ (1 - (z.2 : ℝ)) * P.source z.1 α + (z.2 : ℝ) * vertex z.1 α

/-- Linear interpolation is continuous in both parameters. -/
theorem continuous_edge (h : OrdinalCombinatorics.IsIncreasingOmega1Tower A)
    [T2Space (Base A)] : Continuous P.edge := by
  refine continuous_pi fun α ↦ ?_
  have hs := (continuous_apply α).comp ((P.continuous_source h).comp
    (continuous_fst (Y := unitInterval)))
  have ht := (continuous_apply α).comp ((continuous_vertex h).comp
    (continuous_fst (Y := unitInterval)))
  have hu := continuous_subtypeVal.comp (continuous_snd (X := Base A) (Y := unitInterval))
  exact ((continuous_const.sub hu).mul hs).add (hu.mul ht)

/-- An edge starts at its source. -/
@[simp] theorem edge_zero (x : Base A) : P.edge (x, 0) = P.source x := by
  ext
  simp [edge]

/-- An edge ends at its labelled vertex. -/
@[simp] theorem edge_one (x : Base A) : P.edge (x, 1) = vertex x := by
  ext
  simp [edge]

/-- All fibres outside the open part collapse to singletons. -/
theorem constant_edge (x : Base A) (hx : x ∉ active A) (r t : unitInterval) :
    P.edge (x, r) = P.edge (x, t) := by
  classical
  ext α
  have hn : x ∉ range (pt A) := fun h ↦ hx (Or.inl h)
  have he : x ∈ P.start α ↔ x ∈ low A α := by
    rw [P.start_other α hn]
    constructor
    · intro h
      by_contra he
      have hs := (successor_slice α (A := A) ⟨h, he⟩).resolve_left hn
      exact hx (Or.inr ⟨α, (show x = stage A (Order.succ α) from hs).symm⟩)
    intro h
    obtain ⟨y, hy, rfl⟩ := h
    cases y with
    | nat n => exact (hn ⟨n, rfl⟩).elim
    | idx β => exact stage_low.mpr ((GammaNSpace.idx_mem_basic.mp hy).2.trans
        (Order.le_succ α))
  have e : P.source x α = vertex x α := by simp only [source, vertex, he]
  simp only [edge, e]
  ring

/-- Each first label starts at the origin. -/
theorem source_first {n : ℕ} {hn : n ∈ P.used} (he : P.prev n hn = none) :
    P.source (pt A n) = 0 := by
  ext α
  have hl : P.startsLow α n hn := by simp [startsLow, he]
  exact ite_eq_left ((P.start_pt _ hn).mpr hl)

/-- Each later label starts at the vertex of its chosen predecessor. -/
theorem source_next {n m : ℕ} {hn : n ∈ P.used} (he : P.prev n hn = some m) :
    P.source (pt A n) = vertex (pt A m) := by
  classical
  ext α
  simp [source, P.start_pt α hn, startsLow, he, vertex]

end TopologyByExample.OpenProblems.Resolved.TowerPaths.Paths
