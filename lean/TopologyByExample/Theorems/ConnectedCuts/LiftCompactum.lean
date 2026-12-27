/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.LiftAlgebra
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.DenseEmbedding

/-!
# Compactifying the endpoint evaluations

For any family of binary potentials, take the closure of endpoint
evaluation in the binary cube indexed by the family. A continuous
binary function on this compactum depends on finitely many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Lift

open TopologicalSpace

/-- A separating family of clopens on a compact space detects any
given binary continuous function on a finite list of coordinates. -/
theorem finite_coordinates {X ι : Type*} [TopologicalSpace X] [CompactSpace X]
    (e : X → ι → Scalar) (he : Injective e) (hc : ∀ i, Continuous fun x ↦ e x i)
    {f : X → Scalar} (hf : Continuous f) :
    ∃ D : Finset ι, ∀ x y, (∀ i ∈ D, e x i = e y i) → f x = f y := by
  let K : Set (X × X) := {z | f z.1 ≠ f z.2}
  have hk : IsCompact K :=
    ((isClosed_discrete {z : Scalar × Scalar | z.1 ≠ z.2}).preimage
      ((hf.comp continuous_fst).prodMk (hf.comp continuous_snd))).isCompact
  let U (i : ι) : Set (X × X) := {z | e z.1 i ≠ e z.2 i}
  have hu (i : ι) : IsOpen (U i) :=
    isOpen_ne_fun ((hc i).comp continuous_fst) ((hc i).comp continuous_snd)
  have hs : K ⊆ ⋃ i, U i := by
    intro z hz
    by_contra hn
    have heq : e z.1 = e z.2 := funext fun i ↦ Classical.byContradiction
      fun h ↦ hn (mem_iUnion.mpr ⟨i, h⟩)
    exact hz (congrArg f (he heq))
  obtain ⟨D, hd⟩ := hk.elim_finite_subcover U hu hs
  refine ⟨D, fun x y hxy ↦ ?_⟩
  by_contra hn
  obtain ⟨i, hi, hn'⟩ := mem_iUnion₂.mp (hd (show (x, y) ∈ K from hn))
  exact hn' (hxy i hi)

/-- Evaluation of all potentials at the same endpoint. -/
def evaluate (B : Set Potential) (x : Point) (b : B) : Scalar := b.val x

/-- The closure of the evaluations in the binary cube. -/
abbrev Stone (B : Set Potential) := ↥(closure (range (evaluate B)))

/-- A labelled point of the compactification. -/
def point (B : Set Potential) (x : Point) : Stone B :=
  ⟨evaluate B x, subset_closure (mem_range_self x)⟩

variable {B : Set Potential}

theorem stone_compact (B : Set Potential) : CompactSpace (Stone B) :=
  isCompact_iff_compactSpace.mp isClosed_closure.isCompact

theorem stone_zero_dimensional (B : Set Potential) : ZeroDimensionalSpace (Stone B) := by
  have := stone_compact B
  infer_instance

theorem dense_points (B : Set Potential) : DenseRange (point B) :=
  ((denseRange_inclusion_iff (subset_closure (s := range (evaluate B)))).mpr Subset.rfl).comp
    rangeFactorization_surjective.denseRange (continuous_inclusion subset_closure)

theorem injective_point (h : ∀ x y : Point, x ≠ y → ∃ f ∈ B, f x ≠ f y) :
    Injective (point B) := by
  intro x y he
  by_contra hn
  obtain ⟨f, hf, hne⟩ := h x y hn
  exact hne (congrFun (congrArg Subtype.val he) ⟨f, hf⟩)

theorem coordinate_continuous (b : B) : Continuous fun x : Stone B ↦ x.val b :=
  (continuous_apply b).comp continuous_subtypeVal

theorem finite_trace {f : Stone B → Scalar} (hf : Continuous f) :
    ∃ D : Finset B, ∀ x y, (∀ i ∈ D, i.val x = i.val y) → f (point B x) = f (point B y) := by
  have := stone_compact B
  obtain ⟨D, hd⟩ := finite_coordinates Subtype.val Subtype.val_injective
    coordinate_continuous hf
  exact ⟨D, fun x y ↦ hd (point B x) (point B y)⟩

end Lift

end TopologyByExample.ConnectedCuts.Boolean
