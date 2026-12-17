/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalBlockData
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
public import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof

/-!
# A Baumslag–Solitar block of the Higman model is aspherical

The block `blockCode` (`Wip/FiniteT0FullHigmanAsphericalBlockData.lean`), a 46-point finite model
of the mapping torus of the degree-two map of the circle, is aspherical
(`TopologyByExample.FinitePoset.HigmanAspherical.asphericalSpace_block`). The proof is the HNN
case of Whitehead's union theorem (`Wip/AsphericalUnion.lean`) for the open cover by `U` (the
base circle with the layers `j₀, j₁, j₃, j₄`) and `V` (the layers `j₁, j₂, j₃`), whose
intersection is two disjoint eight-point circles.

* Asphericity of the pieces: `U` and `V` dismantle onto a four-point circle and an eight-point
  circle, and these and `U ∩ V` have height one.
* `π₁`-injectivity: every path component of every piece has a cyclic fundamental group (each
  piece is homotopy equivalent to a poset covering the four-point circle), and the holonomy of
  the edge labelling `blockLabel`, with values in the dyadic affine group, sends a loop of each
  component to a nonzero translation, of infinite order. A homomorphism from a cyclic group which
  is nontrivial in this sense is injective, so the holonomy of each piece is faithful.

The Hurewicz input enters as a hypothesis in `asphericalSpace_block` and is discharged in
`asphericalSpace_block'` by `TopologyByExample.hurewiczAcyclic`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.HigmanAspherical

open CategoryTheory AsphericalUnion BSAspherical EdgePath Pi1Cert Pi1Cert.Examples GroupCert
  GroupCert.Examples

/-! ### Asphericity of the pieces -/

theorem heightAtMostOne_core : HeightAtMostOne setCore := by decide +kernel

theorem heightAtMostOne_L2 : HeightAtMostOne setL2 := by decide +kernel

theorem heightAtMostOne_UV : HeightAtMostOne setUV := by decide +kernel

instance asphericalSpace_U : AsphericalSpace setU :=
  have := asphericalSpace_of_heightAtMostOne heightAtMostOne_core
  CWComplexes.asphericalSpace_of_homotopyEquiv dismantles_U.homotopyEquiv

instance asphericalSpace_V : AsphericalSpace setV :=
  have := asphericalSpace_of_heightAtMostOne heightAtMostOne_L2
  CWComplexes.asphericalSpace_of_homotopyEquiv dismantles_V.homotopyEquiv

instance asphericalSpace_UV : AsphericalSpace setUV :=
  asphericalSpace_of_heightAtMostOne heightAtMostOne_UV

/-! ### The fundamental groups of the four-point circle are cyclic -/

theorem isCyclic_free1 : IsCyclic free1.Group := by
  let g : free1.Group := PresentedGroup.of (rels := free1.relSet) ⟨0, by decide⟩
  refine ⟨⟨g, fun x ↦ ?_⟩⟩
  have hx : x ∈ Subgroup.closure (Set.range (PresentedGroup.of (rels := free1.relSet))) := by
    rw [PresentedGroup.closure_range_of]
    trivial
  have hr : Set.range (PresentedGroup.of (rels := free1.relSet)) = {g} := by
    refine Set.eq_singleton_iff_unique_mem.mpr ⟨⟨_, rfl⟩, ?_⟩
    rintro _ ⟨i, rfl⟩
    have : i = ⟨0, by decide⟩ := Fin.ext (by have := i.isLt; simp [free1] at this; omega)
    rw [this]
  rwa [hr, ← Subgroup.zpowers_eq_closure] at hx

theorem isCyclic_circle4 (y : circle4Code.Space) :
    IsCyclic (FundamentalGroup circle4Code.Space y) := by
  have := circle4_pathConnectedSpace
  have := isCyclic_free1
  let e := (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected
    (circle4Tree.rootPoint circle4Tree_check) y).symm.trans circle4Pi1
  exact isCyclic_of_surjective e.symm.toMonoidHom e.symm.surjective

/-! ### Coverings of the four-point circle -/

/-- The images in `circle4Code` of the points of the four-point circle `setCore` and of the
layers `j₁, j₂, j₃` (each eight-point circle wraps twice around the four-point circle). -/
def coverTable : List ℕ :=
  [0, 0, 1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 3, 2, 3, 0, 0, 0, 1, 0, 1, 0, 1, 0, 1, 2,
    3, 0, 0, 0, 0, 0, 0, 2, 3, 2, 3, 2, 3, 2, 3]

/-- The covering map from a subset of the block to the four-point circle given by
`coverTable`. -/
def cover (s : Finset blockCode.Space) (x : s) : circle4Code.Space :=
  ⟨coverTable.getD x.val.val 0 % circle4Code.n, Nat.mod_lt _ (by decide)⟩

