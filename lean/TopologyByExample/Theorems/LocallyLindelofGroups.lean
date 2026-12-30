/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.OpenPartitionRefinements
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Order.Zorn
import Mathlib.Data.Set.Pairwise.Lattice

/-!
# Strong paracompactness of locally Lindelöf groups

A maximal separated set gives a cover by translates of an identity neighbourhood.
Only countably many centres can lie in a given Lindelöf set, so a suitable choice of
neighbourhood yields local countability. No separation axiom is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

namespace GroupNeighbourhoods

variable {G : Type*} [Group G]

private theorem translates_cover {U : Set G} (hu : (1 : G) ∈ U)
    (hi : ∀ a ∈ U, a⁻¹ ∈ U) :
    ∃ A : Set G, A.Pairwise (fun a b ↦ a⁻¹ * b ∉ U) ∧ ∀ x, ∃ a ∈ A, a⁻¹ * x ∈ U := by
  let R : G → G → Prop := fun a b ↦ a⁻¹ * b ∉ U
  obtain ⟨A, ha, hm⟩ := zorn_subset {s : Set G | s.Pairwise R} fun c hc hd ↦
    ⟨⋃₀ c, (pairwise_sUnion hd.directedOn).mpr fun _ h ↦ hc h,
      fun _ h ↦ subset_sUnion_of_mem h⟩
  refine ⟨A, ha, fun x ↦ ?_⟩
  by_contra hn
  have h : (insert x A).Pairwise R := by
    refine pairwise_insert.mpr ⟨ha, fun a hA _ ↦ ⟨fun e ↦ ?_, fun e ↦ hn ⟨a, hA, e⟩⟩⟩
    exact hn ⟨a, hA, by simpa using hi _ e⟩
  exact hn ⟨x, hm h (subset_insert _ _) (mem_insert _ _), by simpa using hu⟩

variable [TopologicalSpace G] [IsTopologicalGroup G]

private theorem small_symmetric {L : Set G} (hl : L ∈ 𝓝 (1 : G)) :
    ∃ U : Set G, IsOpen U ∧ 1 ∈ U ∧ (∀ a ∈ U, a⁻¹ ∈ U) ∧ ∀ a ∈ U, ∀ b ∈ U, a * b⁻¹ ∈ L := by
  have h : (fun p : G × G ↦ p.1 * p.2⁻¹) ⁻¹' L ∈ 𝓝 ((1 : G), (1 : G)) :=
    (continuous_fst.mul continuous_snd.inv).continuousAt.preimage_mem_nhds (by simpa using hl)
  rw [nhds_prod_eq] at h
  obtain ⟨A, ha, B, hb, hs⟩ := mem_prod_iff.mp h
  let V := interior (A ∩ B)
  have hv : (1 : G) ∈ V := mem_interior_iff_mem_nhds.mpr (inter_mem ha hb)
  refine ⟨V ∩ Inv.inv ⁻¹' V, isOpen_interior.inter (isOpen_interior.preimage continuous_inv),
    ⟨hv, by simpa using hv⟩, fun a h ↦ ⟨h.2, by simpa using h.1⟩, fun a ha b hb ↦ ?_⟩
  exact hs (show (a, b) ∈ A ×ˢ B from ⟨(interior_subset ha.1).1, (interior_subset hb.1).2⟩)

private theorem countable_separated {U A L : Set G} (hu : U ∈ 𝓝 (1 : G))
    (ha : A.Pairwise (fun a b ↦ a⁻¹ * b ∉ U)) (hl : IsLindelof L) :
    (A ∩ L).Countable := by
  have small (x : G) : ∃ W ∈ 𝓝 x, (A ∩ W).Subsingleton := by
    have h : (fun p : G × G ↦ p.1⁻¹ * p.2) ⁻¹' U ∈ 𝓝 (x, x) :=
      (continuous_fst.inv.mul continuous_snd).continuousAt.preimage_mem_nhds (by simpa using hu)
    rw [nhds_prod_eq] at h
    obtain ⟨B, hb, C, hc, hs⟩ := mem_prod_iff.mp h
    refine ⟨B ∩ C, inter_mem hb hc, fun a h₁ b h₂ ↦ ?_⟩
    exact by_contra fun hn ↦ ha h₁.1 h₂.1 hn (hs (show (a, b) ∈ B ×ˢ C from ⟨h₁.2.1, h₂.2.2⟩))
  choose W hw hsub using small
  obtain ⟨T, ht, -, hcov⟩ := hl.elim_nhds_subcover W fun x _ ↦ hw x
  refine (ht.biUnion (t := fun x _ ↦ A ∩ W x) fun x _ ↦ (hsub x).countable).mono ?_
  intro x hx
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hcov hx.2)
  exact mem_iUnion₂.mpr ⟨y, hy, hx.1, hxy⟩

