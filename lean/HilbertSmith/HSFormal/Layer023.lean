/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer007
public import HSFormal.Layer009
public import HSFormal.Layer017
public import HSFormal.Layer019
public import HSFormal.Layer020
public import HSFormal.Layer021

/-!
# `HSFormal.Layer023`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.Cubical.OneDim
section _Consolidated_001

@[expose] public section

/-!
# One-dimensional dualities: graphs, circles, interval pairs (cubical module C3)

On a graph (`oneDim`) the Alexander–Whitney diagonal `Δv = v ⊗ v`, `Δe = src e ⊗ e + e ⊗ tgt e`
is a counital cellular chain map.  For a `1`-cycle `z` the cap `φ₀ = z ∩` sends
`e^* ↦ z_e src e` and `v^* ↦ Σ_{tgt e = v} z_e e`, and the flip homotopy `φ₀ ≃ Tφ₀` is the
cellwise `U = -diag(z)` on edges (`oneDim.flip`).

* The circle `C_m` with `z = Σ e`: `φ₀` is a monomial chain isomorphism
  (`e_k^* ↦ v_k`, `v_k^* ↦ e_{k-1}`) with inverse `b` (`v_k ↦ e_k^*`, `e_k ↦ v_{k+1}^*`), and
  `circle.duality` is the symmetric duality `(φ₀ + Tφ₀)/2` with inverse `b` and homotopies
  `-½ U b`, `-½ b U`.
* The interval pair `(I_{m+1}, ∂)`: the relative cap `F : C^{1-*}(I, ∂I) → C(I)`
  (`e_k^* ↦ v_k`, `v_j^* ↦ e_{j-1}`) is a homotopy equivalence with inverse `g = e_0^* ε`,
  homotopies `-s` (the cone contraction) and `k(e_i^*) = -(v_1^* + ⋯ + v_i^*)`
  (`interval.relDuality`); its transpose `C^{1-*}(I) → C(I, ∂I)` is the opposite pair map
  (`interval.absDuality`).
* The cellular `CP²` (`CPcell`: `e₀, e₂, e₄`, `d = 0`) with the diagonal whose `e₂ ⊗ e₂`
  coefficient in `Δe₄` is `+1` (complex orientation, l. 1093) and `z = e₄`: the cap is the
  antidiagonal `e_{2i}^* ↦ e_{4-2i}`, a strictly symmetric isomorphism (`CPcell.duality`), whose
  middle form is `⟨1⟩` (`CPcell.middleForm_eq`), so `σ = 1` (`CPcell.ratSignature_middleForm`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

namespace BasedComplex

/-! ### Graphs -/

section Graph

variable {V E : Type} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] {src tgt : E → V}

theorem dimLE_oneDim : (oneDim V E src tgt).DimLE 1 := by
  rintro (v | e) <;> simp

/-- The Alexander–Whitney diagonal of a graph. -/
def oneDim.aw : Diagonal (oneDim V E src tgt) where
  f := Matrix.of fun p ρ ↦ match ρ with
    | .inl v => if p.1 = .inl v then (if p.2 = .inl v then 1 else 0) else 0
    | .inr e => (if p.1 = .inl (src e) then (if p.2 = .inr e then 1 else 0) else 0) +
        if p.1 = .inr e then (if p.2 = .inl (tgt e) then 1 else 0) else 0
  deg0 := by
    rintro ⟨x, y⟩ (v | e) h
    · simp only [of_apply] at h
      split_ifs at h with h₁ h₂ <;> simp_all
    · simp only [of_apply] at h
      split_ifs at h with h₁ h₂ h₃ h₄ h₃ h₄ <;> simp_all
  comm := by
    ext ⟨x, y⟩ (v | e) <;> rcases x with a | a <;> rcases y with b | b <;>
      simp [Matrix.mul_apply, Fintype.sum_prod_type, Fintype.sum_sum_type, mul_add, mul_ite,
        Finset.sum_add_distrib, sgn, Matrix.one_apply, diagonal_apply]
    split_ifs <;> simp_all

local notation "𝒢" => oneDim V E src tgt

