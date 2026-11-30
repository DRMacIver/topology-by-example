/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.MonotoneConvergence
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.OmegaBounded
public import TopologyByExample.Theorems.OrderTopology
public import TopologyByExample.Theorems.WellOrder

/-!
# The first uncountable ordinal `ω₁`

The space `ω₁` is the set of countable ordinals, well ordered by `<`, with the order topology.
It is first countable, Hausdorff, ω-bounded (every countable set has compact closure), hence
countably compact and sequentially compact, and weakly locally compact (indeed every initial
segment `[0, a]` is compact and open), but it is not compact, so not Lindelöf. Everything rests
on two facts about the order: every initial segment `Set.Iio a` is countable, and every countable
set is bounded above.

## Choice of type

Mathlib's `ω₁ : Ordinal.{u}` is an ordinal, and the set `Set.Iio ω₁` of countable ordinals lives
in `Type (u + 1)`. The project's base spaces live in `Type`, so we use Mathlib's small type of
order type `ω₁`, `(ω₁ : Ordinal.{0}).ToType` (a `Shrink` of `Set.Iio ω₁`), and convert through the
order isomorphism `TopologyByExample.OmegaOne.mk : Set.Iio ω₁ ≃o OmegaOne`. We wrap it in a `def`
rather than an `abbrev`, so that the only topology instance search finds on it is the order
topology registered here (`Shrink` also carries an induced topology from Mathlib, which is the same
topology, but not by definition).

The order structure is the well order transported from `Set.Iio ω₁`; on top of it we register the
conditionally complete linear order of a well order
(`WellFoundedLT.conditionallyCompleteLinearOrderBot`), which makes Mathlib's results on order
topologies of conditionally complete orders available: closed intervals are compact
(`CompactIccSpace`). Everything topological then follows from general facts about order
topologies, stated here and in `TopologyByExample.Theorems.OmegaBounded` for any linear order.

## Main definitions

* `TopologyByExample.OmegaOne`: the countable ordinals, a type in `Type`, with its order
  topology.
* `TopologyByExample.OmegaOne.mk`: the order isomorphism `Set.Iio ω₁ ≃o OmegaOne`, and
  `TopologyByExample.OmegaOne.toOrd : OmegaOne → Ordinal` its inverse followed by the coercion.

## Main statements

Order-theoretic facts:

* `TopologyByExample.OmegaOne.countable_Iio`, `countable_Iic`: initial segments are countable;
* `TopologyByExample.OmegaOne.bddAbove_of_countable`: countable sets are bounded above;
* `TopologyByExample.OmegaOne.instUncountable`, `instNoMaxOrder`.

The values of the content's page `omega-one`:

* `TopologyByExample.OmegaOne.exists_linearOrder_orderTopology` (linearly orderable);
* `TopologyByExample.OmegaOne.instFirstCountableTopology`;
* `TopologyByExample.OmegaOne.not_compactSpace`;
* `TopologyByExample.OmegaOne.omegaBounded`;
* `TopologyByExample.OmegaOne.instWeaklyLocallyCompactSpace`.

Consequences, by the general theorems (the content derives these): `T2Space` and
`LocallyCompactSpace` by instance search, `TopologyByExample.OmegaOne.instCountablyCompactSpace`,
then `SeqCompactSpace` by instance search, `TopologyByExample.OmegaOne.not_lindelofSpace` and
`TopologyByExample.OmegaOne.not_separableSpace`.
Also `TopologyByExample.OmegaOne.isCompact_Iic` and `isOpen_Iic`: each `[0, a]` is compact and
open.

The general lemmas used are `TopologyByExample.firstCountableTopology_of_countable_Iio` (in
`TopologyByExample.Theorems.OrderTopology`) and
`TopologyByExample.omegaBounded_of_countable_bddAbove` (in
`TopologyByExample.Theorems.OmegaBounded`).

## Separation axioms

`ω₁` is completely normal by Mathlib's instance for order topologies
(`OrderTopology.completelyNormalSpace`), and:

