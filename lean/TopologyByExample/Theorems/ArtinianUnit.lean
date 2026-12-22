/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianContractions
public import TopologyByExample.Theorems.ArtinianIdeals
public import TopologyByExample.Theorems.ArtinianHomotopy
import TopologyByExample.Operators.Product
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.TriageBatch4Theorems
import Mathlib.Order.Preorder.Finite
import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Tactic.TypeStar

/-!
# Homotopy units and finite ultraconnected covers

In a path connected H-space covered by finitely many ultraconnected open
sets, some map homotopic to the identity takes values in a single member.
Choose a minimal subfamily supporting such a map. Translations induce
permutations of this family, forcing a locally constant choice of target.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology ContinuousMap

namespace TopologyByExample

namespace UnitCover

variable {ι X : Type*} [Finite ι] [TopologicalSpace X]

private theorem unique_choice (r : ι → ι → Prop) (hr : ∀ i, ∃ j, r i j)
    (hs : ∀ σ : ι → ι, (∀ i, r i (σ i)) → Function.Surjective σ) :
    ∃ σ : ι → ι, ∀ i j, r i j → σ i = j := by
  classical
  choose σ hσ using hr
  refine ⟨σ, fun i j hij ↦ ?_⟩
  obtain ⟨k, hk⟩ := hs σ hσ j
  by_cases he : k = i
  · exact he ▸ hk
  let τ := Function.update σ i j
  have hτ (a) : r a (τ a) := by
    by_cases h : a = i
    · simpa only [h, τ, Function.update_self] using hij
    simpa only [τ, Function.update_of_ne h] using hσ a
  have hi := Finite.injective_iff_surjective.mpr (hs τ hτ)
  exact (he (hi (by simp only [τ, Function.update_of_ne he, hk, Function.update_self]))).elim

