/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.AsphericalUnionCodeTables
public import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalBlock
public import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalBlockCert
public import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalCircleCert
public import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalWedgeCert
public import TopologyByExample.Wip.GroupTheoryBSAffineModel
public import TopologyByExample.Theorems.AlgebraicTopology.AsphericalGroups

/-!
# The pieces of the opposite Higman model

The pieces from which the opposite order of the 161-point Higman model is assembled, each with
an edge labelling whose holonomy is an isomorphism of fundamental groups at every point:

* the opposite block `blockOpCode`, labelled in `BS(1, 2)` (`blockOpLabel`, checked to be a
  cocycle in the affine model), aspherical by the anti-isomorphism with `blockCode`;
* the six-point circle `circle6Code`, labelled in `ℤ` (`circle6Label`);
* the wedge of two six-point circles `wedgeCode`, labelled in the free group `Triple.F2`
  (`wedgeLabel`, a cocycle because it is one circle labelling on either circle).

The holonomies are bijective because, composed with the presentations of the fundamental groups
computed in `Wip/FiniteT0FullHigmanAsphericalBlockCert.lean` and its companions, they send the
generators of the presentations to the generators of the groups.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Function

namespace TopologyByExample.FinitePoset.HigmanAspherical

open AsphericalUnion EdgePath Pi1Cert Pi1Cert.Examples GroupCert GroupCert.Examples GroupTheory
  GroupTheory.BaumslagSolitar12 BSAspherical

/-! ### The opposite block -/

/-- The values of the labelling of `blockOpCode`. -/
def bsVals : List BaumslagSolitar12 := [1, b⁻¹ * s⁻¹, s⁻¹ * b⁻¹, s⁻¹, b⁻¹]

/-- The same values in the affine model. -/
def affVals : List Aff := [1, ⟨-1, -1⟩, ⟨-1, -1 / 2⟩, ⟨-1, 0⟩, ⟨0, -1⟩]

theorem map_affHom_bsVals : bsVals.map affHom = affVals := by
  simp only [bsVals, affVals, List.map_cons, List.map_nil, map_mul, map_inv, map_one, affHom_b,
    affHom_s]
  decide +kernel

/-- The labelling of the opposite block. -/
def blockOpLabel : Edge blockOpCode.Space → BaumslagSolitar12 :=
  codeLabel blockOpCode (packedLabel bsVals blockOpTabs 3)

theorem mapLabel_affHom_blockOpLabel :
    mapLabel affHom blockOpLabel = codeLabel blockOpCode (packedLabel affVals blockOpTabs 3) := by
  funext e
  simp only [mapLabel, blockOpLabel, codeLabel, packedLabel_eq, ← map_affHom_bsVals]
  rw [← map_one affHom, List.getD_map]

theorem isCocycle_blockOpLabel : IsCocycle blockOpLabel :=
  isCocycle_of_mapLabel affHom affHom_injective
    (mapLabel_affHom_blockOpLabel ▸ isCocycle_of_cocycleCheck (by decide +kernel))

instance : PathConnectedSpace blockOpCode.Space :=
  pathConnectedSpace blockOpTree blockOpTree_check

theorem bsPres_rel : bsPres.elem [2] * bsPres.elem [0] * (bsPres.elem [2])⁻¹ =
    bsPres.elem [0] ^ 2 := by
  have h : bsPres.elem [2, 0, 3, 1, 1] = 1 :=
    PresentedGroup.one_of_mem ⟨_, List.mem_singleton_self _, rfl⟩
  have e : bsPres.elem [2, 0, 3, 1, 1] = bsPres.elem [2] * bsPres.elem [0] *
      (bsPres.elem [2])⁻¹ * (bsPres.elem [0])⁻¹ * (bsPres.elem [0])⁻¹ := by
    simp only [Pres.elem, evalWord, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil,
      mul_one, map_mul, mul_assoc]
    rfl
  rw [e, mul_assoc _ (bsPres.elem [0])⁻¹, mul_eq_one_iff_eq_inv] at h
  rw [h, mul_inv_rev, _root_.inv_inv, pow_two]

/-- The generators of `BS(1, 2)` in `bsPres`. -/
def bsToPres : BaumslagSolitar12 →* bsPres.Group :=
  lift (bsPres.elem [0]) (bsPres.elem [2]) bsPres_rel