/-- A Lindelöf identity neighbourhood gives a locally countable refinement of every cover. -/
theorem paraLindelof {L : Set G} (hl : L ∈ 𝓝 (1 : G)) (hc : IsLindelof L) :
    ParaLindelofSpace G := by
  obtain ⟨U, ho, hu, hi, hs⟩ := small_symmetric hl
  obtain ⟨A, ha, hcover⟩ := translates_cover hu hi
  let D (x : G) := {y | x⁻¹ * y ∈ U}
  let K (x : G) := (fun y ↦ x * y) '' L
  have hd (x) : IsOpen (D x) := ho.preimage (continuous_const.mul continuous_id)
  have hk (x) : IsLindelof (K x) := hc.image (continuous_const.mul continuous_id)
  have hmeet (x a y) (hy : y ∈ D x) (hy' : y ∈ D a) : a ∈ K x := by
    refine ⟨x⁻¹ * a, ?_, mul_inv_cancel_left _ _⟩
    simpa only [mul_inv_rev, inv_inv, mul_mul_inv_mul_cancel] using hs _ hy _ hy'
  have hself (x) : x ∈ D x := by simpa only [D, mem_ofPred_eq, inv_mul_cancel] using hu
  constructor
  intro V hv he
  choose B hb hb' hcov using fun a ↦ (hk a).elim_countable_subcover_image
    (c := id) hv (by simp only [id, ← sUnion_eq_biUnion, he, subset_univ])
  let F (a : G) := (D a ∩ ·) '' B a
  refine ⟨fun _ ↦ ⋃ a ∈ A, F a, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · intro s h
    obtain ⟨a, -, v, hB, rfl⟩ := mem_iUnion₂.mp h
    exact (hd a).inter (hv v (hb a hB))
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨a, hA, hx⟩ := hcover x
    obtain ⟨v, hB, hvx⟩ := mem_iUnion₂.mp (hcov a (hmeet a x x hx (hself x)))
    exact mem_sUnion.mpr ⟨D a ∩ v, mem_iUnion₂.mpr ⟨a, hA, v, hB, rfl⟩, hx, hvx⟩
  · intro s h
    obtain ⟨a, -, v, hB, rfl⟩ := mem_iUnion₂.mp h
    exact ⟨v, hb a hB, inter_subset_right⟩
  intro x
  have hx := countable_separated (ho.mem_nhds hu) ha (hk x)
  refine ⟨D x, (hd x).mem_nhds (hself x),
    (hx.biUnion (t := fun a _ ↦ F a) fun a _ ↦ (hb' a).image _).mono ?_⟩
  rintro s ⟨h, y, hy, hy'⟩
  obtain ⟨a, hA, v, hB, rfl⟩ := mem_iUnion₂.mp h
  exact mem_iUnion₂.mpr ⟨a, ⟨hA, hmeet x a y hy' hy.1⟩, v, hB, rfl⟩

end GroupNeighbourhoods

/-- Locally Lindelöf topological groups have star-finite open refinements. -/
theorem AdmitsTopologicalGroupStructure.stronglyParacompact_of_locallyLindelof
    {X : Type*} [TopologicalSpace X] [AdmitsTopologicalGroupStructure X] [LocallyLindelofSpace X] :
    StronglyParacompactSpace X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  obtain ⟨L, hl, hc⟩ := ‹LocallyLindelofSpace X›.out (1 : X)
  have := GroupNeighbourhoods.paraLindelof hl hc
  let := IsTopologicalGroup.rightUniformSpace X
  exact LocallyLindelofSpace.strong

end TopologyByExample
