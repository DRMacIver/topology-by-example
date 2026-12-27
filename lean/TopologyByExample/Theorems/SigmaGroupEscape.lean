/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupTests

/-!
# Avoiding a small family of neighbourhoods

A family of fewer than the local character many neighbourhoods
cannot be a local base. Passing to a closed symmetric square root
gives a finite test whose closure can be escaped at every listed scale.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinal Cardinals
open scoped Pointwise

variable {G I : Type} [Group G] [TopologicalSpace G]

/-- A finite list of coordinate tests with one threshold at each listed position. -/
structure Pattern (I : Type) where
  /-- Positions to test. -/
  coords : Finset I
  /-- Only the thresholds on the listed positions matter. -/
  label : I → ℕ

namespace Presentation

variable (p : Presentation G I)

/-- Identity neighbourhood of the whole pattern. -/
def full (a : Pattern I) := p.region a.coords a.label

/-- All possible neighbourhoods defined by a subpattern. -/
def parts (a : Pattern I) : Set (Region G) :=
  {P | ∃ R ⊆ a.coords, p.region R a.label = P}

theorem finite_parts (a : Pattern I) : (p.parts a).Finite := by
  refine ((a.coords.powerset.finite_toSet).image (fun R ↦ p.region R a.label)).subset ?_
  rintro P ⟨R, hr, rfl⟩
  exact ⟨R, Finset.mem_powerset.mpr hr, rfl⟩

private theorem not_base (D : Set (Region G)) (hd : #D < localCharacter G 1) :
    ∃ R ∈ 𝓝 (1 : G), ∀ V ∈ D, ¬ V.val ⊆ R := by
  by_contra! h
  let F (v : D) := interior v.val.val
  apply hd.not_ge
  refine (localCharacter_le_of_basis (x := (1 : G)) (B := range F) ?_ ?_).trans
    mk_range_le
  · rintro _ ⟨v, rfl⟩
    exact ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr v.val.property⟩
  intro U ho hx
  obtain ⟨v, hv, hs⟩ := h U (ho.mem_nhds hx)
  exact ⟨_, mem_range_self (f := F) ⟨v, hv⟩, interior_subset.trans hs⟩

variable [IsTopologicalGroup G]

theorem escape (D : Set (Region G)) (hd : #D < localCharacter G 1) :
    ∃ a : Pattern I, ∀ V ∈ D, ∃ y ∈ V.val,
      ∀ x ∈ (p.full a).val, x * y ∉ closure (p.full a).val := by
  obtain ⟨R, hr, hs⟩ := not_base D hd
  obtain ⟨E, he, hc, hi, hm⟩ := exists_closed_nhds_one_inv_eq_mul_subset hr
  obtain ⟨F, l, hf⟩ := p.refines _ he
  let a : Pattern I := ⟨F, l⟩
  have hsub : (p.full a).val ⊆ E := fun x hx ↦ hf x (p.mem_region.mp hx)
  refine ⟨a, ?_⟩
  intro V hv
  obtain ⟨y, hy, hn⟩ := not_subset.mp (hs V hv)
  refine ⟨y, hy, ?_⟩
  intro x hx hxy
  have hx' : x⁻¹ ∈ E := hi ▸ (show x⁻¹ ∈ E⁻¹ by simpa using hsub hx)
  have hxy' : x * y ∈ E := closure_minimal hsub hc hxy
  apply hn
  simpa only [inv_mul_cancel_left] using hm (mul_mem_mul hx' hxy')

end Presentation

end TopologyByExample.SigmaGroup
