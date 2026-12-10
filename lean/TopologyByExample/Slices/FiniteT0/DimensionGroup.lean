/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.FreeGroup.CyclicallyReduced
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.FinitePosetDimension

/-!
# Fundamental groups and covering dimension in finite spaces

The principal open sets of the minimal points form a cover by contractible sets.
In covering dimension at most one, no point belongs to three members of this cover.
The double-overlap comparison identifies its fundamental groups with those of the
multigraph of pairwise intersections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.FinitePoset

universe u

/-- A space is contractible if every point specializes to a common point.
The homotopy is the identity until the final time. -/
theorem contractibleSpace_of_forall_specializes {X : Type u} [TopologicalSpace X] (a : X)
    (h : ∀ x, x ⤳ a) : ContractibleSpace X := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hS : IsClosed S := isClosed_singleton.preimage continuous_fst
  refine (contractible_iff_id_nullhomotopic X).mpr ⟨a, ⟨{
    toFun := S.piecewise (fun _ ↦ a) Prod.snd
    continuous_toFun := hS.continuous_piecewise_of_specializes continuous_const
      continuous_snd (fun x ↦ h x.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise] }⟩⟩

/-- Every principal upper set in an upper set topology is contractible. -/
theorem contractibleSpace_Ici {X : Type u} [Preorder X] [TopologicalSpace X]
    [Topology.IsUpperSet X] (a : X) : ContractibleSpace (Ici a) := by
  refine contractibleSpace_of_forall_specializes ⟨a, le_rfl⟩ (fun x ↦ ?_)
  have hs : (x : X) ⤳ a := Topology.IsUpperSet.specializes_iff_le.mpr x.property
  exact (subtype_specializes_iff x ⟨a, le_rfl⟩).2 hs

/-- The principal open sets of a dimension-at-most-one finite partial order make an open
cover by contractible sets of multiplicity at most two. -/
theorem dimAtMostOneSpace_contractibleCover {X : Type u} [TopologicalSpace X] [Finite X]
    [T0Space X] [DimAtMostOneSpace X] :
    ∃ (ι : Type u) (_ : Finite ι) (U : ι → Set X), (∀ i, IsOpen (U i)) ∧
      (⋃ i, U i) = univ ∧ (∀ i, ContractibleSpace (U i)) ∧
      ∀ x : X, {i | x ∈ U i}.ncard ≤ 2 := by
  let _ := specializationOrder X
  let _ := FiniteT0.isUpperSet_specializationOrder X
  let M := {a : X // IsMin a}
  let U (i : M) := Ici i.val
  refine ⟨M, inferInstance, U, fun i ↦
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici i.val), ?_,
    fun i ↦ contractibleSpace_Ici i.val, fun x ↦ ?_⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨m, hm, hmin⟩ := exists_minimal_le_of_wellFoundedLT (fun _ : X ↦ True) x trivial
    exact mem_iUnion.mpr ⟨⟨m, fun _ hle ↦ hmin.2 trivial hle⟩, hm⟩
  · have h := dimAtMostOneSpace_iff.mp (show DimAtMostOneSpace X from inferInstance) x
    change {i : M | (i : X) ∈ Iic x}.ncard ≤ 2
    rwa [ncard_subtype, show Iic x ∩ Set.ofPred IsMin = minimalBelow x by
      ext y
      exact and_comm]

/-- Open-cover consequence of the groupoid van Kampen theorem.
For locally path-connected spaces the fundamental group of each component is free when the cover
has contractible members and no point belongs to three distinct members. A graph presenting the
fundamental groupoid has one vertex per member and one edge per path component
of a two-fold intersection.

See R. Brown and A. Razak Salleh, *A van Kampen theorem for unions of non-connected
spaces*, Archiv der Mathematik 42 (1984), 85–88, §2 and Remark 3.2. -/
def DoubleOverlapCoverFreeFundamentalGroup : Prop :=
  ∀ (X : Type u) [TopologicalSpace X] [LocallyPathConnectedSpace X]
    (ι : Type u) [Finite ι] (U : ι → Set X),
    (∀ i, IsOpen (U i)) → (⋃ i, U i) = univ → (∀ i, ContractibleSpace (U i)) →
    (∀ x : X, {i | x ∈ U i}.ncard ≤ 2) →
    ∀ x : X, IsFreeGroup (FundamentalGroup X x)

