/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Collectionwise
import all TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.Theorems.SparseTwin013

/-!
# Counting network members by closed specialisations

A locally finite layer of nonempty sets has a closed discrete set of
representatives in their closures, with finite multiplicities. In a T₀
space a point is determined by the countable family of network members
containing it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.SigmaLocallyFiniteNetwork

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem layer_bound
    (hs : ∀ x : X, ∃ y : X, IsClosed ({y} : Set X) ∧ y ∈ closure ({x} : Set X))
    (he : ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ 𝔠)
    {ι : Type u} {f : ι → Set X} (hf : LocallyFinite f) (hn : ∀ i, (f i).Nonempty) :
    #ι ≤ 𝔠 := by
  choose x hx using hn
  choose y hy hxy using fun i ↦ hs (x i)
  have hl : LocallyFinite (fun i ↦ ({y i} : Set X)) :=
    hf.closure.subset fun i ↦ singleton_subset_iff.mpr
      (closure_mono (singleton_subset_iff.mpr (hx i)) (hxy i))
  have hd : IsClosed (range y) ∧ IsDiscrete (range y) := by
    apply isClosed_and_isDiscrete_iff_forall_not_accPt.mpr
    intro z hz
    obtain ⟨_, ⟨h, i, rfl⟩, hne⟩ := accPt_iff_nhds.mp hz _ (hl.iInter_compl_mem_nhds hy z)
    exact mem_iInter₂.mp h i hne.symm rfl
  refine (mk_le_mk_mul_of_mk_preimage_le (rangeFactorization y) (c := ℵ₀) ?_).trans
    (mul_le_of_le aleph0_le_continuum (he _ hd.1 hd.2) aleph0_le_continuum)
  intro z
  apply le_aleph0_iff_set_countable.mpr
  exact (hl.point_finite z.val).countable.mono fun i hi ↦
    congrArg Subtype.val (show rangeFactorization y i = z from hi).symm

variable [SigmaLocallyFiniteNetwork X] [T0Space X]

/-- If points have closed specialisations, bounding the sizes of closed discrete
sets by the continuum bounds the size of the space by the continuum. -/
theorem mk_le_of_closedPoints
    (hs : ∀ x : X, ∃ y : X, IsClosed ({y} : Set X) ∧ y ∈ closure ({x} : Set X))
    (he : ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ 𝔠) :
    #X ≤ 𝔠 := by
  obtain ⟨B, hB, hf⟩ := out (X := X)
  have hsize (n : ℕ) : #(B n) ≤ 𝔠 := by
    let S := {E ∈ B n | E.Nonempty}
    have hl : LocallyFinite (fun E : S ↦ E.val) :=
      (hf n).comp_injective (Set.inclusion_injective (sep_subset _ _))
    have hm : B n ⊆ insert ∅ S := by
      intro E hE
      exact E.eq_empty_or_nonempty.imp_right fun hn ↦ ⟨hE, hn⟩
    exact (mk_le_mk_of_subset hm).trans (mk_insert_le.trans
      (add_le_of_le aleph0_le_continuum (layer_bound hs he hl fun E ↦ E.property.2)
        (one_le_aleph0.trans aleph0_le_continuum)))
  have hsmall : #(⋃ n, B n) ≤ 𝔠 := by
    have h := mk_iUnion_le_lift B
    simp only [lift_uzero, mk_nat, lift_aleph0] at h
    exact h.trans (mul_le_of_le aleph0_le_continuum aleph0_le_continuum (ciSup_le' hsize))
  let C (x : X) := {E ∈ ⋃ n, B n | x ∈ E}
  have hc (x : X) : (C x).Countable := by
    refine (countable_iUnion fun n ↦
      ((hf n).point_finite x).countable.image (fun E : B n ↦ E.val)).mono ?_
    rintro E ⟨hE, hx⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hE
    exact mem_iUnion.mpr ⟨n, ⟨E, hn⟩, hx, rfl⟩
  let code (x : X) : {c : Set (Set X) // c ⊆ ⋃ n, B n ∧ #c ≤ ℵ₀} :=
    ⟨C x, sep_subset _ _, le_aleph0_iff_set_countable.mpr (hc x)⟩
  have transfer {x y : X} (h : code x = code y) {U : Set X} (ho : IsOpen U)
      (hx : x ∈ U) : y ∈ U := by
    obtain ⟨E, hE, hxE, hEU⟩ := hB x U ho hx
    have hm : E ∈ (code x).val := ⟨hE, hxE⟩
    rw [h] at hm
    exact hEU hm.2
  have hi : Function.Injective code := fun x y h ↦
    (inseparable_iff_forall_isOpen.mpr fun _ ho ↦ ⟨transfer h ho, transfer h.symm ho⟩).eq
  exact (mk_le_of_injective hi).trans ((mk_bounded_subset_le (⋃ n, B n) ℵ₀).trans
    ((power_le_power_right (max_le hsmall aleph0_le_continuum)).trans_eq continuum_power_aleph0))

/-- A large T₀ D-space with a σ-locally finite network has large closed discrete sets. -/
theorem mk_le_of_extent (hd : VanDouwenDSpace X)
    (he : ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) : #X ≤ 𝔠 :=
  mk_le_of_closedPoints (ForbiddenTriples.closed_specialization X hd)
    fun D hc hi ↦ le_of_not_gt fun h ↦ he ⟨D, hc, hi, h.le⟩

/-- For a collectionwise Hausdorff T₀ D-space with a σ-locally finite network,
density at most the continuum bounds the cardinality by the continuum. -/
theorem mk_le_of_density [h : CollectionwiseHausdorffSpace X] (hd : VanDouwenDSpace X)
    (hs : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 := by
  obtain ⟨S, hS, hc⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp hs
  apply mk_le_of_closedPoints (ForbiddenTriples.closed_specialization X hd)
  intro D hD hi
  obtain ⟨U, ho, hu, hp⟩ := h.expand D hD hi
  choose x hx hxs using fun i ↦ hS.inter_open_nonempty (U i) (ho i) ⟨_, hu i⟩
  refine (mk_le_of_injective (f := fun i ↦ (⟨x i, hxs i⟩ : S)) ?_).trans hc
  intro i j hij
  by_contra hn
  have e : x i = x j := congrArg Subtype.val hij
  exact disjoint_left.mp (hp hn) (hx i) (e.symm ▸ hx j)

end TopologyByExample.SigmaLocallyFiniteNetwork
