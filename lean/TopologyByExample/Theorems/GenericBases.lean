/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sober
public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.CompletelyBaire

/-!
# Generic points and multiplicities of bases

In a Baire irreducible subspace the nonempty traces of a point-finite
open family can come from only finitely many members of that family.
For a locally countable family at most countably many members matter.
Each condition gives a generic point on a closed irreducible subspace
when applied to the layers of a decomposable basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompletelyBaire

variable {X : Type*} [TopologicalSpace X] {S : Set X}

private theorem common_point [BaireSpace S] (hi : IsIrreducible S)
    {ι : Type*} [Countable ι] (V : ι → Set X)
    (ho : ∀ i, IsOpen (V i)) (hn : ∀ i, (S ∩ V i).Nonempty) :
    ∃ x ∈ S, ∀ i, x ∈ V i := by
  have : IrreducibleSpace S := Subtype.irreducibleSpace hi
  let W (i : ι) := (Subtype.val : S → X) ⁻¹' V i
  have hw (i) : IsOpen (W i) := (ho i).preimage continuous_subtypeVal
  have hd (i) : Dense (W i) := by
    obtain ⟨x, hx, hv⟩ := hn i
    exact (hw i).dense ⟨⟨x, hx⟩, hv⟩
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen hw hd).nonempty
  exact ⟨x.val, x.property, fun i ↦ mem_iInter.mp hx i⟩

private theorem generic [BaireSpace S] (hi : IsIrreducible S) (hc : IsClosed S)
    {B : ℕ → Set (Set X)} (hb : IsTopologicalBasis (⋃ n, B n))
    (h : ∀ n, {U ∈ B n | (S ∩ U).Nonempty}.Countable) :
    ∃ x, IsGenericPoint x S := by
  let I := ⋃ n, {U ∈ B n | (S ∩ U).Nonempty}
  have : Countable I := (countable_iUnion h).to_subtype
  have ho (U : I) : IsOpen U.val := by
    obtain ⟨n, hn, _⟩ := mem_iUnion.mp U.property
    exact hb.isOpen (mem_iUnion.mpr ⟨n, hn⟩)
  have hn (U : I) : (S ∩ U.val).Nonempty := by
    obtain ⟨n, _, hU⟩ := mem_iUnion.mp U.property
    exact hU
  obtain ⟨q, hq, hmem⟩ := common_point hi (Subtype.val : I → Set X) ho hn
  refine ⟨q, isGenericPoint_def.mpr (subset_antisymm
    (closure_minimal (singleton_subset_iff.mpr hq) hc) ?_)⟩
  intro x hx
  apply specializes_iff_mem_closure.mp
  refine specializes_iff_forall_open.mpr fun U hu hux ↦ ?_
  obtain ⟨W, hw, hxw, hs⟩ := hb.mem_nhds_iff.mp (hu.mem_nhds hux)
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  exact hs (hmem ⟨W, mem_iUnion.mpr ⟨n, hn, x, hx, hxw⟩⟩)

/-- A point-finite layer meets a Baire irreducible subspace only finitely often. -/
theorem quasiSober_of_sigmaPointFinite (h : CompletelyBaire X) (b : HasSigmaPointFiniteBase X) :
    QuasiSober X := by
  obtain ⟨B, hb, hf⟩ := b
  constructor
  intro S hi hc
  have : BaireSpace S := h S hc
  apply generic hi hc hb
  intro n
  apply Set.Finite.countable
  by_contra h_inf
  let A := {U ∈ B n | (S ∩ U).Nonempty}
  let e := Set.Infinite.natEmbedding A h_inf
  obtain ⟨x, _, hx⟩ := common_point hi (Subtype.val ∘ e)
    (fun i ↦ hb.isOpen (mem_iUnion.mpr ⟨n, (e i).property.1⟩)) fun i ↦ (e i).property.2
  exact infinite_range_of_injective (Subtype.val_injective.comp e.injective)
    ((hf n x).subset (range_subset_iff.mpr fun i ↦ ⟨(e i).property.1, hx i⟩))

/-- On an irreducible subspace each locally countable layer has countable trace. -/
theorem quasiSober_of_sigmaLocallyCountable (h : CompletelyBaire X)
    (b : HasSigmaLocallyCountableBase X) : QuasiSober X := by
  obtain ⟨B, hb, hf⟩ := b
  constructor
  intro S hi hc
  have : BaireSpace S := h S hc
  apply generic hi hc hb
  intro n
  obtain ⟨x, hx⟩ := hi.nonempty
  obtain ⟨V, hv, hV⟩ := hf n x
  refine hV.mono ?_
  rintro U ⟨hu, hU⟩
  obtain ⟨y, _, hy, hvy⟩ := hi.2 U (interior V) (hb.isOpen (mem_iUnion.mpr ⟨n, hu⟩))
    isOpen_interior hU ⟨x, hx, mem_interior_iff_mem_nhds.mpr hv⟩
  exact ⟨hu, y, hy, interior_subset hvy⟩

end TopologyByExample.CompletelyBaire
