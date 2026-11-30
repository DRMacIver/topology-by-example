/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.IndiscretePair
public import TopologyByExample.Wip.HornProd

/-!
# A small slice witnessed by products

A synthetic slice (Lean name `ProdExample`) exercising the product form of the decision
algorithm (`TopologyByExample.Slices.SliceData.solve_correct_prod`) end to end. Its four
properties, all product-conjunctive, are, in this order:

| index | property | Mathlib |
|---|---|---|
| 0 | Hausdorff | `T2Space` |
| 1 | compact | `CompactSpace` |
| 2 | preconnected | `PreconnectedSpace` |
| 3 | discrete | `DiscreteTopology` |

Its theory is two Horn clauses: a discrete space is Hausdorff, and a discrete preconnected space
is compact (it has at most one point). Exactly 11 of the 16 rows are consistent, and each is the
meet of the rows of the base spaces above it, so the product of those spaces realises it. The
base library has six nonempty spaces:

| index | row | base space |
|---|---|---|
| 0 | `1111` | one-point space `Unit` (the top space) |
| 1 | `1110` | unit interval `unitInterval` |
| 2 | `1101` | two-point discrete space `Bool` |
| 3 | `1010` | real line `ℝ` |
| 4 | `1001` | discrete natural numbers `ℕ` |
| 5 | `0110` | two-point indiscrete space `WithTopology Bool ⊤` |

## Main statements

* `ProdExample.prodConjunctive`, `ProdExample.valid`, `ProdExample.covers`: the hypotheses of the
  general theorems.
* `ProdExample.solve_correct`, `ProdExample.exists_realises_iff_consistent`,
  `ProdExample.ncard_setOf_realisable`: correctness, completeness (in `Type`) and the count of 11.

The file ends with a worked refutation and a worked product witness.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology

namespace TopologyByExample.Slices.ProdExample

universe u

/-! ### The properties -/

/-- Hausdorff (T₂). -/
def t2 : SpaceProperty.{u} := ⟨fun X _ ↦ T2Space X⟩

/-- Compact. -/
def compact : SpaceProperty.{u} := ⟨fun X _ ↦ CompactSpace X⟩

/-- Preconnected (connected, with the empty space allowed). -/
def preconnected : SpaceProperty.{u} := ⟨fun X _ ↦ PreconnectedSpace X⟩

/-- Discrete. -/
def discrete : SpaceProperty.{u} := ⟨fun X _ ↦ DiscreteTopology X⟩

/-- The properties of the slice, in order. -/
def prop : Fin 4 → SpaceProperty.{u} := ![t2, compact, preconnected, discrete]

/-- The space `X` realises the row `r` of the slice. -/
abbrev Realises (X : Type u) [TopologicalSpace X] (r : Row 4) : Prop :=
  Slices.Realises prop X r

section Transfer

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y]

/-- A product of nonempty spaces is compact if and only if both factors are. -/
theorem compactSpace_prod_iff : CompactSpace (X × Y) ↔ CompactSpace X ∧ CompactSpace Y := by
  refine ⟨fun _ ↦ ⟨⟨?_⟩, ⟨?_⟩⟩, fun ⟨_, _⟩ ↦ inferInstance⟩
  · simpa [Set.image_univ_of_surjective Prod.fst_surjective] using
      isCompact_univ.image (continuous_fst (X := X) (Y := Y))
  · simpa [Set.image_univ_of_surjective Prod.snd_surjective] using
      isCompact_univ.image (continuous_snd (X := X) (Y := Y))

/-- A product of nonempty spaces is preconnected if and only if both factors are. -/
theorem preconnectedSpace_prod_iff :
    PreconnectedSpace (X × Y) ↔ PreconnectedSpace X ∧ PreconnectedSpace Y := by
  refine ⟨fun _ ↦ ⟨⟨?_⟩, ⟨?_⟩⟩, fun ⟨_, _⟩ ↦ inferInstance⟩
  · simpa [Set.image_univ_of_surjective Prod.fst_surjective] using
      isPreconnected_univ.image _ (continuous_fst (X := X) (Y := Y)).continuousOn
  · simpa [Set.image_univ_of_surjective Prod.snd_surjective] using
      isPreconnected_univ.image _ (continuous_snd (X := X) (Y := Y)).continuousOn

