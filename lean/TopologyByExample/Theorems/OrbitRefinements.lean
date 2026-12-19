/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Data.Nat.Find

/-!
# Finite cover multiplicity on an open orbit

In a Baire space, a sequence of open refinements attaining finite order at
each point has, on some nonempty open subset of any prescribed nonempty
open set, a stage with constant finite membership. A locally finite refinement
gives this directly. For open homeomorphism orbits we may take that open set
to be the orbit of any specified point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRefinements

/-- Every point has a translate at which some open refinement is locally
finite with all nearby members containing the translate. -/
def Good (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (U : Set (Set X)), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ → ∀ x : X,
    ∃ (e : X ≃ₜ X) (V : Set (Set X)) (W : Set X),
      OpenRefinement U V ∧ IsOpen W ∧ e x ∈ W ∧ {v ∈ V | e x ∈ v}.Finite ∧
        ∀ v ∈ V, (v ∩ W).Nonempty → e x ∈ v

variable {X : Type*} [TopologicalSpace X]

private def bounded (V : Set (Set X)) (m : ℕ) : Set X :=
  {x | ∀ F : Finset (Set X), (∀ v ∈ F, v ∈ V ∧ x ∈ v) → F.card ≤ m}

private theorem closed_bounded {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v) (m : ℕ) :
    IsClosed (bounded V m) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  change ¬∀ F : Finset (Set X), (∀ v ∈ F, v ∈ V ∧ x ∈ v) → F.card ≤ m at hx
  push Not at hx
  obtain ⟨F, hf, ht⟩ := hx
  have hi : IsOpen (⋂ v ∈ F, v) := isOpen_biInter_finset fun v hv ↦ ho _ (hf _ hv).1
  exact mem_of_superset (hi.mem_nhds (mem_iInter₂.mpr fun v hv ↦ (hf v hv).2))
    fun y hy h ↦ ht.not_ge (h F fun v hv ↦ ⟨(hf _ hv).1, mem_iInter₂.mp hy v hv⟩)

omit [TopologicalSpace X] in
private theorem bound_of_finite {V S : Set (Set X)} {x : X} (h : S.Finite)
    (hs : ∀ v ∈ V, x ∈ v → v ∈ S) : x ∈ bounded V h.toFinset.card := by
  intro F hf
  exact Finset.card_le_card fun v hv ↦ h.mem_toFinset.mpr (hs v (hf _ hv).1 (hf _ hv).2)

private theorem good_of_bound {U V : Set (Set X)} {T : Set X} {m : ℕ} (x : X)
    (hv : OpenRefinement U V) (ht : IsOpen T) (hne : T.Nonempty)
    (hb : T ⊆ bounded V m) (horb : ∀ y ∈ T, ∃ e : X ≃ₜ X, e x = y) :
    ∃ (e : X ≃ₜ X) (V : Set (Set X)) (W : Set X),
      OpenRefinement U V ∧ IsOpen W ∧ e x ∈ W ∧ {v ∈ V | e x ∈ v}.Finite ∧
        ∀ v ∈ V, (v ∩ W).Nonempty → e x ∈ v := by
  classical
  let P (k : ℕ) := ∃ y ∈ T, ∃ F : Finset (Set X), F.card = k ∧ ∀ v ∈ F, v ∈ V ∧ y ∈ v
  obtain ⟨a, ha⟩ := hne
  have hp : P 0 := ⟨a, ha, ∅, rfl, by simp⟩
  obtain ⟨y, hy, F, heq, hf⟩ := Nat.findGreatest_spec (Nat.zero_le m) hp
  obtain ⟨e, rfl⟩ := horb y hy
  let W := T ∩ ⋂ v ∈ F, v
  have hw : IsOpen W := ht.inter (isOpen_biInter_finset fun v hv' ↦ hv.isOpen _ (hf _ hv').1)
  have hxy : e x ∈ W := ⟨hy, mem_iInter₂.mpr fun v hv' ↦ (hf _ hv').2⟩
  have hmax : ∀ v ∈ V, (v ∩ W).Nonempty → v ∈ F := by
    rintro v hv' ⟨z, hz, hzt, hzf⟩
    by_contra hn
    have hh : ∀ u ∈ insert v F, u ∈ V ∧ z ∈ u := by
      intro u hu
      rcases Finset.mem_insert.mp hu with rfl | h
      · exact ⟨hv', hz⟩
      · exact ⟨(hf _ h).1, mem_iInter₂.mp hzf _ h⟩
    have hl := Nat.le_findGreatest (hb hzt _ hh)
      (show P (insert v F).card from ⟨z, hzt, _, rfl, hh⟩)
    rw [Finset.card_insert_of_notMem hn, heq] at hl
    exact Nat.not_succ_le_self _ hl
  exact ⟨e, V, W, hv, hw, hxy,
    F.finite_toSet.subset fun v h ↦ hmax v h.1 ⟨_, h.2, hxy⟩,
    fun v hv' h ↦ (hf _ (hmax v hv' h)).2⟩

