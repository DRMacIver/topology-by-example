/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Sequences
import Mathlib.Topology.Metrizable.Uniformity

/-!
# Functions that follow a rule outside a countable set

Let `T` be a set of indices, each of which has at most one parent, so that every chain of parents is
finite. A *rule* prescribes the value of a function at an index from its value at the parent, and
from a root value if there is no parent. We consider the functions on `T` that follow the rule
outside a countable set.

Every countable set of values can be prescribed. Nevertheless every sequence of such functions has a
subsequence that converges pointwise, together with the root values, if the sets of values are
compact and metrizable. The root value of a function is therefore sequentially continuous, but it is
not determined by countably many values of the function.

## Main definitions

* `TopologyByExample.Rule`: a rule.
* `TopologyByExample.Rule.Point`: the functions that follow the rule outside a countable set.
* `TopologyByExample.Rule.fill`: the function with given values on a set that follows the rule
  elsewhere.

## Main statements

* `TopologyByExample.Rule.Point.exists_subseq`: sequential compactness.
* `TopologyByExample.Rule.Point.mk_le`: the number of points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- Parents of indices, and a rule for the value at an index in terms of the value at its parent, or
in terms of a root value if there is no parent. -/
structure Rule (T R Z : Type*) where
  /-- The parent. -/
  parent : T → Option T
  /-- The length of the chain of parents. -/
  depth : T → ℕ
  depth_lt : ∀ s t, parent t = some s → depth s < depth t
  /-- The value at an index without parent. -/
  start : R → Z
  /-- The value at an index in terms of that at the parent. -/
  next : Z → Z

namespace Rule

variable {T R Z : Type*} (ρ : Rule T R Z)

/-- The value that the rule prescribes. -/
def expected (u : R) (f : T → Z) (t : T) : Z := (ρ.parent t).elim (ρ.start u) fun s ↦ ρ.next (f s)

/-- A root value with a function that follows the rule outside a countable set. -/
@[ext]
structure Point where
  /-- The root value. -/
  root : R
  /-- The function. -/
  val : T → Z
  countable : {t | val t ≠ ρ.expected root val t}.Countable

open scoped Classical in
/-- The function with given values on `A` that follows the rule elsewhere. -/
noncomputable def fill (A : Set T) (u : R) (g : T → Z) (t : T) : Z :=
  if t ∈ A then g t else
    match _h : ρ.parent t with
    | none => ρ.start u
    | some s => ρ.next (fill A u g s)
termination_by ρ.depth t
decreasing_by exact ρ.depth_lt s t _h

variable {A : Set T} {u : R} {g : T → Z} {t : T}

/-- The values on the given set. -/
theorem fill_of_mem (h : t ∈ A) : ρ.fill A u g t = g t := by
  rw [fill, ite_eq_left h]

/-- The values outside the given set. -/
theorem fill_of_notMem (h : t ∉ A) : ρ.fill A u g t = ρ.expected u (ρ.fill A u g) t := by
  rw [fill, ite_eq_right h, expected]
  split <;> simp_all

/-- Induction on the length of the chain of parents. -/
theorem induction {motive : T → Prop}
    (h : ∀ t, (∀ s, ρ.parent t = some s → motive s) → motive t) (t : T) : motive t := by
  induction hn : ρ.depth t using Nat.strong_induction_on generalizing t with
  | _ n ih => exact h t fun s hs ↦ ih _ (hn ▸ ρ.depth_lt s t hs) s rfl

namespace Point

variable {ρ}

/-- The point with given values on a countable set that follows the rule elsewhere. -/
@[simps]
noncomputable def ofFill (hA : A.Countable) (u : R) (g : T → Z) : ρ.Point where
  root := u
  val := ρ.fill A u g
  countable := hA.mono fun _ ht ↦ by_contra fun h ↦ ht (ρ.fill_of_notMem h)

/-- A point is determined by its root value and its values on a set outside which it follows the
rule. -/
theorem fill_eq (x : ρ.Point) (hA : {t | x.val t ≠ ρ.expected x.root x.val t} ⊆ A)
    (hg : EqOn g x.val A) : ρ.fill A x.root g = x.val := by
  refine funext (ρ.induction fun t ih ↦ ?_)
  by_cases h : t ∈ A
  · rw [ρ.fill_of_mem h, hg h]
  · rw [ρ.fill_of_notMem h, not_not.1 fun h' ↦ h (hA h'), expected, expected]
    cases hs : ρ.parent t with
    | none => rfl
    | some s => exact congrArg ρ.next (ih s hs)

