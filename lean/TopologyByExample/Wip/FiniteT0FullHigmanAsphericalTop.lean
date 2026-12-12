/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalMiddle
public import TopologyByExample.Wip.FiniteT0FullHigmanPres
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertOpposite
public import TopologyByExample.Wip.FiniteT0FullPi1CertBridge

/-!
# The 161-point Higman model is aspherical

The opposite `hopCode` of the 161-point Higman block model `higmanBlocksCode` is two copies of
the union of two blocks (`xaCode`) glued along a wedge of two circles, the loops carrying `u`
and `w`. With the labelling `hopLabel` with values in the amalgam model
`HigmanModel = Triple *_{F₂} Triple` of Higman's group, which is the labelling of `xaCode` on
each copy, this file proves:

* `bijective_hop`: the holonomy is an isomorphism `π₁(hop) ≅ HigmanModel` at every point;
* `hopPi1`: the fundamental group of `hopCode` is isomorphic to Higman's group;
* `asphericalSpace_hop`, `asphericalSpace_higmanBlocks`: the model and its opposite are
  aspherical;
* `higmanBlocks_pi1Values`: the four fundamental-group coordinates of the 161-point model
  (not simply connected, nonabelian, infinite and torsion-free fundamental group).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Function Set

namespace TopologyByExample.FinitePoset.HigmanAspherical

open AsphericalUnion EdgePath Pi1Cert GroupCert GroupCert.Examples GroupTheory
  GroupTheory.BaumslagSolitar12 GroupTheory.Triple GroupTheory.HigmanGroup

/-! ### The labelling -/

/-- The values of the labelling of `hopCode`. -/
def higVals : List HigmanModel := sides triVals

/-- The labelling of the opposite Higman model, with values in `HigmanModel`. -/
def hopLabel : Edge hopCode.Space → HigmanModel :=
  codeLabel hopCode (packedLabel higVals hopTabs 5)

theorem xaHopA_check : mapCheck xaCode hopCode xaHopA = true := by decide +kernel

theorem xaHopB_check : mapCheck xaCode hopCode xaHopB = true := by decide +kernel

theorem wedgeHop_check : mapCheck wedgeCode hopCode wedgeHop = true := by decide +kernel

/-- The two copies of the union of two blocks. -/
def xaHop (i : Bool) : xaCode.Space ↪o hopCode.Space :=
  bif i then tableEmb xaHopB_check else tableEmb xaHopA_check

/-- The wedge along which they are glued. -/
def wedgeHopEmb : wedgeCode.Space ↪o hopCode.Space := tableEmb wedgeHop_check

/-- The labelling of the wedge, seen in `HigmanModel`. -/
def wedgeψ : Triple.F2 →* HigmanModel := (Monoid.PushoutI.of (φ := higmanφ) false).comp embed

theorem pullLabel_xaHop (i : Bool) :
    pullLabel (xaHop i) hopLabel =
      mapLabel (Monoid.PushoutI.of (φ := higmanφ) i) xaLabel := by
  cases i
  · refine pullLabel_tableEmb_eq xaHopA_check
      (rel := pairRel ((List.range 10).map fun k ↦ (2 * k, k))) (by decide +kernel) _
      (pairRel_sound ?_)
    simp only [List.mem_map, List.mem_range, forall_exists_index, and_imp]
    rintro _ k hk rfl
    interval_cases k <;> rfl
  · refine pullLabel_tableEmb_eq xaHopB_check
      (rel := pairRel [(0, 1), (1, 0), (2, 0), (3, 1), (5, 2), (7, 3), (9, 4), (11, 5),
        (13, 6), (14, 8), (15, 7), (16, 7), (17, 8), (19, 9)]) (by decide +kernel) _
      (pairRel_sound ?_)
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simp [higVals, triVals, sides, bsVals]
    · simp [higVals, triVals, sides, bsVals]
    · simp [higVals, triVals, sides, bsVals]
    · simp [higVals, triVals, sides, bsVals]
    · rfl
    · rfl
    · rfl
    · rfl
    · rfl
    · change Monoid.PushoutI.of false (Monoid.PushoutI.of true s⁻¹) =
        Monoid.PushoutI.of (φ := higmanφ) true (Monoid.PushoutI.of (φ := tripleφ) false b⁻¹)
      rw [map_inv, map_inv, map_inv, map_inv]
      exact congrArg (·⁻¹) of_false_w
    · rfl
    · change Monoid.PushoutI.of false (Monoid.PushoutI.of false b⁻¹) =
        Monoid.PushoutI.of (φ := higmanφ) true (Monoid.PushoutI.of (φ := tripleφ) true s⁻¹)
      rw [map_inv, map_inv, map_inv, map_inv]
      exact congrArg (·⁻¹) of_false_u
    · rfl
    · rfl

