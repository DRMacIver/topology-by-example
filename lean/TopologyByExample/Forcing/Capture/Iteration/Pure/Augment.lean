/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Interpret
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Interval
public import TopologyByExample.Forcing.Capture.Iteration.Basic.BookDef
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Order
public import TopologyByExample.Forcing.Model.Elements

/-!
# Products of a prefix and its remaining pattern order

Keeping the unused patterns as a second factor gives uniformly
definable products at every cut, including the endpoint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V] {wide : Bool} {C : Plan V wide}
variable {i f p q r a b u w s t E : ZFSet.{u}}

open CaptureEvents CapturePatterns

/-- Graph of set difference. -/
theorem diff_def : Definable3 V (fun z x y ↦ z = x \ y) := by
  have h : Definable3 V (fun z x y ↦ ∀ a ∈ V, a ∈ z ↔ a ∈ x ∧ a ∉ y) := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = ρ 1 \ ρ 2
  rw [eq_iff_forall_mem (hρ 0) (sdiff_mem (hρ 1) (hρ 2))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_sdiff.symm

/-- Set difference, as an internal term. -/
theorem diff_internal : ∀ x ∈ V, ∀ y ∈ V, x \ y ∈ V :=
  fun _ hx _ hy ↦ sdiff_mem hx hy

/-- Underlying set of the pattern order at and after `i`. -/
def tails (C : Plan V wide) (i : ZFSet.{u}) := onSet V C.κ C.B (C.κ \ i) wide

/-- Underlying set of the pattern order as an internal term. -/
theorem tails_internal (C : Plan V wide) : ∀ i ∈ V, C.tails i ∈ V :=
  fun _ hi ↦ onSet_mem C.sys.coords C.sys.mem (sdiff_mem C.sys.coords hi)

/-- Uniform definition of the underlying set of a pattern order. -/
theorem tails_def (C : Plan V wide) : Definable2 V (fun X i ↦ X = C.tails i) := by
  have hκ := C.sys.coords
  have hp := patterns_mem hκ C.sys.mem wide
  have h : Definable2 V (fun X i ↦ ∀ z ∈ V, z ∈ X ↔ z ∈ patterns V C.κ C.B wide ∧
      dom z ⊆ C.κ \ i) := by zfdef [diff_def (V := V), diff_internal (V := V)]
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = C.tails (ρ 1)
  rw [eq_iff_forall_mem (hρ 0) (C.tails_internal _ (hρ 1))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl mem_onSet.symm

/-- The augmented order is the product of the iteration up to the cut and the pattern
order starting at the cut. -/
abbrev Iter.augmented (I : C.Iter f i) : ForcingPoset V :=
  prodPoset I.poset (C.sys.tail I.mem)

/-- The underlying set of the augmented order. -/
def augmentedP (C : Plan V wide) (i : ZFSet.{u}) := ZFSet.prod (C.pool i) (C.tails i)

/-- The underlying set of the augmented order is an internal term. -/
theorem augmentedP_internal (C : Plan V wide) : ∀ i ∈ V, C.augmentedP i ∈ V :=
  fun _ hi ↦ prod_mem (C.pool_mem hi) (C.tails_internal _ hi)

/-- Uniform definition of the underlying set of the augmented order. -/
theorem augmentedP_def (C : Plan V wide) : Definable2 V (fun X i ↦ X = C.augmentedP i) := by
  have h : Definable2 V (fun X i ↦ ∀ z ∈ V, z ∈ X ↔ ∃ p ∈ C.pool i, ∃ s ∈ C.tails i,
      z = ZFSet.pair p s) := by zfdef [C.pool_def, C.pool_internal, C.tails_def, C.tails_internal]
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = C.augmentedP (ρ 1)
  rw [eq_iff_forall_mem (hρ 0) (C.augmentedP_internal _ (hρ 1))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_prod.symm

/-- Comparison at an arbitrary cut. -/
def AugLe (C : Plan V wide) (f i p q : ZFSet.{u}) : Prop :=
  ∃ u ∈ C.pool i, ∃ w ∈ C.tails i, p = ZFSet.pair u w ∧
  ∃ a ∈ C.pool i, ∃ b ∈ C.tails i, q = ZFSet.pair a b ∧
    ZFSet.pair u a ∈ C.rel f i ∧ b ⊆ w

/-- Comparison at a cut is uniformly definable. -/
theorem augLe_def (C : Plan V wide) (hf : f ∈ V) : Definable3 V (C.AugLe f) := by
  unfold AugLe
  zfdef [C.pool_def, C.pool_internal, C.tails_def, C.tails_internal, C.rel_def, C.rel_internal]

/-- The unbundled comparison agrees with the order of the product. -/
theorem Iter.augLe_iff (I : C.Iter f i) : C.AugLe f i p q ↔ I.augmented.Le p q := by
  constructor
  · rintro ⟨u, -, w, hw, rfl, a, -, b, hb, rfl, h, hs⟩
    exact prodPoset_le_iff.mpr ⟨h, System.le_iff.mpr ⟨hw, hb, hs⟩⟩
  intro h
  obtain ⟨u, hu, w, hw, rfl⟩ := ZFSet.mem_prod.mp h.mem_left
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp h.mem_right
  obtain ⟨h₁, h₂⟩ := prodPoset_le_iff.mp h
  exact ⟨u, hu, w, hw, rfl, a, ha, b, hb, rfl, h₁, (System.le_iff.mp h₂).2.2⟩

/-- Density of an event below a pair at a cut. -/
def AugForces (C : Plan V wide) (f i E p t : ZFSet.{u}) : Prop :=
  ∀ q ∈ C.augmentedP i, C.AugLe f i q p →
    ∃ r ∈ C.augmentedP i, C.AugLe f i r q ∧ At E r t

/-- A uniform definition of forcing. -/
theorem augForces_def (C : Plan V wide) (hf : f ∈ V) : Def4 V (C.AugForces f) := by
  unfold AugForces
  bookdef [C.augmentedP_def, C.augmentedP_internal, C.augLe_def hf, def_at]

/-- Agreement with the event forcing relation. -/
theorem Iter.augForces_iff (I : C.Iter f i) :
    C.AugForces f i E p t ↔ CaptureEvents.Forces I.augmented E p t := by
  unfold AugForces CaptureEvents.Forces
  simp only [I.augLe_iff]
  rfl

end Plan

end TopologyByExample.Forcing.CaptureIteration