theorem cover_core : IsOrderCovering (cover setCore) := by decide +kernel

theorem cover_L2 : IsOrderCovering (cover setL2) := by decide +kernel

theorem cover_UV : IsOrderCovering (cover setUV) := by decide +kernel

/-- The covering map, as a continuous map. -/
def coverMap (s : Finset blockCode.Space) (h : IsOrderCovering (cover s)) :
    C(s, circle4Code.Space) :=
  ⟨cover s, h.isCoveringMap.continuous⟩

theorem isCyclic_of_cover {s : Finset blockCode.Space} (h : IsOrderCovering (cover s)) (x : s) :
    IsCyclic (FundamentalGroup s x) :=
  have := isCyclic_circle4 (coverMap s h x)
  isCyclic_of_isCoveringMap (coverMap s h) h.isCoveringMap x

theorem isCyclic_of_dismantles {s t : Finset blockCode.Space} (h : Dismantles s t)
    (ht : IsOrderCovering (cover t)) (x : s) : IsCyclic (FundamentalGroup s x) :=
  have := isCyclic_of_cover ht (h.homotopyEquiv x)
  let e := CWComplexes.homotopyEquivFundamentalGroupMulEquiv h.homotopyEquiv x
  isCyclic_of_surjective e.symm.toMonoidHom e.symm.surjective

/-! ### Paths -/

theorem joined_of_dismantles {s t : Finset blockCode.Space} (h : Dismantles s t) (b : t)
    (hb : ∀ z : t, Joined b z) (y : s) : Joined (finsetInclusion h.subset b) y :=
  ((hb (h.homotopyEquiv y)).map (finsetInclusion h.subset).continuous).trans
    ⟨(h.homotopyEquiv.left_inv.some).evalAt y⟩

/-- A point of the subset of the block with mask `m`, given by its label. -/
def pt (m k : ℕ) (h : k < blockCode.n ∧ m.testBit k = true := by decide) :
    blockCode.maskSet m :=
  ⟨⟨k, h.1⟩, Code.mem_maskSet.mpr h.2⟩

/-- The path class from `x` up to `y` in a subset of the block. -/
def up {m : ℕ} (x y : blockCode.maskSet m) (h : x ≤ y := by decide) :
    FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y :=
  chartArrow x le_rfl h

/-- The path class from `x` down to `y` in a subset of the block. -/
def down {m : ℕ} (x y : blockCode.maskSet m) (h : y ≤ x := by decide) :
    FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y :=
  chartArrow y h le_rfl

theorem eps_blockLabel (x y : blockCode.Space) :
    eps blockLabel x y = if x < y then blockLab x.val y.val else 1 := by
  by_cases h : x < y <;> simp [eps, h, blockLabel, codeLabel]

/-- The holonomy of the edge labelling restricted to a subset of the block. -/
abbrev hol (m : ℕ) : FundamentalGroupoid (blockCode.maskSet m) ⥤ SingleObj Aff :=
  holonomy (isCocycle_restrictLabel isCocycle_blockLabel
    ((blockCode.maskSet m : Finset blockCode.Space) : Set blockCode.Space))

theorem hol_up {m : ℕ} (x y : blockCode.maskSet m) (h : x ≤ y) :
    ((hol m).map (up x y h) : Aff) = (eps blockLabel x.val y.val)⁻¹ := by
  rw [up, holonomy_map_chartArrow, eps_restrictLabel, eps_restrictLabel, eps_self, mul_one]

theorem hol_down {m : ℕ} (x y : blockCode.maskSet m) (h : y ≤ x) :
    ((hol m).map (down x y h) : Aff) = eps blockLabel y.val x.val := by
  rw [down, holonomy_map_chartArrow, eps_restrictLabel, eps_restrictLabel, eps_self, inv_one,
    one_mul]

/-! ### The piece `U` -/

/-- The base point of `U`. -/
abbrev baseCore : setCore := pt maskCore 0

theorem joined_core (z : setCore) : Joined baseCore z :=
  joined_of_chain baseCore [pt maskCore 30, pt maskCore 5, pt maskCore 31]
    (by decide +kernel) z (by revert z; decide +kernel)

/-- A loop around the four-point circle in `U`. -/
def loopU : FundamentalGroup setU (pt maskU 0) :=
  .of (up (pt maskU 0) (pt maskU 30) ≫ down (pt maskU 30) (pt maskU 5) ≫
    up (pt maskU 5) (pt maskU 31) ≫ down (pt maskU 31) (pt maskU 0))

theorem hol_loopU : loopHom (hol maskU) _ loopU = Aff.translation 1 := by
  simp only [loopU, loopHom_apply, Functor.map_comp, SingleObj.comp_as_mul, hol_up, hol_down,
    eps_blockLabel]
  decide +kernel

