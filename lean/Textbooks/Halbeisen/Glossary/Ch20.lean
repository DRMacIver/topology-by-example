/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06
import Halbeisen.Glossary.Ch04
import Halbeisen.Glossary.Ch09
import Halbeisen.Glossary.Ch10
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch14
import Halbeisen.Glossary.Ch05

/-!
# Halbeisen glossary, Chapter 20: Suslin's Problem

This file gives the vocabulary of Chapter 20: linear orders (dense, unbounded, complete, separable,
chain condition), Suslin's Problem and Suslin lines, trees with their levels, heights, branches and
anti-chains, Suslin and Aronszajn trees, and the tree `T_ω₁` built from a family of finite
approximations together with its composition with a real. Conventions fixed by the chapter's
opening paragraphs and section openings:

* A linearly ordered set is a type `P` with a `LinearOrder` instance, and its strict order is `<`.
  The chapter's sets are arbitrary, so the general notions live in `Type u` for any universe `u`.
* Dense is Mathlib's `DenselyOrdered`; unbounded means every element has a strictly smaller and a
  strictly larger element (`NoMinOrder` and `NoMaxOrder`); complete means every non-empty subset
  bounded above and below has a supremum and an infimum, which for a linear order is the same as
  Dedekind completeness (`isCompleteLinOrder_iff`).
* "Countable" means `Set.Countable` (finite or countably infinite). A linear order is separable
  when some countable set of its elements meets every non-empty open interval.
* The chain condition for a linear order is `LinOrderCCC`: a collection of non-empty open
  intervals, no two of which overlap, has only countably many members. It is not Chapter 14's
  `CCC`, which is about forcing posets.
* Suslin's Problem is asked about non-empty linear orders: the empty order meets every hypothesis
  vacuously and is not isomorphic to `ℝ` (suspected erratum of the book, recorded in the review).
