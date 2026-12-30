/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Components
public import TopologyByExample.Theorems.ChartDiagonal.Separation
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Separating points on each connected component

The components of a locally connected space are clopen. Choose one
sequence of functions on each component and add the component index
as a discrete coordinate. This deals with arbitrarily many components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open Cardinal TopologicalSpace

variable {X : Type*} [TopologicalSpace X] [T1Space X] [NormalSpace X]
  [Develop.Developable X]

private theorem separate_on {C : Set X} (hc : IsClosed C) (hs : #C ≤ 𝔠) :
    ∃ f : X → ℕ → ℝ, ContinuousOn f C ∧ InjOn f C := by
  classical
  have : NormalSpace C := hc.isClosedEmbedding_subtypeVal.normalSpace
  have : Develop.Developable C := Develop.embedding IsEmbedding.subtypeVal
  obtain ⟨g, hg, hi⟩ := separating_functions hs
  let f := fun x ↦ if h : x ∈ C then g ⟨x, h⟩ else 0
  have he {x : X} (hx : x ∈ C) : f x = g ⟨x, hx⟩ := dite_eq_left hx
  refine ⟨f, continuousOn_iff_continuous_domRestrict.mpr ?_, fun x hx y hy h ↦ ?_⟩
  · exact hg.congr (fun x ↦ (he x.property).symm)
  exact congrArg Subtype.val (hi ((he hx).symm.trans (h.trans (he hy))))

variable [LocallyConnectedSpace X]

/-- The discrete index of a component together with countably many
continuous real coordinates separates the points of a locally connected
normal developable T₁ space whose components each have cardinality at
most the continuum. -/
theorem separate_components (hs : ∀ x : X, #(connectedComponent x) ≤ 𝔠) :
    ∃ f : X → ConnectedComponents X × (ℕ → ℝ), Continuous f ∧ Injective f := by
  let q := @ConnectedComponents.mk X _
  have hq : Continuous q := ConnectedComponents.isQuotientMap_coe.continuous
  let C (a : ConnectedComponents X) := q ⁻¹' {a}
  have hc (a) : IsClopen (C a) :=
    ⟨isClosed_singleton.preimage hq, (isOpen_discrete _).preimage hq⟩
  have hk (a) : #(C a) ≤ 𝔠 := by
    obtain ⟨x, rfl⟩ := ConnectedComponents.surjective_coe a
    simpa only [C, q, connectedComponents_preimage_singleton] using hs x
  choose g hg hi using fun a ↦ separate_on (hc a).1 (hk a)
  refine ⟨fun x ↦ (q x, g (q x) x), hq.prodMk (continuous_iff_continuousAt.mpr ?_),
    fun x y h ↦ ?_⟩
  · intro x
    have hx : C (q x) ∈ 𝓝 x := (hc _).2.mem_nhds rfl
    refine ((hg _).continuousAt hx).congr ?_
    filter_upwards [hx] with y hy
    exact congrArg (fun a ↦ g a y) (show q y = q x from hy).symm
  have he : q x = q y := congrArg Prod.fst h
  have hv : g (q x) x = g (q y) y := congrArg Prod.snd h
  rw [← he] at hv
  exact hi _ rfl he.symm hv

/-- On a weakly locally compact space the cardinality hypothesis on
components is automatic. -/
theorem compression [WeaklyLocallyCompactSpace X] :
    ∃ f : X → ConnectedComponents X × (ℕ → ℝ), Continuous f ∧ Injective f := by
  have : FirstCountableTopology X := Develop.first
  exact separate_components compact_component_card

end TopologyByExample.ChartDiagonal