theorem treeCheck_blockOp : treeCheck blockOpCode blockOpTree blockOpTabs 3 [0] = true := by
  decide +kernel

theorem blockOp_tree (v : blockOpCode.Space) (hv : v ≠ TreeData.rootPoint blockOpTree_check) :
    blockOpLabel ((TreeData.tree blockOpTree_check).edge v hv) = 1 :=
  label_tree_edge blockOpTree_check treeCheck_blockOp (by simp [bsVals]) v hv

-- Keep the presentation abstract while transporting a generator. Otherwise the
-- kernel compares the concrete triangle relations during each transport.
private theorem transport_generator {c : Code} {t : TreeData} (ht : t.check c = true)
    {P Q : Pres} (he : edgePres c t = P) {DP DQ : Derivation} {T : Tietze}
    (hP : DP.check P = true) (hQ : DQ.check Q = true) (h : T.check P Q DP DQ = true)
    {i : ℕ} (hi : i < T.bwd.length) {w : List ℕ} (hw : T.bwd.getD i [] = w) :
    ((fundamentalGroupMulEquiv t ht).trans
      ((Pres.congrMulEquiv he).trans (Tietze.mulEquiv hP hQ h))).symm (Q.elem [2 * i]) =
      (fundamentalGroupMulEquiv t ht).symm ((edgePres c t).elem w) := by
  rw [MulEquiv.symm_trans_apply, MulEquiv.symm_trans_apply,
    Tietze.mulEquiv_symm_elem hP hQ h hi, Pres.congrMulEquiv_symm_elem, hw]

theorem blockOp_hol_b : loopHom (holonomy isCocycle_blockOpLabel) _
    (blockOpPi1.symm (bsPres.elem [0])) = b := by
  have h1 : blockOpPi1.symm (bsPres.elem [2 * 0]) = (fundamentalGroupMulEquiv _ _).symm
      ((edgePres blockOpCode blockOpTree).elem [2 * 9 + 1]) := by
    exact transport_generator blockOpTree_check blockOpEdge_eq blockOpDeriv_check
      blockOpTargetDeriv_check blockOpTietze_check (i := 0) (by decide) rfl
  rw [show [0] = [2 * 0] from rfl, h1, loopHom_symm_elem_odd _ _ blockOp_tree (by decide +kernel),
    blockOpLabel, codeLabel_edgeEquiv_symm_of_eq _ blockOpPairs_eq, packedLabel_eq,
    show packedCode blockOpTabs 3 (blockOpPairs.getD 9 (0, 0)).1
      (blockOpPairs.getD 9 (0, 0)).2 = 4 by decide +kernel]
  simp [bsVals]

theorem blockOp_hol_s : loopHom (holonomy isCocycle_blockOpLabel) _
    (blockOpPi1.symm (bsPres.elem [2])) = s := by
  have h1 : blockOpPi1.symm (bsPres.elem [2 * 1]) = (fundamentalGroupMulEquiv _ _).symm
      ((edgePres blockOpCode blockOpTree).elem [2 * 24 + 1]) := by
    exact transport_generator blockOpTree_check blockOpEdge_eq blockOpDeriv_check
      blockOpTargetDeriv_check blockOpTietze_check (i := 1) (by decide) rfl
  rw [show [2] = [2 * 1] from rfl, h1,
    loopHom_symm_elem_odd _ _ blockOp_tree (by decide +kernel),
    blockOpLabel, codeLabel_edgeEquiv_symm_of_eq _ blockOpPairs_eq, packedLabel_eq,
    show packedCode blockOpTabs 3 (blockOpPairs.getD 24 (0, 0)).1
      (blockOpPairs.getD 24 (0, 0)).2 = 3 by decide +kernel]
  simp [bsVals]

