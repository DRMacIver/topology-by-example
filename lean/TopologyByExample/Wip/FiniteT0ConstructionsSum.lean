/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Maps
public import TopologyByExample.Theorems.FiniteT0
public import TopologyByExample.Theorems.FinitePosetDimension

/-!
# Disjoint unions of finite posets

The topological sum of two spaces carrying the topology of upper sets carries the topology of
upper sets for the disjoint sum of the two orders. The order-theoretic tests for normality,
complete normality, semiregularity, extremal disconnectedness and covering dimension at most one
only ever compare points lying in a common summand, so each of these properties holds for the
sum exactly when it holds for both summands.

A sum of two nonempty spaces is disconnected, and exchanging the summands by constant maps gives a
continuous self-map without fixed points. An order automorphism of a sum of connected posets maps
each summand onto a summand. Hence a sum of two connected, rigid, non-isomorphic posets is rigid,
and the only automorphisms of the sum of two copies of a connected rigid poset are the identity
and the exchange of the two copies.

## Main results

* `TopologyByExample.FinitePoset.instIsUpperSetSum`: the sum topology of two upper set topologies
  is the upper set topology of the sum order.
* `TopologyByExample.FinitePoset.normalSpace_sum_iff`, `completelyNormalSpace_sum_iff`,
  `semiregularSpace_sum_iff`, `extremallyDisconnected_sum_iff`, `dimAtMostOneSpace_sum_iff`.
* `TopologyByExample.FinitePoset.not_preconnectedSpace_sum`,
  `TopologyByExample.FinitePoset.not_fixedPointProperty_sum`.
* `TopologyByExample.FinitePoset.rigidSpace_sum`: a sum of two connected, rigid, non-homeomorphic
  upper set spaces is rigid.
* `TopologyByExample.FinitePoset.abelianHomeomorphismGroup_sum_self`,
  `TopologyByExample.FinitePoset.not_homeomorphismFixedPointProperty_sum_self`,
  `TopologyByExample.FinitePoset.not_rigidSpace_sum_self`: two copies of a connected rigid space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology Sum

variable {α β : Type*}

/-- The exchange of the two copies in a sum of two copies of a poset. -/
def sumSwap (α : Type*) : Equiv.Perm (α ⊕ α) := Equiv.sumComm α α

@[simp] theorem sumSwap_apply (x : α ⊕ α) : sumSwap α x = x.swap := rfl

/-- The exchange of the two copies has no fixed point. -/
theorem sumSwap_apply_ne (x : α ⊕ α) : sumSwap α x ≠ x := by
  rcases x with a | a <;> simp

section Order

variable [PartialOrder α] [PartialOrder β]

/-- A set in a disjoint sum is an upper set exactly when both of its traces are. -/
theorem isUpperSet_sum_iff {s : Set (α ⊕ β)} :
    IsUpperSet s ↔ IsUpperSet (inl ⁻¹' s) ∧ IsUpperSet (inr ⁻¹' s) := by
  refine ⟨fun h ↦ ⟨h.preimage inl_mono, h.preimage inr_mono⟩, fun ⟨hl, hr⟩ x y hxy hx ↦ ?_⟩
  rcases x with a | a <;> rcases y with b | b
  · exact hl (inl_le_inl_iff.1 hxy) hx
  · exact absurd hxy not_inl_le_inr
  · exact absurd hxy not_inr_le_inl
  · exact hr (inr_le_inr_iff.1 hxy) hx

@[simp] theorem isMin_inl_iff {a : α} : IsMin (inl a : α ⊕ β) ↔ IsMin a := by
  refine ⟨fun h b hb ↦ inl_le_inl_iff.1 (h (inl_le_inl_iff.2 hb)), fun h y hy ↦ ?_⟩
  rcases y with b | b
  · exact inl_le_inl_iff.2 (h (inl_le_inl_iff.1 hy))
  · exact absurd hy not_inr_le_inl

@[simp] theorem isMin_inr_iff {b : β} : IsMin (inr b : α ⊕ β) ↔ IsMin b := by
  refine ⟨fun h a ha ↦ inr_le_inr_iff.1 (h (inr_le_inr_iff.2 ha)), fun h y hy ↦ ?_⟩
  rcases y with a | a
  · exact absurd hy not_inl_le_inr
  · exact inr_le_inr_iff.2 (h (inr_le_inr_iff.1 hy))

