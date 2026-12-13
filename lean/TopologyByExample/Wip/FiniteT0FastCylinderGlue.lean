/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastDoubleCylinder
public import TopologyByExample.Wip.FiniteT0FastAmalgam
public import TopologyByExample.Wip.FiniteT0FastHigherHomology
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertProduct
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Aspherical double mapping cylinders

Collapsing either open cylinder restricts on the overlap to the
corresponding attaching map. Injectivity on fundamental groups thus
descends to both inclusions. Along a four-point circle we also retain
the higher homology classes of the first target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder

open Set Function AsphericalUnion CWComplexes Pi1Cert.Examples

private theorem via_homeo {A B D T : Type} [TopologicalSpace A] [TopologicalSpace B]
    [TopologicalSpace D] [TopologicalSpace T] (e : A ≃ₜ B) (i : C(B, D)) (p : C(D, T))
    (a : A) (h : Injective (FundamentalGroup.map (p.comp (i.comp e.toContinuousMap)) a)) :
    Injective (FundamentalGroup.map i (e a)) := by
  let m := Homeomorph.fundamentalGroupMulEquiv e a
  have comp (x : FundamentalGroup A a) :
      FundamentalGroup.map (p.comp (i.comp e.toContinuousMap)) a x =
        FundamentalGroup.map p (i (e a)) (FundamentalGroup.map i (e a) (m x)) := by
    change _ = FundamentalGroup.map p _ (FundamentalGroup.map i _
      (FundamentalGroup.mapOfEq e.toContinuousMap (rfl : e.toContinuousMap a = e a) x))
    rw [FundamentalGroup.mapOfEq_apply]
    obtain ⟨q⟩ := x
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  intro x y he
  obtain ⟨u, rfl⟩ := m.surjective x
  obtain ⟨v, rfl⟩ := m.surjective y
  exact congrArg m (h (by rw [comp, comp, he]))

variable {A X Y : Type} [PartialOrder A] [PartialOrder X] [PartialOrder Y]
    [TopologicalSpace A] [Topology.IsUpperSet A]
    [TopologicalSpace X] [Topology.IsUpperSet X] [TopologicalSpace Y] [Topology.IsUpperSet Y]

/-- The continuous map of upper topologies determined by an order map. -/
@[expose] def continuousMap (f : A →o X) : C(A, X) :=
  ⟨f, Topology.IsUpperSet.monotone_iff_continuous.mp f.monotone⟩

variable (f : A →o X) (g : A →o Y)

omit [TopologicalSpace A] [Topology.IsUpperSet A] in
theorem connected [PathConnectedSpace X] [PathConnectedSpace Y] [Nonempty A] :
    PathConnectedSpace (DoubleCylinder f g) := by
  have hu := pathConnectedSpace_of_homotopyEquiv (first f g).equiv
  have hv := pathConnectedSpace_of_homotopyEquiv (second f g).equiv
  apply pathConnectedSpace_iff_univ.mpr
  rw [← cover f g]
  exact (isPathConnected_iff_pathConnectedSpace.mpr hu).union
    (isPathConnected_iff_pathConnectedSpace.mpr hv) ⟨mid (Classical.arbitrary A), trivial, trivial⟩

theorem aspherical [Finite A] [Finite X] [Finite Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] [PathConnectedSpace A]
    [AsphericalSpace X] [AsphericalSpace Y] [AsphericalSpace A] (a : A)
    (hf : Injective (FundamentalGroup.map (continuousMap f) a))
    (hg : Injective (FundamentalGroup.map (continuousMap g) a)) :
    AsphericalSpace (DoubleCylinder f g) := by
  let e := homeomorphOfOrderIso (overlap f g)
  have := t0Space_of_isUpperSet (α := DoubleCylinder f g)
  have := connected f g
  have := pathConnectedSpace_of_homotopyEquiv (first f g).equiv
  have := pathConnectedSpace_of_homotopyEquiv (second f g).equiv
  have := pathConnectedSpace_of_homotopyEquiv e.symm.toHomotopyEquiv
  have := (asphericalSpace_iff_of_homotopyEquiv (first f g).equiv).mpr inferInstance
  have := (asphericalSpace_iff_of_homotopyEquiv (second f g).equiv).mpr inferInstance
  have := (asphericalSpace_iff_of_homotopyEquiv e.symm.toHomotopyEquiv).mpr inferInstance
  refine aspherical_of_overlap (open_left f g) (open_right f g) (cover f g) (e a) ?_ ?_
  · exact via_homeo e _ (first f g).equiv.toFun a hf
  · exact via_homeo e _ (second f g).equiv.toFun a hg

omit [TopologicalSpace Y] [Topology.IsUpperSet Y] in
theorem higher (u : circle4Code.Space →o X) (v : circle4Code.Space →o Y)
    (h : HigherHomology X 2) : HigherHomology (DoubleCylinder u v) 2 := by
  apply (h.of_equiv (first u v).equiv.symm).union (open_left u v) (open_right u v) (cover u v)
  intro R _ n hn
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  have := CircleProduct.higher R m (by omega)
  let e := homeomorphOfOrderIso (overlap u v)
  exact (homotopyEquivSingularHomologyEquiv R e.symm.toHomotopyEquiv _).toEquiv.subsingleton

open FiniteT0

private theorem sum_equiv {S T : Type} [TopologicalSpace S] [TopologicalSpace T]
    [Finite T] [T0Space T] (e : ContinuousMap.HomotopyEquiv S T)
    {n : ℕ} (hn : Nat.card T ≤ n) : ratEulerSum S n = eulerNumber T := by
  rw [← ratEulerSum_eq_eulerNumber hn]
  exact Finset.sum_congr rfl fun m _ ↦ congrArg (fun k : ℕ ↦ (-1 : ℤ) ^ m * k)
    (homotopyEquivSingularHomologyEquiv ℚ e m).finrank_eq

theorem euler [Finite A] [Finite X] [Finite Y] :
    eulerNumber (DoubleCylinder f g) = eulerNumber X + eulerNumber Y - eulerNumber A := by
  have := t0Space_of_isUpperSet (α := X)
  have := t0Space_of_isUpperSet (α := Y)
  have := t0Space_of_isUpperSet (α := A)
  have := t0Space_of_isUpperSet (α := DoubleCylinder f g)
  let n := Nat.card (DoubleCylinder f g) + Nat.card A + Nat.card X + Nat.card Y
  have hn : Nat.card (DoubleCylinder f g) ≤ n := by unfold n; omega
  have mv := ratEulerSum_mayerVietoris (open_left f g) (open_right f g) (cover f g)
    (hfX := fun i ↦ moduleFinite_ratHomology i) (hfU := fun i ↦ moduleFinite_ratHomology i)
    (hfV := fun i ↦ moduleFinite_ratHomology i) (hfI := fun i ↦ moduleFinite_ratHomology i)
    n (singularHomology_subsingleton_of_card_le ℚ n hn)
  let e := homeomorphOfOrderIso (overlap f g)
  rw [← ratEulerSum_eq_eulerNumber hn, mv,
    sum_equiv (first f g).equiv (show Nat.card X ≤ n by unfold n; omega),
    sum_equiv (second f g).equiv (show Nat.card Y ≤ n by unfold n; omega),
    sum_equiv e.symm.toHomotopyEquiv (show Nat.card A ≤ n by unfold n; omega)]

assert_standard_axioms euler
assert_standard_axioms aspherical
assert_standard_axioms higher

end TopologyByExample.FinitePoset.DoubleCylinder
