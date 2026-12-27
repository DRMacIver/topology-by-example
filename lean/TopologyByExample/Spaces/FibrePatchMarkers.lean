/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchExamples
public import TopologyByExample.Spaces.FibrePatchSpread

/-!
# Discrete sets inside the sample

The scheduled auxiliary points at a fixed label are isolated from
one another by their patches. The second extra codes provide a
family of genuinely isolated points on the whole carrier.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Topology TopologicalSpace Cardinal BernsteinRecursion
open TwinPatches (code_size)

variable (Y : Type) [TopologicalSpace Y] [FirstCountableTopology Y] [Countable Y] [Nontrivial Y]

/-- The point over the auxiliary code at a specified label. -/
def marker (y : Y) (d : Index) := (scheduled Y).system.point (placed Y d (.inr false), y)

theorem marker_inj (y : Y) : Function.Injective (marker Y y) :=
  fun _ _ h ↦ same_stage Y (congrArg Prod.fst ((scheduled Y).system.point.injective h))

theorem marker_patch (d e : Index) (y : Y)
    (h : active Y (d, .inr y) ∈ (scheduled Y).patch (active Y (e, .inr y))) :
    active Y (d, .inr y) = active Y (e, .inr y) := by
  rw [(scheduled Y).decompose (assign_active Y (e, .inr y))] at h
  rcases h with he | h
  · exact he
  obtain ⟨n, hp, _⟩ := mem_iUnion.mp h
  obtain ⟨i, hi⟩ := (selected_aux Y e y).2 n
  have hn : (dense i, y) ∉ range (active Y) := by
    rintro ⟨z, hz⟩
    exact missed Y z.1 (position z.2) ⟨i, congrArg Prod.fst hz.symm⟩
  rw [hi, (scheduled Y).singleton (assign_none Y hn)] at hp
  exact (hn ⟨(d, .inr y), hp⟩).elim

theorem discrete (y : Y) : IsDiscrete (range (marker Y y)) := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨e, rfl⟩
  refine ⟨_, (scheduled Y).system.open_sheet (active Y (e, .inr y)), Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨(scheduled Y).system.sheet_mem _, mem_range_self e⟩)⟩
  rintro _ ⟨hx, d, rfl⟩
  have hh := ((scheduled Y).system.point.injective.mem_set_image).mp hx
  exact congrArg (scheduled Y).system.point (marker_patch Y d e y hh)

theorem markers :
    ∃ S ⊆ closure (sample Y), IsDiscrete S ∧ #S = 𝔠 := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  exact ⟨_, range_subset_iff.mpr fun d ↦ full_fibre Y d y, discrete Y y,
    (mk_range_eq _ (marker_inj Y y)).trans cardinal_index⟩

theorem whole_large : (whole Y).LargeSample :=
  ⟨_, subset_univ _, (sampled Y).separable (sampled_sample Y), markers Y⟩

theorem sampled_large : (sampled Y).LargeSample :=
  ⟨_, Subset.rfl, (sampled Y).separable (sampled_sample Y), markers Y⟩

theorem whole_many : (whole Y).ManyIsolated := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  let e : Code ≃ Index := (Cardinal.eq.mp (code_size.trans cardinal_index.symm)).some
  let p := fun a : Code ↦ (placed Y (e a) (.inr true), y)
  let g : Code → (whole Y).Space := fun a ↦
    ⟨(scheduled Y).system.point (p a), mem_univ _⟩
  refine ⟨g, ?_, fun a ↦ ?_⟩
  · intro a b h
    have hp : p a = p b := (scheduled Y).system.point.injective (congrArg Subtype.val h)
    exact e.injective (same_stage Y (congrArg Prod.fst hp))
  have ht : ({g a} : Set (whole Y).Space) =
      Subtype.val ⁻¹' {(scheduled Y).system.point (p a)} := by
    ext x
    exact ⟨fun h ↦ congrArg Subtype.val h, fun h ↦ Subtype.ext h⟩
  rw [ht]
  exact (isolated Y (e a) y).preimage continuous_subtypeVal

end TopologyByExample.FibrePatches
