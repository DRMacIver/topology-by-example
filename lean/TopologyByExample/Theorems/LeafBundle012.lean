/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AttachedDispersionFan
public import TopologyByExample.Spaces.BingPart01
public import TopologyByExample.Spaces.CocountableFibreProperties
public import TopologyByExample.Spaces.ConvergingSequenceNonHausdorff
public import TopologyByExample.Spaces.CorkscrewDispersionTreeUnit
public import TopologyByExample.Spaces.CountableScottLattice
public import TopologyByExample.Spaces.FranklinRajagopalanPoint
public import TopologyByExample.Spaces.Gao
public import TopologyByExample.Spaces.MisraPart02
public import TopologyByExample.Spaces.OpenNatKhalimskyOmegaOne
public import TopologyByExample.Spaces.OpenNatTychonoffPlank
public import TopologyByExample.Spaces.OpenProblemFrontierSpaces
public import TopologyByExample.Spaces.OpenProblemLiteratureSpaces
public import TopologyByExample.Spaces.OscillatoryGraph
public import TopologyByExample.Spaces.RankExtension
public import TopologyByExample.Spaces.SparseTwin055
public import TopologyByExample.Spaces.WeakPPointDeletion
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.TailCleanupMainClosures
import TopologyByExample.Theorems.TinyBundle031
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# Additional main-property closures for small-tail base spaces

This file proves remaining main-property facts (including exact cardinalities for $\aleph_1$-sized
and continuum-sized spaces) for standalone base spaces with small unknown tails.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Cardinal
open scoped unitInterval ENNReal NNReal

namespace TopologyByExample.TailCleanup2MainClosures

/-! ### Exact cardinalities -/

private theorem aleph1_mul_aleph0 : aleph 1 * ℵ₀ = aleph 1 :=
  mul_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero

private theorem aleph0_mul_aleph1 : ℵ₀ * aleph 1 = aleph 1 :=
  mul_eq_right (aleph0_le_aleph _) (aleph0_le_aleph _) aleph0_ne_zero

private theorem aleph1_mul_aleph1 : aleph 1 * aleph 1 = aleph 1 :=
  mul_eq_self (aleph0_le_aleph _)

private theorem aleph1_add_aleph0 : aleph 1 + ℵ₀ = aleph 1 :=
  add_eq_left (aleph0_le_aleph _) (aleph0_le_aleph _)

private theorem aleph1_add_aleph1 : aleph 1 + aleph 1 = aleph 1 :=
  add_eq_left (aleph0_le_aleph _) le_rfl

private theorem aleph1_add_one : aleph 1 + 1 = aleph 1 :=
  add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))

private theorem aleph1_add_two : aleph 1 + 2 = aleph 1 :=
  add_eq_left (aleph0_le_aleph _) (ofNat_le_aleph0.trans (aleph0_le_aleph _))

private theorem aleph1_ne_zero : aleph 1 ≠ 0 :=
  (aleph0_pos.trans_le (aleph0_le_aleph 1)).ne'

private theorem mk_onePoint_omegaOne : #(OnePoint OmegaOne) = aleph 1 := by
  change #(Option OmegaOne) = aleph 1
  rw [mk_option, OrdinalCardinalities.omegaOne]
  exact aleph1_add_one

private theorem mk_onePoint_nat : #(OnePoint ℕ) = ℵ₀ := by
  change #(Option ℕ) = ℵ₀
  rw [mk_option, mk_nat, add_eq_left le_rfl one_le_aleph0]

/-- The uncountable CW-star has continuum cardinality. -/
theorem uncountableStar_cardinalityContinuum : CardinalityContinuum UncountableStar := by
  let e : UncountableStar ≃ Option (OmegaOne × Ioc (0 : ℝ) 1) :=
    { toFun := fun x ↦ match x with
        | .center => none
        | .pt i r => some (i, r)
      invFun := fun x ↦ match x with
        | none => .center
        | some (i, r) => .pt i r
      left_inv := by rintro (_ | ⟨_, _⟩) <;> rfl
      right_inv := by rintro (_ | ⟨_, _⟩) <;> rfl }
  unfold CardinalityContinuum
  rw [mk_congr e, mk_option, mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne,
    mk_Ioc_real (show (0 : ℝ) < 1 by norm_num),
    Cardinal.mul_eq_right aleph0_le_continuum aleph_one_le_continuum aleph1_ne_zero]
  exact continuum_add_nat 1

/-- The uncountable CW-bouquet of circles has continuum cardinality. -/
theorem uncountableBouquet_cardinalityContinuum : CardinalityContinuum UncountableBouquet := by
  let e : UncountableBouquet ≃ Option (OmegaOne × Ioo (0 : ℝ) 1) :=
    { toFun := fun x ↦ match x with
        | .center => none
        | .pt i r => some (i, r)
      invFun := fun x ↦ match x with
        | none => .center
        | some (i, r) => .pt i r
      left_inv := by rintro (_ | ⟨_, _⟩) <;> rfl
      right_inv := by rintro (_ | ⟨_, _⟩) <;> rfl }
  unfold CardinalityContinuum
  rw [mk_congr e, mk_option, mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne,
    mk_Ioo_real (show (0 : ℝ) < 1 by norm_num),
    Cardinal.mul_eq_right aleph0_le_continuum aleph_one_le_continuum aleph1_ne_zero]
  exact continuum_add_nat 1

/-- The Fitzpatrick–Zhou CDH non-Polish metric space has cardinality `ℵ₁`. -/
theorem fitzpatrickZhou_cardinality :
    #OpenProblemLiteratureSpaces.FitzpatrickZhouCdhNonPolishMetric = aleph 1 := by
  change #OpenProblems.Solutions.TbeOp1778.Carrier = aleph 1
  apply le_antisymm
  · have hsub : OpenProblems.Solutions.TbeOp1778.Carrier =
        ⋃ i : OmegaOne, OpenProblems.Solutions.TbeOp1778.tailClass
          (OpenProblems.Solutions.TbeOp1778.scale i) := by
      ext x; simp [OpenProblems.Solutions.TbeOp1778.Carrier,
        OpenProblems.Solutions.TbeOp1778.tailClass]
    rw [hsub]
    calc #(⋃ i : OmegaOne, OpenProblems.Solutions.TbeOp1778.tailClass
            (OpenProblems.Solutions.TbeOp1778.scale i))
      _ ≤ sum (fun i : OmegaOne ↦ #(OpenProblems.Solutions.TbeOp1778.tailClass
            (OpenProblems.Solutions.TbeOp1778.scale i))) := mk_iUnion_le_sum_mk
      _ ≤ sum (fun _ : OmegaOne ↦ ℵ₀) := sum_le_sum _ _ fun i ↦
            mk_le_aleph0_iff.mpr (OpenProblems.Solutions.TbeOp1778.countable_tailClass _).to_subtype
      _ = #OmegaOne * ℵ₀ := by rw [sum_const, lift_id, lift_id]
      _ = aleph 1 := by rw [OrdinalCardinalities.omegaOne, aleph1_mul_aleph0]
  · have hunc : Uncountable OpenProblems.Solutions.TbeOp1778.Carrier :=
      OpenProblems.Solutions.TbeOp1778.uncountable_carrier
    rw [aleph_one_le_iff]
    exact aleph0_lt_mk_iff.mpr hunc

/-- The countable-cofinality ordinals up to `ω₁ · ω` have cardinality `ℵ₁`. -/
theorem countableCofinalityOrdinals_cardinality :
    #OpenProblemFrontierSpaces.CountableCofinalityOrdinalsSpace = aleph 1 := by
  change #OpenProblems.Solutions.CountableCofinalityOrdinals.Space = aleph 1
  have hcard : lift.{1, 0} #OpenProblems.Solutions.CountableCofinalityOrdinals.Space =
      #OpenProblems.Solutions.CountableCofinalityOrdinals.Big := by
    simpa only [lift_uzero] using
      mk_congr_lift OpenProblems.Solutions.CountableCofinalityOrdinals.homeomorph.toEquiv
  suffices h : #OpenProblems.Solutions.CountableCofinalityOrdinals.Big = aleph.{1} 1 by
    have h' : lift.{1, 0} #OpenProblems.Solutions.CountableCofinalityOrdinals.Space =
        lift.{1, 0} (aleph.{0} 1) := by
      rw [hcard, h, lift_aleph, Ordinal.lift_one]
    exact lift_injective h'
  apply le_antisymm
  · have hsub : OpenProblems.Solutions.CountableCofinalityOrdinals.carrierSet ⊆
        Set.Iio (Ordinal.omega 1 * Ordinal.omega0 + 1) := fun α hα ↦ Order.lt_add_one_iff.mpr hα.1
    calc #OpenProblems.Solutions.CountableCofinalityOrdinals.Big
      _ ≤ #(Set.Iio (Ordinal.omega 1 * Ordinal.omega0 + 1)) := mk_le_mk_of_subset hsub
      _ = lift.{1, 0} (Ordinal.omega 1 * Ordinal.omega0 + 1).card := Ordinal.cardinalMk_Iio _
      _ = lift.{1, 0} (aleph 1) := by
          congr 1
          rw [Ordinal.card_add, Ordinal.card_mul, Ordinal.card_omega, Ordinal.card_omega0,
            Ordinal.card_one, aleph1_mul_aleph0]
          exact aleph1_add_one
      _ = aleph.{1} 1 := by rw [lift_aleph, Ordinal.lift_one]
  · let f : Set.Iio (Ordinal.omega 1) → OpenProblems.Solutions.CountableCofinalityOrdinals.Big :=
      fun a ↦ ⟨a.val, by
        have hlt : a.val < Ordinal.omega 1 := a.property
        refine ⟨hlt.le.trans ?_, ?_⟩
        · exact Ordinal.le_mul_left _ Ordinal.omega0_pos
        · have hc : a.val.card ≤ ℵ₀ := by
            rw [← lt_aleph_one_iff]
            exact Cardinal.lt_ord.mp (by rwa [Cardinal.ord_aleph])
          exact (Ordinal.cof_le_card _).trans hc⟩
    have hf : Injective f := fun a b hab ↦
      Subtype.ext (congrArg (fun x : OpenProblems.Solutions.CountableCofinalityOrdinals.Big ↦
        x.val) hab)
    have hle : #(Set.Iio (Ordinal.omega 1)) ≤
        #OpenProblems.Solutions.CountableCofinalityOrdinals.Big := mk_le_of_injective hf
    rwa [Ordinal.cardinalMk_Iio, Ordinal.card_omega, lift_aleph, Ordinal.lift_one] at hle

/-- The sequentially compact Tychonoff corkscrew has cardinality `ℵ₁`. -/
theorem seqCompactTychonoffCorkscrew_cardinality :
    #OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew = aleph 1 := by
  change #(TopologyByExample.DoubleJones.Space
    OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew.gluing) = aleph 1
  have hplank : #OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew.Plank =
      aleph 1 := by
    apply le_antisymm
    · calc #OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew.Plank
        _ ≤ #(OnePoint OmegaOne × OnePoint OmegaOne) := mk_set_le _
        _ = aleph 1 := by
            rw [mk_prod, lift_id, mk_onePoint_omegaOne, aleph1_mul_aleph1]
    · rw [← OrdinalCardinalities.omegaOne]
      apply mk_le_of_injective
        (f := fun a ↦
          OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew.Plank.pt a a)
      intro a b h
      have hh := congrArg (fun z :
        OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew.Plank ↦ z.val.1) h
      exact OnePoint.coe_injective hh
  let e : TopologyByExample.DoubleJones.Space
      OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew.gluing ≃
      (ℤ × OpenProblems.Solutions.RegularNotCompletelyRegular.SquareCorkscrew.Plank) ⊕ Bool :=
    { toFun := fun x ↦ match x with
        | .neg => .inr false | .pos => .inr true | .point n y => .inl (n, y)
      invFun := fun x ↦ match x with
        | .inr false => .neg | .inr true => .pos | .inl (n, y) => .point n y
      left_inv := by rintro (_ | _ | ⟨_, _⟩) <;> rfl
      right_inv := by rintro (⟨_, _⟩ | (_ | _)) <;> rfl }
  rw [mk_congr e, mk_sum, mk_prod, mk_int, hplank, mk_bool]
  simp only [lift_uzero]
  rw [aleph0_mul_aleph1]
  exact aleph1_add_two

/-- The lexicographic product `ω₁ ×ₗ ℤ` with top has cardinality `ℵ₁`. -/
theorem lexOmegaOneIntTop_cardinality :
    #OpenProblemFrontierSpaces.LexOmegaOneIntTop = aleph 1 := by
  change #(Option (Lex (OmegaOne × ℤ))) = aleph 1
  rw [mk_option, mk_congr (ofLex : Lex (OmegaOne × ℤ) ≃ OmegaOne × ℤ),
    mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne, mk_int, aleph1_mul_aleph0]
  exact aleph1_add_one

/-- The sequentially compact non-Urysohn Hausdorff space has cardinality `ℵ₁`. -/
theorem seqCompactNonUrysohnHausdorff_cardinality :
    #OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff = aleph 1 := by
  let e : OpenProblemFrontierSpaces.SeqCompactNonUrysohnHausdorff ≃
      (OmegaOne × OnePoint ℕ) ⊕ Bool :=
    { toFun := fun x ↦ match x with
        | .old p => .inl p
        | .pole b => .inr b
      invFun := fun x ↦ match x with
        | .inl p => .old p
        | .inr b => .pole b
      left_inv := by rintro (_ | _) <;> rfl
      right_inv := by rintro (_ | _) <;> rfl }
  rw [mk_congr e, mk_sum, mk_prod, lift_id, lift_id, lift_id, lift_id,
    OrdinalCardinalities.omegaOne, mk_onePoint_nat, mk_bool, aleph1_mul_aleph0]
  exact aleph1_add_two

/-- The uncountable Johnstone dcpo has cardinality `ℵ₁`. -/
theorem uncountableJohnstoneDcpo_cardinality :
    #OpenProblemFrontierSpaces.UncountableJohnstoneDcpo = aleph 1 := by
  let e : OpenProblemFrontierSpaces.UncountableJohnstoneDcpo ≃
      (OmegaOne × OmegaOne) ⊕ OmegaOne :=
    { toFun := fun x ↦ match x.val with
        | .fin α β => .inl (α, β)
        | .top α => .inr α
      invFun := fun x ↦ ⟨match x with
        | .inl (α, β) => .fin α β
        | .inr α => .top α⟩
      left_inv := fun ⟨x⟩ ↦ by cases x <;> rfl
      right_inv := by rintro (⟨_, _⟩ | _) <;> rfl }
  rw [mk_congr e, mk_sum, mk_prod, lift_id, lift_id,
    OrdinalCardinalities.omegaOne, aleph1_mul_aleph1, aleph1_add_aleph1]

/-- The open-`ℕ` extension of the Khalimsky `ω₁ + 1` space has cardinality `ℵ₁`. -/
theorem openNatKhalimskyOmegaOne_cardinality :
    #OpenNatKhalimskyOmegaOne = aleph 1 := by
  change #(KhalimskyOmegaOne ⊕ ℕ) = aleph 1
  let e : KhalimskyOmegaOne ≃ WithTop OmegaOne :=
    { toFun := KhalimskyOmegaOne.toVal
      invFun := KhalimskyOmegaOne.mk
      left_inv := fun ⟨_⟩ ↦ rfl
      right_inv := fun _ ↦ rfl }
  rw [mk_sum, lift_id, lift_id, mk_congr e, mk_nat]
  change #(Option OmegaOne) + ℵ₀ = aleph 1
  rw [mk_option, OrdinalCardinalities.omegaOne, aleph1_add_one, aleph1_add_aleph0]

/-- The open-`ℕ` extension of the Tychonoff plank has cardinality `ℵ₁`. -/
theorem openNatTychonoffPlank_cardinality :
    #OpenNatTychonoffPlank = aleph 1 := by
  change #((OnePoint OmegaOne × OnePoint ℕ) ⊕ ℕ) = aleph 1
  rw [mk_sum, mk_prod, lift_id, lift_id, lift_id, lift_id,
    mk_onePoint_omegaOne, mk_onePoint_nat, mk_nat, aleph1_mul_aleph0, aleph1_add_aleph0]

private def nodeToList : CorkscrewDispersionTree.Node PUnit → List (ℤ × DeletedTychonoffPlank)
  | .base _ => []
  | .child w k y => (k, y) :: nodeToList w

private def nodeOfList : List (ℤ × DeletedTychonoffPlank) → CorkscrewDispersionTree.Node PUnit
  | [] => .base PUnit.unit
  | p :: t => .child (nodeOfList t) p.1 p.2

/-- The corkscrew dispersion tree over a point has cardinality `ℵ₁`. -/
theorem corkscrewDispersionTreeUnit_cardinality :
    #CorkscrewDispersionTreeUnit = aleph 1 := by
  let eNode : CorkscrewDispersionTree.Node PUnit ≃ List (ℤ × DeletedTychonoffPlank) :=
    { toFun := nodeToList
      invFun := nodeOfList
      left_inv := fun w ↦ by
        induction w with
        | base u => cases u; rfl
        | child w k y ih => simp only [nodeToList, nodeOfList, ih]
      right_inv := fun l ↦ by
        induction l with
        | nil => rfl
        | cons p t ih => simp only [nodeOfList, nodeToList, Prod.mk.eta, ih] }
  let e : CorkscrewDispersionTreeUnit ≃ Option (CorkscrewDispersionTree.Node PUnit) :=
    { toFun := fun x ↦ match x with | .apex => none | .node w => some w
      invFun := fun x ↦ match x with | none => .apex | some w => .node w
      left_inv := by rintro (_ | _) <;> rfl
      right_inv := by rintro (_ | _) <;> rfl }
  have hstep : #(ℤ × DeletedTychonoffPlank) = aleph 1 := by
    rw [mk_prod, lift_id, lift_id, mk_int, OrdinalCardinalities.deletedTychonoff, aleph0_mul_aleph1]
  have hlist : #(List (ℤ × DeletedTychonoffPlank)) = aleph 1 := by
    rw [mk_list_eq_max_mk_aleph0, hstep, max_eq_left (aleph0_le_aleph _)]
  rw [mk_congr e, mk_option, mk_congr eNode, hlist]
  exact aleph1_add_one

/-- The rank extension of `ω₁` has cardinality `ℵ₁`. -/
theorem rankExtension_cardinality : #RankExtension = aleph 1 := by
  let e : RankExtension ≃ OmegaOne ⊕ Bool :=
    { toFun := fun x ↦ match x with | .pt α => .inl α | .apex b => .inr b
      invFun := fun x ↦ match x with | .inl α => .pt α | .inr b => .apex b
      left_inv := by rintro (_ | _) <;> rfl
      right_inv := by rintro (_ | _) <;> rfl }
  rw [mk_congr e, mk_sum, lift_id, lift_id, OrdinalCardinalities.omegaOne, mk_bool]
  exact aleph1_add_two

/-! ### Coherent spaces -/

/-- Gao's space is coherent: every subset of a compact set is compact. -/
theorem gao_coherentSpace : CoherentSpace Gao.Space where
  isCompact_inter K₁ K₂ hK₁ _ _ _ := by
    rw [Gao.isCompact_iff_bddBelow] at hK₁ ⊢
    exact hK₁.mono (image_mono inter_subset_left)

