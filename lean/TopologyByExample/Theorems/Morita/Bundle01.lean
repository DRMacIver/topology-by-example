/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Countable
public import Mathlib.Order.Preorder.Finite
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Algebra.InfiniteSum.Real
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.MetricSpace.Sequences
public import Mathlib.Topology.MetricSpace.Thickening
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Metrizable.ContinuousMap
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.PerfectlyNormal
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Theorems.DowkerAlephTwo.Bundle01
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.Paracompactness

/-!
# `TopologyByExample.Theorems.Morita.Bundle01`

Consolidated from 18 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.Morita.Balogh.KappaClosure
section _Consolidated_001

/-!
# Closure of size `κ` under finitary operations

Let `κ` be an infinite cardinal. A set of size at most `κ` can be enlarged to a set of size at
most `κ` that is closed under at most `κ` operations, each of which assigns a set of size at most
`κ` to every finite set. The closed set is the union of an increasing sequence: each round adds
the values of all operations on all finite subsets of the previous round.

Such closures replace the elementary submodels of size `κ` used in set-theoretic topology. In
Z. Balogh, *Nonshrinking open covers and K. Morita's duality conjectures*, Topology Appl. 115
(2001) 333–341, the argument passes to an elementary submodel of size `κ`; each use of
elementarity there amounts to closure under one explicitly chosen operation, so it suffices to
close a set of size `κ` under the operations needed.

The structure follows the countable version
`TopologyByExample.ScreenableDowker.exists_countable_closed`
(`TopologyByExample.OpenProblems.Solutions.TbeOp0381.Closure`), adapted here to an arbitrary
infinite cardinal.

## Main results

* `TopologyByExample.Morita.Balogh.exists_kappa_closed`: closure under finitary operations.
* `TopologyByExample.Morita.Balogh.exists_kappa_closed_unary`: closure under unary operations.
* `TopologyByExample.Morita.Balogh.exists_kappa_closed_binary`: closure under binary operations.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Morita.Balogh

universe u

variable {α ι : Type u}

/-- A union of at most `κ` sets, each of size at most `κ`, has size at most `κ`. -/
theorem mk_iUnion_le_of_le {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) {β : Type u} (f : β → Set α)
    (hβ : #β ≤ κ) (hf : ∀ b, #(f b) ≤ κ) : #(⋃ b, f b) ≤ κ :=
  (mk_iUnion_le f).trans <|
    (mul_le_mul' hβ (ciSup_le' hf)).trans (mul_eq_self hκ).le