/-- A product of nonempty spaces is discrete if and only if both factors are. -/
theorem discreteTopology_prod_iff :
    DiscreteTopology (X × Y) ↔ DiscreteTopology X ∧ DiscreteTopology Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).discreteTopology,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).discreteTopology⟩,
    fun ⟨_, _⟩ ↦ inferInstance⟩

/-- A product of nonempty spaces is Hausdorff if and only if both factors are. -/
theorem t2Space_prod_iff : T2Space (X × Y) ↔ T2Space X ∧ T2Space Y :=
  ⟨fun _ ↦ ⟨(isEmbedding_prodMkLeft (Classical.arbitrary Y)).t2Space,
    (isEmbedding_prodMkRight (Classical.arbitrary X)).t2Space⟩, fun ⟨_, _⟩ ↦ inferInstance⟩

end Transfer

/-- Every property of the slice is product-conjunctive. -/
theorem prodConjunctive : ∀ i, (prop.{u} i).ProdConjunctive := by
  intro i
  fin_cases i <;> intro X Y _ _ _ _
  exacts [t2Space_prod_iff, compactSpace_prod_iff, preconnectedSpace_prod_iff,
    discreteTopology_prod_iff]

/-- A discrete preconnected space has at most one point. -/
theorem subsingleton_of_discrete_of_preconnected {X : Type u} [TopologicalSpace X]
    [DiscreteTopology X] [PreconnectedSpace X] : Subsingleton X :=
  subsingleton_of_preconnected_totallyDisconnected

/-- A space with two distinct points is not both discrete and preconnected. -/
theorem not_discreteTopology_of_preconnected {X : Type u} [TopologicalSpace X] [Nontrivial X]
    [PreconnectedSpace X] : ¬DiscreteTopology X := fun _ ↦
  not_subsingleton X subsingleton_of_discrete_of_preconnected

/-- A space with two distinct points is not both discrete and preconnected. -/
theorem not_preconnectedSpace_of_discrete {X : Type u} [TopologicalSpace X] [Nontrivial X]
    [DiscreteTopology X] : ¬PreconnectedSpace X := fun _ ↦
  not_subsingleton X subsingleton_of_discrete_of_preconnected

/-- The two-point indiscrete space is not Hausdorff (it is not even T₀). -/
theorem not_t2Space_indiscretePair : ¬T2Space (WithTopology Bool ⊤) := by
  intro h
  exact IndiscretePair.not_t0Space inferInstance

/-! ### The combinatorial data -/

/-- The combinatorial data of the slice: the clauses "discrete ⇒ Hausdorff" and "preconnected
and discrete ⇒ compact", the base rows in the order of the module docstring, and the one-point
space as the top space. -/
def data : SliceData 4 6 where
  clauses := [⟨[3], some 0⟩, ⟨[2, 3], some 1⟩]
  baseRow :=
    ![![true, true, true, true],
      ![true, true, true, false],
      ![true, true, false, true],
      ![true, false, true, false],
      ![true, false, false, true],
      ![false, true, true, false]]
  top := 0

/-- The clauses of the slice are theorems, for spaces in every universe. -/
theorem valid : data.Valid prop.{u} := by
  intro c hc X _ h
  simp only [data, List.mem_cons, List.not_mem_nil, or_false] at hc
  rcases hc with rfl | rfl
  · have : DiscreteTopology X := h 3 (by simp)
    exact (inferInstance : T2Space X)
  · have : PreconnectedSpace X := h 2 (by simp)
    have : DiscreteTopology X := h 3 (by simp)
    have := subsingleton_of_discrete_of_preconnected (X := X)
    exact (Finite.compactSpace : CompactSpace X)

/-- Every consistent row is the row of its witness expression: the meet of the base rows above
it. -/
theorem covers : data.Covers := by decide +kernel

/-! ### The base library -/