theorem piOneInjective_U : PiOneInjective (setU : Set blockCode.Space) := by
  refine piOneInjective_of_isCyclic isCocycle_blockLabel _ fun y ↦
    ⟨_, joined_of_dismantles dismantles_U baseCore joined_core y,
      isCyclic_of_dismantles dismantles_U cover_core _, loopU, ?_⟩
  change ¬ IsOfFinOrder (loopHom (hol maskU) _ loopU)
  rw [hol_loopU]
  exact Aff.not_isOfFinOrder_translation one_ne_zero

/-! ### The piece `V` -/

/-- The base point of the layer `j₂`. -/
abbrev baseL2 : setL2 := pt maskL2 1

theorem joined_L2 (z : setL2) : Joined baseL2 z :=
  joined_of_chain baseL2 [pt maskL2 16, pt maskL2 2, pt maskL2 17, pt maskL2 3, pt maskL2 18,
    pt maskL2 4, pt maskL2 19] (by decide +kernel) z (by revert z; decide +kernel)

/-- A loop around the layer `j₂` in `V`. -/
def loopV : FundamentalGroup (blockCode.maskSet maskV) (pt maskV 1) :=
  .of (up (pt maskV 1) (pt maskV 16) ≫
    down (pt maskV 16) (pt maskV 2) ≫
    up (pt maskV 2) (pt maskV 17) ≫
    down (pt maskV 17) (pt maskV 3) ≫
    up (pt maskV 3) (pt maskV 18) ≫
    down (pt maskV 18) (pt maskV 4) ≫
    up (pt maskV 4) (pt maskV 19) ≫
    down (pt maskV 19) (pt maskV 1))

theorem hol_loopV : loopHom (hol maskV) _ loopV = Aff.translation 1 := by
  simp only [loopV, loopHom_apply, Functor.map_comp, SingleObj.comp_as_mul, hol_up, hol_down,
    eps_blockLabel]
  decide +kernel

theorem not_isOfFinOrder_loopV : ¬ IsOfFinOrder (loopHom (hol maskV) _ loopV) := by
  rw [hol_loopV]
  exact Aff.not_isOfFinOrder_translation one_ne_zero

theorem piOneInjective_V : PiOneInjective (setV : Set blockCode.Space) :=
  piOneInjective_of_isCyclic isCocycle_blockLabel _ fun y ↦
    ⟨_, joined_of_dismantles dismantles_V baseL2 joined_L2 y,
      isCyclic_of_dismantles dismantles_V cover_L2 _, loopV, not_isOfFinOrder_loopV⟩

/-! ### The piece `U ∩ V` -/

/-- A loop around the layer `j₁`. -/
def loopUV1 : FundamentalGroup (blockCode.maskSet maskUV) (pt maskUV 22) :=
  .of (up (pt maskUV 22) (pt maskUV 40) ≫
    down (pt maskUV 40) (pt maskUV 23) ≫
    up (pt maskUV 23) (pt maskUV 41) ≫
    down (pt maskUV 41) (pt maskUV 24) ≫
    up (pt maskUV 24) (pt maskUV 38) ≫
    down (pt maskUV 38) (pt maskUV 25) ≫
    up (pt maskUV 25) (pt maskUV 39) ≫
    down (pt maskUV 39) (pt maskUV 22))

theorem hol_loopUV1 : loopHom (hol maskUV) _ loopUV1 = Aff.translation 1 := by
  simp only [loopUV1, loopHom_apply, Functor.map_comp, SingleObj.comp_as_mul, hol_up, hol_down,
    eps_blockLabel]
  decide +kernel

theorem not_isOfFinOrder_loopUV1 : ¬ IsOfFinOrder (loopHom (hol maskUV) _ loopUV1) := by
  rw [hol_loopUV1]
  exact Aff.not_isOfFinOrder_translation one_ne_zero

/-- A loop around the layer `j₃`. -/
def loopUV3 : FundamentalGroup (blockCode.maskSet maskUV) (pt maskUV 26) :=
  .of (up (pt maskUV 26) (pt maskUV 42) ≫
    down (pt maskUV 42) (pt maskUV 27) ≫
    up (pt maskUV 27) (pt maskUV 43) ≫
    down (pt maskUV 43) (pt maskUV 28) ≫
    up (pt maskUV 28) (pt maskUV 44) ≫
    down (pt maskUV 44) (pt maskUV 29) ≫
    up (pt maskUV 29) (pt maskUV 45) ≫
    down (pt maskUV 45) (pt maskUV 26))

