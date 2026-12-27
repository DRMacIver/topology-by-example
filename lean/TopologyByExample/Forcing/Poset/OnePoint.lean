/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Poset.Basic

/-!
# The poset with one condition

An iterand may make sense only in some of the extensions which can precede it. For example the names
of the countable ordinals suffice only if `ω₁` has been preserved. In the other extensions we use
the poset with one condition.

* `ForcingPoset.onePoint`: the poset with one given condition.
* `pointPoset`: the poset whose only condition is the empty set.
* `ForcingPoset.guarded`: the given poset if a statement holds, and otherwise the poset whose only
  condition is the largest one.
* `ForcingPoset.guarded_le_iff`: its order.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {t : Prop} {a p q : ZFSet.{u}}

namespace ForcingPoset

/-- The poset whose only condition is `a`. -/
def onePoint (a : ZFSet.{u}) (ha : a ∈ V) : ForcingPoset V where
  P := {a}
  le := {ZFSet.pair a a}
  one := a
  P_mem := singleton_mem ha
  le_mem := singleton_mem (pair_mem ha ha)
  one_mem := ha
  one_mem_P := ZFSet.mem_singleton.mpr rfl
  le_subset := fun z hz ↦ by
    rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩
  le_refl := fun p hp ↦ ZFSet.mem_singleton.mp hp ▸ ZFSet.mem_singleton.mpr rfl
  le_trans := fun p q r h h' ↦ by
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)
    exact h'
  le_one := fun p hp ↦ ZFSet.mem_singleton.mp hp ▸ ZFSet.mem_singleton.mpr rfl

/-- The order of the poset with one condition. -/
theorem onePoint_le {ha : a ∈ V} : (onePoint a ha).Le p q ↔ p = a ∧ q = a :=
  ZFSet.mem_singleton.trans ZFSet.pair_inj

end ForcingPoset

/-- The poset whose only condition is the empty set. -/
abbrev pointPoset (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V :=
  .onePoint ∅ (empty_mem V)

namespace ForcingPoset

open Classical in
/-- The poset `Q` if `t` holds, and otherwise the poset whose only condition is the largest one of
`Q`. -/
def guarded (t : Prop) (Q : ForcingPoset V) : ForcingPoset V :=
  if t then Q else onePoint Q.one Q.one_mem

variable {Q : ForcingPoset V}

/-- If `t` holds, then we obtain `Q`. -/
theorem guarded_of (h : t) : guarded t Q = Q := ite_eq_left h

/-- If `t` does not hold, then we obtain a poset with one condition. -/
theorem guarded_of_not (h : ¬ t) : guarded t Q = onePoint Q.one Q.one_mem := ite_eq_right h

/-- The largest condition is the one of `Q`. -/
@[simp] theorem guarded_one : (guarded t Q).one = Q.one := by
  by_cases h : t
  · rw [guarded_of h]
  · rw [guarded_of_not h]; rfl

/-- The order of the poset. -/
theorem guarded_le_iff :
    (guarded t Q).Le p q ↔ (t ∧ Q.Le p q) ∨ (¬ t ∧ p = Q.one ∧ q = Q.one) := by
  by_cases h : t
  · rw [guarded_of h]
    exact ⟨fun hp ↦ .inl ⟨h, hp⟩, fun hp ↦ (hp.resolve_right fun h' ↦ h'.1 h).2⟩
  · rw [guarded_of_not h, onePoint_le]
    exact ⟨fun hp ↦ .inr ⟨h, hp⟩, fun hp ↦ (hp.resolve_left fun h' ↦ h h'.1).2⟩

/-- The conditions of the poset. -/
theorem mem_guarded : p ∈ (guarded t Q).P ↔ (t ∧ p ∈ Q.P) ∨ (¬ t ∧ p = Q.one) := by
  by_cases h : t
  · rw [guarded_of h]
    exact ⟨fun hp ↦ .inl ⟨h, hp⟩, fun hp ↦ (hp.resolve_right fun h' ↦ h'.1 h).2⟩
  · rw [guarded_of_not h]
    exact ZFSet.mem_singleton.trans
      ⟨fun hp ↦ .inr ⟨h, hp⟩, fun hp ↦ (hp.resolve_left fun h' ↦ h h'.1).2⟩

end ForcingPoset

end TopologyByExample.Forcing
