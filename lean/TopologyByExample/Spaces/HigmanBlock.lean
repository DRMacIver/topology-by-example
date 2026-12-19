/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Ring.Rat
public import Mathlib.GroupTheory.OrderOfElement
public import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof
public import TopologyByExample.Spaces.HigmanOrderCharts
import Mathlib.Tactic.Ring

/-!
# A Baumslag–Solitar block is aspherical

The 46-point block models the mapping torus of the degree-two map of a circle.
Write `C` for the eight-point circle. The 40 points of the cylinder lie in
the layers of `C × J`, where `J` is the fence `j₀ < j₁ > j₂ < j₃ > j₄`.
The remaining six points form the base circle. Cover the block by two open
sets. The base circle together with layers 0, 1, 3 and 4 dismantles to a
four-point circle. The union of layers 1, 2 and 3 dismantles to layer 2.
The intersection consists of two disjoint eight-point circles.

These pieces are aspherical. Each component has cyclic fundamental group,
as seen by covering the four-point circle. The edge cocycle with values in
the group of maps `x ↦ 2 ^ k * x + q` of the rationals takes an explicit loop
in each component to a nonzero translation. The resulting injections on
fundamental groups allow us to apply Whitehead's union theorem.

The proofs are adapted from `GroupTheoryBSAsphericalAffine`, `GroupTheoryBSAffineModel`,
`FiniteT0FullHigmanAsphericalBlockData` and `FiniteT0FullHigmanAsphericalBlock`,
written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.BSAspherical

/-- `2 ^ k` in `ℚ`, by cases on the sign of `k`. -/
def pow2 : ℤ → ℚ
  | .ofNat n => ((2 ^ n : ℕ) : ℚ)
  | .negSucc n => mkRat 1 (2 ^ (n + 1))

theorem pow2_eq_zpow (k : ℤ) : pow2 k = (2 : ℚ) ^ k := by
  cases k with
  | ofNat n => simp [pow2]
  | negSucc n =>
    rw [pow2, zpow_negSucc, Rat.mkRat_eq_div]
    push_cast
    ring

theorem pow2_add (a b : ℤ) : pow2 (a + b) = pow2 a * pow2 b := by
  simp only [pow2_eq_zpow]
  exact zpow_add₀ two_ne_zero a b

theorem pow2_zero : pow2 0 = 1 := by simp [pow2_eq_zpow]

/-- The affine map `x ↦ 2 ^ k * x + q` of `ℚ`. -/
@[ext]
structure Aff where
  /-- The exponent of the dilation factor. -/
  k : ℤ
  /-- The translation part. -/
  q : ℚ
  deriving DecidableEq

namespace Aff

instance : Mul Aff := ⟨fun a b ↦ ⟨a.k + b.k, a.q + pow2 a.k * b.q⟩⟩

instance : One Aff := ⟨⟨0, 0⟩⟩

instance : Inv Aff := ⟨fun a ↦ ⟨-a.k, -(pow2 (-a.k) * a.q)⟩⟩

theorem mul_def (a b : Aff) : a * b = ⟨a.k + b.k, a.q + pow2 a.k * b.q⟩ := rfl

theorem one_def : (1 : Aff) = ⟨0, 0⟩ := rfl

theorem inv_def (a : Aff) : a⁻¹ = ⟨-a.k, -(pow2 (-a.k) * a.q)⟩ := rfl

instance : Group Aff where
  mul_assoc a b c := by
    simp only [mul_def, Aff.mk.injEq, pow2_add]
    constructor <;> ring
  one_mul a := by simp [mul_def, one_def, pow2_zero]
  mul_one a := by simp [mul_def, one_def]
  inv_mul_cancel a := by
    simp only [mul_def, inv_def, one_def, Aff.mk.injEq]
    constructor
    · ring
    · ring

/-- The translation `x ↦ x + q`. -/
def translation (q : ℚ) : Aff := ⟨0, q⟩

theorem translation_pow (q : ℚ) (n : ℕ) : translation q ^ n = translation (n * q) := by
  induction n with
  | zero => simp [translation, one_def]
  | succ n ih =>
    rw [pow_succ, ih, translation, translation, translation, mul_def]
    simp [pow2_zero]
    ring

