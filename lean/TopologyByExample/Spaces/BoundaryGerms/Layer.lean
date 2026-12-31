/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Coherence

/-!
# The Cantor set with the patches made open

Each patch retains its ordinary compact topology and is made
open. Its intersections with the other patches were already
relatively open by coherence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Assignment

variable (D : Assignment)

/-- The space on the same underlying set as Cantor space. -/
def Layer (_ : Assignment) := Bits

/-- View an ordinary Cantor point in the finer topology. -/
def put : Bits → D.Layer := id

/-- Forget that the patches were made open. -/
def forget : D.Layer → Bits := id

theorem put_injective : Injective D.put := injective_id

theorem forget_bijective : Bijective D.forget := bijective_id

instance nontrivial : Nontrivial D.Layer := inferInstanceAs (Nontrivial Bits)

/-- The inclusion of a compact patch. -/
def chart (x : Bits) (t : D.patch x) : D.Layer := D.put t

instance topology : TopologicalSpace D.Layer :=
  ⨆ x, coinduced (D.chart x) inferInstance

theorem is_open {U : Set D.Layer} : IsOpen U ↔ ∀ x, IsOpen (D.chart x ⁻¹' U) :=
  isOpen_iSup_iff

theorem continuous_chart (x : Bits) : Continuous (D.chart x) :=
  continuous_def.mpr fun _ h ↦ D.is_open.mp h _

theorem continuous_forget : Continuous D.forget :=
  continuous_def.mpr fun _ h ↦ D.is_open.mpr fun _ ↦ h.preimage continuous_subtypeVal

instance hausdorff : T2Space D.Layer := by
  apply t2Space_iff_disjoint_nhds.mpr
  intro x y h
  exact Filter.disjoint_of_map ((disjoint_nhds_nhds.mpr (D.forget_bijective.1.ne h)).mono
    (D.continuous_forget.tendsto _) (D.continuous_forget.tendsto _))

theorem compact (x : Bits) : IsCompact (D.patch x) := (D.closed x).isCompact

theorem opened (x : Bits) : IsOpenEmbedding (D.chart x) := by
  have := isCompact_iff_compactSpace.mp (D.compact x)
  have hi : Injective (D.chart x) := D.put_injective.comp Subtype.val_injective
  refine ⟨((D.continuous_chart x).isClosedEmbedding hi).isEmbedding, D.is_open.mpr fun y ↦ ?_⟩
  have he : D.chart y ⁻¹' range (D.chart x) = (Subtype.val ⁻¹' D.patch x : Set (D.patch y)) := by
    ext z
    constructor
    · rintro ⟨t, ht⟩
      change z.val ∈ D.patch x
      exact (show t.val = z.val from D.put_injective ht) ▸ t.property
    exact fun h ↦ ⟨⟨z, h⟩, rfl⟩
  rw [he]
  exact D.relative_open y x

theorem member (x : Bits) : D.put x ∈ range (D.chart x) := ⟨⟨x, D.own x⟩, rfl⟩

/-- Each point lies in a countable compact open set. -/
theorem small_patch (p : D.Layer) :
    ∃ U : Set D.Layer, p ∈ U ∧ IsOpen U ∧ IsCompact U ∧ U.Countable := by
  let x := D.forget p
  have := isCompact_iff_compactSpace.mp (D.compact x)
  have := (D.countable x).to_subtype
  exact ⟨_, D.member x, (D.opened x).isOpen_range,
    isCompact_range (D.continuous_chart x), countable_range _⟩

theorem isolated (x : Bits) : IsOpen ({D.put (D.spare x)} : Set D.Layer) := by
  have he : range (D.chart (D.spare x)) = {D.put (D.spare x)} := by
    refine eq_singleton_iff_unique_mem.mpr ⟨D.member _, ?_⟩
    rintro _ ⟨y, rfl⟩
    exact congrArg D.put (show y.val ∈ {D.spare x} by rw [← D.singleton]; exact y.property)
  exact he ▸ (D.opened _).isOpen_range

end Assignment

end TopologyByExample.BoundaryGerms
