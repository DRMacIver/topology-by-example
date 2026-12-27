/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Sets.VietorisTopology
import TauCetiPlane.Topology.Frontier

/-!
# Continuity of moving frontiers

If small open sets meeting a boundary continue to meet both sides
of a varying set, local connectedness gives lower semicontinuity
of the frontier. We give a separate test for Vietoris convergence
of compact sets sandwiched between two families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace Y]

/-- Local connectedness turns persistence of intersection with
both sides into persistence of intersection with a frontier. -/
theorem isOpen_setOf_frontier_inter_nonempty [TopologicalSpace X] [LocallyConnectedSpace Y]
    {K : X → Set Y} (hc : ∀ y, IsClosed {x | y ∈ K x})
    (hp : ∀ x, ∀ V : Set Y, IsOpen V → (frontier (K x) ∩ V).Nonempty →
      ∀ᶠ b in 𝓝 x, (K b ∩ V).Nonempty)
    {U : Set Y} (hu : IsOpen U) :
    IsOpen {x | (frontier (K x) ∩ U).Nonempty} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨y, hy, hyu⟩
  obtain ⟨V, ⟨ho, hyv, hv⟩, hs⟩ :=
    (LocallyConnectedSpace.open_connected_basis y).mem_iff.mp (hu.mem_nhds hyu)
  have he := hp x V ho ⟨y, hy, hyv⟩
  rw [frontier_eq_closure_inter_closure] at hy
  obtain ⟨w, hw, hn⟩ := mem_closure_iff.mp hy.2 V ho hyv
  filter_upwards [he, (hc w).isOpen_compl.mem_nhds (show w ∉ K x from hn)]
    with b hb hbw
  obtain ⟨z, hz, hz'⟩ := hv.isPreconnected.inter_frontier_nonempty
    (show (V ∩ K b).Nonempty by rw [inter_comm]; exact hb) ⟨w, hw, hbw⟩
  exact ⟨z, hz', hs hz⟩

/-- The two subbasic tests for convergence of nonempty compact sets. -/
theorem tendsto_nonemptyCompacts_iff {l : Filter X} {f : X → NonemptyCompacts Y}
    {L : NonemptyCompacts Y} :
    Tendsto f l (𝓝 L) ↔
      (∀ U : Set Y, IsOpen U → ↑L ⊆ U → ∀ᶠ x in l, (f x : Set Y) ⊆ U) ∧
      (∀ U : Set Y, IsOpen U → (↑L ∩ U).Nonempty → ∀ᶠ x in l, (↑(f x) ∩ U).Nonempty) := by
  let : TopologicalSpace (Set Y) := .vietoris Y
  rw [NonemptyCompacts.isEmbedding_coe.tendsto_nhds_iff,
    TopologicalSpace.tendsto_nhds_generateFrom_iff]
  constructor
  · intro h
    exact ⟨fun U hu ↦ h _ (.inl ⟨U, hu, rfl⟩), fun U hu ↦ h _ (.inr ⟨U, hu, rfl⟩)⟩
  · rintro ⟨h₁, h₂⟩ _ (⟨U, hu, rfl⟩ | ⟨U, hu, rfl⟩)
    · exact h₁ U hu
    · exact h₂ U hu

/-- Squeeze a family of nonempty compact sets between a lower and
an upper approximation converging from the respective sides. -/
theorem tendsto_nonemptyCompacts_of_between {l : Filter X} {f : X → NonemptyCompacts Y}
    {L : NonemptyCompacts Y} {A B : X → Set Y}
    (he : ∀ᶠ x in l, A x ⊆ f x ∧ (f x : Set Y) ⊆ B x)
    (ha : ∀ U : Set Y, IsOpen U → (↑L ∩ U).Nonempty → ∀ᶠ x in l, (A x ∩ U).Nonempty)
    (hb : ∀ U : Set Y, IsOpen U → ↑L ⊆ U → ∀ᶠ x in l, B x ⊆ U) :
    Tendsto f l (𝓝 L) := by
  rw [tendsto_nonemptyCompacts_iff]
  constructor
  · intro U hu h
    filter_upwards [he, hb U hu h] with x hx hx'
    exact hx.2.trans hx'
  · intro U hu h
    filter_upwards [he, ha U hu h] with x hx hx'
    exact hx'.mono (inter_subset_inter hx.1 Subset.rfl)

end TopologyByExample