/-- Given the stated open-cover theorem, finite T₀ spaces of covering dimension at most
one have free fundamental groups at all basepoints. -/
theorem dimAtMostOneSpace_freeFundamentalGroup
    (hcover : DoubleOverlapCoverFreeFundamentalGroup.{u}) {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [DimAtMostOneSpace X] (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  obtain ⟨ι, hι, U, hopen, hX, hc, hm⟩ :=
    dimAtMostOneSpace_contractibleCover (X := X)
  let _ := hι
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  exact hcover X ι U hopen hX hc hm x

/-- A space with free fundamental groups has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroup_of_freeFundamentalGroup {X : Type u} [TopologicalSpace X]
    (h : ∀ x : X, IsFreeGroup (FundamentalGroup X x)) : TorsionFreeFundamentalGroupSpace X where
  out x g n hn hg := by
    let _ := h x
    exact pow_left_injective hn (by simpa only [one_pow] using hg)

/-- Applying groupoid van Kampen, covering dimension at most one implies torsion-free
fundamental groups on finite T₀ spaces. -/
theorem dimAtMostOneSpace_torsionFreeFundamentalGroup
    (hcover : DoubleOverlapCoverFreeFundamentalGroup.{u}) {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [DimAtMostOneSpace X] :
    TorsionFreeFundamentalGroupSpace X :=
  torsionFreeFundamentalGroup_of_freeFundamentalGroup
    (dimAtMostOneSpace_freeFundamentalGroup hcover)

/-- A free group with torsion abelianization is trivial. Each free generator, if one existed,
could be sent to the generator of an infinite cyclic group, including after abelianization. -/
theorem subsingleton_of_abelianization_torsion_of_isFreeGroup (G : Type u) [Group G] [IsFreeGroup G]
    (h : ∀ a : Group.Abelianization G, IsOfFinOrder a) : Subsingleton G := by
  let e := IsFreeGroup.mulEquiv G
  let f : G →* Multiplicative ℤ :=
    (FreeGroup.lift (fun _ : IsFreeGroup.Generators G ↦ Multiplicative.ofAdd 1)).comp
      e.symm.toMonoidHom
  let φ : Group.Abelianization G →* Multiplicative ℤ := Group.Abelianization.lift f
  let _ : IsEmpty (IsFreeGroup.Generators G) := ⟨fun i ↦ by
    let a : Group.Abelianization G := Group.Abelianization.of (e (FreeGroup.of i))
    have ha : φ a = Multiplicative.ofAdd 1 := by simp [a, φ, f]
    have hpow : φ a ^ orderOf a = 1 := by rw [← map_pow, pow_orderOf_eq_one, map_one]
    have heq : φ a = 1 :=
      pow_left_injective (Nat.ne_of_gt (h a).orderOf_pos) (by simpa only [one_pow] using hpow)
    exact Int.one_ne_zero (Multiplicative.ofAdd.injective (ha.symm.trans heq))⟩
  exact e.symm.injective.subsingleton

/-- A free group with finite abelianization is trivial. -/
theorem subsingleton_of_finite_abelianization_of_isFreeGroup (G : Type u) [Group G] [IsFreeGroup G]
    [Finite (Group.Abelianization G)] : Subsingleton G :=
  subsingleton_of_abelianization_torsion_of_isFreeGroup G fun a ↦
    orderOf_pos_iff.mp (orderOf_pos a)

/-- Freeness and finite abelianization at each basepoint force all the fundamental groups
to be finite. -/
theorem finiteFundamentalGroup_of_freeFundamentalGroup_of_finite_abelianization
    {X : Type u} [TopologicalSpace X] (h : ∀ x : X, IsFreeGroup (FundamentalGroup X x))
    (ha : ∀ x : X, Finite (Group.Abelianization (FundamentalGroup X x))) :
    FiniteFundamentalGroupSpace X where
  out x := by
    let _ := h x
    let _ := ha x
    let _ := subsingleton_of_finite_abelianization_of_isFreeGroup (FundamentalGroup X x)
    infer_instance

/-- Freeness and finite abelianization at each basepoint force all the fundamental groups
to be abelian. -/
theorem abelianFundamentalGroup_of_freeFundamentalGroup_of_finite_abelianization
    {X : Type u} [TopologicalSpace X] (h : ∀ x : X, IsFreeGroup (FundamentalGroup X x))
    (ha : ∀ x : X, Finite (Group.Abelianization (FundamentalGroup X x))) :
    AbelianFundamentalGroupSpace X where
  out x g k := by
    let _ := h x
    let _ := ha x
    exact (subsingleton_of_finite_abelianization_of_isFreeGroup
      (FundamentalGroup X x)).elim _ _

/-- A path-connected space with free fundamental groups and torsion abelianizations is simply
connected. -/
theorem simplyConnected_of_freeFundamentalGroup_of_abelianization_torsion
    {X : Type u} [TopologicalSpace X] [PathConnectedSpace X]
    (h : ∀ x : X, IsFreeGroup (FundamentalGroup X x))
    (ha : ∀ x : X, ∀ a : Group.Abelianization (FundamentalGroup X x), IsOfFinOrder a) :
    SimplyConnectedSpace X := by
  have hf : FiniteFundamentalGroupSpace X := ⟨fun x ↦ by
    let _ := h x
    let _ := subsingleton_of_abelianization_torsion_of_isFreeGroup (FundamentalGroup X x) (ha x)
    infer_instance⟩
  have ht := torsionFreeFundamentalGroup_of_freeFundamentalGroup h
  exact CWComplexes.pathConnected_finite_torsionFree_simplyConnected

end TopologyByExample.FinitePoset
