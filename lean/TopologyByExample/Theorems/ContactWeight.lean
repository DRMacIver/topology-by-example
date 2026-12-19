/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallNetworks
public import Mathlib.Topology.NoetherianSpace
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Topology.Compactness.Paracompact

/-!
# Small bases from hereditary paracompactness

Outside a prescribed open neighbourhood of a point, the points not separable
from it by disjoint open sets form a Noetherian space. In the complement of
that obstruction one can shrink the original neighbourhood. If Noetherian
subspaces are countable, this gives a basis by deleting countable sets from
regular opens.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.HereditarilyParacompactSpace

variable {X : Type*} [TopologicalSpace X]

/-- A Noetherian space in which each singleton is a Gδ is countable. -/
theorem countable_of_gdelta [NoetherianSpace X] (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    Countable X := by
  classical
  by_contra hn
  obtain ⟨S, hs, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := Closeds X))
    {S : Closeds X | ¬ (S : Set X).Countable} ⟨⊤, fun h ↦ hn (countable_univ_iff.mp h)⟩
  change ¬ (S : Set X).Countable at hs
  obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp
    (show (S : Set X) ≠ ∅ from fun he ↦ hs (he.symm ▸ countable_empty))
  obtain ⟨U, hu, he⟩ := (hg x).eq_iInter_nat
  have hx' : x ∈ ⋂ n, U n := he ▸ mem_singleton _
  have hc (n : ℕ) : ((S : Set X) ∩ (U n)ᶜ).Countable := by
    by_contra hc
    apply hmin (S ⊓ ⟨(U n)ᶜ, (hu n).isClosed_compl⟩) hc
    exact lt_of_le_not_ge inf_le_left (fun h ↦ (h hx).2 (mem_iInter.mp hx' n))
  apply hs
  refine ((countable_iUnion hc).insert x).mono fun y hy ↦ ?_
  by_cases h : y = x
  · exact Or.inl h
  have hm : y ∉ ⋂ n, U n := by rw [← he]; exact h
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hm)
  exact Or.inr (mem_iUnion.mpr ⟨n, hy, hn⟩)

variable [HereditarilyParacompactSpace X]

/-- Outside an open neighbourhood of a fixed point, any set of points admitting
no separation from it by disjoint open neighbourhoods is Noetherian. -/
theorem noetherian_of_contact {x : X} {U H : Set X} (hu : IsOpen U) (hx : x ∈ U)
    (hs : H ⊆ Uᶜ) (hc : ∀ y ∈ H, ∀ W : Set X, IsOpen W → x ∈ W → y ∈ closure W) :
    NoetherianSpace H := by
  classical
  apply (noetherianSpace_set_iff H).mpr
  intro A ha
  let T := A ∪ (closure A)ᶜ
  have := HereditarilyParacompactSpace.out T
  have hut : U ⊆ T := (subset_compl_comm.mp
    (closure_minimal (ha.trans hs) hu.isClosed_compl)).trans subset_union_right
  let S : Set T := Subtype.val ⁻¹' closure A
  have hS : IsClosed S := isClosed_closure.preimage continuous_subtypeVal
  have he (y : T) : y ∈ S ↔ y.val ∈ A :=
    ⟨fun h ↦ y.property.resolve_right (fun hn ↦ hn h), fun h ↦ subset_closure h⟩
  apply isCompact_of_finite_subcover
  intro ι O ho hcov
  obtain ⟨V, hv, hV, hl, hr⟩ := precise_refinement_set hS
    (fun i ↦ Subtype.val ⁻¹' O i) (fun i ↦ (ho i).preimage continuous_subtypeVal)
    (fun y hy ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ((he _).mp hy))
      exact mem_iUnion.mpr ⟨i, hi⟩)
  let a : T := ⟨x, hut hx⟩
  obtain ⟨W, hw, hf⟩ := hl a
  obtain ⟨B, hb, heB⟩ := IsInducing.subtypeVal.isOpen_iff.mp
    (isOpen_interior (s := W))
  have hab : a ∈ Subtype.val ⁻¹' B := heB.symm ▸ mem_interior_iff_mem_nhds.mpr hw
  refine ⟨hf.toFinset, fun y hy ↦ ?_⟩
  let b : T := ⟨y, Or.inl hy⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hV ((he b).mpr hy))
  obtain ⟨C, hC, heC⟩ := IsInducing.subtypeVal.isOpen_iff.mp (hv i)
  have hbc : b ∈ Subtype.val ⁻¹' C := heC.symm ▸ hi
  obtain ⟨z, hz, hzu, hzb⟩ := mem_closure_iff.mp
    (hc y (ha hy) _ (hu.inter hb) ⟨hx, hab⟩) C hC hbc
  let c : T := ⟨z, hut hzu⟩
  have hci : c ∈ V i := heC ▸ (show c ∈ Subtype.val ⁻¹' C from hz)
  have hcw : c ∈ interior W := heB ▸ (show c ∈ Subtype.val ⁻¹' B from hzb)
  exact mem_iUnion₂.mpr ⟨i, hf.mem_toFinset.mpr ⟨c, hci, interior_subset hcw⟩, hr i hi⟩

/-- Every open neighbourhood contains an open neighbourhood whose closure
exceeds the original neighbourhood by at most a Noetherian subspace. -/
theorem shrink {x : X} {U : Set X} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ NoetherianSpace (closure V \ U : Set X) := by
  let I := {W : Set X // IsOpen W ∧ x ∈ W}
  let T := U ∪ ⋃ i : I, (closure i.val)ᶜ
  have ht : IsOpen T := hu.union (isOpen_iUnion fun _ ↦ isClosed_closure.isOpen_compl)
  have := HereditarilyParacompactSpace.out T
  let P : Set T := Subtype.val ⁻¹' Uᶜ
  have hp : IsClosed P := hu.isClosed_compl.preimage continuous_subtypeVal
  let a : T := ⟨x, Or.inl hx⟩
  obtain ⟨V, hv, hc, hl, hs⟩ := precise_refinement_set hp
    (fun i : I ↦ Subtype.val ⁻¹' (closure i.val)ᶜ)
    (fun _ ↦ isClosed_closure.isOpen_compl.preimage continuous_subtypeVal)
    (fun y hy ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (y.property.resolve_left hy)
      exact mem_iUnion.mpr ⟨i, hi⟩)
  let W : Set T := (closure (⋃ i, V i))ᶜ
  have hw : a ∈ W := by
    intro h
    rw [hl.closure_iUnion] at h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    obtain ⟨z, hz, hzv⟩ := mem_closure_iff.mp hi (Subtype.val ⁻¹' i.val)
      (i.property.1.preimage continuous_subtypeVal) i.property.2
    exact hs i hzv (subset_closure hz)
  refine ⟨Subtype.val '' W, ht.isOpenMap_subtypeVal _ isClosed_closure.isOpen_compl,
    ⟨a, hw, rfl⟩, noetherian_of_contact hu hx (fun _ h ↦ h.2) ?_⟩
  intro y hy B hb hxb
  by_contra hn
  let b : T := ⟨y, Or.inr (mem_iUnion.mpr ⟨⟨B, hb, hxb⟩, hn⟩)⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show b ∈ P from hy.2))
  obtain ⟨z, ⟨u, hu, rfl⟩, v, hv, he⟩ := mem_closure_iff.mp hy.1 _
    (ht.isOpenMap_subtypeVal _ (hv i)) ⟨b, hi, rfl⟩
  exact hv (subset_closure (mem_iUnion.mpr ⟨i, Subtype.val_injective he ▸ hu⟩))

variable [CountablePiCharacter X]

private theorem product_size {α β : Type*} (ha : #α ≤ 𝔠) (hb : #β ≤ 𝔠) :
    #(α × β) ≤ 𝔠 := by
  rw [mk_prod]
  exact (mul_le_mul' ((Cardinal.lift_le.mpr ha).trans_eq lift_continuum)
    ((Cardinal.lift_le.mpr hb).trans_eq lift_continuum)).trans_eq
    (mul_eq_self aleph0_le_continuum)

/-- When all Noetherian subspaces are countable, the hypotheses that give a small
family of regular open sets give a small basis. -/
theorem weight_of_countable_noetherian
    (hc : ∀ S : Set X, NoetherianSpace S → S.Countable)
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (hsize : #X ≤ 𝔠) : WeightAtMostContinuum X := by
  choose B hb using PiBounds.local_family (X := X)
  let D := (univ : Set X)
  let W (p : (ℕ → D × ℕ) × (ℕ → X) × X) :=
    interior (closure (⋃ n, B (p.1 n).1 (p.1 n).2) \ (range p.2.1 \ {p.2.2}))
  refine ⟨range W, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨p, rfl⟩
    exact isOpen_interior
  · intro x U hx hu
    obtain ⟨V, hv, hxv, hN⟩ := shrink hu hx
    obtain ⟨p, hp, hp'⟩ := PiBounds.thin B hb hccc D V hv ⟨x, hxv, mem_univ _⟩
    obtain ⟨f, hf⟩ := ((hc _ hN).insert x).exists_eq_range (insert_nonempty _ _)
    refine ⟨W (p, f, x), mem_range_self _, interior_maximal ?_ (hv.inter hu) ⟨hxv, hx⟩, ?_⟩
    · intro y hy
      refine ⟨hp' ⟨hy.1, mem_univ _⟩, ?_⟩
      rintro ⟨h, hn⟩
      exact ((show y ∈ insert x (closure V \ U) from hf.symm ▸ h).resolve_left hn).2 hy.2
    · intro y hy
      obtain ⟨h, hn⟩ := interior_subset hy
      by_contra hnu
      apply hn
      exact ⟨hf ▸ (show y ∈ insert x (closure V \ U) from Or.inr ⟨closure_mono hp h, hnu⟩),
        fun he ↦ hnu ((show y = x from he).symm ▸ hx)⟩
  · have hd : #D ≤ 𝔠 := by unfold D; rwa [mk_univ]
    exact product_size (PiBounds.seq_size (product_size hd (mk_nat.trans_le aleph0_le_continuum)))
      (product_size (PiBounds.seq_size hsize) hsize)

/-- Under hereditary paracompactness and countable π-character, the countable chain
condition and continuum cardinality bound give the same weight bound at Gδ points. -/
theorem weight_of_gdelta (hg : ∀ x : X, IsGδ ({x} : Set X))
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (hsize : #X ≤ 𝔠) : WeightAtMostContinuum X := by
  refine weight_of_countable_noetherian (fun S h ↦ countable_coe_iff.mp
    (countable_of_gdelta ?_)) hccc hsize
  intro y
  have he : ({y} : Set S) = Subtype.val ⁻¹' ({y.val} : Set X) :=
    Set.ext fun _ ↦ Subtype.val_injective.eq_iff.symm
  rw [he]
  exact (hg y.val).preimage continuous_subtypeVal

/-- The weight bound also holds with countable dimension and T₀ separation
instead of the hypothesis on singletons. -/
theorem weight_of_countableDimensional [T0Space X] [CountableDimensionalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (hsize : #X ≤ 𝔠) : WeightAtMostContinuum X := by
  apply weight_of_countable_noetherian _ hccc hsize
  intro S h
  have : CountableDimensionalSpace S :=
    PolishSpaces.countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal
  obtain ⟨Z, hcov, hz⟩ := CountableDimensionalSpace.out (X := S)
  apply countable_coe_iff.mp
  rw [← countable_univ_iff, ← hcov]
  refine countable_iUnion fun i ↦ ?_
  have : ZeroDimensionalSpace (Z i) := hz i
  have : Finite (Z i) := NoetherianSpace.finite
  exact Set.to_countable _

end TopologyByExample.HereditarilyParacompactSpace