/-- **The holonomy of the opposite block is an isomorphism** onto `BS(1, 2)`, at every point. -/
theorem bijective_blockOp (x : blockOpCode.Space) :
    Bijective (loopHom (holonomy isCocycle_blockOpLabel) x) := by
  refine bijective_loopHom_of_joined (x := TreeData.rootPoint blockOpTree_check) _
    (PathConnectedSpace.joined _ x) ?_
  let f := (loopHom (holonomy isCocycle_blockOpLabel) (TreeData.rootPoint blockOpTree_check)).comp
    blockOpPi1.symm.toMonoidHom
  have hf : Bijective f := by
    have hb : f (bsPres.elem [0]) = b := by
      rw [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom]
      exact blockOp_hol_b
    have hs : f (bsPres.elem [2]) = s := by
      rw [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom]
      exact blockOp_hol_s
    have tb : bsToPres b = bsPres.elem [0] := lift_b _ _ _
    have ts : bsToPres s = bsPres.elem [2] := lift_s _ _ _
    refine bijective_of_comp_eq_id f bsToPres (hom_ext ?_ ?_) (PresentedGroup.ext fun i ↦ ?_)
    · change f (bsToPres b) = b
      rw [tb, hb]
    · change f (bsToPres s) = s
      rw [ts, hs]
    · rw [MonoidHom.comp_apply, MonoidHom.id_apply, Pres.of_eq_elem]
      obtain ⟨n, hn⟩ := i
      have hn2 : n < 2 := hn
      interval_cases n
      · simp only [Nat.mul_zero]
        rw [hb, tb]
      · simp only [Nat.mul_one]
        rw [hs, ts]
  have : loopHom (holonomy isCocycle_blockOpLabel) _ = f.comp blockOpPi1.toMonoidHom := by
    ext γ
    simp [f]
  rw [this]
  exact hf.comp blockOpPi1.bijective

/-- The opposite block reversed is the block. -/
theorem antiCheck_blockOp : antiCheck blockOpCode blockCode blockOpAnti blockOpAntiInv = true := by
  decide +kernel

/-- **The opposite block is aspherical.** -/
instance asphericalSpace_blockOp : AsphericalSpace blockOpCode.Space := by
  have := asphericalSpace_block'
  exact (sameWeakHomotopyCoordinates_of_anti (antiEquiv antiCheck_blockOp)
    (antiEquiv_le_iff antiCheck_blockOp) .aspherical rfl).mpr this

/-! ### The six-point circle -/

/-- The values of the labelling of `circle6Code`: the powers `-1, 0, 1` of the generator. -/
def circVals : List (Multiplicative ℤ) :=
  [Multiplicative.ofAdd (-1), 1, Multiplicative.ofAdd 1]

/-- The labelling of the six-point circle. -/
def circle6Label : Edge circle6Code.Space → Multiplicative ℤ :=
  codeLabel circle6Code (packedLabel circVals circle6Tabs 2)

theorem isCocycle_circle6Label : IsCocycle circle6Label :=
  isCocycle_of_cocycleCheck (by decide +kernel)

instance : PathConnectedSpace circle6Code.Space :=
  pathConnectedSpace circle6Tree circle6Tree_check

theorem circle6_tree (v : circle6Code.Space) (hv : v ≠ TreeData.rootPoint circle6Tree_check) :
    circle6Label ((TreeData.tree circle6Tree_check).edge v hv) = 1 :=
  label_tree_edge circle6Tree_check (zs := [1]) (by decide +kernel) (by simp [circVals]) v hv

theorem circle6_hol_gen : loopHom (holonomy isCocycle_circle6Label) _
    (circle6Pi1.symm (free1.elem [0])) = Multiplicative.ofAdd 1 := by
  have h1 : circle6Pi1.symm (free1.elem [2 * 0]) = (fundamentalGroupMulEquiv _ _).symm
      ((edgePres circle6Code circle6Tree).elem [2 * 2 + 1]) := by
    simp only [circle6Pi1, MulEquiv.symm_trans_apply, Tietze.mulEquiv_symm_elem _ _ _
      (show 0 < circle6Tietze.bwd.length by decide), Pres.congrMulEquiv_symm_elem]
    rfl
  rw [show [0] = [2 * 0] from rfl, h1,
    loopHom_symm_elem_odd _ _ circle6_tree (by decide +kernel),
    circle6Label, codeLabel_edgeEquiv_symm_of_eq _ circle6Pairs_eq, packedLabel_eq,
    show packedCode circle6Tabs 2 (circle6Pairs.getD 2 (0, 0)).1
      (circle6Pairs.getD 2 (0, 0)).2 = 0 by decide +kernel]
  rfl

