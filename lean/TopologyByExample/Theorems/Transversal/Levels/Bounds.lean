/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Basic
public import TopologyByExample.Theorems.AlphaCharacter.Bounding
import TopologyByExample.Cardinals.Inequalities
import TopologyByExample.Cardinals.TinyBundle004
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Local lower bounds for failure of the full transversal dichotomy

At a point of countable type, failure forces at least 𝔟 nonisolated
points in each neighbourhood, even counting just the points in a given
compact set of countable outer character through the point. In particular
the point belongs to the second derivative.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.TransversalLevels

open Cardinals CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] {x : X} {K U : Set X}

/-- Relative open sets isolating the point, together with U itself, give
closed neighbourhoods cutting the nonisolated part of K down to the point. -/
private theorem local_base (hx : x ∈ K) (hc : IsCompact K)
    (hb : (𝓝ˢ K).IsCountablyGenerated) (hu : IsOpen U) (hxu : x ∈ U)
    (hd : x ∈ cbDerivedSet univ) :
    HasBaseModFinite x (pseudocharacter ↥(K ∩ U ∩ cbDerivedSet univ)) := by
  let D := K ∩ U ∩ cbDerivedSet univ
  let a : D := ⟨x, ⟨hx, hxu⟩, hd⟩
  have hk := aleph0_le_pseudocharacter D
  obtain ⟨B, ho, he, hcard⟩ := (pseudocharacter_le_iff hk).mp le_rfl a
  have ha : a ∈ ⋂₀ B := he.symm ▸ mem_singleton a
  choose W hw heq using fun b : B ↦ isOpen_induced_iff.mp (ho _ b.property)
  let O : Option B → Set X
    | none => U
    | some b => W b
  have hm (i : Option B) : IsOpen (O i) ∧ x ∈ O i := by
    cases i with
    | none => exact ⟨hu, hxu⟩
    | some b =>
      refine ⟨hw b, show a ∈ Subtype.val ⁻¹' W b from ?_⟩
      rw [heq b]
      exact mem_sInter.mp ha _ b.property
  have ht (i : Option B) : ∃ T : Set X, IsClosed T ∧ T ∈ 𝓝 x ∧ K ∩ T ⊆ O i := by
    obtain ⟨V, P, hv, hp, hs, hxp, hdis⟩ := (hc.diff (hm i).1).separation_of_notMem
      (x := x) fun h ↦ h.2 (hm i).2
    exact ⟨Vᶜ, hv.isClosed_compl, mem_of_superset (hp.mem_nhds hxp)
      (fun _ hz ↦ disjoint_right.mp hdis hz), fun _ hz ↦
        by_contra fun hn ↦ hz.2 (hs ⟨hz.1, hn⟩)⟩
  choose T ht hm' hs using ht
  refine baseModFinite_of_compact hk hx hc (outerBase_of_countable hb hk) ?_ ht hm' ?_
  · rw [mk_option]
    exact (add_le_add hcard le_rfl).trans_eq (add_one_eq hk)
  intro z hz
  have hz' (i) : z ∈ O i := hs i ⟨hz.1.1, mem_iInter.mp hz.2 i⟩
  let p : D := ⟨z, ⟨hz.1.1, hz' none⟩, hz.1.2⟩
  have hp : p ∈ ⋂₀ B := by
    apply mem_sInter.mpr
    intro b hb
    change p ∈ (⟨b, hb⟩ : B).val
    rw [← heq ⟨b, hb⟩]
    exact hz' (some ⟨b, hb⟩)
  rw [he, mem_singleton_iff] at hp
  exact congrArg Subtype.val hp

/-- The lower bound on pseudocharacter forces the same size bound. -/
private theorem size_bound {D : Set X}
    (h : Cardinal.lift.{u} boundingNumber ≤ pseudocharacter D) :
    Cardinal.lift.{u} boundingNumber ≤ #D := by
  refine le_of_not_gt fun hs ↦ (max_lt ?_ hs).not_ge (h.trans (pseudocharacter_le_card D))
  rw [← Cardinal.lift_aleph0.{u, 0}]
  exact Cardinal.lift_lt.mpr aleph0_lt_boundingNumber