* `TopologyByExample.OmegaOne.not_perfectlyNormalSpace`: `ω₁` is not perfectly normal;
* `TopologyByExample.OmegaOne.exists_tendsto_of_not_bddAbove`,
  `TopologyByExample.OmegaOne.bddAbove_of_isClosed`: an unbounded closed set contains a limit of
  smaller points of it, so a closed set of isolated points is bounded;
* `TopologyByExample.OmegaOne.exists_gt_and_forall_gt`.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, Example 42.

## Tags

first uncountable ordinal, ordinal space, order topology, ω-bounded, countably compact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace Order
open scoped Ordinal

namespace TopologyByExample

/-! ### The type -/

/-- The first uncountable ordinal `ω₁`, as a type: the countable ordinals, well ordered by `<`.
It is Mathlib's `(ω₁ : Ordinal.{0}).ToType`, so it lives in `Type`; it carries the order
topology. -/
def OmegaOne : Type := (ω₁ : Ordinal.{0}).ToType

namespace OmegaOne

noncomputable instance : LinearOrder OmegaOne :=
  inferInstanceAs (LinearOrder (ω₁ : Ordinal.{0}).ToType)

instance : WellFoundedLT OmegaOne :=
  inferInstanceAs (WellFoundedLT (ω₁ : Ordinal.{0}).ToType)

/-- The order isomorphism between the countable ordinals `Set.Iio ω₁` and `OmegaOne`. -/
noncomputable def mk : Set.Iio (ω₁ : Ordinal.{0}) ≃o OmegaOne :=
  Ordinal.ToType.mk

/-- The countable ordinal that an element of `OmegaOne` represents. -/
noncomputable def toOrd (x : OmegaOne) : Ordinal.{0} :=
  (mk.symm x : Ordinal.{0})

theorem toOrd_lt_omega_one (x : OmegaOne) : toOrd x < ω₁ :=
  (mk.symm x).property

@[simp]
theorem toOrd_mk (o : Set.Iio (ω₁ : Ordinal.{0})) : toOrd (mk o) = o := by
  simp [toOrd]

@[simp]
theorem mk_toOrd (x : OmegaOne) : mk ⟨toOrd x, toOrd_lt_omega_one x⟩ = x :=
  mk.apply_symm_apply x

theorem toOrd_strictMono : StrictMono toOrd := fun _ _ h ↦ mk.symm.strictMono h

@[simp]
theorem toOrd_lt_toOrd {x y : OmegaOne} : toOrd x < toOrd y ↔ x < y :=
  toOrd_strictMono.lt_iff_lt

@[simp]
theorem toOrd_le_toOrd {x y : OmegaOne} : toOrd x ≤ toOrd y ↔ x ≤ y :=
  toOrd_strictMono.le_iff_le

theorem toOrd_injective : Function.Injective toOrd :=
  toOrd_strictMono.injective

noncomputable instance : OrderBot OmegaOne where
  bot := mk ⟨0, Ordinal.omega_pos 1⟩
  bot_le x := mk.le_symm_apply.1 (show (0 : Ordinal) ≤ toOrd x from zero_le)

/-- `OmegaOne` is a conditionally complete linear order, as is any well order with a least
element. -/
noncomputable instance : ConditionallyCompleteLinearOrderBot OmegaOne :=
  WellFoundedLT.conditionallyCompleteLinearOrderBot OmegaOne

noncomputable instance : SuccOrder OmegaOne :=
  SuccOrder.ofLinearWellFoundedLT OmegaOne

noncomputable instance : TopologicalSpace OmegaOne :=
  Preorder.topology OmegaOne

instance : OrderTopology OmegaOne :=
  ⟨rfl⟩

/-! ### Order-theoretic facts -/

