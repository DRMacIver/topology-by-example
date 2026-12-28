/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Theorems.StarCoverMultiplicity
public import TopologyByExample.Theorems.StarCoverBasics
public import TopologyByExample.Theorems.ClosureIntersections
import Mathlib.Tactic.TypeStar

/-!
# Cover refinements under clustering and closure intersection assumptions

For point-countable covers, diagonal avoidance of successively longer
initial segments of the lists of incident members rules out clustering.
On an anti-Urysohn space, the members meeting a fixed nonempty open set
have dense union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CountablyPracompactSpace

private theorem finite_cover {E : Set X}
    (h : ∀ u : ℕ → E, ∃ x, MapClusterPt x atTop (fun n ↦ (u n).val))
    {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ)
    (hp : ∀ x : E, {v ∈ V | x.val ∈ v}.Countable) :
    ∃ F : Set (Set X), F ⊆ V ∧ F.Finite ∧ E ⊆ ⋃₀ F := by
  classical
  have hn (x : E) : {v ∈ V | x.val ∈ v}.Nonempty := StarCover.covered hc x.val
  choose f hf using fun x : E ↦ (hp x).exists_eq_range (hn x)
  have hv (x : E) (k : ℕ) : f x k ∈ V :=
    (show f x k ∈ {v ∈ V | x.val ∈ v} from (hf x).symm.subset (mem_range_self _)).1
  by_contra! hbad
  let R (a b : E × ℕ) := a.2 < b.2 ∧ ∀ k ≤ b.2, b.1.val ∉ f a.1 k
  have step (S : Finset (E × ℕ)) : ∃ b, True ∧ ∀ a ∈ S, R a b := by
    let m := S.sup Prod.snd + 1
    let F := ⋃ a ∈ S, f a.1 '' Iic m
    have hs : F ⊆ V := by
      rintro t ht
      obtain ⟨a, _, k, _, rfl⟩ := mem_iUnion₂.mp ht
      exact hv _ _
    have hfin : F.Finite := S.finite_toSet.biUnion fun a _ ↦ (finite_Iic m).image _
    obtain ⟨x, hx, he⟩ := not_subset.mp (hbad F hs hfin)
    refine ⟨(⟨x, hx⟩, m), trivial, fun a ha ↦ ⟨?_, fun k hk hm ↦ he ?_⟩⟩
    · exact Nat.lt_succ_of_le (Finset.le_sup (f := Prod.snd) ha)
    exact mem_sUnion.mpr ⟨_, mem_iUnion₂.mpr ⟨a, ha, mem_image_of_mem _ hk⟩, hm⟩
  obtain ⟨u, _, hu⟩ := exists_seq_of_forall_finset_exists (fun _ ↦ True) R (fun S _ ↦ step S)
  obtain ⟨x, hx⟩ := h fun n ↦ (u n).1
  obtain ⟨W, hw, hm⟩ := StarCover.covered hc x
  have hits := frequently_atTop.mp (mapClusterPt_iff_frequently.mp hx W ((ho W hw).mem_nhds hm))
  obtain ⟨i, _, hi⟩ := hits 0
  obtain ⟨k, hk⟩ := (hf (u i).1).subset (show W ∈ {v ∈ V | (u i).1.val ∈ v} from ⟨hw, hi⟩)
  have hmono : StrictMono fun n ↦ (u n).2 := fun i j hij ↦ (hu _ _ hij).1
  obtain ⟨j, hj, hwj⟩ := hits (max (i + 1) k)
  exact (hu i j (le_of_max_le_left hj)).2 k
    ((le_of_max_le_right hj).trans (hmono.id_le j)) (hk.symm ▸ hwj)

private theorem lift_cover {U V : Set (Set X)} (hr : OpenRefinement U V)
    {E : Set X} (h : ∀ u : ℕ → E, ∃ x, MapClusterPt x atTop (fun n ↦ (u n).val))
    (hp : ∀ x : E, {v ∈ V | x.val ∈ v}.Countable) :
    ∃ F : Set (Set X), F ⊆ U ∧ F.Finite ∧ E ⊆ ⋃₀ F := by
  obtain ⟨F, hf, hn, hs⟩ := finite_cover h hr.isOpen hr.cover hp
  choose f hu he using fun v : F ↦ hr.refines _ (hf v.property)
  have := hn.to_subtype
  refine ⟨range f, range_subset_iff.mpr hu, finite_range _, fun x hx ↦ ?_⟩
  obtain ⟨v, hv, hm⟩ := mem_sUnion.mp (hs hx)
  exact mem_sUnion.mpr ⟨_, mem_range_self (⟨v, hv⟩ : F), he _ hm⟩

/-- A point-countable refinement has a finite subfamily covering the entire dense set. -/
theorem quasiHClosed [hm : MetaLindelofSpace X] (h : CountablyPracompactSpace X) :
    QuasiHClosedSpace X := by
  obtain ⟨D, hd, hp⟩ := h
  refine QuasiHClosedSpace.iff_dense.mpr fun U ho hc ↦ ?_
  obtain ⟨V, hv, he⟩ := hm.refineCover U ho hc
  obtain ⟨F, hf, hn, hs⟩ := lift_cover (hv 0) (E := D)
    (fun u ↦ hp _ (fun n ↦ (u n).property)) (fun _ ↦ he _)
  refine ⟨hn.toFinset, fun v h ↦ hf (hn.mem_toFinset.mp h), hd.mono fun x hx ↦ ?_⟩
  obtain ⟨v, hm, h⟩ := mem_sUnion.mp (hs hx)
  exact mem_iUnion₂.mpr ⟨v, hn.mem_toFinset.mpr hm, h⟩

