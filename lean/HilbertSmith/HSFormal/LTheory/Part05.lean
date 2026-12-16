/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.LTheory.Part02
public import HSFormal.LTheory.Part03
public import HSFormal.LTheory.Part04

/-!
# `HSFormal.LTheory.Part05`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.LTheory.Model.Transport
section _Consolidated_001

@[expose] public section

/-!
# Transport of Poincaré complexes and pairs along Kar homotopy equivalences (L-model 11)

`blueprint/lower-L-construction.md` §4, row 11 (used by `Domination`, `FreeLine`, `Wall`).

* `KarHtpyEquiv p p'`: a chain homotopy equivalence `(C, p) ≃ (C', p')` in `Kar V` (data);
  `refl`, `symm`, `trans`, `dual`, `ofIsKarEquiv`.
* `SymPoincare.transport`: `(C', p', f φ f^*)` (strictly symmetric by construction, Poincaré as a
  composite of equivalences), `transportIsometry`, `Lconc.cls_transport`.
* **Truncation.** `truncHi`/`truncLo`: if `(C', p') ≃ (C, p)` with `(C, p)` supported in
  `[lo, hi]`, then `p'` is homotopic to a sub-idempotent `q ≤ p'` (same underlying complex `C'`)
  supported in `[lo, hi]` (`p' + (dT + Td)` for the truncated contraction `T`);
  `KarHtpyEquiv.trunc`, `SymPoincare.transportTrunc`, `Lconc.cls_transportTrunc`.
* **Cones.** `coneKarSplit`: `0 ⟶ D ⟶ Cone(j) ⟶ ΣB ⟶ 0` in `Kar V`; `isKarEquiv_coneMap`: the
  five lemma for cones of strict squares (via `isKarEquiv_middle`).
* **Pairs.** `SymPair.transportD` (target: `j' = j ≫ f`, `δφ' = f δφ f^*`, `Ψ' = c^* Ψ f`),
  `SymPair.transportBd` (boundary: `j' = g ≫ j`, `δφ' = j W j^* + δφ` with `W : gfφ(gf)^* ≃ φ`
  symmetrized over `ℚ`, `c^* Ψ' ≃ Ψ` by `transportRelDualityHomotopy`), `SymPair.transport` (both, with
  the homotopy-commuting square `transportSquare`), truncated versions, `NullCobordant.transport`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V]

/-! ### Kar homotopy equivalences -/

section KarHtpyEquiv

