/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RudinDiagonal.TraceCover
public import TopologyByExample.Spaces.RudinDiagonal.Profile
public import TopologyByExample.Spaces.RudinDiagonal.Original
public import TopologyByExample.Spaces.RudinDiagonal.Paracompact
public import TopologyByExample.Theorems.ChartShrinking.Size
public import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# The shrinking property of the translated surface is equivalent to CH

The midpoint set is locally countable and satisfies the trace condition.
The cardinal obstruction gives one direction. Countable extent and the
countably metacompact shrinking criterion give the converse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold RudinManifold.Panel TopologicalSpace Cardinal

variable {X : Type} [TopologicalSpace X] {p : D → X}

private theorem dense_complement (C : Set I) (hc : C.Countable) : Dense Cᶜ := by
  have hd := (hc.image Subtype.val).dense_compl ℝ
  refine (hd.preimage isOpen_Ioo.isOpenEmbedding_subtypeVal.isOpenMap).mono ?_
  exact fun x h hx ↦ h (mem_image_of_mem Subtype.val hx)

/-- In either Rudin atlas the trace condition applied to the midpoints
bounds the continuum by ℵ₁ if the surface is shrinking. -/
theorem SmallIntersections.ch [ShrinkingSpace X] (h : SmallIntersections p)
    (hl : ∀ z, ∃ U, IsOpen U ∧ z ∈ U ∧ {x | p (x, mid) ∈ U}.Countable) :
    (𝔠 : Cardinal.{0}) = ℵ₁ := by
  let f (x : I) := p (x, mid)
  have hs (S : Set X) : closure (f ⁻¹' S) ⊆ lowerTrace p S :=
    closure_minimal (fun _ hx ↦ mem_lowerTrace (d := (_, mid)) hx)
      (trace_closed true (p ⁻¹' S))
  refine le_antisymm ?_ aleph_one_le_continuum
  rw [← mk_Ioo_real zero_lt_one]
  exact small_of_shrinking (p := f) dense_complement hl fun S T hS hT hd ↦
    (h hS hT hd).mono (inter_subset_inter (hs S) (hs T))

/-- A surface with the given square parametrisations is first countable. -/
theorem first_countable (g : Option I → D → X) (hg : ∀ i, IsOpenEmbedding (g i))
    (he : ∀ z, ∃ i d, g i d = z) : FirstCountableTopology X := by
  constructor
  intro z
  obtain ⟨i, d, rfl⟩ := he z
  rw [← (hg i).isOpenMap.map_nhds_eq (hg i).continuous.continuousAt]
  infer_instance

/-- Shrinking of the original surface implies CH as well. -/
theorem Original.ch_of_shrinking (h : ShrinkingSpace Space) : (𝔠 : Cardinal.{0}) = ℵ₁ := by
  refine Original.small.ch fun z ↦ ?_
  obtain ⟨i, d, hd⟩ := run_cover z
  refine ⟨_, (embedding_run i).isOpen_range, ⟨d, hd⟩, (sheet_good i).small.mono ?_⟩
  exact fun _ hx ↦ supports_mid hx

/-- The translated surface has the shrinking property exactly when CH holds. -/
theorem shrinking_iff : ShrinkingSpace Surface ↔ (𝔠 : Cardinal.{0}) = ℵ₁ := by
  constructor
  · intro h
    refine small.ch fun z ↦ ?_
    obtain ⟨i, d, hd⟩ := cover z
    refine ⟨_, (embedding i).isOpen_range, ⟨d, hd⟩, (good i).small.mono ?_⟩
    exact fun _ hx ↦ supports_mid hx
  intro h
  have := first_countable param embedding cover
  have : CountablyTightSpace Surface := CompactHausdorff.sequential_countablyTight
  have := countably_paracompact
  exact ChartShrinking.continuum h normal_hausdorff extent cardinality.le

end TopologyByExample.RudinDiagonal