/-- Every sequence of points has a subsequence that converges pointwise together with the root
values. -/
theorem exists_subseq [TopologicalSpace R] [CompactSpace R] [MetrizableSpace R]
    [TopologicalSpace Z] [CompactSpace Z] [MetrizableSpace Z] (h0 : Continuous ρ.start)
    (h1 : Continuous ρ.next) (x : ℕ → ρ.Point) : ∃ (y : ρ.Point) (φ : ℕ → ℕ), StrictMono φ ∧
      Tendsto (fun n ↦ (x (φ n)).root) atTop (𝓝 y.root) ∧
        ∀ t, Tendsto (fun n ↦ (x (φ n)).val t) atTop (𝓝 (y.val t)) := by
  classical
  let D : Set T := ⋃ n, {t | (x n).val t ≠ ρ.expected (x n).root (x n).val t}
  have hD : D.Countable := countable_iUnion fun n ↦ (x n).countable
  have := hD.to_subtype
  let _ := TopologicalSpace.metrizableSpaceMetric R
  let _ := TopologicalSpace.metrizableSpaceMetric Z
  obtain ⟨⟨u, g⟩, -, φ, hφ, hlim⟩ := isSeqCompact_univ (X := R × (D → Z))
    (x := fun n ↦ ((x n).root, fun t ↦ (x n).val t)) fun _ ↦ mem_univ _
  obtain ⟨hu, hg⟩ := Prod.tendsto_iff _ _ |>.1 hlim
  have hg' := tendsto_pi_nhds.1 hg
  rcases isEmpty_or_nonempty T with hT | ⟨⟨t₀⟩⟩
  · exact ⟨⟨u, fun t ↦ (hT.false t).elim, by simp [Set.eq_empty_of_isEmpty]⟩, φ, hφ, hu,
      fun t ↦ (hT.false t).elim⟩
  let g' : T → Z := fun t ↦ if h : t ∈ D then g ⟨t, h⟩ else (x 0).val t₀
  refine ⟨ofFill hD u g', φ, hφ, hu, ρ.induction fun t ih ↦ ?_⟩
  rw [ofFill_val]
  by_cases h : t ∈ D
  · have hh := hg' ⟨t, h⟩
    rw [ρ.fill_of_mem h, show g' t = g ⟨t, h⟩ from dite_eq_left h]
    exact hh
  have he (n : ℕ) : (x (φ n)).val t = ρ.expected (x (φ n)).root (x (φ n)).val t :=
    not_not.1 fun h' ↦ h (mem_iUnion.2 ⟨φ n, h'⟩)
  simp only [he, ρ.fill_of_notMem h, expected]
  cases hs : ρ.parent t with
  | none => exact (h0.tendsto u).comp hu
  | some s => exact (h1.tendsto _).comp (ih s hs)

/-- The number of points is at most `κ` if `κ ^ ℵ₀ = κ` and there are at most `κ` indices and
values. -/
theorem mk_le {T R Z : Type} {ρ : Rule T R Z} {κ : Cardinal} (hκ : κ ^ ℵ₀ = κ) (hT : #T ≤ κ)
    (hR : #R ≤ κ) (hZ : #Z ≤ κ) (h2 : 2 ≤ κ) : #ρ.Point ≤ κ := by
  classical
  have hκ' : ℵ₀ ≤ κ := by
    rw [← hκ]
    exact (cantor ℵ₀).le.trans (power_le_power_right h2)
  rcases isEmpty_or_nonempty T with hT' | hT'
  · refine (mk_le_of_injective (f := Point.root) fun x y h ↦ ?_).trans hR
    exact Point.ext h (funext fun t ↦ (hT'.false t).elim)
  let F (p : R × (ℕ → T) × (ℕ → Z)) : ρ.Point := ofFill (countable_range p.2.1) p.1
    fun t ↦ if h : ∃ n, p.2.1 n = t then p.2.2 h.choose else p.2.2 0
  have hF : Function.Surjective F := fun x ↦ by
    obtain ⟨d, hd⟩ : ∃ d : ℕ → T, {t | x.val t ≠ ρ.expected x.root x.val t} ⊆ range d := by
      rcases eq_empty_or_nonempty {t | x.val t ≠ ρ.expected x.root x.val t} with h | h
      · exact ⟨fun _ ↦ Classical.arbitrary T, h ▸ empty_subset _⟩
      · obtain ⟨d, hd⟩ := x.countable.exists_eq_range h
        exact ⟨d, hd.le⟩
    refine ⟨(x.root, d, fun n ↦ x.val (d n)), Point.ext rfl (x.fill_eq hd ?_)⟩
    intro t (ht : ∃ n, d n = t)
    simp only [ht, dite_true, ht.choose_spec]
  refine (mk_le_of_surjective hF).trans ?_
  have hp {S : Type} (hS : #S ≤ κ) : #(ℕ → S) ≤ κ := by
    rw [← power_def, mk_nat]
    exact (power_le_power_right hS).trans hκ.le
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' hR ((mul_le_mul' (hp hT) (hp hZ)).trans (mul_eq_self hκ').le)).trans
    (mul_eq_self hκ').le

end Point

/-! ### Two systems of indices -/

/-- The rule on a set of indices without parents. -/
@[simps]
def flat (I : Type*) {R Z : Type*} (start : R → Z) : Rule I R Z where
  parent _ := none
  depth _ := 0
  depth_lt _ _ h := (Option.some_ne_none _ h.symm).elim
  start := start
  next := id

/-- The rule on the nonempty finite sequences in a set, where the parent is obtained by deleting
the first term. -/
@[simps]
def tree (I : Type*) {R Z : Type*} (start : R → Z) (next : Z → Z) : Rule (I × List I) R Z where
  parent
    | (_, []) => none
    | (_, j :: l) => some (j, l)
  depth t := t.2.length
  depth_lt
    | _, (_, []), h => (Option.some_ne_none _ h.symm).elim
    | _, (_, j :: l), h => by obtain rfl := Option.some.inj h; simp
  start := start
  next := next

end Rule

end TopologyByExample
