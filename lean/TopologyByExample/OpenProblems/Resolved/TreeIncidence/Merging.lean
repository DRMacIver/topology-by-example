/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Absolute merging for binary Souslin trees

In the Larson–Todorčević construction one needs to change the initial segment of a
branch after doing the iteration. The merging property of the original tree extends to
arbitrary candidate merges, since each such merge is a finite modification of one node.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel SouslinPair

/-- Closure under arbitrary coordinatewise choices between two nodes of the same level. -/
def Merging (S : ZFSet.{u}) : Prop :=
  ∀ {α x y z : ZFSet.{u}}, x ∈ S → y ∈ S → Bin α x → Bin α y → Bin α z → z ⊆ x ∪ y → z ∈ S

variable {K : Set ZFSet.{u}} [TransitiveModel K] {S : ZFSet.{u}}

/-- Merging inside a transitive model implies absolute merging. -/
theorem merging_of_internal (hS : S ∈ K) (hT : IsBinarySouslinTreeIn K S)
    (hm : ∀ α ∈ aleph1In K, ∀ x ∈ S, ∀ y ∈ S, ∀ z ∈ K,
      Bin α x → Bin α y → Bin α z → z ⊆ x ∪ y → z ∈ S) : Merging S := by
  have hc := coherent_of_merging hS hT hm
  intro α x y z hx hy bx by' bz hsub
  have he := bx.dom_eq.trans by'.dom_eq.symm
  have hxK := trans hS hx
  have hyK := trans hS hy
  have hα : α ∈ aleph1In K := bx.dom_eq ▸ hT.isOrdinal_dom hx
  apply hm α hα x hx y hy z _ bx by' bz hsub
  have hdel : Set.Finite {p | p ∈ x ∧ p ∉ z} := by
    refine (hc x hx y hy he).subset fun p hp ↦ ⟨hp.1, fun h ↦ hp.2 ?_⟩
    obtain ⟨ξ, hξ, b, -, rfl⟩ := bx.cases hp.1
    obtain ⟨c, hc⟩ := bz.total hξ
    have : b = c := (ZFSet.mem_union.mp (hsub hc)).elim (bx.uniq hp.1) (by'.uniq h)
    exact this.symm ▸ hc
  have hadd : Set.Finite {p | p ∈ z ∧ p ∉ x} :=
    (hc y hy x hx he.symm).subset fun p hp ↦
      ⟨(ZFSet.mem_union.mp (hsub hp.1)).resolve_left hp.2, hp.2⟩
  obtain ⟨D, hD, -, hd⟩ := CohenSymmetry.realise_finite (M := K) hdel fun _ h ↦ trans hxK h.1
  obtain ⟨A, hA, -, ha⟩ := CohenSymmetry.realise_finite (M := K) hadd fun _ h ↦
    trans hyK ((ZFSet.mem_union.mp (hsub h.1)).resolve_left h.2)
  have ez : z = (x \ D) ∪ A := by
    ext p
    rw [ZFSet.mem_union, ZFSet.mem_sdiff, hd, ha]
    change p ∈ z ↔ (p ∈ x ∧ ¬ (p ∈ x ∧ p ∉ z)) ∨ (p ∈ z ∧ p ∉ x)
    tauto
  exact ez.symm ▸ union_mem (sdiff_mem hxK hD) hA

/-- Use the same initial quantifiers as the internal merging property. -/
theorem Merging.coherent (hm : Merging S) (hS : S ∈ K) (hT : IsBinarySouslinTreeIn K S) :
    Coherent S :=
  coherent_of_merging hS hT fun _ _ _ hx _ hy _ _ ↦ hm hx hy

end TopologyByExample.Forcing.CoherentTree
