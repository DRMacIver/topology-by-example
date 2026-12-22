/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EarringTorus.Lift

/-!
# The pinched earring with the quotient topology

For a non-Hausdorff base we keep the same identifications and put the
quotient topology on the result. In particular the chart maps remain
continuous and determine continuity out of the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology unitInterval

namespace TopologyByExample.EarringTorus

variable {K : Type} [TopologicalSpace K] {x : K} (a : Path x x)

/-- The chart image equipped with the quotient topology. -/
def QSpace := Space a

instance : TopologicalSpace (QSpace a) :=
  TopologicalSpace.coinduced (glue a) inferInstance

/-- Keep just the points of the chart image. -/
def pack : Space a ≃ QSpace a := Equiv.refl _

theorem qglue : IsQuotientMap (fun v ↦ pack a (glue a v)) :=
  ⟨⟨rfl⟩, glue_surjective a⟩

theorem qbase : Continuous (fun y ↦ pack a (base a y)) :=
  (qglue a).continuous.comp continuous_inl

theorem qcollar : Continuous (fun p : I × I ↦ pack a (collar a p.1 p.2)) :=
  (qglue a).continuous.comp (continuous_inr.comp continuous_inl)

theorem qsheet : Continuous (fun p : I × HawaiianEarring ↦ pack a (sheet a p.1 p.2)) :=
  (qglue a).continuous.comp (continuous_inr.comp continuous_inr)

theorem qrim : Continuous (fun t ↦ pack a (rim a t)) :=
  (qcollar a).comp (continuous_const.prodMk continuous_id)

theorem qunpack : Continuous (pack a).symm :=
  (qglue a).continuous_iff.mpr (continuous_glue a)

end TopologyByExample.EarringTorus
