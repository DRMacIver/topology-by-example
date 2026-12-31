/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.Spaces.BingPart02
import TopologyByExample.OpenProblems.Resolved.Opit2Ch57To70
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.Theorems.TinyBundle014

/-!
# Point-finite covers in Bing's Example G

In the full space every point-finite open cover has a disjoint open
refinement. In its closed subspace studied by Michael even hereditary
metacompactness and dimension zero coexist with failure of property C.
This gives negative answers to TBE-OP-4049 and TBE-OP-4767.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.BingCovers

open Set Topology BingExampleG QagtPartQ1 Solutions

/-- True singleton coordinates restrict to a point-finite neighbourhood
assignment on the principal points of every subspace. -/
public theorem hereditarily_metacompact (S : Set Michael) : MetacompactSpace S := by
  classical
  have choose_open (x : S) :
      ∃ O : Set S, IsOpen O ∧ x ∈ O ∧
        ∀ y ∈ O, x = y ∨ ∃ r : ℝ, x.val = mPoint r ∧ ({r} : Coord) ∈ y.val.val.support := by
    let e (y : S) := y.val.val
    have he : Continuous e := continuous_subtypeVal.comp continuous_subtypeVal
    by_cases hx : e x ∈ range point
    · obtain ⟨r, hr⟩ := hx
      have hx' : x.val = mPoint r := Subtype.ext hr.symm
      refine ⟨e ⁻¹' yes {r}, (isClopen_yes _).isOpen.preimage he, ?_,
        fun y hy ↦ .inr ⟨r, hx', hy⟩⟩
      exact show e x ∈ yes {r} by rw [← hr]; exact rfl
    refine ⟨e ⁻¹' {e x}, (isOpen_singleton_of_not_principal hx).preimage he, rfl, ?_⟩
    exact fun y hy ↦ .inl (Subtype.ext (Subtype.ext (show e y = e x from hy).symm))
  choose O ho hm hs using choose_open
  apply metacompactSpace_of_closed_image_of_pointFinite_neighbourhoods id
    (fun _ h ↦ by simpa using h) Function.surjective_id O ho hm
  intro y
  have hfin := ((finite_true_singletons y.val).image mPoint).preimage
    (Subtype.val_injective (p := fun x ↦ x ∈ S)).injOn
  apply (hfin.insert y).subset
  intro x hx
  rcases hs x y hx with rfl | ⟨r, hr, hy⟩
  · exact mem_insert _ _
  exact mem_insert_of_mem _ ⟨r, hy, hr.symm⟩

/-- TBE-OP-4049. The dimension and non-C results for Michael's space are from
Lucas Wiman's solution of TBE-OP-2915, and the argument follows the solution of TBE-OP-4051. -/
public theorem op4049 : ¬ FedorchukHereditarilyMetacompactCountableDimIsCSpace := by
  intro h
  have hd : IsCountableDimCovering Michael := by
    refine ⟨fun _ ↦ univ, eq_univ_of_forall fun _ ↦ mem_iUnion.mpr ⟨0, trivial⟩,
      fun _ ↦ ⟨inferInstance, 0, ?_⟩⟩
    exact TbeOp1242.coveringDimLe_of_homeomorph (Homeomorph.Set.univ Michael).symm
      TbeOp2915.michael_dim_zero
  have hC := h Michael inferInstance hereditarily_metacompact hd
  exact TbeOp2915.michael_not_c fun U ho ↦ not_not.mpr (hC U ho)

/-- Point-finiteness allows only countably many members meeting the
principal points in the full space. -/
private theorem countable_principal {U : Set (Set Space)} (ho : ∀ u ∈ U, IsOpen u)
    (hf : ∀ x : Space, {u ∈ U | x ∈ u}.Finite) :
    {u ∈ U | ∃ r, point r ∈ u}.Countable := by
  let P := {u ∈ U | ∃ r, point r ∈ u}
  choose r hr using fun u : P ↦ u.property.2
  choose F _ hsub using fun u : P ↦ (nhds_point (r u)).mem_iff.mp
    ((ho _ u.property.1).mem_nhds (hr u))
  have bound (k : ℕ) : {u : P | (F u).card = k}.Finite := by
    by_contra hn
    obtain ⟨A, hA⟩ := compatible_of_bounded (fun u ↦ (point (r u)).support)
      k hn F (fun _ h ↦ le_of_eq h)
    apply hA
    apply ((hf ⟨A⟩).preimage Subtype.val_injective.injOn).subset
    exact fun u hu ↦ ⟨u.property.1, hsub u hu.2⟩
  apply countable_coe_iff.mp
  apply countable_univ_iff.mp
  exact (countable_iUnion fun k ↦ (bound k).countable).mono fun u _ ↦
    mem_iUnion.mpr ⟨(F u).card, rfl⟩

