/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.FixedPointModelsPart02
public import TopologyByExample.Spaces.IcosahedralComplexCW
public import TopologyByExample.Theorems.CWSphereGadgets
public import TopologyByExample.Theorems.HighLeverageImplications

/-!
# Two finite order complexes with infinite abelian fundamental group

The first order has a certified presentation of ℤ × ℤ/2. The second joins
the four-point circle and six-point sphere at a common maximal element.
Its two open summands intersect in a point, so the fundamental group comes
from the circle and the positive homology splits. Both Euler numbers are one.

The comparison argument follows `HigmanRealization`, and the finite wedge
uses the order embeddings and open wedge lemmas of `FiniteT0.BundlePart12`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Topology

namespace TopologyByExample.AbelianOrderBases

open CWComplexes FinitePoset FinitePoset.Pi1Cert FinitePoset.Pi1Cert.Examples HighLeverage

private theorem transfer {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] {x : X} {y : Y}
    (e : FundamentalGroup X x ≃* FundamentalGroup Y y) {v : Pi1Values}
    (h : v.Agrees Y) : v.Agrees X := by
  let f := MulEquiv.refl (FundamentalGroup Y y)
  exact Pi1Values.agrees_of_mulEquiv e v
    ((simplyConnectedSpace_iff_of_mulEquiv f).symm.trans h.simplyConnected)
    ((abelianFundamentalGroupSpace_iff_of_mulEquiv f).symm.trans h.abelianFundamentalGroup)
    ((finiteFundamentalGroupSpace_iff_of_mulEquiv f).symm.trans h.finiteFundamentalGroup)
    ((torsionFreeFundamentalGroupSpace_iff_of_mulEquiv f).symm.trans h.torsionFreeFundamentalGroup)

private theorem realizationValues {X : Type} [TopologicalSpace X] [Finite X] [T0Space X]
    [PathConnectedSpace X] {v : Pi1Values} (h : v.Agrees X) :
    v.Agrees (FiniteT0.OrderRealization X) := by
  have := FiniteT0.orderRealization_pathConnected X
  obtain ⟨x⟩ := (inferInstance : Nonempty (FiniteT0.OrderRealization X))
  let : PartialOrder X := specializationOrder X
  let : Fintype X := Fintype.ofFinite X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := X)
  exact transfer ((@McCord.Realization.fundamentalGroupMulEquiv X
    (specializationOrder X) (Fintype.ofFinite X) x).trans
      (PoincareMinusBall.homeomorphFundamentalGroupMulEquiv e _)) h

private theorem eulerOfCode (c : Code) (h : c.euler ≠ 0) :
    ¬EulerCharacteristicZeroSpace (FiniteT0.OrderRealization c.Space) := by
  rintro ⟨N, hvan, hfin, hsum⟩
  apply h
  apply c.eulerCharacteristicZeroSpace_iff.mp
  let e := FiniteT0.singularHomologyOrderRealizationEquiv c.Space ℚ
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hvan n hn
    exact (e n).symm.toEquiv.subsingleton
  · have := hfin n
    exact Module.Finite.equiv (e n)
  · convert hsum using 2 with n _
    rw [(e n).finrank_eq]

private theorem nontrivialOfInfinite {X : Type} [TopologicalSpace X] [PathConnectedSpace X]
    (h : ¬FiniteFundamentalGroupSpace X) : Nontrivial X := by
  by_contra hn
  have : Subsingleton X := not_nontrivial_iff_subsingleton.mp hn
  have : ContractibleSpace X := nonempty_subsingleton_contractible
  have : SimplyConnectedSpace X := contractible_simplyConnected
  exact h simplyConnected_finiteFundamentalGroup

namespace Mixed

/-- The order complex of the 28-point model with fundamental group ℤ × ℤ/2. -/
abbrev Space := FiniteT0.OrderRealization fixedAbelian0Code.Space

