/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartWGroup.Ray
public import TopologyByExample.Spaces.ChartGood.Longitude
public import TopologyByExample.Spaces.ChartGood.Vertical

/-!
# Removing a central vertical from a plane stage

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartWGroup

open ChartGood GoodManifold OrdinalCombinatorics TopologicalSpace

variable {D : StageData} (H : Model D) (a : PositiveIndex)

/-- The vertical at an ordinal cut, including its origin. -/
def ray (D : StageData) (a : PositiveIndex) (t : Ioc (0 : ℝ) 1) : D.Space :=
  line D a t.val

/-- Longitude is constant along the vertical. -/
theorem ray_proj (D : StageData) (t) : proj (ray D a t) = positiveCut a :=
  Subtype.ext (line_base D a t.val)

/-- Height is the inverse parameter on this vertical. -/
theorem ray_height (D : StageData) (t) : (down D (ray D a t)).2 = t := by
  apply Subtype.ext
  change alt (line D a t.val) = t.val
  rcases t.property.2.eq_or_lt with ht | ht
  · rw [ht, line, dite_eq_right (by simp)]
    rfl
  rw [line, dite_eq_left ⟨t.property.1, ht⟩]
  rfl

/-- The stage with the central vertical removed. -/
def slit (D : StageData) (a : PositiveIndex) : Set D.Space :=
  {p | p ∈ stage a.val ∧ p ∉ range (ray D a)}

include H

/-- The stage stays connected when the vertical and its origin
are removed together. -/
theorem slit_connected : IsPreconnected (slit D a) := by
  let r (t : Ioc (0 : ℝ) 1) : D.Stage a.val :=
    ⟨ray D a t, longitude_le_subset_stage a.val (line_base D a t.val).le⟩
  let i := D.unionData.inclusion a.val
  have hi : IsOpenEmbedding i := D.unionData.isOpenEmbedding_inclusion _
  have hr : Continuous r := hi.isInducing.continuous_iff.mpr
    (continuousOn_iff_continuous_domRestrict.mp (H.line_continuous a))
  have he : LeftInverse (fun p ↦ (down D (i p)).2) r := ray_height a D
  have he' := he.isClosedEmbedding (H.projection.snd.comp hi.continuous) hr
  let e := (D.planeChart a.val).trans Complex.equivRealProdCLM.toHomeomorph.symm
  have hc : IsPreconnected (range r)ᶜ := by
    rw [← e.isPreconnected_image, e.image_compl, ← range_comp]
    exact (ray_complement (e.isClosedEmbedding.comp he')).isPreconnected
  have hs : i '' (range r)ᶜ = slit D a := by
    ext p
    constructor
    · rintro ⟨q,hq,rfl⟩
      refine ⟨q.property, ?_⟩
      rintro ⟨t,ht⟩
      exact hq ⟨t, hi.injective ht⟩
    rintro ⟨hp,hn⟩
    refine ⟨⟨p,hp⟩, ?_, rfl⟩
    rintro ⟨t,ht⟩
    exact hn ⟨t, congrArg i ht⟩
  exact hs ▸ hc.image i hi.continuous.continuousOn

end TopologyByExample.ChartWGroup