/-- The first true coordinate of a countable list partitions an open
neighbourhood of the principal points. -/
private theorem disjoint_cover {U : Set (Set Space)} (ho : ∀ u ∈ U, IsOpen u)
    (hc : ⋃₀ U = univ) (hf : ∀ x : Space, {u ∈ U | x ∈ u}.Finite) :
    ∃ V : Set (Set Space), (∀ v ∈ V, IsOpen v ∧ ∃ u ∈ U, v ⊆ u) ∧
      V.PairwiseDisjoint id ∧ ⋃₀ V = univ := by
  classical
  let P := {u ∈ U | ∃ r, point r ∈ u}
  have : Countable P := (countable_principal ho hf).to_subtype
  obtain ⟨c, hc'⟩ := Countable.exists_injective_nat P
  have pick (r : ℝ) : ∃ u : P, point r ∈ u.val := by
    obtain ⟨u, hu, hr⟩ := mem_sUnion.mp (hc.ge (mem_univ (point r)))
    exact ⟨⟨u, hu, r, hr⟩, hr⟩
  choose a ha using pick
  let L (i : ℕ) : Coord := {r | c (a r) = i}
  let D (u : P) := (u.val ∩ yes (L (c u))) \ ⋃ i ∈ Finset.range (c u), yes (L i)
  have sel (r : ℝ) : point r ∈ D (a r) := by
    refine ⟨⟨ha r, rfl⟩, ?_⟩
    intro h
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp h
    exact (Finset.mem_range.mp hi).ne (show c (a r) = i from h).symm
  have unique {u v : P} {x : Space} (hu : x ∈ D u) (hv : x ∈ D v) : u = v := by
    have le {u v : P} (h : x ∈ D u) (k : x ∈ D v) : c v ≤ c u :=
      le_of_not_gt fun hlt ↦ k.2 (mem_iUnion₂.mpr ⟨_, Finset.mem_range.mpr hlt, h.1.2⟩)
    exact hc' (le_antisymm (le hv hu) (le hu hv))
  let B := (⋃ u, D u)ᶜ
  refine ⟨range D ∪ (fun x ↦ {x}) '' B, ?_, ?_, eq_univ_of_forall ?_⟩
  · rintro _ (⟨u, rfl⟩ | ⟨x, hx, rfl⟩)
    · exact ⟨((ho _ u.property.1).inter (isClopen_yes _).isOpen).sdiff
        ((Finset.range (c u)).finite_toSet.isClosed_biUnion fun _ _ ↦
          (isClopen_yes _).isClosed), u, u.property.1, fun _ h ↦ h.1.1⟩
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hc.ge (mem_univ x))
    refine ⟨isOpen_singleton_of_not_principal ?_, u, hu, singleton_subset_iff.mpr hxu⟩
    rintro ⟨r, rfl⟩
    exact hx (mem_iUnion.mpr ⟨_, sel r⟩)
  · intro v hv w hw hne
    apply disjoint_left.mpr
    intro x hx hy
    apply hne
    have identify (u : Set Space) (hu : u ∈ range D ∪ (fun x ↦ {x}) '' B)
        (hxu : x ∈ u) : (∀ a, x ∈ D a → u = D a) ∧ (x ∈ B → u = {x}) := by
      rcases hu with ⟨a, rfl⟩ | ⟨z, hz, rfl⟩
      · exact ⟨fun _ h ↦ congrArg D (unique hxu h),
          fun h ↦ (h (mem_iUnion.mpr ⟨_, hxu⟩)).elim⟩
      obtain rfl : x = z := hxu
      exact ⟨fun i hi ↦ (hz (mem_iUnion.mpr ⟨i, hi⟩)).elim, fun _ ↦ rfl⟩
    by_cases h : x ∈ ⋃ a, D a
    · obtain ⟨a, ha⟩ := mem_iUnion.mp h
      exact ((identify v hv hx).1 a ha).trans ((identify w hw hy).1 a ha).symm
    exact ((identify v hv hx).2 h).trans ((identify w hw hy).2 h).symm
  intro x
  by_cases h : x ∈ ⋃ a, D a
  · obtain ⟨a, ha⟩ := mem_iUnion.mp h
    exact mem_sUnion.mpr ⟨_, .inl (mem_range_self a), ha⟩
  exact mem_sUnion.mpr ⟨{x}, .inr ⟨x, h, rfl⟩, rfl⟩

/-- The full space satisfies the selection property even with each
inning covering all points on its own. -/
public theorem pf : IsPfCSpace Space := by
  refine ⟨inferInstance, inferInstance, fun U h ↦ ?_⟩
  choose V hv hd hc using fun n ↦ disjoint_cover (h n).1 (h n).2.1 (h n).2.2
  refine ⟨V, fun n ↦ ⟨hv n, hd n⟩, eq_univ_of_forall fun x ↦ ?_⟩
  exact mem_iUnion.mpr ⟨0, (hc 0).ge (mem_univ x)⟩

private theorem c_of_pf {X : Type} [TopologicalSpace X] [MetacompactSpace X]
    (h : IsPfCSpace X) : Opit2Ch57To70.IsCSpace X := by
  intro U ho
  choose V hv hc hf hs using fun n ↦
    MetacompactSpace.pointFinite_refinement (U n) (ho n).1 (ho n).2
  have ht (n : ℕ) (x : X) : {v ∈ V n | x ∈ v}.Finite := by
    apply ((hf n x).image Subtype.val).subset
    exact fun v h ↦ ⟨⟨v, h.1⟩, h.2, rfl⟩
  obtain ⟨W, hw, he⟩ := h.2.2 V fun n ↦ ⟨hv n, hc n, ht n⟩
  apply not_not.mpr
  refine ⟨W, fun n ↦ ⟨?_, (hw n).2⟩, he⟩
  intro w h
  obtain ⟨hwo, v, hv', hwv⟩ := (hw n).1 w h
  obtain ⟨u, hu, hvu⟩ := hs n v hv'
  exact ⟨hwo, u, hu, hwv.trans hvu⟩

/-- TBE-OP-4767. The pf-C property fails on the closed Michael subspace. -/
public theorem op4767 : ¬ FedorchukClosedSubspaceOfPfCSpace := by
  intro h
  exact TbeOp2915.michael_not_c (c_of_pf (h Space _ pf isClosed_michael))

end TopologyByExample.OpenProblems.Resolved.BingCovers