/-- `OmegaOne` is uncountable: its cardinality is `ℵ₁`. -/
instance instUncountable : Uncountable OmegaOne := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  change Cardinal.aleph0 < Cardinal.mk (ω₁ : Ordinal.{0}).ToType
  rw [Cardinal.mk_toType, Ordinal.card_omega]
  exact Cardinal.aleph0_lt_aleph_one

/-- Every initial segment `Set.Iio a` of `OmegaOne` is countable. -/
theorem countable_Iio (a : OmegaOne) : (Iio a).Countable :=
  ((Cardinal.countable_Iio_of_lt_omega_one (toOrd_lt_omega_one a)).preimage
    toOrd_injective).mono fun _ hx ↦ toOrd_lt_toOrd.2 hx

/-- Every closed initial segment `Set.Iic a` of `OmegaOne` is countable. -/
theorem countable_Iic (a : OmegaOne) : (Iic a).Countable := by
  rw [← insert_Iio]
  exact (countable_Iio a).insert a

/-- Every countable subset of `OmegaOne` is bounded above: the supremum of countably many
countable ordinals is countable. -/
theorem bddAbove_of_countable {s : Set OmegaOne} (hs : s.Countable) : BddAbove s := by
  have := hs.to_subtype
  have ho : ⨆ x : s, toOrd x < ω₁ := Ordinal.iSup_lt_omega_one fun x ↦ toOrd_lt_omega_one x
  exact ⟨mk ⟨_, ho⟩, fun x hx ↦ mk.symm_apply_le.1 <|
    Ordinal.le_iSup (fun x : s ↦ toOrd x) ⟨x, hx⟩⟩

/-- `OmegaOne` has no greatest element: otherwise it would be a closed initial segment, which is
countable. -/
instance instNoMaxOrder : NoMaxOrder OmegaOne :=
  ⟨fun a ↦ by
    by_contra! h
    exact not_countable_univ ((countable_Iic a).mono fun b _ ↦ h b)⟩

/-! ### Topological facts -/

/-- The space `OmegaOne` is linearly orderable: its topology is the order topology of a linear
order. -/
theorem exists_linearOrder_orderTopology :
    ∃ o : LinearOrder OmegaOne, letI := o; OrderTopology OmegaOne :=
  ⟨inferInstance, inferInstance⟩

/-- `OmegaOne` is first countable, since its initial segments are countable. -/
instance instFirstCountableTopology : FirstCountableTopology OmegaOne :=
  firstCountableTopology_of_countable_Iio countable_Iio

/-- Each closed initial segment `[0, a]` of `OmegaOne` is compact. -/
theorem isCompact_Iic (a : OmegaOne) : IsCompact (Iic a) :=
  Icc_bot (a := a) ▸ isCompact_Icc

/-- Each closed initial segment `[0, a]` of `OmegaOne` is open: it is `[0, a + 1)`. -/
theorem isOpen_Iic (a : OmegaOne) : IsOpen (Iic a) :=
  Iio_succ a ▸ isOpen_Iio

/-- `OmegaOne` is ω-bounded: the closure of every countable set is compact. -/
theorem omegaBounded : ∀ s : Set OmegaOne, s.Countable → IsCompact (closure s) :=
  omegaBounded_of_countable_bddAbove fun _ ↦ bddAbove_of_countable

/-- `OmegaOne` is weakly locally compact: each point `a` has the compact open neighbourhood
`[0, a]`. -/
instance instWeaklyLocallyCompactSpace : WeaklyLocallyCompactSpace OmegaOne :=
  ⟨fun a ↦ ⟨Iic a, isCompact_Iic a, (isOpen_Iic a).mem_nhds (mem_Iic.2 le_rfl)⟩⟩

/-- `OmegaOne` is not compact: a compact linear order with the order topology has a greatest
element. -/
theorem not_compactSpace : ¬CompactSpace OmegaOne := fun _ ↦ by
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_isGreatest (univ_nonempty (α := OmegaOne))
  obtain ⟨y, hy⟩ := exists_gt x
  exact (hy.trans_le (hx (mem_univ y))).false