/-- A Baire argument gives bounded multiplicity on part of the orbit. -/
theorem good_of_baire [OpenOrbitsSpace X] [BaireSpace X] [SubmetacompactSpace X] :
    Good X := by
  intro U hu hcov x
  obtain ⟨V, hv, hf⟩ := (inferInstance : SubmetacompactSpace X).refineCover U hu hcov
  let K (i : ℕ × ℕ) := bounded (V i.1) i.2
  have hc : ∀ i, IsClosed (K i) := fun i ↦ closed_bounded (hv i.1).isOpen i.2
  have hall : ⋃ i, K i = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨n, hn⟩ := hf y
    exact mem_iUnion.mpr ⟨(n, hn.toFinset.card), bound_of_finite hn fun v h hy ↦ ⟨h, hy⟩⟩
  have ho := OpenOrbitsSpace.out x
  obtain ⟨z, hz, h⟩ := (dense_iUnion_interior_of_closed hc hall).inter_open_nonempty _
    ho ⟨x, Homeomorph.refl X, rfl⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp h
  exact good_of_bound x (hv i.1) (ho.inter isOpen_interior) ⟨z, hz, hi⟩
    (inter_subset_right.trans (interior_subset (s := K i))) fun _ h ↦ h.1

/-- Local finiteness supplies a multiplicity bound without a category assumption. -/
theorem good_of_paracompact [OpenOrbitsSpace X] [ParacompactSpace X] :
    Good X := by
  intro U hu hcov x
  obtain ⟨ι, V, hv, hfull, hloc, hsub⟩ := ParacompactSpace.locallyFinite_refinement U
    (fun u ↦ (u : Set X)) (fun u ↦ hu u u.property) (by
      rw [← sUnion_range, Subtype.range_coe, hcov])
  have href : OpenRefinement U (range V) := by
    refine ⟨?_, by rwa [sUnion_range], ?_⟩
    · rintro _ ⟨i, rfl⟩
      exact hv i
    · rintro _ ⟨i, rfl⟩
      obtain ⟨u, h⟩ := hsub i
      exact ⟨u, u.property, h⟩
  obtain ⟨t, ht, hfin⟩ := hloc x
  have ho := OpenOrbitsSpace.out x
  refine good_of_bound (m := (hfin.image V).toFinset.card) x href
    (ho.inter isOpen_interior) ⟨x, ⟨Homeomorph.refl X, rfl⟩,
      mem_interior_iff_mem_nhds.mpr ht⟩ ?_ fun _ h ↦ h.1
  intro y hy
  apply bound_of_finite (hfin.image V)
  rintro _ ⟨i, rfl⟩ hi
  exact ⟨i, ⟨y, hi, interior_subset hy.2⟩, rfl⟩

end TopologyByExample.OrbitRefinements
