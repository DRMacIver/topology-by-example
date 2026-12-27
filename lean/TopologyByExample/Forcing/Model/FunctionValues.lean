/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Model.Functions

/-!
# Values, restrictions and ranges of functions between two sets

For a function `f` from `A` to `B`, given as a set of pairs, a pair `(x, y)` with `x ∈ A` belongs to
`f` if and only if `y` is the value of `f` at `x`. A restriction of `f` to a subset of `A` is a
function into `B`, and the values of `f` belong to its range, which is a subset of `B`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {A B C D f p r x y : ZFSet.{u}}

/-- The pair of an argument and the value there belongs to the function. -/
theorem pair_apply_mem_of_isFunc (hf : ZFSet.IsFunc A B f) (hx : x ∈ A) :
    ZFSet.pair x (apply f x) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)

/-- The pairs in a function consist of an argument and the value there. -/
theorem pair_mem_iff_apply_eq (hf : ZFSet.IsFunc A B f) (hx : x ∈ A) :
    ZFSet.pair x y ∈ f ↔ apply f x = y :=
  ⟨apply_eq_of_mem (isFunction_of_isFunc hf), fun h ↦ h ▸ pair_apply_mem_of_isFunc hf hx⟩

/-- The pairs in a function consist of an argument and the value there. -/
theorem pair_mem_iff_eq_apply (hf : ZFSet.IsFunc A B f) (hx : x ∈ A) :
    ZFSet.pair x y ∈ f ↔ y = apply f x :=
  (pair_mem_iff_apply_eq hf hx).trans eq_comm

/-- A restriction of a function is a function. -/
theorem isFunc_restrict_of_subset (hf : ZFSet.IsFunc A B f) (hD : D ⊆ A) :
    ZFSet.IsFunc D B (restrict f D) := by
  refine ⟨fun p hp ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨hz, x, hx, y, rfl⟩ := mem_restrict.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hf.1 hz)).2⟩
  obtain ⟨y, hy, h⟩ := hf.2 x (hD hx)
  exact ⟨y, pair_mem_restrict.mpr ⟨hy, hx⟩, fun z hz ↦ h z (pair_mem_restrict.mp hz).1⟩

/-- A function into `B` is a function into each larger set. -/
theorem isFunc_mono_right (hf : ZFSet.IsFunc A B f) (hB : B ⊆ C) : ZFSet.IsFunc A C f := by
  refine ⟨fun z hz ↦ ?_, hf.2⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hB hy⟩

/-- The range of a function into `B` is a subset of `B`. -/
theorem ran_subset_of_isFunc (hf : ZFSet.IsFunc A B f) : ran f ⊆ B := fun _ hy ↦
  let ⟨_, h⟩ := mem_ran.mp hy
  (ZFSet.pair_mem_prod.mp (hf.1 h)).2

/-- The values of a function belong to its range. -/
theorem apply_mem_ran_of_isFunc (hf : ZFSet.IsFunc A B f) (hx : x ∈ A) : apply f x ∈ ran f :=
  mem_ran.mpr ⟨x, pair_apply_mem_of_isFunc hf hx⟩

/-- Two subsets of a function are comparable when their domains are. -/
theorem subset_of_dom_subset (hf : IsFunction f) (hp : p ⊆ f) (hr : r ⊆ f) (hd : dom p ⊆ dom r) :
    p ⊆ r := by
  intro z hz
  obtain ⟨a, b, rfl⟩ := hf.1 z (hp hz)
  obtain ⟨c, hc⟩ := mem_dom.mp (hd (mem_dom.mpr ⟨b, hz⟩))
  exact hf.2 _ _ _ (hp hz) (hr hc) ▸ hc

/-- The domain of the empty set is empty. -/
theorem dom_empty : dom (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun _ hx ↦
  let ⟨_, h⟩ := mem_dom.mp hx
  ZFSet.notMem_empty _ h

/-- The restriction of a relation to the empty set is empty. -/
theorem restrict_empty_right (r : ZFSet.{u}) : restrict r ∅ = ∅ :=
  (ZFSet.eq_empty _).mpr fun _ hz ↦
    let ⟨_, y, hy, _⟩ := mem_restrict.mp hz
    ZFSet.notMem_empty y hy

/-- An injection relates a value to only one argument. -/
theorem IsInjection.eq_of_pair_mem {a b c : ZFSet.{u}} (hf : IsInjection A B f)
    (ha : ZFSet.pair a c ∈ f) (hb : ZFSet.pair b c ∈ f) : a = b :=
  have h := ZFSet.pair_mem_prod.mp (hf.1.1 ha)
  hf.2 a h.1 b (ZFSet.pair_mem_prod.mp (hf.1.1 hb)).1 c h.2 ha hb

/-- The first members of the pairs in a finite set form a finite set. -/
theorem finite_setOf_pair_mem {F : ZFSet.{u}} (hF : {p | p ∈ F}.Finite) :
    {x | ∃ n, ZFSet.pair x n ∈ F}.Finite := by
  classical
  refine (hF.image fun p ↦ Classical.epsilon fun a ↦ ∃ n, p = ZFSet.pair a n).subset ?_
  rintro a ⟨n, ha⟩
  refine ⟨_, ha, ?_⟩
  obtain ⟨m, hm⟩ := Classical.epsilon_spec
    (p := fun a' ↦ ∃ m, ZFSet.pair a n = ZFSet.pair a' m) ⟨a, n, rfl⟩
  exact (ZFSet.pair_inj.mp hm).1.symm

end TopologyByExample.Forcing
