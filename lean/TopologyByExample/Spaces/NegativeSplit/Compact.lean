/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NegativeSplit.Base
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import TopologyByExample.Spaces.UpperChain.Transfer

/-!
# Compact generation of the splitting space with negative tests

The original compact Hausdorff topology and the specialization relation
determine openness. Compact Hausdorff sources test the former by the
identity on the underlying set and the latter by convergent sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NegativeSplit

open SplitCompactum

instance : CompactSpace Space :=
  (show Function.Surjective Space.mk from fun p ↦ ⟨p.val, rfl⟩).compactSpace continuous_mk

instance : T0Space Space := by
  refine (t0Space_iff_inseparable Space).mpr ?_
  rintro ⟨x⟩ ⟨y⟩ h
  apply congrArg Space.mk
  apply Subtype.ext
  funext i
  exact Bool.eq_iff_iff.mpr
    (not_iff_not.mp (inseparable_iff_forall_isOpen.mp h _ (open_miss i)))

/-- A point generalizes a nonnatural point exactly when every positive
test at the former is positive at the latter. -/
theorem specializes_iff {x y : Space} (hx : x ∉ range nat) :
    y ⤳ x ↔ ∀ i, test i y.val = true → test i x.val = true := by
  constructor
  · intro h i hy
    by_contra hn
    exact (show y ∈ miss i from h.mem_open (open_miss i) hn) hy
  · intro h
    refine specializes_iff_forall_open.mpr fun U hu hU ↦ ?_
    obtain ⟨F, _, hm, hs⟩ := basis hu hU hx
    exact hs fun i hi hiy ↦ hm i hi (h i hiy)

/-- An open set of the original compactum stays open precisely when
it contains all generalizations of its points. -/
theorem open_iff_generalizations {U : Set Space} :
    IsOpen U ↔ IsOpen (Space.mk ⁻¹' U) ∧ (∀ x ∈ U, ∀ y : Space, y ⤳ x → y ∈ U) := by
  refine ⟨fun h ↦ ⟨h.preimage continuous_mk, fun _ hx _ hy ↦ hy.mem_open h hx⟩, ?_⟩
  rintro ⟨hu, hg⟩ x hx hn
  let B := {i | x ∈ miss i}
  let V (i : Set ℕ) := {z : Point | test i z = true}
  have ho (i : Set ℕ) : IsOpen (V i) :=
    (isOpen_discrete ({true} : Set Bool)).preimage (continuous_test i)
  have cover : (Space.mk ⁻¹' U)ᶜ ⊆ ⋃ i ∈ B, V i := by
    intro z hz
    by_contra hm
    refine hz (hg x hx (Space.mk z) ((specializes_iff hn).mpr ?_))
    intro i hi
    by_contra h
    exact hm (mem_iUnion₂.mpr ⟨i, h, hi⟩)
  obtain ⟨F, hf, fin, hcov⟩ := hu.isClosed_compl.isCompact.elim_finite_subcover_image
    (fun i _ ↦ ho i) cover
  refine ⟨F, fin, fun _ hi ↦ hf hi, fun y hy ↦ ?_⟩
  by_contra h
  obtain ⟨i, hi, hz⟩ := mem_iUnion₂.mp (hcov (show y.val ∈ (Space.mk ⁻¹' U)ᶜ from h))
  exact hy i hi hz

/-- Compact Hausdorff test spaces determine the topology of the negative tests. -/
theorem generated : CompactlyGeneratedSpace Space := by
  apply compactlyGeneratedSpace_of_isOpen
  intro U hu
  exact open_iff_generalizations.mpr ⟨hu Point _ continuous_mk,
    fun _ hx _ hy ↦ generalization_of_compact_tests hu hy hx⟩

end TopologyByExample.NegativeSplit
