/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplittingCompacta.Space
import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Systems built along a well-ordered set of stages

Every node of the tree of countable binary sequences has a *stage*, a member of a well-ordered set
`L`, which increases strictly along each branch. In the intended models the stages are those of a
finite support iteration, the stage of a node is one at which the node and the reals of its
restrictions are present, and the real of the node is generic over that stage. The length of the
iteration may be `ω₁` or larger.

Suppose that the reals of the nodes in an uncountable family omit one value at all large levels of
the other members. The system is *staged* if such families can be replaced by families which are
known earlier. If all nodes have one stage, then the levels of the new family are bounded, since the
real of this stage is generic. If the stages of the nodes increase, then the new family is known
before most of its nodes, whose reals split the levels. The same is assumed for stationary families,
in which only the pairs in the right order matter. The last clause says that each infinite set
of first differences from a branch is separated from the branch by a node.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.EfimovTree

open OrdinalCombinatorics SplittingCompacta SplittingCompacta.System

/-- The branches have only countably many restrictions to `a`. -/
@[expose] def Thin (y : OmegaOne → Branch) (a : OmegaOne) : Prop :=
  (range fun u ↦ fun b : Iio a ↦ y u b).Countable

/-- The branches have different restrictions to `a`. -/
@[expose] def Apart (y : OmegaOne → Branch) (a : OmegaOne) : Prop :=
  ∀ u v, u ≠ v → ¬ AgreeBelow (y u) (y v) a

/-- The set meets every set of nonzero countable ordinals closed under a function. -/
@[expose] def IsStat (A : Set OmegaOne) : Prop :=
  ∀ f : OmegaOne → OmegaOne, ∃ δ ∈ A, (Iio δ).Nonempty ∧ ∀ ξ < δ, f ξ < δ

/-- The places below `u` where a branch given by an earlier index `w` in `A` leaves `x u`. This
branch has the restriction of `x w` to `w`. If `x u` has the same restriction, then the branch
leaves `x u` at `D w`; this is only used if `D w` is at least `w`. -/
@[expose] def drops (A : Set OmegaOne) (x : OmegaOne → Branch) (D : OmegaOne → OmegaOne)
    (u : OmegaOne) : Set OmegaOne :=
  {d | d < u ∧ ∃ w ∈ A, w < u ∧
    (d < w ∧ IsDiff (x u) (x w) d ∨ d = D w ∧ w ≤ D w ∧ AgreeBelow (x u) (x w) w)}

/-- The places where earlier branches leave are unbounded on each stationary subset. -/
@[expose] def Recurrent (A : Set OmegaOne) (x : OmegaOne → Branch) (D : OmegaOne → OmegaOne) :
    Prop :=
  ∀ T ⊆ A, IsStat T → ∀ ξ, ∃ u ∈ T, ∃ d ∈ drops T x D u, ξ ≤ d

/-- If the levels of the branches which leave `x` in `H` are unbounded, the real splits them. -/
@[expose] def GoodOn (S : System) (H : Set OmegaOne) (x : Branch) (a : OmegaOne) : Prop :=
  (S.level x a '' H).Infinite → Splits (S.level x a '' H) (S.real a x)