@[simp] theorem isMax_inl_iff {a : α} : IsMax (inl a : α ⊕ β) ↔ IsMax a := by
  refine ⟨fun h b hb ↦ inl_le_inl_iff.1 (h (inl_le_inl_iff.2 hb)), fun h y hy ↦ ?_⟩
  rcases y with b | b
  · exact inl_le_inl_iff.2 (h (inl_le_inl_iff.1 hy))
  · exact absurd hy not_inl_le_inr

@[simp] theorem isMax_inr_iff {b : β} : IsMax (inr b : α ⊕ β) ↔ IsMax b := by
  refine ⟨fun h a ha ↦ inr_le_inr_iff.1 (h (inr_le_inr_iff.2 ha)), fun h y hy ↦ ?_⟩
  rcases y with a | a
  · exact absurd hy not_inr_le_inl
  · exact inr_le_inr_iff.2 (h (inr_le_inr_iff.1 hy))

/-- The minimal points below a point of the left summand. -/
theorem minimalBelow_inl (a : α) :
    minimalBelow (inl a : α ⊕ β) = inl '' minimalBelow a := by
  ext x
  rcases x with b | b
  · simp [minimalBelow]
  · simp [minimalBelow, not_inr_le_inl]

/-- The minimal points below a point of the right summand. -/
theorem minimalBelow_inr (b : β) :
    minimalBelow (inr b : α ⊕ β) = inr '' minimalBelow b := by
  ext x
  rcases x with a | a
  · simp [minimalBelow, not_inl_le_inr]
  · simp [minimalBelow]

/-- Comparable points of a sum lie in the same summand. -/
theorem isLeft_eq_of_le {x y : α ⊕ β} (h : x ≤ y) : x.isLeft = y.isLeft := by
  rcases x with a | a <;> rcases y with b | b
  · rfl
  · exact absurd h not_inl_le_inr
  · exact absurd h not_inr_le_inl
  · rfl

/-- A monotone map from a poset in which any two points are joined by a zigzag of comparable
points to a disjoint sum takes all its values in one summand. -/
theorem forall_eq_inl_or_forall_eq_inr {γ : Type*} [Preorder γ] {f : γ → α ⊕ β}
    (hf : Monotone f) (hγ : ∀ x y : γ, Relation.EqvGen (· ≤ ·) x y) :
    (∀ x, ∃ a, f x = inl a) ∨ (∀ x, ∃ b, f x = inr b) := by
  by_cases hne : Nonempty γ
  · obtain ⟨x₀⟩ := hne
    have hside (x : γ) : (f x).isLeft = (f x₀).isLeft := by
      induction hγ x x₀ with
      | rel a b hab => exact isLeft_eq_of_le (hf hab)
      | refl => rfl
      | symm _ _ _ ih => exact ih.symm
      | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂
    cases h₀ : (f x₀).isLeft
    · refine Or.inr fun x ↦ isRight_iff.1 ?_
      rw [← not_isLeft, hside, h₀]
      decide
    · exact Or.inl fun x ↦ isLeft_iff.1 ((hside x).trans h₀)
  · exact Or.inl fun x ↦ absurd ⟨x⟩ hne

/-- The inverse of an order automorphism is an order automorphism. -/
theorem PreservesOrder.symm {γ : Type*} [Preorder γ] {e : Equiv.Perm γ} (he : PreservesOrder e) :
    PreservesOrder e.symm := fun a b ↦ by
  rw [← he, Equiv.apply_symm_apply, Equiv.apply_symm_apply]

/-- The composite of two order automorphisms is an order automorphism. -/
theorem PreservesOrder.mul {γ : Type*} [Preorder γ] {e f : Equiv.Perm γ} (he : PreservesOrder e)
    (hf : PreservesOrder f) : PreservesOrder (e * f) := fun a b ↦ by
  rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, he, hf]

