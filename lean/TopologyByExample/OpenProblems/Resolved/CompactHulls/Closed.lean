/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactHulls.Presentation
public import TopologyByExample.OpenProblems.Resolved.CompactHulls.Exact
import Mathlib.Tactic

/-!
# Closing the presentation under ultrafilter limits

Any iterated limit in the ambient compact group lies in the ordinary
closure of some bounded stage. A point common to every hull projects
to an actual word there. Since each coordinate on that stage is
continuous in the Bohr topology, the point itself comes from the word.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.CompactHulls

variable {G K : Type} [CommGroup G] [CommGroup K] (e : G →* K) [TopologicalSpace K]

/-- The part of the presentation generated through i. -/
def stage (i : OmegaOne) : Set (Room G K) :=
  record e '' {x | truncation G i x = x}

theorem bounded_stage {z : Room G K} {p : Free} (h : Hull p (range (record e)) z) :
    ∃ i, z ∈ closure (stage e i) := by
  induction h with
  | base h =>
    obtain ⟨x, rfl⟩ := h
    obtain ⟨i, hi⟩ := (large_truncation x).exists
    exact ⟨i, subset_closure ⟨x, hi, rfl⟩⟩
  | step u _ ht ih =>
    choose i hi using ih
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
    refine ⟨b, isClosed_closure.mem_of_tendsto ht (Eventually.of_forall fun n ↦ ?_)⟩
    exact closure_mono (image_mono (fun _ hx ↦
      truncate_mono (hb (mem_range_self n)) hx)) (hi n)

variable [T2Space K]

private theorem recover [TopologicalSpace G] [T2Space G] (hg : IsPrecompactGroup G)
    (he : Continuous e) (i : OmegaOne) {z : Room G K} (hz : z ∈ closure (stage e i))
    {x : Word G} (hx : ev _ x = z.2 i) : record e x = z := by
  let _ : TopologicalSpace (Word G) := .induced (ev (Word G)) inferInstance
  have hv : Continuous (ev (Word G) ∘ id) := continuous_induced_dom
  have hc : Continuous (record e) :=
    (he.comp (continuous_via_ev hg (continuous_post hv (total G)))).prodMk
      (continuous_pi fun j ↦ continuous_post hv (truncation G j))
  by_contra hn
  obtain ⟨U, W, hu, hw, hxU, hzW, hd⟩ := t2_separation hn
  obtain ⟨V, hV, hs⟩ := (mem_nhds_induced (ev (Word G)) x (record e ⁻¹' U)).mp
    (hc.continuousAt (hu.mem_nhds hxU))
  rw [hx] at hV
  have hv' : Continuous fun w : Room G K ↦ w.2 i := (continuous_apply i).comp continuous_snd
  obtain ⟨_, ⟨hu', hw'⟩, y, hy, rfl⟩ :=
    mem_closure_iff_nhds.mp hz _ (inter_mem ((hv'.tendsto z) hV) (hw.mem_nhds hzW))
  apply Set.disjoint_left.mp hd _ hw'
  change ev _ (truncation G i y) ∈ V at hu'
  rw [show truncation G i y = y from hy] at hu'
  exact hs hu'

/-- Closing the presentation under every free ultrafilter gives no extra point
in common. -/
theorem record_exact [TopologicalSpace G] [T2Space G] (hg : IsPrecompactGroup G)
    (he : Continuous e) (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Exact (range (record e)) := by
  intro z hz
  obtain ⟨i, hi⟩ := bounded_stage e (hz regularChoice)
  have hc : Continuous fun w : Room G K ↦ w.2 i := (continuous_apply i).comp continuous_snd
  obtain ⟨x, hx⟩ := bohr_exact hCH (Word G) (z.2 i) fun p ↦
    (hz p).image hc (by rintro _ ⟨y, rfl⟩; exact ⟨truncation G i y, rfl⟩)
  exact ⟨x, recover e hg he i hi hx⟩

end TopologyByExample.OpenProblems.Resolved.CompactHulls
