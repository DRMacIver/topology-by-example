/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveTree.Covers

/-!
# Continuous images of coloured Souslin trees

On a sufficiently high cone every continuous map into a
second-countable T₀ space is induced by a continuous map of
the colours. Its entire range is a countable union of such images.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveTree

open SuslinLine

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace Presentation

variable (P : Presentation X Y) [SecondCountableTopology Y]

/-- On each sufficiently high cone a given open set is described
by an open set of colours. -/
theorem open_on_cones {A : Set X} (ha : IsOpen A) :
    ∃ a, ∀ s, a ≤ P.tree.height s →
      ∃ V, IsOpen V ∧ ∀ x, P.tree.Prefix s x → (P.point x ∈ A ↔ P.colour (P.point x) ∈ V) := by
  obtain ⟨a,_,-,h⟩ := P.control (fun _ : Unit ↦ A) (fun _ ↦ ha)
  refine ⟨a,fun s hs ↦ ?_⟩
  let B := {V : Set Y | IsOpen V ∧ ∀ x, P.tree.Prefix s x →
    P.colour (P.point x) ∈ V → P.point x ∈ A}
  refine ⟨⋃₀ B,isOpen_sUnion (fun _ hh ↦ hh.1),fun x hx ↦ ?_⟩
  constructor
  · intro hm
    obtain ⟨_,-,V,hv,hy,hsub⟩ := h s hs x hx (mem_iUnion.mpr ⟨(),hm⟩)
    exact mem_sUnion.mpr ⟨V,⟨hv,hsub⟩,hy⟩
  intro hm
  obtain ⟨V,hv,hy⟩ := mem_sUnion.mp hm
  exact hv.2 x hx hy

variable {Z : Type*} [TopologicalSpace Z] [SecondCountableTopology Z] [T0Space Z]

/-- A single level above which the given continuous map factors through
the colour map separately on each cone. -/
theorem factor {f : X → Z} (hf : Continuous f) :
    ∃ a, ∀ s, a ≤ P.tree.height s → ∃ F : Y → Z, Continuous F ∧
      ∀ x, P.tree.Prefix s x → f (P.point x) = F (P.colour (P.point x)) := by
  obtain ⟨B,hb⟩ := exists_seq_basis Z
  choose b h using fun n ↦ P.open_on_cones ((hb.isOpen (mem_range_self n)).preimage hf)
  obtain ⟨a,ha⟩ := OmegaOne.bddAbove_of_countable (countable_range b)
  refine ⟨a,fun s hs ↦ ?_⟩
  choose V ho he using fun n ↦ h n s ((ha (mem_range_self n)).trans hs)
  choose c hc hm using P.full s
  have hmem (n : ℕ) (y : Y) : f (P.point (c y)) ∈ B n ↔ y ∈ V n := by
    simpa only [mem_preimage,hm] using he n (c y) (hc y)
  let F := fun y ↦ f (P.point (c y))
  refine ⟨F,hb.continuous_iff.mpr ?_,fun x hx ↦ ?_⟩
  · rintro _ ⟨n,rfl⟩
    rw [show F ⁻¹' B n = V n from Set.ext (hmem n)]
    exact ho n
  apply Inseparable.eq
  refine hb.inseparable_iff.mpr ?_
  rintro _ ⟨n,rfl⟩
  exact (he n x hx).trans (hmem n _).symm

end Presentation

end TopologyByExample.ProjectiveTree
