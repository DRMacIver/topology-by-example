/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Forcing.Examples.CichonInternal
import Mathlib.Topology.MetricSpace.PiNat
import TopologyByExample.Forcing.CohenSymmetry.Maps
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# Cantor-space trees and the covering number of category

A finite binary graph codes a basic cylinder in Cantor space. A tree
missing an extension of every finite graph has nowhere dense body.
Conversely the finite prefixes of any nowhere dense set form such a tree.
Replacing each meagre set in a cover by countably many tree bodies
preserves the upper bound of the first uncountable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing

open CardinalCharacteristics Set
open scoped Cardinal

namespace CantorCover

open CohenSymmetry Coding

private abbrev Cantor := ℕ → Bool
private abbrev U := (Set.univ : Set ZFSet.{0})

private def bits : Coding Bool (zfNat 2) where
  enc b := if b then zfNat 1 else zfNat 0
  inj := by
    intro b c
    cases b <;> cases c <;>
      simp only [Bool.false_eq_true, ite_false, ite_true, zfNat_injective.eq_iff] <;> decide
  mem := by
    intro b
    cases b
    · exact mem_zfNat_two.mpr (.inl rfl)
    · exact mem_zfNat_two.mpr (.inr rfl)
  onto := by
    intro z hz
    rcases mem_zfNat_two.mp hz with rfl | rfl
    · exact ⟨false, rfl⟩
    · exact ⟨true, rfl⟩

private def encode (x : Cantor) := naturals.relation bits x

private theorem encoded (x : Cantor) : encode x ∈ cantorRealsIn U :=
  mem_cantorRealsIn.mpr ⟨mem_univ _, naturals.relation_func bits x⟩

private theorem extend {s d : ZFSet.{0}} (hd : d ⊆ ZFSet.omega) (hs : ZFSet.IsFunc d (zfNat 2) s) :
    ∃ x : Cantor, s ⊆ encode x := by
  classical
  let x (i : ℕ) : Bool := if h : zfNat i ∈ d then
      (bits.onto _ (apply_mem_codomain hs h)).choose else false
  refine ⟨x, fun p hp ↦ ?_⟩
  obtain ⟨j, hj, b, _, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hp)
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hd hj)
  apply (naturals.mem_relation bits (x := i) (f := x)).mpr
  rw [show x i = _ from dite_eq_left hj]
  exact (bits.onto _ (apply_mem_codomain hs hj)).choose_spec.trans
    (apply_eq_of_mem (isFunction_of_isFunc hs) hp)

private def stem (x : Cantor) (n : ℕ) := restrict (encode x) (zfNat n)

private theorem stem_mem (x : Cantor) (n : ℕ) : stem x n ∈ rndBinSeqs :=
  restrict_mem_rndBinSeqs_of_cantor (mem_cantorRealsIn.mp (encoded x)).2 n

private theorem has_stem {s : ZFSet.{0}} (hs : s ∈ rndBinSeqs) :
    ∃ (x : Cantor) (n : ℕ), s = stem x n := by
  obtain ⟨d, hd, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨x, hsub⟩ := extend (isOrdinal_omega.subset_of_mem hd) hf
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hd
  refine ⟨x, n, ?_⟩
  rw [eq_restrict_of_subset_cantor (mem_cantorRealsIn.mp (encoded x)).2 hs hsub,
    dom_eq_of_isFunc hf]
  rfl

private theorem stem_subset {x y : Cantor} {n : ℕ} :
    stem x n ⊆ encode y ↔ y ∈ PiNat.cylinder x n := by
  rw [PiNat.mem_cylinder_iff]
  constructor
  · intro h i hi
    apply bits.inj
    apply (naturals.mem_relation bits).mp
    exact h (pair_mem_restrict.mpr ⟨(naturals.mem_relation bits).mpr rfl,
      zfNat_mem_iff.mpr hi⟩)
  intro h p hp
  obtain ⟨he, j, hj, b, rfl⟩ := mem_restrict.mp hp
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hj)
  apply (naturals.mem_relation bits (x := i) (f := y)).mpr
  rw [h i (zfNat_mem_iff.mp hj)]
  exact (naturals.mem_relation bits (x := i) (f := x)).mp he

private theorem cylinder_inside {A : Set Cantor} {x : Cantor} (hx : x ∈ A) (ho : IsOpen A) :
    ∃ n, PiNat.cylinder x n ⊆ A := by
  obtain ⟨_, ⟨y, n, rfl⟩, hxy, hsub⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hx ho
  exact ⟨n, (PiNat.mem_cylinder_iff_eq.mp hxy).subset.trans hsub⟩

