/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SpecializationContractions

/-!
# `TopologyByExample.Theorems.FiniteDimensionalSobriety`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.HyperconnectedDimension
section _Consolidated_001

/-!
# Covering dimension of hyperconnected T₁ spaces

An irredundant finite open cover of a hyperconnected space keeps its full
multiplicity after shrinking. The T₁ axiom supplies arbitrarily large such
covers whenever the space is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A finite-dimensional hyperconnected T₁ space is finite. -/
theorem finite_of_preirreducible_t1_finiteDimensional [PreirreducibleSpace X] [T1Space X]
    [FiniteDimensionalSpace X] : Finite X := by
  classical
  by_contra! h
  obtain ⟨n, hd⟩ := FiniteDimensionalSpace.out (X := X)
  let e : Fin (n + 2) ↪ X := Fin.valEmbedding.trans (Infinite.natEmbedding X)
  let U := fun i ↦ (e '' ({i}ᶜ : Set (Fin (n + 2))))ᶜ
  have hU (i) : IsOpen (U i) := ((toFinite _).image e).isClosed.isOpen_compl
  have hm (i) : e i ∈ U i := by simp [U]
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range e
    · obtain ⟨i, rfl⟩ := hx
      exact mem_iUnion.mpr ⟨i, hm i⟩
    · exact mem_iUnion.mpr ⟨0, fun ⟨i, _, hi⟩ ↦ hx ⟨i, hi⟩⟩
  obtain ⟨V, ho, hs, hv, hord⟩ := hd _ U hU hc
  have hn (i) : (V i).Nonempty := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (e i) : e i ∈ ⋃ j, V j)
    have : i = j := by
      by_contra hne
      exact hs j hj ⟨i, hne, rfl⟩
    exact ⟨e i, this.symm ▸ hj⟩
  have hi (s : Finset (Fin (n + 2))) : (⋂ i ∈ s, V i).Nonempty := by
    induction s using Finset.induction_on with
    | empty => simp
    | @insert i s _ ih =>
      rw [Finset.set_biInter_insert]
      exact nonempty_preirreducible_inter (ho i)
        (isOpen_biInter_finset fun j _ ↦ ho j) (hn i) ih
  obtain ⟨x, hx⟩ := hi Finset.univ
  have hall : {i | x ∈ V i} = univ :=
    eq_univ_of_forall fun i ↦ mem_iInter₂.mp hx i (Finset.mem_univ i)
  have hbound := hord x
  rw [hall, ncard_univ, Nat.card_fin] at hbound
  omega

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.FiniteDimensionalSobriety
section _Consolidated_002

/-!
# Dimension and irreducible subsets

Closed irreducible subspaces of a finite-dimensional T₁ space are singletons.
For a Baire hyperconnected space a countable cover by zero-dimensional pieces
forces a dense zero-dimensional subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Finite-dimensional T₁ spaces are sober. -/
theorem soberSpace_of_t1_finiteDimensional [T1Space X] [FiniteDimensionalSpace X] :
    SoberSpace X where
  toT0Space := inferInstance
  toQuasiSober := by
    refine ⟨fun {S} hi hc ↦ ?_⟩
    have : FiniteDimensionalSpace S :=
      PolishSpaces.finiteDimensionalSpace_of_isClosedEmbedding hc.isClosedEmbedding_subtypeVal
    have : PreirreducibleSpace S := isPreirreducible_iff_preirreducibleSpace.mp hi.2
    have : Finite S := finite_of_preirreducible_t1_finiteDimensional
    have hs : S.Subsingleton :=
      DiscreteTopology.isDiscrete.subsingleton_of_isPreirreducible hi.2
    obtain ⟨x,hx⟩ := hi.1
    exact ⟨x,isGenericPoint_def.mpr (isClosed_singleton.closure_eq.trans
      (hs.eq_singleton_of_mem hx).symm)⟩

