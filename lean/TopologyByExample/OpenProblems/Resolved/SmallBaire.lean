/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Axioms.Independence.TopologicalAlternatives
import TopologyByExample.Theorems.CohenAndRandomTopology

/-!
# A small crowded Baire space with a discrete cover below the continuum

Extract an open Baire subspace from a crowded nonmeagre subspace of
Baire space in the Cohen model. Its singleton cover suffices for TBE-OP-3855.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Cardinal

public section

namespace TopologyByExample.OpenProblems.Resolved.SmallBaire

open Forcing RecentProgress3Part2 CohenAndRandomTopology

/-- The union of all open meagre sets is meagre and cannot be dense.
The open complement of its closure is Baire. -/
theorem baire_patch {X : Type} [TopologicalSpace X] [SecondCountableTopology X]
    (hm : ¬ IsMeagre (univ : Set X)) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ BaireSpace U := by
  let S := {V : Set X | IsOpen V ∧ IsMeagre V}
  let D := ⋃ V : S, V.val
  have hd : IsOpen D := isOpen_iUnion fun V ↦ V.property.1
  have hmD : IsMeagre D := by
    obtain ⟨T, ht, he⟩ := isOpen_iUnion_countable (fun V : S ↦ V.val) fun V ↦ V.property.1
    unfold D
    rw [← he]
    exact isMeagre_biUnion ht fun V _ ↦ V.property.2
  let U := (closure D)ᶜ
  have hu : IsOpen U := isClosed_closure.isOpen_compl
  have hne : U.Nonempty := by
    by_contra hn
    have hh : Dense D := fun x ↦ by_contra fun hx ↦ hn ⟨x, hx⟩
    have hm' := (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hd, hh⟩).2.isMeagre
    exact hm ((hmD.union hm').mono (by simp))
  refine ⟨U, hu, hne, ?_⟩
  rw [baireSpace_iff_interior_iUnion_eq_empty]
  intro F _ hF
  have hmF : IsMeagre (interior (⋃ n, F n)) :=
    (isMeagre_iUnion fun n ↦ (hF n).isMeagre).mono interior_subset
  let V := Subtype.val '' interior (⋃ n, F n)
  have hv : V ∈ S := ⟨hu.isOpenMap_subtypeVal _ isOpen_interior, hmF.image_val⟩
  refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ x.property (subset_closure ?_)
  exact mem_iUnion.mpr ⟨⟨V, hv⟩, mem_image_of_mem _ hx⟩

/-- The Cohen instance with small category uniformity and large continuum. -/
noncomputable def consistent : ConsistentWithZFC (Forcing.CategoryHypotheses true false) :=
  Forcing.categoryHypothesesConsistent true false

/-- The crowded open subspace has a small cover by singletons. -/
theorem op3855 (h : Forcing.CategoryHypotheses true false) :
    BellaZfcBaireGDeltaDiagonalDiscreteCoverLtContinuum := by
  obtain ⟨S, hS, hno, hm⟩ :=
    meagreUniformityNumber_eq_aleph_one_exists_crowded_secondCategory_aleph_one h.2.2.2.2.2.2
  obtain ⟨U, hu, hne, hb⟩ := baire_patch hm
  refine ⟨U, inferInstance, hne.to_subtype, inferInstance, inferInstance, hb, ?_,
    isClosed_diagonal.isGδ, ?_⟩
  · intro x hx
    apply hno
    refine ⟨x.val, ?_⟩
    simpa using hu.isOpenMap_subtypeVal _ hx
  · have hsmall : #U < 𝔠 := by
      rw [h.1.1]
      exact (mk_subtype_le _).trans_lt (hS.trans_lt (aleph_lt_aleph.mpr (by norm_num)))
    refine lt_of_le_of_lt (csInf_le' ?_) hsmall
    exact ⟨U, fun x ↦ {x}, rfl, fun x ↦ (finite_singleton x).isDiscrete, iUnion_of_singleton U⟩

end TopologyByExample.OpenProblems.Resolved.SmallBaire
