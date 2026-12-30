/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.FunctionallyCountable
public import Mathlib.Topology.Separation.GDelta

/-!
# Spaces whose closed sets are countable or cocountable

Local countability makes every countable set a Gδ. A countable basis
in a target gives a single countable exception set for all relevant
membership tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X]

/-- The closed sets are countable or have countable complement. -/
def ClosedSizes (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, IsClosed A → A.Countable ∨ Aᶜ.Countable

/-- The same dichotomy holds for open sets. -/
theorem ClosedSizes.opens (h : ClosedSizes X) (U : Set X) (ho : IsOpen U) :
    U.Countable ∨ Uᶜ.Countable := by
  simpa using (h _ ho.isClosed_compl).symm

/-- In a locally countable T₁ space every countable set is a Gδ. -/
theorem gdelta_countable [LocallyCountableSpace X] [T1Space X] {A : Set X}
    (ha : A.Countable) : IsGδ A := by
  choose U hu hc using LocallyCountableSpace.out (X := X)
  let V := ⋃ x ∈ A, interior (U x)
  have hv : IsOpen V := isOpen_biUnion fun _ _ ↦ isOpen_interior
  have ht : V.Countable := ha.biUnion fun x _ ↦ (hc x).mono interior_subset
  have hs : A ⊆ V := fun x hx ↦ mem_iUnion₂.mpr
    ⟨x, hx, mem_interior_iff_mem_nhds.mpr (hu x)⟩
  have he : V ∩ (V \ A)ᶜ = A := by
    ext x
    simp only [mem_inter_iff, mem_compl_iff, Set.mem_sdiff]
    exact ⟨fun h ↦ Classical.byContradiction fun hn ↦ h.2 ⟨h.1, hn⟩,
      fun h ↦ ⟨hs h, fun h' ↦ h'.2 h⟩⟩
  exact he ▸ hv.isGδ.inter (ht.mono sdiff_subset).isGδ_compl

/-- The dichotomy gives perfect normality in a normal locally countable
T₁ space. -/
theorem ClosedSizes.perfectlyNormal (h : ClosedSizes X) [NormalSpace X]
    [LocallyCountableSpace X] [T1Space X] : PerfectlyNormalSpace X where
  closed_gdelta := by
    intro A ha
    rcases h A ha with hc | hc
    · exact gdelta_countable hc
    simpa using hc.isGδ_compl

/-- A continuous map to a second countable T₀ space is constant away
from one countable set. -/
theorem ClosedSizes.constant_off_countable (h : ClosedSizes X) {Y : Type*}
    [TopologicalSpace Y] [SecondCountableTopology Y] [T0Space Y] {f : X → Y}
    (hf : Continuous f) : ∃ D : Set X, D.Countable ∧ ∀ x ∉ D, ∀ y ∉ D, f x = f y := by
  let B := countableBasis Y
  have hb : IsTopologicalBasis B := isBasis_countableBasis Y
  have exception (b : B) : ∃ A : Set X, A.Countable ∧
      ∀ x ∉ A, ∀ y ∉ A, (f x ∈ b.val ↔ f y ∈ b.val) := by
    rcases h.opens _ ((hb.isOpen b.property).preimage hf) with hc | hc
    · exact ⟨_, hc, fun _ hx _ hy ↦ iff_of_false hx hy⟩
    exact ⟨_, hc, fun _ hx _ hy ↦ iff_of_true (not_not.mp hx) (not_not.mp hy)⟩
  choose A ha he using exception
  have : Countable B := (countable_countableBasis Y).to_subtype
  refine ⟨⋃ b, A b, countable_iUnion ha, fun x hx y hy ↦ inseparable_iff_eq.mp ?_⟩
  exact hb.inseparable_iff.mpr fun b hB ↦ he ⟨b, hB⟩ x
    (fun h ↦ hx (mem_iUnion.mpr ⟨_, h⟩)) y (fun h ↦ hy (mem_iUnion.mpr ⟨_, h⟩))

/-- All continuous real images are countable. -/
theorem ClosedSizes.functionallyCountable (h : ClosedSizes X) : FunctionallyCountable X := by
  intro f hf
  obtain ⟨D, hd, he⟩ := h.constant_off_countable hf
  have hs : (f '' Dᶜ).Subsingleton := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact he x hx y hy
  refine ((hd.image f).union hs.countable).mono ?_
  rintro _ ⟨x, rfl⟩
  exact (em (x ∈ D)).imp (fun h ↦ mem_image_of_mem _ h) fun h ↦ mem_image_of_mem _ h

end TopologyByExample.Independence