/-- The interiors of the simplices are the cells. -/
theorem cw : CWComplexSpace Space := FiniteT0.orderRealization_cwComplexSpace _

/-- Only finitely many closed simplices are needed. -/
theorem compact : CompactSpace Space := FiniteT0.orderRealization_compactSpace _

/-- The comparability graph has a spanning tree. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := fixedAbelian0_pathConnectedSpace
  exact FiniteT0.orderRealization_pathConnected fixedAbelian0Code.Space

private theorem values : (⟨false, true, false, false⟩ : Pi1Values).Agrees Space := by
  have := fixedAbelian0_pathConnectedSpace
  exact realizationValues fixedAbelian0_pi1Values

/-- The two cyclic factors commute. -/
theorem abelian : AbelianFundamentalGroupSpace Space :=
  values.abelianFundamentalGroup.mpr rfl

/-- The infinite cyclic factor gives infinitely many loop classes. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space :=
  fun h ↦ Bool.false_ne_true (values.finiteFundamentalGroup.mp h)

/-- The second factor contains an element of order two. -/
theorem torsionFree : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun h ↦ Bool.false_ne_true (values.torsionFreeFundamentalGroup.mp h)

/-- The fundamental group rules out a single point. -/
theorem nontrivial : Nontrivial Space := by
  have := pathConnected
  exact nontrivialOfInfinite infinite

/-- Abelianisation preserves the infinite cyclic factor. -/
theorem notTrivialFirst : ¬TrivialFirstHomologySpace Space := by
  have := abelian
  exact fun _ ↦ infinite
    abelianFundamentalGroup_trivialFirstHomology_implies_finiteFundamentalGroup

/-- The element of order two survives in first homology. -/
theorem homology : ¬TorsionFreeHomologySpace Space := by
  have := abelian
  exact fun _ ↦ torsionFree
    abelianFundamentalGroup_torsionFreeHomology_implies_torsionFreeFundamentalGroup

/-- There are 28 vertices, 103 edges and 76 triangles. -/
theorem euler : ¬EulerCharacteristicZeroSpace Space :=
  eulerOfCode fixedAbelian0Code (by decide +kernel)

/-- One point per open simplex suffices up to isotopy. -/
theorem reps : SphereGadgets.HasFiniteIsotopyReps Space :=
  @SphereGadgets.realization_hasFiniteIsotopyReps _ (specializationOrder _) (Fintype.ofFinite _)

end Mixed

namespace Free

/-- Glue the circle on 0, 1, 2, 8 and the sphere on 3 through 8 at the point 8,
which is maximal in both orders. -/
def code : Code := ⟨[1, 2, 7, 8, 16, 56, 88, 248, 379], by decide +kernel⟩

/-- The two subcomplexes meet in the single vertex 8. -/
abbrev Space := FiniteT0.OrderRealization code.Space

private theorem summand {k : Code} {m : ℕ} {e : List ℕ} (h : code.embedCheck k e m = true) :
    Nonempty ((↑(code.maskSet m) : Set code.Space) ≃ₜ k.Space) := by
  obtain ⟨f, hf⟩ := Code.exists_equiv_of_embedCheck h
  exact ⟨(finsetCoeHomeomorph _).trans (homeomorphOfOrderEquiv f hf).symm⟩

