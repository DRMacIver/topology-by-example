/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Growth
public import TopologyByExample.Theorems.HalfLineBridges.Circles
public import Mathlib.Analysis.Convex.Contractible

/-!
# Contractible charts from open intervals

The parametrisation may cease to be injective outside the chosen interval.
Only its behaviour inside the interval matters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

namespace Patch

variable {Y : Type} [TopologicalSpace Y] {f : ℝ → Y}

/-- Restrict a local chart to an open convex set where it is injective. -/
def window (S : Set ℝ) (ho : IsOpen S) (hc : Convex ℝ S) (hn : S.Nonempty)
    (f : ℝ → Y) (hi : InjOn f S) (hh : ∀ x ∈ S, map f (𝓝 x) = 𝓝 (f x)) :
    Patch Y where
  set := f '' S
  opened := by
    apply isOpen_iff_mem_nhds.mpr
    rintro _ ⟨x, hx, rfl⟩
    rw [← hh x hx]
    exact image_mem_map (ho.mem_nhds hx)
  contractible := by
    have he : IsOpenEmbedding (f ∘ ((↑) : S → ℝ)) := by
      refine ChartAt.embed (fun x y h ↦ Subtype.ext (hi x.property y.property h)) fun x ↦ ?_
      rw [← map_map, ho.isOpenEmbedding_subtypeVal.map_nhds_eq, hh x x.property]
      rfl
    have hrg : range (f ∘ ((↑) : S → ℝ)) = f '' S := by rw [range_comp, Subtype.range_coe]
    rw [← hrg]
    exact he.isEmbedding.toHomeomorph.contractibleSpace_iff.mp (hc.contractibleSpace hn)

/-- An open interval in a line chart. -/
def between (hf : IsOpenEmbedding f) {a b : ℝ} (h : a < b) : Patch Y :=
  window (Ioo a b) isOpen_Ioo (convex_Ioo _ _) (nonempty_Ioo.mpr h)
    f hf.injective.injOn (fun x _ ↦ hf.map_nhds_eq x)

/-- Left-hand ray. -/
def before (hf : IsOpenEmbedding f) (a : ℝ) : Patch Y :=
  window (Iio a) isOpen_Iio (convex_Iio _) nonempty_Iio
    f hf.injective.injOn (fun x _ ↦ hf.map_nhds_eq x)

/-- Right-hand ray. -/
def after (hf : IsOpenEmbedding f) (a : ℝ) : Patch Y :=
  window (Ioi a) isOpen_Ioi (convex_Ioi _) nonempty_Ioi
    f hf.injective.injOn (fun x _ ↦ hf.map_nhds_eq x)

/-- Use an entire real line. -/
def whole (hf : IsOpenEmbedding f) : Patch Y :=
  ⟨range f, hf.isOpen_range, hf.isEmbedding.toHomeomorph.contractibleSpace_iff.mp inferInstance⟩

end Patch

end Bands

end TopologyByExample.HalfLineBridges
