/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer036
public import HSFormal.Layer037
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Data.Int.Interval

/-!
# `HSFormal.Layer043`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.LTheory.ConeEquiv
section _Consolidated_001

@[expose] public section

/-!
# Mapping cones, homotopy equivalences and two-out-of-three (R2)

For chain complexes over a preadditive category with binary biproducts (no Kar idempotents):

* `homotopyEquivOfCone`/`coneContraction`: `f` is a homotopy equivalence iff `Cone(f)` is
  contractible (the forward direction uses the coherence-corrected homotopy `adjHomotopy`).
* `DegreewiseSplit i q`: degreewise split short exact sequences `0 ⟶ K ⟶ M ⟶ Q ⟶ 0`;
  `contractionLeft`/`contractionRight`: contractibility two-out-of-three, with explicit
  contractions.
* `DegreewiseSplit.cone`: the cones of a strictly commuting ladder form a degreewise split
  sequence; hence **R2** `homotopyEquivLeft`/`homotopyEquivRight` (cubical-review fix 4: via
  `0 ⟶ Cone(l) ⟶ Cone(m) ⟶ Cone(r) ⟶ 0`, not via `trianglehOfDegreewiseSplit`).
* `coneToCokerEquiv`: for degreewise split `j`, `Cone(j) ⟶ D/C` is a homotopy equivalence
  (manuscript l. 1009–1013: `τ = (s, -e)`, `h = k(1 - τq)`).
* `DegreewiseSplit.dual`, `dualHomotopyEquiv`: duals in the `Compression` conventions.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] [HasBinaryBiproducts V]

lemma down_rel_succ (i : ℤ) : (ComplexShape.down ℤ).Rel (i + 1) i := by simp only [
    ComplexShape.down_Rel]

lemma down_rel_pred (i : ℤ) : (ComplexShape.down ℤ).Rel i (i - 1) := by simp only [
    ComplexShape.down_Rel, sub_add_cancel]

section ConeContraction

variable {X Y : ChainComplex V ℤ} {f : X ⟶ Y} (H : Homotopy (𝟙 (cone f)) 0)

omit [HasBinaryBiproducts V] in
/-- The relation `ds + sd = 1` of a contraction. -/
lemma contraction_comm {K : ChainComplex V ℤ} (H : Homotopy (𝟙 K) 0) (i k l : ℤ)
    (hk : (ComplexShape.down ℤ).Rel i k) (hl : (ComplexShape.down ℤ).Rel l i) :
    𝟙 (K.X i) = K.d i k ≫ H.hom k i + H.hom i l ≫ K.d l i := by
  have h := H.comm i
  rw [dNext_eq _ hk, prevD_eq _ hl] at h
  simpa only [id_f, zero_f, add_zero] using h