/-- **The holonomy of the six-point circle is an isomorphism** onto `ℤ`, at every point. -/
theorem bijective_circle6 (x : circle6Code.Space) :
    Bijective (loopHom (holonomy isCocycle_circle6Label) x) := by
  refine bijective_loopHom_of_joined (x := TreeData.rootPoint circle6Tree_check) _
    (PathConnectedSpace.joined _ x) ?_
  let f := (loopHom (holonomy isCocycle_circle6Label)
    (TreeData.rootPoint circle6Tree_check)).comp circle6Pi1.symm.toMonoidHom
  let g : Multiplicative ℤ →* free1.Group := zpowersHom _ (free1.elem [0])
  have hf : Bijective f := by
    have h0 : f (free1.elem [0]) = Multiplicative.ofAdd 1 := by
      rw [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom]
      exact circle6_hol_gen
    have g0 : g (Multiplicative.ofAdd 1) = free1.elem [0] := by
      simp [g]
    refine bijective_of_comp_eq_id f g (MonoidHom.ext_mint ?_) (PresentedGroup.ext fun i ↦ ?_)
    · rw [MonoidHom.comp_apply, MonoidHom.id_apply, g0, h0]
    · rw [MonoidHom.comp_apply, MonoidHom.id_apply, Pres.of_eq_elem]
      obtain ⟨n, hn⟩ := i
      have hn1 : n < 1 := hn
      interval_cases n
      simp only [Nat.mul_zero]
      rw [h0, g0]
  have : loopHom (holonomy isCocycle_circle6Label) _ = f.comp circle6Pi1.toMonoidHom := by
    ext γ
    simp [f]
  rw [this]
  exact hf.comp circle6Pi1.bijective

/-- **The six-point circle is aspherical**: it dismantles onto a four-point circle. -/
instance asphericalSpace_circle6 : AsphericalSpace circle6Code.Space := by
  have hd : Dismantles (circle6Code.maskSet 63) (circle6Code.maskSet circle6CoreMask) :=
    Code.dismantles_of_checkDismantle (by decide +kernel : circle6Code.upsOK circle6Ups = true)
      circle6Dismantle _ _ (by decide +kernel)
  rw [show circle6Code.maskSet 63 = Finset.univ by decide +kernel] at hd
  have : AsphericalSpace (circle6Code.maskSet circle6CoreMask) :=
    asphericalSpace_of_heightAtMostOne (by decide +kernel)
  exact CWComplexes.asphericalSpace_of_homotopyEquiv (homotopyEquivOfDismantles hd)

/-! ### The wedge of two circles -/

/-- The inclusion of the factor `i` of `Triple.F2`. -/
abbrev F2of (i : Bool) : Multiplicative ℤ →* Triple.F2 :=
  Monoid.CoprodI.of (M := fun _ : Bool ↦ Multiplicative ℤ) (i := i)

/-- The values of the labelling of `wedgeCode`: code `3 i + j` is the power `j - 1` of the
generator `eᵢ`. -/
def wedgeVals : List Triple.F2 :=
  circVals.map (F2of false) ++ circVals.map (F2of true)

/-- The labelling of the wedge. -/
def wedgeLabel : Edge wedgeCode.Space → Triple.F2 :=
  codeLabel wedgeCode (packedLabel wedgeVals wedgeTabs 3)

/-- The pairs of value codes listed in `l` are related by `rel`. -/
def pairRel (l : List (ℕ × ℕ)) (a b : ℕ) : Bool := l.any fun p ↦ Nat.beq p.1 a && Nat.beq p.2 b

theorem pairRel_sound {K G : Type*} [Group K] [Group G] {l : List (ℕ × ℕ)} {vk : List K}
    {vc : List G} {φ : K →* G} (h : ∀ p ∈ l, vc.getD p.1 1 = φ (vk.getD p.2 1)) (a b : ℕ)
    (hab : pairRel l a b = true) : vc.getD a 1 = φ (vk.getD b 1) := by
  simp only [pairRel, List.any_eq_true, Bool.and_eq_true, Nat.beq_eq] at hab
  obtain ⟨p, hp, rfl, rfl⟩ := hab
  exact h p hp

theorem circleWedge0_check : mapCheck circle6Code wedgeCode circleWedge0 = true := by
  decide +kernel