/-- Proves that a concrete space realises a base row, property by property. -/
local macro "realises_tac" : tactic => `(tactic| (
  intro i
  fin_cases i <;>
    simp only [prop, t2, compact, preconnected, discrete, data, Fin.isValue, Matrix.cons_val,
      Matrix.cons_val_zero, Matrix.cons_val_one, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk,
      iff_true, Bool.false_eq_true, iff_false] <;>
    first
      | infer_instance
      | exact not_discreteTopology_of_preconnected
      | exact not_preconnectedSpace_of_discrete
      | exact not_compactSpace_iff.2 inferInstance
      | exact not_t2Space_indiscretePair))

/-- The one-point space realises the row `1111`. -/
theorem realises_unit : Realises Unit (data.baseRow 0) := by realises_tac

/-- The unit interval realises the row `1110`. -/
theorem realises_unitInterval : Realises unitInterval (data.baseRow 1) := by realises_tac

/-- The two-point discrete space realises the row `1101`. -/
theorem realises_bool : Realises Bool (data.baseRow 2) := by realises_tac

/-- The real line realises the row `1010`. -/
theorem realises_real : Realises ℝ (data.baseRow 3) := by realises_tac

/-- The discrete natural numbers realise the row `1001`. -/
theorem realises_nat : Realises ℕ (data.baseRow 4) := by realises_tac

/-- The two-point indiscrete space realises the row `0110`. -/
theorem realises_indiscretePair : Realises (WithTopology Bool ⊤) (data.baseRow 5) := by
  realises_tac

/-- The base spaces of the slice, indexed as in the module docstring. -/
def library : data.Library prop.{0} where
  space := ![TopCat.of Unit, TopCat.of unitInterval, TopCat.of Bool, TopCat.of ℝ, TopCat.of ℕ,
    TopCat.of (WithTopology Bool ⊤)]
  realises b := by
    fin_cases b
    exacts [realises_unit, realises_unitInterval, realises_bool, realises_real, realises_nat,
      realises_indiscretePair]

/-- Every base space is nonempty. -/
theorem nonempty_library (b : Fin 6) : Nonempty (library.space b) := by
  fin_cases b
  exacts [⟨()⟩, ⟨(0 : unitInterval)⟩, ⟨true⟩, ⟨(0 : ℝ)⟩, ⟨(0 : ℕ)⟩,
    ⟨WithTopology.toTopology ⊤ true⟩]

/-! ### The main theorems -/

/-- **Correctness of the algorithm.** On every row, the algorithm either cites a clause the row
violates, and no space realises the row, or returns an expression whose product realises the
row. -/
theorem solve_correct (r : Row 4) : (data.solve r).CorrectBy .prod data prop library.space r :=
  data.solve_correct_prod valid prodConjunctive library nonempty_library covers r

/-- **Completeness.** A row is realised by some space in `Type` if and only if it satisfies the
two clauses. -/
theorem exists_realises_iff_consistent (r : Row 4) :
    (∃ X : TopCat.{0}, Realises X r) ↔ data.Consistent r :=
  data.exists_realises_iff_consistent_prod valid prodConjunctive library nonempty_library covers r

/-- Exactly 11 of the 16 rows are realised by a space in `Type`. -/
theorem ncard_setOf_realisable : {r : Row 4 | ∃ X : TopCat.{0}, Realises X r}.ncard = 11 := by
  rw [data.ncard_setOf_realises_prod valid prodConjunctive library nonempty_library covers]
  decide +kernel

/-! ### Worked examples -/

/-- A refuted row: discrete, and neither Hausdorff, compact nor preconnected. The algorithm cites
"discrete ⇒ Hausdorff". -/
example : data.solve ![false, false, false, true] = .refuted ⟨[3], some 0⟩ := by
  decide +kernel

/-- A witnessed row: Hausdorff and compact, neither preconnected nor discrete. The base spaces
above it are the unit interval and the two-point discrete space, and the algorithm returns their
combination. -/
example : data.solve ![true, true, false, false] = .witness ((Expr.base 1).sum (.base 2)) := by
  decide +kernel

/-- So the product of the unit interval and the two-point discrete space has that row. -/
example : Realises (unitInterval × Bool) ![true, true, false, false] :=
  data.realises_of_solve_eq_witness_prod prodConjunctive library nonempty_library covers
    (e := (Expr.base 1).sum (.base 2)) (by decide +kernel)

end TopologyByExample.Slices.ProdExample
