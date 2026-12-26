/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SparseTwin003

/-!
# The branch of a family of linked tracks

Adjoin one limit point to a discrete set using an arbitrary ultrafilter.
Compact subsets are finite, and a map from the branch is continuous
precisely when it preserves this one ultrafilter limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.LinkedTracks

variable {ι X Y : Type*} (D : Ultrafilter ι)

/-- The index set with an extra point carrying the ultrafilter. -/
@[nolint unusedArguments]
def Branch (_D : Ultrafilter ι) := Option ι

namespace Branch

/-- The added point. -/
def limit : Branch D := (none : Option ι)

/-- An isolated point of the branch. -/
def isolated (i : ι) : Branch D := (some i : Option ι)

instance : TopologicalSpace (Branch D) := nhdsAdjoint (limit D) (map (isolated D) D)

variable {D}

theorem isOpen_iff {s : Set (Branch D)} :
    IsOpen s ↔ (limit D ∈ s → isolated D ⁻¹' s ∈ D) := Iff.rfl

theorem isOpen_singleton_of_ne {b : Branch D} (hb : b ≠ limit D) : IsOpen {b} :=
  isOpen_singleton_nhdsAdjoint _ hb

theorem isClosed_limit : IsClosed {limit D} :=
  ⟨isOpen_iff.mpr fun h ↦ (h rfl).elim⟩

theorem continuous_iff [TopologicalSpace Y] {f : Branch D → Y} :
    Continuous f ↔ Tendsto (f ∘ isolated D) D (𝓝 (f (limit D))) := by
  constructor
  · intro hf
    have h : Tendsto (isolated D) D (𝓝 (limit D)) := by
      rw [nhds_nhdsAdjoint_same]
      exact le_sup_right
    exact (hf.tendsto _).comp h
  · exact fun h ↦ continuous_def.mpr fun _ ho ↦ isOpen_iff.mpr fun hx ↦ h (ho.mem_nhds hx)

private theorem closed_of_small {s : Set (Branch D)} (hs : isolated D ⁻¹' s ∉ D) :
    IsClosed s :=
  ⟨isOpen_iff.mpr fun _ ↦ by rwa [preimage_compl, Ultrafilter.compl_mem_iff_notMem]⟩

/-- An open set is closed or its isolated trace belongs to the ultrafilter. -/
theorem extremallyDisconnected : ExtremallyDisconnected (Branch D) := by
  refine ⟨fun U hU ↦ ?_⟩
  by_cases h : isolated D ⁻¹' U ∈ D
  · exact isOpen_iff.mpr fun _ ↦ mem_of_superset h (preimage_mono subset_closure)
  · rwa [(closed_of_small h).closure_eq]

/-- An infinite compact set would contain an infinite closed discrete subset. -/
theorem anticompact : AnticompactSpace (Branch D) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hi
  have hinf : (isolated D ⁻¹' K).Infinite := by
    refine fun hf ↦ hi (((hf.image (isolated D)).insert (limit D)).subset fun b hb ↦ ?_)
    rcases b with _ | i
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ ⟨i, hb, rfl⟩
  obtain ⟨A, hA, hAi, hAs⟩ := exists_infinite_subset_notMem hinf D
  have hinj : Function.Injective (isolated D) := Option.some_injective ι
  have hc : IsClosed (isolated D '' A) :=
    closed_of_small (by rwa [preimage_image_eq _ hinj])
  have hd : IsDiscrete (isolated D '' A) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, hi, rfl⟩
    exact ⟨_, isOpen_singleton_of_ne (show isolated D i ≠ limit D from Option.some_ne_none i),
      inter_eq_left.mpr (singleton_subset_iff.mpr (mem_image_of_mem _ hi))⟩
  exact (hAi.image hinj.injOn)
    ((hK.of_isClosed_subset hc (image_subset_iff.mpr hA)).finite hd)

end Branch

variable (L : (ι → X) → X)

/-- Every family gives a track with its prescribed limit. -/
def tracks (a : ι → X) (b : Branch D) : X := Option.elim b (L a) a

/-- Testing continuity along a track amounts to preserving its prescribed limit. -/
theorem continuous_track [TopologicalSpace Y] (f : X → Y) (a : ι → X) :
    Continuous (f ∘ tracks D L a) ↔ Tendsto (f ∘ a) D (𝓝 (f (L a))) :=
  Branch.continuous_iff

end TopologyByExample.LinkedTracks