theorem F2of_neg (i : Bool) :
    F2of i (Multiplicative.ofAdd (-1)) = (F2of i (Multiplicative.ofAdd 1))⁻¹ := by
  rw [← map_inv]
  rfl

theorem pullLabel_wedgeHop : pullLabel wedgeHopEmb hopLabel = mapLabel wedgeψ wedgeLabel := by
  refine pullLabel_tableEmb_eq wedgeHop_check
    (rel := pairRel [(0, 1), (2, 4), (14, 3), (16, 0)]) (by decide +kernel) _ (pairRel_sound ?_)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
  refine ⟨?_, ?_, ?_, ?_⟩
  · change Monoid.PushoutI.of (φ := higmanφ) false (Monoid.PushoutI.of (φ := tripleφ) false 1) =
      wedgeψ (F2of false 1)
    simp only [map_one]
  · change Monoid.PushoutI.of (φ := higmanφ) false (Monoid.PushoutI.of (φ := tripleφ) true 1) =
      wedgeψ (F2of true 1)
    simp only [map_one]
  · change Monoid.PushoutI.of false (Monoid.PushoutI.of true s⁻¹) =
      wedgeψ (F2of true (Multiplicative.ofAdd (-1)))
    rw [F2of_neg, map_inv wedgeψ, show F2of true (Multiplicative.ofAdd 1) = e₁ from rfl, wedgeψ,
      MonoidHom.comp_apply, embed_e₁, w, map_inv, map_inv]
  · change Monoid.PushoutI.of false (Monoid.PushoutI.of false b⁻¹) =
      wedgeψ (F2of false (Multiplicative.ofAdd (-1)))
    rw [F2of_neg, map_inv wedgeψ, show F2of false (Multiplicative.ofAdd 1) = e₀ from rfl, wedgeψ,
      MonoidHom.comp_apply, embed_e₀, u, map_inv, map_inv]

theorem mem_range_xaHop (i : Bool) (y : hopCode.Space) :
    y ∈ range (xaHop i) ↔ (bif i then xaHopBMask else xaHopAMask).testBit y.val = true := by
  cases i
  · exact mem_range_tableEmb xaHopA_check (inv := xaHopAInv) (by decide +kernel) y
  · exact mem_range_tableEmb xaHopB_check (inv := xaHopBInv) (by decide +kernel) y

theorem mem_range_wedgeHop (y : hopCode.Space) :
    y ∈ range wedgeHopEmb ↔ wedgeHopMask.testBit y.val = true :=
  mem_range_tableEmb wedgeHop_check (inv := wedgeHopInv) (by decide +kernel) y

theorem upper_xaHop (i : Bool) (a b : hopCode.Space) (hab : a ≤ b)
    (ha : a ∈ range (xaHop i)) : b ∈ range (xaHop i) := by
  rw [mem_range_xaHop] at ha ⊢
  have check : hopCode.upperMask (bif i then xaHopBMask else xaHopAMask) = true := by
    cases i <;> decide +kernel
  have up := Code.isUpperSet_of_upperMask check
  simpa only [Finset.mem_coe, Code.mem_maskSet] using
    up hab (by simpa only [Finset.mem_coe, Code.mem_maskSet] using ha)

theorem cover_xaHop (a : hopCode.Space) :
    a ∈ range (xaHop false) ∨ a ∈ range (xaHop true) := by
  rw [mem_range_xaHop, mem_range_xaHop]
  have h : ∀ a : hopCode.Space, xaHopAMask.testBit a.val = true ∨
      xaHopBMask.testBit a.val = true := by decide +kernel
  exact h a

theorem isCocycle_hopLabel : IsCocycle hopLabel :=
  isCocycle_of_charts isCocycle_xaLabel xaHop (fun i ↦ Monoid.PushoutI.of (φ := higmanφ) i)
    pullLabel_xaHop upper_xaHop fun a ↦ (cover_xaHop a).elim (⟨false, ·⟩) (⟨true, ·⟩)

/-- The opposite Higman model, glued from two unions of two blocks along a wedge. -/
def hopGlue : Glue isCocycle_xaLabel isCocycle_wedgeLabel isCocycle_hopLabel where
  f := xaHop
  g := wedgeHopEmb
  ψ := wedgeψ
  ψ_injective := (Monoid.PushoutI.of_injective higmanφ_injective false).comp embed_injective
  φ_injective := higmanφ_injective
  pull_f := pullLabel_xaHop
  pull_g := pullLabel_wedgeHop
  isOpen i := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ hab ha ↦
    upper_xaHop i _ _ hab ha
  cover := eq_univ_of_forall cover_xaHop
  inter := by
    ext y
    rw [mem_inter_iff, mem_range_xaHop, mem_range_xaHop, mem_range_wedgeHop]
    have h : ∀ y : hopCode.Space, (xaHopAMask.testBit y.val = true ∧
        xaHopBMask.testBit y.val = true) ↔ wedgeHopMask.testBit y.val = true := by
      decide +kernel
    exact h y

