/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.10: the value at ω of the transitive-closure recursion

For a set `S`, the value at the set `ω` of the class function `G_S` defined by transfinite recursion
from the glossary's `F_S` (`transClosureG S`) is the smallest transitive set containing `S`: it is
transitive, contains `S`, and lies inside every transitive set that contains `S`. The statement
identifies it with the transitive closure `TC(S)` (the glossary's `transitiveClosure S`). Both parts
are stated on `ZFSet`, since they concern the membership structure of particular pure sets; `ω` is the
glossary's set `ZFSet.omega`.

The item is stated in two theorems: the identification `G_S(ω) = TC(S)`, and the smallest-transitive-set
description of `G_S(ω)` that the item's opening clause gives. Both are stated for every set `S`, with no
hypothesis added or omitted. The proof computes `G_S(ω)` as the union of the iterated unions of `S`, using the recursion
equations at the natural numbers and at `ω`, and shows that this union is the smallest transitive set
containing `S`.

The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-! ### Proof helpers

Write `G` for `transClosureG S`. At each natural number `n`, the recursion gives `G(n) = ⋃^n S`, the `n`-fold
union of `S`, and at `ω` the value is the union of the values `G(n)` over the members `n` of `ω`. Every
transitive set that contains `S` contains each `⋃^n S`, so the union of all of them is the smallest
transitive set containing `S`. -/

/-- The graph of `G` over `α` is a function from `α` to the set of values of `G` on `α`. -/
private theorem i3_10_isFunc_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) :
    ZFSet.IsFunc α (ZFSet.range fun a : α => G a.1) (ZFSet.graph α G) := by
  rw [ZFSet.isFunc_iff_exists]
  exact ⟨fun a => ⟨G a.1, ZFSet.mem_range.2 ⟨a, rfl⟩⟩, rfl⟩

/-- The graph of `G` over `α` is a function in the book's sense. -/
private theorem i3_10_isFunction_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) :
    ZFSet.IsFunction (ZFSet.graph α G) :=
  ⟨_, _, i3_10_isFunc_graph α G⟩

/-- The domain of the graph of `G` over `α` is `α`. -/
private theorem i3_10_dom_graph (α : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u}) :
    ZFSet.dom (ZFSet.graph α G) = α :=
  ZFSet.dom_eq_of_isFunc (i3_10_isFunc_graph α G)

/-- The value of the graph of `G` over `α` at a member `a` of `α` is `G a`. -/
private theorem i3_10_app_graph {α : ZFSet.{u}} {G : ZFSet.{u} → ZFSet.{u}} {a : ZFSet.{u}}
    (ha : a ∈ α) : ZFSet.app (ZFSet.graph α G) a = G a :=
  ZFSet.app_eq_of_pair_mem (i3_10_isFunc_graph α G) (ZFSet.mem_graph.2 ⟨a, ha, rfl⟩)

/-- The union of the successor of a transitive set is the set itself. -/
private theorem i3_10_sUnion_succ {x : ZFSet.{u}} (hx : x.IsTransitive) :
    ZFSet.sUnion (ZFSet.succ x) = x := by
  rw [ZFSet.succ_eq_insert]
  ext z
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨w, hw, hz⟩
    rcases ZFSet.mem_insert_iff.1 hw with rfl | hw
    · exact hz
    · exact (transitive_set_iff x).1 hx w hw hz
  · intro hz
    exact ⟨x, by simp, hz⟩

/-- The von Neumann set of a natural number is an ordinal. -/
private theorem i3_10_natSet_isOrdinal (n : ℕ) : (natSet.{u} n).IsOrdinal := by
  unfold natSet
  exact ZFSet.isOrdinal_toZFSet _

/-- The union of the natural number `n + 1` is `n`. -/
private theorem i3_10_sUnion_natSet_succ (n : ℕ) :
    ZFSet.sUnion (natSet.{u} (n + 1)) = natSet.{u} n := by
  rw [natSet_succ, i3_10_sUnion_succ (i3_10_natSet_isOrdinal n).isTransitive]

/-- The value of `G_S` at the natural number `0` is `S`. -/
private theorem i3_10_G_natSet_zero (S : ZFSet.{u}) :
    transClosureG S (natSet.{u} 0) = S := by
  rw [transClosureG_eq]
  have hg : ZFSet.graph (natSet.{u} 0) (transClosureG S) = ∅ := by
    ext p
    rw [ZFSet.mem_graph]
    constructor
    · rintro ⟨a, ha, -⟩
      rw [natSet_zero] at ha
      exact absurd ha (ZFSet.notMem_empty a)
    · intro hp
      exact absurd hp (ZFSet.notMem_empty p)
  unfold transClosureF stepFun
  rw [ite_eq_right (not_not.2 (i3_10_isFunction_graph _ _)), ite_eq_left hg]