/-- A path connected H-space with a finite cover by nonempty ultraconnected
open sets is homotopy dominated by one member of the cover. -/
theorem dominated [PathConnectedSpace X] [h : AdmitsHSpaceStructure X] (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) (hn : ∀ i, (U i).Nonempty)
    (hu : ∀ i, UltraconnectedSpace (U i)) :
    ∃ (j : ι) (g : C(X, U j)), ((⟨Subtype.val, continuous_subtypeVal⟩ : C(U j, X)).comp g).Homotopic
      (ContinuousMap.id X) := by
  classical
  obtain ⟨m⟩ := h.out
  let L (x : X) := m.hmul.comp ((const X x).prodMk (ContinuousMap.id X))
  let R (y : X) := m.hmul.comp ((ContinuousMap.id X).prodMk (const X y))
  have hunit (x : X) : (const X x).Homotopic (const X m.e) :=
    homotopic_const_iff.mpr (PathConnectedSpace.joined x m.e)
  have hL (x : X) : (L x).Homotopic (ContinuousMap.id X) :=
    ((Homotopic.refl m.hmul).comp ((hunit x).prodMk (.refl _))).trans ⟨m.eHmul.toHomotopy⟩
  have hR (y : X) : (R y).Homotopic (ContinuousMap.id X) :=
    ((Homotopic.refl m.hmul).comp ((Homotopic.refl _).prodMk (hunit y))).trans ⟨m.hmulE.toHomotopy⟩
  let P := {s : Set ι | ∃ f : C(X, X), f.Homotopic (ContinuousMap.id X) ∧
    ∀ x, ∃ i ∈ s, f x ∈ U i}
  have hp : univ ∈ P :=
    ⟨_, Homotopic.refl _, fun x ↦ (hc x).imp fun i hi ↦ ⟨mem_univ i, hi⟩⟩
  obtain ⟨S, ⟨f, hf, hS⟩, hmin⟩ := (toFinite P).exists_minimal ⟨_, hp⟩
  let r (x : X) (i j : S) := ∀ y ∈ U i, f (m.hmul (x, y)) ∈ U j
  have prod (k : ι) (i : S) : ∃ j : S, ∀ x ∈ U k, r x i j := by
    let g : U k × U i → X := fun z ↦ f (m.hmul (z.1, z.2))
    have hg : Continuous g := f.continuous.comp (m.hmul.continuous.comp
      ((continuous_subtypeVal.comp continuous_fst).prodMk
        (continuous_subtypeVal.comp continuous_snd)))
    have := (hn k).to_subtype
    have := (hn i).to_subtype
    have := hu k
    have := hu i
    have : UltraconnectedSpace (range g) :=
      ultraconnectedSpace_of_surjective (Set.rangeFactorization_surjective (f := g))
        (hg.subtype_mk _)
    obtain ⟨j, hj⟩ := ArtinianSpace.subset_of_finite_cover (range_nonempty g)
      (fun j : S ↦ ho j) (by
        rintro _ ⟨z, rfl⟩
        obtain ⟨j, hjs, hj⟩ := hS (m.hmul (z.1, z.2))
        exact ⟨⟨j, hjs⟩, hj⟩)
    exact ⟨j, fun x hx y hy ↦ hj ⟨(⟨x, hx⟩, ⟨y, hy⟩), rfl⟩⟩
  have surj (x : X) (σ : S → S) (hσ : ∀ i, r x i (σ i)) : Function.Surjective σ := by
    have hp' : (Subtype.val '' range σ) ∈ P := by
      refine ⟨f.comp ((L x).comp f), ?_, fun y ↦ ?_⟩
      · simpa only [id_comp] using hf.comp ((hL x).comp hf)
      obtain ⟨i, hi, hy⟩ := hS y
      let a : S := ⟨i, hi⟩
      exact ⟨σ a, ⟨σ a, mem_range_self a, rfl⟩, hσ a _ hy⟩
    have hsub : Subtype.val '' range σ ⊆ S := by
      rintro _ ⟨j, _, rfl⟩
      exact j.property
    intro j
    obtain ⟨_, ⟨i, rfl⟩, hij⟩ := hmin hp' hsub j.property
    exact ⟨i, Subtype.ext hij⟩
  choose σ hσ using fun x ↦ unique_choice (r x) (fun i ↦ by
    obtain ⟨k, hk⟩ := hc x
    obtain ⟨j, hj⟩ := prod k i
    exact ⟨j, hj x hk⟩) (surj x)
  obtain ⟨a, ha, -⟩ := hS m.e
  let i : S := ⟨a, ha⟩
  have hloc : IsLocallyConstant (fun x ↦ σ x i) := by
    apply (IsLocallyConstant.iff_eventually_eq _).mpr
    intro x
    obtain ⟨k, hk⟩ := hc x
    obtain ⟨j, hj⟩ := prod k i
    exact Filter.eventually_of_mem ((ho k).mem_nhds hk)
      fun z hz ↦ (hσ z i j (hj z hz)).trans (hσ x i j (hj x hk)).symm
  obtain ⟨y, hy⟩ := hn i
  have hmem (x : X) : f (R y x) ∈ U (σ m.e i) := by
    obtain ⟨k, hk⟩ := hc x
    obtain ⟨j, hj⟩ := prod k i
    have he : σ m.e i = j := (hloc.apply_eq_of_preconnectedSpace m.e x).trans
      (hσ x i j (hj x hk))
    rw [he]
    exact hj x hk y hy
  refine ⟨σ m.e i, ⟨_, (f.continuous.comp (R y).continuous).subtype_mk hmem⟩, ?_⟩
  exact hf.comp (hR y)

