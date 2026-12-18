/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

import Mathlib.Topology.ShrinkingLemma
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.Floor.Defs
import Mathlib.Algebra.Order.ZeroLEOne
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Choose
import Mathlib.Tactic.Common
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Push
import Mathlib.Tactic.Ring
import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Algebra.CharZero.Defs
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Group.DivInvMonoid
public import Mathlib.Algebra.Group.Even
public import Mathlib.Algebra.Group.Monoid
public import Mathlib.Algebra.Group.Nat.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Order.Group.Unbundled.Abs
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Normed.Group.Defs
public import Mathlib.Analysis.Normed.Ring.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Countable.Defs
public import Mathlib.Basic.ExistsUnique
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.IsEmpty.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.Basic.SProd
public import Mathlib.Basic.SetLike.Basic
public import Mathlib.Data.Finset.Defs
public import Mathlib.Data.Int.Cast.Defs
public import Mathlib.Data.Nat.Basic
public import Mathlib.Data.Nat.Cast.Defs
public import Mathlib.Data.Nat.Find
public import Mathlib.Data.Nat.Init
public import Mathlib.Data.Set.Basic
public import Mathlib.Data.Set.BooleanAlgebra
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.CoeSort
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Set.Defs
public import Mathlib.Data.Set.Operations
public import Mathlib.Data.Set.Subsingleton
public import Mathlib.Order.CompleteBooleanAlgebra
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.ConditionallyCompleteLattice.Basic
public import Mathlib.Order.ConditionallyCompleteLattice.Defs
public import Mathlib.Order.ConditionallyCompletePartialOrder.Defs
public import Mathlib.Order.Defs.Lattice
public import Mathlib.Order.Defs.PartialOrder
public import Mathlib.Order.Disjoint
public import Mathlib.Order.Filter.AtTopBot.Defs
public import Mathlib.Order.Filter.Defs
public import Mathlib.Order.Heyting.Basic
public import Mathlib.Order.Interval.Set.Defs
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Monotone.Defs
public import Mathlib.Order.Notation
public import Mathlib.Order.SetNotation
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.Defs.Basic
public import Mathlib.Topology.Defs.Filter
public import Mathlib.Topology.Defs.Induced
public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.MetricSpace.Pseudo.Defs
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Separation.SeparatedNhds
public import Mathlib.Topology.UniformSpace.Defs
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.InductiveDimension.Functions
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242`

Consolidated from 15 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp1242/Defs.lean
section _Consolidated_001

/-!
# Shared definitions for Charalambous's cosmic space

Shared vocabulary for the formalization of M. G. Charalambous, *Resolving a question of
Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76, which constructs in ZFC a cosmic space `X`
with `dim X = 1` and `ind X = Ind X = 2`.

We model the plane as `ℂ` (so that `dist` is the euclidean distance).

* `ratCircle c`: the circle with rational centre and positive rational radius indexed by `c`;
  `P` is the union of all of them and `Q` the set of points lying on two distinct ones.
* `ann a x n`: the `n`-th annulus `1 / (a n + 1) < |z - x| < 1 / a n` of the annulus system
  around `x` attached to a sequence `a : ℕ → ℕ`.
* `graphTop g`: the topology on `ℂ` generated by the euclidean topology and a function
  `g : ℂ → ℝ` (equivalently, the topology making `z ↦ (z, g z)` an embedding).
* `ThmOneData K C a`: the output of Charalambous's Theorem 1 for a proper continuum `K`, a
  countable set `C` (the complement of the final subspace `A`) and an annulus system `a`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Complex

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-- Index type of the rational circles: a rational centre `(p, q)` and a positive rational
radius `r`. -/
structure RatCircleIdx : Type where
  /-- First coordinate of the centre. -/
  p : ℚ
  /-- Second coordinate of the centre. -/
  q : ℚ
  /-- The radius. -/
  r : ℚ
  r_pos : 0 < r
deriving DecidableEq

/-- The centre of the rational circle indexed by `c`. -/
def RatCircleIdx.centre (c : RatCircleIdx) : ℂ := (c.p : ℂ) + (c.q : ℂ) * I

/-- The radius of the rational circle indexed by `c`. -/
def RatCircleIdx.radius (c : RatCircleIdx) : ℝ := (c.r : ℝ)

/-- The rational circle indexed by `c`. -/
def ratCircle (c : RatCircleIdx) : Set ℂ := Metric.sphere c.centre c.radius

/-- `P`: the union of all rational circles. -/
def P : Set ℂ := ⋃ c, ratCircle c

/-- `Q`: the points lying on two distinct rational circles. -/
def Q : Set ℂ := {z | ∃ c d : RatCircleIdx, c ≠ d ∧ z ∈ ratCircle c ∧ z ∈ ratCircle d}

/-- The `n`-th annulus around `x` of the annulus system attached to `a : ℕ → ℕ`. -/
def ann (a : ℕ → ℕ) (x : ℂ) (n : ℕ) : Set ℂ :=
  {z | 1 / ((a n : ℝ) + 1) < dist z x ∧ dist z x < 1 / (a n : ℝ)}

/-- The topology on `ℂ` generated by the euclidean topology and the function `g`. -/
@[instance_reducible] def graphTop (g : ℂ → ℝ) : TopologicalSpace ℂ :=
  (inferInstance : TopologicalSpace ℂ) ⊓ TopologicalSpace.induced g inferInstance

/-- The euclidean topology of `ℂ`, named so that it can be referred to under binders whose
type is `TopologicalSpace ℂ` (where `inferInstance` would pick the bound topology). -/
@[instance_reducible] def euclTop : TopologicalSpace ℂ := inferInstance

/-- The data produced by Charalambous's Theorem 1 (Fund. Math. 192 (2006), p. 71) for a proper
continuum `K`, a countable set `C` disjoint from `P`, and an annulus system `a` (a strictly
increasing sequence of positive integers). Field names follow the paper:

* `D` is the countable set of exceptional points, `E` its closure (a Cantor set inside `K`
  missing `C`);
* `g` is the function whose graph topology `graphTop g` is the paper's `σ(K, A)`;
* `seq x` is the fixed sequence of points of `D` converging to `x ∈ D`, lying in the annuli
  `ann a x (off x + n)`;
* `essential` is item (v): for every topology `τ'` finer than the euclidean one satisfying
  (α) and (β), the set `E` with the topology `τ' ⊓ induced g` (the paper's `σ ∨ τ`) is not of
  large inductive dimension `0`. -/
structure ThmOneData (K C : Set ℂ) (a : ℕ → ℕ) where
  /-- The exceptional points. -/
  D : Set ℂ
  /-- The closure of `D`, a Cantor set. -/
  E : Set ℂ
  /-- The function defining the topology `σ(K, A) = graphTop g`. -/
  g : ℂ → ℝ
  /-- The fixed sequence attached to each point of `D`. -/
  seq : ℂ → ℕ → ℂ
  /-- The offset `m(x)` of item (ii). -/
  off : ℂ → ℕ
  D_countable : D.Countable
  D_subset : D ⊆ K ∩ P
  D_subset_E : D ⊆ E
  E_compact : IsCompact E
  E_subset : E ⊆ K
  E_disjoint : Disjoint E C
  E_zeroDim : ZeroDimensionalSpace E
  g_mem : ∀ z, g z ∈ Icc (0 : ℝ) 1
  g_contAt : ∀ z ∉ D, ContinuousAt g z
  g_circle : ∀ x ∈ P \ Q, ∀ c, x ∈ ratCircle c → ContinuousWithinAt g (ratCircle c) x
  seq_mem : ∀ x ∈ D, ∀ n, seq x n ∈ D ∧ seq x n ∈ ann a x (off x + n)
  g_outside : ∀ x ∈ D, ContinuousWithinAt g (⋃ n, ann a x n)ᶜ x
  essential : ∀ τ' : TopologicalSpace ℂ, τ' ≤ euclTop →
    @CompletelyNormalSpace (ℂ × ℝ) (@instTopologicalSpaceProd ℂ ℝ τ' _) →
    (∀ x ∈ D, Tendsto (seq x) atTop (@nhds ℂ τ' x)) →
    (∀ S : Set ℂ, S.Countable → S.Nonempty → IsClosed[τ'] S →
      ∃ x ∈ S, ∃ U : Set ℂ, IsOpen[τ'] U ∧ U ∩ S = {x}) →
    ¬ @TopologyByExample.OpenProblems.LargeInductiveDimLe 0 E
      (@instTopologicalSpaceSubtype ℂ (· ∈ E) (τ' ⊓ TopologicalSpace.induced g inferInstance))

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_001

-- Source: TbeOp1242/DimTools/Basic.lean
section _Consolidated_002

/-!
# Basic tools for the inductive and covering dimensions

Elementary facts about the dimension predicates `LargeInductiveDimLe`, `SmallInductiveDimLe` and
`OpenProblems.CoveringDimLe` of `TopologyByExample.OpenProblems`, used in the formalization of
M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76.

* empty spaces satisfy every bound, and the bounds are monotone in `n`;
* `smallInductiveDimLe_zero_iff`: `ind X ≤ 0` is Mathlib's `ZeroDimensionalSpace`;
* `largeInductiveDimLe_zero_of_lindelof`, `zeroDimensionalSpace_of_largeInductiveDimLe_zero`,
  `largeInductiveDimLe_zero_of_coveringDimLe_zero`: the classical relations in dimension zero;
* invariance of the three predicates under homeomorphisms, and the subspace-of-a-subspace
  transfer;
* `CoveringDimLe` passes to closed subspaces (no separation hypothesis is needed with this
  definition) and may be tested with refinements indexed by any finite type;
* `zeroDimensionalSpace_of_iUnion_closed`: the countable sum theorem for zero-dimensional
  spaces in regular Lindelöf spaces, with its corollaries for countable spaces.

Charalambous quotes facts of this kind from Engelking's books without proof. The arguments here
are the standard textbook ones, reconstructed and written out in our own words; no specific
textbook statement was checked against them.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u v w

variable {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]

/-! ### Empty spaces and monotonicity -/

/-- The empty space satisfies `Ind ≤ n` for every `n`. -/
theorem largeInductiveDimLe_of_isEmpty (n : ℕ) (Z : Type w) [TopologicalSpace Z] [IsEmpty Z] :
    LargeInductiveDimLe n Z := by
  induction n generalizing Z with
  | zero =>
    intro F U _ _ _
    exact ⟨∅, isOpen_empty, by simp [eq_empty_of_isEmpty F], empty_subset _, frontier_empty⟩
  | succ n ih =>
    intro F U _ _ _
    refine ⟨∅, isOpen_empty, by simp only [eq_empty_of_isEmpty F, Std.le_refl], empty_subset _, ?_⟩
    rw [frontier_empty]
    exact ih _

/-- The empty space satisfies `ind ≤ n` for every `n`. -/
theorem smallInductiveDimLe_of_isEmpty (n : ℕ) (Z : Type w) [TopologicalSpace Z] [IsEmpty Z] :
    SmallInductiveDimLe n Z := by
  cases n with
  | zero => intro x; exact isEmptyElim x
  | succ n => intro x; exact isEmptyElim x

/-- An empty frontier satisfies `Ind ≤ n` for every `n`. -/
theorem largeInductiveDimLe_of_eq_empty {s : Set X} (hs : s = ∅) (n : ℕ) :
    LargeInductiveDimLe n s := by
  subst hs
  exact largeInductiveDimLe_of_isEmpty n _

/-- An empty frontier satisfies `ind ≤ n` for every `n`. -/
theorem smallInductiveDimLe_of_eq_empty {s : Set X} (hs : s = ∅) (n : ℕ) :
    SmallInductiveDimLe n s := by
  subst hs
  exact smallInductiveDimLe_of_isEmpty n _

/-- `Ind ≤ n` implies `Ind ≤ n + 1`. -/
theorem largeInductiveDimLe_succ {n : ℕ} {Z : Type w} [TopologicalSpace Z]
    (h : LargeInductiveDimLe n Z) : LargeInductiveDimLe (n + 1) Z := by
  induction n generalizing Z with
  | zero =>
    intro F U hF hU hFU
    obtain ⟨V, hV, hFV, hVU, hfr⟩ := h F U hF hU hFU
    exact ⟨V, hV, hFV, hVU, largeInductiveDimLe_of_eq_empty hfr 0⟩
  | succ n ih =>
    intro F U hF hU hFU
    obtain ⟨V, hV, hFV, hVU, hfr⟩ := h F U hF hU hFU
    exact ⟨V, hV, hFV, hVU, ih hfr⟩

/-- `Ind ≤ m` implies `Ind ≤ n` for `m ≤ n`. -/
theorem largeInductiveDimLe_mono {m n : ℕ} {Z : Type w} [TopologicalSpace Z]
    (h : LargeInductiveDimLe m Z) (hmn : m ≤ n) : LargeInductiveDimLe n Z := by
  induction n, hmn using Nat.le_induction with
  | base => exact h
  | succ n _ ih => exact largeInductiveDimLe_succ ih

/-- `ind ≤ n` implies `ind ≤ n + 1`. -/
theorem smallInductiveDimLe_succ {n : ℕ} {Z : Type w} [TopologicalSpace Z]
    (h : SmallInductiveDimLe n Z) : SmallInductiveDimLe (n + 1) Z := by
  induction n generalizing Z with
  | zero =>
    intro x U hU hx
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h x U hU hx
    exact ⟨V, hV, hxV, hVU, smallInductiveDimLe_of_eq_empty hfr 0⟩
  | succ n ih =>
    intro x U hU hx
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h x U hU hx
    exact ⟨V, hV, hxV, hVU, ih hfr⟩

/-- `ind ≤ m` implies `ind ≤ n` for `m ≤ n`. -/
theorem smallInductiveDimLe_mono {m n : ℕ} {Z : Type w} [TopologicalSpace Z]
    (h : SmallInductiveDimLe m Z) (hmn : m ≤ n) : SmallInductiveDimLe n Z := by
  induction n, hmn using Nat.le_induction with
  | base => exact h
  | succ n _ ih => exact smallInductiveDimLe_succ ih

/-! ### Dimension zero -/

/-- An open set with empty frontier is clopen. -/
theorem isClopen_of_frontier_eq_empty {V : Set X} (hV : IsOpen V) (hfr : frontier V = ∅) :
    IsClopen V := by
  refine ⟨?_, hV⟩
  rw [← closure_subset_iff_isClosed]
  intro y hy
  by_contra hyV
  have : y ∈ frontier V := ⟨hy, by rwa [hV.interior_eq]⟩
  rw [hfr] at this
  exact this

/-- `ind X ≤ 0` is exactly Mathlib's `ZeroDimensionalSpace X` (a base of clopen sets). -/
theorem smallInductiveDimLe_zero_iff : SmallInductiveDimLe 0 X ↔ ZeroDimensionalSpace X := by
  constructor
  · intro h
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun x U hx hU ↦ ?_
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h x U hU hx
    exact ⟨V, isClopen_of_frontier_eq_empty hV hfr, hxV, hVU⟩
  · intro _ x U hU hx
    obtain ⟨V, hVc, hxV, hVU⟩ := exists_isClopen_mem_of_isOpen hU hx
    exact ⟨V, hVc.isOpen, hxV, hVU, hVc.frontier_eq⟩

/-- `ind X ≤ 0` gives `ZeroDimensionalSpace X`. -/
theorem zeroDimensionalSpace_of_smallInductiveDimLe_zero (h : SmallInductiveDimLe 0 X) :
    ZeroDimensionalSpace X :=
  smallInductiveDimLe_zero_iff.1 h

/-- A zero-dimensional space has `ind ≤ 0`. -/
theorem smallInductiveDimLe_zero [ZeroDimensionalSpace X] : SmallInductiveDimLe 0 X :=
  smallInductiveDimLe_zero_iff.2 inferInstance

/-- `Ind X ≤ 0` says exactly that disjoint closed sets are separated by a clopen set. -/
theorem largeInductiveDimLe_zero_iff : LargeInductiveDimLe 0 X ↔
    ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      ∃ C : Set X, IsClopen C ∧ A ⊆ C ∧ Disjoint C B := by
  constructor
  · intro h A B hA hB hAB
    obtain ⟨V, hV, hAV, hVB, hfr⟩ :=
      h A Bᶜ hA hB.isOpen_compl (subset_compl_iff_disjoint_right.2 hAB)
    exact ⟨V, isClopen_of_frontier_eq_empty hV hfr, hAV, subset_compl_iff_disjoint_right.1 hVB⟩
  · intro h F U hF hU hFU
    obtain ⟨C, hC, hFC, hCU⟩ := h F Uᶜ hF hU.isClosed_compl
      (subset_compl_iff_disjoint_right.1 (by rwa [compl_compl]))
    refine ⟨C, hC.isOpen, hFC, ?_, hC.frontier_eq⟩
    simpa only [compl_compl] using subset_compl_iff_disjoint_right.2 hCU

/-- A Lindelöf zero-dimensional space has `Ind ≤ 0`. -/
theorem largeInductiveDimLe_zero_of_lindelof [LindelofSpace X] [ZeroDimensionalSpace X] :
    LargeInductiveDimLe 0 X := by
  rw [largeInductiveDimLe_zero_iff]
  intro A B hA hB hAB
  obtain ⟨P, Q, hP, hQ, hPQ, hAP, hBQ, hPQu⟩ :=
    PolishSpaces.exists_clopen_sep_of_zeroDimensional_lindelof hA hB hAB
  have hPc : IsClosed P := by
    have : P = Qᶜ := by
      ext x
      constructor
      · intro hxP hxQ; exact disjoint_left.1 hPQ hxP hxQ
      · intro hxQ
        have : x ∈ P ∪ Q := hPQu ▸ mem_univ x
        exact this.resolve_right hxQ
    rw [this]; exact hQ.isClosed_compl
  exact ⟨P, ⟨hPc, hP⟩, hAP, hPQ.mono_right hBQ⟩

/-- A regular space with `Ind ≤ 0` is zero-dimensional. -/
theorem zeroDimensionalSpace_of_largeInductiveDimLe_zero [RegularSpace X]
    (h : LargeInductiveDimLe 0 X) : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun x U hx hU ↦ ?_
  obtain ⟨t, htn, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
  obtain ⟨V, hV, htV, hVU, hfr⟩ := h t U htc hU htU
  exact ⟨V, isClopen_of_frontier_eq_empty hV hfr, htV (mem_of_mem_nhds htn), hVU⟩

omit [TopologicalSpace X] in
/-- A refinement of order at most one is pairwise disjoint. -/
theorem disjoint_of_ncard_le_one {ι : Type w} [Finite ι] {V : ι → Set X}
    (h : ∀ x, {j | x ∈ V j}.ncard ≤ 1) {i j : ι} (hij : i ≠ j) : Disjoint (V i) (V j) := by
  refine disjoint_left.2 fun x hxi hxj ↦ ?_
  have hsub : ({i, j} : Set ι) ⊆ {l | x ∈ V l} := by
    rintro l (rfl | rfl) <;> assumption
  have := Set.ncard_le_ncard hsub (toFinite _)
  rw [Set.ncard_pair hij] at this
  have := h x
  omega

/-- In any space, `dim ≤ 0` implies `Ind ≤ 0`. -/
theorem largeInductiveDimLe_zero_of_coveringDimLe_zero (h : OpenProblems.CoveringDimLe 0 X) :
    LargeInductiveDimLe 0 X := by
  classical
  intro F U hF hU hFU
  let W : Fin 2 → Set X := fun i ↦ if i = 0 then U else Fᶜ
  have hWo : ∀ i, IsOpen (W i) := fun i ↦ by
    by_cases hi : i = 0 <;> simp [W, hi, hU, hF.isOpen_compl]
  have hWc : (⋃ i, W i) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
    by_cases hx : x ∈ F
    · exact ⟨0, by simpa only [Fin.isValue, ↓reduceIte, W] using hFU hx⟩
    · exact ⟨1, by simpa only [Fin.isValue, one_ne_zero, ↓reduceIte, mem_compl_iff, W] using hx⟩
  obtain ⟨m, V, hV, hVc, hord⟩ := h 2 W hWo hWc
  let P : Set X := ⋃ (j : Fin m) (_ : ¬ V j ⊆ Fᶜ), V j
  let Q : Set X := ⋃ (j : Fin m) (_ : V j ⊆ Fᶜ), V j
  have hPo : IsOpen P := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (hV j).1
  have hQo : IsOpen Q := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (hV j).1
  have hPQ : P = Qᶜ := by
    ext x
    simp only [P, Q, mem_iUnion, mem_compl_iff, not_exists, exists_prop]
    constructor
    · rintro ⟨j, hj, hxj⟩ l ⟨hl, hxl⟩
      have hjl : j ≠ l := fun e ↦ hj (e ▸ hl)
      exact disjoint_left.1 (disjoint_of_ncard_le_one (by simpa using hord) hjl) hxj hxl
    · intro hx
      have : x ∈ ⋃ j, V j := hVc ▸ mem_univ x
      obtain ⟨j, hj⟩ := mem_iUnion.1 this
      exact ⟨j, fun hjF ↦ hx j ⟨hjF, hj⟩, hj⟩
  have hPc : IsClopen P := ⟨hPQ ▸ hQo.isClosed_compl, hPo⟩
  refine ⟨P, hPo, ?_, ?_, hPc.frontier_eq⟩
  · intro x hxF
    have : x ∈ ⋃ j, V j := hVc ▸ mem_univ x
    obtain ⟨j, hj⟩ := mem_iUnion.1 this
    exact mem_iUnion₂.2 ⟨j, fun hjF ↦ hjF hj hxF, hj⟩
  · intro x hx
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hx
    obtain ⟨i, hi⟩ := (hV j).2
    by_cases hi0 : i = 0
    · simpa [W, hi0] using hi hxj
    · exact absurd (by simpa [W, hi0] using hi) hj

/-! ### Invariance under homeomorphisms -/

/-- `Ind ≤ n` is invariant under homeomorphisms. -/
theorem largeInductiveDimLe_of_homeomorph {n : ℕ} {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂) (h : LargeInductiveDimLe n Z₁) :
    LargeInductiveDimLe n Z₂ := by
  induction n generalizing Z₁ Z₂ with
  | zero =>
    intro F U hF hU hFU
    obtain ⟨V, hV, hFV, hVU, hfr⟩ := h (e ⁻¹' F) (e ⁻¹' U) (hF.preimage e.continuous)
      (hU.preimage e.continuous) (preimage_mono hFU)
    refine ⟨e '' V, e.isOpenMap V hV, ?_, ?_, ?_⟩
    · intro y hy; exact ⟨e.symm y, hFV (by simpa using hy), by simp⟩
    · rintro _ ⟨x, hx, rfl⟩; exact hVU hx
    · rw [← e.image_frontier, hfr, image_empty]
  | succ n ih =>
    intro F U hF hU hFU
    obtain ⟨V, hV, hFV, hVU, hfr⟩ := h (e ⁻¹' F) (e ⁻¹' U) (hF.preimage e.continuous)
      (hU.preimage e.continuous) (preimage_mono hFU)
    refine ⟨e '' V, e.isOpenMap V hV, ?_, ?_, ?_⟩
    · intro y hy; exact ⟨e.symm y, hFV (by simpa using hy), by simp⟩
    · rintro _ ⟨x, hx, rfl⟩; exact hVU hx
    · exact ih ((e.image (frontier V)).trans (Homeomorph.setCongr (e.image_frontier V))) hfr

/-- `ind ≤ n` is invariant under homeomorphisms. -/
theorem smallInductiveDimLe_of_homeomorph {n : ℕ} {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂) (h : SmallInductiveDimLe n Z₁) :
    SmallInductiveDimLe n Z₂ := by
  induction n generalizing Z₁ Z₂ with
  | zero =>
    intro y U hU hy
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h (e.symm y) (e ⁻¹' U) (hU.preimage e.continuous)
      (by simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hy)
    refine ⟨e '' V, e.isOpenMap V hV, ⟨e.symm y, hxV, by simp⟩, ?_, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩; exact hVU hx
    · rw [← e.image_frontier, hfr, image_empty]
  | succ n ih =>
    intro y U hU hy
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h (e.symm y) (e ⁻¹' U) (hU.preimage e.continuous)
      (by simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hy)
    refine ⟨e '' V, e.isOpenMap V hV, ⟨e.symm y, hxV, by simp⟩, ?_, ?_⟩
    · rintro _ ⟨x, hx, rfl⟩; exact hVU hx
    · exact ih ((e.image (frontier V)).trans (Homeomorph.setCongr (e.image_frontier V))) hfr

/-- `Ind ≤ n` is invariant under homeomorphisms. -/
theorem largeInductiveDimLe_congr {n : ℕ} {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂) :
    LargeInductiveDimLe n Z₁ ↔ LargeInductiveDimLe n Z₂ :=
  ⟨largeInductiveDimLe_of_homeomorph e, largeInductiveDimLe_of_homeomorph e.symm⟩

/-- `ind ≤ n` is invariant under homeomorphisms. -/
theorem smallInductiveDimLe_congr {n : ℕ} {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂) :
    SmallInductiveDimLe n Z₁ ↔ SmallInductiveDimLe n Z₂ :=
  ⟨smallInductiveDimLe_of_homeomorph e, smallInductiveDimLe_of_homeomorph e.symm⟩

/-- Zero-dimensionality is invariant under homeomorphisms. -/
theorem zeroDimensionalSpace_congr {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂) :
    ZeroDimensionalSpace Z₁ ↔ ZeroDimensionalSpace Z₂ :=
  smallInductiveDimLe_zero_iff.symm.trans ((smallInductiveDimLe_congr e).trans
    smallInductiveDimLe_zero_iff)

/-- A subspace `G` of a subspace `F` is homeomorphic to its image in the ambient space. -/
def subspaceImageHomeomorph (F : Set X) (G : Set F) : G ≃ₜ (Subtype.val '' G : Set X) :=
  IsEmbedding.subtypeVal.homeomorphImage G

/-- `Ind ≤ n` of a subspace of a subspace agrees with that of its image. -/
theorem largeInductiveDimLe_subspace_iff {n : ℕ} (F : Set X) (G : Set F) :
    LargeInductiveDimLe n G ↔ LargeInductiveDimLe n (Subtype.val '' G : Set X) :=
  largeInductiveDimLe_congr (subspaceImageHomeomorph F G)

/-- `ind ≤ n` of a subspace of a subspace agrees with that of its image. -/
theorem smallInductiveDimLe_subspace_iff {n : ℕ} (F : Set X) (G : Set F) :
    SmallInductiveDimLe n G ↔ SmallInductiveDimLe n (Subtype.val '' G : Set X) :=
  smallInductiveDimLe_congr (subspaceImageHomeomorph F G)

/-- Zero-dimensionality of a subspace of a subspace agrees with that of its image. -/
theorem zeroDimensionalSpace_subspace_iff (F : Set X) (G : Set F) :
    ZeroDimensionalSpace G ↔ ZeroDimensionalSpace (Subtype.val '' G : Set X) :=
  zeroDimensionalSpace_congr (subspaceImageHomeomorph F G)

/-! ### Covering dimension -/

/-- `dim ≤ m` implies `dim ≤ n` for `m ≤ n`. -/
theorem coveringDimLe_mono {m n : ℕ} (h : OpenProblems.CoveringDimLe m X) (hmn : m ≤ n) :
    OpenProblems.CoveringDimLe n X := by
  intro k U hU hc
  obtain ⟨l, V, hV, hVc, hord⟩ := h k U hU hc
  exact ⟨l, V, hV, hVc, fun x ↦ (hord x).trans (by omega)⟩

/-- A covering-dimension bound applies to covers indexed by any finite type. -/
theorem coveringDimLe_exists_refinement {n : ℕ} (h : OpenProblems.CoveringDimLe n X)
    {ι : Type w} [Finite ι]
    (U : ι → Set X) (hU : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ (m : ℕ) (V : Fin m → Set X), (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧
      (⋃ j, V j = univ) ∧ ∀ x : X, {j : Fin m | x ∈ V j}.ncard ≤ n + 1 := by
  obtain ⟨k, ⟨e⟩⟩ := Finite.exists_equiv_fin ι
  obtain ⟨m, V, hV, hVc, hord⟩ := h k (U ∘ e.symm) (fun i ↦ hU _)
    (by rw [← hc]; exact e.symm.surjective.iUnion_comp U)
  refine ⟨m, V, fun j ↦ ⟨(hV j).1, ?_⟩, hVc, hord⟩
  obtain ⟨i, hi⟩ := (hV j).2
  exact ⟨e.symm i, hi⟩

/-- To prove a covering-dimension bound it suffices to find refinements indexed by finite
types. -/
theorem coveringDimLe_of_finite_refinement {n : ℕ}
    (h : ∀ (k : ℕ) (U : Fin k → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i) = univ →
      ∃ (κ : Type) (_ : Finite κ) (V : κ → Set X), (∀ j, IsOpen (V j) ∧ ∃ i, V j ⊆ U i) ∧
        (⋃ j, V j = univ) ∧ ∀ x : X, {j : κ | x ∈ V j}.ncard ≤ n + 1) :
    OpenProblems.CoveringDimLe n X := by
  intro k U hU hc
  obtain ⟨κ, _, V, hV, hVc, hord⟩ := h k U hU hc
  obtain ⟨m, ⟨e⟩⟩ := Finite.exists_equiv_fin κ
  refine ⟨m, V ∘ e.symm, fun j ↦ hV _, ?_, fun x ↦ ?_⟩
  · rw [← hVc]; exact e.symm.surjective.iUnion_comp V
  · have : {j : Fin m | x ∈ (V ∘ e.symm) j} = e.symm ⁻¹' {j | x ∈ V j} := rfl
    rw [this, Set.ncard_preimage_of_injective_subset_range e.symm.injective
      (by simp only [EquivLike.range_eq_univ, subset_univ])]
    exact hord x

/-- `dim ≤ n` is invariant under homeomorphisms. -/
theorem coveringDimLe_of_homeomorph {n : ℕ} {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂)
    (h : OpenProblems.CoveringDimLe n Z₁) :
    OpenProblems.CoveringDimLe n Z₂ := by
  intro k U hU hc
  obtain ⟨m, V, hV, hVc, hord⟩ := h k (fun i ↦ e ⁻¹' U i) (fun i ↦ (hU i).preimage e.continuous)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  refine ⟨m, fun j ↦ e.symm ⁻¹' V j, fun j ↦ ⟨(hV j).1.preimage e.symm.continuous, ?_⟩, ?_,
    fun y ↦ hord (e.symm y)⟩
  · obtain ⟨i, hi⟩ := (hV j).2
    refine ⟨i, fun y hy ↦ ?_⟩
    simpa only [mem_preimage, Homeomorph.apply_symm_apply] using hi hy
  · rw [← preimage_iUnion, hVc, preimage_univ]

/-- `dim ≤ n` is invariant under homeomorphisms. -/
theorem coveringDimLe_congr {n : ℕ} {Z₁ : Type v} {Z₂ : Type w}
    [TopologicalSpace Z₁] [TopologicalSpace Z₂] (e : Z₁ ≃ₜ Z₂) :
    OpenProblems.CoveringDimLe n Z₁ ↔ OpenProblems.CoveringDimLe n Z₂ :=
  ⟨coveringDimLe_of_homeomorph e, coveringDimLe_of_homeomorph e.symm⟩

/-- `dim ≤ n` passes to closed subspaces. With the open-cover definition used here no separation
hypothesis is needed. -/
theorem coveringDimLe_subspace_of_isClosed {n : ℕ} (h : OpenProblems.CoveringDimLe n X) {F : Set X}
    (hF : IsClosed F) : OpenProblems.CoveringDimLe n F := by
  classical
  intro k U hU hc
  choose U' hU' hUU' using fun i ↦ isOpen_induced_iff.1 (hU i)
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · refine ⟨0, Fin.elim0, fun j ↦ j.elim0, ?_, fun x ↦ ?_⟩
    · refine eq_univ_of_forall fun x ↦ ?_
      have : x ∈ ⋃ i : Fin 0, U i := hc ▸ mem_univ x
      obtain ⟨i, _⟩ := mem_iUnion.1 this
      exact i.elim0
    · rw [Set.eq_empty_of_isEmpty {j : Fin 0 | _}, Set.ncard_empty]; omega
  let W : Option (Fin k) → Set X := fun o ↦ o.elim Fᶜ U'
  have hWo : ∀ o, IsOpen (W o) := by
    rintro (_ | i)
    · exact hF.isOpen_compl
    · exact hU' i
  have hWc : (⋃ o, W o) = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
    by_cases hx : x ∈ F
    · have : (⟨x, hx⟩ : F) ∈ ⋃ i, U i := hc ▸ mem_univ _
      obtain ⟨i, hi⟩ := mem_iUnion.1 this
      refine ⟨some i, ?_⟩
      have : (⟨x, hx⟩ : F) ∈ Subtype.val ⁻¹' U' i := by rw [hUU' i]; exact hi
      exact this
    · exact ⟨none, hx⟩
  obtain ⟨m, V, hV, hVc, hord⟩ := coveringDimLe_exists_refinement h W hWo hWc
  refine ⟨m, fun j ↦ Subtype.val ⁻¹' V j, fun j ↦ ⟨(hV j).1.preimage continuous_subtypeVal, ?_⟩,
    ?_, fun x ↦ hord x⟩
  · obtain ⟨o, ho⟩ := (hV j).2
    cases o with
    | none =>
      refine ⟨⟨0, hk⟩, fun x hx ↦ absurd x.property (ho hx)⟩
    | some i =>
      refine ⟨i, fun x hx ↦ ?_⟩
      rw [← hUU' i]
      exact ho hx
  · rw [← preimage_iUnion, hVc, preimage_univ]

/-! ### The countable sum theorem in dimension zero -/

/-- A pair of open sets with disjoint closures. -/
structure SepPair (X : Type u) [TopologicalSpace X] where
  /-- The first open set. -/
  U : Set X
  /-- The second open set. -/
  V : Set X
  isOpen_U : IsOpen U
  isOpen_V : IsOpen V
  disj : Disjoint (closure U) (closure V)

/-- One step of the sum theorem: a closed set with `Ind ≤ 0` can be absorbed into the two sides
of a separating pair. -/
theorem SepPair.exists_step [NormalSpace X] (p : SepPair X) {F : Set X} (hF : IsClosed F)
    (hFd : LargeInductiveDimLe 0 F) :
    ∃ q : SepPair X, closure p.U ⊆ q.U ∧ closure p.V ⊆ q.V ∧ F ⊆ q.U ∪ q.V := by
  rw [largeInductiveDimLe_zero_iff] at hFd
  obtain ⟨C, hC, hAC, hCB⟩ := hFd (Subtype.val ⁻¹' closure p.U) (Subtype.val ⁻¹' closure p.V)
    (isClosed_closure.preimage continuous_subtypeVal)
    (isClosed_closure.preimage continuous_subtypeVal) (p.disj.preimage _)
  have hCX : IsClosed (Subtype.val '' C : Set X) :=
    hF.isClosedEmbedding_subtypeVal.isClosedMap _ hC.1
  have hDX : IsClosed (Subtype.val '' Cᶜ : Set X) :=
    hF.isClosedEmbedding_subtypeVal.isClosedMap _ hC.compl.1
  have hS : IsClosed (closure p.U ∪ Subtype.val '' C) := isClosed_closure.union hCX
  have hT : IsClosed (closure p.V ∪ Subtype.val '' Cᶜ) := isClosed_closure.union hDX
  have hST : Disjoint (closure p.U ∪ Subtype.val '' C) (closure p.V ∪ Subtype.val '' Cᶜ) := by
    rw [disjoint_union_left, disjoint_union_right, disjoint_union_right]
    refine ⟨⟨p.disj, ?_⟩, ?_, ?_⟩
    · refine disjoint_left.2 fun x hx ⟨y, hy, hyx⟩ ↦ hy (hAC ?_)
      change y.val ∈ closure p.U
      rw [hyx]; exact hx
    · refine disjoint_left.2 fun x ⟨y, hy, hyx⟩ hx ↦ disjoint_left.1 hCB hy ?_
      change y.val ∈ closure p.V
      rw [hyx]; exact hx
    · exact disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
  obtain ⟨U₀, V₀, hU₀, hV₀, hSU₀, hTV₀, hUV₀⟩ := normal_separation hS hT hST
  obtain ⟨U₁, hU₁, hSU₁, hU₁c⟩ := normal_exists_closure_subset hS hU₀ hSU₀
  obtain ⟨V₁, hV₁, hTV₁, hV₁c⟩ := normal_exists_closure_subset hT hV₀ hTV₀
  refine ⟨⟨U₁, V₁, hU₁, hV₁, hUV₀.mono hU₁c hV₁c⟩, fun x hx ↦ hSU₁ (Or.inl hx),
    fun x hx ↦ hTV₁ (Or.inl hx), fun x hx ↦ ?_⟩
  by_cases hxC : (⟨x, hx⟩ : F) ∈ C
  · exact Or.inl (hSU₁ (Or.inr ⟨_, hxC, rfl⟩))
  · exact Or.inr (hTV₁ (Or.inr ⟨_, hxC, rfl⟩))

/-- The countable sum theorem for `Ind ≤ 0` in normal spaces: a normal space covered by
countably many closed sets of large inductive dimension `0` has `Ind ≤ 0`. -/
theorem largeInductiveDimLe_zero_of_iUnion_nat [NormalSpace X] (F : ℕ → Set X)
    (hF : ∀ n, IsClosed (F n)) (hcov : (⋃ n, F n) = univ)
    (hd : ∀ n, LargeInductiveDimLe 0 (F n)) : LargeInductiveDimLe 0 X := by
  rw [largeInductiveDimLe_zero_iff]
  intro A B hA hB hAB
  obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ := normal_separation hA hB hAB
  obtain ⟨U₁, hU₁, hAU₁, hU₁c⟩ := normal_exists_closure_subset hA hU₀ hAU₀
  obtain ⟨V₁, hV₁, hBV₁, hV₁c⟩ := normal_exists_closure_subset hB hV₀ hBV₀
  let p₀ : SepPair X := ⟨U₁, V₁, hU₁, hV₁, hUV₀.mono hU₁c hV₁c⟩
  choose step hstepU hstepV hstepF using fun (n : ℕ) (p : SepPair X) ↦ p.exists_step (hF n) (hd n)
  let seq : ℕ → SepPair X := fun n ↦ Nat.rec (step 0 p₀) (fun k q ↦ step (k + 1) q) n
  have hseq0 : seq 0 = step 0 p₀ := rfl
  have hseqS : ∀ k, seq (k + 1) = step (k + 1) (seq k) := fun _ ↦ rfl
  have hmonoU : Monotone fun n ↦ (seq n).U := by
    refine monotone_nat_of_le_succ fun k ↦ ?_
    simp only [hseqS]
    exact subset_closure.trans (hstepU _ _)
  have hmonoV : Monotone fun n ↦ (seq n).V := by
    refine monotone_nat_of_le_succ fun k ↦ ?_
    simp only [hseqS]
    exact subset_closure.trans (hstepV _ _)
  have hFn : ∀ n, F n ⊆ (seq n).U ∪ (seq n).V := by
    intro n
    cases n with
    | zero => rw [hseq0]; exact hstepF _ _
    | succ k => rw [hseqS]; exact hstepF _ _
  let P : Set X := ⋃ n, (seq n).U
  let Q : Set X := ⋃ n, (seq n).V
  have hPQ : Disjoint P Q := by
    rw [disjoint_iUnion_left]; intro n; rw [disjoint_iUnion_right]; intro l
    have hnl := (hmonoU (le_max_left n l))
    have hln := (hmonoV (le_max_right n l))
    exact ((seq (max n l)).disj.mono subset_closure subset_closure).mono hnl hln
  have hPQu : P ∪ Q = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have : x ∈ ⋃ n, F n := hcov ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.1 this
    rcases hFn n hn with h | h
    · exact Or.inl (mem_iUnion.2 ⟨n, h⟩)
    · exact Or.inr (mem_iUnion.2 ⟨n, h⟩)
  have hPo : IsOpen P := isOpen_iUnion fun n ↦ (seq n).isOpen_U
  have hQo : IsOpen Q := isOpen_iUnion fun n ↦ (seq n).isOpen_V
  have hPc : IsClosed P := by
    have : P = Qᶜ := by
      ext x
      refine ⟨fun hxP hxQ ↦ disjoint_left.1 hPQ hxP hxQ, fun hxQ ↦ ?_⟩
      have : x ∈ P ∪ Q := hPQu ▸ mem_univ x
      exact this.resolve_right hxQ
    rw [this]; exact hQo.isClosed_compl
  have hA0 : A ⊆ P := fun x hx ↦ mem_iUnion.2 ⟨0, by
    rw [hseq0]; exact hstepU _ _ (subset_closure (hAU₁ hx))⟩
  have hB0 : B ⊆ Q := fun x hx ↦ mem_iUnion.2 ⟨0, by
    rw [hseq0]; exact hstepV _ _ (subset_closure (hBV₁ hx))⟩
  exact ⟨P, ⟨hPc, hPo⟩, hA0, hPQ.mono_right hB0⟩

/-- **The countable sum theorem for zero-dimensional spaces.** A regular Lindelöf space covered
by countably many closed zero-dimensional subspaces is zero-dimensional. -/
theorem zeroDimensionalSpace_of_iUnion_closed [RegularSpace X] [LindelofSpace X]
    (F : ℕ → Set X) (hF : ∀ n, IsClosed (F n)) (hcov : (⋃ n, F n) = univ)
    (hd : ∀ n, ZeroDimensionalSpace (F n)) : ZeroDimensionalSpace X := by
  refine zeroDimensionalSpace_of_largeInductiveDimLe_zero
    (largeInductiveDimLe_zero_of_iUnion_nat F hF hcov fun n ↦ ?_)
  have := hd n
  have : LindelofSpace (F n) := isLindelof_iff_lindelofSpace.1 (hF n).isLindelof
  exact largeInductiveDimLe_zero_of_lindelof

/-- The countable sum theorem for zero-dimensional spaces, for a closed cover indexed by any
countable type. -/
theorem zeroDimensionalSpace_of_iUnion_closed_countable [RegularSpace X] [LindelofSpace X]
    {ι : Type w} [Countable ι] (F : ι → Set X) (hF : ∀ i, IsClosed (F i))
    (hcov : (⋃ i, F i) = univ) (hd : ∀ i, ZeroDimensionalSpace (F i)) :
    ZeroDimensionalSpace X := by
  rcases isEmpty_or_nonempty ι with hι | hι
  · have : IsEmpty X := ⟨fun x ↦ by
      have : x ∈ ⋃ i, F i := hcov ▸ mem_univ x
      obtain ⟨i, _⟩ := mem_iUnion.1 this
      exact isEmptyElim i⟩
    infer_instance
  · obtain ⟨f, hf⟩ := exists_surjective_nat ι
    exact zeroDimensionalSpace_of_iUnion_closed (F ∘ f) (fun n ↦ hF _)
      (by rw [← hcov]; exact hf.iUnion_comp F) fun n ↦ hd _

/-- A countable regular `T₁` space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_countable [T1Space X] [RegularSpace X] [Countable X] :
    ZeroDimensionalSpace X := by
  refine zeroDimensionalSpace_of_iUnion_closed_countable (fun x : X ↦ ({x} : Set X))
    (fun x ↦ isClosed_singleton) (iUnion_of_singleton X) fun x ↦ ?_
  infer_instance

/-- A countable subset of a regular `T₁` space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_countable_set [T1Space X] [RegularSpace X] {s : Set X}
    (hs : s.Countable) : ZeroDimensionalSpace s := by
  have := hs.to_subtype
  exact zeroDimensionalSpace_of_countable

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_002

-- Source: TbeOp1242/DimTools/Cosmic.lean
section _Consolidated_003

/-!
# Elementary facts about cosmic spaces

A space is *cosmic* (`IsCosmicSpace`) if it is regular, `T₁`, and has a countable network. This
file records standard facts (recalled without proof in the introduction of M. G. Charalambous,
*Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76) used in the
formalization of that paper, proved here in our own words:

* a space with a countable network is hereditarily Lindelöf; a regular one is perfectly normal,
  hence completely normal;
* every subspace of a cosmic space is cosmic, and the product of a cosmic space with a regular
  `T₁` space with a countable network is cosmic;
* second-countable spaces have countable networks;
* a regular `T₁` space covered by countably many subspaces with countable networks is cosmic.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u v

variable {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]

/-- A space with a countable network is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace_of_countable_network {𝒩 : Set (Set X)} (h𝒩c : 𝒩.Countable)
    (h𝒩 : IsNetwork 𝒩) : HereditarilyLindelofSpace X := by
  classical
  refine ⟨fun t _ ↦ isLindelof_iff_countable_subcover.2 fun {ι} U hU htU ↦ ?_⟩
  let T : Set ι := ⋃ N ∈ 𝒩, {i | ∃ h : ∃ j, N ⊆ U j, i = h.choose}
  refine ⟨T, h𝒩c.biUnion fun N _ ↦ ?_, fun x hx ↦ ?_⟩
  · refine Set.Subsingleton.countable fun i hi j hj ↦ ?_
    obtain ⟨h, rfl⟩ := hi
    obtain ⟨h', rfl⟩ := hj
    rfl
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (htU hx)
    obtain ⟨N, hN, hxN, hNU⟩ := h𝒩 (U i) (hU i) x hi
    have hex : ∃ j, N ⊆ U j := ⟨i, hNU⟩
    exact mem_iUnion₂.2 ⟨hex.choose, mem_iUnion₂.2 ⟨N, hN, hex, rfl⟩, hex.choose_spec hxN⟩

/-- A regular hereditarily Lindelöf space is perfectly normal. -/
theorem perfectlyNormalSpace_of_hereditarilyLindelof [RegularSpace X]
    [HereditarilyLindelofSpace X] : PerfectlyNormalSpace X where
  closed_gdelta := by
    intro F hF
    have hO : IsOpen Fᶜ := hF.isOpen_compl
    choose t htn htc htO using fun x : (Fᶜ : Set X) ↦
      exists_mem_nhds_isClosed_subset (hO.mem_nhds x.property)
    obtain ⟨T, hTc, hTeq⟩ := eq_open_union_countable (fun x ↦ interior (t x))
      (fun _ ↦ isOpen_interior)
    have hcov : Fᶜ = ⋃ x ∈ T, t x := by
      apply Subset.antisymm
      · intro y hy
        have : y ∈ ⋃ x : (Fᶜ : Set X), interior (t x) :=
          mem_iUnion.2 ⟨⟨y, hy⟩, mem_interior_iff_mem_nhds.2 (htn ⟨y, hy⟩)⟩
        rw [← hTeq] at this
        obtain ⟨x, hxT, hyx⟩ := mem_iUnion₂.1 this
        exact mem_iUnion₂.2 ⟨x, hxT, interior_subset hyx⟩
      · exact iUnion₂_subset fun x _ ↦ htO x
    have : F = ⋂ x ∈ T, (t x)ᶜ := by
      ext y
      simp only [mem_iInter, mem_compl_iff]
      refine ⟨fun hyF x _ hyt ↦ htO x hyt hyF, fun H ↦ ?_⟩
      by_contra hyF
      have : y ∈ ⋃ x ∈ T, t x := hcov ▸ hyF
      obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 this
      exact H x hx hyx
    rw [this]
    exact IsGδ.biInter_of_isOpen hTc fun x _ ↦ (htc x).isOpen_compl

/-- A cosmic space is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace_of_isCosmicSpace (h : IsCosmicSpace X) :
    HereditarilyLindelofSpace X :=
  let ⟨_, _, _, h𝒩c, h𝒩⟩ := h
  hereditarilyLindelofSpace_of_countable_network h𝒩c h𝒩

/-- A cosmic space is perfectly normal. -/
theorem perfectlyNormalSpace_of_isCosmicSpace (h : IsCosmicSpace X) : PerfectlyNormalSpace X :=
  have := h.1
  have := hereditarilyLindelofSpace_of_isCosmicSpace h
  perfectlyNormalSpace_of_hereditarilyLindelof

/-- A cosmic space is completely normal. -/
theorem completelyNormalSpace_of_isCosmicSpace (h : IsCosmicSpace X) : CompletelyNormalSpace X :=
  have := perfectlyNormalSpace_of_isCosmicSpace h
  inferInstance

/-- A cosmic space is Lindelöf. -/
theorem lindelofSpace_of_isCosmicSpace (h : IsCosmicSpace X) : LindelofSpace X :=
  have := hereditarilyLindelofSpace_of_isCosmicSpace h
  inferInstance

/-- The traces of a network on a subspace form a network of the subspace. -/
theorem isNetwork_preimage_val {𝒩 : Set (Set X)} (h𝒩 : IsNetwork 𝒩) (S : Set X) :
    IsNetwork ((fun N ↦ (Subtype.val ⁻¹' N : Set S)) '' 𝒩) := by
  intro U hU x hx
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨N, hN, hxN, hNU⟩ := h𝒩 U' hU' x hx
  exact ⟨_, mem_image_of_mem _ hN, hxN, preimage_mono hNU⟩

/-- Every subspace of a cosmic space is cosmic. -/
theorem isCosmicSpace_subspace (h : IsCosmicSpace X) (S : Set X) : IsCosmicSpace S := by
  obtain ⟨_, _, 𝒩, h𝒩c, h𝒩⟩ := h
  exact ⟨inferInstance, inferInstance, _, h𝒩c.image _, isNetwork_preimage_val h𝒩 S⟩

/-- A second-countable space has a countable network. -/
theorem exists_countable_network_of_secondCountable [SecondCountableTopology X] :
    ∃ 𝒩 : Set (Set X), 𝒩.Countable ∧ IsNetwork 𝒩 := by
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis X
  exact ⟨b, hbc, fun U hU x hx ↦ hb.exists_subset_of_mem_open hx hU⟩

/-- A regular second-countable `T₁` space is cosmic. -/
theorem isCosmicSpace_of_secondCountable [RegularSpace X] [T1Space X]
    [SecondCountableTopology X] : IsCosmicSpace X :=
  ⟨inferInstance, inferInstance, exists_countable_network_of_secondCountable⟩

/-- The product of two spaces with countable networks has a countable network. -/
theorem exists_countable_network_prod
    (hX : ∃ 𝒩 : Set (Set X), 𝒩.Countable ∧ IsNetwork 𝒩)
    (hY : ∃ 𝒩 : Set (Set Y), 𝒩.Countable ∧ IsNetwork 𝒩) :
    ∃ 𝒩 : Set (Set (X × Y)), 𝒩.Countable ∧ IsNetwork 𝒩 := by
  obtain ⟨𝒩, h𝒩c, h𝒩⟩ := hX
  obtain ⟨ℳ, hℳc, hℳ⟩ := hY
  refine ⟨image2 (· ×ˢ ·) 𝒩 ℳ, h𝒩c.image2 hℳc _, fun U hU p hp ↦ ?_⟩
  obtain ⟨u, v, hu, hv, hpu, hpv, huv⟩ := isOpen_prod_iff.1 hU p.1 p.2 hp
  obtain ⟨N, hN, hxN, hNu⟩ := h𝒩 u hu p.1 hpu
  obtain ⟨M, hM, hyM, hMv⟩ := hℳ v hv p.2 hpv
  exact ⟨N ×ˢ M, mem_image2_of_mem hN hM, ⟨hxN, hyM⟩, (prod_mono hNu hMv).trans huv⟩

/-- The product of a cosmic space with a regular `T₁` space with a countable network is
cosmic. -/
theorem isCosmicSpace_prod (h : IsCosmicSpace X) [RegularSpace Y] [T1Space Y]
    (hY : ∃ 𝒩 : Set (Set Y), 𝒩.Countable ∧ IsNetwork 𝒩) : IsCosmicSpace (X × Y) := by
  obtain ⟨_, _, hX⟩ := h
  exact ⟨inferInstance, inferInstance, exists_countable_network_prod hX hY⟩

/-- **Cover criterion.** A regular `T₁` space covered by countably many subspaces, each with a
countable network, is cosmic. -/
theorem isCosmicSpace_of_iUnion [RegularSpace X] [T1Space X] (S : ℕ → Set X)
    (hcov : (⋃ n, S n) = univ)
    (h : ∀ n, ∃ 𝒩 : Set (Set (S n)), 𝒩.Countable ∧ IsNetwork 𝒩) : IsCosmicSpace X := by
  choose 𝒩 h𝒩c h𝒩 using h
  refine ⟨inferInstance, inferInstance, ⋃ n, (fun N ↦ (Subtype.val '' N : Set X)) '' 𝒩 n,
    countable_iUnion fun n ↦ (h𝒩c n).image _, fun U hU x _ ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hcov ▸ mem_univ x : x ∈ ⋃ n, S n)
  obtain ⟨N, hN, hxN, hNU⟩ := h𝒩 n (Subtype.val ⁻¹' U) (hU.preimage continuous_subtypeVal)
    ⟨x, hn⟩ (by simpa only [mem_preimage] using ‹x ∈ U›)
  refine ⟨Subtype.val '' N, mem_iUnion.2 ⟨n, mem_image_of_mem _ hN⟩, ⟨_, hxN, rfl⟩, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact hNU hy

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_003

-- Source: TbeOp1242/InvLimitTools.lean
section _Consolidated_004

/-!
# Covering-dimension tools in normal spaces

Auxiliary lemmas about finite covers of a normal space, used to bound the covering dimension
of a supremum of topologies (`InvLimit.lean`).

* `coveringDimLe_shrink_of_coveringDimLe`: the refinement form of covering dimension
  (`OpenProblems.CoveringDimLe`) implies the shrinking form (`TopologyByExample.CoveringDimLe`), by
  grouping the members of a refinement along a choice of containing member.
* `exists_open_swelling`: finitely many closed sets inside given open sets have open
  swellings whose closures still lie in the open sets and have the same nerve; in particular
  the order is preserved (`exists_open_swelling_order`).
* `exists_closed_shrink_rel`: for a closed set `R` of a normal space of dimension at most `n`,
  every finite open cover of `R` has a closed refinement inside `R` of order at most `n + 1`,
  with the same index set.
* `exists_closed_extension`: the extension lemma. Given closed `T ⊆ R` and closed sets `H i`
  of order at most `n + 1` covering `T`, with `H i ⊆ U i`, there are closed `F i ⊆ R ∩ U i`
  covering `R`, of order at most `n + 1`, such that at every point of `T` the family
  `H i ∪ F i` still has order at most `n + 1`.

These are standard facts of dimension theory; the proofs are our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u

section Tools

variable {Y : Type u} [TopologicalSpace Y]

/-- The refinement form of covering dimension implies the shrinking form. -/
theorem coveringDimLe_shrink_of_coveringDimLe {n : ℕ}
    (h : OpenProblems.CoveringDimLe n Y) : TopologyByExample.CoveringDimLe Y n := by
  intro k U hUo hUcov
  obtain ⟨m, V, hV, hVcov, hord⟩ := h k U hUo hUcov
  choose hVo c hc using hV
  refine ⟨fun i ↦ ⋃ (j : Fin m) (_ : c j = i), V j, fun i ↦ ?_, fun i ↦ ?_, ?_, fun x ↦ ?_⟩
  · exact isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hVo j
  · refine iUnion_subset fun j ↦ iUnion_subset fun hj ↦ ?_
    exact hj ▸ hc j
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hVcov ▸ mem_univ x)
    exact mem_iUnion.2 ⟨c j, mem_iUnion₂.2 ⟨j, rfl, hj⟩⟩
  · have hsub : {i : Fin k | x ∈ ⋃ (j : Fin m) (_ : c j = i), V j} ⊆
        c '' {j : Fin m | x ∈ V j} := by
      intro i hi
      obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 hi
      exact ⟨j, hxj, hj⟩
    exact (ncard_le_ncard hsub (toFinite _)).trans ((ncard_image_le (toFinite _)).trans (hord x))

/-- The shrinking form of covering dimension implies the refinement form. -/
theorem coveringDimLe_of_coveringDimLe_shrink {n : ℕ}
    (h : TopologyByExample.CoveringDimLe Y n) : OpenProblems.CoveringDimLe n Y := by
  intro k U hUo hUcov
  obtain ⟨V, hVo, hVU, hVcov, hord⟩ := h k U hUo hUcov
  exact ⟨k, V, fun j ↦ ⟨hVo j, j, hVU j⟩, hVcov, hord⟩

omit [TopologicalSpace Y] in
/-- Order transfer: if every set of indices whose `A`-sets meet also has meeting `B`-sets
(equivalently, the nerve of `B` is contained in that of `A`), then the order of `B` is bounded
by that of `A`. -/
theorem order_le_of_nerve {k N : ℕ} {A B : Fin k → Set Y}
    (hAB : ∀ J : Finset (Fin k), (⋂ j ∈ J, A j) = ∅ → (⋂ j ∈ J, B j) = ∅)
    (hA : ∀ x, {i : Fin k | x ∈ A i}.ncard ≤ N) (x : Y) :
    {i : Fin k | x ∈ B i}.ncard ≤ N := by
  classical
  let J : Finset (Fin k) := Finset.univ.filter fun i ↦ x ∈ B i
  have hne : (⋂ j ∈ J, A j).Nonempty := by
    by_contra hempty
    have h0 := hAB J (not_nonempty_iff_eq_empty.1 hempty)
    have hx : x ∈ ⋂ j ∈ J, B j := mem_iInter₂.2 fun j hj ↦ (Finset.mem_filter.1 hj).2
    rw [h0] at hx
    exact hx
  obtain ⟨y, hy⟩ := hne
  have hsub : {i : Fin k | x ∈ B i} ⊆ {i : Fin k | y ∈ A i} := by
    intro i hi
    exact mem_iInter₂.1 hy i (Finset.mem_filter.2 ⟨Finset.mem_univ _, hi⟩)
  exact (ncard_le_ncard hsub (toFinite _)).trans (hA y)

/-- Nerve-preserving swelling, inductive form: the sets indexed by `D` can be enlarged to
closed neighbourhoods, inside the given open sets, without creating new intersections. -/
theorem exists_swelling_aux [NormalSpace Y] {k : ℕ} (H U : Fin k → Set Y)
    (hH : ∀ i, IsClosed (H i)) (hU : ∀ i, IsOpen (U i)) (hHU : ∀ i, H i ⊆ U i)
    (D : Finset (Fin k)) :
    ∃ E : Fin k → Set Y, (∀ i, IsClosed (E i)) ∧ (∀ i, H i ⊆ E i) ∧ (∀ i, E i ⊆ U i) ∧
      (∀ i ∈ D, H i ⊆ interior (E i)) ∧
      ∀ J : Finset (Fin k), (⋂ j ∈ J, H j) = ∅ → (⋂ j ∈ J, E j) = ∅ := by
  classical
  induction D using Finset.induction_on with
  | empty =>
    exact ⟨H, hH, fun _ ↦ Subset.rfl, hHU, fun _ h ↦ absurd h (Finset.notMem_empty _),
      fun _ h ↦ h⟩
  | insert a D haD ih =>
    obtain ⟨E, hEc, hHE, hEU, hEint, hEn⟩ := ih
    let A : Set Y := ⋃ (J : Finset (Fin k)) (_ : a ∈ J ∧ (⋂ j ∈ J, H j) = ∅),
      ⋂ j ∈ J.erase a, E j
    have hAc : IsClosed A :=
      isClosed_iUnion_of_finite fun J ↦ isClosed_iUnion_of_finite fun _ ↦
        isClosed_biInter fun j _ ↦ hEc j
    have hHA : H a ⊆ (U a ∩ Aᶜ) := by
      intro y hy
      refine ⟨hHU a hy, fun hyA ↦ ?_⟩
      obtain ⟨J, ⟨haJ, hJ⟩, hyJ⟩ := mem_iUnion₂.1 hyA
      have hyE : y ∈ ⋂ j ∈ J, E j := by
        refine mem_iInter₂.2 fun j hj ↦ ?_
        by_cases hja : j = a
        · exact hja ▸ hHE a hy
        · exact mem_iInter₂.1 hyJ j (Finset.mem_erase.2 ⟨hja, hj⟩)
      rw [hEn J hJ] at hyE
      exact hyE
    obtain ⟨G, hGo, hHG, hGcl⟩ :=
      normal_exists_closure_subset (hH a) ((hU a).inter hAc.isOpen_compl) hHA
    refine ⟨Function.update E a (closure G), fun i ↦ ?_, fun i ↦ ?_, fun i ↦ ?_, ?_, ?_⟩
    · by_cases hi : i = a
      · subst hi; simp only [Function.update_self, isClosed_closure]
      · simp only [ne_eq, hi, not_false_eq_true, Function.update_of_ne, hEc i]
    · by_cases hi : i = a
      · subst hi; simpa only [Function.update_self] using hHG.trans subset_closure
      · simp only [ne_eq, hi, not_false_eq_true, Function.update_of_ne, hHE i]
    · by_cases hi : i = a
      · subst hi; simpa only [Function.update_self] using hGcl.trans inter_subset_left
      · simp only [ne_eq, hi, not_false_eq_true, Function.update_of_ne, hEU i]
    · intro i hi
      by_cases hia : i = a
      · subst hia
        simp only [Function.update_self]
        exact hHG.trans (hGo.subset_interior_iff.2 subset_closure)
      · simp only [Function.update_of_ne hia]
        exact hEint i ((Finset.mem_insert.1 hi).resolve_left hia)
    · intro J hJ
      by_cases haJ : a ∈ J
      · refine eq_empty_of_forall_notMem fun y hy ↦ ?_
        have hya : y ∈ closure G := by
          simpa only [Function.update_self] using mem_iInter₂.1 hy a haJ
        have hyA : y ∈ A := by
          refine mem_iUnion₂.2 ⟨J, ⟨haJ, hJ⟩, mem_iInter₂.2 fun j hj ↦ ?_⟩
          have hja := (Finset.mem_erase.1 hj).1
          simpa only [Function.update_of_ne hja] using mem_iInter₂.1 hy j (Finset.mem_erase.1 hj).2
        exact (hGcl hya).2 hyA
      · have heq : (⋂ j ∈ J, Function.update E a (closure G) j) = ⋂ j ∈ J, E j := by
          refine iInter₂_congr fun j hj ↦ ?_
          have hja : j ≠ a := fun h ↦ haJ (h ▸ hj)
          simp only [Function.update_of_ne hja]
        rw [heq]
        exact hEn J hJ

/-- Nerve-preserving open swelling of finitely many closed sets in a normal space. -/
theorem exists_open_swelling [NormalSpace Y] {k : ℕ} (H U : Fin k → Set Y)
    (hH : ∀ i, IsClosed (H i)) (hU : ∀ i, IsOpen (U i)) (hHU : ∀ i, H i ⊆ U i) :
    ∃ G : Fin k → Set Y, (∀ i, IsOpen (G i)) ∧ (∀ i, H i ⊆ G i) ∧
      (∀ i, closure (G i) ⊆ U i) ∧
      ∀ J : Finset (Fin k), (⋂ j ∈ J, H j) = ∅ → (⋂ j ∈ J, closure (G j)) = ∅ := by
  obtain ⟨E, hEc, -, hEU, hEint, hEn⟩ := exists_swelling_aux H U hH hU hHU Finset.univ
  have hcl : ∀ i, closure (interior (E i)) ⊆ E i := fun i ↦
    (closure_mono interior_subset).trans (hEc i).closure_subset
  refine ⟨fun i ↦ interior (E i), fun _ ↦ isOpen_interior,
    fun i ↦ hEint i (Finset.mem_univ i), fun i ↦ (hcl i).trans (hEU i), fun J hJ ↦ ?_⟩
  exact eq_empty_of_subset (iInter₂_mono fun j _ ↦ hcl j) (hEn J hJ)

/-- Order-preserving open swelling of finitely many closed sets in a normal space. -/
theorem exists_open_swelling_order [NormalSpace Y] {k N : ℕ} (H U : Fin k → Set Y)
    (hH : ∀ i, IsClosed (H i)) (hU : ∀ i, IsOpen (U i)) (hHU : ∀ i, H i ⊆ U i)
    (hord : ∀ x, {i : Fin k | x ∈ H i}.ncard ≤ N) :
    ∃ G : Fin k → Set Y, (∀ i, IsOpen (G i)) ∧ (∀ i, H i ⊆ G i) ∧
      (∀ i, closure (G i) ⊆ U i) ∧ ∀ x, {i : Fin k | x ∈ closure (G i)}.ncard ≤ N := by
  obtain ⟨G, hGo, hHG, hGU, hn⟩ := exists_open_swelling H U hH hU hHU
  exact ⟨G, hGo, hHG, hGU, order_le_of_nerve hn hord⟩

/-- Relative closed shrinking: in a normal space of covering dimension at most `n`, a finite
open cover of a closed set `R` has a closed refinement inside `R`, with the same index set,
of order at most `n + 1`. -/
theorem exists_closed_shrink_rel [NormalSpace Y] {n : ℕ}
    (hdim : TopologyByExample.CoveringDimLe Y n)
    {R : Set Y} (hR : IsClosed R) {k : ℕ} (W : Fin k → Set Y) (hW : ∀ i, IsOpen (W i))
    (hRW : R ⊆ ⋃ i, W i) :
    ∃ S : Fin k → Set Y, (∀ i, IsClosed (S i)) ∧ (∀ i, S i ⊆ R ∩ W i) ∧ R ⊆ (⋃ i, S i) ∧
      ∀ x, {i : Fin k | x ∈ S i}.ncard ≤ n + 1 := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · refine ⟨fun _ ↦ ∅, fun _ ↦ isClosed_empty, fun _ ↦ empty_subset _, ?_, fun x ↦ by simp⟩
    intro x hx
    simpa only [iUnion_of_empty, mem_empty_iff_false] using hRW hx
  · have hcov : (⋃ i, (W i ∪ Rᶜ)) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x ∈ R
      · obtain ⟨i, hi⟩ := mem_iUnion.1 (hRW hx)
        exact mem_iUnion.2 ⟨i, Or.inl hi⟩
      · exact mem_iUnion.2 ⟨⟨0, hk⟩, Or.inr hx⟩
    obtain ⟨V, hVo, hVW, hVcov, hord⟩ :=
      hdim k (fun i ↦ W i ∪ Rᶜ) (fun i ↦ (hW i).union hR.isOpen_compl) hcov
    obtain ⟨v, hvcov, hvc, hvV⟩ :=
      exists_iUnion_eq_closed_subset hVo (fun x ↦ toFinite _) hVcov
    refine ⟨fun i ↦ v i ∩ R, fun i ↦ (hvc i).inter hR, fun i ↦ ?_, ?_, fun x ↦ ?_⟩
    · intro x hx
      refine ⟨hx.2, ?_⟩
      rcases hVW i (hvV i hx.1) with h | h
      · exact h
      · exact absurd hx.2 h
    · intro x hx
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hvcov ▸ mem_univ x)
      exact mem_iUnion.2 ⟨i, hi, hx⟩
    · refine (ncard_le_ncard ?_ (toFinite _)).trans (hord x)
      intro i hi
      exact hvV i hi.1

/-- The extension lemma. In a normal space of covering dimension at most `n`, let `T ⊆ R` be
closed, `U` a finite open cover of `R`, and `H i ⊆ T ∩ U i` closed sets of order at most
`n + 1` covering `T`. Then there are closed sets `F i ⊆ R ∩ U i` covering `R`, of order at
most `n + 1`, such that at each point of `T` the family `H i ∪ F i` has order at most
`n + 1`. -/
theorem exists_closed_extension [NormalSpace Y] {n : ℕ}
    (hdim : TopologyByExample.CoveringDimLe Y n)
    {R T : Set Y} (hR : IsClosed R) (hT : IsClosed T) (hTR : T ⊆ R) {k : ℕ}
    (U H : Fin k → Set Y) (hU : ∀ i, IsOpen (U i)) (hRU : R ⊆ ⋃ i, U i)
    (hH : ∀ i, IsClosed (H i)) (hHT : ∀ i, H i ⊆ T) (hHU : ∀ i, H i ⊆ U i)
    (hTH : T ⊆ ⋃ i, H i) (hHord : ∀ x, {i : Fin k | x ∈ H i}.ncard ≤ n + 1) :
    ∃ F : Fin k → Set Y, (∀ i, IsClosed (F i)) ∧ (∀ i, F i ⊆ R ∩ U i) ∧ R ⊆ (⋃ i, F i) ∧
      (∀ x, {i : Fin k | x ∈ F i}.ncard ≤ n + 1) ∧
      ∀ x ∈ T, {i : Fin k | x ∈ H i ∨ x ∈ F i}.ncard ≤ n + 1 := by
  obtain ⟨G, hGo, hHG, hGU, hGord⟩ := exists_open_swelling_order H U hH hU hHU hHord
  have hW : ∀ i, IsOpen ((U i ∩ Tᶜ) ∪ G i) := fun i ↦
    ((hU i).inter hT.isOpen_compl).union (hGo i)
  have hRW : R ⊆ ⋃ i, ((U i ∩ Tᶜ) ∪ G i) := by
    intro x hx
    by_cases hxT : x ∈ T
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hTH hxT)
      exact mem_iUnion.2 ⟨i, Or.inr (hHG i hi)⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hRU hx)
      exact mem_iUnion.2 ⟨i, Or.inl ⟨hi, hxT⟩⟩
  obtain ⟨S, hSc, hSRW, hScov, hSord⟩ := exists_closed_shrink_rel hdim hR _ hW hRW
  -- at a point of `T`, both `H` and `S` lie inside the closures of the swellings
  have hT_sub : ∀ x ∈ T, {i : Fin k | x ∈ H i ∨ x ∈ S i ∪ H i} ⊆
      {i : Fin k | x ∈ closure (G i)} := by
    intro x hxT i hi
    have hG : x ∈ G i := by
      rcases hi with h | h | h
      · exact hHG i h
      · rcases (hSRW i h).2 with h' | h'
        · exact absurd hxT h'.2
        · exact h'
      · exact hHG i h
    exact subset_closure hG
  refine ⟨fun i ↦ S i ∪ H i, fun i ↦ (hSc i).union (hH i), fun i ↦ ?_, ?_, fun x ↦ ?_,
    fun x hx ↦ (ncard_le_ncard (hT_sub x hx) (toFinite _)).trans (hGord x)⟩
  · refine union_subset (fun x hx ↦ ⟨(hSRW i hx).1, ?_⟩) fun x hx ↦ ⟨hTR (hHT i hx), hHU i hx⟩
    rcases (hSRW i hx).2 with h | h
    · exact h.1
    · exact hGU i (subset_closure h)
  · exact hScov.trans (iUnion_mono fun i ↦ subset_union_left)
  · by_cases hxT : x ∈ T
    · refine (ncard_le_ncard ?_ (toFinite _)).trans (hGord x)
      exact fun i hi ↦ hT_sub x hxT (Or.inr hi)
    · refine (ncard_le_ncard ?_ (toFinite _)).trans (hSord x)
      intro i hi
      rcases hi with h | h
      · exact h
      · exact absurd (hHT i h) hxT

end Tools

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_004

-- Source: TbeOp1242/ThmOne/Essential.lean
section _Consolidated_005

/-!
# Item (v) of Charalambous's Theorem 1, abstractly

This file proves the essential-dimension part, item (v), of Theorem 1 of M. G. Charalambous,
*Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76 (pp. 73–74), in an
abstract form: `X` is any topological space (in the application, the plane with a topology `τ`
finer than the euclidean one), `g : X → ℝ` a function, `D ⊆ E` sets with `D` countable, and
`T ⊆ X × [0, 1]` a closed set made of the vertical segments `{y} × [l y, r y]` over the points of
`D` together with points of the graph of `g` over `E`. Each point `y ∈ D` carries a sequence
`seq y` in `D` converging to `y` whose even terms carry the upper half `[g y, r y]` of the segment
of `y` and whose odd terms carry the lower half `[l y, g y]`. If `X × ℝ` is completely normal and
every countable nonempty closed subset of `X` has an isolated point, then `E` with the topology
generated by that of `X` and by `g` does not have large inductive dimension `0`
(`not_largeInductiveDimLe_zero`).

The argument follows the paper. Supposing the contrary, we find disjoint open sets `U, V` of
`X × ℝ` covering the graph `Γ` of `g` over `E` with `(d, g d) ∈ U` and `(d, r d) ∈ V`; the set
`B` of points `y ∈ D` whose segment has an endpoint in the member of `{U, V}` not containing
`(y, g y)` lies in the projection of the closed set `T ∖ (U ∪ V)`, which is closed and countable,
so `closure B` has an isolated point `b ∈ B`; the even or odd tail of `seq b` then produces
points of `B` arbitrarily close to `b`. Departures from the paper: the paper assumes `X` (hence
`X × [0,1]`) perfectly normal; we only use complete normality of `X × ℝ`, to separate the clopen
piece `G` of `Γ` containing `(d, g d)` (chosen inside `g < c` with `g d < c < r d`) from
`(Γ ∖ G) ∪ {(d, r d)}`, two separated sets; this choice of `G` is our own detail, which the paper
leaves implicit. We also record the closed-projection lemma `isClosed_image_fst_of_subset_prod`
(the projection `X × ℝ → X` is closed on sets with compact vertical extent).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

section ClosedProjection

variable {X : Type*} [TopologicalSpace X]

/-- The first projection maps a closed subset of `X × ℝ` lying over a compact set of `ℝ` onto a
closed subset of `X` (tube lemma). -/
theorem isClosed_image_fst_of_subset_prod {A : Set (X × ℝ)} {K : Set ℝ} (hK : IsCompact K)
    (hA : IsClosed A) (hAK : A ⊆ univ ×ˢ K) : IsClosed (Prod.fst '' A) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro z hz
  have hsub : ({z} : Set X) ×ˢ K ⊆ Aᶜ := by
    rintro ⟨w, s⟩ ⟨hw, -⟩ hws
    rw [mem_singleton_iff] at hw
    subst hw
    exact hz ⟨(w, s), hws, rfl⟩
  obtain ⟨u, v, hu, -, hzu, hKv, huv⟩ :=
    generalized_tube_lemma isCompact_singleton hK hA.isOpen_compl hsub
  refine ⟨u, ?_, hu, hzu rfl⟩
  rintro w hwu ⟨⟨w', s⟩, hws, rfl⟩
  exact huv ⟨hwu, hKv (hAK hws).2⟩ hws

end ClosedProjection

section Essential

variable {X : Type*} [TopologicalSpace X]

/-- The map `x ↦ (x, g x)` from `E` (with the topology generated by `X` and `g`) into `X × ℝ`
is inducing. -/
theorem isInducing_graph_map (E : Set X) (g : X → ℝ) :
    @Topology.IsInducing E (X × ℝ)
      (@instTopologicalSpaceSubtype X (· ∈ E)
        (‹TopologicalSpace X› ⊓ TopologicalSpace.induced g inferInstance)) _
      (fun x => (x.val, g x.val)) := by
  rw [@Topology.isInducing_iff]
  change TopologicalSpace.induced Subtype.val
      (‹TopologicalSpace X› ⊓ TopologicalSpace.induced g inferInstance) =
    TopologicalSpace.induced _ (TopologicalSpace.induced Prod.fst _ ⊓
      TopologicalSpace.induced Prod.snd _)
  rw [induced_inf, induced_inf, induced_compose, induced_compose, induced_compose]
  rfl

/-- If the plane-like space `X` satisfies the hypotheses of item (v) of Charalambous's
Theorem 1 (complete normality of `X × ℝ`, convergence of the attached sequences, and isolated
points in countable closed sets), then `E` with the topology generated by `X` and `g` does not
have large inductive dimension `0`. -/
theorem not_largeInductiveDimLe_zero [CompletelyNormalSpace (X × ℝ)]
    (D E : Set X) (g : X → ℝ) (T : Set (X × ℝ)) (l r : X → ℝ) (seq : X → ℕ → X)
    (hD : D.Countable) (hDE : D ⊆ E)
    (hT : IsClosed T) (hT01 : T ⊆ univ ×ˢ Icc 0 1)
    (hTmem : ∀ p ∈ T, p.1 ∈ D ∨ (p.1 ∈ E ∧ p.2 = g p.1))
    (hseg : ∀ y ∈ D, {y} ×ˢ Icc (l y) (r y) ⊆ T)
    (hlg : ∀ y ∈ D, l y ≤ g y) (hgr : ∀ y ∈ D, g y ≤ r y)
    (hseqD : ∀ y ∈ D, ∀ n, seq y n ∈ D) (hseqne : ∀ y ∈ D, ∀ n, seq y n ≠ y)
    (hseq_even : ∀ y ∈ D, ∀ n, l (seq y (2 * n)) = g y ∧ r (seq y (2 * n)) = r y)
    (hseq_odd : ∀ y ∈ D, ∀ n, l (seq y (2 * n + 1)) = l y ∧ r (seq y (2 * n + 1)) = g y)
    (hα : ∀ y ∈ D, Tendsto (seq y) atTop (𝓝 y))
    (hβ : ∀ S : Set X, S.Countable → S.Nonempty → IsClosed S →
      ∃ x ∈ S, ∃ U : Set X, IsOpen U ∧ U ∩ S = {x})
    (d : X) (hd : d ∈ D) (hdr : g d < r d) :
    ¬ @TopologyByExample.OpenProblems.LargeInductiveDimLe 0 E
      (@instTopologicalSpaceSubtype X (· ∈ E)
        (‹TopologicalSpace X› ⊓ TopologicalSpace.induced g inferInstance)) := by
  let tE : TopologicalSpace E := @instTopologicalSpaceSubtype X (· ∈ E)
    (‹TopologicalSpace X› ⊓ TopologicalSpace.induced g inferInstance)
  intro hInd
  set ι : E → X × ℝ := fun x => (x.val, g x.val) with hι
  have hιi : Topology.IsInducing ι := isInducing_graph_map E g
  have hιc : Continuous ι := hιi.continuous
  have hgc : Continuous fun x : E => g x.val := continuous_snd.comp hιc
  set c : ℝ := (g d + r d) / 2 with hc
  have hdc : g d < c := by rw [hc]; linarith
  have hcr : c < r d := by rw [hc]; linarith
  set d' : E := ⟨d, hDE hd⟩
  -- a clopen piece of `E` containing `d` inside `g < c`
  obtain ⟨V, hVo, hFV, hVU, hVfr⟩ := hInd (closure {d'}) {x | g x.val < c} isClosed_closure
    (isOpen_lt hgc continuous_const) (by
      refine (closure_minimal (t := {x : E | g x.val ≤ g d}) ?_
        (isClosed_le hgc continuous_const)).trans ?_
      · intro x hx
        rw [mem_singleton_iff] at hx
        rw [hx]
        exact le_refl (g d)
      · intro x hx
        exact lt_of_le_of_lt hx hdc)
  have hVc : IsClosed V := by
    rw [hVo.frontier_eq, sdiff_eq_empty] at hVfr
    exact closure_subset_iff_isClosed.1 hVfr
  have hd'V : d' ∈ V := hFV (subset_closure rfl)
  -- the two separated sets
  set s : Set (X × ℝ) := ι '' V with hs
  set t : Set (X × ℝ) := ι '' Vᶜ ∪ {(d, r d)} with ht
  have hs_le : s ⊆ {q | q.2 ≤ c} := by
    rintro _ ⟨x, hx, rfl⟩
    exact le_of_lt (show g x.val < c from hVU hx)
  have h1 : Disjoint (closure s) t := by
    rw [Set.disjoint_left]
    intro q hq hqt
    rcases hqt with ⟨x, hx, rfl⟩ | hq'
    · have : x ∈ closure V := by
        rw [hιi.closure_eq_preimage_closure_image]
        exact hq
      exact hx (hVc.closure_subset this)
    · rw [mem_singleton_iff] at hq'
      subst hq'
      have := closure_minimal hs_le (isClosed_le continuous_snd continuous_const) hq
      exact absurd this (not_le.2 hcr)
  have h2 : Disjoint s (closure t) := by
    rw [Set.disjoint_left]
    rintro _ ⟨x, hx, rfl⟩ hq
    rw [ht, closure_union] at hq
    rcases hq with hq | hq
    · have : x ∈ closure Vᶜ := by
        rw [hιi.closure_eq_preimage_closure_image]
        exact hq
      exact (hVo.isClosed_compl.closure_subset this) hx
    · have hsnd := closure_minimal (s := {((d, r d) : X × ℝ)}) (t := {q | q.2 = r d})
        (by intro q hq; rw [mem_singleton_iff] at hq; subst hq; rfl)
        (isClosed_eq continuous_snd continuous_const) hq
      have hlt : g x.val < c := hVU hx
      change g x.val = r d at hsnd
      linarith
  obtain ⟨Uo, Vo, hUo, hVo', hsU, htV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal h1 h2)
  have hΓ : ∀ x : E, ι x ∈ Uo ∪ Vo := by
    intro x
    by_cases hx : x ∈ V
    · exact Or.inl (hsU ⟨x, hx, rfl⟩)
    · exact Or.inr (htV (Or.inl ⟨x, hx, rfl⟩))
  have hΓD : ∀ y ∈ D, (y, g y) ∈ Uo ∪ Vo := fun y hy => hΓ ⟨y, hDE hy⟩
  -- the closed set `A` and its projection
  set A : Set (X × ℝ) := T ∩ (Uo ∪ Vo)ᶜ with hA
  have hAc : IsClosed A := hT.inter (hUo.union hVo').isClosed_compl
  have hAD : Prod.fst '' A ⊆ D := by
    rintro _ ⟨⟨z, w⟩, ⟨hzT, hzUV⟩, rfl⟩
    rcases hTmem _ hzT with hz | ⟨hzE, hw⟩
    · exact hz
    · exfalso
      apply hzUV
      have : ((z, w) : X × ℝ) = ι ⟨z, hzE⟩ := by
        simp only [hι, Prod.mk.injEq, true_and]
        exact hw
      rw [this]
      exact hΓ _
  have hAcl : IsClosed (Prod.fst '' A) :=
    isClosed_image_fst_of_subset_prod isCompact_Icc hAc (inter_subset_left.trans hT01)
  -- the set `B`
  set B : Set X := {y | y ∈ D ∧ (((y, g y) ∈ Uo ∧ ((y, l y) ∈ Vo ∨ (y, r y) ∈ Vo)) ∨
      ((y, g y) ∈ Vo ∧ ((y, l y) ∈ Uo ∨ (y, r y) ∈ Uo)))} with hB
  have hdB : d ∈ B := by
    refine ⟨hd, Or.inl ⟨hsU ⟨d', hd'V, rfl⟩, Or.inr (htV (Or.inr rfl))⟩⟩
  have hBA : B ⊆ Prod.fst '' A := by
    rintro y ⟨hyD, hy⟩
    set seg : Set (X × ℝ) := (fun s : ℝ => (y, s)) '' Icc (l y) (r y) with hseg_def
    have hsegc : IsPreconnected seg :=
      isPreconnected_Icc.image _ (Continuous.continuousOn (by fun_prop))
    have hsegT : seg ⊆ T := by
      rintro _ ⟨s, hs, rfl⟩
      exact hseg y hyD ⟨rfl, hs⟩
    have hmid : (y, g y) ∈ seg := ⟨g y, ⟨hlg y hyD, hgr y hyD⟩, rfl⟩
    have hl : (y, l y) ∈ seg := ⟨l y, ⟨le_rfl, (hlg y hyD).trans (hgr y hyD)⟩, rfl⟩
    have hr : (y, r y) ∈ seg := ⟨r y, ⟨(hlg y hyD).trans (hgr y hyD), le_rfl⟩, rfl⟩
    by_contra hnot
    have hsegUV : seg ⊆ Uo ∪ Vo := by
      intro q hq
      by_contra hq'
      exact hnot ⟨q, ⟨hsegT hq, hq'⟩, by obtain ⟨s, -, rfl⟩ := hq; rfl⟩
    have key : ∀ p q : X × ℝ, p ∈ seg → q ∈ seg → p ∈ Uo → q ∈ Vo → False := by
      intro p q hp hq hpU hqV
      have hsub := hsegc.subset_left_of_subset_union hUo hVo' hUV hsegUV ⟨p, hp, hpU⟩
      exact Set.disjoint_left.1 hUV (hsub hq) hqV
    rcases hy with ⟨h1, h2 | h2⟩ | ⟨h1, h2 | h2⟩
    · exact key _ _ hmid hl h1 h2
    · exact key _ _ hmid hr h1 h2
    · exact key _ _ hl hmid h2 h1
    · exact key _ _ hr hmid h2 h1
  -- an isolated point of `closure B`
  have hBcl : closure B ⊆ D := (closure_minimal hBA hAcl).trans hAD
  obtain ⟨x, hxS, W, hWo, hWS⟩ := hβ (closure B) (hD.mono hBcl) ⟨d, subset_closure hdB⟩
    isClosed_closure
  have hxW : x ∈ W := (hWS.symm ▸ mem_singleton x : x ∈ W ∩ closure B).1
  obtain ⟨b, hbW, hbB⟩ := mem_closure_iff.1 hxS W hWo hxW
  have hWB : ∀ b' ∈ W, b' ∈ B → b' = b := by
    intro b' hb'W hb'B
    have e1 : b' ∈ W ∩ closure B := ⟨hb'W, subset_closure hb'B⟩
    have e2 : b ∈ W ∩ closure B := ⟨hbW, subset_closure hbB⟩
    rw [hWS] at e1 e2
    exact e1.trans e2.symm
  have hbD : b ∈ D := hbB.1
  -- the key step, symmetric in the roles of `Uo` and `Vo`
  have h2n : Tendsto (fun n : ℕ => 2 * n) atTop atTop :=
    tendsto_atTop_atTop.2 fun k => ⟨k, fun n hn => by omega⟩
  have h2n1 : Tendsto (fun n : ℕ => 2 * n + 1) atTop atTop :=
    tendsto_atTop_atTop.2 fun k => ⟨k, fun n hn => by omega⟩
  have key : ∀ O₁ O₂ : Set (X × ℝ), IsOpen O₁ → IsOpen O₂ →
      (∀ y ∈ D, (y, g y) ∈ O₁ → ((y, l y) ∈ O₂ ∨ (y, r y) ∈ O₂) → y ∈ B) →
      (∀ y ∈ D, (y, g y) ∈ O₂ → ((y, l y) ∈ O₁ ∨ (y, r y) ∈ O₁) → y ∈ B) →
      (∀ y ∈ D, (y, g y) ∈ O₁ ∨ (y, g y) ∈ O₂) →
      (b, g b) ∈ O₁ → ((b, l b) ∈ O₂ ∨ (b, r b) ∈ O₂) → False := by
    intro O₁ O₂ hO₁ hO₂ hB₁ hB₂ hcov hb1 hb2
    rcases hb2 with hb2 | hb2
    · -- odd terms: segments `[l b, g b]`
      set y : ℕ → X := fun n => seq b (2 * n + 1) with hy
      have hyt : Tendsto y atTop (𝓝 b) := (hα b hbD).comp h2n1
      have e1 : ∀ᶠ n in atTop, (y n, l (y n)) ∈ O₂ := by
        have : Tendsto (fun n => (y n, l b)) atTop (𝓝 (b, l b)) :=
          hyt.prodMk_nhds tendsto_const_nhds
        filter_upwards [this (hO₂.mem_nhds hb2)] with n hn
        rwa [(hseq_odd b hbD n).1]
      have e2 : ∀ᶠ n in atTop, (y n, r (y n)) ∈ O₁ := by
        have : Tendsto (fun n => (y n, g b)) atTop (𝓝 (b, g b)) :=
          hyt.prodMk_nhds tendsto_const_nhds
        filter_upwards [this (hO₁.mem_nhds hb1)] with n hn
        rwa [(hseq_odd b hbD n).2]
      obtain ⟨n, hn1, hn2, hn3⟩ := (e1.and (e2.and (hyt (hWo.mem_nhds hbW)))).exists
      have hynD : y n ∈ D := hseqD b hbD _
      have hynB : y n ∈ B := by
        rcases hcov _ hynD with h | h
        · exact hB₁ _ hynD h (Or.inl hn1)
        · exact hB₂ _ hynD h (Or.inr hn2)
      exact hseqne b hbD _ (hWB _ hn3 hynB)
    · -- even terms: segments `[g b, r b]`
      set y : ℕ → X := fun n => seq b (2 * n) with hy
      have hyt : Tendsto y atTop (𝓝 b) := (hα b hbD).comp h2n
      have e1 : ∀ᶠ n in atTop, (y n, r (y n)) ∈ O₂ := by
        have : Tendsto (fun n => (y n, r b)) atTop (𝓝 (b, r b)) :=
          hyt.prodMk_nhds tendsto_const_nhds
        filter_upwards [this (hO₂.mem_nhds hb2)] with n hn
        rwa [(hseq_even b hbD n).2]
      have e2 : ∀ᶠ n in atTop, (y n, l (y n)) ∈ O₁ := by
        have : Tendsto (fun n => (y n, g b)) atTop (𝓝 (b, g b)) :=
          hyt.prodMk_nhds tendsto_const_nhds
        filter_upwards [this (hO₁.mem_nhds hb1)] with n hn
        rwa [(hseq_even b hbD n).1]
      obtain ⟨n, hn1, hn2, hn3⟩ := (e1.and (e2.and (hyt (hWo.mem_nhds hbW)))).exists
      have hynD : y n ∈ D := hseqD b hbD _
      have hynB : y n ∈ B := by
        rcases hcov _ hynD with h | h
        · exact hB₁ _ hynD h (Or.inr hn1)
        · exact hB₂ _ hynD h (Or.inl hn2)
      exact hseqne b hbD _ (hWB _ hn3 hynB)
  have hBU : ∀ y ∈ D, (y, g y) ∈ Uo → ((y, l y) ∈ Vo ∨ (y, r y) ∈ Vo) → y ∈ B :=
    fun y hy h1 h2 => ⟨hy, Or.inl ⟨h1, h2⟩⟩
  have hBV : ∀ y ∈ D, (y, g y) ∈ Vo → ((y, l y) ∈ Uo ∨ (y, r y) ∈ Uo) → y ∈ B :=
    fun y hy h1 h2 => ⟨hy, Or.inr ⟨h1, h2⟩⟩
  rcases hbB.2 with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact key Uo Vo hUo hVo' hBU hBV hΓD h1 h2
  · exact key Vo Uo hVo' hUo hBV hBU (fun y hy => (hΓD y hy).symm) h1 h2

end Essential

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_005

-- Source: TbeOp1242/Family.lean
section _Consolidated_006

/-!
# The family of topologies of Charalambous's construction

Given an indexed family of proper continua `K α`, annulus systems `a α` and outputs
`data α : ThmOneData (K α) C (a α)` of Theorem 1, we define the topologies
`σ α = graphTop (data α).g` and, for `J : Set ι`, the topology `tauJ data J` generated by the
euclidean topology and all `σ α` with `α ∈ J` (the paper's `sup {σ_α : α ∈ J}`). The paper's
`τ` is `tauJ data univ` and its `τ_α` is `tauJ data {α}ᶜ`.

`FamilyHyp` records the hypotheses on the family used in Section 4 of the paper: every `K α` is
a proper continuum, every proper continuum occurs, the annulus systems are strictly increasing
with positive terms, and their ranges are almost disjoint (property (∗)).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

variable {ι : Type} {K : ι → Set ℂ} {C : Set ℂ} {a : ι → ℕ → ℕ}

/-- The topology `σ α = σ(K α, A α)` of the paper. -/
@[instance_reducible] def sigmaTop (data : ∀ α, ThmOneData (K α) C (a α)) (α : ι) :
    TopologicalSpace ℂ :=
  graphTop (data α).g

/-- The supremum (in the usual sense; `⊓` in Mathlib's order) of the euclidean topology and the
topologies `σ α`, `α ∈ J`. -/
@[instance_reducible] def tauJ (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    TopologicalSpace ℂ :=
  (inferInstance : TopologicalSpace ℂ) ⊓ ⨅ α ∈ J, sigmaTop data α

/-- Hypotheses on the family of continua and annulus systems (Section 4 of the paper). -/
structure FamilyHyp (K : ι → Set ℂ) (a : ι → ℕ → ℕ) : Prop where
  compact : ∀ α, IsCompact (K α)
  connected : ∀ α, IsConnected (K α)
  nontrivial : ∀ α, (K α).Nontrivial
  surj : ∀ L : Set ℂ, IsCompact L → IsConnected L → L.Nontrivial → ∃ α, K α = L
  strictMono : ∀ α, StrictMono (a α)
  pos : ∀ α, 1 ≤ a α 0
  almostDisjoint : ∀ α β, α ≠ β → (range (a α) ∩ range (a β)).Finite

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_006

-- Source: TbeOp1242/PlaneCircles.lean
section _Consolidated_007

/-!
# Rational circles in the plane

Plane facts about the rational circles used in M. G. Charalambous, *Resolving a question of
Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76 (section 3 of the paper, where they are used
without proof).

* A local criterion for zero-dimensionality of a subspace `T` of a metric space: every point
  has arbitrarily small open sets `U ⊆ F` (`F` closed) with `T ∩ F ⊆ U`
  (`zeroDimensionalSpace_of_local`).
* `RatCircleIdx` is countable, distinct rational circles meet in finitely many points
  (`ratCircle_inter_finite`), so `Q` is countable (`Q_countable`); every point of `P \ Q` lies
  on exactly one rational circle (`existsUnique_ratCircle_of_mem_P_diff_Q`).
* Every point of a rational circle with rational coordinates lies in `Q`, and such points are
  dense in the circle (rational stereographic parametrisation), so
  `ratCircle c ⊆ closure (ratCircle c ∩ Q)` (`ratCircle_subset_closure_inter_Q`).
* `ℂ \ P` is zero-dimensional (discs bounded by rational circles are clopen in it), and so is
  each `ratCircle c \ Q` (the same discs, now cutting the circle at points of `Q`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Complex Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-! ### A local criterion for zero-dimensionality -/

/-- If `U ⊆ F` with `U` open and `F` closed, and `T ∩ F ⊆ U`, then the trace of `U` on `T` is
clopen in `T`. -/
theorem isClopen_preimage_val_of_subset {X : Type*} [TopologicalSpace X] {T U F : Set X}
    (hU : IsOpen U) (hF : IsClosed F) (hUF : U ⊆ F) (hTF : T ∩ F ⊆ U) :
    IsClopen (((↑) : T → X) ⁻¹' U) := by
  have heq : ((↑) : T → X) ⁻¹' U = ((↑) : T → X) ⁻¹' F := by
    ext x
    exact ⟨fun h => hUF h, fun h => hTF ⟨x.property, h⟩⟩
  refine ⟨?_, hU.preimage continuous_subtypeVal⟩
  rw [heq]
  exact hF.preimage continuous_subtypeVal

/-- A subspace `T` of a pseudometric space is zero-dimensional as soon as every point `z ∈ T`
has, inside every ball around it, an open set `U ∋ z` and a closed set `F ⊇ U` with
`T ∩ F ⊆ U`. -/
theorem zeroDimensionalSpace_of_local {X : Type*} [PseudoMetricSpace X] (T : Set X)
    (h : ∀ z ∈ T, ∀ ε > 0, ∃ U F : Set X, IsOpen U ∧ IsClosed F ∧ U ⊆ F ∧ z ∈ U ∧
      F ⊆ ball z ε ∧ T ∩ F ⊆ U) :
    ZeroDimensionalSpace T := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hs => hs.isOpen) ?_
  intro x W hxW hW
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hW x hxW
  obtain ⟨U, F, hU, hF, hUF, hxU, hFb, hTF⟩ := h x x.property ε hε
  refine ⟨((↑) : T → X) ⁻¹' U, isClopen_preimage_val_of_subset hU hF hUF hTF, hxU, ?_⟩
  intro y hy
  apply hball
  have : (y : X) ∈ ball (x : X) ε := hFb (hUF hy)
  exact this

/-! ### Rational approximation -/

/-- Points of a shifted rational grid `(x₀ + ℚ) + (y₀ + ℚ) i` approximate every point. -/
theorem exists_rat_near (x₀ y₀ : ℝ) (z : ℂ) {ε : ℝ} (hε : 0 < ε) :
    ∃ p q : ℚ, dist z (((x₀ + p : ℝ) : ℂ) + ((y₀ + q : ℝ) : ℂ) * I) < ε := by
  obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show z.re - x₀ - ε / 2 < z.re - x₀ by linarith)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show z.im - y₀ - ε / 2 < z.im - y₀ by linarith)
  refine ⟨p, q, ?_⟩
  rw [dist_eq_norm]
  refine (norm_le_abs_re_add_abs_im _).trans_lt ?_
  simp only [sub_re, add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one,
    sub_zero, sub_im, add_im, mul_im, zero_add, add_zero]
  rw [abs_of_pos (by linarith), abs_of_pos (by linarith)]
  linarith

/-! ### Basic facts about rational circles -/

/-- There are countably many rational circles. -/
instance : Countable RatCircleIdx := by
  have : Function.Injective (fun c : RatCircleIdx => (c.p, c.q, c.r)) := by
    rintro ⟨p, q, r, hr⟩ ⟨p', q', r', hr'⟩ h
    simp only [Prod.mk.injEq] at h
    obtain ⟨rfl, rfl, rfl⟩ := h
    rfl
  exact this.countable

/-- The real part of the centre. -/
@[simp] theorem RatCircleIdx.centre_re (c : RatCircleIdx) : c.centre.re = c.p := by
  simp only [centre, add_re, ratCast_re, mul_re, I_re, mul_zero, ratCast_im, I_im, mul_one,
      sub_self, add_zero]

/-- The imaginary part of the centre. -/
@[simp] theorem RatCircleIdx.centre_im (c : RatCircleIdx) : c.centre.im = c.q := by
  simp only [centre, add_im, ratCast_im, mul_im, ratCast_re, I_im, mul_one, I_re, mul_zero,
      add_zero, zero_add]

/-- The radius is positive. -/
theorem RatCircleIdx.radius_pos (c : RatCircleIdx) : 0 < c.radius := by
  simpa only [radius, Rat.cast_pos] using c.r_pos

/-- Two indices with the same centre and radius are equal. -/
theorem RatCircleIdx.eq_of_centre_radius {c d : RatCircleIdx} (h1 : c.centre = d.centre)
    (h2 : c.radius = d.radius) : c = d := by
  have hp : (c.p : ℝ) = d.p := by simpa only [Rat.cast_inj, centre_re] using congrArg Complex.re h1
  have hq : (c.q : ℝ) = d.q := by simpa only [Rat.cast_inj, centre_im] using congrArg Complex.im h1
  have hr : (c.r : ℝ) = d.r := h2
  obtain ⟨p, q, r, _⟩ := c
  obtain ⟨p', q', r', _⟩ := d
  simp only [Rat.cast_inj] at hp hq hr
  subst hp hq hr
  rfl

/-- Membership in a rational circle. -/
theorem mem_ratCircle {c : RatCircleIdx} {z : ℂ} :
    z ∈ ratCircle c ↔ dist z c.centre = c.radius := Iff.rfl

/-- Each rational circle lies in `P`. -/
theorem ratCircle_subset_P (c : RatCircleIdx) : ratCircle c ⊆ P :=
  subset_iUnion ratCircle c

/-- `Q ⊆ P`. -/
theorem Q_subset_P : Q ⊆ P := by
  rintro z ⟨c, -, -, hc, -⟩
  exact ratCircle_subset_P c hc

/-- Two distinct rational circles meet inside `Q`. -/
theorem inter_ratCircle_subset_Q {c d : RatCircleIdx} (hcd : c ≠ d) :
    ratCircle c ∩ ratCircle d ⊆ Q :=
  fun _ hz => ⟨c, d, hcd, hz.1, hz.2⟩

/-- Every point of `P \ Q` lies on exactly one rational circle. -/
theorem existsUnique_ratCircle_of_mem_P_diff_Q {x : ℂ} (hx : x ∈ P \ Q) :
    ∃! c : RatCircleIdx, x ∈ ratCircle c := by
  obtain ⟨hP, hQ⟩ := hx
  obtain ⟨c, hc⟩ := mem_iUnion.1 hP
  refine ⟨c, hc, fun d hd => ?_⟩
  by_contra hdc
  exact hQ ⟨d, c, hdc, hd, hc⟩

/-- Distinct rational circles meet in finitely many points (in fact at most two). -/
theorem ratCircle_inter_finite {c d : RatCircleIdx} (hcd : c ≠ d) :
    (ratCircle c ∩ ratCircle d).Finite := by
  by_cases hab : c.centre = d.centre
  · have hrs : c.radius ≠ d.radius := fun h => hcd (RatCircleIdx.eq_of_centre_radius hab h)
    convert Set.finite_empty
    ext z
    simp only [mem_inter_iff, mem_ratCircle, mem_empty_iff_false, iff_false, not_and]
    intro h1 h2
    rw [hab] at h1
    exact hrs (h1.symm.trans h2)
  · set a := c.centre
    set b := d.centre
    set r := c.radius
    set s := d.radius
    set e := b - a with he_def
    have he : e ≠ 0 := sub_ne_zero.2 (Ne.symm hab)
    have hce : (starRingEnd ℂ) e ≠ 0 := (map_ne_zero _).2 he
    set k : ℝ := (r ^ 2 - s ^ 2 + normSq e) / 2
    set β : ℝ := Real.sqrt (r ^ 2 * normSq e - k ^ 2)
    let T : Set ℂ := {⟨k, β⟩, ⟨k, -β⟩}
    have hT : T.Finite := (Set.finite_singleton _).insert _
    refine (hT.image fun v => a + v / (starRingEnd ℂ) e).subset ?_
    rintro z ⟨h1, h2⟩
    have h1 : dist z a = r := h1
    have h2 : dist z b = s := h2
    set u := z - a
    have hu : normSq u = r ^ 2 := by
      rw [normSq_eq_norm_sq, ← dist_eq_norm, h1]
    have hue : normSq (u - e) = s ^ 2 := by
      have : u - e = z - b := by simp only [u, e]; ring
      rw [this, normSq_eq_norm_sq, ← dist_eq_norm, h2]
    rw [normSq_sub] at hue
    set v := u * (starRingEnd ℂ) e
    have hvre : v.re = k := by simp only [k]; linarith
    have hvn : v.re ^ 2 + v.im ^ 2 = r ^ 2 * normSq e := by
      have : normSq v = normSq u * normSq e := by simp only [normSq_mul, normSq_conj, v]
      rw [hu, normSq_apply] at this
      nlinarith
    have hvim : v.im = β ∨ v.im = -β := by
      have : β = |v.im| := by
        simp only [β]
        rw [← hvre, ← Real.sqrt_sq_eq_abs]
        congr 1
        linarith
      rcases abs_choice v.im with h | h
      · left; rw [this, h]
      · right; rw [this, h]; ring
    refine ⟨v, ?_, ?_⟩
    · rcases hvim with h | h
      · left; exact Complex.ext hvre h
      · right; exact Complex.ext hvre h
    · simp only [v, mul_div_cancel_right₀ _ hce, u]
      ring

/-- The set `Q` of crossing points of rational circles is countable. -/
theorem Q_countable : Q.Countable := by
  have : Q ⊆ ⋃ c : RatCircleIdx, ⋃ d : RatCircleIdx, ⋃ (_ : c ≠ d),
      ratCircle c ∩ ratCircle d := by
    rintro z ⟨c, d, hcd, hc, hd⟩
    exact mem_iUnion₂.2 ⟨c, d, mem_iUnion.2 ⟨hcd, hc, hd⟩⟩
  refine Set.Countable.mono this ?_
  exact countable_iUnion fun c => countable_iUnion fun d =>
    countable_iUnion fun h => (ratCircle_inter_finite h).countable

/-- A point of a rational circle with rational coordinates lies in `Q`: it also lies on the
circle of radius `r + 1` centred at the rational point `r + 1` to its right. -/
theorem mem_Q_of_rat {c : RatCircleIdx} {z : ℂ} (hz : z ∈ ratCircle c) {a b : ℚ}
    (hab : z = (a : ℂ) + (b : ℂ) * I) : z ∈ Q := by
  let d : RatCircleIdx := ⟨a + (c.r + 1), b, c.r + 1, by linarith [c.r_pos]⟩
  have hcd : c ≠ d := by
    intro h
    have : c.r = d.r := by rw [← h]
    simp only [d] at this
    linarith
  refine ⟨c, d, hcd, hz, ?_⟩
  rw [mem_ratCircle, dist_eq_norm, hab]
  have : (a : ℂ) + (b : ℂ) * I - d.centre = -(((c.r + 1 : ℚ) : ℝ) : ℂ) := by
    apply Complex.ext <;> simp [d, RatCircleIdx.centre]
  rw [this, norm_neg, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by
    have := c.r_pos; positivity)]
  simp only [Rat.cast_add, Rat.cast_one, RatCircleIdx.radius, d]

/-! ### Density of `Q` on each rational circle -/

/-- The rational stereographic parametrisation of the unit circle (missing `-1`). -/
def unitParam (t : ℝ) : ℂ := ((1 - t ^ 2) / (1 + t ^ 2) : ℝ) + ((2 * t) / (1 + t ^ 2) : ℝ) * I

/-- The parametrisation is continuous. -/
theorem continuous_unitParam : Continuous unitParam := by
  unfold unitParam
  have h : ∀ t : ℝ, 1 + t ^ 2 ≠ 0 := fun t => by positivity
  have h1 : Continuous fun t : ℝ => (1 - t ^ 2) / (1 + t ^ 2) :=
    Continuous.div (by fun_prop) (by fun_prop) h
  have h2 : Continuous fun t : ℝ => (2 * t) / (1 + t ^ 2) :=
    Continuous.div (by fun_prop) (by fun_prop) h
  fun_prop

/-- The parametrisation lands on the unit circle. -/
theorem norm_unitParam (t : ℝ) : ‖unitParam t‖ = 1 := by
  have h : (1 + t ^ 2) ≠ 0 := by positivity
  have hsq : normSq (unitParam t) = 1 := by
    rw [unitParam, normSq_add_mul_I]
    field_simp
    ring
  rw [← Real.sqrt_one, ← hsq, ← Complex.norm_def]

/-- Real part of the parametrisation. -/
@[simp] theorem unitParam_re (t : ℝ) : (unitParam t).re = (1 - t ^ 2) / (1 + t ^ 2) := by
  simp only [unitParam, add_re, mul_re, ofReal_re, ofReal_im, I_re, I_im]
  ring

/-- Imaginary part of the parametrisation. -/
@[simp] theorem unitParam_im (t : ℝ) : (unitParam t).im = (2 * t) / (1 + t ^ 2) := by
  simp only [unitParam, add_im, mul_im, ofReal_re, ofReal_im, I_re, I_im]
  ring

/-- Every point of the unit circle other than `-1` is reached by the parametrisation. -/
theorem unitParam_surj {v : ℂ} (hv : ‖v‖ = 1) (hv1 : v ≠ -1) :
    unitParam (v.im / (1 + v.re)) = v := by
  have hs : v.re ^ 2 + v.im ^ 2 = 1 := by
    have := Complex.sq_norm v
    rw [hv, normSq_apply] at this
    nlinarith
  have hx : 1 + v.re ≠ 0 := by
    intro h
    apply hv1
    have hre : v.re = -1 := by linarith
    have him : v.im = 0 := by nlinarith
    exact Complex.ext (by simp [hre]) (by simp [him])
  set t := v.im / (1 + v.re)
  have ht : t * (1 + v.re) = v.im := div_mul_cancel₀ _ hx
  have key : t ^ 2 * (1 + v.re) = 1 - v.re := by
    apply mul_right_cancel₀ hx
    linear_combination (t * (1 + v.re) + v.im) * ht + hs
  have hpos : (1 + t ^ 2) ≠ 0 := by positivity
  apply Complex.ext
  · rw [unitParam_re, div_eq_iff hpos]
    linear_combination (-1 : ℝ) * key
  · rw [unitParam_im, div_eq_iff hpos]
    linear_combination (1 + t ^ 2) * ht - t * key

/-- Points of a rational circle reached by a rational-coefficient parametrisation are limits
of points of `ratCircle c ∩ Q`. -/
private theorem mem_closure_of_param {c : RatCircleIdx} {z : ℂ} (ρ : ℚ)
    (hρ : |(ρ : ℝ)| = c.radius) {w : ℂ} (hw : ‖w‖ = 1) (hw1 : w ≠ -1)
    (hz : z = c.centre + (ρ : ℂ) * w) : z ∈ closure (ratCircle c ∩ Q) := by
  let f : ℝ → ℂ := fun t => c.centre + (ρ : ℂ) * unitParam t
  have hf : Continuous f := by
    have := continuous_unitParam
    fun_prop
  have hzf : z = f (w.im / (1 + w.re)) := by simp only [f, unitParam_surj hw hw1, hz]
  rw [hzf]
  refine map_mem_closure hf (Rat.denseRange_cast _) ?_
  rintro _ ⟨q, rfl⟩
  have hcirc : f q ∈ ratCircle c := by
    rw [mem_ratCircle, dist_eq_norm]
    simp only [f, add_sub_cancel_left, norm_mul, norm_unitParam, mul_one]
    rw [← hρ, ← Complex.ofReal_ratCast, Complex.norm_real, Real.norm_eq_abs]
  refine ⟨hcirc, mem_Q_of_rat hcirc (a := c.p + ρ * ((1 - q ^ 2) / (1 + q ^ 2)))
    (b := c.q + ρ * (2 * q / (1 + q ^ 2))) ?_⟩
  apply Complex.ext <;>
  · simp only [f, add_re, add_im, mul_re, mul_im, unitParam_re, unitParam_im,
      RatCircleIdx.centre_re, RatCircleIdx.centre_im, ratCast_re, ratCast_im, I_re, I_im]
    push_cast
    ring

/-- `Q ∩ ratCircle c` is dense in `ratCircle c`. -/
theorem ratCircle_subset_closure_inter_Q (c : RatCircleIdx) :
    ratCircle c ⊆ closure (ratCircle c ∩ Q) := by
  intro z hz
  have hr : (c.radius : ℂ) ≠ 0 := by exact_mod_cast c.radius_pos.ne'
  set v := (z - c.centre) / (c.radius : ℂ) with hv_def
  have hv : ‖v‖ = 1 := by
    rw [hv_def, norm_div, ← dist_eq_norm, mem_ratCircle.1 hz, Complex.norm_real,
      Real.norm_eq_abs, abs_of_pos c.radius_pos, div_self c.radius_pos.ne']
  have hzv : z = c.centre + (c.radius : ℂ) * v := by
    rw [hv_def, mul_div_cancel₀ _ hr]
    ring
  have hrad : ((c.r : ℝ) : ℂ) = (c.radius : ℂ) := rfl
  by_cases hv1 : v = -1
  · refine mem_closure_of_param (-c.r) ?_ (w := -v) (by rw [norm_neg, hv]) ?_ ?_
    · rw [Rat.cast_neg, abs_neg, abs_of_pos (show (0 : ℝ) < c.r by exact_mod_cast c.r_pos)]
      rfl
    · rw [hv1, neg_neg]
      intro h
      have := congrArg Complex.re h
      norm_num at this
    · rw [hzv, ← hrad, Complex.ofReal_ratCast]
      push_cast
      ring
  · refine mem_closure_of_param c.r ?_ hv hv1 ?_
    · rw [abs_of_pos (by exact_mod_cast c.r_pos)]
      rfl
    · rw [hzv, ← hrad, Complex.ofReal_ratCast]

/-! ### Zero-dimensional pieces -/

/-- Small discs bounded by rational circles around any point. -/
theorem exists_ratCircleIdx_ball (z : ℂ) {ε : ℝ} (hε : 0 < ε) :
    ∃ d : RatCircleIdx, z ∈ ball d.centre d.radius ∧
      closedBall d.centre d.radius ⊆ ball z ε ∧ d.radius < ε := by
  obtain ⟨p, q, hpq⟩ := exists_rat_near 0 0 z (show 0 < ε / 4 by positivity)
  obtain ⟨ρ, hρ1, hρ2⟩ := exists_rat_btwn (show ε / 4 < ε / 2 by linarith)
  have hρ : (0 : ℚ) < ρ := by
    have : (0 : ℝ) < ρ := by linarith
    exact_mod_cast this
  let d : RatCircleIdx := ⟨p, q, ρ, hρ⟩
  have hc : d.centre = (((0 : ℝ) + p : ℝ) : ℂ) + (((0 : ℝ) + q : ℝ) : ℂ) * I := by
    simp only [RatCircleIdx.centre, zero_add, ofReal_ratCast, d]
  have hrad : d.radius = ρ := rfl
  refine ⟨d, ?_, ?_, ?_⟩
  · rw [mem_ball, hc, hrad]
    linarith
  · intro y hy
    rw [mem_closedBall, hrad, hc] at hy
    rw [mem_ball]
    have := dist_triangle y d.centre z
    rw [dist_comm d.centre z, hc] at this
    linarith
  · rw [hrad]
    linarith

/-- The complement of `P` is zero-dimensional. -/
theorem zeroDimensionalSpace_compl_P : ZeroDimensionalSpace (Pᶜ : Set ℂ) := by
  apply zeroDimensionalSpace_of_local
  intro z _ ε hε
  obtain ⟨d, hzd, hsub, -⟩ := exists_ratCircleIdx_ball z hε
  refine ⟨ball d.centre d.radius, closedBall d.centre d.radius, isOpen_ball, isClosed_closedBall,
    ball_subset_closedBall, hzd, hsub, ?_⟩
  rintro y ⟨hyP, hy⟩
  rcases (mem_closedBall.1 hy).lt_or_eq with h | h
  · exact h
  · exact absurd (ratCircle_subset_P d (mem_ratCircle.2 h)) hyP

/-- Each rational circle minus `Q` is zero-dimensional. -/
theorem zeroDimensionalSpace_ratCircle_diff_Q (c : RatCircleIdx) :
    ZeroDimensionalSpace (ratCircle c \ Q : Set ℂ) := by
  apply zeroDimensionalSpace_of_local
  intro z _ ε hε
  obtain ⟨d, hzd, hsub, hdr⟩ := exists_ratCircleIdx_ball z (lt_min hε c.radius_pos)
  have hdc : d ≠ c := by
    rintro rfl
    exact (lt_irrefl _) (hdr.trans_le (min_le_right _ _))
  refine ⟨ball d.centre d.radius, closedBall d.centre d.radius, isOpen_ball, isClosed_closedBall,
    ball_subset_closedBall, hzd, hsub.trans (ball_subset_ball (min_le_left _ _)), ?_⟩
  rintro y ⟨⟨hyc, hyQ⟩, hy⟩
  rcases (mem_closedBall.1 hy).lt_or_eq with h | h
  · exact h
  · exact absurd (inter_ratCircle_subset_Q hdc ⟨mem_ratCircle.2 h, hyc⟩) hyQ

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_007

-- Source: TbeOp1242/PlanePartition.lean
section _Consolidated_008

/-!
# Partitions between concentric circles contain continua

Charalambous's Proposition 3 (Fund. Math. 192 (2006) 67–76) uses the classical fact that a
partition of the plane between a disc and the complement of a larger concentric disc contains
a nondegenerate continuum (stated there without proof). We prove it as
`exists_continuum_of_partition` by the following route:

* the partition `M` is compact, and if it contained no nondegenerate continuum, then every
  connected subset of `M` would be a singleton (the closure of a connected set with two points
  is such a continuum);
* the preimage `M'` of `M` under an affine embedding `φ` of the square `[0, 1]²` whose left side
  lies in the small disc and whose right side lies outside the large one is then a compact
  Hausdorff totally disconnected space, hence zero-dimensional;
* `M'` is a partition between the left and right sides, and by the separation lemma
  `exists_partitionBetween_disjoint_of_zeroDimensional` there is a partition between the
  bottom and top sides disjoint from `M'`; this contradicts Alexandroff's essentiality theorem
  `cube_partition_nonempty_iInter` for the square.

The route is our own arrangement of standard facts; the paper does not give a proof.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Complex Metric TopologyByExample TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-- The affine map from the square `[0, 1]²` onto the rectangle with lower left corner `c`,
width `L` and height `δ`. -/
def squareMap (c : ℂ) (L δ : ℝ) (x : Fin 2 → unitInterval) : ℂ :=
  c + (((x 0 : ℝ) * L : ℝ) : ℂ) + (((x 1 : ℝ) * δ : ℝ) : ℂ) * I

/-- Real part of `squareMap`. -/
theorem squareMap_re (c : ℂ) (L δ : ℝ) (x : Fin 2 → unitInterval) :
    (squareMap c L δ x).re = c.re + (x 0 : ℝ) * L := by
  simp only [squareMap, Fin.isValue, ofReal_mul, add_re, mul_re, ofReal_re, ofReal_im, mul_zero,
      sub_zero, I_re, mul_im, zero_mul, add_zero, I_im, mul_one, sub_self]

/-- Imaginary part of `squareMap`. -/
theorem squareMap_im (c : ℂ) (L δ : ℝ) (x : Fin 2 → unitInterval) :
    (squareMap c L δ x).im = c.im + (x 1 : ℝ) * δ := by
  simp only [squareMap, Fin.isValue, ofReal_mul, add_im, mul_im, ofReal_re, ofReal_im, mul_zero,
      zero_mul, add_zero, mul_re, sub_zero, I_im, mul_one, I_re]

/-- `squareMap` is continuous. -/
theorem continuous_squareMap (c : ℂ) (L δ : ℝ) : Continuous (squareMap c L δ) := by
  unfold squareMap
  fun_prop

/-- `squareMap` is injective for a nondegenerate rectangle. -/
theorem squareMap_injective (c : ℂ) {L δ : ℝ} (hL : L ≠ 0) (hδ : δ ≠ 0) :
    Function.Injective (squareMap c L δ) := by
  intro x y h
  have h0 : (x 0 : ℝ) = y 0 := by
    have := congrArg Complex.re h
    rw [squareMap_re, squareMap_re] at this
    exact mul_right_cancel₀ hL (by linarith)
  have h1 : (x 1 : ℝ) = y 1 := by
    have := congrArg Complex.im h
    rw [squareMap_im, squareMap_im] at this
    exact mul_right_cancel₀ hδ (by linarith)
  funext i
  fin_cases i
  · exact Subtype.ext h0
  · exact Subtype.ext h1

/-- **A partition of the plane between a disc and the complement of a larger concentric disc
contains a nondegenerate continuum.** If `V₁ ⊇ ball c r₁` and `V₂ ⊇ (closedBall c r₂)ᶜ` are
disjoint open sets with `V₁ ∪ V₂ = Mᶜ`, then `M` contains a compact connected set with at least
two points. -/
theorem exists_continuum_of_partition {c : ℂ} {r₁ r₂ : ℝ} (hr₁ : 0 < r₁) (hr : r₁ < r₂)
    {M V₁ V₂ : Set ℂ} (hV₁ : IsOpen V₁) (hV₂ : IsOpen V₂) (hV : Disjoint V₁ V₂)
    (h₁ : ball c r₁ ⊆ V₁) (h₂ : (closedBall c r₂)ᶜ ⊆ V₂) (hM : V₁ ∪ V₂ = Mᶜ) :
    ∃ K ⊆ M, IsCompact K ∧ IsConnected K ∧ K.Nontrivial := by
  have hMc : IsClosed M := by
    rw [← compl_compl M, ← hM]
    exact (hV₁.union hV₂).isClosed_compl
  have hMsub : M ⊆ closedBall c r₂ := by
    intro z hz
    by_contra h
    have : z ∈ Mᶜ := hM ▸ Or.inr (h₂ h)
    exact this hz
  have hMk : IsCompact M := (isCompact_closedBall c r₂).of_isClosed_subset hMc hMsub
  by_contra hno
  -- every preconnected subset of `M` is a subsingleton
  have hsub : ∀ S ⊆ M, IsPreconnected S → S.Subsingleton := by
    intro S hSM hS
    by_contra hns
    rw [Set.not_subsingleton_iff] at hns
    have hcl : closure S ⊆ M := closure_minimal hSM hMc
    exact hno ⟨closure S, hcl, hMk.of_isClosed_subset isClosed_closure hcl,
      (IsConnected.closure ⟨hns.nonempty, hS⟩), hns.mono subset_closure⟩
  -- the square
  set L : ℝ := r₂ + 1
  set δ : ℝ := r₁ / 2
  have hL : 0 < L := by simp only [L]; linarith
  have hδ : 0 < δ := by simp only [δ]; linarith
  set φ := squareMap c L δ
  have hφc : Continuous φ := continuous_squareMap c L δ
  have hφi : Function.Injective φ := squareMap_injective c hL.ne' hδ.ne'
  set M' : Set (Fin 2 → unitInterval) := φ ⁻¹' M
  have hM'c : IsClosed M' := hMc.preimage hφc
  -- `M'` is a partition between the left and right sides
  have hpart₀ : IsPartitionBetween M' {x | x 0 = 0} {x | x 0 = 1} := by
    refine ⟨hM'c, φ ⁻¹' V₁, φ ⁻¹' V₂, hV₁.preimage hφc, hV₂.preimage hφc, hV.preimage φ,
      ?_, ?_, by rw [← preimage_union, hM, preimage_compl]⟩
    · intro x hx
      apply h₁
      have hx : (x 0 : ℝ) = 0 := congrArg Subtype.val hx
      rw [mem_ball, dist_eq_norm]
      refine (norm_le_abs_re_add_abs_im _).trans_lt ?_
      rw [sub_re, sub_im, squareMap_re, squareMap_im, hx]
      have h1 : (x 1 : ℝ) ≤ 1 := (x 1).property.2
      have h0 : 0 ≤ (x 1 : ℝ) := (x 1).property.1
      simp only [zero_mul, add_zero, sub_self, add_sub_cancel_left]
      rw [abs_zero, zero_add, abs_of_nonneg (mul_nonneg h0 hδ.le)]
      simp only [δ] at hδ ⊢
      nlinarith
    · intro x hx
      apply h₂
      have hx : (x 0 : ℝ) = 1 := congrArg Subtype.val hx
      rw [mem_compl_iff, mem_closedBall, not_le, dist_eq_norm]
      refine lt_of_lt_of_le ?_ (abs_re_le_norm _)
      rw [sub_re, squareMap_re, hx, one_mul, add_sub_cancel_left, abs_of_pos hL]
      simp only [L]
      linarith
  -- `M'` is zero-dimensional
  have hM'zd : ZeroDimensionalSpace M' := by
    have : CompactSpace M' := isCompact_iff_compactSpace.1 hM'c.isCompact
    have : TotallyDisconnectedSpace M' := by
      refine ⟨fun t _ ht => ?_⟩
      have him : ((fun y : M' => φ y) '' t).Subsingleton := by
        refine hsub _ ?_ (ht.image _ (hφc.comp continuous_subtypeVal).continuousOn)
        rintro _ ⟨y, -, rfl⟩
        exact y.property
      exact subsingleton_of_image (hφi.comp Subtype.val_injective) t him
    infer_instance
  -- a partition between bottom and top missing `M'`
  obtain ⟨L₂, hL₂, hL₂M'⟩ := exists_partitionBetween_disjoint_of_zeroDimensional
    (X := Fin 2 → unitInterval) (Z := M') (A := {x | x 1 = 0}) (B := {x | x 1 = 1}) hM'zd
    (isClosed_eq (continuous_apply 1) continuous_const)
    (isClosed_eq (continuous_apply 1) continuous_const)
    (by
      rw [Set.disjoint_left]
      intro x h0 h1
      have h0 : (x 1 : ℝ) = 0 := congrArg Subtype.val h0
      have h1 : (x 1 : ℝ) = 1 := congrArg Subtype.val h1
      linarith)
  obtain ⟨x, hx⟩ := cube_partition_nonempty_iInter 2 ![M', L₂] (by
    intro i
    fin_cases i
    · exact hpart₀
    · exact hL₂)
  rw [mem_iInter] at hx
  have hx0 : x ∈ M' := hx 0
  have hx1 : x ∈ L₂ := hx 1
  exact Set.disjoint_left.1 hL₂M' hx1 hx0

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_008

-- Source: TbeOp1242/ThmOne/Scheme.lean
section _Consolidated_009

/-!
# The tree of discs in the proof of Charalambous's Theorem 1

In the proof of Theorem 1 of M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*,
Fund. Math. 192 (2006) 67–76 (pp. 72–73), points `d t` of a proper continuum `K` and discs around
them are attached to the finite tuples `t` of natural numbers, the children `d (n :: t)` of
`d t` lying in the annuli `ann a (d t) (m + n)` around `d t`. We encode tuples as lists, the
extension of `t` by `n` being `n :: t`, and record the properties used later in the structure
`DiscTree`. From them we derive:

* a general decomposition lemma for closures of unions over a tree (`treeCl_eq`): if the pieces
  attached to the descendants of `u` lie in nested closed sets `B` which accumulate only at the
  piece `R u`, then the closure over the descendants of `u` is `R u` together with the closures
  over the children;
* the set `E = closure (range d)`: the pieces `Ebar t` over the descendants of `t` are the traces
  of `E` on the discs (`Ebar_eq_inter_closedBall`), so `E` is compact, zero-dimensional, lies in
  `K` and misses the avoided set `C`;
* the nested intervals `[l t, r t]` of length `2 ^ (-|t|)` (the paper's `I_x`), the sets `F t`
  (the paper's `F_x`), and the closure `Fstar` of the union of the segments `{d t} × [l t, r t]`
  and of the horizontal pieces `F t × {mid t}`; over points outside `range d` the fibres of
  `Fstar` have at most one point (`Fstar_fibre_unique`).

The paper proves that its set `F` is closed by a three-case sequence argument and then reads off
the fibres; we instead take the closure `Fstar` and compute its fibres by descending the tree.
The paper's binary scheme `E_t` (used to show that `E` is a Cantor set) is replaced by the clopen
traces of `E` on the discs, which suffice for zero-dimensionality.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-! ### Closed unions accumulating at a closed set -/

section ClosedUnion

variable {X : Type*} [TopologicalSpace X] [RegularSpace X]

/-- In a regular space, the union of a closed set `L` and of a sequence of closed sets which
eventually enter every neighbourhood of `L` is closed. -/
theorem isClosed_union_iUnion_of_eventually {L : Set X} {S : ℕ → Set X} (hL : IsClosed L)
    (hS : ∀ n, IsClosed (S n))
    (hev : ∀ U : Set X, IsOpen U → L ⊆ U → ∀ᶠ n in atTop, S n ⊆ U) :
    IsClosed (L ∪ ⋃ n, S n) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  simp only [mem_compl_iff, mem_union, mem_iUnion, not_or, not_exists] at hz
  obtain ⟨U₁, hU₁, V, hV, hUV⟩ := Filter.disjoint_iff.1 (RegularSpace.regular hL hz.1)
  obtain ⟨U, hUo, hLU, hUU₁⟩ := mem_nhdsSet_iff_exists.1 hU₁
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hev U hUo hLU)
  have hfin : (⋂ n ∈ Finset.range N, (S n)ᶜ) ∈ 𝓝 z := by
    rw [Finset.iInter_mem_sets]
    intro n _
    exact (hS n).isOpen_compl.mem_nhds (hz.2 n)
  filter_upwards [hV, hfin] with w hwV hwS
  simp only [mem_compl_iff, mem_union, mem_iUnion, not_or, not_exists]
  refine ⟨fun hwL => Set.disjoint_left.1 hUV (hUU₁ (hLU hwL)) hwV, fun n hn => ?_⟩
  by_cases hnN : n < N
  · exact (mem_iInter₂.1 hwS n (Finset.mem_range.2 hnN)) hn
  · exact Set.disjoint_left.1 hUV (hUU₁ (hN n (not_lt.1 hnN) hn)) hwV

end ClosedUnion

/-! ### Closures over a tree -/

section TreeClosure

variable {X : Type*} [TopologicalSpace X]

/-- The closure of the union of the pieces `R v` over the descendants `v` of `u` (the lists
ending with `u`). -/
def treeCl (R : List ℕ → Set X) (u : List ℕ) : Set X :=
  closure (⋃ v : List ℕ, R (v ++ u))

/-- Closures over a tree are closed. -/
theorem isClosed_treeCl (R : List ℕ → Set X) (u : List ℕ) : IsClosed (treeCl R u) :=
  isClosed_closure

/-- Each piece attached to a descendant lies in the closure over the tree. -/
theorem subset_treeCl (R : List ℕ → Set X) (v u : List ℕ) : R (v ++ u) ⊆ treeCl R u :=
  (subset_iUnion (fun v => R (v ++ u)) v).trans subset_closure

/-- The closure over a child lies in the closure over its parent. -/
theorem treeCl_cons_subset (R : List ℕ → Set X) (n : ℕ) (u : List ℕ) :
    treeCl R (n :: u) ⊆ treeCl R u := by
  refine closure_mono (iUnion_subset fun v => ?_)
  have : v ++ n :: u = (v ++ [n]) ++ u := by simp only [List.append_assoc, List.cons_append,
      List.nil_append]
  rw [this]
  exact subset_iUnion (fun v => R (v ++ u)) _

/-- The closure over a descendant lies in the closure over its ancestor. -/
theorem treeCl_append_subset (R : List ℕ → Set X) (v u : List ℕ) :
    treeCl R (v ++ u) ⊆ treeCl R u := by
  induction v with
  | nil => simp only [List.nil_append, Std.le_refl]
  | cons n v ih => exact (treeCl_cons_subset R n (v ++ u)).trans ih

omit [TopologicalSpace X] in
/-- Nested bounds propagate to all descendants. -/
theorem bound_append_subset {B : List ℕ → Set X} (hBB : ∀ u n, B (n :: u) ⊆ B u)
    (v u : List ℕ) : B (v ++ u) ⊆ B u := by
  induction v with
  | nil => simp only [List.nil_append, Std.le_refl]
  | cons n v ih => exact (hBB (v ++ u) n).trans ih

/-- The closure over the descendants of `u` lies in a closed bound `B u` when the bounds are
nested and contain the pieces. -/
theorem treeCl_subset {R B : List ℕ → Set X} (hB : ∀ u, IsClosed (B u))
    (hRB : ∀ u, R u ⊆ B u) (hBB : ∀ u n, B (n :: u) ⊆ B u) (u : List ℕ) :
    treeCl R u ⊆ B u :=
  closure_minimal (iUnion_subset fun v => (hRB _).trans (bound_append_subset hBB v u)) (hB u)

/-- The decomposition of a closure over a tree: the closure over the descendants of `u` is the
piece `R u` together with the closures over the children of `u`, provided the bounds of the
children eventually enter every neighbourhood of `R u`. -/
theorem treeCl_eq [RegularSpace X] {R B : List ℕ → Set X} (hR : ∀ u, IsClosed (R u))
    (hB : ∀ u, IsClosed (B u)) (hRB : ∀ u, R u ⊆ B u) (hBB : ∀ u n, B (n :: u) ⊆ B u)
    (hev : ∀ u (U : Set X), IsOpen U → R u ⊆ U → ∀ᶠ n in atTop, B (n :: u) ⊆ U)
    (u : List ℕ) : treeCl R u = R u ∪ ⋃ n, treeCl R (n :: u) := by
  refine Subset.antisymm ?_ (union_subset (by simpa using subset_treeCl R [] u)
    (iUnion_subset fun n => treeCl_cons_subset R n u))
  refine closure_minimal (iUnion_subset fun v => ?_) ?_
  · rcases List.eq_nil_or_concat v with rfl | ⟨v', n, rfl⟩
    · exact subset_union_left
    · refine Subset.trans ?_ ((subset_iUnion (fun n => treeCl R (n :: u)) n).trans
        subset_union_right)
      have : v'.concat n ++ u = v' ++ n :: u := by simp only [List.concat_eq_append,
          List.append_assoc, List.cons_append, List.nil_append]
      rw [this]
      exact subset_treeCl R v' (n :: u)
  · refine isClosed_union_iUnion_of_eventually (hR u) (fun n => isClosed_treeCl R _) ?_
    intro U hU hRU
    filter_upwards [hev u U hU hRU] with n hn
    exact (treeCl_subset hB hRB hBB _).trans hn

end TreeClosure

/-! ### Annuli -/

section Annuli

variable {a : ℕ → ℕ}

/-- The annulus `ann a x k` lies in the ball of radius `1 / a k` around `x`. -/
theorem ann_subset_ball (x : ℂ) (k : ℕ) : ann a x k ⊆ ball x (1 / (a k : ℝ)) :=
  fun _ hz => hz.2

/-- The centre of an annulus does not lie in it. -/
theorem center_notMem_ann (x : ℂ) (k : ℕ) : x ∉ ann a x k := by
  intro h
  have h1 := h.1
  rw [dist_self] at h1
  have : (0 : ℝ) < 1 / ((a k : ℝ) + 1) := by positivity
  linarith

/-- The outer radii of the annuli decrease. -/
theorem one_div_a_anti (ha : StrictMono a) {j k : ℕ} (hjk : j ≤ k) (hj : 1 ≤ a j) :
    1 / (a k : ℝ) ≤ 1 / (a j : ℝ) := by
  have h1 : (1 : ℝ) ≤ a j := by exact_mod_cast hj
  have h2 : (a j : ℝ) ≤ a k := by exact_mod_cast ha.monotone hjk
  exact one_div_le_one_div_of_le (by linarith) h2

/-- All terms of an annulus system are positive. -/
theorem one_le_a (ha : StrictMono a) (ha0 : 1 ≤ a 0) (k : ℕ) : 1 ≤ a k :=
  ha0.trans (ha.monotone (Nat.zero_le k))

/-- Distinct annuli of an annulus system around the same point are disjoint. -/
theorem disjoint_ann (ha : StrictMono a) (x : ℂ) {j k : ℕ} (hjk : j ≠ k) :
    Disjoint (ann a x j) (ann a x k) := by
  wlog h : j < k generalizing j k
  · exact (this hjk.symm (lt_of_le_of_ne (not_lt.1 h) hjk.symm)).symm
  rw [Set.disjoint_left]
  intro z hzj hzk
  have h1 : a j + 1 ≤ a k := ha h
  have h2 : ((a j : ℝ) + 1) ≤ a k := by exact_mod_cast h1
  have h3 : (0 : ℝ) < a j + 1 := by positivity
  have h4 : 1 / (a k : ℝ) ≤ 1 / ((a j : ℝ) + 1) := one_div_le_one_div_of_le h3 h2
  have := hzj.1
  have := hzk.2
  linarith

/-- The radii of the annuli of an annulus system tend to `0`. -/
theorem tendsto_one_div_a (ha : StrictMono a) :
    Tendsto (fun k => 1 / (a k : ℝ)) atTop (𝓝 0) := by
  have h1 : Tendsto (fun k => (a k : ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp ha.tendsto_atTop
  simpa only [one_div, Function.comp_def] using tendsto_inv_atTop_zero.comp h1

end Annuli

/-! ### Nested intervals -/

/-- The left endpoint of the interval `I t` (the paper's `l_x`): the root has `[0, 1]`, and the
child `n :: t` gets the upper half of `I t` for even `n` and the lower half for odd `n`. -/
def lft : List ℕ → ℝ
  | [] => 0
  | n :: t => if Even n then lft t + (1 / 2 : ℝ) ^ (t.length + 1) else lft t

/-- The right endpoint of `I t`, which has length `2 ^ (-|t|)`. -/
def rgt (t : List ℕ) : ℝ := lft t + (1 / 2 : ℝ) ^ t.length

/-- The midpoint of `I t`. -/
def mid (t : List ℕ) : ℝ := lft t + (1 / 2 : ℝ) ^ (t.length + 1)

/-- The interval `I t` has length `2 ^ (-|t|)`. -/
theorem rgt_sub_lft (t : List ℕ) : rgt t - lft t = (1 / 2 : ℝ) ^ t.length := by
  simp only [rgt, one_div, inv_pow, add_sub_cancel_left]

/-- Halving a power of `1 / 2`. -/
theorem pow_succ_half (k : ℕ) : (1 / 2 : ℝ) ^ (k + 1) = (1 / 2 : ℝ) ^ k / 2 := by
  rw [pow_succ]; ring

/-- The left endpoint lies below the midpoint. -/
theorem lft_lt_mid (t : List ℕ) : lft t < mid t := by
  simp only [mid]; linarith [pow_pos (show (0 : ℝ) < 1 / 2 by norm_num) (t.length + 1)]

/-- The midpoint lies below the right endpoint. -/
theorem mid_lt_rgt (t : List ℕ) : mid t < rgt t := by
  simp only [mid, rgt]
  rw [pow_succ_half]
  linarith [pow_pos (show (0 : ℝ) < 1 / 2 by norm_num) t.length]

/-- The left endpoint lies below the midpoint. -/
theorem lft_le_mid (t : List ℕ) : lft t ≤ mid t := (lft_lt_mid t).le

/-- The midpoint lies below the right endpoint. -/
theorem mid_le_rgt (t : List ℕ) : mid t ≤ rgt t := (mid_lt_rgt t).le

/-- An even child carries the upper half: its left endpoint is the midpoint. -/
theorem lft_cons_even {n : ℕ} (hn : Even n) (t : List ℕ) : lft (n :: t) = mid t := by
  simp only [lft, hn, ↓reduceIte, one_div, inv_pow, mid]

/-- An even child carries the upper half: same right endpoint. -/
theorem rgt_cons_even {n : ℕ} (hn : Even n) (t : List ℕ) : rgt (n :: t) = rgt t := by
  simp only [rgt, lft, hn, ite_true, List.length_cons]
  rw [pow_succ_half]; ring

/-- An odd child carries the lower half: same left endpoint. -/
theorem lft_cons_odd {n : ℕ} (hn : ¬ Even n) (t : List ℕ) : lft (n :: t) = lft t := by
  simp only [lft, hn, ↓reduceIte]

/-- An odd child carries the lower half: its right endpoint is the midpoint. -/
theorem rgt_cons_odd {n : ℕ} (hn : ¬ Even n) (t : List ℕ) : rgt (n :: t) = mid t := by
  simp only [rgt, lft, hn, ↓reduceIte, one_div, List.length_cons, inv_pow, mid]

/-- The interval of a child lies in the interval of its parent. -/
theorem Icc_cons_subset (t : List ℕ) (n : ℕ) :
    Icc (lft (n :: t)) (rgt (n :: t)) ⊆ Icc (lft t) (rgt t) := by
  by_cases hn : Even n
  · rw [lft_cons_even hn, rgt_cons_even hn]
    exact Icc_subset_Icc_left (lft_le_mid t)
  · rw [lft_cons_odd hn, rgt_cons_odd hn]
    exact Icc_subset_Icc_right (mid_le_rgt t)

/-- All intervals lie in `[0, 1]`. -/
theorem Icc_subset_unit (t : List ℕ) : Icc (lft t) (rgt t) ⊆ Icc 0 1 := by
  induction t with
  | nil => simp only [lft, rgt, one_div, List.length_nil, pow_zero, zero_add, Std.le_refl]
  | cons n t ih => exact (Icc_cons_subset t n).trans ih

/-! ### Trees of discs -/

/-- The data of the tree of discs in the proof of Charalambous's Theorem 1: points `d t ∈ K ∩ P`
with radii `ρ t ≤ 2 ^ (-|t|)`, the closed disc of each child `n :: t` lying in the annulus
`ann a (d t) (off t + n)`, these annuli lying in the disc of radius `ρ t / 2` around `d t`, the
children's discs missing the rational circle through `d t` when `d t ∉ Q`, and every point of
`C` avoided by all discs of sufficiently high level. -/
structure DiscTree (K C : Set ℂ) (a : ℕ → ℕ) where
  /-- The points of the tree. -/
  d : List ℕ → ℂ
  /-- The radii of the discs. -/
  ρ : List ℕ → ℝ
  /-- The offsets `m(x)` of the annuli. -/
  off : List ℕ → ℕ
  a_mono : StrictMono a
  a_pos : 1 ≤ a 0
  ρ_pos : ∀ t, 0 < ρ t
  ρ_le : ∀ t, ρ t ≤ (1 / 2 : ℝ) ^ t.length
  d_mem : ∀ t, d t ∈ K ∩ P
  child_ann : ∀ t n, closedBall (d (n :: t)) (ρ (n :: t)) ⊆ ann a (d t) (off t + n)
  ann_small : ∀ t, 1 / (a (off t) : ℝ) < ρ t / 2
  child_circle : ∀ t n, d t ∉ Q → ∀ c, d t ∈ ratCircle c →
    Disjoint (closedBall (d (n :: t)) (ρ (n :: t))) (ratCircle c)
  avoid : ∀ z ∈ C, ∃ k, ∀ t : List ℕ, k ≤ t.length → z ∉ closedBall (d t) (ρ t)

namespace DiscTree

variable {K C : Set ℂ} {a : ℕ → ℕ} (T : DiscTree K C a)

/-! #### The children's discs -/

/-- A child's closed disc lies in the half-radius disc of its parent. -/
theorem child_subset_ball_half (t : List ℕ) (n : ℕ) :
    closedBall (T.d (n :: t)) (T.ρ (n :: t)) ⊆ ball (T.d t) (T.ρ t / 2) := by
  refine (T.child_ann t n).trans ((ann_subset_ball _ _).trans (ball_subset_ball ?_))
  exact (one_div_a_anti T.a_mono (Nat.le_add_right _ _)
    (one_le_a T.a_mono T.a_pos _)).trans (T.ann_small t).le

/-- A child's closed disc misses the parent point. -/
theorem center_notMem_child (t : List ℕ) (n : ℕ) :
    T.d t ∉ closedBall (T.d (n :: t)) (T.ρ (n :: t)) :=
  fun h => center_notMem_ann _ _ (T.child_ann t n h)

/-- Distinct children have disjoint closed discs. -/
theorem disjoint_child (t : List ℕ) {n n' : ℕ} (h : n ≠ n') :
    Disjoint (closedBall (T.d (n :: t)) (T.ρ (n :: t)))
      (closedBall (T.d (n' :: t)) (T.ρ (n' :: t))) :=
  ((disjoint_ann T.a_mono _ (by omega)).mono (T.child_ann t n) (T.child_ann t n'))

/-- The children's discs converge to the parent point. -/
theorem eventually_child_subset (t : List ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, closedBall (T.d (n :: t)) (T.ρ (n :: t)) ⊆ ball (T.d t) ε := by
  have h1 : Tendsto (fun n => 1 / (a (T.off t + n) : ℝ)) atTop (𝓝 0) :=
    (tendsto_one_div_a T.a_mono).comp
      (tendsto_atTop_atTop.2 fun b => ⟨b, fun n hn => by omega⟩)
  filter_upwards [h1.eventually (gt_mem_nhds hε)] with n hn
  exact (T.child_ann t n).trans ((ann_subset_ball _ _).trans (ball_subset_ball hn.le))

/-- The children's discs eventually enter every neighbourhood of the parent point. -/
theorem eventually_child_subset_open (t : List ℕ) {U : Set ℂ} (hU : IsOpen U)
    (ht : T.d t ∈ U) : ∀ᶠ n in atTop, closedBall (T.d (n :: t)) (T.ρ (n :: t)) ⊆ U := by
  obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 hU _ ht
  filter_upwards [T.eventually_child_subset t hε] with n hn
  exact hn.trans hεU

/-- The half-radius closed discs are nested. -/
theorem closedBall_half_subset (t : List ℕ) (n : ℕ) :
    closedBall (T.d (n :: t)) (T.ρ (n :: t) / 2) ⊆ closedBall (T.d t) (T.ρ t / 2) :=
  (closedBall_subset_closedBall (by linarith [T.ρ_pos (n :: t)])).trans
    ((T.child_subset_ball_half t n).trans ball_subset_closedBall)

/-! #### The set `E` -/

/-- The closure of the points of the tree descending from `u`. -/
def Ebar (u : List ℕ) : Set ℂ := treeCl (fun t => {T.d t}) u

/-- The paper's Cantor set `E`, the closure of the points of the tree. -/
def E : Set ℂ := closure (range T.d)

/-- `E` is the closure over the whole tree. -/
theorem E_eq_Ebar_nil : T.E = T.Ebar [] := by
  simp only [E, range, Ebar, treeCl, List.append_nil, iUnion_singleton_eq_range]

/-- The sets `Ebar u` are closed. -/
theorem isClosed_Ebar (u : List ℕ) : IsClosed (T.Ebar u) := isClosed_treeCl _ _

/-- The descendants of `u` lie in `Ebar u`. -/
theorem d_mem_Ebar (v u : List ℕ) : T.d (v ++ u) ∈ T.Ebar u :=
  subset_treeCl (fun t => {T.d t}) v u rfl

/-- `Ebar u` lies in the half-radius closed disc of `u`. -/
theorem Ebar_subset_closedBall (u : List ℕ) : T.Ebar u ⊆ closedBall (T.d u) (T.ρ u / 2) :=
  treeCl_subset (B := fun u => closedBall (T.d u) (T.ρ u / 2)) (fun _ => isClosed_closedBall)
    (fun w => singleton_subset_iff.2 (mem_closedBall_self (half_pos (T.ρ_pos w)).le))
    T.closedBall_half_subset u

/-- `Ebar u` is `d u` together with the `Ebar` of the children. -/
theorem Ebar_eq (u : List ℕ) : T.Ebar u = {T.d u} ∪ ⋃ n, T.Ebar (n :: u) :=
  treeCl_eq (B := fun u => closedBall (T.d u) (T.ρ u / 2)) (fun _ => isClosed_singleton)
    (fun _ => isClosed_closedBall)
    (fun w => singleton_subset_iff.2 (mem_closedBall_self (half_pos (T.ρ_pos w)).le))
    T.closedBall_half_subset
    (fun w U hU hRU => by
      filter_upwards [T.eventually_child_subset_open w hU (hRU rfl)] with n hn
      exact (closedBall_subset_closedBall (half_le_self (T.ρ_pos (n :: w)).le)).trans hn) u

/-- `Ebar` of a child lies in `Ebar` of the parent. -/
theorem Ebar_cons_subset (n : ℕ) (u : List ℕ) : T.Ebar (n :: u) ⊆ T.Ebar u :=
  treeCl_cons_subset _ n u

/-- Each `Ebar u` lies in `E`. -/
theorem Ebar_subset_E (u : List ℕ) : T.Ebar u ⊆ T.E := by
  rw [E_eq_Ebar_nil]
  have := treeCl_append_subset (fun t => ({T.d t} : Set ℂ)) u []
  rw [List.append_nil] at this
  exact this

/-- `Ebar` of a child lies in the open disc of the child. -/
theorem Ebar_cons_subset_ball (n : ℕ) (u : List ℕ) :
    T.Ebar (n :: u) ⊆ ball (T.d (n :: u)) (T.ρ (n :: u)) :=
  (T.Ebar_subset_closedBall _).trans (closedBall_subset_ball (by linarith [T.ρ_pos (n :: u)]))

/-- `Ebar u` lies in the open disc of `u`. -/
theorem Ebar_subset_ball (u : List ℕ) : T.Ebar u ⊆ ball (T.d u) (T.ρ u) :=
  (T.Ebar_subset_closedBall _).trans (closedBall_subset_ball (by linarith [T.ρ_pos u]))

/-- The parent point is not in `Ebar` of a child. -/
theorem notMem_Ebar_cons (n : ℕ) (u : List ℕ) : T.d u ∉ T.Ebar (n :: u) :=
  fun h => T.center_notMem_child u n (ball_subset_closedBall (T.Ebar_cons_subset_ball n u h))

/-- `Ebar` of distinct children are disjoint. -/
theorem disjoint_Ebar_cons (u : List ℕ) {n n' : ℕ} (h : n ≠ n') :
    Disjoint (T.Ebar (n :: u)) (T.Ebar (n' :: u)) :=
  (T.disjoint_child u h).mono ((T.Ebar_cons_subset_ball n u).trans ball_subset_closedBall)
    ((T.Ebar_cons_subset_ball n' u).trans ball_subset_closedBall)

/-- The trace of `E` on the closed disc of `t` is `Ebar t`. -/
theorem E_inter_closedBall (t : List ℕ) : T.E ∩ closedBall (T.d t) (T.ρ t) ⊆ T.Ebar t := by
  induction t with
  | nil => exact fun z hz => T.E_eq_Ebar_nil ▸ hz.1
  | cons n t ih =>
    rintro z ⟨hzE, hzB⟩
    have hz' : z ∈ T.Ebar t :=
      ih ⟨hzE, closedBall_subset_closedBall (half_le_self (T.ρ_pos t).le)
        (ball_subset_closedBall (T.child_subset_ball_half t n hzB))⟩
    rw [Ebar_eq] at hz'
    rcases hz' with hz' | hz'
    · rw [mem_singleton_iff] at hz'
      subst hz'
      exact absurd hzB (T.center_notMem_child t n)
    · obtain ⟨k, hk⟩ := mem_iUnion.1 hz'
      by_cases hkn : k = n
      · subst hkn; exact hk
      · exact absurd hzB (Set.disjoint_left.1 (T.disjoint_child t hkn)
          (ball_subset_closedBall (T.Ebar_cons_subset_ball k t hk)))

/-- `Ebar t` is the trace of `E` on the open disc of `t`. -/
theorem Ebar_eq_inter_ball (t : List ℕ) : T.Ebar t = T.E ∩ ball (T.d t) (T.ρ t) :=
  Subset.antisymm (subset_inter (T.Ebar_subset_E t) (T.Ebar_subset_ball t))
    (fun _ hz => T.E_inter_closedBall t ⟨hz.1, ball_subset_closedBall hz.2⟩)

/-- If `d t` descends from `u` in the sense of `Ebar`, then `u` is a suffix of `t`. -/
theorem suffix_of_d_mem_Ebar (u : List ℕ) : ∀ t : List ℕ, T.d t ∈ T.Ebar u → ∃ v, t = v ++ u := by
  induction u with
  | nil => exact fun t _ => ⟨t, by simp only [List.append_nil]⟩
  | cons k u ih =>
    intro t h
    obtain ⟨v, rfl⟩ := ih t (T.Ebar_cons_subset k u h)
    rcases List.eq_nil_or_concat v with rfl | ⟨v', j, rfl⟩
    · exact absurd h (T.notMem_Ebar_cons k u)
    · have hj : T.d (v' ++ j :: u) ∈ T.Ebar (j :: u) := T.d_mem_Ebar v' (j :: u)
      have heq : v'.concat j ++ u = v' ++ j :: u := by simp only [List.concat_eq_append,
          List.append_assoc, List.cons_append, List.nil_append]
      rw [heq] at h ⊢
      by_cases hjk : j = k
      · subst hjk; exact ⟨v', rfl⟩
      · exact absurd h (Set.disjoint_left.1 (T.disjoint_Ebar_cons u hjk) hj)

/-- Distinct tuples give distinct points. -/
theorem d_injective : Function.Injective T.d := by
  intro t u h
  obtain ⟨v, hv⟩ := T.suffix_of_d_mem_Ebar u t (h ▸ T.d_mem_Ebar [] u)
  obtain ⟨w, hw⟩ := T.suffix_of_d_mem_Ebar t u (h ▸ T.d_mem_Ebar [] t)
  have hl := congrArg List.length hv
  have hl' := congrArg List.length hw
  simp only [List.length_append] at hl hl'
  have : v = [] := List.eq_nil_of_length_eq_zero (by omega)
  simpa only [this, List.nil_append] using hv

/-- A point of `E` which is not a point of the tree lies in some `Ebar u` of every level. -/
theorem exists_level (z : ℂ) (hz : z ∈ T.E) (hzd : z ∉ range T.d) :
    ∀ k, ∃ u : List ℕ, u.length = k ∧ z ∈ T.Ebar u := by
  intro k
  induction k with
  | zero => exact ⟨[], rfl, T.E_eq_Ebar_nil ▸ hz⟩
  | succ k ih =>
    obtain ⟨u, hu, hzu⟩ := ih
    rw [Ebar_eq] at hzu
    rcases hzu with h | h
    · exact absurd ⟨u, (mem_singleton_iff.1 h).symm⟩ hzd
    · obtain ⟨n, hn⟩ := mem_iUnion.1 h
      exact ⟨n :: u, by simp [hu], hn⟩

/-- The points of the tree lie in `E`. -/
theorem range_d_subset_E : range T.d ⊆ T.E := subset_closure

/-- `E` lies in `K` when `K` is closed. -/
theorem E_subset (hK : IsClosed K) : T.E ⊆ K :=
  closure_minimal (range_subset_iff.2 fun t => (T.d_mem t).1) hK

/-- `E` is compact. -/
theorem isCompact_E : IsCompact T.E := by
  refine Metric.isCompact_of_isClosed_isBounded isClosed_closure ?_
  rw [E_eq_Ebar_nil]
  exact isBounded_closedBall.subset (T.Ebar_subset_closedBall [])

/-- `E` misses `C`. -/
theorem disjoint_E (hCP : Disjoint C P) : Disjoint T.E C := by
  rw [Set.disjoint_left]
  intro z hzE hzC
  have hzd : z ∉ range T.d := by
    rintro ⟨t, rfl⟩
    exact Set.disjoint_left.1 hCP hzC (T.d_mem t).2
  obtain ⟨k, hk⟩ := T.avoid z hzC
  obtain ⟨u, hu, hzu⟩ := T.exists_level z hzE hzd k
  exact hk u hu.ge ((closedBall_subset_closedBall (by linarith [T.ρ_pos u]))
    (T.Ebar_subset_closedBall u hzu))

/-- `Ebar u` is clopen in `E`. -/
theorem isClopen_preimage_Ebar (u : List ℕ) :
    IsClopen (((↑) : T.E → ℂ) ⁻¹' T.Ebar u) := by
  refine ⟨(T.isClosed_Ebar u).preimage continuous_subtypeVal, ?_⟩
  have : ((↑) : T.E → ℂ) ⁻¹' T.Ebar u = ((↑) : T.E → ℂ) ⁻¹' ball (T.d u) (T.ρ u) := by
    ext x
    simp only [mem_preimage, Ebar_eq_inter_ball, mem_inter_iff, x.property, true_and]
  rw [this]
  exact isOpen_ball.preimage continuous_subtypeVal

/-- `E` is zero-dimensional. -/
theorem zeroDimensionalSpace_E : ZeroDimensionalSpace T.E := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ h => h.isOpen) ?_
  intro x U hxU hU
  obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 hU x hxU
  by_cases hx : (x : ℂ) ∈ range T.d
  · obtain ⟨u, hu⟩ := hx
    obtain ⟨N, hN⟩ := eventually_atTop.1 (T.eventually_child_subset u hε)
    refine ⟨((↑) : T.E → ℂ) ⁻¹' T.Ebar u \ ⋃ n ∈ Finset.range N,
      ((↑) : T.E → ℂ) ⁻¹' T.Ebar (n :: u), ?_, ?_, ?_⟩
    · exact (T.isClopen_preimage_Ebar u).diff
        (isClopen_biUnion_finset fun n _ => T.isClopen_preimage_Ebar (n :: u))
    · refine ⟨by simpa only [mem_preimage, List.nil_append, hu] using T.d_mem_Ebar [] u, ?_⟩
      simp only [mem_iUnion, mem_preimage, not_exists]
      intro n _ h
      exact T.notMem_Ebar_cons n u (hu ▸ h)
    · rintro y ⟨hy1, hy2⟩
      apply hεU
      simp only [mem_iUnion, mem_preimage, not_exists] at hy2
      rw [mem_preimage, Ebar_eq] at hy1
      rw [mem_ball, Subtype.dist_eq, ← hu]
      rcases hy1 with h | h
      · rw [mem_singleton_iff.1 h, dist_self]; exact hε
      · obtain ⟨n, hn⟩ := mem_iUnion.1 h
        have hnN : N ≤ n := by
          by_contra hlt
          exact hy2 n (Finset.mem_range.2 (not_le.1 hlt)) hn
        exact hN n hnN (ball_subset_closedBall (T.Ebar_cons_subset_ball n u hn))
  · obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
    obtain ⟨u, hu, hxu⟩ := T.exists_level x x.property hx k
    refine ⟨((↑) : T.E → ℂ) ⁻¹' T.Ebar u, T.isClopen_preimage_Ebar u, hxu, ?_⟩
    intro y hy
    apply hεU
    have h1 := T.Ebar_subset_closedBall u hy
    have h2 := T.Ebar_subset_closedBall u hxu
    rw [mem_closedBall] at h1 h2
    have h3 := T.ρ_le u
    rw [hu] at h3
    rw [mem_ball, Subtype.dist_eq]
    calc dist (y : ℂ) x ≤ dist (y : ℂ) (T.d u) + dist (x : ℂ) (T.d u) :=
          dist_triangle_right _ _ _
      _ ≤ T.ρ u := by linarith
      _ < ε := lt_of_le_of_lt h3 hk

/-! #### The sets `F t` and the closure `Fstar` -/

/-- The paper's `F_x` for `x = d t`: the closed disc of radius `ρ t / 2` around `d t` minus the
open discs of the children. -/
def F (t : List ℕ) : Set ℂ :=
  closedBall (T.d t) (T.ρ t / 2) \ ⋃ n, ball (T.d (n :: t)) (T.ρ (n :: t))

/-- The sets `F t` are closed. -/
theorem isClosed_F (t : List ℕ) : IsClosed (T.F t) :=
  isClosed_closedBall.sdiff (isOpen_iUnion fun _ => isOpen_ball)

/-- `d t` lies in `F t`. -/
theorem d_mem_F (t : List ℕ) : T.d t ∈ T.F t := by
  refine ⟨mem_closedBall_self (half_pos (T.ρ_pos t)).le, ?_⟩
  simp only [mem_iUnion, not_exists]
  exact fun n h => T.center_notMem_child t n (ball_subset_closedBall h)

/-- `F t` misses the open discs of the children of `t`. -/
theorem notMem_ball_child_of_mem_F {t : List ℕ} {z : ℂ} (hz : z ∈ T.F t) (n : ℕ) :
    z ∉ ball (T.d (n :: t)) (T.ρ (n :: t)) := fun h => hz.2 (mem_iUnion.2 ⟨n, h⟩)

/-- Near `d t`, the points outside all annuli around `d t` lie in `F t`. -/
theorem ball_diff_ann_subset_F (t : List ℕ) :
    ball (T.d t) (T.ρ t / 2) \ ⋃ n, ann a (T.d t) n ⊆ T.F t := by
  rintro z ⟨hz, hzA⟩
  refine ⟨ball_subset_closedBall hz, ?_⟩
  simp only [mem_iUnion, not_exists] at hzA ⊢
  exact fun n h => hzA _ (T.child_ann t n (ball_subset_closedBall h))

/-- Near `d t ∉ Q`, the rational circle through `d t` lies in `F t`. -/
theorem ratCircle_inter_ball_subset_F (t : List ℕ) (ht : T.d t ∉ Q) (c : RatCircleIdx)
    (hc : T.d t ∈ ratCircle c) : ratCircle c ∩ ball (T.d t) (T.ρ t / 2) ⊆ T.F t := by
  rintro z ⟨hzc, hz⟩
  refine ⟨ball_subset_closedBall hz, ?_⟩
  simp only [mem_iUnion, not_exists]
  exact fun n h => Set.disjoint_left.1 (T.child_circle t n ht c hc) (ball_subset_closedBall h) hzc

/-- The only point of the tree in `F t` is `d t`. -/
theorem eq_of_d_mem_F {t w : List ℕ} (h : T.d w ∈ T.F t) : w = t := by
  have hE : T.d w ∈ T.Ebar t := T.E_inter_closedBall t
    ⟨T.range_d_subset_E ⟨w, rfl⟩, closedBall_subset_closedBall (half_le_self (T.ρ_pos t).le) h.1⟩
  obtain ⟨v, rfl⟩ := T.suffix_of_d_mem_Ebar t w hE
  rcases List.eq_nil_or_concat v with rfl | ⟨v', n, rfl⟩
  · rfl
  · have heq : v'.concat n ++ t = v' ++ n :: t := by simp only [List.concat_eq_append,
      List.append_assoc, List.cons_append, List.nil_append]
    rw [heq] at h
    exact absurd (T.Ebar_cons_subset_ball n t (T.d_mem_Ebar v' (n :: t)))
      (T.notMem_ball_child_of_mem_F h n)

/-- The piece of `Fstar` attached to `t`: the vertical segment over `d t` and the horizontal
piece `F t × {mid t}`. -/
def Rf (t : List ℕ) : Set (ℂ × ℝ) := ({T.d t} ×ˢ Icc (lft t) (rgt t)) ∪ (T.F t ×ˢ {mid t})

/-- The closed bound of the pieces of `Fstar` descending from `t`. -/
def Bf (t : List ℕ) : Set (ℂ × ℝ) := closedBall (T.d t) (T.ρ t / 2) ×ˢ Icc (lft t) (rgt t)

/-- The pieces `Rf t` are closed. -/
theorem isClosed_Rf (t : List ℕ) : IsClosed (T.Rf t) :=
  (isClosed_singleton.prod isClosed_Icc).union ((T.isClosed_F t).prod isClosed_singleton)

/-- The bounds `Bf t` are closed. -/
theorem isClosed_Bf (t : List ℕ) : IsClosed (T.Bf t) := isClosed_closedBall.prod isClosed_Icc

/-- The segment over `d t` lies in `Bf t`. -/
theorem seg_subset_Bf (t : List ℕ) : {T.d t} ×ˢ Icc (lft t) (rgt t) ⊆ T.Bf t :=
  prod_mono (singleton_subset_iff.2 (mem_closedBall_self (half_pos (T.ρ_pos t)).le)) le_rfl

/-- The piece `Rf t` lies in `Bf t`. -/
theorem Rf_subset_Bf (t : List ℕ) : T.Rf t ⊆ T.Bf t :=
  union_subset (T.seg_subset_Bf t) (prod_mono (fun _ hz => hz.1)
    (singleton_subset_iff.2 ⟨lft_le_mid t, mid_le_rgt t⟩))

/-- The bounds `Bf` are nested. -/
theorem Bf_cons_subset (t : List ℕ) (n : ℕ) : T.Bf (n :: t) ⊆ T.Bf t :=
  prod_mono (T.closedBall_half_subset t n) (Icc_cons_subset t n)

/-- The bounds `Bf` lie over `[0, 1]`. -/
theorem Bf_subset (t : List ℕ) : T.Bf t ⊆ univ ×ˢ Icc 0 1 :=
  prod_mono (subset_univ _) (Icc_subset_unit t)

/-- The bounds of the children eventually enter every neighbourhood of the segment over the
parent. -/
theorem Bf_eventually (t : List ℕ) {U : Set (ℂ × ℝ)} (hU : IsOpen U)
    (h : {T.d t} ×ˢ Icc (lft t) (rgt t) ⊆ U) : ∀ᶠ n in atTop, T.Bf (n :: t) ⊆ U := by
  obtain ⟨u', v', hu', -, hdu, hIv, huv⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_Icc hU h
  filter_upwards [T.eventually_child_subset_open t hu' (hdu rfl)] with n hn
  exact (prod_mono ((closedBall_subset_closedBall (half_le_self (T.ρ_pos (n :: t)).le)).trans hn)
    ((Icc_cons_subset t n).trans hIv)).trans huv

/-- The closure of the pieces `Rf v` over the descendants `v` of `u`. -/
def FstarU (u : List ℕ) : Set (ℂ × ℝ) := treeCl T.Rf u

/-- The closed set `Fstar ⊆ ℂ × [0, 1]` (our version of the paper's `F`). -/
def Fstar : Set (ℂ × ℝ) := T.FstarU []

/-- The closure `T` of the union of the vertical segments (the paper's `T`). -/
def Tseg : Set (ℂ × ℝ) := treeCl (fun t => {T.d t} ×ˢ Icc (lft t) (rgt t)) []

/-- The decomposition of `FstarU u` along the children of `u`. -/
theorem FstarU_eq (u : List ℕ) : T.FstarU u = T.Rf u ∪ ⋃ n, T.FstarU (n :: u) :=
  treeCl_eq T.isClosed_Rf T.isClosed_Bf T.Rf_subset_Bf T.Bf_cons_subset
    (fun w _ hU hRU => T.Bf_eventually w hU (subset_union_left.trans hRU)) u

/-- `FstarU u` lies in `Bf u`. -/
theorem FstarU_subset_Bf (u : List ℕ) : T.FstarU u ⊆ T.Bf u :=
  treeCl_subset T.isClosed_Bf T.Rf_subset_Bf T.Bf_cons_subset u

/-- `Fstar` is closed. -/
theorem isClosed_Fstar : IsClosed T.Fstar := isClosed_treeCl _ _

/-- `Fstar` lies over `[0, 1]`. -/
theorem Fstar_subset : T.Fstar ⊆ univ ×ˢ Icc 0 1 :=
  (T.FstarU_subset_Bf []).trans (T.Bf_subset [])

/-- Each piece `Rf t` lies in `Fstar`. -/
theorem Rf_subset_Fstar (t : List ℕ) : T.Rf t ⊆ T.Fstar := by
  have := subset_treeCl T.Rf t []
  rw [List.append_nil] at this
  exact this

/-- The horizontal piece `F t × {mid t}` lies in `Fstar`. -/
theorem mem_Fstar_of_mem_F {t : List ℕ} {z : ℂ} (hz : z ∈ T.F t) : (z, mid t) ∈ T.Fstar :=
  T.Rf_subset_Fstar t (Or.inr ⟨hz, rfl⟩)

/-- `(d t, mid t)` lies in `Fstar`. -/
theorem d_mem_Fstar (t : List ℕ) : (T.d t, mid t) ∈ T.Fstar := T.mem_Fstar_of_mem_F (T.d_mem_F t)

/-- `Tseg` is closed. -/
theorem isClosed_Tseg : IsClosed T.Tseg := isClosed_treeCl _ _

/-- The segment over `d t` lies in `Tseg`. -/
theorem seg_subset_Tseg (t : List ℕ) : {T.d t} ×ˢ Icc (lft t) (rgt t) ⊆ T.Tseg := by
  have := subset_treeCl (fun t => {T.d t} ×ˢ Icc (lft t) (rgt t)) t []
  rw [List.append_nil] at this
  exact this

/-- `Tseg` lies in `Fstar`. -/
theorem Tseg_subset_Fstar : T.Tseg ⊆ T.Fstar :=
  closure_mono (iUnion_mono fun _ => subset_union_left)

/-- `Tseg` lies over `[0, 1]`. -/
theorem Tseg_subset : T.Tseg ⊆ univ ×ˢ Icc 0 1 := T.Tseg_subset_Fstar.trans T.Fstar_subset

/-- `Tseg` lies over `E`. -/
theorem fst_mem_E_of_mem_Tseg {p : ℂ × ℝ} (hp : p ∈ T.Tseg) : p.1 ∈ T.E := by
  refine closure_minimal (s := ⋃ v : List ℕ, {T.d (v ++ [])} ×ˢ Icc (lft (v ++ []))
    (rgt (v ++ []))) (t := Prod.fst ⁻¹' T.E) ?_ (isClosed_closure.preimage continuous_fst) hp
  refine iUnion_subset fun v => ?_
  rintro ⟨z, s⟩ ⟨hz, -⟩
  rw [mem_singleton_iff] at hz
  subst hz
  exact T.range_d_subset_E ⟨_, rfl⟩

/-- `FstarU` of a child lies over the open disc of the child. -/
theorem mem_ball_of_mem_FstarU_cons {u : List ℕ} {n : ℕ} {p : ℂ × ℝ}
    (hp : p ∈ T.FstarU (n :: u)) : p.1 ∈ ball (T.d (n :: u)) (T.ρ (n :: u)) :=
  closedBall_subset_ball (half_lt_self (T.ρ_pos (n :: u))) (T.FstarU_subset_Bf _ hp).1

/-- Over a point outside the tree, the fibre of `Fstar` has at most one point. -/
theorem Fstar_fibre_unique {z : ℂ} (hz : z ∉ range T.d) {s s' : ℝ} (hs : (z, s) ∈ T.Fstar)
    (hs' : (z, s') ∈ T.Fstar) : s = s' := by
  by_contra hne
  have hRf : ∀ {u : List ℕ} {x : ℝ}, (z, x) ∈ T.Rf u → z ∈ T.F u ∧ x = mid u := by
    intro u x h
    rcases h with ⟨h1, -⟩ | ⟨h1, h2⟩
    · exact absurd ⟨u, (mem_singleton_iff.1 h1).symm⟩ hz
    · exact ⟨h1, h2⟩
  have step : ∀ k, ∃ u : List ℕ, u.length = k ∧ (z, s) ∈ T.FstarU u ∧ (z, s') ∈ T.FstarU u := by
    intro k
    induction k with
    | zero => exact ⟨[], rfl, hs, hs'⟩
    | succ k ih =>
      obtain ⟨u, hu, h1, h2⟩ := ih
      rw [FstarU_eq] at h1 h2
      rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2
      · exact absurd ((hRf h1).2.trans (hRf h2).2.symm) hne
      · obtain ⟨n, hn⟩ := mem_iUnion.1 h2
        exact absurd (T.mem_ball_of_mem_FstarU_cons hn)
          (T.notMem_ball_child_of_mem_F (hRf h1).1 n)
      · obtain ⟨n, hn⟩ := mem_iUnion.1 h1
        exact absurd (T.mem_ball_of_mem_FstarU_cons hn)
          (T.notMem_ball_child_of_mem_F (hRf h2).1 n)
      · obtain ⟨n, hn⟩ := mem_iUnion.1 h1
        obtain ⟨n', hn'⟩ := mem_iUnion.1 h2
        have hnn : n = n' := by
          by_contra hnn
          have e1 : z ∈ ball (T.d (n :: u)) (T.ρ (n :: u)) := T.mem_ball_of_mem_FstarU_cons hn
          have e2 : z ∈ ball (T.d (n' :: u)) (T.ρ (n' :: u)) :=
            T.mem_ball_of_mem_FstarU_cons hn'
          exact Set.disjoint_left.1 (T.disjoint_child u hnn)
            (ball_subset_closedBall e1) (ball_subset_closedBall e2)
        subst hnn
        exact ⟨n :: u, by simp [hu], hn, hn'⟩
  have hpos : 0 < |s - s'| := abs_pos.2 (sub_ne_zero.2 hne)
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hpos (show (1 / 2 : ℝ) < 1 by norm_num)
  obtain ⟨u, hu, h1, h2⟩ := step k
  have i1 := (T.FstarU_subset_Bf u h1).2
  have i2 := (T.FstarU_subset_Bf u h2).2
  have hlen : rgt u - lft u = (1 / 2 : ℝ) ^ k := by rw [rgt_sub_lft, hu]
  have : |s - s'| ≤ (1 / 2 : ℝ) ^ k := by
    rw [abs_le]
    constructor <;> linarith [i1.1, i1.2, i2.1, i2.2]
  linarith

end DiscTree

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_009

-- Source: TbeOp1242/DimTools/Separation.lean
section _Consolidated_010

/-!
# Separating closed sets by open sets whose frontiers avoid a zero-dimensional set

In a completely normal space `X`, let `Z ⊆ X` be a Lindelöf zero-dimensional subspace. Any two
disjoint closed sets `A`, `B` can be separated by an open set `V ⊇ A` whose closure misses `B` and
whose frontier misses `Z` (`exists_open_frontier_disjoint`). In the formalization of
M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76,
this lemma and its consequences below stand in for the Urysohn inequality and the countable sum
theorem, which the paper quotes from Engelking without proof. The argument is a standard one of
dimension theory, reconstructed here in our own words.

Consequences:

* `largeInductiveDimLe_succ_of_closed_disjoint`: if every closed set missing `Z` has `Ind ≤ n`,
  then `Ind X ≤ n + 1`;
* `smallInductiveDimLe_of_largeInductiveDimLe`: in a `T₁` space `ind ≤ Ind` (for the bounds
  as defined here only `T₁` is needed).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u w

variable {X : Type u} [TopologicalSpace X]

/-- In a completely normal space, two separated sets have disjoint open neighbourhoods. -/
theorem exists_disjoint_open_of_separated [CompletelyNormalSpace X] {S T : Set X}
    (h₁ : Disjoint (closure S) T) (h₂ : Disjoint S (closure T)) :
    ∃ G H : Set X, IsOpen G ∧ IsOpen H ∧ S ⊆ G ∧ T ⊆ H ∧ Disjoint G H :=
  separatedNhds_iff_disjoint.2 (completely_normal h₁ h₂) |> fun ⟨G, H, hG, hH, hSG, hTH, hGH⟩ ↦
    ⟨G, H, hG, hH, hSG, hTH, hGH⟩

/-- **Separation lemma.** In a completely normal space, let `Z` be a Lindelöf zero-dimensional
subspace and `A`, `B` disjoint closed sets. There is an open `V ⊇ A` whose closure misses `B`
and whose frontier misses `Z`. -/
theorem exists_open_frontier_disjoint [CompletelyNormalSpace X] {Z A B : Set X}
    [ZeroDimensionalSpace Z] [LindelofSpace Z] (hA : IsClosed A) (hB : IsClosed B)
    (hAB : Disjoint A B) :
    ∃ V : Set X, IsOpen V ∧ A ⊆ V ∧ Disjoint (closure V) B ∧ Disjoint (frontier V) Z := by
  obtain ⟨U₀, W₀, hU₀, hW₀, hAU₀, hBW₀, hUW₀⟩ := normal_separation hA hB hAB
  obtain ⟨U₁, hU₁, hAU₁, hU₁c⟩ := normal_exists_closure_subset hA hU₀ hAU₀
  obtain ⟨W₁, hW₁, hBW₁, hW₁c⟩ := normal_exists_closure_subset hB hW₀ hBW₀
  have hcl : Disjoint (closure U₁) (closure W₁) := hUW₀.mono hU₁c hW₁c
  -- a clopen partition of `Z` separating its traces on the two closures
  obtain ⟨C, hC, hUC, hCW⟩ := (largeInductiveDimLe_zero_iff.1
    (largeInductiveDimLe_zero_of_lindelof (X := Z)))
    (Subtype.val ⁻¹' closure U₁) (Subtype.val ⁻¹' closure W₁)
    (isClosed_closure.preimage continuous_subtypeVal)
    (isClosed_closure.preimage continuous_subtypeVal) (hcl.preimage _)
  set C' : Set X := Subtype.val '' C with hC'
  set D' : Set X := Subtype.val '' Cᶜ with hD'
  have hC'Z : C' ⊆ Z := by rintro _ ⟨z, _, rfl⟩; exact z.property
  have hD'Z : D' ⊆ Z := by rintro _ ⟨z, _, rfl⟩; exact z.property
  have hZCD : Z ⊆ C' ∪ D' := by
    intro x hx
    by_cases hxC : (⟨x, hx⟩ : Z) ∈ C
    · exact Or.inl ⟨_, hxC, rfl⟩
    · exact Or.inr ⟨_, hxC, rfl⟩
  have hCD : Disjoint C' D' := disjoint_image_of_injective Subtype.val_injective
    disjoint_compl_right
  -- the closure of `C'` meets `Z` only in `C'`, and likewise for `D'`
  have hclC : closure C' ∩ Z ⊆ C' := by
    rintro x ⟨hx, hxZ⟩
    have : (⟨x, hxZ⟩ : Z) ∈ closure C := by
      rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
      exact hx
    rw [hC.1.closure_eq] at this
    exact ⟨_, this, rfl⟩
  have hclD : closure D' ∩ Z ⊆ D' := by
    rintro x ⟨hx, hxZ⟩
    have : (⟨x, hxZ⟩ : Z) ∈ closure Cᶜ := by
      rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
      exact hx
    rw [hC.compl.1.closure_eq] at this
    exact ⟨_, this, rfl⟩
  -- `closure U₁` misses `D'`, `closure W₁` misses `C'`
  have hUD : Disjoint (closure U₁) D' := by
    refine disjoint_left.2 fun x hx ⟨z, hz, hzx⟩ ↦ hz (hUC ?_)
    change z.val ∈ closure U₁
    rw [hzx]; exact hx
  have hWC : Disjoint (closure W₁) C' := by
    refine disjoint_left.2 fun x hx ⟨z, hz, hzx⟩ ↦ disjoint_left.1 hCW hz ?_
    change z.val ∈ closure W₁
    rw [hzx]; exact hx
  -- `closure C'` misses `W₁` and `closure D'` misses `U₁` (these are open)
  have hCW₁ : Disjoint (closure C') W₁ :=
    (hWC.symm.mono_right subset_closure).closure_left hW₁
  have hDU₁ : Disjoint (closure D') U₁ :=
    (hUD.symm.mono_right subset_closure).closure_left hU₁
  have hsep₁ : Disjoint (closure (U₁ ∪ C')) (W₁ ∪ D') := by
    rw [closure_union, disjoint_union_left, disjoint_union_right, disjoint_union_right]
    refine ⟨⟨hcl.mono_right subset_closure, hUD⟩, hCW₁, ?_⟩
    refine disjoint_left.2 fun x hx hxD ↦ disjoint_left.1 hCD (hclC ⟨hx, hD'Z hxD⟩) hxD
  have hsep₂ : Disjoint (U₁ ∪ C') (closure (W₁ ∪ D')) := by
    rw [closure_union, disjoint_union_left, disjoint_union_right, disjoint_union_right]
    refine ⟨⟨hcl.mono_left subset_closure, hDU₁.symm⟩, hWC.symm, ?_⟩
    refine disjoint_left.2 fun x hxC hx ↦ disjoint_left.1 hCD hxC (hclD ⟨hx, hC'Z hxC⟩)
  obtain ⟨G, H, hG, hH, hSG, hTH, hGH⟩ := exists_disjoint_open_of_separated hsep₁ hsep₂
  have hclGH : Disjoint (closure G) H := hGH.closure_left hH
  refine ⟨G, hG, fun x hx ↦ hSG (Or.inl (hAU₁ hx)), ?_, ?_⟩
  · exact hclGH.mono_right fun x hx ↦ hTH (Or.inl (hBW₁ hx))
  · refine disjoint_left.2 fun x hfr hxZ ↦ ?_
    rw [hG.frontier_eq] at hfr
    rcases hZCD hxZ with hxC | hxD
    · exact hfr.2 (hSG (Or.inr hxC))
    · exact disjoint_left.1 hclGH hfr.1 (hTH (Or.inr hxD))

/-- **Inductive step.** In a completely normal space, if `Z` is a Lindelöf zero-dimensional
subspace and every closed set disjoint from `Z` has `Ind ≤ n`, then `Ind X ≤ n + 1`. -/
theorem largeInductiveDimLe_succ_of_closed_disjoint [CompletelyNormalSpace X] {n : ℕ}
    (Z : Set X) [ZeroDimensionalSpace Z] [LindelofSpace Z]
    (h : ∀ F : Set X, IsClosed F → Disjoint F Z → LargeInductiveDimLe n F) :
    LargeInductiveDimLe (n + 1) X := by
  intro F U hF hU hFU
  obtain ⟨V, hV, hFV, hVB, hVZ⟩ := exists_open_frontier_disjoint (Z := Z) hF hU.isClosed_compl
    (subset_compl_iff_disjoint_right.1 (by rwa [compl_compl]))
  refine ⟨V, hV, hFV, fun x hx ↦ ?_, h _ isClosed_frontier hVZ⟩
  by_contra hxU
  exact disjoint_left.1 hVB (subset_closure hx) hxU

/-- In a `T₁` space, `Ind ≤ n` implies `ind ≤ n`. -/
theorem smallInductiveDimLe_of_largeInductiveDimLe {n : ℕ} {Y : Type w} [TopologicalSpace Y]
    [T1Space Y] (h : LargeInductiveDimLe n Y) : SmallInductiveDimLe n Y := by
  induction n generalizing Y with
  | zero =>
    intro x U hU hx
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h {x} U isClosed_singleton hU (singleton_subset_iff.2 hx)
    exact ⟨V, hV, hxV rfl, hVU, hfr⟩
  | succ n ih =>
    intro x U hU hx
    obtain ⟨V, hV, hxV, hVU, hfr⟩ := h {x} U isClosed_singleton hU (singleton_subset_iff.2 hx)
    exact ⟨V, hV, hxV rfl, hVU, ih hfr⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_010

-- Source: TbeOp1242/InvLimit.lean
section _Consolidated_011

/-!
# Covering dimension of the supremum of a decreasing sequence of topologies

Let `t 0 ≥ t 1 ≥ ⋯` be topologies on a set `X` (in Mathlib's order, so each `t (m + 1)` is
finer than `t m`), each metrizable of covering dimension at most `n`, and let
`τ = ⨅ m, t m` be their supremum in the usual sense (the coarsest topology finer than all of
them). If `τ` is normal, then `τ` also has covering dimension at most `n`
(`coveringDimLe_iInf_of_antitone`; the case `n = 1` is `coveringDimLe_one_iInf_of_antitone`).

Charalambous (*Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76) uses at
this point his inverse-limit theorem (Proc. Amer. Math. Soc. 58 (1976), Prop. 1), which we have
not read. The argument below is our own, not taken from the source. Sketch: every `τ`-open
set `U i` is the increasing union of its `t m`-interiors `V i m`; write `O m = ⋃ i, V i m`.
Cozero functions for the `O m` give `t m`-open sets `K m` and `t m`-closed sets `C m` with
`K m ⊆ C m ⊆ K (m + 1) ∩ O (m + 1)`, `C m ⊆ O m` and `⋃ m, K m = X`. The "rings"
`R m = C m \ ⋃ j < m, K j` are `t m`-closed, cover `X`, form a `τ`-locally finite family, and
only consecutive rings meet. On each ring we choose, inductively and with the extension lemma
of `InvLimitTools.lean` (applied in `t (m + 1)`), closed sets `F m i ⊆ R m ∩ V i m` covering
the ring, of order at most `n + 1`, such that near the seam `R m ∩ R (m + 1)` the two
consecutive families together still have order at most `n + 1`. The unions `⋃ m, F m i` are
`τ`-closed, lie in `U i`, cover `X` and have order at most `n + 1`; a swelling in the normal
space `(X, τ)` turns them into the required open refinement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

universe u

variable {X : Type u}

/-- An open set of a coarser topology is open in a finer one. -/
theorem isOpen_of_le {t₁ t₂ : TopologicalSpace X} (h : t₁ ≤ t₂) {s : Set X}
    (hs : IsOpen[t₂] s) : IsOpen[t₁] s :=
  TopologicalSpace.le_def.1 h s hs

/-- A closed set of a coarser topology is closed in a finer one. -/
theorem isClosed_of_le {t₁ t₂ : TopologicalSpace X} (h : t₁ ≤ t₂) {s : Set X}
    (hs : IsClosed[t₂] s) : IsClosed[t₁] s :=
  @IsClosed.mk X t₁ s (isOpen_of_le h (@IsClosed.isOpen_compl X t₂ s hs))

/-- A point of a set open in the supremum of a decreasing sequence of topologies lies in the
interior of that set for one of the topologies. -/
theorem exists_mem_interior_of_isOpen_iInf (t : ℕ → TopologicalSpace X) (ht : Antitone t)
    {U : Set X} (hU : IsOpen[⨅ m, t m] U) {x : X} (hx : x ∈ U) :
    ∃ m, x ∈ @interior X (t m) U := by
  have h : U ∈ @nhds X (⨅ m, t m) x := @IsOpen.mem_nhds X (⨅ m, t m) _ _ hU hx
  rw [nhds_iInf, Filter.mem_iInf_of_directed] at h
  · obtain ⟨m, hm⟩ := h
    exact ⟨m, (@mem_interior_iff_mem_nhds X (t m) _ _).2 hm⟩
  · intro a b
    exact ⟨max a b, nhds_mono (ht (le_max_left a b)), nhds_mono (ht (le_max_right a b))⟩

/-- In a metrizable space every open set is a cozero set. -/
theorem exists_cozero {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y] {O : Set Y}
    (hO : IsOpen O) : ∃ φ : Y → ℝ, Continuous φ ∧ ∀ x, 0 < φ x ↔ x ∈ O := by
  let _ := metrizableSpaceMetric Y
  by_cases h : Oᶜ.Nonempty
  · refine ⟨fun x ↦ Metric.infDist x Oᶜ, Metric.continuous_infDist_pt _, fun x ↦ ?_⟩
    rw [← Metric.infDist_pos_iff_notMem_closure h, hO.isClosed_compl.closure_eq,
      mem_compl_iff, not_not]
  · have hO' : O = univ := by simpa only [not_nonempty_iff_eq_empty, compl_empty_iff] using h
    exact ⟨fun _ ↦ 1, continuous_const, fun x ↦ by simp only [zero_lt_one, hO', mem_univ]⟩

/-- Exhaustion of a decreasing sequence of metrizable topologies by nested sets. Given
increasing sets `O m`, `t m`-open and covering `X`, there are `t m`-open `K m` and
`t m`-closed `C m` with `K m ⊆ C m ⊆ K (m + 1)`, `C m ⊆ O m` and `⋃ m, K m = X`. -/
theorem exists_exhaustion (t : ℕ → TopologicalSpace X) (ht : Antitone t)
    (hmet : ∀ m, @MetrizableSpace X (t m)) (O : ℕ → Set X) (hO : ∀ m, IsOpen[t m] (O m))
    (hOmono : Monotone O) (hOcov : ⋃ m, O m = univ) :
    ∃ K C : ℕ → Set X, (∀ m, IsOpen[t m] (K m)) ∧ (∀ m, IsClosed[t m] (C m)) ∧
      (∀ m, K m ⊆ C m) ∧ (∀ m, C m ⊆ K (m + 1)) ∧ (∀ m, C m ⊆ O m) ∧ ⋃ m, K m = univ := by
  have hφ := fun m ↦ @exists_cozero X (t m) (hmet m) (O m) (hO m)
  choose φ hφc hφpos using hφ
  let ψ : ℕ → X → ℝ := fun m ↦ Nat.rec (φ 0) (fun j ψj x ↦ max (ψj x) (φ (j + 1) x)) m
  have hψs : ∀ m x, ψ (m + 1) x = max (ψ m x) (φ (m + 1) x) := fun _ _ ↦ rfl
  have hψc : ∀ m, Continuous[t m, _] (ψ m) := by
    intro m
    induction m with
    | zero => exact hφc 0
    | succ m ih =>
      have h1 : Continuous[t (m + 1), _] (ψ m) := continuous_le_dom (ht m.le_succ) ih
      let _ := t (m + 1)
      exact h1.max (hφc (m + 1))
  have hψO : ∀ m x, 0 < ψ m x → x ∈ O m := by
    intro m
    induction m with
    | zero => exact fun x hx ↦ (hφpos 0 x).1 hx
    | succ m ih =>
      intro x hx
      rw [hψs] at hx
      rcases lt_max_iff.1 hx with h | h
      · exact hOmono m.le_succ (ih x h)
      · exact (hφpos (m + 1) x).1 h
  have hψmono : ∀ x, Monotone fun m ↦ ψ m x := fun x ↦
    monotone_nat_of_le_succ fun m ↦ by rw [hψs]; exact le_max_left _ _
  have hφψ : ∀ m x, φ m x ≤ ψ m x := by
    intro m x
    cases m with
    | zero => exact le_rfl
    | succ m => rw [hψs]; exact le_max_right _ _
  refine ⟨fun m ↦ {x | 1 / ((m : ℝ) + 1) < ψ m x}, fun m ↦ {x | 1 / ((m : ℝ) + 1) ≤ ψ m x},
    fun m ↦ ?_, fun m ↦ ?_, fun m x hx ↦ ?_, fun m x hx ↦ ?_, fun m x hx ↦ ?_, ?_⟩
  · let _ := t m
    exact isOpen_lt continuous_const (hψc m)
  · let _ := t m
    exact isClosed_le continuous_const (hψc m)
  · change 1 / ((m : ℝ) + 1) < ψ m x at hx
    change 1 / ((m : ℝ) + 1) ≤ ψ m x
    exact hx.le
  · change 1 / (((m + 1 : ℕ) : ℝ) + 1) < ψ (m + 1) x
    have h1 : 1 / (((m + 1 : ℕ) : ℝ) + 1) < 1 / ((m : ℝ) + 1) := by
      push_cast
      exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
    exact h1.trans_le (hx.trans (hψmono x m.le_succ))
  · exact hψO m x (lt_of_lt_of_le (by positivity) hx)
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hOcov ▸ mem_univ x)
    have hpos := (hφpos j x).2 hj
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hpos
    refine mem_iUnion.2 ⟨max N j, ?_⟩
    change 1 / (((max N j : ℕ) : ℝ) + 1) < ψ (max N j) x
    have h1 : 1 / (((max N j : ℕ) : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by
      gcongr
      exact_mod_cast le_max_left N j
    exact h1.trans_lt (hN.trans_le ((hφψ j x).trans (hψmono x (le_max_right N j))))

/-- The conditions on the `m`-th stage of the inductive construction: closed sets of `t m`
inside the ring `R m` and the open sets `V i m`, covering the ring, of order at most
`n + 1`. -/
def StageOK (t : ℕ → TopologicalSpace X) (R : ℕ → Set X) {k : ℕ} (V : Fin k → ℕ → Set X)
    (n m : ℕ) (F : Fin k → Set X) : Prop :=
  (∀ i, IsClosed[t m] (F i)) ∧ (∀ i, F i ⊆ R m ∩ V i m) ∧ R m ⊆ (⋃ i, F i) ∧
    ∀ x, {i : Fin k | x ∈ F i}.ncard ≤ n + 1

/-- The inductive construction on the rings. -/
theorem exists_stages {n k : ℕ} (t : ℕ → TopologicalSpace X) (ht : Antitone t)
    (hnorm : ∀ m, @NormalSpace X (t m)) (hdim : ∀ m, @TopologyByExample.CoveringDimLe X (t m) n)
    (R : ℕ → Set X) (hR : ∀ m, IsClosed[t m] (R m)) (V : Fin k → ℕ → Set X)
    (hV : ∀ i m, IsOpen[t m] (V i m)) (hVmono : ∀ i, Monotone (V i))
    (hRV : ∀ m, R m ⊆ ⋃ i, V i m) :
    ∃ F : ℕ → Fin k → Set X, (∀ m, StageOK t R V n m (F m)) ∧
      ∀ m, ∀ x ∈ R m ∩ R (m + 1), {i : Fin k | x ∈ F m i ∨ x ∈ F (m + 1) i}.ncard ≤ n + 1 := by
  have step : ∀ m (F : Fin k → Set X), StageOK t R V n m F → ∃ F' : Fin k → Set X,
      StageOK t R V n (m + 1) F' ∧
      ∀ x ∈ R m ∩ R (m + 1), {i : Fin k | x ∈ F i ∨ x ∈ F' i}.ncard ≤ n + 1 := by
    intro m F ⟨hFc, hFsub, hFcov, hFord⟩
    have hle : t (m + 1) ≤ t m := ht m.le_succ
    have hT : IsClosed[t (m + 1)] (R m ∩ R (m + 1)) := by
      let _ := t (m + 1)
      exact (isClosed_of_le hle (hR m)).inter (hR (m + 1))
    have hH : ∀ i, IsClosed[t (m + 1)] (F i ∩ R (m + 1)) := fun i ↦ by
      let _ := t (m + 1)
      exact (isClosed_of_le hle (hFc i)).inter (hR (m + 1))
    obtain ⟨F', hF'c, hF'sub, hF'cov, hF'ord, hseam⟩ :=
      @exists_closed_extension X (t (m + 1)) (hnorm (m + 1)) n (hdim (m + 1)) (R (m + 1))
        (R m ∩ R (m + 1)) (hR (m + 1)) hT inter_subset_right k (fun i ↦ V i (m + 1))
        (fun i ↦ F i ∩ R (m + 1)) (fun i ↦ hV i (m + 1)) (hRV (m + 1)) hH
        (fun i x hx ↦ ⟨((hFsub i) hx.1).1, hx.2⟩)
        (fun i x hx ↦ hVmono i m.le_succ ((hFsub i) hx.1).2)
        (fun x hx ↦ by
          obtain ⟨i, hi⟩ := mem_iUnion.1 (hFcov hx.1)
          exact mem_iUnion.2 ⟨i, hi, hx.2⟩)
        (fun x ↦ (ncard_le_ncard (fun i hi ↦ (show x ∈ F i ∩ R (m + 1) from hi).1)
          (toFinite _)).trans (hFord x))
    refine ⟨F', ⟨hF'c, hF'sub, hF'cov, hF'ord⟩, fun x hx ↦ ?_⟩
    refine (ncard_le_ncard ?_ (toFinite _)).trans (hseam x hx)
    intro i hi
    rcases hi with h | h
    · exact Or.inl ⟨h, hx.2⟩
    · exact Or.inr h
  have init : ∃ F : Fin k → Set X, StageOK t R V n 0 F := by
    obtain ⟨S, hSc, hSsub, hScov, hSord⟩ :=
      @exists_closed_shrink_rel X (t 0) (hnorm 0) n (hdim 0) (R 0) (hR 0) k (fun i ↦ V i 0)
        (fun i ↦ hV i 0) (hRV 0)
    exact ⟨S, hSc, hSsub, hScov, hSord⟩
  obtain ⟨F0, hF0⟩ := init
  choose! nxt hnxt using step
  let F : ℕ → Fin k → Set X := fun m ↦ Nat.rec F0 (fun j Fj ↦ nxt j Fj) m
  have hFs : ∀ m, F (m + 1) = nxt m (F m) := fun _ ↦ rfl
  have hFok : ∀ m, StageOK t R V n m (F m) := by
    intro m
    induction m with
    | zero => exact hF0
    | succ m ih => rw [hFs]; exact (hnxt m (F m) ih).1
  exact ⟨F, hFok, fun m x hx ↦ by rw [hFs]; exact (hnxt m (F m) (hFok m)).2 x hx⟩

/-- **Covering dimension of the supremum of a decreasing sequence of topologies.** If
`t (m + 1) ≤ t m` for all `m`, each `t m` is metrizable with covering dimension at most `n`,
and the supremum `⨅ m, t m` is normal, then it has covering dimension at most `n`. -/
theorem coveringDimLe_iInf_of_antitone {n : ℕ} (t : ℕ → TopologicalSpace X)
    (hmono : ∀ m, t (m + 1) ≤ t m) (hmet : ∀ m, @MetrizableSpace X (t m))
    (hdim : ∀ m, @OpenProblems.CoveringDimLe n X (t m))
    (hnorm : @NormalSpace X (⨅ m, t m)) : @OpenProblems.CoveringDimLe n X (⨅ m, t m) := by
  have ht : Antitone t := antitone_nat_of_succ_le hmono
  have hτ : ∀ m, (⨅ m, t m) ≤ t m := iInf_le t
  intro k U hUo hUcov
  -- the `t m`-interiors of the members of the cover
  let V : Fin k → ℕ → Set X := fun i m ↦ @interior X (t m) (U i)
  have hV : ∀ i m, IsOpen[t m] (V i m) := fun i m ↦ @isOpen_interior X (t m) _
  have hVU : ∀ i m, V i m ⊆ U i := fun i m ↦ @interior_subset X (t m) _
  have hVmono : ∀ i, Monotone (V i) := fun i a b hab ↦
    @interior_maximal X (t b) _ _ (hVU i a) (isOpen_of_le (ht hab) (hV i a))
  let O : ℕ → Set X := fun m ↦ ⋃ i, V i m
  have hO : ∀ m, IsOpen[t m] (O m) := fun m ↦ @isOpen_iUnion X _ (t m) _ fun i ↦ hV i m
  have hOmono : Monotone O := fun a b hab ↦ iUnion_mono fun i ↦ hVmono i hab
  have hOcov : ⋃ m, O m = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hUcov ▸ mem_univ x)
    obtain ⟨m, hm⟩ := exists_mem_interior_of_isOpen_iInf t ht (hUo i) hi
    exact mem_iUnion.2 ⟨m, mem_iUnion.2 ⟨i, hm⟩⟩
  obtain ⟨K, C, hK, hC, hKC, hCK, hCO, hKcov⟩ := exists_exhaustion t ht hmet O hO hOmono hOcov
  -- the rings
  let R : ℕ → Set X := fun m ↦ C m ∩ ⋂ (j : ℕ) (_ : j < m), (K j)ᶜ
  have hR : ∀ m, IsClosed[t m] (R m) := by
    intro m
    let _ := t m
    exact (hC m).inter (isClosed_iInter fun j ↦ isClosed_iInter fun hj ↦
      (isOpen_of_le (ht (le_of_lt hj)) (hK j)).isClosed_compl)
  have hRcov : ∀ x, ∃ m, x ∈ R m := by
    intro x
    have hex : ∃ m, x ∈ C m := by
      obtain ⟨m, hm⟩ := mem_iUnion.1 (hKcov ▸ mem_univ x)
      exact ⟨m, hKC m hm⟩
    classical
    refine ⟨Nat.find hex, Nat.find_spec hex, mem_iInter₂.2 fun j hj hxj ↦ ?_⟩
    exact Nat.find_min hex hj (hKC j hxj)
  have hRdisj : ∀ m m' x, m + 2 ≤ m' → x ∈ R m → x ∉ R m' := by
    intro m m' x hmm' hx hx'
    exact mem_iInter₂.1 hx'.2 (m + 1) (by omega) (hCK m hx.1)
  have hKR : ∀ m m' x, m < m' → x ∈ K m → x ∉ R m' := fun m m' x hmm' hx hx' ↦
    mem_iInter₂.1 hx'.2 m hmm' hx
  have hRV : ∀ m, R m ⊆ ⋃ i, V i m := fun m x hx ↦ hCO m hx.1
  have hnorm' : ∀ m, @NormalSpace X (t m) := fun m ↦ by
    let _ := t m
    have _ := hmet m
    infer_instance
  have hdim' : ∀ m, @TopologyByExample.CoveringDimLe X (t m) n := fun m ↦
    @coveringDimLe_shrink_of_coveringDimLe X (t m) n (hdim m)
  obtain ⟨F, hFok, hFseam⟩ := exists_stages t ht hnorm' hdim' R hR V hV hVmono hRV
  -- the glued closed cover
  let E : Fin k → Set X := fun i ↦ ⋃ m, F m i
  have hFR : ∀ m i, F m i ⊆ R m := fun m i x hx ↦ ((hFok m).2.1 i hx).1
  have hEc : ∀ i, IsClosed[⨅ m, t m] (E i) := by
    intro i
    refine @LocallyFinite.isClosed_iUnion ℕ X (⨅ m, t m) _ ?_
      fun m ↦ isClosed_of_le (hτ m) ((hFok m).1 i)
    intro x
    obtain ⟨m₀, hm₀⟩ := mem_iUnion.1 (hKcov ▸ mem_univ x)
    refine ⟨K m₀, @IsOpen.mem_nhds X (⨅ m, t m) _ _ (isOpen_of_le (hτ m₀) (hK m₀)) hm₀,
      (finite_Iic m₀).subset fun m hm ↦ ?_⟩
    obtain ⟨y, hyF, hyK⟩ := hm
    by_contra hlt
    exact hKR m₀ m y (lt_of_not_ge hlt) hyK (hFR m i hyF)
  have hEU : ∀ i, E i ⊆ U i := fun i ↦ iUnion_subset fun m x hx ↦
    hVU i m ((hFok m).2.1 i hx).2
  have hEcov : ∀ x, ∃ i, x ∈ E i := by
    intro x
    obtain ⟨m, hm⟩ := hRcov x
    obtain ⟨i, hi⟩ := mem_iUnion.1 ((hFok m).2.2.1 hm)
    exact ⟨i, mem_iUnion.2 ⟨m, hi⟩⟩
  have hEord : ∀ x, {i : Fin k | x ∈ E i}.ncard ≤ n + 1 := by
    intro x
    classical
    have hex : ∃ m, x ∈ R m := hRcov x
    set m₀ := Nat.find hex with hm₀def
    have hx₀ : x ∈ R m₀ := Nat.find_spec hex
    have hrange : ∀ m i, x ∈ F m i → m = m₀ ∨ m = m₀ + 1 := by
      intro m i hxm
      have hxR := hFR m i hxm
      have h1 : m₀ ≤ m := Nat.find_min' hex hxR
      have h2 : m ≤ m₀ + 1 := by
        by_contra h
        exact hRdisj m₀ m x (by omega) hx₀ hxR
      omega
    by_cases h1 : x ∈ R (m₀ + 1)
    · refine (ncard_le_ncard ?_ (toFinite _)).trans (hFseam m₀ x ⟨hx₀, h1⟩)
      intro i hi
      obtain ⟨m, hm⟩ := mem_iUnion.1 hi
      rcases hrange m i hm with rfl | rfl
      · exact Or.inl hm
      · exact Or.inr hm
    · refine (ncard_le_ncard ?_ (toFinite _)).trans ((hFok m₀).2.2.2 x)
      intro i hi
      obtain ⟨m, hm⟩ := mem_iUnion.1 hi
      rcases hrange m i hm with rfl | rfl
      · exact hm
      · exact absurd (hFR _ i hm) h1
  -- swell in the normal space `(X, ⨅ m, t m)`
  obtain ⟨G, hGo, hEG, hGU, hGord⟩ :=
    @exists_open_swelling_order X (⨅ m, t m) hnorm k (n + 1) E U hEc hUo hEU hEord
  refine ⟨k, G, fun j ↦ ⟨hGo j, j, fun x hx ↦ hGU j ((@subset_closure X (⨅ m, t m) (G j)) hx)⟩,
    ?_, fun x ↦ ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi⟩ := hEcov x
    exact mem_iUnion.2 ⟨i, hEG i hi⟩
  · exact (ncard_le_ncard (fun i hi ↦ (@subset_closure X (⨅ m, t m) (G i)) hi) (toFinite _)).trans
      (hGord x)

/-- **B1.** The supremum of a decreasing sequence of metrizable topologies of covering
dimension at most `1` has covering dimension at most `1`, provided it is normal. -/
theorem coveringDimLe_one_iInf_of_antitone (t : ℕ → TopologicalSpace X)
    (hmono : ∀ m, t (m + 1) ≤ t m) (hmet : ∀ m, @MetrizableSpace X (t m))
    (hdim : ∀ m, @OpenProblems.CoveringDimLe 1 X (t m))
    (hnorm : @NormalSpace X (⨅ m, t m)) : @OpenProblems.CoveringDimLe 1 X (⨅ m, t m) :=
  coveringDimLe_iInf_of_antitone t hmono hmet hdim hnorm

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_011

-- Source: TbeOp1242/FamilyIndex.lean
section _Consolidated_012

/-!
# A family of continua and almost disjoint annulus systems

Section 4 of M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192
(2006) 67–76, enumerates all proper continua in the plane as `K α` and attaches to each an
almost disjoint infinite subset of `ℕ`. We realise this (`exists_familyHyp`) with the index
type `ProperContinuum` of compact connected nontrivial subsets of `ℂ`:

* a closed subset of `ℂ` is determined by the set of members of a fixed countable base that it
  meets, which gives an injection `ProperContinuum → (ℕ → Bool)` (`code_injective`);
* to `x : ℕ → Bool` we attach the sequence `codeSeq x` with `codeSeq x 0 = 1` and
  `codeSeq x (n + 1) = 2 * codeSeq x n + x n` (the binary number `1 x₀ x₁ … x_{n-1}`). It is
  strictly increasing, `codeSeq x n` lies in `[2 ^ n, 2 ^ (n + 1))` and determines `x i` for
  `i < n`, so the ranges for distinct `x` meet in a finite set.

This is the standard construction of an almost disjoint family of size continuum, written in
our own words.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-! ### Binary codes -/

/-- The sequence of binary numbers `1 x₀ x₁ … x_{n-1}`. -/
def codeSeq (x : ℕ → Bool) : ℕ → ℕ
  | 0 => 1
  | n + 1 => 2 * codeSeq x n + (x n).toNat

/-- `codeSeq x n` lies in `[2 ^ n, 2 ^ (n + 1))`. -/
theorem codeSeq_bounds (x : ℕ → Bool) (n : ℕ) :
    2 ^ n ≤ codeSeq x n ∧ codeSeq x n < 2 ^ (n + 1) := by
  induction n with
  | zero => simp only [pow_zero, codeSeq, Std.le_refl, zero_add, pow_one, Order.lt_two_iff,
      and_self]
  | succ n ih =>
    have hb := Bool.toNat_le (x n)
    have h1 : 2 ^ (n + 1) = 2 * 2 ^ n := by ring
    have h2 : 2 ^ (n + 1 + 1) = 2 * 2 ^ (n + 1) := by ring
    simp only [codeSeq]
    omega

/-- `codeSeq x` is strictly increasing. -/
theorem codeSeq_strictMono (x : ℕ → Bool) : StrictMono (codeSeq x) := by
  refine strictMono_nat_of_lt_succ fun n ↦ ?_
  have := (codeSeq_bounds x n).1
  have := Nat.one_le_two_pow (n := n)
  simp only [codeSeq]
  omega

/-- Equal values of codes occur at equal positions. -/
theorem eq_of_codeSeq_eq {x y : ℕ → Bool} {n m : ℕ} (h : codeSeq x n = codeSeq y m) : n = m := by
  by_contra hnm
  rcases Nat.lt_or_gt_of_ne hnm with hlt | hlt
  · have h1 := (codeSeq_bounds x n).2
    have h2 := (codeSeq_bounds y m).1
    have : 2 ^ (n + 1) ≤ 2 ^ m := Nat.pow_le_pow_right (by norm_num) hlt
    omega
  · have h1 := (codeSeq_bounds y m).2
    have h2 := (codeSeq_bounds x n).1
    have : 2 ^ (m + 1) ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hlt
    omega

/-- Equal codes at position `n` come from sequences agreeing below `n`. -/
theorem eq_of_codeSeq_eq_of_lt {x y : ℕ → Bool} {n : ℕ} (h : codeSeq x n = codeSeq y n) :
    ∀ i < n, x i = y i := by
  induction n with
  | zero => intro i hi; omega
  | succ n ih =>
    simp only [codeSeq] at h
    have hx := Bool.toNat_le (x n)
    have hy := Bool.toNat_le (y n)
    have hc : codeSeq x n = codeSeq y n := by omega
    have hb : (x n).toNat = (y n).toNat := by omega
    intro i hi
    rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
    · exact ih hc i hi
    · cases hxi : x i <;> cases hyi : y i <;> simp_all

/-- The ranges of the codes of distinct sequences are almost disjoint. -/
theorem codeSeq_almostDisjoint {x y : ℕ → Bool} (hxy : x ≠ y) :
    (range (codeSeq x) ∩ range (codeSeq y)).Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.1 hxy
  refine ((finite_Iic k).image (codeSeq x)).subset ?_
  rintro _ ⟨⟨n, rfl⟩, ⟨m, hm⟩⟩
  have hnm := eq_of_codeSeq_eq hm
  rw [hnm] at hm
  refine ⟨n, mem_Iic.2 ?_, rfl⟩
  by_contra hkn
  exact hk (eq_of_codeSeq_eq_of_lt hm.symm k (by omega))

/-! ### Coding continua -/

/-- The proper continua in the plane: compact, connected subsets with at least two points. -/
def ProperContinuum : Type := {L : Set ℂ // IsCompact L ∧ IsConnected L ∧ L.Nontrivial}

/-- `ℂ` has a countable base enumerated by `ℕ`. -/
theorem exists_basis_enum : ∃ b : ℕ → Set ℂ, IsTopologicalBasis (range b) := by
  obtain ⟨B, hB, -, -⟩ := (isBasis_countableBasis ℂ).exists_subset_of_mem_open
    (mem_univ (0 : ℂ)) isOpen_univ
  obtain ⟨b, hb⟩ := (countable_countableBasis ℂ).exists_eq_range ⟨B, hB⟩
  exact ⟨b, hb ▸ isBasis_countableBasis ℂ⟩

/-- A fixed enumeration of a countable base of `ℂ`. -/
def basisEnum : ℕ → Set ℂ := exists_basis_enum.choose

/-- `basisEnum` enumerates a base of `ℂ`. -/
theorem isTopologicalBasis_basisEnum : IsTopologicalBasis (range basisEnum) :=
  exists_basis_enum.choose_spec

open Classical in
/-- The code of a proper continuum: which members of the base it meets. -/
def code (L : ProperContinuum) : ℕ → Bool := fun n ↦ decide (basisEnum n ∩ L.val).Nonempty

/-- A closed set meeting every basic set that `L₁` meets contains `L₁`. -/
theorem subset_of_meets {L₁ L₂ : Set ℂ} (h₂ : IsClosed L₂)
    (h : ∀ n, (basisEnum n ∩ L₁).Nonempty → (basisEnum n ∩ L₂).Nonempty) : L₁ ⊆ L₂ := by
  intro z hz
  by_contra hz₂
  obtain ⟨_, ⟨n, rfl⟩, hzn, hn⟩ :=
    isTopologicalBasis_basisEnum.exists_subset_of_mem_open hz₂ h₂.isOpen_compl
  obtain ⟨w, hw, hw₂⟩ := h n ⟨z, hzn, hz⟩
  exact hn hw hw₂

/-- Distinct proper continua have distinct codes. -/
theorem code_injective : Function.Injective code := by
  intro L₁ L₂ h
  have key : ∀ n, (basisEnum n ∩ L₁.val).Nonempty ↔ (basisEnum n ∩ L₂.val).Nonempty := by
    intro n
    have := congrFun h n
    simpa only [code, decide_eq_decide] using this
  apply Subtype.ext
  exact Subset.antisymm (subset_of_meets L₂.property.1.isClosed fun n ↦ (key n).1)
    (subset_of_meets L₁.property.1.isClosed fun n ↦ (key n).2)

/-- **FamilyIndex.** There is a family of continua and annulus systems satisfying the
hypotheses of Section 4: all proper continua, indexed by `ProperContinuum`, with the almost
disjoint annulus systems `codeSeq (code L)`. -/
theorem exists_familyHyp : ∃ (ι : Type) (K : ι → Set ℂ) (a : ι → ℕ → ℕ), FamilyHyp K a :=
  ⟨ProperContinuum, Subtype.val, fun L ↦ codeSeq (code L),
    { compact := fun L ↦ L.property.1
      connected := fun L ↦ L.property.2.1
      nontrivial := fun L ↦ L.property.2.2
      surj := fun L hc hconn hnt ↦ ⟨⟨L, hc, hconn, hnt⟩, rfl⟩
      strictMono := fun _ ↦ codeSeq_strictMono _
      pos := fun _ ↦ le_rfl
      almostDisjoint := fun _ _ hne ↦ codeSeq_almostDisjoint (code_injective.ne hne) }⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_012

-- Source: TbeOp1242/LowerLocal.lean
section _Consolidated_013

/-!
# Local structure of the topologies `tauJ data J`

For a family `data α : ThmOneData (K α) C (a α)` of outputs of Charalambous's Theorem 1
(M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76,
Sections 3 and 4) and a set `J` of indices, `tauJ data J` is the topology generated by the
euclidean topology and the graph topologies of the functions `(data α).g`, `α ∈ J`. We prove:

* `nhds_tauJ_eq_of_notMem`: at a point outside every exceptional set `D α` (`α ∈ J`), the
  neighbourhoods are euclidean; `nhdsWithin_tauJ_ratCircle`: at a point of `P \ Q`, the trace of
  the neighbourhoods on its rational circle is euclidean;
* `isCosmicSpace_tauJ`: the plane with `tauJ data J` is cosmic (a countable network is given by
  traces of a countable base on `ℂ \ P` and on the sets `S \ Q`, `S` a rational circle, together
  with the singletons of the countable set `Q`); hence it is hereditarily Lindelöf and
  completely normal, and so is its product with `ℝ`;
* `exists_countable_isOpen_tauJ`: every `tauJ data J`-open set is `tauJ data S`-open for a
  countable `S ⊆ J`; consequently a `tauJ data J`-open set differs from its euclidean interior
  by a countable set (`countable_diff_interior_tauJ`);
* `tendsto_seq_tauJ_compl` (the paper's Lemma 5, first half): the fixed sequences of
  Theorem 1 for `α` converge in `tauJ data {α}ᶜ`, by almost disjointness of the annulus
  systems;
* `tauJ_univ_eq`: `tauJ data univ = tauJ data {α}ᶜ ⊓ induced (data α).g`.

The type synonym `TauSp data J` carries the topology `tauJ data J`.

The paper obtains cosmicity and the countable reduction from its class `GT` of topologies
(Propositions 1 and 2 and the first paragraph of Section 4); we argue directly from the fields
of `ThmOneData`. The arguments are written in our own words.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

variable {ι : Type} {K : ι → Set ℂ} {C : Set ℂ} {a : ι → ℕ → ℕ}

/-- The plane carrying the topology `tauJ data J`. -/
def TauSp (_data : ∀ α, ThmOneData (K α) C (a α)) (_J : Set ι) : Type := ℂ

instance (data : ∀ α, ThmOneData (K α) C (a α)) (J : Set ι) :
    TopologicalSpace (TauSp data J) :=
  tauJ data J

variable (data : ∀ α, ThmOneData (K α) C (a α))

/-! ### Order properties and neighbourhoods -/

/-- `tauJ data J` refines the euclidean topology. -/
theorem tauJ_le (J : Set ι) : tauJ data J ≤ (inferInstance : TopologicalSpace ℂ) :=
  inf_le_left

/-- `tauJ data J` refines `σ α` for `α ∈ J`. -/
theorem tauJ_le_sigma {J : Set ι} {α : ι} (h : α ∈ J) : tauJ data J ≤ sigmaTop data α :=
  inf_le_right.trans (biInf_le _ h)

/-- `tauJ data J` is antitone in `J`. -/
theorem tauJ_anti {J J' : Set ι} (h : J ⊆ J') : tauJ data J' ≤ tauJ data J :=
  inf_le_inf_left _ (biInf_mono fun _ hi ↦ h hi)

/-- Open sets for a smaller index set are open for a larger one. -/
theorem isOpen_tauJ_mono {J J' : Set ι} (h : J ⊆ J') {G : Set ℂ} (hG : IsOpen[tauJ data J] G) :
    IsOpen[tauJ data J'] G :=
  TopologicalSpace.le_def.1 (tauJ_anti data h) G hG

/-- Euclidean open sets are `tauJ data J`-open. -/
theorem isOpen_tauJ_of_isOpen (J : Set ι) {G : Set ℂ} (hG : IsOpen G) : IsOpen[tauJ data J] G :=
  TopologicalSpace.le_def.1 (tauJ_le data J) G hG

/-- Euclidean closed sets are `tauJ data J`-closed. -/
theorem isClosed_tauJ_of_isClosed (J : Set ι) {F : Set ℂ} (hF : IsClosed F) :
    IsClosed[tauJ data J] F :=
  (@isOpen_compl_iff ℂ F (tauJ data J)).1 (isOpen_tauJ_of_isOpen data J hF.isOpen_compl)

/-- The neighbourhoods of `x` in `σ α`. -/
theorem nhds_sigmaTop (α : ι) (x : ℂ) :
    @nhds ℂ (sigmaTop data α) x = 𝓝 x ⊓ comap (data α).g (𝓝 ((data α).g x)) := by
  change @nhds ℂ ((inferInstance : TopologicalSpace ℂ) ⊓
    TopologicalSpace.induced (data α).g inferInstance) x = _
  rw [nhds_inf, nhds_induced]

/-- The neighbourhoods of `x` in `tauJ data J`. -/
theorem nhds_tauJ (J : Set ι) (x : ℂ) :
    @nhds ℂ (tauJ data J) x = 𝓝 x ⊓ ⨅ α ∈ J, @nhds ℂ (sigmaTop data α) x := by
  change @nhds ℂ ((inferInstance : TopologicalSpace ℂ) ⊓ ⨅ α ∈ J, sigmaTop data α) x = _
  rw [nhds_inf, nhds_iInf]
  simp_rw [nhds_iInf]

/-- **L1 (a).** Outside the exceptional sets `D α`, `α ∈ J`, the neighbourhoods of
`tauJ data J` are euclidean. -/
theorem nhds_tauJ_eq_of_notMem {J : Set ι} {x : ℂ} (hx : x ∉ ⋃ α ∈ J, (data α).D) :
    @nhds ℂ (tauJ data J) x = 𝓝 x := by
  rw [nhds_tauJ]
  refine inf_eq_left.2 (le_iInf₂ fun α hα ↦ ?_)
  rw [nhds_sigmaTop]
  refine le_inf le_rfl ((data α).g_contAt x fun h ↦ hx ?_).tendsto.le_comap
  exact mem_iUnion₂.2 ⟨α, hα, h⟩

/-- **L1 (b).** At a point of `P \ Q` the trace of the `tauJ data J`-neighbourhoods on its
rational circle is euclidean. -/
theorem nhdsWithin_tauJ_ratCircle (J : Set ι) {x : ℂ} (hx : x ∈ P \ Q) {c : RatCircleIdx}
    (hc : x ∈ ratCircle c) :
    @nhdsWithin ℂ (tauJ data J) x (ratCircle c) = 𝓝[ratCircle c] x := by
  change @nhds ℂ (tauJ data J) x ⊓ 𝓟 (ratCircle c) = 𝓝 x ⊓ 𝓟 (ratCircle c)
  rw [nhds_tauJ]
  refine le_antisymm (inf_le_inf_right _ inf_le_left) (le_inf (le_inf inf_le_left
    (le_iInf₂ fun α _ ↦ ?_)) inf_le_right)
  rw [nhds_sigmaTop]
  exact le_inf (inf_le_left) ((data α).g_circle x hx c hc).tendsto.le_comap

/-! ### Cosmicity -/

instance (J : Set ι) : RegularSpace (TauSp data J) := by
  change @RegularSpace ℂ ((inferInstance : TopologicalSpace ℂ) ⊓ ⨅ α ∈ J, sigmaTop data α)
  refine RegularSpace.inf inferInstance (regularSpace_iInf fun α ↦ regularSpace_iInf fun _ ↦ ?_)
  exact RegularSpace.inf inferInstance (regularSpace_induced _)

instance (J : Set ι) : T1Space (TauSp data J) :=
  t1Space_antitone (tauJ_le data J) (inferInstance : T1Space ℂ)

/-- The countable network of `tauJ data J`. -/
def tauNetwork : Set (Set ℂ) :=
  ((fun B ↦ B ∩ Pᶜ) '' countableBasis ℂ ∪
    image2 (fun B c ↦ B ∩ (ratCircle c \ Q)) (countableBasis ℂ) univ) ∪
    (fun q ↦ ({q} : Set ℂ)) '' Q

/-- The network `tauNetwork` is countable. -/
theorem tauNetwork_countable : (tauNetwork).Countable :=
  (((countable_countableBasis ℂ).image _).union
    ((countable_countableBasis ℂ).image2 countable_univ _)).union (Q_countable.image _)

/-- The network property of `tauNetwork`, stated on `ℂ`. -/
theorem exists_mem_tauNetwork (J : Set ι) (U : Set ℂ) (hU : IsOpen[tauJ data J] U) (x : ℂ)
    (hxU : x ∈ U) : ∃ N ∈ tauNetwork, x ∈ N ∧ N ⊆ U := by
  have hb := isBasis_countableBasis ℂ
  by_cases hxP : x ∈ P
  · by_cases hxQ : x ∈ Q
    · exact ⟨{x}, Or.inr ⟨x, hxQ, rfl⟩, rfl, singleton_subset_iff.2 hxU⟩
    · obtain ⟨c, hc, -⟩ := existsUnique_ratCircle_of_mem_P_diff_Q ⟨hxP, hxQ⟩
      have hUx : U ∈ @nhdsWithin ℂ (tauJ data J) x (ratCircle c) :=
        @mem_nhdsWithin_of_mem_nhds ℂ (tauJ data J) _ _ _ (@IsOpen.mem_nhds ℂ (tauJ data J) _ _ hU
          hxU)
      rw [nhdsWithin_tauJ_ratCircle data J ⟨hxP, hxQ⟩ hc, mem_nhdsWithin] at hUx
      obtain ⟨u, hu, hxu, huU⟩ := hUx
      obtain ⟨B, hB, hxB, hBu⟩ := hb.exists_subset_of_mem_open hxu hu
      refine ⟨B ∩ (ratCircle c \ Q), Or.inl (Or.inr ⟨B, hB, c, mem_univ _, rfl⟩),
        ⟨hxB, hc, hxQ⟩, fun z hz ↦ huU ⟨hBu hz.1, hz.2.1⟩⟩
  · have hxD : x ∉ ⋃ α ∈ J, (data α).D := fun h ↦ by
      obtain ⟨α, -, hα⟩ := mem_iUnion₂.1 h
      exact hxP ((data α).D_subset hα).2
    have hUx : U ∈ 𝓝 x := by
      rw [← nhds_tauJ_eq_of_notMem data hxD]
      exact @IsOpen.mem_nhds ℂ (tauJ data J) _ _ hU hxU
    obtain ⟨B, hB, hxB, hBU⟩ := hb.mem_nhds_iff.1 hUx
    exact ⟨B ∩ Pᶜ, Or.inl (Or.inl ⟨B, hB, rfl⟩), ⟨hxB, hxP⟩, fun z hz ↦ hBU hz.1⟩

/-- `tauNetwork` is a network for `tauJ data J`. -/
theorem isNetwork_tauNetwork (J : Set ι) : IsNetwork (X := TauSp data J) tauNetwork :=
  fun U hU x hxU ↦ exists_mem_tauNetwork data J U hU x hxU

/-- **L1 (c).** The plane with `tauJ data J` is cosmic. -/
theorem isCosmicSpace_tauJ (J : Set ι) : IsCosmicSpace (TauSp data J) :=
  ⟨inferInstance, inferInstance, tauNetwork, tauNetwork_countable, isNetwork_tauNetwork data J⟩

instance (J : Set ι) : HereditarilyLindelofSpace (TauSp data J) :=
  hereditarilyLindelofSpace_of_isCosmicSpace (isCosmicSpace_tauJ data J)

instance (J : Set ι) : CompletelyNormalSpace (TauSp data J) :=
  completelyNormalSpace_of_isCosmicSpace (isCosmicSpace_tauJ data J)

/-- The product of `(ℂ, tauJ data J)` with `ℝ` is cosmic. -/
theorem isCosmicSpace_tauJ_prod (J : Set ι) : IsCosmicSpace (TauSp data J × ℝ) :=
  isCosmicSpace_prod (isCosmicSpace_tauJ data J) exists_countable_network_of_secondCountable

/-- The product of `(ℂ, tauJ data J)` with `ℝ` is completely normal. -/
theorem completelyNormalSpace_tauJ_prod (J : Set ι) :
    @CompletelyNormalSpace (ℂ × ℝ) (@instTopologicalSpaceProd ℂ ℝ (tauJ data J) _) := by
  have h : CompletelyNormalSpace (TauSp data J × ℝ) :=
    completelyNormalSpace_of_isCosmicSpace (isCosmicSpace_tauJ_prod data J)
  exact h

/-! ### Countable reduction -/

/-- `tauJ data J` is the infimum of the topologies `tauJ data s` over finite `s ⊆ J`. -/
theorem tauJ_eq_iInf_finite (J : Set ι) :
    tauJ data J = ⨅ s : {s : Finset ι // (s : Set ι) ⊆ J}, tauJ data (s.val : Set ι) := by
  refine le_antisymm (le_iInf fun s ↦ tauJ_anti data s.property) (le_inf ?_ (le_iInf₂ ?_))
  · refine (iInf_le _ ⟨∅, by simp only [Finset.coe_empty, empty_subset]⟩).trans ?_
    exact tauJ_le data _
  · intro α hα
    refine (iInf_le _ ⟨{α}, by simpa using hα⟩).trans ?_
    exact tauJ_le_sigma data (by simp only [Finset.coe_singleton, mem_singleton_iff])

/-- **L2.** Every `tauJ data J`-open set is `tauJ data S`-open for some countable `S ⊆ J`. -/
theorem exists_countable_isOpen_tauJ {J : Set ι} {G : Set ℂ} (hG : IsOpen[tauJ data J] G) :
    ∃ S ⊆ J, S.Countable ∧ IsOpen[tauJ data S] G := by
  classical
  have key : ∀ x : G, ∃ s : Finset ι, (s : Set ι) ⊆ J ∧ G ∈ @nhds ℂ (tauJ data s) x := by
    intro x
    have hGx : G ∈ @nhds ℂ (tauJ data J) x := @IsOpen.mem_nhds ℂ (tauJ data J) _ _ hG x.property
    rw [tauJ_eq_iInf_finite, nhds_iInf] at hGx
    have hdir : Directed (· ≥ ·) fun s : {s : Finset ι // (s : Set ι) ⊆ J} ↦
        @nhds ℂ (tauJ data (s.val : Set ι)) x := by
      intro s t
      refine ⟨⟨s.val ∪ t.val, by simp [s.property, t.property]⟩, ?_, ?_⟩
      · exact nhds_mono (tauJ_anti data (by simp only [Finset.coe_union, le_sup_left]))
      · exact nhds_mono (tauJ_anti data (by simp only [Finset.coe_union, le_sup_right]))
    have : Nonempty {s : Finset ι // (s : Set ι) ⊆ J} := ⟨⟨∅, by simp⟩⟩
    obtain ⟨s, hs⟩ := (mem_iInf_of_directed hdir G).1 hGx
    exact ⟨s.val, s.property, hs⟩
  choose s hsJ hsG using key
  let N : G → Set ℂ := fun x ↦ @interior ℂ (tauJ data (s x)) G
  have hNo : ∀ x, IsOpen[tauJ data (s x)] (N x) := fun x ↦ @isOpen_interior ℂ (tauJ data _) _
  have hNG : ∀ x, N x ⊆ G := fun x ↦ @interior_subset ℂ (tauJ data _) _
  have hxN : ∀ x : G, (x : ℂ) ∈ N x := fun x ↦ @mem_interior_iff_mem_nhds ℂ (tauJ data _) _ _ |>.2
    (hsG x)
  obtain ⟨t, htc, hteq⟩ := eq_open_union_countable (X := TauSp data J) N
    fun x ↦ isOpen_tauJ_mono data (hsJ x) (hNo x)
  have hteq' : ⋃ i ∈ t, N i = ⋃ i, N i := hteq
  have hGeq : (⋃ x ∈ t, N x) = G := by
    rw [hteq']
    refine Subset.antisymm (iUnion_subset hNG) (fun z hz ↦ mem_iUnion.2 ⟨⟨z, hz⟩, hxN ⟨z, hz⟩⟩)
  refine ⟨⋃ x ∈ t, (s x : Set ι), iUnion₂_subset fun x _ ↦ hsJ x,
    htc.biUnion fun x _ ↦ (s x).countable_toSet, ?_⟩
  have hopen : IsOpen[tauJ data (⋃ x ∈ t, (s x : Set ι))] (⋃ x ∈ t, N x) := by
    refine @isOpen_biUnion ℂ _ (tauJ data _) _ _ fun x hx ↦ ?_
    exact isOpen_tauJ_mono data (subset_biUnion_of_mem (u := fun x ↦ (s x : Set ι)) hx) (hNo x)
  have key : ∀ S : Set ι, IsOpen[tauJ data S] (⋃ x ∈ t, N x) → IsOpen[tauJ data S] G :=
    fun S h ↦ hGeq ▸ h
  exact key _ hopen

/-- A `tauJ data J`-open set differs from its euclidean interior only at exceptional points of
countably many indices. -/
theorem exists_countable_diff_interior_subset {J : Set ι} {G : Set ℂ}
    (hG : IsOpen[tauJ data J] G) :
    ∃ S ⊆ J, S.Countable ∧ G \ interior G ⊆ ⋃ α ∈ S, (data α).D := by
  obtain ⟨S, hSJ, hSc, hSG⟩ := exists_countable_isOpen_tauJ data hG
  refine ⟨S, hSJ, hSc, fun x hx ↦ ?_⟩
  by_contra hxD
  apply hx.2
  rw [mem_interior_iff_mem_nhds, ← nhds_tauJ_eq_of_notMem data hxD]
  exact @IsOpen.mem_nhds ℂ (tauJ data S) _ _ hSG hx.1

/-- **L2 (consequence).** A `tauJ data J`-open set differs from its euclidean interior by a
countable set. -/
theorem countable_diff_interior_tauJ {J : Set ι} {G : Set ℂ} (hG : IsOpen[tauJ data J] G) :
    (G \ interior G).Countable := by
  obtain ⟨S, -, hSc, hsub⟩ := exists_countable_diff_interior_subset data hG
  exact (hSc.biUnion fun α _ ↦ (data α).D_countable).mono hsub

/-! ### Convergence of the fixed sequences (Lemma 5, first half) -/

/-- A strictly increasing sequence of naturals with `1 ≤ a 0` satisfies `m + 1 ≤ a m`. -/
theorem succ_le_of_strictMono {b : ℕ → ℕ} (hb : StrictMono b) (h0 : 1 ≤ b 0) (m : ℕ) :
    m + 1 ≤ b m := by
  induction m with
  | zero => simpa only [zero_add] using h0
  | succ m ih => have := hb (lt_add_one m); omega

/-- Two annuli around the same point that meet have the same index value. -/
theorem eq_of_mem_ann_of_mem_ann {b c : ℕ → ℕ} {x z : ℂ} {m n : ℕ} (h1 : z ∈ ann b x m)
    (h2 : z ∈ ann c x n) : b m = c n := by
  obtain ⟨h1l, h1r⟩ := h1
  obtain ⟨h2l, h2r⟩ := h2
  have key : ∀ p q : ℕ, p < q → 1 / ((p : ℝ) + 1) < dist z x → dist z x < 1 / (p : ℝ) →
      1 / ((q : ℝ) + 1) < dist z x → dist z x < 1 / (q : ℝ) → False := by
    intro p q hpq _ _ _ hq2
    have hp1 : (0 : ℝ) < (p : ℝ) + 1 := by positivity
    have hle : ((p : ℝ) + 1) ≤ (q : ℝ) := by exact_mod_cast hpq
    have : 1 / (q : ℝ) ≤ 1 / ((p : ℝ) + 1) := one_div_le_one_div_of_le hp1 hle
    linarith
  rcases lt_trichotomy (b m) (c n) with h | h | h
  · exact (key _ _ h h1l h1r h2l h2r).elim
  · exact h
  · exact (key _ _ h h2l h2r h1l h1r).elim

/-- The points of the `n`-th annulus of a system with `m + 1 ≤ b m` lie within `1 / (n + 1)`. -/
theorem dist_lt_of_mem_ann {b : ℕ → ℕ} (hb : ∀ m, m + 1 ≤ b m) {x z : ℂ} {n : ℕ}
    (h : z ∈ ann b x n) : dist z x < 1 / ((n : ℝ) + 1) := by
  have h1 : ((n : ℝ) + 1) ≤ (b n : ℝ) := by exact_mod_cast hb n
  have h0 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
  exact h.2.trans_le (one_div_le_one_div_of_le h0 h1)

/-- The fixed sequence attached to a point of `D α` converges to it in the euclidean
topology. -/
theorem tendsto_seq_nhds (hF : FamilyHyp K a) {α : ι} {x : ℂ} (hx : x ∈ (data α).D) :
    Tendsto ((data α).seq x) atTop (𝓝 x) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  refine ⟨N, fun n hn ↦ ?_⟩
  have hmem := ((data α).seq_mem x hx n).2
  have h := dist_lt_of_mem_ann (succ_le_of_strictMono (hF.strictMono α) (hF.pos α)) hmem
  have : 1 / (((data α).off x + n : ℕ) + 1 : ℝ) ≤ 1 / ((N : ℝ) + 1) := by
    apply one_div_le_one_div_of_le (by positivity)
    have : (N : ℝ) ≤ ((data α).off x + n : ℕ) := by exact_mod_cast (by omega)
    linarith
  linarith

/-- **L4 (Lemma 5, first half).** For `x ∈ D α`, the fixed sequence converges to `x` in
`tauJ data {α}ᶜ`. -/
theorem tendsto_seq_tauJ_compl (hF : FamilyHyp K a) {α : ι} {x : ℂ} (hx : x ∈ (data α).D) :
    Tendsto ((data α).seq x) atTop (@nhds ℂ (tauJ data {α}ᶜ) x) := by
  have he := tendsto_seq_nhds data hF hx
  rw [nhds_tauJ]
  refine tendsto_inf.2 ⟨he, tendsto_iInf.2 fun β ↦ tendsto_iInf.2 fun hβ ↦ ?_⟩
  rw [nhds_sigmaTop]
  refine tendsto_inf.2 ⟨he, tendsto_comap_iff.2 ?_⟩
  by_cases hxβ : x ∈ (data β).D
  · have hne : α ≠ β := fun h ↦ hβ (h ▸ rfl)
    set T := range (a α) ∩ range (a β)
    have hT : T.Finite := hF.almostDisjoint α β hne
    have hinj : Function.Injective fun n ↦ a α ((data α).off x + n) :=
      (hF.strictMono α).injective.comp (add_right_injective _)
    have hfin : ((fun n ↦ a α ((data α).off x + n)) ⁻¹' T).Finite :=
      hT.preimage hinj.injOn
    have hev : ∀ᶠ n in atTop, (data α).seq x n ∈ (⋃ m, ann (a β) x m)ᶜ := by
      rw [← Nat.cofinite_eq_atTop]
      filter_upwards [hfin.eventually_cofinite_notMem] with n hn
      intro hmem
      obtain ⟨m, hm⟩ := mem_iUnion.1 hmem
      apply hn
      have h1 := ((data α).seq_mem x hx n).2
      exact ⟨⟨_, rfl⟩, ⟨m, (eq_of_mem_ann_of_mem_ann h1 hm).symm⟩⟩
    exact ((data β).g_outside x hxβ).tendsto.comp (tendsto_nhdsWithin_iff.2 ⟨he, hev⟩)
  · exact ((data β).g_contAt x hxβ).tendsto.comp he

/-! ### Splitting off one index -/

/-- **L5.** `tauJ data univ = tauJ data {α}ᶜ ⊓ induced (data α).g`. -/
theorem tauJ_univ_eq (α : ι) :
    tauJ data univ = tauJ data {α}ᶜ ⊓ TopologicalSpace.induced (data α).g inferInstance := by
  refine le_antisymm (le_inf (tauJ_anti data (subset_univ _))
    ((tauJ_le_sigma data (mem_univ α)).trans inf_le_right)) (le_inf ?_ (le_iInf₂ fun β _ ↦ ?_))
  · exact inf_le_left.trans (tauJ_le data _)
  · by_cases hβ : β = α
    · subst hβ
      exact le_inf (inf_le_left.trans (tauJ_le data _)) inf_le_right
    · exact inf_le_left.trans (tauJ_le_sigma data hβ)

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_013

-- Source: TbeOp1242/PlaneGrid.lean
section _Consolidated_014

/-!
# A shifted rational grid missing the rational circles

For Charalambous's construction (Fund. Math. 192 (2006) 67–76) one removes from the plane a
countable dense set `C` disjoint from `P`. We choose `C` to be a shifted rational grid
`(x₀ + ℚ) × (y₀ + ℚ)`: the shift exists by the Baire category theorem, since the condition
"`(x₀ + p, y₀ + q)` lies on the rational circle `S`" puts `(x₀, y₀)` on a translate of `S`, a
closed set with empty interior, and there are countably many such conditions
(`exists_grid_shift`).

With this choice the final subspace `A = ℂ \ Cgrid` splits as `Q0 ∪ Q1`, where `Q0` consists of
the points with both coordinates off the grid and `Q1` of those with exactly one coordinate on
the grid, and both pieces are zero-dimensional:

* `Q0` has a base of rectangles bounded by grid lines, which are clopen in `Q0`;
* `Q1` has a base of rectangles bounded by the diagonal lines
  `(x - x₀) ∓ (y - y₀) = k` with `k` rational; on such a line `x` is on the grid exactly when
  `y` is, so these lines miss `Q1`.

The choice of a grid and of the pieces `Q0`, `Q1` is our arrangement: the paper takes an
arbitrary countable dense set. The diagonal rectangles for `Q1` are our own device (they avoid
a countable closed sum theorem).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Complex Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-- There is a shift `(x₀, y₀)` such that no point of the grid `(x₀ + ℚ) + (y₀ + ℚ) i` lies on a
rational circle. -/
theorem exists_grid_shift : ∃ x₀ y₀ : ℝ, ∀ p q : ℚ,
    ((x₀ + p : ℝ) : ℂ) + ((y₀ + q : ℝ) : ℂ) * I ∉ P := by
  let F : RatCircleIdx × ℚ × ℚ → Set ℂ := fun i =>
    sphere (i.1.centre - ((i.2.1 : ℂ) + (i.2.2 : ℂ) * I)) i.1.radius
  have hclosed : ∀ i, IsClosed (F i) := fun _ => isClosed_sphere
  have hint : ∀ i, interior (F i) = ∅ := fun i => interior_sphere _ i.1.radius_pos.ne'
  have hne : (⋃ i, F i) ≠ univ := by
    intro h
    obtain ⟨i, hi⟩ := nonempty_interior_of_iUnion_of_closed hclosed h
    rw [hint i] at hi
    exact hi.ne_empty rfl
  obtain ⟨z, hz⟩ := (ne_univ_iff_exists_notMem _).1 hne
  refine ⟨z.re, z.im, fun p q hP => ?_⟩
  obtain ⟨c, hc⟩ := mem_iUnion.1 hP
  apply hz
  refine mem_iUnion.2 ⟨(c, p, q), ?_⟩
  have hpt : ((z.re + p : ℝ) : ℂ) + ((z.im + q : ℝ) : ℂ) * I = z + ((p : ℂ) + (q : ℂ) * I) := by
    apply Complex.ext <;> simp
  rw [mem_ratCircle, hpt, dist_eq_norm] at hc
  rw [mem_sphere, dist_eq_norm]
  convert hc using 2
  ring

/-- The horizontal shift of the grid. -/
def x₀ : ℝ := exists_grid_shift.choose

/-- The vertical shift of the grid. -/
def y₀ : ℝ := exists_grid_shift.choose_spec.choose

/-- No grid point lies on a rational circle. -/
theorem gridPt_notMem_P (p q : ℚ) : ((x₀ + p : ℝ) : ℂ) + ((y₀ + q : ℝ) : ℂ) * I ∉ P :=
  exists_grid_shift.choose_spec.choose_spec p q

/-- `onGrid t s`: `s` lies in the shifted copy `t + ℚ` of the rationals. -/
def onGrid (t s : ℝ) : Prop := ∃ p : ℚ, s = t + p

/-- The grid `(x₀ + ℚ) × (y₀ + ℚ)`. -/
def Cgrid : Set ℂ := {z | onGrid x₀ z.re ∧ onGrid y₀ z.im}

/-- The underlying set of Charalambous's space: the plane minus the grid. -/
def A : Set ℂ := Cgridᶜ

/-- The points with both coordinates off the grid. -/
def Q0 : Set ℂ := {z | ¬ onGrid x₀ z.re ∧ ¬ onGrid y₀ z.im}

/-- The points of `A` with exactly one coordinate on the grid. -/
def Q1 : Set ℂ := A \ Q0

/-- Every point of the grid is a grid point `(x₀ + p) + (y₀ + q) i`. -/
theorem eq_gridPt_of_mem_Cgrid {z : ℂ} (hz : z ∈ Cgrid) :
    ∃ p q : ℚ, z = ((x₀ + p : ℝ) : ℂ) + ((y₀ + q : ℝ) : ℂ) * I := by
  obtain ⟨⟨p, hp⟩, ⟨q, hq⟩⟩ := hz
  exact ⟨p, q, Complex.ext (by simp [hp]) (by simp [hq])⟩

/-- The grid is countable. -/
theorem Cgrid_countable : Cgrid.Countable := by
  refine (countable_range fun pq : ℚ × ℚ =>
    ((x₀ + pq.1 : ℝ) : ℂ) + ((y₀ + pq.2 : ℝ) : ℂ) * I).mono ?_
  intro z hz
  obtain ⟨p, q, rfl⟩ := eq_gridPt_of_mem_Cgrid hz
  exact ⟨(p, q), rfl⟩

/-- The grid is dense. -/
theorem Cgrid_dense : Dense Cgrid := by
  rw [Metric.dense_iff]
  intro z ε hε
  obtain ⟨p, q, h⟩ := exists_rat_near x₀ y₀ z hε
  refine ⟨((x₀ + p : ℝ) : ℂ) + ((y₀ + q : ℝ) : ℂ) * I, ?_, ⟨p, ?_⟩, ⟨q, ?_⟩⟩
  · rw [mem_ball, dist_comm]
    exact h
  · simp only [ofReal_add, ofReal_ratCast, add_re, ofReal_re, ratCast_re, mul_re, I_re, mul_zero,
      add_im, ofReal_im, ratCast_im, add_zero, I_im, mul_one, sub_self]
  · simp only [ofReal_add, ofReal_ratCast, add_im, ofReal_im, ratCast_im, add_zero, mul_im, add_re,
      ofReal_re, ratCast_re, I_im, mul_one, I_re, mul_zero, zero_add]

/-- The grid misses `P`. -/
theorem Cgrid_disjoint_P : Disjoint Cgrid P := by
  rw [Set.disjoint_left]
  intro z hz
  obtain ⟨p, q, rfl⟩ := eq_gridPt_of_mem_Cgrid hz
  exact gridPt_notMem_P p q

/-- `P ⊆ A`. -/
theorem P_subset_A : P ⊆ A := fun _ hz hC => Set.disjoint_left.1 Cgrid_disjoint_P hC hz

/-- `Q0 ⊆ A`. -/
theorem Q0_subset_A : Q0 ⊆ A := fun _ hz hC => hz.1 hC.1

/-- `A` is the union of `Q0` and `Q1`. -/
theorem Q0_union_Q1 : Q0 ∪ Q1 = A := by
  rw [Q1, union_sdiff_self, union_eq_right.2 Q0_subset_A]

/-! ### Boxes -/

/-- A box `a₁ < f < a₂`, `b₁ < g < b₂` in two continuous coordinates whose closed version lies
in a ball, and whose boundary misses `T`, satisfies the hypothesis of
`zeroDimensionalSpace_of_local`. -/
theorem box_aux {T : Set ℂ} {f g : ℂ → ℝ} (hf : Continuous f) (hg : Continuous g) {z : ℂ}
    {ε a₁ a₂ b₁ b₂ : ℝ} (ha₁ : a₁ < f z) (ha₂ : f z < a₂) (hb₁ : b₁ < g z) (hb₂ : g z < b₂)
    (hT : ∀ y ∈ T, f y ≠ a₁ ∧ f y ≠ a₂ ∧ g y ≠ b₁ ∧ g y ≠ b₂)
    (hball : {y | f y ∈ Icc a₁ a₂ ∧ g y ∈ Icc b₁ b₂} ⊆ ball z ε) :
    ∃ U F : Set ℂ, IsOpen U ∧ IsClosed F ∧ U ⊆ F ∧ z ∈ U ∧ F ⊆ ball z ε ∧ T ∩ F ⊆ U := by
  refine ⟨{y | f y ∈ Ioo a₁ a₂ ∧ g y ∈ Ioo b₁ b₂}, {y | f y ∈ Icc a₁ a₂ ∧ g y ∈ Icc b₁ b₂},
    (isOpen_Ioo.preimage hf).inter (isOpen_Ioo.preimage hg),
    (isClosed_Icc.preimage hf).inter (isClosed_Icc.preimage hg),
    fun y hy => ⟨Ioo_subset_Icc_self hy.1, Ioo_subset_Icc_self hy.2⟩,
    ⟨⟨ha₁, ha₂⟩, ⟨hb₁, hb₂⟩⟩, hball, ?_⟩
  rintro y ⟨hyT, ⟨hf1, hf2⟩, ⟨hg1, hg2⟩⟩
  obtain ⟨n1, n2, n3, n4⟩ := hT y hyT
  exact ⟨⟨lt_of_le_of_ne hf1 (Ne.symm n1), lt_of_le_of_ne hf2 n2⟩,
    ⟨lt_of_le_of_ne hg1 (Ne.symm n3), lt_of_le_of_ne hg2 n4⟩⟩

/-- `Q0` is zero-dimensional: rectangles bounded by grid lines are clopen in it. -/
theorem zeroDimensionalSpace_Q0 : ZeroDimensionalSpace Q0 := by
  apply zeroDimensionalSpace_of_local
  intro z _ ε hε
  obtain ⟨p₁, hp₁, hp₁'⟩ := exists_rat_btwn (show z.re - x₀ - ε / 4 < z.re - x₀ by linarith)
  obtain ⟨p₂, hp₂, hp₂'⟩ := exists_rat_btwn (show z.re - x₀ < z.re - x₀ + ε / 4 by linarith)
  obtain ⟨q₁, hq₁, hq₁'⟩ := exists_rat_btwn (show z.im - y₀ - ε / 4 < z.im - y₀ by linarith)
  obtain ⟨q₂, hq₂, hq₂'⟩ := exists_rat_btwn (show z.im - y₀ < z.im - y₀ + ε / 4 by linarith)
  refine box_aux (f := re) (g := im) continuous_re continuous_im
    (a₁ := x₀ + p₁) (a₂ := x₀ + p₂) (b₁ := y₀ + q₁) (b₂ := y₀ + q₂)
    (by linarith) (by linarith) (by linarith) (by linarith) ?_ ?_
  · rintro y ⟨hx, hy⟩
    exact ⟨fun h => hx ⟨p₁, h⟩, fun h => hx ⟨p₂, h⟩, fun h => hy ⟨q₁, h⟩, fun h => hy ⟨q₂, h⟩⟩
  · rintro y ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩
    rw [mem_ball, dist_eq_norm]
    refine (norm_le_abs_re_add_abs_im _).trans_lt ?_
    rw [sub_re, sub_im]
    have e1 : |y.re - z.re| < ε / 4 := abs_lt.2 ⟨by linarith, by linarith⟩
    have e2 : |y.im - z.im| < ε / 4 := abs_lt.2 ⟨by linarith, by linarith⟩
    linarith

/-- On a line `(x - x₀) - (y - y₀) = k` or `(x - x₀) + (y - y₀) = k` with `k` rational, a point
has its first coordinate on the grid exactly when its second one is. -/
theorem onGrid_iff_of_line {y : ℂ} {k : ℚ}
    (h : (y.re - x₀) - (y.im - y₀) = k ∨ (y.re - x₀) + (y.im - y₀) = k) :
    onGrid x₀ y.re ↔ onGrid y₀ y.im := by
  constructor
  · rintro ⟨p, hp⟩
    rcases h with h | h
    · exact ⟨p - k, by push_cast; linarith⟩
    · exact ⟨k - p, by push_cast; linarith⟩
  · rintro ⟨q, hq⟩
    rcases h with h | h
    · exact ⟨k + q, by push_cast; linarith⟩
    · exact ⟨k - q, by push_cast; linarith⟩

/-- The diagonal lines with rational offsets miss `Q1`. -/
theorem notMem_Q1_of_line {y : ℂ} {k : ℚ}
    (h : (y.re - x₀) - (y.im - y₀) = k ∨ (y.re - x₀) + (y.im - y₀) = k) : y ∉ Q1 := by
  rintro ⟨hA, hQ0⟩
  have hiff := onGrid_iff_of_line h
  by_cases hx : onGrid x₀ y.re
  · exact hA ⟨hx, hiff.1 hx⟩
  · exact hQ0 ⟨hx, fun hy => hx (hiff.2 hy)⟩

/-- `Q1` is zero-dimensional: rectangles bounded by the diagonal lines
`(x - x₀) ∓ (y - y₀) = k`, `k ∈ ℚ`, are clopen in it. -/
theorem zeroDimensionalSpace_Q1 : ZeroDimensionalSpace Q1 := by
  apply zeroDimensionalSpace_of_local
  intro z _ ε hε
  set u : ℂ → ℝ := fun y => (y.re - x₀) - (y.im - y₀) with hu
  set v : ℂ → ℝ := fun y => (y.re - x₀) + (y.im - y₀) with hv
  have hcu : Continuous u := by fun_prop
  have hcv : Continuous v := by fun_prop
  obtain ⟨k₁, hk₁, hk₁'⟩ := exists_rat_btwn (show u z - ε / 4 < u z by linarith)
  obtain ⟨k₂, hk₂, hk₂'⟩ := exists_rat_btwn (show u z < u z + ε / 4 by linarith)
  obtain ⟨l₁, hl₁, hl₁'⟩ := exists_rat_btwn (show v z - ε / 4 < v z by linarith)
  obtain ⟨l₂, hl₂, hl₂'⟩ := exists_rat_btwn (show v z < v z + ε / 4 by linarith)
  refine box_aux hcu hcv (a₁ := k₁) (a₂ := k₂) (b₁ := l₁) (b₂ := l₂)
    hk₁' hk₂ hl₁' hl₂ ?_ ?_
  · intro y hy
    refine ⟨fun h => notMem_Q1_of_line (k := k₁) (Or.inl h) hy,
      fun h => notMem_Q1_of_line (k := k₂) (Or.inl h) hy,
      fun h => notMem_Q1_of_line (k := l₁) (Or.inr h) hy,
      fun h => notMem_Q1_of_line (k := l₂) (Or.inr h) hy⟩
  · rintro y ⟨⟨h1, h2⟩, ⟨h3, h4⟩⟩
    rw [mem_ball, dist_eq_norm]
    refine (norm_le_abs_re_add_abs_im _).trans_lt ?_
    simp only [hu, hv] at h1 h2 h3 h4 hk₁ hk₂' hl₁ hl₂' hk₁' hk₂ hl₁' hl₂
    rw [sub_re, sub_im]
    have e1 : |y.re - z.re| < ε / 4 := abs_lt.2 ⟨by linarith, by linarith⟩
    have e2 : |y.im - z.im| < ε / 4 := abs_lt.2 ⟨by linarith, by linarith⟩
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_014

-- Source: TbeOp1242/ThmOne/Construction.lean
section _Consolidated_015

/-!
# Building the tree of discs

The recursive choice of the points `d t` and discs in the proof of Theorem 1 of
M. G. Charalambous, *Resolving a question of Arkhangel'skiĭ's*, Fund. Math. 192 (2006) 67–76
(p. 72, "Remark 2 supplies for each tuple `t` a point `d_t` and an open disc `D_t`"). The input
is a `GoodSystem`: a class of admissible points (in the application, those produced by
Remarks 1–2 in `ThmOne/Remarks.lean`) with a root and a child step, an enumeration `e` covering
the countable set `C`, and the annulus system `a`. The output is a `DiscTree`
(`GoodSystem.toDiscTree`): each child's closed disc is chosen inside the annulus, off the
rational circle through the parent when the parent is not in `Q`, of radius at most
`2 ^ (-(level))`, and avoiding the points `e 0, …, e (level - 1)` of `C` (the paper's "the first
`|t|` points of `ℝ² ∖ A` do not lie in `D̄_t`").

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1242

/-- The input of the recursive construction of the tree of discs. -/
structure GoodSystem (K C : Set ℂ) (a : ℕ → ℕ) where
  /-- The admissible points. -/
  Good : ℂ → Prop
  /-- The root of the tree. -/
  root : ℂ
  root_good : Good root
  good_mem : ∀ x, Good x → x ∈ K ∩ P
  step : ∀ x, Good x → ∀ ε > 0, ∃ m : ℕ, 1 / (a m : ℝ) < ε ∧ ∀ n : ℕ, ∃ y, Good y ∧
    y ∈ ann a x (m + n) ∧ (x ∉ Q → ∀ c, x ∈ ratCircle c → y ∉ ratCircle c)
  /-- An enumeration covering `C`. -/
  e : ℕ → ℂ
  C_subset : C ⊆ range e
  C_disjoint : Disjoint C P
  a_mono : StrictMono a
  a_pos : 1 ≤ a 0

namespace GoodSystem

variable {K C : Set ℂ} {a : ℕ → ℕ} (G : GoodSystem K C a)

/-- The rational circle through `x` when `x ∉ Q` (and the empty set otherwise). -/
def circleThrough (x : ℂ) : Set ℂ := {z | x ∉ Q ∧ ∃ c, x ∈ ratCircle c ∧ z ∈ ratCircle c}

/-- The rational circle through a point (empty for points of `Q`) is closed. -/
theorem isClosed_circleThrough (x : ℂ) : IsClosed (circleThrough x) := by
  by_cases hx : x ∈ Q
  · have : circleThrough x = ∅ := eq_empty_of_forall_notMem fun z hz => hz.1 hx
    rw [this]; exact isClosed_empty
  · by_cases hc : ∃ c, x ∈ ratCircle c
    · obtain ⟨c₀, hc₀⟩ := hc
      have : circleThrough x = ratCircle c₀ := by
        ext z
        constructor
        · rintro ⟨-, c, hxc, hzc⟩
          by_cases hcc : c = c₀
          · exact hcc ▸ hzc
          · exact absurd ⟨c, c₀, hcc, hxc, hc₀⟩ hx
        · exact fun hz => ⟨hx, c₀, hc₀, hz⟩
      rw [this]; exact isClosed_sphere
    · have : circleThrough x = ∅ :=
        eq_empty_of_forall_notMem fun z hz => hc (let ⟨_, c, hxc, _⟩ := hz; ⟨c, hxc⟩)
      rw [this]; exact isClosed_empty

/-- Annuli are open. -/
theorem isOpen_ann (x : ℂ) (k : ℕ) : IsOpen (ann a x k) :=
  (isOpen_lt continuous_const (continuous_id.dist continuous_const)).inter
    (isOpen_lt (continuous_id.dist continuous_const) continuous_const)

/-- One step of the construction: an offset `m` and, for each level `k` and index `n`, a child
point with a closed disc having all the required properties. -/
theorem child_exists {x : ℂ} (hx : G.Good x) {ρ : ℝ} (hρ : 0 < ρ) :
    ∃ m : ℕ, 1 / (a m : ℝ) < ρ / 2 ∧ ∀ k n : ℕ, ∃ y : ℂ, ∃ r : ℝ, G.Good y ∧ 0 < r ∧
      r ≤ (1 / 2 : ℝ) ^ (k + 1) ∧ closedBall y r ⊆ ann a x (m + n) ∧
      (x ∉ Q → ∀ c, x ∈ ratCircle c → Disjoint (closedBall y r) (ratCircle c)) ∧
      (∀ i ≤ k, G.e i ∈ C → G.e i ∉ closedBall y r) := by
  obtain ⟨m, hm, hy⟩ := G.step x hx (ρ / 2) (half_pos hρ)
  refine ⟨m, hm, fun k n => ?_⟩
  obtain ⟨y, hyG, hyA, hyc⟩ := hy n
  set Fk : Set ℂ := (G.e '' Iic k) ∩ C with hFk
  have hFkc : IsClosed Fk := ((finite_Iic k).image _).inter_of_left _ |>.isClosed
  have hyF : y ∉ Fk := fun h => Set.disjoint_left.1 G.C_disjoint h.2 (G.good_mem y hyG).2
  have hyZ : y ∉ circleThrough x := fun ⟨hxQ, c, hxc, hyc'⟩ => hyc hxQ c hxc hyc'
  set O : Set ℂ := ann a x (m + n) ∩ (circleThrough x)ᶜ ∩ Fkᶜ with hO
  have hOo : IsOpen O :=
    ((isOpen_ann x _).inter (isClosed_circleThrough x).isOpen_compl).inter hFkc.isOpen_compl
  obtain ⟨ε, hε, hεO⟩ := Metric.isOpen_iff.1 hOo y ⟨⟨hyA, hyZ⟩, hyF⟩
  set r : ℝ := min (ε / 2) ((1 / 2 : ℝ) ^ (k + 1)) with hr
  have hr0 : 0 < r := lt_min (half_pos hε) (by positivity)
  have hrO : closedBall y r ⊆ O :=
    (closedBall_subset_ball (lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε))).trans hεO
  refine ⟨y, r, hyG, hr0, min_le_right _ _, fun z hz => (hrO hz).1.1, ?_, ?_⟩
  · intro hxQ c hxc
    rw [Set.disjoint_left]
    exact fun z hz hzc => (hrO hz).1.2 ⟨hxQ, c, hxc, hzc⟩
  · intro i hi hiC hiB
    exact (hrO hiB).2 ⟨⟨i, hi, rfl⟩, hiC⟩

/-- The nodes of the tree: a point and a radius, with the invariant. -/
def node : List ℕ → {p : ℂ × ℝ // G.Good p.1 ∧ 0 < p.2}
  | [] => ⟨(G.root, 1), G.root_good, one_pos⟩
  | n :: t =>
    let N := node t
    let H := (G.child_exists N.property.1 N.property.2).choose_spec.2 t.length n
    ⟨(H.choose, H.choose_spec.choose), H.choose_spec.choose_spec.1,
      H.choose_spec.choose_spec.2.1⟩

/-- The offsets of the tree. -/
def offset (t : List ℕ) : ℕ :=
  (G.child_exists (G.node t).property.1 (G.node t).property.2).choose

/-- The properties of a child node chosen by the construction. -/
theorem node_cons_spec (t : List ℕ) (n : ℕ) :
    let x := (G.node t).val.1
    let y := (G.node (n :: t)).val.1
    let r := (G.node (n :: t)).val.2
    r ≤ (1 / 2 : ℝ) ^ (t.length + 1) ∧ closedBall y r ⊆ ann a x (G.offset t + n) ∧
      (x ∉ Q → ∀ c, x ∈ ratCircle c → Disjoint (closedBall y r) (ratCircle c)) ∧
      (∀ i ≤ t.length, G.e i ∈ C → G.e i ∉ closedBall y r) :=
  ((G.child_exists (G.node t).property.1 (G.node t).property.2).choose_spec.2 t.length
    n).choose_spec.choose_spec.2.2

/-- The annuli around a node lie in the disc of half its radius. -/
theorem offset_spec (t : List ℕ) : 1 / (a (G.offset t) : ℝ) < (G.node t).val.2 / 2 :=
  (G.child_exists (G.node t).property.1 (G.node t).property.2).choose_spec.1

/-- The tree of discs produced by the construction. -/
def toDiscTree : DiscTree K C a where
  d t := (G.node t).val.1
  ρ t := (G.node t).val.2
  off := G.offset
  a_mono := G.a_mono
  a_pos := G.a_pos
  ρ_pos t := (G.node t).property.2
  ρ_le t := by
    cases t with
    | nil => simp only [node, one_div, List.length_nil, pow_zero, Std.le_refl]
    | cons n t => simpa only [one_div, List.length_cons, inv_pow] using (G.node_cons_spec t n).1
  d_mem t := G.good_mem _ (G.node t).property.1
  child_ann t n := (G.node_cons_spec t n).2.1
  ann_small t := G.offset_spec t
  child_circle t n := (G.node_cons_spec t n).2.2.1
  avoid z hz := by
    obtain ⟨i, rfl⟩ := G.C_subset hz
    refine ⟨i + 1, fun t ht => ?_⟩
    cases t with
    | nil => simp only [List.length_nil, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
        and_false] at ht
    | cons n t =>
      exact (G.node_cons_spec t n).2.2.2 i (by simp at ht; omega) hz

end GoodSystem

end TopologyByExample.OpenProblems.Solutions.TbeOp1242

end
end _Consolidated_015