variable {C C' C'' : ChainComplex V ℤ}

/-- A chain homotopy equivalence `(C, p) ≃ (C', p')` in `Kar V`: Kar chain maps `f`, `g` with
homotopies (in `V`) `fg ≃ p` and `gf ≃ p'`. -/
structure KarHtpyEquiv (p : C ⟶ C) (p' : C' ⟶ C') where
  f : C ⟶ C'
  g : C' ⟶ C
  pf : p ≫ f = f
  fp : f ≫ p' = f
  pg : p' ≫ g = g
  gp : g ≫ p = g
  fg : Homotopy (f ≫ g) p
  gf : Homotopy (g ≫ f) p'

namespace KarHtpyEquiv

attribute [reassoc (attr := simp)] pf fp pg gp

variable {p : C ⟶ C} {p' : C' ⟶ C'} {p'' : C'' ⟶ C''} (e : KarHtpyEquiv p p')

lemma f_kar : p ≫ e.f ≫ p' = e.f := by simp

lemma g_kar : p' ≫ e.g ≫ p = e.g := by simp

lemma isKarEquiv : IsKarEquiv p p' e.f := ⟨e.g, e.g_kar, ⟨e.gf⟩, ⟨e.fg⟩⟩

/-- The identity of `(C, p)`. -/
@[simps]
def refl (hp : p ≫ p = p) : KarHtpyEquiv p p where
  f := p
  g := p
  pf := hp
  fp := hp
  pg := hp
  gp := hp
  fg := .ofEq hp
  gf := .ofEq hp

/-- The inverse equivalence. -/
@[simps]
def symm : KarHtpyEquiv p' p := ⟨e.g, e.f, e.pg, e.gp, e.pf, e.fp, e.gf, e.fg⟩

/-- Composition of equivalences. -/
@[simps]
def trans (e' : KarHtpyEquiv p' p'') : KarHtpyEquiv p p'' where
  f := e.f ≫ e'.f
  g := e'.g ≫ e.g
  pf := by simp
  fp := by simp
  pg := by simp
  gp := by simp
  fg := (homotopyCongr ((Homotopy.refl e.f).comp (e'.fg.comp (Homotopy.refl e.g))) (by simp)
    (by simp)).trans e.fg
  gf := (homotopyCongr ((Homotopy.refl e'.g).comp (e.gf.comp (Homotopy.refl e'.f))) (by simp)
    (by simp)).trans e'.gf

variable (J : StrictInvolution V) (N : ℤ) in
/-- The dual equivalence `(C'^{N-*}, p'^*) ≃ (C^{N-*}, p^*)`. -/
@[simps]
def dual : KarHtpyEquiv (dualHom J N p') (dualHom J N p) where
  f := dualHom J N e.f
  g := dualHom J N e.g
  pf := by rw [← dualHom_comp, e.fp]
  fp := by rw [← dualHom_comp, e.pf]
  pg := by rw [← dualHom_comp, e.gp]
  gp := by rw [← dualHom_comp, e.pg]
  fg := homotopyCongr (dualHomotopy J N e.gf) (dualHom_comp _ _ _ _) rfl
  gf := homotopyCongr (dualHomotopy J N e.fg) (dualHom_comp _ _ _ _) rfl

/-- Choose the data of an `IsKarEquiv`. -/
def ofIsKarEquiv {f : C ⟶ C'} (h : IsKarEquiv p p' f) (hf : p ≫ f ≫ p' = f) (hp : p ≫ p = p)
    (hp' : p' ≫ p' = p') : KarHtpyEquiv p p' where
  f := f
  g := h.choose
  pf := kar_left hp hf
  fp := kar_right hp' hf
  pg := kar_left hp' h.choose_spec.1
  gp := kar_right hp h.choose_spec.1
  fg := h.choose_spec.2.2.some
  gf := h.choose_spec.2.1.some

/-- The homotopy `gf ≃ p'` compressed to a Kar homotopy `p' H p'`. -/
def karGf (hp' : p' ≫ p' = p') : Homotopy (e.g ≫ e.f) p' :=
  karHomotopy (p := p') (q := p') e.gf (by simp) (by simp [hp'])

lemma karGf_kar (hp' : p' ≫ p' = p') (i j : ℤ) :
    p'.f i ≫ (e.karGf hp').hom i j ≫ p'.f j = (e.karGf hp').hom i j := by
  simp [karGf, idem_f hp', reassoc_of% (idem_f hp' i)]

/-- `gf` vanishes where `(C, p)` does. -/
lemma gf_f_eq_zero {r : ℤ} (hr : p.f r = 0) : (e.g ≫ e.f).f r = 0 := by
  rw [comp_f, ← e.gp, comp_f, hr, comp_zero, zero_comp]

end KarHtpyEquiv

end KarHtpyEquiv

/-! ### Truncation -/

section Trunc

variable {C : ChainComplex V ℤ} {p x : C ⟶ C}

@[reassoc]
lemma kar_hom_left {H : Homotopy x p} (hp : p ≫ p = p)
    (hH : ∀ i j, p.f i ≫ H.hom i j ≫ p.f j = H.hom i j) (i j : ℤ) :
    p.f i ≫ H.hom i j = H.hom i j := by
  rw [← hH, ← assoc, idem_f hp]

@[reassoc]
lemma kar_hom_right {H : Homotopy x p} (hp : p ≫ p = p)
    (hH : ∀ i j, p.f i ≫ H.hom i j ≫ p.f j = H.hom i j) (i j : ℤ) :
    H.hom i j ≫ p.f j = H.hom i j := by
  rw [← hH, assoc, assoc, idem_f hp]

/-- The homotopy `H : x ≃ p` cut off below source degree `hi`. -/
def truncHiHom (H : Homotopy x p) (hi i j : ℤ) : C.X i ⟶ C.X j :=
  if hi ≤ i then H.hom i j else 0

/-- The homotopy `H : x ≃ p` cut off above target degree `lo`. -/
def truncLoHom (H : Homotopy x p) (lo i j : ℤ) : C.X i ⟶ C.X j :=
  if j ≤ lo then H.hom i j else 0

/-- **Truncation above `hi`**: `p + dT + Td` with `T` the part of `H` starting in degrees `≥ hi`.
If `x` vanishes above `hi`, this is a sub-idempotent of `p`, homotopic to `p`, vanishing above
`hi`, and equal to `p + H d` in degree `hi`. -/
def truncHi (H : Homotopy x p) (hi : ℤ) : C ⟶ C :=
  p + Homotopy.nullHomotopicMap (truncHiHom H hi)

/-- **Truncation below `lo`**: `p + dT + Td` with `T` the part of `H` ending in degrees `≤ lo`. -/
def truncLo (H : Homotopy x p) (lo : ℤ) : C ⟶ C :=
  p + Homotopy.nullHomotopicMap (truncLoHom H lo)

lemma truncHi_f (H : Homotopy x p) (hi r : ℤ) : (truncHi H hi).f r =
    p.f r + (C.d r (r - 1) ≫ truncHiHom H hi (r - 1) r + truncHiHom H hi r (r + 1) ≫
      C.d (r + 1) r) := by
  rw [truncHi, add_f_apply, Homotopy.nullHomotopicMap_f (down_rel_succ r) (down_rel_pred r)]

lemma truncLo_f (H : Homotopy x p) (lo r : ℤ) : (truncLo H lo).f r =
    p.f r + (C.d r (r - 1) ≫ truncLoHom H lo (r - 1) r + truncLoHom H lo r (r + 1) ≫
      C.d (r + 1) r) := by
  rw [truncLo, add_f_apply, Homotopy.nullHomotopicMap_f (down_rel_succ r) (down_rel_pred r)]

/-- `p + dH + Hd = x` in each degree. -/
lemma p_add_dH_Hd (H : Homotopy x p) (r : ℤ) :
    p.f r + (C.d r (r - 1) ≫ H.hom (r - 1) r + H.hom r (r + 1) ≫ C.d (r + 1) r) = x.f r := by
  rw [homotopy_comm H r (r - 1) (r + 1) (down_rel_pred r) (down_rel_succ r)]; abel

variable (H : Homotopy x p)

lemma truncHi_f_above {hi r : ℤ} (hx : x.f r = 0) (hr : hi < r) : (truncHi H hi).f r = 0 := by
  rw [truncHi_f, truncHiHom, truncHiHom, ite_eq_left (by omega), ite_eq_left (by omega), p_add_dH_Hd, hx]

lemma truncHi_f_self (hi : ℤ) :
    (truncHi H hi).f hi = p.f hi + H.hom hi (hi + 1) ≫ C.d (hi + 1) hi := by
  rw [truncHi_f, truncHiHom, truncHiHom, ite_eq_right (by omega), ite_eq_left le_rfl, comp_zero, zero_add]

lemma truncHi_f_below {hi r : ℤ} (hr : r < hi) : (truncHi H hi).f r = p.f r := by
  rw [truncHi_f, truncHiHom, truncHiHom, ite_eq_right (by omega), ite_eq_right (by omega)]; simp

lemma truncLo_f_below {lo r : ℤ} (hx : x.f r = 0) (hr : r < lo) : (truncLo H lo).f r = 0 := by
  rw [truncLo_f, truncLoHom, truncLoHom, ite_eq_left (by omega), ite_eq_left (by omega), p_add_dH_Hd, hx]

lemma truncLo_f_self (lo : ℤ) :
    (truncLo H lo).f lo = p.f lo + C.d lo (lo - 1) ≫ H.hom (lo - 1) lo := by
  rw [truncLo_f, truncLoHom, truncLoHom, ite_eq_left le_rfl, ite_eq_right (by omega), zero_comp, add_zero]

lemma truncLo_f_above {lo r : ℤ} (hr : lo < r) : (truncLo H lo).f r = p.f r := by
  rw [truncLo_f, truncLoHom, truncLoHom, ite_eq_right (by omega), ite_eq_right (by omega)]; simp

/-- The truncation is homotopic to `p`. -/
def truncHiHomotopy (hi : ℤ) : Homotopy (truncHi H hi) p :=
  homotopyCongr ((Homotopy.nullHomotopy (truncHiHom H hi) (fun i j h ↦ by
    simp only [truncHiHom]; split_ifs <;> simp [H.zero i j h])).add (Homotopy.refl p))
    (add_comm _ _) (zero_add p)

/-- The truncation is homotopic to `p`. -/
def truncLoHomotopy (lo : ℤ) : Homotopy (truncLo H lo) p :=
  homotopyCongr ((Homotopy.nullHomotopy (truncLoHom H lo) (fun i j h ↦ by
    simp only [truncLoHom]; split_ifs <;> simp [H.zero i j h])).add (Homotopy.refl p))
    (add_comm _ _) (zero_add p)

variable {H} (hp : p ≫ p = p) (hH : ∀ i j, p.f i ≫ H.hom i j ≫ p.f j = H.hom i j)
include hp hH

lemma truncHi_comp_p {hi : ℤ} (hx : ∀ r, hi < r → x.f r = 0) : truncHi H hi ≫ p = truncHi H hi := by
  ext r
  rcases lt_trichotomy r hi with hr | rfl | hr
  · simp [truncHi_f_below H hr, idem_f hp]
  · simp only [comp_f, truncHi_f_self, add_comp, assoc, idem_f hp, ← p.comm,
      kar_hom_right_assoc hp hH]
  · simp [truncHi_f_above H (hx r hr) hr]

lemma p_comp_truncHi {hi : ℤ} (hx : ∀ r, hi < r → x.f r = 0) : p ≫ truncHi H hi = truncHi H hi := by
  ext r
  rcases lt_trichotomy r hi with hr | rfl | hr
  · simp [truncHi_f_below H hr, idem_f hp]
  · simp only [comp_f, truncHi_f_self, comp_add, idem_f hp, kar_hom_left_assoc hp hH]
  · simp [truncHi_f_above H (hx r hr) hr]

lemma truncHi_idem {hi : ℤ} (hx : ∀ r, hi < r → x.f r = 0) :
    truncHi H hi ≫ truncHi H hi = truncHi H hi := by
  ext r
  rcases lt_trichotomy r hi with hr | rfl | hr
  · simp [truncHi_f_below H hr, idem_f hp]
  · have hk : C.d (r + 1) r ≫ H.hom r (r + 1) ≫ C.d (r + 1) r = -(p.f (r + 1) ≫ C.d (r + 1) r) := by
      have h := homotopy_comm H (r + 1) r (r + 1 + 1) (down_rel_succ r) (down_rel_succ (r + 1))
      rw [hx (r + 1) (by omega)] at h
      rw [← assoc, show C.d (r + 1) r ≫ H.hom r (r + 1) = -(H.hom (r + 1) (r + 1 + 1) ≫
        C.d (r + 1 + 1) (r + 1)) - p.f (r + 1) by rw [← sub_eq_zero, h]; abel]
      simp
    simp only [comp_f, truncHi_f_self, add_comp, comp_add, assoc, idem_f hp, ← p.comm,
      kar_hom_left_assoc hp hH, kar_hom_right_assoc hp hH, hk, comp_neg]
    abel
  · simp [truncHi_f_above H (hx r hr) hr]

lemma truncLo_comp_p {lo : ℤ} (hx : ∀ r, r < lo → x.f r = 0) : truncLo H lo ≫ p = truncLo H lo := by
  ext r
  rcases lt_trichotomy r lo with hr | rfl | hr
  · simp [truncLo_f_below H (hx r hr) hr]
  · simp only [comp_f, truncLo_f_self, add_comp, assoc, idem_f hp, kar_hom_right hp hH]
  · simp [truncLo_f_above H hr, idem_f hp]

lemma p_comp_truncLo {lo : ℤ} (hx : ∀ r, r < lo → x.f r = 0) : p ≫ truncLo H lo = truncLo H lo := by
  ext r
  rcases lt_trichotomy r lo with hr | rfl | hr
  · simp [truncLo_f_below H (hx r hr) hr]
  · simp only [comp_f, truncLo_f_self, comp_add, idem_f hp, p.comm_assoc, kar_hom_left hp hH]
  · simp [truncLo_f_above H hr, idem_f hp]

lemma truncLo_idem {lo : ℤ} (hx : ∀ r, r < lo → x.f r = 0) :
    truncLo H lo ≫ truncLo H lo = truncLo H lo := by
  ext r
  rcases lt_trichotomy r lo with hr | rfl | hr
  · simp [truncLo_f_below H (hx r hr) hr]
  · have hk : C.d r (r - 1) ≫ H.hom (r - 1) r ≫ C.d r (r - 1) = -(C.d r (r - 1) ≫ p.f (r - 1)) := by
      have h := homotopy_comm H (r - 1) (r - 1 - 1) r (down_rel_pred (r - 1)) (down_rel_pred r)
      rw [hx (r - 1) (by omega)] at h
      rw [show H.hom (r - 1) r ≫ C.d r (r - 1) = -(C.d (r - 1) (r - 1 - 1) ≫
        H.hom (r - 1 - 1) (r - 1)) - p.f (r - 1) by rw [← sub_eq_zero, h]; abel]
      simp
    simp only [comp_f, truncLo_f_self, add_comp, comp_add, assoc, idem_f hp, p.comm_assoc,
      kar_hom_right hp hH, reassoc_of% hk, neg_comp]
    abel
  · simp [truncLo_f_above H hr, idem_f hp]

/-- `(C, p) ≃ (C, truncHi H hi)` via the sub-idempotent itself. -/
@[simps]
def truncHiEquiv {hi : ℤ} (hx : ∀ r, hi < r → x.f r = 0) : KarHtpyEquiv p (truncHi H hi) where
  f := truncHi H hi
  g := truncHi H hi
  pf := p_comp_truncHi hp hH hx
  fp := truncHi_idem hp hH hx
  pg := truncHi_idem hp hH hx
  gp := truncHi_comp_p hp hH hx
  fg := (Homotopy.ofEq (truncHi_idem hp hH hx)).trans (truncHiHomotopy H hi)
  gf := Homotopy.ofEq (truncHi_idem hp hH hx)

/-- `(C, p) ≃ (C, truncLo H lo)` via the sub-idempotent itself. -/
@[simps]
def truncLoEquiv {lo : ℤ} (hx : ∀ r, r < lo → x.f r = 0) : KarHtpyEquiv p (truncLo H lo) where
  f := truncLo H lo
  g := truncLo H lo
  pf := p_comp_truncLo hp hH hx
  fp := truncLo_idem hp hH hx
  pg := truncLo_idem hp hH hx
  gp := truncLo_comp_p hp hH hx
  fg := (Homotopy.ofEq (truncLo_idem hp hH hx)).trans (truncLoHomotopy H lo)
  gf := Homotopy.ofEq (truncLo_idem hp hH hx)

end Trunc

namespace KarHtpyEquiv

variable {C C' : ChainComplex V ℤ} {p : C ⟶ C} {p' : C' ⟶ C'} (e : KarHtpyEquiv p p')
  (hp' : p' ≫ p' = p')

/-- Truncate the target of `e` above `hi` (where `(C, p)` vanishes above `hi`). -/
def cutHi (hi : ℤ) (hs : ∀ r, hi < r → p.f r = 0) : KarHtpyEquiv p (truncHi (e.karGf hp') hi) :=
  e.trans (truncHiEquiv hp' (e.karGf_kar hp') fun r hr ↦ e.gf_f_eq_zero (hs r hr))

lemma cutHi_idem (hi : ℤ) (hs : ∀ r, hi < r → p.f r = 0) :
    truncHi (e.karGf hp') hi ≫ truncHi (e.karGf hp') hi = truncHi (e.karGf hp') hi :=
  truncHi_idem hp' (e.karGf_kar hp') fun r hr ↦ e.gf_f_eq_zero (hs r hr)

/-- The target idempotent `p'` truncated to `[lo, hi]` (where `(C, p)` is supported): a
sub-idempotent of `p'` on the same complex `C'`. -/
def truncIdem (lo hi : ℤ) (hs : SupportedIn p lo hi) : C' ⟶ C' :=
  truncLo ((e.cutHi hp' hi fun r hr ↦ hs r (Or.inr hr)).karGf
    (e.cutHi_idem hp' hi fun r hr ↦ hs r (Or.inr hr))) lo

variable (lo hi : ℤ) (hs : SupportedIn p lo hi)

lemma hx_lo : ∀ r, r < lo → ((e.cutHi hp' hi fun r hr ↦ hs r (Or.inr hr)).g ≫
    (e.cutHi hp' hi fun r hr ↦ hs r (Or.inr hr)).f).f r = 0 :=
  fun r hr ↦ KarHtpyEquiv.gf_f_eq_zero _ (hs r (Or.inl hr))

lemma truncIdem_idem : e.truncIdem hp' lo hi hs ≫ e.truncIdem hp' lo hi hs =
    e.truncIdem hp' lo hi hs :=
  truncLo_idem (e.cutHi_idem hp' hi fun r hr ↦ hs r (Or.inr hr)) (KarHtpyEquiv.karGf_kar _ _) (e.hx_lo hp' lo hi hs)

/-- **Truncation**: `(C, p) ≃ (C', truncIdem)`. -/
def trunc : KarHtpyEquiv p (e.truncIdem hp' lo hi hs) :=
  (e.cutHi hp' hi fun r hr ↦ hs r (Or.inr hr)).trans
    (truncLoEquiv (e.cutHi_idem hp' hi fun r hr ↦ hs r (Or.inr hr)) (KarHtpyEquiv.karGf_kar _ _) (e.hx_lo hp' lo hi hs))

lemma supportedIn_truncIdem : SupportedIn (e.truncIdem hp' lo hi hs) lo hi := by
  intro r hr
  rcases hr with hr | hr
  · exact truncLo_f_below _ (e.hx_lo hp' lo hi hs r hr) hr
  · rw [truncIdem, ← p_comp_truncLo (e.cutHi_idem hp' hi fun r hr ↦ hs r (Or.inr hr)) (KarHtpyEquiv.karGf_kar _ _)
      (e.hx_lo hp' lo hi hs), comp_f, truncHi_f_above _ (e.gf_f_eq_zero (hs r (Or.inr hr))) hr,
      zero_comp]

/-- The truncated idempotent is a summand of `p'`. -/
lemma p_comp_truncIdem : p' ≫ e.truncIdem hp' lo hi hs = e.truncIdem hp' lo hi hs := by
  rw [truncIdem, ← p_comp_truncLo (e.cutHi_idem hp' hi fun r hr ↦ hs r (Or.inr hr)) (KarHtpyEquiv.karGf_kar _ _)
      (e.hx_lo hp' lo hi hs), ← assoc, p_comp_truncHi hp' (e.karGf_kar hp')
      fun r hr ↦ e.gf_f_eq_zero (hs r (Or.inr hr))]

lemma truncIdem_comp_p : e.truncIdem hp' lo hi hs ≫ p' = e.truncIdem hp' lo hi hs := by
  rw [truncIdem, ← truncLo_comp_p (e.cutHi_idem hp' hi fun r hr ↦ hs r (Or.inr hr)) (KarHtpyEquiv.karGf_kar _ _)
      (e.hx_lo hp' lo hi hs), assoc, truncHi_comp_p hp' (e.karGf_kar hp')
      fun r hr ↦ e.gf_f_eq_zero (hs r (Or.inr hr))]

end KarHtpyEquiv

/-! ### Transport of Poincaré complexes -/

namespace SymPoincare

variable {J : StrictInvolution V} {N : ℤ}

/-- Transport of `P = (C, p, φ)` along a Kar equivalence `e : (C, p) ≃ (C', p')`:
`(C', p', f φ f^*)`. -/
@[simps, implicit_reducible]
def transport (P : SymPoincare J N) {C' : ChainComplex V ℤ} {p' : C' ⟶ C'} (hp' : p' ≫ p' = p')
    (hs : SupportedIn p' 0 N) (e : KarHtpyEquiv P.p p') : SymPoincare J N where
  C := C'
  p := p'
  p_idem := hp'
  support := hs
  φ := dualHom J N e.f ≫ P.φ ≫ e.f
  φ_kar := by simp only [assoc, e.fp]; rw [← assoc, ← dualHom_comp, e.fp]
  symm := P.symm.conj e.f
  poincare := (e.dual J N).isKarEquiv.comp (IsKarEquiv.comp P.poincare e.isKarEquiv
    (dualHom_idem P.p_idem) P.p_idem hp') (dualHom_idem hp') (dualHom_idem P.p_idem) hp'

/-- `P` is homotopy isometric to its transport. -/
@[simps]
def transportIsometry (P : SymPoincare J N) {C' : ChainComplex V ℤ} {p' : C' ⟶ C'}
    (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) (e : KarHtpyEquiv P.p p') :
    HomotopyIsometry P (P.transport hp' hs e) :=
  ⟨e.f, e.g, e.f_kar, e.g_kar, e.fg, e.gf, Homotopy.refl _⟩

lemma isometric_transport (P : SymPoincare J N) {C' : ChainComplex V ℤ} {p' : C' ⟶ C'}
    (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) (e : KarHtpyEquiv P.p p') :
    Isometric P (P.transport hp' hs e) :=
  ⟨P.transportIsometry hp' hs e⟩

/-- Transport along a Kar equivalence `(C, p) ≃ (C', p')` with `(C', p')` arbitrary: the
target idempotent is first truncated to `[0, N]` (`KarHtpyEquiv.trunc`). -/
abbrev transportTrunc (P : SymPoincare J N) {C' : ChainComplex V ℤ} {p' : C' ⟶ C'}
    (hp' : p' ≫ p' = p') (e : KarHtpyEquiv P.p p') : SymPoincare J N :=
  P.transport (e.truncIdem_idem hp' 0 N P.support) (e.supportedIn_truncIdem hp' 0 N P.support)
    (e.trunc hp' 0 N P.support)

lemma isometric_transportTrunc (P : SymPoincare J N) {C' : ChainComplex V ℤ} {p' : C' ⟶ C'}
    (hp' : p' ≫ p' = p') (e : KarHtpyEquiv P.p p') : Isometric P (P.transportTrunc hp' e) :=
  P.isometric_transport _ _ _

/-- A homotopy isometry as a Kar equivalence. -/
@[simps]
def HomotopyIsometry.toKarHtpyEquiv {P Q : SymPoincare J N} (e : HomotopyIsometry P Q) :
    KarHtpyEquiv P.p Q.p :=
  ⟨e.f, e.g, e.p_comp_f, e.f_comp_p, e.p_comp_g, e.g_comp_p, e.fg, e.gf⟩

end SymPoincare

lemma Lconc.cls_transport {A : InvCat} {N : ℤ} (P : SymPoincare A.inv N)
    {C' : ChainComplex A ℤ} {p' : C' ⟶ C'} (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N)
    (e : KarHtpyEquiv P.p p') : cls (P.transport hp' hs e) = cls P :=
  (cls_eq_of_isometry (P.transportIsometry hp' hs e)).symm

lemma Lconc.cls_transportTrunc {A : InvCat} {N : ℤ} (P : SymPoincare A.inv N)
    {C' : ChainComplex A ℤ} {p' : C' ⟶ C'} (hp' : p' ≫ p' = p') (e : KarHtpyEquiv P.p p') :
    cls (P.transportTrunc hp' e) = cls P :=
  cls_transport _ _ _ _

/-! ### The five lemma for cones in `Kar V` -/

section Susp

variable {B B' : ChainComplex V ℤ}

/-- The suspension `ΣB`: `(ΣB)_n = B_{n-1}`, `d = -d`. -/
@[simps, implicit_reducible]
def susp (B : ChainComplex V ℤ) : ChainComplex V ℤ where
  X n := B.X (n - 1)
  d n n' := -B.d (n - 1) (n' - 1)
  shape n n' h := by
    rw [B.shape, neg_zero]
    simp only [ComplexShape.down_Rel] at h ⊢
    omega
  d_comp_d' n n' n'' _ _ := by simp

/-- The suspension of a chain map. -/
@[simps]
def suspMap (f : B ⟶ B') : susp B ⟶ susp B' where
  f n := f.f (n - 1)

@[simp]
lemma suspMap_comp {B'' : ChainComplex V ℤ} (f : B ⟶ B') (g : B' ⟶ B'') :
    suspMap (f ≫ g) = suspMap f ≫ suspMap g := rfl

/-- The suspension of a homotopy. -/
def suspHomotopy {f g : B ⟶ B'} (H : Homotopy f g) : Homotopy (suspMap f) (suspMap g) where
  hom n m := -H.hom (n - 1) (m - 1)
  zero n m h := by
    rw [H.zero, neg_zero]
    simp only [ComplexShape.down_Rel] at h ⊢
    omega
  comm n := by
    rw [dNext_eq _ (down_rel_pred n), prevD_eq _ (down_rel_succ n)]
    have h := homotopy_comm H (n - 1) (n - 1 - 1) (n + 1 - 1) (down_rel_pred _)
      (by simp only [ComplexShape.down_Rel]; omega)
    simp only [susp_d, suspMap_f, neg_comp, comp_neg, neg_neg, h]

lemma isKarEquiv_suspMap {e : B ⟶ B} {e' : B' ⟶ B'} {m : B ⟶ B'} (h : IsKarEquiv e e' m) :
    IsKarEquiv (suspMap e) (suspMap e') (suspMap m) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  exact ⟨suspMap g, by rw [← suspMap_comp, ← suspMap_comp, hg], ⟨suspHomotopy H₁⟩,
    ⟨suspHomotopy H₂⟩⟩

end Susp

section ConeSplit

open homotopyCofiber

variable [HasBinaryBiproducts V] {B D : ChainComplex V ℤ} (j : B ⟶ D)

/-- The projection `Cone(j) ⟶ ΣB`, `(x, c) ↦ x`. -/
@[simps]
def coneToSusp : cone j ⟶ susp B where
  f n := fstX j n (n - 1) (down_rel_pred n)
  comm' n n' h := by
    obtain rfl : n' = n - 1 := by simp only [ComplexShape.down_Rel] at h; omega
    simp [d_fstX j n (n - 1) (n - 1 - 1) (down_rel_pred n) (down_rel_pred (n - 1))]

variable {j} {pB : B ⟶ B} {pD : D ⟶ D} (hB : pB ≫ pB = pB) (hD : pD ≫ pD = pD)
  (hj : pB ≫ j ≫ pD = j)

/-- The degreewise split sequence `0 ⟶ (D, p_D) ⟶ (Cone(j), p_B ⊕ p_D) ⟶ (ΣB, Σp_B) ⟶ 0` in
`Kar V`. -/
def coneKarSplit : KarSplit pD (coneMap pB pD (comm_of_kar hB hD hj)) (suspMap pB) (pD ≫ inr j)
    (coneToSusp j ≫ suspMap pB) where
  t n := sndX j n ≫ pD.f n
  s n := pB.f (n - 1) ≫ inlX j (n - 1) n (down_rel_pred n)
  t_kar n := by simp [idem_f hD]
  s_kar n := by simp [idem_f_assoc hB]
  it n := by simp [idem_f hD]
  sq n := by simp [idem_f hB]
  total n := by
    rw [coneMap_f _ n (n - 1) (down_rel_pred n)]
    simp [idem_f_assoc hB, idem_f_assoc hD, add_comm]

end ConeSplit

section ConeFive

variable [HasFiniteBiproducts V] [HasBinaryBiproducts V] {B D B' D' : ChainComplex V ℤ}
  {j : B ⟶ D} {j' : B' ⟶ D'} {pB : B ⟶ B} {pD : D ⟶ D} {pB' : B' ⟶ B'} {pD' : D' ⟶ D'}

/-- **The five lemma for cones** in `Kar V`: a strictly commuting square of Kar maps whose sides
are Kar equivalences induces a Kar equivalence of cones. -/
theorem isKarEquiv_coneMap (hB : pB ≫ pB = pB) (hD : pD ≫ pD = pD) (hB' : pB' ≫ pB' = pB')
    (hD' : pD' ≫ pD' = pD') (hj : pB ≫ j ≫ pD = j) (hj' : pB' ≫ j' ≫ pD' = j') {m : B ⟶ B'}
    {n : D ⟶ D'} (hm : pB ≫ m ≫ pB' = m) (hn : pD ≫ n ≫ pD' = n) (h : m ≫ j' = j ≫ n)
    (em : IsKarEquiv pB pB' m) (en : IsKarEquiv pD pD' n) :
    IsKarEquiv (coneMap pB pD (comm_of_kar hB hD hj)) (coneMap pB' pD' (comm_of_kar hB' hD' hj'))
      (coneMap m n h) := by
  have hm₁ := kar_left hB hm
  have hm₂ := kar_right hB' hm
  have hn₁ := kar_left hD hn
  have hn₂ := kar_right hD' hn
  refine isKarEquiv_middle hD (coneMap_idem _ hB hD) (by rw [← suspMap_comp, hB]) hD'
    (coneMap_idem _ hB' hD') (by rw [← suspMap_comp, hB']) ?_ ?_ ?_ ?_ (coneKarSplit hB hD hj)
    (coneKarSplit hB' hD' hj') hn ?_ ?_ ?_ ?_ en (isKarEquiv_suspMap em)
  · ext i; simp [idem_f_assoc hD]
  · ext i; simp [idem_f hB]
  · ext i; simp [idem_f_assoc hD']
  · ext i; simp [idem_f hB']
  · rw [coneMap_comp, coneMap_comp]; congr 1
  · rw [← suspMap_comp, ← suspMap_comp, hm]
  · ext i; simp [← comp_f_assoc, hn₁, hn₂]
  · ext i
    have e₁ : pB.f (i - 1) ≫ m.f (i - 1) = m.f (i - 1) := by rw [← comp_f, hm₁]
    have e₂ : m.f (i - 1) ≫ pB'.f (i - 1) = m.f (i - 1) := by rw [← comp_f, hm₂]
    simp only [comp_f, coneToSusp_f, suspMap_f, coneMap_f_fstX_assoc, assoc, e₁, e₂]

end ConeFive

/-! ### Transport of Poincaré pairs -/

section PairLemmas

variable {J : StrictInvolution V} {N : ℤ}

/-- Ranicki's `T` commutes with conjugation: `T(a^* h a) = a^* (T h) a`. -/
lemma transposeHomFamily_conj' {C D : ChainComplex V ℤ} (a : C ⟶ D)
    (h : ∀ i k, (dualComplex J N C).X i ⟶ C.X k) :
    transposeHomFamily J N (C := D) (D := D) (fun i k ↦ (dualHom J N a).f i ≫ h i k ≫ a.f k) =
      fun i k ↦ (dualHom J N a).f i ≫ transposeHomFamily J N h i k ≫ a.f k := by
  funext r r'
  simp only [transposeHomFamily, dualHom_f, J.star_comp, J.star_star, bidual_hom_f,
    Linear.units_smul_comp, Linear.comp_units_smul, assoc, f_comp_eqToHom a (sub_sub_cancel N r')]

lemma transposeHomFamily_eq {C : ChainComplex V ℤ} {φ φ' : dualComplex J N C ⟶ C}
    {H : Homotopy φ φ'} (hH : IsSymmHomotopy J N H) : transposeHomFamily J N H.hom = H.hom := by
  rwa [IsSymmHomotopy, transposeHomotopy_hom] at hH

/-- Two out of three for Kar equivalences: if `a` and `a ≫ b` are, so is `b`. -/
lemma IsKarEquiv.of_comp_left {X Y Z : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} {e'' : Z ⟶ Z}
    {a : X ⟶ Y} {b : Y ⟶ Z} (ha : IsKarEquiv e e' a) (ha' : e ≫ a ≫ e' = a)
    (hab : IsKarEquiv e e'' (a ≫ b)) (hb : e' ≫ b ≫ e'' = b) (he : e ≫ e = e)
    (he' : e' ≫ e' = e') (he'' : e'' ≫ e'' = e'') : IsKarEquiv e' e'' b := by
  obtain ⟨a', ha'', ⟨H₁⟩, ⟨H₂⟩⟩ := ha
  have hinv : IsKarEquiv e' e a' := ⟨a, ha', ⟨H₂⟩, ⟨H₁⟩⟩
  exact (hinv.comp hab he' he he'').of_homotopy
    (homotopyCongr (H₁.compRight b) (assoc _ _ _) (kar_left he' hb))

section RelDuality

variable [HasBinaryBiproducts V] {B D : ChainComplex V ℤ} {j : B ⟶ D}
  {φ₁ φ₂ : dualComplex J N B ⟶ B}

open homotopyCofiber in
/-- Changing `(φ, δφ)` along a homotopy `W : φ₁ ≃ φ₂` with `δφ₁ = j W j^* + δφ₂` changes the
relative duality map `Ψ` by the homotopy `K(α, β) = ± j W β`. -/
def transportRelDualityHomotopy (W : Homotopy φ₁ φ₂) (H₁ : Homotopy (dualHom J N j ≫ φ₁ ≫ j) 0)
    (H₂ : Homotopy (dualHom J N j ≫ φ₂ ≫ j) 0)
    (hH : ∀ r r', H₁.hom r r' = (dualHom J N j).f r ≫ W.hom r r' ≫ j.f r' + H₂.hom r r') :
    Homotopy (relDuality H₁) (relDuality H₂) where
  hom r r' := (r + 1).negOnePow •
    J.star (inlX j (N - r) (N + 1 - r) (down_rel_sub N r)) ≫ W.hom r r' ≫ j.f r'
  zero r r' h := by rw [W.zero r r' h]; simp
  comm r := by
    rw [dNext_eq _ (down_rel_pred r), prevD_eq _ (down_rel_succ r)]
    have hW := homotopy_comm W r (r - 1) (r + 1) (down_rel_pred r) (down_rel_succ r)
    have hR : relTop H₁ r = (D.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫
        (dualHom J N j).f (r - 1) ≫ W.hom (r - 1) r ≫ j.f r + relTop H₂ r := by
      simp [relTop, hH]
    have hrel : (ComplexShape.down ℤ).Rel (N + 1 - (r - 1)) (N + 1 - r) := by
      simp only [ComplexShape.down_Rel]; omega
    apply cone.ext_star (J := J) j (N + 1 - r) (N - r) (down_rel_sub N r)
    · simp only [relDuality_f, comp_add, add_comp, assoc, Linear.comp_units_smul,
        Linear.units_smul_comp, cone.star_fstX_inrX_assoc, cone.star_fstX_inlX_assoc, zero_comp,
        zero_add, cone.star_fstX_d_assoc j _ _ _ hrel, neg_comp,
        cone.star_fstX_inlX'_assoc j hrel (down_rel_sub N (r - 1)), hW, Hom.comm]
      rw [sub_add_cancel, star_d_XIsoOfEq_assoc]
      simp [Int.negOnePow_succ, smul_add, smul_smul]
    · simp only [relDuality_f, comp_add, add_comp, assoc, Linear.comp_units_smul,
        Linear.units_smul_comp, cone.star_sndX_inrX_assoc, cone.star_sndX_inlX_assoc, zero_comp,
        add_zero, cone.star_sndX_d_assoc j _ _ hrel, hR,
        cone.star_fstX_inlX'_assoc j hrel (down_rel_sub N (r - 1)), comp_zero, smul_zero]
      rw [sub_add_cancel, star_f_XIsoOfEq_assoc]
      simp [smul_smul]

lemma relDuality_comp_pD {pD : D ⟶ D} (hj : j ≫ pD = j) (H : Homotopy (dualHom J N j ≫ φ₁ ≫ j) 0)
    (hH : ∀ r r', H.hom r r' ≫ pD.f r' = H.hom r r') : relDuality H ≫ pD = relDuality H := by
  have hj' (i : ℤ) : j.f i ≫ pD.f i = j.f i := by rw [← comp_f, hj]
  ext r
  simp [relTop, hH, hj']

end RelDuality

end PairLemmas

namespace SymPair

open homotopyCofiber

variable [HasBinaryBiproducts V] {J : StrictInvolution V} {N : ℤ}

section TransportD

variable (X : SymPair J N) {D' : ChainComplex V ℤ} {pD' : D' ⟶ D'} (e : KarHtpyEquiv X.pD pD')

/-- The relative structure `f δφ f^*` on `j f`. -/
def transportDδφ : Homotopy (dualHom J N (X.j ≫ e.f) ≫ X.bd.φ ≫ X.j ≫ e.f) 0 :=
  homotopyCongr ((X.δφ.compRight e.f).compLeft (dualHom J N e.f)) (by simp) (by simp)

@[simp]
lemma transportDδφ_hom (r r' : ℤ) : (X.transportDδφ e).hom r r' =
    (dualHom J N e.f).f r ≫ X.δφ.hom r r' ≫ e.f.f r' := rfl

lemma relTop_transportDδφ (r : ℤ) :
    relTop (X.transportDδφ e) r = J.star (e.f.f (N + 1 - r)) ≫ relTop X.δφ r ≫ e.f.f r := by
  simp only [relTop, transportDδφ_hom, dualHom_f, assoc, star_f_XIsoOfEq_assoc]

/-- `Ψ' = c^* Ψ f` for the cone map `c = p_C ⊕ f : Cone(j) ⟶ Cone(j f)`. -/
lemma relDuality_transportDδφ (hc : X.bd.p ≫ X.j ≫ e.f = X.j ≫ e.f) :
    relDuality (X.transportDδφ e) = dualHom J (N + 1) (coneMap _ _ hc) ≫ X.Ψ ≫ e.f := by
  ext r
  have hφ : J.star (X.bd.p.f (N - r)) ≫ X.bd.φ.f r = X.bd.φ.f r := by
    rw [← dualHom_f, ← comp_f, X.bd.dualHom_p_comp_φ]
  simp [star_coneMap_f hc _ _ (down_rel_sub N r), relTop_transportDδφ, reassoc_of% hφ, add_comm]

lemma transportDδφ_kar (r r' : ℤ) :
    (dualHom J N pD').f r ≫ (X.transportDδφ e).hom r r' ≫ pD'.f r' = (X.transportDδφ e).hom r r' := by
  have h₁ : (dualHom J N pD').f r ≫ (dualHom J N e.f).f r = (dualHom J N e.f).f r := by
    rw [← comp_f, ← dualHom_comp, e.fp]
  have h₂ : e.f.f r' ≫ pD'.f r' = e.f.f r' := by rw [← comp_f, e.fp]
  simp only [transportDδφ_hom, assoc, h₂, reassoc_of% h₁]

lemma isSymmHomotopy_transportDδφ : IsSymmHomotopy J N (X.transportDδφ e) := by
  rw [IsSymmHomotopy, transposeHomotopy_hom]
  have e₁ : (X.transportDδφ e).hom =
      fun r r' ↦ (dualHom J N e.f).f r ≫ X.δφ.hom r r' ≫ e.f.f r' := rfl
  rw [e₁, transposeHomFamily_conj', transposeHomFamily_eq X.symm]

variable [HasFiniteBiproducts V]

/-- **Transport of a pair along a target equivalence** `e : (D, p_D) ≃ (D', p_D')`:
`(j f : C ⟶ D', (f δφ f^*, φ))`, with the same boundary.  Poincaré since
`Ψ' = c^* Ψ f` with `c = p_C ⊕ f` an equivalence of cones. -/
@[simps, implicit_reducible]
def transportD (hpD' : pD' ≫ pD' = pD') (hs : SupportedIn pD' 0 (N + 1)) : SymPair J N where
  bd := X.bd
  D := D'
  pD := pD'
  pD_idem := hpD'
  support := hs
  j := X.j ≫ e.f
  j_kar := by simp
  δφ := X.transportDδφ e
  δφ_kar := X.transportDδφ_kar e
  symm := X.isSymmHomotopy_transportDδφ e
  poincare := by
    have hc : X.bd.p ≫ X.j ≫ e.f = X.j ≫ e.f := by simp
    rw [relDuality_transportDδφ X e hc]
    have hC := isKarEquiv_coneMap X.bd.p_idem X.pD_idem X.bd.p_idem hpD' X.j_kar
      (j' := X.j ≫ e.f) (by simp) (by simp) e.f_kar hc
      (KarHtpyEquiv.refl X.bd.p_idem).isKarEquiv e.isKarEquiv
    exact hC.dualHom.comp (X.poincare.comp e.isKarEquiv (dualHom_coneIdem_idem X) X.pD_idem hpD')
      (dualHom_idem (coneMap_idem _ X.bd.p_idem hpD')) (dualHom_coneIdem_idem X) hpD'

end TransportD

section TransportBd

variable [Linear ℚ V] (X : SymPair J N) {C' : ChainComplex V ℤ} {p' : C' ⟶ C'}
  (e : KarHtpyEquiv X.bd.p p')

/-- The Kar homotopy `(gf) φ (gf)^* ≃ φ` on the boundary, before symmetrization. -/
def bdW₀ : Homotopy (dualHom J N (e.f ≫ e.g) ≫ X.bd.φ ≫ e.f ≫ e.g) X.bd.φ :=
  karHomotopy (p := dualHom J N X.bd.p) (q := X.bd.p)
    (homotopyCongr (conjHomotopy e.fg (Homotopy.refl X.bd.φ)) rfl X.bd.φ_kar)
    (by simp only [assoc, e.gp]; rw [← assoc (dualHom J N X.bd.p), ← dualHom_comp, assoc, e.gp])
    X.bd.φ_kar

omit [Linear ℚ V] in
lemma bdW₀_kar (r r' : ℤ) : (dualHom J N X.bd.p).f r ≫ (X.bdW₀ e).hom r r' ≫ X.bd.p.f r' =
    (X.bdW₀ e).hom r r' := by
  have h₁ (i : ℤ) : X.bd.p.f i ≫ X.bd.p.f i = X.bd.p.f i := idem_f X.bd.p_idem i
  have h₂ : J.star (X.bd.p.f (N - r)) ≫ J.star (X.bd.p.f (N - r)) = J.star (X.bd.p.f (N - r)) := by
    rw [← J.star_comp, h₁]
  simp [bdW₀, h₁, reassoc_of% h₂]

/-- The symmetrized Kar homotopy `W : (gf) φ (gf)^* ≃ φ` on the boundary. -/
def bdW : Homotopy (dualHom J N (e.f ≫ e.g) ≫ X.bd.φ ≫ e.f ≫ e.g) X.bd.φ :=
  symmHomotopy (X.bd.symm.conj _) X.bd.symm (X.bdW₀ e)

lemma bdW_kar (r r' : ℤ) : (dualHom J N X.bd.p).f r ≫ (X.bdW e).hom r r' ≫ X.bd.p.f r' =
    (X.bdW e).hom r r' :=
  kar_symmHomotopy_hom X.bd.p_idem _ _ _ (X.bdW₀_kar e) r r'

/-- The relative structure `j W j^* + δφ` on `j` for the boundary structure `(gf) φ (gf)^*`. -/
def transportBdδφ₀ :
    Homotopy (dualHom J N X.j ≫ (dualHom J N (e.f ≫ e.g) ≫ X.bd.φ ≫ e.f ≫ e.g) ≫ X.j) 0 :=
  (((X.bdW e).compRight X.j).compLeft (dualHom J N X.j)).trans X.δφ

/-- The relative structure of the transported pair, on `j' = g j`. -/
def transportBdδφ : Homotopy (dualHom J N (e.g ≫ X.j) ≫ (dualHom J N e.f ≫ X.bd.φ ≫ e.f) ≫
    e.g ≫ X.j) 0 :=
  homotopyCongr (X.transportBdδφ₀ e) (by simp) rfl

lemma transportBdδφ_hom : (X.transportBdδφ e).hom =
    (fun r r' ↦ (dualHom J N X.j).f r ≫ (X.bdW e).hom r r' ≫ X.j.f r') + X.δφ.hom := rfl

lemma transportBdδφ_kar (r r' : ℤ) : (dualHom J N X.pD).f r ≫ (X.transportBdδφ e).hom r r' ≫
    X.pD.f r' = (X.transportBdδφ e).hom r r' := by
  have h₁ : (dualHom J N X.pD).f r ≫ (dualHom J N X.j).f r = (dualHom J N X.j).f r := by
    rw [← comp_f, ← dualHom_comp, X.j_comp_pD]
  have h₂ : X.j.f r' ≫ X.pD.f r' = X.j.f r' := by rw [← comp_f, X.j_comp_pD]
  simp only [transportBdδφ_hom, Pi.add_apply, comp_add, add_comp, assoc, h₂, reassoc_of% h₁,
    X.δφ_kar]

lemma isSymmHomotopy_transportBdδφ : IsSymmHomotopy J N (X.transportBdδφ e) := by
  rw [IsSymmHomotopy, transposeHomotopy_hom, transportBdδφ_hom, transposeHomFamily_add,
    transposeHomFamily_conj', transposeHomFamily_eq (show IsSymmHomotopy J N (X.bdW e) from
      isSymmHomotopy_symmHomotopy _ _ _), transposeHomFamily_eq X.symm]

variable [HasFiniteBiproducts V]

lemma isKarEquiv_transportBd (hp' : p' ≫ p' = p') (hj : p' ≫ (e.g ≫ X.j) ≫ X.pD = e.g ≫ X.j) :
    IsKarEquiv (dualHom J (N + 1) (coneMap p' X.pD (comm_of_kar hp' X.pD_idem hj))) X.pD
      (relDuality (X.transportBdδφ e)) := by
  have hc : e.g ≫ X.j = (e.g ≫ X.j) ≫ X.pD := by simp
  have hC := isKarEquiv_coneMap hp' X.pD_idem X.bd.p_idem X.pD_idem hj X.j_kar e.g_kar
    (by simp) hc e.symm.isKarEquiv (KarHtpyEquiv.refl X.pD_idem).isKarEquiv
  have hl (r r' : ℤ) : (dualHom J N X.pD).f r ≫ (X.transportBdδφ e).hom r r' =
      (X.transportBdδφ e).hom r r' := by
    conv_lhs => rw [← X.transportBdδφ_kar e]
    rw [← assoc, ← comp_f, ← dualHom_comp, X.pD_idem, X.transportBdδφ_kar]
  have hr (r r' : ℤ) : (X.transportBdδφ e).hom r r' ≫ X.pD.f r' = (X.transportBdδφ e).hom r r' := by
    conv_lhs => rw [← X.transportBdδφ_kar e]
    rw [assoc, assoc, ← comp_f, X.pD_idem, X.transportBdδφ_kar]
  have hid : dualHom J (N + 1) (coneMap _ _ hc) ≫ relDuality (X.transportBdδφ e) =
      relDuality (X.transportBdδφ₀ e) := by
    ext r
    simp [star_coneMap_f hc _ _ (down_rel_sub N r), star_comp_relTop _ hl]
    rfl
  have hΨ := X.poincare.of_homotopy (homotopyCongr (transportRelDualityHomotopy (X.bdW e)
    (X.transportBdδφ₀ e) X.δφ fun _ _ ↦ rfl).symm rfl hid.symm)
  refine IsKarEquiv.of_comp_left hC.dualHom (dualHom_kar ?_) hΨ ?_
    (dualHom_coneIdem_idem X) (dualHom_idem (coneMap_idem _ hp' X.pD_idem)) X.pD_idem
  · rw [coneMap_comp, coneMap_comp]; congr 1 <;> simp
  · have hφ' : dualHom J N p' ≫ (dualHom J N e.f ≫ X.bd.φ ≫ e.f) =
        dualHom J N e.f ≫ X.bd.φ ≫ e.f := by rw [← assoc, ← dualHom_comp, e.fp]
    rw [← assoc, dualHom_coneMap_comp_relDuality _ _ hφ' hl, relDuality_comp_pD (by simp) _ hr]

/-- **Transport of a pair along a boundary equivalence** `e : (C, p_C) ≃ (C', p')`:
`(g j : C' ⟶ D, (j W j^* + δφ, f φ f^*))`, with boundary `bd.transport e` and the same target;
`W : (gf) φ (gf)^* ≃ φ` is the `ℚ`-symmetrized Kar homotopy.  Poincaré since
`c^* Ψ' ≃ Ψ` for the cone equivalence `c = g ⊕ p_D` (`transportRelDualityHomotopy`). -/
@[simps, implicit_reducible]
def transportBd (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) : SymPair J N where
  bd := X.bd.transport hp' hs e
  D := X.D
  pD := X.pD
  pD_idem := X.pD_idem
  support := X.support
  j := e.g ≫ X.j
  j_kar := by simp
  δφ := X.transportBdδφ e
  δφ_kar := X.transportBdδφ_kar e
  symm := X.isSymmHomotopy_transportBdδφ e
  poincare := X.isKarEquiv_transportBd e hp' (by simp)

/-- Transport along a boundary equivalence with arbitrary target idempotent, truncated to
`[0, N]` first. -/
abbrev transportBdTrunc (hp' : p' ≫ p' = p') : SymPair J N :=
  X.transportBd (e.trunc hp' 0 N X.bd.support) (e.truncIdem_idem hp' 0 N X.bd.support)
    (e.supportedIn_truncIdem hp' 0 N X.bd.support)

end TransportBd

section TransportBoth

variable [Linear ℚ V] [HasFiniteBiproducts V] (X : SymPair J N) {C' D' : ChainComplex V ℤ}
  {p' : C' ⟶ C'} {pD' : D' ⟶ D'} (e : KarHtpyEquiv X.bd.p p') (eD : KarHtpyEquiv X.pD pD')

/-- **Transport of a pair along an equivalence of pairs** `(e, e_D)`: boundary `bd.transport e`,
target `(D', p_D')`, map `g_C j f_D`. -/
abbrev transport (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) (hpD' : pD' ≫ pD' = pD')
    (hsD : SupportedIn pD' 0 (N + 1)) : SymPair J N :=
  (X.transportBd e hp' hs).transportD eD hpD' hsD

lemma transport_bd (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) (hpD' : pD' ≫ pD' = pD')
    (hsD : SupportedIn pD' 0 (N + 1)) :
    (X.transport e eD hp' hs hpD' hsD).bd = X.bd.transport hp' hs e := rfl

lemma transport_j (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) (hpD' : pD' ≫ pD' = pD')
    (hsD : SupportedIn pD' 0 (N + 1)) :
    (X.transport e eD hp' hs hpD' hsD).j = (e.g ≫ X.j) ≫ eD.f := rfl

/-- The square of the equivalence of pairs commutes up to homotopy: `f_C (g_C j f_D) ≃ j f_D`. -/
def transportSquare (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) (hpD' : pD' ≫ pD' = pD')
    (hsD : SupportedIn pD' 0 (N + 1)) :
    Homotopy (e.f ≫ (X.transport e eD hp' hs hpD' hsD).j) (X.j ≫ eD.f) :=
  homotopyCongr ((e.fg.compRight X.j).compRight eD.f) (by simp) (by simp)

/-- Transport along an equivalence of pairs with arbitrary idempotents, both truncated first. -/
abbrev transportTrunc (hp' : p' ≫ p' = p') (hpD' : pD' ≫ pD' = pD') : SymPair J N :=
  X.transport (e.trunc hp' 0 N X.bd.support) (eD.trunc hpD' 0 (N + 1) X.support)
    (e.truncIdem_idem hp' 0 N X.bd.support) (e.supportedIn_truncIdem hp' 0 N X.bd.support)
    (eD.truncIdem_idem hpD' 0 (N + 1) X.support) (eD.supportedIn_truncIdem hpD' 0 (N + 1) X.support)

end TransportBoth

end SymPair

/-- Null-cobordism is invariant under transport. -/
lemma NullCobordant.transport [HasFiniteBiproducts V] [HasBinaryBiproducts V] [Linear ℚ V]
    {J : StrictInvolution V} {N : ℤ} {P : SymPoincare J N} (h : NullCobordant P)
    {C' : ChainComplex V ℤ} {p' : C' ⟶ C'} (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N)
    (e : KarHtpyEquiv P.p p') : NullCobordant (P.transport hp' hs e) := by
  obtain ⟨X, rfl⟩ := h
  exact ⟨X.transportBd e hp' hs, rfl⟩

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.CutComplex
section _Consolidated_002

@[expose] public section

/-!
# Threshold cuts of free Poincaré complexes over `C_ℤ(A)` and their Thom complexes

Lower L-theory model, module 22 (`DecBij`), part 2: algebraic transversality, the half that does
not need the line complex.

* `SplitCx.quot`: for degreewise splittings `C_r = E_r ⊕ U_r` whose `U`-parts form a subcomplex
  (`SplitCx.IsSubU`: the `U → E` components of `d` vanish), the quotient complex
  `(E_r, π_E d ι_E)` with the chain map `toQuot = π_E : C ⟶ E`.
* **Threshold cuts.**  For a complex `C` over `C_ℤ(A)` whose differentials have propagation
  `≤ b` and thresholds `t` with `t (r - 1) + b ≤ t r` (the blueprint's `t_{r-1} ≤ t_r - b`), the
  upper parts `C_r|_{[t_r, ∞)}` (the `U`-parts of the self-dual cuts `CZ.cut (C.X r) (· < t r)`)
  form a subcomplex (`CZ.isSubU_lowCut`); the quotient is the **lower part**
  `C|_{(-∞, t_r)}`, all of whose chain objects lie in `negHalf` (`CutData.thomC_negHalf`).
* **The lower Thom complex** `CutData.thom` of a free Poincaré complex `P` (idempotent `0` or `1`
  in each degree) with cut data `D` (bound `b` for `d` and `φ`, thresholds `t`): the quotient
  complex `T = C|_{(-∞, t_*)}` with the pushforward structure `θ = q_% φ = q^* φ q`
  (`q = π_E : C ⟶ T`), a strictly symmetric (not Poincaré) complex over `C_ℤ(A)` supported in
  `[0, n]`.  Geometrically `T = C(M⁻, ∂M⁻)` for the lower half `M⁻` of the cut.
* **Poincaré modulo bounded objects** (`CutData.thom_isPoincare_mod`): the image of `(T, θ)` in
  `C_ℤ(A)/C_ℤ^{bdd}(A)` (`CZ.bddFiltration`) is Poincaré.  Proof: modulo bounded objects the
  cut idempotent `e_r = diag(χ_{v < t_r})` commutes with `d` and is `φ`-self-adjoint (the
  defects have bounded row support: `d` and `φ` have propagation `≤ b` and only finitely many
  thresholds are involved), so it is a reducing idempotent of `P` in the quotient
  (`SymPoincare.cut`, Poincaré), and `π_E`, `ι_E p` form a strict Kar isomorphism between that
  cut and the image of `(T, θ)` which carries the cut structure to `θ`
  (`SymPoincare.transport`).

By `KaroubiFiltration.contractibleMod_bd`, the boundary `∂T = Σ⁻¹Cone(θ)` of the Thom complex is
therefore contractible modulo bounded objects, which is the input for its window (Kar) model
(`Model/CutBoundary.lean`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

attribute [local implicit_reducible] CZ.cut CZ.diagSplitting

/-! ### Quotient complexes along degreewise splittings -/

namespace SplitCx

variable {V : Type*} [Category V] [Preadditive V] (C : ChainComplex V ℤ)
  (σ : ∀ r, Splitting (C.X r))

/-- The `U`-parts form a subcomplex: all `U → E` components of `d` vanish. -/
def IsSubU : Prop := ∀ r r', (σ r).ιU ≫ C.d r r' ≫ (σ r').πE = 0

variable {C σ}

lemma πE_ιE (r : ℤ) : (σ r).πE ≫ (σ r).ιE = 𝟙 _ - (σ r).πU ≫ (σ r).ιU := by
  rw [← (σ r).total]; abel

/-- **The quotient complex** `(E_r, π_E d ι_E)` by the subcomplex of `U`-parts. -/
@[simps, implicit_reducible]
def quot (h : IsSubU C σ) : ChainComplex V ℤ where
  X r := (σ r).E
  d r r' := (σ r).ιE ≫ C.d r r' ≫ (σ r').πE
  shape r r' hr := by rw [C.shape r r' hr]; simp
  d_comp_d' r r' r'' _ _ := by
    simp only [assoc]
    rw [← assoc (σ r').πE, πE_ιE, sub_comp, id_comp, comp_sub, comp_sub, C.d_comp_d_assoc,
      assoc, h r' r'']
    simp

/-- The quotient map `π_E : C ⟶ E`. -/
@[simps]
def toQuot (h : IsSubU C σ) : C ⟶ quot h where
  f r := (σ r).πE
  comm' r r' _ := by
    change (σ r).πE ≫ (σ r).ιE ≫ C.d r r' ≫ (σ r').πE = C.d r r' ≫ (σ r').πE
    rw [← assoc, πE_ιE, sub_comp, id_comp, assoc, h r r', comp_zero, sub_zero]

/-- **The subcomplex of `U`-parts** `(U_r, π_U d ι_U)`. -/
@[simps, implicit_reducible]
def sub (h : IsSubU C σ) : ChainComplex V ℤ where
  X r := (σ r).U
  d r r' := (σ r).ιU ≫ C.d r r' ≫ (σ r').πU
  shape r r' hr := by rw [C.shape r r' hr]; simp
  d_comp_d' r r' r'' _ _ := by
    have e : (σ r').πU ≫ (σ r').ιU = 𝟙 _ - (σ r').πE ≫ (σ r').ιE := by
      rw [← (σ r').total]; abel
    simp only [assoc]
    rw [← assoc (σ r').πU, e, sub_comp, id_comp, comp_sub, comp_sub, C.d_comp_d_assoc]
    simp only [assoc, reassoc_of% (h r r'), zero_comp, comp_zero, sub_zero]

/-- The inclusion `ι_U : U ⟶ C`. -/
@[simps]
def fromSub (h : IsSubU C σ) : sub h ⟶ C where
  f r := (σ r).ιU
  comm' r r' _ := by
    change (σ r).ιU ≫ C.d r r' = ((σ r).ιU ≫ C.d r r' ≫ (σ r').πU) ≫ (σ r').ιU
    have e : (σ r').πU ≫ (σ r').ιU = 𝟙 _ - (σ r').πE ≫ (σ r').ιE := by
      rw [← (σ r').total]; abel
    rw [assoc, assoc, e, comp_sub, comp_sub, comp_id]
    simp only [reassoc_of% (h r r'), zero_comp, sub_zero]

/-- The crossing components `ι_E d π_U : E_r ⟶ U_{r'}` (the extension class of
`0 ⟶ U ⟶ C ⟶ E ⟶ 0`). -/
def cross (r r' : ℤ) : (σ r).E ⟶ (σ r').U := (σ r).ιE ≫ C.d r r' ≫ (σ r').πU

end SplitCx

/-! ### Threshold cuts in `C_ℤ(A)` -/

namespace CZ

variable {A : InvCat}

lemma isZero_cut_U (X : A.cz) (p : ℤ → Prop) [DecidablePred p] {v : ℤ} (h : p v) :
    IsZero ((cut X p).U.obj v) := by
  change IsZero (if p v then splitE (X.obj v) else splitU (X.obj v)).U
  rw [ite_eq_left h]
  exact isZero_zero A

/-- The cut of degree `r` at the threshold `t r`: `E = C_r|_{(-∞, t_r)}`, `U = C_r|_{[t_r, ∞)}`. -/
abbrev lowCut (C : ChainComplex A.cz ℤ) (t : ℤ → ℤ) (r : ℤ) : Splitting (C.X r) :=
  cut (C.X r) (fun v ↦ v < t r)

/-- **Upper parts form a subcomplex** when `d` has propagation `≤ b` and `t (r - 1) + b ≤ t r`:
a position `v ≥ t_r` is moved by `d` to positions `≥ v - b ≥ t_{r-1}`. -/
lemma isSubU_lowCut (C : ChainComplex A.cz ℤ) (b : ℕ) (hd : ∀ r, PropLE (C.d r (r - 1)).1 b)
    (t : ℤ → ℤ) (ht : ∀ r, t (r - 1) + b ≤ t r) : SplitCx.IsSubU C (lowCut C t) := by
  intro r r'
  by_cases hr : r' = r - 1
  · subst hr
    ext w v
    rw [zero_apply]
    by_cases hv : v < t r
    · exact (isZero_cut_U (C.X r) (fun x ↦ x < t r) hv).eq_of_src _ _
    · by_cases hw : w < t (r - 1)
      · rw [cut_ιU_eq_diag, diag_comp_apply, cut_πE_eq_diag, comp_diag_apply,
          hd r w v (by rw [lt_abs]; have := ht r; omega), zero_comp, comp_zero]
      · exact (isZero_cut_E (C.X (r - 1)) (fun x ↦ x < t (r - 1)) hw).eq_of_tgt _ _
  · rw [C.shape r r' (by simp only [ComplexShape.down_Rel]; omega), zero_comp, comp_zero]

/-- A morphism of `C_ℤ(A)` agrees modulo bounded objects with another one if their entries agree
outside finitely many rows. -/
lemma proj_map_eq_of_rows {X Y : A.cz} (f g : X ⟶ Y) (lo hi : ℤ)
    (h : ∀ w v, w < lo ∨ hi < w → f.1 w v = g.1 w v) :
    (bddFiltration A).proj.F.map f = (bddFiltration A).proj.F.map g :=
  ((bddFiltration A).proj_map_eq_iff f g).2 (factorsThrough_bdd_of_rows (f - g) lo hi
    fun w v hw ↦ by rw [sub_apply, h w v hw, sub_self])

variable (A) in
/-- The projection `C_ℤ(A) ⟶ C_ℤ(A)/C_ℤ^{bdd}(A)` (germs at `±∞`). -/
abbrev projB : A.cz ⟶ (bddFiltration A).quot := (bddFiltration A).proj

/-! ### Cut data and the lower Thom complex -/

variable {n : ℤ}

/-- **Cut data** for a free Poincaré complex `P` over `C_ℤ(A)`: a bound `b` for the propagation
of `d` and `φ` (in all degrees), thresholds `t` with `t (r - 1) + b ≤ t r`, and freeness: the
Kar idempotent is `1` or `0` in each degree. -/
structure CutData (P : SymPoincare A.cz.inv n) where
  /-- A common propagation bound for `d` and `φ`. -/
  b : ℕ
  /-- The degree-dependent thresholds. -/
  t : ℤ → ℤ
  hd : ∀ r, PropLE (P.C.d r (r - 1)).1 b
  hφ : ∀ r, PropLE (P.φ.f r).1 b
  ht : ∀ r, t (r - 1) + b ≤ t r
  hp : ∀ r, P.p.f r = 𝟙 _ ∨ P.p.f r = 0

namespace CutData

variable {P : SymPoincare A.cz.inv n} (D : CutData P)

/-- The cut of degree `r`. -/
abbrev σ (r : ℤ) : Splitting (P.C.X r) := lowCut P.C D.t r

lemma isSubU : SplitCx.IsSubU P.C D.σ := isSubU_lowCut P.C D.b D.hd D.t D.ht

/-- The lower part `T = C|_{(-∞, t_*)}` (a quotient complex of `C`). -/
abbrev thomC : ChainComplex A.cz ℤ := SplitCx.quot D.isSubU

/-- The quotient map `q = π_E : C ⟶ T`. -/
abbrev q : P.C ⟶ D.thomC := SplitCx.toQuot D.isSubU

/-- The cut idempotent `e_r = diag(χ_{v < t_r})` of `C_r`. -/
abbrev e (r : ℤ) : P.C.X r ⟶ P.C.X r := (D.σ r).idem

lemma e_eq (r : ℤ) : D.e r = diag fun v ↦ if v < D.t r then 𝟙 ((P.C.X r).obj v) else 0 :=
  cut_idem _ _

include D in
lemma p_comm (r : ℤ) (x : P.C.X r ⟶ P.C.X r) : P.p.f r ≫ x = x ≫ P.p.f r := by
  rcases D.hp r with h | h <;> rw [h] <;> simp

include D in
lemma star_p (r : ℤ) : A.cz.inv.star (P.p.f r) = P.p.f r := by
  rcases D.hp r with h | h <;> rw [h]
  · exact A.cz.inv.star_id _
  · exact A.cz.inv.star_zero

@[reassoc]
lemma ιE_p_πE_ιE (r : ℤ) :
    (D.σ r).ιE ≫ P.p.f r ≫ (D.σ r).πE ≫ (D.σ r).ιE = (D.σ r).ιE ≫ P.p.f r := by
  rw [← Splitting.idem, D.p_comm, Casc.ιE_idem_assoc]

@[reassoc]
lemma πE_ιE_p_πE (r : ℤ) :
    (D.σ r).πE ≫ (D.σ r).ιE ≫ P.p.f r ≫ (D.σ r).πE = P.p.f r ≫ (D.σ r).πE := by
  rw [← assoc, ← Splitting.idem, ← reassoc_of% D.p_comm, Casc.idem_πE]

/-- The Kar idempotent of `T` induced by `p`. -/
def pT : D.thomC ⟶ D.thomC where
  f r := (D.σ r).ιE ≫ P.p.f r ≫ (D.σ r).πE
  comm' r r' _ := by
    change ((D.σ r).ιE ≫ P.p.f r ≫ (D.σ r).πE) ≫ ((D.σ r).ιE ≫ P.C.d r r' ≫ (D.σ r').πE) =
      ((D.σ r).ιE ≫ P.C.d r r' ≫ (D.σ r').πE) ≫ ((D.σ r').ιE ≫ P.p.f r' ≫ (D.σ r').πE)
    simp only [assoc]
    rw [D.ιE_p_πE_ιE_assoc, D.πE_ιE_p_πE, P.p.comm_assoc]

@[simp]
lemma pT_f (r : ℤ) : D.pT.f r = (D.σ r).ιE ≫ P.p.f r ≫ (D.σ r).πE := rfl

lemma pT_idem : D.pT ≫ D.pT = D.pT := by
  ext r : 1
  simp only [comp_f, pT_f, assoc]
  rw [D.ιE_p_πE_ιE_assoc, ← assoc (P.p.f r), idem_f P.p_idem]

lemma pT_support : SupportedIn D.pT 0 n := fun r hr ↦ by
  rw [pT_f, P.support r hr, zero_comp, comp_zero]

@[reassoc]
lemma q_pT : D.q ≫ D.pT = P.p ≫ D.q := by
  ext r : 1
  simp only [comp_f, pT_f, SplitCx.toQuot_f]
  exact D.πE_ιE_p_πE r

/-- The pushforward structure `θ = q^* φ q` on `T`. -/
abbrev θ : dualComplex A.cz.inv n D.thomC ⟶ D.thomC := dualHom A.cz.inv n D.q ≫ P.φ ≫ D.q

lemma θ_kar : dualHom A.cz.inv n D.pT ≫ D.θ ≫ D.pT = D.θ := by
  rw [θ, assoc, assoc, D.q_pT, ← assoc (dualHom _ _ D.pT), ← dualHom_comp, D.q_pT, dualHom_comp,
    assoc, ← assoc P.φ, ← assoc (dualHom _ _ P.p), P.φ_kar]

/-- **The lower Thom complex** `(T, p_T, q^* φ q)`: the lower part of the cut with the
pushforward structure, a strictly symmetric `n`-dimensional complex over `C_ℤ(A)` (not Poincaré;
Poincaré modulo bounded objects by `thom_isPoincare_mod`). -/
@[implicit_reducible]
def thom : SymComplex A.cz.inv n where
  C := D.thomC
  p := D.pT
  p_idem := D.pT_idem
  φ := D.θ
  φ_kar := D.θ_kar
  symm := P.symm.conj D.q

@[simp] lemma thom_C : D.thom.C = D.thomC := rfl

@[simp] lemma thom_p : D.thom.p = D.pT := rfl

@[simp] lemma thom_φ : D.thom.φ = D.θ := rfl

/-- All chain objects of the lower Thom complex lie in the negative half-line. -/
lemma thomC_negHalf (r : ℤ) : negHalf A (D.thomC.X r) :=
  ⟨D.t r - 1, fun v hv ↦ isZero_cut_E (P.C.X r) (fun x ↦ x < D.t r) (by omega)⟩

/-! ### The Thom complex is Poincaré modulo bounded objects -/

/-- Modulo bounded objects, the cut idempotent commutes with `d`. -/
lemma proj_e_d (r r' : ℤ) :
    (projB A).F.map (D.e r ≫ P.C.d r r') = (projB A).F.map (P.C.d r r' ≫ D.e r') := by
  by_cases hr : r' = r - 1
  · subst hr
    refine proj_map_eq_of_rows _ _ (D.t (r - 1)) (D.t r + D.b) fun w v hw ↦ ?_
    rw [D.e_eq, D.e_eq, diag_comp_apply, comp_diag_apply]
    have ht := D.ht r
    rcases hw with hw | hw
    · rw [ite_eq_left hw, comp_id]
      split_ifs with hv
      · rw [id_comp]
      · rw [zero_comp, D.hd r w v (by rw [lt_abs]; omega)]
    · rw [ite_eq_right (show ¬ w < D.t (r - 1) by omega), comp_zero]
      split_ifs with hv
      · rw [id_comp, D.hd r w v (by rw [lt_abs]; omega)]
      · rw [zero_comp]
  · rw [P.C.shape r r' (by simp only [ComplexShape.down_Rel]; omega), comp_zero, zero_comp]

/-- The cut idempotent, as a chain endomorphism of `C` modulo bounded objects. -/
def eBar : (projB A).mapC P.C ⟶ (projB A).mapC P.C where
  f r := (projB A).F.map (D.e r)
  comm' r r' _ := by
    simp only [Functor.mapHomologicalComplex_obj_d, ← Functor.map_comp]
    exact D.proj_e_d r r'

@[simp] lemma eBar_f (r : ℤ) : D.eBar.f r = (projB A).F.map (D.e r) := rfl

/-- Modulo bounded objects, the cut idempotent is `φ`-self-adjoint. -/
lemma proj_e_φ (r : ℤ) :
    (projB A).F.map (D.e (n - r) ≫ P.φ.f r) = (projB A).F.map (P.φ.f r ≫ D.e r) := by
  refine proj_map_eq_of_rows _ _ (min (D.t r) (D.t (n - r) - D.b))
    (max (D.t r) (D.t (n - r) + D.b)) fun w v hw ↦ ?_
  rw [D.e_eq, D.e_eq, diag_comp_apply, comp_diag_apply]
  rcases hw with hw | hw
  · rw [ite_eq_left (show w < D.t r by omega), comp_id]
    split_ifs with hv
    · rw [id_comp]
    · rw [zero_comp, D.hφ r w v (by rw [lt_abs]; omega)]
  · rw [ite_eq_right (show ¬ w < D.t r by omega), comp_zero]
    split_ifs with hv
    · rw [id_comp, D.hφ r w v (by rw [lt_abs]; omega)]
    · rw [zero_comp]

/-- **The cut idempotent is reducing for `P` modulo bounded objects.** -/
lemma isReducing : (P.map (projB A)).IsReducing D.eBar where
  idem := by
    ext r : 1
    simp only [comp_f, eBar_f, ← Functor.map_comp, Casc.idem_idem]
  comm := by
    ext r : 1
    simp only [comp_f, eBar_f, Functor.mapHomologicalComplex_map_f,
      ← Functor.map_comp, D.p_comm]
  adj := by
    ext r : 1
    simp only [comp_f, dualHom_f, eBar_f, InvFunctor.mapDual_f]
    rw [← (projB A).map_star, star_cut_idem, ← Functor.map_comp, ← Functor.map_comp]
    exact D.proj_e_φ r

/-- `ι_E ≫ p : T ⟶ C`, a chain map modulo bounded objects. -/
lemma proj_ιE_p_d (r r' : ℤ) :
    (projB A).F.map (((D.σ r).ιE ≫ P.p.f r) ≫ P.C.d r r') =
      (projB A).F.map (D.thomC.d r r' ≫ (D.σ r').ιE ≫ P.p.f r') := by
  by_cases hr : r' = r - 1
  · subst hr
    have e₁ : ((D.σ r).ιE ≫ P.p.f r) ≫ P.C.d r (r - 1) =
        (D.σ r).ιE ≫ P.C.d r (r - 1) ≫ P.p.f (r - 1) := by
      rw [assoc, P.p.comm]
    have e₂ : D.thomC.d r (r - 1) ≫ (D.σ (r - 1)).ιE ≫ P.p.f (r - 1) =
        ((D.σ r).ιE ≫ P.C.d r (r - 1) ≫ P.p.f (r - 1)) ≫ D.e (r - 1) := by
      rw [SplitCx.quot_d]
      simp only [assoc]
      rw [← assoc (D.σ (r - 1)).πE, ← Splitting.idem, ← D.p_comm (r - 1) (D.σ (r - 1)).idem]
    rw [e₁, e₂]
    refine proj_map_eq_of_rows _ _ (D.t (r - 1)) (D.t r + D.b) fun w v hw ↦ ?_
    rw [D.e_eq, comp_diag_apply]
    have ht := D.ht r
    rcases hw with hw | hw
    · rw [ite_eq_left hw, comp_id]
    · rw [ite_eq_right (show ¬ w < D.t (r - 1) by omega), comp_zero]
      by_cases hv : v < D.t r
      · rw [cut_ιE_eq_diag, diag_comp_apply]
        rcases D.hp (r - 1) with h | h <;> rw [h]
        · rw [comp_id, D.hd r w v (by rw [lt_abs]; omega), comp_zero]
        · rw [comp_zero, zero_apply, comp_zero]
      · exact (isZero_cut_E (P.C.X r) (fun x ↦ x < D.t r) hv).eq_of_src _ _
  · rw [P.C.shape r r' (by simp only [ComplexShape.down_Rel]; omega), comp_zero,
      D.thomC.shape r r' (by simp only [ComplexShape.down_Rel]; omega), zero_comp]

/-- The inclusion `T ⟶ C` modulo bounded objects. -/
def incl : (projB A).mapC D.thomC ⟶ (projB A).mapC P.C where
  f r := (projB A).F.map ((D.σ r).ιE ≫ P.p.f r)
  comm' r r' _ := by
    simp only [Functor.mapHomologicalComplex_obj_d, ← Functor.map_comp]
    exact D.proj_ιE_p_d r r'

@[simp] lemma incl_f (r : ℤ) : D.incl.f r = (projB A).F.map ((D.σ r).ιE ≫ P.p.f r) := rfl

/-- **The strict Kar isomorphism** between the cut of `P` along `ē` and the image of the Thom
complex, modulo bounded objects: `q p : (C, p ē) ⟶ (T, p_T)` and `ι_E p` back. -/
def thomEquiv : KarHtpyEquiv ((P.map (projB A)).cut D.isReducing).p ((projB A).mapH D.pT) where
  f := (projB A).mapH (P.p ≫ D.q)
  g := D.incl
  pf := by
    ext r : 1
    simp only [comp_f, eBar_f,
      Functor.mapHomologicalComplex_map_f, SplitCx.toQuot_f, ← Functor.map_comp, assoc]
    rw [← assoc (D.e r) (P.p.f r), ← D.p_comm r (D.e r), assoc (P.p.f r) (D.e r),
      Casc.idem_πE, ← assoc (P.p.f r) (P.p.f r), idem_f P.p_idem]
  fp := by
    ext r : 1
    simp only [comp_f, Functor.mapHomologicalComplex_map_f, SplitCx.toQuot_f, pT_f,
      ← Functor.map_comp, assoc, D.πE_ιE_p_πE]
    rw [← assoc (P.p.f r), idem_f P.p_idem]
  pg := by
    ext r : 1
    simp only [comp_f, Functor.mapHomologicalComplex_map_f, incl_f, pT_f, ← Functor.map_comp,
      assoc, D.ιE_p_πE_ιE_assoc]
    rw [idem_f P.p_idem]
  gp := by
    ext r : 1
    simp only [comp_f, eBar_f,
      Functor.mapHomologicalComplex_map_f, incl_f, ← Functor.map_comp, assoc]
    rw [← assoc (P.p.f r) (P.p.f r), idem_f P.p_idem, D.p_comm r (D.e r), ← assoc,
      Casc.ιE_idem]
  fg := Homotopy.ofEq (by
    ext r : 1
    simp only [comp_f, eBar_f,
      Functor.mapHomologicalComplex_map_f, incl_f, SplitCx.toQuot_f, ← Functor.map_comp, assoc]
    rw [← assoc (D.σ r).πE, ← Splitting.idem, ← D.p_comm, idem_f_assoc P.p_idem])
  gf := Homotopy.ofEq (by
    ext r : 1
    simp only [comp_f, Functor.mapHomologicalComplex_map_f, incl_f, SplitCx.toQuot_f, pT_f,
      ← Functor.map_comp, assoc]
    rw [idem_f_assoc P.p_idem])

lemma thomEquiv_conj :
    dualHom (bddFiltration A).quot.inv n D.thomEquiv.f ≫ ((P.map (projB A)).cut D.isReducing).φ ≫
      D.thomEquiv.f = (projB A).mapDual D.θ := by
  ext r : 1
  have hk : P.p.f (n - r) ≫ P.φ.f r ≫ P.p.f r = P.φ.f r := by
    have := congrArg (fun g ↦ g.f r) P.φ_kar
    simp only [comp_f, dualHom_f] at this
    rwa [D.star_p] at this
  simp only [thomEquiv, θ, comp_f, dualHom_f, eBar_f,
    InvFunctor.mapDual_f, Functor.mapHomologicalComplex_map_f, SplitCx.toQuot_f]
  rw [← (projB A).map_star, ← Functor.map_comp, ← Functor.map_comp, ← Functor.map_comp]
  congr 1
  change A.cz.inv.star (P.p.f (n - r) ≫ (D.σ (n - r)).πE) ≫ (P.φ.f r ≫ D.e r) ≫ P.p.f r ≫
    (D.σ r).πE = A.cz.inv.star (D.σ (n - r)).πE ≫ P.φ.f r ≫ (D.σ r).πE
  rw [A.cz.inv.star_comp, star_cut_πE, D.star_p]
  simp only [assoc]
  rw [← assoc (D.e r) (P.p.f r), ← D.p_comm r (D.e r), assoc (P.p.f r) (D.e r), Casc.idem_πE,
    reassoc_of% hk]

/-- **The lower Thom complex is Poincaré modulo bounded objects**: its image in
`C_ℤ(A)/C_ℤ^{bdd}(A)` is (by `thomEquiv`, `thomEquiv_conj`) the transport of the cut
`P.cut ē` of `P` along the reducing idempotent `ē`, which is Poincaré. -/
theorem thom_isPoincare_mod :
    IsPoincare (bddFiltration A).quot.inv n ((projB A).mapH D.pT) ((projB A).mapDual D.θ) := by
  have hp' : (projB A).mapH D.pT ≫ (projB A).mapH D.pT = (projB A).mapH D.pT := by
    rw [← Functor.map_comp, D.pT_idem]
  have hs : SupportedIn ((projB A).mapH D.pT) 0 n := fun r hr ↦ by
    rw [Functor.mapHomologicalComplex_map_f, D.pT_support r hr, Functor.map_zero]
  have h := (((P.map (projB A)).cut D.isReducing).transport hp' hs D.thomEquiv).poincare
  simp only [SymPoincare.transport_p, SymPoincare.transport_φ, D.thomEquiv_conj] at h
  exact h

end CutData

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.CutIsoGen
section _Consolidated_003

@[expose] public section

/-!
# Pushing union structures forward (lower L-theory model, module 22, `cutUnion ≃ ±P`, general part)

General tools for comparing the union `X ∪ Y = PairOn.union` of two Poincaré pairs with other
closed complexes.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

attribute [local implicit_reducible] PairOn.union PairOn.glue PairOn.toPair SymPair.closedOfIsZero

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

/-! ### A second-order homotopy -/

section SecondOrder

variable {B Z : ChainComplex V ℤ} {b₁ b₂ : B ⟶ Z} (Hd : Homotopy (b₁ + b₂) 0)
  {φ₁ φ₂ : dualComplex J N B ⟶ B} (W : Homotopy φ₁ φ₂)

/-- The second-order family `L = -(K^* W b₁ + b₂^* W K)` for `K : b₁ + b₂ ≃ 0`, `W : φ₁ ≃ φ₂`. -/
def soL (i k : ℤ) : (dualComplex J N Z).X i ⟶ Z.X k :=
  -((dualHomotopy J N Hd).hom i (i + 1) ≫ W.hom (i + 1) k ≫ b₁.f k +
    (dualHom J N b₂).f i ≫ W.hom i (i + 1) ≫ Hd.hom (i + 1) k)

/-- **The second-order identity**: `b₁ W b₁^* - b₂ W b₂^* - b₁ (φ₁ - φ₂) K^* + K (φ₁ - φ₂) b₂^*`
is the boundary `dL - Lδ` of `L = soL`. -/
lemma soL_spec (i i₀ i₁ i₂ : ℤ) (h₀ : i₀ + 1 = i) (h₁ : i + 1 = i₁) (h₂ : i₁ + 1 = i₂) :
    (dualHom J N b₁).f i ≫ W.hom i i₁ ≫ b₁.f i₁ - (dualHom J N b₂).f i ≫ W.hom i i₁ ≫ b₂.f i₁ -
        (dualHomotopy J N Hd).hom i i₁ ≫ (φ₁ - φ₂).f i₁ ≫ b₁.f i₁ +
        (dualHom J N b₂).f i ≫ (φ₁ - φ₂).f i ≫ Hd.hom i i₁ =
      soL Hd W i i₂ ≫ Z.d i₂ i₁ - (dualComplex J N Z).d i i₀ ≫ soL Hd W i₀ i₁ := by
  subst h₀ h₁ h₂
  have hW₀ := homotopy_comm W (i₀ + 1) i₀ (i₀ + 1 + 1) (by simp) (by simp)
  have hW₁ := homotopy_comm W (i₀ + 1 + 1) (i₀ + 1) (i₀ + 1 + 1 + 1) (by simp) (by simp)
  have hH := homotopy_comm Hd (i₀ + 1 + 1) (i₀ + 1) (i₀ + 1 + 1 + 1) (by simp) (by simp)
  have hD := homotopy_comm (dualHomotopy J N Hd) (i₀ + 1) i₀ (i₀ + 1 + 1) (by simp) (by simp)
  have c₁ : b₁.f (i₀ + 1 + 1 + 1) ≫ Z.d (i₀ + 1 + 1 + 1) (i₀ + 1 + 1) =
      B.d (i₀ + 1 + 1 + 1) (i₀ + 1 + 1) ≫ b₁.f (i₀ + 1 + 1) := b₁.comm _ _
  have c₂ : (dualComplex J N Z).d (i₀ + 1) i₀ ≫ (dualHom J N b₂).f i₀ =
      (dualHom J N b₂).f (i₀ + 1) ≫ (dualComplex J N B).d (i₀ + 1) i₀ :=
    ((dualHom J N b₂).comm _ _).symm
  simp only [add_f_apply, zero_f, add_zero, dualHom_add, dualHom_zero] at hW₀ hW₁ hH hD
  have eW₁ : W.hom (i₀ + 1 + 1) (i₀ + 1 + 1 + 1) ≫ B.d (i₀ + 1 + 1 + 1) (i₀ + 1 + 1) =
      φ₁.f (i₀ + 1 + 1) - φ₂.f (i₀ + 1 + 1) -
        (dualComplex J N B).d (i₀ + 1 + 1) (i₀ + 1) ≫ W.hom (i₀ + 1) (i₀ + 1 + 1) := by
    rw [hW₁]; abel
  have eW₀ : (dualComplex J N B).d (i₀ + 1) i₀ ≫ W.hom i₀ (i₀ + 1) =
      φ₁.f (i₀ + 1) - φ₂.f (i₀ + 1) - W.hom (i₀ + 1) (i₀ + 1 + 1) ≫ B.d (i₀ + 1 + 1) (i₀ + 1) := by
    rw [hW₀]; abel
  have eH : Hd.hom (i₀ + 1 + 1) (i₀ + 1 + 1 + 1) ≫ Z.d (i₀ + 1 + 1 + 1) (i₀ + 1 + 1) =
      b₁.f (i₀ + 1 + 1) + b₂.f (i₀ + 1 + 1) -
        B.d (i₀ + 1 + 1) (i₀ + 1) ≫ Hd.hom (i₀ + 1) (i₀ + 1 + 1) := by
    rw [hH]; abel
  have eD : (dualComplex J N Z).d (i₀ + 1) i₀ ≫ (dualHomotopy J N Hd).hom i₀ (i₀ + 1) =
      (dualHom J N b₁).f (i₀ + 1) + (dualHom J N b₂).f (i₀ + 1) -
        (dualHomotopy J N Hd).hom (i₀ + 1) (i₀ + 1 + 1) ≫
          (dualComplex J N B).d (i₀ + 1 + 1) (i₀ + 1) := by
    rw [hD]; simp
  simp only [soL, Preadditive.neg_comp, Preadditive.comp_neg, add_comp, comp_add, assoc]
  rw [c₁, ← assoc (W.hom (i₀ + 1 + 1) (i₀ + 1 + 1 + 1)), eW₁, eH,
    ← assoc ((dualComplex J N Z).d (i₀ + 1) i₀), eD, reassoc_of% c₂,
    ← assoc ((dualComplex J N B).d (i₀ + 1) i₀), eW₀]
  simp only [sub_f_apply, sub_comp, comp_sub, add_comp, comp_add, assoc]
  abel

end SecondOrder

/-! ### Chain maps `D^{N+1-*} ⟶ D` whose top families differ by a boundary -/

section TopDiff

variable {Z : ChainComplex V ℤ}

/-- If two chain maps `M₁, M₂ : Z^{N+1-*} ⟶ Z` have components `M_i.f r = h_i (r - 1) r` (up to
the cast `N + 1 - r = N - (r - 1)`) and `h₁ - h₂ = L d - δ L` for a degree-two family `L`, then
`M₁ ≃ M₂`. -/
def homotopyOfTopDiff (M₁ M₂ : dualComplex J (N + 1) Z ⟶ Z)
    (h₁ h₂ L : ∀ i k, (dualComplex J N Z).X i ⟶ Z.X k)
    (hM₁ : ∀ r, M₁.f r = (Z.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ h₁ (r - 1) r)
    (hM₂ : ∀ r, M₂.f r = (Z.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ h₂ (r - 1) r)
    (hL : ∀ i i₀ i₁ i₂, i₀ + 1 = i → i + 1 = i₁ → i₁ + 1 = i₂ →
      h₁ i i₁ - h₂ i i₁ = L i i₂ ≫ Z.d i₂ i₁ - (dualComplex J N Z).d i i₀ ≫ L i₀ i₁) :
    Homotopy M₁ M₂ :=
  Homotopy.equivSubZero.symm <| homotopyCongr (Homotopy.nullHomotopy' fun r r' _ ↦
    (Z.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ L (r - 1) r') (by
      ext r
      rw [Homotopy.nullHomotopicMap'_f (down_rel_succ r) (down_rel_pred r)]
      have h := hL (r - 1) (r - 1 - 1) r (r + 1) (by omega) (by omega) (by omega)
      have e := XIsoOfEq_star_d (J := J) Z (by omega : N + 1 - (r - 1) = N - (r - 1 - 1))
        (by omega : N + 1 - r = N - (r - 1))
      rw [sub_f_apply, hM₁, hM₂, ← comp_sub, h]
      simp only [comp_sub, Linear.units_smul_comp, Linear.comp_units_smul,
        reassoc_of% e]
      rw [show (r - 1).negOnePow = -r.negOnePow by rw [Int.negOnePow_sub, Int.negOnePow_one]; simp]
      simp only [Units.neg_smul, sub_neg_eq_add, assoc]
      abel) rfl

end TopDiff

/-! ### Pushing the union structure forward -/

section Push

variable [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V]

variable {B : SymPoincare J N} (X : PairOn B) (Y : PairOn B.neg)

/-- The splitting `B ≅ 0 ⊕ B` used by `PairOn.union`. -/
abbrev σU (B : SymPoincare J N) : BdSplit B zeroP B := BdSplit.ofRight B zeroP rfl

lemma union_φ_f (r : ℤ) : (X.union Y).φ.f r = relTop (Glue.δφZ (σU B) X Y) r := rfl

lemma union_p : (X.union Y).p = Glue.pU (σU B) X Y := rfl

/-- The union structure, typed on `Glue.U`. -/
abbrev unionφ : dualComplex J (N + 1) (Glue.U (σU B) X Y) ⟶ Glue.U (σU B) X Y := (X.union Y).φ

/-- The chain map `U^{N+1-*} ⟶ U` with the non-symmetrized union components `relTop Hns`. -/
def unionHns : dualComplex J (N + 1) (Glue.U (σU B) X Y) ⟶ Glue.U (σU B) X Y :=
  unionφ X Y - relTopDiff (Glue.δφZ (σU B) X Y) (Glue.Hns (σU B) X Y)

lemma unionHns_f (r : ℤ) : (unionHns X Y).f r = relTop (Glue.Hns (σU B) X Y) r := by
  rw [unionHns, sub_f_apply, relTopDiff_f, unionφ, union_φ_f]
  abel

/-- The symmetrized union structure is homotopic to the non-symmetrized one. -/
def unionφHomotopy : Homotopy (unionφ X Y) (unionHns X Y) :=
  Homotopy.equivSubZero.symm <| homotopyCongr (relTopDiffHomotopy (Glue.δφZ (σU B) X Y)
    (Glue.Hns (σU B) X Y) (fun i k ↦ (-(1 / 2 : ℚ)) • conjL (-B.φ) (Glue.K' (σU B) X Y) i k) (by
      intro i i₀ i₁ i₂ h₀ h₁ h₂
      have h := conjHomotopy_sub_transpose (-B.φ) (Glue.K' (σU B) X Y) B.symm.neg i i₀ i₁ i₂ h₀ h₁
        h₂
      rw [Glue.δφZ, symmHomotopy_hom, ← transposeHomotopy_hom]
      simp only [Pi.smul_apply, Pi.add_apply, Glue.transposeHomotopy_Hns_hom, Glue.Hns_hom]
      change (Glue.G (σU B) X Y).hom i i₁ - (transposeHomotopy J N (Glue.G (σU B) X Y)).hom i i₁ =
        _ at h
      rw [Linear.smul_comp, Linear.comp_smul, ← smul_sub, ← h]
      module)) (by simp [unionHns]) rfl

section RawFam

variable {Z Bc D₁ D₂ : ChainComplex V ℤ} (φc : dualComplex J N Bc ⟶ Bc)
  (j₁ : Bc ⟶ D₁) (j₂ : Bc ⟶ D₂) (a₁ : D₁ ⟶ Z) (a₂ : D₂ ⟶ Z)
  (δ₁ : ∀ i k, (dualComplex J N D₁).X i ⟶ D₁.X k) (δ₂ : ∀ i k, (dualComplex J N D₂).X i ⟶ D₂.X k)
  (Hd : Homotopy (j₁ ≫ a₁ + j₂ ≫ a₂) 0)

/-- The pushed-forward raw union family `-K^* φ b₁ + b₂^* φ K + a₁^* δ₁ a₁ + a₂^* δ₂ a₂`. -/
def rawFam (i k : ℤ) : (dualComplex J N Z).X i ⟶ Z.X k :=
  -((dualHomotopy J N Hd).hom i k ≫ φc.f k ≫ (j₁ ≫ a₁).f k) +
    (dualHom J N (j₂ ≫ a₂)).f i ≫ φc.f i ≫ Hd.hom i k +
    (dualHom J N a₁).f i ≫ δ₁ i k ≫ a₁.f k + (dualHom J N a₂).f i ≫ δ₂ i k ≫ a₂.f k

end RawFam

variable {X Y} {Z Bc : ChainComplex V ℤ} (F : Glue.U (σU B) X Y ⟶ Z)
  {φc : dualComplex J N Bc ⟶ Bc} (g : B.C ⟶ Bc) (W : Homotopy (dualHom J N g ≫ B.φ ≫ g) φc)
  (j₁ : Bc ⟶ X.D) (j₂ : Bc ⟶ Y.D) (a₁ : X.D ⟶ Z) (a₂ : Y.D ⟶ Z)
  (δ₁ : ∀ i k, (dualComplex J N X.D).X i ⟶ X.D.X k)
  (δ₂ : ∀ i k, (dualComplex J N Y.D).X i ⟶ Y.D.X k)
  (Hd : Homotopy (j₁ ≫ a₁ + j₂ ≫ a₂) 0)


omit [Linear ℚ V] in
lemma push_Hns_hom (hg : B.p ≫ g = g) (hj₁ : X.j = g ≫ j₁) (hj₂ : Y.j = g ≫ j₂)
    (hδ₁ : ∀ i k, X.δφ.hom i k = (dualHom J N j₁).f i ≫ W.hom i k ≫ j₁.f k + δ₁ i k)
    (hδ₂ : ∀ i k, Y.δφ.hom i k = -((dualHom J N j₂).f i ≫ W.hom i k ≫ j₂.f k) + δ₂ i k)
    (ha₁ : Glue.ιW (σU B) X Y ≫ F = a₁) (ha₂ : Glue.ιY (σU B) X Y ≫ F = a₂)
    (hK : ∀ i k, (Glue.K' (σU B) X Y).hom i k ≫ F.f k = g.f i ≫ Hd.hom i k) (i k : ℤ) :
    (dualHom J N F).f i ≫ (Glue.Hns (σU B) X Y).hom i k ≫ F.f k =
      (dualHom J N (j₁ ≫ a₁)).f i ≫ W.hom i k ≫ (j₁ ≫ a₁).f k -
        (dualHom J N (j₂ ≫ a₂)).f i ≫ W.hom i k ≫ (j₂ ≫ a₂).f k -
        (dualHomotopy J N Hd).hom i k ≫ (dualHom J N g ≫ B.φ ≫ g).f k ≫ (j₁ ≫ a₁).f k +
        (dualHom J N (j₂ ≫ a₂)).f i ≫ (dualHom J N g ≫ B.φ ≫ g).f i ≫ Hd.hom i k +
        (dualHom J N a₁).f i ≫ δ₁ i k ≫ a₁.f k + (dualHom J N a₂).f i ≫ δ₂ i k ≫ a₂.f k := by
  have eW (r : ℤ) : (dualHom J N F).f r ≫ (dualHom J N (Glue.ιW (σU B) X Y)).f r =
      (dualHom J N a₁).f r := by rw [← comp_f, ← dualHom_comp, ha₁]
  have eY (r : ℤ) : (dualHom J N F).f r ≫ (dualHom J N (Glue.ιY (σU B) X Y)).f r =
      (dualHom J N a₂).f r := by rw [← comp_f, ← dualHom_comp, ha₂]
  have eW' (r : ℤ) : (Glue.ιW (σU B) X Y).f r ≫ F.f r = a₁.f r := by rw [← comp_f, ha₁]
  have eY' (r : ℤ) : (Glue.ιY (σU B) X Y).f r ≫ F.f r = a₂.f r := by rw [← comp_f, ha₂]
  have eβ : Glue.β' (σU B) X Y ≫ F = g ≫ j₁ ≫ a₁ := by
    change ((B.p ≫ X.j) ≫ Glue.ιW (σU B) X Y) ≫ F = _
    rw [assoc, assoc, ha₁, hj₁, assoc, reassoc_of% hg]
  have ec : Glue.c' (σU B) X Y ≫ F = g ≫ j₂ ≫ a₂ := by
    simp only [Glue.c', Glue.jY, assoc, ha₂, hj₂]
  have eβ' (r : ℤ) : (Glue.β' (σU B) X Y).f r ≫ F.f r = g.f r ≫ j₁.f r ≫ a₁.f r := by
    rw [← comp_f, eβ]; simp
  have ec' (r : ℤ) : (dualHom J N F).f r ≫ (dualHom J N (Glue.c' (σU B) X Y)).f r =
      (dualHom J N (g ≫ j₂ ≫ a₂)).f r := by rw [← comp_f, ← dualHom_comp, ec]
  have eK : (dualHom J N F).f i ≫ (dualHomotopy J N (Glue.K' (σU B) X Y)).hom i k =
      (dualHomotopy J N Hd).hom i k ≫ (dualHom J N g).f k := by
    simp only [dualHomotopy_hom, dualHom_f, Linear.comp_units_smul, Linear.units_smul_comp,
      ← J.star_comp, hK]
  rw [Glue.Hns_hom]
  simp only [Glue.HW, Glue.HY, Glue.G, conjHomotopy_refl_hom, Homotopy.compLeft_hom,
    Homotopy.compRight_hom, comp_add, add_comp, assoc, hδ₁, hδ₂, reassoc_of% eW, reassoc_of% eY,
    eW', eY', reassoc_of% eK, eβ', dualHom_neg, neg_f_apply, Preadditive.neg_comp,
    Preadditive.comp_neg, reassoc_of% ec', hK]
  simp only [comp_f, dualHom_comp, dualHom_f, assoc]
  abel

/-- **Pushing the union structure forward.**  Let `F : X ∪ Y ⟶ Z` be a chain map out of the union
of two pairs on `B` and `-B` whose boundary maps factor as `j_X = g j₁`, `j_Y = g j₂` through a
chain map `g : C_B ⟶ B_c`, with `W : g φ_B g^* ≃ φ_c`, `δφ_X = j₁ W j₁^* + δ₁`,
`δφ_Y = -j₂ W j₂^* + δ₂`, `F ι_X = a₁`, `F ι_Y = a₂`, and `F` on the cone coordinate given by
`g` followed by a null-homotopy `K : j₁ a₁ + j₂ a₂ ≃ 0`.  Then the pushforward `F φ_∪ F^*` of the
union structure is homotopic to any chain map `R` whose components are the raw union family
`-K^* φ_c b₁ + b₂^* φ_c K + a₁^* δ₁ a₁ + a₂^* δ₂ a₂` (`rawFam`). -/
def pushHomotopy (hg : B.p ≫ g = g) (hj₁ : X.j = g ≫ j₁) (hj₂ : Y.j = g ≫ j₂)
    (hδ₁ : ∀ i k, X.δφ.hom i k = (dualHom J N j₁).f i ≫ W.hom i k ≫ j₁.f k + δ₁ i k)
    (hδ₂ : ∀ i k, Y.δφ.hom i k = -((dualHom J N j₂).f i ≫ W.hom i k ≫ j₂.f k) + δ₂ i k)
    (ha₁ : Glue.ιW (σU B) X Y ≫ F = a₁) (ha₂ : Glue.ιY (σU B) X Y ≫ F = a₂)
    (hK : ∀ i k, (Glue.K' (σU B) X Y).hom i k ≫ F.f k = g.f i ≫ Hd.hom i k)
    (R : dualComplex J (N + 1) Z ⟶ Z)
    (hR : ∀ r, R.f r = (Z.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫
      rawFam φc j₁ j₂ a₁ a₂ δ₁ δ₂ Hd (r - 1) r) :
    Homotopy (dualHom J (N + 1) F ≫ unionφ X Y ≫ F) R :=
  (((unionφHomotopy X Y).compRight F).compLeft (dualHom J (N + 1) F)).trans <|
    homotopyOfTopDiff _ R (fun i k ↦ (dualHom J N F).f i ≫ (Glue.Hns (σU B) X Y).hom i k ≫ F.f k)
      _ (soL Hd W) (fun r ↦ by
        simp only [comp_f, dualHom_f, unionHns_f, relTop, assoc, ← star_f_XIsoOfEq_assoc]) hR
      (fun i i₀ i₁ i₂ h₀ h₁ h₂ ↦ by
        rw [← soL_spec Hd W i i₀ i₁ i₂ h₀ h₁ h₂]
        dsimp only
        rw [push_Hns_hom F g W j₁ j₂ a₁ a₂ δ₁ δ₂ Hd hg hj₁ hj₂ hδ₁ hδ₂ ha₁ ha₂ hK, rawFam]
        simp only [sub_f_apply, sub_comp, comp_sub]
        abel)

end Push

/-! ### Retargeting a pair along a boundary map with a structure homotopy -/

section Retarget

variable [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V]
  {B B' : SymPoincare J N} (X : PairOn B) (g : B'.C ⟶ B.C) (W : Homotopy (dualHom J N g ≫ B'.φ ≫ g) B.φ)

namespace PairOn

/-- The relative structure `j W j^* + δφ` for the boundary structure `g φ' g^*`. -/
def retargetδφ₀ : Homotopy (dualHom J N X.j ≫ (dualHom J N g ≫ B'.φ ≫ g) ≫ X.j) 0 :=
  ((W.compRight X.j).compLeft (dualHom J N X.j)).trans X.δφ

/-- The relative structure of the retargeted pair, on `j' = g j`. -/
def retargetδφ : Homotopy (dualHom J N (g ≫ X.j) ≫ B'.φ ≫ g ≫ X.j) 0 :=
  homotopyCongr (X.retargetδφ₀ g W) (by simp) rfl

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma retargetδφ_hom : (X.retargetδφ g W).hom =
    (fun r r' ↦ (dualHom J N X.j).f r ≫ W.hom r r' ≫ X.j.f r') + X.δφ.hom := rfl

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma retargetδφ_kar (r r' : ℤ) : (dualHom J N X.pD).f r ≫ (X.retargetδφ g W).hom r r' ≫
    X.pD.f r' = (X.retargetδφ g W).hom r r' := by
  have hjp : X.j ≫ X.pD = X.j := X.toPair.j_comp_pD
  have h₁ : (dualHom J N X.pD).f r ≫ (dualHom J N X.j).f r = (dualHom J N X.j).f r := by
    rw [← comp_f, ← dualHom_comp, hjp]
  have h₂ : X.j.f r' ≫ X.pD.f r' = X.j.f r' := by rw [← comp_f, hjp]
  simp only [retargetδφ_hom, Pi.add_apply, comp_add, add_comp, assoc, h₂, reassoc_of% h₁,
    X.δφ_kar]

variable {X g W}

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma isSymmHomotopy_retargetδφ (hW : IsSymmHomotopy J N W) :
    IsSymmHomotopy J N (X.retargetδφ g W) := by
  rw [IsSymmHomotopy, transposeHomotopy_hom, retargetδφ_hom, transposeHomFamily_add,
    transposeHomFamily_conj', transposeHomFamily_eq hW, transposeHomFamily_eq X.symm]

omit [Linear ℚ V] in
lemma isKarEquiv_retarget (hgk : B'.p ≫ g ≫ B.p = g) (hg : IsKarEquiv B'.p B.p g)
    (hj : B'.p ≫ (g ≫ X.j) ≫ X.pD = g ≫ X.j) :
    IsKarEquiv (dualHom J (N + 1) (coneMap B'.p X.pD (comm_of_kar B'.p_idem X.pD_idem hj))) X.pD
      (relDuality (X.retargetδφ g W)) := by
  have hc : g ≫ X.j = (g ≫ X.j) ≫ X.pD := by simp
  have hC := isKarEquiv_coneMap B'.p_idem X.pD_idem B.p_idem X.pD_idem hj X.j_kar hgk
    (by simp) hc hg (KarHtpyEquiv.refl X.pD_idem).isKarEquiv
  have hl (r r' : ℤ) : (dualHom J N X.pD).f r ≫ (X.retargetδφ g W).hom r r' =
      (X.retargetδφ g W).hom r r' := by
    conv_lhs => rw [← X.retargetδφ_kar g W]
    rw [← assoc, ← comp_f, ← dualHom_comp, X.pD_idem, X.retargetδφ_kar]
  have hr (r r' : ℤ) : (X.retargetδφ g W).hom r r' ≫ X.pD.f r' = (X.retargetδφ g W).hom r r' := by
    conv_lhs => rw [← X.retargetδφ_kar g W]
    rw [assoc, assoc, ← comp_f, X.pD_idem, X.retargetδφ_kar]
  have hid : dualHom J (N + 1) (coneMap _ _ hc) ≫ relDuality (X.retargetδφ g W) =
      relDuality (X.retargetδφ₀ g W) := by
    ext r
    simp [star_coneMap_f hc _ _ (down_rel_sub N r), star_comp_relTop _ hl]
    rfl
  have hΨ := X.poincare.of_homotopy (homotopyCongr (transportRelDualityHomotopy W
    (X.retargetδφ₀ g W) X.δφ fun _ _ ↦ rfl).symm rfl hid.symm)
  refine IsKarEquiv.of_comp_left hC.dualHom (dualHom_kar ?_) hΨ ?_
    (dualHom_idem (Glue.coneIdem_idem X)) (dualHom_idem (coneMap_idem _ B'.p_idem X.pD_idem))
    X.pD_idem
  · rw [coneMap_comp, coneMap_comp]; congr 1; simp
  · rw [← assoc, dualHom_coneMap_comp_relDuality _ _ B'.dualHom_p_comp_φ hl,
      relDuality_comp_pD (by simp) _ hr]

variable (X g W)

omit [HasFiniteBiproducts V] [Linear ℚ V] in
lemma retarget_j_kar (hgk : B'.p ≫ g ≫ B.p = g) : B'.p ≫ (g ≫ X.j) ≫ X.pD = g ≫ X.j := by
  have hjp : X.j ≫ X.pD = X.j := X.toPair.j_comp_pD
  rw [assoc, hjp, ← assoc, kar_left B'.p_idem hgk]

/-- **Retargeting a pair** along a Kar equivalence `g : (C', p') ⟶ (C, p)` of boundaries and a
symmetric Kar homotopy `W : g φ' g^* ≃ φ`: the pair `(g j, (j W j^* + δφ, φ'))` on `B'`. -/
@[implicit_reducible]
def retarget (hgk : B'.p ≫ g ≫ B.p = g) (hg : IsKarEquiv B'.p B.p g)
    (hW : IsSymmHomotopy J N W) : PairOn B' where
  D := X.D
  pD := X.pD
  pD_idem := X.pD_idem
  support := X.support
  j := g ≫ X.j
  j_kar := X.retarget_j_kar g hgk
  δφ := X.retargetδφ g W
  δφ_kar := X.retargetδφ_kar g W
  symm := isSymmHomotopy_retargetδφ hW
  poincare := isKarEquiv_retarget hgk hg (X.retarget_j_kar g hgk)

end PairOn

/-! ### Retargeting both halves of a union -/

section RetargetUnion

variable {X} {Y : PairOn B.neg} {g W} (W' : Homotopy (dualHom J N g ≫ B'.neg.φ ≫ g) B.neg.φ)
  (hgk : B'.p ≫ g ≫ B.p = g) (hg : IsKarEquiv B'.p B.p g) (hW : IsSymmHomotopy J N W)
  (hW' : IsSymmHomotopy J N W') (hWW : ∀ i k, W'.hom i k = -W.hom i k)

/-- The pair `X` retargeted to `B'`. -/
abbrev rX : PairOn B' := X.retarget g W hgk hg hW

/-- The pair `Y` retargeted to `B'.neg`. -/
abbrev rY : PairOn B'.neg := Y.retarget g W' hgk hg hW'

omit [Linear ℚ V] in
lemma retarget_u : g ≫ Glue.u (σU B) X Y =
    Glue.u (σU B') (rX (X := X) (W := W) hgk hg hW) (rY (Y := Y) W' hgk hg hW') ≫ 𝟙 _ := by
  rw [comp_id]
  have h₁ : g ≫ B.p = g := kar_right B.p_idem hgk
  have h₂ : B'.p ≫ g = g := kar_left B'.p_idem hgk
  have h₃ : B.p ≫ X.j = X.j := X.toPair.p_comp_j
  simp only [Glue.u, Glue.β, Glue.jY, comp_add]
  change g ≫ (B.p ≫ X.j) ≫ _ + _ = (B'.p ≫ g ≫ X.j) ≫ _ + (g ≫ Y.j) ≫ _
  rw [reassoc_of% h₂, h₃]
  simp only [assoc]
  rfl

/-- The comparison `rX ∪ rY ⟶ X ∪ Y` before compression, `g ⊕ 1`. -/
abbrev retargetCmp₀ : Glue.U (σU B') (rX (X := X) (W := W) hgk hg hW) (rY (Y := Y) W' hgk hg hW') ⟶
    Glue.U (σU B) X Y :=
  coneMap g (𝟙 _) (retarget_u W' hgk hg hW hW')

/-- The cone null-homotopy of `u` on `X ∪ Y`, as `Homotopy (j_X ι_X + j_Y ι_Y) 0`. -/
def unionK : Homotopy (X.j ≫ Glue.ιW (σU B) X Y + Glue.jY Y ≫ Glue.ιY (σU B) X Y) 0 :=
  homotopyCongr (Homotopy.equivSubZero (Glue.K' (σU B) X Y))
    (by
      have h₃ : B.p ≫ X.j = X.j := X.toPair.p_comp_j
      simp only [Glue.β', Glue.β, Glue.c', Glue.jY, sub_neg_eq_add]
      change (B.p ≫ X.j) ≫ _ + _ = _
      rw [h₃]) rfl

omit [Linear ℚ V] in
lemma unionK_hom (i k : ℤ) : (unionK (X := X) (Y := Y)).hom i k = (Glue.K' (σU B) X Y).hom i k :=
  rfl

/-- **Retargeting both halves of a union does not change it**: the pushforward of the union
structure of `rX ∪ rY` along `g ⊕ 1` is homotopic to that of `X ∪ Y`. -/
def retargetConj : Homotopy (dualHom J (N + 1) (retargetCmp₀ W' hgk hg hW hW') ≫
    unionφ (rX (X := X) (W := W) hgk hg hW) (rY (Y := Y) W' hgk hg hW') ≫
      retargetCmp₀ W' hgk hg hW hW') (unionφ X Y) :=
  (pushHomotopy (retargetCmp₀ W' hgk hg hW hW') g W X.j (Glue.jY Y) (Glue.ιW (σU B) X Y)
    (Glue.ιY (σU B) X Y) X.δφ.hom Y.δφ.hom (unionK (X := X) (Y := Y)) (kar_left B'.p_idem hgk)
    rfl rfl
    (fun _ _ ↦ rfl)
    (fun i k ↦ by
      change (dualHom J N Y.j).f i ≫ W'.hom i k ≫ Y.j.f k + Y.δφ.hom i k = _
      rw [hWW]
      simp
      rfl)
    (by simp only [Glue.ιW, assoc, Glue.inr_coneMap, id_comp]; rfl)
    (by simp only [Glue.ιY, assoc, Glue.inr_coneMap, id_comp]; rfl)
    (fun i k ↦ by
      by_cases h : (ComplexShape.down ℤ).Rel k i
      · rw [Glue.K'_hom, inrCompHomotopy_hom _ _ _ _ h, unionK_hom, Glue.K'_hom,
          inrCompHomotopy_hom _ _ _ _ h, inlX_coneMap_f]
      · rw [Homotopy.zero _ _ _ h, Homotopy.zero _ _ _ h, zero_comp, comp_zero])
    (unionHns X Y) (fun r ↦ by
      rw [unionHns_f, relTop, rawFam, Glue.Hns_hom]
      simp only [Glue.HW, Glue.HY, Glue.G, conjHomotopy_refl_hom, Homotopy.compLeft_hom,
        Homotopy.compRight_hom, dualHomotopy_hom, unionK_hom]
      have h₃ : B.p ≫ X.j = X.j := X.toPair.p_comp_j
      have hβ : Glue.β' (σU B) X Y = X.j ≫ Glue.ιW (σU B) X Y := by
        change (B.p ≫ X.j) ≫ _ = _; rw [h₃]
      have hβf : (Glue.β' (σU B) X Y).f r = (X.j ≫ Glue.ιW (σU B) X Y).f r := by rw [hβ]
      have hcf : (dualHom J N (-Glue.c' (σU B) X Y)).f (r - 1) =
          -(dualHom J N (Glue.jY Y ≫ Glue.ιY (σU B) X Y)).f (r - 1) := by
        rw [dualHom_neg]; rfl
      simp only [hβf, hcf]
      simp only [neg_f_apply, SymPoincare.neg, comp_add, comp_neg,
        neg_comp, Preadditive.comp_neg, Preadditive.neg_comp]
      abel)).trans (unionφHomotopy X Y).symm

omit [Linear ℚ V] in
lemma glue_u_kar {C : SymPoincare J N} (X₀ : PairOn C) (Y₀ : PairOn C.neg) :
    Glue.u (σU C) X₀ Y₀ ≫ Glue.pS X₀ Y₀ = Glue.u (σU C) X₀ Y₀ := by
  have h₁ := Glue.β_pD (σU C) X₀
  have h₂ := Glue.Y_j_comp_pD Y₀
  simp only [Glue.u, Glue.pS, add_comp, comp_add, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero,
    zero_add, reassoc_of% h₁, reassoc_of% h₂]

omit [Linear ℚ V] in
lemma glue_p_u {C : SymPoincare J N} (X₀ : PairOn C) (Y₀ : PairOn C.neg) :
    C.p ≫ Glue.u (σU C) X₀ Y₀ = Glue.u (σU C) X₀ Y₀ := by
  rw [Glue.u_pS (σU C) X₀ Y₀, glue_u_kar]

omit [Linear ℚ V] in
lemma retarget_u_pS : g ≫ Glue.u (σU B) X Y =
    Glue.u (σU B') (rX (X := X) (W := W) hgk hg hW) (rY (Y := Y) W' hgk hg hW') ≫ Glue.pS X Y :=
  (retarget_u W' hgk hg hW hW').trans ((comp_id _).trans
    (glue_u_kar (rX (X := X) (W := W) hgk hg hW) (rY (Y := Y) W' hgk hg hW')).symm)

lemma retargetCmp₀_pU : retargetCmp₀ W' hgk hg hW hW' ≫ (X.union Y).p =
    coneMap g (Glue.pS X Y) (retarget_u_pS W' hgk hg hW hW') := by
  have h₁ (n : ℤ) : g.f n ≫ B.p.f n = g.f n := by rw [← comp_f, kar_right B.p_idem hgk]
  rw [union_p]
  ext n : 1
  apply ext_from_X (Glue.u (σU B') (rX (X := X) (W := W) hgk hg hW) (rY (Y := Y) W' hgk hg hW'))
    (n - 1) n (by simp)
  · simp only [comp_f, inlX_coneMap_f_assoc, inlX_coneMap_f, reassoc_of% h₁]
  · simp only [comp_f, inrX_coneMap_f_assoc, inrX_coneMap_f, id_f, id_comp]

lemma retarget_f_kar :
    ((rX (X := X) (W := W) hgk hg hW).union (rY (Y := Y) W' hgk hg hW')).p ≫
      (retargetCmp₀ W' hgk hg hW hW' ≫ (X.union Y).p) ≫ (X.union Y).p =
      retargetCmp₀ W' hgk hg hW hW' ≫ (X.union Y).p := by
  have h₁ (n : ℤ) : g.f n ≫ B.p.f n = g.f n := by rw [← comp_f, kar_right B.p_idem hgk]
  have h₂ (n : ℤ) : B'.p.f n ≫ g.f n = g.f n := by rw [← comp_f, kar_left B'.p_idem hgk]
  have h₃ (n : ℤ) : (Glue.pS X Y).f n ≫ (Glue.pS X Y).f n = (Glue.pS X Y).f n := by
    rw [← comp_f, Glue.pS_idem]
  rw [retargetCmp₀_pU, union_p, union_p]
  ext n : 1
  apply ext_from_X (Glue.u (σU B') (rX (X := X) (W := W) hgk hg hW) (rY (Y := Y) W' hgk hg hW'))
    (n - 1) n (by simp)
  · simp only [comp_f, inlX_coneMap_f_assoc, inlX_coneMap_f, reassoc_of% h₁, reassoc_of% h₂]
  · simp only [comp_f, inrX_coneMap_f_assoc, inrX_coneMap_f]
    rw [reassoc_of% h₃]
    erw [reassoc_of% (h₃ n)]

lemma isKarEquiv_retargetCmp :
    IsKarEquiv ((rX (X := X) (W := W) hgk hg hW).union (rY (Y := Y) W' hgk hg hW')).p
      (X.union Y).p (retargetCmp₀ W' hgk hg hW hW' ≫ (X.union Y).p) := by
  have hpS := Glue.pS_idem X Y
  have hj' : B'.p ≫ Glue.u (σU B') (rX (X := X) (W := W) hgk hg hW) (rY (Y := Y) W' hgk hg hW') ≫
      Glue.pS X Y = Glue.u (σU B') (rX (X := X) (W := W) hgk hg hW) (rY (Y := Y) W' hgk hg hW') :=
    (congrArg (B'.p ≫ ·) (glue_u_kar (rX (X := X) (W := W) hgk hg hW)
      (rY (Y := Y) W' hgk hg hW'))).trans (glue_p_u _ _)
  have hj : B.p ≫ Glue.u (σU B) X Y ≫ Glue.pS X Y = Glue.u (σU B) X Y := by
    rw [glue_u_kar, glue_p_u]
  rw [retargetCmp₀_pU]
  exact isKarEquiv_coneMap B'.p_idem hpS B.p_idem hpS hj' hj hgk (by simp [hpS])
    (retarget_u_pS W' hgk hg hW hW') hg (KarHtpyEquiv.refl hpS).isKarEquiv

include hWW in
/-- **Retargeting both halves of a union gives a homotopy isometric union.** -/
theorem nonempty_retarget_union_isometry :
    Nonempty (((rX (X := X) (W := W) hgk hg hW).union (rY (Y := Y) W' hgk hg hW')).HomotopyIsometry
      (X.union Y)) := by
  obtain ⟨g', hg', ⟨H₁⟩, ⟨H₂⟩⟩ := isKarEquiv_retargetCmp W' hgk hg hW hW'
  exact ⟨⟨_, g', retarget_f_kar W' hgk hg hW hW', hg', H₂, H₁,
    homotopyCongr (((retargetConj W' hgk hg hW hW' hWW).compRight
      (X.union Y).p).compLeft (dualHom J (N + 1) (X.union Y).p)) (by simp only [dualHom_comp,
        assoc]) (X.union Y).φ_kar⟩⟩

end RetargetUnion

/-! ### Retargeting along a homotopy isometry of boundaries -/

section IsoRetarget

variable {B B' : SymPoincare J N} (e : B.HomotopyIsometry B')

/-- The symmetrized structure homotopy `g φ' g^* ≃ φ` of an isometry `e : B ≃ B'` (`g = e.g`). -/
def isoW : Homotopy (dualHom J N e.g ≫ B'.φ ≫ e.g) B.φ :=
  symmHomotopy (B'.symm.conj e.g) B.symm e.symm.conj

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
lemma isoW_symm : IsSymmHomotopy J N (isoW e) := isSymmHomotopy_symmHomotopy _ _ _

/-- The negated structure homotopy, for `-B ≃ -B'`. -/
def isoWneg : Homotopy (dualHom J N e.g ≫ B'.neg.φ ≫ e.g) B.neg.φ :=
  homotopyCongr ((isoW e).smul (-1 : ℤ)) (by simp [SymPoincare.neg]) (by simp)

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
lemma isoWneg_hom (i k : ℤ) : (isoWneg e).hom i k = -(isoW e).hom i k := by
  simp [isoWneg]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
lemma isoWneg_symm : IsSymmHomotopy J N (isoWneg e) := by
  have h := isoW_symm e
  rw [IsSymmHomotopy, transposeHomotopy_hom] at h ⊢
  funext r r'
  have h' := congrFun (congrFun h r) r'
  simp only [transposeHomFamily] at h' ⊢
  rw [isoWneg_hom, isoWneg_hom, ← h']
  simp [StrictInvolution.star_neg]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V] in
lemma iso_g_isKarEquiv : IsKarEquiv B'.p B.p e.g := e.symm.toKarHtpyEquiv.isKarEquiv

/-- A pair on `B`, retargeted to `B'` along `e`. -/
abbrev PairOn.retargetIso (X : PairOn B) : PairOn B' :=
  X.retarget e.g (isoW e) e.g_kar (iso_g_isKarEquiv e) (isoW_symm e)

/-- A pair on `-B`, retargeted to `-B'` along `e`. -/
abbrev PairOn.retargetIsoNeg (Y : PairOn B.neg) : PairOn B'.neg :=
  Y.retarget e.g (isoWneg e) e.g_kar (iso_g_isKarEquiv e) (isoWneg_symm e)

/-- **The union of two pairs retargeted along an isometry of boundaries is homotopy isometric to
the original union.** -/
theorem nonempty_union_retargetIso (X : PairOn B) (Y : PairOn B.neg) :
    Nonempty (((X.retargetIso e).union (Y.retargetIsoNeg e)).HomotopyIsometry (X.union Y)) :=
  nonempty_retarget_union_isometry (X := X) (Y := Y) (isoWneg e) e.g_kar (iso_g_isKarEquiv e)
    (isoW_symm e) (isoWneg_symm e) (isoWneg_hom e)

end IsoRetarget

end Retarget

end

end HSFormal.LTheory

end

end _Consolidated_003

-- Source: HSFormal.LTheory.Model.CutTrunc
section _Consolidated_004

@[expose] public section

/-!
# Degree truncation of Kar complexes and the boundary pair of non-connected complexes

Lower L-theory model, module 22 (`DecBij`), part 3 (independent of `LineComplex`/`Triads`).

`SymComplex.boundaryPair` needs the `(N+1)`-dimensional complex `(C, p)` to be concentrated in
`[1, N+1]`: in general `∂C = Σ⁻¹Cone(φ)` lives in `[-1, N+1]` (`∂C_{-1} = C_0`,
`∂C_{N+1} = C^0`).  The Thom complexes of algebraic transversality (`Model/CutComplex.lean`)
live in `[0, N+1]`, and they are *not* Kar homotopy equivalent to complexes in `[1, N+1]` (for
the cellular line, `d : C_1 → C_0` of the lower half has no bounded section).  What holds is
that `(φ_0, d) : C^{N+1} ⊕ C_1 ⟶ C_0` is split surjective, which makes the two end degrees of
`∂C` cancel.  This file provides the general machinery.

* `KarCancel`: for a chain idempotent `p` of `D` and `ρ : D_a ⟶ D_{a+1}` with `ρ d ρ = ρ`
  (Kar for `p`), the null-homotopic idempotent `N = dρ + ρd` (`nmap`) lies below `p`, and
  `p' = p - N` (`cancel`) is a chain idempotent Kar homotopy equivalent to `p`
  (`cancelEquiv`), equal to `p` outside degrees `a, a+1`, with `p'_a = p_a - ρ d` and
  `p'_{a+1} = p_{a+1} - d ρ`.  With `ρ d = p_a` (a Kar section of `d`) this kills degree `a`;
  with `d ρ = p_{a+1}` (a Kar retraction) it kills degree `a + 1`.
* `RawPair`: the data of a `SymPair` whose boundary `(C, p, φ)` is a Poincaré complex **without**
  the support condition.  `RawPair.transportBd` transports it along a Kar equivalence of the
  boundary with a complex supported in `[0, N]`, producing an honest `SymPair` (the proof of
  `SymPair.transportBd` never uses the support of the old boundary).
* `SymComplex.rawBoundaryPair`: Ranicki's boundary pair `(∂C ⟶ C^{N+1-*}, (0, ∂φ))` of a complex
  concentrated in `[0, N+1]` as a `RawPair`; `SymComplex.boundaryPairOf` its transport along a
  truncation `(∂C, p_∂) ≃ (∂C', p')` with `p'` in `[0, N]`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

/-! ### Cancellation of an elementary pair of degrees -/

namespace KarCancel

variable {V : Type*} [Category V] [Preadditive V] {D : ChainComplex V ℤ}

/-- The homotopy data concentrated in `ρ : D_a ⟶ D_b`, `b = a + 1`. -/
def hom (a b : ℤ) (hab : a + 1 = b) (ρ : D.X a ⟶ D.X b) (i j : ℤ)
    (hij : (ComplexShape.down ℤ).Rel j i) : D.X i ⟶ D.X j :=
  if h : i = a then (D.XIsoOfEq h).hom ≫ ρ ≫
    (D.XIsoOfEq (by simp only [ComplexShape.down_Rel] at hij; omega : b = j)).hom else 0

variable {a b : ℤ} {hab : a + 1 = b} {ρ : D.X a ⟶ D.X b}

lemma hom_self (h : (ComplexShape.down ℤ).Rel b a) : hom a b hab ρ a b h = ρ := by
  simp [hom]

lemma hom_ne {i j : ℤ} (h : (ComplexShape.down ℤ).Rel j i) (hi : i ≠ a) :
    hom a b hab ρ i j h = 0 := by
  simp [hom, hi]

variable (hab ρ) in
/-- The null-homotopic map `N = d ρ + ρ d`. -/
def nmap : D ⟶ D := Homotopy.nullHomotopicMap' (hom a b hab ρ)

lemma nmap_f_self : (nmap hab ρ).f a = ρ ≫ D.d b a := by
  rw [nmap, Homotopy.nullHomotopicMap'_f (k₂ := b) (k₁ := a) (k₀ := a - 1)
    (by simp only [ComplexShape.down_Rel]; omega) (by simp), hom_ne _ (by omega), hom_self,
    comp_zero, zero_add]

lemma nmap_f_succ : (nmap hab ρ).f b = D.d b a ≫ ρ := by
  rw [nmap, Homotopy.nullHomotopicMap'_f (k₂ := b + 1) (k₁ := b) (k₀ := a) (by simp)
    (by simp only [ComplexShape.down_Rel]; omega), hom_ne _ (by omega : b ≠ a), hom_self,
    zero_comp, add_zero]

lemma nmap_f_of_ne {r : ℤ} (h₁ : r ≠ a) (h₂ : r ≠ b) : (nmap hab ρ).f r = 0 := by
  rw [nmap, Homotopy.nullHomotopicMap'_f (k₂ := r + 1) (k₁ := r) (k₀ := r - 1) (by simp)
    (by simp), hom_ne _ (by omega : r - 1 ≠ a), hom_ne _ h₁, comp_zero, zero_comp, add_zero]

variable (a b) in
/-- Case analysis on the degree. -/
lemma f_cases {E : ChainComplex V ℤ} {f g : D ⟶ E} (ha : f.f a = g.f a)
    (hb : f.f b = g.f b) (ho : ∀ r, r ≠ a → r ≠ b → f.f r = g.f r) : f = g := by
  ext r
  by_cases h₁ : r = a
  · subst h₁; exact ha
  · by_cases h₂ : r = b
    · subst h₂; exact hb
    · exact ho r h₁ h₂

variable {p : D ⟶ D} (h₁ : ρ ≫ D.d b a ≫ ρ = ρ) (h₂ : p.f a ≫ ρ = ρ) (h₃ : ρ ≫ p.f b = ρ)

include h₂ in
lemma p_nmap : p ≫ nmap hab ρ = nmap hab ρ := by
  refine f_cases a b ?_ ?_ fun r h h' ↦ by rw [comp_f, nmap_f_of_ne h h', comp_zero]
  · rw [comp_f, nmap_f_self, reassoc_of% h₂]
  · rw [comp_f, nmap_f_succ, ← assoc, p.comm, assoc, h₂]

include h₃ in
lemma nmap_p : nmap hab ρ ≫ p = nmap hab ρ := by
  refine f_cases a b ?_ ?_ fun r h h' ↦ by rw [comp_f, nmap_f_of_ne h h', zero_comp]
  · rw [comp_f, nmap_f_self, assoc, ← p.comm, reassoc_of% h₃]
  · rw [comp_f, nmap_f_succ, assoc, h₃]

include h₁ in
lemma nmap_idem : nmap hab ρ ≫ nmap hab ρ = nmap hab ρ := by
  refine f_cases a b ?_ ?_ fun r h h' ↦ by rw [comp_f, nmap_f_of_ne h h', zero_comp]
  · rw [comp_f, nmap_f_self, assoc, reassoc_of% h₁]
  · rw [comp_f, nmap_f_succ]
    simp only [assoc]
    rw [h₁]

omit h₁ h₂ h₃ in
/-- The cancelled idempotent `p' = p - (dρ + ρd)`. -/
def cancel (p : D ⟶ D) (hab : a + 1 = b) (ρ : D.X a ⟶ D.X b) : D ⟶ D := p - nmap hab ρ

lemma cancel_f_of_ne {r : ℤ} (h : r ≠ a) (h' : r ≠ b) : (cancel p hab ρ).f r = p.f r := by
  rw [cancel, sub_f_apply, nmap_f_of_ne h h', sub_zero]

lemma cancel_f_self : (cancel p hab ρ).f a = p.f a - ρ ≫ D.d b a := by
  rw [cancel, sub_f_apply, nmap_f_self]

lemma cancel_f_succ : (cancel p hab ρ).f b = p.f b - D.d b a ≫ ρ := by
  rw [cancel, sub_f_apply, nmap_f_succ]

include h₁ h₂ h₃ in
lemma cancel_idem (hp : p ≫ p = p) : cancel p hab ρ ≫ cancel p hab ρ = cancel p hab ρ := by
  rw [cancel, sub_comp, comp_sub, comp_sub, hp, p_nmap h₂, nmap_p h₃, nmap_idem h₁]
  abel

include h₂ in
lemma p_cancel (hp : p ≫ p = p) : p ≫ cancel p hab ρ = cancel p hab ρ := by
  rw [cancel, comp_sub, hp, p_nmap h₂]

include h₃ in
lemma cancel_p (hp : p ≫ p = p) : cancel p hab ρ ≫ p = cancel p hab ρ := by
  rw [cancel, sub_comp, hp, nmap_p h₃]

/-- `p' ≃ p`: `p - p' = dρ + ρd` is null-homotopic. -/
def cancelHomotopy : Homotopy (cancel p hab ρ) p :=
  (Homotopy.equivSubZero.symm (homotopyCongr (Homotopy.nullHomotopy' (hom a b hab ρ))
    (by rw [cancel, sub_sub_cancel]; rfl) rfl)).symm

include h₁ h₂ h₃ in
/-- **Cancellation**: `(D, p) ≃ (D, p - (dρ + ρd))` in `Kar`. -/
def cancelEquiv (hp : p ≫ p = p) : KarHtpyEquiv p (cancel p hab ρ) where
  f := cancel p hab ρ
  g := cancel p hab ρ
  pf := p_cancel h₂ hp
  fp := cancel_idem h₁ h₂ h₃ hp
  pg := cancel_idem h₁ h₂ h₃ hp
  gp := cancel_p h₃ hp
  fg := homotopyCongr cancelHomotopy (cancel_idem h₁ h₂ h₃ hp).symm rfl
  gf := Homotopy.ofEq (cancel_idem h₁ h₂ h₃ hp)

end KarCancel

/-! ### Pairs with an unsupported boundary -/

variable {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]

/-- The data of an `(N+1)`-dimensional Poincaré pair `(j : C ⟶ D, (δφ, φ))` whose boundary
`(C, p, φ)` is a strictly symmetric Poincaré complex **not** assumed concentrated in `[0, N]`
(all other fields as in `SymPair`). -/
structure RawPair (J : StrictInvolution V) (N : ℤ) where
  C : ChainComplex V ℤ
  p : C ⟶ C
  p_idem : p ≫ p = p
  φ : dualComplex J N C ⟶ C
  φ_kar : dualHom J N p ≫ φ ≫ p = φ
  φ_symm : IsStrictSymm J N φ
  φ_poincare : IsPoincare J N p φ
  D : ChainComplex V ℤ
  pD : D ⟶ D
  pD_idem : pD ≫ pD = pD
  support : SupportedIn pD 0 (N + 1)
  j : C ⟶ D
  j_kar : p ≫ j ≫ pD = j
  δφ : Homotopy (dualHom J N j ≫ φ ≫ j) 0
  δφ_kar : ∀ r r', (dualHom J N pD).f r ≫ δφ.hom r r' ≫ pD.f r' = δφ.hom r r'
  symm : IsSymmHomotopy J N δφ
  poincare : IsKarEquiv (dualHom J (N + 1) (coneMap p pD (comm_of_kar p_idem pD_idem j_kar)))
    pD (relDuality δφ)

namespace RawPair

variable {J : StrictInvolution V} {N : ℤ} (X : RawPair J N) {C' : ChainComplex V ℤ}
  {p' : C' ⟶ C'} (e : KarHtpyEquiv X.p p')

attribute [reassoc (attr := simp)] p_idem pD_idem

@[reassoc (attr := simp)]
lemma j_comp_pD : X.j ≫ X.pD = X.j := kar_right X.pD_idem X.j_kar

@[reassoc (attr := simp)]
lemma p_comp_j : X.p ≫ X.j = X.j := kar_left X.p_idem X.j_kar

/-- The transported boundary `(C', p', f φ f^*)`, a Poincaré complex in `[0, N]`. -/
@[simps, implicit_reducible]
def bdTransport (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) : SymPoincare J N where
  C := C'
  p := p'
  p_idem := hp'
  support := hs
  φ := dualHom J N e.f ≫ X.φ ≫ e.f
  φ_kar := by simp only [assoc, e.fp]; rw [← assoc, ← dualHom_comp, e.fp]
  symm := X.φ_symm.conj e.f
  poincare := (e.dual J N).isKarEquiv.comp (IsKarEquiv.comp X.φ_poincare e.isKarEquiv
    (dualHom_idem X.p_idem) X.p_idem hp') (dualHom_idem hp') (dualHom_idem X.p_idem) hp'

variable [Linear ℚ V]

/-- The Kar homotopy `(gf) φ (gf)^* ≃ φ` on the boundary, before symmetrization. -/
def bdW₀ : Homotopy (dualHom J N (e.f ≫ e.g) ≫ X.φ ≫ e.f ≫ e.g) X.φ :=
  karHomotopy (p := dualHom J N X.p) (q := X.p)
    (homotopyCongr (conjHomotopy e.fg (Homotopy.refl X.φ)) rfl X.φ_kar)
    (by simp only [assoc, e.gp]; rw [← assoc (dualHom J N X.p), ← dualHom_comp, assoc, e.gp])
    X.φ_kar

omit [Linear ℚ V] in
lemma bdW₀_kar (r r' : ℤ) : (dualHom J N X.p).f r ≫ (X.bdW₀ e).hom r r' ≫ X.p.f r' =
    (X.bdW₀ e).hom r r' := by
  have h₁ (i : ℤ) : X.p.f i ≫ X.p.f i = X.p.f i := idem_f X.p_idem i
  have h₂ : J.star (X.p.f (N - r)) ≫ J.star (X.p.f (N - r)) = J.star (X.p.f (N - r)) := by
    rw [← J.star_comp, h₁]
  simp [bdW₀, h₁, reassoc_of% h₂]

/-- The symmetrized Kar homotopy `W : (gf) φ (gf)^* ≃ φ` on the boundary. -/
def bdW : Homotopy (dualHom J N (e.f ≫ e.g) ≫ X.φ ≫ e.f ≫ e.g) X.φ :=
  symmHomotopy (X.φ_symm.conj _) X.φ_symm (X.bdW₀ e)

lemma bdW_kar (r r' : ℤ) : (dualHom J N X.p).f r ≫ (X.bdW e).hom r r' ≫ X.p.f r' =
    (X.bdW e).hom r r' :=
  kar_symmHomotopy_hom X.p_idem _ _ _ (X.bdW₀_kar e) r r'

/-- The relative structure `j W j^* + δφ` on `j` for the boundary structure `(gf) φ (gf)^*`. -/
def transportBdδφ₀ :
    Homotopy (dualHom J N X.j ≫ (dualHom J N (e.f ≫ e.g) ≫ X.φ ≫ e.f ≫ e.g) ≫ X.j) 0 :=
  (((X.bdW e).compRight X.j).compLeft (dualHom J N X.j)).trans X.δφ

/-- The relative structure of the transported pair, on `j' = g j`. -/
def transportBdδφ : Homotopy (dualHom J N (e.g ≫ X.j) ≫ (dualHom J N e.f ≫ X.φ ≫ e.f) ≫
    e.g ≫ X.j) 0 :=
  homotopyCongr (X.transportBdδφ₀ e) (by simp) rfl

lemma transportBdδφ_hom : (X.transportBdδφ e).hom =
    (fun r r' ↦ (dualHom J N X.j).f r ≫ (X.bdW e).hom r r' ≫ X.j.f r') + X.δφ.hom := rfl

lemma transportBdδφ_kar (r r' : ℤ) : (dualHom J N X.pD).f r ≫ (X.transportBdδφ e).hom r r' ≫
    X.pD.f r' = (X.transportBdδφ e).hom r r' := by
  have h₁ : (dualHom J N X.pD).f r ≫ (dualHom J N X.j).f r = (dualHom J N X.j).f r := by
    rw [← comp_f, ← dualHom_comp, X.j_comp_pD]
  have h₂ : X.j.f r' ≫ X.pD.f r' = X.j.f r' := by rw [← comp_f, X.j_comp_pD]
  simp only [transportBdδφ_hom, Pi.add_apply, comp_add, add_comp, assoc, h₂, reassoc_of% h₁,
    X.δφ_kar]

lemma isSymmHomotopy_transportBdδφ : IsSymmHomotopy J N (X.transportBdδφ e) := by
  rw [IsSymmHomotopy, transposeHomotopy_hom, transportBdδφ_hom, transposeHomFamily_add,
    transposeHomFamily_conj', transposeHomFamily_eq (show IsSymmHomotopy J N (X.bdW e) from
      isSymmHomotopy_symmHomotopy _ _ _), transposeHomFamily_eq X.symm]

variable [HasFiniteBiproducts V]

lemma isKarEquiv_transportBd (hp' : p' ≫ p' = p') (hj : p' ≫ (e.g ≫ X.j) ≫ X.pD = e.g ≫ X.j) :
    IsKarEquiv (dualHom J (N + 1) (coneMap p' X.pD (comm_of_kar hp' X.pD_idem hj))) X.pD
      (relDuality (X.transportBdδφ e)) := by
  have hc : e.g ≫ X.j = (e.g ≫ X.j) ≫ X.pD := by simp
  have hC := isKarEquiv_coneMap hp' X.pD_idem X.p_idem X.pD_idem hj X.j_kar e.g_kar
    (by simp) hc e.symm.isKarEquiv (KarHtpyEquiv.refl X.pD_idem).isKarEquiv
  have hl (r r' : ℤ) : (dualHom J N X.pD).f r ≫ (X.transportBdδφ e).hom r r' =
      (X.transportBdδφ e).hom r r' := by
    conv_lhs => rw [← X.transportBdδφ_kar e]
    rw [← assoc, ← comp_f, ← dualHom_comp, X.pD_idem, X.transportBdδφ_kar]
  have hr (r r' : ℤ) : (X.transportBdδφ e).hom r r' ≫ X.pD.f r' = (X.transportBdδφ e).hom r r' := by
    conv_lhs => rw [← X.transportBdδφ_kar e]
    rw [assoc, assoc, ← comp_f, X.pD_idem, X.transportBdδφ_kar]
  have hid : dualHom J (N + 1) (coneMap _ _ hc) ≫ relDuality (X.transportBdδφ e) =
      relDuality (X.transportBdδφ₀ e) := by
    ext r
    simp [star_coneMap_f hc _ _ (down_rel_sub N r), star_comp_relTop _ hl]
    rfl
  have hΨ := X.poincare.of_homotopy (homotopyCongr (transportRelDualityHomotopy (X.bdW e)
    (X.transportBdδφ₀ e) X.δφ fun _ _ ↦ rfl).symm rfl hid.symm)
  refine IsKarEquiv.of_comp_left hC.dualHom (dualHom_kar ?_) hΨ ?_
    (dualHom_idem (coneMap_idem _ X.p_idem X.pD_idem))
    (dualHom_idem (coneMap_idem _ hp' X.pD_idem)) X.pD_idem
  · rw [coneMap_comp, coneMap_comp]; congr 1 <;> simp
  · have hφ' : dualHom J N p' ≫ (dualHom J N e.f ≫ X.φ ≫ e.f) =
        dualHom J N e.f ≫ X.φ ≫ e.f := by rw [← assoc, ← dualHom_comp, e.fp]
    rw [← assoc, dualHom_coneMap_comp_relDuality _ _ hφ' hl, relDuality_comp_pD (by simp) _ hr]

/-- **Transport of a raw pair along a boundary truncation** `e : (C, p) ≃ (C', p')`, `p'` in
`[0, N]`: the honest Poincaré pair `(g j : C' ⟶ D, (j W j^* + δφ, f φ f^*))` with boundary
`bdTransport e` and the same target (proof of `SymPair.transportBd`). -/
@[simps, implicit_reducible]
def transportBd (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) : SymPair J N where
  bd := X.bdTransport e hp' hs
  D := X.D
  pD := X.pD
  pD_idem := X.pD_idem
  support := X.support
  j := e.g ≫ X.j
  j_kar := by simp
  δφ := X.transportBdδφ e
  δφ_kar := X.transportBdδφ_kar e
  symm := X.isSymmHomotopy_transportBdδφ e
  poincare := X.isKarEquiv_transportBd e hp' (by simp)

end RawPair

/-! ### The raw boundary pair of a complex concentrated in `[0, N+1]` -/

namespace SymComplex

variable {J : StrictInvolution V} {N : ℤ} (X : SymComplex J (N + 1))

/-- **Ranicki's boundary pair as a raw pair** `(j : ∂C ⟶ C^{N+1-*}, (0, ∂φ))`, for `(C, p)`
concentrated in `[0, N+1]`; the boundary `∂C` lives in `[-1, N+1]`. -/
@[simps, implicit_reducible]
def rawBoundaryPair (h : SupportedIn X.p 0 (N + 1)) : RawPair J N where
  C := X.bdC
  p := X.bdP
  p_idem := X.bdP_idem
  φ := X.bdφ
  φ_kar := X.bdφ_kar
  φ_symm := X.bdφ_symm
  φ_poincare := X.bdφ_poincare
  D := dualComplex J (N + 1) X.C
  pD := dualHom J (N + 1) X.p
  pD_idem := X.dualHom_p_idem
  support := (h.dualHom (J := J) (N := N + 1)).mono (by omega) (by omega)
  j := X.bdJ
  j_kar := X.bdJ_kar
  δφ := X.bdRel
  δφ_kar r r' := by simp [bdRel, Homotopy.ofEq]
  symm := by
    rw [IsSymmHomotopy, transposeHomotopy_hom]
    funext r r'
    simp [bdRel, Homotopy.ofEq, transposeHomFamily]
  poincare := X.isKarEquiv_relDuality

variable [Linear ℚ V] [HasFiniteBiproducts V]

/-- **The boundary pair of a complex in `[0, N+1]`** along a truncation
`e : (∂C, p_∂) ≃ (C', p')` with `p'` in `[0, N]`: an honest `(N+1)`-dimensional Poincaré pair with
target `C^{N+1-*}` and boundary `(C', p', f ∂φ f^*)`. -/
abbrev boundaryPairOf (h : SupportedIn X.p 0 (N + 1)) {C' : ChainComplex V ℤ} {p' : C' ⟶ C'}
    (e : KarHtpyEquiv X.bdP p') (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) : SymPair J N :=
  (X.rawBoundaryPair h).transportBd e hp' hs

end SymComplex

end

end HSFormal.LTheory

end

end _Consolidated_004

-- Source: HSFormal.LTheory.Model.FreeLineAux
section _Consolidated_005

@[expose] public section

/-!
# Free-ification of Kar complexes: chain-level tools (lower L-theory model, module 15)

Support for `Model/FreeLine.lean` (plan (L1-i)), independent of the line complex.

* **The e-trick.**  For a complex `K`, a chain idempotent `q` and a chain map `a` commuting with
  `q`, put `b = q a + q - 1` (for `a = s - 1` this is `q s - 1`).  Then the Kar complex
  `(Cone(a), q ⊕ q)` is Kar homotopy equivalent to the honest complex `(Cone(b), 1)`
  (`eTrick`): with respect to `K = (K, q) ⊕ (K, 1 - q)`, `b = q a q ⊕ (-(1 - q))`, so
  `Cone(b) = (Cone(a), q ⊕ q) ⊕ Cone(-(1 - q))` and the second summand is contractible.  Both
  maps are `q ⊕ q`; `(q ⊕ q)(q ⊕ q) = q ⊕ q` strictly, and on `Cone(b)` the homotopy
  `q ⊕ q ≃ 1` is `(x, y) ↦ ((1 - q) y, 0)` (`eHomotopy`, via `coneHomotopy`).
* **Zero-truncation.**  A chain idempotent `p` supported in `[lo, hi]` lives on a complex `C`
  whose objects outside `[lo, hi]` need not vanish.  `cutCx C lo hi` replaces them by zero
  objects (keeping `C.X r` for `r ∈ [lo, hi]`), `cutP` is `p` on it, and
  `(C, p) ≅ (cutCx C lo hi, cutP)` strictly in `Kar` (`cutEquiv`).  This is needed to make the
  free model *bounded*: its identity must be supported in the dimension range.
* `isZero_cone_X`: a cone is zero in degree `i` if both summands are.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

namespace FreeLine

variable {V : Type*} [Category V] [Preadditive V]

/-! ### The e-trick -/

section ETrick

variable [HasBinaryBiproducts V] {K : ChainComplex V ℤ} (a q : K ⟶ K)

/-- The e-trick differential `b = q a + q - 1` (`= q s - 1` for `a = s - 1`). -/
def eDiff : K ⟶ K := q ≫ a + q - 𝟙 K

omit [HasBinaryBiproducts V] in
lemma eDiff_f (i : ℤ) : (eDiff a q).f i = q.f i ≫ a.f i + q.f i - 𝟙 _ := rfl

variable {a q}

omit [HasBinaryBiproducts V] in
lemma eDiff_sq_to (hq : q ≫ q = q) (hc : q ≫ a = a ≫ q) : q ≫ eDiff a q = a ≫ q := by
  rw [eDiff, comp_sub, comp_add, ← assoc, hq, comp_id, add_sub_cancel_right, hc]

omit [HasBinaryBiproducts V] in
lemma eDiff_sq_from (hq : q ≫ q = q) (hc : q ≫ a = a ≫ q) : q ≫ a = eDiff a q ≫ q := by
  rw [eDiff, sub_comp, add_comp, id_comp, hq, add_sub_cancel_right, assoc, ← hc, ← assoc, hq]

variable (hq : q ≫ q = q) (hc : q ≫ a = a ≫ q)

/-- `q ⊕ q : Cone(a) ⟶ Cone(b)`. -/
def eTo : cone a ⟶ cone (eDiff a q) := coneMap q q (eDiff_sq_to hq hc)

/-- `q ⊕ q : Cone(b) ⟶ Cone(a)`. -/
def eFrom : cone (eDiff a q) ⟶ cone a := coneMap q q (eDiff_sq_from hq hc)

lemma eTo_eq : eTo hq hc = coneMap q q (eDiff_sq_to hq hc) := rfl

lemma eFrom_eq : eFrom hq hc = coneMap q q (eDiff_sq_from hq hc) := rfl

/-- The homotopy `q ⊕ q ≃ 1` on `Cone(b)`, `(x, y) ↦ ((1 - q) y, 0)`. -/
def eHomotopy : Homotopy (coneMap q q (j := eDiff a q) (j' := eDiff a q)
    (by rw [eDiff_sq_to hq hc, ← hc, eDiff_sq_from hq hc])) (𝟙 _) :=
  homotopyCongr (coneHomotopy (𝟙 K - q) (m := q) (n := q) (m' := 𝟙 K) (n' := 𝟙 K) _ (by simp)
      (by
        rw [comp_sub, comp_id, ← eDiff_sq_from hq hc]
        simp only [eDiff]; abel)
      (by
        rw [sub_comp, id_comp, eDiff_sq_to hq hc, ← hc]
        simp only [eDiff]; abel)) rfl (coneMap_id _)

/-- **The e-trick**: `(Cone(a), q ⊕ q) ≃ (Cone(q a + q - 1), 1)` in `Kar`. -/
@[simps]
def eTrick : KarHtpyEquiv (coneMap q q hc : cone a ⟶ cone a) (𝟙 (cone (eDiff a q))) where
  f := eTo hq hc
  g := eFrom hq hc
  pf := by rw [eTo, coneMap_comp]; congr 1
  fp := comp_id _
  pg := id_comp _
  gp := by rw [eFrom, coneMap_comp]; congr 1
  fg := Homotopy.ofEq (by rw [eTo, eFrom, coneMap_comp]; congr 1)
  gf := homotopyCongr (eHomotopy hq hc)
    (by rw [eTo, eFrom, coneMap_comp]; congr 1 <;> exact hq.symm) rfl

end ETrick

/-! ### Cones of zero objects -/

lemma isZero_cone_X [HasBinaryBiproducts V] {B D : ChainComplex V ℤ} (j : B ⟶ D) (i : ℤ)
    (hB : IsZero (B.X (i - 1))) (hD : IsZero (D.X i)) : IsZero ((cone j).X i) := by
  rw [IsZero.iff_id_eq_zero, cone.id_X j i (i - 1) (by simp),
    hB.eq_of_src (inlX j (i - 1) i _) 0, hD.eq_of_src (inrX j i) 0]
  simp

/-! ### Zero-truncation -/

section Cut

open ZeroObject

variable [HasZeroObject V] (C : ChainComplex V ℤ) (lo hi : ℤ)

/-- The objects of `C` in `[lo, hi]`, zero outside. -/
def cutX (r : ℤ) : V := if lo ≤ r ∧ r ≤ hi then C.X r else 0

variable {C lo hi}

lemma cutX_of_mem {r : ℤ} (h : lo ≤ r ∧ r ≤ hi) : cutX C lo hi r = C.X r := ite_eq_left h

lemma isZero_cutX {r : ℤ} (h : ¬ (lo ≤ r ∧ r ≤ hi)) : IsZero (cutX C lo hi r) := by
  rw [cutX, ite_eq_right h]; exact isZero_zero V

variable (C lo hi)

/-- The inclusion `C_r ⟶ (cut C)_r` (the identity in `[lo, hi]`). -/
def cutIn (r : ℤ) : C.X r ⟶ cutX C lo hi r :=
  if h : lo ≤ r ∧ r ≤ hi then eqToHom (cutX_of_mem h).symm else 0

/-- The projection `(cut C)_r ⟶ C_r` (the identity in `[lo, hi]`). -/
def cutOut (r : ℤ) : cutX C lo hi r ⟶ C.X r :=
  if h : lo ≤ r ∧ r ≤ hi then eqToHom (cutX_of_mem h) else 0

variable {C lo hi}

@[reassoc (attr := simp)]
lemma cutOut_cutIn (r : ℤ) : cutOut C lo hi r ≫ cutIn C lo hi r = 𝟙 _ := by
  by_cases h : lo ≤ r ∧ r ≤ hi
  · simp [cutOut, cutIn, h]
  · exact (isZero_cutX h).eq_of_src _ _

@[reassoc]
lemma cutIn_cutOut_of_mem {r : ℤ} (h : lo ≤ r ∧ r ≤ hi) :
    cutIn C lo hi r ≫ cutOut C lo hi r = 𝟙 _ := by
  simp [cutOut, cutIn, h]

lemma cutIn_of_not_mem {r : ℤ} (h : ¬ (lo ≤ r ∧ r ≤ hi)) : cutIn C lo hi r = 0 := by
  simp [cutIn, h]

lemma cutOut_of_not_mem {r : ℤ} (h : ¬ (lo ≤ r ∧ r ≤ hi)) : cutOut C lo hi r = 0 := by
  simp [cutOut, h]

variable (C lo hi)

/-- **The zero-truncation** of `C` to `[lo, hi]`: objects `C_r` in `[lo, hi]`, zero objects
outside, and the differential of `C` inside. -/
@[simps, implicit_reducible]
def cutCx : ChainComplex V ℤ where
  X := cutX C lo hi
  d i j := cutOut C lo hi i ≫ C.d i j ≫ cutIn C lo hi j
  shape i j h := by rw [C.shape i j h, zero_comp, comp_zero]
  d_comp_d' i j k _ _ := by
    simp only [assoc]
    by_cases h : lo ≤ j ∧ j ≤ hi
    · rw [cutIn_cutOut_of_mem_assoc h, C.d_comp_d_assoc, zero_comp, comp_zero]
    · rw [cutIn_of_not_mem h, zero_comp, comp_zero, comp_zero]

lemma isZero_cutCx_X {r : ℤ} (h : ¬ (lo ≤ r ∧ r ≤ hi)) : IsZero ((cutCx C lo hi).X r) :=
  isZero_cutX h

variable {C lo hi} {p : C ⟶ C} (hs : SupportedIn p lo hi)
include hs

@[reassoc]
lemma p_cutIn_cutOut (r : ℤ) : p.f r ≫ cutIn C lo hi r ≫ cutOut C lo hi r = p.f r := by
  by_cases h : lo ≤ r ∧ r ≤ hi
  · rw [cutIn_cutOut_of_mem h, comp_id]
  · rw [hs r (by omega), zero_comp]

@[reassoc]
lemma cutIn_cutOut_p (r : ℤ) : cutIn C lo hi r ≫ cutOut C lo hi r ≫ p.f r = p.f r := by
  by_cases h : lo ≤ r ∧ r ≤ hi
  · rw [cutIn_cutOut_of_mem_assoc h]
  · rw [hs r (by omega), comp_zero, comp_zero]

/-- `p : C ⟶ cut C`. -/
@[simps]
def cutTo : C ⟶ cutCx C lo hi where
  f r := p.f r ≫ cutIn C lo hi r
  comm' i j _ := by
    simp only [cutCx_d, assoc, p_cutIn_cutOut_assoc hs]
    rw [← p.comm_assoc]

/-- `p : cut C ⟶ C`. -/
@[simps]
def cutFrom : cutCx C lo hi ⟶ C where
  f r := cutOut C lo hi r ≫ p.f r
  comm' i j _ := by
    simp only [cutCx_d, assoc, cutIn_cutOut_p hs]
    rw [p.comm]

/-- `p` on the zero-truncation. -/
@[simps]
def cutP : cutCx C lo hi ⟶ cutCx C lo hi where
  f r := cutOut C lo hi r ≫ p.f r ≫ cutIn C lo hi r
  comm' i j _ := by
    simp only [cutCx_d, assoc, p_cutIn_cutOut_assoc hs, cutIn_cutOut_p_assoc hs]
    rw [p.comm_assoc]

variable (hp : p ≫ p = p)
include hp

omit hs [HasZeroObject V] in
@[reassoc]
lemma p_f_idem (r : ℤ) : p.f r ≫ p.f r = p.f r := by rw [← comp_f, hp]

@[reassoc (attr := simp)]
lemma cutTo_cutFrom : cutTo hs ≫ cutFrom hs = p := by
  ext r; simp [p_cutIn_cutOut_assoc hs, p_f_idem hp]

@[reassoc (attr := simp)]
lemma cutFrom_cutTo : cutFrom hs ≫ cutTo hs = cutP hs := by
  ext r; simp [p_f_idem_assoc hp]

@[reassoc]
lemma cutTo_cutP : cutTo hs ≫ cutP hs = cutTo hs := by
  ext r; simp [p_cutIn_cutOut_assoc hs, p_f_idem_assoc hp]

@[reassoc]
lemma cutP_cutFrom : cutP hs ≫ cutFrom hs = cutFrom hs := by
  ext r; simp [p_cutIn_cutOut_assoc hs, p_f_idem hp]

@[reassoc]
lemma p_cutTo : p ≫ cutTo hs = cutTo hs := by
  ext r; simp [p_f_idem_assoc hp]

@[reassoc]
lemma cutFrom_p : cutFrom hs ≫ p = cutFrom hs := by
  ext r; simp [p_f_idem hp]

lemma cutP_idem : cutP hs ≫ cutP hs = cutP hs := by
  ext r; simp [cutIn_cutOut_p_assoc hs, p_f_idem_assoc hp]

omit hp in
lemma supportedIn_cutP : SupportedIn (cutP hs) lo hi := fun r hr ↦ by
  simp [hs r hr]

/-- **`(C, p) ≅ (cut C, p)`** strictly in `Kar`. -/
@[simps]
def cutEquiv : KarHtpyEquiv p (cutP hs) where
  f := cutTo hs
  g := cutFrom hs
  pf := p_cutTo hs hp
  fp := cutTo_cutP hs hp
  pg := cutP_cutFrom hs hp
  gp := cutFrom_p hs hp
  fg := Homotopy.ofEq (cutTo_cutFrom hs hp)
  gf := Homotopy.ofEq (cutFrom_cutTo hs hp)

end Cut

end FreeLine

end

end HSFormal.LTheory

end

end _Consolidated_005

-- Source: HSFormal.LTheory.Model.FreeLine
section _Consolidated_006

@[expose] public section

/-!
# Free-ification of `P ⊗ ℝ` (lower L-theory model, module 15)

`blueprint/lower-L-construction.md` §3.2 (L1-i) and §4 row 15.  For line data `L = (Δ, s)`
(`LineComplex.lean`; for `C_ℤ(A)`, `Δ` is the constant functor and `s` the shift) and a Kar
complex `(C, p)` over `A`, the Kar complex `(C, p) ⊗ ℝ = (Cone(s - 1 : ΔC ⟶ ΔC), Δp ⊕ Δp)`
over `B` is Kar homotopy equivalent to an honest (*free*: identity idempotent) bounded complex
over `B`.

**The free model.**  Let `C' = cutCx C lo hi` be the zero-truncation of `C` to the support
`[lo, hi]` of `p` (zero objects outside; `(C, p) ≅ (C', p)` strictly in `Kar`), and put
`free(C, p) = Cone(Δp ∘ s - 1 : ΔC' ⟶ ΔC')` (`freeCx`), with differential
`(x, y) ↦ (-dx, (ps - 1)x + dy)`, i.e. `d_C ⊗ 1 + (p·shift - 1)` (`eg_f`).  Then
`(C, p) ⊗ ℝ ≃ (free(C, p), 1)` (`freeEquiv`): the e-trick `FreeLine.eTrick` splits
`Δp s - 1 = Δp (s - 1) Δp ⊕ (-(1 - Δp))`, and the cone of the second summand is contractible.
`free(C, p)` vanishes outside `[lo, hi + 1]` (`isZero_freeCx_X`), so its identity is a Kar
idempotent supported there (`supportedIn_freeCx`); its chain objects are `ΔC'_{r-1} ⊞ ΔC'_r`
(`freeCxXIso`), i.e. images of objects of `A` (for `C_ℤ`: honest objects of `C_ℤ A`).

**Deviation from the blueprint formula.**  The blueprint's `(C ⊗ ℝ, d_C ⊗ 1 + (p·shift - 1))`
is right as a complex, but it is unbounded whenever the objects of `C` outside the support of
`p` are nonzero (it is only contractible there), so its identity is not an idempotent supported
in `[0, N + 1]` and it carries no `SymPoincare`.  The correct free model applies the formula to
the zero-truncation `C'` of `C`.

**Structures.**  `freeSym P = (L.sym P).transport (freeEquiv)`: the free model with the
transported strictly symmetric structure `f^* φ_{P⊗ℝ} f`.  Its idempotent is `1` (`freeSym_p`;
the hypothesis of `KaroubiFiltration.exists_quotPoincare`), it is homotopy isometric to `P ⊗ ℝ`
(`freeSymIsometry`) and `cls (freeSym P) = cls (P ⊗ ℝ)` (`Lconc.cls_freeSym`).

**Functoriality and pairs.**  A Kar map `j : (C, p) ⟶ (D, q)` induces an honest chain map
`freeMap j` of free models with `g_C ≫ (j ⊗ ℝ) ≫ f_D = freeMap j` (`freeEquiv_g_map_f`) and
`f_C ≫ freeMap j = (j ⊗ ℝ) ≫ f_D` (`freeEquiv_f_freeMap`).  For a pair `Y` over `B`,
`SymPair.toFree` / `toFreeD` transport `Y` along Kar equivalences of its boundary and interior
(resp. interior only) with free complexes; for `Y = X ⊗ ℝ` and `fb = L.freeEquiv ..` the
boundary is `L.freeSym X.bd` by definition.  `SymPair.freeLine` / `freeLineD` do the same given
Kar equivalences with line complexes `(C_b, p_b) ⊗ ℝ`, `(C_D, p_D) ⊗ ℝ`.  `toFreeD` keeps the
boundary, the input shape of `KaroubiFiltration.exists_quotPair`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber FreeLine

noncomputable section

namespace LineData

variable {A B : InvCat} (L : LineData A B)

/-! ### The e-trick for line complexes -/

section Chain

variable {C C' : ChainComplex A ℤ}

/-- Kar homotopy equivalences act on line complexes. -/
@[simps]
def mapKarEquiv {p : C ⟶ C} {p' : C' ⟶ C'} (e : KarHtpyEquiv p p') :
    KarHtpyEquiv (L.map p) (L.map p') where
  f := L.map e.f
  g := L.map e.g
  pf := by rw [← map_comp, e.pf]
  fp := by rw [← map_comp, e.fp]
  pg := by rw [← map_comp, e.pg]
  gp := by rw [← map_comp, e.gp]
  fg := homotopyCongr (L.htpy e.fg) (L.map_comp _ _) rfl
  gf := homotopyCongr (L.htpy e.gf) (L.map_comp _ _) rfl

lemma mapH_idem {p : C ⟶ C} (hp : p ≫ p = p) : L.Δ.mapH p ≫ L.Δ.mapH p = L.Δ.mapH p := by
  rw [← Functor.map_comp, hp]

/-- The e-trick differential `Δp ∘ s - 1` on `ΔC` (`eg_f`). -/
abbrev eg (C : ChainComplex A ℤ) (p : C ⟶ C) : L.Δ.mapC C ⟶ L.Δ.mapC C :=
  eDiff (L.g C) (L.Δ.mapH p)

lemma eg_f (p : C ⟶ C) (i : ℤ) :
    (L.eg C p).f i = L.Δ.F.map (p.f i) ≫ L.s.iso.hom.app (C.X i) - 𝟙 _ := by
  rw [eDiff_f, g_f]
  simp only [InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, comp_sub]
  erw [comp_id]
  rw [sub_add_cancel]
  rfl

/-- **The e-trick** for line complexes: `(C, p) ⊗ ℝ ≃ (Cone(Δp ∘ s - 1), 1)`. -/
def eTrick {p : C ⟶ C} (hp : p ≫ p = p) : KarHtpyEquiv (L.map p) (𝟙 (cone (L.eg C p))) :=
  FreeLine.eTrick (L.mapH_idem hp) (L.mapH_comp_g p)

lemma eTrick_f {p : C ⟶ C} (hp : p ≫ p = p) :
    (L.eTrick hp).f = eTo (L.mapH_idem hp) (L.mapH_comp_g p) := rfl

lemma eTrick_g {p : C ⟶ C} (hp : p ≫ p = p) :
    (L.eTrick hp).g = eFrom (L.mapH_idem hp) (L.mapH_comp_g p) := rfl

end Chain

/-! ### The free model -/

section Free

variable {C : ChainComplex A ℤ} {lo hi : ℤ}

variable (C) in
/-- **The free model** of `(C, p) ⊗ ℝ`: `Cone(Δp ∘ s - 1)` on the zero-truncation of `C` to
the support `[lo, hi]` of `p`. -/
@[implicit_reducible]
def freeCx (p : C ⟶ C) (hs : SupportedIn p lo hi) : ChainComplex B ℤ :=
  cone (L.eg (cutCx C lo hi) (cutP hs))

/-- **Free-ification**: `(C, p) ⊗ ℝ ≃ (freeCx C p, 1)` in `Kar B`. -/
def freeEquiv {p : C ⟶ C} (hp : p ≫ p = p) (hs : SupportedIn p lo hi) :
    KarHtpyEquiv (L.map p) (𝟙 (L.freeCx C p hs)) :=
  (L.mapKarEquiv (cutEquiv hs hp)).trans (L.eTrick (cutP_idem hs hp))

lemma freeEquiv_f {p : C ⟶ C} (hp : p ≫ p = p) (hs : SupportedIn p lo hi) :
    (L.freeEquiv hp hs).f = L.map (cutTo hs) ≫
      coneMap (L.Δ.mapH (cutP hs)) (L.Δ.mapH (cutP hs))
        (eDiff_sq_to (L.mapH_idem (cutP_idem hs hp)) (L.mapH_comp_g _)) := rfl

lemma freeEquiv_g {p : C ⟶ C} (hp : p ≫ p = p) (hs : SupportedIn p lo hi) :
    (L.freeEquiv hp hs).g =
      coneMap (L.Δ.mapH (cutP hs)) (L.Δ.mapH (cutP hs))
        (eDiff_sq_from (L.mapH_idem (cutP_idem hs hp)) (L.mapH_comp_g _)) ≫
      L.map (cutFrom hs) := rfl

/-- The chain objects of the free model are images of objects of `A` (of the zero-truncation). -/
def freeCxXIso (p : C ⟶ C) (hs : SupportedIn p lo hi) (r : ℤ) :
    (L.freeCx C p hs).X r ≅ L.Δ.F.obj (cutX C lo hi (r - 1)) ⊞ L.Δ.F.obj (cutX C lo hi r) :=
  XIsoBiprod (L.eg (cutCx C lo hi) (cutP hs)) r (r - 1) (by simp)

lemma isZero_freeCx_X (p : C ⟶ C) (hs : SupportedIn p lo hi) {r : ℤ}
    (hr : r < lo ∨ hi + 1 < r) : IsZero ((L.freeCx C p hs).X r) :=
  isZero_cone_X _ (L.Δ.F.map_isZero (isZero_cutCx_X C lo hi (by omega)))
    (L.Δ.F.map_isZero (isZero_cutCx_X C lo hi (by omega)))

/-- The identity of the free model is a Kar idempotent supported in `[lo, hi + 1]`. -/
lemma supportedIn_freeCx (p : C ⟶ C) (hs : SupportedIn p lo hi) :
    SupportedIn (𝟙 (L.freeCx C p hs)) lo (hi + 1) := fun r hr ↦ by
  rw [id_f]; exact (L.isZero_freeCx_X p hs hr).eq_of_src _ _

end Free

/-! ### Functoriality of the free model -/

section FreeMap

variable {C D : ChainComplex A ℤ} {pC : C ⟶ C} {pD : D ⟶ D} {loC hiC loD hiD : ℤ}
  (hpC : pC ≫ pC = pC) (hpD : pD ≫ pD = pD) (hsC : SupportedIn pC loC hiC)
  (hsD : SupportedIn pD loD hiD) (j : C ⟶ D)

/-- The chain map `cut C ⟶ cut D` of a map `j`, compressed by `p_C`, `p_D`. -/
def cutMap : cutCx C loC hiC ⟶ cutCx D loD hiD := cutFrom hsC ≫ j ≫ cutTo hsD

include hpC hpD in
lemma cutMap_sq : L.Δ.mapH (cutMap hsC hsD j) ≫ L.eg _ (cutP hsD) =
    L.eg _ (cutP hsC) ≫ L.Δ.mapH (cutMap hsC hsD j) := by
  have h₁ : L.Δ.mapH (cutMap hsC hsD j) ≫ L.Δ.mapH (cutP hsD) =
      L.Δ.mapH (cutMap hsC hsD j) := by
    rw [← Functor.map_comp]; simp only [cutMap, assoc, cutTo_cutP hsD hpD]
  have h₂ : L.Δ.mapH (cutP hsC) ≫ L.Δ.mapH (cutMap hsC hsD j) =
      L.Δ.mapH (cutMap hsC hsD j) := by
    rw [← Functor.map_comp]; simp only [cutMap, cutP_cutFrom_assoc hsC hpC]
  simp only [eDiff, comp_sub, sub_comp, comp_add, add_comp, comp_id, id_comp, reassoc_of% h₁,
    h₁, assoc]
  rw [← L.mapH_comp_g, reassoc_of% h₂, h₂]

/-- **The free model of a Kar map** `j : (C, p_C) ⟶ (D, p_D)`: an honest chain map. -/
def freeMap : L.freeCx C pC hsC ⟶ L.freeCx D pD hsD :=
  coneMap (L.Δ.mapH (cutMap hsC hsD j)) (L.Δ.mapH (cutMap hsC hsD j))
    (L.cutMap_sq hpC hpD hsC hsD j)

/-- The free model of `j` is `g_C ≫ (j ⊗ ℝ) ≫ f_D` (for any chain map `j`: the outer maps
compress it by `p_C`, `p_D`). -/
lemma freeEquiv_g_map_f :
    (L.freeEquiv hpC hsC).g ≫ L.map j ≫ (L.freeEquiv hpD hsD).f =
      L.freeMap hpC hpD hsC hsD j := by
  rw [freeEquiv_g, freeEquiv_f, LineData.map, LineData.map, LineData.map, freeMap]
  simp only [assoc, coneMap_comp]
  congr 1 <;> simp only [cutMap, ← Functor.map_comp, cutTo_cutP hsD hpD,
    cutP_cutFrom_assoc hsC hpC]

variable {j} in
/-- For a Kar map `j`, the free model of `j` commutes strictly with the equivalences:
`f_C ≫ free(j) = (j ⊗ ℝ) ≫ f_D`. -/
lemma freeEquiv_f_freeMap (hj : pC ≫ j ≫ pD = j) :
    (L.freeEquiv hpC hsC).f ≫ L.freeMap hpC hpD hsC hsD j =
      L.map j ≫ (L.freeEquiv hpD hsD).f := by
  have hjC : pC ≫ j = j := by rw [← hj, reassoc_of% hpC]
  rw [freeEquiv_f, freeEquiv_f, LineData.map, LineData.map, LineData.map, freeMap]
  simp only [assoc, coneMap_comp]
  congr 1 <;> simp only [← Functor.map_comp, cutMap, cutP_cutFrom_assoc hsC hpC,
    cutTo_cutFrom_assoc hsC hpC, cutTo_cutP hsD hpD, reassoc_of% hjC]

end FreeMap

/-! ### The free model with its symmetric Poincaré structure -/

section Sym

variable {N : ℤ} (P : SymPoincare A.inv N)

/-- **`P ⊗ ℝ` as a free complex**: the free model `freeCx P.C P.p` (identity idempotent) with
the transported strictly symmetric structure `f^* φ_{P⊗ℝ} f`. -/
def freeSym : SymPoincare B.inv (N + 1) :=
  (L.sym P).transport (id_comp _) (L.supportedIn_freeCx P.p P.support)
    (L.freeEquiv P.p_idem P.support)

@[simp]
lemma freeSym_C : (L.freeSym P).C = L.freeCx P.C P.p P.support := rfl

@[simp]
lemma freeSym_p : (L.freeSym P).p = 𝟙 _ := rfl

/-- The free model is free: its idempotent is `1` in every degree (in particular on
`[0, N + 1]`, the hypothesis of `KaroubiFiltration.exists_quotPoincare`). -/
lemma freeSym_p_f (r : ℤ) : (L.freeSym P).p.f r = 𝟙 _ := rfl

lemma freeSym_φ : (L.freeSym P).φ = dualHom B.inv (N + 1) (L.freeEquiv P.p_idem P.support).f ≫
    (L.sym P).φ ≫ (L.freeEquiv P.p_idem P.support).f := rfl

lemma isZero_freeSym_X {r : ℤ} (hr : r < 0 ∨ N + 1 < r) : IsZero ((L.freeSym P).C.X r) :=
  L.isZero_freeCx_X P.p P.support hr

/-- `P ⊗ ℝ` is homotopy isometric to its free model. -/
def freeSymIsometry : (L.sym P).HomotopyIsometry (L.freeSym P) :=
  (L.sym P).transportIsometry _ _ _

lemma isometric_freeSym : (L.sym P).Isometric (L.freeSym P) :=
  ⟨L.freeSymIsometry P⟩

end Sym

end LineData

/-- **`cls (P ⊗ ℝ) = cls (free model)`**. -/
theorem Lconc.cls_freeSym {A B : InvCat} (L : LineData A B) {N : ℤ} (P : SymPoincare A.inv N) :
    Lconc.cls (L.freeSym P) = Lconc.cls (L.sym P) :=
  Lconc.cls_transport _ _ _ _

/-- Null-cobordisms of `P ⊗ ℝ` transport to its free model. -/
lemma NullCobordant.freeSym {A B : InvCat} (L : LineData A B) {N : ℤ} {P : SymPoincare A.inv N}
    (h : NullCobordant (L.sym P)) : NullCobordant (L.freeSym P) :=
  h.transport _ _ _

/-! ### The relative version: pairs -/

namespace SymPair

section ToFree

variable {B : InvCat} {M : ℤ} (Y : SymPair B.inv M) {Fb FD : ChainComplex B ℤ}
  (hsb : SupportedIn (𝟙 Fb) 0 M) (hsD : SupportedIn (𝟙 FD) 0 (M + 1))

/-- **A pair made free**: transport of `Y` along Kar equivalences of its boundary and interior
with free complexes `(F_b, 1)`, `(F_D, 1)`.  For `Y = X ⊗ ℝ` (boundary `L.sym X.bd`, interior
idempotent `L.map X.pD`) take `fb = L.freeEquiv X.bd.p_idem X.bd.support`; the boundary is then
`L.freeSym X.bd` by definition (`toFree_bd`). -/
abbrev toFree (fb : KarHtpyEquiv Y.bd.p (𝟙 Fb)) (fD : KarHtpyEquiv Y.pD (𝟙 FD)) :
    SymPair B.inv M :=
  Y.transport fb fD (id_comp _) hsb (id_comp _) hsD

lemma toFree_bd (fb : KarHtpyEquiv Y.bd.p (𝟙 Fb)) (fD : KarHtpyEquiv Y.pD (𝟙 FD)) :
    (Y.toFree hsb hsD fb fD).bd = Y.bd.transport (id_comp _) hsb fb := rfl

lemma toFree_j (fb : KarHtpyEquiv Y.bd.p (𝟙 Fb)) (fD : KarHtpyEquiv Y.pD (𝟙 FD)) :
    (Y.toFree hsb hsD fb fD).j = (fb.g ≫ Y.j) ≫ fD.f := rfl

/-- **The interior made free**, boundary kept (the input shape of
`KaroubiFiltration.exists_quotPair`). -/
abbrev toFreeD (fD : KarHtpyEquiv Y.pD (𝟙 FD)) : SymPair B.inv M :=
  Y.transportD fD (id_comp _) hsD

lemma toFreeD_bd (fD : KarHtpyEquiv Y.pD (𝟙 FD)) : (Y.toFreeD hsD fD).bd = Y.bd := rfl

lemma toFreeD_j (fD : KarHtpyEquiv Y.pD (𝟙 FD)) : (Y.toFreeD hsD fD).j = Y.j ≫ fD.f := rfl

end ToFree

variable {A B : InvCat} (L : LineData A B) {N : ℤ} (Y : SymPair B.inv (N + 1))
  {Cb CD : ChainComplex A ℤ} {pb : Cb ⟶ Cb} {pD : CD ⟶ CD}
  (hpb : pb ≫ pb = pb) (hpD : pD ≫ pD = pD) (hsb : SupportedIn pb 0 N)
  (hsD : SupportedIn pD 0 (N + 1))

section Interior

variable (eD : KarHtpyEquiv Y.pD (L.map pD))

/-- **Free-ification of the interior**, boundary kept: for a pair `Y` over `B` and a Kar
equivalence `e_D` of its interior with a line complex `(C_D, p_D) ⊗ ℝ`, the transported pair
with interior the free model `(freeCx C_D p_D, 1)` and map `j ≫ f`. -/
def freeLineD : SymPair B.inv (N + 1) :=
  Y.toFreeD (L.supportedIn_freeCx pD hsD) (eD.trans (L.freeEquiv hpD hsD))

@[simp]
lemma freeLineD_bd : (Y.freeLineD L hpD hsD eD).bd = Y.bd := rfl

@[simp]
lemma freeLineD_D : (Y.freeLineD L hpD hsD eD).D = L.freeCx CD pD hsD := rfl

@[simp]
lemma freeLineD_pD : (Y.freeLineD L hpD hsD eD).pD = 𝟙 _ := rfl

lemma freeLineD_j : (Y.freeLineD L hpD hsD eD).j = Y.j ≫ (eD.trans (L.freeEquiv hpD hsD)).f :=
  rfl

end Interior

variable (eb : KarHtpyEquiv Y.bd.p (L.map pb)) (eD : KarHtpyEquiv Y.pD (L.map pD))

/-- **Free-ification of a pair**: for a pair `Y` over `B` and Kar equivalences of its boundary
and interior with line complexes `(C_b, p_b) ⊗ ℝ`, `(C_D, p_D) ⊗ ℝ`, the transported pair whose
boundary and interior are the free models (identity idempotents).  (For `Y = X ⊗ ℝ`, `toFree`
with `L.freeEquiv` directly gives boundary exactly `L.freeSym X.bd`.) -/
def freeLine : SymPair B.inv (N + 1) :=
  Y.toFree (L.supportedIn_freeCx pb hsb) (L.supportedIn_freeCx pD hsD)
    (eb.trans (L.freeEquiv hpb hsb)) (eD.trans (L.freeEquiv hpD hsD))

lemma freeLine_bd : (Y.freeLine L hpb hpD hsb hsD eb eD).bd =
    Y.bd.transport (id_comp _) (L.supportedIn_freeCx pb hsb) (eb.trans (L.freeEquiv hpb hsb)) :=
  rfl

@[simp]
lemma freeLine_bd_C : (Y.freeLine L hpb hpD hsb hsD eb eD).bd.C = L.freeCx Cb pb hsb := rfl

@[simp]
lemma freeLine_bd_p : (Y.freeLine L hpb hpD hsb hsD eb eD).bd.p = 𝟙 _ := rfl

@[simp]
lemma freeLine_D : (Y.freeLine L hpb hpD hsb hsD eb eD).D = L.freeCx CD pD hsD := rfl

@[simp]
lemma freeLine_pD : (Y.freeLine L hpb hpD hsb hsD eb eD).pD = 𝟙 _ := rfl

lemma freeLine_j : (Y.freeLine L hpb hpD hsb hsD eb eD).j =
    ((eb.trans (L.freeEquiv hpb hsb)).g ≫ Y.j) ≫ (eD.trans (L.freeEquiv hpD hsD)).f := rfl

/-- The boundary of the free pair has the class of the boundary of `Y`. -/
lemma cls_freeLine_bd : Lconc.cls (Y.freeLine L hpb hpD hsb hsD eb eD).bd = Lconc.cls Y.bd :=
  Lconc.cls_transport _ _ _ _

end SymPair

end

end HSFormal.LTheory

end

end _Consolidated_006

-- Source: HSFormal.LTheory.Model.HalfLineRel
section _Consolidated_007

@[expose] public section

/-!
# Relative duality maps with different source and target pairs (half-line splitting, part 1)

Support for `Model/HalfLineData.lean`.  The relative duality map `relDuality` of `Pairs.lean`
is built from a relative boundary `H : Homotopy (j^* φ j) 0` of a single map `j : B ⟶ D`.  The
duality of a half-line pair is the composite of an isomorphism
`Cone(j_C)^{M+1-*} ⟶ D(C^{M-*})` between *different* complexes with `D(φ)`; that isomorphism is
the relative duality map of a *heterogeneous* relative boundary
`H : Homotopy (j^* φ j') 0` for `j : B ⟶ D`, `φ : B^{N-*} ⟶ B'`, `j' : B' ⟶ D'`.

* `relTopH`, `relTopH_comm`, `relDualityH` (a chain map `Cone(j)^{N+1-*} ⟶ D'`),
  `relTopDiffH`, `relDualityHHomotopy`, `relTopDiffHHomotopy`: the heterogeneous versions of
  `relTop`, `relTop_comm`, `relDuality`, `relTopDiff`, `relDualityHomotopy`,
  `relTopDiffHomotopy` (same proofs).
* `relDuality_eq_relDualityH`: a homogeneous relative boundary whose components factor through a
  heterogeneous one has the factored relative duality map.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

section Hetero

variable {B D B' D' : ChainComplex V ℤ} {j : B ⟶ D} {φ : dualComplex J N B ⟶ B'} {j' : B' ⟶ D'}

/-- The top component `D^{N+1-r} ⟶ D'_r` of a heterogeneous relative boundary. -/
def relTopH (H : Homotopy (dualHom J N j ≫ φ ≫ j') 0) (r : ℤ) : D.X (N + 1 - r) ⟶ D'.X r :=
  (D.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ H.hom (r - 1) r

lemma relTopH_eq (H : Homotopy (dualHom J N j ≫ φ ≫ j') 0) (s r : ℤ) (h : s + 1 = r) :
    relTopH H r = (D.XIsoOfEq (by omega : N + 1 - r = N - s)).hom ≫ H.hom s r := by
  obtain rfl : s = r - 1 := by omega
  rfl

/-- The heterogeneous relative cycle condition `δφ_r d = δ δφ_{r-1} + j φ_{r-1} j'^*`. -/
lemma relTopH_comm (H : Homotopy (dualHom J N j ≫ φ ≫ j') 0) (r r' : ℤ)
    (h : (ComplexShape.down ℤ).Rel r r') :
    relTopH H r ≫ D'.d r r' = ((dualComplex J (N + 1) D).d r r' ≫ relTopH H r' :
      D.X (N + 1 - r) ⟶ D'.X r') +
      (D.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h; omega : N + 1 - r = N - r')).hom ≫
        (dualHom J N j ≫ φ ≫ j').f r' := by
  obtain rfl : r = r' + 1 := by simp only [ComplexShape.down_Rel] at h; omega
  have hc : H.hom r' (r' + 1) ≫ D'.d (r' + 1) r' = (dualHom J N j ≫ φ ≫ j').f r' -
      (dualComplex J N D).d r' (r' - 1) ≫ H.hom (r' - 1) r' := by
    rw [H.comm r', dNext_eq _ (show (ComplexShape.down ℤ).Rel r' (r' - 1) by simp),
      prevD_eq _ h, zero_f, add_zero]
    abel
  rw [relTopH_eq H r' _ rfl, relTopH_eq H (r' - 1) r' (by omega), assoc, hc]
  simp only [comp_sub, Linear.units_smul_comp, Linear.comp_units_smul,
    XIsoOfEq_star_d_assoc D (show N + 1 - r' = N - (r' - 1) by omega)
      (show N + 1 - (r' + 1) = N - r' by omega)]
  rw [Int.negOnePow_succ, Units.neg_smul]
  abel

/-- **A relative boundary from its top components**: a family `T_r : D^{N+1-r} ⟶ D'_r` with
`T_r d = δ T_{r'} + F_{r'}` (the relative cycle condition) is the top family of a
null-homotopy of `F : D^{N-*} ⟶ D'` (`relTopH_homotopyOfTop`). -/
def homotopyOfTop (F : dualComplex J N D ⟶ D') (T : ∀ r, D.X (N + 1 - r) ⟶ D'.X r)
    (hT : ∀ r r' (h : (ComplexShape.down ℤ).Rel r r'), T r ≫ D'.d r r' =
      ((dualComplex J (N + 1) D).d r r' ≫ T r' : D.X (N + 1 - r) ⟶ D'.X r') +
      (D.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h; omega : N + 1 - r = N - r')).hom ≫
        F.f r') : Homotopy F 0 where
  hom i k := if h : (ComplexShape.down ℤ).Rel k i then
      (D.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h; omega : N - i = N + 1 - k)).hom ≫ T k
    else 0
  zero i k h := dite_eq_right h
  comm i := by
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel i (i - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (i + 1) i by simp), dite_eq_left (by simp),
      dite_eq_left (by simp), zero_f, add_zero]
    have h := hT (i + 1) i (by simp)
    have e : (dualComplex J N D).d i (i - 1) ≫ (D.XIsoOfEq (by omega : N - (i - 1) =
        N + 1 - i)).hom = -((D.XIsoOfEq (by omega : N - i = N + 1 - (i + 1))).hom ≫
          (dualComplex J (N + 1) D).d (i + 1) i) := by
      simp only [Linear.units_smul_comp, Linear.comp_units_smul,
        star_d_XIsoOfEq, Int.negOnePow_succ, Units.neg_smul, Preadditive.comp_neg, neg_neg,
        XIsoOfEq_star_d D (show N + 1 - i = N + 1 - i from rfl)
          (show N - i = N + 1 - (i + 1) by omega), XIsoOfEq_rfl, Iso.refl_hom, comp_id]
    rw [← assoc, e, assoc, h]
    simp only [comp_add, Preadditive.neg_comp, assoc, XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc,
      XIsoOfEq_rfl, Iso.refl_hom, id_comp]
    abel

lemma relTopH_homotopyOfTop {j : B ⟶ D} {φ : dualComplex J N B ⟶ B'} {j' : B' ⟶ D'}
    (T : ∀ r, D.X (N + 1 - r) ⟶ D'.X r)
    (hT : ∀ r r' (h : (ComplexShape.down ℤ).Rel r r'), T r ≫ D'.d r r' =
      ((dualComplex J (N + 1) D).d r r' ≫ T r' : D.X (N + 1 - r) ⟶ D'.X r') +
      (D.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h; omega : N + 1 - r = N - r')).hom ≫
        (dualHom J N j ≫ φ ≫ j').f r') (r : ℤ) :
    relTopH (homotopyOfTop _ T hT) r = T r := by
  simp [relTopH, homotopyOfTop]

variable [HasBinaryBiproducts V]

/-- The heterogeneous relative duality map `Cone(j)^{N+1-*} ⟶ D'`,
`(α, β) ↦ δφ_r α + (-1)^{r+1} j' φ_r β`. -/
def relDualityH (H : Homotopy (dualHom J N j ≫ φ ≫ j') 0) :
    dualComplex J (N + 1) (cone j) ⟶ D' where
  f r := J.star (inrX j (N + 1 - r)) ≫ relTopH H r +
    (r + 1).negOnePow • J.star (inlX j (N - r) (N + 1 - r) (down_rel_sub N r)) ≫ φ.f r ≫ j'.f r
  comm' r r' h := by
    have hr : r = r' + 1 := by simp only [ComplexShape.down_Rel] at h; omega
    apply cone.ext_star (J := J) j _ _ (down_rel_sub N r)
    · simp only [comp_add, add_comp, assoc, Linear.comp_units_smul,
        Linear.units_smul_comp, cone.star_fstX_inrX_assoc, cone.star_fstX_inlX_assoc, zero_comp,
        zero_add, cone.star_fstX_d_assoc j _ _ _ (show (ComplexShape.down ℤ).Rel (N + 1 - r')
          (N + 1 - r) by simp only [ComplexShape.down_Rel]; omega), neg_comp,
        cone.star_fstX_inlX'_assoc j _ (down_rel_sub N r'), Hom.comm, φ.comm_assoc, comp_zero,
        neg_zero, star_d_XIsoOfEq_assoc]
      subst hr
      simp [Int.negOnePow_succ]
    · simp only [comp_add, add_comp, assoc, Linear.comp_units_smul,
        Linear.units_smul_comp, cone.star_sndX_inrX_assoc, cone.star_sndX_inlX_assoc, zero_comp,
        add_zero, cone.star_sndX_d_assoc j _ _ (show (ComplexShape.down ℤ).Rel (N + 1 - r')
          (N + 1 - r) by simp only [ComplexShape.down_Rel]; omega),
        cone.star_fstX_inlX'_assoc j _ (down_rel_sub N r'), cone.star_fstX_inrX_assoc,
        relTopH_comm H r r' h, comp_zero, smul_zero, add_zero, zero_add, comp_f, dualHom_f,
        star_f_XIsoOfEq_assoc]
      subst hr
      simp [Int.negOnePow_succ, smul_smul]

@[simp]
lemma relDualityH_f (H : Homotopy (dualHom J N j ≫ φ ≫ j') 0) (r : ℤ) :
    (relDualityH H).f r = J.star (inrX j (N + 1 - r)) ≫ relTopH H r +
      (r + 1).negOnePow • J.star (inlX j (N - r) (N + 1 - r) (down_rel_sub N r)) ≫ φ.f r ≫
        j'.f r :=
  rfl

end Hetero

/-! ### Changing a heterogeneous relative boundary by a second-order homotopy -/

section RelTopDiffH

variable {B D B' D' : ChainComplex V ℤ} {j : B ⟶ D} {φ : dualComplex J N B ⟶ B'} {j' : B' ⟶ D'}
  (H₁ H₂ : Homotopy (dualHom J N j ≫ φ ≫ j') 0)

/-- The difference of two heterogeneous relative boundaries, a chain map `D^{N+1-*} ⟶ D'`. -/
def relTopDiffH : dualComplex J (N + 1) D ⟶ D' where
  f r := relTopH H₁ r - relTopH H₂ r
  comm' r r' h := by
    rw [sub_comp, relTopH_comm H₁ r r' h, relTopH_comm H₂ r r' h, comp_sub]
    abel

@[simp]
lemma relTopDiffH_f (r : ℤ) : (relTopDiffH H₁ H₂).f r = relTopH H₁ r - relTopH H₂ r := rfl

/-- If `δφ₁ - δφ₂ = dL - Ld` for a degree-two family `L`, then `δφ₁ - δφ₂ ≃ 0`. -/
def relTopDiffHHomotopy (L : ∀ i k, (dualComplex J N D).X i ⟶ D'.X k)
    (hL : ∀ i i₀ i₁ i₂, i₀ + 1 = i → i + 1 = i₁ → i₁ + 1 = i₂ →
      H₁.hom i i₁ - H₂.hom i i₁ = L i i₂ ≫ D'.d i₂ i₁ - (dualComplex J N D).d i i₀ ≫ L i₀ i₁) :
    Homotopy (relTopDiffH H₁ H₂) 0 :=
  homotopyCongr (Homotopy.nullHomotopy' fun r r' _ ↦
    (D.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ L (r - 1) r') (by
      ext r
      rw [Homotopy.nullHomotopicMap'_f (down_rel_succ r) (down_rel_pred r)]
      have h := hL (r - 1) (r - 1 - 1) r (r + 1) (by omega) (by omega) (by omega)
      have e := XIsoOfEq_star_d (J := J) D (by omega : N + 1 - (r - 1) = N - (r - 1 - 1))
        (by omega : N + 1 - r = N - (r - 1))
      simp only [relTopDiffH_f, relTopH]
      rw [← comp_sub, h]
      simp only [comp_sub, Linear.units_smul_comp, Linear.comp_units_smul,
        reassoc_of% e]
      rw [show (r - 1).negOnePow = -r.negOnePow by rw [Int.negOnePow_sub, Int.negOnePow_one]; simp]
      simp only [Units.neg_smul, sub_neg_eq_add, assoc]
      abel) rfl

variable [HasBinaryBiproducts V]

lemma relDualityH_eq_add :
    relDualityH H₁ = relDualityH H₂ + dualHom J (N + 1) (inr j) ≫ relTopDiffH H₁ H₂ := by
  ext r
  simp only [relDualityH_f, add_f_apply, comp_f, dualHom_f, inr_f, relTopDiffH_f, comp_sub]
  abel

/-- Heterogeneous relative boundaries whose difference is null-homotopic have homotopic relative
duality maps. -/
def relDualityHHomotopy (hΔ : Homotopy (relTopDiffH H₁ H₂) 0) :
    Homotopy (relDualityH H₁) (relDualityH H₂) :=
  homotopyCongr ((Homotopy.refl (relDualityH H₂)).add (hΔ.compLeft (dualHom J (N + 1) (inr j))))
    (relDualityH_eq_add H₁ H₂).symm (by simp)

end RelTopDiffH

/-! ### Comparison with homogeneous relative boundaries -/

section Compare

variable [HasBinaryBiproducts V] {B D B' D' : ChainComplex V ℤ} {j : B ⟶ D}
  {φ : dualComplex J N B ⟶ B'} {j' : B' ⟶ D'} (H : Homotopy (dualHom J N j ≫ φ ≫ j') 0)

/-- A homogeneous relative boundary `δφ` on `j₀ : B₀ ⟶ D₀` (structure `φ₀`) whose components
are those of a heterogeneous one conjugated by a strict square `(m, n) : j ⟶ j₀` and followed by
`f : D' ⟶ D₀` has relative duality map `c^* Ψ_H f` for the cone map `c = (m, n)`. -/
lemma relDuality_eq_relDualityH {B₀ D₀ : ChainComplex V ℤ} {j₀ : B₀ ⟶ D₀}
    {φ₀ : dualComplex J N B₀ ⟶ B₀} (δφ : Homotopy (dualHom J N j₀ ≫ φ₀ ≫ j₀) 0)
    (m : B ⟶ B₀) (n : D ⟶ D₀) (hmn : m ≫ j₀ = j ≫ n) (f : D' ⟶ D₀)
    (htop : ∀ r, J.star (n.f (N + 1 - r)) ≫ relTopH H r ≫ f.f r = relTop δφ r)
    (hφ : ∀ r, J.star (m.f (N - r)) ≫ φ.f r ≫ j'.f r ≫ f.f r = φ₀.f r ≫ j₀.f r) :
    relDuality δφ = dualHom J (N + 1) (coneMap m n hmn) ≫ relDualityH H ≫ f := by
  ext r
  simp only [relDuality_f, comp_f, dualHom_f, relDualityH_f, star_coneMap_f hmn _ _
    (down_rel_sub N r), add_comp, comp_add, assoc, cone.star_fstX_inrX_assoc,
    cone.star_fstX_inlX_assoc, cone.star_sndX_inrX_assoc, cone.star_sndX_inlX_assoc,
    Linear.comp_units_smul, Linear.units_smul_comp, zero_comp, comp_zero, add_zero,
    zero_add, htop, hφ]

end Compare

end

end HSFormal.LTheory

end

end _Consolidated_007

-- Source: HSFormal.LTheory.Model.HalfLineData
section _Consolidated_008

@[expose] public section

/-!
# Abstract half-line data (half-line splitting of the line complex, part 2)

The cellular half-line `(-∞, 0]` (or `[0, ∞)`) is encoded abstractly, in the style of
`LineData` (`Model/LineComplex.lean`), by **half-line data** `H = (E, V, O, u, w, β)`:
duality-preserving functors `E, V, O : A ⟶ B` (edges, vertices, the boundary point) with natural
transformations `u, w : E ⟶ V` and `β : O ⟶ V` such that `u` is unitary, `w` is an isometry
and `β` is an isometry onto the orthogonal complement of the image of `w`:
`u u^* = 1`, `u^* u = 1`, `w w^* = 1`, `β β^* = 1`, `w β^* = 0`, `w^* w + β^* β = 1`
(diagrammatic order).  For the negative half-line `u` is the shift `e_v ↦ v_{v+1}` and `w` the
inclusion `e_v ↦ v_v`; for the positive half-line `u` is the identity and `w` the shift.

For a complex `C` over `A`, the half-line complex is `H.cx C = Cone(u - w : EC ⟶ VC)`, and
`H.jC C : OC ⟶ H.cx C` is the inclusion of the boundary vertex.

* `H.T a b M C r` is the analogue of `LineData.θ` with coefficients `a u^* + b w^*` on dual
  vertices and `a w + b u` on dual edges; `T_comm` is the relative cycle condition (the
  boundary term is `(a + b) β^* β`, from `w^* w + β^* β = 1`), so `H.δH` is a heterogeneous
  relative boundary of `j_C^* ι j_{C^{M-*}}` (`a + b = 1`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

/-! ### Natural transformations between duality-preserving functors -/

namespace InvNat

variable {A B : InvCat} {Φ Ψ : A ⟶ B} (α : Φ.F ⟶ Ψ.F)

@[reassoc]
lemma app_map {X Y : A} (f : X ⟶ Y) : α.app X ≫ Ψ.F.map f = Φ.F.map f ≫ α.app Y :=
  (α.naturality f).symm

@[reassoc]
lemma app_star_map {X Y : A} (f : X ⟶ Y) :
    α.app Y ≫ B.inv.star (Ψ.F.map f) = B.inv.star (Φ.F.map f) ≫ α.app X := by
  rw [← Ψ.map_star, ← Φ.map_star]; exact (α.naturality _).symm

@[reassoc]
lemma star_app_map {X Y : A} (f : X ⟶ Y) :
    B.inv.star (α.app X) ≫ Φ.F.map f = Ψ.F.map f ≫ B.inv.star (α.app Y) := by
  have h := congrArg B.inv.star (α.naturality (A.inv.star f))
  rw [B.inv.star_comp, B.inv.star_comp, ← Φ.map_star, ← Ψ.map_star, A.inv.star_star] at h
  exact h

@[reassoc]
lemma star_app_star_map {X Y : A} (f : X ⟶ Y) :
    B.inv.star (α.app Y) ≫ B.inv.star (Φ.F.map f) = B.inv.star (Ψ.F.map f) ≫
      B.inv.star (α.app X) := by
  rw [← B.inv.star_comp, ← B.inv.star_comp, α.naturality]

@[reassoc]
lemma app_XIsoOfEq (C : ChainComplex A ℤ) {a b : ℤ} (h : a = b) :
    α.app (C.X a) ≫ ((Ψ.mapC C).XIsoOfEq h).hom = ((Φ.mapC C).XIsoOfEq h).hom ≫ α.app (C.X b) := by
  subst h; simp

@[reassoc]
lemma star_app_XIsoOfEq (C : ChainComplex A ℤ) {a b : ℤ} (h : a = b) :
    B.inv.star (α.app (C.X a)) ≫ ((Φ.mapC C).XIsoOfEq h).hom =
      ((Ψ.mapC C).XIsoOfEq h).hom ≫ B.inv.star (α.app (C.X b)) := by
  subst h; simp

end InvNat

namespace InvFunctor

variable {A B : InvCat} (Φ : A ⟶ B)

@[reassoc]
lemma XIsoOfEq_map' {C D : ChainComplex A ℤ} (f : C ⟶ D) {a b : ℤ} (h : a = b) :
    ((Φ.mapC C).XIsoOfEq h).hom ≫ Φ.F.map (f.f b) =
      Φ.F.map (f.f a) ≫ ((Φ.mapC D).XIsoOfEq h).hom := by
  subst h; simp

@[reassoc]
lemma XIsoOfEq_star_map' {C D : ChainComplex A ℤ} (f : C ⟶ D) {a b : ℤ} (h : a = b) :
    ((Φ.mapC D).XIsoOfEq h).hom ≫ B.inv.star (Φ.F.map (f.f b)) =
      B.inv.star (Φ.F.map (f.f a)) ≫ ((Φ.mapC C).XIsoOfEq h).hom := by
  subst h; simp

@[reassoc]
lemma XIsoOfEq_map_fam' {C D : ChainComplex A ℤ} (F : ∀ i j, C.X i ⟶ D.X j) {a a' : ℤ}
    (h : a = a') (b : ℤ) :
    ((Φ.mapC C).XIsoOfEq h).hom ≫ Φ.F.map (F a' b) = Φ.F.map (F a b) := by
  subst h; simp

@[reassoc]
lemma map_fam_XIsoOfEq' {C D : ChainComplex A ℤ} (F : ∀ i j, C.X i ⟶ D.X j) (a : ℤ) {b b' : ℤ}
    (h : b = b') :
    Φ.F.map (F a b) ≫ ((Φ.mapC D).XIsoOfEq h).hom = Φ.F.map (F a b') := by
  subst h; simp

@[reassoc]
lemma XIsoOfEq_star_map_fam' {C D : ChainComplex A ℤ} (F : ∀ i j, C.X i ⟶ D.X j) {b b' : ℤ}
    (h : b = b') (a : ℤ) :
    ((Φ.mapC D).XIsoOfEq h).hom ≫ B.inv.star (Φ.F.map (F a b')) =
      B.inv.star (Φ.F.map (F a b)) := by
  subst h; simp

@[reassoc]
lemma star_map_fam_XIsoOfEq' {C D : ChainComplex A ℤ} (F : ∀ i j, C.X i ⟶ D.X j) (b : ℤ)
    {a a' : ℤ} (h : a = a') :
    B.inv.star (Φ.F.map (F a b)) ≫ ((Φ.mapC C).XIsoOfEq h).hom =
      B.inv.star (Φ.F.map (F a' b)) := by
  subst h; simp

lemma map_eqToHom_X' (C : ChainComplex A ℤ) {a b : ℤ} (h : a = b) :
    Φ.F.map (eqToHom (congrArg C.X h)) = ((Φ.mapC C).XIsoOfEq h).hom := by
  subst h; simp

lemma mapC_dual_XIsoOfEq' {M : ℤ} (C : ChainComplex A ℤ) {a b : ℤ} (h : a = b) :
    (Φ.mapC (dualComplex A.inv M C)).XIsoOfEq h =
      (Φ.mapC C).XIsoOfEq (show M - a = M - b by omega) := by
  subst h; rfl

lemma mapC_dual_d' (M : ℤ) (C : ChainComplex A ℤ) (r r' : ℤ) :
    (Φ.mapC (dualComplex A.inv M C)).d r r' =
      r.negOnePow • B.inv.star ((Φ.mapC C).d (M - r') (M - r)) := by
  simp [Functor.map_units_smul, Φ.map_star]

end InvFunctor

/-! ### Half-line data -/

/-- **Half-line data** `(E, V, O, u, w, β)`: `u : E ⟶ V` unitary, `w : E ⟶ V` an isometry and
`β : O ⟶ V` an isometry onto the complement of the image of `w`. -/
structure HalfLineData (A B : InvCat) where
  /-- The edges. -/
  E : A ⟶ B
  /-- The vertices. -/
  V : A ⟶ B
  /-- The boundary point. -/
  O : A ⟶ B
  /-- The unitary edge-vertex incidence. -/
  u : E.F ⟶ V.F
  /-- The isometric edge-vertex incidence. -/
  w : E.F ⟶ V.F
  /-- The boundary vertex. -/
  β : O.F ⟶ V.F
  u_star : ∀ X, u.app X ≫ B.inv.star (u.app X) = 𝟙 _
  star_u : ∀ X, B.inv.star (u.app X) ≫ u.app X = 𝟙 _
  w_star : ∀ X, w.app X ≫ B.inv.star (w.app X) = 𝟙 _
  β_star : ∀ X, β.app X ≫ B.inv.star (β.app X) = 𝟙 _
  w_star_β : ∀ X, w.app X ≫ B.inv.star (β.app X) = 0
  total : ∀ X, B.inv.star (w.app X) ≫ w.app X + B.inv.star (β.app X) ≫ β.app X = 𝟙 _

namespace HalfLineData

variable {A B : InvCat} (H : HalfLineData A B)

attribute [reassoc (attr := simp)] u_star star_u w_star β_star w_star_β

@[reassoc (attr := simp)]
lemma β_star_w (X : A) : H.β.app X ≫ B.inv.star (H.w.app X) = 0 := by
  rw [← B.inv.star_star (H.β.app X), ← B.inv.star_comp, H.w_star_β, B.inv.star_zero]

@[reassoc]
lemma star_β_β' (X : A) : B.inv.star (H.β.app X) ≫ H.β.app X =
    𝟙 _ - B.inv.star (H.w.app X) ≫ H.w.app X := by
  rw [← H.total X]; abel

/-! ### The half-line complex -/

/-- `u - w : EC ⟶ VC`, the differential of the half-line. -/
def g (C : ChainComplex A ℤ) : H.E.mapC C ⟶ H.V.mapC C where
  f i := H.u.app (C.X i) - H.w.app (C.X i)
  comm' i j _ := by
    simp only [Functor.mapHomologicalComplex_obj_d, comp_sub, sub_comp, InvNat.app_map]

@[simp] lemma g_f (C : ChainComplex A ℤ) (i : ℤ) :
    (H.g C).f i = H.u.app (C.X i) - H.w.app (C.X i) := rfl

/-- **The half-line complex** `Cone(u - w : EC ⟶ VC)`. -/
abbrev cx (C : ChainComplex A ℤ) : ChainComplex B ℤ := cone (H.g C)

lemma mapH_comp_g {C D : ChainComplex A ℤ} (f : C ⟶ D) :
    H.E.mapH f ≫ H.g D = H.g C ≫ H.V.mapH f := by
  ext i; simp [sub_comp, comp_sub, InvNat.app_map, -NatTrans.naturality, -NatTrans.naturality_assoc]

/-- A chain map acts diagonally on the half-line complexes. -/
def map {C D : ChainComplex A ℤ} (f : C ⟶ D) : H.cx C ⟶ H.cx D :=
  coneMap (H.E.mapH f) (H.V.mapH f) (H.mapH_comp_g f)

variable {H}

@[reassoc (attr := simp)]
lemma inlX_map {C D : ChainComplex A ℤ} (f : C ⟶ D) (i k : ℤ)
    (hk : (ComplexShape.down ℤ).Rel i k) :
    inlX (H.g C) k i hk ≫ (H.map f).f i = H.E.F.map (f.f k) ≫ inlX (H.g D) k i hk :=
  inlX_coneMap_f _ i k hk

@[reassoc (attr := simp)]
lemma inrX_map {C D : ChainComplex A ℤ} (f : C ⟶ D) (i : ℤ) :
    inrX (H.g C) i ≫ (H.map f).f i = H.V.F.map (f.f i) ≫ inrX (H.g D) i :=
  inrX_coneMap_f _ i

@[reassoc (attr := simp)]
lemma map_fstX {C D : ChainComplex A ℤ} (f : C ⟶ D) (i k : ℤ)
    (hk : (ComplexShape.down ℤ).Rel i k) :
    (H.map f).f i ≫ fstX (H.g D) i k hk = fstX (H.g C) i k hk ≫ H.E.F.map (f.f k) :=
  coneMap_f_fstX _ i k hk

@[reassoc (attr := simp)]
lemma map_sndX {C D : ChainComplex A ℤ} (f : C ⟶ D) (i : ℤ) :
    (H.map f).f i ≫ sndX (H.g D) i = sndX (H.g C) i ≫ H.V.F.map (f.f i) :=
  coneMap_f_sndX _ i

variable (H)

@[reassoc (attr := simp)]
lemma map_comp {C D E : ChainComplex A ℤ} (f : C ⟶ D) (f' : D ⟶ E) :
    H.map (f ≫ f') = H.map f ≫ H.map f' := by
  rw [map, map, map, coneMap_comp]
  exact coneMap_congr _ (Functor.map_comp _ _ _) (Functor.map_comp _ _ _)

@[simp]
lemma map_id (C : ChainComplex A ℤ) : H.map (𝟙 C) = 𝟙 _ := by
  rw [map, coneMap_congr _ ((H.E.F.mapHomologicalComplex _).map_id C)
    ((H.V.F.mapHomologicalComplex _).map_id C)]
  exact coneMap_id _

/-- A homotopy acts diagonally on the half-line complexes. -/
def htpy {C D : ChainComplex A ℤ} {f f' : C ⟶ D} (Hf : Homotopy f f') :
    Homotopy (H.map f) (H.map f') :=
  coneMapHomotopy _ _ (H.E.F.mapHomotopy Hf) (H.V.F.mapHomotopy Hf) fun i k ↦ by
    simp [sub_comp, comp_sub, InvNat.app_map, -NatTrans.naturality, -NatTrans.naturality_assoc]

lemma map_supportedIn {C : ChainComplex A ℤ} {p : C ⟶ C} {lo hi : ℤ}
    (hp : SupportedIn p lo hi) : SupportedIn (H.map p) lo (hi + 1) := fun r hr ↦ by
  apply ext_from_X (H.g C) (r - 1) r (by simp)
  · simp [hp (r - 1) (by omega)]
  · simp [hp r (by omega)]

/-! ### The boundary vertex -/

/-- `β : OC ⟶ VC` as a chain map. -/
def βC (C : ChainComplex A ℤ) : H.O.mapC C ⟶ H.V.mapC C where
  f i := H.β.app (C.X i)
  comm' i j _ := by simp [InvNat.app_map, -NatTrans.naturality, -NatTrans.naturality_assoc]

/-- The inclusion `j_C = inr ∘ β : OC ⟶ H.cx C` of the boundary vertex. -/
def jC (C : ChainComplex A ℤ) : H.O.mapC C ⟶ H.cx C := H.βC C ≫ inr (H.g C)

@[simp]
lemma jC_f (C : ChainComplex A ℤ) (i : ℤ) : (H.jC C).f i = H.β.app (C.X i) ≫ inrX (H.g C) i := by
  simp [jC, βC]

lemma jC_natural {C D : ChainComplex A ℤ} (f : C ⟶ D) :
    H.O.mapH f ≫ H.jC D = H.jC C ≫ H.map f := by
  ext i; simp [InvNat.app_map_assoc, -NatTrans.naturality, -NatTrans.naturality_assoc]

variable {H} in
@[reassoc]
lemma star_fstX_star_map {C D : ChainComplex A ℤ} (f : C ⟶ D) {i k : ℤ}
    (hk : (ComplexShape.down ℤ).Rel i k) :
    B.inv.star (fstX (H.g D) i k hk) ≫ B.inv.star ((H.map f).f i) =
      B.inv.star (H.E.F.map (f.f k)) ≫ B.inv.star (fstX (H.g C) i k hk) := by
  rw [← B.inv.star_comp, map_fstX, B.inv.star_comp]

variable {H} in
@[reassoc]
lemma star_sndX_star_map {C D : ChainComplex A ℤ} (f : C ⟶ D) (i : ℤ) :
    B.inv.star (sndX (H.g D) i) ≫ B.inv.star ((H.map f).f i) =
      B.inv.star (H.V.F.map (f.f i)) ≫ B.inv.star (sndX (H.g C) i) := by
  rw [← B.inv.star_comp, map_sndX, B.inv.star_comp]

end HalfLineData

/-- Normal form for components of maps between half-line complexes and their duals. -/
macro "half_simp_core" : tactic => `(tactic|
  simp (disch := down_rel) only [dualComplex_d, homotopyCofiber_d, comp_add, add_comp, assoc,
    comp_sub, sub_comp, Linear.comp_units_smul, Linear.units_smul_comp, Linear.comp_smul,
    Linear.smul_comp, neg_comp, comp_neg, zero_comp, comp_zero, smul_zero, smul_neg, zero_add,
    add_zero, neg_zero, neg_neg, id_comp, comp_id, sub_self, zero_smul, one_smul, smul_add,
    smul_sub, add_smul, Units.neg_smul, units_smul_units_smul_self, units_smul_rat_smul,
    negOnePow_sub_one', Int.negOnePow_succ, neg_add_rev, sub_neg_eq_add, sub_zero, zero_sub,
    cone.star_fstX_inlX_assoc, cone.star_fstX_inlX, cone.star_fstX_inrX_assoc,
    cone.star_fstX_inrX, cone.star_sndX_inlX_assoc, cone.star_sndX_inlX,
    cone.star_sndX_inrX_assoc, cone.star_sndX_inrX, cone.star_fstX_inlX'_assoc,
    cone.star_fstX_inlX', star_fstX_star_d_assoc, star_fstX_star_d, star_sndX_star_d_assoc,
    star_sndX_star_d, inlX_fstX_assoc, inlX_fstX, inlX_sndX_assoc, inlX_sndX, inrX_fstX_assoc,
    inrX_fstX, inrX_sndX_assoc, inrX_sndX, inlX_fstX'_assoc, inlX_fstX', d_fstX_assoc, d_fstX,
    d_sndX_assoc, d_sndX, inlX_d''_assoc, inlX_d'', inrX_d_assoc, inrX_d,
    StrictInvolution.star_sub, StrictInvolution.star_neg, StrictInvolution.star_add,
    StrictInvolution.star_id, StrictInvolution.star_zero, star_rat_smul,
    StrictInvolution.star_units_smul, StrictInvolution.star_star, StrictInvolution.star_comp,
    Functor.map_neg, Functor.map_add, Functor.map_sub, Functor.map_zero,
    star_d_XIsoOfEq_assoc, star_d_XIsoOfEq,
    XIsoOfEq_comp_star_d_assoc, XIsoOfEq_comp_star_d,
    Iso.inv_hom_id, Iso.hom_inv_id, Iso.inv_hom_id_assoc, Iso.hom_inv_id_assoc,
    InvFunctor.map_star, dualHom_f, comp_f, bidual_hom_f, Functor.map_units_smul,
    star_XIsoOfEq_hom, star_XIsoOfEq_inv,
    XIsoOfEq_inv_eq, XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc, XIsoOfEq_hom_comp_XIsoOfEq_hom,
    XIsoOfEq_rfl, Iso.refl_hom, XIsoOfEq_star_inrX_assoc, XIsoOfEq_star_inrX,
    XIsoOfEq_star_inlX_assoc, XIsoOfEq_star_inlX, star_sndX_XIsoOfEq_assoc, star_sndX_XIsoOfEq,
    star_fstX_XIsoOfEq_assoc, star_fstX_XIsoOfEq,
    HalfLineData.g_f, HalfLineData.jC_f, InvFunctor.mapDualIso_inv_f,
    InvFunctor.mapDualIso_hom_f, Functor.mapHomologicalComplex_obj_d,
    Functor.mapHomologicalComplex_map_f,
    InvNat.app_map_assoc, InvNat.app_map, InvNat.app_star_map_assoc, InvNat.app_star_map,
    InvNat.star_app_map_assoc, InvNat.star_app_map, InvNat.star_app_star_map_assoc,
    InvNat.star_app_star_map, InvNat.app_XIsoOfEq_assoc, InvNat.app_XIsoOfEq,
    InvNat.star_app_XIsoOfEq_assoc, InvNat.star_app_XIsoOfEq,
    HalfLineData.u_star_assoc, HalfLineData.u_star, HalfLineData.star_u_assoc,
    HalfLineData.star_u, HalfLineData.w_star_assoc, HalfLineData.w_star,
    HalfLineData.β_star_assoc, HalfLineData.β_star, HalfLineData.w_star_β_assoc,
    HalfLineData.w_star_β, HalfLineData.β_star_w_assoc, HalfLineData.β_star_w,
    InvFunctor.XIsoOfEq_map'_assoc, InvFunctor.XIsoOfEq_map',
    InvFunctor.XIsoOfEq_star_map'_assoc, InvFunctor.XIsoOfEq_star_map',
    InvFunctor.XIsoOfEq_map_fam'_assoc, InvFunctor.XIsoOfEq_map_fam',
    InvFunctor.map_fam_XIsoOfEq'_assoc, InvFunctor.map_fam_XIsoOfEq',
    InvFunctor.XIsoOfEq_star_map_fam'_assoc, InvFunctor.XIsoOfEq_star_map_fam',
    InvFunctor.star_map_fam_XIsoOfEq'_assoc, InvFunctor.star_map_fam_XIsoOfEq',
    InvFunctor.map_eqToHom_X', InvFunctor.mapC_dual_XIsoOfEq', InvFunctor.mapC_dual_d',
    HalfLineData.inlX_map_assoc, HalfLineData.inlX_map, HalfLineData.inrX_map_assoc,
    HalfLineData.inrX_map, HalfLineData.map_fstX_assoc, HalfLineData.map_fstX,
    HalfLineData.map_sndX_assoc, HalfLineData.map_sndX,
    HalfLineData.star_fstX_star_map_assoc, HalfLineData.star_fstX_star_map,
    HalfLineData.star_sndX_star_map_assoc, HalfLineData.star_sndX_star_map])

/-- `half_simp_core`, then normalize objects and repeat. -/
macro "half_simp" : tactic => `(tactic| (
  (try half_simp_core) <;>
  (try dsimp only [dualComplex_X, Functor.mapHomologicalComplex_obj_X, homotopyCofiber_X]) <;>
  (try half_simp_core) <;>
  (try (dsimp only [dualComplex_X, InvFunctor.mapC, Functor.mapHomologicalComplex_obj_X,
    homotopyCofiber_X]; done))))

namespace HalfLineData

variable {A B : InvCat} (H : HalfLineData A B)

/-! ### The duality of the half-line -/

variable (a b : ℚ)

/-- The coefficient `a u^* + b w^* : V ⟶ E` on dual vertices. -/
abbrev cf' (X : A) : H.V.F.obj X ⟶ H.E.F.obj X :=
  a • B.inv.star (H.u.app X) + b • B.inv.star (H.w.app X)

/-- The coefficient `a w + b u : E ⟶ V` on dual edges. -/
abbrev cf (X : A) : H.E.F.obj X ⟶ H.V.F.obj X := a • H.w.app X + b • H.u.app X

variable (M : ℤ)

/-- The top family `(e', v') ↦ ((a u^* + b w^*) v', (-1)^r (a w + b u) e')` of the relative
duality of the half-line (the analogue of `LineData.θ`). -/
def T (C : ChainComplex A ℤ) (r : ℤ) :
    (H.cx C).X (M + 1 - r) ⟶ (H.cx (dualComplex A.inv M C)).X r :=
  B.inv.star (inrX (H.g C) (M + 1 - r)) ≫
      ((H.V.mapC C).XIsoOfEq (show M + 1 - r = M - (r - 1) by omega)).hom ≫
        H.cf' a b (C.X (M - (r - 1))) ≫ inlX (H.g (dualComplex A.inv M C)) (r - 1) r (by simp) +
    r.negOnePow • (B.inv.star (inlX (H.g C) (M - r) (M + 1 - r) (down_rel_sub M r)) ≫
      H.cf a b (C.X (M - r)) ≫ inrX (H.g (dualComplex A.inv M C)) r)

/-- The boundary term `j_C^* ι j_{C^{M-*}}` of the relative cycle condition. -/
abbrev bdF (C : ChainComplex A ℤ) :
    dualComplex B.inv M (H.cx C) ⟶ H.cx (dualComplex A.inv M C) :=
  dualHom B.inv M (H.jC C) ≫ (H.O.mapDualIso M C).inv ≫ H.jC (dualComplex A.inv M C)

lemma T_comm (hab : a + b = 1) (C : ChainComplex A ℤ) (r r' : ℤ)
    (h : (ComplexShape.down ℤ).Rel r r') :
    H.T a b M C r ≫ (H.cx (dualComplex A.inv M C)).d r r' =
      ((dualComplex B.inv (M + 1) (H.cx C)).d r r' ≫ H.T a b M C r' :
        (H.cx C).X (M + 1 - r) ⟶ _) +
      ((H.cx C).XIsoOfEq (by simp only [ComplexShape.down_Rel] at h; omega :
        M + 1 - r = M - r')).hom ≫ (H.bdF M C).f r' := by
  obtain rfl : r' = r - 1 := by simp only [ComplexShape.down_Rel] at h; omega
  apply cone.ext_star (J := B.inv) (H.g C) _ _ (down_rel_sub M r)
  all_goals apply ext_to_X (H.g (dualComplex A.inv M C)) (r - 1) (r - 1 - 1) (by simp)
  all_goals simp only [T, bdF]
  all_goals half_simp
  simp only [star_β_β', comp_sub, comp_id]
  obtain rfl : b = 1 - a := by linarith
  simp only [sub_smul, one_smul]
  abel

/-- The heterogeneous relative boundary of the half-line duality (`a + b = 1`). -/
def δH (hab : a + b = 1) (C : ChainComplex A ℤ) : Homotopy (H.bdF M C) 0 :=
  homotopyOfTop _ (H.T a b M C) (H.T_comm a b M hab C)

lemma relTopH_δH (hab : a + b = 1) (C : ChainComplex A ℤ) (r : ℤ) :
    relTopH (H.δH a b M hab C) r = H.T a b M C r :=
  relTopH_homotopyOfTop _ _ r

/-- **The duality of the half-line** `Θ : Cone(j_C)^{M+1-*} ⟶ H.cx (C^{M-*})`. -/
def Θ (hab : a + b = 1) (C : ChainComplex A ℤ) :
    dualComplex B.inv (M + 1) (cone (H.jC C)) ⟶ H.cx (dualComplex A.inv M C) :=
  relDualityH (H.δH a b M hab C)

lemma Θ_f (hab : a + b = 1) (C : ChainComplex A ℤ) (r : ℤ) :
    (H.Θ a b M hab C).f r = B.inv.star (inrX (H.jC C) (M + 1 - r)) ≫ H.T a b M C r +
      (r + 1).negOnePow • (B.inv.star (inlX (H.jC C) (M - r) (M + 1 - r) (down_rel_sub M r)) ≫
        H.β.app (C.X (M - r)) ≫ inrX (H.g (dualComplex A.inv M C)) r :
          _ ⟶ (H.cx (dualComplex A.inv M C)).X r) := by
  simp [Θ, relTopH_δH]

@[reassoc]
lemma T_natural {C D : ChainComplex A ℤ} (f : C ⟶ D) (r : ℤ) :
    B.inv.star ((H.map f).f (M + 1 - r)) ≫ H.T a b M C r =
      H.T a b M D r ≫ (H.map (dualHom A.inv M f)).f r := by
  apply cone.ext_star (J := B.inv) (H.g D) _ _ (down_rel_sub M r)
  all_goals apply ext_to_X (H.g (dualComplex A.inv M C)) r (r - 1) (by simp)
  all_goals simp only [T]
  all_goals half_simp

/-- Naturality of `Θ`. -/
lemma Θ_natural (hab : a + b = 1) {C D : ChainComplex A ℤ} (f : C ⟶ D) :
    dualHom B.inv (M + 1) (coneMap (H.O.mapH f) (H.map f) (H.jC_natural f)) ≫
        H.Θ a b M hab C = H.Θ a b M hab D ≫ H.map (dualHom A.inv M f) := by
  ext r
  simp only [comp_f, dualHom_f, Θ_f, star_coneMap_f (H.jC_natural f) _ _ (down_rel_sub M r),
    add_comp, comp_add, assoc, cone.star_fstX_inrX_assoc, cone.star_fstX_inlX_assoc,
    cone.star_sndX_inrX_assoc, cone.star_sndX_inlX_assoc, Linear.comp_units_smul,
    Linear.units_smul_comp, zero_comp, comp_zero, add_zero, zero_add,
    T_natural]
  half_simp

/-! ### `Θ` with coefficients `(1, 0)` is an isomorphism -/

lemma one_add_zero : (1 : ℚ) + 0 = 1 := by norm_num

/-- The inverse of `Θ_{1,0}`: `e ↦ u e` (dual vertex), `v ↦ (-1)^r w^* v` (dual edge)
`+ (-1)^{r+1} β^* v` (cone coordinate). -/
def Θinvf (C : ChainComplex A ℤ) (r : ℤ) :
    (H.cx (dualComplex A.inv M C)).X r ⟶ (cone (H.jC C)).X (M + 1 - r) :=
  fstX (H.g (dualComplex A.inv M C)) r (r - 1) (by simp) ≫ H.u.app (C.X (M - (r - 1))) ≫
      ((H.V.mapC C).XIsoOfEq (show M - (r - 1) = M + 1 - r by omega)).hom ≫
        B.inv.star (sndX (H.g C) (M + 1 - r)) ≫ B.inv.star (sndX (H.jC C) (M + 1 - r)) +
    sndX (H.g (dualComplex A.inv M C)) r ≫
      (r.negOnePow • (B.inv.star (H.w.app (C.X (M - r))) ≫
          B.inv.star (fstX (H.g C) (M + 1 - r) (M - r) (down_rel_sub M r)) ≫
            B.inv.star (sndX (H.jC C) (M + 1 - r))) +
        (r + 1).negOnePow • (B.inv.star (H.β.app (C.X (M - r))) ≫
          B.inv.star (fstX (H.jC C) (M + 1 - r) (M - r) (down_rel_sub M r))))

set_option maxHeartbeats 400000 in
lemma Θ_Θinvf (C : ChainComplex A ℤ) (r : ℤ) :
    (H.Θ 1 0 M one_add_zero C).f r ≫ H.Θinvf M C r = 𝟙 _ := by
  apply cone.ext_star (J := B.inv) (H.jC C) _ _ (down_rel_sub M r)
  · apply ext_to_star (H.jC C) B.inv (down_rel_sub M r)
    · simp only [Θ_f, Θinvf, T]; half_simp
    · apply ext_to_star (H.g C) B.inv (down_rel_sub M r)
      all_goals simp only [Θ_f, Θinvf, T]; half_simp
  · apply cone.ext_star (J := B.inv) (H.g C) _ _ (down_rel_sub M r)
    all_goals apply ext_to_star (H.jC C) B.inv (down_rel_sub M r)
    · simp only [Θ_f, Θinvf, T]; half_simp
    · apply ext_to_star (H.g C) B.inv (down_rel_sub M r)
      all_goals simp only [Θ_f, Θinvf, T]; half_simp
    · simp only [Θ_f, Θinvf, T]; half_simp
    · apply ext_to_star (H.g C) B.inv (down_rel_sub M r)
      · simp only [Θ_f, Θinvf, T]; half_simp
      · simp only [Θ_f, Θinvf, T]; half_simp

lemma Θinvf_Θ (C : ChainComplex A ℤ) (r : ℤ) :
    H.Θinvf M C r ≫ (H.Θ 1 0 M one_add_zero C).f r = 𝟙 _ := by
  apply ext_from_X (H.g (dualComplex A.inv M C)) (r - 1) r (by simp)
  all_goals apply ext_to_X (H.g (dualComplex A.inv M C)) r (r - 1) (by simp)
  all_goals simp only [Θ_f, Θinvf, T]
  all_goals half_simp
  simp only [star_β_β']
  abel

/-- **`Θ_{1,0}` is an isomorphism.** -/
def ΘIso (C : ChainComplex A ℤ) :
    dualComplex B.inv (M + 1) (cone (H.jC C)) ≅ H.cx (dualComplex A.inv M C) :=
  Hom.isoOfComponents (fun r ↦ ⟨(H.Θ 1 0 M one_add_zero C).f r, H.Θinvf M C r,
    H.Θ_Θinvf M C r, H.Θinvf_Θ M C r⟩) (fun r r' _ ↦ (H.Θ 1 0 M one_add_zero C).comm r r')

@[simp]
lemma ΘIso_hom (C : ChainComplex A ℤ) : (H.ΘIso M C).hom = H.Θ 1 0 M one_add_zero C := by
  ext; rfl

/-! ### `Θ_{a,b} ≃ Θ_{1,0}` -/

/-- The difference `T_{a,b} - T_{1,0}` is null-homotopic via `(e', v') ↦ ((-1)^r b e', 0)`. -/
def TdiffHtpy (hab : a + b = 1) (C : ChainComplex A ℤ) :
    Homotopy (relTopDiffH (H.δH a b M hab C) (H.δH 1 0 M one_add_zero C)) 0 where
  hom r r' := if hr : (ComplexShape.down ℤ).Rel r' r then
      b • r.negOnePow • (B.inv.star (inlX (H.g C) (M - r) (M + 1 - r) (down_rel_sub M r)) ≫
        inlX (H.g (dualComplex A.inv M C)) r r' hr)
    else 0
  zero r r' hr := dite_eq_right hr
  comm r := by
    have h₀ : (ComplexShape.down ℤ).Rel r (r - 1) := by simp
    have h₃ : (ComplexShape.down ℤ).Rel (r + 1) r := by simp
    rw [dNext_eq _ h₀, prevD_eq _ h₃, dite_eq_left h₀, dite_eq_left h₃]
    simp only [relTopDiffH_f, relTopH_δH, zero_f, add_zero]
    obtain rfl : a = 1 - b := by linarith
    apply cone.ext_star (J := B.inv) (H.g C) _ _ (down_rel_sub M r)
    all_goals apply ext_to_X (H.g (dualComplex A.inv M C)) r (r - 1) h₀
    all_goals simp only [T]
    all_goals half_simp
    all_goals (try simp only [sub_smul, one_smul])
    all_goals abel

/-- **`Θ_{a,b} ≃ Θ_{1,0}`** (for `a + b = 1`). -/
def ΘHtpy (hab : a + b = 1) (C : ChainComplex A ℤ) :
    Homotopy (H.Θ a b M hab C) (H.Θ 1 0 M one_add_zero C) :=
  relDualityHHomotopy _ _ (H.TdiffHtpy a b M hab C)

end HalfLineData

end

end HSFormal.LTheory

end

end _Consolidated_008

-- Source: HSFormal.LTheory.Model.HalfLinePair
section _Consolidated_009

@[expose] public section

/-!
# The half-line Poincaré pair (half-line splitting, part 3)

For half-line data `H` (`Model/HalfLineData.lean`) and an `N`-dimensional Poincaré complex
`Q = (C, p, φ)` over `A`, `H.pair Q : PairOn (Q.map H.O)` is the `(N+1)`-dimensional Poincaré pair
`(j : OC ⟶ H.cx C, (δφ, φ_O))` with

* `j = j_C ∘ H(p)` (the boundary vertex), `p_D = H(p)`;
* `δφ` with top components `T_{1/2,1/2} ≫ H(φ)` (`δφ = δH ≫ H(φ)`), strictly symmetric by the
  transposition law `T_transpose` (`T_{a,b}^t = T_{b,a}`), naturality and `Tφ = φ`;
* Poincaré duality: `Ψ = c^* (Θ_{1/2,1/2} ≫ H(φ))` (`relDuality_pair`) for the strict Kar
  isomorphism `c = (p, H(p)) : Cone(j_C) ⟶ Cone(j)`, and `Θ_{1/2,1/2} ≃ Θ_{1,0}` is an isomorphism
  (`ΘIso`), natural in `C`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

/-! ### Symmetric relative boundaries from their top components -/

section SymmTop

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}
  {B D : ChainComplex V ℤ} {j : B ⟶ D} {φ : dualComplex J N B ⟶ B}

lemma homotopy_hom_XIsoOfEq_right {K L : ChainComplex V ℤ} {f g : K ⟶ L} (H : Homotopy f g)
    (a : ℤ) {b b' : ℤ} (h : b = b') : H.hom a b ≫ (L.XIsoOfEq h).hom = H.hom a b' := by
  subst h; simp

/-- A relative boundary whose top components are `(N+1)`-transpose-invariant is symmetric. -/
lemma isSymmHomotopy_of_relTop (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0)
    (h : ∀ r, J.star (relTop H (N + 1 - r)) ≫ (bidual J (N + 1) D).hom.f r = relTop H r) :
    IsSymmHomotopy J N H := by
  rw [IsSymmHomotopy, transposeHomotopy_hom]
  funext r r'
  by_cases hr : (ComplexShape.down ℤ).Rel r' r
  · obtain rfl : r' = r + 1 := by simp only [ComplexShape.down_Rel] at hr; omega
    have h₁ := h (r + 1)
    rw [relTop_eq H r (r + 1) rfl, relTop_eq H (N - (r + 1)) (N + 1 - (r + 1)) (by omega),
      ← homotopy_hom_XIsoOfEq_right H (N - (r + 1)) (show N - r = N + 1 - (r + 1) by omega)] at h₁
    simp only [J.star_comp, star_XIsoOfEq_hom, bidual_hom_f, assoc] at h₁
    rw [transposeHomFamily, bidual_hom_f]
    rw [← cancel_epi (D.XIsoOfEq (show N + 1 - (r + 1) = N - r by omega)).hom, ← h₁]
    simp only [Linear.comp_units_smul, smul_smul, XIsoOfEq_inv_eq,
      ← Int.negOnePow_add]
    congr 1
    · exact negOnePow_eq_of_eq 0 (by ring)
    · simp [XIsoOfEq]
  · rw [transposeHomFamily, H.zero r r' hr, H.zero (N - r') (N - r)
      (by simp only [ComplexShape.down_Rel] at hr ⊢; omega)]
    simp

end SymmTop

namespace HalfLineData

variable {A B : InvCat} (H : HalfLineData A B) (a b : ℚ) (M : ℤ)

/-- **The transposition law of `T`**: `T_{a,b}^t = T_{b,a}` (the analogue of
`LineData.θ_transpose`). -/
lemma T_transpose (C : ChainComplex A ℤ) (r : ℤ) :
    B.inv.star (H.T a b M C (M + 1 - r)) ≫ (bidual B.inv (M + 1) (H.cx C)).hom.f r =
      H.T b a M (dualComplex A.inv M C) r ≫ (H.map (bidual A.inv M C).hom).f r := by
  apply cone.ext_star (J := B.inv) (H.g (dualComplex A.inv M C)) _ _ (down_rel_sub M r)
  all_goals apply ext_to_X (H.g C) r (r - 1) (by simp)
  all_goals simp only [T, bidual_hom_f, B.inv.star_add, B.inv.star_comp,
    B.inv.star_units_smul, B.inv.star_star, star_rat_smul, Linear.units_smul_comp,
    Linear.comp_units_smul, assoc, add_comp, Linear.smul_comp]
  all_goals simp (disch := down_rel) only [inrX_eqToHom'_assoc, inlX_eqToHom'_assoc,
    InvFunctor.mapC_dual_XIsoOfEq']
  all_goals half_simp
  · rw [show (r * (M + 1 - r)).negOnePow = r.negOnePow * (r * (M - r)).negOnePow by
      rw [← Int.negOnePow_add]; congr 1; ring]
    simp only [mul_smul]
    abel
  · have e : (r * (M + 1 - r)).negOnePow * (M + 1 - r).negOnePow =
        ((r - 1) * (M - (r - 1))).negOnePow := by
      rw [← Int.negOnePow_add]; exact negOnePow_eq_of_eq (M + 1 - r) (by ring)
    simp only [smul_smul, e]
    abel

/-- Naturality of the homotopy `δH`. -/
lemma δH_hom_natural (hab : a + b = 1) {C D : ChainComplex A ℤ} (f : C ⟶ D) (r r' : ℤ) :
    (dualHom B.inv M (H.map f)).f r ≫ (H.δH a b M hab C).hom r r' =
      (H.δH a b M hab D).hom r r' ≫ (H.map (dualHom A.inv M f)).f r' := by
  simp only [δH, homotopyOfTop, dualHom_f]
  split_ifs with h
  · rw [star_f_XIsoOfEq_assoc, T_natural, assoc]
  · simp

/-- `H(f)` is a Kar equivalence if `f` is. -/
lemma isKarEquiv_map {C D : ChainComplex A ℤ} {e : C ⟶ C} {e' : D ⟶ D} {f : C ⟶ D}
    (h : IsKarEquiv e e' f) : IsKarEquiv (H.map e) (H.map e') (H.map f) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  exact ⟨H.map g, by rw [← map_comp, ← map_comp, hg],
    ⟨homotopyCongr (H.htpy H₁) (map_comp _ _ _) rfl⟩,
    ⟨homotopyCongr (H.htpy H₂) (map_comp _ _ _) rfl⟩⟩

/-! ### The half-line pair -/

variable {N : ℤ} (Q : SymPoincare A.inv N)

lemma half_add_half : (1 / 2 : ℚ) + 1 / 2 = 1 := by norm_num

/-- The relative structure on the honest boundary vertex `j_C`. -/
def δφ₀ : Homotopy (dualHom B.inv N (H.jC Q.C) ≫ (Q.map H.O).φ ≫ H.jC Q.C) 0 :=
  homotopyCongr ((H.δH (1 / 2) (1 / 2) N half_add_half Q.C).compRight (H.map Q.φ))
    (by
      rw [bdF, assoc, assoc, ← H.jC_natural Q.φ, SymPoincare.map_φ, InvFunctor.mapDual_eq,
        assoc])
    (by simp)

/-- The boundary inclusion of the pair, `j = j_C ∘ H(p)`. -/
abbrev jP : (Q.map H.O).C ⟶ H.cx Q.C := H.jC Q.C ≫ H.map Q.p

lemma jC_map_p : H.jC Q.C ≫ H.map Q.p = H.O.mapH Q.p ≫ H.jC Q.C := (H.jC_natural Q.p).symm

lemma conj_jP : dualHom B.inv N (H.jP Q) ≫ (Q.map H.O).φ ≫ H.jP Q =
    dualHom B.inv N (H.jC Q.C) ≫ (Q.map H.O).φ ≫ H.jC Q.C := by
  rw [jP, jC_map_p, dualHom_comp, assoc, ← assoc (Q.map H.O).φ]
  have := (Q.map H.O).φ_kar
  rw [← assoc (dualHom B.inv N (H.O.mapH Q.p)), ← assoc (dualHom B.inv N (H.O.mapH Q.p)),
    assoc (dualHom B.inv N (H.O.mapH Q.p)), this]

/-- **The relative structure of the half-line pair**, `δφ = δH ≫ H(φ)`. -/
def δφ : Homotopy (dualHom B.inv N (H.jP Q) ≫ (Q.map H.O).φ ≫ H.jP Q) 0 :=
  homotopyCongr (H.δφ₀ Q) (H.conj_jP Q).symm rfl

lemma δφ_hom (r r' : ℤ) :
    (H.δφ Q).hom r r' = (H.δH (1 / 2) (1 / 2) N half_add_half Q.C).hom r r' ≫
        (H.map Q.φ).f r' := rfl

lemma relTop_δφ (r : ℤ) :
    relTop (H.δφ Q) r = H.T (1 / 2) (1 / 2) N Q.C r ≫ (H.map Q.φ).f r := by
  rw [← relTopH_δH H (1 / 2) (1 / 2) N half_add_half Q.C r]
  simp only [relTop, relTopH, δφ_hom, assoc]

lemma δφ_kar (r r' : ℤ) : (dualHom B.inv N (H.map Q.p)).f r ≫ (H.δφ Q).hom r r' ≫
    (H.map Q.p).f r' = (H.δφ Q).hom r r' := by
  rw [δφ_hom]
  simp only [assoc]
  rw [reassoc_of% (H.δH_hom_natural (1 / 2) (1 / 2) N half_add_half Q.p r r'), ← comp_f,
    ← comp_f, ← map_comp, ← map_comp, Q.φ_kar]

lemma δφ_symm : IsSymmHomotopy B.inv N (H.δφ Q) := by
  refine isSymmHomotopy_of_relTop _ fun r ↦ ?_
  rw [relTop_δφ, relTop_δφ, B.inv.star_comp, assoc, T_transpose, ← assoc, T_natural, assoc,
    ← comp_f, ← map_comp, ← transposeHom, Q.transposeHom_φ]

/-! ### Poincaré duality of the half-line pair -/

lemma Op_jP : H.O.mapH Q.p ≫ H.jP Q = H.jC Q.C ≫ H.map Q.p := by
  rw [jP, ← assoc, ← jC_map_p, assoc, ← map_comp, Q.p_idem]

lemma Op_jC : H.O.mapH Q.p ≫ H.jC Q.C = H.jP Q ≫ H.map Q.p := by
  rw [jP, assoc, ← map_comp, Q.p_idem, jC_map_p]

/-- The idempotent `(p, H(p))` of `Cone(j_C)`. -/
abbrev coneIdemC : cone (H.jC Q.C) ⟶ cone (H.jC Q.C) :=
  coneMap (H.O.mapH Q.p) (H.map Q.p) (H.jC_natural Q.p)

/-- The idempotent `(p, H(p))` of `Cone(j)` (the Kar idempotent of the pair's cone). -/
abbrev coneIdemP : cone (H.jP Q) ⟶ cone (H.jP Q) :=
  coneMap (H.O.mapH Q.p) (H.map Q.p) (comm_of_kar (Q.map H.O).p_idem
    (by rw [← map_comp, Q.p_idem]) (by rw [← assoc, Op_jP, assoc, ← map_comp, Q.p_idem]))

lemma Op_idem : H.O.mapH Q.p ≫ H.O.mapH Q.p = H.O.mapH Q.p := by
  rw [← Functor.map_comp, Q.p_idem]

lemma mapp_idem : H.map Q.p ≫ H.map Q.p = H.map Q.p := by rw [← map_comp, Q.p_idem]

lemma coneIdemC_idem : H.coneIdemC Q ≫ H.coneIdemC Q = H.coneIdemC Q :=
  coneMap_idem _ (H.Op_idem Q) (H.mapp_idem Q)

lemma coneIdemP_idem : H.coneIdemP Q ≫ H.coneIdemP Q = H.coneIdemP Q :=
  coneMap_idem _ (H.Op_idem Q) (H.mapp_idem Q)

/-- The strict Kar isomorphism `Cone(j_C) ⟶ Cone(j)`. -/
abbrev coneCP : cone (H.jC Q.C) ⟶ cone (H.jP Q) := coneMap (H.O.mapH Q.p) (H.map Q.p) (H.Op_jP Q)

/-- Its inverse `Cone(j) ⟶ Cone(j_C)`. -/
abbrev conePC : cone (H.jP Q) ⟶ cone (H.jC Q.C) := coneMap (H.O.mapH Q.p) (H.map Q.p) (H.Op_jC Q)

lemma isKarEquiv_coneCP : IsKarEquiv (H.coneIdemC Q) (H.coneIdemP Q) (H.coneCP Q) := by
  refine ⟨H.conePC Q, ?_, ⟨Homotopy.ofEq ?_⟩, ⟨Homotopy.ofEq ?_⟩⟩
  · simp only [coneMap_comp, H.Op_idem, H.mapp_idem]
  · simp only [coneMap_comp, H.Op_idem, H.mapp_idem]
  · simp only [coneMap_comp, H.Op_idem, H.mapp_idem]

/-- **The relative duality map of the half-line pair**: `Ψ = c^* (Θ_{1/2,1/2} ≫ H(φ))`. -/
lemma relDuality_pair : relDuality (H.δφ Q) = dualHom B.inv (N + 1) (H.coneCP Q) ≫
    H.Θ (1 / 2) (1 / 2) N half_add_half Q.C ≫ H.map Q.φ := by
  refine relDuality_eq_relDualityH (H.δH (1 / 2) (1 / 2) N half_add_half Q.C) (H.δφ Q)
    (H.O.mapH Q.p) (H.map Q.p) (H.Op_jP Q) (H.map Q.φ) (fun r ↦ ?_) (fun r ↦ ?_)
  · rw [relTopH_δH, relTop_δφ, T_natural_assoc, ← comp_f, ← map_comp,
      SymPoincare.dualHom_p_comp_φ]
  · have h₁ : A.inv.star (Q.p.f (N - r)) ≫ Q.φ.f r = Q.φ.f r := by
      rw [← dualHom_f, ← comp_f, Q.dualHom_p_comp_φ]
    have h₂ : Q.φ.f r ≫ Q.p.f r = Q.φ.f r := by rw [← comp_f, Q.φ_comp_p]
    simp only [InvFunctor.mapDualIso_inv_f, jC_f, assoc, inrX_map,
      Functor.mapHomologicalComplex_map_f, InvFunctor.mapDual_f, comp_f]
    erw [id_comp]
    rw [← InvNat.app_star_map_assoc, ← H.V.map_star, ← Functor.map_comp_assoc, h₁,
      ← InvNat.app_map_assoc, ← Functor.map_comp_assoc, h₂]

lemma isKarEquiv_Θ1 : IsKarEquiv (dualHom B.inv (N + 1) (H.coneIdemC Q))
    (H.map (dualHom A.inv N Q.p)) (H.Θ 1 0 N one_add_zero Q.C) := by
  have hn := H.Θ_natural 1 0 N one_add_zero Q.p
  have hinv : (H.ΘIso N Q.C).inv ≫ dualHom B.inv (N + 1) (H.coneIdemC Q) =
      H.map (dualHom A.inv N Q.p) ≫ (H.ΘIso N Q.C).inv := by
    rw [Iso.inv_comp_eq, ← assoc, Iso.eq_comp_inv, ΘIso_hom]
    exact hn
  have hp : H.map (dualHom A.inv N Q.p) ≫ H.map (dualHom A.inv N Q.p) =
      H.map (dualHom A.inv N Q.p) := by rw [← map_comp, ← dualHom_comp, Q.p_idem]
  refine ⟨H.map (dualHom A.inv N Q.p) ≫ (H.ΘIso N Q.C).inv, ?_, ⟨Homotopy.ofEq ?_⟩,
    ⟨Homotopy.ofEq ?_⟩⟩
  · rw [assoc, hinv, reassoc_of% hp, reassoc_of% hp]
  · rw [assoc, ← ΘIso_hom, Iso.inv_hom_id, comp_id]
  · rw [← assoc, ← hn, assoc, ← ΘIso_hom, Iso.hom_inv_id, comp_id]

lemma isKarEquiv_Θs : IsKarEquiv (dualHom B.inv (N + 1) (H.coneIdemC Q))
    (H.map (dualHom A.inv N Q.p)) (H.Θ (1 / 2) (1 / 2) N half_add_half Q.C) :=
  (H.isKarEquiv_Θ1 Q).of_homotopy (H.ΘHtpy (1 / 2) (1 / 2) N half_add_half Q.C).symm

lemma poincare_pair :
    IsKarEquiv (dualHom B.inv (N + 1) (H.coneIdemP Q)) (H.map Q.p) (relDuality (H.δφ Q)) := by
  have hp' : H.map (dualHom A.inv N Q.p) ≫ H.map (dualHom A.inv N Q.p) =
      H.map (dualHom A.inv N Q.p) := by rw [← map_comp, ← dualHom_comp, Q.p_idem]
  rw [relDuality_pair]
  exact (H.isKarEquiv_coneCP Q).dualHom.comp ((H.isKarEquiv_Θs Q).comp
    (H.isKarEquiv_map Q.poincare) (dualHom_idem (H.coneIdemC_idem Q)) hp' (H.mapp_idem Q))
    (dualHom_idem (H.coneIdemP_idem Q)) (dualHom_idem (H.coneIdemC_idem Q)) (H.mapp_idem Q)

/-- **The half-line Poincaré pair** of `Q`, with boundary `Q` placed at the boundary point. -/
def pair : PairOn (Q.map H.O) where
  D := H.cx Q.C
  pD := H.map Q.p
  pD_idem := H.mapp_idem Q
  support := by simpa using H.map_supportedIn Q.support
  j := H.jP Q
  j_kar := by
    change H.O.mapH Q.p ≫ H.jP Q ≫ H.map Q.p = H.jP Q
    rw [← assoc, Op_jP, assoc, ← map_comp, Q.p_idem]
  δφ := H.δφ Q
  δφ_kar := H.δφ_kar Q
  symm := H.δφ_symm Q
  poincare := H.poincare_pair Q

@[simp] lemma pair_D : (H.pair Q).D = H.cx Q.C := rfl
@[simp] lemma pair_pD : (H.pair Q).pD = H.map Q.p := rfl
@[simp] lemma pair_j : (H.pair Q).j = H.jC Q.C ≫ H.map Q.p := rfl
lemma pair_δφ_hom (r r' : ℤ) : (H.pair Q).δφ.hom r r' =
    (H.δH (1 / 2) (1 / 2) N half_add_half Q.C).hom r r' ≫ (H.map Q.φ).f r' := rfl

end HalfLineData

end

end HSFormal.LTheory

end

end _Consolidated_009

-- Source: HSFormal.LTheory.Model.HalfLineCZ
section _Consolidated_010

@[expose] public section

/-!
# The two half-lines of `C_ℤ(A)` (half-line splitting, part 4)

Write `Δ = (CZ.lineData A).Δ` (the constant functor) and `s` for the shift.  The constant object
`ΔX` restricted to the positions `p` is the `E`-part of the self-dual diagonal cut
`CZ.cut (ΔX) p`; `CZ.halfF A p : A ⟶ A.cz` is the resulting duality-preserving functor.
Natural transformations between them are compressions `ι_E M π_E` of natural constant matrices
`M` (`CZ.cutNat`: the identity or the shift).

* `CZ.negLine A`: the half-line data of `(-∞, 0]`: edges `[v, v+1]` at `v ≤ -1`, vertices at
  `v ≤ 0`, `u` the shift (unitary: `(-∞, -1] ≅ (-∞, 0]`), `w` the inclusion, `β` the vertex `0`.
* `CZ.posLine A`: the half-line data of `[0, ∞)`: edges `[v, v+1]` and vertices at `v ≥ 0`,
  `u = 1`, `w` the shift (an isometry missing the vertex `0`), `β` the vertex `0`.

All identities reduce (`cut_ext`) to identities of diagonal and shift matrices on constant
objects, checked entrywise.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

attribute [local implicit_reducible] CZ.lineData

namespace CZ

variable (A : InvCat)

/-- The constant functor `Δ = (lineData A).Δ`. -/
abbrev Δc : A ⟶ A.cz := (lineData A).Δ

/-! ### Matrices on constant objects -/

section Mat

variable {A}

/-- The shift `s` of the constant object. -/
abbrev sh (X : A) : (Δc A).F.obj X ⟶ (Δc A).F.obj X := (lineData A).s.iso.hom.app X

/-- The inverse shift `s⁻¹`. -/
abbrev shi (X : A) : (Δc A).F.obj X ⟶ (Δc A).F.obj X := (lineData A).s.iso.inv.app X

/-- The cut idempotent `χ_p` of a constant object. -/
abbrev χ (X : A) (p : ℤ → Prop) [DecidablePred p] : (Δc A).F.obj X ⟶ (Δc A).F.obj X :=
  (cut ((Δc A).F.obj X) p).idem

lemma χ_eq (X : A) (p : ℤ → Prop) [DecidablePred p] :
    χ X p = diag (X := constObj A X) (Y := constObj A X) fun v ↦ if p v then 𝟙 X else 0 :=
  cut_idem _ p

lemma diag_shift_diag_apply (X : A) (d e : ℤ → (X ⟶ X)) (k w v : ℤ) :
    (diag (X := constObj A X) (Y := constObj A X) d ≫ constShift k X ≫
      diag (X := constObj A X) (Y := constObj A X) e).1 w v =
        if w = v + k then d v ≫ e w else 0 := by
  rw [diag_comp_apply, comp_diag_apply, shift_apply]
  split_ifs <;> simp

lemma diag_shift_apply (X : A) (d : ℤ → (X ⟶ X)) (k w v : ℤ) :
    (diag (X := constObj A X) (Y := constObj A X) d ≫ constShift k X).1 w v =
        if w = v + k then d v else 0 := by
  rw [diag_comp_apply, shift_apply]
  split_ifs <;> simp

/-- `χ_p s_k χ_q = χ_p s_k` if the shift by `k` maps `p` into `q`. -/
lemma idem_constShift_idem (X : A) (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    (k : ℤ) (h : ∀ v, p v → q (v + k)) :
    χ X p ≫ constShift k X ≫ χ X q = χ X p ≫ constShift k X := by
  ext w v
  rw [χ_eq, χ_eq, diag_shift_diag_apply, diag_shift_apply]
  split_ifs with h₁ h₂ h₃ <;> first | rfl | (subst h₁; exact absurd (h v h₂) h₃) | simp

/-- `χ_p s_k χ_q = 0` if the shift by `k` maps `p` off `q`. -/
lemma idem_constShift_idem_eq_zero (X : A) (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    (k : ℤ) (h : ∀ v, p v → ¬ q (v + k)) :
    χ X p ≫ constShift k X ≫ χ X q = 0 := by
  ext w v
  rw [χ_eq, χ_eq, diag_shift_diag_apply]
  split_ifs with h₁ h₂ h₃ <;> first | rfl | (subst h₁; exact absurd h₃ (h v h₂)) | simp

@[reassoc]
lemma idem_sh_idem (X : A) (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    (h : ∀ v, p v → q (v + 1)) : χ X p ≫ sh X ≫ χ X q = χ X p ≫ sh X :=
  idem_constShift_idem X p q 1 h

@[reassoc]
lemma idem_shi_idem (X : A) (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    (h : ∀ v, p v → q (v + -1)) : χ X p ≫ shi X ≫ χ X q = χ X p ≫ shi X :=
  idem_constShift_idem X p q (-1) h

@[reassoc]
lemma idem_sh_idem_eq_zero (X : A) (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    (h : ∀ v, p v → ¬ q (v + 1)) : χ X p ≫ sh X ≫ χ X q = 0 :=
  idem_constShift_idem_eq_zero X p q 1 h

lemma idem_shi_idem_eq_zero (X : A) (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    (h : ∀ v, p v → ¬ q (v + -1)) : χ X p ≫ shi X ≫ χ X q = 0 :=
  idem_constShift_idem_eq_zero X p q (-1) h

lemma shift_diag_apply (X : A) (e : ℤ → (X ⟶ X)) (k w v : ℤ) :
    (constShift k X ≫ diag (X := constObj A X) (Y := constObj A X) e).1 w v =
        if w = v + k then e w else 0 := by
  rw [comp_diag_apply, shift_apply]
  split_ifs <;> simp

/-- The shift moves cut idempotents. -/
lemma constShift_idem (X : A) (q : ℤ → Prop) [DecidablePred q] (k : ℤ) :
    (constShift k X : (Δc A).F.obj X ⟶ (Δc A).F.obj X) ≫ χ X q =
      χ X (fun v ↦ q (v + k)) ≫ constShift k X := by
  ext w v
  rw [χ_eq, χ_eq, diag_shift_apply, shift_diag_apply]
  split_ifs with h₁ h₂ h₃ h₃ <;>
    first
    | rfl
    | (subst h₁; exact absurd h₃ h₂)
    | (subst h₁; exact absurd h₂ h₃)

@[reassoc]
lemma shi_idem (X : A) (q : ℤ → Prop) [DecidablePred q] :
    shi X ≫ χ X q = χ X (fun v ↦ q (v + -1)) ≫ shi X :=
  constShift_idem X q (-1)

lemma idem_eq_zero (X : A) (p : ℤ → Prop) [DecidablePred p] (h : ∀ v, ¬ p v) : χ X p = 0 := by
  rw [χ_eq]
  exact (diag_ext fun v ↦ by simp [h v]).trans diag_zero

/-- Products of cut idempotents. -/
@[reassoc]
lemma idem_idem (X : A) (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    (r : ℤ → Prop) [DecidablePred r] (h : ∀ v, (p v ∧ q v) ↔ r v) :
    χ X p ≫ χ X q = χ X r := by
  rw [χ_eq, χ_eq, χ_eq, diag_comp_diag]
  refine diag_ext fun v ↦ ?_
  by_cases hp : p v <;> by_cases hq : q v <;> simp [hp, hq, ← h v]

/-- Sums of cut idempotents. -/
lemma idem_add_idem (X : A) (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    (r : ℤ → Prop) [DecidablePred r] (h : ∀ v, (p v ∨ q v) ↔ r v) (h' : ∀ v, ¬ (p v ∧ q v)) :
    χ X p + χ X q = χ X r := by
  rw [χ_eq, χ_eq, χ_eq, ← diag_add]
  refine diag_ext fun v ↦ ?_
  by_cases hp : p v <;> by_cases hq : q v
  · exact absurd ⟨hp, hq⟩ (h' v)
  all_goals simp [hp, hq, ← h v]

lemma idem_eq_id (X : A) (p : ℤ → Prop) [DecidablePred p] (h : ∀ v, p v) : χ X p = 𝟙 _ := by
  rw [χ_eq]
  exact (diag_ext fun v ↦ by simp [h v]).trans (diag_id _)

/-- Constant maps commute with cut idempotents. -/
@[reassoc]
lemma idem_Δmap {X Y : A} (f : X ⟶ Y) (p : ℤ → Prop) [DecidablePred p] :
    χ X p ≫ (Δc A).F.map f = (Δc A).F.map f ≫ χ Y p := by
  rw [χ_eq, χ_eq]
  change diag _ ≫ diag _ = diag _ ≫ diag _
  rw [diag_comp_diag, diag_comp_diag]
  exact diag_ext fun v ↦ by
    split_ifs
    · erw [comp_id, id_comp]
    · rw [comp_zero, zero_comp]

@[reassoc]
lemma ιE_idem {X : A.cz} (p : ℤ → Prop) [DecidablePred p] :
    (cut X p).ιE ≫ (cut X p).idem = (cut X p).ιE := by
  rw [Splitting.idem, ← assoc, (cut X p).ιE_πE, id_comp]

@[reassoc]
lemma idem_πE {X : A.cz} (p : ℤ → Prop) [DecidablePred p] :
    (cut X p).idem ≫ (cut X p).πE = (cut X p).πE := by
  rw [Splitting.idem, assoc, (cut X p).ιE_πE, comp_id]

@[reassoc]
lemma πE_ιE {X : A.cz} (p : ℤ → Prop) [DecidablePred p] :
    (cut X p).πE ≫ (cut X p).ιE = (cut X p).idem := by rw [Splitting.idem]

@[reassoc]
lemma idem_idem_self {X : A.cz} (p : ℤ → Prop) [DecidablePred p] :
    (cut X p).idem ≫ (cut X p).idem = (cut X p).idem := by
  rw [Splitting.idem, assoc, reassoc_of% (cut X p).ιE_πE]

/-- Maps between cut objects are determined by their extensions `π_E F ι_E`. -/
lemma cut_ext {X Y : A.cz} (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    {F G : (cut X p).E ⟶ (cut Y q).E}
    (h : (cut X p).πE ≫ F ≫ (cut Y q).ιE = (cut X p).πE ≫ G ≫ (cut Y q).ιE) : F = G := by
  have e (K : (cut X p).E ⟶ (cut Y q).E) :
      K = (cut X p).ιE ≫ ((cut X p).πE ≫ K ≫ (cut Y q).ιE) ≫ (cut Y q).πE := by
    have h₁ := (cut X p).ιE_πE
    have h₂ := (cut Y q).ιE_πE
    simp only [assoc, reassoc_of% h₁, h₂, comp_id]
  rw [e F, e G, h]

end Mat

/-! ### Half-constant functors -/

section HalfF

variable (p : ℤ → Prop) [DecidablePred p]

/-- The constant object `X` restricted to the positions `p`. -/
abbrev halfObj (X : A) : A.cz := (cut ((Δc A).F.obj X) p).E

/-- `f` restricted to the positions `p`. -/
def halfMap {X Y : A} (f : X ⟶ Y) : halfObj A p X ⟶ halfObj A p Y :=
  (cut ((Δc A).F.obj X) p).ιE ≫ (Δc A).F.map f ≫ (cut ((Δc A).F.obj Y) p).πE

lemma halfMap_id (X : A) : halfMap A p (𝟙 X) = 𝟙 _ := by
  rw [halfMap, CategoryTheory.Functor.map_id, id_comp, (cut _ p).ιE_πE]

lemma halfMap_comp {X Y Z : A} (f : X ⟶ Y) (g : Y ⟶ Z) :
    halfMap A p (f ≫ g) = halfMap A p f ≫ halfMap A p g := by
  simp only [halfMap, CategoryTheory.Functor.map_comp, assoc]
  rw [πE_ιE_assoc, idem_Δmap_assoc, idem_πE]

lemma halfMap_add {X Y : A} (f g : X ⟶ Y) : halfMap A p (f + g) = halfMap A p f
    + halfMap A p g := by
  simp [halfMap, CategoryTheory.Functor.map_add, add_comp, comp_add]

lemma halfMap_star {X Y : A} (f : X ⟶ Y) :
    halfMap A p (A.inv.star f) = A.cz.inv.star (halfMap A p f) := by
  rw [halfMap, halfMap, A.cz.inv.star_comp, A.cz.inv.star_comp, star_cut_ιE, star_cut_πE,
    (Δc A).map_star, assoc]

/-- **The half-constant functor** `X ↦ (X)_{v ∈ p}`. -/
@[implicit_reducible]
def halfF : A ⟶ A.cz where
  F :=
    { obj := halfObj A p
      map := halfMap A p
      map_id := halfMap_id A p
      map_comp := halfMap_comp A p }
  additive := ⟨fun {_ _ f g} ↦ halfMap_add A p f g⟩
  map_star := halfMap_star A p

@[simp] lemma halfF_obj (X : A) : (halfF A p).F.obj X = halfObj A p X := rfl

lemma halfF_map {X Y : A} (f : X ⟶ Y) : (halfF A p).F.map f = halfMap A p f := rfl

/-- The inclusion `κ : (X)_{v ∈ p} ⟶ ΔX`, natural. -/
def κ : (halfF A p).F ⟶ (Δc A).F where
  app X := (cut ((Δc A).F.obj X) p).ιE
  naturality {X Y} f := by
    change halfMap A p f ≫ _ = _
    rw [halfMap, assoc, assoc, πE_ιE, ← idem_Δmap, ιE_idem_assoc]

@[simp] lemma κ_app (X : A) : (κ A p).app X = (cut ((Δc A).F.obj X) p).ιE := rfl

variable (q : ℤ → Prop) [DecidablePred q]

/-- The compression `ι_E M π_E : (X)_p ⟶ (X)_q` of a natural constant matrix `M`. -/
def cutNat (M : ∀ X : A, (Δc A).F.obj X ⟶ (Δc A).F.obj X)
    (hM : ∀ {X Y : A} (f : X ⟶ Y), (Δc A).F.map f ≫ M Y = M X ≫ (Δc A).F.map f) :
    (halfF A p).F ⟶ (halfF A q).F where
  app X := (cut ((Δc A).F.obj X) p).ιE ≫ M X ≫ (cut ((Δc A).F.obj X) q).πE
  naturality {X Y} f := by
    change halfMap A p f ≫ _ = _ ≫ halfMap A q f
    simp only [halfMap, assoc]
    rw [πE_ιE_assoc, πE_ιE_assoc, ← idem_Δmap_assoc f p, ιE_idem_assoc, idem_Δmap_assoc f q,
      idem_πE, reassoc_of% (hM f)]

lemma cutNat_app (M : ∀ X : A, (Δc A).F.obj X ⟶ (Δc A).F.obj X)
    (hM : ∀ {X Y : A} (f : X ⟶ Y), (Δc A).F.map f ≫ M Y = M X ≫ (Δc A).F.map f) (X : A) :
    (cutNat A p q M hM).app X =
      (cut ((Δc A).F.obj X) p).ιE ≫ M X ≫ (cut ((Δc A).F.obj X) q).πE := rfl

end HalfF

/-! ### Entrywise computation of sandwiches -/

section Entries

variable {A}

lemma cs_comp_apply (k : ℤ) (X : A) {Y : A.cz} (g : (Δc A).F.obj X ⟶ Y) (w v : ℤ) :
    ((constShift k X : (Δc A).F.obj X ⟶ (Δc A).F.obj X) ≫ g).1 w v = g.1 w (v + k) := by
  rw [comp_apply, finsum_eq_single _ (v + k) fun u hu ↦ by simp [hu]]
  simp

lemma χ_comp_apply (X : A) (p : ℤ → Prop) [DecidablePred p] {Y : A.cz}
    (g : (Δc A).F.obj X ⟶ Y) (w v : ℤ) :
    (χ X p ≫ g).1 w v = if p v then g.1 w v else 0 := by
  rw [χ_eq, diag_comp_apply]
  split_ifs <;> simp

lemma χ_apply (X : A) (p : ℤ → Prop) [DecidablePred p] (w v : ℤ) :
    (χ X p).1 w v = if p v ∧ w = v then 𝟙 X else 0 := by
  rw [χ_eq]
  by_cases h : v = w
  · subst h; rw [diag_apply_self]; simp
  · rw [diag_apply_ne _ h]; simp [Ne.symm h]

lemma add_Δ_apply {X Y : A.cz} (f g : X ⟶ Y) (w v : ℤ) : (f + g).1 w v = f.1 w v + g.1 w v := rfl

/-- Composites of compressions are compressions of sandwiches. -/
lemma comp_sandwich {X : A} (p q r : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    [DecidablePred r] (M₁ M₂ : (Δc A).F.obj X ⟶ (Δc A).F.obj X) :
    ((cut ((Δc A).F.obj X) p).ιE ≫ M₁ ≫ (cut ((Δc A).F.obj X) q).πE) ≫
        ((cut ((Δc A).F.obj X) q).ιE ≫ M₂ ≫ (cut ((Δc A).F.obj X) r).πE) =
      (cut ((Δc A).F.obj X) p).ιE ≫ (χ X p ≫ M₁ ≫ χ X q ≫ M₂ ≫ χ X r) ≫
        (cut ((Δc A).F.obj X) r).πE := by
  simp only [assoc]
  rw [πE_ιE_assoc, idem_πE, ιE_idem_assoc]

lemma id_sandwich {X : A} (p : ℤ → Prop) [DecidablePred p] :
    𝟙 ((cut ((Δc A).F.obj X) p).E) =
      (cut ((Δc A).F.obj X) p).ιE ≫ χ X p ≫ (cut ((Δc A).F.obj X) p).πE := by
  rw [ιE_idem_assoc, (cut _ p).ιE_πE]

lemma zero_sandwich {X : A} (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q] :
    (0 : (cut ((Δc A).F.obj X) p).E ⟶ (cut ((Δc A).F.obj X) q).E) =
      (cut ((Δc A).F.obj X) p).ιE ≫ 0 ≫ (cut ((Δc A).F.obj X) q).πE := by
  simp

/-- Normal form of entries of sandwich matrices. -/
macro "entry_simp" : tactic => `(tactic| (
  ext w v
  simp only [assoc, χ_comp_apply, cs_comp_apply, χ_apply, add_Δ_apply, zero_apply,
    lineData_s_hom, lineData_s_inv, sh, shi, comp_add, add_comp, comp_zero, zero_comp, id_comp,
    comp_id]
  split_ifs <;> first | rfl | (exfalso; omega) | simp | skip))

end Entries

/-! ### The negative half-line -/

section Neg

/-- `(X)_{v ≤ c}`. -/
abbrev leF (c : ℤ) : A ⟶ A.cz := halfF A (fun v ↦ v ≤ c)

/-- The boundary vertex `X ⟶ (X)_{v ∈ p}` at `0`, natural on `atZero`. -/
def βNat (p : ℤ → Prop) [DecidablePred p] : (atZero A).F ⟶ (halfF A p).F where
  app X := ((cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫ 𝟙 _ ≫ (cut ((Δc A).F.obj X) p).πE :
    (cut ((Δc A).F.obj X) (fun v ↦ v = 0)).E ⟶ _)
  naturality {X Y} f :=
    (cutNat A (fun v ↦ v = 0) p (fun X ↦ 𝟙 _) (fun f ↦ by simp)).naturality f

lemma βNat_app (p : ℤ → Prop) [DecidablePred p] (X : A) :
    (βNat A p).app X =
      (cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫ 𝟙 _ ≫ (cut ((Δc A).F.obj X) p).πE :=
  rfl

lemma sandwich_congr {X : A} (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    {M M' : (Δc A).F.obj X ⟶ (Δc A).F.obj X} (h : M = M') :
    (cut ((Δc A).F.obj X) p).ιE ≫ M ≫ (cut ((Δc A).F.obj X) q).πE =
      (cut ((Δc A).F.obj X) p).ιE ≫ M' ≫ (cut ((Δc A).F.obj X) q).πE := by rw [h]

/-! #### Stars in the involution of `C_ℤ(A)` -/

variable {A}

lemma star_ιE' (X : A.cz) (p : ℤ → Prop) [DecidablePred p] :
    (involution : StrictInvolution (Obj A)).star (cut X p).ιE = (cut X p).πE := star_cut_ιE X p

lemma star_πE' (X : A.cz) (p : ℤ → Prop) [DecidablePred p] :
    (involution : StrictInvolution (Obj A)).star (cut X p).πE = (cut X p).ιE := star_cut_πE X p

lemma star_sh (X : A) : (involution : StrictInvolution (Obj A)).star (sh X) = shi X :=
  (lineData A).star_s_hom X

lemma comp_star_sandwich {X : A} (p q r : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    [DecidablePred r] (M₁ M₂ : (Δc A).F.obj X ⟶ (Δc A).F.obj X) :
    ((cut ((Δc A).F.obj X) p).ιE ≫ M₁ ≫ (cut ((Δc A).F.obj X) q).πE) ≫
        (involution : StrictInvolution (Obj A)).star
          ((cut ((Δc A).F.obj X) r).ιE ≫ M₂ ≫ (cut ((Δc A).F.obj X) q).πE) =
      (cut ((Δc A).F.obj X) p).ιE ≫ (χ X p ≫ M₁ ≫ χ X q ≫
        (involution : StrictInvolution (Obj A)).star M₂ ≫ χ X r) ≫ (cut ((Δc A).F.obj X) r).πE := by
  rw [StrictInvolution.star_comp, StrictInvolution.star_comp, star_ιE', star_πE']
  simp only [assoc]
  rw [πE_ιE_assoc, idem_πE, ιE_idem_assoc]

lemma star_comp_sandwich {X : A} (p q r : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    [DecidablePred r] (M₁ M₂ : (Δc A).F.obj X ⟶ (Δc A).F.obj X) :
    (involution : StrictInvolution (Obj A)).star
          ((cut ((Δc A).F.obj X) q).ιE ≫ M₁ ≫ (cut ((Δc A).F.obj X) p).πE) ≫
        ((cut ((Δc A).F.obj X) q).ιE ≫ M₂ ≫ (cut ((Δc A).F.obj X) r).πE) =
      (cut ((Δc A).F.obj X) p).ιE ≫ (χ X p ≫ (involution : StrictInvolution (Obj A)).star M₁ ≫
        χ X q ≫ M₂ ≫ χ X r) ≫ (cut ((Δc A).F.obj X) r).πE := by
  rw [StrictInvolution.star_comp, StrictInvolution.star_comp, star_ιE', star_πE']
  simp only [assoc]
  rw [πE_ιE_assoc, idem_πE, ιE_idem_assoc]

lemma star_id' (X : A.cz) : (involution : StrictInvolution (Obj A)).star (𝟙 X) = 𝟙 X :=
  StrictInvolution.star_id _ X

variable (A)

/-! #### The relations of the negative half-line -/

section NegRel

variable {A} (X : A)


lemma neg_u_star : ((cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫ sh X ≫
    (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) ≫
        (involution : StrictInvolution (Obj A)).star ((cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫
            sh X ≫ (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) = 𝟙 _ := by
  rw [comp_star_sandwich]
  refine (sandwich_congr _ _ _ ?_).trans (id_sandwich _).symm
  rw [star_sh, idem_sh_idem_assoc X _ _ (fun v hv ↦ by omega),
    LineData.s_hom_inv_assoc, idem_idem_self]

lemma neg_star_u : (involution : StrictInvolution (Obj A)).star ((cut ((Δc A).F.obj X)
    (fun v ↦ v ≤ -1)).ιE ≫ sh X ≫ (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) ≫
        ((cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫ sh X ≫
            (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) = 𝟙 _ := by
  rw [star_comp_sandwich]
  refine (sandwich_congr _ _ _ ?_).trans (id_sandwich _).symm
  rw [star_sh, idem_shi_idem_assoc X _ _ (fun v hv ↦ by omega),
    LineData.s_inv_hom_assoc, idem_idem_self]

lemma neg_w_star : ((cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫ 𝟙 _ ≫
    (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) ≫
        (involution : StrictInvolution (Obj A)).star ((cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫
            𝟙 _ ≫ (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) = 𝟙 _ := by
  rw [comp_star_sandwich]
  refine (sandwich_congr _ _ _ ?_).trans (id_sandwich _).symm
  rw [star_id', id_comp, id_comp, idem_idem_assoc X _ _ (fun v ↦ v ≤ -1)
    (fun v ↦ by omega), idem_idem_self]

lemma neg_β_star : ((cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫ 𝟙 _ ≫
    (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) ≫
        (involution : StrictInvolution (Obj A)).star ((cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫
            𝟙 _ ≫ (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) = 𝟙 _ := by
  rw [comp_star_sandwich]
  refine (sandwich_congr _ _ _ ?_).trans (id_sandwich _).symm
  rw [star_id', id_comp, id_comp, idem_idem_assoc X _ _ (fun v ↦ v = 0)
    (fun v ↦ by omega), idem_idem_self]

lemma neg_w_star_β : ((cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫ 𝟙 _ ≫
    (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) ≫
        (involution : StrictInvolution (Obj A)).star ((cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫
            𝟙 _ ≫ (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) = 0 := by
  rw [comp_star_sandwich]
  refine (sandwich_congr _ _ _ ?_).trans (zero_sandwich _ _).symm
  rw [star_id', id_comp, id_comp, idem_idem_assoc X _ _ (fun v ↦ v ≤ -1)
    (fun v ↦ by omega), idem_idem X _ _ (fun v ↦ v ≤ -1 ∧ v = 0)
    (fun v ↦ Iff.rfl), idem_eq_zero X _ (fun v h ↦ by omega)]

lemma neg_total : (involution : StrictInvolution (Obj A)).star ((cut ((Δc A).F.obj X)
    (fun v ↦ v ≤ -1)).ιE ≫ 𝟙 _ ≫ (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) ≫
        ((cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫ 𝟙 _ ≫
            (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) +
    (involution : StrictInvolution (Obj A)).star ((cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫ 𝟙 _ ≫
        (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) ≫ ((cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫
            𝟙 _ ≫ (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) = 𝟙 _ := by
  rw [star_comp_sandwich, star_comp_sandwich, ← comp_add, ← add_comp]
  refine (sandwich_congr _ _ _ ?_).trans (id_sandwich _).symm
  rw [star_id']
  simp only [id_comp]
  rw [idem_idem_assoc X _ _ (fun v ↦ v ≤ -1) (fun v ↦ by omega),
    idem_idem X _ _ (fun v ↦ v ≤ -1) (fun v ↦ by omega),
    idem_idem_assoc X _ _ (fun v ↦ v = 0) (fun v ↦ by omega),
    idem_idem X _ _ (fun v ↦ v = 0) (fun v ↦ by omega),
    idem_add_idem X _ _ (fun v ↦ v ≤ 0) (fun v ↦ by omega)
      (fun v ↦ by omega)]

end NegRel

/-- **The half-line data of `(-∞, 0]`.** -/
abbrev negLine : HalfLineData A A.cz where
  E := leF A (-1)
  V := leF A 0
  O := atZero A
  u := cutNat A (fun v ↦ v ≤ -1) (fun v ↦ v ≤ 0) (fun X ↦ sh X)
    (fun f ↦ (lineData A).s_hom_nat f)
  w := cutNat A (fun v ↦ v ≤ -1) (fun v ↦ v ≤ 0) (fun X ↦ 𝟙 _) (fun f ↦ by simp)
  β := βNat A (fun v ↦ v ≤ 0)
  u_star X := neg_u_star X
  star_u X := neg_star_u X
  w_star X := neg_w_star X
  β_star X := neg_β_star X
  w_star_β X := neg_w_star_β X
  total X := neg_total X

end Neg

/-! ### The positive half-line -/

section Pos

/-- `(X)_{v ≥ 0}`. -/
abbrev geF : A ⟶ A.cz := halfF A (fun v ↦ 0 ≤ v)

section PosRel

variable {A} (X : A)


lemma pos_w_star : ((cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).ιE ≫ sh X ≫
    (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE) ≫
        (involution : StrictInvolution (Obj A)).star ((cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).ιE ≫
            sh X ≫ (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE) = 𝟙 _ := by
  rw [comp_star_sandwich]
  refine (sandwich_congr _ _ _ ?_).trans (id_sandwich _).symm
  rw [star_sh, idem_sh_idem_assoc X _ _ (fun v hv ↦ by omega),
    LineData.s_hom_inv_assoc, idem_idem_self]

lemma pos_β_star : ((cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫ 𝟙 _ ≫
    (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE) ≫
        (involution : StrictInvolution (Obj A)).star ((cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫
            𝟙 _ ≫ (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE) = 𝟙 _ := by
  rw [comp_star_sandwich]
  refine (sandwich_congr _ _ _ ?_).trans (id_sandwich _).symm
  rw [star_id', id_comp, id_comp, idem_idem_assoc X _ _ (fun v ↦ v = 0)
    (fun v ↦ by omega), idem_idem_self]

lemma pos_w_star_β : ((cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).ιE ≫ sh X ≫
    (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE) ≫
        (involution : StrictInvolution (Obj A)).star ((cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫
            𝟙 _ ≫ (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE) = 0 := by
  rw [comp_star_sandwich]
  refine (sandwich_congr _ _ _ ?_).trans (zero_sandwich _ _).symm
  rw [star_id', id_comp, idem_sh_idem_assoc X _ _ (fun v hv ↦ by omega),
    idem_sh_idem_eq_zero X _ _ (fun v hv ↦ by omega)]

lemma pos_total : (involution : StrictInvolution (Obj A)).star ((cut ((Δc A).F.obj X)
    (fun v ↦ 0 ≤ v)).ιE ≫ sh X ≫ (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE) ≫
        ((cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).ιE ≫ sh X ≫
            (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE) +
    (involution : StrictInvolution (Obj A)).star ((cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫ 𝟙 _ ≫
        (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE) ≫ ((cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫
            𝟙 _ ≫ (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE) = 𝟙 _ := by
  rw [star_comp_sandwich, star_comp_sandwich, ← comp_add, ← add_comp]
  refine (sandwich_congr _ _ _ ?_).trans (id_sandwich _).symm
  rw [star_id', star_sh, id_comp, id_comp, shi_idem_assoc, LineData.s_inv_hom_assoc,
    idem_idem_assoc X _ _ (fun v ↦ 0 ≤ v + -1) (fun v ↦ by omega),
    idem_idem X _ _ (fun v ↦ 0 ≤ v + -1) (fun v ↦ by omega),
    idem_idem_assoc X _ _ (fun v ↦ v = 0) (fun v ↦ by omega),
    idem_idem X _ _ (fun v ↦ v = 0) (fun v ↦ by omega),
    idem_add_idem X _ _ (fun v ↦ 0 ≤ v) (fun v ↦ by omega)
      (fun v ↦ by omega)]

end PosRel

/-- **The half-line data of `[0, ∞)`.** -/
abbrev posLine : HalfLineData A A.cz where
  E := geF A
  V := geF A
  O := atZero A
  u := 𝟙 _
  w := cutNat A (fun v ↦ 0 ≤ v) (fun v ↦ 0 ≤ v) (fun X ↦ sh X) (fun f ↦ (lineData A).s_hom_nat f)
  β := βNat A (fun v ↦ 0 ≤ v)
  u_star X := by simp
  star_u X := by simp
  w_star X := pos_w_star X
  β_star X := pos_β_star X
  w_star_β X := pos_w_star_β X
  total X := pos_total X

end Pos

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_010
