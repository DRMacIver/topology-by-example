/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticGraph
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPeriodicParameters
import TopologyByExample.Theorems.ClosedBoundedProjections
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Closed projection for quadratic filled Julia sets

The escape radius gives a common compact bound over each compact
parameter set. Consequently containment of the filled Julia set in an
open set is open. The same projection argument handles the requirement
that every fixed point of a given iterate be repelling.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Bornology Function Metric Set Topology

namespace TopologyByExample

/-- Filled Julia sets over a compact parameter set share a compact bound. -/
theorem exists_compact_filledJuliaSet_bound (K : Set ℂ) (hk : IsCompact K) :
    ∃ L : Set ℂ, IsCompact L ∧ ∀ c ∈ K, filledJuliaSet c ⊆ L := by
  obtain ⟨R, hR⟩ := isBounded_iff_forall_norm_le.mp hk.isBounded
  exact ⟨_, isCompact_closedBall (0 : ℂ) (max 2 R), fun c hc ↦ (filledJuliaSet_subset c).trans
    (closedBall_subset_closedBall (max_le_max le_rfl (hR _ hc)))⟩

/-- The graph of the filled Julia set projects closed sets to
closed sets in the parameter plane. -/
theorem isClosed_fst_image_of_filledJuliaSet {S : Set (ℂ × ℂ)} (hs : IsClosed S)
    (h : ∀ z ∈ S, z.2 ∈ filledJuliaSet z.1) :
    IsClosed (Prod.fst '' S) := by
  apply isClosed_fst_image_of_compact_bounds hs
  intro K hk
  obtain ⟨L, hl, hb⟩ := exists_compact_filledJuliaSet_bound K hk
  exact ⟨L, hl, fun z hz hK ↦ hb z.1 hK (h z hz)⟩

/-- Upper semicontinuity of the filled Julia set. -/
theorem isOpen_setOf_filledJuliaSet_subset {U : Set ℂ} (ho : IsOpen U) :
    IsOpen {c : ℂ | filledJuliaSet c ⊆ U} := by
  let S := {p : ℂ × ℂ | p.2 ∈ filledJuliaSet p.1} ∩ Prod.snd ⁻¹' Uᶜ
  have hS : IsClosed S :=
    isClosed_graph_filledJuliaSet.inter (ho.isClosed_compl.preimage continuous_snd)
  have he : {c : ℂ | filledJuliaSet c ⊆ U} = (Prod.fst '' S)ᶜ := by
    ext c
    constructor
    · rintro h ⟨⟨c, z⟩, ⟨hz, hU⟩, rfl⟩
      exact hU (h hz)
    · intro h z hz
      exact by_contra fun hn ↦ h ⟨(c, z), ⟨hz, hn⟩, rfl⟩
  rw [he]
  exact (isClosed_fst_image_of_filledJuliaSet hS fun _ h ↦ h.1).isOpen_compl

/-- The condition that all fixed points of a positive iterate are
repelling is open in the parameter. -/
theorem isOpen_setOf_forall_periodic_repelling {p : ℕ} (hp : 0 < p) :
    IsOpen {c : ℂ | ∀ z, IsPeriodicPt (quadraticMap c) p z →
      1 < ‖deriv ((quadraticMap c)^[p]) z‖} := by
  let S := {a : ℂ × ℂ | IsPeriodicPt (quadraticMap a.1) p a.2 ∧
    ‖deriv ((quadraticMap a.1)^[p]) a.2‖ ≤ 1}
  have hS : IsClosed S :=
    (isClosed_eq (continuous_iterate_quadraticMap continuous_fst continuous_snd p)
      continuous_snd).inter
      (isClosed_le (continuous_deriv_iterate_quadraticMap continuous_fst continuous_snd p).norm
        continuous_const)
  have he : {c : ℂ | ∀ z, IsPeriodicPt (quadraticMap c) p z →
      1 < ‖deriv ((quadraticMap c)^[p]) z‖} = (Prod.fst '' S)ᶜ := by
    ext c
    constructor
    · rintro h ⟨⟨c, z⟩, ⟨hz, hle⟩, rfl⟩
      exact (h z hz).not_ge hle
    · intro h z hz
      exact lt_of_not_ge fun hle ↦ h ⟨(c, z), ⟨hz, hle⟩, rfl⟩
  rw [he]
  exact (isClosed_fst_image_of_filledJuliaSet hS
    fun _ h ↦ mem_filledJuliaSet_of_periodic hp h.1).isOpen_compl

end TopologyByExample
