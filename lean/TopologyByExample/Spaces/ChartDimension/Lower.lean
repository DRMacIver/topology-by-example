/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDimension.One
public import TopologyByExample.Theorems.ChartDimension.Glue
public import TopologyByExample.Spaces.ChartLoops.Atlases
public import TopologyByExample.Theorems.RudinDiagonal.Traces
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# The lower part of a Rudin surface

Horizontal projection is continuous. Each lower chart contains
its full central fibre and locally only countably many fibres.
The parametrisation of the central fibre is an embedding, even
though the vertical coordinate need not be continuous globally.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDimension

namespace Rudin

open ChartLoops.Rudin RudinManifold RudinManifold.Panel PolishSpaces TopologicalSpace

variable {X : Type} [TopologicalSpace X] (A : Atlas X)

/-- The lower square in the underlying set. -/
def lowerPart : Set X := {z | (A.raw z).below = true}

/-- The coordinate on the base. -/
def abscissa (z : lowerPart A) : I := (A.raw z.val).pos.1

/-- The vertical coordinate is a depth below the axis. -/
def depth (z : lowerPart A) : ℝ := (A.raw z.val).pos.2.val

/-- The whole lower part is the inverse image of height zero. -/
theorem lower_zero : lowerPart A = (Prod.snd ∘ flat ∘ A.raw) ⁻¹' {0} := by
  ext z
  change (A.raw z).below = true ↔ (place (A.raw z).below (A.raw z).pos).2 = 0
  cases h : (A.raw z).below
  · exact iff_of_false Bool.false_ne_true (A.raw z).pos.2.property.1.ne'
  exact iff_of_true rfl rfl

/-- The upper part is the image of the initial chart. -/
theorem upper_range : (lowerPart A)ᶜ = range (A.chart ⊥) := by
  refine Subset.antisymm ?_ ?_
  · intro z hz
    have he : (A.raw z).below = false := Bool.eq_false_iff.mpr hz
    refine ⟨(A.raw z).pos, ?_⟩
    rw [A.upper]
    apply A.raw.injective
    rw [A.raw.apply_symm_apply]
    exact Space.ext he.symm rfl
  rintro _ ⟨d, rfl⟩
  change (A.raw (A.chart ⊥ d)).below ≠ true
  rw [A.upper, A.raw.apply_symm_apply]
  exact Bool.false_ne_true

/-- Every lower point has the displayed central parametrisation. -/
theorem central_repr (z : lowerPart A) :
    A.raw.symm (incl true (A.raw z.val).pos) = z.val := by
  apply A.raw.injective
  rw [A.raw.apply_symm_apply]
  exact Space.ext z.property.symm rfl

/-- Every abscissa occurs in the lower part. -/
theorem onto : Surjective (abscissa A) := by
  intro x
  refine ⟨⟨A.raw.symm (incl true (x, mid)), ?_⟩, ?_⟩
  · change (A.raw (A.raw.symm _)).below = true
    rw [A.raw.apply_symm_apply]
    rfl
  change (A.raw (A.raw.symm _)).pos.1 = x
  rw [A.raw.apply_symm_apply]
  rfl

/-- A lower chart runs over only countably many lower fibres. -/
theorem countable_chart : LocallyCountable (abscissa A) := by
  intro z
  obtain ⟨i, hi⟩ := A.covers z.val
  refine ⟨Subtype.val ⁻¹' range (A.chart i),
    continuous_subtypeVal.continuousAt ((A.open_chart i).isOpen_range.mem_nhds hi),
    (A.good (key i)).small.mono ?_⟩
  rintro _ ⟨x, ⟨d, hd⟩, rfl⟩
  have hx : (A.raw x.val).below = true := x.property
  change (A.raw x.val).pos.1 ∈ supp (A.face (key i))
  rw [← hd, Atlas.chart, comp_apply, A.raw.apply_symm_apply] at hx ⊢
  exact hx

/-- On each fibre the depth is a topological embedding. -/
theorem coordinate : Coordinate (abscissa A) (depth A) := by
  intro x
  let S := abscissa A ⁻¹' {x}
  let t (z : S) := (A.raw z.val.val).pos.2
  let g (y : I) := A.chart (stage x) (x, y)
  have hg : IsEmbedding g :=
    (A.open_chart (stage x)).isEmbedding.comp (isEmbedding_prodMkRight x)
  have he : g ∘ t = (Subtype.val : lowerPart A → X) ∘ (Subtype.val : S → lowerPart A) := by
    funext z
    have hx : (A.raw z.val.val).pos.1 = x := z.property
    exact (A.lower x _).trans (by rw [← hx]; exact central_repr A z.val)
  have ht : IsEmbedding t := hg.of_comp_iff.mp (he.symm ▸
    (show IsEmbedding ((Subtype.val : lowerPart A → X) ∘ (Subtype.val : S → lowerPart A))
      from IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal))
  exact IsEmbedding.subtypeVal.comp ht

/-- Closed pairs in the lower subspace have countably intersecting
traces, inherited from the ambient construction. -/
theorem countable_traces (hc : IsClosed (lowerPart A))
    (h : RudinDiagonal.SmallIntersections (A.raw.symm ∘ incl true)) :
    CountableTraces (abscissa A) := by
  have hh (S : Set (lowerPart A)) :
      closure (abscissa A '' S) ⊆
        RudinDiagonal.lowerTrace (A.raw.symm ∘ incl true) (Subtype.val '' S) := by
    refine closure_minimal ?_ (trace_closed _ _)
    rintro _ ⟨z, hz, rfl⟩
    exact RudinDiagonal.mem_lowerTrace (d := (A.raw z.val).pos)
      ⟨z, hz, (central_repr A z).symm⟩
  intro S T hs ht hd
  exact (h (hc.isClosedEmbedding_subtypeVal.isClosedMap _ hs)
    (hc.isClosedEmbedding_subtypeVal.isClosedMap _ ht)
    (disjoint_image_of_injective Subtype.val_injective hd)).mono
    (inter_subset_inter (hh S) (hh T))

include A in
/-- Both atlases have second-countable neighbourhoods at every point. -/
theorem local_second : LocallySecondCountableSpace X := by
  constructor
  intro x
  obtain ⟨i, hi⟩ := A.covers x
  exact ⟨_, (A.open_chart i).isOpen_range.mem_nhds hi,
    (A.open_chart i).isEmbedding.toHomeomorph.symm.isEmbedding.secondCountableTopology⟩

end Rudin

end TopologyByExample.ChartDimension
