/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.SeparationMore
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Baire spaces with every closed set Gδ are quasi-regular

A countable intersection of open sets missing a nonempty open set
forces one of the open sets to miss a nonempty open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

/-- Every nonempty open set contains the closure of a nonempty open set. -/
theorem quasi_regular {X : Type*} [TopologicalSpace X] [GDeltaSpace X] [BaireSpace X] :
    QuasiRegularSpace X := by
  intro U hu hn
  obtain ⟨V, hv, he⟩ := isGδ_iff_eq_iInter_nat.mp (GDeltaSpace.out hu.isClosed_compl)
  by_contra h
  have hd (n : ℕ) : Dense (V n) := by
    apply dense_iff_inter_open.mpr
    intro W hw hnw
    by_contra hd
    refine h ⟨W, hw, hnw, ?_⟩
    have hs : closure W ⊆ (V n)ᶜ :=
      closure_minimal (fun x hx hy ↦ hd ⟨x, hx, hy⟩) (hv n).isClosed_compl
    intro x hx
    by_contra hh
    have hx' : x ∈ Uᶜ := hh
    rw [he] at hx'
    exact hs hx (mem_iInter.mp hx' n)
  obtain ⟨x, hx, hx'⟩ := (dense_iInter_of_isOpen hv hd).inter_open_nonempty U hu hn
  exact (show x ∈ Uᶜ by rwa [he]) hx

end TopologyByExample.LineBridges
