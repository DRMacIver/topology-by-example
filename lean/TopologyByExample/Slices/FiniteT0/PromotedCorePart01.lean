/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.RepresentationTheory.Homological.GroupHomology.FiniteCyclic
public import TopologyByExample.Slices.FiniteT0.BundlePart05
public import TopologyByExample.Theorems.CWCompact1D
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.PromotedCorePart01`

Consolidated from 17 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0FastCircleProduct
section _Consolidated_001

/-!
# Homology of products with spaces covered by two contractible sets

Adapt the Mayer–Vietoris proof of `singularHomologyCircleProdSuccEquiv` to
an arbitrary two-set cover with contractible pieces. Keeping the projection
in the statement lets us iterate the splitting for successive suspensions.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set CategoryTheory

noncomputable section

namespace TopologyByExample

/-- A splitting in which projection to the second space induces the first coordinate. -/
def ProductSplit (R : Type) [CommRing R] (T Y : Type) [TopologicalSpace T] [TopologicalSpace Y]
    (n : ℕ) (M : ModuleCat.{0} R) :=
  { e : (SingularHomology R Y n × M) ≃ₗ[R] SingularHomology R (T × Y) n //
    ∀ (a : SingularHomology R Y n) (b : M), singularHomologyMap R ContinuousMap.snd n
      (e (a, b)) = a }

/-- Splitting over two discrete points in sum and second coordinates. -/
def boolSplit (R : Type) [CommRing R] (Y : Type) [TopologicalSpace Y] (n : ℕ) :
    ProductSplit R Bool Y n (SingularHomology R Y n) := by
  let M := SingularHomology R Y n
  let e : (M × M) ≃ₗ[R] (M × M) :=
    { toFun := fun p ↦ (p.1 - p.2, p.2)
      invFun := fun p ↦ (p.1 + p.2, p.2)
      map_add' := fun p q ↦ Prod.ext (by simp; abel) rfl
      map_smul' := fun r p ↦ Prod.ext (by simp [smul_sub]) rfl
      left_inv := fun p ↦ Prod.ext (sub_add_cancel _ _) rfl
      right_inv := fun p ↦ Prod.ext (add_sub_cancel_right _ _) rfl }
  refine ⟨e.trans (boolProdSingularHomologyEquiv R Y n), fun a b ↦ ?_⟩
  exact (singularHomologyMap_snd_boolProd_equiv R Y n (a - b) b).trans (sub_add_cancel _ _)

/-- Passing from the intersection to a union of two contractible open sets shifts
the complementary summand by one degree, preserving the projection. -/
def coverProdSplit (R : Type) [CommRing R] {T Z : Type} [TopologicalSpace T]
    [TopologicalSpace Z] {A B : Set T} (ha : IsOpen A) (hb : IsOpen B) (hab : A ∪ B = univ)
    [ContractibleSpace A] [ContractibleSpace B]
    (e : ContinuousMap.HomotopyEquiv (A ∩ B : Set T) Z)
    (Y : Type) [TopologicalSpace Y] {M : ℕ → ModuleCat.{0} R}
    (split : ∀ n, ProductSplit R Z Y n (M n)) (n : ℕ) :
    ProductSplit R T Y (n + 1) (M n) := by
  let X := T × Y
  let U : Set X := A ×ˢ Set.univ
  let V : Set X := B ×ˢ Set.univ
  have hU : IsOpen U := ha.prod isOpen_univ
  have hV : IsOpen V := hb.prod isOpen_univ
  have hUV : U ∪ V = Set.univ := by
    ext ⟨x, y⟩
    have hx : x ∈ A ∪ B := by
      rw [hab]; trivial
    rcases hx with h1 | h2
    · exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inl ⟨h1, trivial⟩⟩
    · exact ⟨fun _ ↦ trivial, fun _ ↦ Or.inr ⟨h2, trivial⟩⟩
  let hEqU : ContinuousMap.HomotopyEquiv (U : Set X) Y :=
    (prodSetUnivHomeomorph (B := Y) A).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv (A : Set T) Y)
  let hEqV : ContinuousMap.HomotopyEquiv (V : Set X) Y :=
    (prodSetUnivHomeomorph (B := Y) B).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv (B : Set T) Y)
  let eU : ∀ m : ℕ, SingularHomology R (U : Set X) m ≃ₗ[R] SingularHomology R Y m :=
    fun m ↦ homotopyEquivSingularHomologyEquiv R hEqU m
  let eV : ∀ m : ℕ, SingularHomology R (V : Set X) m ≃ₗ[R] SingularHomology R Y m :=
    fun m ↦ homotopyEquivSingularHomologyEquiv R hEqV m
  let homeoUV : (U ∩ V : Set X) ≃ₜ
      ((A ∩ B : Set T) × Y) :=
    { toFun := fun x ↦ (⟨x.val.1, x.property.1.1, x.property.2.1⟩, x.val.2)
      invFun := fun p ↦
        ⟨(p.1.val, p.2), ⟨p.1.property.1, trivial⟩, ⟨p.1.property.2, trivial⟩⟩
      left_inv := fun ⟨⟨_, _⟩, ⟨_, _⟩, ⟨_, _⟩⟩ ↦ rfl
      right_inv := fun ⟨⟨_, _, _⟩, _⟩ ↦ rfl
      continuous_toFun :=
        (Continuous.subtype_mk (continuous_fst.comp continuous_subtypeVal) _).prodMk
          (continuous_snd.comp continuous_subtypeVal)
      continuous_invFun := Continuous.subtype_mk
        ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd) _ }
  let hUVEq : ContinuousMap.HomotopyEquiv (U ∩ V : Set X) (Z × Y) :=
    homeoUV.toHomotopyEquiv.trans
      (homotopyEquivProdRight e)
  let eUV : ∀ m : ℕ,
      (SingularHomology R Y m × M m) ≃ₗ[R]
        SingularHomology R (U ∩ V : Set X) m :=
    fun m ↦ (split m).val.trans
      (homotopyEquivSingularHomologyEquiv R hUVEq.symm m)
  have hpU_eq : hEqU.toFun = ContinuousMap.snd.comp (mvInclUToX U) := rfl
  have hpV_eq : hEqV.toFun = ContinuousMap.snd.comp (mvInclVToX V) := rfl
  have hmvIn_fst : ∀ (m : ℕ) (a : SingularHomology R Y m) (b : M m),
      eU m (mayerVietorisIn R U V m (eUV m (a, b))).1 = a := by
    intro m a b
    have hcomp : (hEqU.toFun.comp (mvInclUVToU U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      ext ⟨b', y⟩; rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToU U V) m ≫ singularHomologyMap R hEqU.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f ((split m).val (a, b))) hm
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToU U V) m ≫
      singularHomologyMap R hEqU.toFun m) ((split m).val (a, b)) = a
    rw [hval]
    exact (split m).property a b
  have hmvIn_snd : ∀ (m : ℕ) (a : SingularHomology R Y m) (b : M m),
      eV m (mayerVietorisIn R U V m (eUV m (a, b))).2 = -a := by
    intro m a b
    have hcomp : (hEqV.toFun.comp (mvInclUVToV U V)).comp hUVEq.invFun = ContinuousMap.snd := by
      ext ⟨b', y⟩; rfl
    have hm : singularHomologyMap R hUVEq.invFun m ≫
        singularHomologyMap R (mvInclUVToV U V) m ≫ singularHomologyMap R hEqV.toFun m =
        singularHomologyMap R ContinuousMap.snd m := by
      rw [← singularHomologyMap_comp, ← singularHomologyMap_comp, hcomp]
    have hval := congrArg (fun f ↦ f ((split m).val (a, b))) hm
    change eV m (-singularHomologyMap R (mvInclUVToV U V) m
      (singularHomologyMap R hUVEq.invFun m ((split m).val (a, b)))) =
      -a
    rw [map_neg]
    congr 1
    change (singularHomologyMap R hUVEq.invFun m ≫ singularHomologyMap R (mvInclUVToV U V) m ≫
      singularHomologyMap R hEqV.toFun m) ((split m).val (a, b)) = a
    rw [hval]
    exact (split m).property a b
  have hsnd_out : ∀ (u : SingularHomology R (U : Set X) (n + 1))
      (v : SingularHomology R (V : Set X) (n + 1)),
      singularHomologyMap R ContinuousMap.snd (n + 1) (mayerVietorisOut R U V (n + 1) (u, v)) =
        eU (n + 1) u + eV (n + 1) v := by
    intro u v
    rw [mayerVietorisOut_apply, map_add]
    have h1 : singularHomologyMap R (mvInclUToX U) (n + 1) ≫
        singularHomologyMap R ContinuousMap.snd (n + 1) =
        singularHomologyMap R hEqU.toFun (n + 1) := by
      rw [← singularHomologyMap_comp, ← hpU_eq]
    have h2 : singularHomologyMap R (mvInclVToX V) (n + 1) ≫
        singularHomologyMap R ContinuousMap.snd (n + 1) =
        singularHomologyMap R hEqV.toFun (n + 1) := by
      rw [← singularHomologyMap_comp, ← hpV_eq]
    have hu := congrArg (fun f ↦ f u) h1
    have hv := congrArg (fun f ↦ f v) h2
    exact congrArg₂ (· + ·) hu hv
  let pMap : SingularHomology R X (n + 1) →ₗ[R] SingularHomology R Y (n + 1) :=
    (singularHomologyMap R ContinuousMap.snd (n + 1)).hom
  let qMap : SingularHomology R X (n + 1) →ₗ[R] M n :=
    ((LinearMap.snd R (SingularHomology R Y n) (M n)).comp
      (eUV n).symm.toLinearMap).comp (mayerVietorisBoundary R hU hV hUV n)
  let Φ : SingularHomology R X (n + 1) →ₗ[R]
      SingularHomology R Y (n + 1) × M n :=
    pMap.prod qMap
  suffices h : Function.Bijective Φ by
    let E := LinearEquiv.ofBijective Φ h
    exact ⟨E.symm, fun a b ↦ congrArg Prod.fst (E.apply_symm_apply (a, b))⟩
  constructor
  · -- Injectivity of `Φ`.
    intro z₁ z₂ hz
    have h0 : Φ (z₁ - z₂) = 0 := by rw [map_sub, hz, sub_self]
    suffices hsub : z₁ - z₂ = 0 from sub_eq_zero.mp hsub
    set z := z₁ - z₂
    have hp0 : pMap z = 0 := congrArg Prod.fst h0
    have hq0 : qMap z = 0 := congrArg Prod.snd h0
    have hδ0 : mayerVietorisBoundary R hU hV hUV n z = 0 := by
      rcases hab : (eUV n).symm (mayerVietorisBoundary R hU hV hUV n z) with ⟨a, b⟩
      have hδeq : mayerVietorisBoundary R hU hV hUV n z = eUV n (a, b) := by
        rw [← hab, LinearEquiv.apply_symm_apply]
      have hb0 : b = 0 := by
        have hq : qMap z = b := by simp only [LinearMap.coe_comp, LinearMap.coe_snd,
            LinearEquiv.coe_toLinearMap, Function.comp_apply, hab, qMap]
        rw [← hq, hq0]
      have hin0 : mayerVietorisIn R U V n (eUV n (a, b)) = 0 := by
        rw [← hδeq]
        exact (mayerVietoris_exact_left R hU hV hUV n _).mpr ⟨z, rfl⟩
      have ha0 : a = 0 := by
        have hf := congrArg (fun p ↦ eU n p.1) hin0
        rw [hmvIn_fst n a b] at hf
        simpa only [Prod.fst_zero, map_zero] using hf
      rw [hδeq, ha0, hb0]
      exact map_zero (eUV n)
    obtain ⟨⟨u, v⟩, huv⟩ := (mayerVietoris_exact_right R hU hV hUV n z).mp hδ0
    have hsum : eU (n + 1) u + eV (n + 1) v = 0 := by
      have hp := hsnd_out u v
      rw [huv] at hp
      exact hp.symm.trans hp0
    have heq : mayerVietorisIn R U V (n + 1) (eUV (n + 1) (eU (n + 1) u, 0)) = (u, v) := by
      apply Prod.ext
      · apply (eU (n + 1)).injective
        rw [hmvIn_fst (n + 1) (eU (n + 1) u) 0]
      · apply (eV (n + 1)).injective
        rw [hmvIn_snd (n + 1) (eU (n + 1) u) 0]
        exact (eq_neg_of_add_eq_zero_right hsum).symm
    rw [← huv]
    exact (mayerVietoris_exact_mid R hU hV hUV (n + 1) (u, v)).mpr
      ⟨eUV (n + 1) (eU (n + 1) u, 0), heq⟩
  · -- Surjectivity of `Φ`.
    rintro ⟨y₁, y₀⟩
    have hin0 : mayerVietorisIn R U V n (eUV n (0, y₀)) = 0 := by
      apply Prod.ext
      · apply (eU n).injective
        rw [hmvIn_fst n 0 y₀, Prod.fst_zero, map_zero]
      · apply (eV n).injective
        rw [hmvIn_snd n 0 y₀, neg_zero, Prod.snd_zero, map_zero]
    obtain ⟨z₀, hz₀⟩ :=
      (mayerVietoris_exact_left R hU hV hUV n (eUV n (0, y₀))).mp hin0
    let z := z₀ + mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)
    refine ⟨z, Prod.ext ?_ ?_⟩
    · change pMap z = y₁
      dsimp only [z, pMap]
      rw [map_add]
      change pMap z₀ + singularHomologyMap R ContinuousMap.snd (n + 1)
          (mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)) = y₁
      rw [hsnd_out, LinearEquiv.apply_symm_apply, map_zero, add_zero, add_sub_cancel]
    · change qMap z = y₀
      have hδout : mayerVietorisBoundary R hU hV hUV n
          (mayerVietorisOut R U V (n + 1) ((eU (n + 1)).symm (y₁ - pMap z₀), 0)) = 0 :=
        (mayerVietoris_exact_right R hU hV hUV n _).mpr ⟨_, rfl⟩
      simp only [z, qMap, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap, map_add, hδout,
        map_zero, add_zero, hz₀, LinearEquiv.symm_apply_apply, LinearMap.snd_apply]

/-- Product splitting for a circle model covered by two contractible open arcs. -/
def circleModelProdSuccEquiv (R : Type) [CommRing R] {T : Type} [TopologicalSpace T]
    {A B : Set T} (ha : IsOpen A) (hb : IsOpen B) (hab : A ∪ B = univ)
    [ContractibleSpace A] [ContractibleSpace B]
    (e : ContinuousMap.HomotopyEquiv (A ∩ B : Set T) Bool)
    (Y : Type) [TopologicalSpace Y] (n : ℕ) :
    SingularHomology R (T × Y) (n + 1) ≃ₗ[R]
      SingularHomology R Y (n + 1) × SingularHomology R Y n :=
  (coverProdSplit R ha hb hab e Y (M := SingularHomology R Y) (boolSplit R Y) n).val.symm

end TopologyByExample

end
end

end _Consolidated_001

-- Source: TopologyByExample.Wip.FiniteT0FastPerm
section _Consolidated_002

/-!
# Checking an order automorphism by columns

Write the order matrix twice, once in its original row order and once with row
`j` taken from `g j`. The map preserves and reflects the order precisely when
each column `i` of the first matrix equals column `g i` of the second matrix.
For monotonicity alone, inclusion of columns suffices.
A shift and a mask extract an entire column in the kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

/-- Pack the low `n` bits of each row into successive blocks. -/
def packRows (n : ℕ) : List ℕ → ℕ
  | [] => 0
  | x :: xs => x % 2 ^ n ||| (packRows n xs <<< n)

theorem packRows_bit {n i j : ℕ} {xs : List ℕ} (hi : i < n) (hj : j < xs.length) :
    (packRows n xs).testBit (i + j * n) = xs[j].testBit i := by
  induction xs generalizing j with
  | nil => simp only [List.length_nil, not_lt_zero] at hj
  | cons x xs ih =>
    rw [packRows, Nat.testBit_or, Nat.testBit_mod_two_pow, Nat.testBit_shiftLeft]
    cases j with
    | zero => simp only [zero_mul, add_zero, hi, decide_true, Bool.true_and, ge_iff_le, hi.not_ge,
        decide_false, Bool.false_and, Bool.or_false, List.getElem_cons_zero]
    | succ j =>
      have hj' : j < xs.length := Nat.lt_of_succ_lt_succ hj
      rw [Nat.succ_mul, ← Nat.add_assoc]
      have h : n ≤ i + j * n + n := by omega
      simp only [h.not_gt, decide_false, Bool.false_and, ge_iff_le, h, decide_true,
          add_tsub_cancel_right, ih hj', Bool.true_and, Bool.false_or, List.getElem_cons_succ]

/-- Compare the original and relabelled order matrices one column at a time. -/
def columnsOK (c : Code) (g : List ℕ) (reflect : Bool) : Bool :=
  let a := packRows c.n c.rows
  let b := packRows c.n (g.map c.row)
  let mask := packRows c.n (List.replicate c.n 1)
  allIdx (fun i v ↦
    let x := (a >>> i) &&& mask
    let y := (b >>> v) &&& mask
    Nat.beq x (if reflect then y else x &&& y)) g 0

variable {c : Code} {g : List ℕ}

private theorem columns_sound {r : Bool} (hg : c.isMapList g = true)
    (hc : c.columnsOK g r = true) :
    c.monotoneList g = true ∧ (r = true → c.reflectsList g = true) := by
  simp only [isMapList, Bool.and_eq_true, Nat.beq_eq] at hg
  have he (j : ℕ) (hj : j < c.rows.length) (i : ℕ) (hi : i < g.length) :
      bit c.rows[j] i = ((r || bit c.rows[j] i) && bit (c.row (g.getD j 0)) g[i]) := by
    have hi' : i < c.n := hg.1 ▸ hi
    have hv := Nat.blt_eq.mp (allIdx_eq_true.mp hg.2 i hi)
    have hm : j < (List.replicate c.n 1).length := by simpa only [
        List.length_replicate] using (show j < c.n from hj)
    have hb : j < (g.map c.row).length := by
      rw [List.length_map, hg.1]
      exact hj
    have eq := Nat.eq_of_beq_eq_true (allIdx_eq_true.mp hc i hi)
    have eq' := congrArg (fun m : ℕ ↦ m.testBit (j * c.n)) eq
    have mask : (packRows c.n (List.replicate c.n 1)).testBit (j * c.n) = true := by
      simpa only [zero_add, List.getElem_replicate, Nat.testBit_zero, Nat.mod_succ,
          decide_true] using packRows_bit (show 0 < c.n by omega) hm
    rw [bit_eq_testBit, bit_eq_testBit, List.getD_eq_getElem _ _ (show j < g.length by
      rw [hg.1]; exact hj)]
    cases r <;> simpa only [Bool.false_eq_true, ↓reduceIte, Bool.true_or, Bool.false_or,
      Bool.true_and, Nat.testBit_and, mask, Bool.and_true, Nat.testBit_shiftRight, Nat.zero_add,
      packRows_bit hi' hj, packRows_bit hv hb, List.getElem_map] using eq'
  constructor
  · apply allIdx_eq_true.mpr
    intro j hj
    apply allIdx_eq_true.mpr
    intro i hi
    rw [Nat.zero_add, Nat.zero_add, he j hj i hi]
    cases bit (c.row (g.getD j 0)) g[i] <;> simp
  · rintro rfl
    apply allIdx_eq_true.mpr
    intro j hj
    apply allIdx_eq_true.mpr
    intro i hi
    rw [Nat.zero_add, Nat.zero_add, he j hj i hi]
    simp only [bit_eq_testBit, Bool.true_or, List.getD_eq_getElem?_getD, Bool.true_and,
        Bool.or_not_self]

theorem columnsOK_sound (hg : c.isMapList g = true) (hc : c.columnsOK g true = true) :
    c.monotoneList g = true ∧ c.reflectsList g = true :=
  ⟨(columns_sound hg hc).1, (columns_sound hg hc).2 rfl⟩

theorem not_orderFixedPointProperty_of_columns (hg : c.isMapList g = true)
    (hc : c.columnsOK g false = true) (hf : freeList g = true) :
    ¬ OrderFixedPointProperty c.Space :=
  not_orderFixedPointProperty_of_lists hg (columns_sound hg hc).1 hf

theorem not_orderRigid_of_columns (hg : c.isMapList g = true) (hc : c.columnsOK g true = true)
    (hm : movesList g = true) : ¬ OrderRigid c.Space :=
  not_orderRigid_of_lists hg (columnsOK_sound hg hc).1 (columnsOK_sound hg hc).2 hm

theorem not_orderAutomorphismFixedPointProperty_of_columns (hg : c.isMapList g = true)
    (hc : c.columnsOK g true = true) (hf : freeList g = true) :
    ¬ OrderAutomorphismFixedPointProperty c.Space :=
  not_orderAutomorphismFixedPointProperty_of_lists hg
    (columnsOK_sound hg hc).1 (columnsOK_sound hg hc).2 hf

theorem not_orderAutomorphismsCommute_of_columns {k : List ℕ}
    (hg : c.isMapList g = true) (hc : c.columnsOK g true = true)
    (hk : c.isMapList k = true) (hd : c.columnsOK k true = true)
    (hn : noncommuteList g k = true) : ¬ OrderAutomorphismsCommute c.Space :=
  not_orderAutomorphismsCommute_of_lists hg (columnsOK_sound hg hc).1 (columnsOK_sound hg hc).2
    hk (columnsOK_sound hk hd).1 (columnsOK_sound hk hd).2 hn

/-- Multiplying by this number repeats a block of width `n` exactly `k` times. -/
def repeats (n : ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => 1 + 2 ^ n * repeats n k

theorem repeats_bit {n u i j k : ℕ} (hu : u < 2 ^ n) (hi : i < n) (hj : j < k) :
    (u * repeats n k).testBit (i + j * n) = u.testBit i := by
  induction k generalizing j with
  | zero => omega
  | succ k ih =>
    rw [repeats, Nat.mul_add, Nat.mul_one, Nat.mul_left_comm u (2 ^ n)]
    cases j with
    | zero =>
      simpa [hi, Nat.mod_eq_of_lt hu] using
        (Nat.testBit_mod_two_pow (u + 2 ^ n * (u * repeats n k)) n i).symm
    | succ j =>
      rw [Nat.succ_mul, ← Nat.add_assoc, Nat.testBit_add, Nat.add_mul_div_left _ _ (by positivity),
        Nat.div_eq_of_lt hu, Nat.zero_add]
      exact ih (by omega)

/-- Use one padding bit per row so that bit `j` of up mask `i`, repeated every
`n` bits, lines up with column `i` of the padded matrix after a shift by `i`. -/
def transposeOK (c : Code) (ups : List ℕ) : Bool :=
  let a := packRows (c.n + 1) c.rows
  let mask := packRows (c.n + 1) (List.replicate c.n 1)
  let copies := repeats c.n c.n
  Nat.beq ups.length c.n && allIdx (fun i u ↦ Nat.blt u (2 ^ c.n) &&
    Nat.beq ((a >>> i) &&& mask) ((u * copies) &&& mask)) ups 0

theorem upsOK_of_transposeOK {ups : List ℕ} (h : c.transposeOK ups = true) :
    c.upsOK ups = true := by
  simp only [transposeOK, upsOK, Bool.and_eq_true, Nat.beq_eq, allIdx_eq_true,
    Nat.blt_eq, Nat.zero_add] at h ⊢
  refine ⟨h.1, fun i hi ↦ Nat.eq_of_testBit_eq fun j ↦ ?_⟩
  have hi' : i < c.n := h.1 ▸ hi
  obtain ⟨hu, he⟩ := h.2 i hi
  by_cases hj : j < c.n
  · have hm : j < (List.replicate c.n 1).length := by simpa only [List.length_replicate]
    have mask : (packRows (c.n + 1) (List.replicate c.n 1)).testBit (j * (c.n + 1)) = true := by
      simpa only [Nat.succ_eq_add_one, zero_add, List.getElem_replicate, Nat.testBit_zero,
          Nat.mod_succ, decide_true] using packRows_bit (Nat.zero_lt_succ c.n) hm
    have hj' : j < c.rows.length := hj
    have eq := congrArg (fun a : ℕ ↦ a.testBit (j * (c.n + 1))) he
    rw [Nat.testBit_and, Nat.testBit_and, mask, Bool.and_true, Bool.and_true,
      Nat.testBit_shiftRight, packRows_bit (Nat.lt_succ_of_lt hi') hj',
      show j * (c.n + 1) = j + j * c.n by rw [Nat.mul_succ, Nat.add_comm],
      repeats_bit hu hj hj, ← c.row_eq_getElem hj'] at eq
    rw [← eq]
    exact Bool.eq_iff_iff.mpr ((le_iff_testBit (x := (⟨i, hi'⟩ : c.Space))
      (y := (⟨j, hj⟩ : c.Space))).symm.trans testBit_up_iff_le.symm)
  · rw [Nat.testBit_lt_two_pow (hu.trans_le (Nat.pow_le_pow_right (by decide) (not_lt.mp hj)))]
    exact (Bool.eq_false_iff.mpr fun ht ↦ hj ((testBit_up_iff
      (x := (⟨i, hi'⟩ : c.Space))).mp ht).choose).symm

end TopologyByExample.FinitePoset.Code

end

end _Consolidated_002

-- Source: TopologyByExample.Wip.FiniteT0FastEmbed
section _Consolidated_003

/-!
# Column certificates for embeddings of finite orders

Compare the order on a labelled subset with the source order one column at
a time. Preservation and reflection of the order already imply injectivity
by antisymmetry, so no pairwise comparison of labels is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

/-- Use equally wide rows for both matrices, with extra zero columns on the source side. -/
def packedEmbedding (c k : Code) (g : List ℕ) (t : ℕ) : Bool :=
  let a := packRows c.n k.rows
  let b := packRows c.n (g.map c.row)
  let mask := packRows c.n (List.replicate k.n 1)
  Nat.beq g.length k.n && Nat.ble k.n c.n &&
    allIdx (fun _ v ↦ Nat.blt v c.n) g 0 &&
    Nat.beq (orIdx (fun _ e ↦ 2 ^ e) g 0) t &&
    allIdx (fun i v ↦ Nat.beq ((a >>> i) &&& mask) ((b >>> v) &&& mask)) g 0

theorem embedCheck_of_packed {c k : Code} {g : List ℕ} {t : ℕ}
    (h : c.packedEmbedding k g t = true) : c.embedCheck k g t = true := by
  simp only [packedEmbedding, Bool.and_eq_true, Nat.beq_eq, Nat.ble_eq] at h
  obtain ⟨⟨⟨⟨hlen, hle⟩, hlt⟩, hor⟩, hc⟩ := h
  have he (j : ℕ) (hj : j < k.rows.length) (i : ℕ) (hi : i < g.length) :
      bit k.rows[j] i = bit (c.row (g.getD j 0)) g[i] := by
    have hi' : i < c.n := lt_of_lt_of_le (hlen ▸ hi : i < k.n) hle
    have hv := Nat.blt_eq.mp (allIdx_eq_true.mp hlt i hi)
    have hm : j < (List.replicate k.n 1).length := by simpa only [
        List.length_replicate] using (show j < k.n from hj)
    have hb : j < (g.map c.row).length := by rw [List.length_map, hlen]; exact hj
    have eq := Nat.eq_of_beq_eq_true (allIdx_eq_true.mp hc i hi)
    have eq' := congrArg (fun m : ℕ ↦ m.testBit (j * c.n)) eq
    have mask : (packRows c.n (List.replicate k.n 1)).testBit (j * c.n) = true := by
      simpa only [zero_add, List.getElem_replicate, Nat.testBit_zero, Nat.mod_succ,
          decide_true] using packRows_bit (show 0 < c.n by omega) hm
    rw [bit_eq_testBit, bit_eq_testBit, List.getD_eq_getElem _ _ (show j < g.length by
      rw [hlen]; exact hj)]
    simpa only [Nat.testBit_and, mask, Bool.and_true, Nat.testBit_shiftRight, Nat.zero_add,
      packRows_bit hi' hj, packRows_bit hv hb, List.getElem_map] using eq'
  have below (i j : ℕ) (hi : i < g.length) (hj : j < g.length) (eq : g[i] = g[j]) :
      (⟨i, hlen ▸ hi⟩ : k.Space) ≤ ⟨j, hlen ▸ hj⟩ := by
    have hj' : j < k.n := hlen ▸ hj
    change (k.row j).testBit i = true
    rw [k.row_eq_getElem hj', ← bit_eq_testBit, he j hj' i hi, eq, ← he j hj' j hj,
      bit_eq_testBit, ← k.row_eq_getElem hj']
    exact le_refl (⟨j, hj'⟩ : k.Space)
  simp only [embedCheck, Bool.and_eq_true, Nat.beq_eq]
  refine ⟨⟨⟨⟨hlen, hlt⟩, hor⟩, ?_⟩, ?_⟩
  · apply allIdx_eq_true.mpr
    intro i hi
    apply allIdx_eq_true.mpr
    intro j hj
    simp only [Nat.zero_add, Bool.or_eq_true, Nat.beq_eq, Bool.not_eq_eq_eq_not, Bool.not_true]
    by_cases eq : g[i] = g[j]
    · have heq := le_antisymm (below i j hi hj eq) (below j i hj hi eq.symm)
      exact Or.inl (congrArg (fun a : k.Space ↦ a.val) heq)
    · exact Or.inr (Bool.eq_false_iff.mpr (fun h ↦ eq (Nat.beq_eq.mp h)))
  · apply allIdx_eq_true.mpr
    intro j hj
    apply allIdx_eq_true.mpr
    intro i hi
    rw [Nat.zero_add, Nat.zero_add, beq_iff_eq]
    exact he j hj i hi

end TopologyByExample.FinitePoset.Code

end

end _Consolidated_003

-- Source: TopologyByExample.Wip.FiniteT0FastReturn
section _Consolidated_004

/-!
# Automorphisms of two copies of a finite rigid space

An order automorphism of a finite disjoint sum induces a permutation on the
first summand by first return. Comparable points remain in the same summand
at every iterate, so they have equal return times. The same holds if their
images are comparable, by running the permutation backwards.

Consequently, when the summand is rigid, every automorphism of its double
acts on each pair of corresponding points by the identity or a swap.
This works even if the summand has several connected components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.FastReturn

open Sum

variable {X : Type*} [PartialOrder X] [Finite X] {e : Equiv.Perm (X ⊕ X)}

omit [Finite X] in
private theorem orderPow (he : PreservesOrder e) (n : ℕ) : PreservesOrder (e ^ n) := by
  induction n with
  | zero => rw [pow_zero]; exact fun _ _ ↦ Iff.rfl
  | succ n ih => rw [pow_succ]; exact ih.mul he

omit [PartialOrder X] in
private theorem first (e : Equiv.Perm (X ⊕ X)) (x : X) :
    ∃ (n : ℕ) (y : X), 0 < n ∧ (e ^ n) (inl x) = inl y ∧
      ∀ m, 0 < m → (∃ z, (e ^ m) (inl x) = inl z) → n ≤ m := by
  classical
  have ex : ∃ n : ℕ, 0 < n ∧ ∃ z, (e ^ n) (inl x) = inl z := by
    obtain ⟨n, hn, hp⟩ := (isOfFinOrder_of_finite e).exists_pow_eq_one
    exact ⟨n, hn, x, by rw [hp]; rfl⟩
  obtain ⟨hn, y, hy⟩ := Nat.find_spec ex
  exact ⟨Nat.find ex, y, hn, hy, fun _ hm hz ↦ Nat.find_min' ex ⟨hm, hz⟩⟩

omit [Finite X] in
private theorem sameSide {a : X ⊕ X} {x : X} (h : a ≤ inl x ∨ inl x ≤ a) :
    ∃ y, a = inl y := by
  cases a with
  | inl y => exact ⟨y, rfl⟩
  | inr y => simp only [not_inr_le_inl, not_inl_le_inr, or_self] at h

private theorem fixed (he : PreservesOrder e) (hr : OrderRigid X)
    {a b : X} (hab : e (inl a) = inl b) : b = a := by
  choose t f hp hf least using first e
  have forward (x y : X) (h : x ≤ y ∨ y ≤ x) : t x ≤ t y := by
    apply least x _ (hp y)
    apply sameSide (x := f y)
    rw [← hf, orderPow he, orderPow he, inl_le_inl_iff, inl_le_inl_iff]
    exact h
  have backward (x y : X) (h : f x ≤ f y ∨ f y ≤ f x) : t x ≤ t y := by
    by_contra! hlt
    have hd : 0 < t x - t y := Nat.sub_pos_of_lt hlt
    have hh : (e ^ t x) (inl x) ≤ (e ^ t y) (inl y) ∨
        (e ^ t y) (inl y) ≤ (e ^ t x) (inl x) := by
      rwa [hf, hf, inl_le_inl_iff, inl_le_inl_iff]
    have eq : e ^ t x = e ^ t y * e ^ (t x - t y) := by
      rw [← pow_add, Nat.add_sub_of_le hlt.le]
    rw [eq, Equiv.Perm.mul_apply, orderPow he, orderPow he] at hh
    exact (Nat.sub_lt (hp x) (hp y)).not_ge (least x _ hd (sameSide hh))
  have ord (x y : X) : f x ≤ f y ↔ x ≤ y := by
    have step (eq : t x = t y) : f x ≤ f y ↔ x ≤ y := by
      rw [← inl_le_inl_iff (β := X), ← hf, ← hf, eq, orderPow he, inl_le_inl_iff]
    exact ⟨fun h ↦ (step (le_antisymm (backward x y (.inl h)) (backward y x (.inr h)))).mp h,
      fun h ↦ (step (le_antisymm (forward x y (.inl h)) (forward y x (.inr h)))).mpr h⟩
  have inj : Function.Injective f := fun x y h ↦
    le_antisymm ((ord x y).mp h.le) ((ord y x).mp h.ge)
  let g := Equiv.ofBijective f ⟨inj, Finite.surjective_of_injective inj⟩
  have hfa : f a = a := hr g ord a
  have h1 := least a 1 Nat.one_pos ⟨b, by rwa [pow_one]⟩
  have eq := hf a
  rw [show t a = 1 from le_antisymm h1 (hp a), pow_one, hab, hfa] at eq
  exact inl_injective eq

private theorem pair (he : PreservesOrder e) (hr : OrderRigid X) (x : X) :
    (e (inl x) = inl x ∧ e (inr x) = inr x) ∨ (e (inl x) = inr x ∧ e (inr x) = inl x) := by
  have left (g : Equiv.Perm (X ⊕ X)) (hg : PreservesOrder g) :
      g (inl x) = inl x ∨ g (inl x) = inr x := by
    cases h : g (inl x) with
    | inl y => exact .inl (congrArg inl (fixed hg hr h))
    | inr y =>
      have eq : (sumSwap X * g) (inl x) = inl y := by rw [Equiv.Perm.mul_apply, h]; rfl
      exact .inr (congrArg inr (fixed (preservesOrder_sumSwap.mul hg) hr eq))
  have right : e (inr x) = inl x ∨ e (inr x) = inr x :=
    left (e * sumSwap X) (he.mul preservesOrder_sumSwap)
  rcases left e he with a | a <;> rcases right with b | b
  · exact absurd (e.injective (a.trans b.symm)) inl_ne_inr
  · exact .inl ⟨a, b⟩
  · exact .inr ⟨a, b⟩
  · exact absurd (e.injective (a.trans b.symm)) inl_ne_inr

/-- The automorphisms of the double of a finite rigid order commute. -/
theorem commute (hr : OrderRigid X) : OrderAutomorphismsCommute (X ⊕ X) := by
  intro f g hf hg x
  cases x with
  | inl x | inr x =>
    rcases pair hf hr x with ⟨a, b⟩ | ⟨a, b⟩ <;>
      rcases pair hg hr x with ⟨c, d⟩ | ⟨c, d⟩ <;> simp only [a, b, c, d]

end TopologyByExample.FinitePoset.FastReturn

end

end _Consolidated_004

-- Source: TopologyByExample.Wip.FiniteT0FastUpperMask
section _Consolidated_005

/-!
# Checking upper sets by rows of a finite order

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

variable {c : Code}

/-- A mask is an upper set if each row outside it misses it. -/
def upperMask (c : Code) (m : ℕ) : Bool :=
  allIdx (fun i r ↦ bit m i || Nat.beq (Nat.land m r) 0) c.rows 0

theorem isUpperSet_of_upperMask {m : ℕ} (h : c.upperMask m = true) :
    IsUpperSet (↑(c.maskSet m) : Set c.Space) := by
  have hx := (allIdx_points (P := fun x : c.Space ↦ m.testBit x.val = true ∨
      m &&& c.row x.val = 0) fun x ↦ by
    simp only [bit_eq_testBit, Bool.or_eq_true, Nat.beq_eq]
    rfl).mp h
  intro x y hxy hxm
  simp only [Finset.mem_coe, mem_maskSet] at hxm ⊢
  apply (hx y).resolve_right
  intro hy
  have ht := congrArg (fun n : ℕ ↦ n.testBit x.val) hy
  simp only [Nat.testBit_and, hxm, show (c.row y.val).testBit x.val = true from hxy, Bool.and_self,
      Nat.zero_testBit, Bool.true_eq_false] at ht

end TopologyByExample.FinitePoset.Code

end

end _Consolidated_005

-- Source: TopologyByExample.Wip.FiniteT0FullAsphericalCertOpposite
section _Consolidated_006

/-!
# A finite poset and its opposite

A *weak comparison* from `Z` to `X` is a surjection together with bijections of all homotopy
groups at corresponding basepoints, isomorphisms of singular homology with every coefficient
ring, and agreement of connectedness and path-connectedness. Homeomorphisms and McCord's map
from the order complex of a finite poset are weak comparisons, and every coordinate of the finite
T₀ profile that depends only on the weak homotopy type (connectedness, the fundamental-group
coordinates, asphericity and the homology coordinates) agrees along one.

The order complex of a finite poset depends only on its comparability relation, so a bijection
of finite posets that preserves and reflects comparability, in particular an anti-isomorphism,
induces a homeomorphism of order complexes. Hence a finite T₀ space and the space with its open
and closed sets swapped (the opposite order) agree on all of these coordinates. An
anti-isomorphism also conjugates monotone self-maps to monotone self-maps, so the fixed-point
coordinates and the coordinates of the homeomorphism group agree as well.

## Main results

* `TopologyByExample.FinitePoset.WeakComparison.holds_iff`: transfer of a weakly invariant
  coordinate along a weak comparison.
* `TopologyByExample.McCord.Realization.congr`: the order complex depends only on comparability.
* `TopologyByExample.FinitePoset.sameWeakHomotopyCoordinates_of_comparability`: finite posets
  with the same comparability graph agree on every weakly invariant coordinate.
* `TopologyByExample.FinitePoset.holds_iff_of_anti`: a finite poset and its opposite agree on
  every coordinate in `Property.dualInvariant`.

## References

* J. A. Barmak, *Algebraic Topology of Finite Topological Spaces and Applications*, §1.4
  (McCord's theorem, and the observation that a finite T₀ space and its opposite have the same
  associated simplicial complex).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory

namespace TopologyByExample.FinitePoset

universe u v w

/-! ### Weakly invariant coordinates -/

/-- A simply connected space is a path-connected space with trivial fundamental groups. -/
theorem simplyConnectedSpace_iff_fundamentalGroup {Y : Type u} [TopologicalSpace Y] :
    SimplyConnectedSpace Y ↔
      PathConnectedSpace Y ∧ ∀ y : Y, Subsingleton (FundamentalGroup Y y) := by
  refine ⟨fun _ ↦ ⟨inferInstance, fun _ ↦ inferInstance⟩, fun ⟨hpc, h⟩ ↦ ?_⟩
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨hpc, fun y γ ↦ ?_⟩
  have := h y
  have he : FundamentalGroup.fromPath (⟦γ⟧ : Path.Homotopic.Quotient y y) =
      FundamentalGroup.fromPath ⟦Path.refl y⟧ := Subsingleton.elim _ _
  exact Quotient.exact (congrArg FundamentalGroup.toPath he)

/-- The coordinates of the profile that depend only on the weak homotopy type. -/
def Property.weakHomotopyInvariant : Property → Bool
  | .connected | .simplyConnected | .aspherical | .abelianFundamentalGroup
  | .finiteFundamentalGroup | .torsionFreeFundamentalGroup | .acyclic | .rationallyAcyclic
  | .torsionFreeHomology | .trivialFirstHomology | .eulerCharacteristicZero => true
  | _ => false

/-- A weak comparison: a surjection inducing bijections on all homotopy groups and
isomorphisms on singular homology, which detects connectedness and path-connectedness. -/
structure WeakComparison (Z : Type u) (X : Type v) [TopologicalSpace Z] [TopologicalSpace X] where
  /-- The underlying map. -/
  toFun : Z → X
  /-- Every point of the target is hit. -/
  surjective : Function.Surjective toFun
  /-- Connectedness agrees. -/
  preconnectedSpace_iff : PreconnectedSpace Z ↔ PreconnectedSpace X
  /-- Path-connectedness agrees. -/
  pathConnectedSpace_iff : PathConnectedSpace Z ↔ PathConnectedSpace X
  /-- Fundamental groups at corresponding basepoints are isomorphic. -/
  fundamentalGroupEquiv : ∀ z, FundamentalGroup Z z ≃* FundamentalGroup X (toFun z)
  /-- Homotopy groups at corresponding basepoints are in bijection. -/
  homotopyGroupEquiv : ∀ (n : ℕ) (z : Z), HomotopyGroup.Pi n Z z ≃ HomotopyGroup.Pi n X (toFun z)
  /-- Singular homology agrees for every coefficient ring and in every degree. -/
  homologyEquiv : ∀ (R : Type) [CommRing R] (n : ℕ),
    SingularHomology R Z n ≃ₗ[R] SingularHomology R X n

namespace WeakComparison

variable {Z : Type u} {X : Type v} [TopologicalSpace Z] [TopologicalSpace X]
  (c : WeakComparison Z X)

/-- A homeomorphism is a weak comparison. -/
def ofHomeomorph (e : Z ≃ₜ X) : WeakComparison Z X where
  toFun := e
  surjective := e.surjective
  preconnectedSpace_iff := ⟨fun _ ↦ e.surjective.denseRange.preconnectedSpace e.continuous,
    fun _ ↦ e.symm.surjective.denseRange.preconnectedSpace e.symm.continuous⟩
  pathConnectedSpace_iff := ⟨fun _ ↦ e.surjective.pathConnectedSpace e.continuous,
    fun _ ↦ e.symm.surjective.pathConnectedSpace e.symm.continuous⟩
  fundamentalGroupEquiv z := Homeomorph.fundamentalGroupMulEquiv e z
  homotopyGroupEquiv n z := Homeomorph.homotopyGroupEquiv e n z
  homologyEquiv R _ n := Homeomorph.singularHomologyEquiv R e n

include c

theorem simplyConnectedSpace_iff : SimplyConnectedSpace Z ↔ SimplyConnectedSpace X := by
  rw [simplyConnectedSpace_iff_fundamentalGroup, simplyConnectedSpace_iff_fundamentalGroup,
    c.pathConnectedSpace_iff]
  refine and_congr_right fun _ ↦ ⟨fun h x ↦ ?_, fun h z ↦ ?_⟩
  · obtain ⟨z, rfl⟩ := c.surjective x
    exact (c.fundamentalGroupEquiv z).symm.injective.subsingleton
  · exact (c.fundamentalGroupEquiv z).injective.subsingleton

theorem asphericalSpace_iff : AsphericalSpace Z ↔ AsphericalSpace X := by
  refine ⟨fun h ↦ ⟨fun x n hn ↦ ?_⟩, fun h ↦ ⟨fun z n hn ↦ ?_⟩⟩
  · obtain ⟨z, rfl⟩ := c.surjective x
    have := h.out z n hn
    exact (c.homotopyGroupEquiv n z).symm.injective.subsingleton
  · have := h.out (c.toFun z) n hn
    exact (c.homotopyGroupEquiv n z).injective.subsingleton

theorem abelianFundamentalGroupSpace_iff :
    AbelianFundamentalGroupSpace Z ↔ AbelianFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x a b ↦ ?_⟩, fun h ↦ ⟨fun z a b ↦ ?_⟩⟩
  · obtain ⟨z, rfl⟩ := c.surjective x
    let e := c.fundamentalGroupEquiv z
    apply e.symm.injective
    simpa only [map_mul] using h.out z (e.symm a) (e.symm b)
  · let e := c.fundamentalGroupEquiv z
    apply e.injective
    simpa only [map_mul] using h.out _ (e a) (e b)

theorem finiteFundamentalGroupSpace_iff :
    FiniteFundamentalGroupSpace Z ↔ FiniteFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x ↦ ?_⟩, fun h ↦ ⟨fun z ↦ ?_⟩⟩
  · obtain ⟨z, rfl⟩ := c.surjective x
    have := h.out z
    exact Finite.of_equiv _ (c.fundamentalGroupEquiv z).toEquiv
  · have := h.out (c.toFun z)
    exact Finite.of_equiv _ (c.fundamentalGroupEquiv z).toEquiv.symm

theorem torsionFreeFundamentalGroupSpace_iff :
    TorsionFreeFundamentalGroupSpace Z ↔ TorsionFreeFundamentalGroupSpace X := by
  refine ⟨fun h ↦ ⟨fun x g n hn hg ↦ ?_⟩, fun h ↦ ⟨fun z g n hn hg ↦ ?_⟩⟩
  · obtain ⟨z, rfl⟩ := c.surjective x
    let e := c.fundamentalGroupEquiv z
    apply e.symm.injective
    rw [map_one]
    exact h.out z (e.symm g) n hn (by rw [← map_pow, hg, map_one])
  · let e := c.fundamentalGroupEquiv z
    apply e.injective
    rw [map_one]
    exact h.out _ (e g) n hn (by rw [← map_pow, hg, map_one])

theorem acyclicSpace_iff : AcyclicSpace Z ↔ AcyclicSpace X := by
  refine ⟨fun h ↦ ⟨c.pathConnectedSpace_iff.mp h.pathConnected, fun n hn ↦ ?_⟩,
    fun h ↦ ⟨c.pathConnectedSpace_iff.mpr h.pathConnected, fun n hn ↦ ?_⟩⟩
  · have := h.vanish n hn
    exact (c.homologyEquiv ℤ n).toEquiv.symm.subsingleton
  · have := h.vanish n hn
    exact (c.homologyEquiv ℤ n).toEquiv.subsingleton

theorem rationallyAcyclicSpace_iff : RationallyAcyclicSpace Z ↔ RationallyAcyclicSpace X := by
  refine ⟨fun h ↦ ⟨c.pathConnectedSpace_iff.mp h.pathConnected, fun n hn ↦ ?_⟩,
    fun h ↦ ⟨c.pathConnectedSpace_iff.mpr h.pathConnected, fun n hn ↦ ?_⟩⟩
  · have := h.vanish n hn
    exact (c.homologyEquiv ℚ n).toEquiv.symm.subsingleton
  · have := h.vanish n hn
    exact (c.homologyEquiv ℚ n).toEquiv.subsingleton

theorem trivialFirstHomologySpace_iff :
    TrivialFirstHomologySpace Z ↔ TrivialFirstHomologySpace X := by
  refine ⟨fun h ↦ ⟨?_⟩, fun h ↦ ⟨?_⟩⟩
  · have := h.out
    exact (c.homologyEquiv ℤ 1).toEquiv.symm.subsingleton
  · have := h.out
    exact (c.homologyEquiv ℤ 1).toEquiv.subsingleton

theorem torsionFreeHomologySpace_iff :
    TorsionFreeHomologySpace Z ↔ TorsionFreeHomologySpace X := by
  refine ⟨fun h ↦ ⟨fun n y k hk hky ↦ ?_⟩, fun h ↦ ⟨fun n y k hk hky ↦ ?_⟩⟩
  · let φ := (c.homologyEquiv ℤ n).symm
    apply φ.injective
    rw [map_zero]
    exact h.out n (φ y) k hk (by rw [← map_nsmul, hky, map_zero])
  · let φ := c.homologyEquiv ℤ n
    apply φ.injective
    rw [map_zero]
    exact h.out n (φ y) k hk (by rw [← map_nsmul, hky, map_zero])

theorem eulerCharacteristicZeroSpace_iff :
    EulerCharacteristicZeroSpace Z ↔ EulerCharacteristicZeroSpace X := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨N, hvan, hfin, hsum⟩ := h.out
    refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
    · have := hvan n hn
      exact (c.homologyEquiv ℚ n).toEquiv.symm.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (c.homologyEquiv ℚ n)
    · rw [← hsum]
      refine Finset.sum_congr rfl fun n _ ↦ ?_
      rw [(c.homologyEquiv ℚ n).finrank_eq]
  · obtain ⟨N, hvan, hfin, hsum⟩ := h.out
    refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
    · have := hvan n hn
      exact (c.homologyEquiv ℚ n).toEquiv.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (c.homologyEquiv ℚ n).symm
    · rw [← hsum]
      refine Finset.sum_congr rfl fun n _ ↦ ?_
      rw [(c.homologyEquiv ℚ n).finrank_eq]

/-- Every weakly invariant coordinate agrees along a weak comparison. -/
theorem holds_iff {p : Property} (hp : p.weakHomotopyInvariant = true) :
    p.holds Z ↔ p.holds X := by
  cases p <;> first
    | exact absurd hp (by decide)
    | exact c.preconnectedSpace_iff
    | exact c.simplyConnectedSpace_iff
    | exact c.asphericalSpace_iff
    | exact c.abelianFundamentalGroupSpace_iff
    | exact c.finiteFundamentalGroupSpace_iff
    | exact c.torsionFreeFundamentalGroupSpace_iff
    | exact c.acyclicSpace_iff
    | exact c.rationallyAcyclicSpace_iff
    | exact c.torsionFreeHomologySpace_iff
    | exact c.trivialFirstHomologySpace_iff
    | exact c.eulerCharacteristicZeroSpace_iff

end WeakComparison

/-- Two spaces agree on every coordinate that depends only on the weak homotopy type. -/
def SameWeakHomotopyCoordinates (X : Type u) (Y : Type v) [TopologicalSpace X]
    [TopologicalSpace Y] : Prop :=
  ∀ p : Property, p.weakHomotopyInvariant = true → (p.holds X ↔ p.holds Y)

namespace SameWeakHomotopyCoordinates

variable {X : Type u} {Y : Type v} {W : Type w} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace W]

theorem refl (X : Type u) [TopologicalSpace X] : SameWeakHomotopyCoordinates X X :=
  fun _ _ ↦ Iff.rfl

theorem symm (h : SameWeakHomotopyCoordinates X Y) : SameWeakHomotopyCoordinates Y X :=
  fun p hp ↦ (h p hp).symm

theorem trans (h : SameWeakHomotopyCoordinates X Y) (h' : SameWeakHomotopyCoordinates Y W) :
    SameWeakHomotopyCoordinates X W :=
  fun p hp ↦ (h p hp).trans (h' p hp)

theorem of_weakComparison (c : WeakComparison X Y) : SameWeakHomotopyCoordinates X Y :=
  fun _ hp ↦ c.holds_iff hp

theorem of_homeomorph (e : X ≃ₜ Y) : SameWeakHomotopyCoordinates X Y :=
  of_weakComparison (WeakComparison.ofHomeomorph e)

end SameWeakHomotopyCoordinates

end TopologyByExample.FinitePoset

/-! ### The order complex depends only on comparability -/

namespace TopologyByExample.McCord.Realization

open TopologyByExample.FinitePoset

universe u v

variable {α : Type u} {β : Type v} [PartialOrder α] [Fintype α] [PartialOrder β] [Fintype β]

/-- Relabel barycentric coordinates along a bijection that preserves and reflects
comparability. -/
def congrFun (φ : α ≃ β) (hφ : ∀ a b, (φ a ≤ φ b ∨ φ b ≤ φ a) ↔ (a ≤ b ∨ b ≤ a))
    (w : Realization α) : Realization β :=
  ⟨fun b ↦ w.val (φ.symm b), fun b ↦ w.property.1 _,
    (φ.symm.sum_comp w.val).trans w.property.2.1, fun a b ha hb ↦ by
      simpa only [Equiv.apply_symm_apply] using
        (hφ (φ.symm a) (φ.symm b)).mpr (w.property.2.2 ha hb)⟩

theorem continuous_congrFun (φ : α ≃ β)
    (hφ : ∀ a b, (φ a ≤ φ b ∨ φ b ≤ φ a) ↔ (a ≤ b ∨ b ≤ a)) :
    Continuous (congrFun φ hφ) :=
  continuous_induced_rng.2 (continuous_pi fun b ↦ continuous_weight (φ.symm b))

/-- A bijection of finite posets preserving and reflecting comparability induces a
homeomorphism of order complexes. -/
def congr (φ : α ≃ β) (hφ : ∀ a b, (φ a ≤ φ b ∨ φ b ≤ φ a) ↔ (a ≤ b ∨ b ≤ a)) :
    Realization α ≃ₜ Realization β where
  toFun := congrFun φ hφ
  invFun := congrFun φ.symm fun a b ↦ by
    simpa only [Equiv.apply_symm_apply] using (hφ (φ.symm a) (φ.symm b)).symm
  left_inv w := Subtype.ext <| funext fun a ↦ by simp only [congrFun, Equiv.symm_symm,
      Equiv.symm_apply_apply]
  right_inv w := Subtype.ext <| funext fun b ↦ by simp only [congrFun, Equiv.symm_symm,
      Equiv.apply_symm_apply]
  continuous_toFun := continuous_congrFun φ hφ
  continuous_invFun := continuous_congrFun _ _

/-- Path-connectedness agrees between the order complex and the finite space. -/
theorem pathConnectedSpace_iff :
    PathConnectedSpace (Realization α) ↔ PathConnectedSpace (WithUpperSet α) := by
  rw [pathConnectedSpace_iff_zerothHomotopy, pathConnectedSpace_iff_zerothHomotopy]
  exact and_congr (zerothHomotopyEquiv.nonempty_congr) zerothHomotopyEquiv.subsingleton_congr

/-- Connectedness agrees between the order complex and the finite space. -/
theorem preconnectedSpace_iff :
    PreconnectedSpace (Realization α) ↔ PreconnectedSpace (WithUpperSet α) := by
  refine ⟨fun _ ↦ comparison_surjective.denseRange.preconnectedSpace comparison.continuous,
    fun h ↦ ?_⟩
  cases isEmpty_or_nonempty α with
  | inl _ =>
    have : IsEmpty (Realization α) := ⟨fun w ↦ by simpa using w.sum_weight⟩
    infer_instance
  | inr hne =>
    obtain ⟨a⟩ := hne
    have hc : pathComponent (WithUpperSet.toUpperSet a) = univ := by
      rw [FiniteT0.pathComponent_eq_connectedComponent,
        PreconnectedSpace.connectedComponent_eq_univ]
    have : PathConnectedSpace (WithUpperSet α) := by
      rw [pathConnectedSpace_iff_univ, ← hc]
      exact isPathConnected_pathComponent
    have := pathConnectedSpace_iff.mpr this
    infer_instance

/-- McCord's map is a weak comparison. -/
def weakComparison : WeakComparison (Realization α) (WithUpperSet α) where
  toFun := comparison
  surjective := comparison_surjective
  preconnectedSpace_iff := preconnectedSpace_iff
  pathConnectedSpace_iff := pathConnectedSpace_iff
  fundamentalGroupEquiv := fundamentalGroupMulEquiv
  homotopyGroupEquiv := homotopyGroupEquiv
  homologyEquiv R _ n :=
    have := isIso_singularHomologyMap_comparison (α := α) R n
    (asIso (singularHomologyMap R (comparison (α := α)) n)).toLinearEquiv

end TopologyByExample.McCord.Realization

namespace TopologyByExample.FinitePoset

universe u v

variable {α : Type u} {β : Type v} [PartialOrder α] [PartialOrder β]

/-! ### Maps under an anti-isomorphism -/

section Anti

variable (φ : α ≃ β)

/-- Conjugate a permutation of `β` to one of `α`. -/
def conjPerm (e : Equiv.Perm β) : Equiv.Perm α := φ.trans (e.trans φ.symm)

omit [PartialOrder α] [PartialOrder β] in
theorem conjPerm_apply_eq_iff (e : Equiv.Perm β) (a : α) :
    conjPerm φ e a = a ↔ e (φ a) = φ a := by
  simp only [conjPerm, Equiv.trans_apply, Equiv.symm_apply_eq]

variable (hφ : ∀ a b, φ a ≤ φ b ↔ b ≤ a)
include hφ

theorem symm_le_symm_iff_of_anti (a b : β) : φ.symm a ≤ φ.symm b ↔ b ≤ a := by
  simpa only [Equiv.apply_symm_apply] using (hφ (φ.symm b) (φ.symm a)).symm

theorem orderFixedPointProperty_of_anti (h : OrderFixedPointProperty α) :
    OrderFixedPointProperty β := by
  intro f hf
  obtain ⟨a, ha⟩ := h (fun a ↦ φ.symm (f (φ a))) fun a b hab ↦
    (symm_le_symm_iff_of_anti φ hφ _ _).mpr (hf _ _ ((hφ b a).mpr hab))
  exact ⟨φ a, by simpa only [Equiv.apply_symm_apply] using congrArg φ ha⟩

theorem preservesOrder_conjPerm {e : Equiv.Perm β} (he : PreservesOrder e) :
    PreservesOrder (conjPerm φ e) := fun a b ↦ by
  simp only [conjPerm, Equiv.trans_apply]
  rw [symm_le_symm_iff_of_anti φ hφ, he, hφ]

theorem orderAutomorphismFixedPointProperty_of_anti
    (h : OrderAutomorphismFixedPointProperty α) : OrderAutomorphismFixedPointProperty β := by
  intro e he
  obtain ⟨a, ha⟩ := h _ (preservesOrder_conjPerm φ hφ he)
  exact ⟨φ a, (conjPerm_apply_eq_iff φ e a).mp ha⟩

theorem orderRigid_of_anti (h : OrderRigid α) : OrderRigid β := by
  intro e he b
  have := (conjPerm_apply_eq_iff φ e (φ.symm b)).mp (h _ (preservesOrder_conjPerm φ hφ he) _)
  simpa only [Equiv.apply_symm_apply] using this

theorem orderAutomorphismsCommute_of_anti (h : OrderAutomorphismsCommute α) :
    OrderAutomorphismsCommute β := by
  intro e f he hf b
  have := h _ _ (preservesOrder_conjPerm φ hφ he) (preservesOrder_conjPerm φ hφ hf) (φ.symm b)
  simp only [conjPerm, Equiv.trans_apply, Equiv.apply_symm_apply] at this
  exact φ.symm.injective this

end Anti

section Topological

variable [TopologicalSpace α] [TopologicalSpace β] [Topology.IsUpperSet α] [Topology.IsUpperSet β]

/-- A finite space with the upper-set topology agrees with its order complex on every
weakly invariant coordinate. -/
theorem sameWeakHomotopyCoordinates_realization [Fintype α] :
    SameWeakHomotopyCoordinates α (McCord.Realization α) :=
  (SameWeakHomotopyCoordinates.of_homeomorph
      (Topology.IsUpperSet.WithUpperSetHomeomorph (α := α)).symm).trans
    (SameWeakHomotopyCoordinates.of_weakComparison McCord.Realization.weakComparison).symm

/-- Finite posets with isomorphic comparability graphs, with their upper-set topologies, agree on
every coordinate that depends only on the weak homotopy type. -/
theorem sameWeakHomotopyCoordinates_of_comparability [Finite α] [Finite β] (φ : α ≃ β)
    (hφ : ∀ a b, (φ a ≤ φ b ∨ φ b ≤ φ a) ↔ (a ≤ b ∨ b ≤ a)) :
    SameWeakHomotopyCoordinates α β := by
  let := Fintype.ofFinite α
  let := Fintype.ofFinite β
  exact sameWeakHomotopyCoordinates_realization.trans
    ((SameWeakHomotopyCoordinates.of_homeomorph (McCord.Realization.congr φ hφ)).trans
      sameWeakHomotopyCoordinates_realization.symm)

/-- An anti-isomorphism of finite posets preserves the weakly invariant coordinates. -/
theorem sameWeakHomotopyCoordinates_of_anti [Finite α] [Finite β] (φ : α ≃ β)
    (hφ : ∀ a b, φ a ≤ φ b ↔ b ≤ a) : SameWeakHomotopyCoordinates α β :=
  sameWeakHomotopyCoordinates_of_comparability φ fun a b ↦ by rw [hφ, hφ, or_comm]

/-- The coordinates shared by a finite poset and its opposite that are proved here. -/
def Property.dualInvariant (p : Property) : Bool :=
  p.weakHomotopyInvariant || match p with
    | .empty | .sizeOne | .rigid | .abelianHomeomorphismGroup | .fixedPointProperty
    | .homeomorphismFixedPointProperty => true
    | _ => false

private theorem holds_of_anti [Finite α] [Finite β] (φ : α ≃ β)
    (hφ : ∀ a b, φ a ≤ φ b ↔ b ≤ a) {p : Property} (hp : p.dualInvariant = true) :
    p.holds α → p.holds β := by
  by_cases hw : p.weakHomotopyInvariant = true
  · exact (sameWeakHomotopyCoordinates_of_anti φ hφ p hw).mp
  cases p
  all_goals first
    | exact absurd (by decide) hw
    | exact absurd hp (by decide)
    | simp only [Property.holds]
  · exact fun h ↦ ⟨fun b ↦ h.false (φ.symm b)⟩
  · exact fun h ↦ (Nat.card_congr φ).symm.trans h
  · rw [rigidSpace_iff, rigidSpace_iff]
    exact orderRigid_of_anti φ hφ
  · rw [abelianHomeomorphismGroup_iff, abelianHomeomorphismGroup_iff]
    exact orderAutomorphismsCommute_of_anti φ hφ
  · rw [fixedPointProperty_iff, fixedPointProperty_iff]
    exact orderFixedPointProperty_of_anti φ hφ
  · rw [homeomorphismFixedPointProperty_iff, homeomorphismFixedPointProperty_iff]
    exact orderAutomorphismFixedPointProperty_of_anti φ hφ

/-- A finite poset and its opposite (given by an anti-isomorphism), with their upper-set
topologies, agree on every coordinate of `Property.dualInvariant`. -/
theorem holds_iff_of_anti [Finite α] [Finite β] (φ : α ≃ β) (hφ : ∀ a b, φ a ≤ φ b ↔ b ≤ a)
    {p : Property} (hp : p.dualInvariant = true) : p.holds α ↔ p.holds β :=
  ⟨holds_of_anti φ hφ hp, holds_of_anti φ.symm (symm_le_symm_iff_of_anti φ hφ) hp⟩

end Topological

end TopologyByExample.FinitePoset

end

end _Consolidated_006

-- Source: TopologyByExample.Wip.FiniteT0FullAsphericalCertGraph
section _Consolidated_007

/-!
# Finite posets of height at most one

A finite poset of height at most one (no chain has three elements) has as order complex a
graph: the vertices are the points and the edges are the strict relations `a < b`. The map
from the geometric realization of this graph, sending the edge `a < b` linearly onto the edgeSegment
between the vertices `a` and `b`, is a continuous bijection from a compact space onto a
Hausdorff space, hence a homeomorphism. A connected finite graph is homotopy equivalent to a
bouquet of circles, so by McCord's theorem a connected finite poset of height at most one is
aspherical with free fundamental group. The general case follows componentwise.

## Main results

* `TopologyByExample.FinitePoset.HeightAtMostOne`: no chain has three elements (decidable).
* `TopologyByExample.McCord.Realization.orderGraphHomeomorph`: the order complex of a poset of
  height at most one is homeomorphic to the realization of its comparability graph.
* `TopologyByExample.FinitePoset.asphericalSpace_of_heightAtMostOne`
* `TopologyByExample.FinitePoset.isFreeGroup_fundamentalGroup_of_heightAtMostOne`

## References

* J. A. Barmak, *Algebraic Topology of Finite Topological Spaces and Applications*, §1.4
  (McCord's theorem) and Remark 3.3.1 (the order complex of a connected finite T₀ space of
  height one is a connected graph).
* A. Hatcher, *Algebraic Topology*, Proposition 1A.2 (the fundamental group of a connected
  graph is free).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample

universe u

namespace FinitePoset

/-- A preorder has height at most one if no chain has three elements. -/
def HeightAtMostOne (α : Type*) [Preorder α] : Prop :=
  ∀ a b c : α, a < b → b < c → False

instance {α : Type*} [Preorder α] [Fintype α] [DecidableLE α] :
    Decidable (HeightAtMostOne α) :=
  let : DecidableLT α := fun _ _ ↦ decidable_of_iff _ lt_iff_le_not_ge.symm
  inferInstanceAs (Decidable (∀ a b c : α, a < b → b < c → False))

end FinitePoset

namespace McCord.Realization

open CWComplexes FinitePoset

variable {α : Type u} [PartialOrder α] [Fintype α]

open scoped Classical in
/-- The point of the segment from `a` to `b` at parameter `t`. -/
def edgeSegment (a b : α) (hab : a ≤ b) (t : I) : Realization α :=
  ⟨fun c ↦ (if c = a then 1 - (t : ℝ) else 0) + (if c = b then (t : ℝ) else 0), fun c ↦ by
    have := t.property.1
    have := t.property.2
    dsimp only
    split_ifs <;> linarith, by
    simp [Finset.sum_add_distrib], fun c d hc hd ↦ by
    have key (e : α) (he : 0 < (if e = a then 1 - (t : ℝ) else 0) +
        (if e = b then (t : ℝ) else 0)) : e = a ∨ e = b := by
      by_contra h
      push Not at h
      simp only [h.1, ↓reduceIte, h.2, add_zero, lt_self_iff_false] at he
    rcases key c hc with rfl | rfl <;> rcases key d hd with rfl | rfl <;> simp [hab]⟩

open scoped Classical in
theorem edgeSegment_weight (a b : α) (hab : a ≤ b) (t : I) (c : α) :
    (edgeSegment a b hab t).weight c =
      (if c = a then 1 - (t : ℝ) else 0) + (if c = b then (t : ℝ) else 0) := rfl

theorem edgeSegment_weight_left {a b : α} (hab : a < b) (t : I) :
    (edgeSegment a b hab.le t).weight a = 1 - t := by
  classical
  simp only [edgeSegment_weight, ↓reduceIte, hab.ne, add_zero]

theorem edgeSegment_weight_right {a b : α} (hab : a < b) (t : I) :
    (edgeSegment a b hab.le t).weight b = t := by
  classical
  simp only [edgeSegment_weight, hab.ne', ↓reduceIte, zero_add]

theorem edgeSegment_weight_of_ne {a b c : α} (hab : a ≤ b) (t : I) (ha : c ≠ a) (hb : c ≠ b) :
    (edgeSegment a b hab t).weight c = 0 := by
  classical
  simp only [edgeSegment_weight, ha, ↓reduceIte, hb, add_zero]

theorem ext_weight {w w' : Realization α} (h : ∀ c, w.weight c = w'.weight c) : w = w' :=
  Subtype.ext (funext h)

theorem edgeSegment_zero (a b : α) (hab : a ≤ b) : edgeSegment a b hab 0 = vertex a := by
  classical
  refine ext_weight fun c ↦ ?_
  simp only [edgeSegment_weight, Icc.coe_zero, sub_zero, ite_self, add_zero, vertex_weight]

theorem edgeSegment_one (a b : α) (hab : a ≤ b) : edgeSegment a b hab 1 = vertex b := by
  classical
  refine ext_weight fun c ↦ ?_
  simp only [edgeSegment_weight, Icc.coe_one, sub_self, ite_self, zero_add, vertex_weight]

theorem edgeSegment_congr {a b a' b' : α} (ha : a = a') (hb : b = b') (h : a ≤ b)
    (h' : a' ≤ b') (t : I) : edgeSegment a b h t = edgeSegment a' b' h' t := by
  subst ha
  subst hb
  rfl

theorem continuous_edgeSegment (a b : α) (hab : a ≤ b) : Continuous (edgeSegment a b hab) := by
  classical
  refine continuous_induced_rng.2 (continuous_pi fun c ↦ ?_)
  change Continuous fun t : I ↦ (edgeSegment a b hab t).weight c
  simp only [edgeSegment_weight]
  split_ifs <;> fun_prop

/-- The comparability graph of a finite poset, with one edge for each strict relation. -/
def orderGraph (α : Type u) [PartialOrder α] [Fintype α] : FinGraph where
  V := Fin (Fintype.card α)
  E := {p : Fin (Fintype.card α) × Fin (Fintype.card α) //
    (Fintype.equivFin α).symm p.1 < (Fintype.equivFin α).symm p.2}
  fintypeE := Fintype.ofFinite _
  decEqE := Classical.decEq _
  src e := e.val.1
  tgt e := e.val.2

/-- The map from the realization of the comparability graph to the order complex. -/
def orderGraphMap : (orderGraph α).Space → Realization α
  | .vtx v => vertex ((Fintype.equivFin α).symm v)
  | .edgePt e r => edgeSegment ((Fintype.equivFin α).symm e.val.1)
      ((Fintype.equivFin α).symm e.val.2) e.property.le ⟨r, r.property.1.le, r.property.2.le⟩

theorem orderGraphMap_comp_edge (e : (orderGraph α).E) :
    orderGraphMap ∘ (orderGraph α).edge e =
      edgeSegment ((Fintype.equivFin α).symm e.val.1) ((Fintype.equivFin α).symm e.val.2)
        e.property.le := by
  funext t
  rcases FinGraph.unitInterval_cases t with rfl | rfl | ⟨h0, h1⟩
  · simp only [Function.comp_apply, FinGraph.edge_zero, edgeSegment_zero]
    rfl
  · simp only [Function.comp_apply, FinGraph.edge_one, edgeSegment_one]
    rfl
  · simp only [Function.comp_apply, FinGraph.edge_of_mem_Ioo e h0 h1]
    rfl

theorem continuous_orderGraphMap : Continuous (orderGraphMap (α := α)) := by
  refine (FinGraph.continuous_iff _).mpr fun e ↦ ?_
  rw [orderGraphMap_comp_edge]
  exact continuous_edgeSegment _ _ _

theorem vertex_weight_self (a : α) : (vertex a).weight a = 1 := by
  classical
  simp only [vertex_weight, ↓reduceIte]

theorem vertex_weight_of_ne {a c : α} (h : c ≠ a) : (vertex a).weight c = 0 := by
  classical
  simp only [vertex_weight, h, ↓reduceIte]

theorem vertex_injective : Function.Injective (vertex (α := α)) := by
  intro a b h
  by_contra hab
  have := congrArg (fun w ↦ w.weight a) h
  simp only [vertex_weight_self, vertex_weight_of_ne hab] at this
  exact one_ne_zero this

theorem vertex_ne_edgeSegment {a b c : α} (hab : a < b) (t : I) (h0 : 0 < (t : ℝ))
    (h1 : (t : ℝ) < 1) : vertex c ≠ edgeSegment a b hab.le t := by
  intro h
  have ha := congrArg (fun w ↦ w.weight a) h
  have hb := congrArg (fun w ↦ w.weight b) h
  simp only [edgeSegment_weight_left hab, edgeSegment_weight_right hab] at ha hb
  by_cases hac : a = c
  · subst hac
    rw [vertex_weight_of_ne hab.ne'] at hb
    linarith
  · rw [vertex_weight_of_ne hac] at ha
    linarith

variable (hα : HeightAtMostOne α)
include hα

omit [Fintype α] in
private theorem mem_pair_of_comparable {a b c : α} (hab : a < b) (hca : c ≤ a ∨ a ≤ c)
    (hcb : c ≤ b ∨ b ≤ c) : c = a ∨ c = b := by
  by_contra h
  push Not at h
  rcases hca with hca | hca <;> rcases hcb with hcb | hcb
  · exact hα c a b (lt_of_le_of_ne hca h.1) hab
  · exact absurd (hab.trans_le (hcb.trans hca)) (lt_irrefl a)
  · exact hα a c b (lt_of_le_of_ne hca (Ne.symm h.1)) (lt_of_le_of_ne hcb h.2)
  · exact hα a b c hab (lt_of_le_of_ne hcb (Ne.symm h.2))

omit hα in
theorem orderGraphMap_injective : Function.Injective (orderGraphMap (α := α)) := by
  let eq := Fintype.equivFin α
  rintro (u | ⟨e, r⟩) (v | ⟨f, s⟩) h
  · exact congrArg _ (eq.symm.injective (vertex_injective h))
  · exact absurd h (vertex_ne_edgeSegment f.property _ s.property.1 s.property.2)
  · exact absurd h.symm (vertex_ne_edgeSegment e.property _ r.property.1 r.property.2)
  · change edgeSegment _ _ e.property.le _ = edgeSegment _ _ f.property.le _ at h
    set a := eq.symm e.val.1
    set b := eq.symm e.val.2
    set a' := eq.symm f.val.1
    set b' := eq.symm f.val.2
    have hab : a < b := e.property
    have hab' : a' < b' := f.property
    have pos (c : α) (w : Realization α) (hw : 0 < w.weight c) (hc : c ≠ a') (hc' : c ≠ b')
        (heq : w = edgeSegment a' b' hab'.le ⟨s, s.property.1.le, s.property.2.le⟩) : False := by
      rw [heq, edgeSegment_weight_of_ne hab'.le _ hc hc'] at hw
      exact lt_irrefl _ hw
    have hpa : 0 < (edgeSegment a b hab.le ⟨r, r.property.1.le, r.property.2.le⟩).weight a := by
      rw [edgeSegment_weight_left hab]
      exact sub_pos.mpr r.property.2
    have hpb : 0 < (edgeSegment a b hab.le ⟨r, r.property.1.le, r.property.2.le⟩).weight b := by
      rw [edgeSegment_weight_right hab]
      exact r.property.1
    have ha : a = a' ∨ a = b' := by
      by_contra hc
      push Not at hc
      exact pos a _ hpa hc.1 hc.2 h
    have hb : b = a' ∨ b = b' := by
      by_contra hc
      push Not at hc
      exact pos b _ hpb hc.1 hc.2 h
    have haa : a = a' ∧ b = b' := by
      rcases ha with ha | ha <;> rcases hb with hb | hb
      · exact absurd (ha.trans hb.symm) hab.ne
      · exact ⟨ha, hb⟩
      · exact absurd (hab.trans (hb ▸ ha ▸ hab')) (lt_irrefl _)
      · exact absurd (ha.trans hb.symm) hab.ne
    have hr := congrArg (fun w ↦ w.weight b) h
    rw [edgeSegment_weight_right hab, haa.2, edgeSegment_weight_right hab'] at hr
    have hef : e = f := Subtype.ext (Prod.ext (eq.symm.injective haa.1)
      (eq.symm.injective haa.2))
    subst hef
    exact congrArg _ (Subtype.ext hr)

theorem orderGraphMap_surjective : Function.Surjective (orderGraphMap (α := α)) := by
  let eq := Fintype.equivFin α
  intro w
  by_cases hpair : ∃ a b, a < b ∧ 0 < w.weight a ∧ 0 < w.weight b
  · obtain ⟨a, b, hab, ha, hb⟩ := hpair
    have hzero (c : α) (hca : c ≠ a) (hcb : c ≠ b) : w.weight c = 0 := by
      refine le_antisymm (not_lt.mp fun hc ↦ ?_) (w.weight_nonneg c)
      rcases mem_pair_of_comparable hα hab (w.weight_comparable hc ha)
        (w.weight_comparable hc hb) with h | h
      exacts [hca h, hcb h]
    have hsum : w.weight a + w.weight b = 1 := by
      rw [← w.sum_weight, Fintype.sum_eq_add a b hab.ne fun c hc ↦ hzero c hc.1 hc.2]
    let ed : (orderGraph α).E := ⟨(eq a, eq b), by simpa [eq] using hab⟩
    refine ⟨.edgePt ed ⟨w.weight b, hb, by linarith⟩, ext_weight fun c ↦ ?_⟩
    change (edgeSegment _ _ ed.property.le _).weight c = _
    rw [edgeSegment_congr (eq.symm_apply_apply a) (eq.symm_apply_apply b) _ hab.le]
    by_cases hca : c = a
    · subst hca
      rw [edgeSegment_weight_left hab]
      change 1 - w.weight b = _
      linarith
    · by_cases hcb : c = b
      · subst hcb
        rw [edgeSegment_weight_right hab]
      · rw [edgeSegment_weight_of_ne hab.le _ hca hcb, hzero c hca hcb]
  · push Not at hpair
    obtain ⟨a, ha⟩ := w.exists_pos_weight
    have hzero (c : α) (hca : c ≠ a) : w.weight c = 0 := by
      refine le_antisymm (not_lt.mp fun hc ↦ ?_) (w.weight_nonneg c)
      rcases w.weight_comparable hc ha with h | h
      · exact (hpair c a (lt_of_le_of_ne h hca) hc).not_gt ha
      · exact (hpair a c (lt_of_le_of_ne h (Ne.symm hca)) ha).not_gt hc
    have hone : w.weight a = 1 := by
      rw [← w.sum_weight, Fintype.sum_eq_single a fun c hc ↦ hzero c hc]
    refine ⟨.vtx (eq a), ext_weight fun c ↦ ?_⟩
    change (vertex (eq.symm (eq a))).weight c = _
    rw [Equiv.symm_apply_apply]
    by_cases hca : c = a
    · subst hca
      rw [vertex_weight_self, hone]
    · rw [vertex_weight_of_ne hca, hzero c hca]

/-- The order complex of a finite poset of height at most one is homeomorphic to the realization
of its comparability graph. -/
def orderGraphHomeomorph : (orderGraph α).Space ≃ₜ Realization α :=
  have : T2Space (Realization α) :=
    inferInstanceAs (T2Space {w : α → ℝ // (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧
      ∀ ⦃a b⦄, 0 < w a → 0 < w b → a ≤ b ∨ b ≤ a})
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ ⟨orderGraphMap_injective, orderGraphMap_surjective hα⟩)
    continuous_orderGraphMap

end McCord.Realization

namespace FinitePoset

open CWComplexes

/-! ### Path components -/

section PathComponent

variable {X : Type*} [TopologicalSpace X]

/-- A space is aspherical when each of its path components is. -/
theorem asphericalSpace_of_forall_pathComponent
    (h : ∀ x : X, AsphericalSpace (pathComponent x)) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ⟨fun a b ↦ ?_⟩⟩
  obtain ⟨p, rfl⟩ := Quotient.exists_rep a
  obtain ⟨q, rfl⟩ := Quotient.exists_rep b
  let S := pathComponent x
  let xS : S := ⟨x, mem_pathComponent_self x⟩
  have h0 : (fun _ : Fin n ↦ (0 : I)) ∈ Cube.boundary (Fin n) := ⟨⟨0, by omega⟩, Or.inl rfl⟩
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  have mem (r : GenLoop (Fin n) X x) (t : I^Fin n) : r t ∈ S := by
    have hj : Joined (r fun _ ↦ 0) (r t) :=
      (PathConnectedSpace.joined (fun _ : Fin n ↦ (0 : I)) t).map r.val.continuous
    have hx : r (fun _ ↦ 0) = x := r.property _ h0
    exact (congrArg (fun y ↦ Joined y (r t)) hx).mp hj
  let restrict (r : GenLoop (Fin n) X x) : GenLoop (Fin n) S xS :=
    ⟨⟨fun t ↦ ⟨r t, mem r t⟩, r.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (r.property t ht)⟩
  obtain ⟨H⟩ := Quotient.exact
    (((h x).out xS n hn).elim (Quotient.mk _ (restrict p)) (Quotient.mk _ (restrict q)))
  apply Quotient.sound
  let i : C(S, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  exact ⟨(H.compContinuousMap i).cast (ContinuousMap.ext fun _ ↦ rfl)
    (ContinuousMap.ext fun _ ↦ rfl)⟩

end PathComponent

section Subtype

variable {α : Type*} [Preorder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- Every subspace of a space with the upper-set topology carries the upper-set topology of the
induced order. -/
theorem isUpperSet_subtype_set (s : Set α) : Topology.IsUpperSet s := by
  refine ⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩
  change IsOpen U ↔ IsUpperSet U
  rw [isOpen_induced_iff]
  constructor
  · rintro ⟨V, hV, rfl⟩ x y hxy hx
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hV) hxy hx
  · intro hU
    refine ⟨{z | ∃ u ∈ U, (u : α) ≤ z}, Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
      fun y z hyz ⟨u, hu, huy⟩ ↦ ⟨u, hu, huy.trans hyz⟩, ?_⟩
    ext y
    exact ⟨fun ⟨u, hu, huy⟩ ↦ hU (show u ≤ y from huy) hu, fun hy ↦ ⟨y, hy, le_rfl⟩⟩

end Subtype

/-! ### Height at most one -/

variable {β : Type u} [PartialOrder β] [Finite β] [TopologicalSpace β] [Topology.IsUpperSet β]

/-- A path-connected finite poset of height at most one is aspherical with free fundamental
groups. -/
theorem asphericalSpace_and_isFreeGroup_of_heightAtMostOne_of_pathConnected
    [PathConnectedSpace β] (h : HeightAtMostOne β) :
    AsphericalSpace β ∧ ∀ b : β, IsFreeGroup (FundamentalGroup β b) := by
  let := Fintype.ofFinite β
  let G := McCord.Realization.orderGraph β
  let Ψ := McCord.Realization.orderGraphHomeomorph h
  let eW := Topology.IsUpperSet.WithUpperSetHomeomorph (α := β)
  have : PathConnectedSpace (WithUpperSet β) := eW.symm.surjective.pathConnectedSpace
    eW.symm.continuous
  have : PathConnectedSpace (McCord.Realization β) :=
    McCord.Realization.pathConnectedSpace_iff.mpr this
  have : PreconnectedSpace G.Space := Ψ.symm.surjective.denseRange.preconnectedSpace
    Ψ.symm.continuous
  have : Nonempty G.V := ⟨⟨0, Fintype.card_pos⟩⟩
  obtain ⟨_, ⟨hB⟩⟩ := FinGraph.homotopyEquiv_bouquet_card (Fintype.card G.V) G rfl
  have : AsphericalSpace (Bouquet (Fin (Fintype.card G.E + 1 - Fintype.card G.V))) :=
    Bouquet.asphericalSpace
  have hG : AsphericalSpace G.Space := asphericalSpace_of_homotopyEquiv hB
  have hR : AsphericalSpace (McCord.Realization β) := (Homeomorph.asphericalSpace_iff Ψ).mp hG
  have hW : AsphericalSpace (WithUpperSet β) := McCord.Realization.asphericalSpace_iff.mp hR
  refine ⟨(Homeomorph.asphericalSpace_iff eW).mp hW, fun b ↦ ?_⟩
  have freeG (g : G.Space) : IsFreeGroup (FundamentalGroup G.Space g) :=
    IsFreeGroup.ofMulEquiv ((homotopyEquivFundamentalGroupMulEquiv hB g).trans
      (Bouquet.fundamentalGroupMulEquivAt _)).symm
  have freeR (w : McCord.Realization β) : IsFreeGroup (FundamentalGroup _ w) := by
    obtain ⟨g, rfl⟩ := Ψ.surjective w
    have := freeG g
    exact IsFreeGroup.ofMulEquiv (Homeomorph.fundamentalGroupMulEquiv Ψ g)
  have freeW (x : WithUpperSet β) : IsFreeGroup (FundamentalGroup _ x) := by
    obtain ⟨w, rfl⟩ := McCord.Realization.comparison_surjective x
    have := freeR w
    exact IsFreeGroup.ofMulEquiv (McCord.Realization.fundamentalGroupMulEquiv w)
  obtain ⟨x, rfl⟩ := eW.surjective b
  have := freeW x
  exact IsFreeGroup.ofMulEquiv (Homeomorph.fundamentalGroupMulEquiv eW x)

private theorem pathComponent_facts (h : HeightAtMostOne β) (b : β) :
    AsphericalSpace (pathComponent b) ∧
      ∀ c : pathComponent b, IsFreeGroup (FundamentalGroup (pathComponent b) c) := by
  have := isUpperSet_subtype_set (pathComponent b)
  have : PathConnectedSpace (pathComponent b) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  exact asphericalSpace_and_isFreeGroup_of_heightAtMostOne_of_pathConnected
    fun x y z hxy hyz ↦ h x y z hxy hyz

/-- A finite poset of height at most one, with the upper-set topology, is aspherical. -/
theorem asphericalSpace_of_heightAtMostOne (h : HeightAtMostOne β) : AsphericalSpace β :=
  asphericalSpace_of_forall_pathComponent fun b ↦ (pathComponent_facts h b).1

/-- A finite poset of height at most one, with the upper-set topology, has free fundamental
groups. -/
theorem isFreeGroup_fundamentalGroup_of_heightAtMostOne (h : HeightAtMostOne β) (b : β) :
    IsFreeGroup (FundamentalGroup β b) := by
  have := (pathComponent_facts h b).2 ⟨b, mem_pathComponent_self b⟩
  exact IsFreeGroup.ofMulEquiv (FiniteT0.pathComponentFundamentalGroupEquiv b)

end FinitePoset

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Wip.FiniteT0FullAsphericalCertProduct
section _Consolidated_008

/-!
# Products of finite posets

The product topology of two spaces carrying the topology of upper sets is the topology of upper
sets for the product order: the products `Ici a ×ˢ Ici b` of principal upper sets are open in the
product topology and form a basis of it. So the product of two finite T₀ spaces is the finite
T₀ space of the product of their specialization orders, and the product rules for the homotopy
coordinates apply to products of finite posets.

## Main results

* `TopologyByExample.FinitePoset.isUpperSet_prod`: the product topology is the upper-set
  topology of the product order.
* `TopologyByExample.FinitePoset.homeomorphOfOrderIso`: an order isomorphism of upper-set
  spaces is a homeomorphism.
* `TopologyByExample.FinitePoset.holds_prod_iff`: the coordinates of `Property.productInvariant`
  hold for a product of nonempty spaces exactly when they hold for both factors.
* `TopologyByExample.FinitePoset.holds_iff_of_orderIso_prod`: the same for a finite poset
  order-isomorphic to a product.

## References

* J. A. Barmak, *Algebraic Topology of Finite Topological Spaces and Applications*,
  Remark 1.1.2(b) (the order of a product of finite spaces).
* A. Hatcher, *Algebraic Topology*, Proposition 4.2 (homotopy groups of a product).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset

universe u v w

section UpperSet

variable {α : Type u} {β : Type v} [Preorder α] [Preorder β] [TopologicalSpace α]
  [TopologicalSpace β] [Topology.IsUpperSet α] [Topology.IsUpperSet β]

/-- The product of two upper-set topologies is the upper-set topology of the product order. -/
instance isUpperSet_prod : Topology.IsUpperSet (α × β) := by
  refine ⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩
  change IsOpen s ↔ IsUpperSet s
  rw [isOpen_prod_iff]
  constructor
  · rintro h ⟨a, b⟩ ⟨a', b'⟩ hle hs
    obtain ⟨u, v, hu, hv, ha, hb, huv⟩ := h a b hs
    exact huv ⟨(Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu) hle.1 ha,
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hv) hle.2 hb⟩
  · intro h a b hs
    refine ⟨Ici a, Ici b, Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici a),
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici b), le_rfl, le_rfl, ?_⟩
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    exact h (show (a, b) ≤ (x, y) from ⟨hx, hy⟩) hs

/-- An order isomorphism of spaces with the upper-set topology is a homeomorphism. -/
def homeomorphOfOrderIso (e : α ≃o β) : α ≃ₜ β where
  toEquiv := e.toEquiv
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp e.monotone
  continuous_invFun := Topology.IsUpperSet.monotone_iff_continuous.mp e.symm.monotone

end UpperSet

/-- The coordinates proved here to be multiplicative for products of nonempty spaces. -/
def Property.productInvariant : Property → Bool
  | .connected | .simplyConnected | .aspherical | .abelianFundamentalGroup
  | .finiteFundamentalGroup | .torsionFreeFundamentalGroup => true
  | _ => false

theorem Property.weakHomotopyInvariant_of_productInvariant {p : Property}
    (hp : p.productInvariant = true) : p.weakHomotopyInvariant = true := by
  cases p <;> first | rfl | exact absurd hp (by decide)

section Product

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

theorem prod_preconnectedSpace_iff [Nonempty X] [Nonempty Y] :
    PreconnectedSpace (X × Y) ↔ PreconnectedSpace X ∧ PreconnectedSpace Y := by
  refine ⟨fun _ ↦ ⟨?_, ?_⟩, fun ⟨_, _⟩ ↦ inferInstance⟩
  · obtain ⟨y⟩ := ‹Nonempty Y›
    exact (Function.Surjective.denseRange (f := (Prod.fst : X × Y → X))
      fun x ↦ ⟨(x, y), rfl⟩).preconnectedSpace continuous_fst
  · obtain ⟨x⟩ := ‹Nonempty X›
    exact (Function.Surjective.denseRange (f := (Prod.snd : X × Y → Y))
      fun y ↦ ⟨(x, y), rfl⟩).preconnectedSpace continuous_snd

/-- Each coordinate of `Property.productInvariant` holds for a product of nonempty spaces
exactly when it holds for both factors. -/
theorem holds_prod_iff [Nonempty X] [Nonempty Y] {p : Property}
    (hp : p.productInvariant = true) : p.holds (X × Y) ↔ p.holds X ∧ p.holds Y := by
  cases p <;> first
    | exact absurd hp (by decide)
    | exact prod_preconnectedSpace_iff
    | exact CWComplexes.prod_simplyConnected_iff
    | exact CWComplexes.prod_aspherical_iff
    | exact CWComplexes.prod_abelianFundamentalGroup_iff
    | exact CWComplexes.prod_finiteFundamentalGroup_iff
    | exact CWComplexes.prod_torsionFreeFundamentalGroup_iff

end Product

/-- A finite poset order-isomorphic to a product of nonempty finite posets (all with the
upper-set topology) has a coordinate of `Property.productInvariant` exactly when both factors
have it. -/
theorem holds_iff_of_orderIso_prod {γ : Type w} {α : Type u} {β : Type v} [Preorder γ]
    [Preorder α] [Preorder β] [TopologicalSpace γ] [TopologicalSpace α] [TopologicalSpace β]
    [Topology.IsUpperSet γ] [Topology.IsUpperSet α] [Topology.IsUpperSet β] [Nonempty α]
    [Nonempty β] (e : γ ≃o α × β) {p : Property} (hp : p.productInvariant = true) :
    p.holds γ ↔ p.holds α ∧ p.holds β :=
  (SameWeakHomotopyCoordinates.of_homeomorph (homeomorphOfOrderIso e) p
    (Property.weakHomotopyInvariant_of_productInvariant hp)).trans (holds_prod_iff hp)

end TopologyByExample.FinitePoset

end

end _Consolidated_008

-- Source: TopologyByExample.Wip.FiniteT0FullAsphericalTorsionCover
section _Consolidated_009

/-!
# Intermediate coverings by subgroups of the deck group

Let `p : E → X` be a regular covering with deck group `G`, presented as a quotient covering
map. For a subgroup `H ≤ G`, the orbit space `E / H` is again a quotient of `E` by a
covering-space action, and the induced map `E / H → X` is injective near every point.

A map that is injective near every point reflects separation and specialization chains:
if the target is T₀, so is the source, and an injective chain of specializations in the
source maps to one in the target. If the target is finite, every point of the source has a
finite open neighbourhood. A regular covering of a finite space with finite deck group has
finite total space.

Quotients by covering-space actions are covering maps (Hatcher, *Algebraic Topology*,
Proposition 1.40, checked against the source). For coverings of finite spaces see Barmak,
*Algebraic Topology of Finite Topological Spaces and Applications*, §2.4 (not checked against
the source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.FinitePoset

section LocallyInjective

variable {Y X : Type*} [TopologicalSpace Y] [TopologicalSpace X] {f : Y → X}

omit [TopologicalSpace X] in
/-- A map injective near every point identifies no point with one of its specializations. -/
theorem eq_of_specializes_of_locallyInjective (hf : ∀ y, ∃ U ∈ 𝓝 y, InjOn f U) {y y' : Y}
    (h : y ⤳ y') (he : f y = f y') : y = y' := by
  obtain ⟨U, hU, hinj⟩ := hf y'
  exact hinj (mem_of_mem_nhds (h hU)) (mem_of_mem_nhds hU) he

/-- A continuous map injective near every point to a T₀ space has a T₀ source. -/
theorem t0Space_of_locallyInjective [T0Space X] (hc : Continuous f)
    (hf : ∀ y, ∃ U ∈ 𝓝 y, InjOn f U) : T0Space Y :=
  (t0Space_iff_inseparable Y).mpr fun _ _ h ↦
    eq_of_specializes_of_locallyInjective hf h.specializes (h.map hc).eq

omit [TopologicalSpace X] in
/-- A map injective near every point is injective on every injective chain of
specializations. -/
theorem injective_comp_of_locallyInjective (hf : ∀ y, ∃ U ∈ 𝓝 y, InjOn f U) {k : ℕ}
    {c : Fin k → Y} (hinj : Function.Injective c)
    (hchain : ∀ i j, i ≤ j → c j ⤳ c i) : Function.Injective (f ∘ c) := by
  intro i j hij
  rcases le_total i j with h | h
  · exact hinj (eq_of_specializes_of_locallyInjective hf (hchain i j h) hij.symm).symm
  · exact hinj (eq_of_specializes_of_locallyInjective hf (hchain j i h) hij)

omit [TopologicalSpace X] in
/-- If the target is finite, every point has a finite open neighbourhood. -/
theorem exists_finite_open_of_locallyInjective [Finite X] (hf : ∀ y, ∃ U ∈ 𝓝 y, InjOn f U)
    (y : Y) : ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ V.Finite := by
  obtain ⟨U, hU, hinj⟩ := hf y
  exact ⟨interior U, isOpen_interior, mem_interior_iff_mem_nhds.mpr hU,
    Set.Finite.of_finite_image (Set.toFinite _) (hinj.mono interior_subset)⟩

end LocallyInjective

section SubgroupQuotient

variable {E X : Type*} [TopologicalSpace E] [TopologicalSpace X] {G : Type*} [Group G]
  [MulAction G E] {p : E → X}

/-- The quotient of the total space of a regular covering by a subgroup of the deck group is a
regular covering with that subgroup as deck group. -/
theorem isQuotientCoveringMap_subgroup (hp : IsQuotientCoveringMap p G) (H : Subgroup G) :
    IsQuotientCoveringMap (Quotient.mk (MulAction.orbitRel H E)) H where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul h := hp.continuous_const_smul (h : G)
  apply_eq_iff_mem_orbit := Quotient.eq
  disjoint e := by
    obtain ⟨U, hU, hdisj⟩ := hp.disjoint e
    exact ⟨U, hU, fun h hh ↦ Subtype.ext (hdisj (h : G) hh)⟩

/-- The map from an intermediate covering to the base. -/
def subgroupQuotientProj (hp : IsQuotientCoveringMap p G) (H : Subgroup G) :
    Quotient (MulAction.orbitRel H E) → X :=
  Quotient.lift p fun _ _ h ↦ by
    obtain ⟨g, rfl⟩ := h
    exact hp.map_smul (g : G)

@[simp]
theorem subgroupQuotientProj_mk (hp : IsQuotientCoveringMap p G) (H : Subgroup G) (e : E) :
    subgroupQuotientProj hp H (Quotient.mk _ e) = p e :=
  rfl

theorem continuous_subgroupQuotientProj (hp : IsQuotientCoveringMap p G) (H : Subgroup G) :
    Continuous (subgroupQuotientProj hp H) :=
  hp.continuous.quotient_lift _

/-- The map from an intermediate covering to the base is injective near every point. -/
theorem subgroupQuotientProj_locallyInjective (hp : IsQuotientCoveringMap p G)
    (H : Subgroup G) (y : Quotient (MulAction.orbitRel H E)) :
    ∃ V ∈ 𝓝 y, InjOn (subgroupQuotientProj hp H) V := by
  obtain ⟨e, rfl⟩ := Quotient.exists_rep y
  obtain ⟨U, hU, hdisj⟩ := hp.disjoint e
  have hq := (isQuotientCoveringMap_subgroup hp H).isCoveringMap.isOpenMap
  refine ⟨Quotient.mk _ '' interior U, hq.image_mem_nhds (interior_mem_nhds.mpr hU), ?_⟩
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hab
  obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp hab
  have hg : g = 1 := hdisj g ⟨g • b, ⟨b, interior_subset hb, rfl⟩, interior_subset ha⟩
  subst hg
  exact congrArg _ (one_smul G b)

/-- The total space of a regular covering of a finite space with finite deck group is
finite. -/
theorem finite_of_isQuotientCoveringMap [Finite G] [Finite X]
    (hp : IsQuotientCoveringMap p G) : Finite E := by
  let s := Function.surjInv hp.surjective
  refine Finite.of_surjective (fun gx : G × X ↦ gx.1 • s gx.2) fun e ↦ ?_
  obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp
    (show p e = p (s (p e)) from (Function.surjInv_eq hp.surjective (p e)).symm)
  exact ⟨(g, p e), hg⟩

end SubgroupQuotient

end TopologyByExample.FinitePoset

end

end _Consolidated_009

-- Source: TopologyByExample.Wip.FiniteT0FullAsphericalTorsionFinite
section _Consolidated_010

/-!
# Aspherical finite spaces with finite fundamental group

Let `X` be an aspherical space with universal cover `E`, and let `g` be a nontrivial element
of finite order in `π₁(X)`. The cover `E` is acyclic, so the intermediate cover `E / ⟨g⟩`
has the integral homology of the finite cyclic group `⟨g⟩`, which is nonzero in every odd
degree. This is the argument of Hatcher, *Algebraic Topology*, Proposition 2.45 (checked
against the source: there it is stated for finite-dimensional CW complexes, using that the
cover of a finite-dimensional complex is finite-dimensional).

When `X` is a finite T₀ space with finite fundamental group, the intermediate cover is
again a finite T₀ space, so its homology vanishes in degrees at least its number of points.
Hence an aspherical finite T₀ space with finite fundamental groups has trivial fundamental
groups, and its path components are acyclic.

The space is moved to the universe `Type` before the comparison with group homology, which
Mathlib states for a group and a coefficient ring in the same universe.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory CategoryTheory.Limits Set Topology

namespace TopologyByExample.FinitePoset

universe u

/-- Integral homology of a nontrivial finite cyclic group is nonzero in every odd degree. -/
theorem not_subsingleton_groupHomology_odd {G : Type} [CommGroup G] [Fintype G] (g : G)
    (hg : ∀ x, x ∈ Subgroup.zpowers g) (hcard : 1 < Fintype.card G) {k : ℕ} (hk : Odd k) :
    ¬ Subsingleton (groupHomology (Rep.trivial ℤ G (ULift.{0} ℤ)) k) := by
  intro hs
  let A := Rep.trivial ℤ G (ULift.{0} ℤ)
  have hker : (ULift.up (1 : ℤ) : A) ∈
      LinearMap.ker (A.applyAsHom g - 𝟙 A).hom.toLinearMap :=
    LinearMap.mem_ker.mpr (sub_self (ULift.up (1 : ℤ) : ULift.{0} ℤ))
  obtain ⟨a, ha⟩ := (Rep.FiniteCyclicGroup.groupHomologyπOdd_eq_zero_iff A g hg k hk
    ⟨_, hker⟩).mp (Subsingleton.elim _ _)
  have hn : A.ρ.norm a = Fintype.card G • a := by
    simp only [Representation.norm, LinearMap.coe_sum, Finset.sum_apply,
        Representation.trivial_apply, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, A]
  rw [hn] at ha
  have h2 := congrArg ULift.down ha
  simp only [nsmul_eq_mul] at h2
  have hd : (Fintype.card G : ℤ) ∣ 1 := ⟨_, h2.symm⟩
  have h1 := Int.eq_one_of_dvd_one (by positivity) hd
  omega

/-- The quotient of an acyclic space by a free action of a nontrivial finite cyclic group, as
a regular covering, has nonzero integral homology in every odd degree. -/
theorem not_subsingleton_singularHomology_odd_of_cyclicCover {E Y G : Type}
    [TopologicalSpace E] [TopologicalSpace Y] [CommGroup G] [Fintype G] [MulAction G E]
    [PathConnectedSpace E] {q : E → Y} (hq : IsQuotientCoveringMap q G)
    (he : ∀ n, IsZero (SingularHomology ℤ E (n + 1))) (g : G)
    (hg : ∀ x, x ∈ Subgroup.zpowers g) (hcard : 1 < Fintype.card G) {k : ℕ} (hk : Odd k) :
    ¬ Subsingleton (SingularHomology ℤ Y k) := fun _ ↦ by
  let e := (singularHomologyIsoGroupHomologyOfAcyclicRegularCover hq ℤ he k).symm.toLinearEquiv
  exact not_subsingleton_groupHomology_odd g hg hcard hk e.injective.subsingleton

/-- Let `g` be a nontrivial element of finite order in the fundamental group of an aspherical
space. The quotient of a universal cover by the subgroup generated by `g` has nonzero integral
homology in every odd degree. -/
theorem not_subsingleton_singularHomology_intermediateCover {X : Type} [TopologicalSpace X]
    [AsphericalSpace X] {b : X} (D : RegularUniversalCover b) {g : FundamentalGroup X b}
    (hg1 : g ≠ 1) (hfin : IsOfFinOrder g) {k : ℕ} (hk : Odd k) :
    ¬ Subsingleton (SingularHomology ℤ
      (Quotient (MulAction.orbitRel (Subgroup.zpowers g) D.TotalSpace)) k) := by
  let H := Subgroup.zpowers g
  let : Finite H := finite_zpowers.mpr hfin
  let : Fintype H := Fintype.ofFinite H
  let : CommGroup H :=
    { H.toGroup with
      mul_comm := by
        rintro ⟨_, m, rfl⟩ ⟨_, n, rfl⟩
        exact Subtype.ext (zpow_mul_comm g m n) }
  let _ := D.simplyConnectedSpace
  let g' : H := ⟨g, Subgroup.mem_zpowers g⟩
  have hgen : ∀ x : H, x ∈ Subgroup.zpowers g' := by
    rintro ⟨_, n, rfl⟩
    exact ⟨n, Subtype.ext (by simp only [SubgroupClass.coe_zpow, g'])⟩
  have hcard : 1 < Fintype.card H :=
    Fintype.one_lt_card_iff_nontrivial.mpr ⟨⟨g', 1, fun h ↦ hg1 (congrArg Subtype.val h)⟩⟩
  exact not_subsingleton_singularHomology_odd_of_cyclicCover
    (isQuotientCoveringMap_subgroup D.isQuotientCoveringMap H)
    (singularHomology_isZero_succ_of_simplyConnected_aspherical D.asphericalSpace ℤ) g' hgen
    hcard hk

/-- A path-connected aspherical finite T₀ space in `Type` with finite fundamental group is
simply connected. The intermediate cover by a nontrivial cyclic subgroup would be a finite T₀
space with nonzero homology above its number of points. -/
theorem eq_one_of_finite_fundamentalGroup_small {X : Type} [TopologicalSpace X] [Finite X]
    [T0Space X] [PathConnectedSpace X] [AsphericalSpace X] (b : X)
    [Finite (FundamentalGroup X b)] (g : FundamentalGroup X b) : g = 1 := by
  by_contra hg1
  let D := regularUniversalCoverOfFiniteT0 b
  let Y := Quotient (MulAction.orbitRel (Subgroup.zpowers g) D.TotalSpace)
  have : Finite D.TotalSpace := finite_of_isQuotientCoveringMap D.isQuotientCoveringMap
  have : Finite Y := Quotient.finite _
  have : T0Space Y := t0Space_of_locallyInjective
    (continuous_subgroupQuotientProj D.isQuotientCoveringMap _)
    (subgroupQuotientProj_locallyInjective D.isQuotientCoveringMap _)
  exact not_subsingleton_singularHomology_intermediateCover D hg1 (isOfFinOrder_of_finite g)
    (odd_two_mul_add_one (Nat.card Y))
    (FiniteT0.singularHomology_subsingleton_of_card_le ℤ _
      ((Nat.le_mul_of_pos_left _ two_pos).trans (Nat.le_succ _)))

/-- Every finite space is homeomorphic to one in `Type`. -/
theorem exists_homeomorph_small (X : Type u) [TopologicalSpace X] [Finite X] :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Nonempty (X ≃ₜ Z) := by
  let e := equivShrink.{0} X
  let _ : TopologicalSpace (Shrink.{0} X) := TopologicalSpace.induced e.symm inferInstance
  exact ⟨Shrink.{0} X, inferInstance, ⟨(e.symm.toHomeomorphOfIsInducing ⟨rfl⟩).symm⟩⟩

/-- A path-connected aspherical finite T₀ space with finite fundamental group has trivial
fundamental group. -/
theorem eq_one_of_finite_fundamentalGroup_of_pathConnected {X : Type u} [TopologicalSpace X]
    [Finite X] [T0Space X] [PathConnectedSpace X] [AsphericalSpace X] (b : X)
    [Finite (FundamentalGroup X b)] (g : FundamentalGroup X b) : g = 1 := by
  obtain ⟨Z, _, ⟨e⟩⟩ := exists_homeomorph_small X
  let : Finite Z := Finite.of_equiv X e.toEquiv
  let : T0Space Z := e.t0Space
  let : PathConnectedSpace Z := e.surjective.pathConnectedSpace e.continuous
  let : AsphericalSpace Z := asphericalSpace_of_homeomorph e
  let φ := Homeomorph.fundamentalGroupMulEquiv e b
  let : Finite (FundamentalGroup Z (e b)) := Finite.of_equiv _ φ.toEquiv
  apply φ.injective
  rw [map_one]
  exact eq_one_of_finite_fundamentalGroup_small (e b) (φ g)

/-- In an aspherical finite T₀ space, every finite fundamental group is trivial. -/
theorem subsingleton_fundamentalGroup_of_aspherical_of_finite {X : Type u} [TopologicalSpace X]
    [Finite X] [T0Space X] [hA : AsphericalSpace X] (x : X) [Finite (FundamentalGroup X x)] :
    Subsingleton (FundamentalGroup X x) := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let P := pathComponent x
  let : PathConnectedSpace P :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  let : AsphericalSpace P := asphericalSpace_of_isClopen (IsClopen.pathComponent x) hA
  let φ := FiniteT0.pathComponentFundamentalGroupEquiv x
  let : Finite (FundamentalGroup P ⟨x, mem_pathComponent_self x⟩) :=
    Finite.of_equiv _ φ.symm.toEquiv
  refine ⟨fun a b ↦ φ.symm.injective ?_⟩
  rw [eq_one_of_finite_fundamentalGroup_of_pathConnected _ (φ.symm a),
    eq_one_of_finite_fundamentalGroup_of_pathConnected _ (φ.symm b)]

/-- An aspherical finite T₀ space with finite fundamental groups has trivial fundamental
groups. -/
theorem simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X] [AsphericalSpace X]
    [h : FiniteFundamentalGroupSpace X] : SimplyConnectedSpace X := by
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨inferInstance, fun x γ ↦ ?_⟩
  let : Finite (FundamentalGroup X x) := h.out x
  have := subsingleton_fundamentalGroup_of_aspherical_of_finite x
  have h1 : FundamentalGroup.fromPath ⟦γ⟧ = (1 : FundamentalGroup X x) := Subsingleton.elim _ _
  exact Quotient.exact (congrArg FundamentalGroup.toPath h1)

end TopologyByExample.FinitePoset

end

end _Consolidated_010

-- Source: TopologyByExample.Wip.FiniteT0FullAsphericalTorsionVanishing
section _Consolidated_011

/-!
# Homology vanishes above the height of a locally finite T₀ space

A chain of specializations of length `k` in a space is a list of `k + 1` distinct points,
each in the closure of the next. If a finite T₀ space has no such chain of length `k`, its
singular homology vanishes in degrees at least `k`. This is the familiar statement that the
homology of a finite space vanishes above its height, proved here by induction on the number
of points with the Mayer–Vietoris sequence for the open star of a minimal point and the
complement of that point; the overlap has shorter chains.

Singular chains have compact support. In a T₀ space where every point has a finite open
neighbourhood, a compact set lies in a finite open subspace, so the same vanishing holds
without finiteness.

For finite spaces the bound also follows from McCord's theorem and the dimension of the order
complex (Barmak, *Algebraic Topology of Finite Topological Spaces and Applications*, §1.4; not
checked against the source).

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory CategoryTheory.Limits Convexity Set Topology

namespace TopologyByExample.FiniteT0

universe u

/-- No `k + 1` distinct points of the space form a chain of specializations. -/
def NoSpecializationChain (X : Type*) [TopologicalSpace X] (k : ℕ) : Prop :=
  ∀ c : Fin (k + 1) → X, Function.Injective c → ¬ ∀ i j, i ≤ j → c j ⤳ c i

/-- A space with no chain of length zero is empty. -/
theorem NoSpecializationChain.isEmpty {X : Type*} [TopologicalSpace X]
    (h : NoSpecializationChain X 0) : IsEmpty X :=
  ⟨fun x ↦ h (fun _ ↦ x) (fun i j _ ↦ Fin.ext (by have := i.isLt; have := j.isLt; omega))
    fun _ _ _ ↦ specializes_rfl⟩

/-- Chains in a subspace are chains in the ambient space. -/
theorem NoSpecializationChain.subtype {X : Type*} [TopologicalSpace X] {k : ℕ}
    (h : NoSpecializationChain X k) (S : Set X) : NoSpecializationChain S k :=
  fun c hc hchain ↦ h (Subtype.val ∘ c) (Subtype.val_injective.comp hc)
    fun i j hij ↦ (hchain i j hij).map continuous_subtypeVal

/-- A finite space with `m` points has no chain of length `m`. -/
theorem noSpecializationChain_card (X : Type*) [TopologicalSpace X] [Finite X] :
    NoSpecializationChain X (Nat.card X) := fun c hc _ ↦ by
  have := Nat.card_le_card_of_injective c hc
  simp only [Nat.card_eq_fintype_card, Fintype.card_fin, add_le_iff_nonpos_right,
      nonpos_iff_eq_zero, one_ne_zero] at this

/-- A map injective near every point reflects chains of specializations. -/
theorem NoSpecializationChain.of_locallyInjective {Y X : Type*} [TopologicalSpace Y]
    [TopologicalSpace X] {f : Y → X} (hc : Continuous f) (hf : ∀ y, ∃ U ∈ 𝓝 y, InjOn f U)
    {k : ℕ} (h : NoSpecializationChain X k) : NoSpecializationChain Y k := by
  intro c hinj hchain
  refine h (f ∘ c) ?_ fun i j hij ↦ (hchain i j hij).map hc
  intro i j hij
  rcases le_total i j with hle | hle
  · obtain ⟨U, hU, hU'⟩ := hf (c i)
    exact hinj (hU' (mem_of_mem_nhds ((hchain i j hle) hU)) (mem_of_mem_nhds hU) hij.symm).symm
  · obtain ⟨U, hU, hU'⟩ := hf (c j)
    exact hinj (hU' (mem_of_mem_nhds ((hchain j i hle) hU)) (mem_of_mem_nhds hU) hij)

private theorem exists_min_openCover {Y : Type u} [TopologicalSpace Y]
    [PartialOrder Y] [Topology.IsUpperSet Y] [Finite Y] [Nonempty Y] :
    ∃ b : Y, IsOpen (Ici b) ∧ IsOpen ({b}ᶜ : Set Y) ∧ Ici b ∪ {b}ᶜ = univ := by
  classical
  obtain ⟨x⟩ := (inferInstance : Nonempty Y)
  obtain ⟨a, _, ha⟩ := Finite.exists_le_maximal
    (α := Yᵒᵈ) (p := fun _ ↦ True) (a := OrderDual.toDual x) trivial
  let b : Y := OrderDual.ofDual a
  have hb : IsMin b := fun _ h ↦ ha.2 trivial h
  refine ⟨b, Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici b),
    ((isClosed_singleton_iff_isMin b).2 hb).isOpen_compl, eq_univ_of_forall ?_⟩
  intro y
  by_cases h : y = b
  · subst y
    exact Or.inl (mem_Ici.mpr le_rfl)
  · exact Or.inr (by simpa only [mem_compl_iff, mem_singleton_iff] using h)

/-- Removing the bottom of the open star of a point shortens every chain. -/
private theorem noSpecializationChain_star {Y : Type u} [TopologicalSpace Y] [T0Space Y]
    {k : ℕ} (h : NoSpecializationChain Y (k + 1)) (b : Y) :
    NoSpecializationChain
      (((letI := specializationOrder Y; Ici b) ∩ ({b}ᶜ : Set Y) : Set Y)) k := by
  let _ := specializationOrder Y
  intro c hc hchain
  let c' : Fin (k + 2) → Y := Fin.cons b fun i ↦ (c i).val
  refine h c' ?_ ?_
  · refine Fin.cons_injective_iff.mpr ⟨?_, Subtype.val_injective.comp hc⟩
    rintro ⟨i, hi⟩
    exact (c i).property.2 hi
  · intro i j hij
    induction j using Fin.cases with
    | zero =>
      rw [Fin.le_zero_iff.mp hij]
    | succ j =>
      induction i using Fin.cases with
      | zero => exact (c j).property.1
      | succ i =>
        exact (hchain i j (Fin.succ_le_succ_iff.mp hij)).map continuous_subtypeVal

/-- A finite T₀ space with no chain of specializations of length `k` has no singular
homology in degrees at least `k`. -/
theorem singularHomology_subsingleton_of_noSpecializationChain {X : Type u}
    [TopologicalSpace X] [Finite X] [T0Space X] (R : Type) [CommRing R] {k n : ℕ}
    (hX : NoSpecializationChain X k) (hn : k ≤ n) : Subsingleton (SingularHomology R X n) := by
  classical
  let P (m : ℕ) := ∀ (Y : Type u) [TopologicalSpace Y] [Finite Y] [T0Space Y],
    Nat.card Y = m → ∀ k, NoSpecializationChain Y k → ∀ n, k ≤ n →
      Subsingleton (SingularHomology R Y n)
  suffices h : ∀ m, P m by exact h _ X rfl k hX n hn
  intro m
  induction m using Nat.strong_induction_on with
  | ind m ih =>
    intro Y _ _ _ hm k hk n hn
    cases isEmpty_or_nonempty Y with
    | inl hE =>
      let _ := hE
      exact isEmpty_singularHomology_subsingleton R n
    | inr hN =>
      let _ := hN
      obtain ⟨y⟩ := hN
      obtain ⟨k, rfl⟩ : ∃ k', k = k' + 1 := by
        rcases k with _ | k
        · exact (hk.isEmpty.false y).elim
        · exact ⟨k, rfl⟩
      obtain ⟨n, rfl⟩ : ∃ n', n = n' + 1 := ⟨n - 1, by omega⟩
      let _ := specializationOrder Y
      let _ := isUpperSet_specializationOrder Y
      obtain ⟨b, hU, hV, hUV⟩ := exists_min_openCover (Y := Y)
      let U := Ici b
      let V : Set Y := {b}ᶜ
      let : ContractibleSpace U := FinitePoset.contractibleSpace_Ici b
      let : Subsingleton (SingularHomology R U (n + 1)) :=
        contractible_singularHomology_subsingleton R (Nat.succ_pos _)
      let _ := Fintype.ofFinite Y
      have card_lt (S : Set Y) (hs : b ∉ S) : Nat.card S < m := by
        let _ := Fintype.ofFinite S
        rw [← hm, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
        exact Fintype.card_subtype_lt hs
      let : Subsingleton (SingularHomology R V (n + 1)) :=
        ih _ (card_lt V (by simp [V])) V rfl (k + 1) (hk.subtype V) _ hn
      let : Subsingleton (SingularHomology R (U ∩ V : Set Y) n) :=
        ih _ (card_lt (U ∩ V) (by simp [V])) (U ∩ V : Set Y) rfl k
          (noSpecializationChain_star hk b) _ (by omega)
      refine ⟨fun x y ↦ sub_eq_zero.mp ?_⟩
      obtain ⟨p, hp⟩ := (mayerVietoris_exact_right R hU hV hUV n (x - y)).mp
        (Subsingleton.elim _ _)
      rw [show p = 0 from Subsingleton.elim _ _, map_zero] at hp
      exact hp.symm

/-- Every cycle of positive degree bounds once the singular homology vanishes. -/
theorem exists_boundary_of_subsingleton {X : Type u} [TopologicalSpace X]
    (R : Type) [CommRing R] (n : ℕ) [Subsingleton (SingularHomology R X (n + 1))]
    (c : ConcreteChain R X (n + 1)) (hc : concreteBoundary R X n c = 0) :
    ∃ b : ConcreteChain R X (n + 2), concreteBoundary R X (n + 1) b = c := by
  let K := concreteSingularChainComplex R X
  have hz : IsZero (K.homology (n + 1)) :=
    (singularHomologyIsoConcrete R X (n + 1)).isZero_iff.mp
      (ModuleCat.isZero_of_subsingleton _)
  have hex : K.ExactAt (n + 1) := (K.exactAt_iff_isZero_homology (n + 1)).mpr hz
  rw [K.exactAt_iff' (n + 2) (n + 1) n (by simp) (by simp),
    ShortComplex.moduleCat_exact_iff] at hex
  obtain ⟨b, hb⟩ := hex c (by
    change (K.d (n + 1) n) c = 0
    rwa [concreteSingularChainComplex_d_succ])
  refine ⟨b, ?_⟩
  change K.d (n + 2) (n + 1) b = c at hb
  rwa [concreteSingularChainComplex_d_succ] at hb

/-- The singular homology vanishes in positive degrees once every cycle bounds. -/
private theorem subsingleton_of_forall_exists_boundary {X : Type u} [TopologicalSpace X]
    (R : Type) [CommRing R] (n : ℕ)
    (h : ∀ c : ConcreteChain R X (n + 1), concreteBoundary R X n c = 0 →
      ∃ b : ConcreteChain R X (n + 2), concreteBoundary R X (n + 1) b = c) :
    Subsingleton (SingularHomology R X (n + 1)) := by
  apply ModuleCat.isZero_iff_subsingleton.mp
  apply (singularHomologyIsoConcrete R X (n + 1)).isZero_iff.mpr
  let K := concreteSingularChainComplex R X
  have hex : K.ExactAt (n + 1) := by
    rw [K.exactAt_iff' (n + 2) (n + 1) n (by simp) (by simp),
      ShortComplex.moduleCat_exact_iff]
    intro c hc
    change (K.d (n + 1) n) c = 0 at hc
    rw [concreteSingularChainComplex_d_succ] at hc
    obtain ⟨b, hb⟩ := h c hc
    refine ⟨b, ?_⟩
    change K.d (n + 2) (n + 1) b = c
    rwa [concreteSingularChainComplex_d_succ]
  exact hex.isZero_homology

/-- A singular chain lies in any subspace containing the images of its simplices. -/
theorem exists_chain_subtype {X : Type u} [TopologicalSpace X] (R : Type) [CommRing R]
    {n : ℕ} (W : Set X) (c : ConcreteChain R X n)
    (hc : ∀ s ∈ c.support, range s ⊆ W) :
    ∃ c' : ConcreteChain R W n,
      concreteMapChain R ⟨Subtype.val, continuous_subtypeVal⟩ n c' = c := by
  let f : C(StdSimplex ℝ (Fin (n + 1)), W) → C(StdSimplex ℝ (Fin (n + 1)), X) :=
    fun s ↦ (⟨Subtype.val, continuous_subtypeVal⟩ : C(W, X)).comp s
  have hmem : c ∈ Finsupp.supported R R (f '' univ) := by
    intro s hs
    refine ⟨⟨Set.codRestrict s W fun t ↦ hc s hs (mem_range_self t),
      s.continuous.codRestrict _⟩, mem_univ _, ?_⟩
    ext t
    rfl
  rw [← Finsupp.lmapDomain_supported, Finsupp.supported_univ] at hmem
  obtain ⟨c', -, hc'⟩ := hmem
  exact ⟨c', hc'⟩

/-- It suffices to fill cycles carried by finite subspaces when each point has a finite
open neighbourhood. The filling itself can use points outside the subspace. -/
theorem subsingleton_of_finite_cycles {X : Type u} [TopologicalSpace X]
    (hfin : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V.Finite)
    (R : Type) [CommRing R] (n : ℕ)
    (fill : ∀ (W : Set X) [Finite W] (c : ConcreteChain R W (n + 1)),
      concreteBoundary R W n c = 0 → ∃ b : ConcreteChain R X (n + 2),
        concreteBoundary R X (n + 1) b =
          concreteMapChain R ⟨Subtype.val, continuous_subtypeVal⟩ (n + 1) c) :
    Subsingleton (SingularHomology R X (n + 1)) := by
  classical
  refine subsingleton_of_forall_exists_boundary R n fun c hc ↦ ?_
  choose V hVo hxV hVf using hfin
  let K := ⋃ s ∈ c.support, range s
  have hK : IsCompact K :=
    c.support.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover V hVo fun y _ ↦ mem_iUnion.mpr ⟨y, hxV y⟩
  let W := ⋃ y ∈ t, V y
  let : Finite W := (t.finite_toSet.biUnion fun y _ ↦ hVf y).to_subtype
  let i : C(W, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨c', rfl⟩ := exists_chain_subtype R W c fun s hs _ hz ↦
    ht (mem_iUnion₂.mpr ⟨s, hs, hz⟩)
  have hinj : Function.Injective (concreteMapChain R i n) :=
    Finsupp.mapDomain_injective fun s s' h ↦ ContinuousMap.ext fun t ↦
      Subtype.val_injective (DFunLike.congr_fun h t)
  have hc' : concreteBoundary R W n c' = 0 := by
    apply hinj
    rw [map_zero, ← LinearMap.comp_apply, ← concreteBoundary_comp_mapChain]
    exact hc
  exact fill W c' hc'

/-- A T₀ space in which every point has a finite open neighbourhood and with no chain of
specializations of length `k` has no singular homology in degrees at least `k`. -/
theorem singularHomology_subsingleton_of_finite_nhds {X : Type u} [TopologicalSpace X]
    [T0Space X] (hfin : ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V.Finite)
    (R : Type) [CommRing R] {k n : ℕ} (hX : NoSpecializationChain X k) (hn : k ≤ n) :
    Subsingleton (SingularHomology R X n) := by
  classical
  cases isEmpty_or_nonempty X with
  | inl hE => exact isEmpty_singularHomology_subsingleton R n
  | inr hN =>
    obtain ⟨x⟩ := hN
    obtain ⟨n, rfl⟩ : ∃ n', n = n' + 1 := by
      rcases k with _ | k
      · exact (hX.isEmpty.false x).elim
      · exact ⟨n - 1, by omega⟩
    refine subsingleton_of_finite_cycles hfin R n ?_
    intro W _ c' hc'
    let i : C(W, X) := ⟨Subtype.val, continuous_subtypeVal⟩
    let : Subsingleton (SingularHomology R W (n + 1)) :=
      singularHomology_subsingleton_of_noSpecializationChain R (hX.subtype W) hn
    obtain ⟨b, hb⟩ := exists_boundary_of_subsingleton R n c' hc'
    refine ⟨concreteMapChain R i (n + 2) b, ?_⟩
    rw [← LinearMap.comp_apply, concreteBoundary_comp_mapChain, LinearMap.comp_apply, hb]

end TopologyByExample.FiniteT0

end

end _Consolidated_011

-- Source: TopologyByExample.Wip.FiniteT0FullAsphericalTorsionMain
section _Consolidated_012

/-!
# Aspherical finite spaces have torsion-free fundamental groups

Let `X` be an aspherical finite T₀ space and `g` a nontrivial element of finite order in its
fundamental group. The quotient `Y` of the universal cover by the subgroup generated by `g`
maps to `X` injectively near every point. Hence `Y` is T₀, every point of `Y` has a finite
open neighbourhood, and `Y` has no chain of specializations longer than the number of points
of `X`. Its singular homology therefore vanishes in high degrees, whereas the homology of the
cyclic group generated by `g` does not vanish in odd degrees.

This is Hatcher, *Algebraic Topology*, Proposition 2.45, for finite spaces (checked against
the source). The same argument gives Brown, *Cohomology of Groups*, Chapter VIII,
Corollary 2.5: a group of finite cohomological dimension is torsion-free (checked against the
source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset

universe u

/-- Elements of finite order in the fundamental group of a path-connected aspherical finite
T₀ space in `Type` are trivial. -/
theorem eq_one_of_isOfFinOrder_small {X : Type} [TopologicalSpace X] [Finite X] [T0Space X]
    [PathConnectedSpace X] [AsphericalSpace X] {b : X} {g : FundamentalGroup X b}
    (hg : IsOfFinOrder g) : g = 1 := by
  by_contra hg1
  let D := regularUniversalCoverOfFiniteT0 b
  let Y := Quotient (MulAction.orbitRel (Subgroup.zpowers g) D.TotalSpace)
  have hc := continuous_subgroupQuotientProj D.isQuotientCoveringMap (Subgroup.zpowers g)
  have hl := subgroupQuotientProj_locallyInjective D.isQuotientCoveringMap (Subgroup.zpowers g)
  have : T0Space Y := t0Space_of_locallyInjective hc hl
  exact not_subsingleton_singularHomology_intermediateCover D hg1 hg
    (odd_two_mul_add_one (Nat.card X))
    (FiniteT0.singularHomology_subsingleton_of_finite_nhds
      (exists_finite_open_of_locallyInjective hl) ℤ
      ((FiniteT0.noSpecializationChain_card X).of_locallyInjective hc hl)
      ((Nat.le_mul_of_pos_left _ two_pos).trans (Nat.le_succ _)))

/-- Elements of finite order in the fundamental group of a path-connected aspherical finite
T₀ space are trivial. -/
theorem eq_one_of_isOfFinOrder_of_pathConnected {X : Type u} [TopologicalSpace X] [Finite X]
    [T0Space X] [PathConnectedSpace X] [AsphericalSpace X] {b : X} {g : FundamentalGroup X b}
    (hg : IsOfFinOrder g) : g = 1 := by
  obtain ⟨Z, _, ⟨e⟩⟩ := exists_homeomorph_small X
  let : Finite Z := Finite.of_equiv X e.toEquiv
  let : T0Space Z := e.t0Space
  let : PathConnectedSpace Z := e.surjective.pathConnectedSpace e.continuous
  let : AsphericalSpace Z := asphericalSpace_of_homeomorph e
  let φ := Homeomorph.fundamentalGroupMulEquiv e b
  apply φ.injective
  rw [map_one]
  exact eq_one_of_isOfFinOrder_small (φ.toMonoidHom.isOfFinOrder hg)

/-- **Hatcher, Proposition 2.45, for finite spaces.** Elements of finite order in the
fundamental groups of an aspherical finite T₀ space are trivial. -/
theorem eq_one_of_isOfFinOrder {X : Type u} [TopologicalSpace X] [Finite X] [T0Space X]
    [hA : AsphericalSpace X] {x : X} {g : FundamentalGroup X x} (hg : IsOfFinOrder g) :
    g = 1 := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  let P := pathComponent x
  let : PathConnectedSpace P :=
    isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponent (x := x))
  let : AsphericalSpace P := asphericalSpace_of_isClopen (IsClopen.pathComponent x) hA
  let φ := FiniteT0.pathComponentFundamentalGroupEquiv x
  have h1 : φ.symm g = 1 :=
    eq_one_of_isOfFinOrder_of_pathConnected (φ.symm.toMonoidHom.isOfFinOrder hg)
  rw [← φ.apply_symm_apply g, h1, map_one]

/-- An aspherical finite T₀ space has torsion-free fundamental groups. -/
theorem torsionFreeFundamentalGroupSpace_of_aspherical {X : Type u} [TopologicalSpace X]
    [Finite X] [T0Space X] [AsphericalSpace X] : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun _ _ n hn hg ↦ eq_one_of_isOfFinOrder
    (isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, hg⟩)⟩

end TopologyByExample.FinitePoset

end

end _Consolidated_012

-- Source: TopologyByExample.Wip.FiniteT0FullCodeComponents
section _Consolidated_013

/-!
# Homotopy properties over a clopen partition

Let `X` be a topological space covered by finitely many pairwise disjoint clopen sets `U i`.
A map from a connected space into `X` lands in a single `U i`, so the homotopy groups of `X` at a
point of `U i` are those of `U i`, and singular homology of `X` is the direct sum of the homology
of the pieces. Hence:

* asphericity, and the properties that every fundamental group is abelian, finite or
  torsion-free, hold for `X` exactly when they hold for every piece
  (`asphericalSpace_iff_forall_isClopen`, `abelianFundamentalGroupSpace_iff_forall_isClopen`,
  `finiteFundamentalGroupSpace_iff_forall_isClopen`,
  `torsionFreeFundamentalGroupSpace_iff_forall_isClopen`);
* torsion-free homology and trivial first homology hold for `X` exactly when they hold for every
  piece (`torsionFreeHomologySpace_iff_forall_isClopen`,
  `trivialFirstHomologySpace_iff_forall_isClopen`);
* simple connectivity, acyclicity and rational acyclicity require `X` to be path-connected: for a
  nonempty clopen set `U` they hold for `X` exactly when `U` is the whole space and they hold for
  `U` (`simplyConnectedSpace_iff_of_isClopen`, `acyclicSpace_iff_of_isClopen`,
  `rationallyAcyclicSpace_iff_of_isClopen`).

The pieces need not be connected, and empty pieces are allowed. On the empty space the first six
properties hold vacuously (its homology vanishes), while the last three fail, as each asks for a
point.

We also record that every one of these nine properties is invariant under homotopy equivalence
(`finiteFundamentalGroupSpace_iff_of_homotopyEquiv` is the one not already available).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.FiniteT0

variable {X : Type*} [TopologicalSpace X]

/-! ### Maps from connected spaces into clopen sets -/

/-- A map from a preconnected space that meets a clopen set lands in it. -/
theorem mem_of_isClopen_of_preconnected {Y : Type*} [TopologicalSpace Y] [PreconnectedSpace Y]
    {U : Set X} (hU : IsClopen U) {f : Y → X} (hf : Continuous f) {y₀ : Y} (h : f y₀ ∈ U)
    (y : Y) : f y ∈ U :=
  (isPreconnected_range hf).subset_isClopen hU ⟨f y₀, ⟨y₀, rfl⟩, h⟩ ⟨y, rfl⟩

/-- The inclusion of a subset as a continuous map. -/
def subsetIncl (U : Set X) : C(U, X) :=
  ⟨Subtype.val, continuous_subtypeVal⟩

/-! ### Fundamental groups -/

theorem fundamentalGroup_map_subsetIncl_injective {U : Set X} (hU : IsClopen U) (x : U) :
    Function.Injective (FundamentalGroup.map (subsetIncl U) x) := by
  let r := clopenRetraction hU x
  have hr : r (subsetIncl U x) = x := clopenRetraction_apply_subtype hU x x
  apply Function.LeftInverse.injective (g := FundamentalGroup.mapOfEq r hr)
  rintro ⟨p⟩
  refine Quotient.inductionOn p (fun γ ↦ ?_)
  rw [FundamentalGroup.mapOfEq_apply]
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast
    (by apply Path.ext; funext t; exact (clopenRetraction_apply_subtype hU x (γ t)).symm) rfl⟩

theorem fundamentalGroup_map_subsetIncl_surjective {U : Set X} (hU : IsClopen U) (x : U) :
    Function.Surjective (FundamentalGroup.map (subsetIncl U) x) := by
  rintro ⟨p⟩
  refine Quotient.inductionOn p (fun γ ↦ ?_)
  have hmem (t : I) : γ t ∈ U :=
    mem_of_isClopen_of_preconnected hU γ.continuous (y₀ := 0) (by rw [γ.source]; exact x.property) t
  let lifted : Path x x :=
    ⟨⟨fun t ↦ ⟨γ t, hmem t⟩, γ.continuous.subtype_mk _⟩,
      Subtype.ext γ.source, Subtype.ext γ.target⟩
  refine ⟨FundamentalGroup.fromPath ⟦lifted⟧, ?_⟩
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl γ).cast (by ext; rfl) rfl⟩

/-- The fundamental group of a clopen set at one of its points is that of the space. -/
noncomputable def clopenFundamentalGroupEquiv {U : Set X} (hU : IsClopen U) (x : U) :
    FundamentalGroup U x ≃* FundamentalGroup X x :=
  MulEquiv.ofBijective (FundamentalGroup.map (subsetIncl U) x)
    ⟨fundamentalGroup_map_subsetIncl_injective hU x,
      fundamentalGroup_map_subsetIncl_surjective hU x⟩

/-- A property of groups that is invariant under isomorphism holds at every fundamental group of
`X` exactly when it holds at every fundamental group of every piece of a clopen cover. -/
theorem forall_fundamentalGroup_iff_forall_isClopen {ι : Type*} (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i)
    (P : ∀ (G : Type _) [Group G], Prop)
    (hP : ∀ {G H : Type _} [Group G] [Group H], G ≃* H → (P G ↔ P H)) :
    (∀ x : X, P (FundamentalGroup X x)) ↔ ∀ i, ∀ x : U i, P (FundamentalGroup (U i) x) := by
  refine ⟨fun h i x ↦ (hP (clopenFundamentalGroupEquiv (hU i) x)).mpr (h x), fun h x ↦ ?_⟩
  obtain ⟨i, hx⟩ := hcov x
  exact (hP (clopenFundamentalGroupEquiv (hU i) ⟨x, hx⟩)).mp (h i ⟨x, hx⟩)

theorem abelianFundamentalGroupSpace_iff_forall_isClopen {ι : Type*} (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) :
    AbelianFundamentalGroupSpace X ↔ ∀ i, AbelianFundamentalGroupSpace (U i) := by
  have := forall_fundamentalGroup_iff_forall_isClopen U hU hcov
    (fun G _ ↦ ∀ a b : G, a * b = b * a) fun e ↦ by
      refine ⟨fun h a b ↦ e.symm.injective ?_, fun h a b ↦ e.injective ?_⟩ <;>
        simp only [map_mul, h]
  exact ⟨fun h ↦ fun i ↦ ⟨this.mp h.out i⟩, fun h ↦ ⟨this.mpr fun i ↦ (h i).out⟩⟩

theorem finiteFundamentalGroupSpace_iff_forall_isClopen {ι : Type*} (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) :
    FiniteFundamentalGroupSpace X ↔ ∀ i, FiniteFundamentalGroupSpace (U i) := by
  have := forall_fundamentalGroup_iff_forall_isClopen U hU hcov
    (fun G _ ↦ Finite G) fun e ↦ e.toEquiv.finite_iff
  exact ⟨fun h ↦ fun i ↦ ⟨this.mp h.out i⟩, fun h ↦ ⟨this.mpr fun i ↦ (h i).out⟩⟩

theorem torsionFreeFundamentalGroupSpace_iff_forall_isClopen {ι : Type*} (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) :
    TorsionFreeFundamentalGroupSpace X ↔ ∀ i, TorsionFreeFundamentalGroupSpace (U i) := by
  have := forall_fundamentalGroup_iff_forall_isClopen U hU hcov
    (fun G _ ↦ ∀ (g : G) (n : ℕ), n ≠ 0 → g ^ n = 1 → g = 1) fun e ↦ by
      refine ⟨fun h g n hn hg ↦ e.symm.injective ?_, fun h g n hn hg ↦ e.injective ?_⟩
      · rw [map_one]
        exact h _ n hn (by rw [← map_pow, hg, map_one])
      · rw [map_one]
        exact h _ n hn (by rw [← map_pow, hg, map_one])
  exact ⟨fun h ↦ fun i ↦ ⟨this.mp h.out i⟩, fun h ↦ ⟨this.mpr fun i ↦ (h i).out⟩⟩

/-! ### Asphericity -/

theorem asphericalSpace_of_forall_isClopen {ι : Type*} (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) (h : ∀ i, AsphericalSpace (U i)) :
    AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ⟨fun a b ↦ ?_⟩⟩
  obtain ⟨i, hx⟩ := hcov x
  obtain ⟨p, rfl⟩ := Quotient.exists_rep a
  obtain ⟨q, rfl⟩ := Quotient.exists_rep b
  have hb : (fun _ ↦ 0 : I^(Fin n)) ∈ Cube.boundary (Fin n) := ⟨⟨0, by omega⟩, Or.inl rfl⟩
  have hp (t : I^(Fin n)) : p.val t ∈ U i :=
    mem_of_isClopen_of_preconnected (hU i) p.val.continuous (by rw [p.property _ hb]; exact hx) t
  have hq (t : I^(Fin n)) : q.val t ∈ U i :=
    mem_of_isClopen_of_preconnected (hU i) q.val.continuous (by rw [q.property _ hb]; exact hx) t
  let p' : GenLoop (Fin n) (U i) ⟨x, hx⟩ :=
    ⟨⟨fun t ↦ ⟨p.val t, hp t⟩, p.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (p.property t ht)⟩
  let q' : GenLoop (Fin n) (U i) ⟨x, hx⟩ :=
    ⟨⟨fun t ↦ ⟨q.val t, hq t⟩, q.val.continuous.subtype_mk _⟩,
      fun t ht ↦ Subtype.ext (q.property t ht)⟩
  obtain ⟨H⟩ := Quotient.exact
    (((h i).out ⟨x, hx⟩ n hn).elim (Quotient.mk _ p') (Quotient.mk _ q'))
  apply Quotient.sound
  exact ⟨(H.compContinuousMap (subsetIncl (U i))).cast (by ext; rfl) (by ext; rfl)⟩

theorem asphericalSpace_iff_forall_isClopen {ι : Type*} (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) :
    AsphericalSpace X ↔ ∀ i, AsphericalSpace (U i) :=
  ⟨fun h i ↦ asphericalSpace_of_isClopen (hU i) h, asphericalSpace_of_forall_isClopen U hU hcov⟩

/-! ### Homology -/

private def preimageSubtypeHomeomorph {U V : Set X} (h : U ⊆ V) :
    ((↑) ⁻¹' U : Set V) ≃ₜ U where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, h x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _

/-- A property of homology modules that holds for the empty set and passes to a disjoint union
of two open sets holds for every finite union of members of a disjoint open family. (A copy of
the private induction of `Slices.FiniteT0.Aspherical.ComponentHomology`.) -/
private theorem homology_induction_iUnion {ι : Type*}
    (R : Type) [CommRing R] (n : ℕ) (part : ι → Set X) (ho : ∀ i, IsOpen (part i))
    (hd : Pairwise (fun i j ↦ Disjoint (part i) (part j))) (t : Finset ι)
    (P : Set X → Prop)
    (hzero : P ∅)
    (hstep : ∀ {A B W : Set X}, P A → P B →
      Nonempty ((SingularHomology R A n × SingularHomology R B n) ≃ₗ[R]
        SingularHomology R W n) → P W)
    (hpart : ∀ i ∈ t, P (part i)) : P (⋃ i ∈ t, part i) := by
  classical
  induction t using Finset.induction_on with
  | empty => simpa only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty] using hzero
  | @insert i t hi ih =>
    let A : Set X := part i
    let B : Set X := ⋃ j ∈ t, part j
    let W : Set X := ⋃ j ∈ insert i t, part j
    have heq : W = A ∪ B := by simp only [Finset.set_biUnion_insert, W, A, B]
    have ha : A ⊆ W := heq.symm ▸ subset_union_left
    have hb : B ⊆ W := heq.symm ▸ subset_union_right
    have hAB : Disjoint A B := Set.disjoint_left.mpr fun x hx hy ↦ by
      obtain ⟨j, hmem⟩ := mem_iUnion.mp hy
      obtain ⟨hj, hxj⟩ := mem_iUnion.mp hmem
      exact Set.disjoint_left.mp (hd (by rintro rfl; exact hi hj)) hx hxj
    let A' : Set W := (↑) ⁻¹' A
    let B' : Set W := (↑) ⁻¹' B
    have hA' : IsOpen A' := (ho i).preimage continuous_subtypeVal
    have hB' : IsOpen B' := (isOpen_biUnion fun j _ ↦ ho j).preimage continuous_subtypeVal
    have hW : A' ∪ B' = univ := eq_univ_of_forall fun x ↦ by
      change (x : X) ∈ A ∪ B
      rw [← heq]
      exact x.property
    let eA := Homeomorph.singularHomologyEquiv R (preimageSubtypeHomeomorph ha) n
    let eB := Homeomorph.singularHomologyEquiv R (preimageSubtypeHomeomorph hb) n
    exact hstep (hpart i (Finset.mem_insert_self i t))
      (ih fun j hj ↦ hpart j (Finset.mem_insert_of_mem hj))
      ⟨(eA.symm.prodCongr eB.symm).trans
        (singularHomologyOpenSplit R hA' hB' hW (hAB.preimage _) n)⟩

/-- A property of homology modules that holds for the empty set, is transported along linear
equivalences and passes to products holds for `X` when it holds for every piece of a finite
clopen partition. -/
theorem singularHomology_of_forall_isClopen {ι : Type*} [Finite ι] (R : Type) [CommRing R]
    (n : ℕ) (U : ι → Set X) (hU : ∀ i, IsClopen (U i))
    (hd : Pairwise (fun i j ↦ Disjoint (U i) (U j))) (hcov : ∀ x, ∃ i, x ∈ U i)
    (P : ∀ (M : Type _) [AddCommGroup M] [Module R M], Prop)
    (hzero : P (SingularHomology R (∅ : Set X) n))
    (hstep : ∀ {A B W : Set X}, P (SingularHomology R A n) → P (SingularHomology R B n) →
      ((SingularHomology R A n × SingularHomology R B n) ≃ₗ[R] SingularHomology R W n) →
        P (SingularHomology R W n))
    (hequiv : ∀ {W : Set X}, P (SingularHomology R W n) →
      (SingularHomology R W n ≃ₗ[R] SingularHomology R X n) → P (SingularHomology R X n))
    (h : ∀ i, P (SingularHomology R (U i) n)) : P (SingularHomology R X n) := by
  classical
  let : Fintype ι := Fintype.ofFinite ι
  have huv := homology_induction_iUnion R n U (fun i ↦ (hU i).isOpen) hd Finset.univ
    (fun S ↦ P (SingularHomology R S n)) hzero (fun hA hB ⟨e⟩ ↦ hstep hA hB e)
    (fun i _ ↦ h i)
  have hcover : (⋃ i ∈ (Finset.univ : Finset ι), U i) = univ :=
    eq_univ_of_forall fun x ↦ by simpa only [Finset.mem_univ, iUnion_true, mem_iUnion] using hcov x
  rw [hcover] at huv
  exact hequiv huv (Homeomorph.singularHomologyEquiv R (Homeomorph.Set.univ X) n)

/-- Inclusion of a nonempty clopen set is injective on singular homology. -/
theorem singularHomologyMap_subsetIncl_injective (R : Type) [CommRing R] {U : Set X}
    (hU : IsClopen U) (x : U) (n : ℕ) :
    Function.Injective (singularHomologyMap R (subsetIncl U) n) := by
  have hcomp : (clopenRetraction hU x).comp (subsetIncl U) = ContinuousMap.id U :=
    ContinuousMap.ext fun y ↦ clopenRetraction_apply_subtype hU x y
  have he : singularHomologyMap R (subsetIncl U) n ≫
      singularHomologyMap R (clopenRetraction hU x) n = 𝟙 _ := by
    rw [← singularHomologyMap_comp, hcomp, singularHomologyMap_id]
  intro a b hab
  have h := congrArg (singularHomologyMap R (clopenRetraction hU x) n) hab
  change (singularHomologyMap R (subsetIncl U) n ≫
      singularHomologyMap R (clopenRetraction hU x) n) a =
    (singularHomologyMap R (subsetIncl U) n ≫ singularHomologyMap R (clopenRetraction hU x) n) b
    at h
  simpa only [he, ModuleCat.hom_id, LinearMap.id_coe, id_eq] using h

/-- Torsion-freeness of an additive group, in the form used by `TorsionFreeHomologySpace`. -/
def AddTorsionFree' (M : Type*) [AddCommGroup M] : Prop :=
  ∀ (x : M) (k : ℕ), k ≠ 0 → k • x = 0 → x = 0

theorem AddTorsionFree'.of_injective {M N F : Type*} [AddCommGroup M] [AddCommGroup N]
    [FunLike F M N] [AddMonoidHomClass F M N] (f : F) (hf : Function.Injective f)
    (h : AddTorsionFree' N) : AddTorsionFree' M :=
  fun x k hk hx ↦ hf (by rw [map_zero]; exact h (f x) k hk (by rw [← map_nsmul, hx, map_zero]))

theorem AddTorsionFree'.of_subsingleton {M : Type*} [AddCommGroup M] [Subsingleton M] :
    AddTorsionFree' M :=
  fun _ _ _ _ ↦ Subsingleton.elim _ _

theorem AddTorsionFree'.prod {M N : Type*} [AddCommGroup M] [AddCommGroup N]
    (hM : AddTorsionFree' M) (hN : AddTorsionFree' N) : AddTorsionFree' (M × N) :=
  fun x k hk hx ↦ Prod.ext (hM x.1 k hk (congrArg Prod.fst hx))
    (hN x.2 k hk (congrArg Prod.snd hx))

theorem torsionFreeHomologySpace_iff_addTorsionFree' {Y : Type*} [TopologicalSpace Y] :
    TorsionFreeHomologySpace Y ↔ ∀ n, AddTorsionFree' (SingularHomology ℤ Y n) :=
  ⟨fun h n ↦ h.out n, fun h ↦ ⟨h⟩⟩

theorem torsionFreeHomologySpace_of_isClopen {U : Set X} (hU : IsClopen U)
    (h : TorsionFreeHomologySpace X) : TorsionFreeHomologySpace U := by
  rcases isEmpty_or_nonempty U with hU' | hne
  · exact ⟨fun n ↦ let _ := isEmpty_singularHomology_subsingleton ℤ (X := U) n
      AddTorsionFree'.of_subsingleton⟩
  · obtain ⟨x⟩ := hne
    exact ⟨fun n ↦ AddTorsionFree'.of_injective (singularHomologyMap ℤ (subsetIncl U) n).hom
      (singularHomologyMap_subsetIncl_injective ℤ hU x n) (h.out n)⟩

theorem torsionFreeHomologySpace_iff_forall_isClopen {ι : Type*} [Finite ι] (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hd : Pairwise (fun i j ↦ Disjoint (U i) (U j)))
    (hcov : ∀ x, ∃ i, x ∈ U i) :
    TorsionFreeHomologySpace X ↔ ∀ i, TorsionFreeHomologySpace (U i) := by
  refine ⟨fun h i ↦ torsionFreeHomologySpace_of_isClopen (hU i) h, fun h ↦ ⟨fun n ↦ ?_⟩⟩
  refine singularHomology_of_forall_isClopen ℤ n U hU hd hcov (fun M _ _ ↦ AddTorsionFree' M)
    ?_ (fun hA hB e ↦ ?_) (fun hW e ↦ ?_) fun i ↦ (h i).out n
  · let _ := isEmpty_singularHomology_subsingleton ℤ (X := (∅ : Set X)) n
    exact AddTorsionFree'.of_subsingleton
  · exact AddTorsionFree'.of_injective e.symm e.symm.injective (hA.prod hB)
  · exact AddTorsionFree'.of_injective e.symm e.symm.injective hW

theorem trivialFirstHomologySpace_of_isClopen {U : Set X} (hU : IsClopen U)
    (h : TrivialFirstHomologySpace X) : TrivialFirstHomologySpace U := by
  rcases isEmpty_or_nonempty U with hU' | hne
  · exact ⟨isEmpty_singularHomology_subsingleton ℤ (X := U) 1⟩
  · obtain ⟨x⟩ := hne
    let _ := h.out
    exact ⟨(singularHomologyMap_subsetIncl_injective ℤ hU x 1).subsingleton⟩

theorem trivialFirstHomologySpace_iff_forall_isClopen {ι : Type*} [Finite ι] (U : ι → Set X)
    (hU : ∀ i, IsClopen (U i)) (hd : Pairwise (fun i j ↦ Disjoint (U i) (U j)))
    (hcov : ∀ x, ∃ i, x ∈ U i) :
    TrivialFirstHomologySpace X ↔ ∀ i, TrivialFirstHomologySpace (U i) := by
  refine ⟨fun h i ↦ trivialFirstHomologySpace_of_isClopen (hU i) h, fun h ↦ ⟨?_⟩⟩
  refine singularHomology_of_forall_isClopen ℤ 1 U hU hd hcov (fun M _ _ ↦ Subsingleton M)
    (isEmpty_singularHomology_subsingleton ℤ _) (fun hA hB e ↦ e.surjective.subsingleton)
    (fun hW e ↦ e.surjective.subsingleton) fun i ↦ (h i).out

/-! ### Properties asking for path-connectedness -/

/-- In a preconnected space a nonempty clopen set is everything. -/
theorem eq_univ_of_isClopen [PreconnectedSpace X] {U : Set X} (hU : IsClopen U)
    (hne : U.Nonempty) : U = univ :=
  hU.eq_univ hne

/-- A property that is invariant under homeomorphism and forces preconnectedness holds for `X`
exactly when a given nonempty clopen set is the whole space and the property holds for it. -/
theorem iff_of_isClopen_of_preconnected {U : Set X} (hU : IsClopen U) (hne : U.Nonempty)
    (P : ∀ (Y : Type _) [TopologicalSpace Y], Prop)
    (hconn : ∀ {Y : Type _} [TopologicalSpace Y], P Y → PreconnectedSpace Y)
    (hhomeo : ∀ {Y Z : Type _} [TopologicalSpace Y] [TopologicalSpace Z], (Y ≃ₜ Z) →
      (P Y ↔ P Z)) :
    P X ↔ U = univ ∧ P U := by
  constructor
  · intro h
    have := hconn h
    have hU' := eq_univ_of_isClopen hU hne
    refine ⟨hU', ?_⟩
    subst hU'
    exact (hhomeo (Homeomorph.Set.univ X)).mpr h
  · rintro ⟨rfl, h⟩
    exact (hhomeo (Homeomorph.Set.univ X)).mp h

theorem simplyConnectedSpace_iff_of_isClopen {U : Set X} (hU : IsClopen U) (hne : U.Nonempty) :
    SimplyConnectedSpace X ↔ U = univ ∧ SimplyConnectedSpace U :=
  iff_of_isClopen_of_preconnected hU hne (fun Y _ ↦ SimplyConnectedSpace Y)
    (fun _ ↦ inferInstance) fun e ↦ e.toHomotopyEquiv.simplyConnectedSpace_iff

theorem acyclicSpace_iff_of_isClopen {U : Set X} (hU : IsClopen U) (hne : U.Nonempty) :
    AcyclicSpace X ↔ U = univ ∧ AcyclicSpace U :=
  iff_of_isClopen_of_preconnected hU hne (fun Y _ ↦ AcyclicSpace Y)
    (fun _ ↦ CWComplexes.acyclic_connected) fun e ↦ Homeomorph.acyclicSpace_iff e

theorem rationallyAcyclicSpace_iff_of_isClopen {U : Set X} (hU : IsClopen U)
    (hne : U.Nonempty) : RationallyAcyclicSpace X ↔ U = univ ∧ RationallyAcyclicSpace U :=
  iff_of_isClopen_of_preconnected hU hne (fun Y _ ↦ RationallyAcyclicSpace Y)
    (fun _ ↦ CWComplexes.rationallyAcyclic_connected) fun e ↦
      Homeomorph.rationallyAcyclicSpace_iff e

/-- A space with two disjoint nonempty clopen sets is not preconnected. -/
theorem not_preconnectedSpace_of_isClopen {U V : Set X} (hU : IsClopen U) (hne : U.Nonempty)
    (hV : V.Nonempty) (hd : Disjoint U V) : ¬PreconnectedSpace X := by
  intro _
  obtain ⟨v, hv⟩ := hV
  exact Set.disjoint_left.mp hd (eq_univ_of_isClopen hU hne ▸ mem_univ v) hv

/-! ### Invariance under homotopy equivalence -/

theorem finiteFundamentalGroupSpace_of_homotopyEquiv {Y Z : Type*} [TopologicalSpace Y]
    [TopologicalSpace Z] (e : ContinuousMap.HomotopyEquiv Y Z) [h : FiniteFundamentalGroupSpace Z] :
    FiniteFundamentalGroupSpace Y :=
  ⟨fun y ↦ let _ := h.out (e y)
    Finite.of_injective _ (CWComplexes.homotopyEquivFundamentalGroupMulEquiv e y).injective⟩

theorem finiteFundamentalGroupSpace_iff_of_homotopyEquiv {Y Z : Type*} [TopologicalSpace Y]
    [TopologicalSpace Z] (e : ContinuousMap.HomotopyEquiv Y Z) :
    FiniteFundamentalGroupSpace Y ↔ FiniteFundamentalGroupSpace Z :=
  ⟨fun _ ↦ finiteFundamentalGroupSpace_of_homotopyEquiv e.symm,
    fun _ ↦ finiteFundamentalGroupSpace_of_homotopyEquiv e⟩

end TopologyByExample.FiniteT0

end

end _Consolidated_013

-- Source: TopologyByExample.Wip.FiniteT0FullCode
section _Consolidated_014

/-!
# Witnesses for the full 32-coordinate finite T₀ rows

This is the 32-coordinate twin of `Slices.FiniteT0.WitnessCode`. A row of the 32 values of
`TopologyByExample.FinitePoset.Property` (in the order of its constructors, `coordinate`) is
*realised* when some finite T₀ space has exactly these values (`realisedRows`). A row is encoded
by a natural number below `2 ^ 32` whose bit `i` is the value of coordinate `i` (`wordRow32`).
Bits `0`–`21` are those of the 23-coordinate words; the Euler characteristic, bit `22` of a
23-coordinate word, is bit `31` here, and bits `22`–`30` are the nine homotopy coordinates.

## The homotopy coordinates of a code

The nine homotopy coordinates (simply connected, aspherical, abelian / finite / torsion-free
fundamental group, acyclic, rationally acyclic, torsion-free homology, trivial first homology)
are certified through a partition of the points of a code into clopen pieces (`Piece`). Each piece
carries

* a bit mask of its points, checked nonempty and clopen (closed upwards and downwards);
* a dismantling of the piece onto a subset `core` (beat-point removals, a homotopy equivalence);
* a code `code` matched with the core by an order isomorphism (`Code.embedCheck`), so that the
  piece is homotopy equivalent to the space of `code`;
* a `ComponentHomotopyData` for `code`: the nine values with proofs.

The values of the whole space follow (`Piece.combine`, `Code.agrees_of_piecesOK`): six of the
coordinates hold exactly when they hold on every piece, and simple connectivity, acyclicity and
rational acyclicity hold exactly when there is a single piece and they hold on it.

`Code.realisesWord32_of` then combines the cheap tests of `Slices.FiniteT0.Decide`, five map
coordinates, the computed Euler number and these homotopy values into the realisation of a word.
`Code.realisesWord32_of_realisesWord` instead reuses a 23-coordinate certificate. The Lefschetz
theorem gives the fixed-point property of rationally acyclic spaces
(`Code.fixedPointProperty_of_agrees`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

namespace TopologyByExample.FinitePoset

open Set Topology

/-! ### Rows and words -/

/-- The 32 coordinates, in the order of the constructors of `Property`. -/
def coordinate : Fin 32 → Property :=
  ![.discrete, .indiscrete, .empty, .sizeOne, .almostDiscrete, .uniquelyHomogeneous, .rigid,
    .abelianHomeomorphismGroup, .normal, .completelyNormal, .semiregular,
    .extremallyDisconnected, .dimAtMostOne, .connected, .hereditarilyConnected, .hyperconnected,
    .ultraconnected, .biconnected, .hasDispersionPoint, .fixedPointProperty,
    .homeomorphismFixedPointProperty, .hSpace, .simplyConnected, .aspherical,
    .abelianFundamentalGroup, .finiteFundamentalGroup, .torsionFreeFundamentalGroup, .acyclic,
    .rationallyAcyclic, .torsionFreeHomology, .trivialFirstHomology, .eulerCharacteristicZero]

/-- The rows of the 32 values realised by finite T₀ spaces. -/
def realisedRows : Set (Slices.Row 32) :=
  {r | ∃ (X : Type) (_ : TopologicalSpace X), Finite X ∧ T0Space X ∧
    ∀ i, (coordinate i).holds X ↔ r i = true}

/-- The row encoded by `w`: coordinate `i` has the value of bit `i`. -/
def wordRow32 (w : ℕ) : Slices.Row 32 := fun i ↦ w.testBit i

/-- Every word of the list encodes a realised row. -/
def AllRealised32 (l : List ℕ) : Prop := ∀ w ∈ l, wordRow32 w ∈ realisedRows

theorem AllRealised32.nil : AllRealised32 [] := by simp only [AllRealised32, List.not_mem_nil,
    IsEmpty.forall_iff, implies_true]

theorem AllRealised32.cons {w : ℕ} {l : List ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hl : AllRealised32 l) : AllRealised32 (w :: l) :=
  List.forall_mem_cons.mpr ⟨hw, hl⟩

theorem AllRealised32.append {l l' : List ℕ} (hl : AllRealised32 l) (hl' : AllRealised32 l') :
    AllRealised32 (l ++ l') :=
  List.forall_mem_append.mpr ⟨hl, hl'⟩

/-- **Lower bound.** A duplicate-free list of realised words below `2 ^ 32` gives as many
realised rows. -/
theorem le_ncard_of_allRealised32 {l : List ℕ} (hl : AllRealised32 l) (hnd : l.Nodup)
    (hlt : ∀ w ∈ l, w < 2 ^ 32) : l.length ≤ realisedRows.ncard := by
  have hmem (i : Fin l.length) : l.getD i 0 ∈ l := by
    rw [List.getD_eq_getElem _ _ i.isLt]
    exact List.getElem_mem _
  refine Slices.Sparse.le_ncard_of_witnesses _ (fun i ↦ wordRow32 (l.getD i 0))
    (Slices.Sparse.bitRows_injective (fun i : Fin l.length ↦ l.getD i 0)
      (fun i ↦ hlt _ (hmem i)) fun i j hij ↦ ?_) fun i ↦ hl _ (hmem i)
  simp only [List.getD_eq_getElem _ _ i.isLt, List.getD_eq_getElem _ _ j.isLt] at hij
  exact Fin.ext ((List.Nodup.getElem_inj_iff hnd).mp hij)

/-! ### The nine homotopy coordinates -/

/-- Truth values for the nine homotopy coordinates. -/
structure HomotopyValues where
  /-- Simply connected. -/
  simplyConnected : Bool
  /-- Aspherical. -/
  aspherical : Bool
  /-- Abelian fundamental groups. -/
  abelianFundamentalGroup : Bool
  /-- Finite fundamental groups. -/
  finiteFundamentalGroup : Bool
  /-- Torsion-free fundamental groups. -/
  torsionFreeFundamentalGroup : Bool
  /-- Acyclic. -/
  acyclic : Bool
  /-- Rationally acyclic. -/
  rationallyAcyclic : Bool
  /-- Torsion-free integral homology. -/
  torsionFreeHomology : Bool
  /-- Trivial first integral homology. -/
  trivialFirstHomology : Bool

/-- The values agree with the nine homotopy coordinates of `Y`. -/
structure HomotopyValues.Agrees (v : HomotopyValues) (Y : Type*) [TopologicalSpace Y] :
    Prop where
  simplyConnected : SimplyConnectedSpace Y ↔ v.simplyConnected = true
  aspherical : AsphericalSpace Y ↔ v.aspherical = true
  abelianFundamentalGroup : AbelianFundamentalGroupSpace Y ↔ v.abelianFundamentalGroup = true
  finiteFundamentalGroup : FiniteFundamentalGroupSpace Y ↔ v.finiteFundamentalGroup = true
  torsionFreeFundamentalGroup :
    TorsionFreeFundamentalGroupSpace Y ↔ v.torsionFreeFundamentalGroup = true
  acyclic : AcyclicSpace Y ↔ v.acyclic = true
  rationallyAcyclic : RationallyAcyclicSpace Y ↔ v.rationallyAcyclic = true
  torsionFreeHomology : TorsionFreeHomologySpace Y ↔ v.torsionFreeHomology = true
  trivialFirstHomology : TrivialFirstHomologySpace Y ↔ v.trivialFirstHomology = true

/-- **Transfer along a homotopy equivalence.** All nine homotopy coordinates are homotopy
invariants. -/
theorem HomotopyValues.Agrees.of_homotopyEquiv {v : HomotopyValues} {Y Z : Type u}
    [TopologicalSpace Y] [TopologicalSpace Z] (h : v.Agrees Z)
    (e : ContinuousMap.HomotopyEquiv Y Z) : v.Agrees Y where
  simplyConnected := e.simplyConnectedSpace_iff.trans h.simplyConnected
  aspherical := (CWComplexes.asphericalSpace_iff_of_homotopyEquiv e).trans h.aspherical
  abelianFundamentalGroup :=
    (CWComplexes.abelianFundamentalGroupSpace_iff_of_homotopyEquiv e).trans
      h.abelianFundamentalGroup
  finiteFundamentalGroup :=
    (FiniteT0.finiteFundamentalGroupSpace_iff_of_homotopyEquiv e).trans h.finiteFundamentalGroup
  torsionFreeFundamentalGroup :=
    (CWComplexes.torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv e).trans
      h.torsionFreeFundamentalGroup
  acyclic := (CWComplexes.acyclicSpace_iff_of_homotopyEquiv e).trans h.acyclic
  rationallyAcyclic :=
    (CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv e).trans h.rationallyAcyclic
  torsionFreeHomology :=
    (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv e).trans h.torsionFreeHomology
  trivialFirstHomology :=
    (CWComplexes.trivialFirstHomologySpace_iff_of_homotopyEquiv e).trans h.trivialFirstHomology

/-- Transfer along a homeomorphism. -/
theorem HomotopyValues.Agrees.of_homeomorph {v : HomotopyValues} {Y Z : Type u}
    [TopologicalSpace Y] [TopologicalSpace Z] (h : v.Agrees Z) (e : Y ≃ₜ Z) : v.Agrees Y :=
  h.of_homotopyEquiv e.toHomotopyEquiv

/-- The values of a contractible space: every coordinate holds. -/
def HomotopyValues.contractible : HomotopyValues :=
  ⟨true, true, true, true, true, true, true, true, true⟩

theorem HomotopyValues.agrees_contractible (Y : Type*) [TopologicalSpace Y]
    [ContractibleSpace Y] : HomotopyValues.contractible.Agrees Y := by
  have hac : AcyclicSpace Y := CWComplexes.contractible_acyclic
  exact
    { simplyConnected := iff_of_true inferInstance rfl
      aspherical := iff_of_true CWComplexes.contractible_aspherical rfl
      abelianFundamentalGroup :=
        iff_of_true CWComplexes.simplyConnected_abelianFundamentalGroup rfl
      finiteFundamentalGroup := iff_of_true CWComplexes.simplyConnected_finiteFundamentalGroup rfl
      torsionFreeFundamentalGroup :=
        iff_of_true CWComplexes.simplyConnected_torsionFreeFundamentalGroup rfl
      acyclic := iff_of_true hac rfl
      rationallyAcyclic := iff_of_true CWComplexes.contractible_rationallyAcyclic rfl
      torsionFreeHomology := iff_of_true CWComplexes.acyclic_torsionFreeHomology rfl
      trivialFirstHomology := iff_of_true CWComplexes.acyclic_trivialFirstHomology rfl }

/-- Whether the nine values agree with bits `22`–`30` of the word `w`. -/
def HomotopyValues.matchesWord (v : HomotopyValues) (w : ℕ) : Bool :=
  v.simplyConnected == bit w 22 && v.aspherical == bit w 23 &&
    v.abelianFundamentalGroup == bit w 24 && v.finiteFundamentalGroup == bit w 25 &&
    v.torsionFreeFundamentalGroup == bit w 26 && v.acyclic == bit w 27 &&
    v.rationallyAcyclic == bit w 28 && v.torsionFreeHomology == bit w 29 &&
    v.trivialFirstHomology == bit w 30

/-- **Homotopy data of a component.** The nine homotopy values of the space of a code, with
proofs. Later certificates (homology computations, presentations of the fundamental group,
asphericity results) produce values of this type. -/
structure ComponentHomotopyData (k : Code) where
  /-- The nine values. -/
  values : HomotopyValues
  /-- They are the values of the space of `k`. -/
  agrees : values.Agrees k.Space

/-- The homotopy data of a code whose space is contractible. -/
def ComponentHomotopyData.ofContractible (k : Code) [ContractibleSpace k.Space] :
    ComponentHomotopyData k :=
  ⟨.contractible, HomotopyValues.agrees_contractible _⟩

/-- The one-point code. -/
def pointCode : Code := ⟨[1], by decide +kernel⟩

instance : Subsingleton pointCode.Space :=
  ⟨fun x y ↦ Code.Space.ext (by have := x.lt; have := y.lt; simp_all [pointCode, Code.n])⟩

instance : Nonempty pointCode.Space := ⟨⟨0, by decide⟩⟩

instance : ContractibleSpace pointCode.Space := CWComplexes.nonempty_subsingleton_contractible

/-- The homotopy data of the one-point code. -/
def pointData : ComponentHomotopyData pointCode := .ofContractible pointCode

/-! ### Pieces -/

/-- An order isomorphism between spaces with the topology of upper sets is a homeomorphism. -/
def homeomorphOfOrderEquiv {α β : Type*} [Preorder α] [Preorder β] [TopologicalSpace α]
    [Topology.IsUpperSet α] [TopologicalSpace β] [Topology.IsUpperSet β] (e : α ≃ β)
    (he : ∀ a b, e a ≤ e b ↔ a ≤ b) : α ≃ₜ β where
  toEquiv := e
  continuous_toFun := Topology.IsUpperSet.monotone_iff_continuous.mp fun a b h ↦ (he a b).mpr h
  continuous_invFun := (Topology.IsUpperSet.monotone_iff_continuous (f := e.symm)).mp
    fun a b h ↦ by
      rw [← he, e.apply_symm_apply, e.apply_symm_apply]
      exact h

/-- A finite set as a subspace, seen through the set it coerces to. -/
def finsetCoeHomeomorph {α : Type*} [TopologicalSpace α] (s : Finset α) :
    (↑s : Set α) ≃ₜ s where
  toFun x := ⟨x.val, x.property⟩
  invFun x := ⟨x.val, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_subtypeVal.subtype_mk _
  continuous_invFun := continuous_subtypeVal.subtype_mk _

/-- A clopen piece of the points of a code, certified homotopy equivalent to the space of the
code `code` through a dismantling onto `core` and an embedding of `code` onto `core`. -/
structure Piece where
  /-- The labels of the points of the piece. -/
  mask : ℕ
  /-- Beat-point removals dismantling the piece onto the core. -/
  steps : List (ℕ × ℕ)
  /-- The labels of the points of the core. -/
  core : ℕ
  /-- A code isomorphic to the core. -/
  code : Code
  /-- The point `i` of `code` is the point `emb[i]` of the core. -/
  emb : List ℕ
  /-- The homotopy coordinates of `code`. -/
  data : ComponentHomotopyData code

namespace Piece

/-- The values of a piece. -/
abbrev values (p : Piece) : HomotopyValues := p.data.values

/-- A value of the unique piece, and `false` unless there is exactly one piece. -/
def single (f : HomotopyValues → Bool) : List Piece → Bool
  | [p] => f p.values
  | _ => false

/-- Whether a value holds on every piece. -/
def every (f : HomotopyValues → Bool) (ps : List Piece) : Bool :=
  ps.all fun p ↦ f p.values

/-- The values of a space partitioned into the given pieces. -/
def combine (ps : List Piece) : HomotopyValues where
  simplyConnected := single (·.simplyConnected) ps
  aspherical := every (·.aspherical) ps
  abelianFundamentalGroup := every (·.abelianFundamentalGroup) ps
  finiteFundamentalGroup := every (·.finiteFundamentalGroup) ps
  torsionFreeFundamentalGroup := every (·.torsionFreeFundamentalGroup) ps
  acyclic := single (·.acyclic) ps
  rationallyAcyclic := single (·.rationallyAcyclic) ps
  torsionFreeHomology := every (·.torsionFreeHomology) ps
  trivialFirstHomology := every (·.trivialFirstHomology) ps

theorem every_eq_true {f : HomotopyValues → Bool} {ps : List Piece} :
    every f ps = true ↔ ∀ i : Fin ps.length, f ps[i].values = true := by
  rw [every, List.all_eq_true]
  constructor
  · exact fun h i ↦ h _ (List.getElem_mem _)
  · intro h p hp
    obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hp
    exact h ⟨i, hi⟩

end Piece

namespace Code

variable (c : Code)

/-- Whether the mask `m` is closed upwards and downwards, the masks `ups` being the up masks. -/
def clopenMask (ups : List ℕ) (m : ℕ) : Bool :=
  allIdx (fun x r ↦ !bit m x || (subMask r m && subMask (ups.getD x 0) m)) c.rows 0

/-- Whether the masks are pairwise disjoint and cover the points of `c`. -/
def partitionCheck (masks : List ℕ) : Bool :=
  Nat.beq (orIdx (fun _ m ↦ m) masks 0) (2 ^ c.n - 1) &&
    allIdx (fun i a ↦ allIdx (fun j b ↦ Nat.beq i j || Nat.beq (Nat.land a b) 0) masks 0)
      masks 0

/-- Whether the piece is nonempty and clopen, dismantles onto its core, and its code matches the
core. -/
def pieceCheck (ups : List ℕ) (p : Piece) : Bool :=
  !Nat.beq p.mask 0 && c.clopenMask ups p.mask && c.checkDismantle ups p.mask p.steps p.core &&
    c.embedCheck p.code p.emb p.core

/-- Whether the pieces form a certified partition of the points of `c`. -/
def piecesOK (ups : List ℕ) (ps : List Piece) : Bool :=
  c.upsOK ups && c.partitionCheck (ps.map Piece.mask) && ps.all (c.pieceCheck ups)

variable {c}

theorem isClopen_of_clopenMask {ups : List ℕ} (hups : c.upsOK ups = true) {m : ℕ}
    (h : c.clopenMask ups m = true) : IsClopen (↑(c.maskSet m) : Set c.Space) := by
  have hx := (allIdx_points (P := fun x : c.Space ↦ m.testBit x.val = true →
      (∀ j, (c.row x.val).testBit j = true → m.testBit j = true) ∧
      ∀ j, (ups.getD x.val 0).testBit j = true → m.testBit j = true) fun x ↦ by
    simp only [bit_eq_testBit, Bool.or_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true,
      Bool.and_eq_true, subMask_eq_true]
    cases m.testBit x.val <;> simp).mp h
  constructor
  · rw [← isOpen_compl_iff, Topology.IsUpperSet.isOpen_iff_isUpperSet]
    intro a b hab hb ha
    apply hb
    simp only [Finset.mem_coe, mem_maskSet] at ha ⊢
    exact (hx b ha).1 a.val hab
  · rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
    intro a b hab ha
    simp only [Finset.mem_coe, mem_maskSet] at ha ⊢
    exact (hx a ha).2 b.val ((testBit_getD_of_upsOK hups a).mpr ⟨b.lt, hab⟩)

/-- The facts a checked partition provides. -/
theorem partition_of_partitionCheck {masks : List ℕ} (h : c.partitionCheck masks = true) :
    (∀ x : c.Space, ∃ i, ∃ hi : i < masks.length, masks[i].testBit x.val = true) ∧
    (∀ i (hi : i < masks.length) j, masks[i].testBit j = true → j < c.n) ∧
    ∀ i j (hi : i < masks.length) (hj : j < masks.length), i ≠ j → ∀ k,
      masks[i].testBit k = true → masks[j].testBit k = false := by
  simp only [partitionCheck, Bool.and_eq_true, Nat.beq_eq] at h
  obtain ⟨hor, hdis⟩ := h
  have hbit (j : ℕ) : (∃ i, ∃ hi : i < masks.length, masks[i].testBit j = true) ↔ j < c.n := by
    have := testBit_orIdx (f := fun _ m ↦ m) (l := masks) (k := 0) (j := j)
    rw [hor, Nat.testBit_two_pow_sub_one, decide_eq_true_eq] at this
    exact this.symm
  refine ⟨fun x ↦ (hbit x.val).mpr x.lt, fun i hi j hj ↦ (hbit j).mp ⟨i, hi, hj⟩,
    fun i j hi hj hij k hk ↦ ?_⟩
  · have := allIdx_eq_true.mp (allIdx_eq_true.mp hdis i hi) j hj
    simp only [Nat.zero_add, Bool.or_eq_true, Nat.beq_eq] at this
    rcases this with h | h
    · exact absurd h hij
    · have := congrArg (fun m ↦ m.testBit k) h
      change (masks[i] &&& masks[j]).testBit k = (0 : ℕ).testBit k at this
      rw [Nat.testBit_land, hk, Nat.zero_testBit, Bool.true_and] at this
      exact this

/-- A checked piece is homotopy equivalent to the space of its code. -/
theorem nonempty_homotopyEquiv_of_pieceCheck {ups : List ℕ} (hups : c.upsOK ups = true)
    {p : Piece} (hd : c.checkDismantle ups p.mask p.steps p.core = true)
    (he : c.embedCheck p.code p.emb p.core = true) :
    Nonempty (ContinuousMap.HomotopyEquiv (↑(c.maskSet p.mask) : Set c.Space) p.code.Space) := by
  have hdis := dismantles_of_checkDismantle hups p.steps p.mask p.core hd
  obtain ⟨e, he⟩ := exists_equiv_of_embedCheck he
  exact ⟨(finsetCoeHomeomorph _).toHomotopyEquiv.trans
    (hdis.homotopyEquiv.trans (homeomorphOfOrderEquiv e he).symm.toHomotopyEquiv)⟩

private theorem global_iff {X : Type*} [TopologicalSpace X] {ps : List Piece}
    (U : Fin ps.length → Set X) (hU : ∀ i, IsClopen (U i)) (hne : ∀ i, (U i).Nonempty)
    (hd : Pairwise fun i j ↦ Disjoint (U i) (U j)) (hcov : ∀ x, ∃ i, x ∈ U i)
    {PX : Prop} {PU : Set X → Prop} (f : HomotopyValues → Bool)
    (hiff : ∀ {V : Set X}, IsClopen V → V.Nonempty → (PX ↔ V = univ ∧ PU V))
    (hconn : PX → PreconnectedSpace X) (hnon : PX → Nonempty X)
    (hfield : ∀ i, PU (U i) ↔ f ps[i].values = true) :
    PX ↔ Piece.single f ps = true := by
  match ps, U, hU, hne, hd, hcov, hfield with
  | [], U, _, _, _, hcov, _ =>
    simp only [Piece.single, Bool.false_eq_true, iff_false]
    intro h
    obtain ⟨x⟩ := hnon h
    exact (hcov x).choose.elim0
  | [p], U, hU, hne, _, hcov, hfield =>
    let i₀ : Fin [p].length := ⟨0, by simp⟩
    have huniv : U i₀ = univ := eq_univ_of_forall fun x ↦ by
      obtain ⟨i, hi⟩ := hcov x
      have : i = i₀ := Fin.ext (by
        have := i.isLt
        simp only [List.length_singleton, Nat.lt_one_iff] at this
        exact this)
      rwa [this] at hi
    rw [hiff (hU i₀) (hne i₀)]
    exact ⟨fun h ↦ (hfield i₀).mp h.2, fun h ↦ ⟨huniv, (hfield i₀).mpr h⟩⟩
  | p :: q :: l, U, hU, hne, hd, _, _ =>
    simp only [Piece.single, Bool.false_eq_true, iff_false]
    intro h
    have := hconn h
    exact FiniteT0.not_preconnectedSpace_of_isClopen (hU ⟨0, by simp⟩) (hne ⟨0, by simp⟩)
      (hne ⟨1, by simp⟩) (hd (Fin.ne_of_val_ne zero_ne_one)) this

/-- **The homotopy values of a partitioned code.** -/
theorem agrees_of_piecesOK {ups : List ℕ} {ps : List Piece} (h : c.piecesOK ups ps = true) :
    (Piece.combine ps).Agrees c.Space := by
  simp only [piecesOK, Bool.and_eq_true, List.all_eq_true] at h
  obtain ⟨⟨hups, hpart⟩, hpieces⟩ := h
  obtain ⟨hcov, hlt, hdis⟩ := partition_of_partitionCheck hpart
  simp only [List.length_map, List.getElem_map] at hcov hlt hdis
  let U : Fin ps.length → Set c.Space := fun i ↦ ↑(c.maskSet ps[i].mask)
  have hcheck (i : Fin ps.length) := hpieces ps[i] (List.getElem_mem _)
  simp only [pieceCheck, Bool.and_eq_true, Bool.not_eq_eq_eq_not, Bool.not_true] at hcheck
  have hU (i : Fin ps.length) : IsClopen (U i) :=
    isClopen_of_clopenMask hups (hcheck i).1.1.2
  have hne (i : Fin ps.length) : (U i).Nonempty := by
    have h0 := (hcheck i).1.1.1
    obtain ⟨j, hj⟩ := Nat.exists_testBit_of_ne_zero (Nat.ne_of_beq_eq_false h0)
    exact ⟨⟨j, hlt i i.isLt j hj⟩, by simpa [U] using hj⟩
  have hd : Pairwise fun i j ↦ Disjoint (U i) (U j) := fun i j hij ↦
    Set.disjoint_left.mpr fun x hi hj ↦ by
      simp only [U, Finset.mem_coe, mem_maskSet, Fin.getElem_fin] at hi hj
      rw [hdis i j i.isLt j.isLt (Fin.val_ne_of_ne hij) x.val hi] at hj
      exact Bool.false_ne_true hj
  have hcov' (x : c.Space) : ∃ i, x ∈ U i := by
    obtain ⟨i, hi, h⟩ := hcov x
    exact ⟨⟨i, hi⟩, by simpa only [Fin.getElem_fin, SetLike.mem_coe, mem_maskSet, U] using h⟩
  have hag (i : Fin ps.length) : ps[i].values.Agrees (U i) := by
    obtain ⟨e⟩ := nonempty_homotopyEquiv_of_pieceCheck hups (hcheck i).1.2 (hcheck i).2
    exact ps[i].data.agrees.of_homotopyEquiv e
  refine
    { simplyConnected := global_iff U hU hne hd hcov' _
        (FiniteT0.simplyConnectedSpace_iff_of_isClopen) (fun _ ↦ inferInstance)
        (fun _ ↦ inferInstance) fun i ↦ (hag i).simplyConnected
      aspherical := (FiniteT0.asphericalSpace_iff_forall_isClopen U hU hcov').trans <|
        (forall_congr' fun i ↦ (hag i).aspherical).trans Piece.every_eq_true.symm
      abelianFundamentalGroup :=
        (FiniteT0.abelianFundamentalGroupSpace_iff_forall_isClopen U hU hcov').trans <|
          (forall_congr' fun i ↦ (hag i).abelianFundamentalGroup).trans
            Piece.every_eq_true.symm
      finiteFundamentalGroup :=
        (FiniteT0.finiteFundamentalGroupSpace_iff_forall_isClopen U hU hcov').trans <|
          (forall_congr' fun i ↦ (hag i).finiteFundamentalGroup).trans Piece.every_eq_true.symm
      torsionFreeFundamentalGroup :=
        (FiniteT0.torsionFreeFundamentalGroupSpace_iff_forall_isClopen U hU hcov').trans <|
          (forall_congr' fun i ↦ (hag i).torsionFreeFundamentalGroup).trans
            Piece.every_eq_true.symm
      acyclic := global_iff U hU hne hd hcov' _ (FiniteT0.acyclicSpace_iff_of_isClopen)
        (fun _ ↦ CWComplexes.acyclic_connected) (fun h ↦ h.pathConnected.nonempty)
        fun i ↦ (hag i).acyclic
      rationallyAcyclic := global_iff U hU hne hd hcov' _
        (FiniteT0.rationallyAcyclicSpace_iff_of_isClopen)
        (fun _ ↦ CWComplexes.rationallyAcyclic_connected) (fun h ↦ h.pathConnected.nonempty)
        fun i ↦ (hag i).rationallyAcyclic
      torsionFreeHomology :=
        (FiniteT0.torsionFreeHomologySpace_iff_forall_isClopen U hU hd hcov').trans <|
          (forall_congr' fun i ↦ (hag i).torsionFreeHomology).trans Piece.every_eq_true.symm
      trivialFirstHomology :=
        (FiniteT0.trivialFirstHomologySpace_iff_forall_isClopen U hU hd hcov').trans <|
          (forall_congr' fun i ↦ (hag i).trivialFirstHomology).trans Piece.every_eq_true.symm }

/-! ### Realisation of a word -/

/-- The space of the code `c` realises the row encoded by `w`. -/
def RealisesWord32 (c : Code) (w : ℕ) : Prop :=
  ∀ i : Fin 32, (coordinate i).holds c.Space ↔ w.testBit i = true

theorem RealisesWord32.mem {c : Code} {w : ℕ} (h : c.RealisesWord32 w) :
    wordRow32 w ∈ realisedRows :=
  ⟨c.Space, inferInstance, inferInstance, inferInstance, h⟩

private theorem cheap_case {p : Property} {b : Bool} {w j : ℕ}
    (hp : c.cheapCheck p = some b) (hb : b = bit w j) : p.holds c.Space ↔ w.testBit j = true := by
  rw [holds_iff_of_cheapCheck hp, hb, bit_eq_testBit]

/-- A proposition agreeing with a Boolean agrees with a bit equal to it. -/
theorem iff_bit_of_eq {P : Prop} {b : Bool} {w j : ℕ} (h : P ↔ b = true) (hb : b = bit w j) :
    P ↔ w.testBit j = true := by
  rw [h, hb, bit_eq_testBit]

/-- **Realisation from the cheap tests, five map coordinates, the Euler number and the homotopy
values.** -/
theorem realisesWord32_of (w : ℕ) (hcheap : c.cheapAgrees w = true)
    (hrigid : RigidSpace c.Space ↔ w.testBit 6 = true)
    (habel : AbelianHomeomorphismGroup c.Space ↔ w.testBit 7 = true)
    (hfpp : FixedPointProperty c.Space ↔ w.testBit 19 = true)
    (hhfpp : HomeomorphismFixedPointProperty c.Space ↔ w.testBit 20 = true)
    (hh : AdmitsHSpaceStructure c.Space ↔ w.testBit 21 = true)
    (heuler : (c.euler == 0) = bit w 31) {v : HomotopyValues} (hv : v.Agrees c.Space)
    (hw : v.matchesWord w = true) : c.RealisesWord32 w := by
  simp only [cheapAgrees, Bool.and_eq_true, beq_iff_eq] at hcheap
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨⟨h0, h1⟩, h2⟩, h3⟩, h4⟩, h5⟩, h8⟩, h9⟩, h10⟩, h11⟩, h12⟩, h13⟩, h14⟩,
    h15⟩, h16⟩, h17⟩, h18⟩ := hcheap
  simp only [HomotopyValues.matchesWord, Bool.and_eq_true, beq_iff_eq] at hw
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨h22, h23⟩, h24⟩, h25⟩, h26⟩, h27⟩, h28⟩, h29⟩, h30⟩ := hw
  intro i
  fin_cases i
  exacts [cheap_case (p := .discrete) rfl h0, cheap_case (p := .indiscrete) rfl h1,
    cheap_case (p := .empty) rfl h2, cheap_case (p := .sizeOne) rfl h3,
    cheap_case (p := .almostDiscrete) rfl h4, cheap_case (p := .uniquelyHomogeneous) rfl h5,
    hrigid, habel, cheap_case (p := .normal) rfl h8, cheap_case (p := .completelyNormal) rfl h9,
    cheap_case (p := .semiregular) rfl h10, cheap_case (p := .extremallyDisconnected) rfl h11,
    cheap_case (p := .dimAtMostOne) rfl h12, cheap_case (p := .connected) rfl h13,
    cheap_case (p := .hereditarilyConnected) rfl h14, cheap_case (p := .hyperconnected) rfl h15,
    cheap_case (p := .ultraconnected) rfl h16, cheap_case (p := .biconnected) rfl h17,
    cheap_case (p := .hasDispersionPoint) rfl h18, hfpp, hhfpp, hh,
    iff_bit_of_eq hv.simplyConnected h22, iff_bit_of_eq hv.aspherical h23,
    iff_bit_of_eq hv.abelianFundamentalGroup h24, iff_bit_of_eq hv.finiteFundamentalGroup h25,
    iff_bit_of_eq hv.torsionFreeFundamentalGroup h26, iff_bit_of_eq hv.acyclic h27,
    iff_bit_of_eq hv.rationallyAcyclic h28, iff_bit_of_eq hv.torsionFreeHomology h29,
    iff_bit_of_eq hv.trivialFirstHomology h30,
    (c.eulerCharacteristicZeroSpace_iff).trans (by
      rw [← bit_eq_testBit, ← heuler, beq_iff_eq])]

/-- **Realisation from a partition into pieces.** The homotopy values are those of
`Piece.combine ps`. -/
theorem realisesWord32_of_pieces (w : ℕ) (hcheap : c.cheapAgrees w = true)
    (hrigid : RigidSpace c.Space ↔ w.testBit 6 = true)
    (habel : AbelianHomeomorphismGroup c.Space ↔ w.testBit 7 = true)
    (hfpp : FixedPointProperty c.Space ↔ w.testBit 19 = true)
    (hhfpp : HomeomorphismFixedPointProperty c.Space ↔ w.testBit 20 = true)
    (hh : AdmitsHSpaceStructure c.Space ↔ w.testBit 21 = true)
    (heuler : (c.euler == 0) = bit w 31) {ups : List ℕ} {ps : List Piece}
    (hps : c.piecesOK ups ps = true) (hw : (Piece.combine ps).matchesWord w = true) :
    c.RealisesWord32 w :=
  c.realisesWord32_of w hcheap hrigid habel hfpp hhfpp hh heuler (agrees_of_piecesOK hps) hw

/-- **Realisation from a 23-coordinate certificate.** The 23-coordinate word `u` must agree with
`w` on bits `0`–`21` and have the Euler bit of `w` as its bit `22`. -/
theorem realisesWord32_of_realisesWord {u w : ℕ} (h : c.RealisesWord u)
    (hlow : u % 2 ^ 22 = w % 2 ^ 22) (heuler : u.testBit 22 = w.testBit 31)
    {v : HomotopyValues} (hv : v.Agrees c.Space) (hw : v.matchesWord w = true) :
    c.RealisesWord32 w := by
  have hbit (j : ℕ) (hj : j < 22) : u.testBit j = w.testBit j := by
    have := congrArg (fun m ↦ m.testBit j) hlow
    simp only [Nat.testBit_mod_two_pow] at this
    simpa only [hj, decide_true, Bool.true_and] using this
  have hp (j : ℕ) (hj : j < 22) : (projected ⟨j, by omega⟩).holds c.Space ↔
      w.testBit j = true := by
    rw [← hbit j hj]
    exact h ⟨j, by omega⟩
  simp only [HomotopyValues.matchesWord, Bool.and_eq_true, beq_iff_eq] at hw
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨h22, h23⟩, h24⟩, h25⟩, h26⟩, h27⟩, h28⟩, h29⟩, h30⟩ := hw
  intro i
  fin_cases i
  exacts [hp 0 (by omega), hp 1 (by omega), hp 2 (by omega), hp 3 (by omega), hp 4 (by omega),
    hp 5 (by omega), hp 6 (by omega), hp 7 (by omega), hp 8 (by omega), hp 9 (by omega),
    hp 10 (by omega), hp 11 (by omega), hp 12 (by omega), hp 13 (by omega), hp 14 (by omega),
    hp 15 (by omega), hp 16 (by omega), hp 17 (by omega), hp 18 (by omega), hp 19 (by omega),
    hp 20 (by omega), hp 21 (by omega),
    iff_bit_of_eq hv.simplyConnected h22, iff_bit_of_eq hv.aspherical h23,
    iff_bit_of_eq hv.abelianFundamentalGroup h24, iff_bit_of_eq hv.finiteFundamentalGroup h25,
    iff_bit_of_eq hv.torsionFreeFundamentalGroup h26, iff_bit_of_eq hv.acyclic h27,
    iff_bit_of_eq hv.rationallyAcyclic h28, iff_bit_of_eq hv.torsionFreeHomology h29,
    iff_bit_of_eq hv.trivialFirstHomology h30, by rw [← heuler]; exact h 22]

/-! ### The Lefschetz shortcut -/

/-- **Lefschetz.** A code whose homotopy values say it is rationally acyclic has the fixed-point
property. -/
theorem fixedPointProperty_of_agrees {v : HomotopyValues} (hv : v.Agrees c.Space)
    (h : v.rationallyAcyclic = true) : FixedPointProperty c.Space :=
  have : RationallyAcyclicSpace c.Space := hv.rationallyAcyclic.mpr h
  FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace c.Space

/-- The fixed-point coordinate of a rationally acyclic code, for `realisesWord32_of`. -/
theorem fpp_iff_of_agrees {v : HomotopyValues} (hv : v.Agrees c.Space)
    (h : v.rationallyAcyclic = true) {w : ℕ} (hb : bit w 19 = true) :
    FixedPointProperty c.Space ↔ w.testBit 19 = true :=
  iff_bit_of_true (fixedPointProperty_of_agrees hv h) hb

end Code

end TopologyByExample.FinitePoset

end

end _Consolidated_014

-- Source: TopologyByExample.Wip.FiniteT0FastCap
section _Consolidated_015

/-!
# Destroying semiregularity without changing the automorphism group

Put a single new point immediately above each maximal point. The old points
are precisely the nonmaximal points, so every automorphism restricts to one
of the original space. Its action there determines the new points as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.FastCap

open Decoration FiniteT0 Topology

/-- Add a unique successor to each maximal point. -/
abbrev Cap (X : Type*) [PartialOrder X] := Decoration X {x | IsMax x}

variable {X : Type*} [PartialOrder X]

private theorem old (x : X) : ¬ IsMax (of x : Cap X) := by
  intro h
  exact not_top_le_of ⟨x, fun _ hxy ↦ of_le_of.mp (h (of_le_of.mpr hxy))⟩ x
    (h (of_le_top.mpr le_rfl))

theorem not_semiregular [Finite X] [Nonempty X] : ¬ SemiregularSpace (Cap X) := by
  intro h
  obtain ⟨m, -, hm⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True)
    (a := Classical.arbitrary X) trivial
  have hmax : IsMax m := fun _ hle ↦ hm.2 trivial hle
  let t : {x : X | IsMax x} := ⟨m, hmax⟩
  apply not_top_le_of t m
  apply semiregularSpace_iff_common_upper_bounds.mp h
  intro z hz
  refine ⟨top t, le_rfl, ?_⟩
  cases z with
  | of p => exact of_le_top.mpr (hmax (of_le_of.mp hz))
  | top p => exact top_le_top.mpr (Subtype.ext (hmax.eq_of_le (of_le_top.mp hz)).symm)

private def lift (f : Equiv.Perm X) (hf : PreservesOrder f) : Equiv.Perm (Cap X) :=
  extend f (isMax_apply_iff_of_preservesOrder hf)

private theorem preserves_lift {f : Equiv.Perm X} (hf : PreservesOrder f) :
    PreservesOrder (lift f hf) := preservesOrder_extend _ hf

private theorem maps_old {e : Equiv.Perm (Cap X)} (he : PreservesOrder e) (x : X) :
    ∃ y : X, e (of x) = of y := by
  cases h : e (of x) with
  | of y => exact ⟨y, rfl⟩
  | top t => exact (old x ((isMax_apply_iff_of_preservesOrder he _).mp
      (h.symm ▸ isMax_top t))).elim

private theorem restrict {e : Equiv.Perm (Cap X)} (he : PreservesOrder e) :
    ∃ (f : Equiv.Perm X) (hf : PreservesOrder f), e = lift f hf := by
  choose g hg using maps_old he
  choose j hj using maps_old he.symm
  let f : Equiv.Perm X := ⟨g, j,
    fun x ↦ of_injective (S := {x : X | IsMax x}) (by rw [← hj, ← hg, e.symm_apply_apply]),
    fun x ↦ of_injective (S := {x : X | IsMax x}) (by rw [← hg, ← hj, e.apply_symm_apply])⟩
  have hf : PreservesOrder f := by
    intro x y
    change g x ≤ g y ↔ x ≤ y
    rw [← of_le_of (S := {x : X | IsMax x}), ← hg, ← hg, he, of_le_of]
  refine ⟨f, hf, Equiv.ext fun z ↦ ?_⟩
  cases z with
  | of x => exact hg x
  | top t =>
    have hm := (isMax_apply_iff_of_preservesOrder he _).mpr (isMax_top t)
    have hl := (he _ _).mpr (of_le_top.mpr (le_refl t.val) : (of t.val : Cap X) ≤ top t)
    rw [hg] at hl
    cases h : e (top t) with
    | of y => exact (old y (h ▸ hm)).elim
    | top u =>
      rw [h] at hl
      exact congrArg top (Subtype.ext
        (((isMax_apply_iff_of_preservesOrder hf _).mpr t.property).eq_of_le
          (of_le_top.mp hl)).symm)

theorem rigid_iff : OrderRigid (Cap X) ↔ OrderRigid X := by
  constructor
  · exact fun h f hf x ↦ of_injective (h _ (preserves_lift hf) (of x))
  · intro h e he
    obtain ⟨f, hf, rfl⟩ := restrict he
    rintro (x | t)
    · exact congrArg of (h f hf x)
    · exact congrArg top (Subtype.ext (h f hf t))

theorem abelian_iff : OrderAutomorphismsCommute (Cap X) ↔ OrderAutomorphismsCommute X := by
  constructor
  · intro h f g hf hg x
    exact of_injective (h _ _ (preserves_lift hf) (preserves_lift hg) (of x))
  · intro h e d he hd
    obtain ⟨f, hf, rfl⟩ := restrict he
    obtain ⟨g, hg, rfl⟩ := restrict hd
    rintro (x | t)
    · exact congrArg of (h f g hf hg x)
    · exact congrArg top (Subtype.ext (h f g hf hg t))

theorem hfpp_iff : OrderAutomorphismFixedPointProperty (Cap X) ↔
    OrderAutomorphismFixedPointProperty X := by
  constructor
  · intro h f hf
    obtain ⟨x | t, hx⟩ := h _ (preserves_lift hf)
    · exact ⟨x, of_injective hx⟩
    · exact ⟨t, congrArg Subtype.val (Decoration.top.inj hx)⟩
  · intro h e he
    obtain ⟨f, hf, rfl⟩ := restrict he
    obtain ⟨x, hx⟩ := h f hf
    exact ⟨of x, congrArg of hx⟩

/-- A monotone retraction whose composite with the inclusion is comparable with the identity. -/
structure ComparableRetraction (Y X : Type*) [PartialOrder Y] [PartialOrder X] where
  /-- Projection onto the smaller order. -/
  r : Y → X
  /-- Embedding of the smaller order. -/
  i : X → Y
  mr : Monotone r
  mi : Monotone i
  fix : ∀ x, r (i x) = x
  comparable : (∀ y, i (r y) ≤ y) ∨ (∀ y, y ≤ i (r y))

namespace ComparableRetraction

variable {Y : Type*} [PartialOrder Y] (d : ComparableRetraction Y X)

include d in
theorem fpp [Finite Y] : OrderFixedPointProperty Y ↔ OrderFixedPointProperty X := by
  constructor
  · intro h f hf
    obtain ⟨y, hy⟩ := h (fun y ↦ d.i (f (d.r y))) (fun _ _ h ↦ d.mi (hf _ _ (d.mr h)))
    exact ⟨d.r y, (d.fix _).symm.trans (congrArg d.r hy)⟩
  · intro h f hf
    obtain ⟨x, hx⟩ := h (fun x ↦ d.r (f (d.i x))) (fun _ _ h ↦ d.mr (hf _ _ (d.mi h)))
    rcases d.comparable with h | h
    · exact exists_apply_eq_of_le_apply (fun _ _ h ↦ hf _ _ h) (a := d.i x)
        ((congrArg d.i hx).symm.le.trans (h _))
    · exact exists_apply_eq_of_apply_le (fun _ _ h ↦ hf _ _ h) (a := d.i x)
        ((h _).trans (congrArg d.i hx).le)

/-- Restrict to the full preimage of a set in the smaller order. -/
def onSet (s : Set X) : ComparableRetraction (d.r ⁻¹' s) s where
  r y := ⟨d.r y, y.property⟩
  i x := ⟨d.i x, show d.r (d.i x) ∈ s by rw [d.fix]; exact x.property⟩
  mr := fun _ _ h ↦ d.mr h
  mi := fun _ _ h ↦ d.mi h
  fix x := Subtype.ext (d.fix x)
  comparable := d.comparable.imp (fun h y ↦ h y) (fun h y ↦ h y)

variable [TopologicalSpace X] [Topology.IsUpperSet X] [TopologicalSpace Y]
  [Topology.IsUpperSet Y]

/-- The inequalities give a homotopy between the composite and the identity. -/
def equiv : ContinuousMap.HomotopyEquiv Y X where
  toFun := ⟨d.r, Topology.IsUpperSet.monotone_iff_continuous.mp d.mr⟩
  invFun := ⟨d.i, Topology.IsUpperSet.monotone_iff_continuous.mp d.mi⟩
  left_inv := by
    rcases d.comparable with h | h
    · exact (homotopicRel_of_le (fun y ↦ h y)).homotopic.symm
    · exact (homotopicRel_of_le (fun y ↦ h y)).homotopic
  right_inv := (homotopicRel_of_le (fun x ↦ (d.fix x).le)).homotopic.symm

omit [TopologicalSpace X] [Topology.IsUpperSet X] in
theorem clopen {s : Set Y} (hs : IsClopen s) : d.r ⁻¹' (d.i ⁻¹' s) = s := by
  ext y
  change d.i (d.r y) ∈ s ↔ y ∈ s
  have mem {a b : Y} (hab : a ≤ b) : a ∈ s ↔ b ∈ s :=
    ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs.2 hab,
     fun h ↦ Classical.byContradiction fun hn ↦
       Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs.1.isOpen_compl hab hn h⟩
  exact d.comparable.elim (fun h ↦ mem (h y)) (fun h ↦ (mem (h y)).symm)

include d in
theorem connected : PreconnectedSpace Y ↔ PreconnectedSpace X := by
  rw [preconnectedSpace_iff_clopen, preconnectedSpace_iff_clopen]
  constructor
  · intro h s hs
    have he : d.i ⁻¹' (d.r ⁻¹' s) = s := by
      ext x
      change d.r (d.i x) ∈ s ↔ x ∈ s
      rw [d.fix]
    rw [← he]
    rcases h _ (hs.preimage d.equiv.toFun.continuous) with h | h <;>
      change d.r ⁻¹' s = _ at h <;> simp [h]
  · intro h s hs
    rw [← d.clopen hs]
    rcases h _ (hs.preimage d.equiv.invFun.continuous) with h | h <;>
      change d.i ⁻¹' s = _ at h <;> simp [h]

private theorem h_iff [Finite X] :
    AdmitsHSpaceStructure X ↔ ∃ s : Set X, IsClopen s ∧ ContractibleSpace s := by
  classical
  constructor
  · intro h
    obtain ⟨x, hx⟩ := exists_contractible_pathComponent h
    exact ⟨_, isClopen_pathComponent x, hx⟩
  · rintro ⟨s, hs, hc⟩
    let := Fintype.ofFinite s
    obtain ⟨e, he⟩ := contractibleSpace_iff_exists_dismantles.mp hc
    obtain ⟨⟨h⟩⟩ := admitsHSpaceStructure_of_dismantles he
    exact ⟨⟨hSpaceOfClopenSubtype hs h⟩⟩

include d in
theorem hSpace [Finite X] [Finite Y] : AdmitsHSpaceStructure Y ↔ AdmitsHSpaceStructure X := by
  rw [h_iff, h_iff]
  constructor
  · rintro ⟨s, hs, hc⟩
    refine ⟨d.i ⁻¹' s, hs.preimage d.equiv.invFun.continuous,
      (d.onSet _).equiv.contractibleSpace_iff.mp ?_⟩
    rwa [d.clopen hs]
  · rintro ⟨s, hs, hc⟩
    exact ⟨d.r ⁻¹' s, hs.preimage d.equiv.toFun.continuous,
      (d.onSet s).equiv.contractibleSpace_iff.mpr hc⟩

end ComparableRetraction

/-- Collapse every new point to the point supporting it. -/
def collapse (S : Set X) : ComparableRetraction (Decoration X S) X where
  r
    | of x => x
    | top t => t
  i := of
  mr := by
    rintro (x | t) (y | u) h
    · exact of_le_of.mp h
    · exact of_le_top.mp h
    · exact (not_top_le_of t y h).elim
    · cases top_le_top.mp h
      exact le_rfl
  mi := fun _ _ h ↦ of_le_of.mpr h
  fix _ := rfl
  comparable := Or.inl (by
    rintro (x | t)
    · exact le_rfl
    · exact of_le_top.mpr le_rfl)

open UpperBound in
theorem negative {A : Type} [TopologicalSpace A] [Finite A] [T0Space A]
    (hn : ¬ NormalSpace A) (he : ¬ ExtremallyDisconnected A) :
    ¬ DiscreteTopology A ∧ ¬ IndiscreteTopology A ∧ ¬ IsEmpty A ∧ Nat.card A ≠ 1 ∧
    ¬ AlmostDiscreteSpace A ∧ ¬ UniquelyHomogeneousSpace A ∧ ¬ CompletelyNormalSpace A ∧
    ¬ HereditarilyConnectedSpace A ∧ ¬ PreirreducibleSpace A ∧ ¬ UltraconnectedSpace A ∧
    ¬ BiconnectedSpace A ∧ ¬ HasDispersionPoint A := by
  have h0 := clause_discrete_extremallyDisconnected A
  have h1 := clause_indiscrete_uniquelyHomogeneous A
  have h2 := clause_empty_indiscrete A
  have h3 := clause_sizeOne_indiscrete A
  have h4 := clause_almostDiscrete_completelyNormal A
  have h5 := clause_uniquelyHomogeneous_discrete A
  have h9 := clause_completelyNormal_normal A
  have h14 := clause_hereditarilyConnected_completelyNormal A
  have h15 := clause_hyperconnected_extremallyDisconnected A
  have h16 := clause_ultraconnected_normal A
  have h17 := clause_biconnected_almostDiscrete_extremallyDisconnected A
  have h18 := clause_dispersion_biconnected A
  simp only [exists_mem_clause_cons, List.not_mem_nil, false_and, exists_false, or_false,
    litHolds_true, litHolds_false] at h0 h1 h2 h3 h4 h5 h9 h14 h15 h16 h17 h18
  have nd := h0.resolve_right he
  have nu := h5.resolve_left nd
  have ni := h1.resolve_right nu
  have nc := h9.resolve_left hn
  have na := h4.resolve_right nc
  have nb := (h17.resolve_left na).resolve_left he
  exact ⟨nd, ni, h2.resolve_left ni, h3.resolve_left ni, na, nu, nc, h14.resolve_left nc,
    h15.resolve_left he, h16.resolve_left hn, nb, h18.resolve_left nb⟩

/-- Coordinates of a decoration of a space that is neither normal nor extremally
disconnected, given the four values determined by the chosen decoration. -/
def decoratedRow (r : Slices.Row 32) (rig ab semi hf : Bool) : Slices.Row 32 :=
  ![false, false, false, false, false, false, rig, ab, false, false, semi, false, r 12,
    r 13, false, false, false, false, false, r 19, hf, r 21, r 22, r 23, r 24, r 25,
    r 26, r 27, r 28, r 29, r 30, r 31]

theorem ComparableRetraction.row {A B : Type} [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] [Finite A] [PartialOrder B] [TopologicalSpace B]
    [Topology.IsUpperSet B] [Finite B] (d : ComparableRetraction B A)
    {r : Slices.Row 32} {rig ab semi hf : Bool}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true)
    (nn : ¬ NormalSpace B) (ne : ¬ ExtremallyDisconnected B)
    (dim : DimAtMostOneSpace B ↔ r 12 = true)
    (hr : OrderRigid B ↔ rig = true)
    (ha : OrderAutomorphismsCommute B ↔ ab = true)
    (hs : SemiregularSpace B ↔ semi = true)
    (hfpp : OrderAutomorphismFixedPointProperty B ↔ hf = true) :
    ∀ i, (coordinate i).holds B ↔ decoratedRow r rig ab semi hf i = true := by
  have := t0Space_of_isUpperSet (α := B)
  obtain ⟨n0, n1, n2, n3, n4, n5, n9, n14, n15, n16, n17, n18⟩ := negative nn ne
  have hx : (⟨r 22, r 23, r 24, r 25, r 26, r 27, r 28, r 29, r 30⟩ :
      HomotopyValues).Agrees A := ⟨h 22, h 23, h 24, h 25, h 26, h 27, h 28, h 29, h 30⟩
  have hh := hx.of_homotopyEquiv d.equiv
  intro i
  fin_cases i
  exacts [iff_of_false n0 Bool.false_ne_true, iff_of_false n1 Bool.false_ne_true,
    iff_of_false n2 Bool.false_ne_true, iff_of_false n3 Bool.false_ne_true,
    iff_of_false n4 Bool.false_ne_true, iff_of_false n5 Bool.false_ne_true,
    rigidSpace_iff.trans hr, abelianHomeomorphismGroup_iff.trans ha,
    iff_of_false nn Bool.false_ne_true, iff_of_false n9 Bool.false_ne_true,
    hs, iff_of_false ne Bool.false_ne_true, dim,
    d.connected.trans (h 13), iff_of_false n14 Bool.false_ne_true,
    iff_of_false n15 Bool.false_ne_true, iff_of_false n16 Bool.false_ne_true,
    iff_of_false n17 Bool.false_ne_true, iff_of_false n18 Bool.false_ne_true,
    fixedPointProperty_iff.trans (d.fpp.trans (fixedPointProperty_iff.symm.trans (h 19))),
    homeomorphismFixedPointProperty_iff.trans hfpp, d.hSpace.trans (h 21),
    hh.simplyConnected, hh.aspherical, hh.abelianFundamentalGroup, hh.finiteFundamentalGroup,
    hh.torsionFreeFundamentalGroup, hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology,
    hh.trivialFirstHomology,
    (CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv d.equiv).trans (h 31)]

theorem decorated {A : Type} [PartialOrder A] [TopologicalSpace A] [Topology.IsUpperSet A]
    [Finite A] {S : Set A} {r : Slices.Row 32} {rig ab semi hf : Bool}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false)
    (hr : OrderRigid (Decoration A S) ↔ rig = true)
    (ha : OrderAutomorphismsCommute (Decoration A S) ↔ ab = true)
    (hs : SemiregularSpace (Decoration A S) ↔ semi = true)
    (hfpp : OrderAutomorphismFixedPointProperty (Decoration A S) ↔ hf = true) :
    ∀ i, (coordinate i).holds (Decoration A S) ↔ decoratedRow r rig ab semi hf i = true := by
  have nn : ¬ NormalSpace (Decoration A S) := by
    intro h'
    apply Bool.false_ne_true (hn.symm.trans ((h 8).mp ?_))
    apply normalSpace_iff_unique_minimum_below.mpr
    intro x a b a' b' ax bx
    exact of_injective (normalSpace_iff_unique_minimum_below.mp h' (of x) _ _
      (isMin_of.mpr a') (isMin_of.mpr b') (of_le_of.mpr ax) (of_le_of.mpr bx))
  have ne : ¬ ExtremallyDisconnected (Decoration A S) := by
    intro h'
    apply Bool.false_ne_true (he.symm.trans ((h 11).mp ?_))
    apply extremallyDisconnected_iff_unique_maximum_above.mpr
    intro x a b a' b' xa xb
    let d := collapse S
    obtain ⟨p, hp, hpm⟩ := Finite.exists_le_maximal (p := fun _ : Decoration A S ↦ True)
      (a := of a) trivial
    obtain ⟨q, hq, hqm⟩ := Finite.exists_le_maximal (p := fun _ : Decoration A S ↦ True)
      (a := of b) trivial
    have eq := extremallyDisconnected_iff_unique_maximum_above.mp h' (of x) p q
      (fun _ hle ↦ hpm.2 trivial hle) (fun _ hle ↦ hqm.2 trivial hle)
      ((of_le_of.mpr xa).trans hp) ((of_le_of.mpr xb).trans hq)
    exact (a'.eq_of_le (d.mr hp)).trans ((congrArg d.r eq).trans (b'.eq_of_le (d.mr hq)).symm)
  exact (collapse S).row h nn ne (Decoration.dimAtMostOneSpace_iff.trans (h 12)) hr ha hs hfpp

/-- The cap leaves the symmetry coordinates unchanged. -/
def capRow (r : Slices.Row 32) := decoratedRow r (r 6) (r 7) false (r 20)

theorem cap_agrees {A : Type} [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] [Finite A] {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true) (hn : r 8 = false)
    (he : r 11 = false) :
    ∀ i, (coordinate i).holds (Cap A) ↔ capRow r i = true := by
  have : Nonempty A := by
    by_contra! hem
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace A))))
  exact decorated (r := r) h hn he
      (rigid_iff.trans (rigidSpace_iff.symm.trans (h 6)))
      (abelian_iff.trans (abelianHomeomorphismGroup_iff.symm.trans (h 7)))
      (iff_of_false not_semiregular Bool.false_ne_true)
      (hfpp_iff.trans (homeomorphismFixedPointProperty_iff.symm.trans (h 20)))

theorem cap_mem {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) : capRow r ∈ realisedRows := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  exact ⟨Cap A, inferInstance, inferInstance, inferInstance,
    cap_agrees h hn he⟩

theorem cap_word {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hn : w.testBit 8 = false) (he : w.testBit 11 = false)
    (hc : ∀ i, capRow (wordRow32 w) i = wordRow32 v i) : wordRow32 v ∈ realisedRows :=
  (funext hc) ▸ cap_mem hw hn he

end TopologyByExample.FinitePoset.FastCap

end

end _Consolidated_015

-- Source: TopologyByExample.Wip.FiniteT0FastPieces
section _Consolidated_016

/-!
# Checking component certificates by columns

A component certificate includes the embedding of a beat core. Check that
embedding with packed columns and reuse the existing upper sets of the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Code

/-- Check the partition and all component certificates given the upper sets. -/
def packedPieces (c : Code) (ups : List ℕ) (ps : List Piece) : Bool :=
  c.partitionCheck (ps.map Piece.mask) && ps.all fun p ↦
    !Nat.beq p.mask 0 && c.clopenMask ups p.mask &&
    c.checkDismantle ups p.mask p.steps p.core && c.packedEmbedding p.code p.emb p.core

theorem piecesOK_of_packed {c : Code} {ups : List ℕ} {ps : List Piece}
    (hu : c.upsOK ups = true) (h : c.packedPieces ups ps = true) : c.piecesOK ups ps = true := by
  simp only [packedPieces, Bool.and_eq_true, List.all_eq_true] at h
  simp only [piecesOK, pieceCheck, Bool.and_eq_true, List.all_eq_true]
  exact ⟨⟨hu, h.1⟩, fun p hp ↦ ⟨(h.2 p hp).1, embedCheck_of_packed (h.2 p hp).2⟩⟩

end TopologyByExample.FinitePoset.Code

end

end _Consolidated_016

-- Source: TopologyByExample.Wip.FiniteT0FastSum
section _Consolidated_017

/-!
# Reusing components in finite space witnesses

Every chain above a point in a disjoint sum lies in the same summand as the point.
Consequently the Euler weights are unchanged and the Euler numbers add.
The homotopy invariants follow from the two clopen embeddings. For two copies of a
finite space the swap commutes with every automorphism exactly when the original
space is rigid. This determines the automorphism coordinates without a new search.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.FastSum

open FiniteT0 Sum Topology

theorem eulerNumber_sum (X Y : Type*) [PartialOrder X] [PartialOrder Y]
    [TopologicalSpace X] [TopologicalSpace Y] [Topology.IsUpperSet X] [Topology.IsUpperSet Y]
    [Finite X] [Finite Y] : eulerNumber (X ⊕ Y) = eulerNumber X + eulerNumber Y := by
  classical
  let := Fintype.ofFinite X
  let := Fintype.ofFinite Y
  rw [eulerNumber_eq_sum_upHeight, eulerNumber_eq_sum_upHeight, eulerNumber_eq_sum_upHeight,
    Fintype.sum_sum_type]
  congr 1
  · refine Finset.sum_congr rfl fun x _ ↦ ?_
    let e : X ↪ X ⊕ Y := ⟨inl, inl_injective⟩
    have h : Finset.univ.filter ((inl x : X ⊕ Y) < ·) =
        (Finset.univ.filter (x < ·)).map e := by
      ext z
      cases z <;> simp [Finset.mem_map, e]
    unfold upHeight
    rw [h, chainSum_map]
    exact chainSum_congr (fun _ _ ↦ inl_le_inl_iff) _
  · refine Finset.sum_congr rfl fun y _ ↦ ?_
    let e : Y ↪ X ⊕ Y := ⟨inr, inr_injective⟩
    have h : Finset.univ.filter ((inr y : X ⊕ Y) < ·) =
        (Finset.univ.filter (y < ·)).map e := by
      ext z
      cases z <;> simp [Finset.mem_map, e]
    unfold upHeight
    rw [h, chainSum_map]
    exact chainSum_congr (fun _ _ ↦ inr_le_inr_iff) _

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

theorem hSpace_sum_iff :
    AdmitsHSpaceStructure (X ⊕ Y) ↔ AdmitsHSpaceStructure X ∨ AdmitsHSpaceStructure Y := by
  rw [Homeomorph.admitsHSpaceStructure_iff
    (IsEmbedding.inl (X := X) (Y := Y)).toHomeomorph,
    Homeomorph.admitsHSpaceStructure_iff (IsEmbedding.inr (X := X) (Y := Y)).toHomeomorph]
  constructor
  · rintro ⟨⟨h⟩⟩
    cases he : h.e with
    | inl x => exact .inl ⟨⟨hSpaceClopenSubtype isClopen_range_inl h ⟨x, he.symm⟩⟩⟩
    | inr y => exact .inr ⟨⟨hSpaceClopenSubtype isClopen_range_inr h ⟨y, he.symm⟩⟩⟩
  · rintro (h | h) <;> obtain ⟨⟨h⟩⟩ := h
    · exact ⟨⟨hSpaceOfClopenSubtype isClopen_range_inl h⟩⟩
    · exact ⟨⟨hSpaceOfClopenSubtype isClopen_range_inr h⟩⟩

/-- Homotopy values on the disjoint sum of two nonempty spaces. -/
def combine (a b : HomotopyValues) : HomotopyValues :=
  ⟨false, a.aspherical && b.aspherical, a.abelianFundamentalGroup && b.abelianFundamentalGroup,
    a.finiteFundamentalGroup && b.finiteFundamentalGroup,
    a.torsionFreeFundamentalGroup && b.torsionFreeFundamentalGroup, false, false,
    a.torsionFreeHomology && b.torsionFreeHomology,
    a.trivialFirstHomology && b.trivialFirstHomology⟩

theorem agrees_sum [Nonempty X] [Nonempty Y] {a b : HomotopyValues}
    (ha : a.Agrees X) (hb : b.Agrees Y) : (combine a b).Agrees (X ⊕ Y) := by
  let U : Bool → Set (X ⊕ Y) := fun i ↦ if i then Set.range inr else Set.range inl
  have hu : ∀ i, IsClopen (U i) := by
    rintro (_ | _)
    · exact isClopen_range_inl
    · exact isClopen_range_inr
  have hd : Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
    rintro (_ | _) (_ | _) h <;> simp [U, Set.disjoint_left] at *
  have hc : ∀ z, ∃ i, z ∈ U i := by
    rintro (x | y)
    · exact ⟨false, x, rfl⟩
    · exact ⟨true, y, rfl⟩
  have hl : a.Agrees (U false) := ha.of_homeomorph IsEmbedding.inl.toHomeomorph.symm
  have hr : b.Agrees (U true) := hb.of_homeomorph IsEmbedding.inr.toHomeomorph.symm
  have hn : ¬ PreconnectedSpace (X ⊕ Y) := not_preconnectedSpace_sum
  refine
    { simplyConnected := iff_of_false (fun _ ↦ hn inferInstance) Bool.false_ne_true
      acyclic := iff_of_false (fun _ ↦ hn CWComplexes.acyclic_connected) Bool.false_ne_true
      rationallyAcyclic := iff_of_false (fun _ ↦ hn CWComplexes.rationallyAcyclic_connected)
        Bool.false_ne_true
      aspherical := (asphericalSpace_iff_forall_isClopen U hu hc).trans ?_
      abelianFundamentalGroup :=
        (abelianFundamentalGroupSpace_iff_forall_isClopen U hu hc).trans ?_
      finiteFundamentalGroup :=
        (finiteFundamentalGroupSpace_iff_forall_isClopen U hu hc).trans ?_
      torsionFreeFundamentalGroup :=
        (torsionFreeFundamentalGroupSpace_iff_forall_isClopen U hu hc).trans ?_
      torsionFreeHomology := (torsionFreeHomologySpace_iff_forall_isClopen U hu hd hc).trans ?_
      trivialFirstHomology :=
        (trivialFirstHomologySpace_iff_forall_isClopen U hu hd hc).trans ?_ }
  all_goals simp only [Bool.forall_bool, combine, Bool.and_eq_true]
  exacts [and_congr hl.aspherical hr.aspherical,
    and_congr hl.abelianFundamentalGroup hr.abelianFundamentalGroup,
    and_congr hl.finiteFundamentalGroup hr.finiteFundamentalGroup,
    and_congr hl.torsionFreeFundamentalGroup hr.torsionFreeFundamentalGroup,
    and_congr hl.torsionFreeHomology hr.torsionFreeHomology,
    and_congr hl.trivialFirstHomology hr.trivialFirstHomology]

theorem abelian_double_iff [PartialOrder X] [Topology.IsUpperSet X] [Finite X] :
    AbelianHomeomorphismGroup (X ⊕ X) ↔ RigidSpace X := by
  refine ⟨fun h ↦ ⟨fun f ↦ ?_⟩,
    fun hr ↦ abelianHomeomorphismGroup_iff.2 (FastReturn.commute (rigidSpace_iff.1 hr))⟩
  ext x
  have hc := DFunLike.congr_fun
    (h.out (f.sumCongr (Homeomorph.refl X)) (Homeomorph.sumComm X X)) (inl x)
  exact inr_injective (show (inr (f x) : X ⊕ X) = inr x from hc)

/-- Row of the sum of two copies of a nondiscrete space. -/
def doubleRow (r : Slices.Row 32) : Slices.Row 32 :=
  ![false, false, false, false, false, false, false, r 6, r 8, r 9, r 10, r 11, r 12,
    false, false, false, false, false, false, false, false, r 21, false, r 23, r 24,
    r 25, r 26, false, false, r 29, r 30, r 31]

private theorem doubled_euler [Finite X] [T0Space X] [PartialOrder X] [Topology.IsUpperSet X] :
    EulerCharacteristicZeroSpace (X ⊕ X) ↔ EulerCharacteristicZeroSpace X := by
  rw [eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero,
    eulerCharacteristicZeroSpace_iff_eulerNumber_eq_zero, eulerNumber_sum]
  omega

private theorem doubled_homotopy {X : Type} [TopologicalSpace X] [Nonempty X]
    {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds X ↔ r i = true) :
    (⟨false, r 23, r 24, r 25, r 26, false, false, r 29, r 30⟩ : HomotopyValues).Agrees
      (X ⊕ X) := by
  have ha : (⟨r 22, r 23, r 24, r 25, r 26, r 27, r 28, r 29, r 30⟩ :
      HomotopyValues).Agrees X :=
    ⟨h 22, h 23, h 24, h 25, h 26, h 27, h 28, h 29, h 30⟩
  simpa only [combine, Bool.and_self] using agrees_sum ha ha

theorem double_agrees {A : Type} [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] [Finite A] [T0Space A] {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true)
    (hd : r 0 = false) :
    ∀ i, (coordinate i).holds (A ⊕ A) ↔ doubleRow r i = true := by
  have hn : ¬ DiscreteTopology A := fun d ↦ Bool.false_ne_true (hd.symm.trans ((h 0).mp d))
  rw [FiniteT0.discreteTopology_iff_le_eq] at hn
  push Not at hn
  obtain ⟨x, y, hxy, hne⟩ := hn
  have : Nonempty A := ⟨x⟩
  have nd : ¬ DiscreteTopology (A ⊕ A) := fun d ↦ hne (inl_injective
    (FiniteT0.discreteTopology_iff_le_eq.mp d _ _ (inl_le_inl_iff.mpr hxy)))
  have na : ¬ AlmostDiscreteSpace (A ⊕ A) := by
    intro ha
    obtain ⟨p, -, hp⟩ := almostDiscreteSpace_iff_isMax.mp ha
    cases p with
    | inl _ => exact hne ((isMax_inr_iff.mp (hp (inr x) inr_ne_inl)).eq_of_le hxy)
    | inr _ => exact hne ((isMax_inl_iff.mp (hp (inl x) inl_ne_inr)).eq_of_le hxy)
  have ns : ¬ Subsingleton (A ⊕ A) := fun hs ↦ inl_ne_inr (hs.elim (inl x) (inr x))
  have nc : ¬ PreconnectedSpace (A ⊕ A) := not_preconnectedSpace_sum
  have hh := doubled_homotopy h
  intro i
  fin_cases i
  exacts [iff_of_false nd Bool.false_ne_true,
    iff_of_false (fun h ↦ ns (FiniteT0.indiscreteTopology_iff_subsingleton.mp h))
      Bool.false_ne_true,
    iff_of_false (fun h : IsEmpty (A ⊕ A) ↦ h.false (inl x)) Bool.false_ne_true,
    iff_of_false (fun h : Nat.card (A ⊕ A) = 1 ↦
      ns (Finite.card_le_one_iff_subsingleton.mp h.le)) Bool.false_ne_true,
    iff_of_false na Bool.false_ne_true,
    iff_of_false (fun h ↦ nd (uniquelyHomogeneousSpace_iff.mp h).1) Bool.false_ne_true,
    iff_of_false not_rigidSpace_sum_self Bool.false_ne_true,
    abelian_double_iff.trans (h 6),
    normalSpace_sum_iff.trans (and_self_iff.trans (h 8)),
    completelyNormalSpace_sum_iff.trans (and_self_iff.trans (h 9)),
    semiregularSpace_sum_iff.trans (and_self_iff.trans (h 10)),
    extremallyDisconnected_sum_iff.trans (and_self_iff.trans (h 11)),
    dimAtMostOneSpace_sum_iff.trans (and_self_iff.trans (h 12)),
    iff_of_false nc Bool.false_ne_true,
    iff_of_false (fun h : HereditarilyConnectedSpace (A ⊕ A) ↦
      nc ⟨h.isPreconnected _⟩) Bool.false_ne_true,
    iff_of_false (fun _ : PreirreducibleSpace (A ⊕ A) ↦ nc inferInstance) Bool.false_ne_true,
    iff_of_false (fun _ : UltraconnectedSpace (A ⊕ A) ↦ nc inferInstance) Bool.false_ne_true,
    iff_of_false (fun _ : BiconnectedSpace (A ⊕ A) ↦ nc inferInstance) Bool.false_ne_true,
    iff_of_false (fun _ : HasDispersionPoint (A ⊕ A) ↦ nc inferInstance) Bool.false_ne_true,
    iff_of_false not_fixedPointProperty_sum Bool.false_ne_true,
    iff_of_false not_homeomorphismFixedPointProperty_sum_self Bool.false_ne_true,
    hSpace_sum_iff.trans (or_self_iff.trans (h 21)),
    hh.simplyConnected, hh.aspherical, hh.abelianFundamentalGroup, hh.finiteFundamentalGroup,
    hh.torsionFreeFundamentalGroup, hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology,
    hh.trivialFirstHomology, doubled_euler.trans (h 31)]

theorem double_mem {r : Slices.Row 32} (hr : r ∈ realisedRows)
    (hd : r 0 = false) : doubleRow r ∈ realisedRows := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  exact ⟨A ⊕ A, inferInstance, inferInstance, inferInstance,
    double_agrees h hd⟩

theorem double_word {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (_hc : w.testBit 13 = true) (hd : w.testBit 0 = false)
    (he : ∀ i, doubleRow (wordRow32 w) i = wordRow32 v i) : wordRow32 v ∈ realisedRows :=
  (funext he) ▸ double_mem hw hd

end TopologyByExample.FinitePoset.FastSum

end

end _Consolidated_017
