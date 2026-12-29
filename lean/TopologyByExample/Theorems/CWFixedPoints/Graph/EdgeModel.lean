/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Graph.Graph
public import TopologyByExample.Theorems.CWFixedPoints.Graph.CrossingFixed
import Mathlib.Topology.TietzeExtension

/-!
# Realizing interval models on a graph

The affine coordinate of the negative model extends from a compact
subset of the open edge to the whole graph. A locally constant fixed
point gives the positive model, including at a vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {Y : Type} [TopologicalSpace Y]

namespace IntervalModel

/-- The constant model at a point, with parameter one half. -/
def point (y : Y) : IntervalModel Y where
  path := ContinuousMap.const I y
  scalar := ContinuousMap.const I (1 / 2)
  ends := Or.inl (by norm_num)

theorem point_weight (y : Y) : (point y).weight = 1 := by
  norm_num [point, weight]

theorem point_locus (y : Y) : (point y).locus = {y} := by
  ext x
  constructor
  · rintro ⟨t, -, rfl⟩
    rfl
  rintro (rfl : x = y)
  exact ⟨⟨1 / 2, by constructor <;> norm_num⟩, rfl, rfl⟩

theorem point_realized {y : Y} {f : C(Y, Y)} (h : ∀ᶠ z in 𝓝 y, f z = y) :
    (point y).Realized f := by
  refine ⟨ContinuousMap.const Y (1 / 2), fun _ ↦ rfl, ?_⟩
  rw [point_locus]
  rintro x (rfl : x = y)
  exact h

end IntervalModel

namespace EdgeSpace

variable [T2Space Y] [NormalSpace Y] (G : EdgeSpace Y)

theorem edge_coordinate (e : G.E) (A : Crossing) :
    ∃ c : C(Y, ℝ), (∀ t, c (G.edge e (A.path t)) = A.coord (A.path t)) ∧
      ∀ x ∈ Ioo A.l A.r, c (G.edge e x) = A.coord x := by
  let K := range A.path ∪ Icc A.l A.r
  have hk : IsCompact K := (isCompact_range A.path.continuous).union isCompact_Icc
  have hi : K ⊆ Ioo (0 : ℝ) 1 := by
    rintro x (⟨t, rfl⟩ | h)
    · exact A.inside t
    exact ⟨(A.pos.trans A.left).trans_le h.1, h.2.trans_lt (A.right.trans (A.inside _).2)⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let p : K → Y := fun x ↦ G.edge e x
  have he : IsClosedEmbedding p :=
    ((G.edge e).continuous.comp continuous_subtypeVal).isClosedEmbedding
      (fun x y h ↦ Subtype.ext (G.injective _ (hi x.property) (hi y.property) h))
  obtain ⟨c, hc⟩ := ContinuousMap.exists_extension' he
    (⟨fun x ↦ A.coord x, A.coord.continuous.comp continuous_subtypeVal⟩ : C(K, ℝ))
  exact ⟨c, fun t ↦ congrFun hc ⟨_, Or.inl (mem_range_self t)⟩,
    fun _ ht ↦ congrFun hc ⟨_, Or.inr (Ioo_subset_Icc_self ht)⟩⟩

theorem negative_realized (e : G.E) (A : Crossing) {f : C(Y, Y)}
    (h : ∀ t ∈ Ioo A.l A.r, f (G.edge e t) = G.edge e (A.profile t)) :
    (A.model.map (G.edge e)).Realized f := by
  obtain ⟨c, hc, hc'⟩ := G.edge_coordinate e A
  refine ⟨c, hc, ?_⟩
  rw [IntervalModel.locus_map]
  rintro _ ⟨t, ht, rfl⟩
  have ht' := A.locus_subset ht
  have hi : t ∈ Ioo (0 : ℝ) 1 :=
    ⟨A.pos.trans (A.left.trans ht'.1), ht'.2.trans (A.right.trans (A.inside _).2)⟩
  refine G.eventually_edge hi ?_
  filter_upwards [isOpen_Ioo.mem_nhds ht'] with s hs
  change f (G.edge e s) = G.edge e (A.path (clamp (c (G.edge e s))))
  rw [h _ hs, A.profile_middle (Ioo_subset_Icc_self hs), hc' _ hs]

end EdgeSpace

end TopologyByExample.FixedPointIndex
