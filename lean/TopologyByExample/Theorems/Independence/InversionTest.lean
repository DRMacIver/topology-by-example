/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import Mathlib.Topology.Sets.Compacts
import Mathlib.Topology.Sets.Opens
import Mathlib.Topology.CompactOpen

/-!
# A test for discontinuity of inversion

On any prescribed compact set the homeomorphism only moves points
inside a small neighbourhood of p. An inverse that sends p out of
a fixed neighbourhood prevents continuity of inversion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

/-- If a point can be reached from outside a fixed neighbourhood while
on each specified compact set the motion stays within an arbitrarily
small neighbourhood, then inversion is discontinuous. -/
theorem inversion_discontinuous {X : Type*} [TopologicalSpace X] [T2Space X] (p : X)
    {V : Set X} (hv : IsOpen V) (hp : p ∈ V)
    (h : ∀ K : Set X, IsCompact K → ∀ U : Set X, IsOpen U → p ∈ U →
      ∃ e : X ≃ₜ X, e.symm p ∉ V ∧ (∀ x ∈ K, e x = x ∨ (x ∈ U ∧ e x ∈ U))) :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    ¬ Continuous fun f : X ≃ₜ X ↦ f.symm := by
  intro _ hc
  let I := Compacts X × (OpenNhdsOf p)ᵒᵈ
  choose e he hm using fun i : I ↦ h i.1 i.1.isCompact
    (OrderDual.ofDual i.2 : OpenNhdsOf p)
    (OrderDual.ofDual i.2).isOpen (OrderDual.ofDual i.2).mem
  have hlim : Tendsto e atTop (𝓝 (Homeomorph.refl X)) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hk W hw hwk
    have ha : ∃ U : OpenNhdsOf p, (U : Set X) ⊆ W ∨ (U : Set X) ⊆ Kᶜ := by
      by_cases hpk : p ∈ K
      · exact ⟨⟨⟨W, hw⟩, hwk hpk⟩, Or.inl subset_rfl⟩
      exact ⟨⟨⟨Kᶜ, hk.isClosed.isOpen_compl⟩, hpk⟩, Or.inr subset_rfl⟩
    obtain ⟨U, hu⟩ := ha
    filter_upwards [eventually_ge_atTop ((⟨K, hk⟩, OrderDual.toDual U) : I)] with i hi x hx
    change e i x ∈ W
    have hs : ((OrderDual.ofDual i.2 : OpenNhdsOf p) : Set X) ⊆ U := hi.2
    rcases hm i x (hi.1 hx) with hfix | ⟨hxu, hex⟩
    · rw [hfix]
      exact hwk hx
    exact hu.elim (fun hu ↦ hu (hs hex)) (fun hu ↦ (hu (hs hxu) hx).elim)
  have hinv := (hc.tendsto (Homeomorph.refl X)).comp hlim
  rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen] at hinv
  obtain ⟨i, hi⟩ := (hinv _ isCompact_singleton V hv (singleton_subset_iff.mpr hp)).exists
  exact he i (hi (mem_singleton p))

/-- Under the same hypothesis the homeomorphisms do not form a topological group in the
compact-open topology. -/
theorem inversion_test {X : Type*} [TopologicalSpace X] [T2Space X] (p : X)
    {V : Set X} (hv : IsOpen V) (hp : p ∈ V)
    (h : ∀ K : Set X, IsCompact K → ∀ U : Set X, IsOpen U → p ∈ U →
      ∃ e : X ≃ₜ X, e.symm p ∉ V ∧ (∀ x ∈ K, e x = x ∨ (x ∈ U ∧ e x ∈ U))) :
    ¬ CompactOpenHomeoGroup X :=
  fun hc ↦ inversion_discontinuous p hv hp h hc.continuous_symm

end TopologyByExample.Independence
