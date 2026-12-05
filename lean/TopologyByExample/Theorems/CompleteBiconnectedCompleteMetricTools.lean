/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedParametrization
public import TopologyByExample.Theorems.CompleteBiconnectedMetricAmalgamPadding
public import TopologyByExample.Theorems.CompleteBiconnectedMetricAmalgamConnected

/-!
# Helpers for assembling the complete metric counterexample

Binary core colorings are converted to the enumerated carrier requirements.
The finite-deletion port detection property is transported through compatible
homeomorphisms when the metric is normalized.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- The nontrivial connected carrier continuum is infinite. -/
theorem infinite_ambient_carrier : Infinite carrier := by
  apply infinite_univ_iff.mp
  intro h
  have hs := isPreconnected_univ.isDiscrete_iff_subsingleton.mp h.isDiscrete
  obtain ⟨x, y, hxy⟩ := exists_pair_ne carrier
  exact hxy (hs (mem_univ x) (mem_univ y))

/-- The fixed dense core is infinite. -/
theorem infinite_core : Infinite core.points := by
  have := infinite_ambient_carrier
  exact Set.infinite_coe_iff.mpr core.dense.infinite

/-- A nonconstant binary coloring gives an enumerated finite-puncture requirement. -/
theorem exists_coloring_of_bool {D : Set carrier} (P : Set D) (hP : P.Finite)
    (χ : D → Bool) (hχ : ∃ x ∉ P, ∃ y ∉ P, χ x ≠ χ y) :
    ∃ c : Coloring D, c.deleted = (Subtype.val : D → carrier) '' P ∧
      ∀ k : D, k ∉ P → Conj5ThinSeed.coreColor c k.val = χ k := by
  classical
  obtain ⟨x, hx, y, hy, hxy⟩ := hχ
  have hfalse : ∃ k ∉ P, χ k = false := by
    cases hxχ : χ x <;> cases hyχ : χ y
    · exact False.elim (hxy (hxχ.trans hyχ.symm))
    · exact ⟨x, hx, hxχ⟩
    · exact ⟨y, hy, hyχ⟩
    · exact False.elim (hxy (hxχ.trans hyχ.symm))
  have htrue : ∃ k ∉ P, χ k = true := by
    cases hxχ : χ x <;> cases hyχ : χ y
    · exact False.elim (hxy (hxχ.trans hyχ.symm))
    · exact ⟨y, hy, hyχ⟩
    · exact ⟨x, hx, hxχ⟩
    · exact False.elim (hxy (hxχ.trans hyχ.symm))
  let R : Set carrier := Subtype.val '' {k : D | k ∉ P ∧ χ k = false}
  have hR : R ⊆ D \ (Subtype.val : D → carrier) '' P := by
    rintro _ ⟨k, hk, rfl⟩
    refine ⟨k.property, ?_⟩
    rintro ⟨l, hl, he⟩
    exact hk.1 (Subtype.val_injective he ▸ hl)
  have hRn : R.Nonempty := by
    obtain ⟨k, hk, he⟩ := hfalse
    exact ⟨k.val, k, ⟨hk, he⟩, rfl⟩
  have hBn : (D \ ((Subtype.val : D → carrier) '' P ∪ R)).Nonempty := by
    obtain ⟨k, hk, he⟩ := htrue
    refine ⟨k.val, k.property, ?_⟩
    rintro (⟨l, hl, hle⟩ | ⟨l, hl, hle⟩)
    · exact hk (Subtype.val_injective hle ▸ hl)
    · have hlk := Subtype.val_injective hle
      have hh := hl.2
      rw [hlk, he] at hh
      contradiction
  let c : Coloring D := ⟨Subtype.val '' P, hP.image _,
    (by rintro _ ⟨k, _, rfl⟩; exact k.property), R, hR, hRn, hBn⟩
  refine ⟨c, rfl, ?_⟩
  intro k hk
  change decide (k.val ∉ c.red) = χ k
  have he : k.val ∈ c.red ↔ χ k = false := by
    constructor
    · rintro ⟨l, hl, hle⟩
      exact Subtype.val_injective hle ▸ hl.2
    · intro h
      exact ⟨k, ⟨hk, h⟩, rfl⟩
  cases h : χ k <;> simp [he, h]

end Conj5Carrier

namespace MetricAmalgam.Padding

variable {X Y K : Type*} [MetricSpace X] [MetricSpace Y] {L : Set K} {p : L → X}

/-- Robust detection of port colors is unchanged by transporting a compatible metric. -/
theorem DetectsPortColors.homeomorph (hdet : DetectsPortColors L p) (h : X ≃ₜ Y) :
    DetectsPortColors L (h ∘ p) := by
  intro F hF f hf y
  let P : Set X := h ⁻¹' F
  have hP : P.Finite := hF.preimage h.injective.injOn
  let into : ↥(Pᶜ) → ↥(Fᶜ) := fun x ↦ ⟨h x, x.property⟩
  have hinto : Continuous into := (h.continuous.comp continuous_subtypeVal).subtype_mk _
  have hy : h.symm y.val ∉ P := by
    intro hp
    exact y.property (by simpa only [P, mem_preimage, h.apply_symm_apply] using hp)
  obtain ⟨k, hk, he⟩ := hdet P hP (f ∘ into) (hf.comp hinto) ⟨h.symm y.val, hy⟩
  refine ⟨k, hk, ?_⟩
  simpa only [Function.comp_apply, into, h.apply_symm_apply] using he

end MetricAmalgam.Padding

end TopologyByExample