private def tree (A : Set Cantor) :=
  ZFSet.sep (fun s ↦ ∃ x ∈ A, s ⊆ encode x) rndBinSeqs

private theorem tree_sparse {A : Set Cantor} (hA : IsNowhereDense A) :
    IsNowhereDenseTree (tree A) := by
  refine ⟨ZFSet.sep_subset, ?_⟩
  intro s hs
  obtain ⟨x, n, rfl⟩ := has_stem hs
  have ho := PiNat.isOpen_cylinder (fun _ ↦ Bool) x n
  have hn : ¬ PiNat.cylinder x n ⊆ closure A := by
    intro h
    have hm := interior_maximal h ho (PiNat.self_mem_cylinder x n)
    rw [show interior (closure A) = ∅ from hA] at hm
    exact hm
  obtain ⟨y, hy, hyA⟩ := not_subset.mp hn
  obtain ⟨m, hm⟩ := cylinder_inside (show y ∈ (closure A)ᶜ from hyA) isClosed_closure.isOpen_compl
  refine ⟨_, stem_mem y (max n m), ?_, ?_⟩
  · intro p hp
    obtain ⟨_, i, hi, b, rfl⟩ := mem_restrict.mp hp
    exact pair_mem_restrict.mpr ⟨stem_subset.mpr hy hp, zfNat_subset_iff.mpr (le_max_left n m) hi⟩
  · intro h
    obtain ⟨z, hz, hsub⟩ := (ZFSet.mem_sep.mp h).2
    exact hm (PiNat.cylinder_anti y (le_max_right n m) (stem_subset.mp hsub)) (subset_closure hz)

private def body (T : ZFSet.{0}) : Set Cantor := {x | InTreeBody (encode x) T}

private theorem body_sparse {T : ZFSet.{0}} (hT : IsNowhereDenseTree T) :
    IsNowhereDense (body T) := by
  change interior (closure (body T)) = ∅
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨n, hn⟩ := cylinder_inside hx isOpen_interior
  obtain ⟨s, hs, hsub, hmiss⟩ := hT.2 _ (stem_mem x n)
  obtain ⟨y, m, rfl⟩ := has_stem hs
  have hxy : stem x n ⊆ encode y := fun _ h ↦ (mem_restrict.mp (hsub h)).1
  have hy := interior_subset (hn (stem_subset.mp hxy))
  obtain ⟨z, hz, hzT⟩ := mem_closure_iff.mp hy _ (PiNat.isOpen_cylinder (fun _ ↦ Bool) y m)
    (PiNat.self_mem_cylinder y m)
  exact hmiss (hzT _ hs (stem_subset.mpr hz))


private theorem cantor_cov : meagreCoveringNumberOf Cantor = meagreCoveringNumber := by
  have : PolishSpace Cantor := {}
  exact meagreCoveringNumberOf_eq_baire _ PolishSpaces.piNat_not_hasIsolatedPoint

