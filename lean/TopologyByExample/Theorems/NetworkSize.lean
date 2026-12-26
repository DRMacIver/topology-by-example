/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SparseTwin062
import TopologyByExample.Theorems.UltrametricPairs
import Mathlib.Topology.Separation.Connected

/-!
# Counting neighbourhood filters with a σ-locally finite network

A small Lindelöf degree bounds the size of each locally finite family, so
the countably many network members through a point can take only continuum
many values as a family. This bounds cardinality under T₀ and weight under
first countability. A countable dispersion set allows the same
cardinality argument on its complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.NetworkSize

open Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A point-countable refinement has at most as many nonempty members as
the density of the space. -/
public theorem lindelofDegree_le_density [h : MetaLindelofSpace X] :
    lindelofDegree X ≤ density X := by
  obtain ⟨D, hd, hs⟩ := exists_dense_mk_le_density X
  refine (lindelofDegree_le_iff (aleph0_le_density X)).mpr fun U ho hc ↦ ?_
  obtain ⟨V, hv, hp⟩ := h.refineCover U ho hc
  let W (x : X) := {v ∈ V 0 | x ∈ v}
  let T := ⋃ x ∈ D, W x
  have ht : #T ≤ density X :=
    (mk_biUnion_le W D).trans (mul_le_of_le (aleph0_le_density X) hs
      (ciSup_le' fun x ↦ (le_aleph0_iff_set_countable.mpr (hp x.val)).trans
        (aleph0_le_density X)))
  have htv : T ⊆ V 0 := iUnion₂_subset fun _ _ ↦ sep_subset _ _
  choose f hf hsub using fun v : T ↦ (hv 0).refines v.val (htv v.property)
  refine ⟨range f, range_subset_iff.mpr hf, mk_range_le.trans ht, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨v, hv', hx⟩ := Refinements.member (hv 0).cover x
  obtain ⟨d, hdm, hd'⟩ := hd.inter_open_nonempty v ((hv 0).isOpen v hv') ⟨x, hx⟩
  let z : T := ⟨v, mem_iUnion₂.mpr ⟨d, hd', hv', hdm⟩⟩
  exact mem_sUnion.mpr ⟨f z, mem_range_self _, hsub z hx⟩