theorem hol_loopUV3 : loopHom (hol maskUV) _ loopUV3 = Aff.translation 1 := by
  simp only [loopUV3, loopHom_apply, Functor.map_comp, SingleObj.comp_as_mul, hol_up, hol_down,
    eps_blockLabel]
  decide +kernel

theorem not_isOfFinOrder_loopUV3 : ¬ IsOfFinOrder (loopHom (hol maskUV) _ loopUV3) := by
  rw [hol_loopUV3]
  exact Aff.not_isOfFinOrder_translation one_ne_zero

theorem joined_UV (z : setUV) : Joined (pt maskUV 22) z ∨ Joined (pt maskUV 26) z := by
  have h1 := joined_of_chain (pt maskUV 22) [pt maskUV 40, pt maskUV 23, pt maskUV 41,
    pt maskUV 24, pt maskUV 38, pt maskUV 25, pt maskUV 39] (by decide +kernel)
  have h3 := joined_of_chain (pt maskUV 26) [pt maskUV 42, pt maskUV 27, pt maskUV 43,
    pt maskUV 28, pt maskUV 44, pt maskUV 29, pt maskUV 45] (by decide +kernel)
  have hz : z ∈ [pt maskUV 22, pt maskUV 40, pt maskUV 23, pt maskUV 41, pt maskUV 24,
      pt maskUV 38, pt maskUV 25, pt maskUV 39] ∨
      z ∈ [pt maskUV 26, pt maskUV 42, pt maskUV 27, pt maskUV 43, pt maskUV 28, pt maskUV 44,
        pt maskUV 29, pt maskUV 45] := by
    revert z; decide +kernel
  exact hz.imp (h1 z) (h3 z)

theorem piOneInjective_UV : PiOneInjective (setUV : Set blockCode.Space) := by
  refine piOneInjective_of_isCyclic isCocycle_blockLabel _ fun y ↦ ?_
  rcases joined_UV y with h | h
  · exact ⟨_, h, isCyclic_of_cover cover_UV _, loopUV1, not_isOfFinOrder_loopUV1⟩
  · exact ⟨_, h, isCyclic_of_cover cover_UV _, loopUV3, not_isOfFinOrder_loopUV3⟩

/-! ### The block -/

/-- A spanning tree of the comparability graph of the block. -/
def blockTree : TreeData :=
  ⟨0,
  [0, 22, 40, 24, 25, 30, 0, 32, 0, 0, 0, 34, 0, 36, 0, 0, 40, 41, 38, 39, 0, 0, 0, 40, 0, 0, 0,
    42, 0, 44, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0],
  [0, 2, 2, 2, 2, 2, 1, 2, 1, 1, 1, 2, 1, 2, 1, 1, 2, 2, 2, 2, 1, 1, 1, 2, 1, 1, 1, 2, 1, 2, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]⟩

instance : PathConnectedSpace blockCode.Space :=
  pathConnectedSpace blockTree (by decide +kernel)

theorem isOpen_maskSet {m : ℕ}
    (h : ∀ a b : blockCode.Space, a ≤ b → a ∈ blockCode.maskSet m → b ∈ blockCode.maskSet m) :
    IsOpen (blockCode.maskSet m : Set blockCode.Space) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun a b hab ha ↦ h a b hab ha

theorem inter_UV : (setU : Set blockCode.Space) ∩ setV = setUV := by
  have h : ∀ x : blockCode.Space, x ∈ setU ∧ x ∈ setV ↔ x ∈ setUV := by decide +kernel
  exact Set.ext fun x ↦ h x

/-- **The block is aspherical**, given the Hurewicz theorem for simply connected acyclic
spaces. -/
theorem asphericalSpace_block (hur : HurewiczAcyclic.{0}) : AsphericalSpace blockCode.Space := by
  have : AsphericalSpace (setU : Set blockCode.Space) := asphericalSpace_U
  have : AsphericalSpace (setV : Set blockCode.Space) := asphericalSpace_V
  have : AsphericalSpace ((setU : Set blockCode.Space) ∩ setV : Set blockCode.Space) :=
    inter_UV ▸ asphericalSpace_UV
  refine asphericalSpace_of_finite (isOpen_maskSet (by decide +kernel))
    (isOpen_maskSet (by decide +kernel)) ?_ piOneInjective_U piOneInjective_V
    (inter_UV ▸ piOneInjective_UV) hur
  have h : ∀ x : blockCode.Space, x ∈ setU ∨ x ∈ setV := by decide +kernel
  exact Set.eq_univ_of_forall fun x ↦ h x

/-- **The block is aspherical.** -/
theorem asphericalSpace_block' : AsphericalSpace blockCode.Space :=
  asphericalSpace_block hurewiczAcyclic

end TopologyByExample.FinitePoset.HigmanAspherical