/-- The value of `G_S` at the successor `n + 1` of a natural number is the union of its value at `n`. -/
private theorem i3_10_G_natSet_succ (S : ZFSet.{u}) (n : ℕ) :
    transClosureG S (natSet.{u} (n + 1)) = ZFSet.sUnion (transClosureG S (natSet.{u} n)) := by
  rw [transClosureG_eq]
  have hmem : natSet.{u} n ∈ natSet.{u} (n + 1) :=
    (natSet_mem_natSet_iff n (n + 1)).2 (Nat.lt_succ_self n)
  have hne : ZFSet.graph (natSet.{u} (n + 1)) (transClosureG S) ≠ ∅ := by
    intro h
    have hp : ZFSet.pair (natSet.{u} n) (transClosureG S (natSet.{u} n)) ∈
        ZFSet.graph (natSet.{u} (n + 1)) (transClosureG S) :=
      ZFSet.mem_graph.2 ⟨natSet.{u} n, hmem, rfl⟩
    rw [h] at hp
    exact ZFSet.notMem_empty _ hp
  have hcond : ZFSet.dom (ZFSet.graph (natSet.{u} (n + 1)) (transClosureG S)) =
        ZFSet.succ (ZFSet.sUnion (ZFSet.dom (ZFSet.graph (natSet.{u} (n + 1)) (transClosureG S)))) ∧
      (ZFSet.sUnion (ZFSet.dom (ZFSet.graph (natSet.{u} (n + 1)) (transClosureG S)))).IsOrdinal := by
    rw [i3_10_dom_graph, i3_10_sUnion_natSet_succ, natSet_succ]
    exact ⟨rfl, i3_10_natSet_isOrdinal n⟩
  unfold transClosureF stepFun
  rw [ite_eq_right (not_not.2 (i3_10_isFunction_graph _ _)), ite_eq_right hne,
    ite_eq_left hcond, i3_10_dom_graph, i3_10_sUnion_natSet_succ, i3_10_app_graph hmem]

