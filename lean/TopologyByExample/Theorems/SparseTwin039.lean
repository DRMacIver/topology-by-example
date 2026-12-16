/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# `TopologyByExample.Theorems.SparseTwin039`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenHSpace
section _Consolidated_001

/-!
# Multiplication from a countable family of clopen sets

When a countable intersection of clopen sets is a singleton, take that point
as the identity. Return the argument first excluded by one of the sets, with
ties broken in favour of the first argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable family of clopen sets isolating one point gives a strict unit. -/
theorem admitsHSpace_of_clopen_sequence (e : X) (U : ℕ → Set X)
    (hu : ∀ n, IsClopen (U n)) (he : ∀ n, e ∈ U n)
    (sep : ∀ x, x ≠ e → ∃ n, x ∉ U n) : AdmitsHSpaceStructure X := by
  classical
  let A := {p : X × X | ∃ n, p.1 ∉ U n ∧ ∀ j < n, p.2 ∈ U j}
  have op : IsOpen A := by
    rw [isOpen_iff_forall_mem_open]
    rintro p ⟨n, hn, hm⟩
    refine ⟨(U n)ᶜ ×ˢ (⋂ j ∈ Finset.range n, U j), ?_,
      (hu n).compl.isOpen.prod (isOpen_biInter_finset fun j _ ↦ (hu j).isOpen),
      hn, mem_iInter₂.mpr fun j hj ↦ hm j (Finset.mem_range.mp hj)⟩
    exact fun q hq ↦ ⟨n, hq.1, fun j hj ↦ mem_iInter₂.mp hq.2 j (Finset.mem_range.mpr hj)⟩
  have bd (p : X × X) (hp : p ∈ frontier A) : p.1 = p.2 := by
    have hn : p ∉ A := fun h ↦ hp.2 (op.interior_eq.symm ▸ h)
    have hy : p.2 = e := by
      by_contra h
      have hex := sep p.2 h
      let m := Nat.find hex
      have hm : p.2 ∉ U m := Nat.find_spec hex
      let B := (⋂ j ∈ Finset.range (m + 1), U j) ×ˢ (U m)ᶜ
      have hb : IsOpen B :=
        (isOpen_biInter_finset fun j _ ↦ (hu j).isOpen).prod (hu m).compl.isOpen
      have hx : p ∈ B := by
        refine ⟨mem_iInter₂.mpr fun j hj ↦ ?_, hm⟩
        by_contra hj'
        exact hn ⟨j, hj', fun i hi ↦ by
          by_contra hi'
          exact Nat.find_min hex (lt_of_lt_of_le hi
            (Nat.le_of_lt_succ (Finset.mem_range.mp hj))) hi'⟩
      obtain ⟨q, hq, n, hx', hy'⟩ := mem_closure_iff.mp hp.1 B hb hx
      rcases le_or_gt n m with hnm | hmn
      · exact hx' (mem_iInter₂.mp hq.1 n (Finset.mem_range.mpr (Nat.lt_succ_of_le hnm)))
      · exact hq.2 (hy' m hmn)
    rw [hy]
    by_contra h
    obtain ⟨n, hne⟩ := sep p.1 h
    exact hn ⟨n, hne, fun j _ ↦ hy.symm ▸ he j⟩
  let : MulOneClass X :=
    { one := e
      mul := fun x y ↦ if (x, y) ∈ A then x else y
      one_mul := fun x ↦ ite_eq_right (fun ⟨n, h, _⟩ ↦ h (he n))
      mul_one := fun x ↦ by
        by_cases hx : x = e
        · subst x
          exact ite_self e
        obtain ⟨n, hn⟩ := sep x hx
        exact ite_eq_left ⟨n, hn, fun j _ ↦ he j⟩ }
  let : ContinuousMul X := ⟨Continuous.if bd continuous_fst continuous_snd⟩
  exact ⟨⟨IsTopologicalGroup.toHSpace X⟩⟩

/-- An isolated point in a T₁ space can be used as a strict unit. -/
theorem admitsHSpace_of_t1_isolated [T1Space X] [HasIsolatedPoint X] :
    AdmitsHSpaceStructure X := by
  obtain ⟨e, he⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
  exact admitsHSpace_of_clopen_sequence e (fun _ ↦ {e}) (fun _ ↦ ⟨isClosed_singleton, he⟩)
    (fun _ ↦ rfl) (fun _ h ↦ ⟨0, h⟩)

/-- In a nonempty first-countable zero-dimensional T₁ space every point can be a unit. -/
theorem admitsHSpace_of_firstCountable_zeroDimensional [Nonempty X]
    [FirstCountableTopology X] [ZeroDimensionalSpace X] [T1Space X] :
    AdmitsHSpaceStructure X := by
  obtain ⟨e⟩ := ‹Nonempty X›
  obtain ⟨B, hb⟩ := exists_antitone_basis (𝓝 e)
  have aux (n : ℕ) : ∃ U : Set X, IsClopen U ∧ e ∈ U ∧ U ⊆ B n := by
    obtain ⟨V, hv, ho, he⟩ := mem_nhds_iff.mp (hb.mem n)
    obtain ⟨U, hu, heu, huv⟩ := exists_isClopen_mem_of_isOpen ho he
    exact ⟨U, hu, heu, huv.trans hv⟩
  choose U hu he hs using aux
  refine admitsHSpace_of_clopen_sequence e U hu he fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := hb.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds
    (show e ∈ ({x} : Set X)ᶜ from Ne.symm hx))
  exact ⟨n, fun h ↦ hn (hs n h) rfl⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PathlessHomology
