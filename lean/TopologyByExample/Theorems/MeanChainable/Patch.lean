/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Transport

/-!
# Filling a region with a parity potential

If a crossing count is locally exact outside a region and a symmetric
idempotent map preserves local exactness around its boundary, the count
can be modified inside to become locally exact everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

variable {V : Type*} [MetricSpace V] {ρ : ℝ}

/-- Extend the crossing count across the interior by a potential on a thin
shell. Every small set meeting both sides lies in that shell. -/
theorem patch {D S : Set V} {E : V → V → Bit} {M : V → V → V}
    (hs : ∀ x y, M x y = M y x) (hd : ∀ x, M x x = x)
    (hout : ∀ U, Mesh ρ U → U ⊆ Dᶜ → ExactOn E U)
    (hmix : ∀ U, Mesh ρ U → (∃ x ∈ U, x ∈ D) → (∃ x ∈ U, x ∉ D) → U ⊆ S)
    (hprod : ∀ U W, Mesh ρ U → Mesh ρ W → U ⊆ S → W ⊆ S → ExactOn E (image2 M U W)) :
    ∃ J : V → V → Bit, (∀ U, Mesh ρ U → ExactOn J U) ∧
      ∀ x ∉ D, ∀ y, J x y = E x y := by
  classical
  let R (x y : V) := dist x y < ρ ∧ x ∈ S ∧ y ∈ S
  have hr : ∀ x y s t, R x y → R s t → ExactOn E (image2 M {x, y} {s, t}) := by
    rintro x y s t ⟨hxy, hx, hy⟩ ⟨hst, hu, hv⟩
    exact hprod _ _ (mesh_pair hxy) (mesh_pair hst)
      (insert_subset hx (singleton_subset_iff.mpr hy))
      (insert_subset hu (singleton_subset_iff.mpr hv))
  obtain ⟨φ, hφ⟩ := diagonal_potential hs hd hr
  let J (x y : V) := if x ∈ D then φ x + φ y else E x y
  refine ⟨J, ?_, fun x hx y ↦ ite_eq_right hx⟩
  intro U hU
  by_cases hi : ∃ x ∈ U, x ∈ D
  · by_cases ho : ∃ x ∈ U, x ∉ D
    · have hS := hmix U hU hi ho
      refine ⟨φ, fun x hx y hy ↦ ?_⟩
      simp only [J, hφ x y ⟨hU x hx y hy, hS hx, hS hy⟩, ite_self]
    · push Not at ho
      exact ⟨φ, fun x hx _ _ ↦ ite_eq_left (ho x hx)⟩
  · push Not at hi
    obtain ⟨g, hg⟩ := hout U hU (fun x hx ↦ hi x hx)
    exact ⟨g, fun x hx y hy ↦ (ite_eq_right (hi x hx)).trans (hg x hx y hy)⟩

end TopologyByExample.MeanChainable
