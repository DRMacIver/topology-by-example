/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.Append

/-!
# Definability of the basic operations

An operation on the sets of a transitive model is definable if membership in its value is definable.
Hence the values of functions, unions, intersections, products, the addition of a point to a set and
the extension of a sequence by one term are definable, and so are the infinite sets of natural
numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- An operation of two variables is definable if membership in its value is definable. -/
theorem definable3_operation (f : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (hmem : ∀ x ∈ V, ∀ y ∈ V, f x y ∈ V) (hd : Definable3 V fun z x y ↦ z ∈ f x y) :
    Definable3 V fun w x y ↦ w = f x y := by
  have h : Definable3 V fun w x y ↦ ∀ z ∈ V, z ∈ w ↔ z ∈ f x y := by zfdef [hd]
  refine h.of_iff fun ρ hρ ↦ ?_
  change (∀ z ∈ V, z ∈ ρ 0 ↔ z ∈ f (ρ 1) (ρ 2)) ↔ ρ 0 = f (ρ 1) (ρ 2)
  refine ⟨fun h ↦ ZFSet.ext fun z ↦ ?_, fun h _ _ ↦ by rw [h]⟩
  exact ⟨fun hz ↦ (h _ (trans (hρ 0) hz)).mp hz,
    fun hz ↦ (h _ (trans (hmem _ (hρ 1) _ (hρ 2)) hz)).mpr hz⟩

/-- The value of a function at an argument is definable. -/
theorem definable_value : Definable3 V fun y f x ↦ y = apply f x :=
  (DefTerm.apply (.var 0) (.var 1)).graph

/-- The addition of a point to a set is definable. -/
theorem definable_insert : Definable3 V fun y a b ↦ y = insert a b :=
  (DefTerm.insert (.var 0) (.var 1)).graph

/-- Products of two sets are definable. -/
theorem definable_prod : Definable3 V fun y a b ↦ y = ZFSet.prod a b :=
  (DefTerm.prod (.var 0) (.var 1)).graph

/-- Intersections of two sets are definable. -/
theorem definable_inter : Definable3 V fun y a b : ZFSet.{u} ↦ y = a ∩ b := by
  refine definable3_operation (· ∩ ·) (fun _ h _ h' ↦ inter_mem h h') ?_
  have h : Definable3 V fun z a b ↦ z ∈ a ∧ z ∈ b := by zfdef
  exact h.of_iff fun _ _ ↦ ZFSet.mem_inter.symm

/-- The intersection of two definable terms is a definable term. -/
theorem DefTerm.inter {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V fun ρ ↦ t ρ ∩ s ρ :=
  .app2 definable_inter (fun _ h _ h' ↦ inter_mem h h') ht hs

/-- The extension of a definable term by a definable term is a definable term. -/
theorem DefTerm.snoc {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V fun ρ ↦ Forcing.snoc (t ρ) (s ρ) :=
  .insert (.pair ht.dom hs) ht

/-- The extension of a sequence by one term is definable. -/
theorem definable_snoc : Definable3 V fun y s x ↦ y = snoc s x :=
  (DefTerm.snoc (.var 0) (.var 1)).graph

/-- To be an infinite set of natural numbers is definable. -/
theorem definable1_infiniteSubOmega {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable1 M IsInfiniteSubOmega := by
  unfold IsInfiniteSubOmega
  zfdef

end TopologyByExample.Forcing