private theorem of_internal (h : MeagreCoveringEqAleph1In U) : meagreCoveringNumber = ℵ₁ := by
  obtain ⟨F, _, hcard, hF, hcov⟩ := h
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hcard
  let A := body '' (F : Set ZFSet.{0})
  have hA : ∀ t ∈ A, IsMeagre t := by
    rintro _ ⟨T, hT, rfl⟩
    exact (body_sparse (hF T hT)).isMeagre
  have hu : ⋃₀ A = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨T, hT, hx⟩ := hcov _ (encoded x)
    exact mem_sUnion.mpr ⟨body T, ⟨T, hT, rfl⟩, hx⟩
  have hc : #A ≤ F.card := by
    have he : #(F : Set ZFSet.{0}) = Cardinal.lift.{1} F.card := ZFSet.cardinalMk_coe_sort
    have hl := Cardinal.mk_image_le_lift (f := body) (s := (F : Set ZFSet.{0}))
    rw [Cardinal.lift_id', he] at hl
    exact Cardinal.lift_le.mp hl
  have hle : meagreCoveringNumberOf Cantor ≤ #A := csInf_le' ⟨A, hA, hu, rfl⟩
  rw [cantor_cov] at hle
  exact le_antisymm (hle.trans (hc.trans hcard)) aleph_one_le_meagreCoveringNumber

private theorem cover_nonempty :
    {κ | ∃ F : Set (Set Cantor), (∀ A ∈ F, IsMeagre A) ∧ ⋃₀ F = univ ∧ #F = κ}.Nonempty := by
  refine ⟨_, Set.range (fun x : Cantor ↦ ({x} : Set Cantor)), ?_, ?_, rfl⟩
  · rintro _ ⟨x, rfl⟩
    apply IsNowhereDense.isMeagre
    rw [isClosed_singleton.isNowhereDense_iff]
    by_contra h
    obtain ⟨y, hy⟩ := Set.ne_empty_iff_nonempty.mp h
    have hyx : y = x := interior_subset hy
    subst y
    have he := Subset.antisymm interior_subset (singleton_subset_iff.mpr hy)
    exact PolishSpaces.piNat_not_hasIsolatedPoint ⟨x, he ▸ isOpen_interior⟩
  · exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨{x}, ⟨x, rfl⟩, rfl⟩

private theorem cover_sparse (h : meagreCoveringNumber = ℵ₁) :
    ∃ F : Set (Set Cantor), #F ≤ ℵ₁ ∧ (∀ A ∈ F, IsNowhereDense A) ∧ ⋃₀ F = univ := by
  obtain ⟨G, hg, hu, he⟩ := csInf_mem cover_nonempty
  change #G = meagreCoveringNumberOf Cantor at he
  rw [cantor_cov, h] at he
  choose B hb hc hs using fun i : G ↦ isMeagre_iff_countable_union_isNowhereDense.mp
    (hg _ i.property)
  refine ⟨⋃ i, B i, ?_, ?_, ?_⟩
  · refine (Cardinal.mk_iUnion_le B).trans ?_
    rw [he]
    refine (mul_le_mul_right (show ⨆ i, #(B i) ≤ ℵ₀ from
      ciSup_le' fun i ↦ Cardinal.le_aleph0_iff_set_countable.mpr (hc i)) ℵ₁).trans_eq ?_
    exact Cardinal.mul_aleph0_eq Cardinal.aleph0_lt_aleph_one.le
  · intro A hA
    obtain ⟨i, hi⟩ := mem_iUnion.mp hA
    exact hb i A hi
  · apply eq_univ_of_forall
    intro x
    obtain ⟨A, hA, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ G from hu.symm ▸ mem_univ x)
    obtain ⟨C, hC, hxC⟩ := mem_sUnion.mp (hs ⟨A, hA⟩ hx)
    exact mem_sUnion.mpr ⟨C, mem_iUnion.mpr ⟨_, hC⟩, hxC⟩

private theorem to_internal (h : meagreCoveringNumber = ℵ₁) : MeagreCoveringEqAleph1In U := by
  obtain ⟨F, hc, hF, hu⟩ := cover_sparse h
  let f (A : F) := tree A.val
  refine ⟨ZFSet.range f, mem_univ _, ?_, ?_, ?_⟩
  · rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
    have he : (ZFSet.range f).card ≤ #F := by
      simpa only [Cardinal.lift_id] using ZFSet.lift_card_range_le (f := f)
    exact he.trans hc
  · intro T hT
    obtain ⟨A, rfl⟩ := ZFSet.mem_range.mp hT
    exact tree_sparse (hF _ A.property)
  · intro y hy
    obtain ⟨x, hx⟩ := extend (fun _ h ↦ h) (mem_cantorRealsIn.mp hy).2
    obtain ⟨A, hA, hxA⟩ := mem_sUnion.mp (show x ∈ ⋃₀ F from hu.symm ▸ mem_univ x)
    refine ⟨tree A, ZFSet.mem_range.mpr ⟨⟨A, hA⟩, rfl⟩, fun s hs hsy ↦ ?_⟩
    exact ZFSet.mem_sep.mpr ⟨hs, x, hxA, fun _ h ↦ hx (hsy h)⟩

end CantorCover

/-- In the full universe, a cover of binary reals by at most ℵ₁ nowhere dense
trees expresses the usual covering number equation for the meagre ideal. -/
theorem meagreCoveringEqAleph1In_univ_iff :
    MeagreCoveringEqAleph1In (Set.univ : Set ZFSet.{0}) ↔ meagreCoveringNumber = Cardinal.aleph 1 :=
  ⟨CantorCover.of_internal, CantorCover.to_internal⟩

end TopologyByExample.Forcing
