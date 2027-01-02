/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.FanDiscrete
public import TopologyByExample.Theorems.AlphaControl.FanEmbedding
public import TopologyByExample.Theorems.AlphaFanTrace
public import TopologyByExample.Spaces.SequentialFan
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Failure of α₄ is witnessed by an embedded sequential fan

The exact trace of convergence on a grid can be upgraded to an actual
pointed copy of the sequential fan in Hausdorff Fréchet–Urysohn spaces.
No definability or first countability assumption is involved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

open Control.Fans SequentialFan

private def s (a : ℕ × ℕ) := pt a.1 a.2

private theorem s_injective : Injective s :=
  fun _ _ h ↦ Prod.ext (pt_inj.mp h).1 (pt_inj.mp h).2

private theorem sequential_trace : FanTrace vertex s := by
  intro A
  constructor
  · intro h
    let B := s '' A
    have ht : Tendsto (Subtype.val : B → SequentialFan) cofinite (𝓝 vertex) := by
      intro U hu
      exact mem_cofinite.mpr (((h U hu).preimage Subtype.val_injective.injOn).subset
        fun y hy ↦ ⟨y.property, hy⟩)
    have hk : IsCompact (insert vertex B) := by
      simpa only [Subtype.range_coe] using ht.isCompact_insert_range_of_cofinite
    obtain ⟨n, hn⟩ := exists_spine_bound_of_isCompact hk
    refine (finite_Iio n).subset ?_
    rintro _ ⟨⟨i, j⟩, ha, rfl⟩
    exact pt_mem_initialSpines.mp (hn (.inr ⟨(i, j), ha, rfl⟩))
  intro hf U hu
  have hm := mem_spineFilter.mp (spineFilter_le_nhds hu)
  refine (hf.biUnion fun i _ ↦ (hm i).image (pt i)).subset ?_
  rintro _ ⟨⟨⟨i, j⟩, ha, rfl⟩, hn⟩
  exact mem_iUnion₂.mpr ⟨i, ⟨(i, j), ha, rfl⟩, j, hn, rfl⟩

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- The convergence trace of a sequential fan is unchanged by thinning
to infinitely many rows and arbitrarily thinning within them. -/
theorem FanTrace.subgrid {t : ℕ × ℕ → X} (h : FanTrace x t) {r : ℕ → ℕ}
    (hr : Injective r) (c : ℕ → ℕ → ℕ) : FanTrace x (t ∘ grid r c) := by
  intro A
  rw [image_comp, h]
  have he : Prod.fst '' grid r c '' A = r '' (Prod.fst '' A) := by
    rw [image_image, image_image]
    rfl
  rw [he, finite_image_iff hr.injOn]

/-- On any Hausdorff Fréchet–Urysohn space, a failure of α₄ on a support
is equivalent to a copy of the sequential fan whose vertex is x and whose
other points lie in the support. -/
theorem not_four_iff_sequentialFan [T2Space X] [FrechetUrysohnSpace X] :
    ¬ SelectsOn .four x D ↔
      ∃ e : SequentialFan → X, IsEmbedding e ∧ e vertex = x ∧ ∀ i j, e (pt i j) ∈ D := by
  rw [not_four_iff_fan]
  constructor
  · rintro ⟨t, hi, hs, ht⟩
    obtain ⟨r, c, hr, hc, hx, hd⟩ := discrete_subgrid hi x
    have hv : vertex ∉ range s := fun ⟨a, he⟩ ↦ pt_ne_vertex _ _ he
    have hcov (z : SequentialFan) (hz : z ≠ vertex) : z ∈ range s := by
      obtain ⟨i, j, rfl⟩ := exists_pt_of_ne hz
      exact ⟨(i, j), rfl⟩
    obtain ⟨e, he, hev, hes⟩ := vertex_embedding s_injective hv hcov
      (fun _ ↦ isOpen_singleton_of_ne) (hi.comp (grid_injective hr hc)) hx hd
      fun A ↦ (sequential_trace A).trans (ht.subgrid hr c A).symm
    exact ⟨e, he, hev, fun i j ↦ (hes (i, j)).symm ▸ hs (mem_range_self _)⟩
  rintro ⟨e, he, hv, hd⟩
  refine ⟨e ∘ s, he.injective.comp s_injective, range_subset_iff.mpr (fun a ↦ hd a.1 a.2),
    fun A ↦ ?_⟩
  rw [image_comp, converges_image_iff he hv, sequential_trace]

end TopologyByExample.Alpha
