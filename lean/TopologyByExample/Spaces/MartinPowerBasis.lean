/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.MetricSpace.ProperSpace
public import Mathlib.Topology.Maps.Proper.Basic

/-!
# A countable basis from a separating metric image

If a second map distinguishes the fibres of an open surjection,
pull back open sets along the second map and push them forward
along the surjection. Compactness makes the resulting family a basis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

variable {G Y Z : Type*} [TopologicalSpace G] [TopologicalSpace Y] [TopologicalSpace Z]

theorem countable_base [CompactSpace G] [MetrizableSpace Z]
    {p : G → Y} {T : G → Z} (hp : Continuous p) (ho : IsOpenMap p) (hs : Surjective p)
    (ht : Continuous T) (h : ∀ x y, T x = T y → p x = p y) :
    SecondCountableTopology Y := by
  let f := Set.rangeFactorization T
  have hf : Continuous f := ht.rangeFactorization
  have : CompactSpace (range T) := isCompact_iff_compactSpace.mp (isCompact_range ht)
  have : SecondCountableTopology (range T) := by
    let := metrizableSpaceMetric (range T)
    infer_instance
  obtain ⟨B, hb, _, he⟩ := exists_countable_basis (range T)
  let a (U : Set (range T)) := p '' (f ⁻¹' U)
  have ha : IsTopologicalBasis (a '' B) := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨U, hu, rfl⟩
      exact ho _ ((he.isOpen hu).preimage hf)
    intro y V hy hv
    obtain ⟨x, rfl⟩ := hs y
    let K := (p ⁻¹' V)ᶜ
    have hk : IsClosed (f '' K) :=
      (((hv.preimage hp).isClosed_compl.isCompact).image hf).isClosed
    have hx : f x ∉ f '' K := by
      rintro ⟨z, hz, hz'⟩
      exact hz (show p z ∈ V from (h z x (congrArg Subtype.val hz')).symm ▸ hy)
    obtain ⟨U, hu, hm, hu'⟩ := he.exists_subset_of_mem_open hx hk.isOpen_compl
    refine ⟨a U, mem_image_of_mem a hu, ⟨x, hm, rfl⟩, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact Classical.byContradiction fun hn ↦ hu' hz (mem_image_of_mem f (show z ∈ K from hn))
  exact ⟨⟨a '' B, hb.image a, ha.eq_generateFrom⟩⟩

end TopologyByExample.MartinPower
