/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch03.Part1
import Halbeisen.Glossary.Ch03.Part2

/-!
# Halbeisen glossary, Chapter 3, part 3: cardinality, cardinals, alephs, cardinal arithmetic, cofinality

This part gives the last block of the Chapter 3 vocabulary: cardinality and comparison of sizes, the
cardinal numbers and the alephs, cardinal arithmetic, cofinality and regularity, together with the
set-level Scott cardinal, the Axiom of Choice, the Well-Ordering Principle and Mirimanoff's notion of
regularity. The cardinal and ordinal notions are type-level (Mathlib's `Cardinal` and `Ordinal`, with
Basic's notions); the set-level notions are stated on `ZFSet.{u}`.

Conventions fixed by this chapter (its opening paragraphs and section openings):

* A cardinal number is a Mathlib `Cardinal.{u}`; `|A|` is `Cardinal.mk A` for a set `A : Set α`. The
  initial ordinal of a cardinal `κ` is `κ.ord` (Mathlib `Cardinal.ord`), and an ordinal `o` is a cardinal
  exactly when it is initial (`Ordinal.IsInitial`). The ordinal `|A|` of the book is `(Cardinal.mk A).ord`.
* The book's `κ < λ` for cardinals is the strict order of `Cardinal.{u}`; it agrees with `κ.ord < λ.ord`.
* `κ⁺` is `Order.succ κ`, the least cardinal above `κ`; `ω_α` is `Cardinal.aleph α`, and `ℵ₀` is
  `Cardinal.aleph0`.
* A finite cardinal is one of the form `n` for a natural number `n` (Basic's `IsFiniteCardinal`). An
  infinite cardinal is one that is not finite.
* A set is countable when it is finite or countably infinite (`Set.Countable`); an uncountable set is a
  non-empty set with no surjection from `ω` onto it.
* The book's limit cardinals include `0`, which is not a successor cardinal (Basic's `IsLimitCardinal`).
  The infinite limit ordinals of the cofinality definitions and the limit clause of the aleph recursion
  are the non-zero limits, Mathlib's `Order.IsSuccLimit`.
* The cofinality `cf(λ)` is Mathlib's `Ordinal.cof λ`, and a cofinal set is Basic's `IsCofinalIn`. The book
  defines both only for infinite limit ordinals `λ`; Mathlib's `cof` is total (it is `0` at `0` and `1`
  at successors), so statements add `Order.IsSuccLimit λ` where the book has it. For an infinite cardinal
  `κ`, `cf(κ)` is `κ.ord.cof`.
* A cardinal as a pure set is `ZFSet.IsCardinal` (a von Neumann ordinal whose rank is initial); the union
  of two von Neumann ordinals is the set of their maximum (`toZFSet_max`). The order type of a
  well-ordering of the members of a pure set is `ZFSet.orderType`; at type level it is `orderType`.
* The Axiom of Choice and the Axiom of Regularity are propositions about `ZFSet.{u}`, read for every set;
  the Well-Ordering Principle is a proposition about every subset of every type. A choice function is a
  total map `Set α → α` whose values on the family are the only values that matter.
* A set-level "equinumerous" relation is a bijection between pure sets, and it coincides with equality of
  `ZFSet.card`.
* Pure sets are `ZFSet.{u}`, and the cardinality of a pure set is Mathlib's `ZFSet.card`.
* Dropped conditions: the alephs omit the clause "contains a well-orderable set" (automatic in Lean);
  the cardinal sum and product do not require the index type to be non-empty (statements add
  `Nonempty ι` where the book assumes it); cofinality and cofinal sets do not require the ordinal to be
  an infinite limit (statements add `Order.IsSuccLimit λ`).

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-! ### Cardinality and comparison of sizes -/

/-- Halbeisen 3.D.cardinality_equal. mathlib: the equal-cardinality clause is Mathlib's equality of
cardinals `Cardinal.mk A = Cardinal.mk B`; this statement is Mathlib's `Cardinal.eq` for sets, so the
book's bijection between `A` and `B` is the `Nonempty` of an equivalence of their subtypes. -/
theorem cardinality_equal_iff {α β : Type u} (A : Set α) (B : Set β) :
    Cardinal.mk A = Cardinal.mk B ↔ Nonempty (↥A ≃ ↥B) :=
  Cardinal.eq