private theorem layer_size (h : lindelofDegree X ≤ 𝔠) {B : Set (Set X)}
    (hf : LocallyFinite (fun b : B ↦ (b : Set X))) : #B ≤ 𝔠 := by
  choose U hu hfin using hf
  obtain ⟨V, hv, hs, hc⟩ := (lindelofDegree_le_iff aleph0_le_continuum).mp h
    (range (fun x ↦ interior (U x))) (forall_mem_range.mpr fun _ ↦ isOpen_interior) (by
      rw [sUnion_range]
      exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hu x)⟩)
  let hits (v : Set X) := {b ∈ B | (b ∩ v).Nonempty}
  have small (v : V) : #(hits v.val) ≤ 𝔠 := by
    obtain ⟨x, he⟩ := hv v.property
    change interior (U x) = v.val at he
    refine (le_aleph0_iff_set_countable.mpr ?_).trans aleph0_le_continuum
    apply ((hfin x).countable.image Subtype.val).mono
    rintro b ⟨hb, y, hy, hy'⟩
    have hym : y ∈ interior (U x) := he.symm ▸ hy'
    exact ⟨⟨b, hb⟩, ⟨y, hy, interior_subset hym⟩, rfl⟩
  have hB : B ⊆ insert ∅ (⋃ v ∈ V, hits v) := by
    intro b hb
    rcases b.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
    · exact mem_insert _ _
    obtain ⟨v, hv', hxv⟩ := Refinements.member hc x
    exact .inr (mem_iUnion₂.mpr ⟨v, hv', hb, x, hx, hxv⟩)
  exact (mk_le_mk_of_subset hB).trans (mk_insert_le.trans
    (add_le_of_le aleph0_le_continuum ((mk_biUnion_le hits V).trans
      (mul_le_of_le aleph0_le_continuum hs (ciSup_le' small)))
      (one_le_aleph0.trans aleph0_le_continuum)))

private theorem degree_of_closedDiscrete (hd : VanDouwenDSpace X)
    (he : ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ 𝔠) : lindelofDegree X ≤ 𝔠 := by
  refine (lindelofDegree_le_iff aleph0_le_continuum).mpr fun U ho hc ↦ ?_
  choose N hn hm using Refinements.member hc
  obtain ⟨D, hD, hi, hcov⟩ := hd N fun x ↦ ⟨hm x, ho _ (hn x)⟩
  refine ⟨N '' D, image_subset_iff.mpr fun x _ ↦ hn x, mk_image_le.trans (he D hD hi), ?_⟩
  rwa [sUnion_image]

variable [SigmaLocallyFiniteNetwork X]

private theorem representatives (h : lindelofDegree X ≤ 𝔠) :
    ∃ S : Set X, #S ≤ 𝔠 ∧ ∀ x : X, ∃ y ∈ S, Inseparable x y := by
  obtain ⟨B, hn, hl⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  have hsize : #(⋃ n, B n) ≤ 𝔠 := by
    have hm := mk_iUnion_le_lift B
    simp only [lift_uzero, mk_nat, lift_aleph0] at hm
    exact hm.trans (mul_le_of_le aleph0_le_continuum aleph0_le_continuum
      (ciSup_le' fun n ↦ layer_size h (hl n)))
  let C (x : X) := {b ∈ ⋃ n, B n | x ∈ b}
  have hc (x) : (C x).Countable := by
    refine (countable_iUnion fun n ↦ ((hl n).point_finite x).countable.image Subtype.val).mono ?_
    rintro b ⟨hb, hx⟩
    obtain ⟨n, hm⟩ := mem_iUnion.mp hb
    exact mem_iUnion.mpr ⟨n, ⟨b, hm⟩, hx, rfl⟩
  let code (x : X) : {s : Set (Set X) // s ⊆ ⋃ n, B n ∧ #s ≤ ℵ₀} :=
    ⟨C x, sep_subset _ _, le_aleph0_iff_set_countable.mpr (hc x)⟩
  have transfer {x y : X} (he : code x = code y) {U : Set X} (ho : IsOpen U)
      (hx : x ∈ U) : y ∈ U := by
    obtain ⟨b, hb, hx', hs⟩ := hn x U ho hx
    have hm : b ∈ (code x).val := ⟨hb, hx'⟩
    rw [he] at hm
    exact hs hm.2
  choose f hf using fun z : range code ↦ z.property
  refine ⟨range f, mk_range_le.trans ((mk_set_le _).trans ?_), fun x ↦ ?_⟩
  · exact (mk_bounded_subset_le (⋃ n, B n) ℵ₀).trans
      ((power_le_power_right (max_le hsize aleph0_le_continuum)).trans_eq continuum_power_aleph0)
  let z : range code := ⟨code x, mem_range_self x⟩
  have he : code (f z) = code x := hf z
  exact ⟨f z, mem_range_self _, inseparable_iff_forall_isOpen.mpr fun _ ho ↦
    ⟨transfer he.symm ho, transfer he ho⟩⟩

/-- Countable membership lists distinguish points in the T₀ case. -/
public theorem cardinality_of_meta [T0Space X] [MetaLindelofSpace X] (hd : density X ≤ 𝔠) :
    #X ≤ 𝔠 := by
  obtain ⟨S, hs, h⟩ := representatives (lindelofDegree_le_density.trans hd)
  have he : S = univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨y, hy, hxy⟩ := h x
    exact hxy.eq.symm ▸ hy
  rwa [he, mk_univ] at hs

/-- A D-space with small closed discrete sets has small density, even
when different points have the same neighbourhoods. -/
public theorem density_of_extent (hd : VanDouwenDSpace X)
    (he : ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) : density X ≤ 𝔠 := by
  obtain ⟨S, hs, hS⟩ := representatives (degree_of_closedDiscrete hd fun D hD hi ↦
    le_of_not_gt fun h ↦ he ⟨D, hD, hi, h.le⟩)
  refine (density_le_iff aleph0_le_continuum).mpr ⟨S, dense_iff_inter_open.mpr ?_, hs⟩
  rintro U ho ⟨x, hx⟩
  obtain ⟨y, hy, hy'⟩ := hS x
  exact ⟨y, (hy'.mem_open_iff ho).mp hx, hy⟩

private theorem small_outside {E : Set X} (hc : E.Countable) [T0Space (Eᶜ : Set X)]
    (h : lindelofDegree X ≤ 𝔠) : #X ≤ 𝔠 := by
  obtain ⟨S, hs, hS⟩ := representatives h
  choose f hf he using fun x : (Eᶜ : Set X) ↦ hS x.val
  have hi : Function.Injective (fun x ↦ (⟨f x, hf x⟩ : S)) := by
    intro x y heq
    have e : f x = f y := congrArg Subtype.val heq
    exact ((subtype_inseparable_iff x y).mpr ((e ▸ he x).trans (he y).symm)).eq
  rw [← mk_univ, ← union_compl_self E]
  exact (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum
    ((le_aleph0_iff_set_countable.mpr hc).trans aleph0_le_continuum)
    ((mk_le_of_injective hi).trans hs))

/-- Cover a countable dispersion set first and apply the D-space property
to the closed subspace left over. -/
public theorem cardinality_of_dispersion [HasCountableDispersionSet X]
    (he : ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) : #X ≤ 𝔠 := by
  obtain ⟨E, hc, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  have : TotallyDisconnectedSpace (Eᶜ : Set X) := totallyDisconnectedSpace_subtype_iff.mpr ht
  refine small_outside hc ((lindelofDegree_le_iff aleph0_le_continuum).mpr fun U ho hu ↦ ?_)
  choose N hn hm using Refinements.member hu
  let C := (⋃ x ∈ E, N x)ᶜ
  have hcl : IsClosed C := (isOpen_biUnion fun x _ ↦ ho _ (hn x)).isClosed_compl
  have hsub : C ⊆ Eᶜ := fun x hx hx' ↦ hx (mem_iUnion₂.mpr ⟨x, hx', hm x⟩)
  have : T1Space C := (IsEmbedding.inclusion hsub).t1Space
  have : SigmaLocallyFiniteNetwork C := SigmaLocallyFiniteNetwork.of_isInducing .subtypeVal
  have hd : VanDouwenDSpace C := vanDouwen_of_t1_sigmaLocallyFiniteNetwork
  obtain ⟨D, hD, hi, hcov⟩ := hd (fun x ↦ Subtype.val ⁻¹' N x.val)
    (fun x ↦ ⟨hm x.val, (ho _ (hn x.val)).preimage continuous_subtypeVal⟩)
  have hD' := hcl.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hD
  have hs : #(Subtype.val '' D) ≤ 𝔠 :=
    le_of_not_gt fun h ↦ he ⟨_, hD', hi.image IsInducing.subtypeVal, h.le⟩
  have hs' : #(E ∪ Subtype.val '' D : Set X) ≤ 𝔠 :=
    (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum
      ((le_aleph0_iff_set_countable.mpr hc).trans aleph0_le_continuum) hs)
  refine ⟨N '' (E ∪ Subtype.val '' D), image_subset_iff.mpr fun x _ ↦ hn x,
    mk_image_le.trans hs', ?_⟩
  rw [sUnion_image]
  refine eq_univ_of_forall fun z ↦ mem_iUnion₂.mpr ?_
  by_cases hz : z ∈ C
  · obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp
      (show (⟨z, hz⟩ : C) ∈ ⋃ x ∈ D, Subtype.val ⁻¹' N x.val by rw [hcov]; trivial)
    exact ⟨x.val, .inr (mem_image_of_mem _ hx), h⟩
  obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp (not_not.mp hz)
  exact ⟨x, .inl hx, h⟩

variable [FirstCountableTopology X]

/-- Use a countable local base at one representative of each neighbourhood filter. -/
public theorem weight_of_degree (h : lindelofDegree X ≤ 𝔠) : WeightAtMostContinuum X := by
  obtain ⟨S, hs, hS⟩ := representatives h
  choose U hU hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  let f (p : S × ULift.{u} ℕ) := U p.1.val p.2.down
  refine ⟨range f, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact (hU _ _).2
  · intro x V hx ho
    obtain ⟨y, hy, he⟩ := hS x
    obtain ⟨n, hn⟩ := (hb y).mem_iff.mp (ho.mem_nhds ((he.mem_open_iff ho).mp hx))
    exact ⟨U y n, ⟨(⟨y, hy⟩, ⟨n⟩), rfl⟩, (he.mem_open_iff (hU y n).2).mpr (hU y n).1, hn⟩
  · simp only [mk_prod, mk_uLift, mk_nat, lift_aleph0, lift_id]
    exact mul_le_of_le aleph0_le_continuum hs aleph0_le_continuum

/-- Small density gives small weight in the meta-Lindelöf case. -/
public theorem weight_of_meta [MetaLindelofSpace X] (hd : density X ≤ 𝔠) :
    WeightAtMostContinuum X :=
  weight_of_degree (lindelofDegree_le_density.trans hd)

/-- Small closed discrete sets suffice in a D-space. -/
public theorem weight_of_extent (hd : VanDouwenDSpace X)
    (he : ¬ ∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D) : WeightAtMostContinuum X :=
  weight_of_degree (degree_of_closedDiscrete hd fun D hD hi ↦
    le_of_not_gt fun h ↦ he ⟨D, hD, hi, h.le⟩)

/-- A disjoint expansion bounds the size of each closed discrete set by the density. -/
public theorem weight_of_collectionwiseHausdorff [h : CollectionwiseHausdorffSpace X]
    (hd : VanDouwenDSpace X) (hs : density X ≤ 𝔠) : WeightAtMostContinuum X := by
  obtain ⟨S, hS, hc⟩ := (density_le_iff aleph0_le_continuum).mp hs
  apply weight_of_degree
  apply degree_of_closedDiscrete hd
  intro D hD hi
  obtain ⟨U, ho, hu, hp⟩ := h.expand D hD hi
  choose y hy hys using fun i ↦ hS.inter_open_nonempty (U i) (ho i) ⟨_, hu i⟩
  refine (mk_le_of_injective (f := fun i ↦ (⟨y i, hys i⟩ : S)) ?_).trans hc
  intro i j hij
  by_contra hn
  have e : y i = y j := congrArg Subtype.val hij
  exact disjoint_left.mp (hp hn) (hy i) (e.symm ▸ hy j)

end TopologyByExample.NetworkSize