/-- Attaching an open point above a point of a Hausdorff space preserves coherence. -/
theorem pointAttachment_coherentSpace {X : Type*} [TopologicalSpace X] [T2Space X] (p : X) :
    CoherentSpace (PointAttachment p) where
  isCompact_inter K₁ K₂ hK₁ _ hK₂ _ := by
    have hcl : IsClosed (range (PointAttachment.base p)) :=
      (PointAttachment.isClosedEmbedding_base p).isClosed_range
    have hc₁ : IsCompact (PointAttachment.base p ⁻¹' K₁) :=
      (PointAttachment.isClosedEmbedding_base p).isCompact_preimage hK₁
    have hc₂ : IsCompact (PointAttachment.base p ⁻¹' K₂) :=
      (PointAttachment.isClosedEmbedding_base p).isCompact_preimage hK₂
    have hbase : IsCompact (PointAttachment.base p '' (PointAttachment.base p ⁻¹' (K₁ ∩ K₂))) :=
      (hc₁.inter hc₂).image (PointAttachment.continuous_base p)
    have hpt : IsCompact ((K₁ ∩ K₂) ∩ {PointAttachment.point p}) :=
      ((finite_singleton (PointAttachment.point p)).subset inter_subset_right).isCompact
    have heq : K₁ ∩ K₂ =
        PointAttachment.base p '' (PointAttachment.base p ⁻¹' (K₁ ∩ K₂)) ∪
          ((K₁ ∩ K₂) ∩ {PointAttachment.point p}) := by
      ext z
      rcases PointAttachment.eq_base_or_point p z with ⟨x, rfl⟩ | rfl
      · simp only [mem_inter_iff, mem_union, mem_image, mem_preimage, mem_singleton_iff]
        have hne : PointAttachment.base p x ≠ PointAttachment.point p := fun h ↦
          false_ne_true (congrArg (fun w : PointAttachment p ↦ w.val.2) h)
        constructor
        · intro h; exact Or.inl ⟨x, h, rfl⟩
        · rintro (⟨y, hy, hxy⟩ | ⟨h, _⟩)
          · exact (PointAttachment.isClosedEmbedding_base p).injective hxy ▸ hy
          · exact h
      · simp only [mem_inter_iff, mem_union, mem_image, mem_preimage, mem_singleton_iff]
        have hne : ∀ x, PointAttachment.base p x ≠ PointAttachment.point p := fun x h ↦
          false_ne_true (congrArg (fun w : PointAttachment p ↦ w.val.2) h)
        constructor
        · intro h; exact Or.inr ⟨h, trivial⟩
        · rintro (⟨x, _, hx⟩ | ⟨h, _⟩)
          · exact absurd hx (hne x)
          · exact h
    rw [heq]
    exact hbase.union hpt

/-- The attached dispersion fan is coherent. -/
theorem attachedDispersionFan_coherentSpace : CoherentSpace AttachedDispersionFan :=
  pointAttachment_coherentSpace KnasterKuratowski.apexPt

private theorem overlappingInterval_specLE_of_between_zero_left {x y : OverlappingInterval}
    (hxy : OverlappingInterval.toReal x ≤ OverlappingInterval.toReal y)
    (hy0 : OverlappingInterval.toReal y ≤ 0) : SpecLE x y := by
  rw [specLE_iff_forall_isOpen]
  intro U hU hxU
  induction hU with
  | basic s hs =>
    rcases hs with ⟨b, hb, rfl⟩ | ⟨a, ha, rfl⟩
    · exact lt_of_le_of_lt hy0 hb
    · exact lt_of_lt_of_le hxU hxy
  | univ => trivial
  | inter _ _ _ _ ih₁ ih₂ => exact ⟨ih₁ hxU.1, ih₂ hxU.2⟩
  | sUnion _ _ ih =>
    rcases hxU with ⟨V, hV, hxV⟩
    exact ⟨V, hV, ih V hV hxV⟩

private theorem overlappingInterval_specLE_of_between_zero_right {x y : OverlappingInterval}
    (h0y : 0 ≤ OverlappingInterval.toReal y)
    (hyx : OverlappingInterval.toReal y ≤ OverlappingInterval.toReal x) : SpecLE x y := by
  rw [specLE_iff_forall_isOpen]
  intro U hU hxU
  induction hU with
  | basic s hs =>
    rcases hs with ⟨b, hb, rfl⟩ | ⟨a, ha, rfl⟩
    · exact lt_of_le_of_lt hyx hxU
    · exact lt_of_lt_of_le ha h0y
  | univ => trivial
  | inter _ _ _ _ ih₁ ih₂ => exact ⟨ih₁ hxU.1, ih₂ hxU.2⟩
  | sUnion _ _ ih =>
    rcases hxU with ⟨V, hV, hxV⟩
    exact ⟨V, hV, ih V hV hxV⟩

private theorem overlappingInterval_exists_min_max {K : Set OverlappingInterval}
    (hK : IsCompact K) (hKsat : IsSaturated K) (hne : K.Nonempty) :
    ∃ m M : OverlappingInterval, m ∈ K ∧ M ∈ K ∧
      OverlappingInterval.toReal m ≤ 0 ∧ 0 ≤ OverlappingInterval.toReal M ∧
      K = {x | OverlappingInterval.toReal m ≤ OverlappingInterval.toReal x ∧
        OverlappingInterval.toReal x ≤ OverlappingInterval.toReal M} := by
  have hzero : OverlappingInterval.zero ∈ K := by
    obtain ⟨x₀, hx₀⟩ := hne
    refine (isSaturated_iff_forall_specLE.mp hKsat) x₀ hx₀ OverlappingInterval.zero ?_
    rw [specLE_iff_forall_isOpen]
    intro U hU hx₀U
    exact OverlappingInterval.zero_mem_of_isOpen hU ⟨x₀, hx₀U⟩
  have hbddL : BddBelow (OverlappingInterval.toReal '' K) :=
    ⟨-1, by rintro _ ⟨x, _, rfl⟩; exact (OverlappingInterval.toReal_mem x).1⟩
  have hbddU : BddAbove (OverlappingInterval.toReal '' K) :=
    ⟨1, by rintro _ ⟨x, _, rfl⟩; exact (OverlappingInterval.toReal_mem x).2⟩
  set l := sInf (OverlappingInterval.toReal '' K)
  set u := sSup (OverlappingInterval.toReal '' K)
  have hl0 : l ≤ 0 := csInf_le hbddL ⟨OverlappingInterval.zero, hzero, rfl⟩
  have h0u : 0 ≤ u := le_csSup hbddU ⟨OverlappingInterval.zero, hzero, rfl⟩
  have hl_mem : ∃ m ∈ K, OverlappingInterval.toReal m = l := by
    by_cases h0 : l = 0
    · exact ⟨OverlappingInterval.zero, hzero, h0.symm⟩
    · have hl_lt : l < 0 := lt_of_le_of_ne hl0 h0
      by_contra hno
      push Not at hno
      have hcov : K ⊆ ⋃ a : {a : ℝ // l < a ∧ a < 0},
          {x : OverlappingInterval | a.val < OverlappingInterval.toReal x} := by
        intro x hx
        have hle : l ≤ OverlappingInterval.toReal x := csInf_le hbddL ⟨x, hx, rfl⟩
        have hlt : l < OverlappingInterval.toReal x := lt_of_le_of_ne hle (Ne.symm (hno x hx))
        obtain ⟨a, hla, hax⟩ := exists_between (lt_min hlt hl_lt)
        exact mem_iUnion.mpr ⟨⟨a, hla, lt_of_lt_of_le hax (min_le_right _ _)⟩,
          lt_of_lt_of_le hax (min_le_left _ _)⟩
      obtain ⟨t, ht⟩ := hK.elim_finite_subcover
        (fun a : {a : ℝ // l < a ∧ a < 0} ↦
          {x : OverlappingInterval | a.val < OverlappingInterval.toReal x})
        (fun a ↦ OverlappingInterval.isOpen_gt a.property.2) hcov
      have htne : t.Nonempty := by
        rcases t.eq_empty_or_nonempty with rfl | h
        · obtain ⟨x₀, hx₀⟩ := hne; simpa only [Finset.not_nonempty_empty, Finset.notMem_empty,
            iUnion_of_empty, iUnion_empty, mem_empty_iff_false] using ht hx₀
        · exact h
      obtain ⟨a₀, ha₀t, ha₀min⟩ := t.exists_min_image (fun a ↦ a.val) htne
      have hlb : a₀.val ≤ l := le_csInf (hne.image _) fun r hr ↦ by
        rcases hr with ⟨x, hx, rfl⟩
        obtain ⟨a, hat, hax⟩ := mem_iUnion₂.mp (ht hx)
        exact (ha₀min a hat).trans hax.le
      exact not_lt.mpr hlb a₀.property.1
  have hu_mem : ∃ M ∈ K, OverlappingInterval.toReal M = u := by
    by_cases h0 : u = 0
    · exact ⟨OverlappingInterval.zero, hzero, h0.symm⟩
    · have h0_lt : 0 < u := lt_of_le_of_ne h0u (Ne.symm h0)
      by_contra hno
      push Not at hno
      have hcov : K ⊆ ⋃ b : {b : ℝ // 0 < b ∧ b < u},
          {x : OverlappingInterval | OverlappingInterval.toReal x < b.val} := by
        intro x hx
        have hle : OverlappingInterval.toReal x ≤ u := le_csSup hbddU ⟨x, hx, rfl⟩
        have hlt : OverlappingInterval.toReal x < u := lt_of_le_of_ne hle (hno x hx)
        obtain ⟨b, hxb, hbu⟩ := exists_between (max_lt h0_lt hlt)
        exact mem_iUnion.mpr ⟨⟨b, lt_of_le_of_lt (le_max_left _ _) hxb, hbu⟩,
          lt_of_le_of_lt (le_max_right _ _) hxb⟩
      obtain ⟨t, ht⟩ := hK.elim_finite_subcover
        (fun b : {b : ℝ // 0 < b ∧ b < u} ↦
          {x : OverlappingInterval | OverlappingInterval.toReal x < b.val})
        (fun b ↦ OverlappingInterval.isOpen_lt b.property.1) hcov
      have htne : t.Nonempty := by
        rcases t.eq_empty_or_nonempty with rfl | h
        · obtain ⟨x₀, hx₀⟩ := hne; simpa only [Finset.not_nonempty_empty, Finset.notMem_empty,
            iUnion_of_empty, iUnion_empty, mem_empty_iff_false] using ht hx₀
        · exact h
      obtain ⟨b₀, hb₀t, hb₀max⟩ := t.exists_max_image (fun b ↦ b.val) htne
      have hub : u ≤ b₀.val := csSup_le (hne.image _) fun r hr ↦ by
        rcases hr with ⟨x, hx, rfl⟩
        obtain ⟨b, hbt, hxb⟩ := mem_iUnion₂.mp (ht hx)
        exact hxb.le.trans (hb₀max b hbt)
      exact not_lt.mpr hub b₀.property.2
  obtain ⟨m, hmK, hml⟩ := hl_mem
  obtain ⟨M, hMK, hMu⟩ := hu_mem
  refine ⟨m, M, hmK, hMK, hml.symm ▸ hl0, hMu.symm ▸ h0u, ?_⟩
  ext x
  constructor
  · intro hx
    exact ⟨hml ▸ csInf_le hbddL ⟨x, hx, rfl⟩, hMu ▸ le_csSup hbddU ⟨x, hx, rfl⟩⟩
  · rintro ⟨hmx, hxM⟩
    rcases le_total (OverlappingInterval.toReal x) 0 with hx0 | h0x
    · exact (isSaturated_iff_forall_specLE.mp hKsat) m hmK x
        (overlappingInterval_specLE_of_between_zero_left hmx hx0)
    · exact (isSaturated_iff_forall_specLE.mp hKsat) M hMK x
        (overlappingInterval_specLE_of_between_zero_right h0x hxM)

/-- The overlapping interval topology is coherent. -/
theorem overlappingInterval_coherentSpace : CoherentSpace OverlappingInterval where
  isCompact_inter K₁ K₂ hK₁ hS₁ hK₂ hS₂ := by
    rcases (K₁ ∩ K₂).eq_empty_or_nonempty with hemp | hne
    · rw [hemp]; exact isCompact_empty
    obtain ⟨m₁, M₁, _, _, hm₁0, h0M₁, hK₁eq⟩ :=
      overlappingInterval_exists_min_max hK₁ hS₁ ⟨hne.some, hne.some_mem.1⟩
    obtain ⟨m₂, M₂, _, _, hm₂0, h0M₂, hK₂eq⟩ :=
      overlappingInterval_exists_min_max hK₂ hS₂ ⟨hne.some, hne.some_mem.2⟩
    let m := if OverlappingInterval.toReal m₁ ≤ OverlappingInterval.toReal m₂ then m₂ else m₁
    let M := if OverlappingInterval.toReal M₁ ≤ OverlappingInterval.toReal M₂ then M₁ else M₂
    have hm_mem : m ∈ K₁ ∩ K₂ := by
      rw [hK₁eq, hK₂eq]
      dsimp only [m]
      split_ifs with h
      · exact ⟨⟨h, hm₂0.trans h0M₁⟩, ⟨le_rfl, hm₂0.trans h0M₂⟩⟩
      · have h' := le_of_not_ge h
        exact ⟨⟨le_rfl, hm₁0.trans h0M₁⟩, ⟨h', hm₁0.trans h0M₂⟩⟩
    have hM_mem : M ∈ K₁ ∩ K₂ := by
      rw [hK₁eq, hK₂eq]
      dsimp only [M]
      split_ifs with h
      · exact ⟨⟨hm₁0.trans h0M₁, le_rfl⟩, ⟨hm₂0.trans h0M₁, h⟩⟩
      · have h' := le_of_not_ge h
        exact ⟨⟨hm₁0.trans h0M₂, h'⟩, ⟨hm₂0.trans h0M₂, le_rfl⟩⟩
    refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i, hmi⟩ := mem_iUnion.mp (hcov hm_mem)
    obtain ⟨j, hMj⟩ := mem_iUnion.mp (hcov hM_mem)
    classical
    refine ⟨{i, j}, fun x hx ↦ ?_⟩
    rw [hK₁eq, hK₂eq] at hx
    have hmx : OverlappingInterval.toReal m ≤ OverlappingInterval.toReal x := by
      dsimp only [m]; split_ifs <;> [exact hx.2.1; exact hx.1.1]
    have hxM : OverlappingInterval.toReal x ≤ OverlappingInterval.toReal M := by
      dsimp only [M]; split_ifs <;> [exact hx.1.2; exact hx.2.2]
    rcases le_total (OverlappingInterval.toReal x) 0 with hx0 | h0x
    · exact mem_iUnion₂.mpr ⟨i, by simp only [Finset.mem_insert, Finset.mem_singleton, true_or],
        specLE_iff_forall_isOpen.mp (overlappingInterval_specLE_of_between_zero_left hmx hx0)
          (U i) (hUo i) hmi⟩
    · exact mem_iUnion₂.mpr ⟨j, by simp only [Finset.mem_insert, Finset.mem_singleton, or_true],
        specLE_iff_forall_isOpen.mp (overlappingInterval_specLE_of_between_zero_right h0x hxM)
          (U j) (hUo j) hMj⟩

private def interlockingBasic (n : ℕ) : Set InterlockingInterval :=
  {y | InterlockingInterval.toReal y < (n : ℝ)⁻¹}

private theorem interlockingInterval_isOpen_basic {n : ℕ} (hn : 2 ≤ n) :
    IsOpen (interlockingBasic n) := by
  have heq : interlockingBasic n = InterlockingInterval.S 1 ∩ InterlockingInterval.S n := by
    ext y
    simp only [interlockingBasic, InterlockingInterval.S, mem_inter_iff, mem_ofPred_eq]
    constructor
    · intro hy
      have h1 : InterlockingInterval.toReal y < 1 :=
        lt_of_lt_of_le hy (by
          rw [inv_le_one_iff₀]; right; exact_mod_cast (by omega : 1 ≤ n))
      exact ⟨Or.inl (by simpa only [Nat.cast_one, inv_one] using h1), Or.inl hy⟩
    · rintro ⟨h1, hn'⟩
      rcases hn' with h | ⟨hgt, _⟩
      · exact h
      · rcases h1 with hlt | ⟨_, hlt2⟩
        · have : (2 : ℝ) < InterlockingInterval.toReal y :=
            lt_of_le_of_lt (by exact_mod_cast hn) hgt
          have : ((1 : ℕ) : ℝ)⁻¹ = 1 := by norm_num
          linarith
        · have : (2 : ℝ) < InterlockingInterval.toReal y :=
            lt_of_le_of_lt (by exact_mod_cast hn) hgt
          have : ((1 : ℕ) : ℝ) + 1 = 2 := by norm_num
          linarith
  rw [heq]
  exact (InterlockingInterval.isOpen_S (by omega)).inter (InterlockingInterval.isOpen_S (by omega))

private theorem interlockingInterval_isCompact_S {n : ℕ} (hn : 0 < n) :
    IsCompact (InterlockingInterval.S n) := by
  let x : InterlockingInterval :=
    InterlockingInterval.mk ((n : ℝ) + 1 / 2) n (by linarith) (by linarith)
  have hx : (n : ℝ) < InterlockingInterval.toReal x ∧ InterlockingInterval.toReal x < n + 1 :=
    ⟨by change (n : ℝ) < (n : ℝ) + 1 / 2; linarith,
     by change (n : ℝ) + 1 / 2 < (n : ℝ) + 1; linarith⟩
  have hxS : x ∈ InterlockingInterval.S n := Or.inr hx
  refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
  obtain ⟨i, hxi⟩ := mem_iUnion.mp (hcov hxS)
  refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, by simp only [Finset.mem_singleton], ?_⟩⟩
  have hmem : U i ∈ 𝓝 x := (hUo i).mem_nhds hxi
  rw [InterlockingInterval.nhds_eq_principal_S hn hx.1 hx.2, mem_principal] at hmem
  exact hmem hy

private theorem interlockingInterval_isCompact_basic {n : ℕ} (hn : 2 ≤ n) :
    IsCompact (interlockingBasic n) := by
  have hn_pos : (0 : ℝ) < n := by exact_mod_cast (by omega : 0 < n)
  have hn2_real : (2 : ℝ) ≤ n := by exact_mod_cast hn
  let r : ℝ := ((n : ℝ) + 1 / 2)⁻¹
  have hr_pos : 0 < r := inv_pos.mpr (by linarith)
  have hr_lt1 : r < 1 := by
    rw [inv_lt_one_iff₀]; right; linarith
  let x : InterlockingInterval := InterlockingInterval.mk r 0 (by simpa using hr_pos)
    (by simpa only [CharP.cast_eq_zero, zero_add] using hr_lt1)
  have hx_mem : x ∈ interlockingBasic n := by
    change r < (n : ℝ)⁻¹
    exact inv_strictAnti₀ hn_pos (by linarith)
  have hspec : ∀ y ∈ interlockingBasic n, SpecLE x y := by
    intro y hy
    rw [specLE_iff_forall_isOpen]
    intro U hU hxU
    induction hU with
    | basic s hs =>
      rcases hs with ⟨m, hm, rfl⟩
      rcases hxU with hx_lt | ⟨hx_gt, _⟩
      · left
        have hmn : m ≤ n := by
          by_contra hlt
          push Not at hlt
          have h1 : (n : ℝ) + 1 ≤ m := by exact_mod_cast hlt
          have h2 : (m : ℝ)⁻¹ < r := inv_strictAnti₀ (by linarith) (by linarith)
          exact not_lt.mpr h2.le hx_lt
        have hm_pos : (0 : ℝ) < m := by exact_mod_cast hm
        exact lt_of_lt_of_le hy (inv_anti₀ hm_pos (by exact_mod_cast hmn))
      · exfalso
        have : (1 : ℝ) ≤ m := by exact_mod_cast hm
        have : InterlockingInterval.toReal x < 1 := hr_lt1
        linarith
    | univ => trivial
    | inter _ _ _ _ ih₁ ih₂ => exact ⟨ih₁ hxU.1, ih₂ hxU.2⟩
    | sUnion _ _ ih =>
      rcases hxU with ⟨V, hV, hxV⟩
      exact ⟨V, hV, ih V hV hxV⟩
  refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
  obtain ⟨i, hxi⟩ := mem_iUnion.mp (hcov hx_mem)
  refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, by simp only [Finset.mem_singleton], ?_⟩⟩
  exact specLE_iff_forall_isOpen.mp (hspec y hy) (U i) (hUo i) hxi

private theorem interlockingInterval_exists_nhd_basic (x : InterlockingInterval) :
    ∃ B : Set InterlockingInterval, IsOpen B ∧ x ∈ B ∧ (∀ y ∈ B, SpecLE x y) ∧
      ((∃ n ≥ 1, B = InterlockingInterval.S n) ∨ (∃ n ≥ 2, B = interlockingBasic n)) := by
  by_cases hx1 : 1 < InterlockingInterval.toReal x
  · obtain ⟨n, hn, h1, h2⟩ := InterlockingInterval.exists_mem_Ioo x hx1
    refine ⟨InterlockingInterval.S n, InterlockingInterval.isOpen_S hn, Or.inr ⟨h1, h2⟩, ?_,
      Or.inl ⟨n, hn, rfl⟩⟩
    intro y hy
    rw [specLE_iff_forall_isOpen]
    intro U hU hxU
    have hmem : U ∈ 𝓝 x := hU.mem_nhds hxU
    rw [InterlockingInterval.nhds_eq_principal_S hn h1 h2, mem_principal] at hmem
    exact hmem hy
  · have hx_lt1 : InterlockingInterval.toReal x < 1 :=
      lt_of_le_of_ne (not_lt.mp hx1) (by simpa using InterlockingInterval.toReal_ne_intCast x 1)
    by_cases hx2 : (2 : ℝ)⁻¹ ≤ InterlockingInterval.toReal x
    · refine ⟨InterlockingInterval.S 1, InterlockingInterval.isOpen_S (by omega),
        Or.inl (by simpa only [Nat.cast_one, inv_one] using hx_lt1), ?_, Or.inl ⟨1, le_rfl, rfl⟩⟩
      intro y hy
      rw [specLE_iff_forall_isOpen]
      intro U hU hxU
      induction hU with
      | basic s hs =>
        rcases hs with ⟨m, hm, rfl⟩
        rcases hxU with hxm | ⟨hxm, _⟩
        · have hm1 : m = 1 := by
            by_contra hne
            have h2m : (2 : ℝ) ≤ m := by exact_mod_cast (by omega : 2 ≤ m)
            have : (m : ℝ)⁻¹ ≤ (2 : ℝ)⁻¹ := inv_anti₀ (by norm_num) h2m
            linarith
          subst hm1; exact hy
        · exfalso
          have : (1 : ℝ) ≤ m := by exact_mod_cast hm
          linarith
      | univ => trivial
      | inter _ _ _ _ ih₁ ih₂ => exact ⟨ih₁ hxU.1, ih₂ hxU.2⟩
      | sUnion _ _ ih =>
        rcases hxU with ⟨V, hV, hxV⟩
        exact ⟨V, hV, ih V hV hxV⟩
    · have hx_lt2 : InterlockingInterval.toReal x < (2 : ℝ)⁻¹ := not_le.mp hx2
      have hpos : 0 < InterlockingInterval.toReal x := InterlockingInterval.toReal_pos x
      obtain ⟨k, hk⟩ := exists_nat_gt (InterlockingInterval.toReal x)⁻¹
      let Sfin : Finset ℕ := (Finset.range (k + 1)).filter
        (fun m ↦ 0 < m ∧ InterlockingInterval.toReal x < (m : ℝ)⁻¹)
      have h2mem : 2 ∈ Sfin := by
        simp only [Sfin, Finset.mem_filter, Finset.mem_range]
        have h2lt : (2 : ℝ) < (InterlockingInterval.toReal x)⁻¹ := by
          rw [lt_inv_comm₀ (by norm_num) hpos]; exact hx_lt2
        have h2k : 2 < k := by exact_mod_cast h2lt.trans hk
        exact ⟨by omega, by omega, hx_lt2⟩
      set n := Sfin.max' ⟨2, h2mem⟩
      have hn_mem : n ∈ Sfin := Finset.max'_mem Sfin ⟨2, h2mem⟩
      have hn2 : 2 ≤ n := Finset.le_max' Sfin 2 h2mem
      have hxn : InterlockingInterval.toReal x < (n : ℝ)⁻¹ := (Finset.mem_filter.mp hn_mem).2.2
      refine ⟨interlockingBasic n, interlockingInterval_isOpen_basic hn2, hxn, ?_,
        Or.inr ⟨n, hn2, rfl⟩⟩
      intro y hy
      rw [specLE_iff_forall_isOpen]
      intro U hU hxU
      induction hU with
      | basic s hs =>
        rcases hs with ⟨m, hm, rfl⟩
        rcases hxU with hxm | ⟨hxm, _⟩
        · left
          have hmk : m < k + 1 := by
            have h1 : (m : ℝ) < (InterlockingInterval.toReal x)⁻¹ := by
              rw [lt_inv_comm₀ (by exact_mod_cast hm) hpos]; exact hxm
            have : m < k := by exact_mod_cast h1.trans hk
            omega
          have hmn : m ≤ n := Finset.le_max' Sfin m
            (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hmk, hm, hxm⟩)
          exact lt_of_lt_of_le hy (inv_anti₀ (by exact_mod_cast hm) (by exact_mod_cast hmn))
        · exfalso
          have : (1 : ℝ) ≤ m := by exact_mod_cast hm
          linarith
      | univ => trivial
      | inter _ _ _ _ ih₁ ih₂ => exact ⟨ih₁ hxU.1, ih₂ hxU.2⟩
      | sUnion _ _ ih =>
        rcases hxU with ⟨V, hV, hxV⟩
        exact ⟨V, hV, ih V hV hxV⟩

/-- The interlocking interval topology is coherent. -/
theorem interlockingInterval_coherentSpace : CoherentSpace InterlockingInterval where
  isCompact_inter K₁ K₂ hK₁ hS₁ hK₂ hS₂ := by
    have decomp : ∀ K : Set InterlockingInterval, IsCompact K → IsSaturated K →
        ∃ (F : Finset (Set InterlockingInterval)), K = ⋃ B ∈ F, B ∧
          ∀ B ∈ F, (∃ n ≥ 1, B = InterlockingInterval.S n) ∨
            (∃ n ≥ 2, B = interlockingBasic n) := by
      intro K hK hS
      choose B hBo hxB hBspec hBform using interlockingInterval_exists_nhd_basic
      have hBsub : ∀ x ∈ K, B x ⊆ K := fun x hx y hy ↦
        (isSaturated_iff_forall_specLE.mp hS) x hx y (hBspec x y hy)
      have hcov : K ⊆ ⋃ x : K, B x.val := fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxB x⟩
      obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : K ↦ B x.val) (fun x ↦ hBo x.val) hcov
      classical
      refine ⟨t.image (fun x : K ↦ B x.val), ?_, ?_⟩
      · ext y
        simp only [mem_iUnion, Finset.mem_image]
        constructor
        · intro hy
          obtain ⟨x, hxt, hyB⟩ := mem_iUnion₂.mp (ht hy)
          exact ⟨B x.val, ⟨x, hxt, rfl⟩, hyB⟩
        · rintro ⟨_, ⟨x, _, rfl⟩, hyB⟩
          exact hBsub x.val x.property hyB
      · intro C hC
        obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hC
        exact hBform x.val
    obtain ⟨F₁, hF₁, hF₁form⟩ := decomp K₁ hK₁ hS₁
    obtain ⟨F₂, hF₂, hF₂form⟩ := decomp K₂ hK₂ hS₂
    have hinter_compact : ∀ B₁ ∈ F₁, ∀ B₂ ∈ F₂, IsCompact (B₁ ∩ B₂) := by
      intro B₁ hB₁ B₂ hB₂
      rcases hF₁form B₁ hB₁ with ⟨n₁, hn₁, rfl⟩ | ⟨n₁, hn₁, rfl⟩ <;>
        rcases hF₂form B₂ hB₂ with ⟨n₂, hn₂, rfl⟩ | ⟨n₂, hn₂, rfl⟩
      · by_cases heq : n₁ = n₂
        · subst heq; rw [inter_self]; exact interlockingInterval_isCompact_S hn₁
        · have hmax : 2 ≤ max n₁ n₂ := by omega
          have heq' : InterlockingInterval.S n₁ ∩ InterlockingInterval.S n₂ =
              interlockingBasic (max n₁ n₂) := by
            ext y
            simp only [InterlockingInterval.S, interlockingBasic, mem_inter_iff, mem_ofPred_eq]
            constructor
            · rintro ⟨h1, h2⟩
              rcases h1 with h1 | ⟨a1, b1⟩ <;> rcases h2 with h2 | ⟨a2, b2⟩
              · rcases le_total n₁ n₂ with hle | hle
                · rw [max_eq_right hle]; exact h2
                · rw [max_eq_left hle]; exact h1
              · exfalso
                have : (n₁ : ℝ)⁻¹ ≤ 1 := by
                  rw [inv_le_one_iff₀]; right; exact_mod_cast hn₁
                have : (1 : ℝ) ≤ n₂ := by exact_mod_cast hn₂
                linarith
              · exfalso
                have : (n₂ : ℝ)⁻¹ ≤ 1 := by
                  rw [inv_le_one_iff₀]; right; exact_mod_cast hn₂
                have : (1 : ℝ) ≤ n₁ := by exact_mod_cast hn₁
                linarith
              · exfalso
                rcases lt_or_gt_of_ne heq with hlt | hlt
                · have : (n₁ : ℝ) + 1 ≤ n₂ := by exact_mod_cast hlt
                  linarith
                · have : (n₂ : ℝ) + 1 ≤ n₁ := by exact_mod_cast hlt
                  linarith
            · intro hy
              exact ⟨Or.inl (lt_of_lt_of_le hy
                  (inv_anti₀ (by exact_mod_cast hn₁) (by exact_mod_cast le_max_left n₁ n₂))),
                Or.inl (lt_of_lt_of_le hy
                  (inv_anti₀ (by exact_mod_cast hn₂) (by exact_mod_cast le_max_right n₁ n₂)))⟩
          rw [heq']; exact interlockingInterval_isCompact_basic hmax
      · have hmax : 2 ≤ max n₁ n₂ := le_trans hn₂ (le_max_right _ _)
        have heq' : InterlockingInterval.S n₁ ∩ interlockingBasic n₂ =
            interlockingBasic (max n₁ n₂) := by
          ext y
          simp only [InterlockingInterval.S, interlockingBasic, mem_inter_iff, mem_ofPred_eq]
          constructor
          · rintro ⟨h1, h2⟩
            rcases h1 with h1 | ⟨a1, _⟩
            · rcases le_total n₁ n₂ with hle | hle
              · rw [max_eq_right hle]; exact h2
              · rw [max_eq_left hle]; exact h1
            · exfalso
              have : (n₂ : ℝ)⁻¹ ≤ 1 := by
                rw [inv_le_one_iff₀]; right; exact_mod_cast (by omega : 1 ≤ n₂)
              have : (1 : ℝ) ≤ n₁ := by exact_mod_cast hn₁
              linarith
          · intro hy
            exact ⟨Or.inl (lt_of_lt_of_le hy
                (inv_anti₀ (by exact_mod_cast hn₁) (by exact_mod_cast le_max_left n₁ n₂))),
              lt_of_lt_of_le hy
                (inv_anti₀ (by exact_mod_cast (by omega : 0 < n₂))
                  (by exact_mod_cast le_max_right n₁ n₂))⟩
        rw [heq']; exact interlockingInterval_isCompact_basic hmax
      · have hmax : 2 ≤ max n₁ n₂ := le_trans hn₁ (le_max_left _ _)
        have heq' : interlockingBasic n₁ ∩ InterlockingInterval.S n₂ =
            interlockingBasic (max n₁ n₂) := by
          ext y
          simp only [InterlockingInterval.S, interlockingBasic, mem_inter_iff, mem_ofPred_eq]
          constructor
          · rintro ⟨h1, h2⟩
            rcases h2 with h2 | ⟨a2, _⟩
            · rcases le_total n₁ n₂ with hle | hle
              · rw [max_eq_right hle]; exact h2
              · rw [max_eq_left hle]; exact h1
            · exfalso
              have : (n₁ : ℝ)⁻¹ ≤ 1 := by
                rw [inv_le_one_iff₀]; right; exact_mod_cast (by omega : 1 ≤ n₁)
              have : (1 : ℝ) ≤ n₂ := by exact_mod_cast hn₂
              linarith
          · intro hy
            exact ⟨lt_of_lt_of_le hy
                (inv_anti₀ (by exact_mod_cast (by omega : 0 < n₁))
                  (by exact_mod_cast le_max_left n₁ n₂)),
              Or.inl (lt_of_lt_of_le hy
                (inv_anti₀ (by exact_mod_cast hn₂) (by exact_mod_cast le_max_right n₁ n₂)))⟩
        rw [heq']; exact interlockingInterval_isCompact_basic hmax
      · have hmax : 2 ≤ max n₁ n₂ := le_trans hn₁ (le_max_left _ _)
        have heq' : interlockingBasic n₁ ∩ interlockingBasic n₂ =
            interlockingBasic (max n₁ n₂) := by
          ext y
          simp only [interlockingBasic, mem_inter_iff, mem_ofPred_eq]
          constructor
          · rintro ⟨h1, h2⟩
            rcases le_total n₁ n₂ with hle | hle
            · rw [max_eq_right hle]; exact h2
            · rw [max_eq_left hle]; exact h1
          · intro hy
            exact ⟨lt_of_lt_of_le hy
                (inv_anti₀ (by exact_mod_cast (by omega : 0 < n₁))
                  (by exact_mod_cast le_max_left n₁ n₂)),
              lt_of_lt_of_le hy
                (inv_anti₀ (by exact_mod_cast (by omega : 0 < n₂))
                  (by exact_mod_cast le_max_right n₁ n₂))⟩
        rw [heq']; exact interlockingInterval_isCompact_basic hmax
    rw [hF₁, hF₂]
    have hdist : (⋃ B₁ ∈ F₁, B₁) ∩ (⋃ B₂ ∈ F₂, B₂) =
        ⋃ B₁ ∈ F₁, ⋃ B₂ ∈ F₂, (B₁ ∩ B₂) := by
      ext y
      simp only [mem_inter_iff, mem_iUnion, exists_prop]
      exact ⟨fun ⟨⟨B₁, h1, hy1⟩, ⟨B₂, h2, hy2⟩⟩ ↦ ⟨B₁, h1, B₂, h2, hy1, hy2⟩,
        fun ⟨B₁, h1, B₂, h2, hy1, hy2⟩ ↦ ⟨⟨B₁, h1, hy1⟩, ⟨B₂, h2, hy2⟩⟩⟩
    rw [hdist]
    exact F₁.isCompact_biUnion fun B₁ hB₁ ↦
      F₂.isCompact_biUnion fun B₂ hB₂ ↦ hinter_compact B₁ hB₁ B₂ hB₂

/-- Open extension preserves coherence. -/
theorem openExtension_coherentSpace {X : Type*} [TopologicalSpace X] [CoherentSpace X] :
    CoherentSpace (OpenExtension X) where
  isCompact_inter K₁ K₂ hK₁ hS₁ hK₂ hS₂ := by
    by_cases h1 : (OpenExtension.point : OpenExtension X) ∈ K₁
    · have huniv : K₁ = Set.univ := by
        apply eq_univ_of_forall fun y ↦ (isSaturated_iff_forall_specLE.mp hS₁) _ h1 y ?_
        rw [specLE_iff_forall_isOpen]
        intro U hU hpt
        rw [OpenExtension.eq_univ_of_isOpen_of_point_mem hU hpt]
        trivial
      rw [huniv, univ_inter]; exact hK₂
    · by_cases h2 : (OpenExtension.point : OpenExtension X) ∈ K₂
      · have huniv : K₂ = Set.univ := by
          apply eq_univ_of_forall fun y ↦ (isSaturated_iff_forall_specLE.mp hS₂) _ h2 y ?_
          rw [specLE_iff_forall_isOpen]
          intro U hU hpt
          rw [OpenExtension.eq_univ_of_isOpen_of_point_mem hU hpt]
          trivial
        rw [huniv, inter_univ]; exact hK₁
      · let A₁ : Set X := OpenExtension.some ⁻¹' K₁
        let A₂ : Set X := OpenExtension.some ⁻¹' K₂
        have hA₁K : OpenExtension.some '' A₁ = K₁ := OpenExtension.image_some_preimage_some h1
        have hA₂K : OpenExtension.some '' A₂ = K₂ := OpenExtension.image_some_preimage_some h2
        have hA₁c : IsCompact A₁ :=
          (OpenExtension.isEmbedding_some.isCompact_iff).mpr (hA₁K.symm ▸ hK₁)
        have hA₂c : IsCompact A₂ :=
          (OpenExtension.isEmbedding_some.isCompact_iff).mpr (hA₂K.symm ▸ hK₂)
        have hA₁s : IsSaturated A₁ := isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦
          (isSaturated_iff_forall_specLE.mp hS₁) _ hx _
            (specLE_iff_forall_isOpen.mpr fun U hU hmem ↦
              specLE_iff_forall_isOpen.mp hxy (OpenExtension.some ⁻¹' U)
                (hU.preimage OpenExtension.continuous_some) hmem)
        have hA₂s : IsSaturated A₂ := isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦
          (isSaturated_iff_forall_specLE.mp hS₂) _ hx _
            (specLE_iff_forall_isOpen.mpr fun U hU hmem ↦
              specLE_iff_forall_isOpen.mp hxy (OpenExtension.some ⁻¹' U)
                (hU.preimage OpenExtension.continuous_some) hmem)
        have hinter : K₁ ∩ K₂ = OpenExtension.some '' (A₁ ∩ A₂) := by
          rw [← hA₁K, ← hA₂K, image_inter OpenExtension.some_injective]
        rw [hinter]
        exact (CoherentSpace.isCompact_inter A₁ A₂ hA₁c hA₁s hA₂c hA₂s).image
          OpenExtension.continuous_some

/-- The product of `WithUpper ℕ` with any compact Hausdorff space is coherent. -/
theorem withUpper_nat_prod_coherentSpace {Y : Type*} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] : CoherentSpace (WithUpper ℕ × Y) where
  isCompact_inter K₁ K₂ hK₁ hS₁ hK₂ hS₂ := by
    have hupper_open : ∀ {V : Set (WithUpper ℕ)}, IsOpen V →
        ∀ {a b : WithUpper ℕ}, a ∈ V → WithUpper.ofUpper a ≤ WithUpper.ofUpper b → b ∈ V := by
      intro V hVo a b ha hab
      exact (Topology.IsUpper.isUpperSet_of_isOpen hVo) hab ha
    have hspec_up : ∀ (n m : ℕ) (y : Y), n ≤ m →
        SpecLE ((WithUpper.toUpper n, y) : WithUpper ℕ × Y) (WithUpper.toUpper m, y) := by
      intro n m y hnm
      rw [specLE_iff_forall_isOpen]
      intro U hU hmem
      obtain ⟨V, W, hVo, _, hnV, hyW, hVW⟩ := isOpen_prod_iff.mp hU _ _ hmem
      exact hVW ⟨hupper_open hVo hnV hnm, hyW⟩
    have hsat_up : ∀ (K : Set (WithUpper ℕ × Y)), IsSaturated K →
        ∀ {n m : ℕ} {y : Y}, (WithUpper.toUpper n, y) ∈ K → n ≤ m →
          (WithUpper.toUpper m, y) ∈ K := fun K hS n m y h hnm ↦
      (isSaturated_iff_forall_specLE.mp hS) _ h _ (hspec_up n m y hnm)
    have hslice_closed : ∀ (K : Set (WithUpper ℕ × Y)), IsCompact K → IsSaturated K →
        ∀ n : ℕ, IsClosed {y : Y | (WithUpper.toUpper n, y) ∈ K} := by
      intro K hK hS n
      have hopen : IsOpen {p : WithUpper ℕ × Y | n < WithUpper.ofUpper p.1} :=
        (isOpen_Ioi (a := WithUpper.toUpper n)).preimage continuous_fst
      have hcomp : IsCompact (K ∩ {p : WithUpper ℕ × Y | WithUpper.ofUpper p.1 ≤ n}) := by
        have hcl : IsClosed {p : WithUpper ℕ × Y | WithUpper.ofUpper p.1 ≤ n} := by
          have : ({p : WithUpper ℕ × Y | n < WithUpper.ofUpper p.1})ᶜ =
              {p : WithUpper ℕ × Y | WithUpper.ofUpper p.1 ≤ n} := by
            ext p; simp only [mem_compl_iff, mem_ofPred_eq, not_lt]
          rw [← this]
          exact hopen.isClosed_compl
        exact hK.inter_right hcl
      have heq : {y : Y | (WithUpper.toUpper n, y) ∈ K} =
          Prod.snd '' (K ∩ {p : WithUpper ℕ × Y | WithUpper.ofUpper p.1 ≤ n}) := by
        ext y
        simp only [mem_ofPred_eq, mem_image, mem_inter_iff, Prod.exists]
        constructor
        · intro hy; exact ⟨WithUpper.toUpper n, y, ⟨hy, le_rfl⟩, rfl⟩
        · rintro ⟨a, y', ⟨haK, han⟩, rfl⟩
          exact hsat_up K hS haK han
      rw [heq]
      exact (hcomp.image continuous_snd).isClosed
    have hproj : Prod.snd '' (K₁ ∩ K₂) = (Prod.snd '' K₁) ∩ (Prod.snd '' K₂) := by
      ext y
      simp only [mem_image, mem_inter_iff, Prod.exists]
      constructor
      · rintro ⟨a, y', ⟨h1, h2⟩, rfl⟩
        exact ⟨⟨a, y', h1, rfl⟩, ⟨a, y', h2, rfl⟩⟩
      · rintro ⟨⟨a₁, _, h1, rfl⟩, ⟨a₂, _, h2, rfl⟩⟩
        let n := max (WithUpper.ofUpper a₁) (WithUpper.ofUpper a₂)
        exact ⟨WithUpper.toUpper n, _,
          ⟨hsat_up K₁ hS₁ h1 (le_max_left _ _), hsat_up K₂ hS₂ h2 (le_max_right _ _)⟩, rfl⟩
    have hLcomp : IsCompact (Prod.snd '' (K₁ ∩ K₂)) := by
      rw [hproj]
      exact (hK₁.image continuous_snd).inter (hK₂.image continuous_snd)
    refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
    have hex : ∀ y ∈ Prod.snd '' (K₁ ∩ K₂),
        ∃ (i : ι) (n : ℕ) (V : Set Y), IsOpen V ∧ y ∈ V ∧
          {a : WithUpper ℕ | n ≤ WithUpper.ofUpper a} ×ˢ V ⊆ U i := by
      rintro y ⟨⟨a, y'⟩, hmem, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hmem)
      obtain ⟨W, V, hWo, hVo, haW, hyV, hWV⟩ := isOpen_prod_iff.mp (hUo i) a y' hi
      refine ⟨i, WithUpper.ofUpper a, V, hVo, hyV, fun p hp ↦ hWV ⟨?_, hp.2⟩⟩
      exact hupper_open hWo haW hp.1
    choose idx n_of V_of hVo hyV hVsub using hex
    have hLcov : Prod.snd '' (K₁ ∩ K₂) ⊆ ⋃ y : Prod.snd '' (K₁ ∩ K₂), V_of y.val y.property :=
      fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, hyV y hy⟩
    obtain ⟨t, ht⟩ := hLcomp.elim_finite_subcover
      (fun y : Prod.snd '' (K₁ ∩ K₂) ↦ V_of y.val y.property)
      (fun y ↦ hVo y.val y.property) hLcov
    classical
    let N : ℕ := t.sup (fun y ↦ n_of y.val y.property)
    have hlow : ∀ m < N, IsCompact
        ((K₁ ∩ K₂) ∩ {p : WithUpper ℕ × Y | WithUpper.ofUpper p.1 = m}) := by
      intro m _
      let S_m : Set Y := {y | (WithUpper.toUpper m, y) ∈ K₁ ∩ K₂}
      have hSm_cl : IsClosed S_m :=
        (hslice_closed K₁ hK₁ hS₁ m).inter (hslice_closed K₂ hK₂ hS₂ m)
      have heq : (K₁ ∩ K₂) ∩ {p : WithUpper ℕ × Y | WithUpper.ofUpper p.1 = m} =
          (fun y : Y ↦ (WithUpper.toUpper m, y)) '' S_m := by
        ext ⟨a, y⟩
        simp only [S_m, mem_inter_iff, mem_ofPred_eq, mem_image, Prod.mk.injEq]
        constructor
        · rintro ⟨hmem, rfl⟩; exact ⟨y, hmem, rfl, rfl⟩
        · rintro ⟨y', hmem, ha, rfl⟩; exact ⟨ha ▸ hmem, ha ▸ rfl⟩
      rw [heq]
      exact hSm_cl.isCompact.image (continuous_const.prodMk continuous_id)
    have hrem_comp : IsCompact
        (⋃ m ∈ Finset.range N, (K₁ ∩ K₂) ∩ {p : WithUpper ℕ × Y | WithUpper.ofUpper p.1 = m}) :=
      (Finset.range N).isCompact_biUnion fun m hm ↦ hlow m (Finset.mem_range.mp hm)
    obtain ⟨s, hs⟩ := hrem_comp.elim_finite_subcover U hUo
      (iUnion₂_subset fun m _ ↦ inter_subset_left.trans hcov)
    refine ⟨t.image (fun y ↦ idx y.val y.property) ∪ s, fun p hp ↦ ?_⟩
    by_cases hN : N ≤ WithUpper.ofUpper p.1
    · obtain ⟨y, hyt, hpy⟩ := mem_iUnion₂.mp (ht ⟨p, hp, rfl⟩)
      have hny : n_of y.val y.property ≤ WithUpper.ofUpper p.1 :=
        (Finset.le_sup hyt).trans hN
      exact mem_iUnion₂.mpr ⟨idx y.val y.property,
        Finset.mem_union_left _ (Finset.mem_image_of_mem _ hyt),
        hVsub y.val y.property ⟨hny, hpy⟩⟩
    · have hlt : WithUpper.ofUpper p.1 < N := not_le.mp hN
      have hmem_rem : p ∈ ⋃ m ∈ Finset.range N,
          (K₁ ∩ K₂) ∩ {q : WithUpper ℕ × Y | WithUpper.ofUpper q.1 = m} :=
        mem_iUnion₂.mpr ⟨WithUpper.ofUpper p.1, Finset.mem_range.mpr hlt, hp, rfl⟩
      obtain ⟨i, his, hpi⟩ := mem_iUnion₂.mp (hs hmem_rem)
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ his, hpi⟩

/-- The integer broom is coherent. -/
theorem integerBroom_coherentSpace : CoherentSpace IntegerBroom := by
  have : CompactSpace CombSpace.teeth :=
    isCompact_iff_compactSpace.mp CombSpace.isCompact_teeth
  have : CoherentSpace IntegerBroom.Spokes := withUpper_nat_prod_coherentSpace
  exact openExtension_coherentSpace

/-! ### Other small-tail base spaces -/

/-- The modified telophase space is not locally compact: no neighbourhood of `∞_E` contained in
`S false` is compact. -/
theorem modifiedTelophase_not_locallyCompactSpace : ¬LocallyCompactSpace ModifiedTelophase := by
  intro hlc
  have hU : ModifiedTelophase.S false ∈ 𝓝 (ModifiedTelophase.top false) :=
    (ModifiedTelophase.isOpen_S false).mem_nhds (ModifiedTelophase.top_mem_S false)
  obtain ⟨K, hKmem, hKsub, hKcomp⟩ := hlc.local_compact_nhds _ _ hU
  obtain ⟨a, ha⟩ := ModifiedTelophase.exists_of_mem_nhds_top hKmem
  obtain ⟨k, hk⟩ := exists_nat_gt (a : ℝ)
  let m : ℕ := 2 * (k + 1)
  have ham : a < (m : ℝ≥0) := by
    have : (a : ℝ) < (m : ℝ) := by
      have : (k : ℝ) < (2 * (k + 1) : ℕ) := by push_cast; linarith
      exact hk.trans this
    exact_mod_cast this
  have hm_notK : ModifiedTelophase.emb (m : ℝ≥0) ∉ K := fun hmK ↦ by
    have hS := hKsub hmK
    rw [ModifiedTelophase.emb_mem_S_iff] at hS
    exact hS m (by simp only [Nat.mul_mod_right, Bool.toNat_false, m]) rfl
  let V : ℕ → Set ModifiedTelophase := fun n ↦
    {q | ModifiedTelophase.coord q < ((m : ℝ≥0) - ((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ≥0)} ∪
    {q | (((m : ℝ≥0) + ((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ≥0) : ℝ≥0∞) < ModifiedTelophase.coord q}
  have hVo : ∀ n, IsOpen (V n) := fun n ↦
    (isOpen_Iio.preimage ModifiedTelophase.continuous_coord).union
      (isOpen_Ioi.preimage ModifiedTelophase.continuous_coord)
  have hcov : K ⊆ ⋃ n, V n := by
    intro q hq
    rcases ModifiedTelophase.eq_top_or_eq_emb q with ⟨i, rfl⟩ | ⟨x, rfl⟩
    · refine mem_iUnion.mpr ⟨0, Or.inr ?_⟩
      change (((m : ℝ≥0) + ((0 + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ≥0) : ℝ≥0∞) < ⊤
      exact ENNReal.coe_lt_top
    · have hne : x ≠ (m : ℝ≥0) := fun h ↦ hm_notK (h ▸ hq)
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show (0 : ℝ) < (m : ℝ) - (x : ℝ) by
          have : (x : ℝ) < (m : ℝ) := hlt; linarith)
        refine mem_iUnion.mpr ⟨n, Or.inl ?_⟩
        change (x : ℝ≥0∞) < ((m : ℝ≥0) - ((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ≥0)
        rw [ENNReal.coe_lt_coe]
        have h1 : (1 : ℝ) / ((n : ℝ) + 1) < (m : ℝ) - (x : ℝ) := hn
        have h2 : (((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ) = 1 / ((n : ℝ) + 1) := by
          push_cast; rw [one_div]
        have h3 : (x : ℝ) + (((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ) < (m : ℝ) := by linarith
        exact lt_tsub_iff_right.mpr (by exact_mod_cast h3)
      · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show (0 : ℝ) < (x : ℝ) - (m : ℝ) by
          have : (m : ℝ) < (x : ℝ) := hgt; linarith)
        refine mem_iUnion.mpr ⟨n, Or.inr ?_⟩
        change (((m : ℝ≥0) + ((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ≥0) : ℝ≥0∞) < (x : ℝ≥0∞)
        rw [ENNReal.coe_lt_coe]
        have h1 : (1 : ℝ) / ((n : ℝ) + 1) < (x : ℝ) - (m : ℝ) := hn
        have h2 : (((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ) = 1 / ((n : ℝ) + 1) := by
          push_cast; rw [one_div]
        have h3 : (m : ℝ) + (((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ) < (x : ℝ) := by linarith
        exact_mod_cast h3
  obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover V hVo hcov
  let N : ℕ := t.sup id + 1
  have hNpos : (0 : ℝ) < ((N + 1 : ℕ) : ℝ)⁻¹ := by positivity
  let δ : ℝ := min (((N + 1 : ℕ) : ℝ)⁻¹ / 2) (1 / 2)
  have hδ_pos : 0 < δ := lt_min (by positivity) (by norm_num)
  have hδ_lt_half : δ ≤ 1 / 2 := min_le_right _ _
  have hδ_lt_N : δ < ((N + 1 : ℕ) : ℝ)⁻¹ :=
    lt_of_le_of_lt (min_le_left _ _) (half_lt_self hNpos)
  let x : ℝ≥0 := ⟨(m : ℝ) + δ, by positivity⟩
  have hx_ne_nat : ∀ r : ℕ, x ≠ (r : ℝ≥0) := by
    intro r hr
    have hr' : (m : ℝ) + δ = (r : ℝ) := congrArg Subtype.val hr
    have hgt : (m : ℝ) < (r : ℝ) := by linarith
    have hlt : (r : ℝ) < (m : ℝ) + 1 := by linarith
    have h1 : m < r := by exact_mod_cast hgt
    have h2 : r < m + 1 := by exact_mod_cast hlt
    omega
  have hxK : ModifiedTelophase.emb x ∈ K :=
    ha x (lt_trans ham (by
      have : (m : ℝ) < (x : ℝ) := by change (m : ℝ) < (m : ℝ) + δ; linarith
      exact_mod_cast this)) (fun r _ ↦ hx_ne_nat r)
  obtain ⟨n, hnt, hxn⟩ := mem_iUnion₂.mp (ht hxK)
  have hnN : n ≤ N := (Finset.le_sup (f := id) hnt).trans (Nat.le_succ _)
  rcases hxn with hlt | hgt
  · change (x : ℝ≥0∞) < ((m : ℝ≥0) - ((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ≥0) at hlt
    rw [ENNReal.coe_lt_coe] at hlt
    have hle : ((m : ℝ≥0) - ((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ≥0) ≤ (m : ℝ≥0) := tsub_le_self
    have : (x : ℝ) < (m : ℝ) := by exact_mod_cast lt_of_lt_of_le hlt hle
    change (m : ℝ) + δ < (m : ℝ) at this
    linarith
  · change (((m : ℝ≥0) + ((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ≥0) : ℝ≥0∞) < (x : ℝ≥0∞) at hgt
    rw [ENNReal.coe_lt_coe] at hgt
    have h1 : (m : ℝ) + (((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ) < (m : ℝ) + δ := by exact_mod_cast hgt
    have h2 : ((N + 1 : ℕ) : ℝ)⁻¹ ≤ ((n + 1 : ℕ) : ℝ)⁻¹ :=
      inv_anti₀ (by positivity) (by exact_mod_cast Nat.add_le_add_right hnN 1)
    have h3 : (((n + 1 : ℕ) : ℝ≥0)⁻¹ : ℝ) = ((n + 1 : ℕ) : ℝ)⁻¹ := by push_cast; rfl
    linarith

/-- The cocountable-fibre attachment space is not countably tight. -/
theorem cocountableFibre_not_countablyTightSpace :
    ¬CountablyTightSpace CocountableFibre.RealSpace := by
  intro hct
  let x : CocountableFibre.RealSpace := FilterAttachment.Space.upper (fun _ ↦ 0)
  have hx : x ∈ closure (range (FilterAttachment.Space.lower :
      (ℝ ⊕ ℝ) → CocountableFibre.RealSpace)) :=
    CocountableFibre.upper_mem_closure (ℝ ⊕ ℝ) (fun _ ↦ 0)
      (by
        rw [CocountableFibre.attaching_const]
        have : FilterAttachment.Space.lower ⁻¹'
            range (FilterAttachment.Space.lower : (ℝ ⊕ ℝ) → CocountableFibre.RealSpace) =
              Set.univ :=
          eq_univ_of_forall fun b ↦ ⟨b, rfl⟩
        rw [this]
        exact Filter.univ_mem)
  obtain ⟨C, hCsub, hCcnt, hxC⟩ := hct.out _ x hx
  have hCcl : IsClosed C := CocountableFibre.isClosed_of_countable (ℝ ⊕ ℝ) hCcnt
  rw [hCcl.closure_eq] at hxC
  obtain ⟨b, hb⟩ := hCsub hxC
  dsimp only [x] at hb
  cases hb

/-- The finite-support ordinal power is not countably tight. -/
theorem finiteSupportOrdinalPower_not_countablyTightSpace :
    ¬CountablyTightSpace FiniteSupportOrdinalPower.Space := by
  let f : OnePoint OmegaOne → FiniteSupportOrdinalPower.Space :=
    fun a ↦ FiniteSupportOrdinalPower.pad 1 (fun _ ↦ a)
  have hf_cont : Continuous f :=
    (FiniteSupportOrdinalPower.continuous_pad 1).comp (continuous_pi fun _ ↦ continuous_id)
  have hf_left : LeftInverse (FiniteSupportOrdinalPower.ev 0) f := fun a ↦ by
    simp only [FiniteSupportOrdinalPower.ev, FiniteSupportOrdinalPower.pad, Order.lt_one_iff,
        dite_eq_ite, ↓reduceIte, f]
  have hf_ind : IsInducing f :=
    hf_left.isEmbedding (FiniteSupportOrdinalPower.continuous_ev 0) hf_cont |>.isInducing
  refine TailCleanupMainClosures.not_countablyTightSpace_of_isInducing hf_ind ?_
  intro hct
  have hmem : (OnePoint.infty : OnePoint OmegaOne) ∈
      closure (range ((↑) : OmegaOne → OnePoint OmegaOne)) := by
    rw [mem_closure_iff]
    intro U hU hinf
    have hcomp : IsCompact (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' U)ᶜ :=
      (OnePoint.isOpen_iff_of_mem hinf).mp hU |>.2
    have hne : (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' U).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      have huniv : IsCompact (Set.univ : Set OmegaOne) := by simpa only [hemp,
          compl_empty] using hcomp
      exact OmegaOne.not_compactSpace ⟨huniv⟩
    obtain ⟨a, ha⟩ := hne
    exact ⟨a, ha, ⟨a, rfl⟩⟩
  obtain ⟨C, hCsub, hCcnt, hinfC⟩ := hct.out _ OnePoint.infty hmem
  have hpre_cnt : (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' C : Set OmegaOne).Countable :=
    hCcnt.preimage OnePoint.coe_injective
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable hpre_cnt
  let U : Set (OnePoint OmegaOne) := (((↑) : OmegaOne → OnePoint OmegaOne) '' Iic β)ᶜ
  have hUo : IsOpen U := by
    rw [OnePoint.isOpen_iff_of_mem (by simp [U])]
    have hpre : (((↑) : OmegaOne → OnePoint OmegaOne) ⁻¹' U)ᶜ = Iic β := by
      ext a; simp only [preimage_compl, compl_compl, mem_preimage, mem_image, mem_Iic,
          OnePoint.some_eq_iff, exists_eq_right, U]
    rw [hpre]
    have hIic : Iic β = Icc ⊥ β := by ext a; simp only [mem_Iic, Icc_bot]
    exact ⟨isClosed_Iic, hIic ▸ isCompact_Icc⟩
  have hinfU : (OnePoint.infty : OnePoint OmegaOne) ∈ U := by simp only [mem_compl_iff, mem_image,
      mem_Iic, OnePoint.coe_ne_infty, and_false, exists_const, not_false_eq_true, U]
  obtain ⟨y, hyU, hyC⟩ := mem_closure_iff.mp hinfC U hUo hinfU
  obtain ⟨a, rfl⟩ := hCsub hyC
  exact hyU ⟨a, hβ hyC, rfl⟩

/-- Misra's subspace is not countably tight. -/
theorem misraSubspace_not_countablyTightSpace : ¬CountablyTightSpace MisraSubspace := by
  intro hct
  let U : Set MisraSubspace := {MisraSubspace.apex}ᶜ
  have hUo : IsOpen U := isClosed_singleton.isOpen_compl
  have hunc : ¬(MisraSubspace.row ⁻¹' U).Countable := by
    have huniv : MisraSubspace.row ⁻¹' U = Set.univ := eq_univ_of_forall fun α h ↦ by
      have := congrArg Subtype.val h
      simp only [MisraSubspace.row, MisraSubspace.apex, reduceCtorEq] at this
    rw [huniv]
    exact fun h ↦ not_countable_iff.mpr (inferInstance : Uncountable OmegaOne)
      (countable_univ_iff.mp h)
  have hcl : MisraSubspace.apex ∈ closure U :=
    MisraSubspace.apex_mem_closure_of_uncountable_rows hUo hunc
  obtain ⟨C, hCsub, hCcnt, hapexC⟩ := hct.out U MisraSubspace.apex hcl
  have hCcl : IsClosed C := by
    rw [← isOpen_compl_iff]
    have heq : Cᶜ = ⋂ x : C, ({x.val}ᶜ : Set MisraSubspace) := by
      ext y
      simp only [mem_compl_iff, mem_iInter, mem_singleton_iff]
      exact ⟨fun hy x h ↦ hy (h ▸ x.property), fun h hy ↦ h ⟨y, hy⟩ rfl⟩
    rw [heq]
    have : Countable C := hCcnt.to_subtype
    exact PSpace.isOpen_iInter _ fun x ↦ isClosed_singleton.isOpen_compl
  rw [hCcl.closure_eq] at hapexC
  exact hCsub hapexC rfl

/-- The Katětov subspace is countably tight. -/
theorem katetovSubspace_countablyTightSpace :
    CountablyTightSpace (KatetovSubspace (hyperfilter ℕ)) where
  out A x hx := by
    by_cases hxA : x ∈ A
    · exact ⟨{x}, singleton_subset_iff.mpr hxA, countable_singleton x, subset_closure rfl⟩
    · let Nset : Set (KatetovSubspace (hyperfilter ℕ)) := {y | y.val ∈ range pure}
      have hNcnt : Nset.Countable := by
        refine (countable_range (KatetovSubspace.nat (hyperfilter ℕ))).mono fun y hy ↦ ?_
        obtain ⟨k, hk⟩ := hy
        exact ⟨k, Subtype.ext hk⟩
      refine ⟨A ∩ Nset, inter_subset_left, hNcnt.mono inter_subset_right, ?_⟩
      rw [mem_closure_iff] at hx ⊢
      intro U hU hxU
      by_cases hxN : x ∈ Nset
      · obtain ⟨k, hk⟩ := hxN
        have hsing : IsOpen ({x} : Set (KatetovSubspace (hyperfilter ℕ))) := by
          have : ({x} : Set (KatetovSubspace (hyperfilter ℕ))) =
              Subtype.val ⁻¹' {u : Ultrafilter ℕ | {k} ∈ u} := by
            ext y
            simp only [mem_singleton_iff, mem_preimage, mem_ofPred_eq]
            exact ⟨fun h ↦ h ▸ hk ▸ Ultrafilter.mem_pure.mpr rfl,
              fun h ↦ Subtype.ext ((KatetovSubspace.eq_pure_of_singleton_mem h).trans hk)⟩
          rw [this]
          exact (ultrafilter_isOpen_basic {k}).preimage continuous_subtypeVal
        obtain ⟨y, hyx, hyA⟩ := hx {x} hsing rfl
        exact absurd (hyx ▸ hyA) hxA
      · obtain ⟨r, hr, hrx⟩ :
            ∃ r, Irrational r ∧ KatetovSubspace.point (hyperfilter ℕ) r = x.val := by
          rcases KatetovSubspace.mem_katetovSet.mp x.property with ⟨k, hk⟩ | h
          · exact absurd ⟨k, hk.symm⟩ hxN
          · exact h
        let W : Set (KatetovSubspace (hyperfilter ℕ)) :=
          Subtype.val ⁻¹' {u : Ultrafilter ℕ | range (KatetovSubspace.code r) ∈ u}
        have hWo : IsOpen W := (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal
        have hxW : x ∈ W := by
          change range (KatetovSubspace.code r) ∈ x.val
          rw [← hrx]; exact KatetovSubspace.range_code_mem r
        obtain ⟨y, ⟨hyU, hyW⟩, hyA⟩ := hx (U ∩ W) (hU.inter hWo) ⟨hxU, hxW⟩
        refine ⟨y, hyU, hyA, ?_⟩
        by_contra hyN
        have hyeq : y = x := Subtype.ext <|
          (KatetovSubspace.eq_of_mem_of_notMem_range_pure
            (hyperfilter_le_cofinite (α := ℕ)) hyW hyN).trans hrx
        exact hxA (hyeq ▸ hyA)

/-- The Katětov subspace is anticompact. -/
theorem katetovSubspace_anticompactSpace :
    AnticompactSpace (KatetovSubspace (hyperfilter ℕ)) where
  finite_of_isCompact K hK := by
    let Nset : Set (KatetovSubspace (hyperfilter ℕ)) := {y | y.val ∈ range pure}
    have hrem_fin : (K ∩ Nsetᶜ).Finite := by
      have hcl : IsClosed Nsetᶜ := KatetovSubspace.isOpen_setOf_mem_range_pure.isClosed_compl
      have hcomp : IsCompact (K ∩ Nsetᶜ) := hK.inter_right hcl
      have hdisc : ∀ x ∈ K ∩ Nsetᶜ, ∃ U, IsOpen U ∧ U ∩ (K ∩ Nsetᶜ) = {x} := by
        rintro x ⟨hxK, hxN⟩
        obtain ⟨r, hr, hrx⟩ :
            ∃ r, Irrational r ∧ KatetovSubspace.point (hyperfilter ℕ) r = x.val := by
          rcases KatetovSubspace.mem_katetovSet.mp x.property with ⟨k, hk⟩ | h
          · exact absurd ⟨k, hk.symm⟩ hxN
          · exact h
        refine ⟨Subtype.val ⁻¹' {u : Ultrafilter ℕ | range (KatetovSubspace.code r) ∈ u},
          (ultrafilter_isOpen_basic _).preimage continuous_subtypeVal, ?_⟩
        ext y
        simp only [mem_inter_iff, mem_preimage, mem_ofPred_eq, mem_singleton_iff]
        constructor
        · rintro ⟨hyW, _, hyN⟩
          exact Subtype.ext <|
            (KatetovSubspace.eq_of_mem_of_notMem_range_pure
              (hyperfilter_le_cofinite (α := ℕ)) hyW hyN).trans hrx
        · rintro rfl
          exact ⟨by rw [← hrx]; exact KatetovSubspace.range_code_mem r, hxK, hxN⟩
      choose U hUo hUeq using hdisc
      have hcov : K ∩ Nsetᶜ ⊆ ⋃ x : ↥(K ∩ Nsetᶜ), U x.val x.property := fun x hx ↦
        mem_iUnion.mpr ⟨⟨x, hx⟩, (hUeq x hx ▸ rfl : x ∈ U x hx ∩ (K ∩ Nsetᶜ)).1⟩
      obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun x : ↥(K ∩ Nsetᶜ) ↦ U x.val x.property)
        (fun x ↦ hUo x.val x.property) hcov
      refine (t.finite_toSet.image Subtype.val).subset fun y hy ↦ ?_
      obtain ⟨x, hxt, hyU⟩ := mem_iUnion₂.mp (ht hy)
      have hyx : y = x.val := by
        have : y ∈ U x.val x.property ∩ (K ∩ Nsetᶜ) := ⟨hyU, hy⟩
        rwa [hUeq x.val x.property] at this
      exact ⟨x, hxt, hyx.symm⟩
    have hnat_fin : (K ∩ Nset).Finite := by
      let A : Set ℕ := {k | KatetovSubspace.nat (hyperfilter ℕ) k ∈ K}
      have hAeq : K ∩ Nset = KatetovSubspace.nat (hyperfilter ℕ) '' A := by
        ext y
        simp only [A, Nset, mem_inter_iff, mem_ofPred_eq, mem_image]
        constructor
        · rintro ⟨hyK, k, hk⟩
          have hy : KatetovSubspace.nat (hyperfilter ℕ) k = y := Subtype.ext hk
          exact ⟨k, hy ▸ hyK, hy⟩
        · rintro ⟨k, hkK, rfl⟩
          exact ⟨hkK, k, rfl⟩
      rw [hAeq]
      suffices hAfin : A.Finite from hAfin.image _
      by_contra hAinf
      have hAinf' : A.Infinite := hAinf
      let g : ℕ → ℕ := Nat.nth (· ∈ A)
      have hg_inj : Injective g := (Nat.nth_strictMono hAinf').injective
      have hg_mem : ∀ n, g n ∈ A := fun n ↦ Nat.nth_mem_of_infinite hAinf' n
      have hsub : pure '' A ⊆ Subtype.val '' K := by
        rintro _ ⟨k, hk, rfl⟩
        exact ⟨KatetovSubspace.nat (hyperfilter ℕ) k, hk, rfl⟩
      have hcl_sub : {u : Ultrafilter ℕ | A ∈ u} ⊆ KatetovSubspace.katetovSet (hyperfilter ℕ) := by
        intro u hu
        have huK : u ∈ Subtype.val '' K :=
          closure_minimal hsub (hK.image continuous_subtypeVal).isClosed
            (KatetovSubspace.mem_closure_image_pure hu)
        obtain ⟨y, _, rfl⟩ := huK
        exact y.property
      have hle : #{u : Ultrafilter ℕ | A ∈ u} ≤ #(KatetovSubspace.katetovSet (hyperfilter ℕ)) :=
        mk_le_mk_of_subset hcl_sub
      have hlow : #(Ultrafilter ℕ) ≤ #{u : Ultrafilter ℕ | A ∈ u} := by
        let φ : Ultrafilter ℕ → {u : Ultrafilter ℕ | A ∈ u} := fun u ↦
          ⟨u.map g, by
            change g ⁻¹' A ∈ u
            have : g ⁻¹' A = Set.univ := eq_univ_of_forall hg_mem
            rw [this]; exact Filter.univ_mem⟩
        apply mk_le_of_injective (f := φ)
        intro u v huv
        have hmap : u.map g = v.map g := congrArg Subtype.val huv
        ext s
        have hpre : g ⁻¹' (g '' s) = s := preimage_image_eq s hg_inj
        have hu : s ∈ u ↔ g '' s ∈ u.map g := by
          rw [Ultrafilter.mem_map, hpre]
        have hv : s ∈ v ↔ g '' s ∈ v.map g := by
          rw [Ultrafilter.mem_map, hpre]
        rw [hu, hv, hmap]
      have hup : #(KatetovSubspace.katetovSet (hyperfilter ℕ)) ≤ 𝔠 := by
        have hcov' : KatetovSubspace.katetovSet (hyperfilter ℕ) ⊆
            range (pure : ℕ → Ultrafilter ℕ) ∪
              KatetovSubspace.point (hyperfilter ℕ) '' {r : ℝ | Irrational r} := by
          intro u hu
          rcases KatetovSubspace.mem_katetovSet.mp hu with ⟨k, hk⟩ | ⟨r, hr, rfl⟩
          · exact Or.inl ⟨k, hk.symm⟩
          · exact Or.inr ⟨r, hr, rfl⟩
        calc #(KatetovSubspace.katetovSet (hyperfilter ℕ))
          _ ≤ #(range (pure : ℕ → Ultrafilter ℕ) ∪
                KatetovSubspace.point (hyperfilter ℕ) '' {r : ℝ | Irrational r} : Set _) :=
              mk_le_mk_of_subset hcov'
          _ ≤ #(range (pure : ℕ → Ultrafilter ℕ)) +
                #(KatetovSubspace.point (hyperfilter ℕ) '' {r : ℝ | Irrational r}) :=
              mk_union_le _ _
          _ ≤ ℵ₀ + 𝔠 := add_le_add (mk_range_le.trans_eq mk_nat)
              (mk_image_le.trans_eq KatetovSubspace.mk_irrational)
          _ = 𝔠 := add_eq_right aleph0_le_continuum aleph0_le_continuum
      have hcard_beta : #(Ultrafilter ℕ) = 2 ^ 𝔠 := UltrafilterCardinalities.stoneCech
      exact not_lt.mpr ((hlow.trans hle).trans hup) (hcard_beta ▸ cantor 𝔠)
    rw [← inter_union_compl K Nset]
    exact hnat_fin.union hrem_fin

/-- Deleting a weak non-P-point from `βℕ \ ℕ` is not countably tight. -/
theorem weakPPointDeletion_not_countablyTightSpace :
    ¬CountablyTightSpace WeakPPointDeletion := by
  obtain ⟨f, hf⟩ := WeakPPointDeletion.exists_isOpenEmbedding
  have : FSpace StoneCechRemainder := CompactHausdorff.stoneCechRemainder_fSpace
  have : ContainsBetaNat StoneCechRemainder :=
    CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat
      (not_finite_iff_infinite.mpr inferInstance)
  exact TailCleanupMainClosures.not_countablyTightSpace_of_isInducing hf.isInducing
    CompactHausdorff.containsBetaNat_not_countablyTight

/-! ### Sharp layered space -/

private theorem sharpLayered_isCompact_of_bddBelow {S : Set Spaces.SharpLayeredSpace.X}
    (hb : BddBelow (Spaces.SharpLayeredSpace.X.n '' S)) : IsCompact S := by
  rcases S.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀⟩
  · exact isCompact_empty
  obtain ⟨b, hb⟩ := hb
  refine isCompact_of_finite_subcover fun {ι} U hUo hcov ↦ ?_
  obtain ⟨i₀, hx₀i₀⟩ := mem_iUnion.mp (hcov hx₀)
  have hup_sub : {y : Spaces.SharpLayeredSpace.X | x₀.n + 1 < y.n} ⊆ U i₀ := fun y hy ↦
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hUo i₀)) (Or.inr (Or.inr hy)) hx₀i₀
  let F : Set Spaces.SharpLayeredSpace.X := {y | b ≤ y.n ∧ y.n ≤ x₀.n + 1}
  have hFfin : F.Finite := by
    have hsub : F ⊆ (fun p : ℤ × Spaces.SharpLayeredSpace.C ↦ ⟨p.1, p.2⟩) ''
        (Icc b (x₀.n + 1) ×ˢ Set.univ) := fun y hy ↦ ⟨(y.n, y.i), ⟨hy, trivial⟩, rfl⟩
    exact ((Set.finite_Icc b (x₀.n + 1)).prod Set.finite_univ).image _ |>.subset hsub
  obtain ⟨t, ht⟩ := (hFfin.subset inter_subset_right).isCompact.elim_finite_subcover U hUo
    (inter_subset_left.trans hcov)
  classical
  refine ⟨insert i₀ t, fun y hy ↦ ?_⟩
  by_cases hgt : x₀.n + 1 < y.n
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hup_sub hgt⟩
  · have hyF : y ∈ S ∩ F := ⟨hy, hb ⟨y, hy, rfl⟩, not_lt.mp hgt⟩
    obtain ⟨i, hit, hyi⟩ := mem_iUnion₂.mp (ht hyF)
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hyi⟩

/-- The sharp layered space is not anticompact: every principal upper set is infinite and
compact. -/
theorem sharpLayered_not_anticompactSpace :
    ¬AnticompactSpace Spaces.SharpLayeredSpace.X := by
  intro ha
  let S : Set Spaces.SharpLayeredSpace.X := {y | 0 ≤ y.n}
  have hSc : IsCompact S :=
    sharpLayered_isCompact_of_bddBelow ⟨0, by rintro _ ⟨y, hy, rfl⟩; exact hy⟩
  have hSfin : S.Finite := ha.finite_of_isCompact S hSc
  have hSinf : S.Infinite :=
    Set.infinite_of_injective_forall_mem
      (f := fun k : ℕ ↦ (⟨(k : ℤ), 0⟩ : Spaces.SharpLayeredSpace.X))
      (fun a b h ↦ Int.ofNat.inj (congrArg Spaces.SharpLayeredSpace.X.n h))
      (fun k ↦ Int.natCast_nonneg k)
  exact hSinf hSfin

/-- The sharp layered space is coherent: compact sets are precisely those with levels bounded
below, so every subset of a compact set is compact. -/
theorem sharpLayered_coherentSpace : CoherentSpace Spaces.SharpLayeredSpace.X where
  isCompact_inter K₁ K₂ hK₁ _ _ _ := by
    have hbdd : BddBelow (Spaces.SharpLayeredSpace.X.n '' K₁) := by
      have hopen : ∀ m : ℤ, IsOpen ({y : Spaces.SharpLayeredSpace.X | m < y.n}) := fun m ↦ by
        rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
        intro a b hab ha
        have ha' : m < a.n := ha
        rcases hab with rfl | ⟨hn, _⟩ | hn
        · exact ha'
        · change m < b.n; omega
        · change m < b.n; omega
      have hcov : K₁ ⊆ ⋃ m : ℤ, {y : Spaces.SharpLayeredSpace.X | m < y.n} := fun y _ ↦
        mem_iUnion.mpr ⟨y.n - 1, by change y.n - 1 < y.n; omega⟩
      obtain ⟨t, ht⟩ := hK₁.elim_finite_subcover _ hopen hcov
      rcases t.eq_empty_or_nonempty with rfl | hne
      · refine ⟨0, ?_⟩
        rintro _ ⟨y, hy, rfl⟩
        simpa only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty,
            mem_empty_iff_false] using ht hy
      · obtain ⟨m₀, _, hm₀⟩ := t.exists_min_image id hne
        refine ⟨m₀, ?_⟩
        rintro _ ⟨y, hy, rfl⟩
        obtain ⟨m, hmt, hmy⟩ := mem_iUnion₂.mp (ht hy)
        exact le_of_lt (lt_of_le_of_lt (hm₀ m hmt) hmy)
    exact sharpLayered_isCompact_of_bddBelow (hbdd.mono (image_mono inter_subset_left))

/-- The sharp layered space is not completely normal: the three-point subspace
`{(0, 0), (0, 1), (1, 0)}` is not normal. -/
theorem sharpLayered_not_completelyNormalSpace :
    ¬CompletelyNormalSpace Spaces.SharpLayeredSpace.X := by
  intro hcn
  let a : Spaces.SharpLayeredSpace.X := ⟨0, 0⟩
  let b : Spaces.SharpLayeredSpace.X := ⟨0, 1⟩
  let c : Spaces.SharpLayeredSpace.X := ⟨1, 0⟩
  have hac : a ≤ c := Or.inr (Or.inl ⟨rfl, Or.inl rfl⟩)
  have hbc : b ≤ c := Or.inr (Or.inl ⟨rfl, Or.inr (Or.inl rfl)⟩)
  have hnot_ab : ¬a ≤ b := by
    rintro (h | ⟨hn, _⟩ | hn)
    · have : (0 : Fin 8) = 1 := congrArg Spaces.SharpLayeredSpace.X.i h
      omega
    · simp only [zero_add, zero_ne_one, a, b] at hn
    · simp only [zero_add, Int.reduceLT, a, b] at hn
  have hnot_ba : ¬b ≤ a := by
    rintro (h | ⟨hn, _⟩ | hn)
    · have : (1 : Fin 8) = 0 := congrArg Spaces.SharpLayeredSpace.X.i h
      omega
    · simp only [zero_add, zero_ne_one, a, b] at hn
    · simp only [zero_add, Int.reduceLT, a, b] at hn
  have hnot_ca : ¬c ≤ a := by
    rintro (h | ⟨hn, _⟩ | hn)
    · have : (1 : ℤ) = 0 := congrArg Spaces.SharpLayeredSpace.X.n h
      omega
    · simp only [Int.reduceAdd, OfNat.zero_ne_ofNat, c, a] at hn
    · simp only [Int.reduceAdd, Int.reduceLT, c, a] at hn
  have hnot_cb : ¬c ≤ b := by
    rintro (h | ⟨hn, _⟩ | hn)
    · have : (1 : ℤ) = 0 := congrArg Spaces.SharpLayeredSpace.X.n h
      omega
    · simp only [Int.reduceAdd, OfNat.zero_ne_ofNat, c, b] at hn
    · simp only [Int.reduceAdd, Int.reduceLT, c, b] at hn
  let S : Set Spaces.SharpLayeredSpace.X := {a, b, c}
  have : NormalSpace S := inferInstance
  let a' : S := ⟨a, Or.inl rfl⟩
  let b' : S := ⟨b, Or.inr (Or.inl rfl)⟩
  have hcl_Iic : ∀ x : Spaces.SharpLayeredSpace.X, IsClosed (Iic x) := fun x ↦ by
    rw [← isOpen_compl_iff, Topology.IsUpperSet.isOpen_iff_isUpperSet]
    intro y z hyz hy hzx
    exact hy (hyz.trans hzx)
  have hA_cl : IsClosed ({a'} : Set S) := by
    have heq : ({a'} : Set S) = Subtype.val ⁻¹' Iic a := by
      ext ⟨x, hx⟩
      simp only [mem_singleton_iff, mem_preimage, mem_Iic]
      rcases hx with rfl | rfl | rfl
      · exact ⟨fun _ ↦ le_rfl, fun _ ↦ rfl⟩
      · exact ⟨fun h ↦ absurd (by have h' : b = a := congrArg Subtype.val h; rw [h']) hnot_ba,
          fun h ↦ absurd h hnot_ba⟩
      · exact ⟨fun h ↦ absurd (by have h' : c = a := congrArg Subtype.val h; rw [h']) hnot_ca,
          fun h ↦ absurd h hnot_ca⟩
    rw [heq]
    exact (hcl_Iic a).preimage continuous_subtypeVal
  have hB_cl : IsClosed ({b'} : Set S) := by
    have heq : ({b'} : Set S) = Subtype.val ⁻¹' Iic b := by
      ext ⟨x, hx⟩
      simp only [mem_singleton_iff, mem_preimage, mem_Iic]
      rcases hx with rfl | rfl | rfl
      · exact ⟨fun h ↦ absurd (by have h' : a = b := congrArg Subtype.val h; rw [h']) hnot_ab,
          fun h ↦ absurd h hnot_ab⟩
      · exact ⟨fun _ ↦ le_rfl, fun _ ↦ rfl⟩
      · exact ⟨fun h ↦ absurd (by have h' : c = b := congrArg Subtype.val h; rw [h']) hnot_cb,
          fun h ↦ absurd h hnot_cb⟩
    rw [heq]
    exact (hcl_Iic b).preimage continuous_subtypeVal
  have hdisj : Disjoint ({a'} : Set S) {b'} := by
    rw [disjoint_singleton]
    intro h
    have : a = b := congrArg Subtype.val h
    exact hnot_ab (by rw [this])
  obtain ⟨U, V, hUo, hVo, haU, hbV, hUV⟩ := normal_separation hA_cl hB_cl hdisj
  obtain ⟨U', hU'o, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨V', hV'o, rfl⟩ := isOpen_induced_iff.mp hVo
  have hcU : c ∈ U' := (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU'o) hac (haU rfl)
  have hcV : c ∈ V' := (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hV'o) hbc (hbV rfl)
  have hc_mem : (⟨c, Or.inr (Or.inr rfl)⟩ : S) ∈ Subtype.val ⁻¹' U' := hcU
  exact disjoint_left.mp hUV hc_mem hcV

/-! ### Thomas corkscrew -/

/-- A continuous closed surjective image of a Fréchet–Urysohn space is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_of_isClosedMap_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [FrechetUrysohnSpace X] {f : X → Y}
    (hcont : Continuous f) (hcl : IsClosedMap f) (hsurj : Surjective f) :
    FrechetUrysohnSpace Y := by
  refine ⟨fun A y hy ↦ ?_⟩
  have hcl_img : IsClosed (f '' closure (f ⁻¹' A)) := hcl _ isClosed_closure
  have hsub : A ⊆ f '' closure (f ⁻¹' A) := fun z hz ↦ by
    obtain ⟨x, rfl⟩ := hsurj z
    exact ⟨x, subset_closure hz, rfl⟩
  obtain ⟨x, hx, rfl⟩ := closure_minimal hsub hcl_img hy
  obtain ⟨u, huA, hux⟩ := FrechetUrysohnSpace.closure_subset_seqClosure (f ⁻¹' A) hx
  exact ⟨fun n ↦ f (u n), fun n ↦ huA n, (hcont.tendsto x).comp hux⟩

/-- The Thomas corkscrew is Fréchet–Urysohn. -/
theorem thomasCorkscrew_frechetUrysohnSpace : FrechetUrysohnSpace ThomasCorkscrew.Space := by
  have : FrechetUrysohnSpace ThomasPlank := ThomasPlank.frechetUrysohnSpace
  have : FrechetUrysohnSpace (DoubleJones.Raw ThomasPlank) := by
    refine ⟨fun A x hx ↦ ?_⟩
    cases x with
    | pos =>
      have hcov : ∀ n : ℕ, ∃ y ∈ A, y ∈ DoubleJones.Raw.upper (Y := ThomasPlank) (n : ℤ) :=
        fun n ↦ by
          have ho : IsOpen (DoubleJones.Raw.upper (Y := ThomasPlank) (n : ℤ)) :=
            (DoubleJones.Raw.isClopen_upper (Y := ThomasPlank) (n : ℤ)).isOpen
          obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx _ ho trivial
          exact ⟨y, hyA, hyU⟩
      choose u huA huU using hcov
      refine ⟨u, huA, ?_⟩
      rw [tendsto_nhds]
      intro U hUo hpos
      obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hUo).2.2 hpos
      refine eventually_atTop.mpr ⟨N.toNat, fun n hn ↦ ?_⟩
      have hle : N ≤ (n : ℤ) := by omega
      have hsub : DoubleJones.Raw.upper (Y := ThomasPlank) (n : ℤ) ⊆ U := fun z hz ↦ by
        cases z with
        | pos => exact hpos
        | neg => exact False.elim hz
        | layer m y => exact hN m (hle.trans hz) y
      exact hsub (huU n)
    | neg =>
      have hcov : ∀ n : ℕ, ∃ y ∈ A, y ∈ DoubleJones.Raw.lower (Y := ThomasPlank) (-(n : ℤ)) :=
        fun n ↦ by
          have ho : IsOpen (DoubleJones.Raw.lower (Y := ThomasPlank) (-(n : ℤ))) :=
            (DoubleJones.Raw.isClopen_lower (Y := ThomasPlank) (-(n : ℤ))).isOpen
          obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx _ ho trivial
          exact ⟨y, hyA, hyU⟩
      choose u huA huL using hcov
      refine ⟨u, huA, ?_⟩
      rw [tendsto_nhds]
      intro U hUo hneg
      obtain ⟨N, hN⟩ := (DoubleJones.Raw.isOpen_iff.mp hUo).2.1 hneg
      refine eventually_atTop.mpr ⟨(-N).toNat, fun n hn ↦ ?_⟩
      have hle : -(n : ℤ) ≤ N := by omega
      have hsub : DoubleJones.Raw.lower (Y := ThomasPlank) (-(n : ℤ)) ⊆ U := fun z hz ↦ by
        cases z with
        | neg => exact hneg
        | pos => exact False.elim hz
        | layer m y => exact hN m (hz.trans hle) y
      exact hsub (huL n)
    | layer n y =>
      have hinj : Injective (DoubleJones.Raw.layer (Y := ThomasPlank) n) := fun a b h ↦ by
        cases h; rfl
      have hemb : IsOpenEmbedding (DoubleJones.Raw.layer (Y := ThomasPlank) n) :=
        IsOpenEmbedding.of_continuous_injective_isOpenMap (DoubleJones.Raw.continuous_layer n) hinj
          (DoubleJones.Raw.isOpenMap_layer n)
      have hy : y ∈ closure (DoubleJones.Raw.layer (Y := ThomasPlank) n ⁻¹' A) := by
        rw [mem_closure_iff]
        intro V hVo hyV
        obtain ⟨z, ⟨hzV, hzA⟩⟩ := mem_closure_iff.mp hx _
          (hemb.isOpenMap V hVo) ⟨y, hyV, rfl⟩
        obtain ⟨w, hwV, rfl⟩ := hzV
        exact ⟨w, hwV, hzA⟩
      obtain ⟨u, huA, huy⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hy
      exact ⟨fun k ↦ DoubleJones.Raw.layer n (u k), fun k ↦ huA k,
        (DoubleJones.Raw.continuous_layer n).tendsto y |>.comp huy⟩
  exact frechetUrysohnSpace_of_isClosedMap_surjective
    (ThomasCorkscrew.gluing.isQuotientMap.continuous)
    ThomasCorkscrew.gluing.isClosedMap
    ThomasCorkscrew.gluing.surjective_quotient

/-! ### Oscillatory punctiform graph -/

private theorem oscillatoryGraph_interior_eq_empty_of_isCompact
    {K : Set OscillatoryGraph.Space} (hK : IsCompact K) : interior K = ∅ := by
  by_contra hne
  obtain ⟨p, hp⟩ := Set.ne_empty_iff_nonempty.mp hne
  have hmem : K ∈ 𝓝 p := mem_interior_iff_mem_nhds.mp hp
  rw [nhds_subtype_eq_comap, mem_comap] at hmem
  obtain ⟨W, hWnhds, hWK⟩ := hmem
  have hnhds_p : 𝓝 p.val = 𝓝 p.val.1 ×ˢ 𝓝 p.val.2 := by
    rw [← Prod.eta p.val, nhds_prod_eq]
  rw [hnhds_p, Filter.mem_prod_iff] at hWnhds
  obtain ⟨U, hU, V, hV, hUV⟩ := hWnhds
  obtain ⟨ε, hε, hballU⟩ := Metric.mem_nhds_iff.mp hU
  obtain ⟨δ, hδ, hballV⟩ := Metric.mem_nhds_iff.mp hV
  set x₀ := p.val.1
  have hy₀ : p.val.2 = OscillatoryGraph.oscillation x₀ := (mem_graphOn.mp p.property).2.symm
  have hwt_lim : Tendsto OscillatoryGraph.weight atTop (𝓝 0) :=
    OscillatoryGraph.summable_weight.tendsto_atTop_zero
  obtain ⟨M, hM⟩ := eventually_atTop.mp (hwt_lim.eventually (Iio_mem_nhds (show (0 : ℝ) < δ / 4 by
    positivity)))
  -- Find a pole `m` with `rational m` near `x₀`, `oscillation (rational m)` near `oscillation x₀`,
  -- and `weight m < δ / 4`.
  have hex_m : ∃ m : ℕ, dist (OscillatoryGraph.rational m) x₀ < ε ∧
      dist (OscillatoryGraph.oscillation (OscillatoryGraph.rational m))
        (OscillatoryGraph.oscillation x₀) < 3 * δ / 4 ∧
      OscillatoryGraph.weight m < δ / 4 := by
    have from_irrat : ∀ x₁ : ℝ, (∀ n, x₁ ≠ OscillatoryGraph.rational n) →
        x₁ ∈ Metric.ball x₀ (ε / 2) →
        OscillatoryGraph.oscillation x₁ ∈ Metric.ball (OscillatoryGraph.oscillation x₀) (δ / 2) →
        ∃ m : ℕ, dist (OscillatoryGraph.rational m) x₀ < ε ∧
          dist (OscillatoryGraph.oscillation (OscillatoryGraph.rational m))
            (OscillatoryGraph.oscillation x₀) < 3 * δ / 4 ∧
          OscillatoryGraph.weight m < δ / 4 := by
      intro x₁ hx₁_irrat hx₁U hx₁V
      have hcont : ContinuousAt OscillatoryGraph.oscillation x₁ :=
        OscillatoryGraph.continuousAt_oscillation hx₁_irrat
      obtain ⟨η, hη, hη_map⟩ := Metric.continuousAt_iff.mp hcont (δ / 4) (by positivity)
      have hmin_pos : 0 < min (ε / 2) η := lt_min (half_pos hε) hη
      let bad : Set ℝ := OscillatoryGraph.rational '' (Finset.range M : Set ℕ)
      have hbad_cl : IsClosed bad := ((Finset.range M).finite_toSet.image _).isClosed
      have hopen_rem : IsOpen (Metric.ball x₁ (min (ε / 2) η) \ bad) :=
        Metric.isOpen_ball.sdiff hbad_cl
      have hne_rem : (Metric.ball x₁ (min (ε / 2) η) \ bad).Nonempty :=
        ⟨x₁, Metric.mem_ball_self hmin_pos, by rintro ⟨m, _, hm⟩; exact hx₁_irrat m hm.symm⟩
      obtain ⟨q, hy_ball, hy_notbad⟩ :=
        Rat.denseRange_cast.exists_mem_open hopen_rem hne_rem
      let m : ℕ := Denumerable.eqv ℚ q
      have hrat_m : OscillatoryGraph.rational m = (q : ℝ) := by
        simp only [OscillatoryGraph.rational, Equiv.symm_apply_apply, m]
      have hm_ge : M ≤ m := by
        by_contra hlt
        exact hy_notbad ⟨m, Finset.mem_range.mpr (not_le.mp hlt), hrat_m⟩
      have hm_ball : OscillatoryGraph.rational m ∈ Metric.ball x₁ (min (ε / 2) η) :=
        hrat_m.symm ▸ hy_ball
      refine ⟨m, ?_, ?_, hM m hm_ge⟩
      · calc dist (OscillatoryGraph.rational m) x₀
          _ ≤ dist (OscillatoryGraph.rational m) x₁ + dist x₁ x₀ := dist_triangle _ _ _
          _ < min (ε / 2) η + ε / 2 := add_lt_add (Metric.mem_ball.mp hm_ball)
              (Metric.mem_ball.mp hx₁U)
          _ ≤ ε / 2 + ε / 2 := add_le_add (min_le_left _ _) le_rfl
          _ = ε := add_halves ε
      · calc dist (OscillatoryGraph.oscillation (OscillatoryGraph.rational m))
                (OscillatoryGraph.oscillation x₀)
          _ ≤ dist (OscillatoryGraph.oscillation (OscillatoryGraph.rational m))
                (OscillatoryGraph.oscillation x₁) +
              dist (OscillatoryGraph.oscillation x₁) (OscillatoryGraph.oscillation x₀) :=
                dist_triangle _ _ _
          _ < δ / 4 + δ / 2 := add_lt_add
              (hη_map (lt_of_lt_of_le (Metric.mem_ball.mp hm_ball) (min_le_right _ _)))
              (Metric.mem_ball.mp hx₁V)
          _ = 3 * δ / 4 := by ring
    by_cases hrat : ∃ n, x₀ = OscillatoryGraph.rational n
    · obtain ⟨n, hrat_eq⟩ := hrat
      have hlim1 : Tendsto (fun k ↦ OscillatoryGraph.rational n + OscillatoryGraph.zeroStep k)
          atTop (𝓝 (OscillatoryGraph.rational n)) := by
        simpa only [add_zero] using tendsto_const_nhds.add OscillatoryGraph.tendsto_zeroStep
      have hev1' : ∀ᶠ k in atTop, OscillatoryGraph.rational n + OscillatoryGraph.zeroStep k ∈
          Metric.ball (OscillatoryGraph.rational n) (ε / 2) :=
        hlim1.eventually (Metric.ball_mem_nhds _ (half_pos hε))
      have hev2' : ∀ᶠ k in atTop,
          OscillatoryGraph.oscillation (OscillatoryGraph.rational n + OscillatoryGraph.zeroStep k) ∈
            Metric.ball (OscillatoryGraph.oscillation (OscillatoryGraph.rational n)) (δ / 2) :=
        (OscillatoryGraph.tendsto_oscillation_add_zeroStep n).eventually
          (Metric.ball_mem_nhds _ (half_pos hδ))
      obtain ⟨K, hK⟩ := eventually_atTop.mp (hev1'.and hev2')
      have hinj_z : Injective (fun k ↦ OscillatoryGraph.rational n + OscillatoryGraph.zeroStep k) :=
        fun a b h ↦ by
          have h1 : OscillatoryGraph.zeroStep a = OscillatoryGraph.zeroStep b := by linarith
          change (((a : ℝ) + 1) * Real.pi)⁻¹ = (((b : ℝ) + 1) * Real.pi)⁻¹ at h1
          have h2 : ((a : ℝ) + 1) * Real.pi = ((b : ℝ) + 1) * Real.pi := inv_injective h1
          have h3 : (a : ℝ) + 1 = (b : ℝ) + 1 := mul_right_cancel₀ Real.pi_ne_zero h2
          exact Nat.cast_injective (by linarith : (a : ℝ) = (b : ℝ))
      let badK : Set ℕ :=
        (fun k ↦ OscillatoryGraph.rational n + OscillatoryGraph.zeroStep k) ⁻¹'
          (OscillatoryGraph.rational '' (Finset.range M : Set ℕ))
      have hbadK_fin : badK.Finite :=
        ((Finset.range M).finite_toSet.image _).preimage hinj_z.injOn
      obtain ⟨k, hk_ge, hk_notbad⟩ := ((Set.Ici_infinite K).sdiff hbadK_fin).nonempty
      obtain ⟨hk1, hk2⟩ := hK k hk_ge
      by_cases hkm : ∃ m, OscillatoryGraph.rational n + OscillatoryGraph.zeroStep k =
          OscillatoryGraph.rational m
      · obtain ⟨m, hm⟩ := hkm
        have hm_ge : M ≤ m := by
          by_contra hlt
          exact hk_notbad ⟨m, Finset.mem_range.mpr (not_le.mp hlt), hm.symm⟩
        refine ⟨m, ?_, ?_, hM m hm_ge⟩
        · rw [hrat_eq, ← hm]
          exact lt_trans (Metric.mem_ball.mp hk1) (half_lt_self hε)
        · rw [hrat_eq, ← hm]
          have : dist (OscillatoryGraph.oscillation
              (OscillatoryGraph.rational n + OscillatoryGraph.zeroStep k))
              (OscillatoryGraph.oscillation (OscillatoryGraph.rational n)) < δ / 2 :=
            Metric.mem_ball.mp hk2
          linarith
      · push Not at hkm
        exact from_irrat (OscillatoryGraph.rational n + OscillatoryGraph.zeroStep k)
          hkm (hrat_eq.symm ▸ hk1) (hrat_eq.symm ▸ hk2)
    · push Not at hrat
      exact from_irrat x₀ hrat (Metric.mem_ball_self (half_pos hε))
        (Metric.mem_ball_self (half_pos hδ))
  obtain ⟨m, hm_dist_x₀, hm_osc_dist, hwt_m⟩ := hex_m
  have hlim_y_dist : dist (OscillatoryGraph.weight m +
      OscillatoryGraph.oscillation (OscillatoryGraph.rational m))
      (OscillatoryGraph.oscillation x₀) < δ := by
    calc dist (OscillatoryGraph.weight m +
            OscillatoryGraph.oscillation (OscillatoryGraph.rational m))
            (OscillatoryGraph.oscillation x₀)
      _ ≤ dist (OscillatoryGraph.weight m +
            OscillatoryGraph.oscillation (OscillatoryGraph.rational m))
            (OscillatoryGraph.oscillation (OscillatoryGraph.rational m)) +
          dist (OscillatoryGraph.oscillation (OscillatoryGraph.rational m))
            (OscillatoryGraph.oscillation x₀) := dist_triangle _ _ _
      _ < δ / 4 + 3 * δ / 4 := by
          have hd1 : dist (OscillatoryGraph.weight m +
              OscillatoryGraph.oscillation (OscillatoryGraph.rational m))
              (OscillatoryGraph.oscillation (OscillatoryGraph.rational m)) < δ / 4 := by
            rw [Real.dist_eq, add_sub_cancel_right, abs_of_pos (OscillatoryGraph.weight_pos m)]
            exact hwt_m
          exact add_lt_add hd1 hm_osc_dist
      _ = δ := by ring
  let seq : ℕ → ℝ × ℝ := fun k ↦
    (OscillatoryGraph.rational m + OscillatoryGraph.highStep k,
     OscillatoryGraph.oscillation (OscillatoryGraph.rational m + OscillatoryGraph.highStep k))
  let limPt : ℝ × ℝ :=
    (OscillatoryGraph.rational m,
     OscillatoryGraph.weight m + OscillatoryGraph.oscillation (OscillatoryGraph.rational m))
  have hx_lim : Tendsto (fun k ↦ OscillatoryGraph.rational m + OscillatoryGraph.highStep k)
      atTop (𝓝 (OscillatoryGraph.rational m)) := by
    simpa only [add_zero] using tendsto_const_nhds.add OscillatoryGraph.tendsto_highStep
  have hseq_lim : Tendsto seq atTop (𝓝 limPt) :=
    hx_lim.prodMk_nhds (OscillatoryGraph.tendsto_oscillation_add_highStep m)
  have hlim_in : limPt ∈ Metric.ball x₀ ε ×ˢ Metric.ball (OscillatoryGraph.oscillation x₀) δ :=
    ⟨Metric.mem_ball.mpr hm_dist_x₀, Metric.mem_ball.mpr hlim_y_dist⟩
  have hopen_box : IsOpen (Metric.ball x₀ ε ×ˢ Metric.ball (OscillatoryGraph.oscillation x₀) δ) :=
    Metric.isOpen_ball.prod Metric.isOpen_ball
  have hev_box : ∀ᶠ k in atTop, seq k ∈ Subtype.val '' K := by
    filter_upwards [hseq_lim.eventually (hopen_box.mem_nhds hlim_in)] with k hk
    have hUVk : seq k ∈ U ×ˢ V := ⟨hballU hk.1, hballV (hy₀ ▸ hk.2)⟩
    have hWk : seq k ∈ W := hUV hUVk
    exact ⟨OscillatoryGraph.point (OscillatoryGraph.rational m + OscillatoryGraph.highStep k),
      hWK hWk, rfl⟩
  have hclK : IsClosed (Subtype.val '' K : Set (ℝ × ℝ)) :=
    (hK.image continuous_subtypeVal).isClosed
  have hlimK : limPt ∈ Subtype.val '' K :=
    hclK.mem_of_frequently_of_tendsto hev_box.frequently hseq_lim
  obtain ⟨z, _, hz⟩ := hlimK
  have hz_eq : z.val.2 = OscillatoryGraph.oscillation z.val.1 := (mem_graphOn.mp z.property).2.symm
  have h1 : z.val.1 = OscillatoryGraph.rational m := congrArg Prod.fst hz
  have h2 : z.val.2 = OscillatoryGraph.weight m +
      OscillatoryGraph.oscillation (OscillatoryGraph.rational m) := congrArg Prod.snd hz
  rw [h1, h2] at hz_eq
  linarith [OscillatoryGraph.weight_pos m]

/-- The oscillatory punctiform graph is not weakly locally compact. -/
theorem oscillatoryGraph_not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace OscillatoryGraph.Space := by
  intro h
  obtain ⟨K, hK, hKnhds⟩ := h.exists_compact_mem_nhds (OscillatoryGraph.point 0)
  have hmem : OscillatoryGraph.point 0 ∈ interior K := mem_interior_iff_mem_nhds.mpr hKnhds
  rw [oscillatoryGraph_interior_eq_empty_of_isCompact hK] at hmem
  exact hmem

/-- The oscillatory punctiform graph is not σ-compact. -/
theorem oscillatoryGraph_not_sigmaCompactSpace :
    ¬SigmaCompactSpace OscillatoryGraph.Space := by
  intro h
  have hbaire : BaireSpace OscillatoryGraph.Space := inferInstance
  have hdense : ∀ n : ℕ, Dense (compactCovering OscillatoryGraph.Space n)ᶜ := fun n ↦ by
    rw [dense_iff_closure_eq, closure_compl,
      oscillatoryGraph_interior_eq_empty_of_isCompact
        (isCompact_compactCovering OscillatoryGraph.Space n), compl_empty]
  have hopen : ∀ n : ℕ, IsOpen (compactCovering OscillatoryGraph.Space n)ᶜ := fun n ↦
    (isCompact_compactCovering OscillatoryGraph.Space n).isClosed.isOpen_compl
  have hd := dense_iInter_of_isOpen hopen hdense
  obtain ⟨p, hp⟩ := hd.nonempty
  have hcov := iUnion_compactCovering OscillatoryGraph.Space
  have : p ∈ ⋃ n, compactCovering OscillatoryGraph.Space n := hcov ▸ trivial
  obtain ⟨n, hn⟩ := mem_iUnion.mp this
  exact mem_iInter.mp hp n hn

/-! ### Bing's example H -/

private noncomputable def bingHSeq (k : ℕ) : BingExampleH.Space :=
  ⟨fun q ↦ 2 * (k + 2) + (BingExampleH.point 0).value q⟩

private theorem bingHSeq_tendsto : Tendsto bingHSeq atTop (𝓝 (BingExampleH.point 0)) := by
  rw [(BingExampleH.nhds_point 0).tendsto_right_iff]
  rintro ⟨r, n⟩ _
  refine eventually_atTop.mpr ⟨n, fun k hk ↦ Or.inr ⟨fun q ↦ ?_, fun q _ ↦ ?_⟩⟩
  · dsimp only [bingHSeq]; omega
  · dsimp only [bingHSeq]; omega

/-- Bing's example H is not sequentially discrete: shifting values upward by even integers yields
a nontrivial sequence converging to `point 0`. -/
theorem bingExampleH_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace BingExampleH.Space := by
  intro hsd
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hsd.eventually_eq_of_tendsto bingHSeq (BingExampleH.point 0) bingHSeq_tendsto)
  have heq := congrArg (fun x : BingExampleH.Space ↦ x.value ∅) (hN N le_rfl)
  simp only [bingHSeq, BingExampleH.point_empty] at heq
  omega

/-- Bing's example H is not anticompact: the range of a nontrivial convergent sequence together
with its limit is infinite and compact. -/
theorem bingExampleH_not_anticompactSpace : ¬AnticompactSpace BingExampleH.Space := by
  intro ha
  have hcomp : IsCompact (insert (BingExampleH.point 0) (range bingHSeq)) :=
    bingHSeq_tendsto.isCompact_insert_range
  have hfin : (insert (BingExampleH.point 0) (range bingHSeq)).Finite :=
    ha.finite_of_isCompact _ hcomp
  have hinj : Injective bingHSeq := fun a b h ↦ by
    have heq := congrArg (fun x : BingExampleH.Space ↦ x.value ∅) h
    simp only [bingHSeq, BingExampleH.point_empty] at heq
    omega
  exact (Set.infinite_range_of_injective hinj) (hfin.subset (subset_insert _ _))

/-- Bing's example H is not countably tight: `point 0` lies in the closure of the set of points
with finitely many odd coordinates, yet no countable subset of it has `point 0` in its closure. -/
theorem bingExampleH_not_countablyTightSpace : ¬CountablyTightSpace BingExampleH.Space := by
  intro hct
  let A : Set BingExampleH.Space := {x | {q | x.value q % 2 = 1}.Finite}
  have hmem : BingExampleH.point 0 ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨⟨r, n⟩, _, hsub⟩ := (BingExampleH.nhds_point 0).mem_iff.mp hU
    classical
    let x : BingExampleH.Space :=
      ⟨fun q ↦ 2 * (n + 2) + if q ∈ r ∧ (0 : ℝ) ∈ q then 1 else 0⟩
    have hx_spike : x ∈ BingExampleH.spike (BingExampleH.point 0) r n := by
      refine Or.inr ⟨fun q ↦ by dsimp only [x]; omega, fun q hqr ↦ ?_⟩
      dsimp only [x, BingExampleH.point]
      by_cases h0 : (0 : ℝ) ∈ q <;> simp [hqr, h0]
    have hxA : x ∈ A := by
      refine r.finite_toSet.subset fun q hq ↦ ?_
      have hq' : (2 * (n + 2) + if q ∈ r ∧ (0 : ℝ) ∈ q then 1 else 0) % 2 = 1 := hq
      by_contra hnot
      rw [ite_eq_right (fun hc ↦ False.elim (hnot hc.1))] at hq'
      omega
    exact ⟨x, hsub hx_spike, hxA⟩
  obtain ⟨C, hCsub, hCcnt, h0C⟩ := hct.out A (BingExampleH.point 0) hmem
  have hunion_cnt : (⋃ x ∈ C, {q : BingExampleH.Coord | x.value q % 2 = 1}).Countable :=
    hCcnt.biUnion fun x hx ↦ (hCsub hx).countable
  have h0_unc : ¬({q : BingExampleH.Coord | (0 : ℝ) ∈ q}).Countable := by
    intro hcnt
    have hinj : Injective (fun r : ℝ ↦ ({0, r} : Set ℝ)) := fun a b h ↦ by
      have h' : ({0, a} : Set ℝ) = {0, b} := h
      have ha : a ∈ ({0, b} : Set ℝ) := by rw [← h']; exact Or.inr rfl
      have hb : b ∈ ({0, a} : Set ℝ) := by rw [h']; exact Or.inr rfl
      rcases ha with rfl | rfl
      · rcases hb with rfl | rfl <;> rfl
      · rfl
    have hsub : range (fun r : ℝ ↦ ({0, r} : Set ℝ)) ⊆ {q : BingExampleH.Coord | (0 : ℝ) ∈ q} := by
      rintro _ ⟨r, rfl⟩; exact Or.inl rfl
    have : Countable (range (fun r : ℝ ↦ ({0, r} : Set ℝ))) := (hcnt.mono hsub).to_subtype
    have hrcnt : Countable ℝ :=
      Function.Injective.countable (f := fun r : ℝ ↦
        (⟨{0, r}, ⟨r, rfl⟩⟩ : range (fun r : ℝ ↦ ({0, r} : Set ℝ))))
        (fun a b h ↦ hinj (congrArg Subtype.val h))
    exact not_countable_iff.mpr (inferInstance : Uncountable ℝ) hrcnt
  have hdiff_ne : ({q : BingExampleH.Coord | (0 : ℝ) ∈ q} \
      ⋃ x ∈ C, {q : BingExampleH.Coord | x.value q % 2 = 1}).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    exact h0_unc (hunion_cnt.mono hemp)
  obtain ⟨q₀, hq₀, hq₀C⟩ := hdiff_ne
  have hnhds : BingExampleH.spike (BingExampleH.point 0) {q₀} 0 ∈ 𝓝 (BingExampleH.point 0) :=
    (BingExampleH.nhds_point 0).mem_of_mem (i := ({q₀}, 0)) trivial
  obtain ⟨x, hxU, hxC⟩ := mem_closure_iff_nhds.mp h0C _ hnhds
  rcases hxU with rfl | ⟨_, hmod⟩
  · exact h0_unc ((hCsub hxC).countable.mono fun q hq ↦ by
      change (BingExampleH.point 0).value q % 2 = 1
      classical
      have hq' : (0 : ℝ) ∈ q := hq
      simp only [BingExampleH.point, hq', ↓reduceIte, Nat.mod_succ])
  · have hq1 : x.value q₀ % 2 = 1 := by
      have h := hmod q₀ (Finset.mem_singleton_self q₀)
      classical
      have hq₀' : (0 : ℝ) ∈ q₀ := hq₀
      have h0 : (BingExampleH.point 0).value q₀ = 1 := by simp only [BingExampleH.point, hq₀',
          ↓reduceIte]
      rw [h0] at h
      exact h
    exact hq₀C (mem_biUnion hxC hq1)

/-! ### Converging sequence of non-Hausdorff spaces -/

/-- The one-point compactification of the sequential fan is a KC space. -/
theorem onePoint_sequentialFan_kcSpace : KCSpace (OnePoint SequentialFan) where
  isClosed_of_isCompact K hK := by
    by_cases hinf : (OnePoint.infty : OnePoint SequentialFan) ∈ K
    · rw [← isOpen_compl_iff]
      have hsub : Kᶜ ⊆ range ((↑) : SequentialFan → OnePoint SequentialFan) := by
        rintro x hx
        rcases x with _ | y
        · exact absurd hinf hx
        · exact ⟨y, rfl⟩
      rw [← image_preimage_eq_iff.mpr hsub]
      refine OnePoint.isOpen_image_coe.mpr ?_
      rw [← isClosed_compl_iff]
      let A : Set SequentialFan := ((↑) : SequentialFan → OnePoint SequentialFan) ⁻¹' K
      have hAeq : (((↑) : SequentialFan → OnePoint SequentialFan) ⁻¹' Kᶜ)ᶜ = A := by
        ext y; simp only [preimage_compl, compl_compl, mem_preimage, A]
      rw [hAeq]
      by_cases hv : SequentialFan.vertex ∈ A
      · exact SequentialFan.isClosed_of_vertex_mem hv
      · by_contra hnotcl
        have hv_cl : SequentialFan.vertex ∈ closure A := by
          by_contra hnot
          have hcl_sub : closure A ⊆ A := fun x hx ↦ by
            by_cases hxv : x = SequentialFan.vertex
            · exact absurd (hxv ▸ hx) hnot
            · obtain ⟨y, hyx, hyA⟩ := mem_closure_iff.mp hx {x}
                (SequentialFan.isOpen_singleton_of_ne hxv) rfl
              exact hyx ▸ hyA
          exact hnotcl (isClosed_of_closure_subset hcl_sub)
        obtain ⟨u, huA, huv⟩ :=
          FrechetUrysohnSpace.closure_subset_seqClosure A hv_cl
        have hcompS : IsCompact (insert SequentialFan.vertex (range u)) :=
          huv.isCompact_insert_range
        have hclS : IsClosed (insert SequentialFan.vertex (range u)) :=
          SequentialFan.isClosed_of_vertex_mem (mem_insert _ _)
        let U₀ : Set (OnePoint SequentialFan) :=
          (((↑) : SequentialFan → OnePoint SequentialFan) ''
            insert SequentialFan.vertex (range u))ᶜ
        have hU₀o : IsOpen U₀ := by
          rw [OnePoint.isOpen_iff_of_mem (by simp [U₀])]
          have hpre : (((↑) : SequentialFan → OnePoint SequentialFan) ⁻¹' U₀)ᶜ =
              insert SequentialFan.vertex (range u) := by
            ext y; simp only [image_insert_eq, preimage_compl, compl_compl, mem_preimage,
                mem_insert_iff, OnePoint.some_eq_iff, mem_image, mem_range, exists_eq_right, U₀]
          rw [hpre]
          exact ⟨hclS, hcompS⟩
        let V : Option ℕ → Set (OnePoint SequentialFan)
          | none => U₀
          | some n => {(u n : OnePoint SequentialFan)}
        have hVo : ∀ i, IsOpen (V i) := by
          rintro (_ | n)
          · exact hU₀o
          · have hne : u n ≠ SequentialFan.vertex := fun h ↦ hv (h ▸ huA n)
            have hsing : ((↑) : SequentialFan → OnePoint SequentialFan) '' {u n} =
                {(u n : OnePoint SequentialFan)} := Set.image_singleton
            change IsOpen {(u n : OnePoint SequentialFan)}
            rw [← hsing]
            exact OnePoint.isOpen_image_coe.mpr (SequentialFan.isOpen_singleton_of_ne hne)
        have hcov : K ⊆ ⋃ i, V i := by
          intro x hx
          by_cases hxU : x ∈ U₀
          · exact mem_iUnion.mpr ⟨none, hxU⟩
          · simp only [U₀, mem_compl_iff, not_not, mem_image, mem_insert_iff, mem_range] at hxU
            obtain ⟨y, rfl | ⟨n, rfl⟩, rfl⟩ := hxU
            · exact absurd hx hv
            · exact mem_iUnion.mpr ⟨some n, rfl⟩
        obtain ⟨t, ht⟩ := hK.elim_finite_subcover V hVo hcov
        have hfin_range : (range u).Finite := by
          let F : Finset ℕ := t.biUnion fun i ↦ match i with | none => ∅ | some n => {n}
          refine (F.finite_toSet.image u).subset ?_
          rintro _ ⟨n, rfl⟩
          have hunK : (u n : OnePoint SequentialFan) ∈ K := huA n
          obtain ⟨i, hit, hui⟩ := mem_iUnion₂.mp (ht hunK)
          cases i with
          | none =>
            exfalso
            exact hui ⟨u n, Or.inr ⟨n, rfl⟩, rfl⟩
          | some m =>
            have hnm : u n = u m := OnePoint.coe_injective hui
            exact ⟨m, Finset.mem_biUnion.mpr ⟨some m, hit, Finset.mem_singleton_self m⟩, hnm.symm⟩
        have hcl_range : IsClosed (range u) := hfin_range.isClosed
        have hv_in : SequentialFan.vertex ∈ range u :=
          hcl_range.mem_of_tendsto huv (Eventually.of_forall fun n ↦ ⟨n, rfl⟩)
        obtain ⟨n, hn⟩ := hv_in
        exact hv (hn ▸ huA n)
    · have hsub : K ⊆ range ((↑) : SequentialFan → OnePoint SequentialFan) := by
        intro x hx
        rcases x with _ | y
        · exact absurd hx hinf
        · exact ⟨y, rfl⟩
      let A : Set SequentialFan := ((↑) : SequentialFan → OnePoint SequentialFan) ⁻¹' K
      have hAK : ((↑) : SequentialFan → OnePoint SequentialFan) '' A = K :=
        image_preimage_eq_iff.mpr hsub
      have hAc : IsCompact A :=
        (OnePoint.isOpenEmbedding_coe.isEmbedding.isCompact_iff).mpr (hAK.symm ▸ hK)
      rw [← isOpen_compl_iff]
      rw [OnePoint.isOpen_iff_of_mem hinf]
      have hpre : (((↑) : SequentialFan → OnePoint SequentialFan) ⁻¹' Kᶜ)ᶜ = A := by
        ext y; simp only [preimage_compl, compl_compl, mem_preimage, A]
      rw [hpre]
      exact ⟨hAc.isClosed, hAc⟩

/-- The one-point compactification of the sequential fan is Fréchet–Urysohn. -/
theorem onePoint_sequentialFan_frechetUrysohnSpace :
    FrechetUrysohnSpace (OnePoint SequentialFan) where
  closure_subset_seqClosure A x hx := by
    cases x with
    | infty =>
      have hcov : ∀ N : ℕ, ∃ y ∈ A, y ∈ (((↑) : SequentialFan → OnePoint SequentialFan) ''
          SequentialFan.initialSpines N)ᶜ := fun N ↦ by
        let U : Set (OnePoint SequentialFan) :=
          (((↑) : SequentialFan → OnePoint SequentialFan) '' SequentialFan.initialSpines N)ᶜ
        have hUo : IsOpen U := by
          rw [OnePoint.isOpen_iff_of_mem (by simp [U])]
          have hpre : (((↑) : SequentialFan → OnePoint SequentialFan) ⁻¹' U)ᶜ =
              SequentialFan.initialSpines N := by ext y; simp only [preimage_compl, compl_compl,
                  mem_preimage, mem_image, OnePoint.some_eq_iff, exists_eq_right, U]
          rw [hpre]
          exact ⟨SequentialFan.isClosed_of_vertex_mem (SequentialFan.vertex_mem_initialSpines N),
            SequentialFan.isCompact_initialSpines N⟩
        obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx U hUo (by simp [U])
        exact ⟨y, hyA, hyU⟩
      choose u huA huU using hcov
      refine ⟨u, huA, ?_⟩
      rw [tendsto_nhds]
      intro U hUo hinf
      have hcomp : IsCompact (((↑) : SequentialFan → OnePoint SequentialFan) ⁻¹' U)ᶜ :=
        (OnePoint.isOpen_iff_of_mem hinf).mp hUo |>.2
      obtain ⟨N, hN⟩ := SequentialFan.exists_spine_bound_of_isCompact hcomp
      refine eventually_atTop.mpr ⟨N, fun n hn ↦ ?_⟩
      by_contra hnotU
      rcases hu_eq : u n with _ | y
      · exact hnotU (hu_eq ▸ hinf)
      · have hy_not : y ∈ (((↑) : SequentialFan → OnePoint SequentialFan) ⁻¹' U)ᶜ :=
          fun hyU ↦ hnotU (hu_eq ▸ hyU)
        have hy_sp : y ∈ SequentialFan.initialSpines N := hN hy_not
        have hy_sp' : y ∈ SequentialFan.initialSpines n := fun m k hmk ↦
          lt_of_lt_of_le (hy_sp m k hmk) hn
        exact huU n ⟨y, hy_sp', hu_eq.symm⟩
    | coe y =>
      have hy : y ∈ closure (((↑) : SequentialFan → OnePoint SequentialFan) ⁻¹' A) := by
        rw [mem_closure_iff]
        intro V hVo hyV
        obtain ⟨z, hzV, hzA⟩ := mem_closure_iff.mp hx _ (OnePoint.isOpen_image_coe.mpr hVo)
          ⟨y, hyV, rfl⟩
        obtain ⟨w, hwV, rfl⟩ := hzV
        exact ⟨w, hwV, hzA⟩
      obtain ⟨u, huA, huy⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hy
      exact ⟨fun n ↦ (u n : OnePoint SequentialFan), fun n ↦ huA n,
        OnePoint.continuous_coe.tendsto y |>.comp huy⟩

/-- The converging sequence of non-Hausdorff spaces is a KC space. -/
theorem convergingSequenceNonHausdorff_kcSpace :
    KCSpace (OnePoint (OnePoint SequentialFan × ℕ)) where
  isClosed_of_isCompact K hK := by
    have : KCSpace (OnePoint SequentialFan) := onePoint_sequentialFan_kcSpace
    by_cases hinf : (OnePoint.infty : OnePoint (OnePoint SequentialFan × ℕ)) ∈ K
    · rw [← isOpen_compl_iff]
      have hsub : Kᶜ ⊆ range ((↑) : OnePoint SequentialFan × ℕ →
          OnePoint (OnePoint SequentialFan × ℕ)) := by
        rintro (_ | p) hx
        · exact absurd hinf hx
        · exact ⟨p, rfl⟩
      rw [← image_preimage_eq_iff.mpr hsub]
      refine OnePoint.isOpen_image_coe.mpr ?_
      rw [isOpen_iff_mem_nhds]
      rintro ⟨y, k⟩ hnotK
      let slice : Set (OnePoint SequentialFan) :=
        ConvergingSequenceNonHausdorff.incl k ⁻¹' K
      have hcl_slice : IsClosed slice := by
        have hcomp_slice : IsCompact slice := by
          have hcl_range : IsClosed (range (ConvergingSequenceNonHausdorff.incl k)) := by
            have heq : range (ConvergingSequenceNonHausdorff.incl k) =
                ConvergingSequenceNonHausdorff.tail k \
                  ConvergingSequenceNonHausdorff.tail (k + 1) := by
              ext z
              cases z with
              | infty =>
                simp only [mem_range, Set.mem_sdiff, ConvergingSequenceNonHausdorff.infty_mem_tail,
                  not_true_eq_false, and_false, iff_false, not_exists]
                exact fun w h ↦ OnePoint.coe_ne_infty (w, k) h
              | coe p =>
                rcases p with ⟨w, m⟩
                simp only [mem_range, Set.mem_sdiff, ConvergingSequenceNonHausdorff.incl,
                  ConvergingSequenceNonHausdorff.coe_mem_tail, OnePoint.coe_eq_coe, Prod.mk.injEq]
                constructor
                · rintro ⟨w', rfl, rfl⟩; exact ⟨le_rfl, by omega⟩
                · rintro ⟨h1, h2⟩; exact ⟨w, rfl, by omega⟩
            rw [heq]
            exact (ConvergingSequenceNonHausdorff.isClopen_tail k).isClosed.sdiff
              (ConvergingSequenceNonHausdorff.isClopen_tail (k + 1)).isOpen
          have hcomp_inter : IsCompact (K ∩ range (ConvergingSequenceNonHausdorff.incl k)) :=
            hK.inter_right hcl_range
          have hemb : IsEmbedding (ConvergingSequenceNonHausdorff.incl k) :=
            (IsOpenEmbedding.of_continuous_injective_isOpenMap
              (ConvergingSequenceNonHausdorff.continuous_incl k)
              (ConvergingSequenceNonHausdorff.incl_injective k)
              (ConvergingSequenceNonHausdorff.isOpenMap_incl k)).isEmbedding
          have himg : ConvergingSequenceNonHausdorff.incl k '' slice =
              K ∩ range (ConvergingSequenceNonHausdorff.incl k) := by
            ext z
            simp only [slice, mem_image, mem_preimage, mem_inter_iff, mem_range]
            exact ⟨fun ⟨x, hxK, hxz⟩ ↦ ⟨hxz ▸ hxK, x, hxz⟩,
              fun ⟨hzK, x, hxz⟩ ↦ ⟨x, hxz.symm ▸ hzK, hxz⟩⟩
          exact hemb.isCompact_iff.mpr (himg.symm ▸ hcomp_inter)
        exact KCSpace.isClosed_of_isCompact slice hcomp_slice
      have hopen_prod : IsOpen (sliceᶜ ×ˢ ({k} : Set ℕ)) :=
        hcl_slice.isOpen_compl.prod (isOpen_discrete _)
      exact Filter.mem_of_superset (hopen_prod.mem_nhds ⟨hnotK, rfl⟩) (by
        rintro ⟨w, m⟩ ⟨hw, rfl⟩
        exact hw)
    · have hsub : K ⊆ range ((↑) : OnePoint SequentialFan × ℕ →
          OnePoint (OnePoint SequentialFan × ℕ)) := by
        rintro (_ | p) hx
        · exact absurd hx hinf
        · exact ⟨p, rfl⟩
      let A : Set (OnePoint SequentialFan × ℕ) :=
        ((↑) : OnePoint SequentialFan × ℕ → OnePoint (OnePoint SequentialFan × ℕ)) ⁻¹' K
      have hAK : ((↑) : OnePoint SequentialFan × ℕ →
          OnePoint (OnePoint SequentialFan × ℕ)) '' A = K :=
        image_preimage_eq_iff.mpr hsub
      have hAc : IsCompact A :=
        (OnePoint.isOpenEmbedding_coe.isEmbedding.isCompact_iff).mpr (hAK.symm ▸ hK)
      have hAcl : IsClosed A := by
        rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
        rintro ⟨y, k⟩ hnotA
        have hcomp_slice : IsCompact {w : OnePoint SequentialFan | (w, k) ∈ A} := by
          have heq : {w : OnePoint SequentialFan | (w, k) ∈ A} =
              Prod.fst '' (A ∩ (Set.univ ×ˢ ({k} : Set ℕ))) := by
            ext w; simp only [mem_ofPred_eq, mem_image, mem_inter_iff, mem_prod, mem_univ,
                mem_singleton_iff, true_and, Prod.exists, exists_and_right, ↓existsAndEq, and_true,
                exists_eq_right]
          rw [heq]
          exact (hAc.inter_right (isClosed_univ.prod (isClosed_discrete _))).image continuous_fst
        have hcl_slice : IsClosed {w : OnePoint SequentialFan | (w, k) ∈ A} :=
          KCSpace.isClosed_of_isCompact _ hcomp_slice
        have hopen_prod : IsOpen ({w : OnePoint SequentialFan | (w, k) ∈ A}ᶜ ×ˢ ({k} : Set ℕ)) :=
          hcl_slice.isOpen_compl.prod (isOpen_discrete _)
        exact Filter.mem_of_superset (hopen_prod.mem_nhds ⟨hnotA, rfl⟩) (by
          rintro ⟨w, m⟩ ⟨hw, rfl⟩; exact hw)
      rw [← isOpen_compl_iff, OnePoint.isOpen_iff_of_mem hinf]
      have hpre : (((↑) : OnePoint SequentialFan × ℕ →
          OnePoint (OnePoint SequentialFan × ℕ)) ⁻¹' Kᶜ)ᶜ = A := by ext p; simp only [
              preimage_compl, compl_compl, mem_preimage, A]
      rw [hpre]
      exact ⟨hAcl, hAc⟩

/-- The converging sequence of non-Hausdorff spaces is Fréchet–Urysohn. -/
theorem convergingSequenceNonHausdorff_frechetUrysohnSpace :
    FrechetUrysohnSpace (OnePoint (OnePoint SequentialFan × ℕ)) where
  closure_subset_seqClosure A x hx := by
    have : FrechetUrysohnSpace (OnePoint SequentialFan) :=
      onePoint_sequentialFan_frechetUrysohnSpace
    cases x with
    | infty =>
      have hcov : ∀ n : ℕ, ∃ y ∈ A, y ∈ ConvergingSequenceNonHausdorff.tail n := fun n ↦ by
        obtain ⟨y, hyT, hyA⟩ := mem_closure_iff.mp hx _
          (ConvergingSequenceNonHausdorff.isClopen_tail n).isOpen
          (ConvergingSequenceNonHausdorff.infty_mem_tail n)
        exact ⟨y, hyA, hyT⟩
      choose u huA huT using hcov
      refine ⟨u, huA, ?_⟩
      rw [ConvergingSequenceNonHausdorff.hasBasis_nhds_infty.tendsto_right_iff]
      intro n _
      refine eventually_atTop.mpr ⟨n, fun m hm ↦ ?_⟩
      have hsub :
          ConvergingSequenceNonHausdorff.tail m ⊆ ConvergingSequenceNonHausdorff.tail n := by
        intro z hk
        cases z with
        | infty => exact ConvergingSequenceNonHausdorff.infty_mem_tail n
        | coe p =>
          rcases p with ⟨w, k⟩
          rw [ConvergingSequenceNonHausdorff.coe_mem_tail] at hk ⊢
          omega
      exact hsub (huT m)
    | coe p =>
      rcases p with ⟨y, k⟩
      have hemb : IsOpenEmbedding (ConvergingSequenceNonHausdorff.incl k) :=
        IsOpenEmbedding.of_continuous_injective_isOpenMap
          (ConvergingSequenceNonHausdorff.continuous_incl k)
          (ConvergingSequenceNonHausdorff.incl_injective k)
          (ConvergingSequenceNonHausdorff.isOpenMap_incl k)
      have hy : y ∈ closure (ConvergingSequenceNonHausdorff.incl k ⁻¹' A) := by
        rw [mem_closure_iff]
        intro V hVo hyV
        obtain ⟨z, hzV, hzA⟩ := mem_closure_iff.mp hx _ (hemb.isOpenMap V hVo) ⟨y, hyV, rfl⟩
        obtain ⟨w, hwV, rfl⟩ := hzV
        exact ⟨w, hwV, hzA⟩
      obtain ⟨u, huA, huy⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hy
      exact ⟨fun n ↦ ConvergingSequenceNonHausdorff.incl k (u n), fun n ↦ huA n,
        (ConvergingSequenceNonHausdorff.continuous_incl k).tendsto y |>.comp huy⟩

/-! ### Franklin–Rajagopalan space and point -/

private theorem countablyTightSpace_of_sequentialSpace {X : Type*} [TopologicalSpace X]
    [SequentialSpace X] : CountablyTightSpace X where
  out A x hx := by
    let B : Set X := ⋃ (C : Set X) (_ : C ⊆ A ∧ C.Countable), closure C
    have hB_seq : IsSeqClosed B := by
      intro u y hu hy
      have hchoose : ∀ n : ℕ, ∃ C : Set X, C ⊆ A ∧ C.Countable ∧ u n ∈ closure C := fun n ↦ by
        obtain ⟨C, ⟨hCA, hCcnt⟩, huC⟩ := mem_iUnion₂.mp (hu n)
        exact ⟨C, hCA, hCcnt, huC⟩
      choose C hCA hCcnt huC using hchoose
      refine mem_iUnion₂.mpr ⟨⋃ n, C n, ⟨iUnion_subset hCA, countable_iUnion hCcnt⟩, ?_⟩
      exact isClosed_closure.mem_of_tendsto hy
        (Eventually.of_forall fun n ↦ closure_mono (subset_iUnion C n) (huC n))
    have hAB : A ⊆ B := fun a ha ↦
      mem_iUnion₂.mpr ⟨{a}, ⟨singleton_subset_iff.mpr ha, countable_singleton a⟩,
        subset_closure rfl⟩
    obtain ⟨C, ⟨hCA, hCcnt⟩, hxC⟩ := mem_iUnion₂.mp (closure_minimal hAB hB_seq.isClosed hx)
    exact ⟨C, hCA, hCcnt, hxC⟩

open scoped TopologyByExample in
/-- When `𝔱 = ℵ₁`, the Franklin–Rajagopalan space is first countable, hence Fréchet–Urysohn. -/
theorem franklinRajagopalan_frechetUrysohnSpace_of_towerNumber_eq
    (h : 𝔱 = Cardinal.aleph 1) : FrechetUrysohnSpace FranklinRajagopalan := by
  have : FirstCountableTopology FranklinRajagopalan :=
    FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq h
  infer_instance

open scoped TopologyByExample in
/-- When `𝔱 = ℵ₁`, the Franklin–Rajagopalan space is sequential. -/
theorem franklinRajagopalan_sequentialSpace_of_towerNumber_eq
    (h : 𝔱 = Cardinal.aleph 1) : SequentialSpace FranklinRajagopalan := by
  have : FirstCountableTopology FranklinRajagopalan :=
    FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq h
  infer_instance

open scoped TopologyByExample in
/-- When `𝔱 = ℵ₁`, the Franklin–Rajagopalan space is countably tight. -/
theorem franklinRajagopalan_countablyTightSpace_of_towerNumber_eq
    (h : 𝔱 = Cardinal.aleph 1) : CountablyTightSpace FranklinRajagopalan := by
  have : SequentialSpace FranklinRajagopalan :=
    franklinRajagopalan_sequentialSpace_of_towerNumber_eq h
  exact countablyTightSpace_of_sequentialSpace

open scoped TopologyByExample in
/-- When `𝔱 ≠ ℵ₁`, the Franklin–Rajagopalan space is not countably tight (at index `ω₁`). -/
theorem franklinRajagopalan_not_countablyTightSpace_of_towerNumber_ne
    (h : 𝔱 ≠ Cardinal.aleph 1) : ¬CountablyTightSpace FranklinRajagopalan := by
  intro hct
  have hlt_len : Ordinal.omega 1 < towerLength := by
    by_contra hle
    push Not at hle
    have h1 : 𝔱 ≤ Cardinal.aleph 1 := by
      have hc : towerLength.card ≤ (Ordinal.omega 1).card := Ordinal.card_le_card hle
      have hct : towerLength.card = 𝔱 :=
        (Cardinal.mk_toType towerLength).symm.trans mk_toType_towerLength
      rwa [hct, Ordinal.card_omega] at hc
    have h2 : Cardinal.aleph 1 ≤ 𝔱 := aleph_one_le_iff.mpr aleph0_lt_towerNumber
    exact h (le_antisymm h1 h2)
  let i : FranklinRajagopalan.Index := Ordinal.ToType.mk ⟨Ordinal.omega 1, hlt_len⟩
  have hi : towerOrd i = Ordinal.omega 1 := towerOrd_mk _
  let A : Set FranklinRajagopalan := FranklinRajagopalan.index '' Iio i
  have hmem : FranklinRajagopalan.index i ∈ closure A := by
    rw [mem_closure_iff_nhds]
    intro U hU
    obtain ⟨⟨g, F⟩, hg, hsub⟩ := (FranklinRajagopalan.hasBasis_nhds_index i).mem_iff.mp hU
    have hex : ∃ j : FranklinRajagopalan.Index,
        g < (j : WithBot FranklinRajagopalan.Index) ∧ j < i := by
      cases g with
      | bot =>
        have hpos : (0 : Ordinal.{0}) < Ordinal.omega 1 :=
          lt_of_le_of_lt zero_le Ordinal.omega0_lt_omega_one
        let j : FranklinRajagopalan.Index :=
          Ordinal.ToType.mk ⟨0, hpos.trans hlt_len⟩
        refine ⟨j, WithBot.bot_lt_coe j, towerOrd_lt_towerOrd.mp ?_⟩
        exact (towerOrd_mk _).trans_lt (hi.symm ▸ hpos)
      | coe γ =>
        have hγi : γ < i := WithBot.coe_lt_coe.mp hg
        have hγ_lt : towerOrd γ < Ordinal.omega 1 :=
          hi ▸ towerOrd_lt_towerOrd.mpr hγi
        have hs_lt : Order.succ (towerOrd γ) < Ordinal.omega 1 :=
          (Cardinal.isSuccLimit_omega 1).succ_lt hγ_lt
        let j : FranklinRajagopalan.Index :=
          Ordinal.ToType.mk ⟨Order.succ (towerOrd γ), hs_lt.trans hlt_len⟩
        refine ⟨j, WithBot.coe_lt_coe.mpr (towerOrd_lt_towerOrd.mp ?_),
          towerOrd_lt_towerOrd.mp ?_⟩
        · exact (Order.lt_succ _).trans_eq (towerOrd_mk ⟨Order.succ (towerOrd γ), _⟩).symm
        · exact (towerOrd_mk _).trans_lt (hi.symm ▸ hs_lt)
    obtain ⟨j, hgj, hji⟩ := hex
    refine ⟨FranklinRajagopalan.index j, hsub ?_, ⟨j, hji, rfl⟩⟩
    exact Or.inl ⟨j, ⟨hgj, hji.le⟩, rfl⟩
  obtain ⟨C, hCsub, hCcnt, hiC⟩ := hct.out A (FranklinRajagopalan.index i) hmem
  let J : Set FranklinRajagopalan.Index := FranklinRajagopalan.index ⁻¹' C
  have hJcnt : J.Countable := hCcnt.preimage (fun a b hab ↦ Sum.inr.inj hab)
  have hJord : ∀ γ ∈ J, towerOrd γ < Ordinal.omega 1 := fun γ hγ ↦ by
    obtain ⟨j, hji, hj⟩ := hCsub (show FranklinRajagopalan.index γ ∈ C from hγ)
    have : j = γ := Sum.inr.inj hj
    subst this
    exact hi ▸ towerOrd_lt_towerOrd.mpr hji
  have hb_lt : ∃ b < Ordinal.omega 1, ∀ γ ∈ J, towerOrd γ ≤ b := by
    rcases J.eq_empty_or_nonempty with hJemp | ⟨γ₀, hγ₀⟩
    · exact ⟨0, lt_of_le_of_lt zero_le Ordinal.omega0_lt_omega_one, fun γ hγ ↦ by
        rw [hJemp] at hγ; exact False.elim hγ⟩
    · obtain ⟨e, he⟩ := hJcnt.exists_eq_range ⟨γ₀, hγ₀⟩
      refine ⟨⨆ n : ℕ, towerOrd (e n), Ordinal.iSup_lt_omega_one fun n ↦
        hJord (e n) (he ▸ mem_range_self n), fun γ hγ ↦ ?_⟩
      rw [he] at hγ
      obtain ⟨n, rfl⟩ := hγ
      exact Ordinal.le_iSup (fun m ↦ towerOrd (e m)) n
  obtain ⟨b, hb_lt, hb_ub⟩ := hb_lt
  let β : FranklinRajagopalan.Index := Ordinal.ToType.mk ⟨b, hb_lt.trans hlt_len⟩
  have hβi : β < i := towerOrd_lt_towerOrd.mp ((towerOrd_mk _).trans_lt (hi.symm ▸ hb_lt))
  have hnhds : FranklinRajagopalan.basic (β : WithBot FranklinRajagopalan.Index) i ∅ ∈
      𝓝 (FranklinRajagopalan.index i) :=
    (FranklinRajagopalan.hasBasis_nhds_index i).mem_of_mem
      (i := ((β : WithBot FranklinRajagopalan.Index), (∅ : Finset ℕ)))
      (WithBot.coe_lt_coe.mpr hβi)
  obtain ⟨x, hxU, hxC⟩ := mem_closure_iff_nhds.mp hiC _ hnhds
  obtain ⟨j, _, rfl⟩ := hCsub hxC
  rcases hxU with ⟨j', ⟨hβj', _⟩, hj'⟩ | ⟨n, _, h⟩
  · have hjj : j' = j := Sum.inr.inj hj'
    subst hjj
    have hlt : b < towerOrd j' := by
      have := towerOrd_lt_towerOrd.mpr (WithBot.coe_lt_coe.mp hβj')
      rwa [towerOrd_mk] at this
    exact not_lt.mpr (hb_ub j' hxC) hlt
  · cases h

open scoped TopologyByExample in
/-- When `𝔱 ≠ ℵ₁`, the Franklin–Rajagopalan space is not sequential. -/
theorem franklinRajagopalan_not_sequentialSpace_of_towerNumber_ne
    (h : 𝔱 ≠ Cardinal.aleph 1) : ¬SequentialSpace FranklinRajagopalan := fun _ ↦
  franklinRajagopalan_not_countablyTightSpace_of_towerNumber_ne h
    countablyTightSpace_of_sequentialSpace

open scoped TopologyByExample in
/-- When `𝔱 ≠ ℵ₁`, the Franklin–Rajagopalan space is not Fréchet–Urysohn. -/
theorem franklinRajagopalan_not_frechetUrysohnSpace_of_towerNumber_ne
    (h : 𝔱 ≠ Cardinal.aleph 1) : ¬FrechetUrysohnSpace FranklinRajagopalan := fun _ ↦
  franklinRajagopalan_not_countablyTightSpace_of_towerNumber_ne h
    countablyTightSpace_of_sequentialSpace

open scoped TopologyByExample in
/-- When `𝔱 = ℵ₁`, the Franklin–Rajagopalan point space is countably tight. -/
theorem franklinRajagopalanPoint_countablyTightSpace_of_towerNumber_eq
    (h : 𝔱 = Cardinal.aleph 1) : CountablyTightSpace FranklinRajagopalanPoint where
  out A z hz := by
    cases z with
    | infty =>
      let Nset : Set FranklinRajagopalanPoint :=
        insert FranklinRajagopalanPoint.infty
          (range fun n : ℕ ↦ (FranklinRajagopalan.nat n : FranklinRajagopalanPoint))
      have hNcnt : Nset.Countable := (countable_range _).insert _
      refine ⟨A ∩ Nset, inter_subset_left, hNcnt.mono inter_subset_right, ?_⟩
      rw [mem_closure_iff_nhds] at hz ⊢
      intro U hU
      obtain ⟨⟨i, F⟩, _, hsub⟩ := FranklinRajagopalanPoint.hasBasis_nhds_infty.mem_iff.mp hU
      obtain ⟨y, hyV, hyA⟩ := hz _ (FranklinRajagopalanPoint.hasBasis_nhds_infty.mem_of_mem
        (i := (i, F)) trivial)
      refine ⟨y, hsub hyV, hyA, ?_⟩
      rcases hyV with rfl | ⟨n, _, rfl⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨n, rfl⟩
    | coe x =>
      have : CountablyTightSpace FranklinRajagopalan :=
        franklinRajagopalan_countablyTightSpace_of_towerNumber_eq h
      have hx : x ∈ closure (((↑) : FranklinRajagopalan → FranklinRajagopalanPoint) ⁻¹' A) := by
        rw [mem_closure_iff]
        intro V hVo hxV
        obtain ⟨y, hyV, hyA⟩ := mem_closure_iff.mp hz _
          (FranklinRajagopalanPoint.isOpen_image_some hVo) ⟨x, hxV, rfl⟩
        obtain ⟨w, hwV, rfl⟩ := hyV
        exact ⟨w, hwV, hyA⟩
      obtain ⟨C, hCsub, hCcnt, hxC⟩ := CountablyTightSpace.out _ x hx
      refine ⟨((↑) : FranklinRajagopalan → FranklinRajagopalanPoint) '' C,
        image_subset_iff.mpr hCsub, hCcnt.image _, ?_⟩
      exact image_closure_subset_closure_image
        FranklinRajagopalanPoint.isOpenEmbedding_some.continuous ⟨x, hxC, rfl⟩

open scoped TopologyByExample in
/-- When `𝔱 ≠ ℵ₁`, the Franklin–Rajagopalan point space is not countably tight. -/
theorem franklinRajagopalanPoint_not_countablyTightSpace_of_towerNumber_ne
    (h : 𝔱 ≠ Cardinal.aleph 1) : ¬CountablyTightSpace FranklinRajagopalanPoint :=
  TailCleanupMainClosures.not_countablyTightSpace_of_isInducing
    FranklinRajagopalanPoint.isOpenEmbedding_some.isInducing
    (franklinRajagopalan_not_countablyTightSpace_of_towerNumber_ne h)

/-- The Franklin–Rajagopalan point space is not sequential (in ZFC): `{∞}ᶜ` is sequentially
closed because a maximal tower has no infinite pseudo-intersection, yet `{∞}ᶜ` is not closed. -/
theorem franklinRajagopalanPoint_not_sequentialSpace :
    ¬SequentialSpace FranklinRajagopalanPoint := by
  intro hseq
  let S : Set FranklinRajagopalanPoint := {FranklinRajagopalanPoint.infty}ᶜ
  have hnotcl : ¬IsClosed S := by
    intro hcl
    have hinf_cl : FranklinRajagopalanPoint.infty ∈ closure S := by
      rw [mem_closure_iff_nhds]
      intro U hU
      obtain ⟨⟨i, F⟩, _, hsub⟩ := FranklinRajagopalanPoint.hasBasis_nhds_infty.mem_iff.mp hU
      have hinf : (FranklinRajagopalan.shiftedTower i \ (F : Set ℕ)).Infinite :=
        (FranklinRajagopalan.isTower_shiftedTower.infinite i).sdiff F.finite_toSet
      obtain ⟨n, hn⟩ := hinf.nonempty
      exact ⟨(FranklinRajagopalan.nat n : FranklinRajagopalanPoint),
        hsub (Or.inr ⟨n, hn, rfl⟩), FranklinRajagopalanPoint.some_ne_infty _⟩
    rw [hcl.closure_eq] at hinf_cl
    exact hinf_cl rfl
  have hseqcl : IsSeqClosed S := by
    intro u z hu hz
    cases z with
    | coe x => exact FranklinRajagopalanPoint.some_ne_infty x
    | infty =>
      exfalso
      let i₀ : FranklinRajagopalan.Index := Classical.arbitrary _
      have hev₀ : ∀ᶠ k in atTop,
          u k ∈ FranklinRajagopalanPoint.nbhdInfty i₀ ∅ :=
        hz.eventually (FranklinRajagopalanPoint.hasBasis_nhds_infty.mem_of_mem
          (i := (i₀, ∅)) trivial)
      obtain ⟨K, hK⟩ := eventually_atTop.mp hev₀
      have hex_nat : ∀ k ≥ K, ∃ n : ℕ,
          u k = (FranklinRajagopalan.nat n : FranklinRajagopalanPoint) := fun k hk ↦ by
        rcases hK k hk with hinf | ⟨n, _, hEq⟩
        · exact absurd hinf (hu k)
        · exact ⟨n, hEq.symm⟩
      let a : ℕ → ℕ := fun m ↦ (hex_nat (K + m) (Nat.le_add_right K m)).choose
      have ha_eq : ∀ m, u (K + m) = (FranklinRajagopalan.nat (a m) : FranklinRajagopalanPoint) :=
        fun m ↦ (hex_nat (K + m) (Nat.le_add_right K m)).choose_spec
      have hA_inf : (range a).Infinite := by
        intro hfin
        let F : Finset ℕ := hfin.toFinset
        have hevF : ∀ᶠ k in atTop, u k ∈ FranklinRajagopalanPoint.nbhdInfty i₀ F :=
          hz.eventually (FranklinRajagopalanPoint.hasBasis_nhds_infty.mem_of_mem
            (i := (i₀, F)) trivial)
        obtain ⟨M, hM⟩ := eventually_atTop.mp hevF
        have hmem := hM (K + M) (Nat.le_add_left M K)
        rw [ha_eq M] at hmem
        rcases hmem with hinf | ⟨n, hn, hEq⟩
        · exact FranklinRajagopalanPoint.some_ne_infty _ hinf
        · have han : a M = n := Sum.inl.inj (FranklinRajagopalanPoint.some_inj.mp hEq.symm)
          exact hn.2 (hfin.mem_toFinset.mpr ⟨M, han⟩)
      obtain ⟨i, hi⟩ := FranklinRajagopalan.isTower_shiftedTower.exists_not_almostSubset
        (range a) hA_inf
      apply hi
      rw [almostSubset_iff]
      have hevi : ∀ᶠ k in atTop, u k ∈ FranklinRajagopalanPoint.nbhdInfty i ∅ :=
        hz.eventually (FranklinRajagopalanPoint.hasBasis_nhds_infty.mem_of_mem
          (i := (i, ∅)) trivial)
      obtain ⟨M, hM⟩ := eventually_atTop.mp hevi
      refine ((Finset.range M).finite_toSet.image a).subset ?_
      rintro n ⟨⟨m, rfl⟩, hnot⟩
      refine ⟨m, Finset.mem_range.mpr ?_, rfl⟩
      by_contra hge
      have hmem := hM (K + m) (Nat.le_trans (not_lt.mp hge) (Nat.le_add_left m K))
      rw [ha_eq m] at hmem
      rcases hmem with hinf | ⟨n', hn', hEq⟩
      · exact FranklinRajagopalanPoint.some_ne_infty _ hinf
      · have han : a m = n' := Sum.inl.inj (FranklinRajagopalanPoint.some_inj.mp hEq.symm)
        exact hnot (han ▸ hn'.1)
  exact hnotcl hseqcl.isClosed

/-! ### Gillman–Jerison's Λ -/

private noncomputable def lambdaSepSin : ℝ → ℝ := fun x ↦ |Real.sin (Real.pi * x)|

private noncomputable def lambdaSepUnit : ℝ → I := fun x ↦
  ⟨lambdaSepSin x, abs_nonneg _, by
    change |Real.sin (Real.pi * x)| ≤ 1
    exact Real.abs_sin_le_one _⟩

private theorem continuous_lambdaSepUnit : Continuous lambdaSepUnit :=
  Continuous.subtype_mk (continuous_abs.comp (Real.continuous_sin.comp
    (continuous_const.mul continuous_id))) _

private theorem lambdaSepUnit_nat (n : ℕ) : lambdaSepUnit (n : ℝ) = 0 := by
  ext
  change |Real.sin (Real.pi * (n : ℝ))| = 0
  rw [mul_comm, Real.sin_nat_mul_pi, abs_zero]

private theorem lambdaSepUnit_ge_on_interval (n : ℕ) {t : ℝ} (ht1 : 1 / 4 ≤ t) (ht2 : t ≤ 3 / 4) :
    (1 / 2 : ℝ) ≤ (lambdaSepUnit ((n : ℝ) + t) : ℝ) := by
  change (1 / 2 : ℝ) ≤ |Real.sin (Real.pi * ((n : ℝ) + t))|
  have hmul : Real.pi * ((n : ℝ) + t) = Real.pi * t + (n : ℝ) * Real.pi := by ring
  rw [hmul, Real.sin_add_nat_mul_pi, abs_mul, abs_pow, abs_neg, abs_one, one_pow, one_mul]
  have h1 : Real.pi / 4 ≤ Real.pi * t := by nlinarith [Real.pi_pos]
  have h2 : Real.pi * t ≤ 3 * Real.pi / 4 := by nlinarith [Real.pi_pos]
  have hsin_ge : Real.sin (Real.pi / 4) ≤ Real.sin (Real.pi * t) := by
    rcases le_total (Real.pi * t) (Real.pi / 2) with hle | hge
    · exact Real.sin_le_sin_of_le_of_le_pi_div_two
        (by linarith [Real.pi_pos]) hle h1
    · rw [← Real.sin_pi_sub (Real.pi * t)]
      exact Real.sin_le_sin_of_le_of_le_pi_div_two
        (by linarith [Real.pi_pos]) (by linarith) (by linarith)
  have hval : (1 / 2 : ℝ) ≤ Real.sin (Real.pi / 4) := by
    rw [Real.sin_pi_div_four]
    have : (1 : ℝ) ≤ √2 := by
      rw [← Real.sqrt_one]; exact Real.sqrt_le_sqrt (by norm_num)
    linarith
  have hpos : 0 ≤ Real.sin (Real.pi * t) := by linarith
  rw [abs_of_nonneg hpos]
  linarith

private noncomputable def lambdaTentVal (A : Set ℕ) (x : ℝ) : ℝ := by
  classical
  exact if ⌊x⌋ ≥ 0 ∧ Int.toNat ⌊x⌋ ∈ A then
    max 0 (min 1 (8 * (3 / 8 - |x - ((⌊x⌋ : ℝ) + 1 / 2)|)))
  else 0

private noncomputable def lambdaTent (A : Set ℕ) (x : ℝ) : I :=
  ⟨lambdaTentVal A x,
    by
      classical
      unfold lambdaTentVal
      split_ifs
      · exact le_max_left _ _
      · exact le_rfl,
    by
      classical
      unfold lambdaTentVal
      split_ifs
      · exact max_le zero_le_one (min_le_left _ _)
      · exact zero_le_one⟩

private theorem lambdaTent_eq_one_of_mem {A : Set ℕ} {n : ℕ} (hn : n ∈ A) {t : ℝ}
    (ht1 : 1 / 4 ≤ t) (ht2 : t ≤ 3 / 4) : lambdaTent A ((n : ℝ) + t) = 1 := by
  classical
  ext
  have hfl : ⌊(n : ℝ) + t⌋ = (n : ℤ) := by
    rw [Int.floor_eq_iff]
    exact ⟨by push_cast; linarith, by push_cast; linarith⟩
  have hcond : ⌊(n : ℝ) + t⌋ ≥ 0 ∧ Int.toNat ⌊(n : ℝ) + t⌋ ∈ A := by
    rw [hfl]; exact ⟨Int.natCast_nonneg n, by simpa only [Int.toNat_natCast] using hn⟩
  change lambdaTentVal A ((n : ℝ) + t) = 1
  unfold lambdaTentVal
  rw [ite_eq_left hcond, hfl]
  have habs : |((n : ℝ) + t) - (((n : ℤ) : ℝ) + 1 / 2)| ≤ 1 / 4 := by
    push_cast
    rw [abs_le]
    exact ⟨by linarith, by linarith⟩
  have hge1 : (1 : ℝ) ≤ 8 * (3 / 8 - |((n : ℝ) + t) - (((n : ℤ) : ℝ) + 1 / 2)|) := by linarith
  rw [min_eq_left hge1, max_eq_right zero_le_one]

private theorem lambdaTent_eq_zero_of_notMem {A : Set ℕ} {n : ℕ} (hn : n ∉ A) {t : ℝ}
    (ht1 : 1 / 4 ≤ t) (ht2 : t ≤ 3 / 4) : lambdaTent A ((n : ℝ) + t) = 0 := by
  classical
  ext
  have hfl : ⌊(n : ℝ) + t⌋ = (n : ℤ) := by
    rw [Int.floor_eq_iff]
    exact ⟨by push_cast; linarith, by push_cast; linarith⟩
  have hnot : ¬(⌊(n : ℝ) + t⌋ ≥ 0 ∧ Int.toNat ⌊(n : ℝ) + t⌋ ∈ A) := by
    rw [hfl]; intro h; exact hn (by simpa only [Int.toNat_natCast] using h.2)
  change lambdaTentVal A ((n : ℝ) + t) = 0
  unfold lambdaTentVal
  exact ite_eq_right (fun h ↦ False.elim (hnot h))

private theorem continuous_lambdaTent (A : Set ℕ) : Continuous (lambdaTent A) := by
  classical
  refine Continuous.subtype_mk ?_ _
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : ∃ m : ℤ, x = (m : ℝ)
  · obtain ⟨m, rfl⟩ := hx
    have hev : ∀ᶠ y in 𝓝 (m : ℝ), lambdaTentVal A y = 0 := by
      filter_upwards [Ioo_mem_nhds (show (m : ℝ) - 1 / 8 < (m : ℝ) by linarith)
        (show (m : ℝ) < (m : ℝ) + 1 / 8 by linarith)] with y ⟨hy1, hy2⟩
      unfold lambdaTentVal
      split_ifs with h
      · have habs : 3 / 8 < |y - ((⌊y⌋ : ℝ) + 1 / 2)| := by
          rcases le_or_gt (m : ℝ) y with hle | hlt
          · have hfl : ⌊y⌋ = m := Int.floor_eq_iff.mpr ⟨hle, by linarith⟩
            rw [hfl, abs_of_neg (by linarith)]; linarith
          · have hfl : ⌊y⌋ = m - 1 :=
              Int.floor_eq_iff.mpr ⟨by push_cast; linarith, by push_cast; linarith⟩
            rw [hfl]; push_cast; rw [abs_of_pos (by linarith)]; linarith
        have hle0 : min 1 (8 * (3 / 8 - |y - ((⌊y⌋ : ℝ) + 1 / 2)|)) ≤ 0 :=
          (min_le_right _ _).trans (by linarith)
        exact max_eq_left hle0
      · rfl
    exact continuousAt_const.congr (hev.mono fun _ h ↦ h.symm)
  · set m := ⌊x⌋
    have hm1 : (m : ℝ) < x := lt_of_le_of_ne (Int.floor_le x) fun h ↦ hx ⟨m, h.symm⟩
    have hm2 : x < (m : ℝ) + 1 := Int.lt_floor_add_one x
    have hev : ∀ᶠ y in 𝓝 x, lambdaTentVal A y =
        if m ≥ 0 ∧ Int.toNat m ∈ A then
          max 0 (min 1 (8 * (3 / 8 - |y - ((m : ℝ) + 1 / 2)|)))
        else 0 := by
      filter_upwards [Ioo_mem_nhds hm1 hm2] with y ⟨hy1, hy2⟩
      have hfl : ⌊y⌋ = m := Int.floor_eq_iff.mpr ⟨hy1.le, hy2⟩
      unfold lambdaTentVal
      rw [hfl]
    have hcont : Continuous (fun y : ℝ ↦
        if m ≥ 0 ∧ Int.toNat m ∈ A then
          max 0 (min 1 (8 * (3 / 8 - |y - ((m : ℝ) + 1 / 2)|)))
        else (0 : ℝ)) := by
      split_ifs
      · fun_prop
      · exact continuous_const
    exact hcont.continuousAt.congr (hev.mono fun _ h ↦ h.symm)

private lemma stoneCechExtend_apply {α β : Type*} [TopologicalSpace α] [TopologicalSpace β]
    [T2Space β] [CompactSpace β] {f : α → β} (hf : Continuous f) (x : α) :
    stoneCechExtend hf (stoneCechUnit x) = f x :=
  congrFun (stoneCechExtend_extends hf) x

private lemma ultrafilter_extend_pure {α β : Type*} [TopologicalSpace β] [T2Space β]
    (f : α → β) (x : α) :
    Ultrafilter.extend f (pure x) = f x :=
  congrFun (ultrafilter_extend_extends f) x

/-- Gillman–Jerison's `Λ` is not countably tight: the closure of `{n + 1/2 | n : ℕ}` in `βℝ`
lies inside `Λ` and is homeomorphic to `βℕ`. -/
theorem gillmanJerisonLambda_not_countablyTightSpace :
    ¬CountablyTightSpace GillmanJerisonLambda := by
  let φ : Ultrafilter ℕ → StoneCech ℝ :=
    Ultrafilter.extend (fun n : ℕ ↦ stoneCechUnit ((n : ℝ) + 1 / 2))
  have hφ_cont : Continuous φ := continuous_ultrafilter_extend _
  let G : StoneCech ℝ → I := stoneCechExtend continuous_lambdaSepUnit
  have hG_cont : Continuous G := continuous_stoneCechExtend continuous_lambdaSepUnit
  have hG_nat : ∀ y ∈ closure (range lambdaNat), G y = 0 := by
    intro y hy
    have hcl : IsClosed (G ⁻¹' {0}) := isClosed_singleton.preimage hG_cont
    refine closure_minimal ?_ hcl hy
    rintro _ ⟨n, rfl⟩
    change stoneCechExtend continuous_lambdaSepUnit (stoneCechUnit (n : ℝ)) = 0
    rw [stoneCechExtend_apply]
    exact lambdaSepUnit_nat n
  have hG_phi : ∀ u : Ultrafilter ℕ, (1 / 2 : ℝ) ≤ (G (φ u) : ℝ) := by
    intro u
    have hcl : IsClosed {y : StoneCech ℝ | (1 / 2 : ℝ) ≤ (G y : ℝ)} :=
      isClosed_Ici.preimage (continuous_subtypeVal.comp hG_cont)
    have hsub : range (fun n : ℕ ↦ stoneCechUnit ((n : ℝ) + 1 / 2)) ⊆
        {y : StoneCech ℝ | (1 / 2 : ℝ) ≤ (G y : ℝ)} := by
      rintro _ ⟨n, rfl⟩
      have hev : G (stoneCechUnit ((n : ℝ) + 1 / 2)) = lambdaSepUnit ((n : ℝ) + 1 / 2) :=
        congrFun (stoneCechExtend_extends continuous_lambdaSepUnit) ((n : ℝ) + 1 / 2)
      change (1 / 2 : ℝ) ≤ (G (stoneCechUnit ((n : ℝ) + 1 / 2)) : ℝ)
      rw [hev]
      exact lambdaSepUnit_ge_on_interval n (by norm_num) (by norm_num)
    have hmem : φ u ∈ closure (range (fun n : ℕ ↦ stoneCechUnit ((n : ℝ) + 1 / 2))) := by
      have hdense : Dense (range (pure : ℕ → Ultrafilter ℕ)) := denseRange_pure
      have := image_closure_subset_closure_image hφ_cont (mem_image_of_mem φ (hdense u))
      have heq : φ '' range (pure : ℕ → Ultrafilter ℕ) =
          range (fun n : ℕ ↦ stoneCechUnit ((n : ℝ) + 1 / 2)) := by
        ext y
        simp only [φ, mem_image, mem_range, exists_exists_eq_and]
        exact exists_congr fun n ↦ by
          rw [ultrafilter_extend_pure]
      rwa [heq] at this
    exact closure_minimal hsub hcl hmem
  have hφ_in : ∀ u : Ultrafilter ℕ,
      φ u ∉ closure (range lambdaNat) \ range lambdaNat := by
    intro u hu
    have h0 := hG_nat (φ u) hu.1
    have h1 := hG_phi u
    rw [h0] at h1
    change (1 / 2 : ℝ) ≤ (0 : ℝ) at h1
    linarith
  let ψ : Ultrafilter ℕ → GillmanJerisonLambda := fun u ↦ ⟨φ u, hφ_in u⟩
  have hψ_cont : Continuous ψ := hφ_cont.subtype_mk hφ_in
  have hψ_inj : Injective ψ := by
    intro u v huv
    by_contra hne
    have hex : ∃ A : Set ℕ, A ∈ u ∧ A ∉ v := by
      by_contra hall
      push Not at hall
      exact hne (Ultrafilter.ext fun A ↦ ⟨hall A, fun hAv ↦ by
        by_contra hAu
        have h1 : Aᶜ ∈ u := Ultrafilter.compl_mem_iff_notMem.mpr hAu
        have h2 : Aᶜ ∈ v := hall Aᶜ h1
        exact Ultrafilter.compl_mem_iff_notMem.mp h2 hAv⟩)
    obtain ⟨A, hAu, hAv⟩ := hex
    let H : StoneCech ℝ → I := stoneCechExtend (continuous_lambdaTent A)
    have hH_cont : Continuous H := continuous_stoneCechExtend (continuous_lambdaTent A)
    have hHu : H (φ u) = 1 := by
      have hcl : IsClosed (H ⁻¹' {1}) := isClosed_singleton.preimage hH_cont
      have hmem : u ∈ closure (pure '' A) := by
        rw [mem_closure_iff]
        intro U hUo huU
        obtain ⟨_, ⟨B, rfl⟩, hBu, hBU⟩ :=
          ultrafilterBasis_is_basis.mem_nhds_iff.mp (hUo.mem_nhds huU)
        obtain ⟨n, hnA, hnB⟩ := Ultrafilter.nonempty_of_mem (inter_mem hAu hBu)
        exact ⟨pure n, hBU (Ultrafilter.mem_pure.mpr hnB), n, hnA, rfl⟩
      have himg : φ u ∈ closure (φ '' (pure '' A)) :=
        image_closure_subset_closure_image hφ_cont (mem_image_of_mem φ hmem)
      refine closure_minimal ?_ hcl himg
      rintro _ ⟨_, ⟨n, hnA, rfl⟩, rfl⟩
      change stoneCechExtend (continuous_lambdaTent A) (φ (pure n)) = 1
      rw [show φ (pure n) = stoneCechUnit ((n : ℝ) + 1 / 2) from ultrafilter_extend_pure _ n,
        stoneCechExtend_apply]
      exact lambdaTent_eq_one_of_mem hnA (by norm_num) (by norm_num)
    have hHv : H (φ v) = 0 := by
      have hcl : IsClosed (H ⁻¹' {0}) := isClosed_singleton.preimage hH_cont
      have hAcv : Aᶜ ∈ v := Ultrafilter.compl_mem_iff_notMem.mpr hAv
      have hmem : v ∈ closure (pure '' Aᶜ) := by
        rw [mem_closure_iff]
        intro U hUo hvU
        obtain ⟨_, ⟨B, rfl⟩, hBv, hBU⟩ :=
          ultrafilterBasis_is_basis.mem_nhds_iff.mp (hUo.mem_nhds hvU)
        obtain ⟨n, hnAc, hnB⟩ := Ultrafilter.nonempty_of_mem (inter_mem hAcv hBv)
        exact ⟨pure n, hBU (Ultrafilter.mem_pure.mpr hnB), n, hnAc, rfl⟩
      have himg : φ v ∈ closure (φ '' (pure '' Aᶜ)) :=
        image_closure_subset_closure_image hφ_cont (mem_image_of_mem φ hmem)
      refine closure_minimal ?_ hcl himg
      rintro _ ⟨_, ⟨n, hnAc, rfl⟩, rfl⟩
      change stoneCechExtend (continuous_lambdaTent A) (φ (pure n)) = 0
      rw [show φ (pure n) = stoneCechUnit ((n : ℝ) + 1 / 2) from ultrafilter_extend_pure _ n,
        stoneCechExtend_apply]
      exact lambdaTent_eq_zero_of_notMem hnAc (by norm_num) (by norm_num)
    have heq : φ u = φ v := congrArg Subtype.val huv
    rw [heq, hHv] at hHu
    exact zero_ne_one hHu
  have hψ_emb : IsInducing ψ :=
    (hψ_cont.isClosedEmbedding hψ_inj).isInducing
  exact TailCleanupMainClosures.not_countablyTightSpace_of_isInducing hψ_emb
    CompactHausdorff.not_countablyTight_ultrafilter_nat

private noncomputable def lambdaSeg (n : ℕ) : Set (StoneCech ℝ) :=
  stoneCechUnit '' Icc ((n : ℝ) + 1 / 4) ((n : ℝ) + 3 / 4)

private noncomputable def lambdaBox (A : Set ℕ) : Set (StoneCech ℝ) :=
  closure (⋃ n ∈ A, lambdaSeg n)

private noncomputable def lambdaContinuum (u : Ultrafilter ℕ) : Set (StoneCech ℝ) :=
  ⋂ A ∈ (u : Filter ℕ).sets, lambdaBox A

private lemma isPreconnected_lambdaContinuum (u : Ultrafilter ℕ) :
    IsPreconnected (lambdaContinuum u) := by
  intro U V hUo hVo hcov hU hV
  by_contra hdisj_UV
  rw [not_nonempty_iff_eq_empty] at hdisj_UV
  have hCcl : IsClosed (lambdaContinuum u) := isClosed_biInter fun _ _ ↦ isClosed_closure
  let K₁ : Set (StoneCech ℝ) := lambdaContinuum u \ V
  let K₂ : Set (StoneCech ℝ) := lambdaContinuum u \ U
  have hK₁_cl : IsClosed K₁ := hCcl.sdiff hVo
  have hK₂_cl : IsClosed K₂ := hCcl.sdiff hUo
  have hK_disj : Disjoint K₁ K₂ := disjoint_left.mpr fun y h1 h2 ↦
    (hcov h1.1).elim h2.2 h1.2
  obtain ⟨U', V', hU'o, hV'o, hK₁U', hK₂V', hU'V'⟩ := normal_separation hK₁_cl hK₂_cl hK_disj
  have hC_sub' : lambdaContinuum u ⊆ U' ∪ V' := fun y hy ↦ by
    by_cases hyV : y ∈ V
    · right
      have hyU : y ∉ U := fun hyU ↦ by
        have : y ∈ lambdaContinuum u ∩ (U ∩ V) := ⟨hy, hyU, hyV⟩
        rw [hdisj_UV] at this; exact this
      exact hK₂V' ⟨hy, hyU⟩
    · left; exact hK₁U' ⟨hy, hyV⟩
  have hdir : Directed (· ⊇ ·) (fun A : {A : Set ℕ // A ∈ u} ↦ lambdaBox A.val) := fun A B ↦
    ⟨⟨A.val ∩ B.val, inter_mem A.property B.property⟩,
      closure_mono (biUnion_subset_biUnion_left inter_subset_left),
      closure_mono (biUnion_subset_biUnion_left inter_subset_right)⟩
  have hex_A : ∃ A ∈ u, lambdaBox A ⊆ U' ∪ V' := by
    have hsub : ⋂ A : {A : Set ℕ // A ∈ u}, lambdaBox A.val ⊆ U' ∪ V' := by
      intro y hy
      exact hC_sub' (mem_iInter₂.mpr fun A hAu ↦ mem_iInter.mp hy ⟨A, hAu⟩)
    have hne_idx : Nonempty {A : Set ℕ // A ∈ u} := ⟨⟨Set.univ, Filter.univ_mem⟩⟩
    by_contra hno
    push Not at hno
    have hne_inter : ∀ A : {A : Set ℕ // A ∈ u}, (lambdaBox A.val ∩ (U' ∪ V')ᶜ).Nonempty :=
      fun A ↦ by
        obtain ⟨y, hyA, hyUV⟩ := not_subset.mp (hno A.val A.property)
        exact ⟨y, hyA, hyUV⟩
    have hdir' :
        Directed (· ⊇ ·) (fun A : {A : Set ℕ // A ∈ u} ↦ lambdaBox A.val ∩ (U' ∪ V')ᶜ) :=
      fun A B ↦ by
        obtain ⟨C', h1, h2⟩ := hdir A B
        exact ⟨C', inter_subset_inter_left _ h1, inter_subset_inter_left _ h2⟩
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun A : {A : Set ℕ // A ∈ u} ↦ lambdaBox A.val ∩ (U' ∪ V')ᶜ) hdir' hne_inter
      (fun _ ↦ (isClosed_closure.inter (hU'o.union hV'o).isClosed_compl).isCompact)
      (fun _ ↦ isClosed_closure.inter (hU'o.union hV'o).isClosed_compl)
    have hyC : y ∈ ⋂ A : {A : Set ℕ // A ∈ u}, lambdaBox A.val :=
      mem_iInter.mpr fun A ↦ (mem_iInter.mp hy A).1
    have hyUV : y ∉ U' ∪ V' := (mem_iInter.mp hy ⟨Set.univ, Filter.univ_mem⟩).2
    exact hyUV (hsub hyC)
  obtain ⟨A, hAu, hAsub⟩ := hex_A
  let AU : Set ℕ := {n ∈ A | lambdaSeg n ⊆ U'}
  let AV : Set ℕ := {n ∈ A | lambdaSeg n ⊆ V'}
  have hA_split : A ⊆ AU ∪ AV := by
    intro n hnA
    have hseg_conn : IsPreconnected (lambdaSeg n) :=
      isPreconnected_Icc.image stoneCechUnit continuous_stoneCechUnit.continuousOn
    have hseg_sub : lambdaSeg n ⊆ U' ∪ V' :=
      (subset_closure.trans' (subset_biUnion_of_mem hnA)).trans hAsub
    by_cases h1 : (lambdaSeg n ∩ U').Nonempty
    · by_cases h2 : (lambdaSeg n ∩ V').Nonempty
      · obtain ⟨z, _, hzU', hzV'⟩ := hseg_conn U' V' hU'o hV'o hseg_sub h1 h2
        exact False.elim (disjoint_left.mp hU'V' hzU' hzV')
      · left; refine ⟨hnA, fun z hz ↦ (hseg_sub hz).elim id fun hzV' ↦
          False.elim (h2 ⟨z, hz, hzV'⟩)⟩
    · right; refine ⟨hnA, fun z hz ↦ (hseg_sub hz).elim (fun hzU' ↦
        False.elim (h1 ⟨z, hz, hzU'⟩)) id⟩
  have hAU_or_AV : AU ∈ u ∨ AV ∈ u :=
    Ultrafilter.union_mem_iff.mp (Filter.mem_of_superset hAu hA_split)
  rcases hAU_or_AV with hAU | hAV
  · obtain ⟨y, hyC, hyV⟩ := hV
    have hy_notU : y ∉ U := fun hyU ↦ by
      have : y ∈ lambdaContinuum u ∩ (U ∩ V) := ⟨hyC, hyU, hyV⟩
      rw [hdisj_UV] at this; exact this
    have hyV' : y ∈ V' := hK₂V' ⟨hyC, hy_notU⟩
    have hy_clU' : y ∈ closure U' :=
      closure_mono (iUnion₂_subset fun n hn ↦ hn.2) (mem_iInter₂.mp hyC AU hAU)
    obtain ⟨z, hzV', hzU'⟩ := mem_closure_iff.mp hy_clU' V' hV'o hyV'
    exact disjoint_left.mp hU'V' hzU' hzV'
  · obtain ⟨y, hyC, hyU⟩ := hU
    have hy_notV : y ∉ V := fun hyV ↦ by
      have : y ∈ lambdaContinuum u ∩ (U ∩ V) := ⟨hyC, hyU, hyV⟩
      rw [hdisj_UV] at this; exact this
    have hyU' : y ∈ U' := hK₁U' ⟨hyC, hy_notV⟩
    have hy_clV' : y ∈ closure V' :=
      closure_mono (iUnion₂_subset fun n hn ↦ hn.2) (mem_iInter₂.mp hyC AV hAV)
    obtain ⟨z, hzU', hzV'⟩ := mem_closure_iff.mp hy_clV' U' hU'o hyU'
    exact disjoint_left.mp hU'V' hzU' hzV'

/-- Gillman–Jerison's `Λ` does not have a countable dispersion set: the `2 ^ 𝔠` ultrafilter
continua built from `⋃_n [n + 1/4, n + 3/4]` are pairwise disjoint nondegenerate connected
subsets of `Λ`. -/
theorem gillmanJerisonLambda_not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet GillmanJerisonLambda := by
  rintro ⟨D, hDcnt, hDtd⟩
  let seg := lambdaSeg
  let box := lambdaBox
  let C := lambdaContinuum
  let G : StoneCech ℝ → I := stoneCechExtend continuous_lambdaSepUnit
  have hG_cont : Continuous G := continuous_stoneCechExtend continuous_lambdaSepUnit
  have hG_nat : ∀ y ∈ closure (range lambdaNat), G y = 0 := by
    intro y hy
    refine closure_minimal ?_ (isClosed_singleton.preimage hG_cont) hy
    rintro _ ⟨n, rfl⟩
    change stoneCechExtend continuous_lambdaSepUnit (stoneCechUnit (n : ℝ)) = 0
    rw [stoneCechExtend_apply]
    exact lambdaSepUnit_nat n
  have hC_in : ∀ u : Ultrafilter ℕ, ∀ y ∈ C u,
      y ∉ closure (range lambdaNat) \ range lambdaNat := by
    intro u y hy hbad
    have hy_univ : y ∈ box Set.univ := mem_iInter₂.mp hy Set.univ Filter.univ_mem
    have hcl : IsClosed {z : StoneCech ℝ | (1 / 2 : ℝ) ≤ (G z : ℝ)} :=
      isClosed_Ici.preimage (continuous_subtypeVal.comp hG_cont)
    have hsub :
        (⋃ n ∈ (Set.univ : Set ℕ), seg n) ⊆ {z : StoneCech ℝ | (1 / 2 : ℝ) ≤ (G z : ℝ)} := by
      rintro _ ⟨_, ⟨n, rfl⟩, _, ⟨_, rfl⟩, x, ⟨hx1, hx2⟩, rfl⟩
      have hev : G (stoneCechUnit x) = lambdaSepUnit x :=
        stoneCechExtend_apply continuous_lambdaSepUnit x
      change (1 / 2 : ℝ) ≤ (G (stoneCechUnit x) : ℝ)
      rw [hev]
      have hx : x = (n : ℝ) + (x - (n : ℝ)) := by ring
      rw [hx]
      exact lambdaSepUnit_ge_on_interval n (by linarith) (by linarith)
    have h1 : (1 / 2 : ℝ) ≤ (G y : ℝ) := closure_minimal hsub hcl hy_univ
    have h0 := hG_nat y hbad.1
    rw [h0] at h1
    change (1 / 2 : ℝ) ≤ (0 : ℝ) at h1
    linarith
  have hC_disj : ∀ u v : Ultrafilter ℕ, u ≠ v → Disjoint (C u) (C v) := by
    intro u v huv
    rw [disjoint_left]
    intro y hyu hyv
    have hex : ∃ A : Set ℕ, A ∈ u ∧ A ∉ v := by
      by_contra hall
      push Not at hall
      exact huv (Ultrafilter.ext fun A ↦ ⟨hall A, fun hAv ↦ by
        by_contra hAu
        have h1 : Aᶜ ∈ u := Ultrafilter.compl_mem_iff_notMem.mpr hAu
        have h2 : Aᶜ ∈ v := hall Aᶜ h1
        exact Ultrafilter.compl_mem_iff_notMem.mp h2 hAv⟩)
    obtain ⟨A, hAu, hAv⟩ := hex
    let H : StoneCech ℝ → I := stoneCechExtend (continuous_lambdaTent A)
    have hH_cont : Continuous H := continuous_stoneCechExtend (continuous_lambdaTent A)
    have h1 : H y = 1 := by
      refine closure_minimal ?_ (isClosed_singleton.preimage hH_cont) (mem_iInter₂.mp hyu A hAu)
      rintro _ ⟨_, ⟨n, rfl⟩, _, ⟨hnA, rfl⟩, x, ⟨hx1, hx2⟩, rfl⟩
      change stoneCechExtend (continuous_lambdaTent A) (stoneCechUnit x) = 1
      rw [stoneCechExtend_apply]
      have hx : x = (n : ℝ) + (x - (n : ℝ)) := by ring
      rw [hx]
      exact lambdaTent_eq_one_of_mem hnA (by linarith) (by linarith)
    have h0 : H y = 0 := by
      have hAcv : Aᶜ ∈ v := Ultrafilter.compl_mem_iff_notMem.mpr hAv
      refine closure_minimal ?_ (isClosed_singleton.preimage hH_cont) (mem_iInter₂.mp hyv Aᶜ hAcv)
      rintro _ ⟨_, ⟨n, rfl⟩, _, ⟨hnAc, rfl⟩, x, ⟨hx1, hx2⟩, rfl⟩
      change stoneCechExtend (continuous_lambdaTent A) (stoneCechUnit x) = 0
      rw [stoneCechExtend_apply]
      have hx : x = (n : ℝ) + (x - (n : ℝ)) := by ring
      rw [hx]
      exact lambdaTent_eq_zero_of_notMem hnAc (by linarith) (by linarith)
    rw [h0] at h1
    exact zero_ne_one h1
  -- Since `Ultrafilter ℕ` is uncountable and `C u` are pairwise disjoint, some `u` misses `D`.
  have hex_u : ∃ u : Ultrafilter ℕ, Disjoint (C u) (Subtype.val '' D) := by
    by_contra hall
    push Not at hall
    choose f hfC hfD using fun u : Ultrafilter ℕ ↦ Set.not_disjoint_iff.mp (hall u)
    have hfinj : Injective f := fun u v huv ↦ by
      by_contra hne
      exact disjoint_left.mp (hC_disj u v hne) (hfC u) (huv ▸ hfC v)
    have hDimg_cnt : (Subtype.val '' D : Set (StoneCech ℝ)).Countable := hDcnt.image _
    have : Countable (Subtype.val '' D : Set (StoneCech ℝ)) := hDimg_cnt.to_subtype
    have hucnt : Countable (Ultrafilter ℕ) :=
      Function.Injective.countable (f := fun u ↦ (⟨f u, hfD u⟩ : Subtype.val '' D))
        (fun u v h ↦ hfinj (congrArg Subtype.val h))
    have hcard := UltrafilterCardinalities.stoneCech
    have hle : #(Ultrafilter ℕ) ≤ ℵ₀ := mk_le_aleph0_iff.mpr hucnt
    rw [hcard] at hle
    exact not_lt.mpr hle (aleph0_le_continuum.trans_lt (cantor 𝔠))
  obtain ⟨u, huD⟩ := hex_u
  have hC_pre : IsPreconnected (C u) := isPreconnected_lambdaContinuum u
  let p₁ : StoneCech ℝ := Ultrafilter.extend (fun n : ℕ ↦ stoneCechUnit ((n : ℝ) + 1 / 4)) u
  let p₂ : StoneCech ℝ := Ultrafilter.extend (fun n : ℕ ↦ stoneCechUnit ((n : ℝ) + 3 / 4)) u
  have hp_mem : ∀ (t : ℝ), 1 / 4 ≤ t → t ≤ 3 / 4 →
      Ultrafilter.extend (fun n : ℕ ↦ stoneCechUnit ((n : ℝ) + t)) u ∈ C u := by
    intro t ht1 ht2
    refine mem_iInter₂.mpr fun A hAu ↦ ?_
    have hcont : Continuous (Ultrafilter.extend (fun n : ℕ ↦ stoneCechUnit ((n : ℝ) + t))) :=
      continuous_ultrafilter_extend _
    have hu_cl : u ∈ closure (pure '' A) := by
      rw [mem_closure_iff]
      intro U hUo huU
      obtain ⟨_, ⟨B, rfl⟩, hBu, hBU⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp (hUo.mem_nhds huU)
      obtain ⟨n, hnA, hnB⟩ := Ultrafilter.nonempty_of_mem (inter_mem hAu hBu)
      exact ⟨pure n, hBU (Ultrafilter.mem_pure.mpr hnB), n, hnA, rfl⟩
    have himg := image_closure_subset_closure_image hcont (mem_image_of_mem _ hu_cl)
    refine closure_mono ?_ himg
    rintro _ ⟨_, ⟨n, hnA, rfl⟩, rfl⟩
    rw [show Ultrafilter.extend (fun m : ℕ ↦ stoneCechUnit ((m : ℝ) + t)) (pure n) =
        stoneCechUnit ((n : ℝ) + t) from congrFun (ultrafilter_extend_extends _) n]
    exact mem_biUnion hnA ⟨(n : ℝ) + t, ⟨by linarith, by linarith⟩, rfl⟩
  have hp₁C : p₁ ∈ C u := hp_mem (1 / 4) le_rfl (by norm_num)
  have hp₂C : p₂ ∈ C u := hp_mem (3 / 4) (by norm_num) le_rfl
  have hp_ne : p₁ ≠ p₂ := by
    let fsep : ℝ → I := fun x ↦ lambdaSepUnit (x - 1 / 4)
    have hfsep_cont : Continuous fsep :=
      continuous_lambdaSepUnit.comp (continuous_id.sub continuous_const)
    let F : StoneCech ℝ → I := stoneCechExtend hfsep_cont
    have hF_cont : Continuous F := continuous_stoneCechExtend hfsep_cont
    have hF1 : F p₁ = 0 := by
      have hcont : Continuous (Ultrafilter.extend (fun n : ℕ ↦ stoneCechUnit ((n : ℝ) + 1 / 4))) :=
        continuous_ultrafilter_extend _
      have himg := image_closure_subset_closure_image hcont
        (mem_image_of_mem _ (denseRange_pure u))
      refine closure_minimal ?_ (isClosed_singleton.preimage hF_cont) himg
      rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      change stoneCechExtend hfsep_cont
        (Ultrafilter.extend (fun m : ℕ ↦ stoneCechUnit ((m : ℝ) + 1 / 4)) (pure n)) = 0
      rw [ultrafilter_extend_pure, stoneCechExtend_apply]
      have : (n : ℝ) + 1 / 4 - 1 / 4 = (n : ℝ) := by ring
      change lambdaSepUnit ((n : ℝ) + 1 / 4 - 1 / 4) = 0
      rw [this]
      exact lambdaSepUnit_nat n
    have hF2 : (1 / 2 : ℝ) ≤ (F p₂ : ℝ) := by
      have hcont : Continuous (Ultrafilter.extend (fun n : ℕ ↦ stoneCechUnit ((n : ℝ) + 3 / 4))) :=
        continuous_ultrafilter_extend _
      have himg := image_closure_subset_closure_image hcont
        (mem_image_of_mem _ (denseRange_pure u))
      refine closure_minimal ?_ (isClosed_Ici.preimage (continuous_subtypeVal.comp hF_cont)) himg
      rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
      have hev1 : Ultrafilter.extend (fun m : ℕ ↦ stoneCechUnit ((m : ℝ) + 3 / 4)) (pure n) =
          stoneCechUnit ((n : ℝ) + 3 / 4) := congrFun (ultrafilter_extend_extends _) n
      have hev2 : F (stoneCechUnit ((n : ℝ) + 3 / 4)) = fsep ((n : ℝ) + 3 / 4) :=
        congrFun (stoneCechExtend_extends hfsep_cont) ((n : ℝ) + 3 / 4)
      change (1 / 2 : ℝ) ≤
        (F (Ultrafilter.extend (fun m : ℕ ↦ stoneCechUnit ((m : ℝ) + 3 / 4)) (pure n)) : ℝ)
      rw [hev1, hev2]
      have : (n : ℝ) + 3 / 4 - 1 / 4 = (n : ℝ) + 1 / 2 := by ring
      change (1 / 2 : ℝ) ≤ (lambdaSepUnit ((n : ℝ) + 3 / 4 - 1 / 4) : ℝ)
      rw [this]
      exact lambdaSepUnit_ge_on_interval n (by norm_num) (by norm_num)
    intro heq
    rw [heq] at hF1
    rw [hF1] at hF2
    change (1 / 2 : ℝ) ≤ (0 : ℝ) at hF2
    linarith
  let S : Set GillmanJerisonLambda := Subtype.val ⁻¹' C u
  have hS_sub : S ⊆ Dᶜ := fun z hz hzD ↦
    disjoint_left.mp huD hz ⟨z, hzD, rfl⟩
  have hS_pre : IsPreconnected S := by
    have hemb : IsInducing (Subtype.val : GillmanJerisonLambda → StoneCech ℝ) :=
      GillmanJerisonLambda.isEmbedding_inclusion.isInducing
    have himg : Subtype.val '' S = C u := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact hz
      · intro hy
        exact ⟨⟨y, hC_in u y hy⟩, hy, rfl⟩
    exact (hemb.isPreconnected_image (s := S)).mp (himg.symm ▸ hC_pre)
  have hS_subsing := hDtd S hS_sub hS_pre
  exact hp_ne (congrArg Subtype.val (hS_subsing (x := ⟨p₁, hC_in u p₁ hp₁C⟩)
    (y := ⟨p₂, hC_in u p₂ hp₂C⟩) hp₁C hp₂C))

/-! ### Countable nonsober Scott lattice -/

/-- The countable nonsober Scott lattice is not completely normal: the three-point subspace
`{principal (cnode base 0), principal (tnode base 0 []), ⊤}` is not normal. -/
theorem countableScottLattice_not_completelyNormalSpace :
    ¬CompletelyNormalSpace CountableScottLattice.Space := by
  intro hcn
  let a : CountableScottLattice.Space :=
    DedekindCut.principal (OpenProblems.Solutions.TbeOp0626.Pt.cnode .base 0)
  let b : CountableScottLattice.Space :=
    DedekindCut.principal (OpenProblems.Solutions.TbeOp0626.Pt.tnode .base 0 [])
  let c : CountableScottLattice.Space := ⊤
  have hac : a ≤ c := le_top
  have hbc : b ≤ c := le_top
  have hnot_ab : ¬a ≤ b := by
    intro h
    have hle : OpenProblems.Solutions.TbeOp0626.Pt.cnode .base 0 ≤
        OpenProblems.Solutions.TbeOp0626.Pt.tnode .base 0 [] :=
      DedekindCut.principal_le_iff.mp h
    exact OpenProblems.Solutions.TbeOp0626.Pt.not_cnode_le_tnode hle
  have hnot_ba : ¬b ≤ a := by
    intro h
    have hle : OpenProblems.Solutions.TbeOp0626.Pt.tnode .base 0 [] ≤
        OpenProblems.Solutions.TbeOp0626.Pt.cnode .base 0 :=
      DedekindCut.principal_le_iff.mp h
    exact OpenProblems.Solutions.TbeOp0626.Pt.not_tnode_le_cnode hle
  have hnot_ca : ¬c ≤ a := fun h ↦ hnot_ba (hbc.trans h)
  have hnot_cb : ¬c ≤ b := fun h ↦ hnot_ab (hac.trans h)
  let S : Set CountableScottLattice.Space := {a, b, c}
  have : NormalSpace S := inferInstance
  let a' : S := ⟨a, Or.inl rfl⟩
  let b' : S := ⟨b, Or.inr (Or.inl rfl)⟩
  have hA_cl : IsClosed ({a'} : Set S) := by
    have heq : ({a'} : Set S) = Subtype.val ⁻¹' Iic a := by
      ext ⟨x, hx⟩
      simp only [mem_singleton_iff, mem_preimage, mem_Iic]
      rcases hx with rfl | rfl | rfl
      · exact ⟨fun _ ↦ le_rfl, fun _ ↦ rfl⟩
      · exact ⟨fun h ↦ absurd (by have h' : b = a := congrArg Subtype.val h; rw [h']) hnot_ba,
          fun h ↦ absurd h hnot_ba⟩
      · exact ⟨fun h ↦ absurd (by have h' : c = a := congrArg Subtype.val h; rw [h']) hnot_ca,
          fun h ↦ absurd h hnot_ca⟩
    rw [heq]
    exact isClosed_Iic.preimage continuous_subtypeVal
  have hB_cl : IsClosed ({b'} : Set S) := by
    have heq : ({b'} : Set S) = Subtype.val ⁻¹' Iic b := by
      ext ⟨x, hx⟩
      simp only [mem_singleton_iff, mem_preimage, mem_Iic]
      rcases hx with rfl | rfl | rfl
      · exact ⟨fun h ↦ absurd (by have h' : a = b := congrArg Subtype.val h; rw [h']) hnot_ab,
          fun h ↦ absurd h hnot_ab⟩
      · exact ⟨fun _ ↦ le_rfl, fun _ ↦ rfl⟩
      · exact ⟨fun h ↦ absurd (by have h' : c = b := congrArg Subtype.val h; rw [h']) hnot_cb,
          fun h ↦ absurd h hnot_cb⟩
    rw [heq]
    exact isClosed_Iic.preimage continuous_subtypeVal
  have hdisj : Disjoint ({a'} : Set S) {b'} := by
    rw [disjoint_singleton]
    intro h
    have : a = b := congrArg Subtype.val h
    exact hnot_ab (by rw [this])
  obtain ⟨U, V, hUo, hVo, haU, hbV, hUV⟩ := normal_separation hA_cl hB_cl hdisj
  obtain ⟨U', hU'o, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨V', hV'o, rfl⟩ := isOpen_induced_iff.mp hVo
  have hcU : c ∈ U' := by
    by_contra hc
    exact Topology.IsScott.isLowerSet_of_isClosed hU'o.isClosed_compl hac hc (haU rfl)
  have hcV : c ∈ V' := by
    by_contra hc
    exact Topology.IsScott.isLowerSet_of_isClosed hV'o.isClosed_compl hbc hc (hbV rfl)
  have hc_mem : (⟨c, Or.inr (Or.inr rfl)⟩ : S) ∈ Subtype.val ⁻¹' U' := hcU
  exact disjoint_left.mp hUV hc_mem hcV

/-! ### Countable branch space -/

private theorem countableCore_branch_bddBelow (k : CountableCoreExample.Index) :
    ∃ M : ℝ, ∀ x ∈ CountableCoreExample.branch k, M ≤ CountableCoreExample.height x := by
  have h1 : ∀ᶠ n in atTop,
      CountableCoreExample.cut k - 1 <
        CountableCoreExample.height (CountableCoreExample.lower k n) :=
    (CountableCoreExample.lower_tendsto k).eventually (Ioi_mem_nhds (by linarith))
  have h2 : ∀ᶠ n in atTop,
      CountableCoreExample.cut k - 1 <
        CountableCoreExample.height (CountableCoreExample.upper k n) :=
    (CountableCoreExample.upper_tendsto k).eventually (Ioi_mem_nhds (by linarith))
  obtain ⟨N₁, hN₁⟩ := eventually_atTop.mp h1
  obtain ⟨N₂, hN₂⟩ := eventually_atTop.mp h2
  let S : Finset ℝ :=
    {CountableCoreExample.cut k - 1} ∪
    (Finset.range N₁).image (fun n ↦ CountableCoreExample.height (CountableCoreExample.lower k n)) ∪
    (Finset.range N₂).image (fun n ↦ CountableCoreExample.height (CountableCoreExample.upper k n))
  have hSne : S.Nonempty := ⟨CountableCoreExample.cut k - 1, by simp [S]⟩
  refine ⟨S.min' hSne, fun x hx ↦ ?_⟩
  rcases hx with ⟨n, rfl⟩ | ⟨n, rfl⟩
  · by_cases hn : n < N₁
    · exact Finset.min'_le S _ (Finset.mem_union_left _ (Finset.mem_union_right _
        (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hn))))
    · exact (Finset.min'_le S _ (by simp [S])).trans (hN₁ n (not_lt.mp hn)).le
  · by_cases hn : n < N₂
    · exact Finset.min'_le S _ (Finset.mem_union_right _
        (Finset.mem_image_of_mem _ (Finset.mem_range.mpr hn)))
    · exact (Finset.min'_le S _ (by simp [S])).trans (hN₂ n (not_lt.mp hn)).le

private theorem countableCore_exists_below (a : ℝ) (s : Finset CountableCoreExample.Index)
    (F : Finset CountableCoreExample.Point) :
    ∃ M : ℝ, ∀ x : CountableCoreExample.Point,
      CountableCoreExample.height x < M → x ∈ CountableCoreExample.basic a s F := by
  classical
  choose Mb hMb using countableCore_branch_bddBelow
  let S : Finset ℝ :=
    {a} ∪ F.image CountableCoreExample.height ∪ s.image Mb
  have hSne : S.Nonempty := ⟨a, by simp [S]⟩
  refine ⟨S.min' hSne, fun x hx ↦ ?_⟩
  refine ⟨lt_of_lt_of_le hx (Finset.min'_le S a (by simp [S])), ?_, fun k hk hxk ↦ ?_⟩
  · intro hxF
    exact not_lt.mpr (Finset.min'_le S _ (Finset.mem_union_left _ (Finset.mem_union_right _
      (Finset.mem_image_of_mem _ hxF)))) hx
  · have h1 : Mb k ≤ CountableCoreExample.height x := hMb k x hxk
    have h2 : S.min' hSne ≤ Mb k := Finset.min'_le S _ (Finset.mem_union_right _
      (Finset.mem_image_of_mem _ hk))
    linarith

private theorem countableCore_negSeq_tendsto (x : CountableCoreExample.Point) :
    Tendsto (fun n : ℕ ↦ (⟨-(n : ℚ), 0, 0⟩ : CountableCoreExample.Point)) atTop (𝓝 x) := by
  rw [tendsto_nhds]
  intro U hUo hxU
  obtain ⟨_, ⟨a, s, F, rfl⟩, _, hBU⟩ := CountableCoreExample.basis.isOpen_iff.mp hUo x hxU
  obtain ⟨M, hM⟩ := countableCore_exists_below a s F
  obtain ⟨N, hN⟩ := exists_nat_gt (-M)
  refine eventually_atTop.mpr ⟨N, fun n hn ↦ hBU (hM _ ?_)⟩
  change ((-(n : ℚ) : ℚ) : ℝ) < M
  have : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
  push_cast
  linarith

/-- The countable branch space does not have unique sequential limits: the sequence
`n ↦ (-n, 0, 0)` converges to every point. -/
theorem countableBranchSpace_not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace CountableCoreExample.Point := by
  intro h
  have h1 := countableCore_negSeq_tendsto ⟨0, 0, 0⟩
  have h2 := countableCore_negSeq_tendsto ⟨0, 1, 0⟩
  have heq := h.eq_of_tendsto h1 h2
  have : (0 : ℕ) = 1 := congrArg CountableCoreExample.Point.i heq
  omega

/-- The countable branch space is not sequentially discrete. -/
theorem countableBranchSpace_not_sequentiallyDiscreteSpace :
    ¬SequentiallyDiscreteSpace CountableCoreExample.Point := by
  intro h
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (h.eventually_eq_of_tendsto _ ⟨0, 0, 0⟩ (countableCore_negSeq_tendsto ⟨0, 0, 0⟩))
  have heq := congrArg CountableCoreExample.Point.q (hN (N + 1) (Nat.le_succ N))
  have : -((N + 1 : ℕ) : ℚ) = 0 := heq
  have : (0 : ℚ) < ((N + 1 : ℕ) : ℚ) := by positivity
  linarith

/-- The countable branch space is not biconnected: the fibres `i = 0` and `i ≠ 0` form a
partition into two disjoint nondegenerate connected subsets. -/
theorem countableBranchSpace_not_biconnectedSpace :
    ¬BiconnectedSpace CountableCoreExample.Point := by
  intro hb
  let A : Set CountableCoreExample.Point := {x | x.i = 0}
  let B : Set CountableCoreExample.Point := {x | x.i ≠ 0}
  have hpre : ∀ (P : ℕ → Prop) (i₀ : ℕ), P i₀ →
      IsPreconnected ({x : CountableCoreExample.Point | P x.i} :
        Set CountableCoreExample.Point) := by
    intro P i₀ hi₀ U V hUo hVo _ ⟨x, _, hxU⟩ ⟨y, _, hyV⟩
    obtain ⟨_, ⟨a₁, s₁, F₁, rfl⟩, _, hB₁U⟩ := CountableCoreExample.basis.isOpen_iff.mp hUo x hxU
    obtain ⟨_, ⟨a₂, s₂, F₂, rfl⟩, _, hB₂V⟩ := CountableCoreExample.basis.isOpen_iff.mp hVo y hyV
    obtain ⟨M₁, hM₁⟩ := countableCore_exists_below a₁ s₁ F₁
    obtain ⟨M₂, hM₂⟩ := countableCore_exists_below a₂ s₂ F₂
    obtain ⟨N, hN⟩ := exists_nat_gt (-(min M₁ M₂))
    let z : CountableCoreExample.Point := ⟨-(N : ℚ), i₀, 0⟩
    have hz_lt : CountableCoreExample.height z < min M₁ M₂ := by
      change ((-(N : ℚ) : ℚ) : ℝ) < min M₁ M₂
      push_cast; linarith
    exact ⟨z, hi₀, hB₁U (hM₁ z (lt_of_lt_of_le hz_lt (min_le_left _ _))),
      hB₂V (hM₂ z (lt_of_lt_of_le hz_lt (min_le_right _ _)))⟩
  have hApre : IsPreconnected A := hpre (· = 0) 0 rfl
  have hBpre : IsPreconnected B := hpre (· ≠ 0) 1 (by omega)
  have hAnt : A.Nontrivial :=
    ⟨⟨0, 0, 0⟩, rfl, ⟨1, 0, 0⟩, rfl, fun h ↦ by
      have : (0 : ℚ) = 1 := congrArg CountableCoreExample.Point.q h; norm_num at this⟩
  have hBnt : B.Nontrivial :=
    ⟨⟨0, 1, 0⟩, show (1 : ℕ) ≠ 0 by omega, ⟨1, 1, 0⟩, show (1 : ℕ) ≠ 0 by omega, fun h ↦ by
      have : (0 : ℚ) = 1 := congrArg CountableCoreExample.Point.q h; norm_num at this⟩
  have hdisj : Disjoint A B := disjoint_left.mpr fun x h1 h2 ↦ h2 h1
  have hunion : A ∪ B = Set.univ := eq_univ_of_forall fun x ↦ em (x.i = 0)
  rcases hb.partition_subsingleton A B hApre hBpre hdisj hunion with hAsub | hBsub
  · exact hAnt.not_subsingleton hAsub
  · exact hBnt.not_subsingleton hBsub

end TopologyByExample.TailCleanup2MainClosures