/-- A countable cover by zero-dimensional subspaces of a nonempty Baire
hyperconnected space has a member containing a dense singleton. -/
theorem exists_dense_singleton_of_baire_preirreducible_countableDimensional
    [Nonempty X] [BaireSpace X] [PreirreducibleSpace X]
    [CountableDimensionalSpace X] : ∃ x : X, Dense ({x} : Set X) := by
  obtain ⟨A,hc,ha⟩ := CountableDimensionalSpace.out (X := X)
  have hu : ⋃ n, closure (A n) = univ := eq_univ_of_forall fun x ↦
    (iUnion_mono (fun n ↦ subset_closure (s := A n))) (hc.symm ▸ mem_univ x : x ∈ ⋃ n, A n)
  obtain ⟨n,hn⟩ := nonempty_interior_of_iUnion_of_closed (fun n ↦ isClosed_closure) hu
  have hd : Dense (A n) := by
    rw [← dense_closure]
    exact (isOpen_interior.dense hn).mono interior_subset
  have hi : IsPreirreducible (A n) :=
    isPreirreducible_iff_closure.mp (hd.closure_eq.symm ▸
      PreirreducibleSpace.isPreirreducible_univ)
  have : ZeroDimensionalSpace (A n) := ha n
  have : PreirreducibleSpace (A n) := isPreirreducible_iff_preirreducibleSpace.mp hi
  obtain ⟨x,hx⟩ := hd.nonempty
  refine ⟨x,dense_iff_inter_open.mpr fun U hu hn ↦ ?_⟩
  obtain ⟨y,hy,hy'⟩ := dense_iff_inter_open.mp hd U hu hn
  obtain ⟨C,hc,hyc,hsub⟩ := exists_isClopen_mem_of_isOpen
    (hu.preimage (continuous_subtypeVal (p := fun z ↦ z ∈ A n)))
    (show (⟨y,hy'⟩ : A n) ∈ Subtype.val ⁻¹' U from hy)
  exact ⟨x,hsub (show (⟨x,hx⟩ : A n) ∈ C by rw [hc.eq_univ ⟨_,hyc⟩]; trivial),rfl⟩

variable [BaireSpace X] [PreirreducibleSpace X] [CountableDimensionalSpace X]

/-- A dense singleton, or the empty set in the empty space, gives separability. -/
theorem separable_of_baire_preirreducible_countableDimensional : SeparableSpace X := by
  rcases isEmpty_or_nonempty X with h|h
  · infer_instance
  obtain ⟨x,hx⟩ := exists_dense_singleton_of_baire_preirreducible_countableDimensional (X := X)
  exact ⟨_,countable_singleton x,hx⟩

/-- A dense singleton gives a contraction. -/
theorem contractible_of_baire_preirreducible_countableDimensional [Nonempty X] :
    ContractibleSpace X := by
  obtain ⟨x,hx⟩ := exists_dense_singleton_of_baire_preirreducible_countableDimensional (X := X)
  exact SpecializationContractions.contractible_of_extremum x
    (.inr fun y ↦ specializes_iff_mem_closure.mpr (hx y))

/-- In the T₀ case the dense point is unique, hence fixed. -/
theorem homeomorphismFixedPoint_of_baire_preirreducible_t0_countableDimensional
    [Nonempty X] [T0Space X] : HomeomorphismFixedPointProperty X where
  out f := by
    obtain ⟨x,hx⟩ := exists_dense_singleton_of_baire_preirreducible_countableDimensional (X := X)
    refine ⟨x,SpecLE.antisymm (hx _) ?_⟩
    have he := (specializes_iff_mem_closure.mpr (hx (f.symm x))).map f.continuous
    rw [f.apply_symm_apply] at he
    exact specializes_iff_mem_closure.mp he

/-- A locally closed dense singleton is open. -/
theorem isolated_of_baire_preirreducible_td_countableDimensional
    [Nonempty X] [TDSpace X] : HasIsolatedPoint X := by
  obtain ⟨x,hx⟩ := exists_dense_singleton_of_baire_preirreducible_countableDimensional (X := X)
  obtain ⟨U,V,hu,hv,he⟩ := TDSpace.isLocallyClosed_singleton x
  have hv' : V = univ := eq_univ_of_forall fun y ↦
    closure_minimal (show {x} ⊆ V from he.symm ▸ inter_subset_right) hv (hx y)
  exact ⟨x,by rw [he,hv',inter_univ]; exact hu⟩

/-- A Baire hyperconnected countable-dimensional T₁ space has at most one point. -/
theorem subsingleton_of_baire_preirreducible_t1_countableDimensional
    [T1Space X] : Subsingleton X := by
  rcases isEmpty_or_nonempty X with h|h
  · infer_instance
  obtain ⟨x,hx⟩ := exists_dense_singleton_of_baire_preirreducible_countableDimensional
    (X := X)
  have he : ({x} : Set X) = univ := isClosed_singleton.closure_eq.symm.trans hx.closure_eq
  exact subsingleton_univ_iff.mp (he ▸ subsingleton_singleton)

end TopologyByExample

end
end _Consolidated_002