/-- Every open neighbourhood contains at least 𝔟 globally nonisolated
points of the compact set. Even the pseudocharacter of that part is ≥ 𝔟. -/
theorem local_bounds (hn : ¬FullAt x) (hx : x ∈ K) (hc : IsCompact K)
    (hb : (𝓝ˢ K).IsCountablyGenerated) (hu : IsOpen U) (hxu : x ∈ U) :
    Cardinal.lift.{u} boundingNumber ≤ pseudocharacter ↥(K ∩ U ∩ cbDerivedSet univ) ∧
    Cardinal.lift.{u} boundingNumber ≤ #(K ∩ U ∩ cbDerivedSet univ : Set X) := by
  have hd : x ∈ cbDerivedSet univ := by
    by_contra hh
    have ho := not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hh
    apply hn
    intro s hs
    exact ((hs 0).2.1 (((hs 0).2.2 _ (ho.mem_nhds rfl)).of_sdiff (finite_singleton x))).elim
  have hp : Cardinal.lift.{u} boundingNumber ≤ pseudocharacter ↥(K ∩ U ∩ cbDerivedSet univ) :=
    le_of_not_gt fun h ↦ hn (half_iff_two_full.mp
      (((local_base hx hc hb hu hxu hd).one h).weaken (by decide))).2
  exact ⟨hp, size_bound hp⟩

/-- A point of failure belongs to the second derivative whenever
the point lies in a compact set of countable outer character. -/
theorem mem_second (hn : ¬FullAt x) (hx : x ∈ K) (hc : IsCompact K)
    (hb : (𝓝ˢ K).IsCountablyGenerated) : x ∈ cbDerivedSetIter 2 univ := by
  have hm : x ∈ closure (cbDerivedSet univ \ {x}) := by
    apply mem_closure_iff.mpr
    intro U hu hxu
    have ha : ℵ₀ ≤ Cardinal.lift.{u} boundingNumber := by
      rw [← Cardinal.lift_aleph0.{u, 0}]
      exact Cardinal.lift_le.mpr aleph0_lt_boundingNumber.le
    have hi : (K ∩ U ∩ cbDerivedSet univ).Infinite :=
      infinite_coe_iff.mp (aleph0_le_mk_iff.mp
        (ha.trans (local_bounds hn hx hc hb hu hxu).2))
    obtain ⟨y, hy, hyx⟩ := (hi.sdiff (finite_singleton x)).nonempty
    exact ⟨y, hy.1.2, hy.2, hyx⟩
  exact ⟨closure_minimal sdiff_subset isClosed_cbDerivedSet_univ hm, hm⟩

/-- Global bounds for spaces of pointwise countable type. -/
theorem derived_bounds_of_failure (h : PointwiseCountableType X)
    (hn : ¬FullTransversalDichotomy X) :
    Cardinal.lift.{u} boundingNumber ≤ pseudocharacter ↥(cbDerivedSet (univ : Set X)) ∧
    Cardinal.lift.{u} boundingNumber ≤ #(cbDerivedSet (univ : Set X)) ∧
    Cardinal.lift.{u} boundingNumber ≤ #X ∧ (cbDerivedSetIter 2 (univ : Set X)).Nonempty := by
  have hp : Cardinal.lift.{u} boundingNumber ≤ pseudocharacter ↥(cbDerivedSet (univ : Set X)) :=
    le_of_not_gt fun he ↦ hn (full_of_half (one_half (one_of_type_derived_psi h he)))
  have hd := size_bound hp
  obtain ⟨x, hx⟩ := not_forall.mp (show ¬∀ x : X, FullAt x from fun ha ↦ hn ⟨ha⟩)
  obtain ⟨K, hm, hc, hb⟩ := h x
  exact ⟨hp, hd, hd.trans (mk_subtype_le _), x, mem_second hx hm hc hb⟩

end TopologyByExample.Alpha.TransversalLevels