theorem circleWedge1_check : mapCheck circle6Code wedgeCode circleWedge1 = true := by
  decide +kernel

/-- The two circles of the wedge. -/
def circleWedge (i : Bool) : circle6Code.Space ↪o wedgeCode.Space :=
  bif i then tableEmb circleWedge1_check else tableEmb circleWedge0_check

theorem pullLabel_circleWedge (i : Bool) :
    pullLabel (circleWedge i) wedgeLabel = mapLabel (F2of i) circle6Label := by
  cases i
  · exact pullLabel_tableEmb_eq circleWedge0_check
      (rel := pairRel [(0, 0), (1, 1), (2, 2)]) (by decide +kernel) _
      (pairRel_sound (by simp [wedgeVals, circVals]))
  · exact pullLabel_tableEmb_eq circleWedge1_check
      (rel := pairRel [(3, 0), (4, 1), (5, 2)]) (by decide +kernel) _
      (pairRel_sound (by simp [wedgeVals, circVals]))

theorem mem_range_circleWedge (i : Bool) (y : wedgeCode.Space) :
    y ∈ Set.range (circleWedge i) ↔
      (bif i then circleWedge1Mask else circleWedge0Mask).testBit y.val = true := by
  cases i
  · exact mem_range_tableEmb circleWedge0_check (inv := circleWedge0Inv) (by decide +kernel) y
  · exact mem_range_tableEmb circleWedge1_check (inv := circleWedge1Inv) (by decide +kernel) y

theorem isCocycle_wedgeLabel : IsCocycle wedgeLabel := by
  refine isCocycle_of_charts isCocycle_circle6Label circleWedge F2of
    pullLabel_circleWedge (fun i a b hab ha ↦ ?_) (fun a ↦ ?_)
  · rw [mem_range_circleWedge] at ha ⊢
    have h : ∀ i (a b : wedgeCode.Space), a ≤ b →
        (bif i then circleWedge1Mask else circleWedge0Mask).testBit a.val = true →
        (bif i then circleWedge1Mask else circleWedge0Mask).testBit b.val = true := by
      decide +kernel
    exact h i a b hab ha
  · have h : ∀ a : wedgeCode.Space, circleWedge0Mask.testBit a.val = true ∨
        circleWedge1Mask.testBit a.val = true := by decide +kernel
    rcases h a with h | h
    · exact ⟨false, (mem_range_circleWedge false a).mpr h⟩
    · exact ⟨true, (mem_range_circleWedge true a).mpr h⟩

instance : PathConnectedSpace wedgeCode.Space :=
  pathConnectedSpace wedgeTree wedgeTree_check

theorem wedge_tree (v : wedgeCode.Space) (hv : v ≠ TreeData.rootPoint wedgeTree_check) :
    wedgeLabel ((TreeData.tree wedgeTree_check).edge v hv) = 1 :=
  label_tree_edge wedgeTree_check (zs := [1, 4]) (by decide +kernel)
    (by simp [wedgeVals, circVals]) v hv

theorem wedge_hol_e₀ : loopHom (holonomy isCocycle_wedgeLabel) _
    (wedgePi1.symm (free2.elem [0])) = Triple.e₀ := by
  have h1 : wedgePi1.symm (free2.elem [2 * 0]) = (fundamentalGroupMulEquiv _ _).symm
      ((edgePres wedgeCode wedgeTree).elem [2 * 6 + 1]) := by
    simp only [wedgePi1, MulEquiv.symm_trans_apply, Tietze.mulEquiv_symm_elem _ _ _
      (show 0 < wedgeTietze.bwd.length by decide), Pres.congrMulEquiv_symm_elem]
    rfl
  rw [show [0] = [2 * 0] from rfl, h1,
    loopHom_symm_elem_odd _ _ wedge_tree (by decide +kernel),
    wedgeLabel, codeLabel_edgeEquiv_symm_of_eq _ wedgePairs_eq, packedLabel_eq,
    show packedCode wedgeTabs 3 (wedgePairs.getD 6 (0, 0)).1
      (wedgePairs.getD 6 (0, 0)).2 = 0 by decide +kernel]
  simp [wedgeVals, circVals, Triple.e₀]