/-- The homotopy inverse `g = inr^* s inl` extracted from a contraction `s` of `Cone(f)`. -/
@[simps]
def coneInv : Y ⟶ X where
  f i := inrX f i ≫ H.hom i (i + 1) ≫ fstX f (i + 1) i (down_rel_succ i)
  comm' i i' h := by
    obtain rfl : i = i' + 1 := by simp only [ComplexShape.down_Rel] at h; omega
    have e := congrArg (fun φ ↦ inrX f (i' + 1) ≫ φ ≫ fstX f (i' + 1) i' (down_rel_succ i'))
      (contraction_comm H (i' + 1) i' (i' + 1 + 1) (down_rel_succ i') (down_rel_succ (i' + 1)))
    simp only [homotopyCofiber_X, id_comp, inrX_fstX, homotopyCofiber_d, add_comp, assoc,
        d_fstX f _ _ _ (down_rel_succ (i' + 1)) (down_rel_succ i'), comp_neg, comp_add,
        inrX_d_assoc] at e
    simp only [assoc]
    exact (add_neg_eq_zero.mp e.symm).symm

/-- `fg ≃ 1` from a contraction `s` of `Cone(f)`: the homotopy is `inl^* s inl`. -/
def coneInvHomotopyX : Homotopy (f ≫ coneInv H) (𝟙 X) :=
  homotopyCongr ((Homotopy.nullHomotopy' fun i j h ↦ inlX f i j h ≫ H.hom j (j + 1) ≫
    fstX f (j + 1) j (down_rel_succ j)).add (Homotopy.refl (𝟙 X))) (by
      ext i
      have e := congrArg (fun φ ↦ inlX f i (i + 1) (down_rel_succ i) ≫ φ ≫
        fstX f (i + 1) i (down_rel_succ i))
        (contraction_comm H (i + 1) i (i + 1 + 1) (down_rel_succ i) (down_rel_succ (i + 1)))
      simp [inlX_d_assoc f (i + 1) i (i - 1) (down_rel_succ i) (down_rel_pred i),
        d_fstX f _ _ _ (down_rel_succ (i + 1)) (down_rel_succ i)] at e
      rw [add_f_apply, Homotopy.nullHomotopicMap'_f (down_rel_succ i) (down_rel_pred i)]
      simp only [comp_f, coneInv_f, id_f, e, assoc]
      abel) (zero_add _)

/-- `gf ≃ 1` from a contraction `s` of `Cone(f)`: the homotopy is `-inr^* s inr`. -/
def coneInvHomotopyY : Homotopy (coneInv H ≫ f) (𝟙 Y) :=
  homotopyCongr ((Homotopy.nullHomotopy' fun i j _ ↦ -(inrX f i ≫ H.hom i j ≫
    sndX f j)).add (Homotopy.refl (𝟙 Y))) (by
      ext i
      have e := congrArg (fun φ ↦ inrX f i ≫ φ ≫ sndX f i)
        (contraction_comm H i (i - 1) (i + 1) (down_rel_pred i) (down_rel_succ i))
      simp only [homotopyCofiber_X, id_comp, inrX_sndX, homotopyCofiber_d, add_comp, assoc,
          d_sndX f (i + 1) i (down_rel_succ i), comp_add, inrX_d_assoc] at e
      rw [add_f_apply, Homotopy.nullHomotopicMap'_f (down_rel_succ i) (down_rel_pred i)]
      simp only [comp_f, coneInv_f, id_f, e, assoc, comp_neg, neg_comp]
      abel) (zero_add _)

/-- **A map with contractible cone is a homotopy equivalence.** -/
@[simps]
def homotopyEquivOfCone : HomotopyEquiv X Y where
  hom := f
  inv := coneInv H
  homotopyHomInvId := coneInvHomotopyX H
  homotopyInvHomId := coneInvHomotopyY H

end ConeContraction

omit [HasBinaryBiproducts V] in
/-- The relation `φ - ψ = dH + Hd` of a homotopy, at chosen neighbouring indices. -/
lemma homotopy_comm {K L : ChainComplex V ℤ} {φ ψ : K ⟶ L} (H : Homotopy φ ψ) (i k l : ℤ)
    (hk : (ComplexShape.down ℤ).Rel i k) (hl : (ComplexShape.down ℤ).Rel l i) :
    φ.f i = K.d i k ≫ H.hom k i + H.hom i l ≫ L.d l i + ψ.f i := by
  rw [H.comm i, dNext_eq _ hk, prevD_eq _ hl]

section ConeOfEquiv

variable {X Y : ChainComplex V ℤ} (e : HomotopyEquiv X Y)

omit [HasBinaryBiproducts V] in
/-- The coherence-corrected homotopy `fg ≃ 1`, `h₂ + f h₁ g - h₂ f g` (Vogt's lemma). -/
def adjHomotopy : Homotopy (e.hom ≫ e.inv) (𝟙 X) :=
  let T₃ : Homotopy (e.hom ≫ e.inv ≫ e.hom ≫ e.inv) (e.hom ≫ e.inv) :=
    homotopyCongr (e.homotopyHomInvId.compRight (e.hom ≫ e.inv)) (by simp) (by simp)
  let T₂ : Homotopy (e.hom ≫ e.inv ≫ e.hom ≫ e.inv) (e.hom ≫ e.inv) :=
    homotopyCongr ((e.homotopyInvHomId.compLeft e.hom).compRight e.inv) (by simp) (by simp)
  (T₃.symm.trans T₂).trans e.homotopyHomInvId

omit [HasBinaryBiproducts V] in
lemma adjHomotopy_hom (i j : ℤ) :
    (adjHomotopy e).hom i j = -(e.homotopyHomInvId.hom i j ≫ e.hom.f j ≫ e.inv.f j) +
      e.hom.f i ≫ e.homotopyInvHomId.hom i j ≫ e.inv.f j + e.homotopyHomInvId.hom i j := by
  simp only [adjHomotopy, Homotopy.trans_hom, Homotopy.symm_hom, homotopyCongr_hom,
      Homotopy.compRight_hom, comp_f, Homotopy.compLeft_hom, assoc]

omit [HasBinaryBiproducts V] in
/-- The defect `f h₁ - h₂ f`, a degree-one cycle. -/
def defect (a b : ℤ) : X.X a ⟶ Y.X b :=
  e.hom.f a ≫ e.homotopyInvHomId.hom a b - e.homotopyHomInvId.hom a b ≫ e.hom.f b

omit [HasBinaryBiproducts V] in
lemma defect_anticomm (a b c : ℤ) (hab : (ComplexShape.down ℤ).Rel b a)
    (hca : (ComplexShape.down ℤ).Rel a c) :
    X.d a c ≫ defect e c a + defect e a b ≫ Y.d b a = 0 := by
  have h₁ := homotopy_comm e.homotopyInvHomId a c b hca hab
  have h₂ := homotopy_comm e.homotopyHomInvId a c b hca hab
  simp only [defect, comp_sub, sub_comp, assoc, ← e.hom.comm_assoc, e.hom.comm]
  simp only [comp_f, id_f] at h₁ h₂
  have : e.hom.f a ≫ (Y.d a c ≫ e.homotopyInvHomId.hom c a +
      e.homotopyInvHomId.hom a b ≫ Y.d b a) - (X.d a c ≫ e.homotopyHomInvId.hom c a +
      e.homotopyHomInvId.hom a b ≫ X.d b a) ≫ e.hom.f a = 0 := by
    rw [← sub_eq_iff_eq_add.mpr h₁, ← sub_eq_iff_eq_add.mpr h₂]
    simp only [comp_sub, comp_id, sub_comp, assoc, id_comp, sub_self]
  rw [← this]
  simp only [comp_add, add_comp, assoc]
  abel

/-- The contraction of `Cone(f)` built from a homotopy equivalence. -/
def coneContractionHom (i j : ℤ) (h : (ComplexShape.down ℤ).Rel j i) :
    (cone e.hom).X i ⟶ (cone e.hom).X j :=
  fstX e.hom i (i - 1) (down_rel_pred i) ≫ ((adjHomotopy e).hom (i - 1) i ≫ inlX e.hom i j h -
      defect e (i - 1) i ≫ e.homotopyInvHomId.hom i j ≫ inrX e.hom j) +
    sndX e.hom i ≫ (e.inv.f i ≫ inlX e.hom i j h - e.homotopyInvHomId.hom i j ≫ inrX e.hom j)

lemma nullHomotopicMap'_coneContractionHom :
    Homotopy.nullHomotopicMap' (coneContractionHom e) = 𝟙 (cone e.hom) := by
  ext i
  rw [Homotopy.nullHomotopicMap'_f (down_rel_succ i) (down_rel_pred i)]
  apply ext_from_X e.hom (i - 1) i (down_rel_pred i)
  · apply ext_to_X e.hom i (i - 1) (down_rel_pred i)
    · simp [coneContractionHom, inlX_d_assoc e.hom i (i - 1) (i - 1 - 1) (down_rel_pred i)
        (down_rel_pred (i - 1)), d_fstX e.hom _ _ _ (down_rel_succ i) (down_rel_pred i)]
      have h := homotopy_comm (adjHomotopy e) (i - 1) (i - 1 - 1) i (down_rel_pred _)
        (down_rel_pred i)
      simp only [comp_f, id_f] at h
      rw [h]
      abel
    · simp [coneContractionHom, inlX_d_assoc e.hom i (i - 1) (i - 1 - 1) (down_rel_pred i)
        (down_rel_pred (i - 1)), d_sndX e.hom _ _ (down_rel_succ i)]
      have α := defect_anticomm e (i - 1) i (i - 1 - 1) (down_rel_pred i) (down_rel_pred (i - 1))
      have β := homotopy_comm e.homotopyInvHomId i (i - 1) (i + 1) (down_rel_pred i)
        (down_rel_succ i)
      simp only [comp_f, id_f] at β
      have β' : Y.d i (i - 1) ≫ e.homotopyInvHomId.hom (i - 1) i = e.inv.f i ≫ e.hom.f i -
          e.homotopyInvHomId.hom i (i + 1) ≫ Y.d (i + 1) i - 𝟙 _ := by
        rw [β]; abel
      rw [← assoc, eq_neg_of_add_eq_zero_left α]
      simp only [neg_comp, assoc, β']
      simp only [defect, adjHomotopy_hom, comp_sub, sub_comp, add_comp, assoc, neg_comp, comp_id]
      abel
  · apply ext_to_X e.hom i (i - 1) (down_rel_pred i)
    · simp only [homotopyCofiber_X, homotopyCofiber_d, coneContractionHom, comp_sub, comp_add,
        add_comp, sub_comp, assoc, inrX_d, inrX_d_assoc, inrX_fstX_assoc, zero_comp, comp_zero,
        sub_self, inrX_sndX_assoc, zero_add, inlX_fstX, comp_id, inrX_fstX, sub_zero,
        d_fstX e.hom _ _ _ (down_rel_succ i) (down_rel_pred i), comp_neg, inlX_fstX_assoc,
        Hom.comm, add_neg_cancel, id_f]
    · simp only [homotopyCofiber_X, homotopyCofiber_d, coneContractionHom, comp_sub, comp_add,
        add_comp, sub_comp, assoc, inrX_d, inrX_d_assoc, inrX_fstX_assoc, zero_comp, comp_zero,
        sub_self, inrX_sndX_assoc, zero_add, inlX_sndX, inrX_sndX, comp_id, zero_sub,
        d_sndX e.hom _ _ (down_rel_succ i), inlX_fstX_assoc, inlX_sndX_assoc, add_zero, id_f]
      have β := homotopy_comm e.homotopyInvHomId i (i - 1) (i + 1) (down_rel_pred i)
        (down_rel_succ i)
      simp only [comp_f, id_f] at β
      rw [β]
      abel

/-- **The cone of a homotopy equivalence is contractible.** -/
def coneContraction : Homotopy (𝟙 (cone e.hom)) 0 :=
  homotopyCongr (Homotopy.nullHomotopy' (coneContractionHom e))
    (nullHomotopicMap'_coneContractionHom e) rfl

end ConeOfEquiv

section DegreewiseSplit

/-- A degreewise split short exact sequence `0 ⟶ K ⟶ M ⟶ Q ⟶ 0` of chain complexes: chain maps
`i`, `q` with a degreewise retraction `t` of `i` and section `s` of `q`, `ti + qs = 1`. -/
structure DegreewiseSplit {K M Q : ChainComplex V ℤ} (i : K ⟶ M) (q : M ⟶ Q) where
  t : ∀ n, M.X n ⟶ K.X n
  s : ∀ n, Q.X n ⟶ M.X n
  it : ∀ n, i.f n ≫ t n = 𝟙 _
  sq : ∀ n, s n ≫ q.f n = 𝟙 _
  total : ∀ n, t n ≫ i.f n + q.f n ≫ s n = 𝟙 _

namespace DegreewiseSplit

attribute [reassoc (attr := simp)] it sq

variable {K M Q : ChainComplex V ℤ} {i : K ⟶ M} {q : M ⟶ Q} (S : DegreewiseSplit i q)

omit [HasBinaryBiproducts V] in
@[simp]
lemma total_assoc (n : ℤ) {Z : V} (h : M.X n ⟶ Z) :
    S.t n ≫ i.f n ≫ h + q.f n ≫ S.s n ≫ h = h := by
  rw [← assoc, ← assoc, ← add_comp, S.total, id_comp]

include S in
omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma i_q (n : ℤ) : i.f n ≫ q.f n = 0 := by
  have h : i.f n ≫ q.f n = i.f n ≫ q.f n + i.f n ≫ q.f n := by
    conv_lhs => rw [← id_comp (q.f n), ← S.total n]
    simp only [add_comp, assoc, sq, comp_id, comp_add, it_assoc]
  simpa only [left_eq_add] using h

omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma s_t (n : ℤ) : S.s n ≫ S.t n = 0 := by
  have h : S.s n ≫ S.t n = S.s n ≫ (S.t n ≫ i.f n + q.f n ≫ S.s n) ≫ S.t n := by
    rw [S.total, id_comp]
  simpa only [add_comp, assoc, it, comp_id, comp_add, sq_assoc, left_eq_add] using h

omit [HasBinaryBiproducts V] in
/-- `d t = t d + q s d t`. -/
lemma d_t (a b : ℤ) : M.d a b ≫ S.t b = S.t a ≫ K.d a b + q.f a ≫ S.s a ≫ M.d a b ≫ S.t b := by
  conv_lhs => rw [← id_comp (M.d a b), ← S.total a]
  simp only [add_comp, assoc, Hom.comm, it, comp_id]

omit [HasBinaryBiproducts V] in
/-- `s d = d s + s d t i`. -/
lemma s_d (a b : ℤ) : S.s a ≫ M.d a b = Q.d a b ≫ S.s b + S.s a ≫ M.d a b ≫ S.t b ≫ i.f b := by
  conv_lhs => rw [← comp_id (M.d a b), ← S.total b, comp_add, comp_add, ← q.comm_assoc,
    S.sq_assoc]
  rw [add_comm]

omit [HasBinaryBiproducts V] in
include S in
/-- `g = i h_M q` anticommutes with the differentials. -/
@[reassoc]
lemma d_i_h_q (hM : Homotopy (𝟙 M) 0) (a b c : ℤ) (hab : (ComplexShape.down ℤ).Rel a b)
    (hca : (ComplexShape.down ℤ).Rel c a) :
    K.d a b ≫ i.f b ≫ hM.hom b a ≫ q.f a = -(i.f a ≫ hM.hom a c ≫ q.f c ≫ Q.d c a) := by
  have c₁ := contraction_comm hM a b c hab hca
  rw [← i.comm_assoc, ← assoc (M.d a b), eq_sub_of_add_eq c₁.symm]
  simp only [sub_comp, id_comp, assoc, comp_sub, S.i_q, zero_sub, q.comm]

omit [HasBinaryBiproducts V] in
/-- `θ = s d t` anticommutes with the differentials. -/
@[reassoc]
lemma s_d_t_d (a b c : ℤ) :
    S.s a ≫ M.d a b ≫ S.t b ≫ K.d b c = -(Q.d a b ≫ S.s b ≫ M.d b c ≫ S.t c) := by
  have e : S.t b ≫ K.d b c = M.d b c ≫ S.t c - q.f b ≫ S.s b ≫ M.d b c ≫ S.t c :=
    eq_sub_of_add_eq (S.d_t b c).symm
  rw [e, comp_sub, comp_sub, M.d_comp_d_assoc, ← q.comm_assoc, S.sq_assoc]
  simp only [zero_comp, comp_zero, zero_sub]

/-- **Two-out-of-three, left**: if `M` and `Q` are contractible, so is `K`. -/
def contractionLeft (hM : Homotopy (𝟙 M) 0) (hQ : Homotopy (𝟙 Q) 0) : Homotopy (𝟙 K) 0 :=
  homotopyCongr (Homotopy.nullHomotopy' fun a b _ ↦ i.f a ≫ hM.hom a b ≫ S.t b -
    i.f a ≫ hM.hom a b ≫ q.f b ≫ hQ.hom b (b + 1) ≫ S.s (b + 1) ≫ M.d (b + 1) b ≫ S.t b) (by
      ext n
      rw [Homotopy.nullHomotopicMap'_f (down_rel_succ n) (down_rel_pred n)]
      have c₁ := contraction_comm hM n (n - 1) (n + 1) (down_rel_pred n) (down_rel_succ n)
      have c₂ := contraction_comm hQ (n + 1) n (n + 1 + 1) (down_rel_succ n)
        (down_rel_succ (n + 1))
      have e₁ : S.t (n + 1) ≫ K.d (n + 1) n = M.d (n + 1) n ≫ S.t n -
          q.f (n + 1) ≫ S.s (n + 1) ≫ M.d (n + 1) n ≫ S.t n :=
        eq_sub_of_add_eq (S.d_t (n + 1) n).symm
      have I : K.d n (n - 1) ≫ i.f (n - 1) ≫ hM.hom (n - 1) n ≫ S.t n +
          i.f n ≫ hM.hom n (n + 1) ≫ S.t (n + 1) ≫ K.d (n + 1) n = 𝟙 _ -
          i.f n ≫ hM.hom n (n + 1) ≫ q.f (n + 1) ≫ S.s (n + 1) ≫ M.d (n + 1) n ≫ S.t n := by
        rw [← i.comm_assoc, e₁, ← assoc (M.d n (n - 1)), eq_sub_of_add_eq c₁.symm]
        simp only [sub_comp, comp_sub, assoc, id_comp, S.it]
        abel
      have II : K.d n (n - 1) ≫ i.f (n - 1) ≫ hM.hom (n - 1) n ≫ q.f n ≫ hQ.hom n (n + 1) ≫
          S.s (n + 1) ≫ M.d (n + 1) n ≫ S.t n + i.f n ≫ hM.hom n (n + 1) ≫ q.f (n + 1) ≫
          hQ.hom (n + 1) (n + 1 + 1) ≫ S.s (n + 1 + 1) ≫ M.d (n + 1 + 1) (n + 1) ≫ S.t (n + 1) ≫
          K.d (n + 1) n = -(i.f n ≫ hM.hom n (n + 1) ≫ q.f (n + 1) ≫ S.s (n + 1) ≫
          M.d (n + 1) n ≫ S.t n) := by
        rw [S.d_i_h_q_assoc hM n (n - 1) (n + 1) (down_rel_pred n) (down_rel_succ n),
          S.s_d_t_d]
        conv_rhs => rw [← id_comp (S.s (n + 1)), c₂]
        simp only [add_comp, comp_add, assoc, neg_comp, comp_neg]
        abel
      simp only [comp_sub, sub_comp, assoc, id_f]
      rw [sub_add_sub_comm, I, II]
      abel) (by simp only)

/-- **Two-out-of-three, right**: if `K` and `M` are contractible, so is `Q`. -/
def contractionRight (hK : Homotopy (𝟙 K) 0) (hM : Homotopy (𝟙 M) 0) : Homotopy (𝟙 Q) 0 :=
  homotopyCongr (Homotopy.nullHomotopy' fun a b _ ↦ S.s a ≫ hM.hom a b ≫ q.f b -
    S.s a ≫ M.d a (a - 1) ≫ S.t (a - 1) ≫ hK.hom (a - 1) a ≫ i.f a ≫ hM.hom a b ≫ q.f b) (by
      ext n
      rw [Homotopy.nullHomotopicMap'_f (down_rel_succ n) (down_rel_pred n)]
      have c₁ := contraction_comm hM n (n - 1) (n + 1) (down_rel_pred n) (down_rel_succ n)
      have c₃ := contraction_comm hK (n - 1) (n - 1 - 1) n (down_rel_pred (n - 1))
        (down_rel_pred n)
      have e₁ : Q.d n (n - 1) ≫ S.s (n - 1) = S.s n ≫ M.d n (n - 1) -
          S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ i.f (n - 1) :=
        eq_sub_of_add_eq (S.s_d n (n - 1)).symm
      have I : Q.d n (n - 1) ≫ S.s (n - 1) ≫ hM.hom (n - 1) n ≫ q.f n +
          S.s n ≫ hM.hom n (n + 1) ≫ q.f (n + 1) ≫ Q.d (n + 1) n = 𝟙 _ -
          S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ i.f (n - 1) ≫ hM.hom (n - 1) n ≫ q.f n := by
        rw [← assoc, e₁, q.comm, ← assoc (hM.hom n (n + 1)), ← assoc (S.s n),
          eq_sub_of_add_eq' c₁.symm]
        simp only [sub_comp, comp_sub, assoc, id_comp, S.sq]
        abel
      have e₂ : Q.d n (n - 1) ≫ S.s (n - 1) ≫ M.d (n - 1) (n - 1 - 1) ≫ S.t (n - 1 - 1) =
          -(S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ K.d (n - 1) (n - 1 - 1)) := by
        rw [S.s_d_t_d, neg_neg]
      have e₃ : i.f n ≫ hM.hom n (n + 1) ≫ q.f (n + 1) ≫ Q.d (n + 1) n =
          -(K.d n (n - 1) ≫ i.f (n - 1) ≫ hM.hom (n - 1) n ≫ q.f n) := by
        rw [S.d_i_h_q hM n (n - 1) (n + 1) (down_rel_pred n) (down_rel_succ n), neg_neg]
      have II : Q.d n (n - 1) ≫ S.s (n - 1) ≫ M.d (n - 1) (n - 1 - 1) ≫ S.t (n - 1 - 1) ≫
          hK.hom (n - 1 - 1) (n - 1) ≫ i.f (n - 1) ≫ hM.hom (n - 1) n ≫ q.f n +
          S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n ≫ hM.hom n (n + 1) ≫
          q.f (n + 1) ≫ Q.d (n + 1) n = -(S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ i.f (n - 1) ≫
          hM.hom (n - 1) n ≫ q.f n) := by
        rw [e₃, reassoc_of% e₂]
        conv_rhs => rw [← id_comp (i.f (n - 1)), c₃]
        simp only [add_comp, comp_add, assoc, neg_comp, comp_neg]
        abel
      simp only [comp_sub, sub_comp, assoc, id_f]
      rw [sub_add_sub_comm, I, II]
      abel) (by simp only)

end DegreewiseSplit

end DegreewiseSplit



section Ladder

variable {K M Q K' M' Q' : ChainComplex V ℤ} {i : K ⟶ M} {q : M ⟶ Q} {i' : K' ⟶ M'}
  {q' : M' ⟶ Q'} (S : DegreewiseSplit i q) (S' : DegreewiseSplit i' q')

/-- The cones of a strictly commuting ladder of degreewise split sequences form a degreewise split
sequence `0 ⟶ Cone(l) ⟶ Cone(m) ⟶ Cone(r) ⟶ 0`. -/
@[simps]
def DegreewiseSplit.cone {l : K ⟶ K'} {m : M ⟶ M'} {r : Q ⟶ Q'} (h₁ : i ≫ m = l ≫ i')
    (h₂ : q ≫ r = m ≫ q') :
    DegreewiseSplit (coneMap (j := l) (j' := m) i i' h₁) (coneMap (j := m) (j' := r) q q' h₂) where
  t n := fstX m n (n - 1) (down_rel_pred n) ≫ S.t (n - 1) ≫ inlX l (n - 1) n (down_rel_pred n) +
    sndX m n ≫ S'.t n ≫ inrX l n
  s n := fstX r n (n - 1) (down_rel_pred n) ≫ S.s (n - 1) ≫ inlX m (n - 1) n (down_rel_pred n) +
    sndX r n ≫ S'.s n ≫ inrX m n
  it n := by apply ext_from_X l (n - 1) n (down_rel_pred n) <;> simp
  sq n := by apply ext_from_X r (n - 1) n (down_rel_pred n) <;> simp
  total n := by
    apply ext_from_X m (n - 1) n (down_rel_pred n)
    · simp only [homotopyCofiber_X, add_comp, assoc, inlX_coneMap_f, inrX_coneMap_f, comp_add,
        coneMap_f_fstX_assoc, coneMap_f_sndX_assoc, inlX_fstX_assoc, inlX_sndX_assoc, zero_comp,
        add_zero, total_assoc, comp_id]
    · simp only [homotopyCofiber_X, add_comp, assoc, inlX_coneMap_f, inrX_coneMap_f, comp_add,
        coneMap_f_fstX_assoc, coneMap_f_sndX_assoc, inrX_fstX_assoc, zero_comp, inrX_sndX_assoc,
        zero_add, total_assoc, comp_id]

/-- **Two-out-of-three (R2), left**: for a strictly commuting ladder of degreewise split
sequences whose middle and right maps are homotopy equivalences, the left map `l` is one
(cubical-review fix 4: via `0 ⟶ Cone(l) ⟶ Cone(m) ⟶ Cone(r) ⟶ 0`). -/
def homotopyEquivLeft (em : HomotopyEquiv M M') (er : HomotopyEquiv Q Q') (l : K ⟶ K')
    (h₁ : i ≫ em.hom = l ≫ i') (h₂ : q ≫ er.hom = em.hom ≫ q') : HomotopyEquiv K K' :=
  homotopyEquivOfCone ((S.cone S' h₁ h₂).contractionLeft (coneContraction em)
    (coneContraction er))

@[simp]
lemma homotopyEquivLeft_hom (em : HomotopyEquiv M M') (er : HomotopyEquiv Q Q') (l : K ⟶ K')
    (h₁ : i ≫ em.hom = l ≫ i') (h₂ : q ≫ er.hom = em.hom ≫ q') :
    (homotopyEquivLeft S S' em er l h₁ h₂).hom = l := rfl

/-- **Two-out-of-three (R2), right**: if the left and middle maps of the ladder are homotopy
equivalences, so is the right map `r`. -/
def homotopyEquivRight (el : HomotopyEquiv K K') (em : HomotopyEquiv M M') (r : Q ⟶ Q')
    (h₁ : i ≫ em.hom = el.hom ≫ i') (h₂ : q ≫ r = em.hom ≫ q') : HomotopyEquiv Q Q' :=
  homotopyEquivOfCone ((S.cone S' h₁ h₂).contractionRight (coneContraction el)
    (coneContraction em))

@[simp]
lemma homotopyEquivRight_hom (el : HomotopyEquiv K K') (em : HomotopyEquiv M M') (r : Q ⟶ Q')
    (h₁ : i ≫ em.hom = el.hom ≫ i') (h₂ : q ≫ r = em.hom ≫ q') :
    (homotopyEquivRight S S' el em r h₁ h₂).hom = r := rfl

end Ladder

section SplitMono

variable {C D R : ChainComplex V ℤ} {j : C ⟶ D} {q : D ⟶ R} (S : DegreewiseSplit j q)

/-- The projection `Cone(j) ⟶ R = D/C`, `(x, c) ↦ q x`. -/
@[simps]
def coneToCoker : cone j ⟶ R where
  f n := sndX j n ≫ q.f n
  comm' n n' h := by simp only [homotopyCofiber_X, assoc, Hom.comm, homotopyCofiber_d,
      d_sndX_assoc j n n' h, add_comp, S.i_q, comp_zero, zero_add]

/-- The inverse `τ = (s, -e)` with `je = d s - s d` (l. 1009). -/
@[simps]
def cokerToCone : R ⟶ cone j where
  f n := S.s n ≫ inrX j n - (S.s n ≫ D.d n (n - 1) ≫ S.t (n - 1)) ≫ inlX j (n - 1) n
    (down_rel_pred n)
  comm' n n' h := by
    obtain rfl : n' = n - 1 := by simp only [ComplexShape.down_Rel] at h; omega
    apply ext_to_X j (n - 1) (n - 1 - 1) (down_rel_pred _)
    · simp only [homotopyCofiber_X, assoc, homotopyCofiber_d, sub_comp, inrX_d, inrX_fstX,
        comp_zero, d_fstX j n (n - 1) (n - 1 - 1) h (down_rel_pred _), comp_neg, inlX_fstX_assoc,
        S.s_d_t_d, neg_neg, zero_sub, comp_sub, inlX_fstX, comp_id]
    · simp only [homotopyCofiber_X, assoc, homotopyCofiber_d, sub_comp, inrX_d, inrX_sndX, comp_id,
        S.s_d n (n - 1), d_sndX j n (n - 1) h, comp_add, inlX_fstX_assoc, inlX_sndX_assoc,
        zero_comp, add_zero, add_sub_cancel_right, comp_sub, inlX_sndX, comp_zero, sub_zero]

lemma cokerToCone_coneToCoker : cokerToCone S ≫ coneToCoker S = 𝟙 R := by
  ext n; simp only [comp_f, homotopyCofiber_X, cokerToCone_f, assoc, coneToCoker_f, sub_comp,
      inrX_sndX_assoc, DegreewiseSplit.sq, inlX_sndX_assoc, zero_comp, comp_zero, sub_zero, id_f]

/-- **The cone of a degreewise split mono is its cokernel**: `Cone(j) ⟶ D/C` is a homotopy
equivalence, with homotopy `h = k(1 - τq)`, `k(x, c) = (0, t x)` (l. 1009–1013). -/
def coneToCokerEquiv : HomotopyEquiv (cone j) R where
  hom := coneToCoker S
  inv := cokerToCone S
  homotopyHomInvId := homotopyCongr ((Homotopy.nullHomotopy' fun a b h ↦
    -(sndX j a ≫ S.t a ≫ inlX j a b h)).add (Homotopy.refl (𝟙 (cone j)))) (by
      ext n
      rw [add_f_apply, Homotopy.nullHomotopicMap'_f (down_rel_succ n) (down_rel_pred n)]
      apply ext_from_X j (n - 1) n (down_rel_pred n)
      · apply ext_to_X j n (n - 1) (down_rel_pred n)
        · simp only [homotopyCofiber_X, homotopyCofiber_d, comp_neg, neg_comp, assoc, id_f,
            comp_add, inlX_d_assoc j n (n - 1) (n - 1 - 1) (down_rel_pred n) (down_rel_pred _),
            add_comp, inlX_sndX_assoc, zero_comp, comp_zero, neg_zero, inrX_sndX_assoc,
            DegreewiseSplit.it_assoc, zero_add, add_zero, comp_id, neg_add_cancel, comp_f,
            coneToCoker_f, cokerToCone_f, comp_sub, sub_self]
        · simp only [homotopyCofiber_X, homotopyCofiber_d, comp_neg, neg_comp, assoc, id_f,
            comp_add, inlX_d_assoc j n (n - 1) (n - 1 - 1) (down_rel_pred n) (down_rel_pred _),
            add_comp, inlX_sndX_assoc, zero_comp, comp_zero, neg_zero, inrX_sndX_assoc,
            DegreewiseSplit.it_assoc, zero_add, add_zero, comp_id, neg_add_cancel, comp_f,
            coneToCoker_f, cokerToCone_f, comp_sub, sub_self]
      · apply ext_to_X j n (n - 1) (down_rel_pred n)
        · simp only [homotopyCofiber_X, homotopyCofiber_d, comp_neg, neg_comp, assoc, id_f,
            comp_add, inrX_d_assoc, inrX_sndX_assoc, comp_id, add_comp, inlX_fstX,
            d_fstX j _ _ _ (down_rel_succ n) (down_rel_pred n), inlX_fstX_assoc, neg_neg,
            inrX_fstX, add_zero, comp_f, coneToCoker_f, cokerToCone_f, comp_sub, sub_comp,
            comp_zero, zero_sub]
          nth_rewrite 1 [S.d_t n (n - 1)]
          abel
        · simp only [homotopyCofiber_X, homotopyCofiber_d, comp_neg, neg_comp, assoc, id_f,
            comp_add, inrX_d_assoc, inrX_sndX_assoc, comp_id, add_comp, inlX_sndX, comp_zero,
            neg_zero, d_sndX j _ _ (down_rel_succ n), inlX_fstX_assoc, inlX_sndX_assoc, zero_comp,
            add_zero, zero_add, inrX_sndX, comp_f, coneToCoker_f, cokerToCone_f, comp_sub,
            sub_comp, sub_zero]
          rw [← S.total n]
          abel) (zero_add _)
  homotopyInvHomId := Homotopy.ofEq (cokerToCone_coneToCoker S)

end SplitMono

section Dual

open HSFormal.Compression

variable (J : StrictInvolution V) (N : ℤ)

omit [HasBinaryBiproducts V] in
/-- The `N`-dual of a degreewise split sequence `0 ⟶ K ⟶ M ⟶ Q ⟶ 0` is the degreewise split
sequence `0 ⟶ Q^{N-*} ⟶ M^{N-*} ⟶ K^{N-*} ⟶ 0`. -/
@[simps]
def DegreewiseSplit.dual {K M Q : ChainComplex V ℤ} {i : K ⟶ M} {q : M ⟶ Q}
    (S : DegreewiseSplit i q) : DegreewiseSplit (dualHom J N q) (dualHom J N i) where
  t n := J.star (S.s (N - n))
  s n := J.star (S.t (N - n))
  it n := by simp only [dualComplex_X, dualHom_f, ← J.star_comp, sq, StrictInvolution.star_id]
  sq n := by simp only [dualComplex_X, dualHom_f, ← J.star_comp, it, StrictInvolution.star_id]
  total n := by
    simp only [dualHom_f, ← J.star_comp, ← J.star_add]
    rw [add_comm, S.total]
    exact J.star_id _

omit [HasBinaryBiproducts V] in
/-- The dual `Y^{N-*} ≃ X^{N-*}` of a homotopy equivalence. -/
@[simps]
def dualHomotopyEquiv {X Y : ChainComplex V ℤ} (e : HomotopyEquiv X Y) :
    HomotopyEquiv (dualComplex J N Y) (dualComplex J N X) where
  hom := dualHom J N e.hom
  inv := dualHom J N e.inv
  homotopyHomInvId := homotopyCongr (dualHomotopy J N e.homotopyInvHomId) (by simp) (by simp)
  homotopyInvHomId := homotopyCongr (dualHomotopy J N e.homotopyHomInvId) (by simp) (by simp)

end Dual

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.CZ
section _Consolidated_002

@[expose] public section

/-!
# The bounded category `C_ℤ(A)` (lower L-theory model, module 1)

For an `InvCat` `A`, the bounded category `C_ℤ(A)` of [PW85] ([Ran92, §§4, 15]):

* objects `X = (X_v)_{v ∈ ℤ}` are arbitrary `ℤ`-indexed families of objects of `A` (every point of
  `ℤ` carries one object, so local finiteness is automatic);
* morphisms `f : X ⟶ Y` are matrices `f w v : X_v ⟶ Y_w` (target index first) of bounded
  propagation: `∃ b, |w - v| > b → f w v = 0` (`PropLE`);
* composition is the matrix product `(f ≫ g) u v = ∑ᶠ w, f w v ≫ g u w`, a finite sum since `f`
  is bounded; `matComp_eq_sum_left`/`matComp_eq_sum_right` evaluate it over explicit windows;
* biproducts and unitary bicones are pointwise (`biconeOf`, `unitaryBicone`); the involution is
  the entrywise transpose `(f^*) v w = (f w v)^*`.

`InvCat.cz A` packages this as an `InvCat`.  The functoriality `CZ.map`, its laws, the iterates
`InvCat.czIter` and `CZ.mapIter` are in `Model/CZFunctor.lean`.

The API is stated for `CZ.Obj A`; `InvCat.cz` is reducible, so it applies verbatim to `A.cz`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HSFormal.Compression

noncomputable section

namespace CZ

variable (A : InvCat)

/-- An object of `C_ℤ(A)`: an object of `A` at every `v : ℤ`. -/
@[ext]
structure Obj where
  /-- The object at position `v`. -/
  obj : ℤ → A

variable {A}

/-- Raw matrices `f w v : X v ⟶ Y w` (target index first). -/
abbrev Mat (X Y : Obj A) : Type := ∀ w v : ℤ, X.obj v ⟶ Y.obj w

/-- `f` has propagation at most `b`. -/
def PropLE {X Y : Obj A} (f : Mat X Y) (b : ℕ) : Prop :=
  ∀ w v, (b : ℤ) < |w - v| → f w v = 0

/-! ### Windows and propagation bounds -/

/-- The window `[v - b, v + b]`. -/
def window (v : ℤ) (b : ℕ) : Finset ℤ := Finset.Icc (v - b) (v + b)

lemma lt_abs_of_notMem_window {v w : ℤ} {b : ℕ} (h : w ∉ window v b) : (b : ℤ) < |w - v| := by
  simp only [window, Finset.mem_Icc, not_and_or, not_le] at h
  rw [lt_abs]; omega

lemma lt_abs_of_notMem_window' {v w : ℤ} {b : ℕ} (h : w ∉ window v b) : (b : ℤ) < |v - w| := by
  rw [abs_sub_comm]; exact lt_abs_of_notMem_window h

variable {X Y Z T : Obj A}

namespace PropLE

variable {f g : Mat X Y} {b c : ℕ}

lemma mono (hf : PropLE f b) (h : b ≤ c) : PropLE f c := fun w v hwv ↦
  hf w v (lt_of_le_of_lt (by exact_mod_cast h) hwv)

lemma zero (b : ℕ) : PropLE (0 : Mat X Y) b := fun _ _ _ ↦ rfl

lemma add (hf : PropLE f b) (hg : PropLE g c) : PropLE (f + g) (max b c) := fun w v h ↦ by
  change f w v + g w v = 0
  rw [(hf.mono (le_max_left b c)) w v h, (hg.mono (le_max_right b c)) w v h, add_zero]

lemma smul (r : ℚ) (hf : PropLE f b) : PropLE (r • f) b := fun w v h ↦ by
  change r • f w v = 0
  rw [hf w v h, smul_zero]

/-- Entries outside the window of a column vanish. -/
lemma eq_zero_col (hf : PropLE f b) {w v : ℤ} (h : w ∉ window v b) : f w v = 0 :=
  hf w v (lt_abs_of_notMem_window h)

/-- Entries outside the window of a row vanish. -/
lemma eq_zero_row (hf : PropLE f b) {w v : ℤ} (h : v ∉ window w b) : f w v = 0 :=
  hf w v (lt_abs_of_notMem_window' h)

end PropLE

/-- Bounded matrices form a `ℚ`-submodule. -/
def boundedSubmodule (X Y : Obj A) : Submodule ℚ (Mat X Y) where
  carrier := {f | ∃ b, PropLE f b}
  zero_mem' := ⟨0, PropLE.zero 0⟩
  add_mem' := fun ⟨_, hf⟩ ⟨_, hg⟩ ↦ ⟨_, hf.add hg⟩
  smul_mem' r _ := fun ⟨_, hf⟩ ↦ ⟨_, hf.smul r⟩

lemma mem_boundedSubmodule {f : Mat X Y} : f ∈ boundedSubmodule X Y ↔ ∃ b, PropLE f b :=
  Iff.rfl

/-! ### Matrix product -/

/-- Matrix product `(f ≫ g) u v = ∑ᶠ w, f w v ≫ g u w`. -/
def matComp (f : Mat X Y) (g : Mat Y Z) : Mat X Z :=
  fun u v ↦ ∑ᶠ w, f w v ≫ g u w

/-- The product over any window containing all nonzero terms. -/
lemma matComp_eq_sum {f : Mat X Y} {g : Mat Y Z} {u v : ℤ} (s : Finset ℤ)
    (h : ∀ w ∉ s, f w v ≫ g u w = 0) : matComp f g u v = ∑ w ∈ s, f w v ≫ g u w :=
  finsum_eq_sum_of_support_subset _ fun w hw ↦ by
    by_contra hs
    exact (Function.mem_support.mp hw) (h w hs)

/-- The product, using the bound of the left factor (window around the column). -/
lemma matComp_eq_sum_left {f : Mat X Y} {b : ℕ} (hf : PropLE f b) (g : Mat Y Z) (u v : ℤ) :
    matComp f g u v = ∑ w ∈ window v b, f w v ≫ g u w :=
  matComp_eq_sum _ fun _ hw ↦ by rw [hf.eq_zero_col hw, zero_comp]

/-- The product, using the bound of the right factor (window around the row). -/
lemma matComp_eq_sum_right (f : Mat X Y) {g : Mat Y Z} {b : ℕ} (hg : PropLE g b) (u v : ℤ) :
    matComp f g u v = ∑ w ∈ window u b, f w v ≫ g u w :=
  matComp_eq_sum _ fun _ hw ↦ by rw [hg.eq_zero_row hw, comp_zero]

/-- The rows of a bounded matrix meeting a column are finite. -/
lemma finite_support_comp (f : boundedSubmodule X Y) (g : Mat Y Z) (u v : ℤ) :
    (Function.support fun w ↦ f.1 w v ≫ g u w).Finite := by
  obtain ⟨b, hb⟩ := f.2
  refine (window v b).finite_toSet.subset fun w hw ↦ ?_
  by_contra h
  exact (Function.mem_support.mp hw) (by rw [hb.eq_zero_col h, zero_comp])

lemma PropLE.matComp {f : Mat X Y} {g : Mat Y Z} {b c : ℕ} (hf : PropLE f b) (hg : PropLE g c) :
    PropLE (matComp f g) (b + c) := fun u v h ↦ by
  rw [matComp_eq_sum_left hf]
  refine Finset.sum_eq_zero fun w hw ↦ ?_
  refine (hg u w ?_).symm ▸ comp_zero
  simp only [window, Finset.mem_Icc] at hw
  push_cast at h
  rw [lt_abs] at h ⊢
  omega

lemma matComp_mem (f : boundedSubmodule X Y) (g : boundedSubmodule Y Z) :
    matComp f.1 g.1 ∈ boundedSubmodule X Z := by
  obtain ⟨b, hb⟩ := f.2
  obtain ⟨c, hc⟩ := g.2
  exact ⟨_, hb.matComp hc⟩

/-- Associativity; only the outer factors need to be bounded. -/
lemma matComp_assoc {f : Mat X Y} {h : Mat Z T} {b c : ℕ} (hf : PropLE f b) (g : Mat Y Z)
    (hh : PropLE h c) : matComp (matComp f g) h = matComp f (matComp g h) := by
  funext u v
  rw [matComp_eq_sum_right _ hh, matComp_eq_sum_left hf]
  simp_rw [matComp_eq_sum_left hf, matComp_eq_sum_right _ hh, Preadditive.sum_comp, Preadditive.comp_sum,
    Category.assoc]
  exact Finset.sum_comm

lemma matComp_add_left (f f' : Mat X Y) {g : Mat Y Z} {b : ℕ} (hg : PropLE g b) :
    matComp (f + f') g = matComp f g + matComp f' g := by
  funext u v
  simp only [matComp_eq_sum_right _ hg, Pi.add_apply, add_comp, Finset.sum_add_distrib]

lemma matComp_add_right {f : Mat X Y} {b : ℕ} (hf : PropLE f b) (g g' : Mat Y Z) :
    matComp f (g + g') = matComp f g + matComp f g' := by
  funext u v
  simp only [matComp_eq_sum_left hf, Pi.add_apply, comp_add, Finset.sum_add_distrib]

lemma matComp_smul_left (r : ℚ) (f : Mat X Y) {g : Mat Y Z} {b : ℕ} (hg : PropLE g b) :
    matComp (r • f) g = r • matComp f g := by
  funext u v
  simp only [matComp_eq_sum_right _ hg, Pi.smul_apply, Linear.smul_comp, Finset.smul_sum]

lemma matComp_smul_right {f : Mat X Y} {b : ℕ} (hf : PropLE f b) (r : ℚ) (g : Mat Y Z) :
    matComp f (r • g) = r • matComp f g := by
  funext u v
  simp only [matComp_eq_sum_left hf, Pi.smul_apply, Linear.comp_smul, Finset.smul_sum]

/-! ### Diagonal matrices -/

/-- The diagonal matrix with entries `d v`. -/
def diagMat (d : ∀ v, X.obj v ⟶ Y.obj v) : Mat X Y :=
  fun w v ↦ if h : v = w then d v ≫ eqToHom (congrArg Y.obj h) else 0

lemma diagMat_self (d : ∀ v, X.obj v ⟶ Y.obj v) (v : ℤ) : diagMat d v v = d v := by
  rw [diagMat, dite_eq_left rfl, eqToHom_refl, comp_id]

lemma diagMat_ne (d : ∀ v, X.obj v ⟶ Y.obj v) {w v : ℤ} (h : v ≠ w) : diagMat d w v = 0 :=
  dite_eq_right h

lemma propLE_diagMat (d : ∀ v, X.obj v ⟶ Y.obj v) : PropLE (diagMat d) 0 := fun w v h ↦
  diagMat_ne d fun hvw ↦ by subst hvw; simp only [CharP.cast_eq_zero, sub_self, abs_zero,
      lt_self_iff_false] at h

lemma diagMat_matComp (d : ∀ v, X.obj v ⟶ Y.obj v) (g : Mat Y Z) :
    matComp (diagMat d) g = fun u v ↦ d v ≫ g u v := by
  funext u v
  rw [matComp_eq_sum {v} fun w hw ↦ by
    rw [diagMat_ne d (Ne.symm (Finset.notMem_singleton.mp hw)), zero_comp],
    Finset.sum_singleton, diagMat_self]

lemma matComp_diagMat (f : Mat X Y) (e : ∀ v, Y.obj v ⟶ Z.obj v) :
    matComp f (diagMat e) = fun u v ↦ f u v ≫ e u := by
  funext u v
  rw [matComp_eq_sum {u} fun w hw ↦ by
    rw [diagMat_ne e (Finset.notMem_singleton.mp hw), comp_zero],
    Finset.sum_singleton, diagMat_self]

/-- The identity matrix. -/
def matId (X : Obj A) : Mat X X := diagMat fun v ↦ 𝟙 (X.obj v)

lemma matId_matComp (f : Mat X Y) : matComp (matId X) f = f := by
  rw [matId, diagMat_matComp]; exact funext fun u ↦ funext fun v ↦ id_comp (f u v)

lemma matComp_matId (f : Mat X Y) : matComp f (matId Y) = f := by
  rw [matId, matComp_diagMat]; exact funext fun u ↦ funext fun v ↦ comp_id (f u v)

/-! ### The category -/

instance category : SmallCategory (Obj A) where
  Hom X Y := boundedSubmodule X Y
  id X := ⟨matId X, ⟨0, propLE_diagMat _⟩⟩
  comp f g := ⟨matComp f.1 g.1, matComp_mem f g⟩
  id_comp f := Subtype.ext (matId_matComp f.1)
  comp_id f := Subtype.ext (matComp_matId f.1)
  assoc f g h := Subtype.ext <| by
    obtain ⟨b, hb⟩ := f.2
    obtain ⟨c, hc⟩ := h.2
    exact matComp_assoc hb g.1 hc

lemma comp_mat (f : X ⟶ Y) (g : Y ⟶ Z) : (f ≫ g).1 = matComp f.1 g.1 := rfl

lemma id_mat (X : Obj A) : (𝟙 X : X ⟶ X).1 = matId X := rfl

/-- The entries of a composite, as a `finsum`. -/
lemma comp_apply (f : X ⟶ Y) (g : Y ⟶ Z) (u v : ℤ) :
    (f ≫ g).1 u v = ∑ᶠ w, f.1 w v ≫ g.1 u w := rfl

@[ext]
lemma hom_ext {f g : X ⟶ Y} (h : ∀ w v, f.1 w v = g.1 w v) : f = g :=
  Subtype.ext (funext fun w ↦ funext fun v ↦ h w v)

/-- A bounded matrix as a morphism. -/
def homMk (f : Mat X Y) (b : ℕ) (hf : PropLE f b) : X ⟶ Y := ⟨f, b, hf⟩

@[simp] lemma homMk_apply (f : Mat X Y) (b : ℕ) (hf : PropLE f b) (w v : ℤ) :
    (homMk f b hf).1 w v = f w v := rfl

lemma exists_propLE (f : X ⟶ Y) : ∃ b, PropLE f.1 b := f.2

/-- The entries of a composite over the window of the left factor's bound. -/
lemma comp_apply_left (f : X ⟶ Y) {b : ℕ} (hf : PropLE f.1 b) (g : Y ⟶ Z) (u v : ℤ) :
    (f ≫ g).1 u v = ∑ w ∈ window v b, f.1 w v ≫ g.1 u w :=
  matComp_eq_sum_left hf g.1 u v

/-- The entries of a composite over the window of the right factor's bound. -/
lemma comp_apply_right (f : X ⟶ Y) (g : Y ⟶ Z) {b : ℕ} (hg : PropLE g.1 b) (u v : ℤ) :
    (f ≫ g).1 u v = ∑ w ∈ window u b, f.1 w v ≫ g.1 u w :=
  matComp_eq_sum_right f.1 hg u v

instance preadditive : Preadditive (Obj A) where
  homGroup X Y := inferInstanceAs (AddCommGroup (boundedSubmodule X Y))
  add_comp _ _ _ f f' g := Subtype.ext <| by
    obtain ⟨b, hb⟩ := g.2
    exact matComp_add_left f.1 f'.1 hb
  comp_add _ _ _ f g g' := Subtype.ext <| by
    obtain ⟨b, hb⟩ := f.2
    exact matComp_add_right hb g.1 g'.1

instance linear : Linear ℚ (Obj A) where
  homModule X Y := inferInstanceAs (Module ℚ (boundedSubmodule X Y))
  smul_comp _ _ _ r f g := Subtype.ext <| by
    obtain ⟨b, hb⟩ := g.2
    exact matComp_smul_left r f.1 hb
  comp_smul _ _ _ f r g := Subtype.ext <| by
    obtain ⟨b, hb⟩ := f.2
    exact matComp_smul_right hb r g.1

/-- The entry `(w, v)` as an additive map. -/
def entry (X Y : Obj A) (w v : ℤ) : (X ⟶ Y) →+ (X.obj v ⟶ Y.obj w) where
  toFun f := f.1 w v
  map_zero' := rfl
  map_add' _ _ := rfl

@[simp] lemma entry_apply (f : X ⟶ Y) (w v : ℤ) : entry X Y w v f = f.1 w v := rfl

@[simp] lemma zero_apply (w v : ℤ) : (0 : X ⟶ Y).1 w v = 0 := rfl

@[simp] lemma add_apply (f g : X ⟶ Y) (w v : ℤ) : (f + g).1 w v = f.1 w v + g.1 w v := rfl

@[simp] lemma neg_apply (f : X ⟶ Y) (w v : ℤ) : (-f).1 w v = -f.1 w v := rfl

@[simp] lemma sub_apply (f g : X ⟶ Y) (w v : ℤ) : (f - g).1 w v = f.1 w v - g.1 w v := rfl

@[simp] lemma smul_apply (r : ℚ) (f : X ⟶ Y) (w v : ℤ) : (r • f).1 w v = r • f.1 w v := rfl

@[simp] lemma sum_apply {ι : Type*} (s : Finset ι) (f : ι → (X ⟶ Y)) (w v : ℤ) :
    (∑ i ∈ s, f i).1 w v = ∑ i ∈ s, (f i).1 w v :=
  map_sum (entry X Y w v) f s

/-! ### Diagonal morphisms -/

/-- The diagonal morphism with entries `d v`. -/
def diag (d : ∀ v, X.obj v ⟶ Y.obj v) : X ⟶ Y := ⟨diagMat d, 0, propLE_diagMat d⟩

lemma diag_mat (d : ∀ v, X.obj v ⟶ Y.obj v) : (diag d).1 = diagMat d := rfl

@[simp] lemma diag_apply_self (d : ∀ v, X.obj v ⟶ Y.obj v) (v : ℤ) : (diag d).1 v v = d v :=
  diagMat_self d v

lemma diag_apply_ne (d : ∀ v, X.obj v ⟶ Y.obj v) {w v : ℤ} (h : v ≠ w) : (diag d).1 w v = 0 :=
  diagMat_ne d h

@[simp] lemma diag_comp_apply (d : ∀ v, X.obj v ⟶ Y.obj v) (g : Y ⟶ Z) (u v : ℤ) :
    (diag d ≫ g).1 u v = d v ≫ g.1 u v :=
  congrFun (congrFun (diagMat_matComp d g.1) u) v

@[simp] lemma comp_diag_apply (f : X ⟶ Y) (e : ∀ v, Y.obj v ⟶ Z.obj v) (u v : ℤ) :
    (f ≫ diag e).1 u v = f.1 u v ≫ e u :=
  congrFun (congrFun (matComp_diagMat f.1 e) u) v

lemma diag_ext {d d' : ∀ v, X.obj v ⟶ Y.obj v} (h : ∀ v, d v = d' v) : diag d = diag d' :=
  congrArg diag (funext h)

lemma diag_id (X : Obj A) : diag (fun v ↦ 𝟙 (X.obj v)) = 𝟙 X := rfl

lemma diag_comp_diag (d : ∀ v, X.obj v ⟶ Y.obj v) (e : ∀ v, Y.obj v ⟶ Z.obj v) :
    diag d ≫ diag e = diag fun v ↦ d v ≫ e v := by
  ext w v
  rw [diag_comp_apply]
  by_cases h : v = w
  · subst h; rw [diag_apply_self, diag_apply_self]
  · rw [diag_apply_ne _ h, diag_apply_ne _ h, comp_zero]

lemma diag_entrywise {d : ∀ v, X.obj v ⟶ Y.obj v} {f : X ⟶ Y}
    (h : ∀ v, d v = f.1 v v) (h' : ∀ w v, v ≠ w → f.1 w v = 0) : diag d = f := by
  ext w v
  by_cases hvw : v = w
  · subst hvw; rw [diag_apply_self, h]
  · rw [diag_apply_ne _ hvw, h' w v hvw]

lemma diag_zero : diag (fun v ↦ (0 : X.obj v ⟶ Y.obj v)) = 0 :=
  diag_entrywise (fun _ ↦ rfl) fun _ _ _ ↦ rfl

lemma diag_add (d e : ∀ v, X.obj v ⟶ Y.obj v) : diag (fun v ↦ d v + e v) = diag d + diag e :=
  diag_entrywise (fun v ↦ by simp) fun w v h ↦ by simp [diag_apply_ne _ h]

lemma diag_neg (d : ∀ v, X.obj v ⟶ Y.obj v) : diag (fun v ↦ -d v) = -diag d :=
  diag_entrywise (fun v ↦ by simp) fun w v h ↦ by simp [diag_apply_ne _ h]

lemma diag_smul (r : ℚ) (d : ∀ v, X.obj v ⟶ Y.obj v) : diag (fun v ↦ r • d v) = r • diag d :=
  diag_entrywise (fun v ↦ by simp) fun w v h ↦ by simp [diag_apply_ne _ h]

lemma diag_sum {ι : Type*} (s : Finset ι) (d : ι → ∀ v, X.obj v ⟶ Y.obj v) :
    diag (fun v ↦ ∑ i ∈ s, d i v) = ∑ i ∈ s, diag (d i) :=
  diag_entrywise (fun v ↦ by simp) fun w v h ↦ by simp [diag_apply_ne _ h]

/-- The diagonal isomorphism with components `e v`. -/
@[simps]
def diagIso (e : ∀ v, X.obj v ≅ Y.obj v) : X ≅ Y where
  hom := diag fun v ↦ (e v).hom
  inv := diag fun v ↦ (e v).inv
  hom_inv_id := by rw [diag_comp_diag, ← diag_id]; exact diag_ext fun v ↦ (e v).hom_inv_id
  inv_hom_id := by rw [diag_comp_diag, ← diag_id]; exact diag_ext fun v ↦ (e v).inv_hom_id

/-! ### Zero object and biproducts -/

open ZeroObject in
/-- The zero object: `0` at every position. -/
def zeroObj : Obj A := ⟨fun _ ↦ 0⟩

lemma isZero_of_forall {X : Obj A} (h : ∀ v, IsZero (X.obj v)) : IsZero X :=
  (IsZero.iff_id_eq_zero _).mpr (hom_ext fun _ v ↦ (h v).eq_of_src _ _)

open ZeroObject in
instance hasZeroObject : HasZeroObject (Obj A) :=
  ⟨⟨zeroObj, isZero_of_forall fun _ ↦ isZero_zero _⟩⟩

/-- The pointwise bicone of bicones `b v`. -/
@[simps]
def biconeOf (b : ∀ v, BinaryBicone (X.obj v) (Y.obj v)) : BinaryBicone X Y where
  pt := ⟨fun v ↦ (b v).pt⟩
  fst := diag fun v ↦ (b v).fst
  snd := diag fun v ↦ (b v).snd
  inl := diag fun v ↦ (b v).inl
  inr := diag fun v ↦ (b v).inr
  inl_fst := by rw [diag_comp_diag, ← diag_id]; exact diag_ext fun v ↦ (b v).inl_fst
  inl_snd := by rw [diag_comp_diag, ← diag_zero]; exact diag_ext fun v ↦ (b v).inl_snd
  inr_fst := by rw [diag_comp_diag, ← diag_zero]; exact diag_ext fun v ↦ (b v).inr_fst
  inr_snd := by rw [diag_comp_diag, ← diag_id]; exact diag_ext fun v ↦ (b v).inr_snd

/-- Pointwise bilimit bicones form a bilimit bicone. -/
def biconeOfIsBilimit {b : ∀ v, BinaryBicone (X.obj v) (Y.obj v)} (hb : ∀ v, (b v).IsBilimit) :
    (biconeOf b).IsBilimit :=
  isBinaryBilimitOfTotal _ <| by
    simp only [biconeOf_fst, biconeOf_inl, biconeOf_snd, biconeOf_inr]
    erw [diag_comp_diag, diag_comp_diag, ← diag_add, ← diag_id]
    exact diag_ext fun v ↦ IsBilimit.binary_total (hb v)

instance hasBinaryBiproducts : HasBinaryBiproducts (Obj A) :=
  ⟨fun X Y ↦ HasBinaryBiproduct.mk
    ⟨_, biconeOfIsBilimit fun v ↦ (A.unitary (X.obj v) (Y.obj v)).some.isBilimit⟩⟩

instance hasFiniteBiproducts : HasFiniteBiproducts (Obj A) := hasFiniteBiproducts_of_binary

/-! ### The involution -/

/-- Entrywise transpose of matrices: `(starMat f) v w = (f w v)^*`. -/
def starMat (f : Mat X Y) : Mat Y X := fun v w ↦ A.inv.star (f w v)

lemma PropLE.starMat {f : Mat X Y} {b : ℕ} (hf : PropLE f b) : PropLE (starMat f) b :=
  fun v w h ↦ by
    change A.inv.star (f w v) = 0
    rw [hf w v (by rwa [abs_sub_comm]), A.inv.star_zero]

lemma star_finsetSum {P Q : A} {ι : Type*} (s : Finset ι) (f : ι → (P ⟶ Q)) :
    A.inv.star (∑ i ∈ s, f i) = ∑ i ∈ s, A.inv.star (f i) :=
  map_sum (A.inv.starHom P Q) f s

lemma starMat_matComp {f : Mat X Y} {b : ℕ} (hf : PropLE f b) (g : Mat Y Z) :
    starMat (matComp f g) = matComp (starMat g) (starMat f) := by
  funext w v
  change A.inv.star (matComp f g v w) = _
  rw [matComp_eq_sum_left hf, matComp_eq_sum_right _ hf.starMat, star_finsetSum]
  exact Finset.sum_congr rfl fun x _ ↦ A.inv.star_comp _ _

lemma starMat_diagMat (d : ∀ v, X.obj v ⟶ Y.obj v) :
    starMat (diagMat d) = diagMat fun v ↦ A.inv.star (d v) := by
  funext w v
  change A.inv.star (diagMat d v w) = _
  by_cases h : v = w
  · subst h; rw [diagMat_self, diagMat_self]
  · rw [diagMat_ne _ (Ne.symm h), diagMat_ne _ h, A.inv.star_zero]

lemma starMat_mem (f : X ⟶ Y) : starMat f.1 ∈ boundedSubmodule Y X :=
  f.2.elim fun _ hb ↦ ⟨_, hb.starMat⟩

/-- The entrywise transpose of a morphism. -/
def star (f : X ⟶ Y) : Y ⟶ X := ⟨starMat f.1, starMat_mem f⟩

/-- The induced object-fixing strict involution. -/
def involution : StrictInvolution (Obj A) where
  star := star
  star_comp f g := Subtype.ext <| f.2.elim fun _ hb ↦ starMat_matComp hb g.1
  star_id X := Subtype.ext (starMat_diagMat _ |>.trans <| congrArg diagMat <|
    funext fun v ↦ A.inv.star_id (X.obj v))
  star_add _ _ := Subtype.ext <| funext fun _ ↦ funext fun _ ↦ A.inv.star_add _ _
  star_star _ := Subtype.ext <| funext fun _ ↦ funext fun _ ↦ A.inv.star_star _

@[simp] lemma star_apply (f : X ⟶ Y) (w v : ℤ) :
    (involution.star f).1 w v = A.inv.star (f.1 v w) := rfl

lemma star_diag (d : ∀ v, X.obj v ⟶ Y.obj v) :
    involution.star (diag d) = diag fun v ↦ A.inv.star (d v) :=
  Subtype.ext (starMat_diagMat d)

/-- The pointwise unitary bicone. -/
@[simps! toBinaryBicone]
def unitaryBicone (b : ∀ v, UnitaryBicone A.inv (X.obj v) (Y.obj v)) :
    UnitaryBicone involution X Y where
  toBinaryBicone := biconeOf fun v ↦ (b v).toBinaryBicone
  isBilimit := biconeOfIsBilimit fun v ↦ (b v).isBilimit
  star_inl := by
    rw [biconeOf_inl, biconeOf_fst]; erw [star_diag]; exact diag_ext fun v ↦ (b v).star_inl
  star_inr := by
    rw [biconeOf_inr, biconeOf_snd]; erw [star_diag]; exact diag_ext fun v ↦ (b v).star_inr

/-- Pointwise unitary bicones are unitary. -/
lemma unitary (X Y : Obj A) : Nonempty (UnitaryBicone involution X Y) :=
  ⟨unitaryBicone fun v ↦ (A.unitary (X.obj v) (Y.obj v)).some⟩

end CZ

/-- **The bounded category** `C_ℤ(A)` [PW85; Ran92, §§4, 15] as an `InvCat`.  Reducible, so the
`CZ` API (stated for `CZ.Obj A`) applies to `A.cz`. -/
abbrev InvCat.cz (A : InvCat) : InvCat where
  carrier := CZ.Obj A
  inv := CZ.involution
  unitary := CZ.unitary

end

end HSFormal.LTheory

end

end _Consolidated_002