* A tree is a relation `lt : T → T → Prop` on a type `T` (the book's `<`). `IsOrderTree lt` says
  `lt` is a strict partial order whose predecessor sets are well-ordered by `lt` and whose zeroth
  level is a single element (the root), the chapter's standing requirement.
* `predecessors lt x` is `{y | y < x}`; `treeAbove lt x` is the book's `T_x`; `treeOrderType lt x`
  is the order type `o.t.(x)`; `level lt α` is the `α`-th level `T|_α`; `height lt` is the
  supremum of `o.t.(x) + 1`, which in a tree is the least `α` with an empty level
  (`height_eq_sInf`).
* Ordinals are `Ordinal.{u}`. The first uncountable ordinal is `omegaOne` (Chapter 5, at universe
  zero) and `omegaOneAt` at any universe; the two agree by `omegaOneAt_zero`.
* A branch is a maximal linearly ordered subset (`IsBranch`). Its length is the order type of the
  branch (`IsBranchLength`), and it is countable when that order type is countable
  (`IsCountableBranch`), that is, when the branch is a countable set
  (`isCountableBranch_iff_countable`).
* An anti-chain is a set of pairwise incomparable elements; it is Mathlib's `IsAntichain lt A`,
  with the relation `lt`. This is not Chapter 14's forcing antichain.
* The sequence of Lemma 20.5 is a function `e : Ordinal → Ordinal → ℕ` whose values `e α ξ` matter
  for `ξ < α < ω₁` (`IsLemma205Sequence e`). Its third clause is required for every `α < ω₁`; the
  book's text says `α ∈ ω`, a suspected misprint, since the proof uses the clause at infinite `α`.
* A function with ordinal domain `α` is a pair `(α, η)` with `η` zero outside `α`; the composition
  `x ∘ η` for a real `x : ℕ → ℕ` is `composeFn`.

No notion of this file leaves out a condition of the book's definition.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

open Set

/-! ### Linear orders -/

/-- Halbeisen 20.D.dense. Mathlib's `DenselyOrdered` is the book's density notion. This lemma
restates it in the book's form. mathlib. -/
theorem denselyOrdered_iff_book (P : Type u) [LinearOrder P] :
    DenselyOrdered P ↔ ∀ a b : P, a < b → ∃ c : P, a < c ∧ c < b :=
  ⟨fun h a b hab => h.dense a b hab, fun h => ⟨fun a b hab => h a b hab⟩⟩

/-- Halbeisen 20.D.unbounded. A linearly ordered set is unbounded when every element has a strictly
smaller element and a strictly larger element. variant: bridged to Mathlib's `NoMinOrder` and
`NoMaxOrder` by `isUnboundedLinOrder_iff_noMinOrder_noMaxOrder`. -/
def IsUnboundedLinOrder (P : Type u) [LinearOrder P] : Prop :=
  ∀ a : P, (∃ b₀ : P, b₀ < a) ∧ ∃ b₁ : P, a < b₁

/-- Halbeisen 20.D.unbounded (bridge). Unboundedness is Mathlib's pair of classes `NoMinOrder` and
`NoMaxOrder`. variant. -/
theorem isUnboundedLinOrder_iff_noMinOrder_noMaxOrder (P : Type u) [LinearOrder P] :
    IsUnboundedLinOrder P ↔ NoMinOrder P ∧ NoMaxOrder P :=
  ⟨fun h => ⟨⟨fun a => (h a).1⟩, ⟨fun a => (h a).2⟩⟩,
    fun h a => ⟨h.1.exists_lt a, h.2.exists_gt a⟩⟩

/-- Halbeisen 20.D.complete. A linearly ordered set is complete when every non-empty subset that is
bounded above and below has a supremum and an infimum. variant: Mathlib's
`ConditionallyCompleteLinearOrder` carries the suprema as data; as a property the book's notion is
Dedekind completeness (`isCompleteLinOrder_iff`), and every conditionally complete linear order is
complete (`isCompleteLinOrder_of_conditionallyCompleteLinearOrder`). -/
def IsCompleteLinOrder (P : Type u) [LinearOrder P] : Prop :=
  ∀ S : Set P, S.Nonempty → BddAbove S → BddBelow S → (∃ s, IsLUB S s) ∧ ∃ i, IsGLB S i

/-- Halbeisen 20.D.complete (bridge). Completeness in the book's sense is the same as asking for a
least upper bound of every non-empty set bounded above and a greatest lower bound of every
non-empty set bounded below. variant. -/
theorem isCompleteLinOrder_iff (P : Type u) [LinearOrder P] :
    IsCompleteLinOrder P ↔
      (∀ S : Set P, S.Nonempty → BddAbove S → ∃ s, IsLUB S s) ∧
        ∀ S : Set P, S.Nonempty → BddBelow S → ∃ i, IsGLB S i := by
  constructor
  · intro h
    refine ⟨fun S hne hA => ?_, fun S hne hB => ?_⟩
    · obtain ⟨s₀, hs₀⟩ := hne
      obtain ⟨⟨u, hu⟩, -⟩ := h (S ∩ Ici s₀) ⟨s₀, hs₀, le_rfl⟩ (hA.mono inter_subset_left)
        ⟨s₀, fun x hx => hx.2⟩
      refine ⟨u, fun x hx => ?_, fun v hv => hu.2 fun x hx => hv hx.1⟩
      rcases le_total s₀ x with hle | hle
      · exact hu.1 ⟨hx, hle⟩
      · exact hle.trans (hu.1 ⟨hs₀, le_rfl⟩)
    · obtain ⟨s₀, hs₀⟩ := hne
      obtain ⟨-, ⟨i, hi⟩⟩ := h (S ∩ Iic s₀) ⟨s₀, hs₀, le_rfl⟩ ⟨s₀, fun x hx => hx.2⟩
        (hB.mono inter_subset_left)
      refine ⟨i, fun x hx => ?_, fun v hv => hi.2 fun x hx => hv hx.1⟩
      rcases le_total x s₀ with hle | hle
      · exact hi.1 ⟨hx, hle⟩
      · exact (hi.1 ⟨hs₀, le_rfl⟩).trans hle
  · rintro ⟨h₁, h₂⟩ S hne hA hB
    exact ⟨h₁ S hne hA, h₂ S hne hB⟩

/-- Halbeisen 20.D.complete (bridge). A conditionally complete linear order is complete in the
book's sense. variant. -/
theorem isCompleteLinOrder_of_conditionallyCompleteLinearOrder (P : Type u)
    [ConditionallyCompleteLinearOrder P] : IsCompleteLinOrder P :=
  fun S hne hA hB => ⟨⟨sSup S, isLUB_csSup hne hA⟩, ⟨sInf S, isGLB_csInf hne hB⟩⟩

/-- Halbeisen 20.D.separable (the notion "dense in `P`" of Lemma 20.1). A subset `Q` of a linear
order is order-dense when it has an element strictly between any two elements `x < y`. new. -/
def IsOrderDenseSubset {P : Type u} [LinearOrder P] (Q : Set P) : Prop :=
  ∀ x y : P, x < y → ∃ z ∈ Q, x < z ∧ z < y

/-- Halbeisen 20.D.separable. A linearly ordered set is separable when some countable set of its
elements has an element strictly between any two elements of the set. new: Mathlib's
`TopologicalSpace.IsSeparable` is a topological notion and does not apply. -/
def IsSeparableLinOrder (P : Type u) [LinearOrder P] : Prop :=
  ∃ C : Set P, C.Countable ∧ ∀ a b : P, a < b → ∃ c ∈ C, a < c ∧ c < b

/-- Halbeisen 20.D.separable (bridge). Separable means having a countable order-dense subset.
new. -/
theorem isSeparableLinOrder_iff (P : Type u) [LinearOrder P] :
    IsSeparableLinOrder P ↔ ∃ C : Set P, C.Countable ∧ IsOrderDenseSubset C :=
  Iff.rfl

/-- Halbeisen 20.D.ccc. A linearly ordered set has the chain condition when each set of non-empty
open intervals, no two of which overlap, is countable. new: this is the chain condition of linear
orders; Chapter 14's `CCC` is the condition on forcing posets. -/
def LinOrderCCC (P : Type u) [LinearOrder P] : Prop :=
  ∀ F : Set (Set P), (∀ I ∈ F, (∃ a b : P, I = Ioo a b) ∧ I.Nonempty) →
    F.PairwiseDisjoint id → F.Countable

/-- Halbeisen 20.D.suslin_problem. Suslin's Problem as a proposition: every non-empty, dense,
unbounded, complete linear order that satisfies the chain condition is order-isomorphic to the real
line. new: the book poses the question and asserts neither answer. The book does not say
"non-empty", but the empty order satisfies the four conditions vacuously and is not isomorphic to
`ℝ`, so the question is read for non-empty orders (suspected erratum). -/
def SuslinProblem : Prop :=
  ∀ (P : Type u) [LinearOrder P], Nonempty P → DenselyOrdered P → IsUnboundedLinOrder P →
    IsCompleteLinOrder P → LinOrderCCC P → Nonempty (P ≃o ℝ)

/-- Halbeisen 20.D.suslin_line. A Suslin line is a linear order that is dense, unbounded, complete
and satisfies the chain condition, but is not separable. new. -/
def IsSuslinLine (P : Type u) [LinearOrder P] : Prop :=
  DenselyOrdered P ∧ IsUnboundedLinOrder P ∧ IsCompleteLinOrder P ∧ LinOrderCCC P ∧
    ¬ IsSeparableLinOrder P

/-- Halbeisen 20.D.suslin_line (sanity check). The real line is unbounded. new. -/
theorem real_isUnboundedLinOrder : IsUnboundedLinOrder ℝ :=
  (isUnboundedLinOrder_iff_noMinOrder_noMaxOrder ℝ).2 ⟨inferInstance, inferInstance⟩

/-- Halbeisen 20.D.suslin_line (sanity check). The real line is complete. new. -/
theorem real_isCompleteLinOrder : IsCompleteLinOrder ℝ :=
  isCompleteLinOrder_of_conditionallyCompleteLinearOrder ℝ

/-- Halbeisen 20.D.suslin_line (sanity check). The real line is separable, through the rationals,
so it is not a Suslin line. new. -/
theorem real_isSeparableLinOrder : IsSeparableLinOrder ℝ :=
  ⟨Set.range ((↑) : ℚ → ℝ), Set.countable_range _, fun _ _ hab => by
    obtain ⟨q, h₁, h₂⟩ := exists_rat_btwn hab
    exact ⟨q, ⟨q, rfl⟩, h₁, h₂⟩⟩

/-- Halbeisen 20.D.dedekind_cut. A Dedekind cut of `Q` is a splitting of `Q` into two non-empty
pieces `(A, B)`, with each element of `A` below each element of `B`, and with the infimum of `B`
in `B` whenever that infimum exists. new. -/
def IsDedekindCut {Q : Type u} [LinearOrder Q] (A B : Set Q) : Prop :=
  Disjoint A B ∧ A.Nonempty ∧ B.Nonempty ∧ A ∪ B = Set.univ ∧ (∀ a ∈ A, ∀ b ∈ B, a < b) ∧
    ∀ i : Q, IsGLB B i → i ∈ B

/-! ### The ordinal ω₁ at any universe -/

/-- Halbeisen 20.D.suslin_tree (named object ω₁). The first uncountable ordinal, at universe `u`.
variant: the universe-polymorphic copy of Chapter 5's `omegaOne`; they agree at universe zero by
`omegaOneAt_zero`. -/
noncomputable def omegaOneAt : Ordinal.{u} :=
  (Cardinal.aleph 1).ord

/-- Halbeisen 20.D.suslin_tree (named object ω₁, bridge). At universe zero the copy is Chapter 5's
`omegaOne`. variant. -/
theorem omegaOneAt_zero : omegaOneAt.{0} = omegaOne := rfl

/-! ### Trees, levels, height, branches -/

namespace OrderTree

variable {T : Type u}

/-- Halbeisen 20.D.tree (the predecessors of `x`). The set `{y | y < x}`. new. -/
def predecessors (lt : T → T → Prop) (x : T) : Set T :=
  {y | lt y x}

/-- Halbeisen 20.D.immediate_successors (the set `T_x`). The elements strictly above `x`. new. -/
def treeAbove (lt : T → T → Prop) (x : T) : Set T :=
  {y | lt x y}

/-- Halbeisen 20.D.immediate_successors. The immediate successors of `x`: the elements strictly
above `x` with no element strictly between. new. -/
def immediateSuccessors (lt : T → T → Prop) (x : T) : Set T :=
  {y | y ∈ treeAbove lt x ∧ ¬ ∃ z, z ∈ treeAbove lt x ∧ lt z y}

open Classical in
/-- Halbeisen 20.D.order_type_notation. The order type `o.t.(x)` of the predecessors of `x`, which
is well-ordered in a tree. When the predecessors are not well-ordered (never the case in a tree) the
value is `0`; the bridge `treeOrderType_eq` gives the value on the well-ordered case. variant:
Mathlib's `Ordinal.type`, with the instance taken from the well-ordering hypothesis. -/
noncomputable def treeOrderType (lt : T → T → Prop) (x : T) : Ordinal.{u} :=
  if h : IsWellOrder {y // lt y x} (fun a b => lt a.1 b.1) then
    @Ordinal.type {y // lt y x} (fun a b => lt a.1 b.1) h
  else 0

/-- Halbeisen 20.D.order_type_notation (bridge). When the predecessors of `x` are well-ordered, the
value of `treeOrderType` is Mathlib's `Ordinal.type` of them. variant. -/
theorem treeOrderType_eq (lt : T → T → Prop) (x : T)
    (h : IsWellOrder {y // lt y x} (fun a b => lt a.1 b.1)) :
    treeOrderType lt x = @Ordinal.type {y // lt y x} (fun a b => lt a.1 b.1) h := by
  unfold treeOrderType
  split_ifs
  rfl

/-- Halbeisen 20.D.level. The `α`-th level `T|_α` of a relation `lt`: the elements whose order type
is `α`. new. -/
def level (lt : T → T → Prop) (α : Ordinal.{u}) : Set T :=
  {x | treeOrderType lt x = α}

/-- Halbeisen 20.D.root. The chapter's standing requirement on trees: the zeroth level has exactly
one element. new. -/
def HasRoot (lt : T → T → Prop) : Prop :=
  ∃ r : T, level lt 0 = {r}

/-- Halbeisen 20.D.root. `r` is the root: the zeroth level is `{r}`. new. -/
def IsRoot (lt : T → T → Prop) (r : T) : Prop :=
  level lt 0 = {r}

/-- Halbeisen 20.D.tree. A tree: `lt` is a strict partial order, the predecessors of each element
are well-ordered by `lt`, and the zeroth level has exactly one element (the chapter's standing
requirement 20.D.root). new: Mathlib has no order-theoretic tree notion on a relation. -/
def IsOrderTree (lt : T → T → Prop) : Prop :=
  IsStrictOrder T lt ∧ (∀ x : T, IsWellOrder {y // lt y x} (fun a b => lt a.1 b.1)) ∧ HasRoot lt

/-- Halbeisen 20.D.height. The height of a relation `lt`: the supremum of `o.t.(x) + 1` over all
elements, the book's second formula. new: in a tree it is the least `α` whose level is empty, the
book's first formula (`height_eq_sInf`). -/
noncomputable def height (lt : T → T → Prop) : Ordinal.{u} :=
  ⨆ x : T, treeOrderType lt x + 1

/-- Halbeisen 20.D.height (bridge). The level at the height is empty. new. -/
theorem level_height_eq_empty (lt : T → T → Prop) : level lt (height lt) = ∅ := by
  ext x
  constructor
  · intro hx
    have hx' : treeOrderType lt x = height lt := hx
    have hle : treeOrderType lt x + 1 ≤ height lt :=
      le_ciSup Ordinal.bddAbove_of_small x
    rw [hx'] at hle
    exact absurd hle (not_le.mpr (lt_add_one _))
  · intro hx
    simp at hx

/-- Halbeisen 20.D.height (auxiliary). When `lt` is transitive and the predecessors of every
element are well-ordered, every level below a non-empty level is non-empty. new. -/
theorem level_nonempty_of_lt {lt : T → T → Prop} (htr : ∀ a b c, lt a b → lt b c → lt a c)
    (hwo : ∀ x : T, IsWellOrder {y // lt y x} (fun a b => lt a.1 b.1))
    {α β : Ordinal.{u}} (hαβ : α < β) (hβ : (level lt β).Nonempty) : (level lt α).Nonempty := by
  obtain ⟨x, hx⟩ := hβ
  have := hwo x
  have hx' : treeOrderType lt x = β := hx
  rw [treeOrderType_eq lt x (hwo x)] at hx'
  have hα : α < @Ordinal.type {y // lt y x} (fun a b => lt a.1 b.1) (hwo x) := hx' ▸ hαβ
  let y := Ordinal.enum (fun a b : {y // lt y x} => lt a.1 b.1) ⟨α, hα⟩
  refine ⟨y.1, ?_⟩
  show treeOrderType lt y.1 = α
  have := hwo y.1
  rw [treeOrderType_eq lt y.1 (hwo y.1)]
  have key : Ordinal.typein (fun a b : {y // lt y x} => lt a.1 b.1) y = α :=
    Ordinal.typein_enum _ hα
  rw [← key, ← Ordinal.type_subrel]
  exact RelIso.ordinalType_congr
    { toFun := fun z => ⟨⟨z.1, htr _ _ _ z.2 y.2⟩, z.2⟩
      invFun := fun z => ⟨z.1.1, z.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_rel_iff' := Iff.rfl }

/-- Halbeisen 20.D.height (bridge). In a tree, the height is the least ordinal whose level is
empty, the book's first formula. new. -/
theorem height_eq_sInf {lt : T → T → Prop} (h : IsOrderTree lt) :
    height lt = sInf {α : Ordinal.{u} | level lt α = ∅} := by
  obtain ⟨hso, hwo, -⟩ := h
  apply le_antisymm
  · refine le_csInf ⟨height lt, level_height_eq_empty lt⟩ fun α hα => ?_
    refine ciSup_le' fun x => ?_
    rw [Order.add_one_le_iff]
    by_contra hlt
    rcases (not_lt.mp hlt).lt_or_eq with h' | h'
    · obtain ⟨y, hy⟩ := level_nonempty_of_lt (fun a b c => hso.trans a b c) hwo h' ⟨x, rfl⟩
      rw [hα] at hy
      exact hy
    · have hx : x ∈ level lt α := h'.symm
      rw [hα] at hx
      exact hx
  · exact csInf_le' (level_height_eq_empty lt)

/-- Halbeisen 20.D.branch. A linearly ordered subset of `T` (any two distinct elements are
comparable under `lt`). new. -/
def IsLinearSubset (lt : T → T → Prop) (s : Set T) : Prop :=
  ∀ x ∈ s, ∀ y ∈ s, x ≠ y → lt x y ∨ lt y x

/-- Halbeisen 20.D.branch. A branch is a maximal linearly ordered subset. new. -/
def IsBranch (lt : T → T → Prop) (b : Set T) : Prop :=
  IsLinearSubset lt b ∧ ∀ c : Set T, IsLinearSubset lt c → b ⊆ c → c ⊆ b

/-- Halbeisen 20.D.branch_length. The branch `b` is well-ordered by `lt` with order type `α`. new:
the book's length of a branch, stated as a relation because a branch need not be known to be
well-ordered in advance. -/
def IsBranchLength (lt : T → T → Prop) (b : Set T) (α : Ordinal.{u}) : Prop :=
  ∃ h : IsWellOrder ↥b (fun x y : ↥b => lt x y), @Ordinal.type ↥b (fun x y : ↥b => lt x y) h = α

/-- Halbeisen 20.D.branch_length. A branch is countable when its length is a countable ordinal,
that is, when the set of smaller ordinals is countable. new. -/
def IsCountableBranch (lt : T → T → Prop) (b : Set T) : Prop :=
  ∃ α : Ordinal.{u}, IsBranchLength lt b α ∧ (Set.Iio α).Countable

/-- Halbeisen 20.D.branch_length (bridge). The length of a well-ordered branch is a countable
ordinal exactly when the branch is a countable set. new. -/
theorem countable_Iio_iff_of_isBranchLength {lt : T → T → Prop} {b : Set T} {α : Ordinal.{u}}
    (h : IsBranchLength lt b α) : (Set.Iio α).Countable ↔ b.Countable := by
  obtain ⟨hw, rfl⟩ := h
  rw [← Cardinal.le_aleph0_iff_set_countable, ← Cardinal.le_aleph0_iff_set_countable,
    Ordinal.cardinalMk_Iio, @Ordinal.card_type _ _ hw, Cardinal.lift_le_aleph0]

/-- Halbeisen 20.D.branch_length (bridge). A well-ordered branch is countable in the book's sense
exactly when it is a countable set. new. -/
theorem isCountableBranch_iff_countable {lt : T → T → Prop} {b : Set T} {α : Ordinal.{u}}
    (h : IsBranchLength lt b α) : IsCountableBranch lt b ↔ b.Countable :=
  ⟨fun ⟨_, h', hc⟩ => (countable_Iio_iff_of_isBranchLength h').1 hc,
    fun hb => ⟨α, h, (countable_Iio_iff_of_isBranchLength h).2 hb⟩⟩

/-- Halbeisen 20.D.antichain. The book's anti-chain is Mathlib's `IsAntichain lt A`: any two distinct
elements are incomparable. mathlib. -/
theorem isAntichain_book_def (lt : T → T → Prop) (A : Set T) :
    IsAntichain lt A ↔ ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬ lt x y ∧ ¬ lt y x :=
  ⟨fun h _ hx _ hy hxy => ⟨h hx hy hxy, h hy hx hxy.symm⟩,
    fun h x hx y hy hxy => (h x hx y hy hxy).1⟩

/-- Halbeisen 20.D.suslin_tree. A Suslin tree is a tree (root included) of height `ω₁` in which
every branch is countable and every anti-chain is countable. new. -/
def IsSuslinTree (lt : T → T → Prop) : Prop :=
  IsOrderTree lt ∧ height lt = omegaOneAt ∧
    (∀ b : Set T, IsBranch lt b → IsCountableBranch lt b) ∧
    ∀ A : Set T, IsAntichain lt A → A.Countable

/-- Halbeisen 20.D.aronszajn_tree. An Aronszajn tree is a tree (root included) of height `ω₁` in
which every branch is countable and every level is countable. new. -/
def IsAronszajnTree (lt : T → T → Prop) : Prop :=
  IsOrderTree lt ∧ height lt = omegaOneAt ∧
    (∀ b : Set T, IsBranch lt b → IsCountableBranch lt b) ∧
    ∀ α : Ordinal.{u}, (level lt α).Countable

end OrderTree

/-! ### Lemma 20.5 and the tree `T_ω₁` -/

/-- Halbeisen 20.D.t_omega1 (named object: the sequence of Lemma 20.5). The sequence `e` with the
three clauses of the lemma, where `e α ξ` is meaningful for `ξ < α < ω₁`: each `e α` is injective on
`α`; for `α < β < ω₁`, `e α` and `e β` disagree at only finitely many points of `α`; and for each
`α < ω₁`, infinitely many naturals are missed by `e α` on `α`. The book's third clause says
`α ∈ ω`, under which it is automatic; its proof uses the clause for infinite `α`, so it is required
here for every `α < ω₁` (suspected misprint). new. -/
def IsLemma205Sequence (e : Ordinal.{0} → Ordinal.{0} → ℕ) : Prop :=
  (∀ α < omegaOne, Set.InjOn (e α) (Set.Iio α)) ∧
    (∀ α β : Ordinal.{0}, α < β → β < omegaOne → {ξ | ξ < α ∧ e α ξ ≠ e β ξ}.Finite) ∧
    ∀ α < omegaOne, (Set.univ \ e α '' Set.Iio α).Infinite

/-- Halbeisen 20.D.composition_with_real (order on functions with ordinal domain). For pairs
`(α, η)` with `η` zero outside `α`: `p < q` when `α` is a proper initial part of `β` and `q` extends
`p`. new: this is the book's order `η < η'`, with the domain given as the first coordinate. -/
def ordinalFunLT (p q : Ordinal.{0} × (Ordinal.{0} → ℕ)) : Prop :=
  p.1 < q.1 ∧ ∀ ξ < p.1, q.2 ξ = p.2 ξ

/-- Halbeisen 20.D.t_omega1. The elements of `T_ω₁` as pairs `(α, η)`: `α < ω₁`, `η` is an injection
of `α` into `ω` (zero outside `α`), and `η` differs from `e_α` on finitely many points of `α`.
new. -/
def tOmega1Set (e : Ordinal.{0} → Ordinal.{0} → ℕ) : Set (Ordinal.{0} × (Ordinal.{0} → ℕ)) :=
  {p | p.1 < omegaOne ∧ (∀ ξ, p.1 ≤ ξ → p.2 ξ = 0) ∧ Set.InjOn p.2 (Set.Iio p.1) ∧
    {ξ | ξ < p.1 ∧ p.2 ξ ≠ e p.1 ξ}.Finite}

/-- Halbeisen 20.D.t_omega1. The type of `T_ω₁`, the elements of `tOmega1Set`. new. -/
def TOmega1 (e : Ordinal.{0} → Ordinal.{0} → ℕ) : Type 1 :=
  ↥(tOmega1Set e)

/-- Halbeisen 20.D.t_omega1. The order `<` on `T_ω₁`: the restriction of `ordinalFunLT`. new. -/
def tOmega1Lt (e : Ordinal.{0} → Ordinal.{0} → ℕ) : TOmega1 e → TOmega1 e → Prop :=
  fun a b => ordinalFunLT a.1 b.1

open Classical in
/-- Halbeisen 20.D.composition_with_real (the map `η ↦ x ∘ η`). For a real `x : ℕ → ℕ` and a pair
`(α, η)`, the pair `(α, x ∘ η)`, with values zero outside `α`. new. -/
noncomputable def composeFn (x : ℕ → ℕ) (p : Ordinal.{0} × (Ordinal.{0} → ℕ)) :
    Ordinal.{0} × (Ordinal.{0} → ℕ) :=
  (p.1, fun ξ => if ξ < p.1 then x (p.2 ξ) else 0)

/-- Halbeisen 20.D.composition_with_real (the set `x ∘ T_ω₁`). The set of all `x ∘ η` for `η ∈ T_ω₁`.
new. -/
noncomputable def composedSet (x : ℕ → ℕ) (e : Ordinal.{0} → Ordinal.{0} → ℕ) :
    Set (Ordinal.{0} × (Ordinal.{0} → ℕ)) :=
  (composeFn x) '' tOmega1Set e

/-- Halbeisen 20.D.composition_with_real. The type of `x ∘ T_ω₁`, a subset of pairs, which may
contain several `η` with the same image. new. -/
def composedTree (x : ℕ → ℕ) (e : Ordinal.{0} → Ordinal.{0} → ℕ) : Type 1 :=
  ↥(composedSet x e)

/-- Halbeisen 20.D.composition_with_real. The order on `x ∘ T_ω₁`: the restriction of
`ordinalFunLT`. new. -/
def composedTreeLt (x : ℕ → ℕ) (e : Ordinal.{0} → Ordinal.{0} → ℕ) :
    composedTree x e → composedTree x e → Prop :=
  fun a b => ordinalFunLT a.1 b.1

/-- Halbeisen 20.D.composition_with_real (bridge). Composing with the identity real returns
`T_ω₁`, as a set of pairs. new: a consistency check of the normalisation of the values outside the
domain. -/
theorem composeFn_id_of_zero_outside (p : Ordinal.{0} × (Ordinal.{0} → ℕ))
    (h : ∀ ξ, p.1 ≤ ξ → p.2 ξ = 0) : composeFn id p = p := by
  refine Prod.ext rfl (funext fun ξ => ?_)
  by_cases hξ : ξ < p.1
  · simp [composeFn, hξ]
  · simp [composeFn, hξ, h ξ (not_lt.mp hξ)]

/-- Halbeisen 20.D.composition_with_real (bridge). Composing `T_ω₁` with the identity real gives
`T_ω₁` back, as a set of pairs. new. -/
theorem composedSet_id (e : Ordinal.{0} → Ordinal.{0} → ℕ) :
    composedSet id e = tOmega1Set e := by
  ext q
  constructor
  · rintro ⟨p, hp, rfl⟩
    rw [composeFn_id_of_zero_outside p hp.2.1]
    exact hp
  · intro hq
    exact ⟨q, hq, composeFn_id_of_zero_outside q hq.2.1⟩

end Halbeisen