/-- Halbeisen 3.D.cardinal_lt. variant: `|A| < |B|` is `|A| ≤ |B|` (Basic's `CardLE`) together with
`|A| ≠ |B|`. The comparison is bridged to Mathlib's strict order on `Cardinal.{u}` by `cardLT_iff`. -/
def CardLT {α β : Type u} (A : Set α) (B : Set β) : Prop :=
  CardLE A B ∧ Cardinal.mk A ≠ Cardinal.mk B

/-- Halbeisen 3.D.cardinal_lt (bridge to Mathlib). variant: `CardLT A B` holds exactly when
`Cardinal.mk A < Cardinal.mk B`. -/
theorem cardLT_iff {α β : Type u} (A : Set α) (B : Set β) :
    CardLT A B ↔ Cardinal.mk A < Cardinal.mk B := by
  unfold CardLT
  rw [lt_iff_le_and_ne, cardLE_iff]

/-- Halbeisen 3.D.cardinality_equal. new (set level): two pure sets are equinumerous when some bijection
joins them. -/
def ZFSet.Equinumerous (x y : ZFSet.{u}) : Prop :=
  Nonempty (↥x ≃ ↥y)

/-- Halbeisen 3.D.cardinality_equal (bridge to Mathlib). mathlib: pure sets are equinumerous exactly when
their Mathlib cardinalities `ZFSet.card` agree. -/
theorem ZFSet.equinumerous_iff_card_eq (x y : ZFSet.{u}) :
    ZFSet.Equinumerous x y ↔ ZFSet.card x = ZFSet.card y := by
  have h := @Cardinal.eq.{u + 1} ↥x ↥y
  rw [ZFSet.cardinalMk_coe_sort, ZFSet.cardinalMk_coe_sort, Cardinal.lift_inj] at h
  exact h.symm

/-- Halbeisen 3.D.cardinality. mathlib: the ordinal `|A|` is `(Cardinal.mk A).ord`, the least ordinal
with cardinality `|A|`, and its cardinality is `|A|` (`Cardinal.card_ord`). -/
theorem cardinality_ord_card {α : Type u} (A : Set α) :
    (Cardinal.mk A).ord.card = Cardinal.mk A :=
  Cardinal.card_ord _

/-- Halbeisen 3.D.cardinality (bridge to Mathlib). mathlib: the book's ordinal `|A|`, the least ordinal
in bijection with `A`, is `(Cardinal.mk A).ord`: it is the least element of the ordinals whose
cardinality is that of `A` (Mathlib's `Cardinal.card_ord` and `Cardinal.ord_le`). -/
theorem cardinality_ord_isLeast {α : Type u} (A : Set α) :
    IsLeast {o : Ordinal.{u} | o.card = Cardinal.mk A} (Cardinal.mk A).ord :=
  ⟨Cardinal.card_ord _, fun _ ho => Cardinal.ord_le.2 (le_of_eq (Eq.symm ho))⟩

/-! ### Cardinal numbers, finite and infinite cardinals, alephs, uncountable sets -/

/-- Halbeisen 3.D.cardinal. mathlib: a cardinal number, read as an ordinal, is an initial ordinal in
Mathlib's sense `Ordinal.IsInitial`, that is an ordinal `κ` with `|κ| = κ`. -/
theorem cardinal_iff_isInitial (o : Ordinal.{u}) : o.card.ord = o ↔ Ordinal.IsInitial o :=
  Iff.rfl

/-- Halbeisen 3.D.cardinal. new (set level): a pure set is a cardinal when it is a von Neumann ordinal
whose ordinal (its rank) is initial, the book's `|κ| = κ` for an ordinal `κ ∈ Ω`. This is the predicate
of the class of all cardinals. -/
def ZFSet.IsCardinal (x : ZFSet.{u}) : Prop :=
  x.IsOrdinal ∧ Ordinal.IsInitial x.rank

/-- Halbeisen 3.D.cardinal (bridge to Mathlib). new: the von Neumann set of an ordinal `o` is a cardinal
exactly when `o` is an initial ordinal (Mathlib's `Ordinal.IsInitial`). -/
theorem ZFSet.isCardinal_toZFSet_iff (o : Ordinal.{u}) :
    ZFSet.IsCardinal o.toZFSet ↔ Ordinal.IsInitial o := by
  unfold ZFSet.IsCardinal
  rw [Ordinal.rank_toZFSet]
  exact ⟨fun h => h.2, fun h => ⟨ZFSet.isOrdinal_toZFSet o, h⟩⟩

/-- Halbeisen 3.D.cardinal. new: the class of cardinals, as pure sets. -/
def ZFSet.cardinalClass : ZFClass.{u} :=
  {x | ZFSet.IsCardinal x}

/-- Halbeisen 3.D.cardinal_order (bridge between the levels). new: the union of two von Neumann ordinals
is the larger one, so the book's `α ∪ β` of ordinals is `max α β` (Mathlib's `Ordinal.toZFSet_monotone`). -/
theorem toZFSet_max (a b : Ordinal.{u}) : (max a b).toZFSet = a.toZFSet ∪ b.toZFSet := by
  rcases le_total a b with h | h
  · rw [max_eq_right h]
    ext z
    rw [ZFSet.mem_union]
    exact ⟨Or.inr, fun hz => hz.elim (fun hz => Ordinal.toZFSet_monotone h hz) id⟩
  · rw [max_eq_left h]
    ext z
    rw [ZFSet.mem_union]
    exact ⟨Or.inl, fun hz => hz.elim id (fun hz => Ordinal.toZFSet_monotone h hz)⟩

/-- Halbeisen 3.D.cardinal_order. mathlib: for cardinals `κ` and `μ`, `κ < μ` is the same as the
ordinal comparison `κ.ord < μ.ord` (Mathlib's `Cardinal.ord_lt_ord`). -/
theorem cardinal_lt_iff_ord (κ μ : Cardinal.{u}) : κ.ord < μ.ord ↔ κ < μ :=
  Cardinal.ord_lt_ord

/-- Halbeisen 3.D.finite_infinite_cardinal. variant: a cardinal is infinite when it is not finite (Basic's
`IsFiniteCardinal`); bridged to `ℵ₀ ≤ κ` by `isInfiniteCardinal_iff`. -/
def IsInfiniteCardinal (κ : Cardinal.{u}) : Prop :=
  ¬ IsFiniteCardinal κ

/-- Halbeisen 3.D.finite_infinite_cardinal (bridge to Mathlib). variant: `IsInfiniteCardinal κ` holds
exactly when `Cardinal.aleph0 ≤ κ`. -/
theorem isInfiniteCardinal_iff (κ : Cardinal.{u}) :
    IsInfiniteCardinal κ ↔ Cardinal.aleph0 ≤ κ := by
  unfold IsInfiniteCardinal
  rw [isFiniteCardinal_iff_lt_aleph0, not_lt]

/-- Halbeisen 3.D.aleph. variant: an aleph is a cardinal of the form `ℵ_α = Cardinal.aleph α` for an
ordinal `α`. The book's clause that the cardinal contains a well-orderable set holds automatically in
Lean, where every cardinal is well-orderable; `isAleph_iff` identifies the alephs with the infinite
cardinals. -/
def IsAleph (κ : Cardinal.{u}) : Prop :=
  ∃ α : Ordinal.{u}, κ = Cardinal.aleph α

/-- Halbeisen 3.D.aleph (bridge to Mathlib). variant: the alephs are exactly the infinite cardinals,
via Mathlib's `Cardinal.mem_range_aleph_iff`. -/
theorem isAleph_iff (κ : Cardinal.{u}) : IsAleph κ ↔ IsInfiniteCardinal κ := by
  rw [isInfiniteCardinal_iff, ← Cardinal.mem_range_aleph_iff]
  exact ⟨fun ⟨α, h⟩ => ⟨α, h.symm⟩, fun ⟨α, h⟩ => ⟨α, h.symm⟩⟩

/-- Halbeisen 3.D.uncountable. variant: a set is uncountable when it is non-empty and there is no map
from `ω` onto it (Basic's `IsCountableBook`, which says that some `f : ℕ → α` has range the set);
bridged to Mathlib's `Set.Countable` by `isUncountable_iff`. -/
def IsUncountable {α : Type u} (A : Set α) : Prop :=
  A.Nonempty ∧ ¬ IsCountableBook A

/-- Halbeisen 3.D.uncountable (bridge to Mathlib). variant: `IsUncountable A` holds exactly when `A` is
non-empty and not `Set.Countable`. -/
theorem isUncountable_iff {α : Type u} (A : Set α) :
    IsUncountable A ↔ A.Nonempty ∧ ¬ A.Countable := by
  constructor
  · rintro ⟨hA, h⟩
    exact ⟨hA, fun hc => h ((isCountableBook_iff hA).2 hc)⟩
  · rintro ⟨hA, h⟩
    exact ⟨hA, fun hc => h ((isCountableBook_iff hA).1 hc)⟩

/-- Halbeisen 3.D.two_power_cardinal. mathlib: the power set of `A` has cardinality `2 ^ |A|`, which is
Mathlib's `Cardinal.mk_set`; the same identity serves `2^κ` for a cardinal `κ` (two_power_kappa). -/
theorem two_power_cardinal_eq {α : Type u} (A : Set α) :
    Cardinal.mk (Set ↥A) = (2 : Cardinal.{u}) ^ Cardinal.mk A :=
  Cardinal.mk_set

/-- Halbeisen 3.D.continuum. mathlib: the continuum `𝔠` is the cardinality of the real line, Mathlib's
`Cardinal.continuum`, with `Cardinal.mk_real`. -/
theorem continuum_eq_mk_real : Cardinal.continuum.{0} = Cardinal.mk ℝ :=
  Cardinal.mk_real.symm

/-! ### Cardinal arithmetic -/

/-- Halbeisen 3.D.cardinal_addition. mathlib: the sum of the cardinalities of `A` and `B` is the
cardinality of their disjoint union, Mathlib's `Cardinal.add_def`. -/
theorem cardinal_add_eq {α β : Type u} :
    Cardinal.mk α + Cardinal.mk β = Cardinal.mk (α ⊕ β) :=
  Cardinal.add_def α β

/-- Halbeisen 3.D.cardinal_multiplication. mathlib: the product of the cardinalities of `A` and `B` is
the cardinality of the Cartesian product, Mathlib's `Cardinal.mul_def`. -/
theorem cardinal_mul_eq {α β : Type u} :
    Cardinal.mk α * Cardinal.mk β = Cardinal.mk (α × β) :=
  Cardinal.mul_def α β

/-- Halbeisen 3.D.cardinal_power. mathlib: `κ^μ` is the cardinality of the set of functions from `μ` to
`κ`, Mathlib's `Cardinal.power_def`. -/
theorem cardinal_power_eq (α β : Type u) :
    Cardinal.mk α ^ Cardinal.mk β = Cardinal.mk (β → α) :=
  Cardinal.power_def α β

/-- Halbeisen 3.D.cardinal_sum. mathlib: the sum of a family of cardinals is the cardinality of a
disjoint union of sets of those sizes (Mathlib's `Cardinal.sum`, with `Cardinal.mk_sigma`). The empty
family gives `0`, the cardinality of the empty union, so no non-emptiness hypothesis is needed. -/
theorem cardinal_sum_eq {ι : Type u} (A : ι → Type u) :
    Cardinal.sum (fun i => Cardinal.mk (A i)) = Cardinal.mk (Σ i, A i) :=
  (Cardinal.mk_sigma A).symm

/-- Halbeisen 3.D.cardinal_sum (bridge to Mathlib). mathlib: for a pairwise disjoint family of sets, the
cardinality of its union is the sum of their cardinalities (Mathlib's `Cardinal.mk_iUnion_eq_sum_mk`),
the book's form of the definition. -/
theorem cardinal_sum_eq_mk_iUnion {α ι : Type u} (A : ι → Set α)
    (hA : Pairwise (Function.onFun Disjoint A)) :
    Cardinal.sum (fun i => Cardinal.mk (A i)) = Cardinal.mk (⋃ i, A i) :=
  (Cardinal.mk_iUnion_eq_sum_mk hA).symm

/-- Halbeisen 3.D.cardinal_product. mathlib: the product of a family of cardinals is the cardinality of
the product of sets of those sizes (Mathlib's `Cardinal.prod`, with `Cardinal.mk_pi`). The empty family
gives `1`, the cardinality of the one-point set of empty functions, so no non-emptiness hypothesis is
needed. -/
theorem cardinal_prod_eq {ι : Type u} (A : ι → Type u) :
    Cardinal.prod (fun i => Cardinal.mk (A i)) = Cardinal.mk (∀ i, A i) :=
  (Cardinal.mk_pi A).symm

/-- Halbeisen 3.D.successor_operator. mathlib: `κ⁺` is Mathlib's `Order.succ κ`, the least cardinal
strictly above `κ`; this lemma states the minimality part. -/
theorem succ_card_le {κ μ : Cardinal.{u}} (h : κ < μ) : Order.succ κ ≤ μ :=
  Order.succ_le_of_lt h

/-- Halbeisen 3.D.successor_operator (bridge to Mathlib). mathlib: `Order.succ κ` is the least element
of the cardinals strictly above `κ`, which is the book's definition of `κ⁺`. -/
theorem isLeast_succ_card (κ : Cardinal.{u}) :
    IsLeast {μ : Cardinal.{u} | κ < μ} (Order.succ κ) :=
  ⟨Order.lt_succ κ, fun _ h => Order.succ_le_of_lt h⟩

/-- Halbeisen 3.D.aleph_indexing. mathlib: the book's alephs satisfy `ω_0 = ω`, `ω_{α+1} = ω_α⁺` and
`ω_λ = ⋃_{δ<λ} ω_δ` for non-zero limit `λ`; these are Mathlib's `Cardinal.aleph` clauses for `Cardinal.aleph`
(`ℵ_`), with `λ` a non-zero limit given by `Order.IsSuccLimit`. -/
theorem aleph_indexing_clauses :
    Cardinal.aleph (0 : Ordinal.{u}) = Cardinal.aleph0 ∧
      (∀ α : Ordinal.{u}, Cardinal.aleph (α + 1) = Order.succ (Cardinal.aleph α)) ∧
      ∀ o : Ordinal.{u}, Order.IsSuccLimit o →
        Cardinal.aleph o = ⨆ δ : Set.Iio o, Cardinal.aleph δ.1 :=
  ⟨Cardinal.aleph_zero, fun α => (Cardinal.succ_aleph α).symm, fun _ ho => Cardinal.aleph_limit ho⟩

/-! ### Choice, well-ordering and regularity -/

/-- Halbeisen 3.D.choice_function. new: `f` is a choice function for the family `F` when every member of
`F` is non-empty and `f x ∈ x` for each `x ∈ F`. The book's map `f : F → ⋃F` is the total map
`Set α → α`; its values on `F` lie in `⋃F` automatically. -/
def IsChoiceFunction {α : Type u} (F : Set (Set α)) (f : Set α → α) : Prop :=
  (∀ x ∈ F, x.Nonempty) ∧ ∀ x ∈ F, f x ∈ x

/-- Halbeisen 3.D.choice_function. new: a family whose members are all inhabited admits a choice function
(a total map, selecting an element of each member). The hypothesis `Nonempty α` is needed only because a
total map `Set α → α` cannot exist into an empty type; it is automatic as soon as `F` has a member. -/
theorem exists_isChoiceFunction {α : Type u} [Nonempty α] (F : Set (Set α))
    (hF : ∀ x ∈ F, x.Nonempty) :
    ∃ f : Set α → α, IsChoiceFunction F f := by
  classical
  exact ⟨fun s => Classical.epsilon (fun a => a ∈ s), hF, fun x hx => Classical.epsilon_spec (hF x hx)⟩

/-- Halbeisen 3.D.axiom_of_choice. new: the Axiom of Choice, as a proposition about `ZFSet.{u}`: for
every set `F` that does not have the empty set as a member, some set `f` lies in the set of functions
from `F` to `⋃F` and satisfies `f(x) ∈ x` for every `x ∈ F`. -/
def ZFAx.Choice : Prop :=
  ∀ F : ZFSet.{u}, ∅ ∉ F → ∃ f : ZFSet.{u}, f ∈ ZFSet.funs F (ZFSet.sUnion F) ∧
    ∀ x ∈ F, ZFSet.app f x ∈ x

/-- Halbeisen 3.D.axiom_of_choice. new: the Axiom of Choice holds in `ZFSet`, witnessed by Mathlib's
`ZFSet.choice`: the selected element of each member is the value of the function. -/
theorem ZFAx.choice_holds : ZFAx.Choice.{u} := by
  intro F hF
  have hf : ZFSet.IsFunc F (ZFSet.sUnion F) (ZFSet.choice F) := ZFSet.choice_isFunc F hF
  refine ⟨ZFSet.choice F, ZFSet.mem_funs.2 hf, fun x hx => ?_⟩
  have hpair : ZFSet.pair x (Classical.epsilon fun z : ZFSet.{u} => z ∈ x) ∈ ZFSet.choice F := by
    unfold ZFSet.choice
    exact (@ZFSet.mem_map _ (Classical.allZFSetDefinable _) _ _).2 ⟨x, hx, rfl⟩
  rw [ZFSet.app_eq_of_pair_mem hf hpair]
  exact ZFSet.choice_mem_aux F hF x hx

/-- Halbeisen 3.D.well_ordering_principle. new: the Well-Ordering Principle, read at type level: every
subset of every type is well-orderable (Basic's `IsWellOrderableSet`). -/
def WellOrderingPrinciple : Prop :=
  ∀ (α : Type u) (A : Set α), IsWellOrderableSet A

/-- Halbeisen 3.D.well_ordering_principle. new: the Well-Ordering Principle holds in Lean, witnessed by
Mathlib's `WellOrderingRel` restricted to the set. -/
theorem wellOrderingPrinciple_holds : WellOrderingPrinciple.{u} := by
  intro α A
  refine ⟨{p | WellOrderingRel p.1 p.2}, ?_⟩
  rw [isWellOrderingOn_iff]
  exact (inferInstance : IsWellOrder _ (Subrel (WellOrderingRel (α := α)) (· ∈ A)))

/-- Halbeisen 3.D.order_type. variant: the order type of a well-ordering `R` of `A` is Mathlib's
`Ordinal.type` of the induced well-order on `↥A`; the hypothesis is Basic's `IsWellOrderingOn A R`.
Bridged to the cardinality of `A` by `orderType_card`. -/
noncomputable def orderType {α : Type u} (A : Set α) (R : Set (α × α)) (hR : IsWellOrderingOn A R) :
    Ordinal.{u} :=
  @Ordinal.type ↥A (fun x y : A => ((x : α), (y : α)) ∈ R) ((isWellOrderingOn_iff A R).1 hR)

/-- Halbeisen 3.D.order_type (bridge to Mathlib). variant: the order type of a well-ordering of `A` has
cardinality `|A|`, Mathlib's `Ordinal.card_type`. -/
theorem orderType_card {α : Type u} (A : Set α) (R : Set (α × α)) (hR : IsWellOrderingOn A R) :
    (orderType A R hR).card = Cardinal.mk A :=
  @Ordinal.card_type ↥A (fun x y : A => ((x : α), (y : α)) ∈ R) ((isWellOrderingOn_iff A R).1 hR)

/-- Halbeisen 3.D.order_type. new (set level): the order type of a well-ordering `R` of the members of
a pure set `A`, as a von Neumann ordinal. It is the set of the ordinal `Ordinal.type R`, computed on a
copy of `↥A` in universe `u` (`Shrink`), so that it lies in `ZFSet.{u}`; the uniqueness of the ordinal
order-isomorphic to `(A, R)` is Proposition 3.20, a separate item. -/
noncomputable def ZFSet.orderType (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) [IsWellOrder ↥A R] :
    ZFSet.{u} :=
  (Ordinal.type ((equivShrink.{u} ↥A).symm ⁻¹'o R)).toZFSet

/-- Halbeisen 3.D.order_type. new: the set-level order type is a von Neumann ordinal. -/
theorem ZFSet.isOrdinal_orderType (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) [IsWellOrder ↥A R] :
    (ZFSet.orderType A R).IsOrdinal :=
  ZFSet.isOrdinal_toZFSet _

/-- Halbeisen 3.D.order_type (bridge to Mathlib). new: the ordinal of the set-level order type, lifted
to the universe of `↥A`, is Mathlib's `Ordinal.type R`. -/
theorem ZFSet.lift_rank_orderType (A : ZFSet.{u}) (R : ↥A → ↥A → Prop) [IsWellOrder ↥A R] :
    Ordinal.lift.{u + 1} (ZFSet.orderType A R).rank = Ordinal.type R := by
  rw [ZFSet.orderType, Ordinal.rank_toZFSet, Ordinal.type_lift_preimage]
  exact Ordinal.lift_id'.{u, u + 1} _

/-- Halbeisen 3.D.cardinal_number. new (set level): the rank `β₀` of the Scott cardinal of a pure set `A`,
the least ordinal `β` such that some pure set in `V_β` is equinumerous with `A`. It is well defined because
`A` itself lies in some `V_β` (Mathlib's `ZFSet.exists_mem_vonNeumann`). -/
noncomputable def ZFSet.scottRank (A : ZFSet.{u}) : Ordinal.{u} :=
  sInf {β : Ordinal.{u} | ∃ B : ZFSet.{u}, B ∈ ZFSet.vonNeumann β ∧ ZFSet.Equinumerous B A}

/-- Halbeisen 3.D.cardinal_number. new: the rank `ZFSet.scottRank A` is attained by a pure set equinumerous
with `A`. -/
theorem ZFSet.scottRank_spec (A : ZFSet.{u}) :
    ∃ B : ZFSet.{u}, B ∈ ZFSet.vonNeumann (ZFSet.scottRank A) ∧ ZFSet.Equinumerous B A := by
  obtain ⟨o, ho⟩ := ZFSet.exists_mem_vonNeumann A
  have hne : {β : Ordinal.{u} | ∃ B : ZFSet.{u}, B ∈ ZFSet.vonNeumann β ∧ ZFSet.Equinumerous B A}.Nonempty :=
    ⟨o, A, ho, ⟨Equiv.refl _⟩⟩
  exact csInf_mem hne

/-- Halbeisen 3.D.cardinal_number. new (set level): the Scott cardinal of a pure set `A` is the set of pure
sets `B` in `V_β₀`, where `β₀` is `ZFSet.scottRank A`, that have a bijection with `A`. It is a set by
construction, which is the point of the definition. -/
noncomputable def ZFSet.scottCard (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun B => ZFSet.Equinumerous B A) (ZFSet.vonNeumann (ZFSet.scottRank A))

/-- Halbeisen 3.D.cardinal_number. new: membership in the Scott cardinal of `A`. -/
theorem ZFSet.mem_scottCard_iff {A B : ZFSet.{u}} :
    B ∈ ZFSet.scottCard A ↔ B ∈ ZFSet.vonNeumann (ZFSet.scottRank A) ∧ ZFSet.Equinumerous B A :=
  ZFSet.mem_sep

/-- Halbeisen 3.D.cardinal_number. new: the Scott cardinal of every pure set has a member, so its value is
never the junk empty set for want of a witness. -/
theorem ZFSet.scottCard_nonempty (A : ZFSet.{u}) : ∃ B : ZFSet.{u}, B ∈ ZFSet.scottCard A := by
  obtain ⟨B, hB, hE⟩ := ZFSet.scottRank_spec A
  exact ⟨B, ZFSet.mem_scottCard_iff.2 ⟨hB, hE⟩⟩

/-- Halbeisen 3.D.cardinal_number. new: two pure sets have the same Scott cardinal exactly when some
bijection joins them. -/
theorem ZFSet.scottCard_eq_iff (A B : ZFSet.{u}) :
    ZFSet.scottCard A = ZFSet.scottCard B ↔ ZFSet.Equinumerous A B := by
  constructor
  · intro h
    obtain ⟨C, hC⟩ := ZFSet.scottCard_nonempty A
    have hCB := hC
    rw [h] at hCB
    obtain ⟨-, ⟨eA⟩⟩ := ZFSet.mem_scottCard_iff.1 hC
    obtain ⟨-, ⟨eB⟩⟩ := ZFSet.mem_scottCard_iff.1 hCB
    exact ⟨eA.symm.trans eB⟩
  · rintro ⟨e⟩
    have key : ∀ C : ZFSet.{u}, ZFSet.Equinumerous C A ↔ ZFSet.Equinumerous C B :=
      fun C => ⟨fun ⟨f⟩ => ⟨f.trans e⟩, fun ⟨f⟩ => ⟨f.trans e.symm⟩⟩
    have hrank : ZFSet.scottRank A = ZFSet.scottRank B := by
      unfold ZFSet.scottRank
      simp_rw [key]
    unfold ZFSet.scottCard
    rw [hrank]
    simp_rw [key]

/-- Halbeisen 3.D.mirimanoff_regular. new: a pure set `x` is regular in Mirimanoff's sense when no infinite
descending sequence `x = x₀ ∋ x₁ ∋ x₂ ∋ …` starts at it; the book's "every descending sequence is finite"
says exactly that. -/
def ZFSet.MirimanoffRegular (x : ZFSet.{u}) : Prop :=
  ¬ ∃ f : ℕ → ZFSet.{u}, f 0 = x ∧ ∀ n, f (n + 1) ∈ f n

/-- Halbeisen 3.D.axiom_regularity. new: the Axiom of Regularity, as a proposition: every pure set is
Mirimanoff regular. It is not proved here; its content is the book's derivation from Foundation. -/
def ZFAx.Regularity : Prop :=
  ∀ x : ZFSet.{u}, ZFSet.MirimanoffRegular x

end Halbeisen
