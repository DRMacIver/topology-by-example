/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.All
import all TopologyByExample.Theorems.AlphaMoving.Quotients

/-!
# Restricting the class of fibres in the proper image tests

Whenever the class of fibres includes singletons one need test
only one exceptional fibre at a time, and only the selection
property at its image.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.Alpha

universe u

/-- Proper images with first countable fibres in a specified class. -/
def FibreImages (C : ∀ A : Type u, [TopologicalSpace A] → Prop) (k : Kind)
    (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type u) [TopologicalSpace Y] (f : X → Y), FirstFibres f →
    (∀ y, C (f ⁻¹' {y})) → Space k Y

/-- The countable-fibre test. -/
abbrev CountableImages (k : Kind) (X : Type u) [TopologicalSpace X] :=
  FibreImages (fun A _ ↦ Countable A) k X

/-- The metrizable-fibre test. -/
abbrev MetricImages (k : Kind) (X : Type u) [TopologicalSpace X] :=
  FibreImages (fun A _ ↦ TopologicalSpace.MetrizableSpace A) k X

/-- The separable-fibre test. -/
abbrev SeparableImages (k : Kind) (X : Type u) [TopologicalSpace X] :=
  FibreImages (fun A _ ↦ TopologicalSpace.SeparableSpace A) k X

variable {X : Type u} [TopologicalSpace X] {k : Kind}
  {C : ∀ A : Type u, [TopologicalSpace A] → Prop}

theorem ProperImages.restrict (h : ProperImages k X) : FibreImages C k X :=
  fun Y _ f hf _ ↦ h Y f hf

theorem FibreImages.weaken {l : Kind} (h : FibreImages C k X) (hl : k.index ≤ l.index) :
    FibreImages C l X := fun Y _ f hf hc ↦ (h Y f hf hc).weaken hl

/-- Testing only the collapse of each member of the class suffices. -/
theorem fibreImages_iff [T2Space X] (hc : ∀ x : X, C ({x} : Set X)) :
    FibreImages C k X ↔
      ∀ (F : Set X), IsCompact F → FirstCountableTopology F → C F →
        ∀ x ∈ F, Selects k (Collapse.mk F x) := by
  constructor
  · intro h F hf ht hC x _
    obtain ⟨hp, hb⟩ := proper_collapse hf ht
    refine (h _ _ ⟨hp, Collapse.surjective_mk, hb⟩ ?_).out _
    intro y
    obtain ⟨a, rfl⟩ := Collapse.surjective_mk y
    by_cases ha : a ∈ F
    · rwa [collapse_fibre ha]
    have he : Collapse.mk F ⁻¹' {Collapse.mk F a} = {a} :=
      Set.ext fun _ ↦ ⟨fun he ↦
        (Collapse.eq_of_mk_eq_mk_of_notMem (Eq.symm he) ha).symm, fun he ↦ congrArg _ he⟩
    rw [he]
    exact hc a
  intro h Y _ f hp hC
  constructor
  intro y
  obtain ⟨x, hx⟩ := hp.onto y
  have hk := hp.proper.isCompact_preimage (isCompact_singleton (x := y))
  exact Motion.of_collapse hp.proper.continuous hp.proper.isClosedMap hp.onto
    hk.isClosed hx (h _ hk (hp.first _) (hC y) x hx)

end TopologyByExample.Alpha