instance instNoncompactSpace : NoncompactSpace OmegaOne :=
  ⟨fun h ↦ not_compactSpace ⟨h⟩⟩

/-! ### Consequences

The content derives these values from the ones above by general theorems; we record them here
for use by the study's base library. -/

/-- `OmegaOne` is countably compact, being ω-bounded. -/
instance instCountablyCompactSpace : CountablyCompactSpace OmegaOne :=
  countablyCompactSpace_of_omegaBounded omegaBounded

example : SeqCompactSpace OmegaOne := inferInstance

example : T2Space OmegaOne := inferInstance

/-- `OmegaOne` is not Lindelöf: a countably compact Lindelöf space is compact. -/
theorem not_lindelofSpace : ¬LindelofSpace OmegaOne := fun _ ↦
  not_compactSpace LindelofSpace.compactSpace

/-- `OmegaOne` is not separable: a separable ω-bounded space is compact. -/
theorem not_separableSpace : ¬SeparableSpace OmegaOne := fun _ ↦
  not_compactSpace (compactSpace_of_separableSpace_of_omegaBounded omegaBounded)

/-! ### Closed sets, isolated points and perfect normality -/

/-- An unbounded closed subset `C` of `ω₁` contains the limit `l` of a sequence strictly below
`l`: the supremum of a strictly increasing sequence in `C`. -/
theorem exists_tendsto_of_not_bddAbove {C : Set OmegaOne} (hC : IsClosed C)
    (hCb : ¬BddAbove C) : ∃ c : ℕ → OmegaOne, ∃ l ∈ C, Tendsto c atTop (𝓝 l) ∧ ∀ n, c n < l := by
  rw [not_bddAbove_iff] at hCb
  choose f hfC hf using hCb
  let c : ℕ → OmegaOne := fun n ↦ Nat.rec (f ⊥) (fun _ d ↦ f d) n
  have hc : StrictMono c := strictMono_nat_of_lt_succ fun n ↦ hf (c n)
  have hbdd := bddAbove_of_countable (countable_range c)
  have hlim := tendsto_atTop_ciSup hc.monotone hbdd
  refine ⟨c, _, hC.mem_of_tendsto hlim (.of_forall fun n ↦ ?_), hlim,
    fun n ↦ (hc (Nat.lt_succ_self n)).trans_le (le_ciSup hbdd (n + 1))⟩
  cases n <;> exact hfC _

/-- A closed subset of `ω₁` all of whose points are isolated is bounded. -/
theorem bddAbove_of_isClosed {C : Set OmegaOne} (hC : IsClosed C) (h : ∀ x ∈ C, IsOpen {x}) :
    BddAbove C := by
  by_contra hb
  obtain ⟨c, l, hl, hlim, hcl⟩ := exists_tendsto_of_not_bddAbove hC hb
  obtain ⟨n, hn⟩ := (hlim.eventually ((h l hl).mem_nhds rfl)).exists
  exact (hcl n).ne hn

/-- Above any countable ordinal `δ` and any sequence `x` of countable ordinals there is a
countable ordinal strictly greater than `δ` and than every term of `x`. -/
theorem exists_gt_and_forall_gt (δ : OmegaOne) (x : ℕ → OmegaOne) : ∃ b, δ < b ∧ ∀ i, x i < b := by
  obtain ⟨b, hb⟩ := bddAbove_of_countable ((countable_range x).insert δ)
  exact ⟨Order.succ b, (hb (mem_insert _ _)).trans_lt (Order.lt_succ b),
    fun i ↦ (hb (mem_insert_of_mem _ (mem_range_self i))).trans_lt (Order.lt_succ b)⟩

/-- `ω₁` is not perfectly normal: its set of limit points is closed but not a Gδ set, since
countable sets of countable ordinals are bounded. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace OmegaOne :=
  not_perfectlyNormalSpace_of_bddAbove_of_countable fun _ ↦ bddAbove_of_countable

end OmegaOne

end TopologyByExample