/-- The finite subsets of a set of size at most `κ` are at most `κ` in number. -/
theorem mk_finset_subset_le {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) {M : Set α} (hM : #M ≤ κ) :
    #{F : Finset α // (F : Set α) ⊆ M} ≤ κ := by
  classical
  have hinj : Function.Injective
      fun F : {F : Finset α // (F : Set α) ⊆ M} ↦ F.val.subtype (· ∈ M) := by
    intro F G h
    apply Subtype.ext
    rw [← Finset.subtype_map_of_mem (p := (· ∈ M)) fun x hx ↦ F.property hx,
      ← Finset.subtype_map_of_mem (p := (· ∈ M)) fun x hx ↦ G.property hx]
    exact congrArg (Finset.map (Function.Embedding.subtype _)) h
  have hsurj : Function.Surjective fun l : List M ↦ l.toFinset := fun s ↦
    ⟨s.toList, Finset.toList_toFinset s⟩
  calc #{F : Finset α // (F : Set α) ⊆ M} ≤ #(Finset M) := mk_le_of_injective hinj
    _ ≤ #(List M) := mk_le_of_surjective hsurj
    _ ≤ max ℵ₀ #M := mk_list_le_max _
    _ ≤ κ := max_le hκ hM

/-- One round of closure: add the values of all operations on finite subsets. -/
def kappaStep (op : ι → Finset α → Set α) (M : Set α) : Set α :=
  M ∪ ⋃ (p : ι × {F : Finset α // (F : Set α) ⊆ M}), op p.1 p.2.val

/-- The iterated rounds of closure. -/
def kappaIter (op : ι → Finset α → Set α) (S : Set α) : ℕ → Set α
  | 0 => S
  | k + 1 => kappaStep op (kappaIter op S k)

theorem kappaIter_mono (op : ι → Finset α → Set α) (S : Set α) :
    Monotone (kappaIter op S) :=
  monotone_nat_of_le_succ fun _ ↦ subset_union_left

theorem mk_kappaIter_le {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (op : ι → Finset α → Set α)
    (hι : #ι ≤ κ) (hop : ∀ i F, #(op i F) ≤ κ) {S : Set α} (hS : #S ≤ κ) (k : ℕ) :
    #(kappaIter op S k) ≤ κ := by
  induction k with
  | zero => exact hS
  | succ k ih =>
    refine (mk_union_le _ _).trans (add_le_of_le hκ ih ?_)
    refine mk_iUnion_le_of_le hκ _ ?_ fun p ↦ hop p.1 p.2.val
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hι (mk_finset_subset_le hκ ih)).trans (mul_eq_self hκ).le

/-- **Closure of size `κ`.** For an infinite cardinal `κ`, a set `S` of size at most `κ` lies in
a set `M` of size at most `κ` that is closed under each of at most `κ` operations assigning a
set of size at most `κ` to every finite set. -/
theorem exists_kappa_closed {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (op : ι → Finset α → Set α)
    (hι : #ι ≤ κ) (hop : ∀ i F, #(op i F) ≤ κ) {S : Set α} (hS : #S ≤ κ) :
    ∃ M : Set α, S ⊆ M ∧ #M ≤ κ ∧ ∀ i (F : Finset α), (F : Set α) ⊆ M → op i F ⊆ M := by
  classical
  refine ⟨⋃ k, kappaIter op S k, subset_iUnion (kappaIter op S) 0, ?_, fun i F hF ↦ ?_⟩
  · rw [← (Equiv.ulift.{u} (α := ℕ)).surjective.iUnion_comp]
    exact mk_iUnion_le_of_le hκ _ (mk_le_aleph0.trans hκ) fun k ↦
      mk_kappaIter_le hκ op hι hop hS _
  have hk : ∃ k, (F : Set α) ⊆ kappaIter op S k := by
    induction F using Finset.induction_on with
    | empty => exact ⟨0, by simp⟩
    | insert a F _ ih =>
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hF (Finset.mem_coe.2 (Finset.mem_insert_self a F)))
      obtain ⟨k, hk⟩ := ih fun x hx ↦ hF (by simp [hx])
      refine ⟨max j k, fun x hx ↦ ?_⟩
      simp only [Finset.coe_insert, mem_insert_iff, Finset.mem_coe] at hx
      rcases hx with rfl | hx
      · exact kappaIter_mono op S (le_max_left j k) hj
      · exact kappaIter_mono op S (le_max_right j k) (hk hx)
  obtain ⟨k, hk⟩ := hk
  intro x hx
  exact mem_iUnion.2 ⟨k + 1, Or.inr (mem_iUnion.2 ⟨(i, ⟨F, hk⟩), hx⟩)⟩

/-- Closure of size `κ` under at most `κ` unary operations, each with values of size at most
`κ`. -/
theorem exists_kappa_closed_unary {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (op : ι → α → Set α)
    (hι : #ι ≤ κ) (hop : ∀ i a, #(op i a) ≤ κ) {S : Set α} (hS : #S ≤ κ) :
    ∃ M : Set α, S ⊆ M ∧ #M ≤ κ ∧ ∀ i, ∀ a ∈ M, op i a ⊆ M := by
  classical
  let op' : ι → Finset α → Set α := fun i F ↦ ⋃ a : F, op i a
  have hop' : ∀ i F, #(op' i F) ≤ κ := fun i F ↦
    mk_iUnion_le_of_le hκ _ ((lt_aleph0_of_finite _).le.trans hκ) fun a ↦ hop i a
  obtain ⟨M, hSM, hM, hcl⟩ := exists_kappa_closed hκ op' hι hop' hS
  refine ⟨M, hSM, hM, fun i a ha x hx ↦ hcl i {a} (by simpa using ha) ?_⟩
  exact mem_iUnion.2 ⟨⟨a, Finset.mem_singleton_self a⟩, hx⟩

/-- Closure of size `κ` under at most `κ` binary operations, each with values of size at most
`κ`. -/
theorem exists_kappa_closed_binary {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (op : ι → α → α → Set α)
    (hι : #ι ≤ κ) (hop : ∀ i a b, #(op i a b) ≤ κ) {S : Set α} (hS : #S ≤ κ) :
    ∃ M : Set α, S ⊆ M ∧ #M ≤ κ ∧ ∀ i, ∀ a ∈ M, ∀ b ∈ M, op i a b ⊆ M := by
  classical
  let op' : ι → Finset α → Set α := fun i F ↦ ⋃ p : F × F, op i p.1 p.2
  have hop' : ∀ i F, #(op' i F) ≤ κ := fun i F ↦
    mk_iUnion_le_of_le hκ _ ((lt_aleph0_of_finite _).le.trans hκ) fun p ↦ hop i _ _
  obtain ⟨M, hSM, hM, hcl⟩ := exists_kappa_closed hκ op' hι hop' hS
  refine ⟨M, hSM, hM, fun i a ha b hb x hx ↦ hcl i {a, b} ?_ ?_⟩
  · simp [insert_subset_iff, ha, hb]
  · exact mem_iUnion.2 ⟨(⟨a, by simp⟩, ⟨b, by simp⟩), hx⟩

end TopologyByExample.Morita.Balogh

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.Prop1BaseDefs
section _Consolidated_002

/-!
# Abstract data for the base construction in Proposition 1 of Chiba–Przymusiński–Rudin

This file sets up the second half of the proof of Proposition 1 of K. Chiba,
T. C. Przymusiński and M. E. Rudin, *Normality of product spaces and Morita's conjectures*,
Topology Appl. 22 (1986), 19–32. In the paper, a separating open set in the product of `Y` with
a Bing-type space yields, for every finite partial function `σ`, an open set `V σ ⊆ Y`, and for
every point `x` of an open set `U` a chosen `σ` with `x ∈ V σ ⊆ U` that is minimal for `x`. The
paper then states two facts about these sets (a closure fact for indices of bounded size, and,
under the hypothesis that closures commute with increasing `ω₁`-unions, countability of the
minimal indices of each point), and from them builds a σ-locally finite base of `Y`.

Here we record exactly what the base construction uses as the structure `CprBaseData Y S`, where
`S` is any preordered type of indices in which each index has finitely many predecessors. We then
prove the ingredients used by the construction: the enumeration of the minimal indices of each
point, the sets `O(j)` (`CprBaseData.lower`) and `W_ij(y)` (`CprBaseData.nbhd`) with the key
property (K) of the paper's proof (`CprBaseData.mem_V_of_mem_nbhd`), the refinement lemma that
turns paracompactness and "open sets are `F_σ`" into countably many locally finite refinements
(`Refiner`, `Refiner.nonempty`), and a criterion for local finiteness of a family of families
(`locallyFinite_of_fibres`). The construction itself is in `Prop1Base`.

## Main definitions

* `TopologyByExample.Morita.IsMinSig`: `σ` is a minimal index of `x`.
* `TopologyByExample.Morita.CprBaseData`: the abstract data.
* `TopologyByExample.Morita.CprBaseData.enum`: an enumeration of the minimal indices of a point.
* `TopologyByExample.Morita.CprBaseData.lower`, `CprBaseData.nbhd`: the sets `O(j)`, `W_ij(y)`.
* `TopologyByExample.Morita.Refiner`: a choice of locally finite refinements of every family.

## References

The arguments follow the proof of Proposition 1 in the paper cited above (pp. 25–28), with the
details the paper leaves out supplied by us; nothing here is claimed to be new. The refinement
lemma and the local-finiteness criterion are standard.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Morita

variable {Y : Type*} [TopologicalSpace Y] {S : Type*} [Preorder S]

/-- `σ` is a *minimal index* of `x` for the family `V`: `x ∈ V σ`, and `x ∉ V τ` for every
`τ < σ`. -/
def IsMinSig (V : S → Set Y) (x : Y) (σ : S) : Prop :=
  x ∈ V σ ∧ ∀ τ < σ, x ∉ V τ

/-- The data used by the base construction in the proof of Proposition 1 of Chiba–Przymusiński–
Rudin. The indices `S` (finite partial functions in the paper) are preordered by extension, and
each index has finitely many predecessors. Each index `σ` has an open set `V σ` and a size `size σ`
(the size of the domain, in the paper). For every point `x` of an open set `U` there is a chosen
index `sig x U` that is minimal for `x` with `V (sig x U) ⊆ U` (the paper's Fact (3)). If every
pair `(x, U)` of a family `Q` has `x ∈ U` open, `size (sig x U) ≤ n` and `y ∉ U`, then `y` is not
in the closure of the union of the `V (sig x U)` (the paper's Fact (4)). Finally, every point has
countably many minimal indices (the paper's Claim). -/
structure CprBaseData (Y : Type*) [TopologicalSpace Y] (S : Type*) [Preorder S] where
  /-- The size of an index. -/
  size : S → ℕ
  /-- The open set of an index. -/
  V : S → Set Y
  /-- Each `V σ` is open. -/
  isOpen_V : ∀ σ, IsOpen (V σ)
  /-- Each index has finitely many predecessors. -/
  finite_le : ∀ σ : S, {τ : S | τ ≤ σ}.Finite
  /-- The chosen index of a point of an open set. -/
  sig : Y → Set Y → S
  /-- Fact (3)(a): the chosen index is minimal for the point. -/
  isMinSig_sig : ∀ x U, IsOpen U → x ∈ U → IsMinSig V x (sig x U)
  /-- Fact (3)(b): the open set of the chosen index lies in the given open set. -/
  V_sig_subset : ∀ x U, IsOpen U → x ∈ U → V (sig x U) ⊆ U
  /-- Fact (4): indices of bounded size of open sets missing `y` stay away from `y`. -/
  not_mem_closure : ∀ (n : ℕ) (y : Y) (Q : Set (Y × Set Y)),
    (∀ q ∈ Q, q.1 ∈ q.2 ∧ IsOpen q.2 ∧ size (sig q.1 q.2) ≤ n ∧ y ∉ q.2) →
    y ∉ closure (⋃ q ∈ Q, V (sig q.1 q.2))
  /-- The Claim: each point has countably many minimal indices. -/
  countable : ∀ y, {σ | IsMinSig V y σ}.Countable

namespace CprBaseData

variable (D : CprBaseData Y S)

/-- A point of `V σ` has a minimal index below `σ`. -/
theorem exists_isMinSig_le {y : Y} {σ : S} (h : y ∈ D.V σ) :
    ∃ τ ≤ σ, IsMinSig D.V y τ := by
  have hfin : {τ | τ ≤ σ ∧ y ∈ D.V τ}.Finite :=
    (D.finite_le σ).subset fun τ hτ ↦ hτ.1
  obtain ⟨τ, ⟨hτσ, hyτ⟩, hmin⟩ := hfin.exists_minimal ⟨σ, le_rfl, h⟩
  refine ⟨τ, hτσ, hyτ, fun τ' hτ' hyτ' ↦ ?_⟩
  exact hτ'.not_ge (hmin ⟨hτ'.le.trans hτσ, hyτ'⟩ hτ'.le)

/-- The minimal indices of a point form a nonempty countable set, hence a range of a sequence. -/
theorem exists_enum (y : Y) : ∃ f : ℕ → S, {σ | IsMinSig D.V y σ} = range f :=
  (D.countable y).exists_eq_range ⟨_, D.isMinSig_sig y univ isOpen_univ (mem_univ y)⟩

/-- An enumeration `i ↦ σ_{iy}` of the minimal indices of `y` (repetitions allowed). -/
noncomputable def enum (y : Y) : ℕ → S :=
  (D.exists_enum y).choose

/-- Each enumerated index is minimal. -/
theorem isMinSig_enum (y : Y) (i : ℕ) : IsMinSig D.V y (D.enum y i) := by
  have := (D.exists_enum y).choose_spec
  exact (this.symm ▸ mem_range_self i : D.enum y i ∈ {σ | IsMinSig D.V y σ})

/-- Each minimal index is enumerated. -/
theorem exists_enum_eq {y : Y} {σ : S} (h : IsMinSig D.V y σ) : ∃ i, D.enum y i = σ := by
  have := (D.exists_enum y).choose_spec
  exact (this ▸ h : σ ∈ range (D.enum y))

/-- A point lies in the open set of each of its enumerated indices. -/
theorem mem_V_enum (y : Y) (i : ℕ) : y ∈ D.V (D.enum y i) :=
  (D.isMinSig_enum y i).1

/-- The set `O(j)`: the union of the `V (sig x U)` over the open sets `U ⊆ O`, the points
`x ∈ U` and indices of size at most `j`. -/
def lower (O : Set Y) (j : ℕ) : Set Y :=
  ⋃ x, ⋃ (U : Set Y), ⋃ (_ : x ∈ U ∧ IsOpen U ∧ U ⊆ O ∧ D.size (D.sig x U) ≤ j), D.V (D.sig x U)

/-- A point `p` of `V σ` lies in `(V σ)(j)` for `j` the size of `sig p (V σ)`. -/
theorem mem_lower_self {p : Y} {σ : S} (hp : p ∈ D.V σ) :
    p ∈ D.lower (D.V σ) (D.size (D.sig p (D.V σ))) :=
  mem_iUnion.2 ⟨p, mem_iUnion.2 ⟨D.V σ, mem_iUnion.2 ⟨⟨hp, D.isOpen_V σ, subset_rfl, le_rfl⟩,
    (D.isMinSig_sig p _ (D.isOpen_V σ) hp).1⟩⟩⟩

/-- The set `W_ij(y)`: `V σ_{iy}` minus the closure of the union of the sets `(V σ_{ix})(j)` over
the points `x` with `y ∉ V σ_{ix}`. -/
noncomputable def nbhd (i j : ℕ) (y : Y) : Set Y :=
  D.V (D.enum y i) \ closure (⋃ x, ⋃ (_ : y ∉ D.V (D.enum x i)), D.lower (D.V (D.enum x i)) j)

/-- `W_ij(y)` is open. -/
theorem isOpen_nbhd (i j : ℕ) (y : Y) : IsOpen (D.nbhd i j y) :=
  (D.isOpen_V _).sdiff isClosed_closure

/-- `W_ij(y)` contains `y`: this is where Fact (4) is used. -/
theorem mem_nbhd_self (i j : ℕ) (y : Y) : y ∈ D.nbhd i j y := by
  refine ⟨D.mem_V_enum y i, fun hy ↦ ?_⟩
  set Q : Set (Y × Set Y) := {q | q.1 ∈ q.2 ∧ IsOpen q.2 ∧ D.size (D.sig q.1 q.2) ≤ j ∧
    ∃ x, q.2 ⊆ D.V (D.enum x i) ∧ y ∉ D.V (D.enum x i)}
  refine D.not_mem_closure j y Q (fun q hq ↦ ?_) (closure_mono ?_ hy)
  · obtain ⟨h1, h2, h3, x, hx, hyx⟩ := hq
    exact ⟨h1, h2, h3, fun hyq ↦ hyx (hx hyq)⟩
  · simp only [lower, iUnion_subset_iff]
    intro x hyx x' U ⟨hx'U, hU, hUO, hsize⟩ z hz
    exact mem_iUnion₂.2 ⟨(x', U), ⟨hx'U, hU, hsize, x, hUO, hyx⟩, hz⟩

/-- **Property (K).** If `p ∈ (V σ_{ip})(j)` and `p ∈ W_ij(y)`, then `y ∈ V σ_{ip}`. -/
theorem mem_V_of_mem_nbhd {i j : ℕ} {p y : Y} (hp : p ∈ D.lower (D.V (D.enum p i)) j)
    (hpy : p ∈ D.nbhd i j y) : y ∈ D.V (D.enum p i) := by
  by_contra hy
  exact hpy.2 (subset_closure (mem_iUnion₂.2 ⟨p, hy, hp⟩))

end CprBaseData

/-- A choice, for every family `G` of subsets of `Y` indexed by `Y`, of countably many locally
finite families of open sets refining the interiors of the `G x` member by member and covering
their union. -/
structure Refiner (Y : Type*) [TopologicalSpace Y] where
  /-- The `j`-th refinement of the family `G`, indexed like `G`. -/
  R : (Y → Set Y) → ℕ → Y → Set Y
  /-- The refinements consist of open sets. -/
  isOpen : ∀ G j x, IsOpen (R G j x)
  /-- Each refinement is locally finite. -/
  locallyFinite : ∀ G j, LocallyFinite (R G j)
  /-- Each member lies in the interior of the corresponding member of `G`. -/
  subset : ∀ G j x, R G j x ⊆ interior (G x)
  /-- Together the refinements cover the union of the interiors. -/
  iUnion_eq : ∀ G, ⋃ j, ⋃ x, R G j x = ⋃ x, interior (G x)

/-- **Lemma R.** In a paracompact space in which every open set is a countable union of closed
sets, every family of open sets has countably many locally finite open refinements, indexed like
the family, that together cover its union. -/
theorem exists_locallyFinite_refinements [ParacompactSpace Y]
    (hFσ : ∀ U : Set Y, IsOpen U → ∃ C : ℕ → Set Y, (∀ n, IsClosed (C n)) ∧ ⋃ n, C n = U)
    {ι : Type*} (G : ι → Set Y) (hG : ∀ x, IsOpen (G x)) :
    ∃ R : ℕ → ι → Set Y, (∀ j x, IsOpen (R j x)) ∧ (∀ j, LocallyFinite (R j)) ∧
      (∀ j x, R j x ⊆ G x) ∧ ⋃ j, ⋃ x, R j x = ⋃ x, G x := by
  obtain ⟨C, hC, hCU⟩ := hFσ _ (isOpen_iUnion hG)
  have key : ∀ j, ∃ v : Option ι → Set Y, (∀ a, IsOpen (v a)) ∧ ⋃ a, v a = univ ∧
      LocallyFinite v ∧ ∀ a, v a ⊆ Option.elim a (C j)ᶜ G := fun j ↦ by
    refine precise_refinement _ (fun a ↦ ?_) (eq_univ_of_forall fun z ↦ ?_)
    · cases a with
      | none => exact (hC j).isOpen_compl
      | some x => exact hG x
    · by_cases hz : z ∈ C j
      · obtain ⟨x, hx⟩ := mem_iUnion.1 (hCU ▸ mem_iUnion.2 ⟨j, hz⟩ : z ∈ ⋃ x, G x)
        exact mem_iUnion.2 ⟨some x, hx⟩
      · exact mem_iUnion.2 ⟨none, hz⟩
  choose v hvo hvc hvlf hvsub using key
  refine ⟨fun j x ↦ v j (some x), fun j x ↦ hvo j _,
    fun j ↦ (hvlf j).comp_injective (Option.some_injective ι), fun j x ↦ hvsub j (some x), ?_⟩
  refine (iUnion_subset fun j ↦ iUnion_subset fun x ↦
    (hvsub j (some x)).trans (subset_iUnion G x)).antisymm fun z hz ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hCU.symm ▸ hz : z ∈ ⋃ n, C n)
  obtain ⟨a, ha⟩ := mem_iUnion.1 ((hvc j).symm ▸ mem_univ z : z ∈ ⋃ a, v j a)
  cases a with
  | none => exact absurd hj (hvsub j none ha)
  | some x => exact mem_iUnion₂.2 ⟨j, x, ha⟩

/-- Under paracompactness and "open sets are `F_σ`", a `Refiner` exists. -/
theorem Refiner.nonempty [ParacompactSpace Y]
    (hFσ : ∀ U : Set Y, IsOpen U → ∃ C : ℕ → Set Y, (∀ n, IsClosed (C n)) ∧ ⋃ n, C n = U) :
    Nonempty (Refiner Y) := by
  choose R hRo hRlf hRsub hRU using fun G : Y → Set Y ↦
    exists_locallyFinite_refinements hFσ (fun x ↦ interior (G x)) fun _ ↦ isOpen_interior
  exact ⟨⟨R, hRo, hRlf, hRsub, hRU⟩⟩

/-- A family `F` is locally finite if each member lies in a member `f (φ k)` of a locally finite
family `f`, and for each `a` the nonempty members `F k` with `φ k = a` form a locally finite
family. -/
theorem locallyFinite_of_fibres {ι κ : Type*} {f : ι → Set Y} {F : κ → Set Y}
    (hf : LocallyFinite f) (φ : κ → ι) (hφ : ∀ k, F k ⊆ f (φ k))
    (hfib : ∀ a, LocallyFinite fun k : {k // φ k = a ∧ (F k).Nonempty} ↦ F k) :
    LocallyFinite F := by
  intro p
  obtain ⟨t, ht, htf⟩ := hf p
  choose u hu hfin using fun a ↦ hfib a p
  refine ⟨t ∩ ⋂ a ∈ htf.toFinset, u a,
    inter_mem ht ((Finset.iInter_mem_sets _).2 fun a _ ↦ hu a), ?_⟩
  refine (htf.biUnion fun a _ ↦ (hfin a).image fun k ↦ k.val).subset ?_
  rintro k ⟨z, hzF, hzt, hzu⟩
  have ha : φ k ∈ {a | (f a ∩ t).Nonempty} := ⟨z, hφ k hzF, hzt⟩
  exact mem_iUnion₂.2 ⟨φ k, ha, ⟨k, rfl, z, hzF⟩,
    ⟨z, hzF, mem_iInter₂.1 hzu _ (htf.mem_toFinset.2 ha)⟩, rfl⟩

end TopologyByExample.Morita

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.Prop1Base
section _Consolidated_003

/-!
# A σ-locally finite base from the data of Proposition 1 of Chiba–Przymusiński–Rudin

This file carries out the base construction in the proof of Proposition 1 of K. Chiba,
T. C. Przymusiński and M. E. Rudin, *Normality of product spaces and Morita's conjectures*,
Topology Appl. 22 (1986), 19–32, from the abstract data `CprBaseData Y S` of `Prop1BaseDefs`.
The result: a regular `T₁` paracompact space in which every open set is `F_σ` and which carries
such data is metrizable (`metrizableSpace_of_cprBaseData`).

Fix `i₁, j₁ ∈ ℕ`. A node of the paper's trees is recorded by two lists, `js` of index pairs
`(i, j)` and `ys` of points, both newest first. Its open set `node js ys` is defined by recursion:
the empty node has the whole space; the node obtained by adding the block `(i, j)`, `y` to a node
`S` has the member indexed by `y` of the `j`-th locally finite refinement of the family
`x ↦ U_S ∩ W_{i₁ j₁}(x)`, where `x` ranges over the points of `U_S` outside the sets
`V σ_{i_k y_k}` of the blocks of `S` (the other members of the family are empty). In the paper the
open set of a new block is chosen among the members of that refinement and the point is the index
of the chosen member; here the open set is determined by the point and `j`, so every pair of
lists is a node and no validity predicate is needed (pairs of lists of different lengths get the
empty set).

The base consists of the families `fam (i₁, j₁, js, i', j')`, whose members, indexed by the lists
`ys` and the points `y`, are the members of the `j'`-th refinement at the node `(js, ys)` cut down
by `V σ_{i' y}`. The paper groups the members of all levels with the same index sequence into one
family `L_J`; we keep one family per level, which gives a countable index set as well. Each family
is locally finite, by induction on `js` (property (I) of the paper), and together they form a
base (property (II)): given `p` and a minimal index `σ = σ_{i₁ p}` of `p`, one follows a branch
of the tree along `p`, and property (K) shows that each new point lies in `V σ`; if `σ` is minimal
for the new point we have found a base member between `p` and `V σ`, and otherwise the new point
has a minimal index strictly below `σ` different from all earlier ones, which can happen only
finitely often. The Nagata–Smirnov theorem then gives metrizability.

## Main results

* `TopologyByExample.Morita.CprBaseData.locallyFinite_fam`: property (I).
* `TopologyByExample.Morita.CprBaseData.exists_fam`: property (II).
* `TopologyByExample.Morita.metrizableSpace_of_cprBaseData`.

## References

The construction follows the proof of Proposition 1 in the paper cited above (pp. 25–28), with
the details the paper leaves out supplied by us, and with
the tree bookkeeping reorganised as described above; nothing here is claimed to be new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Morita

namespace CprBaseData

variable {Y : Type*} [TopologicalSpace Y] {S : Type*} [Preorder S]
  (D : CprBaseData Y S) (rf : Refiner Y) (i₁ j₁ : ℕ)

/-- The union of the sets `V σ_{i y}` over the blocks `(i, j)`, `y` of a node. -/
noncomputable def blockV : List (ℕ × ℕ) → List Y → Set Y
  | (i, _) :: js, y :: ys => D.V (D.enum y i) ∪ blockV js ys
  | _, _ => ∅

/-- The list of the indices `σ_{i y}` over the blocks `(i, j)`, `y` of a node. -/
noncomputable def blockSig : List (ℕ × ℕ) → List Y → List S
  | (i, _) :: js, y :: ys => D.enum y i :: blockSig js ys
  | _, _ => []

open scoped Classical in
/-- The open set `U` of a node (empty for lists of different lengths). -/
noncomputable def node : List (ℕ × ℕ) → List Y → Set Y
  | [], [] => univ
  | (_, j) :: js, y :: ys => rf.R (fun x ↦ if x ∈ node js ys \ D.blockV js ys then
      node js ys ∩ D.nbhd i₁ j₁ x else ∅) j y
  | _, _ => ∅

open scoped Classical in
/-- The family refined at a node: `x ↦ U ∩ W_{i₁ j₁}(x)` for the points `x` of `U` outside the
sets of the blocks, and empty otherwise. -/
noncomputable def gen (js : List (ℕ × ℕ)) (ys : List Y) (x : Y) : Set Y :=
  if x ∈ D.node rf i₁ j₁ js ys \ D.blockV js ys then D.node rf i₁ j₁ js ys ∩ D.nbhd i₁ j₁ x
  else ∅

theorem node_cons (i j : ℕ) (js : List (ℕ × ℕ)) (y : Y) (ys : List Y) :
    D.node rf i₁ j₁ ((i, j) :: js) (y :: ys) = rf.R (D.gen rf i₁ j₁ js ys) j y := by
  simp only [node]
  rfl

theorem node_nil_cons (y : Y) (ys : List Y) : D.node rf i₁ j₁ [] (y :: ys) = ∅ := by
  simp only [node]

theorem node_cons_nil (b : ℕ × ℕ) (js : List (ℕ × ℕ)) : D.node rf i₁ j₁ (b :: js) [] = ∅ := by
  obtain ⟨i, j⟩ := b
  simp only [node]

theorem blockV_cons (i j : ℕ) (js : List (ℕ × ℕ)) (y : Y) (ys : List Y) :
    D.blockV ((i, j) :: js) (y :: ys) = D.V (D.enum y i) ∪ D.blockV js ys := by
  simp only [blockV]

theorem blockSig_cons (i j : ℕ) (js : List (ℕ × ℕ)) (y : Y) (ys : List Y) :
    D.blockSig ((i, j) :: js) (y :: ys) = D.enum y i :: D.blockSig js ys := by
  simp only [blockSig]

theorem isOpen_node : ∀ (js : List (ℕ × ℕ)) (ys : List Y), IsOpen (D.node rf i₁ j₁ js ys)
  | [], [] => isOpen_univ
  | (i, j) :: js, y :: ys => by rw [node_cons]; exact rf.isOpen _ _ _
  | [], y :: ys => by rw [node_nil_cons]; exact isOpen_empty
  | b :: js, [] => by rw [node_cons_nil]; exact isOpen_empty

theorem mem_gen {js : List (ℕ × ℕ)} {ys : List Y} {x z : Y} :
    z ∈ D.gen rf i₁ j₁ js ys x ↔ x ∈ D.node rf i₁ j₁ js ys \ D.blockV js ys ∧
      z ∈ D.node rf i₁ j₁ js ys ∧ z ∈ D.nbhd i₁ j₁ x := by
  unfold gen
  split_ifs with h <;> simp [h]

theorem isOpen_gen (js : List (ℕ × ℕ)) (ys : List Y) (x : Y) :
    IsOpen (D.gen rf i₁ j₁ js ys x) := by
  unfold gen
  split_ifs
  exacts [(D.isOpen_node rf i₁ j₁ js ys).inter (D.isOpen_nbhd _ _ _), isOpen_empty]

/-- A point of a refinement member at a node: the index lies in the node's open set outside the
sets of the blocks, and the point lies in the node's open set and in `W_{i₁ j₁}` of the index. -/
theorem mem_of_mem_R {js : List (ℕ × ℕ)} {ys : List Y} {j : ℕ} {x z : Y}
    (hz : z ∈ rf.R (D.gen rf i₁ j₁ js ys) j x) :
    x ∈ D.node rf i₁ j₁ js ys \ D.blockV js ys ∧ z ∈ D.node rf i₁ j₁ js ys ∧
      z ∈ D.nbhd i₁ j₁ x :=
  (D.mem_gen rf i₁ j₁).1 (interior_subset (rf.subset _ _ _ hz))

/-- The members of the `j`-th refinement at the nodes with index list `js`, indexed by the point
list of the node and the index point. -/
noncomputable def piece (js : List (ℕ × ℕ)) (j : ℕ) (k : List Y × Y) : Set Y :=
  rf.R (D.gen rf i₁ j₁ js k.1) j k.2

/-- The parent of a node with its last index point. -/
def parent : List Y × Y → List Y × Y
  | ([], y) => ([], y)
  | (z :: ys, _) => (ys, z)

theorem eq_nil_of_nonempty {j : ℕ} {k : List Y × Y} (h : (D.piece rf i₁ j₁ [] j k).Nonempty) :
    k.1 = [] := by
  obtain ⟨ys, y⟩ := k
  cases ys with
  | nil => rfl
  | cons w ys =>
    obtain ⟨z, hz⟩ := h
    have := (D.mem_of_mem_R rf i₁ j₁ hz).2.1
    rw [node_nil_cons] at this
    exact this.elim

theorem eq_cons_of_nonempty {b : ℕ × ℕ} {js : List (ℕ × ℕ)} {j : ℕ} {k : List Y × Y}
    {ys' : List Y} {w : Y} (hk : parent k = (ys', w))
    (h : (D.piece rf i₁ j₁ (b :: js) j k).Nonempty) : k.1 = w :: ys' := by
  obtain ⟨ys, y⟩ := k
  cases ys with
  | nil =>
    obtain ⟨z, hz⟩ := h
    have := (D.mem_of_mem_R rf i₁ j₁ hz).2.1
    rw [node_cons_nil] at this
    exact this.elim
  | cons v ys =>
    simp only [parent, Prod.mk.injEq] at hk
    obtain ⟨rfl, rfl⟩ := hk
    rfl

/-- **Property (I).** The members of the `j`-th refinement at all nodes with a given index list
form a locally finite family. -/
theorem locallyFinite_piece :
    ∀ (js : List (ℕ × ℕ)) (j : ℕ), LocallyFinite (D.piece rf i₁ j₁ js j)
  | [], j => by
    refine locallyFinite_of_fibres (f := fun _ : Unit ↦ (univ : Set Y))
      (locallyFinite_of_finite _) (fun _ ↦ ()) (fun _ ↦ subset_univ _) fun _ ↦ ?_
    refine ((rf.locallyFinite (D.gen rf i₁ j₁ [] []) j).comp_injective
      (g := fun k : {k : List Y × Y // () = () ∧ (D.piece rf i₁ j₁ [] j k).Nonempty} ↦
        k.val.2) ?_).subset ?_
    · rintro ⟨⟨ys, y⟩, -, h⟩ ⟨⟨ys', y'⟩, -, h'⟩ (hy : y = y')
      have h1 := D.eq_nil_of_nonempty rf i₁ j₁ h
      have h2 := D.eq_nil_of_nonempty rf i₁ j₁ h'
      simp only at h1 h2
      subst h1 h2 hy
      rfl
    · rintro ⟨⟨ys, y⟩, -, h⟩
      have h1 := D.eq_nil_of_nonempty rf i₁ j₁ h
      simp only at h1
      subst h1
      exact subset_rfl
  | (i, j') :: js, j => by
    refine locallyFinite_of_fibres (locallyFinite_piece js j') parent ?_ ?_
    · rintro ⟨ys, y⟩
      cases ys with
      | nil =>
        intro z hz
        have := (D.mem_of_mem_R rf i₁ j₁ hz).2.1
        rw [node_cons_nil] at this
        exact this.elim
      | cons w ys =>
        intro z hz
        have := (D.mem_of_mem_R rf i₁ j₁ hz).2.1
        rwa [node_cons] at this
    · rintro ⟨ys', w⟩
      refine ((rf.locallyFinite (D.gen rf i₁ j₁ ((i, j') :: js) (w :: ys')) j).comp_injective
        (g := fun k : {k : List Y × Y // parent k = (ys', w) ∧
          (D.piece rf i₁ j₁ ((i, j') :: js) j k).Nonempty} ↦ k.val.2) ?_).subset ?_
      · rintro ⟨⟨ys, y⟩, hk, h⟩ ⟨⟨ys₂, y₂⟩, hk₂, h₂⟩ (hy : y = y₂)
        have h1 := D.eq_cons_of_nonempty rf i₁ j₁ hk h
        have h2 := D.eq_cons_of_nonempty rf i₁ j₁ hk₂ h₂
        simp only at h1 h2
        subst h1 h2 hy
        rfl
      · rintro ⟨⟨ys, y⟩, hk, h⟩
        have h1 := D.eq_cons_of_nonempty rf i₁ j₁ hk h
        simp only at h1
        subst h1
        exact subset_rfl

end CprBaseData

/-- The index type of the base families: `(i₁, j₁, js, i', j')`. -/
abbrev CprIndex : Type := ℕ × ℕ × List (ℕ × ℕ) × ℕ × ℕ

namespace CprBaseData

variable {Y : Type*} [TopologicalSpace Y] {S : Type*} [Preorder S]
  (D : CprBaseData Y S) (rf : Refiner Y)

/-- The base family with index `(i₁, j₁, js, i', j')`: the members of the `j'`-th refinement at the
nodes with index list `js`, each cut down by `V σ_{i' y}` for its index point `y`. -/
noncomputable def fam (K : CprIndex) (k : List Y × Y) : Set Y :=
  D.piece rf K.1 K.2.1 K.2.2.1 K.2.2.2.2 k ∩ D.V (D.enum k.2 K.2.2.2.1)

theorem isOpen_fam (K : CprIndex) (k : List Y × Y) : IsOpen (D.fam rf K k) :=
  (rf.isOpen _ _ _).inter (D.isOpen_V _)

/-- **Property (I).** Each base family is locally finite. -/
theorem locallyFinite_fam (K : CprIndex) : LocallyFinite (D.fam rf K) :=
  (D.locallyFinite_piece rf _ _ _ _).subset fun _ ↦ inter_subset_left

/-- The member sets of a node lie in the union of the sets of its blocks. -/
theorem V_subset_blockV :
    ∀ (js : List (ℕ × ℕ)) (ys : List Y) (τ : S), τ ∈ D.blockSig js ys → D.V τ ⊆ D.blockV js ys
  | (i, j) :: js, y :: ys, τ, h => by
    rw [blockSig_cons, List.mem_cons] at h
    rw [blockV_cons]
    rcases h with rfl | h
    · exact subset_union_left
    · exact (V_subset_blockV js ys τ h).trans subset_union_right
  | [], _, τ, h => by simp [blockSig] at h
  | _ :: _, [], τ, h => by simp [blockSig] at h

/-- The invariant of a branch along `p` for `σ = σ_{i₁ p}`: `p` lies in the node's open set and
outside the sets of its blocks, and the indices of the blocks are distinct and below `σ`. -/
def Inv (i₁ j₁ : ℕ) (p : Y) (js : List (ℕ × ℕ)) (ys : List Y) : Prop :=
  p ∈ D.node rf i₁ j₁ js ys ∧ p ∉ D.blockV js ys ∧ (D.blockSig js ys).Nodup ∧
    ∀ τ ∈ D.blockSig js ys, τ < D.enum p i₁

/-- One step along the branch: either a base member lies between `p` and `V σ_{i₁ p}`
(Case a), or the branch extends (Case b). -/
theorem step {i₁ j₁ : ℕ} {p : Y} (hp : p ∈ D.lower (D.V (D.enum p i₁)) j₁)
    {js : List (ℕ × ℕ)} {ys : List Y} (h : D.Inv rf i₁ j₁ p js ys) :
    (∃ K k, p ∈ D.fam rf K k ∧ D.fam rf K k ⊆ D.V (D.enum p i₁)) ∨
      ∃ i j y, D.Inv rf i₁ j₁ p ((i, j) :: js) (y :: ys) := by
  obtain ⟨hpU, hpB, hnd, hlt⟩ := h
  set σ := D.enum p i₁ with hσdef
  have hσ : IsMinSig D.V p σ := D.isMinSig_enum p i₁
  have hpG : p ∈ ⋃ x, interior (D.gen rf i₁ j₁ js ys x) := by
    refine mem_iUnion.2 ⟨p, (D.isOpen_gen rf i₁ j₁ js ys p).interior_eq.symm ▸ ?_⟩
    exact (D.mem_gen rf i₁ j₁).2 ⟨⟨hpU, hpB⟩, hpU, D.mem_nbhd_self _ _ _⟩
  rw [← rf.iUnion_eq] at hpG
  obtain ⟨j₂, y₂, hp2⟩ := mem_iUnion₂.1 hpG
  obtain ⟨hy₂X, -, hpW⟩ := D.mem_of_mem_R rf i₁ j₁ hp2
  have hy₂σ : y₂ ∈ D.V σ := D.mem_V_of_mem_nbhd hp hpW
  by_cases ha : IsMinSig D.V y₂ σ
  · obtain ⟨i', hi'⟩ := D.exists_enum_eq ha
    left
    refine ⟨(i₁, j₁, js, i', j₂), (ys, y₂), ⟨hp2, ?_⟩, ?_⟩
    · change p ∈ D.V (D.enum y₂ i')
      rw [hi']
      exact hσ.1
    · change _ ∩ D.V (D.enum y₂ i') ⊆ _
      rw [hi']
      exact inter_subset_right
  · right
    have : ∃ τ' < σ, y₂ ∈ D.V τ' := by
      by_contra hne
      exact ha ⟨hy₂σ, fun τ hτ hyτ ↦ hne ⟨τ, hτ, hyτ⟩⟩
    obtain ⟨τ', hτ'σ, hyτ'⟩ := this
    obtain ⟨τ, hττ', hτ⟩ := D.exists_isMinSig_le hyτ'
    have hτσ : τ < σ := lt_of_le_of_lt hττ' hτ'σ
    obtain ⟨i₂, hi₂⟩ := D.exists_enum_eq hτ
    refine ⟨i₂, j₂, y₂, ?_, ?_, ?_, ?_⟩
    · rw [node_cons]
      exact hp2
    · rw [blockV_cons, hi₂]
      exact fun h' ↦ h'.elim (hσ.2 τ hτσ) hpB
    · rw [blockSig_cons, hi₂, List.nodup_cons]
      exact ⟨fun hmem ↦ hy₂X.2 (D.V_subset_blockV js ys τ hmem hτ.1), hnd⟩
    · rw [blockSig_cons, hi₂]
      intro τ'' h''
      rcases List.mem_cons.1 h'' with rfl | h''
      exacts [hτσ, hlt τ'' h'']

/-- Along a branch the number of blocks is bounded by the number of indices below `σ_{i₁ p}`. -/
theorem length_le {i₁ j₁ : ℕ} {p : Y} {js : List (ℕ × ℕ)} {ys : List Y}
    (h : D.Inv rf i₁ j₁ p js ys) :
    (D.blockSig js ys).length ≤ (D.finite_le (D.enum p i₁)).toFinset.card := by
  classical
  rw [← List.toFinset_card_of_nodup h.2.2.1]
  refine Finset.card_le_card fun τ hτ ↦ ?_
  rw [List.mem_toFinset] at hτ
  rw [Set.Finite.mem_toFinset]
  exact (h.2.2.2 τ hτ).le

/-- **Property (II), for a minimal index.** If `p ∈ (V σ_{i₁ p})(j₁)`, some base member lies
between `p` and `V σ_{i₁ p}`. -/
theorem exists_fam_of_mem_lower {i₁ j₁ : ℕ} {p : Y} (hp : p ∈ D.lower (D.V (D.enum p i₁)) j₁) :
    ∃ K k, p ∈ D.fam rf K k ∧ D.fam rf K k ⊆ D.V (D.enum p i₁) := by
  suffices key : ∀ (n : ℕ) (js : List (ℕ × ℕ)) (ys : List Y), D.Inv rf i₁ j₁ p js ys →
      (D.finite_le (D.enum p i₁)).toFinset.card - (D.blockSig js ys).length ≤ n →
      ∃ K k, p ∈ D.fam rf K k ∧ D.fam rf K k ⊆ D.V (D.enum p i₁) by
    refine key _ [] [] ⟨mem_univ p, ?_, ?_, ?_⟩ le_rfl <;> simp [blockV, blockSig]
  intro n
  induction n with
  | zero =>
    intro js ys h hn
    rcases D.step rf hp h with hg | ⟨i, j, y, h'⟩
    · exact hg
    · have := D.length_le rf h'
      rw [blockSig_cons, List.length_cons] at this
      omega
  | succ n ih =>
    intro js ys h hn
    rcases D.step rf hp h with hg | ⟨i, j, y, h'⟩
    · exact hg
    · refine ih _ _ h' ?_
      rw [blockSig_cons, List.length_cons]
      omega

/-- **Property (II).** Every neighbourhood of every point contains a base member containing the
point. -/
theorem exists_fam {p : Y} {O : Set Y} (hO : IsOpen O) (hp : p ∈ O) :
    ∃ K k, p ∈ D.fam rf K k ∧ D.fam rf K k ⊆ O := by
  obtain ⟨i₁, hi₁⟩ := D.exists_enum_eq (D.isMinSig_sig p O hO hp)
  have hpV : p ∈ D.V (D.enum p i₁) := D.mem_V_enum p i₁
  obtain ⟨K, k, hpk, hk⟩ := D.exists_fam_of_mem_lower rf (D.mem_lower_self hpV)
  refine ⟨K, k, hpk, hk.trans ?_⟩
  rw [hi₁]
  exact D.V_sig_subset p O hO hp

end CprBaseData

/-- **The base construction of Proposition 1 of Chiba–Przymusiński–Rudin.** A regular `T₁`
paracompact space in which every open set is a countable union of closed sets, and which carries
the data `CprBaseData Y S`, has a σ-locally finite base, and so is metrizable. -/
theorem metrizableSpace_of_cprBaseData {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    [RegularSpace Y] [ParacompactSpace Y]
    (hFσ : ∀ U : Set Y, IsOpen U → ∃ C : ℕ → Set Y, (∀ n, IsClosed (C n)) ∧ ⋃ n, C n = U)
    {S : Type*} [Preorder S] (D : CprBaseData Y S) : MetrizableSpace Y := by
  obtain ⟨rf⟩ := Refiner.nonempty hFσ
  obtain ⟨s, hs⟩ := exists_surjective_nat CprIndex
  have hbasis : TopologicalSpace.IsTopologicalBasis (⋃ n, range (D.fam rf (s n))) := by
    refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds ?_ fun p O hp hO ↦ ?_
    · intro u hu
      obtain ⟨n, k, rfl⟩ := mem_iUnion.1 hu
      exact D.isOpen_fam rf _ k
    · obtain ⟨K, k, hpk, hk⟩ := D.exists_fam rf hO hp
      obtain ⟨n, rfl⟩ := hs K
      exact ⟨_, mem_iUnion.2 ⟨n, k, rfl⟩, hpk, hk⟩
  have : SigmaLocallyFiniteBase Y :=
    ⟨⟨fun n ↦ range (D.fam rf (s n)), hbasis,
      fun n ↦ (D.locallyFinite_fam rf (s n)).on_range⟩⟩
  exact metrizableSpace_of_sigmaLocallyFiniteBase

end TopologyByExample.Morita

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.Morita.HurewiczBasic
section _Consolidated_004

/-!
# σ-locally compact sets and the locally compact region of a metric space

A topological space is *σ-locally compact* if it is covered by countably many closed subsets each
of which is locally compact in the subspace topology
(`TopologyByExample.Morita.IsSigmaLocallyCompact`).
We work mostly with a set-level version: `IsLCSet F` says that `F` is closed and every point of
`F` has a neighbourhood `U` with `F ∩ U` contained in a compact set, and `SigmaLC S` says that
`S` is a countable union of such sets. In a Hausdorff space `IsLCSet F` is the same as `F` being
closed and locally compact as a subspace (`isLCSet_iff`), so `IsSigmaLocallyCompact X` is
`SigmaLC univ` (`isSigmaLocallyCompact_iff`).

## Main statements

* `SigmaLC.iUnion`, `SigmaLC.inter_isClosed`, `SigmaLC.inter_isOpen`: countable unions,
  intersections with closed sets, and (in metric spaces) intersections with open sets of
  σ-locally compact sets are σ-locally compact.
* `LocallyFinite.isLCSet_iUnion`: a locally finite union of closed locally compact sets is closed
  and locally compact.
* `sigmaLC_lcRegion`: in a metric space `X`, the open set `lcRegion X` of points having a
  σ-locally compact closed ball around them is itself σ-locally compact.
* `not_isCompact_inter_closedBall`: hence the complement `K` of `lcRegion X` is nowhere locally
  compact: `K ∩ closedBall x r` is not compact for `x ∈ K` and `r > 0`.

The proof of `sigmaLC_lcRegion` is our own reconstruction of the standard argument. The open
subspace `lcRegion X` is metrizable, hence paracompact; a locally finite open refinement `v` of
the cover by half-balls gives closures `closure (v y)`, each a closed subset of a σ-locally
compact ball, hence a countable union of sets `G y n`. For fixed `n` and `m` the family
`G y n ∩ innerPart W m`, where `innerPart W m` is the closed set of points at distance at least
`1 / (m + 1)` from the complement of `W`, is locally finite in the whole space, so its union is
closed and locally compact.

No source for this argument was read; the theorem is in the spirit of Hurewicz's classical
theorem that a Polish space which is not `σ`-compact contains a closed copy of the irrationals.
This file is part of the infrastructure for Morita's implication M(b) ⇒ M(c)
(`TopologyByExample.OpenProblems.Solutions.Morita.BImpliesC`), which yields M(c) (catalogue
problem TBE-OP-0066) from the proof of M(b) in
`TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.Morita

/-- A topological space is σ-locally compact if it is covered by countably many closed subsets,
each locally compact in the subspace topology. -/
def IsSigmaLocallyCompact (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ LocallyCompactSpace (F n)) ∧ ⋃ n, F n = Set.univ

section Topological

variable {X : Type*} [TopologicalSpace X]

/-- `F` is closed and each point of `F` has a neighbourhood `U` such that `F ∩ U` lies in a
compact set. -/
def IsLCSet (F : Set X) : Prop :=
  IsClosed F ∧ ∀ x ∈ F, ∃ U ∈ 𝓝 x, ∃ K, IsCompact K ∧ F ∩ U ⊆ K

/-- `S` is a countable union of closed locally compact sets. -/
def SigmaLC (S : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsLCSet (F n)) ∧ ⋃ n, F n = S

/-- Every point (not only points of `F`) has a neighbourhood `U` such that `F ∩ U` lies in a
compact set. -/
theorem IsLCSet.exists_nhds {F : Set X} (hF : IsLCSet F) (x : X) :
    ∃ U ∈ 𝓝 x, ∃ K, IsCompact K ∧ F ∩ U ⊆ K := by
  by_cases hx : x ∈ F
  · exact hF.2 x hx
  · exact ⟨Fᶜ, hF.1.isOpen_compl.mem_nhds hx, ∅, isCompact_empty, by simp⟩

/-- The empty set is closed and locally compact. -/
theorem isLCSet_empty : IsLCSet (∅ : Set X) := ⟨isClosed_empty, by simp⟩

/-- The intersection of a closed locally compact set with a closed set is closed and locally
compact. -/
theorem IsLCSet.inter_isClosed {F C : Set X} (hF : IsLCSet F) (hC : IsClosed C) :
    IsLCSet (F ∩ C) := by
  refine ⟨hF.1.inter hC, fun x hx => ?_⟩
  obtain ⟨U, hU, K, hK, hFK⟩ := hF.2 x hx.1
  exact ⟨U, hU, K, hK, fun y hy => hFK ⟨hy.1.1, hy.2⟩⟩

/-- In a Hausdorff space a compact set is closed and locally compact. -/
theorem IsCompact.isLCSet [T2Space X] {K : Set X} (hK : IsCompact K) : IsLCSet K :=
  ⟨hK.isClosed, fun _ _ => ⟨univ, univ_mem, K, hK, inter_subset_left⟩⟩

/-- In a Hausdorff space, `IsLCSet F` means that `F` is closed and locally compact. -/
theorem isLCSet_iff [T2Space X] {F : Set X} :
    IsLCSet F ↔ IsClosed F ∧ LocallyCompactSpace F := by
  constructor
  · rintro ⟨hc, hl⟩
    refine ⟨hc, ?_⟩
    have : WeaklyLocallyCompactSpace F := ⟨fun y => by
      obtain ⟨U, hU, K, hK, hFK⟩ := hl y y.property
      refine ⟨(↑) ⁻¹' K, ?_, mem_of_superset
        (continuous_subtypeVal.continuousAt.preimage_mem_nhds hU) fun z hz => hFK ⟨z.property, hz⟩⟩
      rw [Subtype.isCompact_iff, image_preimage_eq_inter_range, Subtype.range_coe]
      exact hK.inter_right hc⟩
    infer_instance
  · rintro ⟨hc, hl⟩
    refine ⟨hc, fun x hx => ?_⟩
    obtain ⟨C, hCc, hC⟩ := exists_compact_mem_nhds (⟨x, hx⟩ : F)
    obtain ⟨U, hU, hUC⟩ := (mem_nhds_subtype F ⟨x, hx⟩ C).1 hC
    exact ⟨U, hU, (↑) '' C, hCc.image continuous_subtypeVal,
      fun y hy => ⟨⟨y, hy.1⟩, hUC hy.2, rfl⟩⟩

/-- In a Hausdorff space, σ-local compactness of the space is `SigmaLC univ`. -/
theorem isSigmaLocallyCompact_iff [T2Space X] :
    IsSigmaLocallyCompact X ↔ SigmaLC (univ : Set X) := by
  simp only [IsSigmaLocallyCompact, SigmaLC, isLCSet_iff]

/-- A locally finite union of closed locally compact sets is closed and locally compact. -/
theorem LocallyFinite.isLCSet_iUnion {ι : Type*} {F : ι → Set X} (hf : LocallyFinite F)
    (hF : ∀ i, IsLCSet (F i)) : IsLCSet (⋃ i, F i) := by
  refine ⟨hf.isClosed_iUnion fun i => (hF i).1, fun x _ => ?_⟩
  obtain ⟨N, hN, hS⟩ := hf x
  choose U hU K hK hFK using fun i => (hF i).exists_nhds x
  refine ⟨N ∩ ⋂ i ∈ {i | (F i ∩ N).Nonempty}, U i,
    inter_mem hN ((biInter_mem hS).2 fun i _ => hU i),
    ⋃ i ∈ {i | (F i ∩ N).Nonempty}, K i, hS.isCompact_biUnion fun i _ => hK i, ?_⟩
  rintro y ⟨hy, hyN, hyU⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 hy
  have hi' : i ∈ {i | (F i ∩ N).Nonempty} := ⟨y, hi, hyN⟩
  exact mem_biUnion hi' (hFK i ⟨hi, mem_iInter₂.1 hyU i hi'⟩)

/-- The empty set is σ-locally compact. -/
theorem sigmaLC_empty : SigmaLC (∅ : Set X) :=
  ⟨fun _ => ∅, fun _ => isLCSet_empty, by simp⟩

/-- A closed locally compact set is σ-locally compact. -/
theorem IsLCSet.sigmaLC {F : Set X} (hF : IsLCSet F) : SigmaLC F :=
  ⟨fun _ => F, fun _ => hF, iUnion_const F⟩

/-- A countable union of σ-locally compact sets is σ-locally compact. -/
theorem SigmaLC.iUnion {ι : Type*} [Countable ι] {S : ι → Set X} (h : ∀ i, SigmaLC (S i)) :
    SigmaLC (⋃ i, S i) := by
  choose F hF hFS using h
  rcases isEmpty_or_nonempty ι with hι | hι
  · simpa using (sigmaLC_empty : SigmaLC (∅ : Set X))
  · obtain ⟨g, hg⟩ := exists_surjective_nat (ι × ℕ)
    refine ⟨fun n => F (g n).1 (g n).2, fun n => hF _ _, ?_⟩
    ext x
    simp only [mem_iUnion, ← hFS]
    constructor
    · rintro ⟨n, hn⟩
      exact ⟨_, _, hn⟩
    · rintro ⟨i, m, hm⟩
      obtain ⟨n, hn⟩ := hg (i, m)
      exact ⟨n, by rw [hn]; exact hm⟩

/-- A union of two σ-locally compact sets is σ-locally compact. -/
theorem SigmaLC.union {S T : Set X} (hS : SigmaLC S) (hT : SigmaLC T) : SigmaLC (S ∪ T) := by
  rw [union_eq_iUnion]
  exact SigmaLC.iUnion fun b => by cases b <;> assumption

/-- The intersection of a σ-locally compact set with a closed set is σ-locally compact. -/
theorem SigmaLC.inter_isClosed {S C : Set X} (h : SigmaLC S) (hC : IsClosed C) :
    SigmaLC (S ∩ C) := by
  obtain ⟨F, hF, rfl⟩ := h
  exact ⟨fun n => F n ∩ C, fun n => (hF n).inter_isClosed hC, by rw [iUnion_inter]⟩

/-- A closed subset of a σ-locally compact set is σ-locally compact. -/
theorem SigmaLC.mono_isClosed {S C : Set X} (h : SigmaLC S) (hC : IsClosed C) (hCS : C ⊆ S) :
    SigmaLC C := by
  simpa [inter_eq_right.2 hCS] using h.inter_isClosed hC

end Topological

section Metric

variable {X : Type*} [MetricSpace X]

/-- The closed set of points at distance at least `1 / (m + 1)` from the complement of `U`. -/
noncomputable def innerPart (U : Set X) (m : ℕ) : Set X :=
  (thickening (1 / ((m : ℝ) + 1)) Uᶜ)ᶜ

/-- `innerPart U m` is closed. -/
theorem isClosed_innerPart (U : Set X) (m : ℕ) : IsClosed (innerPart U m) :=
  isOpen_thickening.isClosed_compl

/-- `innerPart U m` is contained in `U`. -/
theorem innerPart_subset (U : Set X) (m : ℕ) : innerPart U m ⊆ U := fun x hx => by
  by_contra h
  exact hx (self_subset_thickening Nat.one_div_pos_of_nat _ h)

/-- An open set is the union of its inner parts. -/
theorem iUnion_innerPart {U : Set X} (hU : IsOpen U) : ⋃ m, innerPart U m = U := by
  refine Subset.antisymm (iUnion_subset fun m => innerPart_subset U m) fun x hx => ?_
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU x hx
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
  refine mem_iUnion.2 ⟨m, fun h => ?_⟩
  obtain ⟨z, hz, hxz⟩ := mem_thickening_iff.1 h
  exact hz (hball (by rw [mem_ball, dist_comm]; exact hxz.trans hm))

/-- In a metric space, the intersection of a σ-locally compact set with an open set is
σ-locally compact. -/
theorem SigmaLC.inter_isOpen {S U : Set X} (h : SigmaLC S) (hU : IsOpen U) :
    SigmaLC (S ∩ U) := by
  rw [← iUnion_innerPart hU, inter_iUnion]
  exact SigmaLC.iUnion fun m => h.inter_isClosed (isClosed_innerPart U m)

variable (X) in
/-- The points of `X` around which some closed ball is σ-locally compact. -/
def lcRegion : Set X := {x | ∃ r > 0, SigmaLC (closedBall x r)}

/-- If the closed ball `closedBall x r` is σ-locally compact, the open ball `ball x r` lies in the
locally compact region. -/
theorem ball_subset_lcRegion {x : X} {r : ℝ} (h : SigmaLC (closedBall x r)) :
    ball x r ⊆ lcRegion X := fun y hy =>
  ⟨r - dist y x, sub_pos.2 hy,
    h.mono_isClosed isClosed_closedBall (closedBall_subset_closedBall' (by linarith))⟩

/-- The locally compact region is open. -/
theorem isOpen_lcRegion : IsOpen (lcRegion X) :=
  Metric.isOpen_iff.2 fun _ ⟨r, hr, h⟩ => ⟨r, hr, ball_subset_lcRegion h⟩

/-- The locally compact region of a metric space is σ-locally compact. -/
theorem sigmaLC_lcRegion : SigmaLC (lcRegion X) := by
  set W := lcRegion X with hW
  have hWo : IsOpen W := isOpen_lcRegion
  choose r hr hrW using fun y : W => (y.property : ∃ r > 0, SigmaLC (closedBall (y : X) r))
  choose F hF hFU using fun y : W =>
    (hrW y : ∃ F : ℕ → Set X, (∀ n, IsLCSet (F n)) ∧ ⋃ n, F n = closedBall (y : X) (r y))
  obtain ⟨v, -, hvU, hvlf, hvu⟩ := precise_refinement
    (fun y : W => ((↑) : W → X) ⁻¹' ball (y : X) (r y / 2))
    (fun y => isOpen_ball.preimage continuous_subtypeVal)
    (eq_univ_of_forall fun y => mem_iUnion.2 ⟨y, by simp [hr y]⟩)
  set A : W → Set X := fun y => closure (((↑) : W → X) '' v y) with hA
  have hAball : ∀ y, A y ⊆ closedBall (y : X) (r y / 2) := fun y =>
    (closure_mono ((image_mono (hvu y)).trans (image_preimage_subset _ _))).trans
      closure_ball_subset_closedBall
  have hAF : ∀ y, A y ⊆ ⋃ n, F y n := fun y => by
    rw [hFU y]
    exact (hAball y).trans (closedBall_subset_closedBall (half_le_self (hr y).le))
  have hAlf : ∀ x ∈ W, ∃ O ∈ 𝓝 x, {y | (A y ∩ O).Nonempty}.Finite := by
    intro x hx
    obtain ⟨N, hN, hNf⟩ := hvlf ⟨x, hx⟩
    obtain ⟨u, hu, huN⟩ := (mem_nhds_subtype W ⟨x, hx⟩ N).1 hN
    refine ⟨interior u, interior_mem_nhds.2 hu, hNf.subset ?_⟩
    rintro y hy
    obtain ⟨_, ⟨w, hwv, rfl⟩, hwu⟩ := (closure_inter_open_nonempty_iff isOpen_interior).1 hy
    exact ⟨w, hwv, huN (interior_subset hwu : (w : X) ∈ u)⟩
  have hlf : ∀ n m, LocallyFinite fun y => F y n ∩ A y ∩ innerPart W m := by
    intro n m x
    by_cases hx : x ∈ W
    · obtain ⟨O, hO, hOf⟩ := hAlf x hx
      exact ⟨O, hO, hOf.subset fun y ⟨z, hz, hzO⟩ => ⟨z, hz.1.2, hzO⟩⟩
    · refine ⟨(innerPart W m)ᶜ, (isClosed_innerPart W m).isOpen_compl.mem_nhds
        fun h => hx (innerPart_subset W m h), finite_empty.subset ?_⟩
      rintro y ⟨z, hz, hzc⟩
      exact hzc hz.2
  have hG : ∀ n m, IsLCSet (⋃ y, F y n ∩ A y ∩ innerPart W m) := fun n m =>
    LocallyFinite.isLCSet_iUnion (hlf n m) fun y =>
      ((hF y n).inter_isClosed isClosed_closure).inter_isClosed (isClosed_innerPart W m)
  have hEq : (⋃ p : ℕ × ℕ, ⋃ y, F y p.1 ∩ A y ∩ innerPart W p.2) = W := by
    refine Subset.antisymm (iUnion_subset fun p => iUnion_subset fun y =>
      inter_subset_right.trans (innerPart_subset W p.2)) fun x hx => ?_
    have hxv : (⟨x, hx⟩ : W) ∈ ⋃ y, v y := by rw [hvU]; trivial
    obtain ⟨y, hy⟩ := mem_iUnion.1 hxv
    have hxA : x ∈ A y := subset_closure ⟨_, hy, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 (hAF y hxA)
    have hxm : x ∈ ⋃ m, innerPart W m := by rw [iUnion_innerPart hWo]; exact hx
    obtain ⟨m, hm⟩ := mem_iUnion.1 hxm
    exact mem_iUnion.2 ⟨(n, m), mem_iUnion.2 ⟨y, ⟨hn, hxA⟩, hm⟩⟩
  rw [← hEq]
  exact SigmaLC.iUnion fun p => (hG p.1 p.2).sigmaLC

/-- The complement of the locally compact region is nowhere locally compact. -/
theorem not_isCompact_inter_closedBall {x : X} (hx : x ∉ lcRegion X) {r : ℝ} (hr : 0 < r) :
    ¬ IsCompact ((lcRegion X)ᶜ ∩ closedBall x r) := by
  intro hK
  apply hx
  refine ⟨r, hr, ?_⟩
  have : closedBall x r = ((lcRegion X)ᶜ ∩ closedBall x r) ∪ (lcRegion X ∩ closedBall x r) := by
    rw [← union_inter_distrib_right, compl_union_self, univ_inter]
  rw [this]
  exact (IsCompact.isLCSet hK).sigmaLC.union (sigmaLC_lcRegion.inter_isClosed isClosed_closedBall)

end Metric

end TopologyByExample.Morita

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.Morita.HurewiczScheme
section _Consolidated_005

/-!
# A closed copy of the Baire space in a nowhere locally compact closed set

Let `X` be a complete metric space and `K ⊆ X` a nonempty closed set which is nowhere locally
compact: `K ∩ closedBall x r` is not compact for every `x ∈ K` and `r > 0`. Then there is a
closed embedding of the Baire space `ℕ → ℕ` (product topology) into `X`
(`TopologyByExample.Morita.HurewiczScheme.exists_isClosedEmbedding`).

The proof is a Cantor scheme. Since `K ∩ closedBall x r` is complete but not compact, it is not
totally bounded, so it contains an infinite `ε`-separated sequence (`exists_separated_seq`). A
single `choose` fixes, for every centre `x` and radius `r`, such a sequence `p x r` and its
separation constant `ε x r`. A node is a pair (centre, radius); its `i`-th child has centre
`p c (r / 2) i` and radius `min (ε c (r / 2) / 4) (r / 2)`. Along `f : ℕ → ℕ` the nodes are
nested closed balls of radii at most `2⁻ⁿ`, and the embedding sends `f` to the limit of their
centres. Distinct children have closed balls at distance at least `ε / 2`, which gives
injectivity and, together with completeness, that the map is closed. This is our own
reconstruction of the standard argument.

No source for this argument was read; the theorem is in the spirit of Hurewicz's classical
theorem that a Polish space which is not `σ`-compact contains a closed copy of the irrationals.
This file is part of the infrastructure for Morita's implication M(b) ⇒ M(c)
(`TopologyByExample.OpenProblems.Solutions.Morita.BImpliesC`), which yields M(c) (catalogue
problem TBE-OP-0066) from the proof of M(b) in
`TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.Morita.HurewiczScheme

variable {X : Type*} [MetricSpace X] {K : Set X}

/-- A complete, nowhere locally compact closed set contains, inside each closed ball around one
of its points, an infinite separated sequence. -/
theorem exists_separated_seq [CompleteSpace X] (hK : IsClosed K)
    (hnc : ∀ x ∈ K, ∀ r > 0, ¬ IsCompact (K ∩ closedBall x r)) {x : X} (hx : x ∈ K) {r : ℝ}
    (hr : 0 < r) : ∃ ε > 0, ∃ p : ℕ → X, (∀ i, p i ∈ K ∧ dist (p i) x ≤ r) ∧
      Pairwise fun i j => ε ≤ dist (p i) (p j) := by
  have hcpl : IsComplete (K ∩ closedBall x r) := (hK.inter isClosed_closedBall).isComplete
  have htb : ¬ TotallyBounded (K ∩ closedBall x r) := fun h =>
    hnc x hx r hr (isCompact_iff_totallyBounded_isComplete.2 ⟨h, hcpl⟩)
  rw [Metric.totallyBounded_iff] at htb
  push Not at htb
  obtain ⟨ε, hε, hnot⟩ := htb
  obtain ⟨p, hp, hsep⟩ := exists_seq_of_forall_finset_exists (fun y => y ∈ K ∩ closedBall x r)
    (fun a b => ε ≤ dist a b) fun s _ => by
      obtain ⟨y, hy, hys⟩ := not_subset.1 (hnot s s.finite_toSet)
      refine ⟨y, hy, fun a ha => ?_⟩
      simp only [mem_iUnion, mem_ball, Finset.mem_coe, exists_prop, not_exists, not_and,
        not_lt] at hys
      rw [dist_comm]
      exact hys a ha
  refine ⟨ε, hε, p, fun i => ⟨(hp i).1, (hp i).2⟩, fun i j hij => ?_⟩
  rcases lt_or_gt_of_ne hij with h | h
  · exact hsep i j h
  · rw [dist_comm]
    exact hsep j i h

variable (K) in
/-- The data of the scheme: for every centre `x ∈ K` and radius `r > 0`, a sequence of points
of `K ∩ closedBall x r` which is `ε x r`-separated. -/
def Spec (ε : X → ℝ → ℝ) (p : X → ℝ → ℕ → X) : Prop :=
  ∀ x r, x ∈ K → 0 < r → 0 < ε x r ∧ (∀ i, p x r i ∈ K ∧ dist (p x r i) x ≤ r) ∧
    Pairwise fun i j => ε x r ≤ dist (p x r i) (p x r j)

/-- Scheme data exist for a complete, nowhere locally compact closed set. -/
theorem exists_spec [CompleteSpace X] (hK : IsClosed K)
    (hnc : ∀ x ∈ K, ∀ r > 0, ¬ IsCompact (K ∩ closedBall x r)) :
    ∃ ε p, Spec K ε p := by
  have : ∀ (x : X) (r : ℝ), ∃ ε : ℝ, ∃ q : ℕ → X, x ∈ K → 0 < r → 0 < ε ∧
      (∀ i, q i ∈ K ∧ dist (q i) x ≤ r) ∧ Pairwise fun i j => ε ≤ dist (q i) (q j) := by
    intro x r
    by_cases h : x ∈ K ∧ 0 < r
    · obtain ⟨ε, hε, q, hq, hs⟩ := exists_separated_seq hK hnc h.1 h.2
      exact ⟨ε, q, fun _ _ => ⟨hε, hq, hs⟩⟩
    · exact ⟨0, fun _ => x, fun hx hr => absurd ⟨hx, hr⟩ h⟩
  choose ε p hp using this
  exact ⟨ε, p, hp⟩

variable (ε : X → ℝ → ℝ) (p : X → ℝ → ℕ → X)

/-- The `i`-th child of the node `c = (centre, radius)`. -/
noncomputable def step (c : X × ℝ) (i : ℕ) : X × ℝ :=
  (p c.1 (c.2 / 2) i, min (ε c.1 (c.2 / 2) / 4) (c.2 / 2))

/-- The nodes along the branch `f`. -/
noncomputable def orbit (x₀ : X) (f : ℕ → ℕ) : ℕ → X × ℝ
  | 0 => (x₀, 1)
  | n + 1 => step ε p (orbit x₀ f n) (f n)

/-- The map from the Baire space: the limit of the centres along the branch. -/
noncomputable def emb (x₀ : X) (f : ℕ → ℕ) : X :=
  haveI : Nonempty X := ⟨x₀⟩
  limUnder atTop fun n => (orbit ε p x₀ f n).1

variable {ε p}

section Step

variable (hp : Spec K ε p) {c : X × ℝ} (hc : c.1 ∈ K) (hr : 0 < c.2)
include hp hc hr

/-- A child of a valid node is valid, with at most half the radius. -/
theorem step_valid (i : ℕ) :
    (step ε p c i).1 ∈ K ∧ 0 < (step ε p c i).2 ∧ (step ε p c i).2 ≤ c.2 / 2 := by
  obtain ⟨hε, hq, -⟩ := hp c.1 (c.2 / 2) hc (half_pos hr)
  exact ⟨(hq i).1, lt_min (by positivity) (half_pos hr), min_le_right _ _⟩

/-- The centre of a child lies within half the radius of the parent centre. -/
theorem dist_step_le (i : ℕ) : dist (step ε p c i).1 c.1 ≤ c.2 / 2 :=
  ((hp c.1 (c.2 / 2) hc (half_pos hr)).2.1 i).2

/-- A child's closed ball lies in its parent's closed ball. -/
theorem closedBall_step_subset (i : ℕ) :
    closedBall (step ε p c i).1 (step ε p c i).2 ⊆ closedBall c.1 c.2 :=
  closedBall_subset_closedBall' (by
    linarith [(step_valid hp hc hr i).2.2, dist_step_le hp hc hr i])

/-- Points of the closed balls of two distinct children are at distance at least `ε / 2`. -/
theorem le_dist_of_mem_step {i j : ℕ} (hij : i ≠ j) {z w : X}
    (hz : z ∈ closedBall (step ε p c i).1 (step ε p c i).2)
    (hw : w ∈ closedBall (step ε p c j).1 (step ε p c j).2) :
    ε c.1 (c.2 / 2) / 2 ≤ dist z w := by
  have hs := (hp c.1 (c.2 / 2) hc (half_pos hr)).2.2 hij
  have hz' : dist z (step ε p c i).1 ≤ ε c.1 (c.2 / 2) / 4 :=
    (mem_closedBall.1 hz).trans (min_le_left _ _)
  have hw' : dist w (step ε p c j).1 ≤ ε c.1 (c.2 / 2) / 4 :=
    (mem_closedBall.1 hw).trans (min_le_left _ _)
  have := dist_triangle4 (step ε p c i).1 z w (step ε p c j).1
  simp only [step] at hs hz' hw' this
  rw [dist_comm] at hz'
  linarith

end Step

variable {x₀ : X}

/-- Along any branch the nodes are valid, with the `n`-th radius at most `2⁻ⁿ`. -/
theorem orbit_valid (hp : Spec K ε p) (hx₀ : x₀ ∈ K) (f : ℕ → ℕ) (n : ℕ) :
    (orbit ε p x₀ f n).1 ∈ K ∧ 0 < (orbit ε p x₀ f n).2 ∧ (orbit ε p x₀ f n).2 ≤ (1 / 2) ^ n := by
  induction n with
  | zero => exact ⟨hx₀, one_pos, by simp [orbit]⟩
  | succ n ih =>
    obtain ⟨h1, h2, h3⟩ := step_valid hp ih.1 ih.2.1 (f n)
    refine ⟨h1, h2, h3.trans ?_⟩
    rw [pow_succ]
    linarith [ih.2.2]

/-- Along any branch the closed balls are nested. -/
theorem orbit_subset (hp : Spec K ε p) (hx₀ : x₀ ∈ K) (f : ℕ → ℕ) {n m : ℕ} (h : n ≤ m) :
    closedBall (orbit ε p x₀ f m).1 (orbit ε p x₀ f m).2 ⊆
      closedBall (orbit ε p x₀ f n).1 (orbit ε p x₀ f n).2 := by
  induction m, h using Nat.le_induction with
  | base => exact Subset.rfl
  | succ m _ ih =>
    exact (closedBall_step_subset hp (orbit_valid hp hx₀ f m).1 (orbit_valid hp hx₀ f m).2.1
      (f m)).trans ih

omit [MetricSpace X] in
/-- The `n`-th node of a branch depends only on its first `n` entries. -/
theorem orbit_congr {f g : ℕ → ℕ} {n : ℕ} (h : ∀ i < n, f i = g i) :
    orbit ε p x₀ f n = orbit ε p x₀ g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [orbit]
    rw [ih fun i hi => h i (Nat.lt_succ_of_lt hi), h n (Nat.lt_succ_self n)]

/-- Along any branch the centres form a Cauchy sequence. -/
theorem cauchySeq_orbit (hp : Spec K ε p) (hx₀ : x₀ ∈ K) (f : ℕ → ℕ) :
    CauchySeq fun n => (orbit ε p x₀ f n).1 := by
  refine cauchySeq_of_le_geometric_two (C := 1) fun n => ?_
  have h := orbit_valid hp hx₀ f n
  have h2 := dist_step_le hp h.1 h.2.1 (f n)
  rw [dist_comm]
  change dist (step ε p (orbit ε p x₀ f n) (f n)).1 _ ≤ _
  have : (1 / 2 : ℝ) ^ n / 2 = 1 / 2 / 2 ^ n := by rw [div_pow, one_pow]; ring
  linarith [h.2.2]

/-- Along any branch the centres converge to the image of the branch. -/
theorem tendsto_emb [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K) (f : ℕ → ℕ) :
    Tendsto (fun n => (orbit ε p x₀ f n).1) atTop (𝓝 (emb ε p x₀ f)) :=
  tendsto_nhds_limUnder (cauchySeq_tendsto_of_complete (cauchySeq_orbit hp hx₀ f))

/-- The image of a branch lies in each closed ball along it. -/
theorem emb_mem [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K) (f : ℕ → ℕ) (n : ℕ) :
    emb ε p x₀ f ∈ closedBall (orbit ε p x₀ f n).1 (orbit ε p x₀ f n).2 :=
  isClosed_closedBall.mem_of_tendsto (tendsto_emb hp hx₀ f) (eventually_atTop.2 ⟨n, fun _ hm =>
    orbit_subset hp hx₀ f hm (mem_closedBall_self (orbit_valid hp hx₀ f _).2.1.le)⟩)

/-- The images of two branches first differing at `n` are at distance at least `ε / 2` for the
scheme constant at the `n`-th node. -/
theorem le_dist_emb [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K) {f g : ℕ → ℕ} {n : ℕ}
    (h : ∀ i < n, f i = g i) (hn : f n ≠ g n) :
    ε (orbit ε p x₀ f n).1 ((orbit ε p x₀ f n).2 / 2) / 2 ≤ dist (emb ε p x₀ f) (emb ε p x₀ g) := by
  have hv := orbit_valid hp hx₀ f n
  have hf := emb_mem hp hx₀ f (n + 1)
  have hg := emb_mem hp hx₀ g (n + 1)
  simp only [orbit] at hf hg
  rw [← orbit_congr h] at hg
  exact le_dist_of_mem_step hp hv.1 hv.2.1 hn hf hg

/-- The map from the Baire space is injective. -/
theorem injective_emb [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K) :
    Function.Injective (emb ε p x₀) := by
  intro f g hfg
  by_contra hne
  have hex : ∃ n, f n ≠ g n := by
    by_contra h
    push Not at h
    exact hne (funext h)
  classical
  have h := le_dist_emb hp hx₀ (n := Nat.find hex) (fun i hi => by
    by_contra h'
    exact Nat.find_min hex hi h') (Nat.find_spec hex)
  have hv := orbit_valid hp hx₀ f (Nat.find hex)
  have hε := (hp _ _ hv.1 (half_pos hv.2.1)).1
  rw [hfg, dist_self] at h
  linarith

/-- The map from the Baire space is continuous. -/
theorem continuous_emb [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K) :
    Continuous (emb ε p x₀) := by
  refine continuous_iff_continuousAt.2 fun f => Metric.tendsto_nhds.2 fun δ hδ => ?_
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (half_pos hδ) (by norm_num : (1 / 2 : ℝ) < 1)
  have hev : ∀ᶠ g in 𝓝 f, ∀ i ∈ Finset.range n, g i = f i := by
    rw [eventually_all_finset]
    intro i _
    have h1 : ∀ᶠ k in 𝓝 (f i), k = f i := by simp [nhds_discrete]
    exact ((continuous_apply i).tendsto f).eventually h1
  filter_upwards [hev] with g hg
  have hcong : orbit ε p x₀ g n = orbit ε p x₀ f n :=
    orbit_congr fun i hi => hg i (Finset.mem_range.2 hi)
  have h1 := emb_mem hp hx₀ g n
  have h2 := emb_mem hp hx₀ f n
  rw [hcong, mem_closedBall] at h1
  rw [mem_closedBall] at h2
  have := dist_triangle_right (emb ε p x₀ g) (emb ε p x₀ f) (orbit ε p x₀ f n).1
  linarith [(orbit_valid hp hx₀ f n).2.2]

/-- If the images of a sequence converge, then the sequence converges in the Baire space. -/
theorem exists_tendsto_of_tendsto_emb [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K)
    {fs : ℕ → ℕ → ℕ} {z : X} (hz : Tendsto (fun k => emb ε p x₀ (fs k)) atTop (𝓝 z)) :
    ∃ f, Tendsto fs atTop (𝓝 f) := by
  have key : ∀ n, ∃ N, ∀ k ≥ N, ∀ i < n, fs k i = fs N i := by
    intro n
    induction n with
    | zero => exact ⟨0, fun _ _ _ h => absurd h (Nat.not_lt_zero _)⟩
    | succ n ih =>
      obtain ⟨N, hN⟩ := ih
      have hv := orbit_valid hp hx₀ (fs N) n
      have hε := (hp _ _ hv.1 (half_pos hv.2.1)).1
      obtain ⟨N', hN'⟩ := Metric.tendsto_atTop.1 hz _ (div_pos hε (by norm_num : (0 : ℝ) < 4))
      set M := max N N'
      have hagree : ∀ k ≥ M, ∀ i < n, fs k i = fs M i := fun k hk i hi => by
        rw [hN k ((le_max_left _ _).trans hk) i hi, hN M (le_max_left _ _) i hi]
      refine ⟨M, fun k hk i hi => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.1 hi with hi | rfl
      · exact hagree k hk i hi
      · by_contra hne
        have hsep := le_dist_emb hp hx₀ (hagree k hk) hne
        have hcong : orbit ε p x₀ (fs k) i = orbit ε p x₀ (fs N) i :=
          orbit_congr fun j hj => hN k ((le_max_left _ _).trans hk) j hj
        rw [hcong] at hsep
        have h1 := hN' k ((le_max_right _ _).trans hk)
        have h2 := hN' M (le_max_right _ _)
        have := dist_triangle_right (emb ε p x₀ (fs k)) (emb ε p x₀ (fs M)) z
        linarith
  choose N hN using key
  refine ⟨fun i => fs (N (i + 1)) i, tendsto_pi_nhds.2 fun i => ?_⟩
  rw [nhds_discrete, tendsto_pure]
  exact eventually_atTop.2 ⟨N (i + 1), fun k hk => hN (i + 1) k hk i (Nat.lt_succ_self i)⟩

/-- The map from the Baire space is closed. -/
theorem isClosedMap_emb [CompleteSpace X] (hp : Spec K ε p) (hx₀ : x₀ ∈ K) :
    IsClosedMap (emb ε p x₀) := by
  intro C hC
  refine isClosed_of_closure_subset fun z hz => ?_
  obtain ⟨x, hxC, hxz⟩ := mem_closure_iff_seq_limit.1 hz
  choose fs hfsC hfs using hxC
  have hz' : Tendsto (fun k => emb ε p x₀ (fs k)) atTop (𝓝 z) := by
    simpa only [hfs] using hxz
  obtain ⟨f, hf⟩ := exists_tendsto_of_tendsto_emb hp hx₀ hz'
  refine ⟨f, hC.mem_of_tendsto hf (Eventually.of_forall hfsC), ?_⟩
  exact tendsto_nhds_unique (((continuous_emb hp hx₀).tendsto f).comp hf) hz'

/-- A nonempty closed nowhere locally compact subset of a complete metric space contains a
closed copy of the Baire space. -/
theorem exists_isClosedEmbedding [CompleteSpace X] (hK : IsClosed K)
    (hnc : ∀ x ∈ K, ∀ r > 0, ¬ IsCompact (K ∩ closedBall x r)) (hx₀ : x₀ ∈ K) :
    ∃ e : (ℕ → ℕ) → X, IsClosedEmbedding e := by
  obtain ⟨ε, p, hp⟩ := exists_spec hK hnc
  exact ⟨emb ε p x₀, .of_continuous_injective_isClosedMap (continuous_emb hp hx₀)
    (injective_emb hp hx₀) (isClosedMap_emb hp hx₀)⟩

end TopologyByExample.Morita.HurewiczScheme

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.Morita.Hurewicz
section _Consolidated_006

/-!
# A Hurewicz-type theorem for complete metric spaces

A complete metric space which is not σ-locally compact (not a countable union of closed
locally compact subspaces) contains a closed copy of the Baire space `ℕ → ℕ`
(`TopologyByExample.Morita.exists_isClosedEmbedding_baire_of_not_isSigmaLocallyCompact`).

The proof, our own reconstruction of the classical argument (a Hurewicz-type dichotomy), splits
`X` into the open set `lcRegion X` of points having a σ-locally compact closed ball around them,
which is itself σ-locally compact (`TopologyByExample.Morita.sigmaLC_lcRegion`, via
paracompactness of metric spaces), and its complement `K`. If `K` is empty, `X` is σ-locally
compact. Otherwise `K` is a nonempty closed nowhere locally compact set
(`TopologyByExample.Morita.not_isCompact_inter_closedBall`), and a Cantor scheme in `K`
(`TopologyByExample.Morita.HurewiczScheme.exists_isClosedEmbedding`) gives the embedding.

No source for this argument was read; the theorem is in the spirit of Hurewicz's classical
theorem that a Polish space which is not `σ`-compact contains a closed copy of the irrationals.
This file is part of the infrastructure for Morita's implication M(b) ⇒ M(c)
(`TopologyByExample.OpenProblems.Solutions.Morita.BImpliesC`), which yields M(c) (catalogue
problem TBE-OP-0066) from the proof of M(b) in
`TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample.Morita

/-- **Hurewicz-type theorem.** A complete metric space that is not σ-locally compact contains a
closed copy of the Baire space. -/
theorem exists_isClosedEmbedding_baire_of_not_isSigmaLocallyCompact
    {X : Type*} [MetricSpace X] [CompleteSpace X] (h : ¬ IsSigmaLocallyCompact X) :
    ∃ e : (ℕ → ℕ) → X, IsClosedEmbedding e := by
  rcases ((lcRegion X)ᶜ).eq_empty_or_nonempty with hK | ⟨x₀, hx₀⟩
  · rw [compl_empty_iff] at hK
    exact absurd (isSigmaLocallyCompact_iff.2 (hK ▸ sigmaLC_lcRegion)) h
  · exact HurewiczScheme.exists_isClosedEmbedding isOpen_lcRegion.isClosed_compl
      (fun x hx r hr => not_isCompact_inter_closedBall hx hr) hx₀

/-- Equivalently: a complete metric space with no closed copy of the Baire space is
σ-locally compact. -/
theorem isSigmaLocallyCompact_of_forall_not_isClosedEmbedding
    {X : Type*} [MetricSpace X] [CompleteSpace X]
    (h : ∀ e : (ℕ → ℕ) → X, ¬ IsClosedEmbedding e) : IsSigmaLocallyCompact X := by
  by_contra h'
  obtain ⟨e, he⟩ := exists_isClosedEmbedding_baire_of_not_isSigmaLocallyCompact h'
  exact h e he

end TopologyByExample.Morita

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.Morita.MichaelType
section _Consolidated_007

/-!
# Michael-type spaces: a metric space with a subset made isolated

For a topological space `M` and a set `A ⊆ M`, the space `TopologyByExample.Morita.MichaelType M A`
has the points of `M` and the topology generated by the open sets of `M` together with all subsets
of `A`. Thus each point of `A` is isolated, while each point outside `A` keeps its neighbourhoods
from `M`. The Michael line is the case `M = ℝ`, `A` the irrationals.

## Main definitions

* `TopologyByExample.Morita.MichaelType`: the space.
* `TopologyByExample.Morita.MichaelType.toM`: the identity map to `M`.

## Main statements

* `MichaelType.nhds_of_mem`, `MichaelType.nhds_of_notMem`: the neighbourhood filters.
* `MichaelType.isOpen_preimage`, `MichaelType.isOpen_singleton`, `MichaelType.isOpen_of_subset`:
  open sets of `M`, singletons of points of `A` and subsets of `A` are open.
* `MichaelType.instT2Space` (for Hausdorff `M`), `MichaelType.instParacompactSpace` (for
  pseudometrizable `M`); hence, for a metric space `M`, the space is normal (Mathlib's instance
  for paracompact Hausdorff spaces) and countably paracompact
  (`MichaelType.countablyParacompactSpace`).
* `MichaelType.not_normalSpace_prod`: if `A` is not an `F_σ` subset of the metric space `M`, the
  product of the metric space `A` (with the subspace topology of `M`) with `MichaelType M A` is
  not normal. The diagonal `{(a, a)}` and the set of pairs whose second coordinate lies outside
  `A` are disjoint closed sets that cannot be separated.

## References

The construction and the non-normality argument are due to E. Michael (*The product of a normal
space and a metric space need not be normal*, Bull. Amer. Math. Soc. 69 (1963), 375–376), in the
case of the irrationals in the real line; that paper was not read for this file. The
generalisation to a subset of a metric space that is not `F_σ` is standard, but no source for it
was read. The proofs here are our own reconstruction of these classical arguments.

The paracompactness proof is adapted from the proof of
`TopologyByExample.MichaelLine.paracompactSpace_subtype` in `TopologyByExample.Spaces.MichaelLine`
(written by Claude, Anthropic's AI model, under the direction of David R. MacIver), specialised
from subspaces of the Michael line to the whole space and generalised from the irrationals in `ℝ`
to an arbitrary subset of a pseudometrizable space.

This file is part of the infrastructure for Morita's implication M(b) ⇒ M(c)
(`TopologyByExample.OpenProblems.Solutions.Morita.BImpliesC`), which yields M(c) (catalogue
problem TBE-OP-0066) from the proof of M(b) in
`TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace
open scoped Topology

universe u

namespace TopologyByExample.Morita

set_option linter.unusedVariables false in
/-- `M` with the points of `A` made isolated: the topology is generated by the open sets of `M`
together with all subsets of `A`. -/
@[nolint unusedArguments]
def MichaelType (M : Type u) (A : Set M) : Type u := M

namespace MichaelType

variable {M : Type u} {A : Set M}

/-- The identity map from `MichaelType M A` to `M`. -/
def toM : MichaelType M A ≃ M := Equiv.refl M

variable [TopologicalSpace M]

/-- The topology of `MichaelType M A`: the coarsest topology finer than the topology of `M` in
which every subset of `A` is open. -/
instance (A : Set M) : TopologicalSpace (MichaelType M A) :=
  induced toM inferInstance ⊓ generateFrom {s | ∀ x ∈ s, toM x ∈ A}

/-- The neighbourhood filter as the infimum of the induced one and the generated one. -/
theorem nhds_eq_inf (x : MichaelType M A) :
    𝓝 x = comap toM (𝓝 (toM x)) ⊓
      ⨅ s ∈ {s | x ∈ s ∧ s ∈ {s : Set (MichaelType M A) | ∀ y ∈ s, toM y ∈ A}}, 𝓟 s := by
  have : 𝓝 x = @nhds _ (induced toM inferInstance) x ⊓
      @nhds _ (generateFrom {s : Set (MichaelType M A) | ∀ y ∈ s, toM y ∈ A}) x :=
    nhds_inf (t₁ := induced toM inferInstance)
      (t₂ := generateFrom {s : Set (MichaelType M A) | ∀ y ∈ s, toM y ∈ A})
  rw [this, nhds_induced, nhds_generateFrom]

/-- A point of `A` is isolated. -/
theorem nhds_of_mem {x : MichaelType M A} (hx : toM x ∈ A) : 𝓝 x = pure x := by
  refine le_antisymm ?_ (pure_le_nhds x)
  rw [nhds_eq_inf, ← principal_singleton]
  refine inf_le_of_right_le (iInf₂_le {x} ⟨rfl, ?_⟩)
  rintro y rfl
  exact hx

/-- A point outside `A` has the neighbourhoods it has in `M`. -/
theorem nhds_of_notMem {x : MichaelType M A} (hx : toM x ∉ A) :
    𝓝 x = comap toM (𝓝 (toM x)) := by
  rw [nhds_eq_inf]
  refine inf_eq_left.2 (le_iInf₂ fun s hs ↦ ?_)
  exact absurd (hs.2 _ hs.1) hx

/-- A set is a neighbourhood of a point outside `A` exactly when it contains the preimage of a
neighbourhood in `M`. -/
theorem mem_nhds_of_notMem {x : MichaelType M A} (hx : toM x ∉ A) {s : Set (MichaelType M A)} :
    s ∈ 𝓝 x ↔ ∃ t ∈ 𝓝 (toM x), toM ⁻¹' t ⊆ s := by
  rw [nhds_of_notMem hx, mem_comap]

/-- The identity map to `M` is continuous. -/
@[fun_prop]
theorem continuous_toM : Continuous (toM : MichaelType M A → M) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  by_cases hx : toM x ∈ A
  · rw [ContinuousAt, nhds_of_mem hx, tendsto_pure_left]
    exact fun s hs ↦ mem_of_mem_nhds hs
  · rw [ContinuousAt, nhds_of_notMem hx]
    exact tendsto_comap

/-- The preimage of an open set of `M` is open. -/
theorem isOpen_preimage {s : Set M} (hs : IsOpen s) : IsOpen (toM ⁻¹' s : Set (MichaelType M A)) :=
  hs.preimage continuous_toM

/-- A point of `A` is isolated. -/
theorem isOpen_singleton {x : MichaelType M A} (hx : toM x ∈ A) : IsOpen ({x} : Set _) :=
  isOpen_singleton_iff_nhds_eq_pure x |>.2 (nhds_of_mem hx)

/-- Every set of points of `A` is open. -/
theorem isOpen_of_subset {s : Set (MichaelType M A)} (hs : ∀ x ∈ s, toM x ∈ A) : IsOpen s := by
  rw [← biUnion_of_singleton s]
  exact isOpen_biUnion fun x hx ↦ isOpen_singleton (hs x hx)

/-- The set of points of `A` is open. -/
theorem isOpen_setOf_mem : IsOpen {x : MichaelType M A | toM x ∈ A} :=
  isOpen_of_subset fun _ hx ↦ hx

/-- `MichaelType M A` is Hausdorff when `M` is, its topology being finer. -/
instance instT2Space [T2Space M] : T2Space (MichaelType M A) :=
  T2Space.of_injective_continuous toM.injective continuous_toM

/-- `MichaelType M A` is `T₁` when `M` is Hausdorff. -/
theorem t1Space [T2Space M] : T1Space (MichaelType M A) := inferInstance

/-- `MichaelType M A` is paracompact when `M` is pseudometrizable. Given an open cover, the open
sets of `M` whose preimages lie in a member of the cover have a union `G` containing every point
outside `A`; a locally finite refinement of this cover of the paracompact space `G`, together with
the singletons of the (isolated) points outside `G`, is a locally finite open refinement. -/
instance instParacompactSpace [PseudoMetrizableSpace M] : ParacompactSpace (MichaelType M A) := by
  refine ⟨fun α u hu hcov ↦ ?_⟩
  set E : α → Set M := fun a ↦ ⋃₀ {v : Set M | IsOpen v ∧ toM ⁻¹' v ⊆ u a}
  have hEo : ∀ a, IsOpen (E a) := fun a ↦ isOpen_sUnion fun v hv ↦ hv.1
  have hEu : ∀ a (y : MichaelType M A), toM y ∈ E a → y ∈ u a := by
    rintro a y ⟨v, hv, hy⟩
    exact hv.2 hy
  set G : Set M := ⋃ a, E a
  have hGo : IsOpen G := isOpen_iUnion hEo
  have hnA : ∀ y : MichaelType M A, toM y ∉ A → toM y ∈ G := by
    intro y hy
    obtain ⟨a, ha⟩ := mem_iUnion.1 (hcov ▸ mem_univ y)
    obtain ⟨t, ht, hts⟩ := (mem_nhds_of_notMem hy).1 ((hu a).mem_nhds ha)
    obtain ⟨w, hwt, hwo, hyw⟩ := mem_nhds_iff.1 ht
    exact mem_iUnion.2 ⟨a, w, ⟨hwo, fun z hz ↦ hts (hwt hz)⟩, hyw⟩
  -- a locally finite refinement of the cover of `G`
  have : ParacompactSpace G := by
    let := pseudoMetrizableSpacePseudoMetric G
    infer_instance
  obtain ⟨v, hvo, hvcov, hvlf, hvE⟩ := precise_refinement
    (fun a ↦ (Subtype.val ⁻¹' E a : Set G)) (fun a ↦ (hEo a).preimage continuous_subtypeVal)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨a, ha⟩ := mem_iUnion.1 x.property
      exact mem_iUnion.2 ⟨a, ha⟩)
  set W : α → Set M := fun a ↦ Subtype.val '' v a
  have hWo : ∀ a, IsOpen (W a) := fun a ↦ hGo.isOpenMap_subtypeVal _ (hvo a)
  have hWE : ∀ a, W a ⊆ E a := by
    rintro a _ ⟨z, hz, rfl⟩
    exact hvE a hz
  have hWG : ∀ a, W a ⊆ G := by
    rintro a _ ⟨z, -, rfl⟩
    exact z.property
  -- the two families
  set t₁ : α → Set (MichaelType M A) := fun a ↦ toM ⁻¹' W a
  set t₂ : {y : MichaelType M A // toM y ∉ G} → Set (MichaelType M A) := fun p ↦ {p.val}
  have hsing : ∀ y : MichaelType M A, toM y ∉ G → IsOpen ({y} : Set (MichaelType M A)) :=
    fun y hy ↦ isOpen_singleton (not_not.1 (mt (hnA y) hy))
  refine ⟨α ⊕ {y : MichaelType M A // toM y ∉ G}, Sum.elim t₁ t₂, ?_, ?_, ?_, ?_⟩
  · rintro (a | p)
    · exact isOpen_preimage (hWo a)
    · exact hsing p.val p.property
  · refine eq_univ_of_forall fun y ↦ ?_
    by_cases hy : toM y ∈ G
    · obtain ⟨a, ha⟩ := mem_iUnion.1 (hvcov ▸ mem_univ (⟨toM y, hy⟩ : G))
      exact mem_iUnion.2 ⟨Sum.inl a, ⟨_, ha, rfl⟩⟩
    · exact mem_iUnion.2 ⟨Sum.inr ⟨y, hy⟩, rfl⟩
  · refine LocallyFinite.sumElim (fun y ↦ ?_) fun y ↦ ?_
    · by_cases hy : toM y ∈ G
      · obtain ⟨N, hN, hNf⟩ := hvlf ⟨toM y, hy⟩
        have hN' : Subtype.val '' N ∈ 𝓝 (toM y) := by
          have h : Subtype.val '' N ∈ map Subtype.val (𝓝 (⟨toM y, hy⟩ : G)) :=
            image_mem_map hN
          rwa [hGo.isOpenEmbedding_subtypeVal.map_nhds_eq] at h
        refine ⟨_, continuous_toM.continuousAt.preimage_mem_nhds hN', hNf.subset ?_⟩
        rintro a ⟨z, hz1, hz2⟩
        obtain ⟨w, hw, hwz⟩ := hz1
        obtain ⟨w', hw', hw'z⟩ := hz2
        refine ⟨w, hw, ?_⟩
        rwa [Subtype.val_injective (hwz.trans hw'z.symm)]
      · refine ⟨{y}, (hsing y hy).mem_nhds rfl, (finite_empty).subset ?_⟩
        rintro a ⟨z, hz1, rfl⟩
        exact hy (hWG a hz1)
    · by_cases hy : toM y ∈ G
      · refine ⟨_, continuous_toM.continuousAt.preimage_mem_nhds (hGo.mem_nhds hy),
          (finite_empty).subset ?_⟩
        rintro p ⟨z, rfl, hz⟩
        exact p.property hz
      · refine ⟨{y}, (hsing y hy).mem_nhds rfl, (finite_singleton ⟨y, hy⟩).subset ?_⟩
        rintro p ⟨z, rfl, hz⟩
        exact Subtype.ext (mem_singleton_iff.1 hz)
  · rintro (a | p)
    · exact ⟨a, fun y hy ↦ hEu a y (hWE a hy)⟩
    · obtain ⟨a, ha⟩ := mem_iUnion.1 (hcov ▸ mem_univ p.val)
      exact ⟨a, singleton_subset_iff.2 ha⟩

/-- For a metric space `M`, `MichaelType M A` is normal (paracompact and Hausdorff). -/
theorem normalSpace {M : Type u} [MetricSpace M] (A : Set M) : NormalSpace (MichaelType M A) :=
  inferInstance

/-- For a metric space `M`, `MichaelType M A` is countably paracompact. -/
theorem countablyParacompactSpace {M : Type u} [MetricSpace M] (A : Set M) :
    CountablyParacompactSpace (MichaelType M A) :=
  inferInstance

/-- If `A` is not an `F_σ` subset of the metric space `M`, then the product of `A`, with the
subspace topology of `M`, and `MichaelType M A` is not normal. The diagonal
`Δ = {(a, y) | a = y}` and `B = {(a, y) | y ∉ A}` are disjoint closed sets. If `U ⊇ Δ` and
`V ⊇ B` were disjoint open sets, each `a ∈ A` would have an `n(a)` such that `(x, a) ∈ U` whenever
`x ∈ A` lies within `1 / (n(a) + 1)` of `a`. Since `A` is not `F_σ`, the closure of some
`X_n = {a | n(a) = n}` meets the complement of `A` at a point `z`; a point `w ∈ A` close to `z`
gives `(w, z) ∈ V`, and then a point `a ∈ X_n` close enough to `z` gives `(w, a) ∈ U ∩ V`. -/
theorem not_normalSpace_prod {M : Type u} [MetricSpace M] (A : Set M)
    (hA : ¬ ∃ F : ℕ → Set M, (∀ n, IsClosed (F n)) ∧ (∀ n, F n ⊆ A) ∧ A ⊆ ⋃ n, F n) :
    ¬ NormalSpace (A × MichaelType M A) := by
  intro hN
  set Δ : Set (A × MichaelType M A) := {p | (p.1 : M) = toM p.2}
  set B : Set (A × MichaelType M A) := {p | toM p.2 ∉ A}
  have hΔ : IsClosed Δ :=
    isClosed_diagonal.preimage
      ((continuous_subtypeVal.comp continuous_fst).prodMk (continuous_toM.comp continuous_snd))
  have hB : IsClosed B := (isOpen_setOf_mem.preimage continuous_snd).isClosed_compl
  have hΔB : Disjoint Δ B := by
    rw [Set.disjoint_left]
    rintro p hp hpB
    exact hpB (hp ▸ p.1.property)
  obtain ⟨U, V, hU, hV, hΔU, hBV, hUV⟩ := normal_separation hΔ hB hΔB
  -- the radius function
  have hrad : ∀ a : A, ∃ n : ℕ, ∀ x : A, dist (x : M) a < 1 / (n + 1) →
      (x, (toM.symm (a : M) : MichaelType M A)) ∈ U := by
    intro a
    have hmem : U ∈ 𝓝 (a, (toM.symm (a : M) : MichaelType M A)) :=
      hU.mem_nhds (hΔU (show (a : M) = toM (toM.symm (a : M)) from rfl))
    rw [nhds_prod_eq, nhds_of_mem (x := toM.symm (a : M)) a.property] at hmem
    obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.1 hmem
    obtain ⟨ε, hε, hεs⟩ := Metric.mem_nhds_iff.1 hs
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    refine ⟨n, fun x hx ↦ hst ⟨hεs ?_, mem_pure.1 ht⟩⟩
    rw [Metric.mem_ball, Subtype.dist_eq]
    exact hx.trans hn
  choose N hNU using hrad
  set X : ℕ → Set M := fun n ↦ Subtype.val '' {a : A | N a = n}
  obtain ⟨n, z, hzX, hzA⟩ : ∃ n, ∃ z ∈ closure (X n), z ∉ A := by
    by_contra h
    push Not at h
    refine hA ⟨fun n ↦ closure (X n), fun n ↦ isClosed_closure, fun n z hz ↦ h n z hz, ?_⟩
    intro a ha
    exact mem_iUnion.2 ⟨N ⟨a, ha⟩, subset_closure ⟨⟨a, ha⟩, rfl, rfl⟩⟩
  have hn : (0 : ℝ) < 1 / (2 * (n + 1)) := by positivity
  obtain ⟨_, ⟨w, -, rfl⟩, hwz⟩ := Metric.mem_closure_iff.1 hzX _ hn
  -- `(w, z) ∈ B ⊆ V`
  have hmem : V ∈ 𝓝 (w, (toM.symm z : MichaelType M A)) := hV.mem_nhds (hBV hzA)
  rw [nhds_prod_eq, nhds_of_notMem (x := toM.symm z) hzA] at hmem
  obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.1 hmem
  obtain ⟨t', ht', ht't⟩ := mem_comap.1 ht
  obtain ⟨δ, hδ, hδt⟩ := Metric.mem_nhds_iff.1 ht'
  obtain ⟨_, ⟨a, ha, rfl⟩, haz⟩ :=
    Metric.mem_closure_iff.1 hzX _ (lt_min hδ hn)
  have hwa : dist (w : M) a < 1 / (n + 1) := by
    have h1 := dist_triangle_right (w : M) (a : M) z
    have h2 : dist (a : M) z < 1 / (2 * (n + 1)) := by
      rw [dist_comm]; exact haz.trans_le (min_le_right _ _)
    have h3 : dist (w : M) z < 1 / (2 * (n + 1)) := by rw [dist_comm]; exact hwz
    have h4 : (1 : ℝ) / (2 * (n + 1)) + 1 / (2 * (n + 1)) = 1 / (n + 1) := by
      field_simp; ring
    linarith
  have hU' : (w, (toM.symm (a : M) : MichaelType M A)) ∈ U := hNU a w (by rw [ha]; exact hwa)
  have hV' : (w, (toM.symm (a : M) : MichaelType M A)) ∈ V := by
    refine hst ⟨mem_of_mem_nhds hs, ht't (hδt ?_)⟩
    change (a : M) ∈ Metric.ball z δ
    rw [Metric.mem_ball, dist_comm]
    exact haz.trans_le (min_le_left _ _)
  exact Set.disjoint_left.1 hUV hU' hV'

end MichaelType

end TopologyByExample.Morita

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.Morita.Paracompact
section _Consolidated_008

/-!
# A normal space whose product with its Stone–Čech compactification is normal is paracompact

We prove that a normal `T₁` space `X` such that `X × βX` is normal is paracompact. This is one
direction of Tamano's classical theorem (a Tychonoff space `X` is paracompact if and only if
`X × βX` is normal). The argument is written up here from our own reconstruction of the standard
proof; nothing in it is claimed to be new.

Let `ι : X → βX` be the canonical embedding, let `(U i)` be an open cover of `X`, and choose open
sets `V i` of `βX` with `ι ⁻¹' V i = U i`. The compact set `K = βX ∖ ⋃ i, V i` misses the image of
`ι`, so the graph of `ι` (closed, since `βX` is Hausdorff) is disjoint from the closed set `X × K`.
Urysohn's lemma in `X × βX` gives `f : X × βX → [0, 1]` vanishing on the graph and equal to `1` on
`X × K`. The curried map `φ : X → C(βX, ℝ)` is continuous for the sup metric, and its range is a
metric space, hence paracompact. Pulling back a locally finite refinement of the cover of the range
by balls of radius `1 / 3` about the points `φ x` gives a locally finite open cover `(O s)` of `X`
such that `f (x s, ι x') < 1 / 3` whenever `x' ∈ O s`. The compact set
`{y | f (x s, y) ≤ 1 / 3}` misses `K`, so it is covered by finitely many `V i`, and therefore each
`O s` is covered by finitely many `U i`. Intersecting each `O s` with those finitely many `U i`
gives the required locally finite open refinement.

As a consequence, a normal `T₁` space whose product with every normal `T₁` space `Y` is normal,
provided `Y × M` is normal for every metrizable `M`, is paracompact: apply the hypothesis to the
compact Hausdorff space `Y = βX`, whose product with any metrizable (hence paracompact) space is
paracompact and Hausdorff, hence normal. This hypothesis is the one in Morita's conjecture M(b)
(catalogue problem TBE-OP-0042), and this file is used in the proof of that conjecture in
`TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`.

## Main results

* `TopologyByExample.Morita.paracompactSpace_of_locallyFinite_finiteCover`: a space in which every
  open cover has a locally finite open cover each of whose members lies in a finite union of
  members of the original cover is paracompact.
* `TopologyByExample.Morita.paracompactSpace_of_normalSpace_prod_stoneCech`: the Tamano-type
  theorem.
* `TopologyByExample.Morita.paracompactSpace_of_moritaB_hyp`: the hypothesis of Morita's
  conjecture M(b) implies paracompactness.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Morita

universe u

/-- If every open cover of `X` has a locally finite open cover each of whose members is contained
in a finite union of members of the original cover, then `X` is paracompact. -/
theorem paracompactSpace_of_locallyFinite_finiteCover {X : Type u} [TopologicalSpace X]
    (H : ∀ (ι : Type u) (U : ι → Set X), (∀ i, IsOpen (U i)) → ⋃ i, U i = univ →
      ∃ (β : Type u) (O : β → Set X), (∀ b, IsOpen (O b)) ∧ ⋃ b, O b = univ ∧
        LocallyFinite O ∧ ∀ b, ∃ F : Finset ι, O b ⊆ ⋃ i ∈ F, U i) :
    ParacompactSpace X where
  locallyFinite_refinement ι U hU hcov := by
    obtain ⟨β, O, hO, hOcov, hlf, hF⟩ := H ι U hU hcov
    choose F hF using hF
    refine ⟨Σ b, {i // i ∈ F b}, fun p => O p.fst ∩ U p.snd.val,
      fun p => (hO p.fst).inter (hU p.snd.val),
      ?_, ?_, fun p => ⟨p.snd.val, inter_subset_right⟩⟩
    · refine eq_univ_of_forall fun x => ?_
      obtain ⟨b, hb⟩ := mem_iUnion.1 (hOcov ▸ mem_univ x : x ∈ ⋃ b, O b)
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hF b hb)
      exact mem_iUnion.2 ⟨⟨b, i, hi⟩, hb, hxi⟩
    · intro x
      obtain ⟨n, hn, hfin⟩ := hlf x
      refine ⟨n, hn, ?_⟩
      have hsub : {p : Σ b, {i // i ∈ F b} | (O p.fst ∩ U p.snd.val ∩ n).Nonempty} ⊆
          Sigma.fst ⁻¹' {b | (O b ∩ n).Nonempty} := fun p ⟨y, ⟨hy, _⟩, hyn⟩ => ⟨y, hy, hyn⟩
      refine Set.Finite.subset (hfin.preimage' fun b _ => ?_) hsub
      refine (finite_range (Sigma.mk (β := fun b => {i // i ∈ F b}) b)).subset ?_
      rintro ⟨b', i⟩ (rfl : b' = b)
      exact ⟨i, rfl⟩

/-- **Tamano-type theorem.** A normal `T₁` space whose product with its Stone–Čech
compactification is normal is paracompact. -/
theorem paracompactSpace_of_normalSpace_prod_stoneCech {X : Type u} [TopologicalSpace X]
    [NormalSpace X] [T1Space X] (h : NormalSpace (X × StoneCech X)) : ParacompactSpace X := by
  refine paracompactSpace_of_locallyFinite_finiteCover fun ι U hU hcov => ?_
  let e : X → StoneCech X := stoneCechUnit
  have he : Topology.IsInducing e := isInducing_stoneCechUnit
  have hec : Continuous e := continuous_stoneCechUnit
  choose V hV hVU using fun i => he.isOpen_iff.1 (hU i)
  let K : Set (StoneCech X) := (⋃ i, V i)ᶜ
  have hK : IsClosed K := (isOpen_iUnion hV).isClosed_compl
  have hΔ : IsClosed {p : X × StoneCech X | e p.1 = p.2} :=
    isClosed_eq (hec.comp continuous_fst) continuous_snd
  have hXK : IsClosed (Prod.snd ⁻¹' K : Set (X × StoneCech X)) := hK.preimage continuous_snd
  have hdisj : Disjoint {p : X × StoneCech X | e p.1 = p.2} (Prod.snd ⁻¹' K) := by
    rw [Set.disjoint_left]
    rintro ⟨x, y⟩ (hxy : e x = y) (hy : y ∈ K)
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ▸ mem_univ x : x ∈ ⋃ i, U i)
    rw [← hVU i] at hi
    exact hy (mem_iUnion.2 ⟨i, hxy ▸ hi⟩)
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hΔ hXK hdisj
  -- the curried map into the metric space `C(βX, ℝ)` and its range
  let φ : C(X, C(StoneCech X, ℝ)) := f.curry
  let ψ : X → range φ := rangeFactorization φ
  have hψ : Continuous ψ := φ.continuous.subtype_mk _
  obtain ⟨β, G, hGo, hGcov, hGlf, hGsub⟩ :=
    ParacompactSpace.locallyFinite_refinement (X := range φ) X
      (fun x => {z | dist (z : C(StoneCech X, ℝ)) (φ x) < 1 / 3})
      (fun x => isOpen_lt (continuous_subtypeVal.dist continuous_const) continuous_const)
      (eq_univ_of_forall fun z => by
        obtain ⟨x, hx⟩ := z.property
        exact mem_iUnion.2 ⟨x, by simp [← hx]⟩)
  choose c hc using hGsub
  refine ⟨β, fun b => ψ ⁻¹' G b, fun b => (hGo b).preimage hψ, ?_,
    hGlf.preimage_continuous hψ, fun b => ?_⟩
  · simp only [← preimage_iUnion, hGcov, preimage_univ]
  -- the compact set where `f (c b, ·) ≤ 1 / 3` lies in a finite union of the `V i`
  let C : Set (StoneCech X) := {y | f (c b, y) ≤ 1 / 3}
  have hCc : IsCompact C :=
    (isClosed_le (f.continuous.comp (Continuous.prodMk_right (c b))) continuous_const).isCompact
  have hCV : C ⊆ ⋃ i, V i := by
    intro y hy
    by_contra hyK
    have h1 : f (c b, y) = 1 := hf1 (show (c b, y).2 ∈ K from hyK)
    have : f (c b, y) ≤ 1 / 3 := hy
    linarith
  obtain ⟨F, hF⟩ := hCc.elim_finite_subcover V hV hCV
  refine ⟨F, fun x hx => ?_⟩
  have h' := hc b hx
  have hdist : dist (φ x) (φ (c b)) < 1 / 3 := by exact h'
  have hle : dist (f (x, e x)) (f (c b, e x)) < 1 / 3 :=
    lt_of_le_of_lt (ContinuousMap.dist_apply_le_dist (f := φ x) (g := φ (c b)) (e x)) hdist
  have h0 : f (x, e x) = 0 := hf0 (show e (x, e x).1 = (x, e x).2 from rfl)
  rw [h0, Real.dist_eq, zero_sub, abs_neg] at hle
  have hxC : e x ∈ C := (le_abs_self _).trans hle.le
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hF hxC)
  exact mem_iUnion₂.2 ⟨i, hi, by rw [← hVU i]; exact hxi⟩

/-- The product of a compact Hausdorff space with a metrizable space is normal. -/
theorem normalSpace_prod_of_metrizable (K M : Type*) [TopologicalSpace K] [CompactSpace K]
    [T2Space K] [TopologicalSpace M] [TopologicalSpace.MetrizableSpace M] :
    NormalSpace (K × M) := by
  let := TopologicalSpace.metrizableSpaceMetric M
  infer_instance

/-- The hypothesis of Morita's conjecture M(b) implies paracompactness: if `X` is a normal `T₁`
space whose product with every normal `T₁` space `Y` is normal, as long as `Y × M` is normal for
every metrizable `M`, then `X` is paracompact. -/
theorem paracompactSpace_of_moritaB_hyp {X : Type} [TopologicalSpace X] [NormalSpace X]
    [T1Space X]
    (hX : ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      (∀ (M : Type) [TopologicalSpace M], TopologicalSpace.MetrizableSpace M →
        NormalSpace (Y × M)) →
      NormalSpace (X × Y)) : ParacompactSpace X :=
  paracompactSpace_of_normalSpace_prod_stoneCech
    (hX (StoneCech X) inferInstance inferInstance fun M _ _ =>
      normalSpace_prod_of_metrizable (StoneCech X) M)

end TopologyByExample.Morita

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.Morita.PerfectlyNormalProd
section _Consolidated_009

/-!
# The product of a perfectly normal space and a metrizable space is perfectly normal

We prove Morita's classical theorem that the product `X × M` of a perfectly normal space `X` and
a metrizable space `M` is perfectly normal. The argument is written up here from our own
reconstruction of the standard proof; nothing in it is claimed to be new.

By the characterisation of perfect normality through zero sets, it suffices to show that every
closed set `F ⊆ X × M` is the zero set of a continuous function. Fix a metric on `M`. For each
`n`, paracompactness of `M` gives a locally finite open refinement `(B n c)` of the cover by balls
of radius `1 / (n + 1)`; together these families form a base of `M`. For each `B = B n c`, the set
`O` of points of `X` having an open neighbourhood `U` with `U ×ˢ B` disjoint from `F` is open, so
perfect normality of `X` and of `M` gives nonnegative continuous functions `φ` on `X` and `ψ` on `M`
positive exactly on `O` and on `B` respectively. For fixed `n`, the sum over `c` of
`φ x * ψ m` is locally finite, hence continuous, and positive exactly on the union of the boxes
`O ×ˢ B`. A weighted series over `n` of these sums (each capped at `1`) is then a continuous
function vanishing exactly on `F`, because a point outside `F` has a box neighbourhood `U ×ˢ B`
missing `F`, with `B` from the base.

As a consequence, every perfectly normal space `Y` has normal product with every metrizable
space, so the hypothesis of Morita's conjecture M(b) (catalogue problem TBE-OP-0042) applied to a
perfectly normal `T₁` space `Y` yields normality of `X × Y`. This file is used in the proof of
that conjecture in `TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`.

## Main results

* `TopologyByExample.Morita.perfectlyNormalSpace_prod_of_metrizable`
* `TopologyByExample.Morita.normalSpace_prod_of_perfectlyNormal_of_metrizable`
* `TopologyByExample.Morita.normalSpace_prod_perfectlyNormal_of_moritaB_hyp`

## References

The theorem is classically attributed to K. Morita (1963–64). No source was consulted for this
file: the proof is our own reconstruction of the standard argument.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.Morita

open Set Function Topology TopologicalSpace Metric

/-- A countable family of nonnegative continuous functions has a common zero set: there is a
continuous `Φ` with values in `[0, 1]` vanishing exactly where every member vanishes. -/
theorem exists_continuous_zero_iff_forall {Y : Type*} [TopologicalSpace Y] (f : ℕ → C(Y, ℝ))
    (hf : ∀ n y, 0 ≤ f n y) :
    ∃ Φ : C(Y, ℝ), (∀ y, Φ y ∈ Icc (0 : ℝ) 1) ∧ ∀ y, Φ y = 0 ↔ ∀ n, f n y = 0 := by
  have hsb (y : Y) (n : ℕ) : ‖min 1 (f n y) * (1 / 2 / 2 ^ n)‖ ≤ 1 / 2 / 2 ^ n := by
    have h0 : 0 ≤ min 1 (f n y) := le_min zero_le_one (hf n y)
    rw [Real.norm_eq_abs, abs_of_nonneg (by positivity)]
    exact mul_le_of_le_one_left (by positivity) (min_le_left _ _)
  have hsx (y : Y) : Summable fun n => min 1 (f n y) * (1 / 2 / 2 ^ n) :=
    (summable_geometric_two' 1).of_norm_bounded fun n => hsb y n
  have hnn (y : Y) (n : ℕ) : 0 ≤ min 1 (f n y) * (1 / 2 / 2 ^ n) :=
    mul_nonneg (le_min zero_le_one (hf n y)) (by positivity)
  let Φ : C(Y, ℝ) :=
    { toFun y := ∑' n, min 1 (f n y) * (1 / 2 / 2 ^ n)
      continuous_toFun :=
        continuous_tsum (fun n => by fun_prop) (summable_geometric_two' 1) fun n y => hsb y n }
  refine ⟨Φ, fun y => ⟨tsum_nonneg (hnn y), ?_⟩, fun y => ⟨fun h n => ?_, fun h => ?_⟩⟩
  · calc
      _ = ∑' n, min 1 (f n y) * (1 / 2 / 2 ^ n) := rfl
      _ ≤ ∑' n, (1 / 2 / 2 ^ n : ℝ) :=
        (hsx y).tsum_le_tsum (fun n => mul_le_of_le_one_left (by positivity) (min_le_left _ _))
          (summable_geometric_two' 1)
      _ = _ := tsum_geometric_two' 1
  · by_contra hne
    have hpos : 0 < min 1 (f n y) * (1 / 2 / 2 ^ n) :=
      mul_pos (lt_min one_pos ((hf n y).lt_of_ne' hne)) (by positivity)
    have : min 1 (f n y) * (1 / 2 / 2 ^ n) ≤ Φ y := (hsx y).le_tsum n fun j _ => hnn y j
    linarith
  · change ∑' n, min 1 (f n y) * (1 / 2 / 2 ^ n) = 0
    simp [h]

/-- **Morita's theorem.** The product of a perfectly normal space and a metrizable space is
perfectly normal. -/
theorem perfectlyNormalSpace_prod_of_metrizable (X M : Type*) [TopologicalSpace X]
    [TopologicalSpace M] [PerfectlyNormalSpace X] [MetrizableSpace M] :
    PerfectlyNormalSpace (X × M) := by
  let := metrizableSpaceMetric M
  rw [perfectlyNormalSpace_iff_forall_isClosed_preimage_zero]
  intro F hF
  -- locally finite open refinements of the covers by balls of radius `1 / (n + 1)`
  have hB : ∀ n : ℕ, ∃ v : M → Set M, (∀ a, IsOpen (v a)) ∧ ⋃ i, v i = univ ∧
      LocallyFinite v ∧ ∀ a, v a ⊆ ball a (1 / (n + 1)) := fun n =>
    precise_refinement _ (fun _ => isOpen_ball)
      (iUnion_eq_univ_iff.2 fun m => ⟨m, mem_ball_self (by positivity)⟩)
  choose B hBo hBc hBl hBs using hB
  -- `O n c`: the points with an open neighbourhood `U` such that `U ×ˢ B n c` misses `F`
  let O : ℕ → M → Set X := fun n c => {x | ∃ U, IsOpen U ∧ x ∈ U ∧ U ×ˢ B n c ⊆ Fᶜ}
  have hOo (n : ℕ) (c : M) : IsOpen (O n c) := by
    rw [isOpen_iff_forall_mem_open]
    rintro x ⟨U, hU, hxU, hUF⟩
    exact ⟨U, fun y hy => ⟨U, hU, hy, hUF⟩, hU, hxU⟩
  -- `p ∉ F` iff `p` lies in some box `O n c ×ˢ B n c`
  have hkey (p : X × M) : p ∉ F ↔ ∃ n c, p.1 ∈ O n c ∧ p.2 ∈ B n c := by
    constructor
    · intro hp
      obtain ⟨U, V, hU, hV, hxU, hmV, hUV⟩ := isOpen_prod_iff.1 hF.isOpen_compl p.1 p.2 hp
      obtain ⟨ε, hε, hεV⟩ := Metric.isOpen_iff.1 hV p.2 hmV
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
      obtain ⟨c, hc⟩ := mem_iUnion.1 ((hBc n).symm ▸ mem_univ p.2 : p.2 ∈ ⋃ c, B n c)
      refine ⟨n, c, ⟨U, hU, hxU, fun q hq => hUV ⟨hq.1, hεV ?_⟩⟩, hc⟩
      have h1 : dist q.2 c < 1 / (n + 1) := hBs n c hq.2
      have h2 : dist p.2 c < 1 / (n + 1) := hBs n c hc
      rw [mem_ball]
      calc dist q.2 p.2 ≤ dist q.2 c + dist p.2 c := dist_triangle_right _ _ _
        _ < ε := by linarith
    · rintro ⟨n, c, ⟨U, -, hxU, hUF⟩, hm⟩
      exact hUF ⟨hxU, hm⟩
  have hX := (perfectlyNormalSpace_iff_forall_isClosed_preimage_zero (X := X)).1 inferInstance
  have hM := (perfectlyNormalSpace_iff_forall_isClosed_preimage_zero (X := M)).1 inferInstance
  choose φ hφ0 hφr using fun n c => hX _ (hOo n c).isClosed_compl
  choose ψ hψ0 hψr using fun n c => hM _ (hBo n c).isClosed_compl
  have hφpos (n : ℕ) (c : M) (x : X) : 0 < φ n c x ↔ x ∈ O n c := by
    have h : x ∉ O n c ↔ φ n c x = 0 := by
      rw [← mem_compl_iff, hφ0 n c]; rfl
    rw [(hφr n c x).1.lt_iff_ne', ne_eq, ← h, not_not]
  have hψpos (n : ℕ) (c : M) (m : M) : 0 < ψ n c m ↔ m ∈ B n c := by
    have h : m ∉ B n c ↔ ψ n c m = 0 := by
      rw [← mem_compl_iff, hψ0 n c]; rfl
    rw [(hψr n c m).1.lt_iff_ne', ne_eq, ← h, not_not]
  -- the terms `t n c (x, m) = φ n c x * ψ n c m`
  let t : ℕ → M → X × M → ℝ := fun n c p => φ n c p.1 * ψ n c p.2
  have ht0 (n : ℕ) (c : M) (p : X × M) : 0 ≤ t n c p :=
    mul_nonneg (hφr n c p.1).1 (hψr n c p.2).1
  have htpos (n : ℕ) (c : M) (p : X × M) : 0 < t n c p ↔ p.1 ∈ O n c ∧ p.2 ∈ B n c := by
    rw [← hφpos, ← hψpos]
    refine ⟨fun h => ?_, fun h => mul_pos h.1 h.2⟩
    have h1 := (hφr n c p.1).1
    have h2 := (hψr n c p.2).1
    exact ⟨lt_of_le_of_ne h1 fun e => by simp [t, ← e] at h,
      lt_of_le_of_ne h2 fun e => by simp [t, ← e] at h⟩
  have htlf (n : ℕ) : LocallyFinite fun c => support (t n c) := by
    refine ((hBl n).preimage_continuous continuous_snd).subset fun c p hp => ?_
    by_contra hm
    exact hp (by simp only [t]; rw [((hψ0 n c).subset hm : ψ n c p.2 = 0), mul_zero])
  let g : ℕ → C(X × M, ℝ) := fun n =>
    { toFun p := ∑ᶠ c, t n c p
      continuous_toFun := continuous_finsum (fun c => by fun_prop) (htlf n) }
  have hg0 (n : ℕ) (p : X × M) : 0 ≤ g n p := finsum_nonneg fun c => ht0 n c p
  obtain ⟨Φ, hΦr, hΦ0⟩ := exists_continuous_zero_iff_forall g hg0
  refine ⟨Φ, ?_, hΦr⟩
  ext p
  rw [mem_preimage, mem_singleton_iff, hΦ0, ← not_iff_not, hkey]
  constructor
  · rintro ⟨n, c, hc⟩ h
    have hfin : (support fun c => t n c p).Finite := (htlf n).point_finite p
    have : t n c p ≤ g n p := single_le_finsum c hfin fun j => ht0 n j p
    linarith [h n, (htpos n c p).2 hc]
  · intro h
    by_contra hne
    apply h
    intro n
    change ∑ᶠ c, t n c p = 0
    have : ∀ c, t n c p = 0 := fun c =>
      le_antisymm (not_lt.1 fun hlt => hne ⟨n, c, (htpos n c p).1 hlt⟩) (ht0 n c p)
    simp [this]

/-- Every perfectly normal space is a test space for Morita's conjecture M(b): its product with
every metrizable space is normal. -/
theorem normalSpace_prod_of_perfectlyNormal_of_metrizable (Y M : Type*) [TopologicalSpace Y]
    [TopologicalSpace M] [PerfectlyNormalSpace Y] [MetrizableSpace M] : NormalSpace (Y × M) :=
  (perfectlyNormalSpace_prod_of_metrizable Y M).toNormalSpace

/-- The hypothesis of Morita's conjecture M(b) gives normality of `X × Y` for every perfectly
normal `T₁` space `Y`. -/
theorem normalSpace_prod_perfectlyNormal_of_moritaB_hyp {X : Type} [TopologicalSpace X]
    (hX : ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
      (∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M)) →
      NormalSpace (X × Y))
    (Y : Type) [TopologicalSpace Y] [PerfectlyNormalSpace Y] [T1Space Y] :
    NormalSpace (X × Y) :=
  hX Y inferInstance inferInstance fun M _ _ =>
    normalSpace_prod_of_perfectlyNormal_of_metrizable Y M

end TopologyByExample.Morita

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.Morita.BingH
section _Consolidated_010

/-!
# Bing's Example H over an arbitrary label set

For a type `P` of labels, `BingH P` is Bing's Example H built over `P`: its points are the
functions `y : Set P → ℕ`. Each label `p` gives the distinguished point `point p`, whose value at
`q` is `1` if `p ∈ q` and `0` otherwise. Every other point is isolated. A neighbourhood base at
`point p` consists of the sets `spike (point p) r n`: the point itself together with all functions
taking values larger than `n + 1` everywhere and having the same parity as `point p` at each
coordinate of the finite set `r`.

We prove that `BingH P` is `T₁`, completely normal and perfectly normal, so by Morita's theorem
its product with every metrizable space is normal. We also record the intersection property used
in K. Chiba's product arguments: if two distinguished points agree on the coordinates common to
two finite sets `r` and `r'`, their spikes over `r` and `r'` meet in a non-distinguished point.

The library's `TopologyByExample.BingExampleH` (in `TopologyByExample.Spaces.BingPart01`, written
by Codex (OpenAI's AI model) and Gemini (Google's AI model) under the direction of David R.
MacIver) is the special case `P = ℝ`; its definitions and the proofs of the separation properties
are adapted here to a general label set.

## Main definitions

* `TopologyByExample.Morita.BingH`: Bing's Example H over a label set.
* `TopologyByExample.Morita.BingH.point`, `TopologyByExample.Morita.BingH.spike`.

## Main results

* `TopologyByExample.Morita.BingH.nhds_point`: the spike neighbourhood base.
* Instances `T1Space`, `CompletelyNormalSpace`, `PerfectlyNormalSpace`.
* `TopologyByExample.Morita.BingH.tail_inter_tail_nonempty`: the intersection property.
* `TopologyByExample.Morita.BingH.normalSpace_prod_metrizable`: `BingH P` is a test space.

## References

* R. H. Bing, *Metrization of topological spaces*, Canad. J. Math. 3 (1951), Example H.
* K. Chiba's work on products with Bing-type spaces (her 1985 thesis), read for the
  intersection property and its use in product arguments.

This file is infrastructure for the proof of Morita's conjecture M(b) (catalogue problem
TBE-OP-0042) in `TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Morita

/-- Bing's Example H over the label set `P`: the functions from subsets of `P` to `ℕ`, with the
topology described in the module docstring. -/
@[ext] structure BingH (P : Type) where
  /-- The value at each subset of the label set. -/
  value : Set P → ℕ

namespace BingH

variable {P : Type}

/-- The distinguished point of a label `p`: the indicator of membership of `p`. -/
def point (p : P) : BingH P := by
  classical
  exact ⟨fun q ↦ if p ∈ q then 1 else 0⟩

/-- A distinguished point vanishes at the empty coordinate. -/
theorem point_empty (p : P) : (point p).value ∅ = 0 := by simp [point]

/-- The value of a distinguished point at a coordinate is at most one. -/
theorem point_value_le_one (p : P) (q : Set P) : (point p).value q ≤ 1 := by
  classical
  simp only [point]
  split_ifs <;> omega

/-- The parity of a distinguished point at `q` records whether its label lies in `q`. -/
theorem point_value_mod_two (p : P) (q : Set P) :
    (point p).value q % 2 = (point p).value q :=
  Nat.mod_eq_of_lt (Nat.lt_succ_of_le (point_value_le_one p q))

/-- Distinct labels give distinct distinguished points. -/
theorem point_injective : Function.Injective (point : P → BingH P) := by
  classical
  intro r s h
  have he := congrArg (fun x : BingH P ↦ x.value {r}) h
  by_contra hrs
  simp [point, Ne.symm hrs] at he

/-- Uniformly high functions with a prescribed parity pattern on a finite set of coordinates. -/
def tail (x : BingH P) (r : Finset (Set P)) (n : ℕ) : Set (BingH P) :=
  {y | (∀ q, n + 1 < y.value q) ∧ ∀ q ∈ r, y.value q % 2 = x.value q % 2}

/-- The centre together with its high finite-parity tail. -/
def spike (x : BingH P) (r : Finset (Set P)) (n : ℕ) : Set (BingH P) := {x} ∪ tail x r n

/-- A tail contains no distinguished point. -/
theorem not_point_mem_tail (x : BingH P) (r : Finset (Set P)) (n : ℕ) (p : P) :
    point p ∉ tail x r n := by
  intro h
  have := h.1 ∅
  rw [point_empty] at this
  omega

/-- Only the centre of a spike can be distinguished. -/
theorem point_mem_spike_iff (x : BingH P) (r : Finset (Set P)) (n : ℕ) (p : P) :
    point p ∈ spike x r n ↔ point p = x := by
  simp only [spike, mem_union, mem_singleton_iff, not_point_mem_tail, or_false]

/-- Basic neighbourhoods: spikes at distinguished points, singletons elsewhere. -/
def basic (x : BingH P) (a : Finset (Set P) × ℕ) : Set (BingH P) := by
  classical
  exact if x ∈ range point then spike x a.1 a.2 else {x}

/-- A distinguished point has the spike neighbourhoods. -/
theorem basic_point (p : P) (a : Finset (Set P) × ℕ) :
    basic (point p) a = spike (point p) a.1 a.2 := by simp [basic]

/-- An ordinary point has singleton basic neighbourhoods. -/
theorem basic_other {x : BingH P} (hx : x ∉ range point) (a : Finset (Set P) × ℕ) :
    basic x a = {x} := by simp [basic, hx]

/-- Each basic neighbourhood contains its centre. -/
theorem mem_basic_self (x : BingH P) (a : Finset (Set P) × ℕ) : x ∈ basic x a := by
  classical
  by_cases hx : x ∈ range point <;> simp [basic, hx, spike]

/-- Enlarging the coordinate set and the height shrinks a basic neighbourhood. -/
theorem basic_anti (x : BingH P) {a b : Finset (Set P) × ℕ}
    (hr : a.1 ⊆ b.1) (hn : a.2 ≤ b.2) : basic x b ⊆ basic x a := by
  classical
  by_cases hx : x ∈ range point
  · simp only [basic, hx, ↓reduceIte, spike]
    apply union_subset_union_right
    exact fun y hy ↦ ⟨fun q ↦ lt_of_le_of_lt (Nat.add_le_add_right hn 1) (hy.1 q),
      fun q hq ↦ hy.2 q (hr hq)⟩
  · simp only [basic, hx, ↓reduceIte, subset_refl]

/-- A basic set centred at one of its points lies inside it. -/
theorem basic_trans {x y : BingH P} {a : Finset (Set P) × ℕ}
    (hy : y ∈ basic x a) : basic y a ⊆ basic x a := by
  classical
  by_cases hx : x ∈ range point
  · have hb : basic x a = spike x a.1 a.2 := by simp only [basic, ite_eq_left hx]
    rw [hb] at hy ⊢
    by_cases hyp : y ∈ range point
    · obtain ⟨p, rfl⟩ := hyp
      have he := (point_mem_spike_iff x a.1 a.2 p).1 hy
      rw [he, hb]
    · rw [basic_other hyp]
      exact singleton_subset_iff.2 hy
  · rw [basic_other hx] at hy ⊢
    obtain rfl : y = x := hy
    rw [basic_other hx]

/-- The prescribed neighbourhood filter. -/
def neighbourhoods (x : BingH P) : Filter (BingH P) :=
  ⨅ a : Finset (Set P) × ℕ, 𝓟 (basic x a)

/-- The basic sets form a directed family. -/
theorem basis_filter (x : BingH P) :
    (neighbourhoods x).HasBasis (fun _ ↦ True) (basic x) := by
  classical
  apply hasBasis_iInf_principal
  intro a b
  exact ⟨(a.1 ∪ b.1, max a.2 b.2),
    basic_anti x Finset.subset_union_left (le_max_left _ _),
    basic_anti x Finset.subset_union_right (le_max_right _ _)⟩

/-- The topology of Bing's Example H. -/
instance : TopologicalSpace (BingH P) := .mkOfNhds neighbourhoods

/-- The basic sets form a neighbourhood base at every point. -/
theorem nhds_basis (x : BingH P) : (𝓝 x).HasBasis (fun _ ↦ True) (basic x) := by
  have he : 𝓝 x = neighbourhoods x := nhds_mkOfNhds_of_hasBasis basis_filter
    (fun x a _ ↦ mem_basic_self x a) (fun x a _ ↦ (basis_filter x).eventually_iff.2
      ⟨a, trivial, fun y hy ↦ (basis_filter y).mem_iff.2 ⟨a, trivial, basic_trans hy⟩⟩) x
  exact he ▸ basis_filter x

/-- Distinguished points have the spike neighbourhood base. -/
theorem nhds_point (p : P) : (𝓝 (point p)).HasBasis (fun _ ↦ True)
    (fun a : Finset (Set P) × ℕ ↦ spike (point p) a.1 a.2) := by
  rw [← show basic (point p) = (fun a ↦ spike (point p) a.1 a.2) from funext (basic_point p)]
  exact nhds_basis (point p)

/-- All basic neighbourhoods are open. -/
theorem isOpen_basic (x : BingH P) (a : Finset (Set P) × ℕ) : IsOpen (basic x a) := by
  apply isOpen_iff_mem_nhds.2
  exact fun y hy ↦ (nhds_basis y).mem_iff.2 ⟨a, trivial, basic_trans hy⟩

/-- Every spike at a distinguished point is open. -/
theorem isOpen_spike (p : P) (r : Finset (Set P)) (n : ℕ) : IsOpen (spike (point p) r n) :=
  basic_point p (r, n) ▸ isOpen_basic (point p) (r, n)

/-- Every non-distinguished point is isolated. -/
theorem isOpen_singleton_of_not_principal {x : BingH P} (hx : x ∉ range point) :
    IsOpen ({x} : Set (BingH P)) :=
  basic_other hx (∅, 0) ▸ isOpen_basic x (∅, 0)

/-- Any set of non-distinguished points is open. -/
theorem isOpen_of_disjoint_principals {s : Set (BingH P)} (hs : Disjoint s (range point)) :
    IsOpen s := by
  apply isOpen_iff_forall_mem_open.2
  intro x hx
  exact ⟨{x}, singleton_subset_iff.2 hx,
    isOpen_singleton_of_not_principal (disjoint_left.1 hs hx), rfl⟩

/-- The set of distinguished points is closed. -/
theorem isClosed_principals : IsClosed (range (point : P → BingH P)) :=
  isOpen_compl_iff.1 (isOpen_of_disjoint_principals disjoint_compl_left)

/-- A basic neighbourhood preserves every prescribed parity coordinate. -/
theorem basic_parity (x : BingH P) (a : Finset (Set P) × ℕ) {y : BingH P}
    (hy : y ∈ basic x a) {q : Set P} (hq : q ∈ a.1) : y.value q % 2 = x.value q % 2 := by
  classical
  by_cases hx : x ∈ range point
  · rw [basic, ite_eq_left hx] at hy
    rcases hy with he | hy
    · exact congrArg (fun z : BingH P ↦ z.value q % 2) he
    · exact hy.2 q hq
  · rw [basic_other hx] at hy
    exact congrArg (fun z : BingH P ↦ z.value q % 2) hy

/-- Every set of points with a fixed parity at a coordinate is clopen. -/
theorem isClopen_parity (q : Set P) (k : ℕ) :
    IsClopen {x : BingH P | x.value q % 2 = k} := by
  classical
  constructor
  · apply isOpen_compl_iff.1
    apply isOpen_iff_mem_nhds.2
    intro x hx
    refine (nhds_basis x).mem_iff.2 ⟨({q}, 0), trivial, ?_⟩
    intro y hy he
    exact hx ((basic_parity x ({q}, 0) hy (Finset.mem_singleton_self q)).symm.trans he)
  · apply isOpen_iff_mem_nhds.2
    intro x hx
    refine (nhds_basis x).mem_iff.2 ⟨({q}, 0), trivial, ?_⟩
    intro y hy
    exact (basic_parity x ({q}, 0) hy (Finset.mem_singleton_self q)).trans hx

/-- The clopen set of points with odd value at the coordinate `q`. -/
def yes (q : Set P) : Set (BingH P) := {x | x.value q % 2 = 1}

/-- The odd-parity set at a coordinate is clopen. -/
theorem isClopen_yes (q : Set P) : IsClopen (yes q) := isClopen_parity q 1

/-- A distinguished point has odd value at `q` exactly when its label lies in `q`. -/
@[simp]
theorem point_mem_yes (r : P) (q : Set P) : point r ∈ yes q ↔ r ∈ q := by
  classical
  by_cases h : r ∈ q <;> simp [yes, point, h]

/-- Bing's Example H is completely normal: the parity at the coordinate given by the labels of a
set separates it from any set separated from it. -/
instance : CompletelyNormalSpace (BingH P) := by
  refine ⟨fun {s t} hst hts ↦ SeparatedNhds.disjoint_nhdsSet ?_⟩
  let H := yes (point ⁻¹' s)
  have hH : IsClopen H := isClopen_yes _
  have hd : Disjoint s t := hst.mono_left subset_closure
  refine ⟨(H \ closure t) ∪ (s \ range point), (Hᶜ \ closure s) ∪ (t \ range point),
    (hH.isOpen.sdiff isClosed_closure).union (isOpen_of_disjoint_principals disjoint_sdiff_left),
    (hH.isClosed.isOpen_compl.sdiff isClosed_closure).union
      (isOpen_of_disjoint_principals disjoint_sdiff_left), ?_, ?_, ?_⟩
  · intro x hx
    by_cases h : x ∈ range point
    · obtain ⟨r, rfl⟩ := h
      exact Or.inl ⟨(point_mem_yes _ _).2 hx, disjoint_left.1 hts hx⟩
    · exact Or.inr ⟨hx, h⟩
  · intro x hx
    by_cases h : x ∈ range point
    · obtain ⟨r, rfl⟩ := h
      exact Or.inl ⟨fun hh ↦ disjoint_left.1 hd ((point_mem_yes _ _).1 hh) hx,
        disjoint_left.1 hst.symm hx⟩
    · exact Or.inr ⟨hx, h⟩
  · apply disjoint_left.2
    intro x h₁ h₂
    rcases h₁ with h₁ | h₁ <;> rcases h₂ with h₂ | h₂
    · exact h₂.1 h₁.1
    · exact h₁.2 (subset_closure h₂.1)
    · exact h₂.2 (subset_closure h₁.1)
    · exact disjoint_left.1 hd h₁.1 h₂.1

/-- Bing's Example H is `T₁`. -/
instance : T1Space (BingH P) := by
  refine ⟨fun x ↦ ?_⟩
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro y hy
  by_cases hyp : y ∈ range point
  · obtain ⟨p, rfl⟩ := hyp
    refine (nhds_point p).mem_iff.2 ⟨(∅, x.value ∅), trivial, ?_⟩
    intro z hz hzx
    obtain rfl : z = x := hzx
    rcases hz with he | hh
    · exact hy he.symm
    · have := hh.1 ∅
      omega
  · refine (nhds_basis y).mem_iff.2 ⟨(∅, 0), trivial, ?_⟩
    rw [basic_other hyp]
    exact singleton_subset_iff.2 hy

/-- The distinguished points form a discrete subspace. -/
theorem isDiscrete_principals : IsDiscrete (range (point : P → BingH P)) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.2
  rintro _ ⟨p, rfl⟩
  refine ⟨basic (point p) (∅, 0), isOpen_basic _ _, ?_⟩
  ext x
  constructor
  · rintro ⟨hx, q, rfl⟩
    rw [basic_point] at hx
    exact (point_mem_spike_iff _ _ _ _).1 hx
  · rintro rfl
    exact ⟨mem_basic_self _ _, mem_range_self p⟩

/-- The non-distinguished points of bounded value at the empty coordinate. -/
def level (n : ℕ) : Set (BingH P) := {x | x ∉ range point ∧ x.value ∅ ≤ n}

/-- A level consists of isolated points. -/
theorem isDiscrete_level (n : ℕ) : IsDiscrete (level n : Set (BingH P)) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.2
  intro x hx
  exact ⟨{x}, isOpen_singleton_of_not_principal hx.1,
    inter_eq_left.2 (singleton_subset_iff.2 hx)⟩

/-- A level is closed. -/
theorem isClosed_level (n : ℕ) : IsClosed (level n : Set (BingH P)) := by
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro x hx
  by_cases hxp : x ∈ range point
  · obtain ⟨p, rfl⟩ := hxp
    refine (nhds_point p).mem_iff.2 ⟨(∅, n), trivial, ?_⟩
    intro y hy hyl
    rcases hy with he | hh
    · exact hyl.1 (he ▸ mem_range_self p)
    · have := hh.1 ∅
      have := hyl.2
      omega
  · refine (nhds_basis x).mem_iff.2 ⟨(∅, 0), trivial, ?_⟩
    rw [basic_other hxp]
    exact singleton_subset_iff.2 hx

/-- Every subset of Bing's Example H is a countable intersection of open sets. -/
theorem isGδ_set (s : Set (BingH P)) : IsGδ s := by
  let F (n : ℕ) := (sᶜ ∩ range point) ∪ (sᶜ ∩ level n)
  have hc (n : ℕ) : IsClosed (F n) :=
    (isClosed_of_subset_discrete_closed inter_subset_right isDiscrete_principals
      isClosed_principals).union
      (isClosed_of_subset_discrete_closed inter_subset_right
        (isDiscrete_level n) (isClosed_level n))
  have he : s = ⋂ n, (F n)ᶜ := by
    ext x
    constructor
    · intro hx
      exact mem_iInter.2 fun _ h ↦ h.elim (fun h ↦ h.1 hx) (fun h ↦ h.1 hx)
    · intro hx
      by_contra hxs
      by_cases hxp : x ∈ range point
      · exact mem_iInter.1 hx 0 (Or.inl ⟨hxs, hxp⟩)
      · exact mem_iInter.1 hx (x.value ∅) (Or.inr ⟨hxs, hxp, le_rfl⟩)
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hc n).isOpen_compl

/-- Bing's Example H is perfectly normal. -/
instance : PerfectlyNormalSpace (BingH P) where
  closed_gdelta := fun {_} _ ↦ isGδ_set _

/-- Bing's Example H is a test space for Morita's conjecture M(b): its product with every
metrizable space is normal. -/
theorem normalSpace_prod_metrizable (M : Type*) [TopologicalSpace M] [MetrizableSpace M] :
    NormalSpace (BingH P × M) :=
  normalSpace_prod_of_perfectlyNormal_of_metrizable (BingH P) M

/-- **Intersection property.** If the labels `p` and `p'` lie in the same sets among the
coordinates common to `r` and `r'`, then the tails of `point p` over `r` and of `point p'` over
`r'` meet. -/
theorem tail_inter_tail_nonempty {p p' : P} {r r' : Finset (Set P)} (n n' : ℕ)
    (h : ∀ q ∈ r, q ∈ r' → (p ∈ q ↔ p' ∈ q)) :
    (tail (point p) r n ∩ tail (point p') r' n').Nonempty := by
  classical
  have hagree : ∀ q ∈ r, q ∈ r' → (point p).value q = (point p').value q := by
    intro q hq hq'
    simp only [point, h q hq hq']
  let y : BingH P := ⟨fun q ↦ 2 * (n + n' + 2) +
    if q ∈ r then (point p).value q else (point p').value q⟩
  refine ⟨y, ⟨fun q ↦ by simp only [y]; omega, fun q hq ↦ ?_⟩,
    ⟨fun q ↦ by simp only [y]; omega, fun q hq ↦ ?_⟩⟩
  · simp only [y, hq, ↓reduceIte]
    omega
  · by_cases hq' : q ∈ r
    · simp only [y, hq', ↓reduceIte, hagree q hq' hq]
      omega
    · simp only [y, hq', ↓reduceIte]
      omega

end BingH

end TopologyByExample.Morita

end
end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.BingSpace
section _Consolidated_011

/-!
# A modified Bing space over an arbitrary label set

For a type `P` of labels, `BingCPR P` is a variant of Bing's Example G built over `P`. Put
`T = Set P`. Each label `p` gives the function `f_p : T → Bool` with `f_p A = true` exactly when
`p ∈ A`. The points of `BingCPR P` are the labels (standing for the functions `f_p`) together with
the finite partial functions `σ` from `T` to `Bool` (the type `BingCPR.Sig P`). For such a `σ`,
the set `basic σ` consists of the labels whose function extends `σ` and of the finite partial
functions extending `σ`. The finite partial functions are isolated points, and the sets
`basic σ` containing `point p` form a neighbourhood base at `point p`.

We prove that two basic sets meet exactly when their partial functions agree on their common
domain, in which case the intersection is the basic set of the union; that the set of labels is
closed and discrete; that the space is completely normal; and, for infinite `P`, that it is `T₁`
and perfectly normal. By Morita's theorem its product with every metrizable space is then normal.

For normality we separate two separated sets `s`, `t` by means of the set of points taking the
value `true` at the coordinate `S = {p | point p ∈ s}`, which is clopen; for perfect normality we
write every set as a countable intersection of open sets, using that the labels, and for each `n`
the finite partial functions with domain of size at most `n`, form closed discrete sets.

## Main definitions

* `TopologyByExample.Morita.BingCPR`: the space, with constructors `point` and `fin`.
* `TopologyByExample.Morita.BingCPR.Sig`: finite partial functions from `Set P` to `Bool`.
* `TopologyByExample.Morita.BingCPR.basic`: the basic open set of a finite partial function.
* `TopologyByExample.Morita.BingCPR.restrict`: the restriction of `f_p` to a finite set.

## Main results

* `TopologyByExample.Morita.BingCPR.nhds_point_basis`: the neighbourhood base at a label.
* `TopologyByExample.Morita.BingCPR.basic_inter_nonempty_iff`, `basic_inter`: compatibility.
* `TopologyByExample.Morita.BingCPR.isClosed_range_point`: the labels form a closed discrete set.
* Instances `CompletelyNormalSpace`, and for infinite `P`, `T1Space` and `PerfectlyNormalSpace`.
* `TopologyByExample.Morita.BingCPR.normalSpace_prod_metrizable`: for infinite `P`, the product
  with every metrizable space is normal.

## References

* R. H. Bing, *Metrization of topological spaces*, Canad. J. Math. 3 (1951), 175–186, Example G.
* K. Chiba, T. C. Przymusiński and M. E. Rudin, *Normality of product spaces and Morita's
  conjectures*, Topology Appl. 22 (1986), 19–32: the proof of Proposition 1 uses this modified
  form of Bing's space and states its perfect normality without proof. The proofs here are our
  own; nothing in them is claimed to be new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Morita

namespace BingCPR

/-- Finite partial functions from `Set P` to `Bool`, encoded as `Option`-valued functions with
finite domain. -/
@[ext] structure Sig (P : Type) where
  /-- The value at each coordinate, `none` off the domain. -/
  toFun : Set P → Option Bool
  /-- The domain is finite. -/
  finite_dom : {A | toFun A ≠ none}.Finite

end BingCPR

/-- The modified Bing space over the label set `P`: labels together with finite partial
functions from `Set P` to `Bool`. -/
inductive BingCPR (P : Type) where
  /-- The point `f_p` of a label `p`. -/
  | point : P → BingCPR P
  /-- An isolated point given by a finite partial function. -/
  | fin : BingCPR.Sig P → BingCPR P

namespace BingCPR

variable {P : Type}

/-! ### Finite partial functions -/

namespace Sig

/-- The domain of a finite partial function. -/
def dom (σ : Sig P) : Set (Set P) := {A | σ.toFun A ≠ none}

/-- The domain as a finset. -/
def domFinset (σ : Sig P) : Finset (Set P) := σ.finite_dom.toFinset

/-- Membership in the domain finset. -/
theorem mem_domFinset {σ : Sig P} {A : Set P} : A ∈ σ.domFinset ↔ σ.toFun A ≠ none :=
  Set.Finite.mem_toFinset _

/-- A coordinate with a value lies in the domain. -/
theorem mem_domFinset_of_eq_some {σ : Sig P} {A : Set P} {b : Bool}
    (h : σ.toFun A = some b) : A ∈ σ.domFinset :=
  mem_domFinset.2 (by simp [h])

/-- Extension of finite partial functions: `σ ≤ τ` when `τ` extends `σ`. -/
instance : LE (Sig P) := ⟨fun σ τ ↦ ∀ A b, σ.toFun A = some b → τ.toFun A = some b⟩

/-- Unfolding extension. -/
theorem le_def {σ τ : Sig P} : σ ≤ τ ↔ ∀ A b, σ.toFun A = some b → τ.toFun A = some b :=
  Iff.rfl

/-- Extension is a preorder. -/
instance : Preorder (Sig P) where
  le_refl _ _ _ h := h
  le_trans _ _ _ h₁ h₂ A b h := h₂ A b (h₁ A b h)

/-- Two finite partial functions are compatible when they agree on their common domain. -/
def Compatible (σ γ : Sig P) : Prop :=
  ∀ A b c, σ.toFun A = some b → γ.toFun A = some c → b = c

/-- The union of two finite partial functions (the left one wins off compatibility). -/
def union (σ γ : Sig P) : Sig P where
  toFun A := (σ.toFun A).or (γ.toFun A)
  finite_dom := by
    refine (σ.finite_dom.union γ.finite_dom).subset fun A hA ↦ ?_
    change (σ.toFun A).or (γ.toFun A) ≠ none at hA
    change σ.toFun A ≠ none ∨ γ.toFun A ≠ none
    cases h : σ.toFun A with
    | none => rw [h, Option.none_or] at hA; exact Or.inr hA
    | some b => exact Or.inl (by simp)

/-- The union extends its left part. -/
theorem le_union_left (σ γ : Sig P) : σ ≤ union σ γ := fun A b h ↦ by
  simp [union, h]

/-- For compatible partial functions, the union extends its right part. -/
theorem le_union_right {σ γ : Sig P} (h : Compatible σ γ) : γ ≤ union σ γ := fun A c hc ↦ by
  simp only [union]
  cases hs : σ.toFun A with
  | none => simp [hc]
  | some b => simp [h A b c hs hc]

end Sig

open Classical in
/-- The value `f_p A` of the function of a label: `true` exactly when `p ∈ A`. -/
def ind (p : P) (A : Set P) : Bool := decide (p ∈ A)

/-- `f_p A` is `true` exactly when `p ∈ A`. -/
@[simp] theorem ind_eq_true {p : P} {A : Set P} : ind p A = true ↔ p ∈ A := by
  simp [ind]

/-- `f_p A` is `false` exactly when `p ∉ A`. -/
@[simp] theorem ind_eq_false {p : P} {A : Set P} : ind p A = false ↔ p ∉ A := by
  simp [ind]

/-- Two labels have the same value at `A` when they lie in `A` together. -/
theorem ind_eq_ind_iff {p q : P} {A : Set P} : ind q A = ind p A ↔ (q ∈ A ↔ p ∈ A) := by
  cases h : ind p A <;> simp_all

open Classical in
/-- The restriction of `f_p` to a finite set `D` of coordinates. -/
def restrict (p : P) (D : Finset (Set P)) : Sig P where
  toFun A := if A ∈ D then some (ind p A) else none
  finite_dom := D.finite_toSet.subset fun A hA ↦ by
    by_contra h
    exact hA (by simp [Finset.mem_coe.not.1 h])

/-- The restriction on its domain. -/
theorem restrict_toFun_of_mem {p : P} {D : Finset (Set P)} {A : Set P} (hA : A ∈ D) :
    (restrict p D).toFun A = some (ind p A) := by
  simp [restrict, hA]

/-- The restriction off its domain. -/
theorem restrict_toFun_of_notMem {p : P} {D : Finset (Set P)} {A : Set P} (hA : A ∉ D) :
    (restrict p D).toFun A = none := by
  simp [restrict, hA]

/-- A value of a restriction comes from its domain and is the value of `f_p`. -/
theorem restrict_toFun_eq_some {p : P} {D : Finset (Set P)} {A : Set P} {b : Bool}
    (h : (restrict p D).toFun A = some b) : A ∈ D ∧ ind p A = b := by
  by_cases hA : A ∈ D
  · rw [restrict_toFun_of_mem hA] at h
    exact ⟨hA, Option.some_injective _ h⟩
  · rw [restrict_toFun_of_notMem hA] at h
    cases h

/-- Restricting to a larger set extends the restriction. -/
theorem restrict_mono (p : P) {D D' : Finset (Set P)} (h : D ⊆ D') :
    restrict p D ≤ restrict p D' := fun A b hb ↦ by
  obtain ⟨hA, rfl⟩ := restrict_toFun_eq_some hb
  exact restrict_toFun_of_mem (h hA)

/-! ### Points and basic sets -/

/-- The value of a point at a coordinate: `f_p A` for a label, `σ A` for a partial function. -/
def val : BingCPR P → Set P → Option Bool
  | point p, A => some (ind p A)
  | fin τ, A => τ.toFun A

/-- The basic set of `σ`: the points extending `σ`. -/
def basic (σ : Sig P) : Set (BingCPR P) := {x | ∀ A b, σ.toFun A = some b → x.val A = some b}

/-- Membership in a basic set. -/
theorem mem_basic {σ : Sig P} {x : BingCPR P} :
    x ∈ basic σ ↔ ∀ A b, σ.toFun A = some b → x.val A = some b := Iff.rfl

/-- A label lies in `basic σ` when `f_p` extends `σ`. -/
theorem point_mem_basic {σ : Sig P} {p : P} :
    point p ∈ basic σ ↔ ∀ A b, σ.toFun A = some b → ind p A = b := by
  simp [mem_basic, val]

/-- A partial function lies in `basic σ` when it extends `σ`. -/
theorem fin_mem_basic {σ τ : Sig P} : fin τ ∈ basic σ ↔ σ ≤ τ := Iff.rfl

/-- Extending the partial function shrinks the basic set. -/
theorem basic_anti {σ τ : Sig P} (h : σ ≤ τ) : basic τ ⊆ basic σ :=
  fun _ hx A b hb ↦ hx A b (h A b hb)

/-- A label lies in the basic set of the restriction of `f_p` to `D` when it lies in the same
members of `D` as `p`. -/
theorem point_mem_basic_restrict {p q : P} {D : Finset (Set P)} :
    point q ∈ basic (restrict p D) ↔ ∀ A ∈ D, (q ∈ A ↔ p ∈ A) := by
  simp only [point_mem_basic]
  constructor
  · intro h A hA
    exact ind_eq_ind_iff.1 (h A _ (restrict_toFun_of_mem hA))
  · intro h A b hb
    obtain ⟨hA, rfl⟩ := restrict_toFun_eq_some hb
    exact ind_eq_ind_iff.2 (h A hA)

/-- A label lies in the basic set of each of its restrictions. -/
theorem point_mem_basic_restrict_self (p : P) (D : Finset (Set P)) :
    point p ∈ basic (restrict p D) :=
  point_mem_basic_restrict.2 fun _ _ ↦ Iff.rfl

/-- A partial function in the basic set of a restriction to `D` is defined on `D`. -/
theorem fin_mem_basic_restrict {p : P} {D : Finset (Set P)} {τ : Sig P}
    (h : fin τ ∈ basic (restrict p D)) {A : Set P} (hA : A ∈ D) : τ.toFun A ≠ none := by
  have : τ.toFun A = some (ind p A) := h A _ (restrict_toFun_of_mem hA)
  simp [this]

/-- The points of the basic set of a restriction of `f_p` agree with `f_p` on its domain. -/
theorem val_of_mem_basic_restrict {p : P} {D : Finset (Set P)} {x : BingCPR P}
    (h : x ∈ basic (restrict p D)) {A : Set P} (hA : A ∈ D) :
    x.val A = some (ind p A) :=
  h A _ (restrict_toFun_of_mem hA)

/-- A label lying in `basic σ` lies in the basic set of its own restriction to `dom σ`, which is
contained in `basic σ`. -/
theorem basic_restrict_dom_subset {σ : Sig P} {p : P} (h : point p ∈ basic σ) :
    basic (restrict p σ.domFinset) ⊆ basic σ := by
  apply basic_anti
  intro A b hb
  rw [restrict_toFun_of_mem (Sig.mem_domFinset_of_eq_some hb), point_mem_basic.1 h A b hb]

/-- Labels in the basic set of a restriction of `f_p` have the same restriction. -/
theorem restrict_eq_of_mem {p q : P} {D : Finset (Set P)}
    (h : point q ∈ basic (restrict p D)) : restrict q D = restrict p D := by
  ext A : 2
  by_cases hA : A ∈ D
  · rw [restrict_toFun_of_mem hA, restrict_toFun_of_mem hA,
      ind_eq_ind_iff.2 (point_mem_basic_restrict.1 h A hA)]
  · rw [restrict_toFun_of_notMem hA, restrict_toFun_of_notMem hA]

/-! ### The topology -/

/-- The prescribed basic neighbourhoods, indexed by finite sets of coordinates. -/
def nb : BingCPR P → Finset (Set P) → Set (BingCPR P)
  | point p, D => basic (restrict p D)
  | fin τ, _ => {fin τ}

/-- Each prescribed neighbourhood contains its centre. -/
theorem mem_nb_self (x : BingCPR P) (D : Finset (Set P)) : x ∈ nb x D := by
  cases x with
  | point p => exact point_mem_basic_restrict_self p D
  | fin τ => exact mem_singleton _

/-- Enlarging the set of coordinates shrinks a prescribed neighbourhood. -/
theorem nb_anti (x : BingCPR P) {D D' : Finset (Set P)} (h : D ⊆ D') : nb x D' ⊆ nb x D := by
  cases x with
  | point p => exact basic_anti (restrict_mono p h)
  | fin τ => exact subset_rfl

/-- A prescribed neighbourhood centred at one of its points lies inside it. -/
theorem nb_trans {x y : BingCPR P} {D : Finset (Set P)} (hy : y ∈ nb x D) :
    nb y D ⊆ nb x D := by
  cases x with
  | point p =>
    cases y with
    | point q =>
      change basic (restrict q D) ⊆ basic (restrict p D)
      rw [restrict_eq_of_mem hy]
    | fin τ => exact singleton_subset_iff.2 hy
  | fin τ =>
    obtain rfl : y = fin τ := hy
    exact subset_rfl

/-- The prescribed neighbourhood filter. -/
def neighbourhoods (x : BingCPR P) : Filter (BingCPR P) := ⨅ D : Finset (Set P), 𝓟 (nb x D)

/-- The prescribed neighbourhoods form a directed family. -/
theorem basis_filter (x : BingCPR P) :
    (neighbourhoods x).HasBasis (fun _ ↦ True) (nb x) := by
  classical
  apply hasBasis_iInf_principal
  intro D D'
  exact ⟨D ∪ D', nb_anti x Finset.subset_union_left, nb_anti x Finset.subset_union_right⟩

/-- The topology of the modified Bing space. -/
instance : TopologicalSpace (BingCPR P) := .mkOfNhds neighbourhoods

/-- The prescribed neighbourhoods form a neighbourhood base at every point. -/
theorem nhds_basis (x : BingCPR P) : (𝓝 x).HasBasis (fun _ ↦ True) (nb x) := by
  have he : 𝓝 x = neighbourhoods x := nhds_mkOfNhds_of_hasBasis basis_filter
    (fun x D _ ↦ mem_nb_self x D) (fun x D _ ↦ (basis_filter x).eventually_iff.2
      ⟨D, trivial, fun y hy ↦ (basis_filter y).mem_iff.2 ⟨D, trivial, nb_trans hy⟩⟩) x
  exact he ▸ basis_filter x

/-- The restrictions of `f_p` to finite sets give a neighbourhood base at `point p`. -/
theorem nhds_point_basis_restrict (p : P) :
    (𝓝 (point p)).HasBasis (fun _ ↦ True) (fun D ↦ basic (restrict p D)) :=
  nhds_basis (point p)

/-- The basic sets containing `point p` form a neighbourhood base at `point p`. -/
theorem nhds_point_basis (p : P) :
    (𝓝 (point p)).HasBasis (fun σ : Sig P ↦ point p ∈ basic σ) basic :=
  (nhds_point_basis_restrict p).to_hasBasis
    (fun D _ ↦ ⟨restrict p D, point_mem_basic_restrict_self p D, subset_rfl⟩)
    (fun σ h ↦ ⟨σ.domFinset, trivial, basic_restrict_dom_subset h⟩)

/-- Every finite partial function is an isolated point. -/
theorem isOpen_singleton_fin (τ : Sig P) : IsOpen ({fin τ} : Set (BingCPR P)) :=
  isOpen_iff_mem_nhds.2 fun _ hy ↦ (nhds_basis _).mem_iff.2 ⟨∅, trivial, by
    obtain rfl := hy
    exact subset_rfl⟩

/-- A set is open as soon as it is a neighbourhood of each of its labels. -/
theorem isOpen_of_point {s : Set (BingCPR P)}
    (hs : ∀ p, point p ∈ s → ∃ σ, point p ∈ basic σ ∧ basic σ ⊆ s) : IsOpen s := by
  refine isOpen_iff_forall_mem_open.2 fun x hx ↦ ?_
  cases x with
  | point p =>
    obtain ⟨σ, hp, hσ⟩ := hs p hx
    refine ⟨interior (basic σ), interior_subset.trans hσ, isOpen_interior, ?_⟩
    exact mem_interior_iff_mem_nhds.2 ((nhds_point_basis p).mem_of_mem hp)
  | fin τ => exact ⟨{fin τ}, singleton_subset_iff.2 hx, isOpen_singleton_fin τ, rfl⟩

/-- A set is closed as soon as each label outside it has a basic neighbourhood missing it. -/
theorem isClosed_of_point {s : Set (BingCPR P)}
    (hs : ∀ p, point p ∉ s → ∃ σ, point p ∈ basic σ ∧ Disjoint (basic σ) s) : IsClosed s :=
  isOpen_compl_iff.1 <| isOpen_of_point fun p hp ↦
    (hs p hp).imp fun _ h ↦ ⟨h.1, subset_compl_iff_disjoint_right.2 h.2⟩

/-- Every basic set is open. -/
theorem isOpen_basic (σ : Sig P) : IsOpen (basic σ) :=
  isOpen_of_point fun _ h ↦ ⟨σ, h, subset_rfl⟩

/-- Any set of finite partial functions is open. -/
theorem isOpen_of_disjoint_range_point {s : Set (BingCPR P)} (hs : Disjoint s (range point)) :
    IsOpen s :=
  isOpen_of_point fun p hp ↦ absurd (mem_range_self p) (disjoint_left.1 hs hp)

/-! ### Compatibility -/

/-- Two basic sets meet exactly when their partial functions are compatible. -/
theorem basic_inter_nonempty_iff {σ γ : Sig P} :
    (basic σ ∩ basic γ).Nonempty ↔ σ.Compatible γ := by
  constructor
  · rintro ⟨x, hσ, hγ⟩ A b c hb hc
    exact Option.some_injective _ ((hσ A b hb).symm.trans (hγ A c hc))
  · intro h
    exact ⟨fin (σ.union γ), Sig.le_union_left σ γ, Sig.le_union_right h⟩

/-- For compatible partial functions, the union lies in both basic sets. -/
theorem fin_union_mem_inter {σ γ : Sig P} (h : σ.Compatible γ) :
    fin (σ.union γ) ∈ basic σ ∩ basic γ :=
  ⟨Sig.le_union_left σ γ, Sig.le_union_right h⟩

/-- For compatible partial functions, the intersection of the basic sets is the basic set of the
union. -/
theorem basic_inter {σ γ : Sig P} (h : σ.Compatible γ) :
    basic σ ∩ basic γ = basic (σ.union γ) := by
  refine Subset.antisymm (fun x hx A b hb ↦ ?_)
    (subset_inter (basic_anti (Sig.le_union_left σ γ)) (basic_anti (Sig.le_union_right h)))
  simp only [Sig.union] at hb
  cases hs : σ.toFun A with
  | none => rw [hs, Option.none_or] at hb; exact hx.2 A b hb
  | some b' =>
    rw [hs, Option.some_or] at hb
    exact hx.1 A b (hs.trans hb)

/-! ### The labels form a closed discrete set -/

/-- The basic set of `{ {p} ↦ true }` contains no label other than `p`. -/
theorem point_mem_basic_restrict_singleton {p q : P} :
    point q ∈ basic (restrict p { {p} }) ↔ q = p := by
  rw [point_mem_basic_restrict]
  simp

/-- Every set of labels is closed. -/
theorem isClosed_of_subset_range_point {s : Set (BingCPR P)} (hs : s ⊆ range point) :
    IsClosed s := by
  refine isClosed_of_point fun p hp ↦ ⟨restrict p { {p} }, point_mem_basic_restrict_self _ _, ?_⟩
  refine disjoint_left.2 fun x hx hxs ↦ ?_
  obtain ⟨q, rfl⟩ := hs hxs
  rw [point_mem_basic_restrict_singleton.1 hx] at hxs
  exact hp hxs

/-- The set of labels is closed. -/
theorem isClosed_range_point : IsClosed (range (point : P → BingCPR P)) :=
  isClosed_of_subset_range_point subset_rfl

/-- The labels form a discrete subspace: a basic set meets them in one point. -/
theorem basic_restrict_singleton_inter_range_point (p : P) :
    basic (restrict p { {p} }) ∩ range point = {point p} := by
  ext x
  constructor
  · rintro ⟨hx, q, rfl⟩
    rw [point_mem_basic_restrict_singleton.1 hx, mem_singleton_iff]
  · rintro rfl
    exact ⟨point_mem_basic_restrict_self _ _, mem_range_self p⟩

/-- `point` is injective. -/
theorem point_injective : Function.Injective (point : P → BingCPR P) :=
  fun _ _ h ↦ BingCPR.point.inj h

/-! ### Complete normality -/

/-- The points taking the value `true` at the coordinate `S`. -/
def yes (S : Set P) : Set (BingCPR P) := {x | x.val S = some true}

/-- A label takes the value `true` at `S` exactly when it lies in `S`. -/
theorem point_mem_yes {p : P} {S : Set P} : point p ∈ yes S ↔ p ∈ S := by
  simp [yes, val]

/-- The set of points taking the value `true` at a coordinate is clopen. -/
theorem isClopen_yes (S : Set P) : IsClopen (yes S : Set (BingCPR P)) := by
  constructor
  · apply isOpen_compl_iff.1
    refine isOpen_of_point fun p hp ↦ ⟨restrict p {S}, point_mem_basic_restrict_self _ _, ?_⟩
    intro x hx hxy
    have h1 := val_of_mem_basic_restrict hx (Finset.mem_singleton_self S)
    have hpS : p ∉ S := fun h ↦ hp (point_mem_yes.2 h)
    rw [hxy] at h1
    simp [hpS] at h1
  · refine isOpen_of_point fun p hp ↦ ⟨restrict p {S}, point_mem_basic_restrict_self _ _, ?_⟩
    intro x hx
    have h1 := val_of_mem_basic_restrict hx (Finset.mem_singleton_self S)
    change x.val S = some true
    rw [h1]
    simpa using point_mem_yes.1 hp

/-- The modified Bing space is completely normal. -/
instance : CompletelyNormalSpace (BingCPR P) := by
  refine ⟨fun {s t} hst hts ↦ SeparatedNhds.disjoint_nhdsSet ?_⟩
  let H : Set (BingCPR P) := yes (point ⁻¹' s)
  have hH : IsClopen H := isClopen_yes _
  have hd : Disjoint s t := hst.mono_left subset_closure
  refine ⟨(H \ closure t) ∪ (s \ range point), (Hᶜ \ closure s) ∪ (t \ range point),
    (hH.isOpen.sdiff isClosed_closure).union
      (isOpen_of_disjoint_range_point disjoint_sdiff_left),
    (hH.isClosed.isOpen_compl.sdiff isClosed_closure).union
      (isOpen_of_disjoint_range_point disjoint_sdiff_left), ?_, ?_, ?_⟩
  · intro x hx
    by_cases h : x ∈ range point
    · obtain ⟨r, rfl⟩ := h
      exact Or.inl ⟨point_mem_yes.2 hx, disjoint_left.1 hts hx⟩
    · exact Or.inr ⟨hx, h⟩
  · intro x hx
    by_cases h : x ∈ range point
    · obtain ⟨r, rfl⟩ := h
      exact Or.inl ⟨fun hh ↦ disjoint_left.1 hd (point_mem_yes.1 hh) hx,
        disjoint_left.1 hst.symm hx⟩
    · exact Or.inr ⟨hx, h⟩
  · apply disjoint_left.2
    intro x h₁ h₂
    rcases h₁ with h₁ | h₁ <;> rcases h₂ with h₂ | h₂
    · exact h₂.1 h₁.1
    · exact h₁.2 (subset_closure h₂.1)
    · exact h₂.2 (subset_closure h₁.1)
    · exact disjoint_left.1 hd h₁.1 h₂.1

/-! ### Infinite label sets: `T₁` and perfect normality -/

section Infinite

variable [Infinite P]

/-- For infinite `P`, the set of coordinates is infinite. -/
instance : Infinite (Set P) :=
  Infinite.of_injective (fun p : P ↦ ({p} : Set P)) singleton_injective

/-- For infinite `P` the modified Bing space is `T₁`. -/
instance : T1Space (BingCPR P) := by
  refine ⟨fun x ↦ isClosed_of_point fun p hp ↦ ?_⟩
  cases x with
  | point q =>
    refine ⟨restrict p { {p} }, point_mem_basic_restrict_self _ _, disjoint_singleton_right.2 ?_⟩
    intro h
    rw [point_mem_basic_restrict_singleton.1 h] at hp
    exact hp rfl
  | fin τ =>
    classical
    obtain ⟨A, hA⟩ := τ.finite_dom.infinite_compl.nonempty
    refine ⟨restrict p (insert A τ.domFinset), point_mem_basic_restrict_self _ _,
      disjoint_singleton_right.2 fun h ↦ ?_⟩
    exact hA (fin_mem_basic_restrict h (Finset.mem_insert_self _ _))

/-- The finite partial functions whose domain has at most `n` elements. -/
def level (n : ℕ) : Set (BingCPR P) := {x | ∃ τ : Sig P, x = fin τ ∧ τ.dom.ncard ≤ n}

/-- Every set of finite partial functions with domains of bounded size is closed. -/
theorem isClosed_of_subset_level {n : ℕ} {s : Set (BingCPR P)} (hs : s ⊆ level n) :
    IsClosed s := by
  refine isClosed_of_point fun p _ ↦ ?_
  obtain ⟨D, hD⟩ := Infinite.exists_subset_card_eq (Set P) (n + 1)
  refine ⟨restrict p D, point_mem_basic_restrict_self _ _, disjoint_left.2 fun x hx hxs ↦ ?_⟩
  obtain ⟨τ, rfl, hτ⟩ := hs hxs
  have hsub : (D : Set (Set P)) ⊆ τ.dom := fun A hA ↦ fin_mem_basic_restrict hx hA
  have := Set.ncard_le_ncard hsub τ.finite_dom
  rw [Set.ncard_coe_finset, hD] at this
  omega

/-- For infinite `P`, every subset of the modified Bing space is a countable intersection of open
sets. -/
theorem isGδ_set (s : Set (BingCPR P)) : IsGδ s := by
  let F (n : ℕ) := (sᶜ ∩ range point) ∪ (sᶜ ∩ level n)
  have hc (n : ℕ) : IsClosed (F n) :=
    (isClosed_of_subset_range_point inter_subset_right).union
      (isClosed_of_subset_level inter_subset_right)
  have he : s = ⋂ n, (F n)ᶜ := by
    ext x
    constructor
    · intro hx
      exact mem_iInter.2 fun _ h ↦ h.elim (fun h ↦ h.1 hx) (fun h ↦ h.1 hx)
    · intro hx
      by_contra hxs
      cases x with
      | point p => exact mem_iInter.1 hx 0 (Or.inl ⟨hxs, mem_range_self p⟩)
      | fin τ => exact mem_iInter.1 hx τ.dom.ncard (Or.inr ⟨hxs, τ, rfl, le_rfl⟩)
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hc n).isOpen_compl

/-- For infinite `P` the modified Bing space is perfectly normal. -/
instance : PerfectlyNormalSpace (BingCPR P) where
  closed_gdelta := fun {_} _ ↦ isGδ_set _

/-- For infinite `P`, the modified Bing space is a test space for Morita's conjecture M(b): its
product with every metrizable space is normal. -/
theorem normalSpace_prod_metrizable (M : Type*) [TopologicalSpace M] [MetrizableSpace M] :
    NormalSpace (BingCPR P × M) :=
  normalSpace_prod_of_perfectlyNormal_of_metrizable (BingCPR P) M

end Infinite

end BingCPR

end TopologyByExample.Morita

end
end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.Morita.LemmaG
section _Consolidated_012

/-!
# A criterion for non-normality of products with Bing's Example H

Let `X` be a `T₁` space, `x₀ ∈ X`, `κ` a regular uncountable cardinal, `P` a set of size at least
`κ`, and `W h` (`h ∈ P`) open neighbourhoods of `x₀`. Suppose condition (G) holds: for every
`P' ⊆ P` of size at least `κ` and every choice of neighbourhoods `G f` of `x₀` (`f ∈ P'`), there
are a point `x` and a label `h ∈ P'` with `x ∉ W h` such that `x ∈ G f` for infinitely many
`f ∈ P'`. Then `X × BingH P` is not normal.

The proof separates the closed sets `C = ⋃ h, (X \ W h) × {point h}` and
`D = {x₀} × {point h | h ∈ P}`. Given an open set `O ⊇ D`, choose boxes
`G f ×ˢ spike (point f) (r f) (n f) ⊆ O`. A Δ-system argument and a pigeonhole on the finitely
many membership patterns over the root give `P'` of size at least `κ` on which the finite sets
`r f` form a Δ-system with root `R` and all labels lie in the same members of `R`. Condition (G)
then yields a point `(x, point h)` of `C` in the closure of `O`, by the intersection property of
Bing's Example H.

We also prove the Δ-system lemma for families of finite sets indexed by a set of size at least a
regular uncountable cardinal `κ`. Its proof is adapted from the library's uncountable version in
`TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace` (written by Gemini (Google's AI
model) under the direction of David R. MacIver), replacing countability by the bound `κ`.

## Main results

* `TopologyByExample.Morita.exists_deltaSystem`: the Δ-system lemma at a regular uncountable
  cardinal.
* `TopologyByExample.Morita.not_normalSpace_prod_bingH`: the criterion (Lemma G).

## References

The argument follows the method of K. Chiba (her 1985 thesis, read for its arguments on products
with Bing-type spaces), adapted to the present setting; the formulation of condition (G) is our
reconstruction, not claimed to be new. This file is infrastructure for the proof of Morita's
conjecture M(b) (catalogue problem TBE-OP-0042) in
`TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.Morita

/-- Pigeonhole at a regular cardinal: a map into a type of size less than `κ` has a fibre meeting
a set of size at least `κ` in at least `κ` points. -/
theorem exists_fiber_card_le {α β : Type} {κ : Cardinal.{0}} (hκ : κ.IsRegular) {S : Set α}
    (hS : κ ≤ #S) (φ : α → β) (hβ : #β < κ) : ∃ b, κ ≤ #(↥(S ∩ φ ⁻¹' {b})) := by
  obtain ⟨b, hb⟩ := infinite_pigeonhole_card (fun x : S ↦ φ x) κ hS hκ.aleph0_le
    (by rwa [hκ.cof_ord])
  refine ⟨b, hb.trans (mk_le_of_injective
    (f := fun x ↦ ⟨x.val.val, x.val.property, x.property⟩) ?_)⟩
  intro a b h
  exact Subtype.ext (Subtype.ext (congrArg Subtype.val h :))

/-- The Δ-system lemma for families of `k`-element sets indexed by a set of size at least a
regular cardinal `κ`. -/
theorem exists_deltaSystem_of_card_eq {α ι : Type} [DecidableEq ι] {κ : Cardinal.{0}}
    (hκ : κ.IsRegular) :
    ∀ (k : ℕ) (S : Set α) (F : α → Finset ι), κ ≤ #S → (∀ a ∈ S, (F a).card = k) →
      ∃ T ⊆ S, κ ≤ #T ∧ ∃ R : Finset ι, (∀ a ∈ T, R ⊆ F a) ∧
        T.Pairwise fun a b ↦ Disjoint (F a \ R) (F b \ R) := by
  intro k
  induction k with
  | zero =>
    intro S F hS hcard
    refine ⟨S, Subset.rfl, hS, ∅, fun _ _ ↦ Finset.empty_subset _, fun a ha b hb _ ↦ ?_⟩
    change Disjoint (F a \ ∅) (F b \ ∅)
    rw [Finset.card_eq_zero.1 (hcard a ha), Finset.empty_sdiff]
    exact Finset.disjoint_empty_left _
  | succ k ih =>
    intro S F hS hcard
    by_cases hex : ∃ i : ι, κ ≤ #({a ∈ S | i ∈ F a} : Set α)
    · obtain ⟨i, hi⟩ := hex
      let S' : Set α := {a ∈ S | i ∈ F a}
      let F' : α → Finset ι := fun a ↦ (F a).erase i
      have hcard' : ∀ a ∈ S', (F' a).card = k := by
        intro a ha
        change ((F a).erase i).card = k
        rw [Finset.card_erase_of_mem ha.2, hcard a ha.1]
        rfl
      obtain ⟨T, hTS', hTκ, R', hR'sub, hdisj⟩ := ih S' F' hi hcard'
      refine ⟨T, hTS'.trans (fun _ h ↦ h.1), hTκ, insert i R', fun a ha ↦ ?_, ?_⟩
      · refine Finset.insert_subset (hTS' ha).2 ?_
        exact (hR'sub a ha).trans (Finset.erase_subset i (F a))
      · intro a ha b hb hab
        have hsub : ∀ c, F c \ insert i R' ⊆ F' c \ R' := by
          intro c x hx
          rw [Finset.mem_sdiff, Finset.mem_insert, not_or] at hx
          exact Finset.mem_sdiff.2 ⟨Finset.mem_erase.2 ⟨hx.2.1, hx.1⟩, hx.2.2⟩
        exact (hdisj ha hb hab).mono (hsub a) (hsub b)
    · push Not at hex
      let Good : Set (Set α) :=
        {T : Set α | T ⊆ S ∧ T.Pairwise fun a b ↦ Disjoint (F a) (F b)}
      have hchain : ∀ c ⊆ Good, IsChain (· ⊆ ·) c →
          ∃ ub ∈ Good, ∀ T ∈ c, T ⊆ ub := by
        intro c hc hch
        refine ⟨⋃₀ c, ⟨sUnion_subset fun T hT ↦ (hc hT).1, ?_⟩,
          fun T hT ↦ subset_sUnion_of_mem hT⟩
        intro a ha b hb hab
        obtain ⟨T₁, hT₁c, haT₁⟩ := mem_sUnion.1 ha
        obtain ⟨T₂, hT₂c, hbT₂⟩ := mem_sUnion.1 hb
        rcases hch.total hT₁c hT₂c with h12 | h21
        · exact (hc hT₂c).2 (h12 haT₁) hbT₂ hab
        · exact (hc hT₁c).2 haT₁ (h21 hbT₂) hab
      obtain ⟨T, hTmax⟩ := zorn_subset Good hchain
      refine ⟨T, hTmax.prop.1, ?_, ∅, fun _ _ ↦ Finset.empty_subset _, ?_⟩
      · by_contra hlt
        push Not at hlt
        let U : Set α := ⋃ a ∈ T, ⋃ i ∈ (F a : Set ι), {b ∈ S | i ∈ F b}
        have hUκ : #U < κ := by
          refine (card_biUnion_lt_iff_forall_of_isRegular hκ hlt).2 fun a _ ↦ ?_
          refine (card_biUnion_lt_iff_forall_of_isRegular hκ ?_).2 fun i _ ↦ hex i
          exact (lt_aleph0_of_finite _).trans_le hκ.aleph0_le
        have hnsub : ¬(S ⊆ U) := fun hsub ↦
          (hUκ.trans_le hS).not_ge (mk_le_mk_of_subset hsub)
        rw [not_subset] at hnsub
        obtain ⟨c, hcS, hcU⟩ := hnsub
        have hcdisj : ∀ a ∈ T, Disjoint (F c) (F a) := by
          intro a haT
          rw [Finset.disjoint_left]
          intro i hic hia
          exact hcU (mem_iUnion₂.2 ⟨a, haT, mem_iUnion₂.2 ⟨i, hia, hcS, hic⟩⟩)
        have hins : insert c T ∈ Good := by
          refine ⟨insert_subset hcS hTmax.prop.1, ?_⟩
          intro a ha b hb hab
          rcases mem_insert_iff.1 ha with rfl | haT <;>
            rcases mem_insert_iff.1 hb with rfl | hbT
          · exact False.elim (hab rfl)
          · exact hcdisj b hbT
          · exact (hcdisj a haT).symm
          · exact hTmax.prop.2 haT hbT hab
        have hcT : c ∈ T := (hTmax.eq_of_subset hins (subset_insert c T)) ▸ mem_insert c T
        have hne : (F c).Nonempty :=
          Finset.card_pos.1 (by rw [hcard c hcS]; exact Nat.succ_pos k)
        obtain ⟨i, hi⟩ := hne
        exact hcU (mem_iUnion₂.2 ⟨c, hcT, mem_iUnion₂.2 ⟨i, hi, hcS, hi⟩⟩)
      · intro a ha b hb hab
        simpa only [Finset.sdiff_empty] using hTmax.prop.2 ha hb hab

/-- **Δ-system lemma** at a regular uncountable cardinal `κ`: a family of finite sets indexed by
a set of size at least `κ` has a subfamily, indexed by a set of size at least `κ`, whose members
pairwise meet exactly in a common finite root. -/
theorem exists_deltaSystem {α ι : Type} [DecidableEq ι] {κ : Cardinal.{0}}
    (hκ : κ.IsRegular) (hκ₁ : ℵ₀ < κ) {S : Set α} (hS : κ ≤ #S) (F : α → Finset ι) :
    ∃ T ⊆ S, κ ≤ #T ∧ ∃ R : Finset ι, (∀ a ∈ T, R ⊆ F a) ∧
      T.Pairwise fun a b ↦ Disjoint (F a \ R) (F b \ R) := by
  obtain ⟨k, hk⟩ := exists_fiber_card_le hκ hS (fun a ↦ (F a).card) (by rwa [mk_nat])
  obtain ⟨T, hT, hTκ, R, hR⟩ :=
    exists_deltaSystem_of_card_eq hκ k _ F hk fun a ha ↦ ha.2
  exact ⟨T, hT.trans inter_subset_left, hTκ, R, hR⟩

/-- **Lemma G.** Let `X` be `T₁`, `x₀ ∈ X`, `κ` regular uncountable and `W h` (`h ∈ P`) open
neighbourhoods of `x₀`, with `P` of size at least `κ`. If for every `P' ⊆ P` of size at least `κ`
and every choice of neighbourhoods `G f` of `x₀` (`f ∈ P'`) some point `x` lies outside some
`W h` (`h ∈ P'`) and inside infinitely many of the `G f` (`f ∈ P'`), then `X × BingH P` is not
normal. -/
theorem not_normalSpace_prod_bingH {X P : Type} [TopologicalSpace X] [T1Space X]
    {κ : Cardinal.{0}} (hκ : κ.IsRegular) (hκ₁ : ℵ₀ < κ) (hP : κ ≤ #P)
    (x₀ : X) (W : P → Set X) (hWo : ∀ h, IsOpen (W h)) (hWx : ∀ h, x₀ ∈ W h)
    (hG : ∀ P' : Set P, κ ≤ #P' → ∀ G : P → Set X, (∀ f ∈ P', G f ∈ 𝓝 x₀) →
      ∃ x, ∃ h ∈ P', x ∉ W h ∧ {f ∈ P' | x ∈ G f}.Infinite) :
    ¬ NormalSpace (X × BingH P) := by
  classical
  intro hN
  let C : Set (X × BingH P) := {z | ∃ h, z.1 ∉ W h ∧ z.2 = BingH.point h}
  let D : Set (X × BingH P) := {x₀} ×ˢ range BingH.point
  have hD : IsClosed D := isClosed_singleton.prod BingH.isClosed_principals
  have hC : IsClosed C := by
    refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun ⟨z1, z2⟩ hz ↦ ?_)
    by_cases hzp : z2 ∈ range BingH.point
    · obtain ⟨h, rfl⟩ := hzp
      have hzW : z1 ∈ W h := by
        by_contra hn
        exact hz ⟨h, hn, rfl⟩
      refine mem_of_superset (prod_mem_nhds ((hWo h).mem_nhds hzW)
        ((BingH.isOpen_spike h ∅ 0).mem_nhds (mem_union_left _ rfl))) ?_
      rintro w ⟨hw1, hw2⟩ ⟨h', hh'1, hh'2⟩
      rw [hh'2, BingH.point_mem_spike_iff] at hw2
      rw [BingH.point_injective hw2] at hh'1
      exact hh'1 hw1
    · refine mem_of_superset (prod_mem_nhds univ_mem
        ((BingH.isOpen_singleton_of_not_principal hzp).mem_nhds rfl)) ?_
      rintro w ⟨-, hw2⟩ ⟨h', -, hh'2⟩
      exact hzp ⟨h', hh'2.symm.trans hw2⟩
  have hCD : Disjoint C D := by
    refine disjoint_left.2 ?_
    rintro z ⟨h, hzW, -⟩ ⟨hz1, -⟩
    exact hzW (hz1 ▸ hWx h)
  obtain ⟨U, O, hU, hO, hCU, hDO, hUO⟩ := normal_separation hC hD hCD
  have key : ∀ f : P, ∃ G ∈ 𝓝 x₀, ∃ a : Finset (Set P) × ℕ,
      G ×ˢ BingH.spike (BingH.point f) a.1 a.2 ⊆ O := by
    intro f
    have hmem : O ∈ 𝓝 (x₀, BingH.point f) :=
      hO.mem_nhds (hDO ⟨rfl, mem_range_self f⟩)
    obtain ⟨⟨G, a⟩, ⟨hG0, -⟩, hsub⟩ :=
      ((𝓝 x₀).basis_sets.prod_nhds (BingH.nhds_point f)).mem_iff.1 hmem
    exact ⟨G, hG0, a, hsub⟩
  choose G hGx a hsub using key
  obtain ⟨T, -, hTκ, R, -, hTdisj⟩ :=
    exists_deltaSystem hκ hκ₁ (S := univ) (by rwa [mk_univ]) (fun f ↦ (a f).1)
  let φ : P → (↥R → Prop) := fun f q ↦ f ∈ (q : Set P)
  obtain ⟨c, hc⟩ := exists_fiber_card_le hκ hTκ φ
    ((lt_aleph0_of_finite _).trans_le hκ.aleph0_le)
  obtain ⟨x, h, ⟨hhT, hhc⟩, hxW, hI⟩ :=
    hG (T ∩ φ ⁻¹' {c}) hc G fun f _ ↦ hGx f
  have hxC : (x, BingH.point h) ∈ C := ⟨h, hxW, rfl⟩
  have hcl : (x, BingH.point h) ∈ closure O := by
    refine (mem_closure_iff_nhds_basis
      ((𝓝 x).basis_sets.prod_nhds (BingH.nhds_point h))).2 ?_
    rintro ⟨A, b⟩ ⟨hA, -⟩
    let B : Set P := {f ∈ T ∩ φ ⁻¹' {c} | ∃ q ∈ b.1, q ∈ (a f).1 ∧ q ∉ R}
    have hsing : ∀ q, ({f ∈ T | q ∈ (a f).1 \ R} : Set P).Subsingleton := by
      rintro q f ⟨hf, hqf⟩ f' ⟨hf', hqf'⟩
      by_contra hne
      exact Finset.disjoint_left.1 (hTdisj hf hf' hne) hqf hqf'
    have hB : B.Finite := by
      refine (b.1.finite_toSet.biUnion fun q _ ↦ (hsing q).finite).subset ?_
      rintro f ⟨⟨hfT, -⟩, q, hq, hqf, hqR⟩
      exact mem_iUnion₂.2 ⟨q, hq, hfT, Finset.mem_sdiff.2 ⟨hqf, hqR⟩⟩
    obtain ⟨f, ⟨⟨hfT, hfc⟩, hxf⟩, hfB⟩ := (hI.sdiff hB).nonempty
    have hagree : ∀ q ∈ b.1, q ∈ (a f).1 → (h ∈ q ↔ f ∈ q) := by
      intro q hq hqf
      have hqR : q ∈ R := by
        by_contra hqR
        exact hfB ⟨⟨hfT, hfc⟩, q, hq, hqf, hqR⟩
      have he : φ h = φ f := hhc.trans hfc.symm
      exact Iff.of_eq (congrFun he ⟨q, hqR⟩)
    obtain ⟨z, hz1, hz2⟩ := BingH.tail_inter_tail_nonempty b.2 (a f).2 hagree
    exact ⟨(x, z), hsub f ⟨hxf, Or.inr hz2⟩, mem_of_mem_nhds hA, Or.inr hz1⟩
  obtain ⟨w, hwU, hwO⟩ := mem_closure_iff.1 hcl U hU (hCU hxC)
  exact disjoint_left.1 hUO hwU hwO

end TopologyByExample.Morita

end
end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.Morita.Pairs
section _Consolidated_013

/-!
# Products with Bing's Example H and uncountable families of compact pairs

Let `κ` be a regular uncountable cardinal and `P` a label set of size at least `κ`. Suppose that
`X × BingH P` is normal and that `(C p, C' p)` (`p ∈ P`) are pairs of disjoint closed compact
subsets of `X` such that for any two distinct labels `p` and `q`, either `C p` meets `C' q` or
`C q` meets `C' p`. We show that this is impossible (the pairs lemma).

The proof separates the closed sets `⋃ p, C p × {point p}` and `⋃ p, C' p × {point p}` by
disjoint open sets `U₁` and `U₂`. The tube lemma gives a spike neighbourhood `N p` of `point p`
with `C p × N p ⊆ U₁` and `C' p × N p ⊆ U₂`. A Δ-system argument on the finite coordinate sets of
these spikes and a pigeonhole on the membership pattern of the labels over the root give two
distinct labels whose spikes meet, by the intersection property of Bing's Example H. A point of
`C p ∩ C' q` (or of `C q ∩ C' p`) then produces a point of `U₁ ∩ U₂`.

As a consequence, if `Z` is compact and `T₁` and `Z × BingH Omega1` is normal, where `Omega1` is
the initial ordinal of cardinality `ℵ₁` (re-exported from
`TopologyByExample.OpenProblems.Solutions.DowkerAlephTwo.Ordinals`), then every family of open
subsets of `Z` has a countable subfamily with the same union (that is, `Z` is hereditarily
Lindelöf). Otherwise a transfinite recursion of length `ω₁` produces points `z α` and open sets
`U α ∋ z α` with `z β ∉ U α` for `α < β`, and the pairs `({z α}, Z \ U α)` contradict the pairs
lemma.

## Main results

* `TopologyByExample.Morita.false_of_normalSpace_prod_bingH_pairs`: the pairs lemma.
* `TopologyByExample.Morita.exists_countable_biUnion_eq_iUnion`: the hereditary Lindelöf
  property of a compact `T₁` space `Z` with `Z × BingH Omega1` normal.

## References

The argument is our own reconstruction of Bing-type product arguments in the style of K. Chiba's
1985 thesis (read for its arguments on products with Bing-type spaces); nothing here is claimed to
be new. This file is used in the proof of Morita's conjecture M(b) (catalogue problem
TBE-OP-0042) in `TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.Morita

/-- The set of points `(x, point p)` with `x ∈ C p`. -/
def labelledUnion {X P : Type} (C : P → Set X) : Set (X × BingH P) :=
  {z | ∃ p, z.2 = BingH.point p ∧ z.1 ∈ C p}

/-- The union `⋃ p, C p × {point p}` is closed when every `C p` is closed. -/
theorem isClosed_labelledUnion {X P : Type} [TopologicalSpace X] {C : P → Set X}
    (hC : ∀ p, IsClosed (C p)) : IsClosed (labelledUnion C) := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun ⟨z1, z2⟩ hz ↦ ?_)
  by_cases hzp : z2 ∈ range BingH.point
  · obtain ⟨h, rfl⟩ := hzp
    have hzC : z1 ∉ C h := fun hn ↦ hz ⟨h, rfl, hn⟩
    refine mem_of_superset (prod_mem_nhds ((hC h).isOpen_compl.mem_nhds hzC)
      ((BingH.isOpen_spike h ∅ 0).mem_nhds (mem_union_left _ rfl))) ?_
    rintro w ⟨hw1, hw2⟩ ⟨h', hh'2, hh'1⟩
    rw [hh'2, BingH.point_mem_spike_iff] at hw2
    rw [BingH.point_injective hw2] at hh'1
    exact hw1 hh'1
  · refine mem_of_superset (prod_mem_nhds univ_mem
      ((BingH.isOpen_singleton_of_not_principal hzp).mem_nhds rfl)) ?_
    rintro w ⟨-, hw2⟩ ⟨h', hh'2, -⟩
    exact hzp ⟨h', hh'2.symm.trans hw2⟩

/-- **Pairs lemma.** Let `κ` be regular uncountable and `P` of size at least `κ`. If
`X × BingH P` is normal, there is no family of pairs `(C p, C' p)` of disjoint closed compact
subsets of `X` such that for distinct `p` and `q`, `C p` meets `C' q` or `C q` meets `C' p`. -/
theorem false_of_normalSpace_prod_bingH_pairs {X P : Type} [TopologicalSpace X]
    {κ : Cardinal.{0}} (hκ : κ.IsRegular) (hκ₁ : ℵ₀ < κ) (hP : κ ≤ #P)
    (hN : NormalSpace (X × BingH P)) (C C' : P → Set X)
    (hCk : ∀ p, IsCompact (C p)) (hCk' : ∀ p, IsCompact (C' p))
    (hCc : ∀ p, IsClosed (C p)) (hCc' : ∀ p, IsClosed (C' p))
    (hd : ∀ p, Disjoint (C p) (C' p))
    (hedge : ∀ p q, p ≠ q → (C p ∩ C' q).Nonempty ∨ (C q ∩ C' p).Nonempty) : False := by
  classical
  have hdisj : Disjoint (labelledUnion C) (labelledUnion C') := by
    refine disjoint_left.2 ?_
    rintro z ⟨p, hp, hpC⟩ ⟨q, hq, hqC⟩
    rw [hp, BingH.point_injective.eq_iff] at hq
    subst hq
    exact disjoint_left.1 (hd p) hpC hqC
  obtain ⟨U₁, U₂, hU₁, hU₂, hCU, hCU', hUU⟩ :=
    normal_separation (isClosed_labelledUnion hCc) (isClosed_labelledUnion hCc') hdisj
  have key : ∀ p : P, ∃ a : Finset (Set P) × ℕ,
      C p ×ˢ BingH.spike (BingH.point p) a.1 a.2 ⊆ U₁ ∧
        C' p ×ˢ BingH.spike (BingH.point p) a.1 a.2 ⊆ U₂ := by
    intro p
    obtain ⟨u, v, -, hv, hsu, hpv, huv⟩ := generalized_tube_lemma (hCk p) isCompact_singleton
      hU₁ (fun z hz ↦ hCU ⟨p, hz.2, hz.1⟩)
    obtain ⟨u', v', -, hv', hsu', hpv', huv'⟩ := generalized_tube_lemma (hCk' p)
      isCompact_singleton hU₂ (fun z hz ↦ hCU' ⟨p, hz.2, hz.1⟩)
    have hmem : v ∩ v' ∈ 𝓝 (BingH.point p) :=
      inter_mem (hv.mem_nhds (hpv rfl)) (hv'.mem_nhds (hpv' rfl))
    obtain ⟨a, -, ha⟩ := (BingH.nhds_point p).mem_iff.1 hmem
    exact ⟨a, fun z hz ↦ huv ⟨hsu hz.1, (ha hz.2).1⟩, fun z hz ↦ huv' ⟨hsu' hz.1, (ha hz.2).2⟩⟩
  choose a ha₁ ha₂ using key
  obtain ⟨T, -, hTκ, R, -, hTdisj⟩ :=
    exists_deltaSystem hκ hκ₁ (S := univ) (by rwa [mk_univ]) (fun f ↦ (a f).1)
  let φ : P → (↥R → Prop) := fun f q ↦ f ∈ (q : Set P)
  obtain ⟨c, hc⟩ := exists_fiber_card_le hκ hTκ φ
    ((lt_aleph0_of_finite _).trans_le hκ.aleph0_le)
  have hone : 1 < #(↥(T ∩ φ ⁻¹' {c})) :=
    (one_lt_aleph0.trans hκ₁).trans_le hc
  obtain ⟨⟨f, hfT, hfc⟩, ⟨g, hgT, hgc⟩, hne⟩ := (one_lt_iff_nontrivial.1 hone).exists_pair_ne
  have hfg : f ≠ g := fun h ↦ hne (Subtype.ext h)
  have hagree : ∀ q ∈ (a f).1, q ∈ (a g).1 → (f ∈ q ↔ g ∈ q) := by
    intro q hqf hqg
    have hqR : q ∈ R := by
      by_contra hqR
      exact Finset.disjoint_left.1 (hTdisj hfT hgT hfg) (Finset.mem_sdiff.2 ⟨hqf, hqR⟩)
        (Finset.mem_sdiff.2 ⟨hqg, hqR⟩)
    have he : φ f = φ g := hfc.trans hgc.symm
    exact Iff.of_eq (congrFun he ⟨q, hqR⟩)
  obtain ⟨z, hzf, hzg⟩ := BingH.tail_inter_tail_nonempty (a f).2 (a g).2 hagree
  rcases hedge f g hfg with ⟨x, hx, hx'⟩ | ⟨x, hx, hx'⟩
  · exact disjoint_left.1 hUU (ha₁ f (show (x, z) ∈ _ from ⟨hx, Or.inr hzf⟩))
      (ha₂ g (show (x, z) ∈ _ from ⟨hx', Or.inr hzg⟩))
  · exact disjoint_left.1 hUU (ha₁ g (show (x, z) ∈ _ from ⟨hx, Or.inr hzg⟩))
      (ha₂ f (show (x, z) ∈ _ from ⟨hx', Or.inr hzf⟩))

export DowkerAlephTwo (Omega1 mk_omega1 countable_Iio_omega1)

/-- **Hereditary Lindelöf property.** If `Z` is compact and `T₁` and `Z × BingH Omega1` is
normal, every family of open subsets of `Z` has a countable subfamily with the same union. -/
theorem exists_countable_biUnion_eq_iUnion {Z : Type} [TopologicalSpace Z] [CompactSpace Z]
    [T1Space Z] (hN : NormalSpace (Z × BingH Omega1)) {ι : Type} (U : ι → Set Z)
    (hU : ∀ i, IsOpen (U i)) : ∃ s : Set ι, s.Countable ∧ ⋃ i ∈ s, U i = ⋃ i, U i := by
  classical
  by_contra hcon
  push Not at hcon
  have hgap : ∀ s : Set ι, s.Countable → ∃ i, ∃ z ∈ U i, ∀ j ∈ s, z ∉ U j := by
    intro s hs
    have hsub : (⋃ i ∈ s, U i) ⊆ ⋃ i, U i := iUnion₂_subset fun i _ ↦ subset_iUnion U i
    obtain ⟨z, hz, hzs⟩ := exists_of_ssubset (hsub.ssubset_of_ne (hcon s hs))
    obtain ⟨i, hi⟩ := mem_iUnion.1 hz
    exact ⟨i, z, hi, fun j hj hzj ↦ hzs (mem_biUnion hj hzj)⟩
  obtain ⟨i₀, z₀, -⟩ := hgap ∅ countable_empty
  let Good (α : Omega1) (rec : ∀ β, β < α → ι × Z) (p : ι × Z) : Prop :=
    p.2 ∈ U p.1 ∧ ∀ β (hβ : β < α), p.2 ∉ U (rec β hβ).1
  let step (α : Omega1) (rec : ∀ β, β < α → ι × Z) : ι × Z :=
    if h : ∃ p, Good α rec p then h.choose else (i₀, z₀)
  let g : Omega1 → ι × Z := wellFounded_lt.fix step
  have hg : ∀ α, Good α (fun β _ ↦ g β) (g α) := by
    intro α
    have hex : ∃ p, Good α (fun β _ ↦ g β) p := by
      obtain ⟨i, z, hz, hzs⟩ := hgap ((fun β ↦ (g β).1) '' Iio α)
        ((countable_Iio_omega1 α).image _)
      exact ⟨(i, z), hz, fun β hβ ↦ hzs _ ⟨β, hβ, rfl⟩⟩
    have he : g α = step α (fun β _ ↦ g β) := wellFounded_lt.fix_eq step α
    rw [he]
    simp only [step, hex, ↓reduceDIte]
    exact hex.choose_spec
  refine false_of_normalSpace_prod_bingH_pairs isRegular_aleph_one aleph0_lt_aleph_one
    mk_omega1.ge hN (fun α ↦ {(g α).2}) (fun α ↦ (U (g α).1)ᶜ)
    (fun _ ↦ isCompact_singleton) (fun α ↦ (hU _).isClosed_compl.isCompact)
    (fun _ ↦ isClosed_singleton) (fun α ↦ (hU _).isClosed_compl)
    (fun α ↦ disjoint_singleton_left.2 fun h ↦ h (hg α).1) fun α β hαβ ↦ ?_
  rcases hαβ.lt_or_gt with h | h
  · exact Or.inr ⟨(g β).2, rfl, (hg β).2 α h⟩
  · exact Or.inl ⟨(g α).2, rfl, (hg α).2 β h⟩

end TopologyByExample.Morita

end
end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.Prop1Facts
section _Consolidated_014

/-!
# Chiba–Przymusiński–Rudin, Proposition 1: the separation and the sets `V_σ`

This file carries out the first steps of the proof of Proposition 1 of K. Chiba,
T. C. Przymusiński and M. E. Rudin, *Normality of product spaces and Morita's conjectures*,
Topology Appl. 22 (1986), 19–32.

Let `Y` be a `T₁` space, let `P` be the type of pairs `(x, U)` with `U` open and `x ∈ U`, and let
`H = BingCPR P` be the modified Bing space over `P`. Assume `Y × H` is normal. The two sets
`K₀ = {(x, f_(x,U))}` and `K₁ = ⋃ (Y ∖ U) × {f_(x,U)}` are closed and disjoint, so there is an
open `V ⊇ K₀` whose closure misses `K₁`. From `V` we define, for `y ∈ Y` and a finite partial
function `σ`,

* `Γ_y`: the partial functions `γ` with `{y} × B_γ` disjoint from the closure of `V`;
* `V'_σ`: the points `y` such that `σ` is incompatible with every member of `Γ_y`;
* `V_σ`: the interior of `V'_σ`;
* `σ ∈ Σ_y`: `y ∈ V_σ` and `y ∉ V_τ` for every proper restriction `τ` of `σ`.

The main result here is the paper's Fact (3): for every `x ∈ U` with `U` open there is
`σ_(x,U) ∈ Σ_x` with `x ∈ V_σ` and the closure of `V'_σ` contained in `U`; we also record that
`σ_(x,U)` is a restriction of `f_(x,U)`, which the paper's argument uses. We also prove the order
facts about finite partial functions used later: extension is antisymmetric, and a finite partial
function has finitely many restrictions.

This part follows the paper's proof. The closedness of `K₀` and `K₁`, the monotonicity of `V_σ`,
the restriction property (c) of Fact (3) and the order facts are details supplied by us; nothing
here is claimed to be new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Morita.Prop1Facts

open BingCPR

/-! ### Finite partial functions -/

section Sig

variable {P : Type}

/-- The empty partial function. -/
def emptySig : Sig P := ⟨fun _ ↦ none, by simp⟩

/-- Extension of finite partial functions is antisymmetric. -/
theorem sig_le_antisymm {σ τ : Sig P} (h₁ : σ ≤ τ) (h₂ : τ ≤ σ) : σ = τ := by
  ext A : 2
  cases hσ : σ.toFun A with
  | none =>
    cases hτ : τ.toFun A with
    | none => rfl
    | some b => rw [h₂ A b hτ] at hσ; cases hσ
  | some b => exact (h₁ A b hσ).symm

/-- Strict extension is extension by a different partial function. -/
theorem sig_lt_iff {σ τ : Sig P} : τ < σ ↔ τ ≤ σ ∧ τ ≠ σ := by
  rw [lt_iff_le_not_ge]
  exact ⟨fun h ↦ ⟨h.1, fun he ↦ h.2 (he ▸ le_rfl)⟩,
    fun h ↦ ⟨h.1, fun h' ↦ h.2 (sig_le_antisymm h.1 h')⟩⟩

/-- A set of partial functions whose domains lie in a fixed finite set is finite. -/
theorem finite_of_dom_subset {s : Set (Sig P)} (d : Finset (Set P))
    (h : ∀ σ ∈ s, ∀ A, σ.toFun A ≠ none → A ∈ d) : s.Finite := by
  have : Finite s := Finite.of_injective (fun σ : s ↦ fun A : d ↦ σ.val.toFun A) (by
    rintro ⟨σ, hσ⟩ ⟨τ, hτ⟩ he
    apply Subtype.ext
    ext A : 2
    by_cases hA : A ∈ d
    · exact congrFun he ⟨A, hA⟩
    · rw [not_ne_iff.1 (mt (h σ hσ A) hA), not_ne_iff.1 (mt (h τ hτ A) hA)])
  exact Set.toFinite s

/-- A finite partial function has finitely many restrictions. -/
theorem finite_le (σ : Sig P) : {τ | τ ≤ σ}.Finite := by
  refine finite_of_dom_subset σ.domFinset fun τ hτ A hA ↦ ?_
  obtain ⟨b, hb⟩ := Option.ne_none_iff_exists'.1 hA
  exact Sig.mem_domFinset_of_eq_some (hτ A b hb)

/-- Finitely many partial functions have a given domain. -/
theorem finite_domFinset_eq (d : Finset (Set P)) : {σ : Sig P | σ.domFinset = d}.Finite :=
  finite_of_dom_subset d fun σ hσ _ hA ↦ (show σ.domFinset = d from hσ) ▸
    Sig.mem_domFinset.2 hA

open Classical in
/-- The restriction of `σ` to its domain minus the coordinate `A`. -/
def sigErase (σ : Sig P) (A : Set P) : Sig P where
  toFun B := if B = A then none else σ.toFun B
  finite_dom := σ.finite_dom.subset fun B hB ↦ by
    by_cases h : B = A
    · simp [h] at hB
    · simpa [h] using hB

/-- The value of `sigErase σ A` off `A`. -/
theorem sigErase_toFun_of_ne {σ : Sig P} {A B : Set P} (h : B ≠ A) :
    (sigErase σ A).toFun B = σ.toFun B := by
  simp [sigErase, h]

/-- Erasing a coordinate of the domain gives a strict restriction. -/
theorem sigErase_lt {σ : Sig P} {A : Set P} (hA : σ.toFun A ≠ none) : sigErase σ A < σ := by
  refine lt_iff_le_not_ge.2 ⟨fun B b hb ↦ ?_, fun h ↦ ?_⟩
  · by_cases h : B = A
    · simp [sigErase, h] at hb
    · rwa [sigErase_toFun_of_ne h] at hb
  · obtain ⟨b, hb⟩ := Option.ne_none_iff_exists'.1 hA
    have := h A b hb
    simp [sigErase] at this

/-- A restriction of a partial function compatible with `γ` is compatible with `γ`. -/
theorem compatible_of_le {τ σ γ : Sig P} (h : τ ≤ σ) (hc : σ.Compatible γ) : τ.Compatible γ :=
  fun A b c hb hc' ↦ hc A b c (h A b hb) hc'

end Sig

/-! ### The sets `Γ_y`, `V'_σ`, `V_σ` and `Σ_y` -/

section Sets

variable {Y P : Type} [TopologicalSpace Y] (V : Set (Y × BingCPR P))

/-- `Γ_y`: the partial functions `γ` such that `{y} × B_γ` misses the closure of `V`. -/
def gammaSet (y : Y) : Set (Sig P) := {γ | ∀ h ∈ basic γ, (y, h) ∉ closure V}

/-- `V'_σ`: the points `y` such that `σ` is incompatible with every member of `Γ_y`. -/
def preV (σ : Sig P) : Set Y := {y | ∀ γ ∈ gammaSet V y, ¬ σ.Compatible γ}

/-- `V_σ`: the interior of `V'_σ`. -/
def intV (σ : Sig P) : Set Y := interior (preV V σ)

/-- `σ ∈ Σ_y`: `y ∈ V_σ` and `y ∉ V_τ` for every proper restriction `τ` of `σ`. -/
def MinAt (y : Y) (σ : Sig P) : Prop := y ∈ intV V σ ∧ ∀ τ < σ, y ∉ intV V τ

/-- Each `V_σ` is open. -/
theorem isOpen_intV (σ : Sig P) : IsOpen (intV V σ) := isOpen_interior

/-- `V_σ ⊆ V'_σ`. -/
theorem intV_subset_preV (σ : Sig P) : intV V σ ⊆ preV V σ := interior_subset

/-- `V'_σ` grows when `σ` is extended. -/
theorem preV_mono {τ σ : Sig P} (h : τ ≤ σ) : preV V τ ⊆ preV V σ :=
  fun _ hy γ hγ hc ↦ hy γ hγ (compatible_of_le h hc)

/-- `V_σ` grows when `σ` is extended. -/
theorem intV_mono {τ σ : Sig P} (h : τ ≤ σ) : intV V τ ⊆ intV V σ :=
  interior_mono (preV_mono V h)

end Sets

/-! ### The separation `K₀`, `K₁` -/

/-- The point–open-set pairs `(x, U)` of `Y`, with `U` open and `x ∈ U`. -/
abbrev Pair (Y : Type) [TopologicalSpace Y] : Type := {q : Y × Set Y // q.1 ∈ q.2 ∧ IsOpen q.2}

variable {Y : Type} [TopologicalSpace Y]

/-- The pair of `x ∈ U` with `U` open. -/
def pair {x : Y} {U : Set Y} (hx : x ∈ U) (hU : IsOpen U) : Pair Y := ⟨(x, U), hx, hU⟩

/-- `K₀ = {(x, f_(x,U))}`. -/
def K0 (Y : Type) [TopologicalSpace Y] : Set (Y × BingCPR (Pair Y)) :=
  {z | ∃ q : Pair Y, z = (q.val.1, point q)}

/-- `K₁ = ⋃ (Y ∖ U) × {f_(x,U)}`. -/
def K1 (Y : Type) [TopologicalSpace Y] : Set (Y × BingCPR (Pair Y)) :=
  {z | ∃ q : Pair Y, z.2 = point q ∧ z.1 ∉ q.val.2}

/-- A subset of `Y × H` lying over the labels is closed when each of its fibres over a label is
closed. -/
theorem isClosed_of_fiber {P : Type} {S : Set (Y × BingCPR P)}
    (hS : ∀ z ∈ S, z.2 ∈ range point) (hf : ∀ p, IsClosed {y | (y, point p) ∈ S}) :
    IsClosed S := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  rintro ⟨y, h⟩ hyh
  cases h with
  | fin τ =>
    refine ⟨univ ×ˢ {fin τ}, ?_, isOpen_univ.prod (isOpen_singleton_fin τ), ⟨trivial, rfl⟩⟩
    rintro ⟨y', h'⟩ ⟨-, hh'⟩ hS'
    obtain ⟨q, hq⟩ := hS _ hS'
    rw [mem_singleton_iff.1 hh'] at hq
    cases hq
  | point p =>
    refine ⟨{y | (y, point p) ∈ S}ᶜ ×ˢ basic (restrict p { {p} }), ?_,
      (hf p).isOpen_compl.prod (isOpen_basic _), ⟨hyh, point_mem_basic_restrict_self _ _⟩⟩
    rintro ⟨y', h'⟩ ⟨hy', hh'⟩ hS'
    obtain ⟨q, hq⟩ := hS _ hS'
    simp only at hq
    subst hq
    rw [point_mem_basic_restrict_singleton.1 hh'] at hS'
    exact hy' hS'

/-- `K₀` is closed. -/
theorem isClosed_K0 [T1Space Y] : IsClosed (K0 Y) := by
  refine isClosed_of_fiber (fun z ⟨q, hq⟩ ↦ ⟨q, by rw [hq]⟩) fun p ↦ ?_
  convert isClosed_singleton (x := p.val.1) using 1
  ext y
  change (∃ q : Pair Y, (y, point p) = (q.val.1, point q)) ↔ y = p.val.1
  constructor
  · rintro ⟨q, hq⟩
    obtain ⟨rfl, hq₂⟩ := Prod.mk.inj hq
    rw [point_injective hq₂]
  · rintro rfl
    exact ⟨p, rfl⟩

/-- `K₁` is closed. -/
theorem isClosed_K1 : IsClosed (K1 Y) := by
  refine isClosed_of_fiber (fun z ⟨q, hq, _⟩ ↦ ⟨q, hq.symm⟩) fun p ↦ ?_
  convert p.property.2.isClosed_compl using 1
  ext y
  simp only [K1, mem_compl_iff]
  constructor
  · rintro ⟨q, hq, hy⟩
    rwa [point_injective hq]
  · exact fun hy ↦ ⟨p, rfl, hy⟩

/-- `K₀` and `K₁` are disjoint. -/
theorem disjoint_K0_K1 : Disjoint (K0 Y) (K1 Y) := by
  refine disjoint_left.2 ?_
  rintro _ ⟨q, rfl⟩ ⟨q', hq', hy⟩
  obtain rfl : q = q' := point_injective hq'
  exact hy q.property.1

/-- If `Y × H` is normal, some open `V ⊇ K₀` has closure disjoint from `K₁`. -/
theorem exists_open_sep [T1Space Y] (hN : NormalSpace (Y × BingCPR (Pair Y))) :
    ∃ V : Set (Y × BingCPR (Pair Y)), IsOpen V ∧ K0 Y ⊆ V ∧ Disjoint (closure V) (K1 Y) := by
  obtain ⟨V, hV, hKV, hcl⟩ := normal_exists_closure_subset (isClosed_K0 (Y := Y))
    isClosed_K1.isOpen_compl (subset_compl_iff_disjoint_right.2 disjoint_K0_K1)
  exact ⟨V, hV, hKV, subset_compl_iff_disjoint_right.1 hcl⟩

/-- A neighbourhood of `(y, f_p)` in `Y × H` contains a product of an open neighbourhood of `y`
and a basic set containing `f_p`. -/
theorem exists_prod_subset {P : Type} {O : Set (Y × BingCPR P)} {y : Y} {p : P}
    (hO : O ∈ 𝓝 (y, point p)) :
    ∃ W, IsOpen W ∧ y ∈ W ∧ ∃ σ, point p ∈ basic σ ∧ W ×ˢ basic σ ⊆ O := by
  rw [nhds_prod_eq] at hO
  obtain ⟨⟨W, σ⟩, ⟨⟨hyW, hW⟩, hσ⟩, hsub⟩ :=
    ((nhds_basis_opens y).prod (nhds_point_basis p)).mem_iff.1 hO
  exact ⟨W, hW, hyW, σ, hσ, hsub⟩

/-! ### Fact (3) -/

section Fact3

variable {V : Set (Y × BingCPR (Pair Y))}

/-- **Fact (3)** of CPR Proposition 1. For `x ∈ U` with `U` open there is `σ ∈ Σ_x` with
`closure V'_σ ⊆ U` that is a restriction of `f_(x,U)`. -/
theorem exists_fact3 (hV : IsOpen V) (hK0 : K0 Y ⊆ V) (hK1 : Disjoint (closure V) (K1 Y))
    {x : Y} {U : Set Y} (hx : x ∈ U) (hU : IsOpen U) :
    ∃ σ, MinAt V x σ ∧ closure (preV V σ) ⊆ U ∧ point (pair hx hU) ∈ basic σ := by
  set q := pair hx hU
  obtain ⟨W, hW, hxW, σ, hqσ, hWσ⟩ := exists_prod_subset (hV.mem_nhds (hK0 ⟨q, rfl⟩))
  have hcl : closure (preV V σ) ⊆ U := by
    have key : ∀ y ∉ U, ∃ W', IsOpen W' ∧ y ∈ W' ∧ Disjoint W' (preV V σ) := by
      intro y hy
      have hnot : (y, point q) ∉ closure V := fun h ↦ disjoint_left.1 hK1 h ⟨q, rfl, hy⟩
      obtain ⟨W', hW', hyW', σ', hqσ', hsub⟩ :=
        exists_prod_subset (isClosed_closure.isOpen_compl.mem_nhds hnot)
      refine ⟨W', hW', hyW', disjoint_left.2 fun z hz hzV ↦ hzV σ' (fun h hh ↦ hsub ⟨hz, hh⟩) ?_⟩
      exact basic_inter_nonempty_iff.1 ⟨point q, hqσ, hqσ'⟩
    intro z hz
    by_contra hzU
    obtain ⟨W', hW', hzW', hd⟩ := key z hzU
    obtain ⟨w, hw₁, hw₂⟩ := mem_closure_iff.1 hz W' hW' hzW'
    exact disjoint_left.1 hd hw₁ hw₂
  have hxσ : x ∈ intV V σ := by
    refine mem_interior.2 ⟨W, fun z hz γ hγ hc ↦ ?_, hW, hxW⟩
    exact hγ _ (fin_union_mem_inter hc).2
      (subset_closure (hWσ ⟨hz, (fin_union_mem_inter hc).1⟩))
  obtain ⟨τ, hτσ, hmin⟩ := ((finite_le σ).inter_of_left {τ | x ∈ intV V τ}).exists_le_minimal
    (mem_inter (le_refl σ) hxσ)
  refine ⟨τ, ⟨hmin.prop.2, fun ρ hρ hxρ ↦ ?_⟩, (closure_mono (preV_mono V hτσ)).trans hcl,
    basic_anti hτσ hqσ⟩
  exact (lt_iff_le_not_ge.1 hρ).2 (hmin.2 ⟨(lt_iff_le_not_ge.1 hρ).1.trans hτσ, hxρ⟩
    (lt_iff_le_not_ge.1 hρ).1)

/-- The properties required of `σ_(x,U)`. -/
def SigSpec (V : Set (Y × BingCPR (Pair Y))) (x : Y) (U : Set Y) (σ : Sig (Pair Y)) : Prop :=
  MinAt V x σ ∧ closure (preV V σ) ⊆ U ∧
    ∀ (hx : x ∈ U) (hU : IsOpen U), point (pair hx hU) ∈ basic σ

open Classical in
/-- The chosen `σ_(x,U)`: a partial function as in Fact (3) when one exists (in particular when
`x ∈ U` and `U` is open), and the empty partial function otherwise. -/
def sig (V : Set (Y × BingCPR (Pair Y))) (x : Y) (U : Set Y) : Sig (Pair Y) :=
  if h : ∃ σ, SigSpec V x U σ then h.choose else emptySig

/-- `σ_(x,U)` satisfies Fact (3) for `x ∈ U` with `U` open. -/
theorem sig_spec (hV : IsOpen V) (hK0 : K0 Y ⊆ V) (hK1 : Disjoint (closure V) (K1 Y))
    {x : Y} {U : Set Y} (hx : x ∈ U) (hU : IsOpen U) : SigSpec V x U (sig V x U) := by
  have h : ∃ σ, SigSpec V x U σ := by
    obtain ⟨σ, h₁, h₂, h₃⟩ := exists_fact3 hV hK0 hK1 hx hU
    exact ⟨σ, h₁, h₂, fun _ _ ↦ h₃⟩
  simp only [sig, h, ↓reduceDIte]
  exact h.choose_spec

/-- Fact (3)(a): `σ_(x,U) ∈ Σ_x`. -/
theorem sig_minAt (hV : IsOpen V) (hK0 : K0 Y ⊆ V) (hK1 : Disjoint (closure V) (K1 Y))
    {x : Y} {U : Set Y} (hx : x ∈ U) (hU : IsOpen U) : MinAt V x (sig V x U) :=
  (sig_spec hV hK0 hK1 hx hU).1

/-- Fact (3)(b): `closure V'_σ ⊆ U` for `σ = σ_(x,U)`. -/
theorem closure_preV_sig_subset (hV : IsOpen V) (hK0 : K0 Y ⊆ V)
    (hK1 : Disjoint (closure V) (K1 Y)) {x : Y} {U : Set Y} (hx : x ∈ U) (hU : IsOpen U) :
    closure (preV V (sig V x U)) ⊆ U :=
  (sig_spec hV hK0 hK1 hx hU).2.1

/-- Fact (3)(b): `closure V_σ ⊆ U` for `σ = σ_(x,U)`. -/
theorem closure_intV_sig_subset (hV : IsOpen V) (hK0 : K0 Y ⊆ V)
    (hK1 : Disjoint (closure V) (K1 Y)) {x : Y} {U : Set Y} (hx : x ∈ U) (hU : IsOpen U) :
    closure (intV V (sig V x U)) ⊆ U :=
  (closure_mono (intV_subset_preV V _)).trans (closure_preV_sig_subset hV hK0 hK1 hx hU)

/-- Fact (3)(c): `σ_(x,U)` is a restriction of `f_(x,U)`. -/
theorem point_mem_basic_sig (hV : IsOpen V) (hK0 : K0 Y ⊆ V)
    (hK1 : Disjoint (closure V) (K1 Y)) {x : Y} {U : Set Y} (hx : x ∈ U) (hU : IsOpen U) :
    point (pair hx hU) ∈ basic (sig V x U) :=
  (sig_spec hV hK0 hK1 hx hU).2.2 hx hU

end Fact3

end TopologyByExample.Morita.Prop1Facts

end
end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.Prop1FactsFour
section _Consolidated_015

/-!
# Chiba–Przymusiński–Rudin, Proposition 1: Fact (4)

We continue the proof of Proposition 1 of K. Chiba, T. C. Przymusiński and M. E. Rudin,
*Normality of product spaces and Morita's conjectures*, Topology Appl. 22 (1986), 19–32, in the
setting of `TopologyByExample.OpenProblems.Solutions.Morita.ChibaPrzymusinskiRudin.Prop1Facts`.

**Fact (4).** Let `n` be a natural number, `y ∈ Y`, and `Q` a set of pairs `(x, U)` with `U` open,
`x ∈ U`, `y ∉ U` and the domain of `σ_(x,U)` of size at most `n`. Then `y` is not in the closure
of the union of the sets `V_σ_(x,U)` over `Q`.

The paper only refers to its earlier proofs (of Lemma 1 and Theorem 3) for Fact (4). The proof
here is ours: assuming `y` is in the closure, choose a finite set `L` of coordinates of maximal
size such that `y` is still in the closure of the union over the pairs whose `σ` is defined on
`L`; pick a class of these pairs on which the values on `L` agree; separate `(y, f_q₀)` from the
closure of `V` by `W × B_γ`; and find a pair `q` in the class whose `σ_q` is compatible with
`γ`, a contradiction. Nothing here is claimed to be new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Morita.Prop1Facts

open BingCPR

variable {Y : Type} [TopologicalSpace Y] {V : Set (Y × BingCPR (Pair Y))}

/-- **Fact (4)** of CPR Proposition 1. -/
theorem fact4 (hV : IsOpen V) (hK0 : K0 Y ⊆ V) (hK1 : Disjoint (closure V) (K1 Y)) (n : ℕ)
    (y : Y) (Q : Set (Y × Set Y))
    (hQ : ∀ q ∈ Q, q.1 ∈ q.2 ∧ IsOpen q.2 ∧ (sig V q.1 q.2).domFinset.card ≤ n ∧ y ∉ q.2) :
    y ∉ closure (⋃ q ∈ Q, intV V (sig V q.1 q.2)) := by
  classical
  intro hy
  set s : Y × Set Y → Sig (Pair Y) := fun q ↦ sig V q.1 q.2 with hs
  let QL (L : Finset (Set (Pair Y))) : Set (Y × Set Y) := {q ∈ Q | L ⊆ (s q).domFinset}
  let Good (L : Finset (Set (Pair Y))) : Prop := y ∈ closure (⋃ q ∈ QL L, intV V (s q))
  have hgood0 : Good ∅ := by
    have hQL : QL ∅ = Q := by ext q; simp [QL]
    simpa only [Good, hQL] using hy
  have hcard : ∀ L, Good L → L.card ≤ n := by
    intro L hL
    obtain ⟨q, hq⟩ : (QL L).Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty] at h
      simp [Good, h] at hL
    exact (Finset.card_le_card hq.2).trans (hQ q hq.1).2.2.1
  obtain ⟨m, hm⟩ : ∃ m, m = Nat.findGreatest (fun k ↦ ∃ L, Good L ∧ L.card = k) n := ⟨_, rfl⟩
  obtain ⟨L, hL, hLm⟩ : ∃ L, Good L ∧ L.card = m :=
    hm ▸ Nat.findGreatest_spec (P := fun k ↦ ∃ L, Good L ∧ L.card = k) (Nat.zero_le n)
      ⟨∅, hgood0, rfl⟩
  have hmax : ∀ a ∉ L, ¬ Good (insert a L) := by
    intro a ha hg
    have h1 := Nat.le_findGreatest (P := fun k ↦ ∃ L, Good L ∧ L.card = k) (hcard _ hg)
      ⟨_, hg, rfl⟩
    rw [Finset.card_insert_of_notMem ha, ← hm] at h1
    omega
  -- Step 2: a class of pairs with the same values on `L`.
  let cls (q : Y × Set Y) : L → Option Bool := fun A ↦ (s q).toFun A
  have hsplit : (⋃ q ∈ QL L, intV V (s q)) =
      ⋃ g : L → Option Bool, ⋃ q ∈ {q ∈ QL L | cls q = g}, intV V (s q) := by
    ext z
    simp only [mem_iUnion]
    constructor
    · rintro ⟨q, hq, hz⟩
      exact ⟨cls q, q, ⟨hq, rfl⟩, hz⟩
    · rintro ⟨g, q, ⟨hq, -⟩, hz⟩
      exact ⟨q, hq, hz⟩
  have hL' : y ∈ closure (⋃ q ∈ QL L, intV V (s q)) := hL
  rw [hsplit, closure_iUnion_of_finite] at hL'
  obtain ⟨g, hg⟩ := mem_iUnion.1 hL'
  set Qs := {q ∈ QL L | cls q = g} with hQs
  obtain ⟨q₀, hq₀⟩ : Qs.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    simp [h] at hg
  obtain ⟨hx₀, hU₀, -, hy₀⟩ := hQ q₀ hq₀.1.1
  set p₀ := pair hx₀ hU₀
  have hp₀ : point p₀ ∈ basic (s q₀) := point_mem_basic_sig hV hK0 hK1 hx₀ hU₀
  have hagree : ∀ q ∈ Qs, ∀ A ∈ L, (s q).toFun A = some (ind p₀ A) := by
    intro q hq A hA
    have he : (s q).toFun A = (s q₀).toFun A :=
      (congrFun hq.2 ⟨A, hA⟩).trans (congrFun hq₀.2 ⟨A, hA⟩).symm
    obtain ⟨b, hb⟩ := Option.ne_none_iff_exists'.1 (Sig.mem_domFinset.1 (hq₀.1.2 hA))
    rw [he, hb, point_mem_basic.1 hp₀ A b hb]
  -- Step 3: separate `(y, f_q₀)` from the closure of `V`.
  have hnot : (y, point p₀) ∉ closure V := fun h ↦ disjoint_left.1 hK1 h ⟨p₀, rfl, hy₀⟩
  obtain ⟨W, hW, hyW, γ, hp₀γ, hsub⟩ :=
    exists_prod_subset (isClosed_closure.isOpen_compl.mem_nhds hnot)
  have hΓ : ∀ z ∈ W, γ ∈ gammaSet V z := fun z hz h hh ↦ hsub ⟨hz, hh⟩
  -- Step 4: discard the pairs whose domain meets `dom γ` outside `L`.
  let K := γ.domFinset
  let Q' := {q ∈ Qs | ∀ a ∈ K, a ∈ (s q).domFinset → a ∈ L}
  have hcover : (⋃ q ∈ Qs, intV V (s q)) ⊆
      (⋃ q ∈ Q', intV V (s q)) ∪ ⋃ a ∈ K \ L, ⋃ q ∈ QL (insert a L), intV V (s q) := by
    intro z hz
    obtain ⟨q, hq, hzq⟩ := mem_iUnion₂.1 hz
    by_cases h : ∀ a ∈ K, a ∈ (s q).domFinset → a ∈ L
    · exact Or.inl (mem_iUnion₂.2 ⟨q, ⟨hq, h⟩, hzq⟩)
    · push Not at h
      obtain ⟨a, haK, hadom, haL⟩ := h
      refine Or.inr (mem_iUnion₂.2 ⟨a, Finset.mem_sdiff.2 ⟨haK, haL⟩, mem_iUnion₂.2 ⟨q, ?_, hzq⟩⟩)
      exact ⟨hq.1.1, Finset.insert_subset_iff.2 ⟨hadom, hq.1.2⟩⟩
  have hy' : y ∈ closure (⋃ q ∈ Q', intV V (s q)) := by
    have := closure_mono hcover hg
    rw [closure_union, Finset.closure_biUnion] at this
    rcases this with h | h
    · exact h
    · obtain ⟨a, ha, h⟩ := mem_iUnion₂.1 h
      exact absurd h (hmax a (Finset.mem_sdiff.1 ha).2)
  obtain ⟨z, hzW, hz⟩ := mem_closure_iff.1 hy' W hW hyW
  obtain ⟨q, hq, hzq⟩ := mem_iUnion₂.1 hz
  -- Step 5: `σ_q` is compatible with `γ`, a contradiction.
  refine intV_subset_preV V _ hzq γ (hΓ z hzW) fun A b c hb hc ↦ ?_
  have hAL : A ∈ L := hq.2 A (Sig.mem_domFinset_of_eq_some hc) (Sig.mem_domFinset_of_eq_some hb)
  rw [hagree q hq.1 A hAL] at hb
  rw [← Option.some_injective _ hb]
  exact point_mem_basic.1 hp₀γ A c hc

end TopologyByExample.Morita.Prop1Facts

end
end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.Morita.ChibaPrzymusinskiRudin.Prop1FactsClaim
section _Consolidated_016

/-!
# Chiba–Przymusiński–Rudin, Proposition 1: the countability Claim

We finish the first part of the proof of Proposition 1 of K. Chiba, T. C. Przymusiński and
M. E. Rudin, *Normality of product spaces and Morita's conjectures*, Topology Appl. 22 (1986),
19–32, in the setting of
`TopologyByExample.OpenProblems.Solutions.Morita.ChibaPrzymusinskiRudin.Prop1Facts`.

Say that `Y` has property `(★)` when for every increasing `ω₁`-sequence `(A_α)` of subsets of `Y`
the closure of the union is contained in the union of the closures.

**Claim.** If `Y` has `(★)`, then for every `y` the set `Σ_y` of minimal `σ` with `y ∈ V_σ` is
countable. This holds for any set `V ⊆ Y × H`.

The proof follows the paper's. If `Σ_y` is uncountable, the Δ-system lemma and a counting
argument give an injective `ω₁`-sequence `σ_α` in `Σ_y` whose domains pairwise meet in a fixed
finite root `R` and whose values on `R` agree, and a member `σ*` of the same family whose domain
is strictly larger than `R`. The sets `A_α` of points `x` with some `γ ∈ Γ_x` agreeing with `σ*`
on `R` whose domain meets the union `E` of the domains only inside `E_α = ⋃_(β<α) dom σ_β`
increase, `y` is in the closure of their union but in the closure of none, contradicting `(★)`.
The handling of the domains in the Δ-system step is our detail; nothing here is claimed to be new.

We then package Facts (3) and (4) and the Claim in `exists_prop1Facts`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Morita.Prop1Facts

open BingCPR

/-- Property `(★)`: for every increasing `ω₁`-sequence of subsets, the closure of the union is
contained in the union of the closures. -/
def Star (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ A : Omega1 → Set Y, Monotone A → closure (⋃ α, A α) ⊆ ⋃ α, closure (A α)

/-- `Omega1` is uncountable. -/
theorem not_countable_omega1 : ¬ Countable Omega1 := by
  rw [← mk_le_aleph0_iff, mk_omega1, not_le]
  exact aleph0_lt_aleph_one

/-- Every countable subset of `Omega1` is bounded above strictly. -/
theorem exists_gt_of_countable {s : Set Omega1} (hs : s.Countable) : ∃ α, ∀ β ∈ s, β < α := by
  have hc : (⋃ β ∈ s, Iic β).Countable := hs.biUnion fun β _ ↦ by
    rw [← insert_Iio]
    exact (countable_Iio_omega1 β).insert β
  obtain ⟨α, hα⟩ : ∃ α, α ∉ ⋃ β ∈ s, Iic β := by
    by_contra h
    push Not at h
    exact not_countable_omega1 (countable_univ_iff.1 (hc.mono fun α _ ↦ h α))
  exact ⟨α, fun β hβ ↦ not_le.1 fun h ↦ hα (mem_biUnion hβ h)⟩

/-- An uncountable set has cardinality at least `ℵ₁`. -/
theorem aleph_one_le_mk_of_not_countable {α : Type} {s : Set α} (hs : ¬ s.Countable) :
    ℵ₁ ≤ #s := by
  rw [← not_lt, lt_aleph_one_iff, le_aleph0_iff_set_countable]
  exact hs

variable {Y P : Type} [TopologicalSpace Y]

/-- **The Claim** of CPR Proposition 1: under `(★)` every `Σ_y` is countable. -/
theorem countable_minAt (V : Set (Y × BingCPR P)) (hstar : Star Y) (y : Y) :
    {σ | MinAt V y σ}.Countable := by
  classical
  by_contra hS
  -- Step 0: a Δ-system with constant values on its root.
  obtain ⟨T, hTS, hTκ, R, hRT, hTdisj⟩ := Morita.exists_deltaSystem isRegular_aleph_one
    aleph0_lt_aleph_one (aleph_one_le_mk_of_not_countable hS) (fun σ : Sig P ↦ σ.domFinset)
  have hTunc : ¬ T.Countable := by
    rw [← le_aleph0_iff_set_countable, ← lt_aleph_one_iff, not_lt]
    exact hTκ
  obtain ⟨g, hg⟩ : ∃ g : R → Option Bool, ¬ {σ ∈ T | ∀ A : R, σ.toFun A = g A}.Countable := by
    by_contra h
    push Not at h
    refine hTunc ((countable_iUnion h).mono fun σ hσ ↦ ?_)
    exact mem_iUnion.2 ⟨fun A ↦ σ.toFun A, hσ, fun _ ↦ rfl⟩
  set T₂ := {σ ∈ T | ∀ A : R, σ.toFun A = g A} with hT₂
  obtain ⟨σs, hσsT₂, hσsR⟩ : ∃ σ ∈ T₂, σ.domFinset ≠ R := by
    by_contra h
    push Not at h
    exact hg ((finite_domFinset_eq R).countable.mono fun σ hσ ↦ h σ hσ)
  obtain ⟨e⟩ : Nonempty (Omega1 ↪ T₂) := by
    rw [← Cardinal.le_def, mk_omega1]
    exact aleph_one_le_mk_of_not_countable hg
  let σ (α : Omega1) : Sig P := (e α).val
  have hσT₂ (α : Omega1) : σ α ∈ T₂ := (e α).property
  have hmin (α : Omega1) : MinAt V y (σ α) := hTS (hσT₂ α).1
  have hdelta : ∀ α β, α ≠ β → ∀ A, A ∈ (σ α).domFinset → A ∈ (σ β).domFinset → A ∈ R := by
    intro α β hαβ A hα hβ
    by_contra hAR
    have hne : σ α ≠ σ β := fun h ↦ hαβ (e.injective (Subtype.ext h))
    exact Finset.disjoint_left.1 (hTdisj (hσT₂ α).1 (hσT₂ β).1 hne)
      (Finset.mem_sdiff.2 ⟨hα, hAR⟩) (Finset.mem_sdiff.2 ⟨hβ, hAR⟩)
  have hR : ∀ α, ∀ A ∈ R, (σ α).toFun A = σs.toFun A := fun α A hA ↦
    ((hσT₂ α).2 ⟨A, hA⟩).trans (hσsT₂.2 ⟨A, hA⟩).symm
  have hRs : R ⊆ σs.domFinset := hRT σs hσsT₂.1
  have hmins : MinAt V y σs := hTS hσsT₂.1
  -- Step 1: the increasing sequence.
  let E (α : Omega1) : Set (Set P) := {A | ∃ β < α, A ∈ (σ β).domFinset}
  let Eall : Set (Set P) := {A | ∃ β, A ∈ (σ β).domFinset}
  let Ys (α : Omega1) : Set Y := {x | ∃ γ ∈ gammaSet V x,
    (∀ A ∈ R, ∀ b, γ.toFun A = some b → σs.toFun A = some b) ∧
      ∀ A ∈ γ.domFinset, A ∈ Eall → A ∈ E α}
  have hmono : Monotone Ys := by
    intro α α' hαα' x ⟨γ, hγ, hγR, hγE⟩
    refine ⟨γ, hγ, hγR, fun A hA hAE ↦ ?_⟩
    obtain ⟨β, hβ, hAβ⟩ := hγE A hA hAE
    exact ⟨β, hβ.trans_le hαα', hAβ⟩
  -- Step 2: `y` is not in the closure of any `Ys α`.
  have hstep2 : ∀ α, y ∉ closure (Ys α) := by
    intro α hcl
    obtain ⟨x, hxV, γ, hγ, hγR, hγE⟩ := mem_closure_iff.1 hcl _ (isOpen_intV V _) (hmin α).1
    refine intV_subset_preV V _ hxV γ hγ fun A b c hb hc ↦ ?_
    have hAdom := Sig.mem_domFinset_of_eq_some hb
    obtain ⟨β, hβα, hAβ⟩ := hγE A (Sig.mem_domFinset_of_eq_some hc) ⟨α, hAdom⟩
    have hAR := hdelta α β hβα.ne' A hAdom hAβ
    rw [hR α A hAR, hγR A hAR c hc] at hb
    exact (Option.some_injective _ hb).symm
  -- Step 3: `y` is in the closure of the union.
  obtain ⟨A₀, hA₀dom, hA₀R⟩ :=
    Finset.exists_of_ssubset (Finset.ssubset_iff_subset_ne.2 ⟨hRs, hσsR.symm⟩)
  have hy₀ : y ∉ intV V (sigErase σs A₀) :=
    hmins.2 _ (sigErase_lt (Sig.mem_domFinset.1 hA₀dom))
  have hstep3 : y ∈ closure (⋃ α, Ys α) := by
    refine mem_closure_iff.2 fun O hO hyO ↦ ?_
    have hnot : ¬ O ⊆ preV V (sigErase σs A₀) := fun h ↦ hy₀ (mem_interior.2 ⟨O, h, hO, hyO⟩)
    obtain ⟨x, hxO, hxV⟩ := not_subset.1 hnot
    have hxV' : ¬ ∀ γ ∈ gammaSet V x, ¬ (sigErase σs A₀).Compatible γ := hxV
    push Not at hxV'
    obtain ⟨γ, hγ, hcomp⟩ := hxV'
    have hbd : ∀ A ∈ γ.domFinset.filter (· ∈ Eall), ∃ β, A ∈ (σ β).domFinset :=
      fun A hA ↦ (Finset.mem_filter.1 hA).2
    choose f hf using hbd
    obtain ⟨α, hα⟩ := exists_gt_of_countable (countable_range
      (fun A : γ.domFinset.filter (· ∈ Eall) ↦ f A.val A.property))
    refine ⟨x, hxO, mem_iUnion.2 ⟨α, γ, hγ, fun A hAR b hb ↦ ?_, fun A hA hAE ↦ ?_⟩⟩
    · obtain ⟨b', hb'⟩ := Option.ne_none_iff_exists'.1 (Sig.mem_domFinset.1 (hRs hAR))
      have hne : A ≠ A₀ := fun h ↦ hA₀R (h ▸ hAR)
      have h1 : (sigErase σs A₀).toFun A = some b' := (sigErase_toFun_of_ne hne).trans hb'
      rw [hb', hcomp A b' b h1 hb]
    · have hmem : A ∈ γ.domFinset.filter (· ∈ Eall) := Finset.mem_filter.2 ⟨hA, hAE⟩
      exact ⟨f A hmem, hα _ ⟨⟨A, hmem⟩, rfl⟩, hf A hmem⟩
  obtain ⟨α, hα⟩ := mem_iUnion.1 (hstar Ys hmono hstep3)
  exact hstep2 α hα

/-- **CPR Proposition 1, first part.** Let `Y` be `T₁` with `Y × H` normal, where `H` is the
modified Bing space over the pairs `(x, U)`. There are open sets `V σ`, increasing in `σ`, and a
choice `sig x U` of finite partial functions such that

* (Fact (3)) for `x ∈ U` with `U` open, `x ∈ V (sig x U)`, the closure of `V (sig x U)` lies in
  `U`, and `sig x U` is minimal: no proper restriction `τ` has `x ∈ V τ`;
* (Fact (4)) if every `(x, U) ∈ Q` has `U` open, `x ∈ U`, `y ∉ U` and `sig x U` with domain of
  size at most `n`, then `y` is not in the closure of `⋃_(q ∈ Q) V (sig q)`;
* (the Claim) if `Y` has `(★)`, then for every `y` the minimal `σ` with `y ∈ V σ` are countably
  many. -/
theorem exists_prop1Facts [T1Space Y] (hN : NormalSpace (Y × BingCPR (Pair Y))) :
    ∃ (V : Sig (Pair Y) → Set Y) (sig : Y → Set Y → Sig (Pair Y)),
      (∀ σ, IsOpen (V σ)) ∧ (∀ σ τ, σ ≤ τ → V σ ⊆ V τ) ∧
      (∀ x U, x ∈ U → IsOpen U →
        x ∈ V (sig x U) ∧ closure (V (sig x U)) ⊆ U ∧ ∀ τ < sig x U, x ∉ V τ) ∧
      (∀ (n : ℕ) (y : Y) (Q : Set (Y × Set Y)),
        (∀ q ∈ Q, q.1 ∈ q.2 ∧ IsOpen q.2 ∧ (sig q.1 q.2).domFinset.card ≤ n ∧ y ∉ q.2) →
          y ∉ closure (⋃ q ∈ Q, V (sig q.1 q.2))) ∧
      (Star Y → ∀ y, {σ | y ∈ V σ ∧ ∀ τ < σ, y ∉ V τ}.Countable) := by
  obtain ⟨W, hW, hK0, hK1⟩ := exists_open_sep hN
  refine ⟨intV W, sig W, isOpen_intV W, fun σ τ h ↦ intV_mono W h, fun x U hx hU ↦ ?_,
    fun n y Q hQ ↦ fact4 hW hK0 hK1 n y Q hQ, fun hstar y ↦ countable_minAt W hstar y⟩
  exact ⟨(sig_minAt hW hK0 hK1 hx hU).1, closure_intV_sig_subset hW hK0 hK1 hx hU,
    (sig_minAt hW hK0 hK1 hx hU).2⟩

end TopologyByExample.Morita.Prop1Facts

end
end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.Morita.Compact
section _Consolidated_017

/-!
# A compact space satisfying the hypothesis of Morita's conjecture M(b) is metrizable

Write `MoritaBHyp X` for the hypothesis of Morita's conjecture M(b): the product `X × Y` is
normal for every normal `T₁` space `Y` whose products `Y × M` with metrizable spaces `M` are all
normal (we call such `Y` a test space). We prove:

* the hypothesis passes to closed subspaces and, for `T₁` spaces, to the square `X × X`: if `Y`
  is a test space, so is `X × Y`, because `(X × Y) × M` is homeomorphic to `X × (Y × M)` and
  `Y × M` is again a test space;
* a compact Hausdorff space `X` such that every family of open subsets of `X × X` has a countable
  subfamily with the same union is metrizable. The complement of the diagonal is a countable
  union of closed sets `F s` (regularity and the countable-subfamily property); Urysohn functions
  `f s` on `X × X`, vanishing on the diagonal and equal to `1` on `F s`, give a continuous
  injection `x ↦ (s ↦ f s (x, ·))` of `X` into a countable product of the metrizable spaces
  `C(X, ℝ)`, which is an embedding because `X` is compact;
* combining these with the hereditary Lindelöf property of compact spaces `Z` with
  `Z × BingH Omega1` normal (Bing's Example H is a test space), a compact Hausdorff space
  satisfying `MoritaBHyp` is metrizable.

## Main results

* `TopologyByExample.Morita.MoritaBHyp`: the hypothesis of Morita's conjecture M(b).
* `TopologyByExample.Morita.MoritaBHyp.prod_self`, `TopologyByExample.Morita.MoritaBHyp.subtype`.
* `TopologyByExample.Morita.metrizableSpace_of_countable_biUnion_prod`.
* `TopologyByExample.Morita.metrizableSpace_of_compact_of_moritaB_hyp`.

## References

The argument is our own reconstruction of Bing-type product arguments in the style of K. Chiba's
1985 thesis (read for its arguments on products with Bing-type spaces); nothing here is claimed to
be new. This file is used in the proof of Morita's conjecture M(b) (catalogue problem
TBE-OP-0042) in `TopologyByExample.OpenProblems.Solutions.Morita.ConjecturesBC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Morita

/-- The hypothesis of Morita's conjecture M(b) on `X`: `X × Y` is normal for every normal `T₁`
space `Y` whose product with every metrizable space is normal. -/
def MoritaBHyp (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y], NormalSpace Y → T1Space Y →
    (∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M)) →
    NormalSpace (X × Y)

/-- If all products of `Y` with metrizable spaces are normal, the same holds for `Y × M` with
`M` metrizable. -/
theorem normalSpace_prod_prod_of_metrizable {Y M : Type} [TopologicalSpace Y]
    [TopologicalSpace M] [MetrizableSpace M]
    (hY : ∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M))
    (M' : Type) [TopologicalSpace M'] [MetrizableSpace M'] : NormalSpace ((Y × M) × M') :=
  have := hY (M × M') inferInstance
  (Homeomorph.prodAssoc Y M M').symm.normalSpace

namespace MoritaBHyp

variable {X : Type} [TopologicalSpace X]

/-- If `X` satisfies the hypothesis of M(b) and `Y` is a test space, then all products of
`X × Y` with metrizable spaces are normal. -/
theorem normalSpace_prod_prod (hX : MoritaBHyp X) {Y : Type} [TopologicalSpace Y]
    [T1Space Y]
    (hY : ∀ (M : Type) [TopologicalSpace M], MetrizableSpace M → NormalSpace (Y × M))
    (M : Type) [TopologicalSpace M] [MetrizableSpace M] : NormalSpace ((X × Y) × M) :=
  have := hX (Y × M) (hY M inferInstance) inferInstance fun M' _ _ ↦
    normalSpace_prod_prod_of_metrizable hY M'
  (Homeomorph.prodAssoc X Y M).symm.normalSpace

/-- For a `T₁` space, the hypothesis of M(b) passes to the square. -/
theorem prod_self [T1Space X] (hX : MoritaBHyp X) : MoritaBHyp (X × X) := by
  intro Y _ hNY hTY hY
  have hXY : NormalSpace (X × Y) := hX Y hNY hTY hY
  have := hX (X × Y) hXY inferInstance fun M _ _ ↦ hX.normalSpace_prod_prod hY M
  exact (Homeomorph.prodAssoc X X Y).symm.normalSpace

/-- The hypothesis of M(b) passes to closed subspaces. -/
theorem subtype (hX : MoritaBHyp X) {K : Set X} (hK : IsClosed K) : MoritaBHyp K := by
  intro Y _ hNY hTY hY
  have := hX Y hNY hTY hY
  exact (hK.isClosedEmbedding_subtypeVal.prodMap IsClosedEmbedding.id).normalSpace

end MoritaBHyp

/-- A compact Hausdorff space `X` such that every family of open subsets of `X × X` has a
countable subfamily with the same union is metrizable. -/
theorem metrizableSpace_of_countable_biUnion_prod {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X]
    (h : ∀ (ι : Type) (U : ι → Set (X × X)), (∀ i, IsOpen (U i)) →
      ∃ s : Set ι, s.Countable ∧ ⋃ i ∈ s, U i = ⋃ i, U i) : MetrizableSpace X := by
  classical
  let O : Set (X × X) := (diagonal X)ᶜ
  have hO : IsOpen O := isClosed_diagonal.isOpen_compl
  have hF : ∀ w : O, ∃ t ∈ 𝓝 (w : X × X), IsClosed t ∧ t ⊆ O := fun w ↦
    exists_mem_nhds_isClosed_subset (hO.mem_nhds w.property)
  choose F hFw hFc hFO using hF
  obtain ⟨s, hs, hsU⟩ := h O (fun w ↦ interior (F w)) fun _ ↦ isOpen_interior
  have hcov : ∀ x y : X, x ≠ y → ∃ w ∈ s, (x, y) ∈ F w := by
    intro x y hxy
    have hmem : (x, y) ∈ ⋃ w : O, interior (F w) :=
      mem_iUnion.2 ⟨⟨(x, y), hxy⟩, mem_interior_iff_mem_nhds.2 (hFw ⟨(x, y), hxy⟩)⟩
    rw [← hsU] at hmem
    obtain ⟨w, hw, hxyw⟩ := mem_iUnion₂.1 hmem
    exact ⟨w, hw, interior_subset hxyw⟩
  have hf : ∀ w : O, ∃ f : C(X × X, ℝ), EqOn f 0 (diagonal X) ∧ EqOn f 1 (F w) := by
    intro w
    obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed isClosed_diagonal (hFc w)
      (disjoint_compl_right.mono_right (hFO w))
    exact ⟨f, hf0, hf1⟩
  choose f hf0 hf1 using hf
  have := hs.to_subtype
  let G : X → (s → C(X, ℝ)) := fun x w ↦ (f w).curry x
  have hG : Continuous G := continuous_pi fun w ↦ (f w).curry.continuous
  have hGi : Function.Injective G := by
    intro x y hxy
    by_contra hne
    obtain ⟨w, hw, hxyw⟩ := hcov x y hne
    have he := congrArg (fun φ : s → C(X, ℝ) ↦ φ ⟨w, hw⟩ y) hxy
    have h1 : f w (x, y) = 1 := hf1 w hxyw
    have h0 : f w (y, y) = 0 := hf0 w (mem_diagonal y)
    simp only [G, ContinuousMap.curry_apply] at he
    rw [h1, h0] at he
    exact one_ne_zero he
  exact (hG.isClosedEmbedding hGi).isEmbedding.metrizableSpace

/-- **A compact Hausdorff space satisfying the hypothesis of M(b) is metrizable.** -/
theorem metrizableSpace_of_compact_of_moritaB_hyp {X : Type} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hX : MoritaBHyp X) : MetrizableSpace X := by
  have hN : NormalSpace ((X × X) × BingH Omega1) :=
    hX.prod_self (BingH Omega1) inferInstance inferInstance fun M _ _ ↦
      BingH.normalSpace_prod_metrizable M
  exact metrizableSpace_of_countable_biUnion_prod fun _ U hU ↦
    exists_countable_biUnion_eq_iUnion hN U hU

end TopologyByExample.Morita

end
end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.Morita.Defs
section _Consolidated_018

/-!
# Morita P-spaces, nonshrinking ω₁-covers, and two statements

This file fixes the shared interfaces for the second half of the argument for Morita's conjecture
M(b).

* `IsMoritaPSpace Z`: `Z` is a P-space in the sense of K. Morita. For every set `I` and every family
  `U σ` of open sets indexed by finite sequences `σ` of elements of `I`, increasing along prefixes,
  there are closed sets `F σ ⊆ U σ` such that for every infinite sequence `ψ`, if the sets
  `U (ψ 0, …, ψ (n - 1))` cover `Z`, so do the sets `F (ψ 0, …, ψ (n - 1))`. Finite sequences are
  lists, the order is the prefix order `List.IsPrefix` (written `σ <+: τ`), and the initial segment
  of length `n` of `ψ : ℕ → I` is `List.ofFn fun i : Fin n => ψ i`.
* `NonshrinkingCover κ Z`: an increasing open cover `W μ` (`μ < ω₁`) of `Z`, continuous at limit
  stages (every point of `W μ` lies in some `W (succ ν)` with `ν < μ`), such that no family of at
  most `κ` closed sets, each inside some `W μ`, covers `Z`.
* `BaloghSpaces`: the statement that for every cardinal `κ ≥ ℵ₁` there is a normal `T₁` Morita
  P-space with a nonshrinking ω₁-cover for `κ` (Z. Balogh's theorem).
* `MoritaPTheorem`: the statement that the product of a normal Morita P-space with a metrizable
  space is normal (one direction of K. Morita's characterization).

The last two are statements only; nothing here proves them.

## References

* K. Morita, Products of normal spaces with metric spaces, Math. Ann. 154 (1964) 365–382.
* Z. Balogh, Nonshrinking open covers and K. Morita's duality conjectures, Topology Appl. 115
  (2001) 333–341, Definition 2.2 (the form of the P-space condition used here).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.Morita

/-- `Z` is a Morita P-space: for every family `U σ` of open sets indexed by finite sequences
(lists) of elements of a set `I`, increasing along the prefix order, there are closed sets
`F σ ⊆ U σ` such that whenever the sets `U` along the initial segments of an infinite sequence
`ψ` cover `Z`, so do the sets `F` along the same initial segments. -/
def IsMoritaPSpace (Z : Type) [TopologicalSpace Z] : Prop :=
  ∀ (I : Type) (U : List I → Set Z), (∀ σ, IsOpen (U σ)) → (∀ σ τ, σ <+: τ → U σ ⊆ U τ) →
    ∃ F : List I → Set Z, (∀ σ, IsClosed (F σ) ∧ F σ ⊆ U σ) ∧
      ∀ ψ : ℕ → I, (⋃ n, U (List.ofFn fun i : Fin n => ψ i)) = univ →
        (⋃ n, F (List.ofFn fun i : Fin n => ψ i)) = univ

/-- An increasing open cover of `Z` indexed by `ω₁`, continuous at limit stages, that has no
cover by at most `κ` closed sets each contained in some member. -/
structure NonshrinkingCover (κ : Cardinal.{0}) (Z : Type) [TopologicalSpace Z] where
  /-- The members of the cover. -/
  W : Omega1 → Set Z
  /-- Every member is open. -/
  isOpen : ∀ μ, IsOpen (W μ)
  /-- The cover is increasing. -/
  mono : Monotone W
  /-- The members cover `Z`. -/
  cover : ⋃ μ, W μ = univ
  /-- Continuity at limits: every point of `W μ` lies in `W (succ ν)` for some `ν < μ`. -/
  cont : ∀ x μ, x ∈ W μ → ∃ ν < μ, x ∈ W (Order.succ ν)
  /-- No family of at most `κ` closed sets, each inside some member, covers `Z`. -/
  noRefine : ∀ (ι : Type) (F : ι → Set Z), #ι ≤ κ → (∀ i, IsClosed (F i)) →
    (∀ i, ∃ μ, F i ⊆ W μ) → ⋃ i, F i ≠ univ

/-- Statement of Balogh's theorem, in the form proved in §§1–4 of his paper: for every cardinal
`κ ≥ ℵ₁` there is a normal `T₁` Morita P-space with a nonshrinking ω₁-cover for `κ` (clause (a)
of his Theorem 1 then follows by `MoritaPTheorem`). -/
def BaloghSpaces : Prop :=
  ∀ κ : Cardinal.{0}, ℵ₁ ≤ κ → ∃ (Z : Type) (_ : TopologicalSpace Z), T1Space Z ∧
    NormalSpace Z ∧ IsMoritaPSpace Z ∧ Nonempty (NonshrinkingCover κ Z)

/-- Statement of (one direction of) Morita's theorem: the product of a normal Morita P-space with
a metrizable space is normal. -/
def MoritaPTheorem : Prop :=
  ∀ (Z : Type) [TopologicalSpace Z], NormalSpace Z → IsMoritaPSpace Z → ∀ (M : Type)
    [TopologicalSpace M], TopologicalSpace.MetrizableSpace M → NormalSpace (Z × M)

end TopologyByExample.Morita

end

end _Consolidated_018