/-- The system is built along the stages in `L`. -/
structure IsStaged {L : Type*} [LinearOrder L] (S : System) (stage : OmegaOne → Branch → L) :
    Prop where
  /-- The stage increases along each branch. -/
  strict : ∀ x {a b}, b < a → stage b x < stage a x
  /-- An uncountable family of nodes of one stage whose reals omit a value is replaced by a family
  with bounded levels. -/
  reflect : ∀ (e : L) (δ : OmegaOne) (n : ℕ) (v : Bool) (a : OmegaOne → OmegaOne)
    (x : OmegaOne → Branch), (∀ u, δ ≤ a u) → (∀ u, stage (a u) (x u) = e) →
    (∀ b < δ, Thin x b) → Apart x δ →
    (∀ u w, ∀ d < δ, IsDiff (x u) (x w) d → n ≤ S.level (x u) (a u) d →
      S.real (a u) (x u) (S.level (x u) (a u) d) ≠ v) →
    ∃ (a' : OmegaOne → OmegaOne) (x' : OmegaOne → Branch) (m : ℕ), (∀ u, δ ≤ a' u) ∧
      (∀ u, stage (a' u) (x' u) = e) ∧ (∀ b < δ, Thin x' b) ∧ Apart x' δ ∧
      ∀ u w, ∀ d < δ, IsDiff (x' u) (x' w) d → S.level (x' u) (a' u) d < m
  /-- An uncountable family of nodes of increasing stages whose reals omit a value is replaced by
  such a family which is known before most of its nodes. -/
  climb : ∀ (δ : OmegaOne) (n : ℕ) (v : Bool) (a : OmegaOne → OmegaOne)
    (x : OmegaOne → Branch), (∀ u, δ ≤ a u) →
    (∀ w, {u | stage (a u) (x u) ≤ stage (a w) (x w)}.Countable) →
    (∀ b < δ, Thin x b) → Apart x δ →
    (∀ u w, ∀ d < δ, IsDiff (x u) (x w) d → n ≤ S.level (x u) (a u) d →
      S.real (a u) (x u) (S.level (x u) (a u) d) ≠ v) →
    ∃ (a' : OmegaOne → OmegaOne) (x' : OmegaOne → Branch) (e : L), (∀ u, δ ≤ a' u) ∧
      (∃ u, e ≤ stage (a u) (x u)) ∧ {u | stage (a' u) (x' u) < e}.Countable ∧
      (∀ b, δ ≤ b → ∀ y, e ≤ stage b y → S.GoodAt (range x') δ y b) ∧
      (∀ b < δ, Thin x' b) ∧ Apart x' δ ∧
      ∀ u w, ∀ d < δ, IsDiff (x' u) (x' w) d → n ≤ S.level (x' u) (a' u) d →
        S.real (a' u) (x' u) (S.level (x' u) (a' u) d) ≠ v
  /-- A stationary family of nodes of one stage whose reals omit a value is replaced by a family
  with bounded levels. -/
  reflect_stat : ∀ (e : L) (n : ℕ) (v : Bool) (A : Set OmegaOne) (a : OmegaOne → OmegaOne)
    (x : OmegaOne → Branch) (D : OmegaOne → OmegaOne), IsStat A → (∀ u ∈ A, u ≤ a u) →
    (∀ u ∈ A, stage (a u) (x u) = e) → Recurrent A x D →
    (∀ u ∈ A, ∀ d ∈ drops A x D u, n ≤ S.level (x u) (a u) d →
      S.real (a u) (x u) (S.level (x u) (a u) d) ≠ v) →
    ∃ (A' : Set OmegaOne) (a' : OmegaOne → OmegaOne) (x' : OmegaOne → Branch)
      (D' : OmegaOne → OmegaOne) (m : ℕ), IsStat A' ∧ (∀ u ∈ A', u ≤ a' u) ∧
      (∀ u ∈ A', stage (a' u) (x' u) = e) ∧ Recurrent A' x' D' ∧
      ∀ u ∈ A', ∀ d ∈ drops A' x' D' u, S.level (x' u) (a' u) d < m
  /-- A stationary family of nodes of increasing stages whose reals omit a value is replaced by
  such a family whose initial segments are known at the supremum of their stages. -/
  climb_stat : ∀ (n : ℕ) (v : Bool) (A : Set OmegaOne) (a : OmegaOne → OmegaOne)
    (x : OmegaOne → Branch) (D : OmegaOne → OmegaOne), IsStat A → (∀ u ∈ A, u ≤ a u) →
    (∀ w ∈ A, ¬ IsStat {u ∈ A | stage (a u) (x u) ≤ stage (a w) (x w)}) → Recurrent A x D →
    (∀ u ∈ A, ∀ d ∈ drops A x D u, n ≤ S.level (x u) (a u) d →
      S.real (a u) (x u) (S.level (x u) (a u) d) ≠ v) →
    ∃ (A' : Set OmegaOne) (a' : OmegaOne → OmegaOne) (x' : OmegaOne → Branch)
      (D' : OmegaOne → OmegaOne), IsStat A' ∧ (∀ u ∈ A', u ≤ a' u) ∧
      (∀ w ∈ A', ∃ u ∈ A, stage (a' w) (x' w) ≤ stage (a u) (x u)) ∧
      (∀ w ∈ A', ¬ IsStat {u ∈ A' | stage (a' u) (x' u) ≤ stage (a' w) (x' w)}) ∧
      ¬ IsStat {u ∈ A' | ∃ y b, u ≤ b ∧ AgreeBelow (x' u) y u ∧
        (∀ w ∈ A', w < u → stage (a' w) (x' w) ≤ stage b y) ∧
        ¬ GoodOn S (drops A' x' D' u) y b} ∧
      Recurrent A' x' D' ∧
      ∀ u ∈ A', ∀ d ∈ drops A' x' D' u, n ≤ S.level (x' u) (a' u) d →
        S.real (a' u) (x' u) (S.level (x' u) (a' u) d) ≠ v
  /-- An infinite set of first differences from a branch is separated from it by a node. -/
  separate : ∀ (x : Branch) (D : ℕ → OmegaOne), Function.Injective D →
    ∃ a, ∃ᶠ n in atTop, D n < a ∧ S.real a x (S.level x a (D n)) ≠ x a

/-! ### Countable and uncountable sets of indices -/

/-- The set of all indices is uncountable. -/
theorem not_countable : ¬ (univ : Set OmegaOne).Countable := fun h ↦
  let ⟨b, hb⟩ := exists_forall_lt h
  (hb b (mem_univ _)).false

theorem exists_enumeration {U : Set OmegaOne} (hU : ¬ U.Countable) :
    ∃ j : OmegaOne → OmegaOne, Function.Injective j ∧ ∀ u, j u ∈ U := by
  have h1 : Cardinal.mk OmegaOne ≤ Cardinal.mk U := by
    have h : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
      change Cardinal.mk (Ordinal.omega _).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega, Nat.cast_zero, zero_add]
    rw [h, ← Cardinal.succ_aleph0, Order.succ_le_iff]
    exact not_le.mp fun h ↦ hU (Cardinal.le_aleph0_iff_set_countable.mp h)
  obtain ⟨e⟩ := h1
  exact ⟨fun u ↦ e u, fun u v h ↦ e.injective (Subtype.ext h), fun u ↦ (e u).property⟩

theorem countable_preimage {j : OmegaOne → OmegaOne} (hj : Function.Injective j)
    {A : Set OmegaOne} (hA : A.Countable) : (j ⁻¹' A).Countable := hA.preimage hj

theorem exists_section {β : Type*} (φ : OmegaOne → β) (h : (range φ).Countable) :
    ∃ A : Set OmegaOne, A.Countable ∧ ∀ u, ∃ v ∈ A, φ v = φ u := by
  have := h.to_subtype
  exact ⟨range fun r : range φ ↦ r.property.choose, countable_range _,
    fun u ↦ ⟨_, mem_range_self ⟨φ u, mem_range_self u⟩,
      (⟨φ u, mem_range_self u⟩ : range φ).property.choose_spec⟩⟩

theorem countable_small {β : Type*} (φ : OmegaOne → β) (h : (range φ).Countable) :
    {u | {v | φ v = φ u}.Countable}.Countable := by
  obtain ⟨A, hA, h⟩ := exists_section φ h
  refine Countable.mono (s₂ := ⋃ v ∈ {v ∈ A | {w | φ w = φ v}.Countable}, {w | φ w = φ v}) ?_
    ((hA.mono (s₁ := {v ∈ A | {w | φ w = φ v}.Countable}) fun _ h ↦ h.1).biUnion
      fun v hv ↦ hv.2)
  intro u hu
  obtain ⟨v, hv, he⟩ := h u
  refine mem_iUnion₂.mpr ⟨v, ⟨hv, ?_⟩, he.symm⟩
  rw [he]
  exact hu

end TopologyByExample.EfimovTree
