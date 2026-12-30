/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Charts
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Tactic.TypeStar

/-!
# Homotopy equivalences from deformations off the duplicated points

A homotopy starting at the identity and missing the duplication
locus at every positive time lifts to a homotopy starting at
the identity on the enlarged space. Continuity holds including
time zero, as seen in each chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Attachment

variable {P M : Type*} [TopologicalSpace P] [TopologicalSpace M] [T2Space M] (D : Attachment P M)

open scoped ContinuousMap unitInterval

/-- Assume the duplication locus is instantly avoided by a deformation. -/
theorem equivalence (H : I × M → M) (hc : Continuous H)
    (hs : ∀ m, H (0, m) = m) (ho : ∀ t, t ≠ 0 → ∀ m, H (t, m) ∉ range D.place) :
    ∃ e : D.Space ≃ₕ M, ∀ z, e z = D.project z := by
  classical
  let G (v : I × D.Space) := if v.1 = 0 then v.2 else D.old (H (v.1, D.project v.2))
  have lift (K : Patch P) (t : I) (m : M) : G (t, D.chart K m) = D.chart K (H (t, m)) := by
    change (if t = 0 then D.chart K m else D.old (H (t, D.project (D.chart K m)))) = _
    by_cases ht : t = 0
    · subst t
      rw [ite_eq_left rfl, hs]
    rw [ite_eq_right ht, D.section_chart, D.off K (ho t ht m)]
  have cg : Continuous G := by
    refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr ?_
    rintro ⟨t, z⟩ hz
    obtain ⟨K, m, rfl⟩ := D.covers z
    change G (t, D.chart K m) ∈ U at hz
    rw [lift] at hz
    have hop : IsOpenMap (Prod.map (id : I → I) (D.chart K)) :=
      IsOpenMap.id.prodMap (D.opened K).isOpenMap
    have hn : (D.chart K ∘ H) ⁻¹' U ∈ 𝓝 (t, m) :=
      (hu.preimage ((D.continuous_chart K).comp hc)).mem_nhds hz
    refine mem_of_superset (hop.image_mem_nhds hn) ?_
    rintro _ ⟨⟨u, w⟩, hw, rfl⟩
    change G (u, D.chart K w) ∈ U
    rw [lift]
    exact hw
  let f : C(D.Space, M) := ⟨_, D.continuous_project⟩
  let g : C(M, D.Space) :=
    ⟨fun m ↦ D.old (H (1, m)), D.old_open.continuous.comp (hc.comp
      (continuous_const.prodMk continuous_id))⟩
  have h₁ : (ContinuousMap.id _).Homotopic (g.comp f) := by
    refine ⟨⟨⟨G, cg⟩, ?_, ?_⟩⟩
    · intro z
      change G (0, z) = z
      exact ite_eq_left rfl
    intro z
    change G (1, z) = _
    exact ite_eq_right
      (show (1 : I) ≠ 0 from fun h ↦ one_ne_zero (congrArg Subtype.val h))
  have h₂ : (ContinuousMap.id _).Homotopic (f.comp g) :=
    ⟨⟨⟨H, hc⟩, hs, fun _ ↦ rfl⟩⟩
  exact ⟨⟨f, g, h₁.symm, h₂.symm⟩, fun _ ↦ rfl⟩

end Attachment

end TopologyByExample.BoundaryGerms
