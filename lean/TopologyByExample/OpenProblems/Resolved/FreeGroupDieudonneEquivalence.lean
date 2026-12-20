/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.MetricSpace.Completion
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.Resolved.ArhangelskiiTkachenkoGroups2

/-!
# Two formulations of the free group question on Dieudonné completions

Extension of continuous pseudometrics implies extension of maps into complete
Hausdorff uniform spaces by testing Cauchy filters with metric spaces. Conversely,
each pseudometric factors through the distance of its separated metric completion.
Extending that map extends the pseudometric.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Topology

namespace TopologyByExample.OpenProblems.Resolved.FreeGroupDieudonneEquivalence

private theorem realize {X : Type} (d : X → X → ℝ)
    (hz : ∀ x, d x x = 0) (hs : ∀ x y, d x y = d y x)
    (ht : ∀ x y z, d x z ≤ d x y + d y z) :
    ∃ (Z : Type) (_ : MetricSpace Z) (f : X → Z),
      CompleteSpace Z ∧ ∀ x y, dist (f x) (f y) = d x y := by
  let : PseudoMetricSpace X :=
    { dist := d, dist_self := hz, dist_comm := hs, dist_triangle := ht }
  exact ⟨UniformSpace.Completion X, inferInstance, fun x ↦ ↑x, inferInstance,
    UniformSpace.Completion.dist_eq⟩

/-- Equivalence of the pseudometric and universal extension formulations. -/
theorem completion_iff {X M : Type} [TopologicalSpace X] [TopologicalSpace M] {i : X → M} :
    ArhangelskiiTkachenkoGroups2.IsDieudonneCompletion X M i ↔
      RecentProgress2.IsDieudonneCompletion X M i := by
  constructor
  · intro h
    refine ⟨⟨h.1, h.2.1⟩, h.2.2.1, h.2.2.2.1, ?_⟩
    rintro Y t f ⟨ht, u, rfl, hc⟩ hf
    exact Solutions.TbeOp3567.extend_complete h hf
  · rintro ⟨⟨ht, hu⟩, hi, hd, he⟩
    refine ⟨ht, hu, hi, hd, ?_⟩
    intro d hc hz hs htri
    obtain ⟨Z, m, f, hZ, hf⟩ := realize d hz hs htri
    have hf' : Continuous f := by
      apply continuous_iff_continuousAt.mpr
      intro x
      rw [ContinuousAt, tendsto_iff_dist_tendsto_zero]
      simp only [hf]
      have hx : Continuous (fun y ↦ d y x) := hc.comp (continuous_id.prodMk continuous_const)
      simpa only [hz] using hx.tendsto x
    obtain ⟨g, hg, hgi⟩ :=
      he Z f ⟨inferInstance, inferInstance, rfl, hZ⟩ hf'
    refine ⟨fun a b ↦ dist (g a) (g b),
      (hg.comp continuous_fst).dist (hg.comp continuous_snd),
      fun _ ↦ dist_self _, fun _ _ ↦ dist_comm _ _, fun _ _ _ ↦ dist_triangle _ _ _, ?_⟩
    intro a b
    simp only [hgi, hf]

/-- TBE-OP-4185 and TBE-OP-3563 give the same C-embedding problem. -/
theorem iff_free_group :
    RecentProgress2.ArhangelskiiFreeGroupFirstCountableCEmbeddedInDieudonne ↔
      ArhangelskiiTkachenkoGroups2.FirstCountableSpaceFreeGroupCEmbeddedInFreeDieudonne := by
  constructor
  · intro h X M F G _ _ _ _ _ _ e i j φ ht hc hd hf hg
    exact h X M F G e i j φ hc (completion_iff.mp hd)
      ⟨ht, hf.1, hf.2.1, hf.2.2.1, fun H _ _ f hH hT ↦ hf.2.2.2 H hH hT f⟩
      ⟨hd.1, hg.1, hg.2.1, hg.2.2.1, fun H _ _ f hH hT ↦ hg.2.2.2 H hH hT f⟩
  · intro h X M F G _ _ _ _ _ _ e i j φ hc hd hf hg
    exact h X M F G e i j φ hf.1 hc (completion_iff.mpr hd)
      ⟨hf.2.1, hf.2.2.1, hf.2.2.2.1, fun H _ _ hH hT f ↦ hf.2.2.2.2 H f hH hT⟩
      ⟨hg.2.1, hg.2.2.1, hg.2.2.2.1, fun H _ _ hH hT f ↦ hg.2.2.2.2 H f hH hT⟩

end TopologyByExample.OpenProblems.Resolved.FreeGroupDieudonneEquivalence
