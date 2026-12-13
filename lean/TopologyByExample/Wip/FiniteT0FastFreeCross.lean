/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastAcyclicProduct
public import TopologyByExample.Wip.FiniteT0FastPairedWedge
public import TopologyByExample.Wip.FiniteT0FastFreeSeam
public import TopologyByExample.Wip.FiniteT0FastHigmanRows
public import TopologyByExample.Wip.FiniteT0FastSphereRows

/-!
# An aspherical homology three-sphere with a free involution

Take two copies of the Higman square with its added circle. Keep the pairs
with at least one entry on the circle. Each of these entries moves under the
simultaneous factor exchange. Projection onto one of the original Higman
factors is split, so the fundamental group contains a Higman subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Function

namespace TopologyByExample.FinitePoset.HigmanAspherical.FreeSeam

open AsphericalUnion EdgePath CWComplexes Pi1Cert.Examples UpperBound SphereProduct

private theorem acyclic : AcyclicSpace Model :=
  (acyclicSpace_iff_of_homotopyEquiv project.equiv).mpr (acyclicProduct hop_acyclic hop_acyclic)

local instance : PathConnectedSpace Model := acyclic.pathConnected
local instance : PathConnectedSpace circle4Code.Space := circle4_pathConnectedSpace

/-- Two cylinders over the open circle. -/
@[expose] def unionSpace : Set (Model × Model) :=
  range rim ×ˢ univ ∪ univ ×ˢ range rim

/-- The added circle and the original square, ordered by the cylinder relation. -/
@[expose] def cylinderModel : FinitePoset.Model :=
  let h := FinitePoset.Model.ofCode hopCode
  let p := (FinitePoset.Model.ofCode circle4Code).sum (SphereProduct.product h h)
  { carrier := Model
    points := p.points
    nodup := p.nodup
    complete := p.complete
    width := p.width
    label := p.label }

/-- The two strips of the cylinder square along the added circle. -/
@[expose] def stripsModel : FinitePoset.Model :=
  cylinderModel.strips (range rim) onRim

private theorem connected : IsPathConnected (range rim) := by
  rw [isPathConnected_iff_pathConnectedSpace]
  let e := homeomorphOfOrderIso rim.orderIso
  exact e.surjective.pathConnectedSpace e.continuous

local instance : PathConnectedSpace unionSpace := by
  rw [← isPathConnected_iff_pathConnectedSpace]
  apply (connected.prod isPathConnected_univ).union (isPathConnected_univ.prod connected)
  rw [prod_inter_prod, inter_univ, univ_inter]
  exact connected.nonempty.prod connected.nonempty

local instance : AsphericalSpace unionSpace := by
  have : AsphericalSpace Model := (asphericalSpace_iff_of_homotopyEquiv project.equiv).mpr
    (prod_aspherical_iff.mpr ⟨inferInstance, inferInstance⟩)
  have : AsphericalSpace circle4Code.Space := asphericalSpace_of_heightAtMostOne (by decide +kernel)
  exact aspherical_cross rim_open rim_open connected connected
    (asphericalSpace_range rim) (asphericalSpace_range rim) rim_injective rim_injective

private theorem pi : (⟨false, false, false, true⟩ : Pi1Cert.Pi1Values).Agrees unionSpace := by
  let p := rim ⟨0, by decide⟩
  let i : C(hopCode.Space, unionSpace) := ⟨fun x ↦
    ⟨(project.i (x, x), p), Or.inr ⟨trivial, mem_range_self _⟩⟩,
    ((project.equiv.invFun.continuous.comp
      (continuous_id.prodMk continuous_id)).prodMk continuous_const).subtype_mk _⟩
  let r : C(unionSpace, hopCode.Space) := ⟨fun z ↦ (project.r z.val.1).1,
    (project.equiv.toFun.continuous.comp continuous_subtypeVal.fst).fst⟩
  refine pi1_of_higman i fun x ↦ ?_
  have left : LeftInverse (FundamentalGroup.map r (i x)) (FundamentalGroup.map i x) := by
    intro ⟨q⟩
    refine Quotient.inductionOn q fun γ ↦ ?_
    rfl
  exact left.injective

private theorem homology {R : Type} [CommRing R] [IsNoetherianRing R]
    (hz : ∀ n : ℕ, 1 ≤ n → Subsingleton (SingularHomology R Model n)) :
    Nonempty (SingularHomology R unionSpace 3 ≃ₗ[R] R) ∧
      ∀ n : ℕ, 1 ≤ n → n ≠ 3 → Subsingleton (SingularHomology R unionSpace n) :=
  circleUnion (CircleProduct.split R) (CircleProduct.first R) (CircleProduct.higher R)
    rim_open (homeomorphOfOrderIso rim.orderIso) hz

private def rotate (x : unionSpace) : unionSpace :=
  ⟨(exchange x.val.1, exchange x.val.2), x.property.imp
    (fun h ↦ ⟨(exchange_rim h.1).1, trivial⟩) (fun h ↦ ⟨trivial, (exchange_rim h.2).1⟩)⟩

