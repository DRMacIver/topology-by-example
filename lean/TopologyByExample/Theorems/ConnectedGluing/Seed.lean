/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.MetricSpace.Polish

/-!
# The seed required for a light resolution

A seed projects onto Baire space. Over a countable dense family of
coordinates the fibres are singletons called ports. After deleting any
set of ports, each continuous two-colouring of the remainder is constant
on all surviving fibres over a neighbourhood of any given coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Filter

namespace TopologyByExample.ConnectedGluing

/-- The horizontal space for the light resolution. -/
abbrev BaireSeq := ℕ → ℕ

/-- A completely metrized seed with a discrete set of singleton fibres
on which arbitrary deletions preserve binary reflection. -/
structure Seed where
  /-- The seed space. -/
  Z : Type
  /-- A compatible metric. -/
  [metric : MetricSpace Z]
  /-- Metric completeness. -/
  [complete : CompleteSpace Z]
  /-- A countable basis. -/
  [second : SecondCountableTopology Z]
  /-- All components of the seed are singletons. -/
  [totally : TotallyDisconnectedSpace Z]
  /-- Port coordinates. -/
  D : Set BaireSeq
  /-- The port coordinates are countable. -/
  [countable : Countable D]
  /-- The port coordinates are dense. -/
  dense : Dense D
  /-- Projection to Baire space. -/
  project : Z → BaireSeq
  /-- Continuity of projection. -/
  continuous : Continuous project
  /-- Surjectivity of projection. -/
  onto : Surjective project
  /-- The point over each port coordinate. -/
  port : D → Z
  /-- The port has the given coordinate. -/
  project_port : ∀ u, project (port u) = u.val
  /-- The port is the only point with that coordinate. -/
  unique : ∀ x u, project x = u.val → x = port u
  /-- The port set is closed. -/
  closed : IsClosed (range port)
  /-- The port set is discrete. -/
  discrete : IsDiscrete (range port)
  /-- Saturated monochrome neighbourhoods after arbitrary port deletions. -/
  window : ∀ A : Set BaireSeq, A ⊆ D → ∀ f : Z → Bool, ContinuousOn f (project ⁻¹' A)ᶜ →
    ∀ x, project x ∉ A → ∃ V : Set BaireSeq, IsOpen V ∧ project x ∈ V ∧
      ∀ y, project y ∉ A → project y ∈ V → f y = f x

attribute [instance] Seed.metric Seed.complete Seed.second Seed.totally Seed.countable

namespace Seed

variable (s : Seed)

/-- Different marked coordinates have different ports. -/
theorem injective : Injective s.port :=
  fun u v he ↦ Subtype.ext ((s.project_port u).symm.trans
    ((congrArg s.project he).trans (s.project_port v)))

/-- The inverse image of the dense family consists precisely of the ports. -/
theorem preimage : s.project ⁻¹' s.D = range s.port := by
  ext x
  constructor
  · intro hx
    exact ⟨⟨s.project x, hx⟩, (s.unique x _ rfl).symm⟩
  · rintro ⟨u, rfl⟩
    rw [mem_preimage, s.project_port]
    exact u.property

/-- Binary colourings factor over the complement of the deleted coordinates. -/
theorem factor {A : Set BaireSeq} (ha : A ⊆ s.D) {f : s.Z → Bool}
    (hf : ContinuousOn f (s.project ⁻¹' A)ᶜ) :
    ∃ g : BaireSeq → Bool, ContinuousOn g Aᶜ ∧ EqOn f (g ∘ s.project) (s.project ⁻¹' A)ᶜ := by
  choose t ht using s.onto
  refine ⟨f ∘ t, ?_, ?_⟩
  · intro b hb
    obtain ⟨V, hv, hx, he⟩ := s.window A ha f hf (t b) (by rwa [ht])
    rw [ht] at hx
    have h : (f ∘ t) =ᶠ[𝓝[Aᶜ] b] fun _ ↦ f (t b) := by
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (hv.mem_nhds hx)]
        with c hc hcv
      exact he (t c) (by rwa [ht]) (by rwa [ht])
    exact tendsto_const_nhds.congr' h.symm
  · intro x hx
    obtain ⟨V, _, hv, he⟩ := s.window A ha f hf x hx
    exact (he (t (s.project x)) (by rwa [ht]) (by rwa [ht])).symm

/-- Every nonempty clopen of the whole seed meets the port set. -/
theorem hits_ports {U : Set s.Z} (hu : IsClopen U) (hn : U.Nonempty) :
    (U ∩ range s.port).Nonempty := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨V, hv, hxv, he⟩ := s.window ∅ (empty_subset _) U.boolIndicator
    ((continuous_boolIndicator_iff_isClopen U).mpr hu).continuousOn x (notMem_empty _)
  obtain ⟨u, huD, huv⟩ := s.dense.exists_mem_open hv ⟨s.project x, hxv⟩
  let a : s.D := ⟨u, huD⟩
  have h := he (s.port a) (notMem_empty _) (by rw [s.project_port]; exact huv)
  exact ⟨_, (U.mem_iff_boolIndicator _).mpr (h.trans ((U.mem_iff_boolIndicator x).mp hx)),
    mem_range_self a⟩

end Seed

end TopologyByExample.ConnectedGluing