theorem wedge_hol_e₁ : loopHom (holonomy isCocycle_wedgeLabel) _
    (wedgePi1.symm (free2.elem [2])) = Triple.e₁ := by
  have h1 : wedgePi1.symm (free2.elem [2 * 1]) = (fundamentalGroupMulEquiv _ _).symm
      ((edgePres wedgeCode wedgeTree).elem [2 * 4 + 1]) := by
    simp only [wedgePi1, MulEquiv.symm_trans_apply, Tietze.mulEquiv_symm_elem _ _ _
      (show 1 < wedgeTietze.bwd.length by decide), Pres.congrMulEquiv_symm_elem]
    rfl
  rw [show [2] = [2 * 1] from rfl, h1,
    loopHom_symm_elem_odd _ _ wedge_tree (by decide +kernel),
    wedgeLabel, codeLabel_edgeEquiv_symm_of_eq _ wedgePairs_eq, packedLabel_eq,
    show packedCode wedgeTabs 3 (wedgePairs.getD 4 (0, 0)).1
      (wedgePairs.getD 4 (0, 0)).2 = 3 by decide +kernel]
  simp [wedgeVals, circVals, Triple.e₁]

/-- **The holonomy of the wedge is an isomorphism** onto the free group of rank two, at every
point. -/
theorem bijective_wedge (x : wedgeCode.Space) :
    Bijective (loopHom (holonomy isCocycle_wedgeLabel) x) := by
  refine bijective_loopHom_of_joined (x := TreeData.rootPoint wedgeTree_check) _
    (PathConnectedSpace.joined _ x) ?_
  let f := (loopHom (holonomy isCocycle_wedgeLabel)
    (TreeData.rootPoint wedgeTree_check)).comp wedgePi1.symm.toMonoidHom
  let g : Triple.F2 →* free2.Group :=
    Monoid.CoprodI.lift fun i ↦ zpowersHom _ (free2.elem [bif i then 2 else 0])
  have hf : Bijective f := by
    have h0 : f (free2.elem [0]) = Triple.e₀ := by
      rw [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom]
      exact wedge_hol_e₀
    have h1 : f (free2.elem [2]) = Triple.e₁ := by
      rw [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom]
      exact wedge_hol_e₁
    have g0 : g Triple.e₀ = free2.elem [0] := by simp [g, Triple.e₀]
    have g1 : g Triple.e₁ = free2.elem [2] := by simp [g, Triple.e₁]
    refine bijective_of_comp_eq_id f g (Triple.F2_hom_ext ?_ ?_) (PresentedGroup.ext fun i ↦ ?_)
    · rw [MonoidHom.comp_apply, MonoidHom.id_apply, g0, h0]
    · rw [MonoidHom.comp_apply, MonoidHom.id_apply, g1, h1]
    · rw [MonoidHom.comp_apply, MonoidHom.id_apply, Pres.of_eq_elem]
      obtain ⟨n, hn⟩ := i
      have hn2 : n < 2 := hn
      interval_cases n
      · simp only [Nat.mul_zero]
        rw [h0, g0]
      · simp only [Nat.mul_one]
        rw [h1, g1]
  have : loopHom (holonomy isCocycle_wedgeLabel) _ = f.comp wedgePi1.toMonoidHom := by
    ext γ
    simp [f]
  rw [this]
  exact hf.comp wedgePi1.bijective

/-- **The wedge of two circles is aspherical**: it dismantles onto a graph. -/
instance asphericalSpace_wedge : AsphericalSpace wedgeCode.Space := by
  have hd : Dismantles (wedgeCode.maskSet 2047) (wedgeCode.maskSet wedgeCoreMask) :=
    Code.dismantles_of_checkDismantle (by decide +kernel : wedgeCode.upsOK wedgeUps = true)
      wedgeDismantle _ _ (by decide +kernel)
  rw [show wedgeCode.maskSet 2047 = Finset.univ by decide +kernel] at hd
  have : AsphericalSpace (wedgeCode.maskSet wedgeCoreMask) :=
    asphericalSpace_of_heightAtMostOne (by decide +kernel)
  exact CWComplexes.asphericalSpace_of_homotopyEquiv (homotopyEquivOfDismantles hd)

end TopologyByExample.FinitePoset.HigmanAspherical