/-- A nonzero translation has infinite order. -/
theorem not_isOfFinOrder_translation {q : ℚ} (hq : q ≠ 0) : ¬ IsOfFinOrder (translation q) := by
  rw [isOfFinOrder_iff_pow_eq_one]
  rintro ⟨n, hn, h⟩
  rw [translation_pow, translation, one_def, Aff.mk.injEq] at h
  have : (n : ℚ) * q = 0 := h.2
  rcases mul_eq_zero.mp this with h0 | h0
  · exact (Nat.cast_ne_zero.mpr hn.ne') h0
  · exact hq h0

end Aff

end TopologyByExample.BSAspherical

/-! ### A faithful dyadic action of the Baumslag–Solitar group -/

namespace TopologyByExample.GroupTheory

open BSAspherical

namespace BaumslagSolitar12

/-- The action of an affine map on `ℚ`. -/
def affToPerm : Aff →* Equiv.Perm ℚ where
  toFun a :=
    { toFun := fun x ↦ pow2 a.k * x + a.q
      invFun := fun x ↦ pow2 (-a.k) * (x - a.q)
      left_inv := fun x ↦ by
        have h : pow2 (-a.k) * pow2 a.k = 1 := by rw [← pow2_add, neg_add_cancel, pow2_zero]
        simp only [add_sub_cancel_right, ← mul_assoc, h, one_mul]
      right_inv := fun x ↦ by
        have h : pow2 a.k * pow2 (-a.k) = 1 := by rw [← pow2_add, add_neg_cancel, pow2_zero]
        simp only [← mul_assoc, h, one_mul, sub_add_cancel] }
  map_one' := by
    ext x
    simp [Aff.one_def, pow2_zero]
  map_mul' a b := by
    ext x
    simp only [Aff.mul_def, Equiv.coe_fn_mk, Equiv.Perm.coe_mul, Function.comp_apply, pow2_add]
    ring

/-- The doubling `x ↦ 2x`. -/
def doubling : Aff := ⟨1, 0⟩

theorem doubling_conj : doubling * Aff.translation 1 * doubling⁻¹ = Aff.translation 1 ^ 2 := by
  decide +kernel

/-- The embedding of `BS(1, 2)` in the affine group. -/
def affHom : BaumslagSolitar12 →* Aff := lift (Aff.translation 1) doubling doubling_conj

@[simp] theorem affHom_b : affHom b = Aff.translation 1 := lift_b _ _ _

@[simp] theorem affHom_s : affHom s = doubling := lift_s _ _ _

theorem affToPerm_comp_affHom : affToPerm.comp affHom = model := by
  refine hom_ext ?_ ?_
  · ext x
    simp [affToPerm, Aff.translation, pow2_zero, add_comm]
  · ext x
    simp [affToPerm, doubling, pow2]

/-- **`BS(1, 2)` embeds in the affine group.** -/
theorem affHom_injective : Function.Injective affHom := by
  have h : Function.Injective (affToPerm.comp affHom) := by
    rw [affToPerm_comp_affHom]
    exact model_injective
  exact Function.Injective.of_comp (f := affToPerm) h

end BaumslagSolitar12

end TopologyByExample.GroupTheory

/-! ### The open cover of the block -/

namespace TopologyByExample.FinitePoset.HigmanAspherical

open AsphericalUnion BSAspherical EdgePath

/-- The block: 46 points, labelled along a linear extension. -/
def blockCode : Code :=
  ⟨[
    1, 2, 4, 8, 16, 32, 65, 160, 257, 513, 1025, 2080, 4097, 8224, 16385, 32769, 65542, 131084,
    262168, 524306, 1049345, 2097729, 4194371, 8388772, 16777481, 33554961, 67109891, 134219812,
    268439561, 536879152, 1073758241, 2147516449, 5368725729, 10737451425, 18253630497,
    36507260961, 69793247265, 139586479137, 274929550105, 549796184659, 1104893001959,
    2209786003885, 4416501533735, 8833003067437, 17662784860217, 35324563072051], by decide +kernel⟩

/-- The up masks of the points of `blockCode`. -/
def blockUps : List ℕ :=
  [
    70368063706945, 41231757934594, 16492817219588, 28862465835016, 53601763065872, 69543716202656,
    1653568700480, 3311428173952, 2482508923136, 824670421504, 39737104532480, 13245813360640,
    26491626721280, 52983253442560, 23181012254720, 46362024509440, 5497558204416, 10995116408832,
    17867064213504, 35734128427008, 274878955520, 549757911040, 1649271635968, 3298543271936,
    2473917939712, 824667275264, 39582485708800, 13194273751040, 26388547502080, 52777095004160,
    23181012238336, 46362024476672, 1103806595072, 2207613190144, 4415226380288, 8830452760576,
    17660905521152, 35321811042304, 274877906944, 549755813888, 1099511627776, 2199023255552,
    4398046511104, 8796093022208, 17592186044416, 35184372088832]

theorem blockUps_ok : blockCode.upsOK blockUps = true := by decide +kernel

/-- The mask of `U`: the base circle and the layers `j₀, j₁, j₃, j₄`. -/
def maskU : ℕ := 70368743194593

/-- The mask of `V`: the layers `j₁, j₂, j₃`. -/
def maskV : ℕ := 70094936801310

/-- The mask of `U ∩ V`: the layers `j₁` and `j₃`. -/
def maskUV : ℕ := 70094935818240

/-- The mask of a four-point circle in the base circle. -/
def maskCore : ℕ := 3221225505

/-- The mask of the layer `j₂`. -/
def maskL2 : ℕ := 983070

/-- The open set `U`. -/
abbrev setU : Finset blockCode.Space := blockCode.maskSet maskU

/-- The open set `V`. -/
abbrev setV : Finset blockCode.Space := blockCode.maskSet maskV

/-- The intersection `U ∩ V`. -/
abbrev setUV : Finset blockCode.Space := blockCode.maskSet maskUV

/-- The four-point circle onto which `U` dismantles. -/
abbrev setCore : Finset blockCode.Space := blockCode.maskSet maskCore

/-- The layer `j₂`, onto which `V` dismantles. -/
abbrev setL2 : Finset blockCode.Space := blockCode.maskSet maskL2

/-- A dismantling of `U` onto the four-point circle. -/
def dismantleU : List (ℕ × ℕ) :=
  [
    (6, 0), (7, 5), (8, 0), (9, 0), (10, 0), (11, 5), (12, 0), (13, 5), (14, 0), (15, 0), (20, 0),
    (21, 0), (22, 0), (23, 5), (24, 0), (25, 0), (26, 0), (27, 5), (28, 0), (29, 5), (32, 30),
    (33, 31), (34, 30), (35, 31), (36, 30), (37, 31), (38, 0), (39, 0), (40, 30), (41, 31),
    (42, 30), (43, 31), (44, 30), (45, 31)]

/-- A dismantling of `V` onto the layer `j₂`. -/
def dismantleV : List (ℕ × ℕ) :=
  [
    (22, 1), (23, 2), (24, 3), (25, 4), (26, 1), (27, 2), (28, 3), (29, 4), (38, 18), (39, 19),
    (40, 16), (41, 17), (42, 16), (43, 17), (44, 18), (45, 19)]

theorem dismantles_U : Dismantles setU setCore :=
  Code.dismantles_of_checkDismantle blockUps_ok dismantleU _ _ (by decide +kernel)

theorem dismantles_V : Dismantles setV setL2 :=
  Code.dismantles_of_checkDismantle blockUps_ok dismantleV _ _ (by decide +kernel)

/-- The values of the edge labelling: the identity, the translation by one, the doubling, and
the doubling followed by the translations by one and by two. -/
def blockVals : List Aff := [⟨0, 0⟩, ⟨0, 1⟩, ⟨1, 0⟩, ⟨1, 1⟩, ⟨1, 2⟩]

/-- The packed table of the edge labelling (three bits for each pair). -/
def blockTabs : List ℕ :=
  [
    192780793097983750576978908480404690305024, 43556309119379596437796206842336941965312, 0, 0, 0,
    198311524195428067980981146908778928537600, 166153499473114493336347919389818880, 0, 0, 0,
    43556145562028552590725764016514495676416, 0, 0, 0, 16503695779362381255079684021882445627392,
    176276910395934403392690671411562694049792, 0, 0, 0, 0, 0, 0,
    166153499473114484112975882535043072, 0, 0, 0, 43556142965880123323311949751266331066368, 0, 0,
    0, 16503695779362381255079684021882445627392, 176276910395934403392690671411562694049792, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- The edge labelling of the block. -/
def blockLab : ℕ → ℕ → Aff := packedLabel blockVals blockTabs 3

/-- The edge labelling of the block, on its edges. -/
def blockLabel : Edge blockCode.Space → Aff := codeLabel blockCode blockLab

theorem isCocycle_blockLabel : IsCocycle blockLabel :=
  isCocycle_of_cocycleCheck (by decide +kernel)

end TopologyByExample.FinitePoset.HigmanAspherical

noncomputable section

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
  Pi1Cert.pathConnectedSpace blockTree (by decide +kernel)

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
