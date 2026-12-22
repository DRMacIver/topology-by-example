/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoPoleEuler
public import TopologyByExample.Theorems.ArtinianExtensions
public import TopologyByExample.Theorems.ArtinianDimensionEuler
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import all TopologyByExample.Operators.TwoPoleTransfers
import all TopologyByExample.Theorems.CurveRankCyclic
import TopologyByExample.Theorems.HighLeverageImplications
import Mathlib.GroupTheory.FreeGroup.Center
import TopologyByExample.Theorems.Door
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.TypeStar

/-!
# The fundamental group of a non-Hausdorff suspension

Two contractible open sets cover the suspension, meeting in the original
space. The Mayer–Vietoris sequence in degrees zero and one gives the
first Betti number. For an Artinian equator the fundamental groups are free.
The first Betti number therefore determines whether they are abelian.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TwoPoleExtension

open CWComplexes

variable (X : Type*) [TopologicalSpace X] [Nonempty X]

/-- The suspension is path connected when its equator is nonempty. -/
theorem paths : PathConnectedSpace (TwoPoleExtension X) :=
  have : PathPreconnectedSpace (TwoPoleExtension X) := pathConnected
  PathPreconnectedSpace.pathConnectedSpace

private theorem rank_zero (Y : Type*) [TopologicalSpace Y] [PathConnectedSpace Y] :
    Module.finrank ℚ (SingularHomology ℚ Y 0) = 1 := by
  rw [(pathConnectedSingularHomologyZeroEquiv (X := Y) ℚ).finrank_eq, Module.finrank_self]

/-- If the equator has finitely many path components then their number is
one more than the first Betti number of the suspension. -/
theorem betti [Module.Finite ℚ (SingularHomology ℚ X 0)] :
    Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) 1) + 1 =
      Module.finrank ℚ (SingularHomology ℚ X 0) := by
  let U := patchSet X false
  let V := patchSet X true
  have hu : IsOpen U := isOpen_patchSet _
  have hv : IsOpen V := isOpen_patchSet _
  have hc : U ∪ V = univ := patchSet_cover
  have : ContractibleSpace U := contractible_patchSet _
  have : ContractibleSpace V := contractible_patchSet _
  have := paths X
  have : Module.Finite ℚ (SingularHomology ℚ U 0) :=
    Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℚ).symm
  have : Module.Finite ℚ (SingularHomology ℚ V 0) :=
    Module.Finite.equiv (pathConnectedSingularHomologyZeroEquiv ℚ).symm
  let e := Homeomorph.singularHomologyEquiv ℚ (overlapHomeo X) 0
  have : Module.Finite ℚ (SingularHomology ℚ (U ∩ V : Set _) 0) := Module.Finite.equiv e.symm
  have h := (mayerVietorisOut ℚ U V 0).finrank_range_add_finrank_ker
  rw [LinearMap.range_eq_top.mpr (mayerVietoris_surjective_zero ℚ hu hv hc),
    finrank_top, (mayerVietoris_exact_mid ℚ hu hv hc 0).linearMap_ker_eq,
    Module.finrank_prod, rank_zero, rank_zero, rank_zero] at h
  have k := (mayerVietorisIn ℚ U V 0).finrank_range_add_finrank_ker
  rw [(mayerVietorisH1EquivKerOfContractibleCover ℚ hu hv hc).finrank_eq,
    ← e.finrank_eq]
  exact (Nat.add_comm _ 1).trans (by
    rw [← Nat.add_left_cancel h]
    exact k)


omit [Nonempty X] in
private theorem finite_first [Module.Finite ℚ (SingularHomology ℚ X 0)] :
    Module.Finite ℚ (SingularHomology ℚ (TwoPoleExtension X) 1) := by
  have := contractible_patchSet (X := X) false
  have := contractible_patchSet (X := X) true
  let e := Homeomorph.singularHomologyEquiv ℚ (overlapHomeo X) 0
  have : Module.Finite ℚ (SingularHomology ℚ
      (patchSet X false ∩ patchSet X true : Set _) 0) := Module.Finite.equiv e.symm
  exact Module.Finite.equiv (mayerVietorisH1EquivKerOfContractibleCover ℚ
    (isOpen_patchSet false) (isOpen_patchSet true) patchSet_cover).symm

omit [Nonempty X] in
/-- The equator is path preconnected exactly when the first Betti number vanishes. -/
theorem path_iff [Module.Finite ℚ (SingularHomology ℚ X 0)] :
    PathPreconnectedSpace X ↔ Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) 1) = 0 := by
  have := finite_first X
  rw [Module.finrank_zero_iff, subsingleton_singularHomology_one_iff]

variable [ArtinianSpace X]

omit [Nonempty X] in
private theorem artinian : ArtinianSpace (TwoPoleExtension X) :=
  ArtinianSpace.twoPoleExtension_iff.mpr inferInstance

omit [Nonempty X] in
/-- Freeness makes the fundamental groups of Artinian suspensions torsion free. -/
theorem torsion_free : TorsionFreeFundamentalGroupSpace (TwoPoleExtension X) :=
  have := artinian X
  have := dimension (X := X)
  ArtinianSpace.torsionFree_fundamentalGroup

