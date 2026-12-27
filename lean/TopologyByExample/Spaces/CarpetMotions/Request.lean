/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMotions.Perturb
public import TopologyByExample.Spaces.CarpetPlane.Push
import Mathlib.Tactic.Linarith

/-!
# Realizing one request in an arbitrarily thin strip

Choose a thin open rectangle joining the two requested points strictly inside the
domain. Tapering the vertical push keeps its support in the rectangle and places
its entire graph in the motion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMotions

open Metric CarpetPlane OpenApproximation

namespace Patch

variable {B : Set P} (C : Patch B) {x y : P} {U V : Set P}

private theorem strict_iff (z : P) :
    C.strict z ↔ z.1 ∈ Ioo (max C.a (-C.r)) C.r ∧ z.2 ∈ Ioo (max C.b (-C.r)) C.r := by
  simp only [strict, C.in_ball, abs_lt, mem_Ioo, max_lt_iff]
  tauto

private theorem thin {W : Set ℝ} {u : ℝ} (hw : W ∈ 𝓝 u)
    (hg : C.good U V u) :
    ∃ k : P ≃ₜ P, Vertical k ∧ Supported (Prod.fst ⁻¹' W ∩ interior B) k ∧
      ∃ x ∈ B, x.1 ∈ W ∧ x ∈ U ∧ k x ∈ V ∧ dist x (k x) ≤ taper 0 C.r x := by
  obtain ⟨s, t, hs, ht, hp, hq, hst⟩ := hg
  obtain ⟨hu, hs'⟩ := (C.strict_iff _).mp hp
  obtain ⟨η, hη, hh⟩ := Metric.mem_nhds_iff.mp
    (inter_mem hw (isOpen_Ioo.mem_nhds hu))
  obtain ⟨k, hk, hks, he⟩ := push u hη hs' ((C.strict_iff _).mp hq).2
  refine ⟨k, hk, hks.mono ?_, (u, s),
    interior_subset (C.inside hp.1 hp.2.1 hp.2.2), mem_of_mem_nhds hw, hs, he.symm ▸ ht, ?_⟩
  · intro z hz
    have h := hh (show z.1 ∈ ball u η by rw [mem_ball, Real.dist_eq]; exact hz.1)
    have h' := (C.strict_iff z).mpr ⟨h.2, hz.2⟩
    exact ⟨h.1, C.inside h'.1 h'.2.1 h'.2.2⟩
  · rw [he, dist_vertical]
    exact hst

theorem realize {W : Set ℝ} {u : ℝ} (hw : W ∈ 𝓝 u) (hg : C.good U V u) :
    ∃ k : P ≃ₜ P, Generated k ∧ Supported (Prod.fst ⁻¹' W) k ∧ Supported (interior B) k ∧
      (∀ x ∈ B, C.rel x (k x)) ∧ ∃ x ∈ B, x.1 ∈ W ∧ x ∈ U ∧ k x ∈ V := by
  obtain ⟨g, hv, hs, x, hx, hxw, hxu, hgv, h⟩ := C.thin hw hg
  obtain ⟨k, hk, _, hh, he⟩ := clip 0 C.r (fun z ↦ (g z).2) g.continuous.snd hv.2
  have hfix : Supported (Prod.fst ⁻¹' W ∩ interior B) k := by
    intro z hz
    have hgz := hs z hz
    exact (he z (by simpa [hgz] using taper_nonneg 0 C.r z)).trans (by rw [hgz])
  have hB := hfix.mono inter_subset_right
  refine ⟨k, .vertical hk, hfix.mono inter_subset_left, hB, ?_, x, hx, hxw, hxu, ?_⟩
  · intro z hz
    exact ⟨(hB.mono interior_subset).maps hz, hk.1 z, hh z⟩
  · have h' := (snd_bound (g x) x).trans ((dist_comm _ _).le.trans h)
    rw [he x h', ← hv.1 x]
    exact hgv

end Patch

end TopologyByExample.CarpetMotions