/-- The value of `G_S` at the natural number `n` is the `n`-fold union of `S`. -/
private theorem i3_10_G_natSet (S : ZFSet.{u}) (n : ℕ) :
    transClosureG S (natSet.{u} n) = (ZFSet.sUnion)^[n] S := by
  induction n with
  | zero => exact i3_10_G_natSet_zero S
  | succ k ih => rw [i3_10_G_natSet_succ, ih, Function.iterate_succ_apply']

/-- The set `ω` is a limit ordinal: it is an ordinal and it is not a successor ordinal. -/
private theorem i3_10_isLimitOrdinal_omega : IsLimitOrdinal.{u} ZFSet.omega := by
  have hord : ZFSet.omega.{u}.IsOrdinal := by
    rw [omega_eq]
    exact ZFSet.isOrdinal_toZFSet _
  refine ⟨hord, fun h => ?_⟩
  rw [isSuccessorOrdinal_iff] at h
  obtain ⟨-, b, hb⟩ := h
  rw [omega_eq, Ordinal.rank_toZFSet] at hb
  exact Ordinal.isSuccLimit_omega0.succ_ne b (by rw [Order.succ_eq_add_one]; exact hb.symm)

/-- The value of `G_S` at `ω` is the union of the values `G_S(n)` over the members `n` of `ω`. -/
private theorem i3_10_G_omega (S : ZFSet.{u}) :
    transClosureG S ZFSet.omega = ZFSet.sUnion
      (ZFSet.funImage (ZFSet.graph ZFSet.omega (transClosureG S)) ZFSet.omega) := by
  rw [transClosureG_eq]
  have hlim := i3_10_isLimitOrdinal_omega
  have hne : ZFSet.omega.{u} ≠ ∅ := by
    intro h
    have h0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
    rw [h] at h0
    exact ZFSet.notMem_empty _ h0
  have hxne : ZFSet.graph ZFSet.omega (transClosureG S) ≠ ∅ := by
    intro h
    have hp : ZFSet.pair (∅ : ZFSet.{u}) (transClosureG S ∅) ∈
        ZFSet.graph ZFSet.omega (transClosureG S) :=
      ZFSet.mem_graph.2 ⟨∅, ZFSet.omega_zero, rfl⟩
    rw [h] at hp
    exact ZFSet.notMem_empty _ hp
  have c1 : ¬ (ZFSet.dom (ZFSet.graph ZFSet.omega (transClosureG S)) =
        ZFSet.succ (ZFSet.sUnion (ZFSet.dom (ZFSet.graph ZFSet.omega (transClosureG S)))) ∧
      (ZFSet.sUnion (ZFSet.dom (ZFSet.graph ZFSet.omega (transClosureG S)))).IsOrdinal) := by
    rw [i3_10_dom_graph]
    rintro ⟨h1, h2⟩
    exact hlim.2 ⟨hlim.1, _, h2, h1⟩
  have c2 : IsLimitOrdinal (ZFSet.dom (ZFSet.graph ZFSet.omega (transClosureG S))) ∧
      ZFSet.dom (ZFSet.graph ZFSet.omega (transClosureG S)) ≠ ∅ := by
    rw [i3_10_dom_graph]
    exact ⟨hlim, hne⟩
  unfold transClosureF stepFun
  rw [ite_eq_right (not_not.2 (i3_10_isFunction_graph _ _)), ite_eq_right hxne,
    ite_eq_right c1, ite_eq_left c2,
    i3_10_dom_graph]

/-- A set `x` lies in `G_S(ω)` exactly when it lies in some `n`-fold union `⋃^n S`. -/
private theorem i3_10_mem_G_omega_iff (S x : ZFSet.{u}) :
    x ∈ transClosureG S ZFSet.omega ↔ ∃ k : ℕ, x ∈ (ZFSet.sUnion)^[k] S := by
  have hf := i3_10_isFunc_graph ZFSet.omega (transClosureG S)
  have hsub : ZFSet.omega.{u} ⊆ ZFSet.omega := fun _ h => h
  rw [i3_10_G_omega, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hxy⟩
    obtain ⟨n, hn, rfl⟩ := (ZFSet.mem_funImage_iff_app hf hsub).1 hy
    rw [i3_10_app_graph hn] at hxy
    obtain ⟨k, rfl⟩ := mem_omega_iff.1 hn
    rw [i3_10_G_natSet] at hxy
    exact ⟨k, hxy⟩
  · rintro ⟨k, hk⟩
    have hkω : natSet.{u} k ∈ ZFSet.omega := natSet_isNaturalSet k
    refine ⟨transClosureG S (natSet.{u} k),
      (ZFSet.mem_funImage_iff_app hf hsub).2 ⟨natSet.{u} k, hkω, i3_10_app_graph hkω⟩, ?_⟩
    rw [i3_10_G_natSet]
    exact hk

/-- Every transitive set containing `S` contains each `n`-fold union `⋃^n S`. -/
private theorem i3_10_iterate_subset {S T : ZFSet.{u}} (hST : S ⊆ T) (hT : T.IsTransitive)
    (k : ℕ) : (ZFSet.sUnion)^[k] S ⊆ T := by
  induction k with
  | zero => exact hST
  | succ k ih =>
    rw [Function.iterate_succ_apply']
    intro x hx
    obtain ⟨z, hz, hxz⟩ := ZFSet.mem_sUnion.1 hx
    exact (transitive_set_iff T).1 hT z (ih hz) hxz

/-- The value `G_S(ω)` is the smallest transitive set containing `S`. -/
private theorem i3_10_smallest (S : ZFSet.{u}) :
    S ⊆ transClosureG S ZFSet.omega ∧ (transClosureG S ZFSet.omega).IsTransitive ∧
      ∀ T : ZFSet.{u}, S ⊆ T → T.IsTransitive → transClosureG S ZFSet.omega ⊆ T := by
  refine ⟨?_, ?_, ?_⟩
  · intro x hx
    exact (i3_10_mem_G_omega_iff S x).2 ⟨0, hx⟩
  · rw [transitive_set_iff]
    intro y hy x hx
    obtain ⟨k, hk⟩ := (i3_10_mem_G_omega_iff S y).1 hy
    refine (i3_10_mem_G_omega_iff S x).2 ⟨k + 1, ?_⟩
    rw [Function.iterate_succ_apply']
    exact ZFSet.mem_sUnion.2 ⟨y, hk, hx⟩
  · intro T hST hT x hx
    obtain ⟨k, hk⟩ := (i3_10_mem_G_omega_iff S x).1 hx
    exact i3_10_iterate_subset hST hT k hk

/-- Halbeisen 3.10. For every set `S`, the value at `ω` of the recursion `G_S` is the transitive
closure of `S`. -/
theorem transClosureG_omega_eq_transitiveClosure (S : ZFSet.{u}) :
    transClosureG S ZFSet.omega = transitiveClosure S := by
  ext x
  constructor
  · intro hx
    exact (i3_10_smallest S).2.2 _ (subset_transitiveClosure S)
      (isTransitive_transitiveClosure S) hx
  · intro hx
    exact transitiveClosure_subset (i3_10_smallest S).1 (i3_10_smallest S).2.1 hx

/-- Halbeisen 3.10. For every set `S`, the value at `ω` of the recursion `G_S` contains `S`, is
transitive, and is contained in every transitive set that contains `S`; that is, it is the smallest
transitive set containing `S`. -/
theorem transClosureG_omega_isSmallestTransitive (S : ZFSet.{u}) :
    S ⊆ transClosureG S ZFSet.omega ∧ (transClosureG S ZFSet.omega).IsTransitive ∧
      ∀ T : ZFSet.{u}, S ⊆ T → T.IsTransitive → transClosureG S ZFSet.omega ⊆ T :=
  i3_10_smallest S

end Halbeisen