section _Consolidated_002

/-!
# Singular homology of totally path disconnected spaces

Every singular simplex is constant since its domain is path connected. The singular
simplicial set is therefore constant, and the boundary maps alternate between zero and
the identity. This computes singular homology without assuming total disconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory Limits AlgebraicTopology Convexity

namespace TopologyByExample.TotallyPathDisconnectedSpace

universe u

variable (X : Type u) [TopologicalSpace X] [TotallyPathDisconnectedSpace X]

/-- Continuous maps from a path connected space to a totally path disconnected space
are precisely the constant maps. -/
def constantMapEquiv (Y : Type*) [TopologicalSpace Y] [PathConnectedSpace Y] :
    X ≃ C(Y, X) where
  toFun := ContinuousMap.const Y
  invFun f := f (Classical.arbitrary Y)
  left_inv _ := rfl
  right_inv f := ContinuousMap.ext fun y ↦ eq_of_joined _ _
    ((PathConnectedSpace.joined (Classical.arbitrary Y) y).map f.continuous)

/-- Constant simplices identify the constant simplicial set on the points with the
singular simplicial set. -/
def constantSingularIso :
    (Functor.const SimplexCategoryᵒᵖ).obj X ≅ TopCat.toSSet.obj (TopCat.of X) :=
  NatIso.ofComponents (fun n ↦ Equiv.toIso
    ((constantMapEquiv X (StdSimplex ℝ (Fin (n.unop.len + 1)))).trans
      ((TopCat.of X).toSSetObjEquiv n).symm))

/-- In the singular chain complex, each degree has one generator per point and
the differentials alternate between zero and the identity. -/
def singularChainsIso (R : Type) [CommRing R] :
    ((singularChainComplexFunctor (ModuleCat.{u} R)).obj
      (ModuleCat.of R (ULift.{u} R))).obj (TopCat.of X) ≅
    ChainComplex.alternatingConst.obj (∐ fun _ : X ↦ ModuleCat.of R (ULift.{u} R)) :=
  ((SSet.chainComplexFunctor (ModuleCat.{u} R)).obj
    (ModuleCat.of R (ULift.{u} R))).mapIso (constantSingularIso X).symm ≪≫
      (alternatingFaceMapComplex _).mapIso (Functor.constComp _ _ _) ≪≫
      alternatingFaceMapComplexConst.app _

variable {X}

/-- All positive singular homology groups of a totally path disconnected space vanish. -/
theorem singularHomology_subsingleton (R : Type) [CommRing R] {n : ℕ} (hn : n ≠ 0) :
    Subsingleton (SingularHomology R X n) := by
  have h := HomologicalComplex.ExactAt.of_iso
    (ChainComplex.alternatingConst_exactAt _ n hn) (singularChainsIso X R).symm
  exact ModuleCat.isZero_iff_subsingleton.mp h.isZero_homology

/-- Every totally path disconnected space has trivial first integral homology. -/
theorem trivialFirstHomologySpace : TrivialFirstHomologySpace X :=
  ⟨singularHomology_subsingleton ℤ one_ne_zero⟩

end TopologyByExample.TotallyPathDisconnectedSpace

end
end _Consolidated_002
