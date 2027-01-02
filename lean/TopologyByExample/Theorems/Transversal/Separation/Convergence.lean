/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Basic
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Converging sets and sets missing a neighbourhood

Both families live on a common support D. The centre may be outside
the support. Convergence always means orthogonality to the sets missing
some neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- The subsets of D which converge to x as sets in the ambient space. -/
def converging (x : X) (D : Set X) : Set (Set D) :=
  {A | Converges x (Subtype.val '' A)}

/-- The subsets of D which miss some open neighbourhood of x. -/
def avoiding (x : X) (D : Set X) : Set (Set D) :=
  {B | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ ∀ z ∈ B, (z : X) ∉ U}

/-- A set misses a neighbourhood precisely when its closure misses the centre. -/
theorem mem_avoiding_iff {B : Set D} :
    B ∈ avoiding x D ↔ x ∉ closure (Subtype.val '' B) := by
  constructor
  · rintro ⟨U, hu, hx, hm⟩ hc
    obtain ⟨_, hz, z, hB, rfl⟩ := mem_closure_iff.mp hc U hu hx
    exact hm z hB hz
  intro hn
  exact ⟨_, isClosed_closure.isOpen_compl, hn,
    fun z hz h ↦ h (subset_closure (mem_image_of_mem _ hz))⟩

/-- Convergence on the support is orthogonality to the sets missing a neighbourhood. -/
theorem converging_eq_orth_avoiding (x : X) (D : Set X) :
    converging x D = orth (avoiding x D) := by
  ext A
  constructor
  · rintro ha B ⟨U, hu, hx, hm⟩
    apply (finite_image_iff Subtype.val_injective.injOn).mp
    refine (ha U (hu.mem_nhds hx)).subset ?_
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨mem_image_of_mem _ hz.1, hm z hz.2⟩
  intro ha V hv
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
  have hm : Subtype.val ⁻¹' Uᶜ ∈ avoiding x D := ⟨U, ho, hx, fun _ hz ↦ hz⟩
  refine ((ha _ hm).image Subtype.val).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, hn⟩
  exact ⟨z, ⟨hz, fun h ↦ hn (hu h)⟩, rfl⟩

/-- The convergence family is bipolar in every topological space. -/
theorem bipolar_converging (x : X) (D : Set X) : Bipolar (converging x D) := by
  rw [converging_eq_orth_avoiding]
  exact bipolar_orth _

/-- Missing a neighbourhood implies finite intersection with every converging set. -/
theorem avoiding_subset_orth (x : X) (D : Set X) :
    avoiding x D ⊆ orth (converging x D) := by
  rw [converging_eq_orth_avoiding]
  exact subset_bipolar _

end TopologyByExample.Alpha.Transversal.Separation
