/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01
import TopologyByExample.Spaces.SierpinskiCircle
import TopologyByExample.Spaces.Circle
import Mathlib.Topology.Baire.Lemmas

/-!
# Restricting the Sierpiński circle to a countable dense set

The two points over −1 still violate regularity. Every nonempty open set projects onto a
relatively open piece of the dense set, which cannot lie in a compact subset of that set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Topology TopologicalSpace Set
namespace TopologyByExample.OpenProblems
open SierpinskiCircle

private theorem emptyInterior {D : Set Circle} (hc : D.Countable) : interior D = ∅ := by
  have h : ∀ z ∈ D, IsNowhereDense ({z} : Set Circle) := by
    intro z _
    rw [IsNowhereDense, isClosed_singleton.closure_eq]
    by_contra hn
    have he : interior ({z} : Set Circle) = {z} := by
      obtain ⟨w, hw⟩ := ne_empty_iff_nonempty.mp hn
      have : w = z := interior_subset hw
      exact Subset.antisymm interior_subset (singleton_subset_iff.mpr (this ▸ hw))
    have : Nontrivial Circle := Circle.nontrivial
    exact singleton_ne_univ z (IsClopen.eq_univ ⟨isClosed_singleton, he ▸ isOpen_interior⟩
      (singleton_nonempty z))
  simpa only [biUnion_of_singleton] using
    interior_biUnion_of_isClosed (fun _ _ ↦ isClosed_singleton) hc h

private theorem nowhereCompact {D : Set Circle} (hc : D.Countable) (hd : Dense D) :
    NowhereLocallyCompactSpace (retract ⁻¹' D) := by
  constructor
  intro K hK
  let p : (retract ⁻¹' D) → Circle := fun x ↦ retract x.val
  have hclosed : IsClosed (p '' K) :=
    (hK.image (continuous_retract.comp continuous_subtypeVal)).isClosed
  obtain ⟨U, ho, hu⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
  have hopen := ho.preimage continuous_of
  have hsub : (of ⁻¹' U) ∩ D ⊆ p '' K := by
    rintro z ⟨hz, hzD⟩
    refine ⟨⟨of z, hzD⟩, interior_subset ?_, rfl⟩
    rw [← hu]
    exact hz
  have hinc : of ⁻¹' U ⊆ D := by
    intro z hz
    obtain ⟨x, _, rfl⟩ := hclosed.closure_subset_iff.mpr hsub (hopen.inter_closure ⟨hz, hd z⟩)
    exact x.property
  have hem := hopen.subset_interior_iff.mpr hinc
  rw [emptyInterior hc] at hem
  rw [← hu, eq_empty_iff_forall_notMem]
  rintro ⟨x, _⟩ hx
  change x ∈ U at hx
  cases x with
  | of z => exact hem (show z ∈ of ⁻¹' U from hx)
  | dup => exact hem (show -1 ∈ of ⁻¹' U from ho.2 hx)

/-- TBE-OP-11275 has a witness on a countable subspace of the Sierpiński circle. -/
theorem op11275 : FrontierMined.RankedTriple0070 := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Circle
  let E := insert (-1 : Circle) D
  refine ⟨(retract ⁻¹' E), inferInstance, inferInstance, ?_,
    nowhereCompact (hc.insert _) (hd.mono (subset_insert _ _))⟩
  intro h
  let x : (retract ⁻¹' E) := ⟨of (-1), mem_insert _ _⟩
  let y : (retract ⁻¹' E) := ⟨dup, mem_insert _ _⟩
  have hs : x ⤳ y := IsInducing.subtypeVal.specializes_iff.mp specializes_of_neg_one_dup
  exact dup_ne_of _ (congrArg Subtype.val hs.inseparable.eq.symm)

end TopologyByExample.OpenProblems