/-- An order automorphism of a sum that maps the left summand onto itself is the identity there,
when the left summand is rigid. -/
theorem eq_inl_of_orderRigid {e : Equiv.Perm (α ⊕ β)} (he : PreservesOrder e)
    (hα : OrderRigid α) (h : ∀ a, ∃ a', e (inl a) = inl a')
    (h' : ∀ a, ∃ a', e.symm (inl a) = inl a') (a : α) : e (inl a) = inl a := by
  choose φ hφ using h
  choose ψ hψ using h'
  have hψφ (a : α) : ψ (φ a) = a :=
    inl_injective (by rw [← hψ, ← hφ, Equiv.symm_apply_apply])
  have hφψ (a : α) : φ (ψ a) = a :=
    inl_injective (by rw [← hφ, ← hψ, Equiv.apply_symm_apply])
  let p : Equiv.Perm α := ⟨φ, ψ, hψφ, hφψ⟩
  have hp : PreservesOrder p := fun x y ↦ by
    change φ x ≤ φ y ↔ x ≤ y
    rw [← inl_le_inl_iff (β := β), ← hφ, ← hφ, he, inl_le_inl_iff]
  rw [hφ]
  exact congrArg inl (hα p hp a)

/-- An order automorphism of a sum that maps the right summand onto itself is the identity there,
when the right summand is rigid. -/
theorem eq_inr_of_orderRigid {e : Equiv.Perm (α ⊕ β)} (he : PreservesOrder e)
    (hβ : OrderRigid β) (h : ∀ b, ∃ b', e (inr b) = inr b')
    (h' : ∀ b, ∃ b', e.symm (inr b) = inr b') (b : β) : e (inr b) = inr b := by
  choose φ hφ using h
  choose ψ hψ using h'
  have hψφ (b : β) : ψ (φ b) = b :=
    inr_injective (by rw [← hψ, ← hφ, Equiv.symm_apply_apply])
  have hφψ (b : β) : φ (ψ b) = b :=
    inr_injective (by rw [← hφ, ← hψ, Equiv.apply_symm_apply])
  let p : Equiv.Perm β := ⟨φ, ψ, hψφ, hφψ⟩
  have hp : PreservesOrder p := fun x y ↦ by
    change φ x ≤ φ y ↔ x ≤ y
    rw [← inr_le_inr_iff (α := α), ← hφ, ← hφ, he, inr_le_inr_iff]
  rw [hφ]
  exact congrArg inr (hβ p hp b)

/-- An order automorphism of a sum of two posets that are connected by zigzags and not
order-isomorphic maps the left summand into itself. -/
theorem exists_eq_inl_of_isEmpty_orderIso (hα : ∀ x y : α, Relation.EqvGen (· ≤ ·) x y)
    (hβ : ∀ x y : β, Relation.EqvGen (· ≤ ·) x y) (hiso : IsEmpty (α ≃o β))
    {e : Equiv.Perm (α ⊕ β)} (he : PreservesOrder e) (a : α) : ∃ a', e (inl a) = inl a' := by
  have hmono : Monotone (e ∘ inl : α → α ⊕ β) := fun x y hxy ↦ (he _ _).2 (inl_le_inl_iff.2 hxy)
  have hmono' : Monotone (e.symm ∘ inr : β → α ⊕ β) := fun x y hxy ↦
    (he.symm _ _).2 (inr_le_inr_iff.2 hxy)
  rcases forall_eq_inl_or_forall_eq_inr hmono hα with h | h
  · exact h a
  exfalso
  obtain ⟨b, hb⟩ := h a
  rcases forall_eq_inl_or_forall_eq_inr hmono' hβ with h' | h'
  · choose φ hφ using h
    choose ψ hψ using h'
    have hψφ (a : α) : ψ (φ a) = a := inl_injective (by
      rw [← hψ, Function.comp_apply, ← hφ, Function.comp_apply, Equiv.symm_apply_apply])
    have hφψ (b : β) : φ (ψ b) = b := inr_injective (by
      rw [← hφ, Function.comp_apply, ← hψ, Function.comp_apply, Equiv.apply_symm_apply])
    refine hiso.false ⟨⟨φ, ψ, hψφ, hφψ⟩, fun {x y} ↦ ?_⟩
    change φ x ≤ φ y ↔ x ≤ y
    rw [← inr_le_inr_iff (α := α), ← hφ, ← hφ, Function.comp_apply, Function.comp_apply, he,
      inl_le_inl_iff]
  · obtain ⟨b', hb'⟩ := h' b
    have hba : e.symm (inr b) = inl a := by
      rw [← hb, Function.comp_apply, Equiv.symm_apply_apply]
    rw [Function.comp_apply, hba] at hb'
    exact inl_ne_inr hb'

/-- A sum of two rigid posets that are connected by zigzags and not order-isomorphic is
rigid. -/
theorem orderRigid_sum (hα : ∀ x y : α, Relation.EqvGen (· ≤ ·) x y)
    (hβ : ∀ x y : β, Relation.EqvGen (· ≤ ·) x y) (hiso : IsEmpty (α ≃o β))
    (rα : OrderRigid α) (rβ : OrderRigid β) : OrderRigid (α ⊕ β) := by
  intro e he x
  have hl := exists_eq_inl_of_isEmpty_orderIso hα hβ hiso he
  have hl' := exists_eq_inl_of_isEmpty_orderIso hα hβ hiso he.symm
  have hr (b : β) : ∃ b', e (inr b) = inr b' := by
    rcases hb : e (inr b) with a | b'
    · obtain ⟨a', ha'⟩ := hl' a
      rw [← hb, Equiv.symm_apply_apply] at ha'
      exact absurd ha' inr_ne_inl
    · exact ⟨b', rfl⟩
  have hr' (b : β) : ∃ b', e.symm (inr b) = inr b' := by
    rcases hb : e.symm (inr b) with a | b'
    · obtain ⟨a', ha'⟩ := hl a
      rw [← hb, Equiv.apply_symm_apply] at ha'
      exact absurd ha' inr_ne_inl
    · exact ⟨b', rfl⟩
  rcases x with a | b
  · exact eq_inl_of_orderRigid he rα hl hl' a
  · exact eq_inr_of_orderRigid he rβ hr hr' b

/-- The exchange of the two copies is an order automorphism. -/
theorem preservesOrder_sumSwap : PreservesOrder (sumSwap α) := fun _ _ ↦ swap_le_swap_iff

/-- An order automorphism of two copies of a rigid poset connected by zigzags that maps the first
copy into itself is the identity. -/
theorem eq_self_of_sum_self (hα : ∀ x y : α, Relation.EqvGen (· ≤ ·) x y) (rα : OrderRigid α)
    {e : Equiv.Perm (α ⊕ α)} (he : PreservesOrder e) (hl : ∀ a, ∃ a', e (inl a) = inl a')
    (x : α ⊕ α) : e x = x := by
  have hr (a : α) : ∃ a', e (inr a) = inr a' := by
    have hmono : Monotone (e ∘ inr : α → α ⊕ α) := fun x y hxy ↦
      (he _ _).2 (inr_le_inr_iff.2 hxy)
    rcases forall_eq_inl_or_forall_eq_inr hmono hα with h | h
    · exfalso
      rcases hy : e.symm (inr a) with c | c
      · obtain ⟨c', hc'⟩ := hl c
        rw [← hy, Equiv.apply_symm_apply] at hc'
        exact inr_ne_inl hc'
      · obtain ⟨c', hc'⟩ := h c
        rw [Function.comp_apply, ← hy, Equiv.apply_symm_apply] at hc'
        exact inr_ne_inl hc'
    · exact h a
  have hl' (a : α) : ∃ a', e.symm (inl a) = inl a' := by
    rcases hy : e.symm (inl a) with c | c
    · exact ⟨c, rfl⟩
    · obtain ⟨c', hc'⟩ := hr c
      rw [← hy, Equiv.apply_symm_apply] at hc'
      exact absurd hc' inl_ne_inr
  have hr' (a : α) : ∃ a', e.symm (inr a) = inr a' := by
    rcases hy : e.symm (inr a) with c | c
    · obtain ⟨c', hc'⟩ := hl c
      rw [← hy, Equiv.apply_symm_apply] at hc'
      exact absurd hc' inr_ne_inl
    · exact ⟨c, rfl⟩
  rcases x with a | a
  · exact eq_inl_of_orderRigid he rα hl hl' a
  · exact eq_inr_of_orderRigid he rα hr hr' a

/-- The only order automorphisms of two copies of a rigid poset connected by zigzags are the
identity and the exchange of the two copies. -/
theorem eq_self_or_eq_swap_of_sum_self (hα : ∀ x y : α, Relation.EqvGen (· ≤ ·) x y)
    (rα : OrderRigid α) {e : Equiv.Perm (α ⊕ α)} (he : PreservesOrder e) :
    (∀ x, e x = x) ∨ ∀ x, e x = x.swap := by
  have hmono : Monotone (e ∘ inl : α → α ⊕ α) := fun x y hxy ↦
    (he _ _).2 (inl_le_inl_iff.2 hxy)
  rcases forall_eq_inl_or_forall_eq_inr hmono hα with h | h
  · exact Or.inl (eq_self_of_sum_self hα rα he h)
  · refine Or.inr fun x ↦ ?_
    have key := eq_self_of_sum_self hα rα (preservesOrder_sumSwap.mul he) (fun a ↦ by
      obtain ⟨b, hb⟩ := h a
      exact ⟨b, by rw [Equiv.Perm.mul_apply, ← Function.comp_apply (f := e), hb]; rfl⟩) x
    rw [Equiv.Perm.mul_apply, sumSwap_apply] at key
    calc e x = (e x).swap.swap := (swap_swap _).symm
      _ = x.swap := by rw [key]

/-- The order automorphisms of two copies of a rigid poset connected by zigzags commute. -/
theorem orderAutomorphismsCommute_sum_self (hα : ∀ x y : α, Relation.EqvGen (· ≤ ·) x y)
    (rα : OrderRigid α) : OrderAutomorphismsCommute (α ⊕ α) := by
  intro e f he hf x
  rcases eq_self_or_eq_swap_of_sum_self hα rα he with h₁ | h₁ <;>
    rcases eq_self_or_eq_swap_of_sum_self hα rα hf with h₂ | h₂ <;>
    simp only [h₁, h₂]

end Order

section Topology

/-- A sum of two nonempty spaces is not preconnected. -/
theorem not_preconnectedSpace_sum [TopologicalSpace α] [TopologicalSpace β] [Nonempty α]
    [Nonempty β] : ¬ PreconnectedSpace (α ⊕ β) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty α›
  obtain ⟨b⟩ := ‹Nonempty β›
  rcases isClopen_iff.1 (isClopen_range_inl (X := α) (Y := β)) with h' | h'
  · exact (h' ▸ mem_range_self a : inl a ∈ (∅ : Set (α ⊕ β)))
  · have : inr b ∈ range (inl : α → α ⊕ β) := h' ▸ mem_univ _
    obtain ⟨_, h''⟩ := this
    exact inl_ne_inr h''

/-- Exchanging the two summands by constant maps gives a continuous self-map of a sum of two
nonempty spaces without fixed points. -/
theorem not_fixedPointProperty_sum [TopologicalSpace α] [TopologicalSpace β] [Nonempty α]
    [Nonempty β] : ¬ FixedPointProperty (α ⊕ β) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty α›
  obtain ⟨b⟩ := ‹Nonempty β›
  obtain ⟨x, hx⟩ := h.out (Sum.elim (fun _ ↦ inr b) (fun _ ↦ inl a))
    (continuous_const.sumElim continuous_const)
  rcases x with x | x <;> simp at hx

/-- The exchange of two copies of a nonempty space is a homeomorphism without fixed points. -/
theorem not_homeomorphismFixedPointProperty_sum_self [TopologicalSpace α] :
    ¬ HomeomorphismFixedPointProperty (α ⊕ α) := by
  intro h
  obtain ⟨x, hx⟩ := h.out (Homeomorph.sumComm α α)
  exact sumSwap_apply_ne x hx

/-- Two copies of a nonempty space are not rigid: their exchange is a homeomorphism. -/
theorem not_rigidSpace_sum_self [TopologicalSpace α] [Nonempty α] : ¬ RigidSpace (α ⊕ α) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty α›
  have := DFunLike.congr_fun (h.out (Homeomorph.sumComm α α)) (inl a)
  simp at this

variable [PartialOrder α] [PartialOrder β] [TopologicalSpace α] [TopologicalSpace β]
  [Topology.IsUpperSet α] [Topology.IsUpperSet β]

/-- The sum topology of two upper set topologies is the upper set topology of the sum order. -/
instance instIsUpperSetSum : Topology.IsUpperSet (α ⊕ β) := by
  refine ⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩
  change IsOpen s ↔ IsUpperSet s
  rw [isOpen_sum_iff, Topology.IsUpperSet.isOpen_iff_isUpperSet,
    Topology.IsUpperSet.isOpen_iff_isUpperSet, isUpperSet_sum_iff]

/-- A sum of two spaces is normal exactly when both are. -/
theorem normalSpace_sum_iff [Finite α] [Finite β] :
    NormalSpace (α ⊕ β) ↔ NormalSpace α ∧ NormalSpace β := by
  simp only [FiniteT0.normalSpace_iff_unique_minimum_below, Sum.forall, isMin_inl_iff,
    isMin_inr_iff, inl_le_inl_iff, inr_le_inr_iff, not_inl_le_inr, not_inr_le_inl,
    inl.injEq, inr.injEq, IsEmpty.forall_iff, implies_true, and_true, true_and]

/-- A sum of two spaces is completely normal exactly when both are. -/
theorem completelyNormalSpace_sum_iff :
    CompletelyNormalSpace (α ⊕ β) ↔ CompletelyNormalSpace α ∧ CompletelyNormalSpace β := by
  simp only [FiniteT0.completelyNormalSpace_iff_comparable_below, Sum.forall, inl_le_inl_iff,
    inr_le_inr_iff, not_inl_le_inr, not_inr_le_inl, IsEmpty.forall_iff, implies_true, and_true,
    true_and, or_false]

/-- A sum of two finite spaces is extremally disconnected exactly when both are. -/
theorem extremallyDisconnected_sum_iff [Finite α] [Finite β] :
    ExtremallyDisconnected (α ⊕ β) ↔ ExtremallyDisconnected α ∧ ExtremallyDisconnected β := by
  simp only [FiniteT0.extremallyDisconnected_iff_unique_maximum_above, Sum.forall,
    isMax_inl_iff, isMax_inr_iff, inl_le_inl_iff, inr_le_inr_iff, not_inl_le_inr,
    not_inr_le_inl, inl.injEq, inr.injEq, IsEmpty.forall_iff, implies_true, and_true, true_and]

/-- A sum of two spaces is semiregular exactly when both are. -/
theorem semiregularSpace_sum_iff :
    SemiregularSpace (α ⊕ β) ↔ SemiregularSpace α ∧ SemiregularSpace β := by
  simp only [FiniteT0.semiregularSpace_iff_common_upper_bounds, Sum.forall, Sum.exists,
    inl_le_inl_iff, inr_le_inr_iff, not_inl_le_inr, not_inr_le_inl, false_and, and_false,
    exists_false, or_false, false_or, IsEmpty.forall_iff, implies_true, and_true, true_and]
  constructor
  · rintro ⟨h₁, h₂⟩
    exact ⟨fun x ↦ (h₁ x).1, fun x ↦ (h₂ x).2⟩
  · rintro ⟨h₁, h₂⟩
    exact ⟨fun x ↦ ⟨h₁ x, fun b h ↦ h b le_rfl⟩, fun x ↦ ⟨fun a h ↦ h a le_rfl, h₂ x⟩⟩

/-- A sum of two finite spaces has covering dimension at most one exactly when both do. -/
theorem dimAtMostOneSpace_sum_iff [Finite α] [Finite β] :
    DimAtMostOneSpace (α ⊕ β) ↔ DimAtMostOneSpace α ∧ DimAtMostOneSpace β := by
  simp only [dimAtMostOneSpace_iff, Sum.forall, minimalBelow_inl, minimalBelow_inr,
    ncard_image_of_injective _ inl_injective, ncard_image_of_injective _ inr_injective]

/-- An order isomorphism between upper set topologies is a homeomorphism. -/
def _root_.OrderIso.toHomeomorphOfIsUpperSet (e : α ≃o β) : α ≃ₜ β where
  toEquiv := e.toEquiv
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.1 e.monotone
  continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.1 e.symm.monotone

/-- A sum of two connected, rigid, non-homeomorphic spaces with upper set topologies is rigid. -/
theorem rigidSpace_sum [PreconnectedSpace α] [PreconnectedSpace β] [RigidSpace α] [RigidSpace β]
    (hiso : IsEmpty (α ≃ₜ β)) : RigidSpace (α ⊕ β) :=
  rigidSpace_iff.2 (orderRigid_sum (FiniteT0.preconnectedSpace_iff_comparability.1 ‹_›)
    (FiniteT0.preconnectedSpace_iff_comparability.1 ‹_›)
    ⟨fun e ↦ hiso.false e.toHomeomorphOfIsUpperSet⟩ (rigidSpace_iff.1 ‹_›)
    (rigidSpace_iff.1 ‹_›))

/-- Two copies of a connected rigid space with the upper set topology have an abelian
homeomorphism group. -/
theorem abelianHomeomorphismGroup_sum_self [PreconnectedSpace α] [RigidSpace α] :
    AbelianHomeomorphismGroup (α ⊕ α) :=
  abelianHomeomorphismGroup_iff.2 (orderAutomorphismsCommute_sum_self
    (FiniteT0.preconnectedSpace_iff_comparability.1 ‹_›) (rigidSpace_iff.1 ‹_›))

end Topology

example : ¬ RigidSpace (WithUpperSet (Fin 2) ⊕ WithUpperSet (Fin 2)) := not_rigidSpace_sum_self

end TopologyByExample.FinitePoset
