/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsPowers
public import TopologyByExample.Operators.AlphaTransfers
public import TopologyByExample.Operators.LevelLines
public import TopologyByExample.Theorems.TinyBundle019
import all TopologyByExample.Operators.AlphaTransfers
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.CpFanAlpha

/-!
# The α-properties of cones

The cylinder is an open subspace, and a countable local base at the apex
handles the remaining point. A convergent sequence of distinct heights
forces α₁ on the base when the cone has α₁.₅.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.Alpha

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {k : Kind}

/-- An open piece suffices if every point outside it has countable character. -/
theorem open_countable_iff {f : X → Z} (hf : IsOpenEmbedding f)
    (hc : ∀ z ∉ range f, (𝓝 z).IsCountablyGenerated) :
    Space k Z ↔ Space k X := by
  refine ⟨fun _ ↦ of_embedding hf.isEmbedding, fun h ↦ ⟨?_⟩⟩
  intro z s hs hd
  by_cases hz : z ∈ range f
  · obtain ⟨x, rfl⟩ := hz
    exact amalgamate hf h x s hs hd
  have := hc z hz
  obtain ⟨A, ha, hc, hi, ht, hit⟩ := diagonal z s hs fun _ _ ↦ inferInstance
  have inf (n) : (s n ∩ A).Infinite := by
    simpa only [_root_.sdiff_sdiff_right_self] using (hs n).2.1.sdiff (hit n)
  refine ⟨A, ha, hc, hi, ht, ?_⟩
  cases k with
  | one => exact hit
  | half => exact all_infinite hit
  | two => exact inf
  | three => exact all_infinite inf
  | four => exact all_infinite fun n ↦ (inf n).nonempty

/-- The α-property required of the base for an α-property of the cone. -/
def coneRequirement : Kind → Kind
  | .half => .one
  | k => k

/-- The α-properties of a cylinder with a first countable height factor
containing a convergent sequence of distinct points. -/
theorem cylinder_iff [FirstCountableTopology Y] (h : HasNontrivialConvergentSequence Y) :
    Space k (X × Y) ↔ Space (coneRequirement k) X := by
  have : Nonempty Y := by
    obtain ⟨_, y, -⟩ := h
    exact ⟨y⟩
  have hy : Space .one Y := firstCountable
  have ht := two_three (one_two hy)
  cases k with
  | one => exact ⟨of_prod_left, fun hx ↦ one_prod (hX := hx)⟩
  | half => exact ⟨fun hh ↦ one_of_half_prod hh h, fun hx ↦ one_half (one_prod (hX := hx))⟩
  | two => exact ⟨of_prod_left, fun hx ↦ two_prod hx (one_two hy)⟩
  | three => exact ⟨of_prod_left, fun hx ↦ three_prod hx ht⟩
  | four => exact ⟨of_prod_left, fun hx ↦
      (space_iff (Homeomorph.prodComm _ _)).mpr (three_four_prod ht hx)⟩

private theorem ordered_sequence {L : Type*} [LinearOrder L] [DenselyOrdered L]
    [TopologicalSpace L] [OrderTopology L] [FirstCountableTopology L]
    {x y : L} (hy : y < x) {s : Set L} (hx : x ∈ s) (hs : Ioo y x ⊆ s) :
    HasNontrivialConvergentSequence s := by
  obtain ⟨u, hu, hm, ht⟩ := exists_seq_strictMono_tendsto' hy
  exact ⟨fun n ↦ ⟨u n, hs (hm n)⟩, ⟨x, hx⟩,
    fun _ _ he ↦ hu.injective (congrArg Subtype.val he), tendsto_subtype_rng.mpr ht⟩

private theorem ordered_apex {L : Type*} [LinearOrder L] [TopologicalSpace L] [OrderTopology L]
    [FirstCountableTopology L] {z : Z} {f : Z → L} (hc : Continuous f)
    (hs : ∀ U ∈ 𝓝 z, ∃ ε, f z < ε ∧ {w | f w < ε} ⊆ U) :
    (𝓝 z).IsCountablyGenerated := by
  have he : 𝓝 z = comap f (𝓝 (f z)) := by
    refine le_antisymm (tendsto_iff_comap.mp (hc.tendsto z)) fun U hu ↦ ?_
    obtain ⟨ε, hε, ht⟩ := hs U hu
    exact mem_comap.mpr ⟨Iio ε, Iio_mem_nhds hε, ht⟩
  rw [he]
  infer_instance

open UniformCone in
/-- Exact α-properties of the uniform-height cone. -/
theorem uniform_cone_iff : Space k (UniformCone X) ↔ Space (coneRequirement k) X := by
  have hs : HasNontrivialConvergentSequence ConeHeight :=
    ordered_sequence (zero_lt_one' ℝ) ⟨zero_lt_one, le_rfl⟩ Ioo_subset_Ioc_self
  refine (open_countable_iff isOpenEmbedding_of ?_).trans (cylinder_iff hs)
  rintro (_ | p) hp
  · exact ordered_apex (z := apex) continuous_height fun _ ↦ exists_strip_subset
  exact (hp (mem_range_self p)).elim

open PathlessCone in
/-- Exact α-properties of the cone with lexicographic height. -/
theorem pathless_cone_iff : Space k (PathlessCone X) ↔ Space (coneRequirement k) X := by
  have hs : HasNontrivialConvergentSequence PathlessConeHeight :=
    ordered_sequence (bot_lt_top (α := LexicographicHilbertCube))
      (mem_Ioi.mpr bot_lt_top) Ioo_subset_Ioi_self
  refine (open_countable_iff isOpenEmbedding_of ?_).trans (cylinder_iff hs)
  rintro (_ | p) hp
  · exact ordered_apex (z := apex) continuous_height fun _ ↦ exists_strip_subset
  exact (hp (mem_range_self p)).elim

open LevelledSpace in
private theorem level_sequence [LevelledSpace Y] [T1Space Y] [FirstCountableTopology Y] :
    HasNontrivialConvergentSequence Y := by
  obtain ⟨y, hy⟩ := exists_level (L := Y) 1
  obtain ⟨A, -, -, hi, ht⟩ := FanTightness.convergent_subset (climb 0 y hy)
    (fun z hz h ↦ by
      have he : y = z := mem_singleton_iff.mp (isClosed_singleton.closure_subset h)
      subst z
      simp [hy] at hz)
  obtain ⟨f, hf, -, h⟩ := tendsto_of_infinite ht hi
  exact ⟨f, y, hf, h⟩

open LevelCone in
/-- Exact α-properties of a cone over first countable T₁ levels. -/
theorem level_cone_iff [LevelledSpace Y] [T1Space Y] [FirstCountableTopology Y] :
    Space k (LevelCone Y X) ↔ Space (coneRequirement k) X := by
  refine (open_countable_iff isOpenEmbedding_of ?_).trans (cylinder_iff level_sequence)
  rintro (_ | p) hp
  · exact hasBasis_nhds_apex.isCountablyGenerated
  exact (hp (mem_range_self p)).elim

/-- The thin level space inherits a countable base from the sequences
and the countably many level indices. -/
theorem thin_level_cone_iff :
    Space k (LevelCone ThinLevels X) ↔ Space (coneRequirement k) X := by
  have : SecondCountableTopology EventuallyConstant :=
    IsEmbedding.subtypeVal.isInducing.secondCountableTopology
  exact level_cone_iff

end TopologyByExample.Alpha