/-- Members of a finite incomparable open cover by nonempty ultraconnected
subspaces inherit the Lindelöf property from the ambient space. -/
theorem lindelof [LindelofSpace X] (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) (hn : ∀ i, (U i).Nonempty)
    (hu : ∀ i, UltraconnectedSpace (U i)) (ha : ∀ i j, U i ⊆ U j → i = j)
    (i : ι) : LindelofSpace (U i) := by
  classical
  have := hu i
  let B := (⋃ j : {j // i ≠ j}, U j)ᶜ
  have hb : IsClosed B := (isOpen_iUnion fun j : {j // i ≠ j} ↦ ho j).isClosed_compl
  have hbi : B ⊆ U i := by
    intro x hx
    obtain ⟨j, hj⟩ := hc x
    by_cases he : i = j
    · exact he.symm ▸ hj
    exact (hx (mem_iUnion.mpr ⟨⟨j, he⟩, hj⟩)).elim
  have hbn : B.Nonempty := by
    by_contra hem
    obtain ⟨j, hj⟩ := ArtinianSpace.subset_of_finite_cover (hn i)
      (fun j : {j // i ≠ j} ↦ ho j) (fun x _ ↦ mem_iUnion.mp (by
        by_contra h
        exact hem ⟨x, h⟩))
    exact j.property (ha _ _ hj)
  obtain ⟨p, hp⟩ := hbn
  apply isLindelof_iff_lindelofSpace.mp
  apply isLindelof_of_countable_subcover
  intro κ V hv hcov
  obtain ⟨s, hs, hs'⟩ := hb.isLindelof.elim_countable_subcover V hv (hbi.trans hcov)
  refine ⟨s, hs, fun x hx ↦ ?_⟩
  obtain ⟨z, hz, hpz⟩ := UltraconnectedSpace.exists_specializes
    (⟨x, hx⟩ : U i) ⟨p, hbi hp⟩
  have hzb : z.val ∈ B := ((subtype_specializes_iff _ _).mp hpz).mem_closed hb hp
  exact ((subtype_specializes_iff _ _).mp hz).mem_open
    (isOpen_biUnion fun j _ ↦ hv j) (hs' hzb)

end UnitCover

namespace ArtinianSpace

variable {X : Type*} [TopologicalSpace X] [ArtinianSpace X] [PreconnectedSpace X]
    [h : AdmitsHSpaceStructure X]

/-- Every connected Artinian H-space is weakly contractible. -/
theorem weak_of_unit : LocalHomotopy.WeakContractible X := by
  have : Nonempty X := ⟨h.out.some.e⟩
  have : ConnectedSpace X := ⟨inferInstance⟩
  have := alexandrov (X := X)
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨m, U, ho, hc, hn, hu, -⟩ := irredundant_cover (X := X)
  obtain ⟨j, g, hg⟩ := UnitCover.dominated U ho hc hn hu
  have := hu j
  have := (hn j).to_subtype
  have := alexandrov_pSpace (X := X)
  let i : C(U j, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  refine ⟨inferInstance, fun n p ↦ ?_⟩
  obtain ⟨x, hx⟩ := (PSpace.nullhomotopic_of_ultraconnected (g.comp p)).comp_right i
  exact ⟨x, (hg.symm.comp (.refl p)).trans hx⟩

/-- Every connected Lindelöf Artinian H-space is contractible. -/
theorem contractible_of_unit [LindelofSpace X] : ContractibleSpace X := by
  have : Nonempty X := ⟨h.out.some.e⟩
  have : ConnectedSpace X := ⟨inferInstance⟩
  have := alexandrov (X := X)
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨m, U, ho, hc, hn, hu, ha⟩ := irredundant_cover (X := X)
  obtain ⟨j, g, hg⟩ := UnitCover.dominated U ho hc hn hu
  have := hu j
  have := UnitCover.lindelof U ho hc hn hu ha j
  let i : C(U j, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let y := g h.out.some.e
  have hh : (ContinuousMap.id (U j)).Nullhomotopic :=
    ⟨y, (PointedContractions.of_lindelof_ultraconnected y).homotopic⟩
  obtain ⟨x, hx⟩ := (hh.comp_left g).comp_right i
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨x, hg.symm.trans hx⟩

end ArtinianSpace

end TopologyByExample
