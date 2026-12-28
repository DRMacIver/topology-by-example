/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Chain
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Augment

/-!
# Deciding antichains in augmented orders

The definition is uniform in the cut. This lets us choose deciding
antichains simultaneously for a sequence of different orders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i k f p q r a u w t E A : ZFSet.{u}}

open CaptureEvents CapturePatterns

/-- Compatibility in the product at a cut. -/
def AugCompat (C : Plan V wide) (f i p q : ZFSet.{u}) :=
  ∃ r ∈ C.augmentedP i, C.AugLe f i r p ∧ C.AugLe f i r q

/-- Compatibility is uniformly definable. -/
theorem augCompat_def (C : Plan V wide) (hf : f ∈ V) : Definable3 V (C.AugCompat f) := by
  unfold AugCompat
  zfdef [C.augmentedP_def, C.augmentedP_internal, C.augLe_def hf]

/-- The compatibility condition is the one for the augmented poset. -/
theorem Iter.augCompat_iff (I : C.Iter f i) :
    C.AugCompat f i p q ↔ I.augmented.Compat p q := by
  unfold AugCompat
  simp only [I.augLe_iff]
  rfl

/-- Maximal antichain deciding one column of a given event. -/
def Deciding (C : Plan V wide) (f i E t A : ZFSet.{u}) :=
  (A ⊆ C.augmentedP i ∧
    ∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ C.AugCompat f i p q) ∧
  (∀ p ∈ C.augmentedP i, ∃ q ∈ A, C.AugCompat f i p q) ∧
  ∀ p ∈ A, At E p t ∨ ∀ q ∈ C.augmentedP i, C.AugLe f i q p → ¬ At E q t

/-- Uniform definition in the cut, event, parameter and antichain. -/
theorem deciding_def (C : Plan V wide) (hf : f ∈ V) : Def4 V (C.Deciding f) := by
  unfold Deciding
  bookdef [C.augmentedP_def, C.augmentedP_internal, C.augCompat_def hf, C.augLe_def hf, def_at]

namespace Iter

/-- A deciding antichain in the augmented order. -/
structure Decision (I : C.Iter f i) (E t A : ZFSet.{u}) : Prop where
  mem : A ∈ V
  max : I.augmented.IsMaxAntichain A
  verdict : ∀ p ∈ A, At E p t ∨ Refutes I.augmented E p t

variable (I : C.Iter f i)
include I

/-- The uniform predicate characterizes deciding antichains. -/
theorem decision_iff (hA : A ∈ V) : I.Decision E t A ↔ C.Deciding f i E t A := by
  unfold Deciding
  simp only [I.augCompat_iff, I.augLe_iff]
  exact ⟨fun h ↦ ⟨h.max.1, h.max.2, h.verdict⟩,
    fun h ↦ ⟨hA, ⟨h.1, h.2.1⟩, h.2.2⟩⟩

/-- Every internal relation admits a deciding antichain. -/
theorem decision (he : E ∈ V) (ht : t ∈ V) : ∃ A, I.Decision E t A := by
  let D p := At E p t ∨ Refutes I.augmented E p t
  have hd : Definable1 V D := by unfold D; zfdef [def_at, def_refutes I.augmented]
  obtain ⟨A, ha, hs, hm⟩ := exists_max_antichain_in_subset I.augmented
    (sep_mem_of_definable hd I.augmented.P_mem) ZFSet.sep_subset
  obtain ⟨hA, hant⟩ := (mem_antichainsIn I.augmented).mp ha
  refine ⟨A, hA, ⟨hant, ?_⟩, fun _ hp ↦ (ZFSet.mem_sep.mp (hs hp)).2⟩
  intro p hp
  by_cases h : Refutes I.augmented E p t
  · exact hm p (ZFSet.mem_sep.mpr ⟨hp, .inr h⟩)
  unfold Refutes at h
  push Not at h
  obtain ⟨q, hq, hl, he⟩ := h
  obtain ⟨r, hr, a, ha, h₁, h₂⟩ := hm q (ZFSet.mem_sep.mpr ⟨hq, .inl he⟩)
  exact ⟨r, hr, a, ha, h₁.trans hl, h₂⟩

end Iter

namespace Iter.Decision

section
variable {C : Plan V} {I : C.Iter f i} (D : I.Decision E t A)
include D

/-- The deciding antichain is countable. -/
theorem countable (hc : HasCCC V (C.sys.poset C.sys.coords)) : IsCountableIn V A :=
  I.prod_tail_ccc hc _ D.mem D.max.1

/-- The support of all the conditions in the first factor. -/
theorem prefix_countable (hc : HasCCC V (C.sys.poset C.sys.coords)) :
    IsCountableIn V (support (dom A)) := by
  refine hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
    (dom_mem D.mem) (dom_countable D.mem (D.countable hc)) ?_
  intro p hp
  obtain ⟨w, hw⟩ := mem_dom.mp hp
  exact (I.mem_iff.mp (ZFSet.pair_mem_prod.mp (D.max.1.1 hw)).1).countable

/-- The support of all the patterns in the second factor. -/
theorem tail_countable (hc : HasCCC V (C.sys.poset C.sys.coords)) :
    IsCountableIn V (support (ran A)) := by
  refine hasInjectionIn_dom_sUnion omega_mem (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
    (ran_mem D.mem) (isCountableIn_ran_of_isCountableIn D.mem (D.countable hc)) ?_
  intro w hw
  obtain ⟨p, hp⟩ := mem_ran.mp hw
  exact C.sys.countable (System.mem_poset.mp (ZFSet.pair_mem_prod.mp (D.max.1.1 hp)).2).1

end

variable {I : C.Iter f i} (D : I.Decision E t A)
include D

/-- The first support is contained in the cut. -/
theorem prefix_sub : support (dom A) ⊆ i := by
  intro k hk
  obtain ⟨p, hp, hk⟩ := mem_support.mp hk
  obtain ⟨w, hw⟩ := mem_dom.mp hp
  exact (I.mem_iff.mp (ZFSet.pair_mem_prod.mp (D.max.1.1 hw)).1).bound hk

/-- The second support is contained in the suffix. -/
theorem tail_sub : support (ran A) ⊆ C.κ \ i := by
  intro k hk
  obtain ⟨w, hw, hk⟩ := mem_support.mp hk
  obtain ⟨p, hp⟩ := mem_ran.mp hw
  exact (System.mem_poset.mp (ZFSet.pair_mem_prod.mp (D.max.1.1 hp)).2).2 hk

end Iter.Decision

end Plan

end TopologyByExample.Forcing.CaptureIteration
