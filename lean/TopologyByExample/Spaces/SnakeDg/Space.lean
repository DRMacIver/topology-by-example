/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SnakeDg.Vertical
public import TopologyByExample.Theorems.MillerPlaneContinuum

/-!
# A resolution of the bucket-handle continuum

Take simultaneous completed graphs of the prescribed ramps and make
the endpoint identifications of the usual binary coding. The result
is a compact Hausdorff space, projecting onto the bucket handle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.SnakeDg

open TopologicalSpace
open scoped Function
open Filter
open scoped unitInterval
open BucketHandle (binaryCoding surjective_binaryCoding binaryCoding_injective_interior)

/-- The underlying Knaster continuum, the full tent-map inverse limit. -/
abbrev Base := BucketHandle.Space

/-- A point of the Knaster continuum coded by branch and height. -/
def point (c : Codes) (t : I) : Base := binaryCoding (c, t)

theorem point_surjective (x : Base) : ∃ c t, point c t = x := by
  obtain ⟨⟨c, t⟩, e⟩ := surjective_binaryCoding x
  exact ⟨c, t, e⟩

theorem height_eq {c d : Codes} {t u : I} (he : point c t = point d u) : t = u :=
  congrArg (fun x : Base ↦ x.val 0) he

theorem code_eq {c d : Codes} {t u : I} (he : point c t = point d u)
    (h₀ : t ≠ 0) (h₁ : t ≠ 1) : c = d := by
  obtain rfl := height_eq he
  exact binaryCoding_injective_interior (t := t)
    ⟨lt_of_le_of_ne t.property.1 (fun h ↦ h₀ (Subtype.ext h.symm)),
      lt_of_le_of_ne t.property.2 (fun h ↦ h₁ (Subtype.ext h))⟩ he

namespace Graph

/-- The map making exactly the endpoint identifications. -/
def combine : C(Graph, Base × Cube) :=
  ⟨fun z ↦ (point (code z) (height z), values z),
    (binaryCoding.continuous.comp (code.continuous.prodMk height.continuous)).prodMk
      values.continuous⟩

end Graph

/-- The resolution as a subspace of the product of the bucket handle
with the additional intervals. -/
abbrev Space := ↥(range Graph.combine)

instance : CompactSpace Space :=
  isCompact_iff_compactSpace.mp (isCompact_range Graph.combine.continuous)

/-- Quotient map from the graph. -/
def resolve : C(Graph, Space) :=
  ⟨rangeFactorization Graph.combine, Graph.combine.continuous.subtype_mk _⟩

theorem resolve_surjective : Surjective resolve :=
  rangeFactorization_surjective

theorem resolve_quotient : IsQuotientMap resolve :=
  .of_surjective_continuous resolve_surjective resolve.continuous

/-- Collapse every additional interval. -/
def base : C(Space, Base) := ⟨fun y ↦ y.val.1, continuous_subtypeVal.fst⟩

/-- Original height on the resolution. -/
def level : C(Space, I) := ⟨fun y ↦ (base y).val 0,
  (continuous_apply 0).comp (continuous_subtypeVal.comp base.continuous)⟩

/-- Read out an additional coordinate. -/
def coord (j : Transversal) : C(Space, I) :=
  ⟨fun y ↦ y.val.2 j, (continuous_apply j).comp continuous_subtypeVal.snd⟩

theorem base_surjective : Surjective base := by
  intro x
  obtain ⟨c, t, rfl⟩ := point_surjective x
  obtain ⟨z, hz, ht⟩ := Graph.exists_above c t
  exact ⟨resolve z, congrArg₂ point hz ht⟩

instance : Nontrivial Space := base_surjective.nontrivial

theorem space_ext {x y : Space} (hb : base x = base y)
    (hc : ∀ j, coord j x = coord j y) : x = y :=
  Subtype.ext (Prod.ext hb (funext hc))

end TopologyByExample.SnakeDg
