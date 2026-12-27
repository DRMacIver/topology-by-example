/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.IndivisibleContinuum
import TopologyByExample.OpenProblems.Resolved.SolenoidMaps
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Tactic

/-!
# A hereditarily indecomposable continuum which cannot be mapped onto a solenoid

There is a hereditarily indecomposable metric continuum of covering dimension greater than one
which has no continuous map onto a solenoid, that is, onto the limit of a sequence of circles whose
bonding maps are covering maps with at least two points in each fibre. The continuum is the subset
of the Hilbert cube constructed in `IndivisibleContinuum`; every map of it to the circle with
roots of arbitrarily large order has a logarithm.

The question is Question 33 in the chapter of W. Lewis in *Open Problems in Topology II*.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.ConvexPieces

open Opit2Ch18To37

/-- If two subcontinua which meet are nested, then every subcontinuum is indecomposable. -/
theorem isHereditarilyIndecomposable_of_nested {X : Type*} [TopologicalSpace X]
    (h : HasNestedSubcontinua X) (hX : IsContinuum X) : IsHereditarilyIndecomposable X := by
  have := hX.2.2.2
  refine ⟨hX, fun K hK hKc hKn ↦ ⟨⟨nontrivial_coe_sort.2 hKn, isCompact_iff_compactSpace.1 hK,
    isConnected_iff_connectedSpace.1 hKc, inferInstance⟩, ?_⟩⟩
  rintro ⟨⟨-, -, hc, -⟩, A, B, hA, hAc, hAn, hB, hBc, hBn, hAB⟩
  have h1 := isPreconnected_closed_iff.1 (isPreconnected_univ (α := K)) A B hA.isClosed
    hB.isClosed hAB.ge (by rw [univ_inter]; exact hAc.nonempty)
    (by rw [univ_inter]; exact hBc.nonempty)
  rcases h.of_injective continuous_subtypeVal Subtype.val_injective A B hA hAc.isPreconnected hB
    hBc.isPreconnected (h1.imp fun c hc ↦ hc.2) with h2 | h2
  · exact hBn (by rwa [union_eq_right.2 h2] at hAB)
  · exact hAn (by rwa [union_eq_left.2 h2] at hAB)

/-- Covering maps are open. -/
theorem isOpenMap_of_covering {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : Opit2Ch18To37.IsCoveringMap f) : IsOpenMap f := fun O hO ↦ by
  refine isOpen_iff_forall_mem_open.2 ?_
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨U, hU, hxU, ι, V, hV, -, hUV, h⟩ := hf.2.2 (f x)
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hUV ▸ hxU : x ∈ ⋃ i, V i)
  obtain ⟨e, he⟩ := h i
  refine ⟨(Subtype.val ∘ e) '' (Subtype.val ⁻¹' O), ?_,
    (hU.isOpenMap_subtypeVal.comp e.isOpenMap) _ (hO.preimage continuous_subtypeVal),
    ⟨⟨x, hi⟩, hx, he _⟩⟩
  rintro _ ⟨v, hv, rfl⟩
  exact ⟨v, hv, (he v).symm⟩

/-- Not every hereditarily indecomposable metric continuum of dimension at least two can be mapped
onto a solenoid. -/
theorem op2492 : ¬ KrasinkiewiczHigherDimHiMapsOntoSolenoid := by
  intro h
  obtain ⟨X, hXc, hX, hN, hdim, hroots⟩ := exists_continuum
  have : CompactSpace X := isCompact_iff_compactSpace.1 hXc.isCompact
  have : ConnectedSpace X := isConnected_iff_connectedSpace.1 hX
  have hnt : Nontrivial X := by
    by_contra hsub
    rw [not_nontrivial_iff_subsingleton] at hsub
    refine hdim fun k U hU hc ↦ ?_
    obtain ⟨x⟩ : Nonempty X := inferInstance
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hc.ge (mem_univ x))
    refine ⟨1, fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, i, fun y _ ↦ Subsingleton.elim x y ▸ hi⟩,
      iUnion_const _, fun y ↦ ?_⟩
    exact (ncard_le_ncard (subset_univ _)).trans (by simp)
  have hcont : IsContinuum X := ⟨hnt, inferInstance, inferInstance, inferInstance⟩
  obtain ⟨b, hb, f, hf, hfs⟩ := h X ⟨hcont, IsEmbedding.subtypeVal.metrizableSpace⟩
    (isHereditarilyIndecomposable_of_nested hN hcont) hdim
  have hfib : ∀ n z, ∃ x y, b n x = z ∧ b n y = z ∧ x ≠ y := fun n z ↦ by
    obtain ⟨⟨x, hx⟩, ⟨y, hy⟩, hxy⟩ := Cardinal.two_le_iff.1 ((hb n).2 z)
    exact ⟨x, y, hx, hy, fun h ↦ hxy (Subtype.ext h)⟩
  refine SolenoidMaps.not_surjective hroots (fun n ↦ ?_) (fun n z ↦ ?_) hf hfs
  · obtain ⟨x, y, hx, hy, hxy⟩ := hfib n 1
    exact SolenoidMaps.exists_hasForm (hb n).1.1 (isOpenMap_of_covering (hb n).1)
      hxy (hx.trans hy.symm)
  · obtain ⟨x, -, hx, -⟩ := hfib n z
    exact ⟨x, hx⟩

end TopologyByExample.OpenProblems.Resolved.ConvexPieces