private theorem twice (x : unionSpace) : rotate (rotate x) = x :=
  Subtype.ext (Prod.ext (exchange_twice _) (exchange_twice _))

private theorem moves (x : unionSpace) : rotate x ≠ x := by
  intro h
  rcases x.property with h' | h'
  · exact (exchange_rim h'.1).2 (congrArg (fun z : unionSpace ↦ z.val.1) h)
  · exact (exchange_rim h'.2).2 (congrArg (fun z : unionSpace ↦ z.val.2) h)

open PerfectWedge

theorem block : PerfectWedge.Piece unionSpace true 0 := by
  have hv := sphere_values pi (inferInstanceAs (AsphericalSpace unionSpace))
    (homology acyclic.vanish)
  have := acyclic
  have hq : RationallyAcyclicSpace Model := acyclic_rationallyAcyclic
  have eu := sphere_euler (T := unionSpace) (homology hq.vanish)
  have := hv.trivialFirstHomology.mpr rfl
  have dim : ¬ DimAtMostOneSpace unionSpace := fun _ ↦
    Bool.false_ne_true (hv.abelianFundamentalGroup.mp
      (dimAtMostOneSpace_trivialFirstHomology_abelianFundamentalGroup
        doubleOverlapCoverFreeFundamentalGroup))
  exact ⟨inferInstance, hv,
    (FiniteT0.eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero _).mp eu, dim⟩

/-- Apply the cylinder exchange to both factors. -/
def rotation : Equiv.Perm unionSpace := ⟨rotate, rotate, twice, twice⟩

theorem rotation_spec : PreservesOrder rotation ∧ (∀ z, rotation z ≠ z) ∧
    ∀ z, rotation (rotation z) = z :=
  ⟨fun _ _ ↦ and_congr (exchange_order _ _) (exchange_order _ _), moves, twice⟩

/-- A diagonal point on an open suborder is maximal if its coordinate is maximal there. -/
@[expose] def diagonal {A B : Type} [PartialOrder A] [PartialOrder B] [TopologicalSpace B]
    [Topology.IsUpperSet B] (i : A ↪o B) (hi : IsOpen (range i)) (x : A) (hx : IsMax x) :
    {z : ↥(range i ×ˢ univ ∪ univ ×ˢ range i) // IsMax z} := by
  have hm : IsMax (i x) := by
    intro y hy
    obtain ⟨t, rfl⟩ := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hi hy (mem_range_self _)
    exact i.monotone (hx (i.le_iff_le.mp hy))
  exact ⟨⟨(i x, i x), Or.inl ⟨mem_range_self _, trivial⟩⟩, fun _ h ↦ ⟨hm h.1, hm h.2⟩⟩

/-- Start at the diagonal point over vertex two of the four-point circle. -/
@[expose] def freeBlock : Free true 0 :=
  ⟨stripsModel, diagonal rim rim_open ⟨2, by decide⟩ (by
    change ∀ ⦃x : circle4Code.Space⦄, (⟨2, by decide⟩ : circle4Code.Space) ≤ x → x ≤ ⟨2, by decide⟩
    decide +kernel), rotation, block, rotation_spec.1, rotation_spec.2.1, rotation_spec.2.2⟩

theorem agrees_marked (ab : Bool) :
    (symmetrise stripsModel rotation ab).Realises (if ab then 3833603200 else 3833603072) := by
  have hv := block.homotopy
  have eu := (FiniteT0.eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero _).mpr block.number
  have dim := block.wide
  have hn : ¬ NormalSpace unionSpace := fun _ ↦ not_eulerCharacteristicZeroSpace_of_normalSpace eu
  have he : ¬ ExtremallyDisconnected unionSpace := fun _ ↦
    not_eulerCharacteristicZeroSpace_of_extremallyDisconnected eu
  let e : Equiv.Perm unionSpace := ⟨rotate, rotate, twice, twice⟩
  have ho : PreservesOrder e := fun _ _ ↦ and_congr (exchange_order _ _) (exchange_order _ _)
  have : PathConnectedSpace stripsModel.carrier := block.connected
  have h := free_agrees stripsModel hn he dim hv (iff_of_true eu (rfl : true = true))
    e ho moves twice ab
  have eq : profile ⟨false, true, false, false, true, false, false, true, true⟩ true ab true =
      wordRow32 (if ab then 3833603200 else 3833603072) := by
    funext i
    cases ab <;> fin_cases i <;> rfl
  unfold FinitePoset.Model.Realises
  rw [← eq]
  exact h

/-- Mark orbit pairs or attach twin leaves to this particular union. -/
@[expose] def witnessModel (ab : Bool) :
    Certified (if ab then 3833603200 else 3833603072) :=
  ⟨symmetrise stripsModel rotation ab, agrees_marked ab⟩

theorem witness (ab : Bool) :
    wordRow32 (if ab then 3833603200 else 3833603072) ∈ realisedRows :=
  (witnessModel ab).mem

assert_standard_axioms witness

end TopologyByExample.FinitePoset.HigmanAspherical.FreeSeam
