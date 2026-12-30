/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.FreeTests
public import TopologyByExample.Cardinals.LocallyFinitePiBases
public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Cardinals.CoverReduction

/-!
# Maximal character, π-character and weight on the dense colour graph

To refine even just the clopen neighbourhoods at a single point, a
family of nonempty open sets must collectively mention all spare tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

open Cardinal hiding univ
open Cardinals

/-- The number of spare tests is the power set cardinal of the graph. -/
theorem stage_cardinality : #Stage = 2 ^ 𝔠 := by
  have hs : #Seed = 𝔠 := (mk_congr projection).symm.trans cardinality
  rw [Stage,ClopenRefinement.mk_index,hs]

/-- There are `2 ^ 𝔠` clopen tests, and all but countably many can be
prescribed freely, countably many at a time, inside any nonempty open set. -/
theorem independent_tests : #Stage = 2 ^ 𝔠 ∧
    (∀ (j : Stage) (b : Bool), IsClopen {x : Space | test j x = b}) ∧
    ∀ U : Set Space, IsOpen U → U.Nonempty →
      ∃ S : Set Stage, S.Countable ∧ ∀ {κ : Type} [Countable κ] (e : κ ↪ Stage),
        (∀ k, e k ∉ S) → ∀ b : κ → Bool, ∃ x ∈ U, ∀ k, test (e k) x = b k :=
  ⟨stage_cardinality, clopen_test, fun _ ho hn ↦ free_outside ho hn⟩

/-- A local π-base even for the clopen neighbourhoods at a single point
already has maximum cardinality. -/
theorem lower_for_clopens (x : Space) {B : Set (Set Space)}
    (ho : ∀ V ∈ B, IsOpen V ∧ V.Nonempty)
    (hb : ∀ U, IsClopen U → x ∈ U → ∃ V ∈ B, V ⊆ U) : 2 ^ 𝔠 ≤ #B := by
  choose S hs hf using fun b : B ↦
    free_outside (ho _ b.property).1 (ho _ b.property).2
  have he : (⋃ b, S b) = univ := by
    refine eq_univ_of_forall fun j ↦ ?_
    obtain ⟨V,hv,ht⟩ := hb _ (clopen_test j (test j x)) rfl
    refine mem_iUnion.mpr ⟨⟨V,hv⟩,?_⟩
    by_contra hn
    let e : Unit ↪ Stage := ⟨fun _ ↦ j,fun _ _ _ ↦ Subsingleton.elim _ _⟩
    obtain ⟨y,hy,hy'⟩ := hf ⟨V,hv⟩ e (fun _ ↦ hn) (fun _ ↦ !(test j x))
    have h : test j x = !(test j x) := (show test j y = test j x from ht hy).symm.trans
      (hy' ())
    cases h' : test j x <;> simp [h'] at h
  have hm : #(⋃ b, S b) ≤ max ℵ₀ #B :=
    mk_iUnion_le_of_bounds (le_max_left _ _) (le_max_right _ _)
      fun b ↦ (le_aleph0_iff_set_countable.mpr (hs b)).trans (le_max_left _ _)
  rw [he,mk_univ,stage_cardinality] at hm
  exact (le_max_iff.mp hm).resolve_left (not_le.mpr (aleph0_le_continuum.trans_lt (cantor _)))

/-- Every point has the maximum possible π-character. -/
theorem local_pi_character (x : Space) : localPiCharacter Space x = 2 ^ 𝔠 := by
  obtain ⟨A,ha,hh,-⟩ := exists_nhds_basis_mk_eq_localCharacter x
  have hA (V : Set Space) (hv : V ∈ A) : IsOpen V ∧ V.Nonempty :=
    ⟨(ha V hv).1,x,(ha V hv).2⟩
  let C := {κ : Cardinal.{0} | ∃ B : Set (Set Space), (∀ V ∈ B, IsOpen V ∧ V.Nonempty) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ V ∈ B, V ⊆ U) ∧ #B = κ}
  have hn : C.Nonempty := ⟨#A,A,hA,hh,rfl⟩
  obtain ⟨B,ho,hb,hc⟩ := csInf_mem hn
  change #B = localPiCharacter Space x at hc
  rw [← hc]
  exact le_antisymm ((mk_set_le _).trans_eq (by rw [mk_set,cardinality]))
    (lower_for_clopens x ho fun _ hu ↦ hb _ hu.isOpen)

/-- Every point has the maximum possible character. -/
theorem local_character (x : Space) : localCharacter Space x = 2 ^ 𝔠 := by
  obtain ⟨B,ho,hb,hc⟩ := exists_nhds_basis_mk_eq_localCharacter x
  rw [← hc]
  exact le_antisymm ((mk_set_le _).trans_eq (by rw [mk_set,cardinality]))
    (lower_for_clopens x (fun b h ↦ ⟨(ho b h).1,x,(ho b h).2⟩)
      fun _ hu ↦ hb _ hu.isOpen)

/-- The weight and π-weight of the graph are both maximal. -/
theorem weights : piWeight Space = 2 ^ 𝔠 ∧ weight Space = 2 ^ 𝔠 := by
  obtain ⟨B,⟨ho,hb⟩,hc⟩ := exists_piBase_mk_le_piWeight Space
  have h₁ := (lower_for_clopens (Classical.arbitrary _) ho
    fun _ hu hx ↦ hb _ hu.isOpen ⟨_,hx⟩).trans hc
  have h₂ := piWeight_le_weight Space
  have h₃ := weight_le_two_pow_card Space
  rw [card_eq_mk,cardinality] at h₃
  exact ⟨le_antisymm (h₂.trans h₃) h₁,le_antisymm h₃ (h₁.trans h₂)⟩

/-- Even the clopen algebra has the cardinality of the power set. -/
theorem clopen_cardinality : #{U : Set Space | IsClopen U} = 2 ^ 𝔠 := by
  let B := {U : Set Space | IsClopen U ∧ U.Nonempty}
  have h : 2 ^ 𝔠 ≤ #B := lower_for_clopens (Classical.arbitrary _)
    (fun _ hu ↦ ⟨hu.1.isOpen,hu.2⟩) fun U ho hx ↦
      ⟨U,⟨ho,_,hx⟩,Subset.rfl⟩
  exact le_antisymm ((mk_set_le _).trans_eq (by rw [mk_set,cardinality]))
    (h.trans (mk_le_mk_of_subset fun _ hu ↦ hu.1))

/-- The graph has more than countably many clopen sets. -/
theorem not_countably_many_clopens : ¬ CountablyManyClopenSets Space := by
  intro h
  have hc := mk_le_aleph0_iff.mpr h
  rw [clopen_cardinality] at hc
  exact (cantor _).not_ge (hc.trans aleph0_le_continuum)

/-- The graph has no basis of cardinality at most continuum. -/
theorem not_small_weight : ¬ WeightAtMostContinuum Space :=
  fun h ↦ (cantor 𝔠).not_ge (weights.2.symm.le.trans (weight_le_continuum_iff.mpr h))

/-- A σ-locally finite π-base would have size at most the extent, which
is bounded by the number of points. -/
theorem not_sigma_locally_finite_pi_base : ¬ SigmaLocallyFinitePiBase Space := by
  intro h
  have hm := (piWeight_le_extent_of_sigmaLocallyFinitePiBase THalfSpace.of_t1 h).trans
    ((extent_le_lindelofDegree _).trans (lindelofDegree_le_card _))
  rw [weights.1,card_eq_mk,cardinality] at hm
  exact (cantor 𝔠).not_ge hm

end TopologyByExample.ColourGraph
