/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CichonInternal
public import TopologyByExample.Forcing.PartitionForcing.Poset
public import TopologyByExample.Forcing.Sacks.Poset
import TopologyByExample.Forcing.Boolean.Equality
import TopologyByExample.Forcing.Layer020
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.NewPoint
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Sacks forcing as a forcing with thin trees

For a point-countable family of closed subsets of the Cantor space there is the forcing with all
perfect trees in which these sets are nowhere dense. For the family of all singletons of points of
the model this is Sacks forcing. So Sacks forcing is finitely decisive, which gives the slalom
property and the preservation of Souslin trees, and it adds a new point of the Cantor space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SacksThin

open TransitiveModel PartitionForcing BinarySequence

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : ZFSet.{u}}

/-- The pairs of a point of the Cantor space and an initial segment of it. -/
noncomputable def initials (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.pairSep (fun x t ↦ t ⊆ x) (cantorRealsIn V) rndBinSeqs.{u}

theorem initials_mem : initials V ∈ V :=
  pairSep_mem (by zfdef) cantorRealsIn_mem rndBinSeqs_mem

theorem mem_initials {x t : ZFSet.{u}} : ZFSet.pair x t ∈ initials V ↔
    x ∈ cantorRealsIn V ∧ t ∈ rndBinSeqs.{u} ∧ t ⊆ x := pair_mem_pairSep

/-- Two points agree if all initial segments of the second one are initial segments of the first. -/
theorem rowBranch_initials {x y : ZFSet.{u}} (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
    (hy : ZFSet.IsFunc ZFSet.omega (zfNat 2) y) (h : RowBranch (initials V) x y) : x = y := by
  refine (eq_of_subset_of_dom_eq hy hx (fun z hz ↦ ?_)
    ((dom_eq_of_isFunc hy).trans (dom_eq_of_isFunc hx).symm)).symm
  obtain ⟨n, hn, b, -, rfl⟩ := ZFSet.mem_prod.mp (hy.1 hz)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨t, ht, hty, hd⟩ := cut hy (n := n + 1)
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _))
  obtain ⟨b', hb⟩ := mem_dom.mp (hd ▸ zfNat_mem_iff.mpr n.lt_succ_self)
  exact (mem_initials.mp (h t ht hty)).2.2 ((isFunction_of_isFunc hy).2 _ _ _ (hty hb) hz ▸ hb)

/-- Each point belongs to only one of the closed sets, the one with itself as only member. -/
theorem pointCountable_initials : PointCountable V (cantorRealsIn V) (initials V) := by
  refine ⟨fun i hi t _ s hs hst h ↦ mem_initials.mpr
    ⟨hi, hs, fun _ hz ↦ (mem_initials.mp h).2.2 (hst hz)⟩, fun x hx hp ↦ ?_⟩
  have hxV := mem_cantorRealsIn.mpr ⟨hx, hp⟩
  refine ⟨ZFSet.prod ZFSet.omega {x}, prod_mem omega_mem (singleton_mem hx), ⟨fun z hz ↦ ?_,
    fun n hn ↦ ⟨x, ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
      ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩, fun i hi h ↦
    ⟨∅, ZFSet.omega_zero, ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ZFSet.mem_singleton.mpr
      (rowBranch_initials (mem_cantorRealsIn.mp hi).2 hp h)⟩⟩⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ hxV⟩

/-- A point is nowhere dense in the body of each perfect tree. -/
theorem isThin_initials_iff : IsThin V (cantorRealsIn V) (initials V) T ↔ IsSacksTree V T := by
  refine ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun x hx t ht ↦ ?_⟩⟩
  obtain ⟨u, hu, htu, h0, h1⟩ := h.2.2.2.2 t ht
  have hn (b) : t ⊆ snoc u b := fun _ hz ↦ ZFSet.mem_insert_of_mem _ (htu hz)
  by_cases hs : ZFSet.pair x (snoc u ∅) ∈ initials V
  · refine ⟨_, h1, hn _, fun h' ↦ empty_ne_zfNat_one ?_⟩
    exact (isFunction_of_isFunc (mem_cantorRealsIn.mp hx).2).2 _ _ _
      ((mem_initials.mp hs).2.2 (ZFSet.mem_insert _ _))
      ((mem_initials.mp h').2.2 (ZFSet.mem_insert _ _))
  · exact ⟨_, h0, hn _, hs⟩

/-- The conditions of the forcing with thin trees for this family are the perfect trees. -/
theorem isCond_initials_iff : IsCond V (cantorRealsIn V) (initials V) T ↔ IsSacksTree V T := by
  refine ⟨?_, fun h ↦ .inr ⟨pointCountable_initials, isThin_initials_iff.mpr h⟩⟩
  rintro (rfl | ⟨-, h⟩)
  exacts [rndBinSeqs_isSacksTree, h.1]

/-- Sacks forcing is the forcing with thin trees for the family of all points of the model. -/
theorem _root_.TopologyByExample.Forcing.sacksPoset_eq_thinPoset : sacksPoset V =
    thinPoset V (I := cantorRealsIn V) (R := initials V) cantorRealsIn_mem initials_mem := by
  refine ForcingPoset.ext_fields (ZFSet.ext fun T ↦ mem_sacksP.trans (isCond_initials_iff.symm.trans
    mem_thinP.symm)) (ZFSet.ext fun z ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩) rfl
  · obtain ⟨S, -, T, -, rfl⟩ := ZFSet.mem_prod.mp ((sacksPoset V).le_subset h)
    obtain ⟨h1, h2, h3⟩ := mem_sacksLe.mp h
    exact pair_mem_thinLe.mpr ⟨isCond_initials_iff.mpr h1, isCond_initials_iff.mpr h2, h3⟩
  · obtain ⟨S, -, T, -, rfl, -⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨h1, h2, h3⟩ := pair_mem_thinLe.mp h
    exact mem_sacksLe.mpr ⟨isCond_initials_iff.mp h1, isCond_initials_iff.mp h2, h3⟩

/-- Sacks forcing decides names for members of the model up to finitely many values. -/
theorem _root_.TopologyByExample.Forcing.finitelyDecisive_sacksPoset :
    FinitelyDecisive V (sacksPoset V) :=
  sacksPoset_eq_thinPoset (V := V) ▸ thinPoset_finitelyDecisive cantorRealsIn_mem initials_mem

/-- Sacks forcing adds a point of the Cantor space. -/
theorem _root_.TopologyByExample.Forcing.sacks_exists_new_point (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksPoset M.carrier) G) :
    ∃ y ∈ (M.extend _ hG).carrier, ZFSet.IsFunc ZFSet.omega (zfNat 2) y ∧ y ∉ M.carrier := by
  revert hG
  rw [sacksPoset_eq_thinPoset]
  intro hG
  obtain ⟨y, hy, hp, hn⟩ := exists_new_point M _ _ pointCountable_initials
    (isThin_initials_iff.mpr rndBinSeqs_isSacksTree) hG
  refine ⟨y, hy, hp, fun hyM ↦ ?_⟩
  have h := mem_cantorRealsIn.mpr ⟨hyM, hp⟩
  exact hn y h fun t ht hty ↦ mem_initials.mpr ⟨h, ht, hty⟩
end TopologyByExample.Forcing.SacksThin