private theorem wedge :
    PathConnectedSpace code.Space ∧
    (⟨false, true, false, true⟩ : Pi1Values).Agrees code.Space ∧
    TorsionFreeHomologySpace code.Space := by
  let p : code.Space := ⟨8, by decide⟩
  have h := Code.wedge_of_masks (c := code) (m := 263) (n := 504) p (by decide +kernel)
    (by decide +kernel) (by decide +kernel) rfl
  obtain ⟨a⟩ := summand (show code.embedCheck circle4Code [0, 1, 2, 8] 263 = true by
    decide +kernel)
  obtain ⟨b⟩ := summand (show code.embedCheck sphereCode [3, 4, 5, 6, 7, 8] 504 = true by
    decide +kernel)
  have := circle4_pathConnectedSpace
  have := sphere_pathConnectedSpace
  have := a.symm.surjective.pathConnectedSpace a.symm.continuous
  have := b.symm.surjective.pathConnectedSpace b.symm.continuous
  have := (transfer (PoincareMinusBall.homeomorphFundamentalGroupMulEquiv b
    ⟨p, h.mem_right⟩) sphere_pi1Values).simplyConnected.mpr rfl
  have hj (x : code.Space) : Joined p x := ⟨(h.route x).choose⟩
  have ht : PathConnectedSpace code.Space := ⟨⟨p⟩, fun x y ↦ (hj x).symm.trans (hj y)⟩
  refine ⟨ht, ?_, (PerfectWedge.torsion h a b).mpr ?_⟩
  · let f := (MulEquiv.ofBijective _ h.bijective_incl).symm
    exact transfer (f.trans (PoincareMinusBall.homeomorphFundamentalGroupMulEquiv a _))
      circle4_pi1Values
  · have hc : TorsionFreeHomologySpace circle4Code.Space :=
      HomologyCert.Examples.circle_torsionFreeHomology
    exact ⟨hc, prod_torsionFreeHomology_reflect.1 (SphereProduct.torsionFree.mpr hc)⟩

/-- This is a finite simplicial complex. -/
theorem cw : CWComplexSpace Space := FiniteT0.orderRealization_cwComplexSpace _

/-- Its finitely many closed simplices are compact. -/
theorem compact : CompactSpace Space := FiniteT0.orderRealization_compactSpace _

/-- Each point joins the common vertex by a path. -/
theorem pathConnected : PathConnectedSpace Space := by
  have := wedge.1
  exact FiniteT0.orderRealization_pathConnected code.Space

private theorem values : (⟨false, true, false, true⟩ : Pi1Values).Agrees Space := by
  have := wedge.1
  exact realizationValues wedge.2.1

/-- The fundamental group is cyclic. -/
theorem abelian : AbelianFundamentalGroupSpace Space :=
  values.abelianFundamentalGroup.mpr rfl

/-- The circle contributes an element of infinite order. -/
theorem infinite : ¬FiniteFundamentalGroupSpace Space :=
  fun h ↦ Bool.false_ne_true (values.finiteFundamentalGroup.mp h)

/-- The infinite cyclic fundamental group is torsion-free. -/
theorem torsionFree : TorsionFreeFundamentalGroupSpace Space :=
  values.torsionFreeFundamentalGroup.mpr rfl

/-- A one-point space would have trivial fundamental group. -/
theorem nontrivial : Nontrivial Space := by
  have := pathConnected
  exact nontrivialOfInfinite infinite

/-- The circle contributes nonzero first homology. -/
theorem notTrivialFirst : ¬TrivialFirstHomologySpace Space := by
  have := abelian
  exact fun _ ↦ infinite
    abelianFundamentalGroup_trivialFirstHomology_implies_finiteFundamentalGroup

/-- The integral homology of each summand is torsion-free. -/
theorem homology : TorsionFreeHomologySpace Space := by
  refine ⟨fun n x k hk hx ↦ ?_⟩
  let e := FiniteT0.singularHomologyOrderRealizationEquiv code.Space ℤ n
  apply e.injective
  rw [map_zero]
  exact wedge.2.2.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

/-- Nine vertices, sixteen edges and eight triangles give Euler characteristic one. -/
theorem euler : ¬EulerCharacteristicZeroSpace Space := eulerOfCode code (by decide +kernel)

/-- The open simplices give finitely many isotopy representatives. -/
theorem reps : SphereGadgets.HasFiniteIsotopyReps Space :=
  @SphereGadgets.realization_hasFiniteIsotopyReps _ (specializationOrder _) (Fintype.ofFinite _)

end Free

end TopologyByExample.AbelianOrderBases
