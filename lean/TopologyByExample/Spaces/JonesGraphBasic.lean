/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.MetricSpace.ProperSpace.Real
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Graphs meeting closed sets with uncountable projection

A Jones graph is the graph of an everywhere defined real function
meeting each closed plane set with uncountable first projection.
The first coordinate gives a continuous bijection onto the line.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

/-- Ambient plane. -/
abbrev Plane := ℝ × ℝ

/-- A plane subset with at most one point on each vertical. -/
def Single (S : Set Plane) : Prop := InjOn Prod.fst S

/-- The closed-set intersection condition. -/
def Hits (S : Set Plane) : Prop :=
  ∀ C : Set Plane, IsClosed C → ¬(Prod.fst '' C).Countable → (S ∩ C).Nonempty

/-- The underlying plane set and the three conditions on it. -/
structure Example where
  /-- The graph with its ambient subspace topology. -/
  graph : Set Plane
  single : Single graph
  total : ∀ x : ℝ, ∃ p ∈ graph, p.1 = x
  hits : Hits graph

theorem closed_interval {U : Set ℝ} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ a b : ℝ, a < b ∧ Icc a b ⊆ U := by
  obtain ⟨x, hx⟩ := hu
  obtain ⟨a, b, h, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp (ho.mem_nhds hx)
  obtain ⟨c, hc, hc'⟩ := exists_between h.2
  exact ⟨x, c, hc, fun t ht ↦ hs ⟨h.1.trans_le ht.1, ht.2.trans_lt hc'⟩⟩

theorem interval_uncountable {a b : ℝ} (hab : a < b) : ¬(Icc a b).Countable :=
  fun hc ↦ hab.not_ge (Cardinal.Real.Ioo_countable_iff.mp (hc.mono Ioo_subset_Icc_self))

/-- The intersection condition alone gives density in the plane. -/
theorem Hits.dense {S : Set Plane} (h : Hits S) : Dense S := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨p, hp⟩
  let f (x : ℝ) := (x, p.2)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  obtain ⟨a, b, hab, hs⟩ := closed_interval (ho.preimage hf) ⟨p.1, hp⟩
  have hu : ¬(Prod.fst '' (f '' Icc a b)).Countable := by
    rw [image_image]
    exact interval_uncountable hab ∘ fun hc ↦ by simpa [Function.comp_def, f] using hc
  obtain ⟨q, hq, ht⟩ := h _ (isCompact_Icc.image hf).isClosed hu
  exact ⟨q, image_subset_iff.mpr hs ht, hq⟩

namespace Example

variable (A : Example)

/-- First coordinate of a graph point, with its set-theoretic inverse. -/
noncomputable def axis : A.graph ≃ ℝ :=
  Equiv.ofBijective (fun p ↦ p.val.1) ⟨fun p q h ↦ Subtype.ext (A.single p.property q.property h),
    fun x ↦ by
      obtain ⟨p, hp, he⟩ := A.total x
      exact ⟨⟨p, hp⟩, he⟩⟩

theorem continuous_axis : Continuous A.axis := continuous_fst.comp continuous_subtypeVal

instance : Nonempty A.graph := ⟨A.axis.symm 0⟩

theorem dense : Dense A.graph := A.hits.dense

theorem dense_ambient {D : Set A.graph} (hd : Dense D) :
    Dense (Subtype.val '' D : Set Plane) := by
  apply DenseRange.dense_image _ continuous_subtypeVal hd
  rw [DenseRange, Subtype.range_val]
  exact A.dense

end Example

end TopologyByExample.JonesGraph
