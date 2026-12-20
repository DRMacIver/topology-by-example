/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Recovering one coordinate from another

Cofinite convergence in one coordinate and avoidance of a neighbourhood in the other
exclude a limiting difference, provided a continuous operation recovers the second
coordinate. The marked value need only miss the individual singleton closures.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Adapted by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.FrechetGap

variable {D M Z : Type*} [TopologicalSpace M] [TopologicalSpace Z]

/-- Recovering one coordinate continuously excludes a limit for the paired values. -/
theorem avoids (x : D → M) (w : D → Z) (p : M) (z : Z) (A : Set D)
    (hw : ∀ d, z ∉ closure ({w d} : Set Z))
    (hx : Tendsto (fun d : A ↦ x d.val) cofinite (𝓝 p))
    (g : M × Z → M) (hg : ContinuousAt g (p, z)) (hp : g (p, z) = p)
    (hsep : p ∉ closure ((fun d ↦ g (x d, w d)) '' A)) : z ∉ closure (w '' A) := by
  let C := closure ((fun d ↦ g (x d, w d)) '' A)
  have hC : g ⁻¹' Cᶜ ∈ 𝓝 (p, z) :=
    hg (isClosed_closure.isOpen_compl.mem_nhds (by rwa [hp]))
  rw [nhds_prod_eq] at hC
  obtain ⟨U, hU, V, hV, hsub⟩ := Filter.mem_prod_iff.mp hC
  let bad := {d : A | x d.val ∉ U}
  have hbad : bad.Finite := mem_cofinite.mp (hx hU)
  have hE : (⋂ d ∈ bad, (closure ({w d.val} : Set Z))ᶜ) ∈ 𝓝 z :=
    (Filter.biInter_mem hbad).mpr fun d _ ↦ isClosed_closure.isOpen_compl.mem_nhds (hw _)
  intro h
  obtain ⟨_, ⟨hv, he⟩, d, hd, rfl⟩ := mem_closure_iff_nhds.mp h _ (inter_mem hV hE)
  have hu : x d ∈ U := by
    by_contra hn
    exact (mem_iInter₂.mp he (⟨d, hd⟩ : A) hn) (subset_closure rfl)
  exact hsub (show (x d, w d) ∈ U ×ˢ V from ⟨hu, hv⟩) (subset_closure ⟨d, hd, rfl⟩)

/-- A continuous recovery map can detect failure of singleton adherence. -/
theorem avoids_singleton {x y : M} {z w : Z} (g : Z → M) (hg : Continuous g)
    (hz : g z = x) (hw : g w = y) (h : x ∉ closure ({y} : Set M)) :
    z ∉ closure ({w} : Set Z) := by
  intro he
  have ha := image_closure_subset_closure_image hg (mem_image_of_mem g he)
  rw [image_singleton, hw, hz] at ha
  exact h ha

end TopologyByExample.FrechetGap