omit [Nonempty X] in
/-- For an Artinian suspension the fundamental groups are all finite precisely
when the equator is path preconnected. -/
theorem finite_groups : FiniteFundamentalGroupSpace (TwoPoleExtension X) ↔
    PathPreconnectedSpace X := by
  have := artinian X
  have := dimension (X := X)
  have := torsion_free X
  rw [← trivialFirstHomologySpace_iff]
  exact ⟨fun _ ↦
    HighLeverage.finiteFundamentalGroup_torsionFreeFundamentalGroup_implies_trivialFirstHomology,
    fun _ ↦ ArtinianSpace.finite_fundamentalGroup⟩

/-- An Artinian suspension has abelian fundamental group precisely when
its first Betti number is at most one. -/
theorem abelian_groups [Module.Finite ℚ (SingularHomology ℚ X 0)] :
    AbelianFundamentalGroupSpace (TwoPoleExtension X) ↔
      Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) 1) ≤ 1 := by
  have := artinian X
  have := dimension (X := X)
  have := paths X
  constructor
  · intro h
    by_cases hn : Subsingleton (SingularHomology ℚ (TwoPoleExtension X) 1)
    · rw [Module.finrank_zero_of_subsingleton]
      exact Nat.zero_le _
    let x : TwoPoleExtension X := pole false
    have := ArtinianSpace.free_fundamentalGroup x
    have : IsCyclic (FundamentalGroup (TwoPoleExtension X) x) :=
      IsFreeGroup.isCyclic_iff_isMulCommutative.mpr (isMulCommutative_iff.mpr (h.out x))
    have : IsCyclic (Group.Abelianization (FundamentalGroup (TwoPoleExtension X) x)) :=
      isCyclic_of_surjective _ (Group.Abelianization.surjective_of _)
    have hZ : IsAddCyclic (SingularHomology ℤ (TwoPoleExtension X) 1) :=
      isCyclic_multiplicative_iff.mp
        (isCyclic_of_surjective (hurewiczH1 x) (hurewiczH1 x).surjective)
    exact (CurveRank.rank_one hZ hn).le
  intro h
  refine ⟨fun x ↦ ?_⟩
  have := ArtinianSpace.free_fundamentalGroup x
  rcases h.eq_or_lt with k | k
  · have := cyclic_of_free_of_betti_one x k
    exact mul_comm'
  have := trivialFirstHomologySpace_iff.mpr ((path_iff X).mpr (Nat.eq_zero_of_le_zero
    (Nat.le_of_lt_succ k)))
  have := ArtinianSpace.trivial_fundamentalGroup x
  exact fun _ _ ↦ Subsingleton.elim _ _

/-- Asphericity forces vanishing of the equator's positive integral homology. -/
theorem vanishing [AsphericalSpace (TwoPoleExtension X)] (n : ℕ) :
    Subsingleton (SingularHomology ℤ X (n + 1)) := by
  have := artinian X
  have := dimension (X := X)
  have := paths X
  have hl : LiftedGroups (TwoPoleExtension X) := by
    intro x
    have := ArtinianSpace.free_fundamentalGroup x
    exact LocallyFree.partialLifts fun G _ ↦ inferInstance
  have := hl.higher n
  exact (shifted ℤ X (n + 1) (by omega)).some.symm.toEquiv.subsingleton


omit [Nonempty X] in
/-- A finite dense subset of an Artinian space meets each path component. -/
theorem finite_paths : Finite (ZerothHomotopy X) := by
  obtain ⟨F, -, hf, hd⟩ := ArtinianSpace.finite_dense (univ : Set X)
  have := hf.to_subtype
  refine Finite.of_surjective (fun x : F ↦ ZerothHomotopy.mk x.val) ?_
  intro y
  obtain ⟨x, rfl⟩ := ZerothHomotopy.mk_surjective y
  have := ArtinianSpace.alexandrov (X := X)
  obtain ⟨a, hx, ha⟩ := mem_closure_iff.mp (hd (mem_univ x))
    (nhdsKer {x}) isOpen_nhdsKer (subset_nhdsKer (mem_singleton x))
  have h := (mem_nhdsKer_singleton.mp hx).joinedIn (mem_univ a) (mem_univ x)
  exact ⟨⟨a, ha⟩, ZerothHomotopy.sound h.joined.somePath⟩

omit [Nonempty X] in
/-- Finite-dimensional homology in degree zero. -/
theorem finite_zero : Module.Finite ℚ (SingularHomology ℚ X 0) :=
  have := finite_paths X
  Module.Finite.equiv (singularHomologyZeroEquivFinsupp ℚ X).symm

/-- Counting the path components of an Artinian equator determines
the first Betti number and commutativity of the fundamental groups. -/
theorem group_tests :
    Module.finrank ℚ (SingularHomology ℚ (TwoPoleExtension X) 1) + 1 =
      Nat.card (ZerothHomotopy X) ∧
    (AbelianFundamentalGroupSpace (TwoPoleExtension X) ↔ Nat.card (ZerothHomotopy X) ≤ 2) ∧
    (FiniteFundamentalGroupSpace (TwoPoleExtension X) ↔ PathPreconnectedSpace X) ∧
    TorsionFreeFundamentalGroupSpace (TwoPoleExtension X) := by
  have := finite_paths X
  let := Fintype.ofFinite (ZerothHomotopy X)
  have := finite_zero X
  have h := betti X
  rw [(singularHomologyZeroEquivFinsupp ℚ X).finrank_eq, Module.finrank_finsupp_self,
    ← Nat.card_eq_fintype_card] at h
  refine ⟨h, ?_, finite_groups X, torsion_free X⟩
  rw [abelian_groups, ← h]
  omega

end TopologyByExample.TwoPoleExtension