/-- Countably many stages of finite order supply a countable family covering the dense set. -/
theorem weaklyLindelof [hm : SubmetacompactSpace X] (h : CountablyPracompactSpace X) :
    WeaklyLindelofSpace X := by
  obtain ⟨D, hd, hp⟩ := h
  constructor
  intro U ho hc
  obtain ⟨V, hv, he⟩ := hm.refineCover U ho hc
  let E (n : ℕ) := {x ∈ D | {v ∈ V n | x ∈ v}.Finite}
  choose F hf hn hs using fun n ↦ lift_cover (hv n) (E := E n)
    (fun u ↦ hp _ (fun k ↦ (u k).property.1)) (fun x ↦ x.property.2.countable)
  refine ⟨⋃ n, F n, iUnion_subset hf, countable_iUnion fun n ↦ (hn n).countable,
    hd.mono fun x hx ↦ ?_⟩
  obtain ⟨n, h⟩ := he x
  obtain ⟨v, hm, h⟩ := mem_sUnion.mp (hs n ⟨hx, h⟩)
  exact mem_sUnion.mpr ⟨v, mem_iUnion.mpr ⟨n, hm⟩, h⟩

end CountablyPracompactSpace

namespace AntiUrysohnSpace

variable [AntiUrysohnSpace X]

private theorem dense_selection {U V : Set (Set X)} (h : OpenRefinement U V)
    {b : ClosureCoverSize}
    (hl : ∀ x, ∃ t ∈ 𝓝 x, b.Small {v ∈ V | (v ∩ t).Nonempty}) :
    ∃ A ⊆ U, b.Small A ∧ Dense (⋃₀ A) := by
  rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
  · refine ⟨∅, empty_subset _, ?_, fun x ↦ (he.false x).elim⟩
    cases b
    · exact finite_empty
    exact countable_empty
  obtain ⟨T, ht, hs⟩ := hl x
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp ht
  let F := {v ∈ V | (v ∩ T).Nonempty}
  choose f hf hsub using fun v : F ↦ h.refines _ v.property.1
  have hb : b.Small (range f) := by
    cases b
    · have : Finite F := (show F.Finite from hs).to_subtype
      exact finite_range f
    have : Countable F := (show F.Countable from hs).to_subtype
    exact countable_range f
  refine ⟨range f, range_subset_iff.mpr hf, hb, dense_iff_inter_open.mpr fun Z hz hn ↦ ?_⟩
  obtain ⟨y, hy, hy'⟩ := AntiUrysohnSpace.meet W Z ho ⟨x, hx⟩ hz hn
  obtain ⟨v, hv, hm⟩ := StarCover.covered h.cover y
  obtain ⟨z, hzv, hzw⟩ := mem_closure_iff.mp hy _ (h.isOpen _ hv) hm
  obtain ⟨p, hp, hp'⟩ := mem_closure_iff.mp hy' _ (h.isOpen _ hv) hm
  let i : F := ⟨v, hv, z, hzv, hw hzw⟩
  exact ⟨p, hp', mem_sUnion.mpr ⟨_, mem_range_self i, hsub i hp⟩⟩

/-- A locally finite refinement of a countable cover gives a finite dense subfamily. -/
theorem countablyCompact [CountablyParacompactSpace X] : CountablyCompactSpace X := by
  apply FeeblyCompactSpace.countablyCompact
  refine FeeblyCompactSpace.iff_countable.mpr fun U ho hc ↦ ?_
  obtain ⟨V, hv, he, hl, hr⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range U) (countable_range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x))
  obtain ⟨A, ha, hf, hd⟩ := dense_selection (b := .finite)
    (show OpenRefinement (range U) V from ⟨hv, he, hr⟩) (locallyFinite_subtype_iff.mp hl)
  have := (show A.Finite from hf).to_subtype
  choose f heq using fun v : A ↦ (show ∃ i, U i = v.val from ha v.property)
  obtain ⟨m, hm⟩ := (finite_range f).bddAbove
  refine ⟨m, hd.mono ?_⟩
  intro x hx
  obtain ⟨v, hv, h⟩ := mem_sUnion.mp hx
  exact mem_iUnion₂.mpr ⟨_, hm (mem_range_self (⟨v, hv⟩ : A)), by rw [heq]; exact h⟩

/-- A locally countable refinement gives a countable dense subfamily and hence a subcover. -/
theorem lindelof [hp : ParaLindelofSpace X] : LindelofSpace X := by
  have : WeaklyLindelofSpace X := by
    constructor
    intro U ho hc
    obtain ⟨V, hv, hl⟩ := hp.refineCover U ho hc
    exact dense_selection (b := .countable) (hv 0) hl
  exact StarCover.StarLindelof.lindelof_of_paraLindelof StarCover.StarLindelof.of_weaklyLindelof

end AntiUrysohnSpace

end TopologyByExample