theorem oneDim.isLeftCounital_aw : IsLeftCounital (oneDim.aw : Diagonal 𝒢) := by
  rintro (w | e) (v | e') <;> simp [oneDim.aw, aug, eq_comm]

theorem oneDim.isRightCounital_aw : IsRightCounital (oneDim.aw : Diagonal 𝒢) := by
  rintro (w | e) (v | e') <;> simp [oneDim.aw, aug, eq_comm]

/-- Without loops the diagonal is cellular. -/
theorem oneDim.isCellular_aw (hloop : ∀ e, src e ≠ tgt e) :
    IsCellular (oneDim.aw : Diagonal 𝒢) := by
  intro Q hQ σ τ ρ h hρ
  rcases ρ with v | e
  · simp only [oneDim.aw, of_apply] at h
    split_ifs at h with h₁ h₂
    · exact ⟨h₁ ▸ hρ, h₂ ▸ hρ⟩
    all_goals simp at h
  · have hs : Q (.inl (src e)) := hQ _ _ (by simp [hloop e]) hρ
    have ht : Q (.inl (tgt e)) := hQ _ _ (by simp [(hloop e).symm]) hρ
    simp only [oneDim.aw, of_apply] at h
    split_ifs at h with h₁ h₂ h₃ h₄ h₃ h₄ <;> simp_all

variable {z : (oneDim V E src tgt).X → ℚ}

theorem oneDim.aw_mulVec (h₀ : ∀ v, z (.inl v) = 0) (σ τ : (oneDim V E src tgt).X) :
    ((oneDim.aw : Diagonal 𝒢).f *ᵥ z) (σ, τ) = match σ, τ with
      | .inl v, .inr e => if v = src e then z (.inr e) else 0
      | .inr e, .inl v => if v = tgt e then z (.inr e) else 0
      | _, _ => 0 := by
  rcases σ with a | a <;> rcases τ with b | b <;>
    simp [mulVec, dotProduct, oneDim.aw, Fintype.sum_sum_type, h₀]
  rw [Finset.sum_eq_single b (fun x _ hx ↦ by simp [Ne.symm hx]) (by simp)]
  simp only [↓reduceIte]

theorem IsCycle.oneDim_inl {z : (oneDim V E src tgt).X → ℚ} (hz : IsCycle 𝒢 1 z) (v : V) :
    z (.inl v) = 0 :=
  by_contra fun h ↦ by simpa only [Sum.elim_inl, zero_ne_one] using hz.deg _ h

theorem oneDim.cap_f (hz : IsCycle 𝒢 1 z) (σ τ : (oneDim V E src tgt).X) :
    (cap dimLE_oneDim oneDim.aw hz).f σ τ = match σ, τ with
      | .inl v, .inr e => if v = src e then z (.inr e) else 0
      | .inr e, .inl v => if v = tgt e then z (.inr e) else 0
      | _, _ => 0 :=
  oneDim.aw_mulVec hz.oneDim_inl σ τ

/-- The flip homotopy `U : φ₀ ≃ Tφ₀` of the graph cap, `U(e^*) = -z_e e`. -/
def oneDim.flip (hz : IsCycle 𝒢 1 z) :
    Htpy (cap dimLE_oneDim oneDim.aw hz)
      (transpose dimLE_oneDim dimLE_oneDim (cap dimLE_oneDim oneDim.aw hz)) where
  h := Matrix.of fun σ τ ↦ match σ, τ with
    | .inr e, .inr e' => if e = e' then -z (.inr e) else 0
    | _, _ => 0
  deg1 := by
    rintro (a | a) (b | b) h <;> simp at h
    · obtain rfl := h.1; rfl
  eq := by
    ext σ τ
    rw [Matrix.sub_apply, transpose_f_apply, oneDim.cap_f, oneDim.cap_f]
    rcases σ with a | a <;> rcases τ with b | b <;>
      simp [Matrix.mul_apply, Fintype.sum_sum_type, sgn, diagonal_apply, Function.swap]
    all_goals split_ifs <;> simp_all

end Graph

/-! ### The circle -/

section Circle

variable (m : ℕ) [NeZero m]

theorem sum_ite_eq_add_one (a : Fin m) (f : Fin m → ℚ) :
    ∑ x, (if a = x + 1 then f x else 0) = f (a - 1) := by
  rw [Finset.sum_eq_single (a - 1)
    (fun x _ hx ↦ ite_eq_right fun h ↦ hx (by rw [h, add_sub_cancel_right])) (by simp)]
  simp only [sub_add_cancel, ↓reduceIte]

/-- The fundamental cycle `Σ e` of `C_m`. -/
def circle.z : (circle m).X → ℚ := Sum.elim 0 1

theorem circle.isCycle_z : IsCycle (circle m) 1 (circle.z m) where
  deg := by rintro (v | e) h <;> simp_all [circle.z]
  cycle := by
    ext (v | e)
    · have h : ∑ e : Fin m, (if v = e + 1 then (1 : ℚ) else 0) = 1 := by
        rw [Fintype.sum_equiv (Equiv.addRight 1) (fun e ↦ if v = e + 1 then (1 : ℚ) else 0)
          (fun e ↦ if v = e then 1 else 0) fun _ ↦ rfl]
        simp only [Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte]
      simp only [mulVec, dotProduct, id_eq, of_apply, z, Fintype.sum_sum_type, Sum.elim_inl,
          Pi.zero_apply, mul_zero, Finset.sum_const_zero, Sum.elim_inr, Pi.one_apply, mul_one,
          Finset.sum_sub_distrib, h, Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte, sub_self,
          add_zero]
    · simp only [mulVec, dotProduct, id_eq, of_apply, zero_mul, Finset.sum_const_zero,
        Pi.zero_apply]

/-- The circle cap `φ₀ = z ∩`: `e_k^* ↦ v_k`, `v_k^* ↦ e_{k-1}`. -/
abbrev circle.cap : Hom ((circle m).dual 1 dimLE_oneDim) (circle m) :=
  BasedComplex.cap dimLE_oneDim oneDim.aw (circle.isCycle_z m)

/-- The inverse `b = φ₀⁻¹`: `v_k ↦ e_k^*`, `e_k ↦ v_{k+1}^*`. -/
def circle.bMat : Matrix (circle m).X (circle m).X ℚ := Matrix.of fun σ τ ↦ match σ, τ with
  | .inr e, .inl v => if e = v then 1 else 0
  | .inl v, .inr e => if v = e + 1 then 1 else 0
  | _, _ => 0

/-- `φ₀` is a chain isomorphism with inverse `b`. -/
def circle.capEquiv : HtpyEquiv ((circle m).dual 1 dimLE_oneDim) (circle m) :=
  HtpyEquiv.ofIso (circle.cap m) (circle.bMat m)
    (by rintro (a | a) (b | b) h <;> simp [circle.bMat] at h <;> rfl)
    (by
      ext (a | a) (b | b) <;>
        simp [Matrix.mul_apply, Fintype.sum_sum_type, oneDim.cap_f, circle.bMat, circle.z, Matrix.one_apply,
          sum_ite_eq_add_one])
    (by
      ext (a | a) (b | b) <;>
        simp [Matrix.mul_apply, Fintype.sum_sum_type, oneDim.cap_f, circle.bMat, circle.z, Matrix.one_apply]
      exact if_congr eq_comm rfl rfl)

/-- The symmetric duality of `C_m`: `φ = (φ₀ + Tφ₀)/2` with inverse `b = φ₀⁻¹`. -/
def circle.duality : SymDuality (circle m) 1 dimLE_oneDim :=
  SymDuality.ofFlip (circle.capEquiv m) (oneDim.flip (circle.isCycle_z m))

theorem circle.duality_hom : (circle.duality m).hom = sym dimLE_oneDim (circle.cap m) := rfl

theorem circle.duality_inv_f : (circle.duality m).inv.f = circle.bMat m := rfl

/-- For `m ≥ 2` the circle duality is cell-local (local for every cover by subcomplexes). -/
theorem circle.isCellLocal_duality (hm : 2 ≤ m) : IsCellLocal (circle.duality m).hom.f := by
  refine (isCellLocal_cap (oneDim.isCellular_aw fun e h ↦ ?_) (circle.isCycle_z m)).sym_f
  have h₁ : (0 : Fin m) = 1 := by simpa only [Fin.zero_eq_one_iff, id_eq, sub_self,
      add_sub_cancel_left] using congrArg (· - e) h
  have := congrArg Fin.val h₁
  rw [Fin.val_zero, Fin.val_one', Nat.mod_eq_of_lt (by omega)] at this
  omega

/-- `ε ∘ φ = ⟨-, z⟩`. -/
theorem circle.aug_duality (τ : (circle m).X) :
    ∑ σ, (circle m).aug σ * (circle.duality m).hom.f σ τ = circle.z m τ :=
  aug_sym_cap dimLE_oneDim oneDim.isLeftCounital_aw oneDim.isRightCounital_aw
    (circle.isCycle_z m) τ

end Circle

/-! ### The interval pair `(I, ∂I)` -/

section Interval

theorem sum_ite_succ_eq {n : ℕ} (j : Fin (n + 1)) (f : Fin n → ℚ) :
    ∑ i : Fin n, (if j = i.succ then f i else 0) = if h : j = 0 then 0 else f (j.pred h) := by
  cases j using Fin.cases with
  | zero => simp only [(Fin.succ_ne_zero _).symm, ↓reduceIte, Finset.sum_const_zero, ↓reduceDIte]
  | succ a => simp only [Fin.succ_inj, Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte,
      Fin.succ_ne_zero, ↓reduceDIte, Fin.pred_succ]

theorem sum_ite_castSucc_eq {n : ℕ} (j : Fin (n + 1)) (f : Fin n → ℚ) :
    ∑ i : Fin n, (if j = i.castSucc then f i else 0) =
      if h : j = Fin.last n then 0 else f (j.castPred h) := by
  cases j using Fin.lastCases with
  | last => simp only [(Fin.castSucc_ne_last _).symm, ↓reduceIte, Finset.sum_const_zero,
      ↓reduceDIte]
  | cast a => simp only [Fin.castSucc_inj, Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte,
      (Fin.castSucc_ne_last a), ↓reduceDIte, Fin.castPred_castSucc]

variable (m : ℕ)

/-- The boundary `∂I = {v₀, v_{m+1}}` of `I_{m+1}`. -/
def interval.IsEnd (σ : (interval (m + 1)).X) : Prop :=
  σ = .inl 0 ∨ σ = .inl (Fin.last (m + 1))

instance : DecidablePred (interval.IsEnd m) := fun _ ↦ instDecidableOr

theorem interval.isSub_isEnd : (interval (m + 1)).IsSub (interval.IsEnd m) := by
  intro σ τ h hτ
  rcases hτ with rfl | rfl <;> rcases σ with _ | _ <;> simp at h

/-- The relative complex `C(I, ∂I)`. -/
abbrev interval.rel : BasedComplex :=
  (interval (m + 1)).restrict (fun σ ↦ ¬interval.IsEnd m σ)
    (interval.isSub_isEnd m).isLocallyClosed_compl

theorem interval.dimLE_rel : (interval.rel m).DimLE 1 := dimLE_oneDim.restrict _ _

/-- The chain `Σ e`, with `∂ = v_{m+1} - v_0`. -/
def interval.z : (interval (m + 1)).X → ℚ := Sum.elim 0 1

theorem interval.d_z_supp (σ : (interval (m + 1)).X)
    (h : ((interval (m + 1)).d *ᵥ interval.z m) σ ≠ 0) : interval.IsEnd m σ := by
  rcases σ with v | e
  · by_contra hv
    simp only [interval.IsEnd, not_or, Sum.inl.injEq] at hv
    apply h
    have h₁ := sum_ite_succ_eq v (fun _ ↦ (1 : ℚ))
    have h₂ := sum_ite_castSucc_eq v (fun _ ↦ (1 : ℚ))
    rw [dite_eq_right hv.1] at h₁
    rw [dite_eq_right hv.2] at h₂
    simp only [mulVec, dotProduct, Fintype.sum_sum_type, interval.z, Sum.elim_inl, Sum.elim_inr,
      Pi.zero_apply, Pi.one_apply, mul_zero, mul_one, Finset.sum_const_zero, zero_add, of_apply,
      Finset.sum_sub_distrib, h₁, h₂, sub_self]
  · simp only [mulVec, dotProduct, of_apply, zero_mul, Finset.sum_const_zero, ne_eq,
      not_true_eq_false] at h

/-- The relative cap `F : C^{1-*}(I, ∂I) → C(I)`: `e_k^* ↦ v_k`, `v_j^* ↦ e_{j-1}`. -/
def interval.capRel : Hom ((interval.rel m).dual 1 (interval.dimLE_rel m)) (interval (m + 1)) :=
  relCap dimLE_oneDim oneDim.aw (oneDim.isCellular_aw fun _ ↦ Fin.castSucc_lt_succ.ne)
    (interval.isSub_isEnd m) (z := interval.z m)
    (by rintro (v | e) h <;> simp_all [interval.z]) (interval.d_z_supp m)

theorem interval.capRel_f (σ : (interval (m + 1)).X) (τ : (interval.rel m).X) :
    (interval.capRel m).f σ τ = match σ, τ.1 with
      | .inl v, .inr e => if v = e.castSucc then 1 else 0
      | .inr e, .inl v => if v = e.succ then 1 else 0
      | _, _ => 0 := by
  rw [interval.capRel, relCap_f_apply, oneDim.aw_mulVec (fun _ ↦ rfl)]
  rcases σ with a | a <;> rcases τ with ⟨b | b, hb⟩ <;> rfl

/-- The inverse `g = e_0^* ε : C(I) → C^{1-*}(I, ∂I)`. -/
def interval.g : Hom (interval (m + 1)) ((interval.rel m).dual 1 (interval.dimLE_rel m)) where
  f := Matrix.of fun τ σ ↦ if τ.1 = .inr 0 then (interval (m + 1)).aug σ else 0
  deg0 τ σ h := by
    simp only [of_apply, ne_eq, ite_eq_right_iff, Classical.not_imp] at h
    obtain ⟨h₁, h₂⟩ := h
    have : (interval (m + 1)).deg σ = 0 := by by_contra h₀; simp only [aug, h₀, ↓reduceIte,
        not_true_eq_false] at h₂
    change ((1 - (interval (m + 1)).deg τ.1 : ℕ) : ℤ) = ((interval (m + 1)).deg σ : ℤ) + 0
    rw [h₁, this]; rfl
  comm := by
    ext τ σ
    rw [Matrix.mul_apply, Matrix.mul_apply, Finset.sum_eq_zero]
    · by_cases h : (τ : (interval (m + 1)).X) = .inr 0
      · simp only [of_apply, h, ite_true]
        exact (isAugmented_oneDim _ _ _ _ σ).symm
      · simp only [of_apply, h, ↓reduceIte, zero_mul, Finset.sum_const_zero]
    · intro κ _
      rw [dual_d_apply]
      simp only [of_apply, mul_ite, mul_zero]
      split_ifs with h
      · simp only [pow_one, h, Sum.elim_inr, submatrix_apply, of_apply, mul_zero, zero_mul]
      · rfl

theorem interval.capRel_mul_g :
    (interval.capRel m).f * (interval.g m).f = (interval (m + 1)).augAt (.inl 0) := by
  ext σ σ'
  rw [Matrix.mul_apply, Finset.sum_eq_single (⟨.inr 0, by simp [interval.IsEnd]⟩ : (interval.rel m).X)
    (fun κ _ hκ ↦ by
      simp only [interval.g, of_apply, mul_ite, mul_zero]
      exact ite_eq_right fun h ↦ hκ (Subtype.ext h)) (by simp)]
  rcases σ with a | a <;> by_cases ha : a = 0 <;> simp [interval.capRel_f, interval.g, augAt, ha]

/-- The homotopy `k(e_i^*) = -(v_1^* + ⋯ + v_i^*)` on all cells of `I`. -/
def interval.kFull : Matrix (interval (m + 1)).X (interval (m + 1)).X ℚ :=
  Matrix.of fun τ σ ↦ match τ, σ with
    | .inl j, .inr i => if 0 < (j : ℕ) ∧ (j : ℕ) ≤ i then -1 else 0
    | _, _ => 0

theorem interval.kFull_ne_zero {τ σ : (interval (m + 1)).X} (h : interval.kFull m τ σ ≠ 0) :
    ∃ j i, τ = .inl j ∧ σ = .inr i ∧ 0 < (j : ℕ) ∧ (j : ℕ) ≤ i := by
  rcases τ with j | j <;> rcases σ with i | i <;> simp [interval.kFull] at h
  exact ⟨j, i, rfl, rfl, h⟩

theorem interval.not_isEnd_of_kFull {τ σ : (interval (m + 1)).X}
    (h : interval.kFull m τ σ ≠ 0) : ¬interval.IsEnd m τ ∧ ¬interval.IsEnd m σ := by
  obtain ⟨j, i, rfl, rfl, h₁, h₂⟩ := interval.kFull_ne_zero m h
  refine ⟨?_, by simp only [IsEnd, reduceCtorEq, or_self, not_false_eq_true]⟩
  rintro (h | h) <;> simp only [Sum.inl.injEq, Fin.ext_iff, Fin.val_zero, Fin.val_last] at h
  · omega
  · have := i.2; omega

/-- The pair duality `F : C^{1-*}(I, ∂I) ≃ C(I)` with inverse `g = e_0^* ε`, homotopies `-s`
(the cone contraction) and `k`. -/
def interval.relDuality :
    HtpyEquiv ((interval.rel m).dual 1 (interval.dimLE_rel m)) (interval (m + 1)) where
  hom := interval.capRel m
  inv := interval.g m
  homInv :=
    { h := (interval.kFull m).submatrix Subtype.val Subtype.val
      deg1 := by
        intro τ σ h
        obtain ⟨j, i, h₁, h₂, -⟩ := interval.kFull_ne_zero m h
        change ((1 - (interval (m + 1)).deg τ.1 : ℕ) : ℤ) =
          ((1 - (interval (m + 1)).deg σ.1 : ℕ) : ℤ) + 1
        rw [h₁, h₂]; rfl
      eq := by
        ext ⟨τ, hτ⟩ ⟨σ, hσ⟩
        have e₃ : ((interval.g m).comp (interval.capRel m)).f ⟨τ, hτ⟩ ⟨σ, hσ⟩ =
            if τ = .inr 0 then interval.z m σ else 0 := by
          simp only [Hom.comp_f, Matrix.mul_apply, interval.g, of_apply, ite_mul, zero_mul]
          split_ifs
          · exact sum_aug_mulVec oneDim.isLeftCounital_aw (interval.z m) σ
          · simp only [Finset.sum_const_zero]
        rw [Matrix.sub_apply, Matrix.add_apply, e₃, Hom.id_f, restrict_dual_d dimLE_oneDim,
          mul_submatrix_apply, mul_submatrix_apply]
        rotate_left
        · exact fun κ h ↦ (interval.not_isEnd_of_kFull m (left_ne_zero_of_mul h)).2
        · exact fun κ h ↦ (interval.not_isEnd_of_kFull m (right_ne_zero_of_mul h)).1
        simp only [interval.IsEnd, not_or] at hτ hσ
        simp only [Matrix.mul_apply]
        rcases τ with j | e <;> rcases σ with j' | i <;>
          simp [Fintype.sum_sum_type, interval.kFull, interval.z, Matrix.one_apply, sgn, mul_diagonal]
        · simp only [Sum.inl.injEq] at hτ hσ
          have hsum : ∀ x : Fin (m + 1), (if 0 < j ∧ (j : ℕ) ≤ x then
              (if j' = x.castSucc then (1 : ℚ) else 0) - (if j' = x.succ then 1 else 0) else 0) =
              (if j' = x.castSucc then (if 0 < j ∧ (j : ℕ) ≤ x then 1 else 0) else 0) -
                (if j' = x.succ then (if 0 < j ∧ (j : ℕ) ≤ x then 1 else 0) else 0) :=
            fun x ↦ by split_ifs <;> simp
          rw [Finset.sum_congr rfl fun x _ ↦ hsum x, Finset.sum_sub_distrib, sum_ite_castSucc_eq,
            sum_ite_succ_eq, dite_eq_right hσ.2, dite_eq_right hσ.1]
          have h₁ : (j : ℕ) ≠ 0 := fun h ↦ hτ.1 (Fin.ext h)
          have h₂ : (j' : ℕ) ≠ 0 := fun h ↦ hσ.1 (Fin.ext h)
          simp only [Fin.coe_castPred, Fin.val_pred, Fin.lt_def, Fin.ext_iff, Fin.val_zero]
          split_ifs <;> first | (exfalso; omega) | norm_num
        · have hsum : ∀ x : Fin (m + 1 + 1), (if 0 < x ∧ (x : ℕ) ≤ i then
              (if x = e.castSucc then (1 : ℚ) else 0) - (if x = e.succ then 1 else 0) else 0) =
              (if x = e.castSucc then (if 0 < x ∧ (x : ℕ) ≤ i then 1 else 0) else 0) -
                (if x = e.succ then (if 0 < x ∧ (x : ℕ) ≤ i then 1 else 0) else 0) :=
            fun x ↦ by split_ifs <;> simp_all
          rw [Finset.sum_congr rfl fun x _ ↦ hsum x, Finset.sum_sub_distrib, Finset.sum_ite_eq',
            Finset.sum_ite_eq', ite_eq_left (Finset.mem_univ _), ite_eq_left (Finset.mem_univ _)]
          simp only [Fin.val_castSucc, Fin.val_succ, Fin.lt_def, Fin.ext_iff, Fin.val_zero]
          split_ifs <;> first | (exfalso; omega) | norm_num }
  invHom :=
    { h := -(interval.contraction (m + 1)).s
      deg1 := (interval.contraction (m + 1)).deg1.neg
      eq := by
        rw [Hom.comp_f, interval.capRel_mul_g, Hom.id_f, Matrix.mul_neg, Matrix.neg_mul, ← neg_add,
          (interval.contraction (m + 1)).eq, neg_sub]
        rfl }

theorem interval.relDuality_hom : (interval.relDuality m).hom = interval.capRel m := rfl

/-- The opposite pair map `C^{1-*}(I) → C(I, ∂I)`, the transpose of `F`, with the transposed
inverse and homotopies (review fix 3: both B-pair directions). -/
def interval.absDuality :
    HtpyEquiv ((interval (m + 1)).dual 1 dimLE_oneDim) (interval.rel m) :=
  (interval.relDuality m).transpose (interval.dimLE_rel m) dimLE_oneDim

theorem interval.absDuality_hom_f (σ : (interval.rel m).X) (τ : (interval (m + 1)).X) :
    (interval.absDuality m).hom.f σ τ = (interval.capRel m).f τ σ := by
  rw [interval.absDuality, HtpyEquiv.transpose_hom, transpose_f_apply]
  norm_num
  rfl

end Interval

/-! ### The cellular `CP²` and its signature -/

/-- The cellular `CP²` of l. 1093 (`CP⁰ ⊂ CP¹ ⊂ CP²`): cells `e₀, e₂, e₄` (index `i ↦ e_{2i}`),
zero differential. -/
abbrev CPcell : BasedComplex where
  X := Fin 3
  deg i := 2 * i
  d := 0
  d_deg _ _ h := (h rfl).elim
  d_d := by simp only [mul_zero]

theorem CPcell.dimLE : CPcell.DimLE 4 := fun i ↦ by
  have := i.2; change 2 * (i : ℕ) ≤ 4; omega

/-- The cellular diagonal `Δ e_{2k} = Σ_{i+j=k} e_{2i} ⊗ e_{2j}`.  The coefficient `+1` of
`e₂ ⊗ e₂` in `Δ e₄` is the complex orientation: `⟨e₂^* ∪ e₂^*, e₄⟩ = +1`, i.e. two projective
lines meet in one positive point (l. 1093). -/
def CPcell.diag : Diagonal CPcell where
  f := Matrix.of fun p k ↦ if (p.1 : ℕ) + p.2 = k then 1 else 0
  deg0 p k h := by
    simp only [of_apply, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, not_not] at h
    change ((2 * (p.1 : ℕ) + 2 * (p.2 : ℕ) : ℕ) : ℤ) = ((2 * (k : ℕ) : ℕ) : ℤ) + 0
    omega
  comm := by
    rw [tensor_d]
    simp only [CPcell, zero_mul, implies_true, kroneckerMap_zero_left, mul_zero,
        kroneckerMap_zero_right, add_zero, Matrix.zero_mul, Matrix.mul_zero]

/-- The complex fundamental class `z = e₄`. -/
def CPcell.z : CPcell.X → ℚ := fun k ↦ if k = 2 then 1 else 0

theorem CPcell.isCycle_z : IsCycle CPcell 4 CPcell.z where
  deg k h := by
    have : k = 2 := by by_contra h'; simp only [z, h', ↓reduceIte, ne_eq, not_true_eq_false] at h
    subst this; rfl
  cycle := by simp only [CPcell, zero_mulVec]

/-- The cap `φ = z ∩ : e_{2i}^* ↦ e_{4-2i}`. -/
def CPcell.φ : Hom (CPcell.dual 4 CPcell.dimLE) CPcell :=
  cap CPcell.dimLE CPcell.diag CPcell.isCycle_z

theorem CPcell.φ_f (i j : CPcell.X) : CPcell.φ.f i j = if (i : ℕ) + j = 2 then 1 else 0 := by
  rw [CPcell.φ, cap_f_apply, Finset.sum_eq_single (2 : Fin 3) (fun k _ hk ↦ by simp [CPcell.z, hk])
    (by simp)]
  simp only [diag, Fin.isValue, of_apply, Fin.coe_ofNat_eq_mod, Nat.mod_succ, z, ↓reduceIte,
      mul_one]

theorem CPcell.φ_mul_φ : CPcell.φ.f * CPcell.φ.f = 1 := by
  ext i j
  simp only [Matrix.mul_apply, CPcell.φ_f, Fin.sum_univ_three, Matrix.one_apply]
  fin_cases i <;> fin_cases j <;> simp

/-- `T φ = φ`: all cells are even, so `ε = 1` and `φ` is the symmetric antidiagonal. -/
theorem CPcell.isSymm_φ : IsSymm CPcell.dimLE CPcell.φ := by
  rw [isSymm_iff]
  intro i j
  rw [CPcell.φ_f, CPcell.φ_f, show CPcell.deg i = 2 * (i : ℕ) from rfl, pow_mul]
  norm_num [add_comm]

/-- The symmetric `4`-dimensional duality of `CPcell`; `φ` is an isomorphism, its own inverse. -/
def CPcell.duality : SymDuality CPcell 4 CPcell.dimLE where
  toHtpyEquiv := HtpyEquiv.ofIso CPcell.φ CPcell.φ.f
    (fun i j h ↦ by
      have h' := CPcell.φ.deg0 i j h
      change ((2 * (i : ℕ) : ℕ) : ℤ) = ((4 - 2 * (j : ℕ) : ℕ) : ℤ) + 0 at h'
      change ((4 - 2 * (i : ℕ) : ℕ) : ℤ) = ((2 * (j : ℕ) : ℕ) : ℤ) + 0
      have := i.2; have := j.2; omega)
    CPcell.φ_mul_φ CPcell.φ_mul_φ
  symm := CPcell.isSymm_φ

theorem CPcell.duality_hom : CPcell.duality.hom = CPcell.φ := rfl

/-- `ε ∘ φ = ⟨-, e₄⟩`. -/
theorem CPcell.aug_φ (τ : CPcell.X) : ∑ σ, CPcell.aug σ * CPcell.φ.f σ τ = CPcell.z τ := by
  simp only [CPcell.φ_f, Fin.sum_univ_three, CPcell.z, aug]
  fin_cases τ <;> simp

/-- **The middle form of `CPcell` is `⟨1⟩`**: on the middle cochains `C^2 = ℚ e₂^*`,
`b(e₂^*, e₂^*) = ⟨e₂^*, φ e₂^*⟩ = +1`. -/
theorem CPcell.middleForm_eq : middleForm CPcell.φ.f 2 = 1 := by
  ext ⟨i, hi⟩ ⟨j, hj⟩
  change 2 * (i : ℕ) = 2 at hi
  change 2 * (j : ℕ) = 2 at hj
  have hi' : i = 1 := Fin.ext (by simp only [Fin.coe_ofNat_eq_mod, Nat.one_mod]; omega)
  have hj' : j = 1 := Fin.ext (by simp only [Fin.coe_ofNat_eq_mod, Nat.one_mod]; omega)
  subst hi' hj'
  simp only [middleForm, submatrix_apply, φ_f, Fin.coe_ofNat_eq_mod, Nat.one_mod, Nat.reduceAdd,
      ↓reduceIte, one_apply_eq]

theorem ratSignature_toBilin'_one (ι : Type) [Fintype ι] [DecidableEq ι] :
    ratSignature (Matrix.toBilin' (1 : Matrix ι ι ℚ)) = Fintype.card ι := by
  set B := (Pi.basisFun ℚ ι).baseChange ℝ
  set bc := LinearMap.BilinForm.baseChange ℝ (Matrix.toBilin' (1 : Matrix ι ι ℚ))
  have hM : LinearMap.BilinForm.toMatrix B bc = 1 := by
    ext i j
    simp [LinearMap.BilinForm.toMatrix_apply, B, bc, Matrix.one_apply, Matrix.toBilin'_apply',
      Algebra.smul_def]
  have hb : ∀ x, bc x x = ∑ i, B.repr x i * B.repr x i := fun x ↦ by
    rw [← Matrix.toBilin_toMatrix B bc, hM]
    simp only [toBilin_apply, Matrix.one_apply, mul_ite, mul_one, mul_zero, ite_mul, zero_mul,
        Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte]
  have hpos : PosDefOn bc ⊤ := fun x _ hx ↦ by
    rw [hb]
    obtain ⟨i, hi⟩ : ∃ i, B.repr x i ≠ 0 := by
      by_contra h
      push Not at h
      exact hx (B.repr.injective (Finsupp.ext fun i ↦ by simp [h i]))
    exact lt_of_lt_of_le (mul_self_pos.mpr hi)
      (Finset.single_le_sum (fun j _ ↦ mul_self_nonneg (B.repr x j)) (Finset.mem_univ i))
  have h₁ : posIndex bc = Fintype.card ι := by
    rw [posIndex_eq_finrank isCompl_top_bot hpos
      (fun x hx hx' ↦ (hx' ((Submodule.mem_bot ℝ).mp hx)).elim), finrank_top,
      Module.finrank_eq_card_basis B]
  have h₂ : posIndex (-bc) = 0 := by
    rw [posIndex_eq_finrank isCompl_bot_top
      (fun x hx hx' ↦ (hx' ((Submodule.mem_bot ℝ).mp hx)).elim)
      (fun v hv hv₀ ↦ by simpa only [neg_neg] using hpos v hv hv₀), finrank_bot]
  simp only [ratSignature, signature, h₁, h₂, CharP.cast_eq_zero, sub_zero, bc]

/-- **`σ(CPcell) = 1`**: the signature of the middle form, computed over `ℝ` (Sylvester). -/
theorem CPcell.ratSignature_middleForm :
    ratSignature (Matrix.toBilin' (middleForm CPcell.φ.f 2)) = 1 := by
  rw [CPcell.middleForm_eq, ratSignature_toBilin'_one]
  rfl

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_001

-- Source: HSFormal.SphereNonContractible
section _Consolidated_002

@[expose] public section

/-!
# Non-contractibility of spheres: discharging `SphereSelfMapSurjective`

This module proves `HSFormal.sphereSelfMapSurjective : HSFormal.SphereSelfMapSurjective`, the
classical fact that a continuous self-map of `Sⁿ = OnePoint ℝⁿ` homotopic to the identity is
surjective, from **Brouwer's fixed-point theorem** (`HSFormal.Brouwer.brouwer_fixed_point`, ported
in `HSFormal/Brouwer/` from harfe's MIT-licensed https://github.com/harfe/fixed-point-theorems-lean4,
commit `770940d`; it proves Brouwer for nonempty compact convex sets via a cubical Sperner lemma,
following Kuhn 1960; license text in `HSFormal/Brouwer/LICENSE`).

The argument is the textbook one, carried out on the round unit sphere `𝕊 ⊆ E` of a
finite-dimensional real normed space `E` (we take `E = ℝⁿ⁺¹` and transport along the stereographic
homeomorphism `HSFormal.roundSphere n : OnePoint ℝⁿ ≃ₜ 𝕊`); it is uniform in `n`, including `n = 0`.

* `HSFormal.no_retraction_closedBall_sphere`: there is no retraction of the closed unit ball onto
  the unit sphere (otherwise `y ↦ -r y` would be a fixed-point-free self-map of the ball).
* `HSFormal.false_of_homotopy_id_const_sphere`: the identity of `𝕊` is not homotopic to a
  constant map. A homotopy `F` from `id` to the constant map `q` factors through the quotient map
  `(t, x) ↦ (1 - t) • x` from `I × 𝕊` onto the closed ball, giving a retraction.
* `HSFormal.homotopic_const_of_not_mem_range`: a self-map of `𝕊` missing a point `p` is homotopic
  to the constant map `-p`, via `(t, x) ↦ normalize ((1 - t) • f x - t • p)`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Set Metric
open scoped unitInterval

namespace HSFormal

section RoundSphere

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **No-retraction theorem**: the unit sphere of a finite-dimensional real normed space is not a
retract of the closed unit ball. -/
theorem no_retraction_closedBall_sphere [FiniteDimensional ℝ E]
    (r : C(closedBall (0 : E) 1, sphere (0 : E) 1))
    (hr : ∀ (x : E) (hx : x ∈ sphere (0 : E) 1), (r ⟨x, sphere_subset_closedBall hx⟩ : E) = x) :
    False := by
  let f : C(closedBall (0 : E) 1, closedBall (0 : E) 1) :=
    { toFun := fun y => ⟨-(r y : E), by
        rw [mem_closedBall_zero_iff, norm_neg, ← mem_closedBall_zero_iff]
        exact sphere_subset_closedBall (r y).2⟩
      continuous_toFun := by fun_prop }
  obtain ⟨y, hy⟩ := Brouwer.brouwer_fixed_point (closedBall (0 : E) 1) (convex_closedBall 0 1)
    (isCompact_closedBall 0 1) ⟨0, mem_closedBall_self zero_le_one⟩ f
  have hy' : -(r y : E) = y := congrArg Subtype.val hy
  have hys : (y : E) ∈ sphere (0 : E) 1 := by
    rw [mem_sphere_zero_iff_norm, ← hy', norm_neg, ← mem_sphere_zero_iff_norm]
    exact (r y).2
  have hry : (r y : E) = y := by
    have := hr y hys
    simpa only [Subtype.coe_eta] using this
  rw [hry] at hy'
  have h0 : (y : E) = 0 := by
    have : (2 : ℝ) • (y : E) = 0 := by rw [two_smul]; nth_rewrite 1 [← hy']; exact neg_add_cancel _
    exact (smul_eq_zero.mp this).resolve_left two_ne_zero
  rw [mem_sphere_zero_iff_norm, h0, norm_zero] at hys
  exact zero_ne_one hys

/-- The identity of the unit sphere of a finite-dimensional real normed space is not homotopic to a
constant map. -/
theorem false_of_homotopy_id_const_sphere [FiniteDimensional ℝ E] (q : sphere (0 : E) 1)
    (F : ContinuousMap.Homotopy (ContinuousMap.id (sphere (0 : E) 1))
      (ContinuousMap.const (sphere (0 : E) 1) q)) : False := by
  classical
  -- the quotient map `(t, x) ↦ (1 - t) • x` from `I × 𝕊` onto the closed unit ball
  let Φ : I × sphere (0 : E) 1 → closedBall (0 : E) 1 := fun p =>
    ⟨(1 - (p.1 : ℝ)) • (p.2 : E), by
      rw [mem_closedBall_zero_iff, norm_smul, norm_eq_of_mem_sphere p.2, mul_one,
        Real.norm_of_nonneg (sub_nonneg.mpr p.1.2.2)]
      linarith [p.1.2.1]⟩
  have hΦc : Continuous Φ := by fun_prop
  have hΦs : Function.Surjective Φ := by
    rintro ⟨y, hy⟩
    by_cases h0 : y = 0
    · refine ⟨(1, q), ?_⟩
      ext1
      simp only [Icc.coe_one, sub_self, zero_smul, h0, Φ]
    · have hn : 0 < ‖y‖ := norm_pos_iff.mpr h0
      have hle : ‖y‖ ≤ 1 := mem_closedBall_zero_iff.mp hy
      refine ⟨(⟨1 - ‖y‖, by constructor <;> linarith⟩,
        ⟨‖y‖⁻¹ • y, by
          rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']⟩),
        ?_⟩
      ext1
      simp only [Φ, sub_sub_cancel, smul_smul, mul_inv_cancel₀ hn.ne', one_smul]
  have hΦq : Topology.IsQuotientMap Φ :=
    IsClosedMap.isQuotientMap (hΦc.isClosedMap) hΦc hΦs
  -- the induced retraction
  let r : closedBall (0 : E) 1 → sphere (0 : E) 1 := fun y =>
    if h : (y : E) = 0 then q else
      F (⟨1 - ‖(y : E)‖, by
          have := mem_closedBall_zero_iff.mp y.2
          constructor <;> linarith [norm_nonneg (y : E)]⟩,
        ⟨‖(y : E)‖⁻¹ • (y : E), by
          rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
            inv_mul_cancel₀ (norm_pos_iff.mpr h).ne']⟩)
  have hrΦ : r ∘ Φ = F := by
    funext ⟨t, x⟩
    have hx : ‖(x : E)‖ = 1 := norm_eq_of_mem_sphere x
    by_cases ht : (t : ℝ) = 1
    · have ht' : t = 1 := Subtype.ext ht
      subst ht'
      have h0 : (Φ (1, x) : E) = 0 := by simp only [Icc.coe_one, sub_self, zero_smul, Φ]
      simp only [Function.comp_apply, r, dite_eq_left h0]
      exact (F.apply_one x).symm
    · have hpos : 0 < 1 - (t : ℝ) := sub_pos.mpr (lt_of_le_of_ne t.2.2 ht)
      have hnorm : ‖(Φ (t, x) : E)‖ = 1 - (t : ℝ) := by
        simp only [Φ]
        rw [norm_smul, hx, mul_one, Real.norm_of_nonneg hpos.le]
      have h0 : (Φ (t, x) : E) ≠ 0 := by
        rw [← norm_pos_iff, hnorm]; exact hpos
      simp only [Function.comp_apply, r, dite_eq_right h0]
      congr 1
      ext1
      · simp only [hnorm, sub_sub_cancel, Subtype.coe_eta]
      · ext1
        simp only [hnorm]
        simp only [Φ, smul_smul, inv_mul_cancel₀ hpos.ne', one_smul]
  have hrc : Continuous r := by
    rw [hΦq.continuous_iff, hrΦ]
    exact F.continuous
  refine no_retraction_closedBall_sphere ⟨r, hrc⟩ fun x hx => ?_
  have hx1 : ‖x‖ = 1 := mem_sphere_zero_iff_norm.mp hx
  have h0 : x ≠ 0 := by rintro rfl; simp only [norm_zero, zero_ne_one] at hx1
  change ((r ⟨x, _⟩ : sphere (0 : E) 1) : E) = x
  simp only [r, dite_eq_right h0, hx1, sub_self, inv_one, one_smul]
  have : F ((0 : I), (⟨x, hx⟩ : sphere (0 : E) 1)) = ⟨x, hx⟩ := F.apply_zero _
  exact congrArg Subtype.val this

/-- A continuous self-map of the unit sphere missing the point `p` is homotopic to the constant map
at the antipode `-p`. -/
theorem homotopic_const_of_not_mem_range (f : C(sphere (0 : E) 1, sphere (0 : E) 1))
    (p : sphere (0 : E) 1) (hp : p ∉ range f) :
    f.Homotopic (ContinuousMap.const _ (-p)) := by
  have hne : ∀ (t : I) (x : sphere (0 : E) 1),
      (1 - (t : ℝ)) • (f x : E) - (t : ℝ) • (p : E) ≠ 0 := by
    intro t x h
    have hfx : ‖(f x : E)‖ = 1 := norm_eq_of_mem_sphere (f x)
    have hp1 : ‖(p : E)‖ = 1 := norm_eq_of_mem_sphere p
    have h1 : (1 - (t : ℝ)) • (f x : E) = (t : ℝ) • (p : E) := sub_eq_zero.mp h
    have h2 : 1 - (t : ℝ) = t := by
      have := congrArg norm h1
      rwa [norm_smul, norm_smul, hfx, hp1, mul_one, mul_one,
        Real.norm_of_nonneg (sub_nonneg.mpr t.2.2), Real.norm_of_nonneg t.2.1] at this
    have ht0 : (t : ℝ) ≠ 0 := by intro h0; rw [h0] at h2; norm_num at h2
    rw [h2] at h1
    exact hp ⟨x, Subtype.ext (smul_right_injective E ht0 h1)⟩
  refine ⟨{
    toFun := fun z => ⟨‖(1 - (z.1 : ℝ)) • (f z.2 : E) - (z.1 : ℝ) • (p : E)‖⁻¹ •
        ((1 - (z.1 : ℝ)) • (f z.2 : E) - (z.1 : ℝ) • (p : E)), by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
        inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hne z.1 z.2))]⟩
    continuous_toFun := by
      refine Continuous.subtype_mk ?_ _
      refine Continuous.smul ?_ (by fun_prop)
      exact Continuous.inv₀ (by fun_prop) fun z => norm_ne_zero_iff.mpr (hne z.1 z.2)
    map_zero_left := fun x => by
      ext1
      simp only [Icc.coe_zero, sub_zero, one_smul, zero_smul, norm_eq_of_mem_sphere (f x), inv_one]
    map_one_left := fun x => by
      ext1
      simp [norm_eq_of_mem_sphere p] }⟩

end RoundSphere

/-- **Non-contractibility of spheres**: a continuous self-map of `Sⁿ = OnePoint ℝⁿ` homotopic to the
identity is surjective. This discharges the explicit hypothesis `HSFormal.SphereSelfMapSurjective`
of Section 7 (via Brouwer's fixed-point theorem). -/
theorem sphereSelfMapSurjective : SphereSelfMapSurjective := by
  intro n g hg p
  by_contra hp
  set e := roundSphere n
  let eC : C(OnePoint (EuclideanSpace ℝ (Fin n)), sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) :=
    ⟨e, e.continuous⟩
  let eS : C(sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1, OnePoint (EuclideanSpace ℝ (Fin n))) :=
    ⟨e.symm, e.symm.continuous⟩
  let f : C(sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1,
      sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) := eC.comp (g.comp eS)
  have hf : f.Homotopic (ContinuousMap.id _) := by
    have h := (ContinuousMap.Homotopic.refl eC).comp (hg.comp (ContinuousMap.Homotopic.refl eS))
    convert h using 1
    ext1 x
    simp only [ContinuousMap.id_apply, ContinuousMap.id_comp, ContinuousMap.comp_apply,
        ContinuousMap.coe_mk, Homeomorph.apply_symm_apply, eC, eS]
  have hmiss : e p ∉ range f := by
    rintro ⟨x, hx⟩
    refine hp ⟨e.symm x, ?_⟩
    have : e (g (e.symm x)) = e p := hx
    exact e.injective this
  have hconst := (hf.symm.trans (homotopic_const_of_not_mem_range f (e p) hmiss))
  exact false_of_homotopy_id_const_sphere _ hconst.some

end HSFormal

end
end

end _Consolidated_002

-- Source: HSFormal.WeakInputs
section _Consolidated_003

@[expose] public section

/-!
# Weakened published inputs: no Lee theorem, Newman only for prime order

This file replaces two of the published inputs of `HSFormal/Statement.lean` by weaker ones
(blueprint/inputs-assessment.md, §§2e, 3e):

* `HSFormal.CompactTorsionFreeContainsPadic` ([Tao11, Lemma 7]), a statement about compact
  groups only, replaces `HSFormal.CompactNonLieContainsPadic` ([Lee97, Thm 3.1]);
* `HSFormal.NewmanPrimeOrder` (Newman's theorem for cyclic groups of prime order, the case to
  which [Pa18, Theorem (Newman)] and [Tao11, Thms 5–6] are reduced) replaces
  `HSFormal.UniformNewman`; `HSFormal.newmanPrimeOrder_of_uniformNewman` shows it is weaker.

* `HSFormal.noSmallSubgroups_of_metric'`: no small subgroups. In `T = closure S ⊆ W` an element of
  finite order `> 1` has a power `h` of prime order `q`; all powers of `h` lie in `T ⊆ W`, so
  `h` moves `U` by less than `ε` along whole orbits, and `NewmanPrimeOrder` plus faithfulness give
  `h = 1`. Hence the compact group `T` is torsion-free, and if nontrivial it contains `ℤ_[p]`,
  contradicting `PadicExclusion`. No Lie theory is used.
* `HSFormal.hilbertSmith_all_of_padicExclusion'`: the top-level reduction from `NSSIsLie`,
  `CompactTorsionFreeContainsPadic`, `NewmanPrimeOrder` and `PadicExclusion`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Filter
open scoped Topology

namespace HSFormal

/-- **[Tao11, Lemma 7]**: T. Tao, *The Hilbert–Smith conjecture*, blog post, 13 Aug 2011,
https://terrytao.wordpress.com/2011/08/13/the-hilbert-smith-conjecture/ , Lemma 7: "Let `G` be a
compact first-countable group which does not contain any non-trivial periodic elements or a
continuously embedded copy of `ℤ_p` for any `p`. Then `G` is trivial." (Proof: pass to the compact
monothetic `cl ⟨g⟩` and write it, by Peter–Weyl, as a sequential inverse limit of compact abelian
Lie groups; alternatively by Pontryagin duality [HR, §§24–25]: a compact abelian group is
torsion-free iff its discrete dual is divisible, and a nonzero divisible group surjects onto
`ℚ` or some `ℤ(p^∞)`, whose duals, the solenoid `𝔸/ℚ` ⊇ `∏ₚ ℤ_p` (the profinite completion of `ℤ`) ⊇ `ℤ_p` and `ℤ_p`, then embed.)

Contrapositive form, stated conservatively: `C` is a compact Hausdorff second-countable (hence
first-countable) topological group, nontrivial and without nontrivial elements of finite order;
then some `ℤ_[p]` embeds. Since `ℤ_[p]` is compact and `C` Hausdorff, a continuous injective
homomorphism is a closed topological embedding ("continuously embedded copy"). -/
def CompactTorsionFreeContainsPadic : Prop :=
  ∀ (C : Type) [Group C] [TopologicalSpace C] [IsTopologicalGroup C] [CompactSpace C]
    [T2Space C] [SecondCountableTopology C], Nontrivial C →
    (∀ g : C, IsOfFinOrder g → g = 1) →
    ∃ (p : ℕ) (_ : Fact p.Prime) (ι : Multiplicative ℤ_[p] →* C),
      Continuous ι ∧ Function.Injective ι

/-- **Newman's theorem for prime order** ([Pa18, Theorem (Newman)] for `G = ℤ/q`, which is the
case its proof reduces to, "the ε > 0 we produce must be independent of p"; [Tao11, Thms 5–6];
M. H. A. Newman, Quart. J. Math. 2 (1931) 1–8; A. Dress, Topology 8 (1969) 203–207). For a
nonempty open subset `U` of a connected (Hausdorff, second-countable, boundaryless, topological)
manifold `M` with a compatible metric there is `ε > 0` such that, for every prime `q`, every
homeomorphism `f` of `M` with `f^[q] = id` moving every point of `U` by less than `ε` along its
whole orbit (`dist (f^[k] x) x < ε` for all `k`, i.e. `d(x, gx) < ε` for all `g ∈ ⟨f⟩`) is the
identity. Pardon assumes only `≤ ε`; `ε` depends on `(M, d, U)`, not on `q` or `f`. (Displacement
of one step only would be false: rotations of `S¹` by `2π/q`.) A special case of
`HSFormal.UniformNewman`, see `HSFormal.newmanPrimeOrder_of_uniformNewman`. -/
def NewmanPrimeOrder : Prop :=
  ∀ (n : ℕ) (M : Type) [MetricSpace M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M] (U : Set M),
    IsOpen U → U.Nonempty →
    ∃ ε > 0, ∀ q : ℕ, q.Prime → ∀ f : M ≃ₜ M, (∀ x, f^[q] x = x) →
      (∀ k : ℕ, ∀ x ∈ U, dist (f^[k] x) x < ε) → ∀ x, f x = x

/-- Sanity link: the uniform Newman theorem for compact Lie groups implies the prime-order case
(apply it to the finite discrete group generated by `f`). -/
theorem newmanPrimeOrder_of_uniformNewman (hN : UniformNewman) : NewmanPrimeOrder := by
  intro n M _ _ _ _ U hU hUne
  obtain ⟨ε, hε, hC⟩ := hN n M U hU hUne
  refine ⟨ε, hε, fun q hq f hper hdisp => ?_⟩
  set σ : Equiv.Perm M := f.toEquiv
  have hσpow : ∀ k : ℕ, ⇑(σ ^ k) = (⇑f)^[k] := fun k => Equiv.Perm.coe_pow σ k
  have hσfin : IsOfFinOrder σ := isOfFinOrder_iff_pow_eq_one.mpr
    ⟨q, hq.pos, Equiv.ext fun x => by rw [hσpow]; exact hper x⟩
  let C := Subgroup.zpowers σ
  let : TopologicalSpace C := ⊥
  have : DiscreteTopology C := ⟨rfl⟩
  have : Finite C := finite_zpowers.2 hσfin
  have hpow : ∀ c : C, ∃ k : ℕ, (fun x : M => c • x) = (⇑f)^[k] := by
    intro c
    obtain ⟨k, hk⟩ := (hσfin.mem_powers_iff_mem_zpowers).2 c.2
    exact ⟨k, funext fun x => by rw [Subgroup.smul_def, ← hk, Equiv.Perm.smul_def, hσpow]⟩
  have : ContinuousSMul C M := ⟨continuous_prod_of_discrete_left.2 fun c => by
    obtain ⟨k, hk⟩ := hpow c
    rw [hk]
    exact f.continuous.iterate k⟩
  have htriv := hC C (isLieGroup_of_discreteTopology C) fun c x hx => by
    obtain ⟨k, hk⟩ := hpow c
    rw [show c • x = (⇑f)^[k] x from congrFun hk x]
    exact hdisp k x hx
  intro x
  exact htriv ⟨σ, Subgroup.mem_zpowers σ⟩ x

section Reduction

variable {n : ℕ} {M : Type} {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [T2Space G] [SecondCountableTopology G]

/-- An element of finite order `≠ 1` has a power of prime order. -/
theorem exists_prime_pow_ne_one {H : Type*} [Monoid H] {g : H} (hg : IsOfFinOrder g)
    (hne : g ≠ 1) : ∃ (q : ℕ) (j : ℕ), q.Prime ∧ (g ^ j) ^ q = 1 ∧ g ^ j ≠ 1 := by
  have h1 : orderOf g ≠ 1 := fun h => hne (orderOf_eq_one_iff.1 h)
  obtain ⟨q, hq, hqd⟩ := Nat.exists_prime_and_dvd h1
  have hm : 0 < orderOf g := hg.orderOf_pos
  refine ⟨q, orderOf g / q, hq, ?_, ?_⟩
  · rw [← pow_mul, Nat.div_mul_cancel hqd, pow_orderOf_eq_one]
  · exact pow_ne_one_of_lt_orderOf (Nat.div_pos (Nat.le_of_dvd hm hqd) hq.pos).ne'
      (Nat.div_lt_self hm hq.one_lt)

/-- **Step 12.R2 without Lie theory** (cf. [Tao11, §3]), for a compatible metric on `M`: the
group has no small subgroups. Take a compact neighbourhood `K` of a point, `U = interior K`, the
prime-order Newman threshold `ε` on `U`, an identity neighbourhood `V` moving `K` by less than
`ε`, and a compact identity neighbourhood `W ⊆ V`. For a subgroup `S ⊆ W`, `T = closure S ⊆ W`
is compact; every power of an element of `T` lies in `W`, so an element of prime order acts with
small displacement along whole orbits and is trivial. Thus `T` is torsion-free, and
`CompactTorsionFreeContainsPadic` with the p-adic exclusion forces `T = 1`. -/
theorem noSmallSubgroups_of_metric' (hT : CompactTorsionFreeContainsPadic)
    (hNewman : NewmanPrimeOrder) (hP : PadicExclusion) [LocallyCompactSpace G]
    [MetricSpace M] [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [ConnectedSpace M] [MulAction G M] [ContinuousSMul G M] [FaithfulSMul G M] :
    NoSmallSubgroups G := by
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  obtain ⟨x₀⟩ : Nonempty M := inferInstance
  obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x₀
  obtain ⟨ε, hε, hN⟩ := hNewman n M (interior K) isOpen_interior
    ⟨x₀, mem_interior_iff_mem_nhds.2 hKx⟩
  obtain ⟨V, hV, hmove⟩ := exists_mem_nhds_uniform_displacement (G := G) hK hε
  obtain ⟨W, hW, hWV, hWc⟩ := local_compact_nhds hV
  refine ⟨W, hW, fun S hS => ?_⟩
  set T := S.topologicalClosure
  have hTW : (T : Set G) ⊆ W := by
    rw [Subgroup.topologicalClosure_coe]
    exact closure_minimal hS hWc.isClosed
  have hTc : IsCompact (T : Set G) := hWc.of_isClosed_subset S.isClosed_topologicalClosure hTW
  -- an element of `T` of prime order acts trivially (Newman), hence is trivial (faithfulness)
  have hprime : ∀ h ∈ T, ∀ q : ℕ, q.Prime → h ^ q = 1 → h = 1 := by
    intro h hh q hq hpow
    have hit : ∀ (k : ℕ) (x : M), (⇑(Homeomorph.smul h))^[k] x = h ^ k • x := by
      intro k x
      have : ⇑(Homeomorph.smul (α := M) h) = fun y => h • y := funext (Homeomorph.smul_apply h)
      rw [this, smul_iterate]
    have hfix := hN q hq (Homeomorph.smul h)
      (fun x => by rw [hit, hpow, one_smul])
      (fun k x hx => by
        rw [hit]
        exact hmove _ (hWV (hTW (T.pow_mem hh k))) x (interior_subset hx))
    exact eq_of_smul_eq_smul (α := M) fun x => by
      rw [one_smul]; exact (Homeomorph.smul_apply h x).symm.trans (hfix x)
  -- hence `T` is torsion-free
  have htf : ∀ g : T, IsOfFinOrder g → g = 1 := by
    intro g hg
    by_contra hne
    obtain ⟨q, j, hq, hpow, hne'⟩ := exists_prime_pow_ne_one hg hne
    refine hne' (Subtype.ext ?_)
    refine hprime _ (g ^ j).2 q hq ?_
    rw [← Subgroup.coe_pow, hpow, Subgroup.coe_one]
  have : CompactSpace T := isCompact_iff_compactSpace.mp hTc
  have : SecondCountableTopology T := inferInstanceAs (SecondCountableTopology (T : Set G))
  refine (Subgroup.eq_bot_iff_forall S).2 fun g hg => ?_
  by_contra hg1
  have hnt : Nontrivial T :=
    ⟨⟨⟨g, S.le_topologicalClosure hg⟩, 1, fun h => hg1 (congrArg Subtype.val h)⟩⟩
  obtain ⟨p, _, ι, hcont, hinj⟩ := hT T hnt htf
  exact false_of_padic_hom hP (n := n) (M := M) (T.subtype.comp ι)
    (continuous_subtypeVal.comp hcont) (Subtype.val_injective.comp hinj)

end Reduction

/-- **Section 12 with the weakened inputs**: the boundaryless Hilbert–Smith statement follows from
the p-adic exclusion, [Gol10, §8] (`NSSIsLie`), [Tao11, Lemma 7]
(`CompactTorsionFreeContainsPadic`) and Newman's theorem for prime order (`NewmanPrimeOrder`). -/
theorem hilbertSmith_of_padicExclusion' (hNSS : NSSIsLie) (hT : CompactTorsionFreeContainsPadic)
    (hNewman : NewmanPrimeOrder) (hP : PadicExclusion) : HilbertSmith := by
  intro n M _ _ _ _ _ G _ _ _ _ _ _ _ _ _
  refine hNSS G ?_
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  let : MetricSpace M := TopologicalSpace.metrizableSpaceMetric M
  exact noSmallSubgroups_of_metric' (n := n) (M := M) hT hNewman hP

/-- **Top-level reduction with the weakened inputs**: the p-adic exclusion, `NSSIsLie`,
`CompactTorsionFreeContainsPadic` and `NewmanPrimeOrder` give the Hilbert–Smith statement and the
p-adic exclusion for connected manifolds with or without boundary. -/
theorem hilbertSmith_all_of_padicExclusion' (hNSS : NSSIsLie)
    (hT : CompactTorsionFreeContainsPadic) (hNewman : NewmanPrimeOrder) (hP : PadicExclusion) :
    HilbertSmith ∧ HilbertSmithWithBoundary ∧ PadicExclusionWithBoundary :=
  have hHS := hilbertSmith_of_padicExclusion' hNSS hT hNewman hP
  ⟨hHS, hilbertSmithWithBoundary_of_hilbertSmith hHS,
    padicExclusionWithBoundary_of_padicExclusion hP⟩

end HSFormal

end

end _Consolidated_003