theorem wedgeψ_eq_base (y : Triple.F2) : wedgeψ y = Monoid.PushoutI.base higmanφ y :=
  Monoid.PushoutI.of_apply_eq_base higmanφ false y

/-- **The holonomy of the opposite Higman model is an isomorphism** onto `HigmanModel`. -/
theorem bijective_hop (x : hopCode.Space) :
    Bijective (loopHom (holonomy isCocycle_hopLabel) x) :=
  hopGlue.bijective bijective_xa (TreeData.rootPoint wedgeTree_check)
    (fun i : Bool ↦ bif i then e₁ else e₀) (fun _ _ h ↦ F2_hom_ext (h false) (h true))
    (fun i ↦ by
      cases i
      · exact ⟨_, (congrArg wedgeψ wedge_hol_e₀).trans (wedgeψ_eq_base _)⟩
      · exact ⟨_, (congrArg wedgeψ wedge_hol_e₁).trans (wedgeψ_eq_base _)⟩) x

instance : PathConnectedSpace hopCode.Space := hopGlue.pathConnectedSpace

/-- **The fundamental group of the opposite Higman model is Higman's group.** -/
noncomputable def hopPi1 (x : hopCode.Space) : FundamentalGroup hopCode.Space x ≃* HigmanGroup :=
  (MulEquiv.ofBijective _ (bijective_hop x)).trans higmanEquiv.symm

/-- **The opposite Higman model is aspherical.** -/
instance asphericalSpace_hop : AsphericalSpace hopCode.Space :=
  hopGlue.asphericalSpace bijective_xa bijective_wedge hurewiczAcyclic

/-! ### The Higman block model itself -/

theorem antiCheck_hop : antiCheck hopCode higmanBlocksCode hopAnti hopAntiInv = true := by
  decide +kernel

theorem sameWeakHomotopyCoordinates_hop :
    SameWeakHomotopyCoordinates hopCode.Space higmanBlocksCode.Space :=
  sameWeakHomotopyCoordinates_of_anti (antiEquiv antiCheck_hop) (antiEquiv_le_iff antiCheck_hop)

/-- **The 161-point Higman block model is aspherical.** -/
instance asphericalSpace_higmanBlocks : AsphericalSpace higmanBlocksCode.Space :=
  (sameWeakHomotopyCoordinates_hop .aspherical rfl).mp asphericalSpace_hop

/-- The four fundamental-group coordinates of the opposite Higman model. -/
theorem hop_pi1Values : (⟨false, false, false, true⟩ : Pi1Values).Agrees hopCode.Space :=
  Pi1Values.agrees_of_mulEquiv ((hopPi1 (wedgeHopEmb (TreeData.rootPoint wedgeTree_check))).trans
      higmanPresEquiv.symm) _
    (iff_of_false (not_subsingleton_of_infinite inferInstance) Bool.false_ne_true)
    (iff_of_false (not_comm_of_exists higmanPres_exists_mul_ne_mul) Bool.false_ne_true)
    (iff_of_false (not_finite_of_infinite inferInstance) Bool.false_ne_true)
    (iff_of_true ((higmanPres_torsionFree : TorsionFree higmanPres.Group)) rfl)

/-- **The four fundamental-group coordinates of the 161-point Higman block model**: its
fundamental group is infinite, nonabelian and torsion-free. -/
theorem higmanBlocks_pi1Values :
    (⟨false, false, false, true⟩ : Pi1Values).Agrees higmanBlocksCode.Space :=
  let h := sameWeakHomotopyCoordinates_hop
  let v := hop_pi1Values
  { simplyConnected := (h .simplyConnected rfl).symm.trans v.simplyConnected
    abelianFundamentalGroup :=
      (h .abelianFundamentalGroup rfl).symm.trans v.abelianFundamentalGroup
    finiteFundamentalGroup := (h .finiteFundamentalGroup rfl).symm.trans v.finiteFundamentalGroup
    torsionFreeFundamentalGroup :=
      (h .torsionFreeFundamentalGroup rfl).symm.trans v.torsionFreeFundamentalGroup }

end TopologyByExample.FinitePoset.HigmanAspherical
