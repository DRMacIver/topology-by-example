/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Core.Part01
public import HSFormal.LTheory.Part01
public import HSFormal.LTheory.Part02
public import Mathlib.Algebra.Exact.Basic
public import Mathlib.CategoryTheory.Idempotents.Biproducts
public import Mathlib.Tactic.Module

/-!
# `HSFormal.LTheory.Part03`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.LTheory.Model.LiftComplex
section _Consolidated_001

@[expose] public section

/-!
# Honest strict lifts of Kar complexes and pairs (lower L-theory model, module 13)

Plan (L1-ii) and its relative version for (L2), for a `KaroubiFiltration F : U ⊂ A`.

* **Kar truncation.**  For a chain idempotent `p`, `karTrunc p = (C, p d)` is a complex,
  `(C, p) ≅ (karTrunc p, p)` in `Kar`, and it vanishes where `p` does.  `degTrunc` is the strict
  chain idempotent `1_{[lo, hi]}` of a complex whose differential vanishes across `lo` and `hi`.
* **Absolute lift.**  `QuotPoincare F N`: an honest strictly symmetric Kar complex
  `(C, p, φ)` of `A`, supported in `[0, N]`, which is Poincaré modulo `U`; `toQuot` is its image.
  `exists_quotPoincare`: a Poincaré complex `P` of `A/U` whose idempotent is `1` on `[0, N]` (a
  free complex, e.g. after the free-ification (L1-i)) is strictly isometric to the image of a
  `QuotPoincare` whose idempotent is the degree truncation `degTrunc`.  (A general Kar idempotent
  of `A/U` does not lift: this is why (L1-i) precedes (L1-ii).)
* **Relative lift (boundary frozen).**  `RelLift`: an *honest* boundary `B` with a family
  `ψ_r : B_{N-r} ⟶ B_r` (e.g. a symmetric structure, or a non-closed one in a triad), and modulo
  `I_U` an interior `X`, a map `j̃ : B ⟶ X` and a relative structure `H̃` with
  `j̃^* ψ j̃ ≡ δ̃ H̃ + H̃ d̃`.  `SymLift.exists_cascade_with` extends `exists_cascade` by further
  eventual conditions; the frozen boundary only contributes such conditions on the splittings of
  the interior (`j̃ d̃ - d j̃` and the relative defect are killed), so no compatibility of the
  splittings with a subobject is needed.  (`exists_cascade_extend` instead freezes a partial
  cascade given in degrees `≥ r₀` and extends it downward.)  `RelLift.Cascade`: `j'' = j̃ πU` is
  an honest chain map `B ⟶ C''` and `H'' = ιU H̃ πU` satisfies `j''^* ψ j'' = δ H'' + H'' d`
  on the nose (`relH_comm`), symmetric if `H̃` is (`relH_symm`).  `exists_relLift`: the version
  over `A/U`.
* **Pairs.**  `QuotPair L`: an honest strictly symmetric pair of `A` on the frozen boundary `L`,
  Poincaré modulo `U`; `toQuot` is its image, a `SymPair` of `A/U` with boundary `L.toQuot`.
  `exists_quotPair`: a free Poincaré pair of `A/U` on `L.toQuot` is strictly isometric rel
  boundary to the image of a `QuotPair L` (Poincaré duality transported by
  `isKarEquiv_relDuality_of_strict`, via naturality of `relDuality` in the interior).

Module 16 consumes `exists_quotPoincare` (then (L1-iii) on `(L.C, L.p, L.φ)`; `L.poincare` makes
`∂C''` contractible modulo `U`); module 17 consumes `exists_quotPair` / `exists_relLift`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

namespace LiftComplex

variable {V : Type*} [Category V] [Preadditive V]

/-! ### Kar and degree truncations -/

section Trunc

variable {C : ChainComplex V ℤ} (p : C ⟶ C)

@[reassoc]
lemma f_idem (hp : p ≫ p = p) (r : ℤ) : p.f r ≫ p.f r = p.f r := by rw [← comp_f, hp]

/-- `(C, p d)` for a chain idempotent `p`. -/
@[simps, implicit_reducible]
def karTrunc (hp : p ≫ p = p) : ChainComplex V ℤ where
  X := C.X
  d i j := p.f i ≫ C.d i j
  shape i j h := by rw [C.shape i j h, comp_zero]
  d_comp_d' i j k _ _ := by
    rw [assoc, ← p.comm_assoc, f_idem_assoc p hp, C.d_comp_d, comp_zero]

/-- `p : C ⟶ karTrunc p`. -/
@[simps]
def karTruncTo (hp : p ≫ p = p) : C ⟶ karTrunc p hp where
  f := p.f
  comm' i j _ := by simp only [karTrunc_d]; rw [f_idem_assoc p hp, p.comm]

/-- `p : karTrunc p ⟶ C`. -/
@[simps]
def karTruncFrom (hp : p ≫ p = p) : karTrunc p hp ⟶ C where
  f := p.f
  comm' i j _ := by simp only [karTrunc_d, assoc]; rw [← p.comm, f_idem_assoc p hp]

@[reassoc (attr := simp)]
lemma karTruncTo_comp_from (hp : p ≫ p = p) : karTruncTo p hp ≫ karTruncFrom p hp = p := by
  ext r; simp [f_idem p hp]

variable (C) (lo hi : ℤ) (hC : ∀ i j, ¬ (lo ≤ i ∧ i ≤ hi ∧ lo ≤ j ∧ j ≤ hi) → C.d i j = 0)

/-- The degree truncation `1_{[lo, hi]}`, a strict chain idempotent when `d` vanishes across the
boundary of `[lo, hi]`. -/
@[simps]
def degTrunc : C ⟶ C where
  f r := if lo ≤ r ∧ r ≤ hi then 𝟙 _ else 0
  comm' i j _ := by
    by_cases h : lo ≤ i ∧ i ≤ hi ∧ lo ≤ j ∧ j ≤ hi
    · simp [h.1, h.2.1, h.2.2.1, h.2.2.2]
    · rw [hC i j h]; simp

variable {C lo hi}

lemma degTrunc_f_of_mem {r : ℤ} (h : lo ≤ r ∧ r ≤ hi) : (degTrunc C lo hi hC).f r = 𝟙 _ :=
  ite_eq_left h

lemma degTrunc_f_of_not_mem {r : ℤ} (h : ¬ (lo ≤ r ∧ r ≤ hi)) : (degTrunc C lo hi hC).f r = 0 :=
  ite_eq_right h

lemma degTrunc_idem : degTrunc C lo hi hC ≫ degTrunc C lo hi hC = degTrunc C lo hi hC := by
  ext r; by_cases h : lo ≤ r ∧ r ≤ hi <;> simp [h]

lemma supportedIn_degTrunc : SupportedIn (degTrunc C lo hi hC) lo hi :=
  fun _ hr ↦ degTrunc_f_of_not_mem hC (by omega)

end Trunc

/-! ### Strict isometries -/

variable {J : StrictInvolution V} {N : ℤ}

/-- A Kar complex strictly isometric to a Poincaré complex is Poincaré. -/
lemma isPoincare_of_strict (P : SymPoincare J N) {C : ChainComplex V ℤ} {p : C ⟶ C}
    {φ : dualComplex J N C ⟶ C} (hφ : dualHom J N p ≫ φ ≫ p = φ) (f : C ⟶ P.C) (g : P.C ⟶ C)
    (hfg : f ≫ g = p) (hgf : g ≫ f = P.p) (hpf : p ≫ f = f)
    (hconj : dualHom J N f ≫ φ ≫ f = P.φ) : IsPoincare J N p φ := by
  obtain ⟨ψ, -, ⟨H₁⟩, ⟨H₂⟩⟩ := P.poincare
  have hfp : f ≫ P.p = f := by rw [← hgf, ← assoc, hfg, hpf]
  have h₁ : dualHom J N f ≫ φ = P.φ ≫ g := by
    calc dualHom J N f ≫ φ = dualHom J N (g ≫ f) ≫ (dualHom J N f ≫ φ ≫ f) ≫ g := by
          conv_lhs => rw [← hφ, ← hfg]
          simp only [dualHom_comp, assoc]
      _ = P.φ ≫ g := by rw [hgf, hconj, P.dualHom_p_comp_φ_assoc]
  have h₂ : φ ≫ f = dualHom J N g ≫ P.φ := by
    calc φ ≫ f = dualHom J N g ≫ (dualHom J N f ≫ φ ≫ f) ≫ g ≫ f := by
          conv_lhs => rw [← hφ, ← hfg]
          simp only [dualHom_comp, assoc]
      _ = dualHom J N g ≫ P.φ := by rw [hgf, hconj, P.φ_comp_p]
  refine ⟨f ≫ ψ ≫ dualHom J N f, ?_, ⟨homotopyCongr ((H₁.compRight g).compLeft f) ?_ ?_⟩,
    ⟨homotopyCongr ((H₂.compRight (dualHom J N f)).compLeft (dualHom J N g)) ?_ ?_⟩⟩
  · simp only [assoc, reassoc_of% hpf]; rw [← dualHom_comp, hpf]
  · simp only [assoc, h₁]
  · rw [reassoc_of% hfp, hfg]
  · rw [reassoc_of% h₂]; simp only [assoc]
  · rw [← dualHom_comp, ← dualHom_comp, hfp, hfg]

/-- A strict isometry `Q ≅ P` of Kar complexes. -/
def strictIsometry {P Q : SymPoincare J N} (f : Q.C ⟶ P.C) (g : P.C ⟶ Q.C) (hfg : f ≫ g = Q.p)
    (hgf : g ≫ f = P.p) (hpf : Q.p ≫ f = f) (hgp : P.p ≫ g = g)
    (hconj : dualHom J N f ≫ Q.φ ≫ f = P.φ) : SymPoincare.HomotopyIsometry Q P where
  f := f
  g := g
  f_kar := by rw [reassoc_of% hpf, ← hgf, ← assoc, hfg, hpf]
  g_kar := by rw [reassoc_of% hgp, ← hfg, ← assoc, hgf, hgp]
  fg := Homotopy.ofEq hfg
  gf := Homotopy.ofEq hgf
  conj := Homotopy.ofEq hconj

lemma _root_.HSFormal.LTheory.InvFunctor.mapDual_kar {W : Type*} [Category W] [Preadditive W]
    {J' : StrictInvolution W} (Φ : InvFunctor J J') {C : ChainComplex V ℤ} {p : C ⟶ C}
    {φ : dualComplex J N C ⟶ C} (h : dualHom J N p ≫ φ ≫ p = φ) :
    dualHom J' N (Φ.mapH p) ≫ Φ.mapDual φ ≫ Φ.mapH p = Φ.mapDual φ := by
  rw [Φ.mapDual_eq, Φ.dualHom_mapH]
  simp only [assoc, Iso.hom_inv_id_assoc, ← Functor.map_comp, h]

/-! ### Transposing families -/

/-- The complex with objects `X` and zero differential, to transpose families on `X`. -/
@[simps, implicit_reducible]
def zeroCx (X : ℤ → V) : ChainComplex V ℤ where
  X := X
  d _ _ := 0

/-- `T² = 1` on families `h_{r,r'} : X_{N-r} ⟶ X_{r'}` vanishing unless `r' = r + 1`. -/
lemma transposeHomFamily_zeroCx {X : ℤ → V} (h : ∀ i j, X (N - i) ⟶ X j)
    (hh : ∀ i j, ¬ (ComplexShape.down ℤ).Rel j i → h i j = 0) :
    transposeHomFamily J N (C := zeroCx X) (D := zeroCx X)
      (transposeHomFamily J N (C := zeroCx X) (D := zeroCx X) h) = h :=
  transposeHomFamily_transposeHomFamily (J := J) (N := N) (C := zeroCx X) (D := zeroCx X)
    (φ := 0) (φ' := 0)
    { hom := h
      zero := hh
      comm := fun i ↦ by
        rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel i (i - 1) by simp),
          prevD_eq _ (show (ComplexShape.down ℤ).Rel (i + 1) i by simp)]
        simp }

/-! ### Transport of pairs rel boundary -/

section Pairs

open homotopyCofiber

variable [HasBinaryBiproducts V] {B D D' : ChainComplex V ℤ} {φ : dualComplex J N B ⟶ B}
  {pB : B ⟶ B} {j : B ⟶ D} {j' : B ⟶ D'}

/-- Naturality of the relative duality map `Ψ` in the interior. -/
lemma dualHom_coneMap_comp_relDuality_comp (n : D ⟶ D') (h : pB ≫ j' = j ≫ n)
    (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) (H' : Homotopy (dualHom J N j' ≫ φ ≫ j') 0)
    (hφ : dualHom J N pB ≫ φ = φ) (hj : j ≫ n = j')
    (hH : ∀ r r', (dualHom J N n).f r ≫ H.hom r r' ≫ n.f r' = H'.hom r r') :
    dualHom J (N + 1) (coneMap pB n h) ≫ relDuality H ≫ n = relDuality H' := by
  have hφ' (r : ℤ) {Z : V} (g : B.X r ⟶ Z) : J.star (pB.f (N - r)) ≫ φ.f r ≫ g = φ.f r ≫ g := by
    rw [← dualHom_f, ← comp_f_assoc, hφ]
  have hj' (r : ℤ) : j.f r ≫ n.f r = j'.f r := by rw [← comp_f, hj]
  have hT (r : ℤ) : J.star (n.f (N + 1 - r)) ≫ relTop H r ≫ n.f r = relTop H' r := by
    rw [relTop, relTop]; simp only [assoc]
    rw [star_f_XIsoOfEq_assoc, ← hH (r - 1) r, dualHom_f]
  ext r
  simp [star_coneMap_f h _ _ (down_rel_sub N r), hφ', hj', hT]

omit [HasBinaryBiproducts V] in
lemma isKarEquiv_of_strict {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} (u : X ⟶ Y)
    (v : Y ⟶ X) (huv : u ≫ v = e) (hvu : v ≫ u = e') (hv : e' ≫ v ≫ e = v) :
    IsKarEquiv e e' u :=
  ⟨v, hv, ⟨Homotopy.ofEq hvu⟩, ⟨Homotopy.ofEq huv⟩⟩

lemma coneMap_congr {m m' : B ⟶ B} {n n' : D ⟶ D'} (hm : m = m') (hn : n = n')
    (h : m ≫ j' = j ≫ n) (h' : m' ≫ j' = j ≫ n') : coneMap m n h = coneMap m' n' h' := by
  subst hm hn; rfl

/-- **Transport of Poincaré duality of pairs** along a strict Kar isomorphism `f, g` of the
interiors, rel the common boundary `(B, p_B, φ)`, compatible with `j` and `δφ`. -/
lemma isKarEquiv_relDuality_of_strict {pD : D ⟶ D} {pD' : D' ⟶ D'} (hB : pB ≫ pB = pB)
    (hD : pD ≫ pD = pD) (hD' : pD' ≫ pD' = pD') (hjk : pB ≫ j ≫ pD = j)
    (hjk' : pB ≫ j' ≫ pD' = j') (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0)
    (H' : Homotopy (dualHom J N j' ≫ φ ≫ j') 0) (hφ : dualHom J N pB ≫ φ = φ) (f : D' ⟶ D)
    (g : D ⟶ D') (hfg : f ≫ g = pD') (hgf : g ≫ f = pD) (hfk : pD' ≫ f ≫ pD = f)
    (hj : j' ≫ f = j) (hH : ∀ r r', (dualHom J N g).f r ≫ H.hom r r' ≫ g.f r' = H'.hom r r')
    (hP : IsKarEquiv (dualHom J (N + 1) (coneMap pB pD (comm_of_kar hB hD hjk))) pD
      (relDuality H)) :
    IsKarEquiv (dualHom J (N + 1) (coneMap pB pD' (comm_of_kar hB hD' hjk'))) pD'
      (relDuality H') := by
  have e₁ : pB ≫ j' = j' := by
    conv_lhs => rw [← hjk']
    rw [reassoc_of% hB, hjk']
  have e₂ : pB ≫ j = j := by
    conv_lhs => rw [← hjk]
    rw [reassoc_of% hB, hjk]
  have e₃ : j' ≫ pD' = j' := by
    conv_lhs => rw [← hjk']
    rw [assoc, assoc, hD', hjk']
  have hjg : j ≫ g = j' := by rw [← hj, assoc, hfg, e₃]
  have h₁ : pB ≫ j' = j ≫ g := by rw [e₁, hjg]
  have h₂ : pB ≫ j = j' ≫ f := by rw [e₂, hj]
  have hu : IsKarEquiv (dualHom J (N + 1) (coneMap pB pD' (comm_of_kar hB hD' hjk')))
      (dualHom J (N + 1) (coneMap pB pD (comm_of_kar hB hD hjk)))
      (dualHom J (N + 1) (coneMap pB g h₁)) :=
    isKarEquiv_of_strict _ (dualHom J (N + 1) (coneMap pB f h₂))
      (by rw [← dualHom_comp, coneMap_comp, coneMap_congr hB hfg])
      (by rw [← dualHom_comp, coneMap_comp, coneMap_congr hB hgf])
      (by rw [← dualHom_comp, ← dualHom_comp, coneMap_comp, coneMap_comp,
        coneMap_congr (by rw [hB, hB]) (by rw [assoc, hfk])])
  have hidem {X : ChainComplex V ℤ} {e : X ⟶ X} (he : e ≫ e = e) :
      dualHom J (N + 1) e ≫ dualHom J (N + 1) e = dualHom J (N + 1) e := by
    rw [← dualHom_comp, he]
  refine ((hu.comp hP (hidem (coneMap_idem _ hB hD')) (hidem (coneMap_idem _ hB hD)) hD).comp
    (isKarEquiv_of_strict g f hgf hfg hfk) (hidem (coneMap_idem _ hB hD')) hD hD').of_eq ?_
  rw [assoc, dualHom_coneMap_comp_relDuality_comp g h₁ H H' hφ hjg hH]

end Pairs

end LiftComplex

open LiftComplex

/-! ### The absolute lift -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A) (N : ℤ)

/-- The projection `A → A/U` as a duality-preserving functor. -/
abbrev projF : InvFunctor A.inv F.quot.inv := F.proj

/-- An honest strictly symmetric Kar complex `(C, p, φ)` of `A`, supported in `[0, N]`, which is
Poincaré modulo `U` (plan (L1-ii); input of the boundary construction (L1-iii)). -/
structure QuotPoincare where
  C : ChainComplex A ℤ
  p : C ⟶ C
  p_idem : p ≫ p = p
  support : SupportedIn p 0 N
  φ : dualComplex A.inv N C ⟶ C
  φ_kar : dualHom A.inv N p ≫ φ ≫ p = φ
  symm : IsStrictSymm A.inv N φ
  poincare : IsPoincare F.quot.inv N (F.projF.mapH p) (F.projF.mapDual φ)

variable {F N}

/-- The image in `A/U`, a Poincaré complex. -/
@[simps, implicit_reducible]
def QuotPoincare.toQuot (L : F.QuotPoincare N) : SymPoincare F.quot.inv N where
  C := F.projF.mapC L.C
  p := F.projF.mapH L.p
  p_idem := by rw [← Functor.map_comp, L.p_idem]
  support r hr := by
    show F.proj.F.map (L.p.f r) = 0
    rw [L.support r hr, Functor.map_zero]
  φ := F.projF.mapDual L.φ
  φ_kar := F.projF.mapDual_kar L.φ_kar
  symm := by rw [IsStrictSymm, InvFunctor.transposeHom_mapDual, L.symm]
  poincare := L.poincare

lemma iso_hom_inv_f {V : Type*} [Category V] [Preadditive V] {C D : ChainComplex V ℤ}
    (e : C ≅ D) (r : ℤ) : e.hom.f r ≫ e.inv.f r = 𝟙 _ := by
  rw [← comp_f, e.hom_inv_id, id_f]

lemma iso_inv_hom_f {V : Type*} [Category V] [Preadditive V] {C D : ChainComplex V ℤ}
    (e : C ≅ D) (r : ℤ) : e.inv.f r ≫ e.hom.f r = 𝟙 _ := by
  rw [← comp_f, e.inv_hom_id, id_f]

/-- **Honest strict lift of a free Poincaré complex** (plan (L1-ii)).  If `P.p = 1` on
`[0, N]`, then `P` is strictly isometric to the image of a `QuotPoincare` whose idempotent is the
degree truncation onto `[0, N]` (`1` there, `0` elsewhere).  Construction: `exists_strictLift`
applied to `(karTrunc P.p, φ)`, whose vanishing clauses make `degTrunc` a chain idempotent. -/
theorem exists_quotPoincare (P : SymPoincare F.quot.inv N)
    (hp : ∀ r, 0 ≤ r → r ≤ N → P.p.f r = 𝟙 _) :
    ∃ L : F.QuotPoincare N, (∀ r, 0 ≤ r → r ≤ N → L.p.f r = 𝟙 _) ∧
      Nonempty (SymPoincare.HomotopyIsometry L.toQuot P) := by
  have hp0 : ∀ r, ¬ (0 ≤ r ∧ r ≤ N) → P.p.f r = 0 := fun r h ↦ P.support r (by omega)
  obtain ⟨C'', φ'', e, hsym, hconj, hd, hφ0⟩ := F.exists_strictLift (karTrunc P.p P.p_idem)
    (dualHom F.quot.inv N (karTruncTo P.p P.p_idem) ≫ P.φ ≫ karTruncTo P.p P.p_idem)
    (P.symm.conj (karTruncTo P.p P.p_idem)) N
    (fun i k h ↦ by rw [karTrunc_d, hp0 i (by omega), zero_comp])
  have hd' : ∀ i k, ¬ (0 ≤ i ∧ i ≤ N ∧ 0 ≤ k ∧ k ≤ N) → C''.d i k = 0 := fun i k h ↦ hd i k (by
    rw [karTrunc_d]
    by_cases hi : 0 ≤ i ∧ i ≤ N
    · rw [P.p.comm, hp0 k (by omega), comp_zero]
    · rw [hp0 i hi, zero_comp])
  set τ := degTrunc C'' 0 N hd'
  have hkar : dualHom A.inv N τ ≫ φ'' ≫ τ = φ'' := by
    ext r
    simp only [comp_f, dualHom_f]
    by_cases h : 0 ≤ r ∧ r ≤ N
    · rw [degTrunc_f_of_mem hd' h, degTrunc_f_of_mem hd' (by omega)]
      erw [A.inv.star_id]
      rw [id_comp, comp_id]
    · rw [hφ0 r (by simp [hp0 r h]), zero_comp, comp_zero]
  have hτ : ∀ r, F.proj.F.map (τ.f r) = if 0 ≤ r ∧ r ≤ N then 𝟙 _ else 0 := fun r ↦ by
    by_cases h : 0 ≤ r ∧ r ≤ N
    · rw [degTrunc_f_of_mem hd' h, ite_eq_left h, CategoryTheory.Functor.map_id]
    · rw [degTrunc_f_of_not_mem hd' h, ite_eq_right h, Functor.map_zero]
  have hfg : (e.hom ≫ karTruncFrom P.p P.p_idem) ≫ karTruncTo P.p P.p_idem ≫ e.inv =
      F.projF.mapH τ := by
    ext r
    simp only [comp_f, karTruncFrom_f, karTruncTo_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, hτ]
    split_ifs with h
    · rw [hp r h.1 h.2]; erw [comp_id, id_comp]; exact iso_hom_inv_f e r
    · rw [hp0 r h]; simp
  have hgf : (karTruncTo P.p P.p_idem ≫ e.inv) ≫ e.hom ≫ karTruncFrom P.p P.p_idem = P.p := by
    ext r; simp
  have hpf : F.projF.mapH τ ≫ e.hom ≫ karTruncFrom P.p P.p_idem =
      e.hom ≫ karTruncFrom P.p P.p_idem := by
    ext r
    simp only [comp_f, karTruncFrom_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, hτ]
    split_ifs with h
    · erw [id_comp]
    · rw [hp0 r h]; simp
  have hgp : P.p ≫ karTruncTo P.p P.p_idem ≫ e.inv = karTruncTo P.p P.p_idem ≫ e.inv := by
    ext r; simp [reassoc_of% f_idem P.p P.p_idem]
  have hconj' : dualHom F.quot.inv N (e.hom ≫ karTruncFrom P.p P.p_idem) ≫
      F.projF.mapDual φ'' ≫ e.hom ≫ karTruncFrom P.p P.p_idem = P.φ := by
    rw [dualHom_comp]
    simp only [assoc]
    rw [reassoc_of% hconj, karTruncTo_comp_from, ← assoc (dualHom _ N (karTruncFrom P.p P.p_idem)),
      ← dualHom_comp, karTruncTo_comp_from, P.φ_kar]
  let L : F.QuotPoincare N :=
    { C := C''
      p := τ
      p_idem := degTrunc_idem hd'
      support := supportedIn_degTrunc hd'
      φ := φ''
      φ_kar := hkar
      symm := hsym
      poincare := isPoincare_of_strict P (F.projF.mapDual_kar hkar) _ _ hfg hgf hpf hconj' }
  exact ⟨L, fun r h h' ↦ degTrunc_f_of_mem hd' ⟨h, h'⟩,
    ⟨strictIsometry (Q := L.toQuot) _ _ hfg hgf hpf hgp hconj'⟩⟩

end KaroubiFiltration

/-! ### Cascades with frozen data -/

namespace KaroubiFiltration

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ}

/-- **Cascades with extra conditions.**  A cascade adapted to `L` can be chosen to satisfy, in
each degree, any further condition holding eventually, e.g. killing the finitely many
`I_U`-maps contributed by a frozen boundary. -/
theorem SymLift.exists_cascade_with (L : F.SymLift N) (Q : ∀ r, Splitting (L.X r) → Prop)
    (hQ : ∀ r, ∀ᶠ σ in F.cofinal (L.X r), Q r σ) : ∃ c : L.Cascade, ∀ r, Q r (c.σ r) := by
  obtain ⟨c, hc⟩ := F.exists_cascade L.d L.top
    (fun r τ ↦ (L.d (r + 1 + 1) (r + 1) ≫ L.d (r + 1) r ≫ τ.πU = 0 ∧
      (L.φ (r + 1) ≫ L.d (r + 1) r - L.dualD (r + 1) r ≫ L.φ r) ≫ τ.πU = 0) ∧ Q r τ)
    L.shape L.d_eq_zero fun r ↦
      (((eventually_comp_πU (L.d_comp_d _ _ _)).mono fun τ h ↦ by rwa [assoc] at h).and
        (eventually_comp_πU (L.comm _ _))).and (hQ r)
  refine ⟨⟨c, fun i j k ↦ ?_, fun r r' ↦ ?_⟩, fun r ↦ (hc r).2⟩
  · by_cases hjk : j = k + 1
    · by_cases hij : i = j + 1
      · subst hjk hij; exact (hc k).1.1
      · rw [L.shape i j (by simp; omega)]; simp
    · rw [L.shape j k (by simp; omega)]; simp
  · by_cases h : r = r' + 1
    · subst h; exact (hc r').1.2
    · rw [L.shape r r' (by simp; omega), SymLift.dualD, L.shape (N - r') (N - r) (by simp; omega)]
      simp

section Extend

variable (F) {X : ℤ → A} (d : ∀ i j, X i ⟶ X j) (r₀ : ℤ) (σ₀ : ∀ r, Splitting (X r))
  (P : ∀ r, Splitting (X r) → Prop)

/-- The downward extension of splittings `σ₀` frozen in degrees `≥ r₀`. -/
def cascadeFrom (r : ℤ) : Splitting (X r) :=
  if r₀ ≤ r then σ₀ r
  else F.chooseSplitting fun τ ↦ P r τ ∧ (cascadeFrom (r + 1)).ιE ≫ d (r + 1) r ≫ τ.πU = 0
termination_by (r₀ - r).toNat
decreasing_by omega

/-- **Extending a partial cascade** (frozen splittings): splittings `σ₀` given in degrees `≥ r₀`,
in the families, with `E`-parts closed under `d` and satisfying `P` there, extend downward to a
cascade agreeing with `σ₀` in degrees `≥ r₀`. -/
theorem exists_cascade_extend (hshape : ∀ i j, ¬ (ComplexShape.down ℤ).Rel i j → d i j = 0)
    (hmem : ∀ r, r₀ ≤ r → σ₀ r ∈ F.filt.splittings (X r))
    (hcl : ∀ r, r₀ ≤ r → (σ₀ (r + 1)).ιE ≫ d (r + 1) r ≫ (σ₀ r).πU = 0)
    (hP₀ : ∀ r, r₀ ≤ r → P r (σ₀ r)) (hP : ∀ r, r < r₀ → ∀ᶠ σ in F.cofinal (X r), P r σ) :
    ∃ c : F.Cascade d, (∀ r, P r (c.σ r)) ∧ ∀ r, r₀ ≤ r → c.σ r = σ₀ r := by
  have hfro : ∀ r, r₀ ≤ r → F.cascadeFrom d r₀ σ₀ P r = σ₀ r := fun r h ↦ by
    rw [cascadeFrom, ite_eq_left h]
  have mem : ∀ r, F.cascadeFrom d r₀ σ₀ P r ∈ F.filt.splittings (X r) := fun r ↦ by
    by_cases h : r₀ ≤ r
    · rw [hfro r h]; exact hmem r h
    · rw [cascadeFrom, ite_eq_right h]; exact F.chooseSplitting_mem _
  have key : ∀ r, P r (F.cascadeFrom d r₀ σ₀ P r) ∧ (F.cascadeFrom d r₀ σ₀ P (r + 1)).ιE ≫
      d (r + 1) r ≫ (F.cascadeFrom d r₀ σ₀ P r).πU = 0 := fun r ↦ by
    by_cases h : r₀ ≤ r
    · rw [hfro r h, hfro (r + 1) (by omega)]; exact ⟨hP₀ r h, hcl r h⟩
    · rw [cascadeFrom, ite_eq_right h]
      exact F.chooseSplitting_spec ((hP r (by omega)).and ((eventually_comp_πU
        (factorsThrough_ιE_comp (mem (r + 1)) (d (r + 1) r))).mono fun τ h ↦ by rwa [assoc] at h))
  refine ⟨⟨F.cascadeFrom d r₀ σ₀ P, mem, fun i j ↦ ?_⟩, fun r ↦ (key r).1, hfro⟩
  by_cases hij : i = j + 1
  · subst hij; exact (key j).2
  · rw [hshape i j (by simp; omega)]; simp

end Extend

/-! ### The relative lift (boundary frozen) -/

variable (F N) in
/-- Input of the relative lift (plan (L2)).  The boundary `B` is honest and frozen, `ψ` is any
family `B_{N-r} ⟶ B_r` (a symmetric structure, or the non-closed top structure of a face of a
triad).  Modulo `I_U`: the interior `X` with `d̃` (`d̃² ≡ 0`, bounded above), a chain map
`j̃ : B ⟶ X`, and a relative structure `H̃` with `j̃^* ψ j̃ ≡ δ̃ H̃ + H̃ d̃` (`Homotopy _ 0`
convention: `H̃_{r,r+1}`, `δ̃_r = (-1)^r d̃^*`). -/
structure RelLift where
  X : ℤ → A
  d : ∀ i j, X i ⟶ X j
  shape : ∀ i j, ¬ (ComplexShape.down ℤ).Rel i j → d i j = 0
  d_comp_d : ∀ i j k, FactorsThrough F.U (d i j ≫ d j k)
  top : ℤ
  d_eq_zero : ∀ i j, top < i → d i j = 0
  B : ChainComplex A ℤ
  ψ : ∀ r, B.X (N - r) ⟶ B.X r
  j : ∀ r, B.X r ⟶ X r
  j_comm : ∀ i k, FactorsThrough F.U (j i ≫ d i k - B.d i k ≫ j k)
  H : ∀ r r', X (N - r) ⟶ X r'
  H_shape : ∀ r r', ¬ (ComplexShape.down ℤ).Rel r' r → H r r' = 0
  H_comm : ∀ r, FactorsThrough F.U (A.inv.star (j (N - r)) ≫ ψ r ≫ j r -
    ((r.negOnePow • A.inv.star (d (N - (r - 1)) (N - r))) ≫ H (r - 1) r +
      H r (r + 1) ≫ d (r + 1) r))

namespace RelLift

variable (R : F.RelLift N)

/-- The interior as a `SymLift` (with `φ̃ = 0`). -/
abbrev toSymLift : F.SymLift N where
  X := R.X
  d := R.d
  shape := R.shape
  d_comp_d := R.d_comp_d
  top := R.top
  d_eq_zero := R.d_eq_zero
  φ _ := 0
  comm _ _ := by simp only [zero_comp, comp_zero, sub_zero]; exact FactorsThrough.zero

/-- `δ̃_{r,r'} = (-1)^r d̃^*_{N-r',N-r}`. -/
abbrev dualD (r r' : ℤ) : R.X (N - r) ⟶ R.X (N - r') := R.toSymLift.dualD r r'

/-- A cascade adapted to `R`: adapted to the interior, and killing the defects of `j̃`, `H̃`. -/
structure Cascade extends toSymCascade : R.toSymLift.Cascade where
  jcomm : ∀ i k, (R.j i ≫ R.d i k - R.B.d i k ≫ R.j k) ≫ (σ k).πU = 0
  Hcomm : ∀ r, (A.inv.star (R.j (N - r)) ≫ R.ψ r ≫ R.j r -
    (R.dualD r (r - 1) ≫ R.H (r - 1) r + R.H r (r + 1) ≫ R.d (r + 1) r)) ≫ (σ r).πU = 0

/-- **Relative cascade**: only the interior splittings are chosen; the boundary is frozen. -/
theorem nonempty_cascade : Nonempty R.Cascade := by
  obtain ⟨c, hc⟩ := R.toSymLift.exists_cascade_with
    (fun r τ ↦ (R.j (r + 1) ≫ R.d (r + 1) r - R.B.d (r + 1) r ≫ R.j r) ≫ τ.πU = 0 ∧
      (A.inv.star (R.j (N - r)) ≫ R.ψ r ≫ R.j r -
        (R.dualD r (r - 1) ≫ R.H (r - 1) r + R.H r (r + 1) ≫ R.d (r + 1) r)) ≫ τ.πU = 0)
    fun r ↦ (eventually_comp_πU (R.j_comm _ _)).and (eventually_comp_πU (R.H_comm r))
  refine ⟨⟨c, fun i k ↦ ?_, fun r ↦ (hc r).2⟩⟩
  by_cases h : i = k + 1
  · subst h; exact (hc k).1
  · rw [R.shape i k (by simp; omega), R.B.shape i k (by simp; omega)]; simp

namespace Cascade

variable {R} (c : R.Cascade)

/-- The honest interior `C'' = (U_σ, ιU d̃ πU)`. -/
abbrev complex : ChainComplex A ℤ := c.toSymCascade.complex

/-- The honest boundary map `j'' = j̃ πU : B ⟶ C''`. -/
@[simps]
def jHom : R.B ⟶ c.complex where
  f r := R.j r ≫ (c.σ r).πU
  comm' i k _ := by
    have h := c.jcomm i k
    rw [sub_comp, sub_eq_zero, assoc, assoc] at h
    simp only [assoc]
    rw [c.toCascade.πU_ιU_d_πU, h]

/-- The honest relative structure `H'' = ιU H̃ πU`. -/
def relH (r r' : ℤ) : (dualComplex A.inv N c.complex).X r ⟶ c.complex.X r' :=
  (c.σ (N - r)).ιU ≫ R.H r r' ≫ (c.σ r').πU

/-- **The relative cycle condition on the nose**: `j''^* ψ j'' = δ H'' + H'' d`. -/
theorem relH_comm (r : ℤ) :
    A.inv.star (c.jHom.f (N - r)) ≫ R.ψ r ≫ c.jHom.f r =
      (dualComplex A.inv N c.complex).d r (r - 1) ≫ c.relH (r - 1) r +
        c.relH r (r + 1) ≫ c.complex.d (r + 1) r := by
  have h := c.Hcomm r
  rw [sub_comp, sub_eq_zero] at h
  simp only [jHom_f, relH, A.inv.star_comp,
    star_πU (c.mem _), F.star_ιU _ _ (c.mem _), assoc, Linear.units_smul_comp, add_comp,
    RelLift.dualD, SymLift.dualD] at h ⊢
  rw [c.toCascade.ιU_star_d_πU_ιU_assoc, c.toCascade.πU_ιU_d_πU, h]
  simp only [comp_add, Linear.comp_units_smul]

/-- For `ψ = φ_B` a chain map, `H''` is a relative boundary `j''^* φ_B j'' ≃ 0` (`SymPair.δφ`). -/
def relHomotopy (φB : dualComplex A.inv N R.B ⟶ R.B) (hψ : ∀ r, R.ψ r = φB.f r) :
    Homotopy (dualHom A.inv N c.jHom ≫ φB ≫ c.jHom) 0 where
  hom := c.relH
  zero r r' h := by simp only [relH, R.H_shape r r' h, zero_comp, comp_zero]
  comm r := by
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel r (r - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (r + 1) r by simp)]
    simp only [comp_f, dualHom_f, ← hψ, HomologicalComplex.zero_f, add_zero]
    exact c.relH_comm r

@[simp] lemma relHomotopy_hom (φB : dualComplex A.inv N R.B ⟶ R.B) (hψ : ∀ r, R.ψ r = φB.f r) :
    (c.relHomotopy φB hψ).hom = c.relH := rfl

/-- `H''` is symmetric if `H̃` is (self-duality of the splittings). -/
theorem relH_symm (hH : R.H = transposeHomFamily A.inv N (C := zeroCx R.X) (D := zeroCx R.X) R.H) :
    transposeHomFamily A.inv N (C := c.complex) (D := c.complex) c.relH = c.relH := by
  funext r r'
  conv_rhs => rw [relH, hH]
  simp only [transposeHomFamily, relH, bidual_hom_f, A.inv.star_comp, star_πU (c.mem _),
    F.star_ιU _ _ (c.mem _), assoc, Linear.comp_units_smul, Linear.units_smul_comp]
  rw [Casc.comp_eqToHom_fam (Y := c.complex.X) (fun k ↦ (c.σ k).πU) (sub_sub_cancel N r')]

/-- `[j''] = [j̃]` under `quotIso`. -/
@[reassoc]
lemma quot_jHom (r : ℤ) :
    F.proj.F.map (c.jHom.f r) ≫ c.toSymCascade.quotIso.hom.f r = F.proj.F.map (R.j r) := by
  rw [SymLift.Cascade.quotIso_hom_f, jHom_f, Functor.map_comp, assoc, proj_map_πU_ιU (c.mem r),
    comp_id]

/-- `[H''] = [H̃]` under `quotIso`. -/
lemma quot_relH (r r' : ℤ) :
    (dualHom F.quot.inv N c.toSymCascade.quotIso.hom).f r ≫ F.proj.F.map (c.relH r r') ≫
      c.toSymCascade.quotIso.hom.f r' = F.proj.F.map (R.H r r') := by
  simp only [dualHom_f, SymLift.Cascade.quotIso_hom_f, relH, ← F.proj.map_star,
    F.star_ιU _ _ (c.mem _), Functor.map_comp, assoc]
  rw [proj_map_πU_ιU_assoc (c.mem _), proj_map_πU_ιU (c.mem _), comp_id]

end Cascade

end RelLift

end KaroubiFiltration

/-! ### Relative lifts from `A/U` -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- The objects of a complex of `A/U`, as a complex of `A` with zero differential. -/
abbrev objCx (D : ChainComplex F.quot ℤ) : ChainComplex A ℤ := zeroCx fun k ↦ (D.X k).as

/-- Componentwise lifts of a family `h_{r,r'} : D_{N-r} ⟶ D_{r'}` of `A/U`. -/
def liftFam (D : ChainComplex F.quot ℤ) (h : ∀ r r', D.X (N - r) ⟶ D.X r') (r r' : ℤ) :
    (dualComplex A.inv N (objCx F D)).X r ⟶ (objCx F D).X r' :=
  F.liftQuotHom (h r r')

/-- The symmetrized lift `H̃ = (h̃ + T h̃)/2` of a family `h_{r,r'} : D_{N-r} ⟶ D_{r'}` of `A/U`. -/
def liftFamily (D : ChainComplex F.quot ℤ) (h : ∀ r r', D.X (N - r) ⟶ D.X r') :
    ∀ r r', (dualComplex A.inv N (objCx F D)).X r ⟶ (objCx F D).X r' :=
  (1 / 2 : ℚ) • (F.liftFam D h + transposeHomFamily A.inv N (F.liftFam D h))

variable {F} {D : ChainComplex F.quot ℤ} (h : ∀ r r', D.X (N - r) ⟶ D.X r')

lemma liftFamily_eq_zero {r r' : ℤ} (h₁ : h r r' = 0) (h₂ : h (N - r') (N - r) = 0) :
    F.liftFamily D h r r' = 0 := by
  simp [liftFamily, transposeHomFamily, liftFam, F.liftQuotHom_zero h₁, F.liftQuotHom_zero h₂]

lemma liftFamily_shape (hh : ∀ r r', ¬ (ComplexShape.down ℤ).Rel r' r → h r r' = 0) (r r' : ℤ)
    (hr : ¬ (ComplexShape.down ℤ).Rel r' r) : F.liftFamily D h r r' = 0 :=
  liftFamily_eq_zero h (hh r r' hr) (hh _ _ (by simp only [ComplexShape.down_Rel] at hr ⊢; omega))

/-- The lift is strictly symmetric. -/
lemma liftFamily_symm (hh : ∀ r r', ¬ (ComplexShape.down ℤ).Rel r' r → h r r' = 0) :
    transposeHomFamily A.inv N (F.liftFamily D h) = F.liftFamily D h := by
  rw [liftFamily, transposeHomFamily_smul, transposeHomFamily_add,
    transposeHomFamily_zeroCx (X := fun k ↦ (D.X k).as) (F.liftFam D h)
      fun r r' hr ↦ F.liftQuotHom_zero (hh r r' hr), add_comm]

/-- The lift of a symmetric family lifts it. -/
lemma map_liftFamily (hs : transposeHomFamily F.quot.inv N (C := D) (D := D) h = h) (r r' : ℤ) :
    F.proj.F.map (F.liftFamily D h r r') = h r r' := by
  have := F.proj_linear
  have e := congrFun (congrFun (F.projF.transposeHomFamily_map (N := N) (C := objCx F D)
    (F.liftFam D h)) r) r'
  have e' : (fun r r' ↦ F.proj.F.map (F.liftFam D h r r')) = h := by
    funext r r'; exact map_liftQuotHom _ _
  rw [e'] at e
  simp only [liftFamily, Pi.smul_apply, Pi.add_apply, Functor.map_smul, Functor.map_add, ← e]
  rw [show transposeHomFamily F.quot.inv N (C := F.projF.mapC (objCx F D))
    (D := F.projF.mapC (objCx F D)) h r r' = h r r' from congrFun (congrFun hs r) r',
    liftFam]
  erw [map_liftQuotHom]
  rw [← two_smul ℚ (h r r'), smul_smul]
  norm_num

variable (F N) in
/-- Relative lifting data from `A/U`: lifts of `d`, `j` and the symmetrized lift of `δφ`. -/
@[simps]
def RelLift.ofQuot (B : ChainComplex A ℤ) (φB : dualComplex A.inv N B ⟶ B)
    (D : ChainComplex F.quot ℤ) (top : ℤ) (hD : ∀ i k, top < i → D.d i k = 0)
    (j : F.projF.mapC B ⟶ D) (δφ : Homotopy (dualHom F.quot.inv N j ≫ F.projF.mapDual φB ≫ j) 0)
    (hδφ : IsSymmHomotopy F.quot.inv N δφ) : F.RelLift N where
  X r := (D.X r).as
  d i k := F.liftQuotHom (D.d i k)
  shape i k h := F.liftQuotHom_zero (D.shape i k h)
  d_comp_d i k l := by
    simpa using (F.proj_map_eq_iff (F.liftQuotHom (D.d i k) ≫ F.liftQuotHom (D.d k l)) 0).mp
      (by erw [Functor.map_comp, map_liftQuotHom, map_liftQuotHom, D.d_comp_d, Functor.map_zero])
  top := top
  d_eq_zero i k h := F.liftQuotHom_zero (hD i k h)
  B := B
  ψ r := φB.f r
  j r := F.liftQuotHom (j.f r)
  j_comm i k := (F.proj_map_eq_iff _ _).mp (by
    simp only [Functor.map_comp, map_liftQuotHom]
    exact j.comm i k)
  H := F.liftFamily D δφ.hom
  H_shape := liftFamily_shape δφ.hom δφ.zero
  H_comm r := (F.proj_map_eq_iff _ _).mp (by
    have hs : transposeHomFamily F.quot.inv N δφ.hom = δφ.hom := by
      rw [← transposeHomotopy_hom]; exact hδφ
    have := δφ.comm r
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel r (r - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (r + 1) r by simp)] at this
    simp only [Functor.map_comp, Functor.map_add, Casc.map_units_smul, F.proj.map_star,
      map_liftQuotHom, map_liftFamily δφ.hom hs]
    simpa using this)

/-- The represented interior of `ofQuot` is `D` (identity components). -/
def RelLift.ofQuotIso (B : ChainComplex A ℤ) (φB : dualComplex A.inv N B ⟶ B)
    (D : ChainComplex F.quot ℤ) (top : ℤ) (hD : ∀ i k, top < i → D.d i k = 0)
    (j : F.projF.mapC B ⟶ D) (δφ : Homotopy (dualHom F.quot.inv N j ≫ F.projF.mapDual φB ≫ j) 0)
    (hδφ : IsSymmHomotopy F.quot.inv N δφ) :
    (RelLift.ofQuot F N B φB D top hD j δφ hδφ).toSymLift.quotComplex ≅ D :=
  Hom.isoOfComponents (fun _ ↦ Iso.refl _) (fun i k _ ↦ by
    simp only [Iso.refl_hom, RelLift.toSymLift, RelLift.ofQuot_d]
    erw [id_comp, comp_id, map_liftQuotHom])

/-- **Relative honest lift** (plan (L2), boundary frozen).  Given an honest boundary
`(B, φ_B)` of `A`, and over `A/U` a complex `D` bounded above, a chain map `j : B ⟶ D` and a
symmetric relative structure `δφ : j^* φ_B j ≃ 0`, there are an honest complex `D''` of `A`, an
honest chain map `j'' : B ⟶ D''` and an honest symmetric relative structure
`δφ'' : j''^* φ_B j'' ≃ 0`, with an isomorphism `e : D'' ≅ D` in `A/U` carrying `j''` to `j` and
`δφ''` to `δφ`.  `D''`, `j''`, `δφ''` vanish wherever `D`, `j`, `δφ` (and its transpose) do. -/
theorem exists_relLift (B : ChainComplex A ℤ) (φB : dualComplex A.inv N B ⟶ B)
    (D : ChainComplex F.quot ℤ) (top : ℤ) (hD : ∀ i k, top < i → D.d i k = 0)
    (j : F.projF.mapC B ⟶ D) (δφ : Homotopy (dualHom F.quot.inv N j ≫ F.projF.mapDual φB ≫ j) 0)
    (hδφ : IsSymmHomotopy F.quot.inv N δφ) :
    ∃ (D'' : ChainComplex A ℤ) (j'' : B ⟶ D'')
      (δφ'' : Homotopy (dualHom A.inv N j'' ≫ φB ≫ j'') 0) (e : F.projF.mapC D'' ≅ D),
      IsSymmHomotopy A.inv N δφ'' ∧ F.projF.mapH j'' ≫ e.hom = j ∧
      (∀ r r', (dualHom F.quot.inv N e.hom).f r ≫ F.proj.F.map (δφ''.hom r r') ≫ e.hom.f r' =
        δφ.hom r r') ∧
      (∀ i k, D.d i k = 0 → D''.d i k = 0) ∧ (∀ r, j.f r = 0 → j''.f r = 0) ∧
      ∀ r r', δφ.hom r r' = 0 → δφ.hom (N - r') (N - r) = 0 → δφ''.hom r r' = 0 := by
  have hs : transposeHomFamily F.quot.inv N δφ.hom = δφ.hom := by
    rw [← transposeHomotopy_hom]; exact hδφ
  obtain ⟨c⟩ := (RelLift.ofQuot F N B φB D top hD j δφ hδφ).nonempty_cascade
  refine ⟨c.complex, c.jHom, c.relHomotopy φB fun _ ↦ rfl,
    c.toSymCascade.quotIso ≪≫ RelLift.ofQuotIso B φB D top hD j δφ hδφ, ?_, ?_, ?_,
    fun i k h ↦ c.toSymCascade.complex_d_eq_zero (F.liftQuotHom_zero h), fun r h ↦ ?_,
    fun r r' h₁ h₂ ↦ ?_⟩
  · unfold IsSymmHomotopy
    erw [transposeHomotopy_hom, RelLift.Cascade.relHomotopy_hom]
    exact c.relH_symm (liftFamily_symm δφ.hom δφ.zero).symm
  · ext r
    simp only [Iso.trans_hom, comp_f, InvFunctor.mapH]
    erw [c.quot_jHom_assoc r]
    simp only [RelLift.ofQuot_j, RelLift.ofQuotIso]
    erw [comp_id]
    exact F.map_liftQuotHom _
  · intro r r'
    have := c.quot_relH r r'
    simp only [Iso.trans_hom, dualHom_comp, comp_f, assoc, RelLift.ofQuotIso,
      dualHom_f] at this ⊢
    erw [F.quot.inv.star_id, id_comp, comp_id, this]
    exact map_liftFamily δφ.hom hs r r'
  · simp [F.liftQuotHom_zero h]; exact zero_comp
  · erw [RelLift.Cascade.relHomotopy_hom]
    simp [RelLift.Cascade.relH, liftFamily_eq_zero δφ.hom h₁ h₂];
      erw [zero_comp, comp_zero]

end KaroubiFiltration

/-! ### Lifting pairs on a frozen boundary -/

namespace KaroubiFiltration

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ} (L : F.QuotPoincare N)

/-- An honest strictly symmetric pair of `A` on the frozen boundary `L`, Poincaré modulo `U`:
the data of a `SymPair` over `A` whose relative duality holds in `A/U` (plan (L2)). -/
structure QuotPair where
  D : ChainComplex A ℤ
  pD : D ⟶ D
  pD_idem : pD ≫ pD = pD
  support : SupportedIn pD 0 (N + 1)
  j : L.C ⟶ D
  j_kar : L.p ≫ j ≫ pD = j
  δφ : Homotopy (dualHom A.inv N j ≫ L.φ ≫ j) 0
  δφ_kar : ∀ r r', (dualHom A.inv N pD).f r ≫ δφ.hom r r' ≫ pD.f r' = δφ.hom r r'
  symm : IsSymmHomotopy A.inv N δφ
  poincare : IsKarEquiv (dualHom F.quot.inv (N + 1) (coneMap (F.projF.mapH L.p) (F.projF.mapH pD)
    (comm_of_kar L.toQuot.p_idem (by rw [← Functor.map_comp, pD_idem])
      (by simp only [← Functor.map_comp, j_kar])))) (F.projF.mapH pD)
    (relDuality (F.projF.mapRel δφ))

/-- The image in `A/U`, a Poincaré pair with boundary `L.toQuot`. -/
@[simps]
def QuotPair.toQuot {L : F.QuotPoincare N} (X : F.QuotPair L) : SymPair F.quot.inv N where
  bd := L.toQuot
  D := F.projF.mapC X.D
  pD := F.projF.mapH X.pD
  pD_idem := by rw [← Functor.map_comp, X.pD_idem]
  support r hr := by
    show F.proj.F.map (X.pD.f r) = 0
    rw [X.support r hr, Functor.map_zero]
  j := F.projF.mapH X.j
  j_kar := by simp only [QuotPoincare.toQuot_p, ← Functor.map_comp, X.j_kar]
  δφ := F.projF.mapRel X.δφ
  δφ_kar r r' := by
    simp only [InvFunctor.mapRel_hom, dualHom_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, ← F.projF.map_star, ← Functor.map_comp]
    rw [← dualHom_f, X.δφ_kar]
  symm := by
    have e : (F.projF.mapRel X.δφ).hom = fun r r' ↦ F.proj.F.map (X.δφ.hom r r') :=
      funext₂ fun _ _ ↦ InvFunctor.mapRel_hom _ _ _ _
    have hs := X.symm
    rw [IsSymmHomotopy, transposeHomotopy_hom] at hs ⊢
    rw [e, F.projF.transposeHomFamily_map, hs]
  poincare := X.poincare

/-- **Relative honest lift of pairs** (plan (L2), boundary frozen).  Let `L` be a `QuotPoincare`
whose idempotent is `1` on `[0, N]`, and `Y` a Poincaré pair of `A/U` on `L.toQuot` whose interior
idempotent is `1` on `[0, N + 1]`.  Then `Y` is strictly isometric rel boundary to the image of a
honest pair `X` of `A` on `L` itself (same `L.C`, `L.φ`), Poincaré modulo `U`. -/
theorem exists_quotPair (hL : ∀ r, 0 ≤ r → r ≤ N → L.p.f r = 𝟙 _) (Y : SymPair F.quot.inv N)
    (hY : Y.bd = L.toQuot) (hpD : ∀ r, 0 ≤ r → r ≤ N + 1 → Y.pD.f r = 𝟙 _) :
    ∃ X : F.QuotPair L, (∀ r, 0 ≤ r → r ≤ N + 1 → X.pD.f r = 𝟙 _) ∧
      ∃ (f : X.toQuot.D ⟶ Y.D) (g : Y.D ⟶ X.toQuot.D), f ≫ g = X.toQuot.pD ∧ g ≫ f = Y.pD ∧
        X.toQuot.pD ≫ f ≫ Y.pD = f ∧
        X.toQuot.j ≫ f = eqToHom (congrArg SymPoincare.C hY.symm) ≫ Y.j ∧
        ∀ r r', (dualHom F.quot.inv N f).f r ≫ X.toQuot.δφ.hom r r' ≫ f.f r' = Y.δφ.hom r r' := by
  obtain ⟨bd, D, pD, pD_idem, support, j, j_kar, δφ, δφ_kar, symm, poincare⟩ := Y
  dsimp only at hY hpD ⊢
  subst hY
  have hp0 : ∀ r, ¬ (0 ≤ r ∧ r ≤ N + 1) → pD.f r = 0 := fun r h ↦ support r (by omega)
  have hjp : j ≫ pD = j := by
    conv_lhs => rw [← j_kar]
    rw [assoc, assoc, pD_idem, j_kar]
  -- the truncated interior `(D, p d)` and the lifted relative data on it
  let δφ' : Homotopy (dualHom F.quot.inv N (j ≫ karTruncTo pD pD_idem) ≫ F.projF.mapDual L.φ ≫
      (j ≫ karTruncTo pD pD_idem)) 0 :=
    homotopyCongr ((δφ.compRight (karTruncTo pD pD_idem)).compLeft
      (dualHom F.quot.inv N (karTruncTo pD pD_idem))) (by rw [dualHom_comp]; simp only [assoc]; rfl)
      (by simp)
  have hδ : ∀ r r', δφ'.hom r r' = δφ.hom r r' := fun r r' ↦ δφ_kar r r'
  have hδ' : ∀ a b, (¬ (0 ≤ N - a ∧ N - a ≤ N + 1) ∨ ¬ (0 ≤ b ∧ b ≤ N + 1)) →
      δφ'.hom a b = 0 := fun a b h ↦ by
    change (dualHom F.quot.inv N pD).f a ≫ δφ.hom a b ≫ pD.f b = 0
    rcases h with h | h
    · rw [dualHom_f, hp0 _ h, StrictInvolution.star_zero, zero_comp]
    · rw [hp0 _ h, comp_zero, comp_zero]
  have hsymm' : IsSymmHomotopy F.quot.inv N δφ' := by
    rw [IsSymmHomotopy, transposeHomotopy_hom] at symm ⊢
    rw [show δφ'.hom = δφ.hom from funext₂ hδ]
    exact symm
  obtain ⟨D'', j'', δφ'', e, hsym, hj, hconj, hdd, hj0, hH0⟩ := F.exists_relLift L.C L.φ
    (karTrunc pD pD_idem) (N + 1) (fun i k h ↦ by rw [karTrunc_d, hp0 i (by omega), zero_comp])
    (j ≫ karTruncTo pD pD_idem) δφ' hsymm'
  have hd'' : ∀ i k, ¬ (0 ≤ i ∧ i ≤ N + 1 ∧ 0 ≤ k ∧ k ≤ N + 1) → D''.d i k = 0 :=
    fun i k h ↦ hdd i k (by
      rw [karTrunc_d]
      by_cases hi : 0 ≤ i ∧ i ≤ N + 1
      · rw [pD.comm, hp0 k (by omega), comp_zero]
      · rw [hp0 i hi, zero_comp])
  set τ := degTrunc D'' 0 (N + 1) hd''
  have hjr : ∀ r, ¬ (0 ≤ r ∧ r ≤ N) → j''.f r = 0 := fun r h ↦ hj0 r (by
    have := congrArg (fun x ↦ x.f r) j_kar
    simp only [comp_f] at this
    rw [comp_f, ← this]
    change (F.proj.F.map (L.p.f r) ≫ _) ≫ _ = 0
    rw [L.support r (by omega), Functor.map_zero, zero_comp, zero_comp])
  have hHr : ∀ r r', (¬ (0 ≤ N - r ∧ N - r ≤ N + 1) ∨ ¬ (0 ≤ r' ∧ r' ≤ N + 1)) →
      δφ''.hom r r' = 0 := fun r r' h ↦ hH0 r r' (hδ' r r' h) (hδ' _ _ (by omega))
  have hτ : ∀ r, F.proj.F.map (τ.f r) = if 0 ≤ r ∧ r ≤ N + 1 then 𝟙 _ else 0 := fun r ↦ by
    by_cases h : 0 ≤ r ∧ r ≤ N + 1
    · rw [degTrunc_f_of_mem hd'' h, ite_eq_left h, CategoryTheory.Functor.map_id]
    · rw [degTrunc_f_of_not_mem hd'' h, ite_eq_right h, Functor.map_zero]
  have hjk : L.p ≫ j'' ≫ τ = j'' := by
    ext r
    simp only [comp_f]
    by_cases h : 0 ≤ r ∧ r ≤ N
    · rw [hL r h.1 h.2, degTrunc_f_of_mem hd'' ⟨h.1, by omega⟩, id_comp, comp_id]
    · rw [L.support r (by omega), zero_comp, hjr r h]
  have hfg : (e.hom ≫ karTruncFrom pD pD_idem) ≫ karTruncTo pD pD_idem ≫ e.inv =
      F.projF.mapH τ := by
    ext r
    simp only [comp_f, karTruncFrom_f, karTruncTo_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, hτ]
    split_ifs with h
    · rw [hpD r h.1 h.2]; erw [comp_id, id_comp]; exact iso_hom_inv_f e r
    · rw [hp0 r h]; simp
  have hgf : (karTruncTo pD pD_idem ≫ e.inv) ≫ e.hom ≫ karTruncFrom pD pD_idem = pD := by
    ext r; simp
  have hfk : F.projF.mapH τ ≫ (e.hom ≫ karTruncFrom pD pD_idem) ≫ pD =
      e.hom ≫ karTruncFrom pD pD_idem := by
    ext r
    simp only [comp_f, karTruncFrom_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, hτ,
      assoc, f_idem pD pD_idem]
    split_ifs with h
    · erw [id_comp]
    · rw [hp0 r h]; simp
  have hj' : F.projF.mapH j'' ≫ e.hom ≫ karTruncFrom pD pD_idem = j := by
    rw [← assoc, hj, assoc, karTruncTo_comp_from, hjp]
  have hconj' : ∀ r r', (dualHom F.quot.inv N (e.hom ≫ karTruncFrom pD pD_idem)).f r ≫
      F.proj.F.map (δφ''.hom r r') ≫ (e.hom ≫ karTruncFrom pD pD_idem).f r' = δφ.hom r r' := by
    intro r r'
    rw [dualHom_comp, comp_f, comp_f]
    simp only [assoc]
    rw [reassoc_of% hconj r r', hδ]
    exact δφ_kar r r'
  let X : F.QuotPair L :=
    { D := D''
      pD := τ
      pD_idem := degTrunc_idem hd''
      support := supportedIn_degTrunc hd''
      j := j''
      j_kar := hjk
      δφ := δφ''
      δφ_kar := fun r r' ↦ by
        by_cases h : (0 ≤ N - r ∧ N - r ≤ N + 1) ∧ (0 ≤ r' ∧ r' ≤ N + 1)
        · rw [dualHom_f, degTrunc_f_of_mem hd'' h.1, degTrunc_f_of_mem hd'' h.2]
          erw [A.inv.star_id]
          rw [id_comp, comp_id]
        · rw [hHr r r' (by tauto)]; simp
      symm := hsym
      poincare := isKarEquiv_relDuality_of_strict L.toQuot.p_idem pD_idem
        (by rw [← Functor.map_comp, degTrunc_idem hd'']) j_kar
        (by simp only [QuotPoincare.toQuot_p, ← Functor.map_comp, hjk]) δφ (F.projF.mapRel δφ'')
        L.toQuot.dualHom_p_comp_φ _ _ hfg hgf hfk hj' (fun r r' ↦ by
          have h₁ : (dualHom F.quot.inv N e.inv).f r ≫ (dualHom F.quot.inv N e.hom).f r = 𝟙 _ := by
            rw [← comp_f, ← dualHom_comp, e.hom_inv_id, dualHom_id, id_f]
          have hk : ∀ {Z} (x : D.X r' ⟶ Z), (dualHom F.quot.inv N (karTruncTo pD pD_idem)).f r ≫
              δφ.hom r r' ≫ (karTruncTo pD pD_idem).f r' ≫ x = δφ.hom r r' ≫ x :=
            fun x ↦ (reassoc_of% (δφ_kar r r')) x
          rw [InvFunctor.mapRel_hom, dualHom_comp, comp_f, comp_f]
          simp only [assoc]
          rw [hk, ← hδ, ← hconj r r']
          simp only [assoc]
          rw [reassoc_of% h₁, iso_hom_inv_f]
          erw [comp_id]) poincare }
  refine ⟨X, fun r h h' ↦ degTrunc_f_of_mem hd'' ⟨h, h'⟩, e.hom ≫ karTruncFrom pD pD_idem,
    karTruncTo pD pD_idem ≫ e.inv, hfg, hgf, hfk, ?_, fun r r' ↦ ?_⟩
  · rw [eqToHom_refl, id_comp]; exact hj'
  · rw [QuotPair.toQuot_δφ, InvFunctor.mapRel_hom]; exact hconj' r r'

end KaroubiFiltration

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.SignatureCobordism
section _Consolidated_002

@[expose] public section

/-!
# Cobordism invariance of `Sign_G` (L-theory module M9b)

`PermRep G S` has unitary biproducts (block sums, `PermRep.unitaryBicone`), so it is an `InvCat`
(`PermRep.invCat`; `Free(ℚ[G])` for `S = G`).

For an `(N+1)`-dimensional Poincaré pair `X = (j : C ⟶ D, (δφ, φ))` over `PermRep G S` with
`m = N - m`, the image `L` of `j^* : H^m(D, p_D) → H^m(C, p)` (`SymPair.lagrangian`) is a
`G`-invariant Lagrangian of the middle form of `∂X` ("half lives, half dies", issue I5):
* `L` is isotropic: `⟨j^* y, φ j^* y'⟩ = ⟨y, j φ j^* y'⟩` and `j φ j^* = dδφ + δφδ`;
* `L^⊥ ⊆ L` (`SymPair.mem_lagrangian_of_forall`): for `x ⊥ L`, `j φ x = dw` by Kronecker duality
  over `ℚ`; `ι x = (x, 0)` is a cocycle of `Cone(j)^{N+1-*}` with `Ψ ι x = -dw`, so the homotopy
  inverse of `Ψ` makes `ι p^* x` a coboundary of the cone, and exactness of
  `H^m(D) → H^m(C) → H^{m+1}(D, C)` on cochains (`PermRep.exists_of_bdInc_eq_d`) gives
  `p^* x = j^* β + δα`.

Hence `L = L^⊥`, `2 dim L = dim H^m(C, p)` (`SymPair.two_mul_finrank_lagrangian`) and
`Sign_G(∂X) = 0` for even `m` (`SymPair.sign_bd`).  Only `X.poincare` is used (no separate duality
statement for the pair).  `PermRep.signHom` is `Sign_G` on `Lconc (invCat G S) N` (`sign₄Hom` for
`N = 4`); its value at `1` is the ordinary signature (`signHom_cls_one`) and is unchanged by the
functor `PermRep.forget` to the trivial group, the identity on matrices
(`signHom_map_forget_one`; no factor `1 / |G|`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
open LinearMap (BilinForm)
open scoped Matrix

noncomputable section

namespace PermRep

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S]

section Biprod

@[simp] lemma add_val {X Y : PermRep G S} (f g : X ⟶ Y) : (f + g).1 = f.1 + g.1 := rfl

/-- The morphism sending the basis vector `(i, s)` to `(e i, s)`. -/
def ofFin {X Y : PermRep G S} (e : Fin X.rank → Fin Y.rank) : X ⟶ Y :=
  ⟨Matrix.of fun y x ↦ if y = (e x.1, x.2) then 1 else 0, fun g i s j t ↦ by
    simp [Prod.ext_iff, smul_left_cancel_iff]⟩

lemma ofFin_val {X Y : PermRep G S} (e : Fin X.rank → Fin Y.rank) (y : Y.Idx) (x : X.Idx) :
    (ofFin e).1 y x = if y = (e x.1, x.2) then 1 else 0 := rfl

lemma ofFin_comp_star_self {X Y : PermRep G S} {e : Fin X.rank → Fin Y.rank}
    (he : Function.Injective e) : ofFin e ≫ (inv G S).star (ofFin e) = 𝟙 X := by
  ext x x'
  simp only [comp_val, star_val, id_val, Matrix.mul_apply, Matrix.transpose_apply, ofFin_val,
    ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true, Matrix.one_apply]
  simp [Prod.ext_iff, he.eq_iff]

lemma ofFin_comp_star_eq_zero {X Y Z : PermRep G S} {e : Fin X.rank → Fin Z.rank}
    {e' : Fin Y.rank → Fin Z.rank} (h : ∀ i i', e i ≠ e' i') :
    ofFin e ≫ (inv G S).star (ofFin e') = 0 := by
  ext x x'
  simp only [comp_val, star_val, Matrix.mul_apply, Matrix.transpose_apply, ofFin_val,
    ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  simp [Prod.ext_iff, Ne.symm (h _ _)]

lemma sum_ofFin_val {X Y : PermRep G S} {e : Fin X.rank → Fin Y.rank} (he : Function.Injective e)
    (i : Fin X.rank) (s : S) (z : Y.Idx) :
    ∑ x : X.Idx, (ofFin e).1 (e i, s) x * (ofFin e).1 z x = if z = (e i, s) then 1 else 0 := by
  have h (x : X.Idx) : ((e i, s) = (e x.1, x.2)) ↔ (i, s) = x := by simp [Prod.ext_iff, he.eq_iff]
  simp only [ofFin_val, h, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]

lemma sum_ofFin_val_eq_zero {X Y : PermRep G S} {e : Fin X.rank → Fin Y.rank} {k : Fin Y.rank}
    (hk : ∀ i, e i ≠ k) (s : S) (z : Y.Idx) :
    ∑ x : X.Idx, (ofFin e).1 (k, s) x * (ofFin e).1 z x = 0 :=
  Finset.sum_eq_zero fun x _ ↦ by simp [ofFin_val, Prod.ext_iff, Ne.symm (hk _)]

lemma castAdd_ne_natAdd {a b : ℕ} (i : Fin a) (j : Fin b) : Fin.castAdd b i ≠ Fin.natAdd a j :=
  fun h ↦ by have := congrArg Fin.val h; simp at this; omega

variable (X Y : PermRep G S)

/-- The block sum `ℚ^{(a + b) × S}`. -/
abbrev blockSum : PermRep G S := ⟨X.rank + Y.rank⟩

lemma total : (inv G S).star (ofFin (Y := X.blockSum Y) (Fin.castAdd Y.rank)) ≫
      ofFin (Fin.castAdd Y.rank) + (inv G S).star (ofFin (Y := X.blockSum Y) (Fin.natAdd X.rank)) ≫
      ofFin (Fin.natAdd X.rank) = 𝟙 _ := by
  ext ⟨k, s⟩ z
  simp only [add_val, comp_val, star_val, id_val, Matrix.one_apply, Matrix.add_apply,
    Matrix.mul_apply, Matrix.transpose_apply]
  induction k using Fin.addCases with
  | left i =>
    rw [sum_ofFin_val (Fin.castAdd_injective _ _), sum_ofFin_val_eq_zero fun _ ↦
      (castAdd_ne_natAdd _ _).symm, add_zero]
    simp [eq_comm]
  | right i =>
    rw [sum_ofFin_val (Fin.natAdd_injective _ _), sum_ofFin_val_eq_zero fun _ ↦
      castAdd_ne_natAdd _ _, zero_add]
    simp [eq_comm]

/-- The block sum with the basis inclusions and their transposes: a unitary bicone. -/
def unitaryBicone : UnitaryBicone (inv G S) X Y where
  pt := X.blockSum Y
  fst := (inv G S).star (ofFin (Fin.castAdd Y.rank))
  snd := (inv G S).star (ofFin (Fin.natAdd X.rank))
  inl := ofFin (Fin.castAdd Y.rank)
  inr := ofFin (Fin.natAdd X.rank)
  inl_fst := ofFin_comp_star_self (Fin.castAdd_injective _ _)
  inl_snd := ofFin_comp_star_eq_zero castAdd_ne_natAdd
  inr_fst := ofFin_comp_star_eq_zero fun _ _ ↦ (castAdd_ne_natAdd _ _).symm
  inr_snd := ofFin_comp_star_self (Fin.natAdd_injective _ _)
  isBilimit := isBinaryBilimitOfTotal _ (total X Y)
  star_inl := rfl
  star_inr := rfl

instance : HasZeroObject (PermRep G S) :=
  ⟨⟨⟨0⟩, (IsZero.iff_id_eq_zero _).mpr (hom_ext (Matrix.ext fun i _ ↦ i.1.elim0))⟩⟩

instance : HasBinaryBiproducts (PermRep G S) :=
  ⟨fun X Y ↦ .mk ⟨_, (unitaryBicone X Y).isBilimit⟩⟩

instance : HasFiniteBiproducts (PermRep G S) := hasFiniteBiproducts_of_binary

end Biprod

variable (G S) in
/-- `PermRep G S` as a category with involution; for `S = G` this is `Free(ℚ[G])`. -/
@[reducible] def invCat : InvCat where
  carrier := PermRep G S
  inv := inv G S
  unitary X Y := ⟨unitaryBicone X Y⟩

section Exactness

open homotopyCofiber

variable {N : ℤ} {C D : ChainComplex (PermRep G S) ℤ} (j : C ⟶ D)

/-- The restriction `Cone(j)^{N+1-*} ⟶ D^{N+1-*}`, dual to `D ⟶ Cone(j)`. -/
abbrev coneRes : dualComplex (inv G S) (N + 1) (cone j) ⟶ dualComplex (inv G S) (N + 1) D :=
  dualHom (inv G S) (N + 1) (inr j)

/-- A degreewise retraction of `bdInc`. -/
def bdRet (r : ℤ) :
    (dualComplex (inv G S) (N + 1) (cone j)).X r ⟶ (dualComplex (inv G S) N C).X r :=
  r.negOnePow • (inv G S).star (inlX j (N - r) (N + 1 - r) (down_rel_sub N r))

/-- A degreewise section of `coneRes`. -/
def coneSec (r : ℤ) :
    (dualComplex (inv G S) (N + 1) D).X r ⟶ (dualComplex (inv G S) (N + 1) (cone j)).X r :=
  (inv G S).star (sndX j (N + 1 - r))

lemma bdInc_f_comp_bdRet (r : ℤ) : (bdInc j).f r ≫ bdRet (N := N) j r = 𝟙 _ := by
  simp [bdRet, smul_smul]

lemma bdInc_comp_coneRes : bdInc (J := inv G S) (N := N) j ≫ coneRes j = 0 := by
  ext r
  simp

lemma bdRet_comp_bdInc_add (r : ℤ) :
    bdRet (N := N) j r ≫ (bdInc j).f r + (coneRes j).f r ≫ coneSec j r = 𝟙 _ := by
  simp only [bdRet, coneSec, bdInc_f, dualHom_f, inr_f, Linear.units_smul_comp,
    Linear.comp_units_smul, smul_smul, Int.units_mul_self, one_smul]
  rw [← (inv G S).star_comp, ← (inv G S).star_comp, ← (inv G S).star_add,
    ← cone.id_X j _ _ (down_rel_sub N r)]
  exact (inv G S).star_id _

variable (N D) in
/-- The identification `(D^{N+1-*})_{m+1} = (D^{N-*})_m`. -/
def shiftIso (m : ℤ) :
    (dualComplex (inv G S) (N + 1) D).X (m + 1) ⟶ (dualComplex (inv G S) N D).X m :=
  (D.XIsoOfEq (by omega : N + 1 - (m + 1) = N - m)).hom

lemma shiftIso_comp_d (m : ℤ) :
    shiftIso N D m ≫ (dualComplex (inv G S) N D).d m (m - 1) =
      (dualComplex (inv G S) (N + 1) D).d (m + 1) m ≫
        (-(D.XIsoOfEq (by omega : N + 1 - m = N - (m - 1))).hom) := by
  simp [shiftIso, XIsoOfEq_star_d D (by omega : N + 1 - m = N - (m - 1))
    (by omega : N + 1 - (m + 1) = N - m), Int.negOnePow_succ]

lemma coneSec_d_bdRet (m : ℤ) :
    coneSec j (m + 1) ≫ (dualComplex (inv G S) (N + 1) (cone j)).d (m + 1) m ≫ bdRet j m =
      -(shiftIso N D m ≫ (dualHom (inv G S) N j).f m) := by
  have h₀ : N + 1 - (m + 1) = N - m := by omega
  have hi : (ComplexShape.down ℤ).Rel (N + 1 - m) (N + 1 - (m + 1)) := by simp; omega
  simp only [coneSec, bdRet, Linear.units_smul_comp, Linear.comp_units_smul,
    cone.star_sndX_d_assoc j _ _ hi, add_comp, assoc, cone.star_fstX_inlX' j hi (down_rel_sub N m),
    cone.star_sndX_inlX, comp_zero, add_zero, star_f_XIsoOfEq, dualHom_f, smul_smul]
  rw [Int.negOnePow_succ, mul_neg, Int.units_mul_self, Units.neg_smul, one_smul]
  rfl

/-- Exactness of `H^m(D) → H^m(C) → H^{m+1}(D, C)` on cochains: if `ι x` is a coboundary in
`Cone(j)^{N+1-*}`, then `x = j^* β + δ α` for a cocycle `β` of `D^{N-*}`. -/
lemma exists_of_bdInc_eq_d (m : ℤ) {x : ((dualComplex (inv G S) N C).X m).Sp}
    {z : ((dualComplex (inv G S) (N + 1) (cone j)).X (m + 1)).Sp}
    (h : toLin ((bdInc j).f m) x =
      toLin ((dualComplex (inv G S) (N + 1) (cone j)).d (m + 1) m) z) :
    ∃ β ∈ cycles (dualComplex (inv G S) N D) m, ∃ α, x =
      toLin ((dualHom (inv G S) N j).f m) β +
        toLin ((dualComplex (inv G S) N C).d (m + 1) m) α := by
  have hz : z = toLin ((bdInc j).f (m + 1)) (toLin (bdRet j (m + 1)) z) +
      toLin (coneSec j (m + 1)) (toLin ((coneRes j).f (m + 1)) z) := by
    rw [← toLin_comp, ← toLin_comp, ← toLin_add, bdRet_comp_bdInc_add, toLin_id]
  have hb : toLin ((dualComplex (inv G S) (N + 1) D).d (m + 1) m)
      (toLin ((coneRes j).f (m + 1)) z) = 0 := by
    rw [← toLin_comp, (coneRes j).comm, toLin_comp, ← h, ← toLin_comp, ← comp_f,
      bdInc_comp_coneRes, zero_f, toLin_zero]
  refine ⟨-toLin (shiftIso N D m) (toLin ((coneRes j).f (m + 1)) z), neg_mem ?_,
    toLin (bdRet j (m + 1)) z, ?_⟩
  · rw [cycles, LinearMap.mem_ker, ← toLin_comp, shiftIso_comp_d, toLin_comp, hb, map_zero]
  · have e₁ (a) : toLin (bdRet j m) (toLin ((dualComplex (inv G S) (N + 1) (cone j)).d (m + 1) m)
        (toLin ((bdInc j).f (m + 1)) a)) = toLin ((dualComplex (inv G S) N C).d (m + 1) m) a := by
      rw [toLin_comp_eq ((bdInc j).comm (m + 1) m), ← toLin_comp, bdInc_f_comp_bdRet, toLin_id]
    have e₂ (b) : toLin (bdRet j m) (toLin ((dualComplex (inv G S) (N + 1) (cone j)).d (m + 1) m)
        (toLin (coneSec j (m + 1)) b)) =
          -toLin ((dualHom (inv G S) N j).f m) (toLin (shiftIso N D m) b) := by
      rw [← toLin_comp, ← toLin_comp, coneSec_d_bdRet, toLin_neg, toLin_comp]
    have hx := congrArg (toLin (bdRet j m)) h
    rw [← toLin_comp, bdInc_f_comp_bdRet, toLin_id, hz, map_add, map_add, e₁, e₂] at hx
    rw [hx, map_neg, add_comm]

end Exactness

end PermRep

open PermRep

namespace SymPair

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S] {N : ℤ}
  (X : SymPair (inv G S) N) (m : ℤ)

/-- The restriction `j^* : H^m(D, p_D) → H^m(C, p)` to the boundary. -/
def restrict :
    karHomology (dualComplex (inv G S) N X.D) (dualHom (inv G S) N X.pD) m →ₗ[ℚ] X.bd.middle m :=
  karMap m (dualHom (inv G S) N X.j)
    (by rw [← dualHom_comp, ← dualHom_comp, X.j_comp_pD, X.p_comp_j])

/-- The Lagrangian `L = im(j^*) ⊆ H^m(C, p)`. -/
def lagrangian : Submodule ℚ (X.bd.middle m) :=
  LinearMap.range (X.restrict m)

lemma lagrangian_le_comap (g : G) :
    X.lagrangian m ≤ (X.lagrangian m).comap (X.bd.middleRep m g) := by
  rintro _ ⟨y, rfl⟩
  exact ⟨karRep _ _ m g y, karMap_karRep m _ _ g y⟩

variable (hm : m = N - m)

/-- `L` is isotropic: `⟨j^* y, φ j^* y'⟩ = ⟨y, j φ j^* y'⟩` and `j φ j^* = dδφ + δφδ`. -/
theorem lagrangian_isotropic :
    ∀ u ∈ X.lagrangian m, ∀ v ∈ X.lagrangian m, X.bd.middleForm m hm u v = 0 := by
  rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩
  obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  obtain ⟨y', rfl⟩ := Submodule.Quotient.mk_surjective _ v
  change pairing m hm X.bd.φ (toLin ((dualHom (inv G S) N X.j).f m) y.1)
    (toLin ((dualHom (inv G S) N X.j).f m) y'.1) = 0
  rw [← pairing_conj, pairing_homotopy m hm X.δφ y.2 y'.2, pairing_apply, zero_f, toLin_zero,
    dotProduct_zero]

/-- The cocycle `x` of `C^{N-*}` pairing trivially with `j^*` of all cocycles of `D^{N-*}` is
`j^*` of a cocycle modulo `karBoundaries`: `j φ x` is then a boundary `dw` (Kronecker duality), so
`(x, 0)` is a cocycle of `Cone(j)^{N+1-*}` with `Ψ(x, 0) = -dw`, hence `p^* x` is a coboundary
of the cone (`Ψ` is a Kar homotopy equivalence), and exactness gives `p^* x = j^* β + δα`. -/
theorem exists_sub_mem_karBoundaries {x : ((dualComplex (inv G S) N X.bd.C).X m).Sp}
    (hx : x ∈ cycles (dualComplex (inv G S) N X.bd.C) m)
    (h : ∀ y ∈ cycles (dualComplex (inv G S) N X.D) m,
      pairing m hm X.bd.φ (toLin ((dualHom (inv G S) N X.j).f m) y) x = 0) :
    ∃ y ∈ cycles (dualComplex (inv G S) N X.D) m, x - toLin ((dualHom (inv G S) N X.j).f m) y ∈
      karBoundaries (dualComplex (inv G S) N X.bd.C) (dualHom (inv G S) N X.bd.p) m := by
  obtain ⟨w, hw⟩ : ∃ w, toLin ((X.bd.φ ≫ X.j).f m) x = toLin (X.D.d (m + 1) m) w := by
    have key : ∀ u, (X.D.d (N - (m - 1)) (N - m)).1ᵀ *ᵥ u = 0 →
        toLin (eqToHom (congrArg X.D.X hm)) (toLin ((X.bd.φ ≫ X.j).f m) x) ⬝ᵥ u = 0 := by
      intro u hu
      have hy : u ∈ cycles (dualComplex (inv G S) N X.D) m := by
        rw [PermRep.cycles, LinearMap.mem_ker, dualComplex_d]
        erw [toLin_units_smul, toLin_apply, star_val, hu, smul_zero]
      have := h u hy
      simp only [pairing_apply, dualHom_f, toLin_star_dotProduct, ← toLin_comp] at this
      erw [assoc, ← comp_f, ← f_comp_eqToHom (X.bd.φ ≫ X.j) hm, toLin_comp] at this
      rwa [dotProduct_comm]
    obtain ⟨w, hw⟩ := exists_transpose_mulVec_eq _ key
    refine ⟨toLin (eqToHom (congrArg X.D.X (show N - (m - 1) = m + 1 by omega))) w, ?_⟩
    rw [Matrix.transpose_transpose, ← toLin_apply] at hw
    rw [← toLin_comp_eq (eqToHom_naturality₂ X.D.d (by omega) hm.symm), hw, toLin_eqToHom_trans,
      eqToHom_refl, toLin_id]
  obtain ⟨g, -, -, ⟨K⟩⟩ := X.poincare
  have hv : toLin ((dualComplex (inv G S) (N + 1) (cone X.j)).d m (m - 1))
      (toLin ((bdInc X.j).f m) x) = 0 := by
    rw [← toLin_comp, (bdInc X.j).comm, toLin_comp, LinearMap.mem_ker.mp hx, map_zero]
  have hΨ : toLin (X.Ψ.f m) (toLin ((bdInc X.j).f m) x) = -toLin (X.D.d (m + 1) m) w := by
    rw [← toLin_comp, ← comp_f, X.bdInc_comp_Ψ, neg_f_apply, toLin_neg, hw]
  have hc := congrArg (fun f ↦ toLin f (toLin ((bdInc X.j).f m) x)) (K.comm m)
  rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel m (m - 1) by simp),
    prevD_eq _ (show (ComplexShape.down ℤ).Rel (m + 1) m by simp)] at hc
  simp only [comp_f, toLin_add, toLin_comp, hv, map_zero, zero_add, hΨ, map_neg] at hc
  rw [← toLin_comp_eq (g.comm (m + 1) m)] at hc
  have hz : toLin ((bdInc X.j).f m) (toLin ((dualHom (inv G S) N X.bd.p).f m) x) =
      toLin ((dualComplex (inv G S) (N + 1) (cone X.j)).d (m + 1) m)
        (-toLin (g.f (m + 1)) w - toLin (K.hom m (m + 1)) (toLin ((bdInc X.j).f m) x)) := by
    rw [← toLin_comp, ← comp_f,
      ← bdInc_comp_dualHom_coneMap (comm_of_kar X.bd.p_idem X.pD_idem X.j_kar), comp_f,
      toLin_comp, map_sub, map_neg, hc]
    abel
  obtain ⟨β, hβ, α, hα⟩ := exists_of_bdInc_eq_d X.j m hz
  refine ⟨β, hβ, ?_⟩
  have e : x - toLin ((dualHom (inv G S) N X.j).f m) β =
      (x - toLin ((dualHom (inv G S) N X.bd.p).f m) x) +
        toLin ((dualComplex (inv G S) N X.bd.C).d (m + 1) m) α := by
    rw [hα]
    abel
  rw [e]
  refine add_mem (Submodule.mem_sup_right ?_) (Submodule.mem_sup_left ⟨α, rfl⟩)
  rw [LinearMap.mem_ker, map_sub, ← toLin_comp, ← comp_f, ← dualHom_comp, X.bd.p_idem, sub_self]

/-- Half lives, half dies: `L^⊥ ⊆ L`. -/
theorem mem_lagrangian_of_forall (u : X.bd.middle m)
    (h : ∀ v ∈ X.lagrangian m, X.bd.middleForm m hm v u = 0) : u ∈ X.lagrangian m := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  obtain ⟨y, hy, hxy⟩ := X.exists_sub_mem_karBoundaries m hm x.2 fun y hy ↦
    h _ ⟨Submodule.Quotient.mk ⟨y, hy⟩, rfl⟩
  refine ⟨Submodule.Quotient.mk ⟨y, hy⟩, (Submodule.Quotient.eq _).mpr ?_⟩
  rw [Submodule.mem_comap, ← neg_sub]
  exact neg_mem hxy

/-- `L = L^⊥` for the middle form of the boundary. -/
theorem orthogonal_lagrangian :
    (X.bd.middleForm m hm).orthogonal (X.lagrangian m) = X.lagrangian m :=
  le_antisymm (fun u hu ↦ X.mem_lagrangian_of_forall m hm u hu)
    fun u hu v hv ↦ X.lagrangian_isotropic m hm v hv u hu

include hm in
/-- `2 · dim L = dim H^m(C, p)`. -/
theorem two_mul_finrank_lagrangian :
    2 * Module.finrank ℚ (X.lagrangian m) = Module.finrank ℚ (X.bd.middle m) := by
  have h₁ := LinearMap.BilinForm.finrank_orthogonal (X.bd.middleForm_nondegenerate m hm)
    (X.lagrangian m)
  have h₂ := Submodule.finrank_le (X.lagrangian m)
  rw [X.orthogonal_lagrangian m hm] at h₁
  omega

/-- The boundary of a Poincaré pair has `Sign_G = 0`. -/
theorem sign_bd [Finite G] (he : Even m) : X.bd.sign m hm = 0 :=
  ratEquivariantSignature_eq_zero_of_isotropic (X.bd.isInvariantForm_middleForm m hm he)
    (X.lagrangian_le_comap m) (X.lagrangian_isotropic m hm) (X.two_mul_finrank_lagrangian m hm)

end SymPair

namespace SymPoincare

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S] [Finite G] {N : ℤ}
  (m : ℤ) (hm : m = N - m)

/-- A null-cobordant complex has `Sign_G = 0`. -/
theorem sign_eq_zero_of_nullCobordant {P : SymPoincare (inv G S) N} (hP : NullCobordant P)
    (he : Even m) : P.sign m hm = 0 := by
  obtain ⟨X, rfl⟩ := hP
  exact X.sign_bd m hm he

/-- Cobordism invariance of `Sign_G`. -/
theorem sign_eq_of_cobordant {P Q : SymPoincare (inv G S) N} (h : Cobordant P Q) (he : Even m) :
    P.sign m hm = Q.sign m hm := by
  obtain ⟨b, hb⟩ := h
  have := sign_eq_zero_of_nullCobordant m hm hb he
  rwa [sign_sum _ _ m hm _ he, sign_neg _ m hm he, add_neg_eq_zero] at this

end SymPoincare

section RatSign

variable {V₁ V₂ : Type*} [AddCommGroup V₁] [Module ℚ V₁] [FiniteDimensional ℚ V₁]
  [AddCommGroup V₂] [Module ℚ V₂] [FiniteDimensional ℚ V₂] {b₁ : BilinForm ℚ V₁}
  {b₂ : BilinForm ℚ V₂}

/-- The rational signature is an isometry invariant. -/
theorem ratSignature_congr (hb₁ : b₁.IsSymm) (hnd₁ : b₁.Nondegenerate) (hb₂ : b₂.IsSymm)
    (hnd₂ : b₂.Nondegenerate) (e : V₁ ≃ₗ[ℚ] V₂) (he : ∀ v w, b₂ (e v) (e w) = b₁ v w) :
    ratSignature b₂ = ratSignature b₁ := by
  have h := ratEquivariantSignature_congr (G := Unit) (ρ₁ := 1) (ρ₂ := 1)
    ⟨hb₁, hnd₁, fun _ _ _ ↦ rfl⟩ e (fun _ _ ↦ rfl) he
  have h₁ := ratEquivariantSignature_one (G := Unit) (ρ := 1) hb₁ hnd₁ fun _ _ _ ↦ rfl
  have h₂ := ratEquivariantSignature_one (G := Unit) (ρ := 1) hb₂ hnd₂ fun _ _ _ ↦ rfl
  exact_mod_cast h₂.symm.trans ((congrFun h 1).trans h₁)

end RatSign

namespace PermRep

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S] {N : ℤ}

variable (G S) in
/-- Forgetting the group: `PermRep G S → PermRep 1 S`, the identity on matrices. -/
@[simps]
def forget : invCat G S ⟶ invCat Unit S where
  F :=
    { obj X := ⟨X.rank⟩
      map f := ⟨f.1, fun _ _ _ _ _ ↦ rfl⟩
      map_id _ := rfl
      map_comp _ _ := rfl }
  additive := ⟨rfl⟩
  map_star _ := rfl

lemma toLin_eqToHom_map_forget (P : SymPoincare (inv G S) N) {a b : ℤ} (h : a = b)
    (v : ((dualComplex (inv G S) N P.C).X a).Sp) :
    toLin (eqToHom (congrArg (dualComplex (inv Unit S) N (P.map (forget G S)).C).X h)) v =
      toLin (eqToHom (congrArg (dualComplex (inv G S) N P.C).X h)) v := by
  subst h
  simp
  erw [toLin_id]

/-- Forgetting the group is the identity on `H^m(C, p)`. -/
def middleForget (P : SymPoincare (inv G S) N) (m : ℤ) :
    (P.map (forget G S)).middle m ≃ₗ[ℚ] P.middle m :=
  LinearEquiv.refl ℚ (P.middle m)

lemma middleForm_middleForget (P : SymPoincare (inv G S) N) (m : ℤ) (hm : m = N - m)
    (u v : (P.map (forget G S)).middle m) :
    P.middleForm m hm (middleForget P m u) (middleForget P m v) =
      (P.map (forget G S)).middleForm m hm u v := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ v
  change pairing m hm P.φ x.1 y.1 = pairing m hm (P.map (forget G S)).φ x.1 y.1
  erw [pairing_apply, pairing_apply, toLin_eqToHom_map_forget P hm]
  rfl

variable [Finite G]

/-- Forgetting the group does not change the signature at `1` (no factor `1 / |G|`). -/
theorem sign_map_forget_one (m : ℤ) (hm : m = N - m) (he : Even m)
    (P : SymPoincare (inv G S) N) : (P.map (forget G S)).sign m hm 1 = P.sign m hm 1 := by
  rw [SymPoincare.sign_one _ m hm he]
  erw [SymPoincare.sign_one _ m hm he]
  have h₁ := P.isInvariantForm_middleForm m hm he
  have h₂ := (P.map (forget G S)).isInvariantForm_middleForm m hm he
  exact congrArg _ (ratSignature_congr h₂.isSymm h₂.nondegenerate h₁.isSymm h₁.nondegenerate
    (middleForget P m) (middleForm_middleForget P m hm)).symm

/-- `Sign_G` descends to the concrete L-group (manuscript (3.1) on `L_N`, issue I5). -/
def signHom (m : ℤ) (hm : m = N - m) (he : Even m) : Lconc (invCat G S) N →+ (G → ℂ) :=
  Lconc.lift (fun P ↦ SymPoincare.sign P m hm) (fun P Q _ ↦ P.sign_sum Q m hm _ he)
    fun _ hP ↦ SymPoincare.sign_eq_zero_of_nullCobordant m hm hP he

@[simp]
lemma signHom_cls (m : ℤ) (hm : m = N - m) (he : Even m) (P : SymPoincare (invCat G S).inv N) :
    signHom m hm he (Lconc.cls P) = P.sign m hm :=
  Lconc.lift_cls _ _ _ P

/-- The value at `1` is the ordinary signature of the middle form. -/
theorem signHom_cls_one (m : ℤ) (hm : m = N - m) (he : Even m)
    (P : SymPoincare (invCat G S).inv N) :
    signHom m hm he (Lconc.cls P) 1 = ratSignature (P.middleForm m hm) := by
  rw [signHom_cls, P.sign_one m hm he]

/-- Naturality at `1` under forgetting the group: `Sign_1(U_* α)(1) = Sign_G(α)(1)`. -/
theorem signHom_map_forget_one (m : ℤ) (hm : m = N - m) (he : Even m)
    (x : Lconc (invCat G S) N) :
    signHom m hm he (Lconc.map (forget G S) x) 1 = signHom m hm he x 1 := by
  obtain ⟨P, rfl⟩ := Lconc.cls_surjective x
  rw [Lconc.map_cls, signHom_cls, signHom_cls]
  exact sign_map_forget_one m hm he P

/-- `Sign_G` on `L_4`, read off `H^2` (manuscript (3.1)). -/
abbrev sign₄Hom : Lconc (invCat G S) 4 →+ (G → ℂ) :=
  signHom 2 (by norm_num) even_two

end PermRep

end

end HSFormal.LTheory

end

end _Consolidated_002

-- Source: HSFormal.LTheory.Union
section _Consolidated_003

@[expose] public section

/-!
# Pairs with boundary in `U` become closed in `A/U`; excision (L-theory module M3)

* `SymPair.closedOfIsZero`: a Poincaré pair whose boundary objects vanish is a closed
  `(N+1)`-dimensional Poincaré complex `(D, p_D, δφ)`; `relTop_transpose` is `T δφ = δφ` in
  dimension `N + 1`.
* `SymPair.toClosed Φ`: the same after a duality-preserving functor `Φ` killing the boundary;
  `SymPair.toQuot F` for `Φ = A ⟶ A/U` ("a pair with boundary in `U` becomes closed in `A/U`",
  l. 217–237, the representative of H2) and `SymPair.bdLift F` (the boundary in `U`), with
  naturality under maps of filtrations (`toQuot_map`, `bdLift_map`).
* **R3** `isometric_toClosed`/`isometric_toQuot`(`_of_split`): a map `D ⟶ P` from the top of a
  pair into a closed complex which is an equivalence modulo `U` and preserves the structure
  modulo `U` is a homotopy isometry in `A/U`.

**Decision on unions.** The union `𝒰 = V_A ∪_P V_B` of l. 1045–1071 and its collapse
comparison l. 1059–1080 are *not* formalized: on the cubical route (simplicial-design F29, C8)
Lemma 4.1 is applied to the closed manifold complex `W` itself, whose image in `𝒬/𝒜_B` is
identified with the `A`-pair representative by R3, after which H2 computes the boundary.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

universe v v' u u'

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

section RelTopSymm

variable {B D : ChainComplex V ℤ} {j : B ⟶ D} {φ : dualComplex J N B ⟶ B}

@[reassoc]
lemma eqToHom_comp_star_homotopy_hom {X Y : ChainComplex V ℤ} {f g : X ⟶ Y} (H : Homotopy f g)
    (a b b' : ℤ) (h : b = b') :
    eqToHom (congrArg Y.X h) ≫ J.star (H.hom a b') = J.star (H.hom a b) := by
  subst h; simp

/-- A symmetric relative boundary gives a strictly symmetric top structure in dimension `N + 1`:
`T δφ = δφ` (Ranicki's `T` in dimension `N + 1`). -/
lemma relTop_transpose (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) (hH : IsSymmHomotopy J N H)
    (r : ℤ) : (r * (N + 1 - r)).negOnePow •
      (J.star (relTop H (N + 1 - r)) ≫ eqToHom (congrArg D.X (sub_sub_cancel (N + 1) r))) =
      relTop H r := by
  rw [IsSymmHomotopy, transposeHomotopy_hom] at hH
  have h := congrFun (congrFun hH (r - 1)) r
  rw [relTop_eq H (N - r) (N + 1 - r) (by omega), relTop, ← h]
  simp only [transposeHomFamily, bidual_hom_f, J.star_comp, XIsoOfEq, eqToIso.hom, star_eqToHom,
    Linear.comp_units_smul, smul_smul, assoc, eqToHom_trans]
  rw [eqToHom_comp_star_homotopy_hom_assoc H _ _ _ (by omega : N + 1 - r = N - (r - 1)),
    ← Int.negOnePow_add]
  congr 1
  exact negOnePow_eq_of_eq 0 (by ring)

end RelTopSymm

namespace SymPair

open homotopyCofiber

variable [HasBinaryBiproducts V] (X : SymPair J N)

section IsZero

variable (hZ : ∀ r, IsZero (X.bd.C.X r))
include hZ

lemma j_f_eq_zero (r : ℤ) : X.j.f r = 0 := (hZ r).eq_of_src _ _

/-- With vanishing boundary, the relative top `δφ` is a chain map `D^{N+1-*} ⟶ D` (l. 966). -/
@[simps]
def topHom : dualComplex J (N + 1) X.D ⟶ X.D where
  f r := X.top r
  comm' r r' h := by simp [X.top_comm r r' h, X.j_f_eq_zero hZ]

/-- With vanishing boundary, the projection `Cone(j) ⟶ D` is a chain map. -/
@[simps]
def coneSnd : cone X.j ⟶ X.D where
  f i := sndX X.j i
  comm' i i' h := by simp [d_sndX X.j i i' h, X.j_f_eq_zero hZ]

/-- With vanishing boundary, `inr : D ⟶ Cone(j)` is an isomorphism. -/
@[simps]
def coneIso : cone X.j ≅ X.D where
  hom := X.coneSnd hZ
  inv := inr X.j
  hom_inv_id := by
    ext i
    have h : fstX X.j i (i - 1) (by simp) = 0 := (hZ _).eq_of_tgt _ _
    rw [comp_f, id_f, cone.id_X X.j i (i - 1) (by simp), h]
    simp
  inv_hom_id := by ext; simp

lemma relDuality_eq_of_isZero : relDuality X.δφ = dualHom J (N + 1) (inr X.j) ≫ X.topHom hZ := by
  ext r
  simp [X.j_f_eq_zero hZ]

lemma inr_comp_coneIdem_comp_coneSnd :
    inr X.j ≫ X.coneIdem ≫ X.coneSnd hZ = X.pD := by
  ext; simp

/-- **A pair whose boundary vanishes is closed**: the top `(D, p_D, δφ)` is an
`(N+1)`-dimensional strictly symmetric Poincaré complex, since `Ψ = δφ ∘ inr^*` with
`inr : D ≅ Cone(j)`. -/
@[simps]
def closedOfIsZero : SymPoincare J (N + 1) where
  C := X.D
  p := X.pD
  p_idem := X.pD_idem
  support := X.support
  φ := X.topHom hZ
  φ_kar := by
    ext r
    simp only [comp_f, dualHom_f, topHom_f, top]
    rw [← assoc, star_comp_relTop X.δφ X.dualHom_pD_comp_δφ_hom, relTop, assoc,
      X.δφ_hom_comp_pD]
  symm := by
    ext r
    rw [transposeHom_f]
    exact relTop_transpose X.δφ X.symm r
  poincare := by
    have h := X.poincare.conjIso (dualIso J (N + 1) (X.coneIso hZ)).symm
    simp only [Iso.symm_inv, Iso.symm_hom, dualIso_hom, dualIso_inv, coneIso_hom, coneIso_inv,
      ← dualHom_comp, assoc, X.inr_comp_coneIdem_comp_coneSnd hZ] at h
    rw [isPoincare_iff]
    convert h using 1
    rw [relDuality_eq_of_isZero X hZ, ← assoc, ← dualHom_comp, ← X.coneIso_inv hZ,
      ← X.coneIso_hom hZ, Iso.inv_hom_id, dualHom_id, id_comp]

end IsZero

end SymPair

/-- Poincaré complexes with the same underlying Kar complex and structure are equal. -/
lemma SymPoincare.ext_of_φ {P Q : SymPoincare J N} (hC : P.C = Q.C) (hp : HEq P.p Q.p)
    (hφ : HEq P.φ Q.φ) : P = Q := by
  cases P; cases Q; cases hC; cases hp; cases hφ; rfl

/-- An isomorphism is a Kar equivalence between the identity idempotents. -/
lemma IsKarEquiv.of_isIso {X Y : ChainComplex V ℤ} (f : X ⟶ Y) [IsIso f] :
    IsKarEquiv (𝟙 X) (𝟙 Y) f :=
  ⟨inv f, by simp, ⟨Homotopy.ofEq (by simp)⟩, ⟨Homotopy.ofEq (by simp)⟩⟩

section ToClosed

variable [HasBinaryBiproducts V] {W : Type u'} [Category.{v'} W] [Preadditive W]
  [HasBinaryBiproducts W] {J' : StrictInvolution W}

namespace SymPair

variable (X : SymPair J N) (Φ : InvFunctor J J') (hZ : ∀ r, IsZero (Φ.F.obj (X.bd.C.X r)))

/-- **A pair whose boundary is killed by `Φ` becomes closed** (l. 230: "P has become zero"):
the image `(Φ D, Φ p_D, Φ δφ)` of the top is an `(N+1)`-dimensional Poincaré complex. -/
abbrev toClosed : SymPoincare J' (N + 1) := (X.map Φ).closedOfIsZero hZ

@[simp]
lemma map_top (r : ℤ) : (X.map Φ).top r = Φ.F.map (X.top r) :=
  InvFunctor.relTop_mapRel Φ X.δφ r

include hZ in
lemma toClosed_φ_f (r : ℤ) : (X.toClosed Φ hZ).φ.f r = Φ.F.map (X.top r) :=
  X.map_top Φ r

/-- `toClosed` is natural in the functor. -/
theorem toClosed_map {W' : Type*} [Category W'] [Preadditive W'] [HasBinaryBiproducts W']
    {J'' : StrictInvolution W'} (Ψ : InvFunctor J' J'')
    (hZ' : ∀ r, IsZero ((Φ.comp Ψ).F.obj (X.bd.C.X r))) :
    (X.toClosed Φ hZ).map Ψ = X.toClosed (Φ.comp Ψ) hZ' := by
  refine SymPoincare.ext_of_φ rfl HEq.rfl (heq_of_eq ?_)
  ext r
  simp only [InvFunctor.mapDual_f, toClosed_φ_f]
  rfl

/-- `toClosed` of a composite functor. -/
theorem toClosed_comp {W' : Type*} [Category W'] [Preadditive W'] [HasBinaryBiproducts W']
    {J'' : StrictInvolution W'} (Ψ : InvFunctor J' J'')
    (hZ' : ∀ r, IsZero ((Φ.comp Ψ).F.obj (X.bd.C.X r))) :
    X.toClosed (Φ.comp Ψ) hZ' = (X.map Φ).toClosed Ψ hZ' := by
  refine SymPoincare.ext_of_φ rfl HEq.rfl (heq_of_eq ?_)
  ext r
  erw [toClosed_φ_f, toClosed_φ_f, map_top]
  rfl

/-- **Excision isometry (R3)**, replacing the union of l. 1045–1080: if `i : D ⟶ P` from the
top of a pair into a closed complex becomes a Kar homotopy equivalence after `Φ`, and its cap
defect `i δφ i^* - φ_P` is killed by `Φ`, then `Φ P` is homotopy isometric to the closed complex
`X.toClosed Φ` (on the cubical route: `D_A ⟶ D_W` in `Q/𝒜_B`). -/
theorem isometric_toClosed (P : SymPoincare J (N + 1)) (i : X.D ⟶ P.C)
    (hi : X.pD ≫ i ≫ P.p = i) (hiso : IsKarEquiv (Φ.mapH X.pD) (Φ.mapH P.p) (Φ.mapH i))
    (hcap : ∀ r, Φ.F.map ((dualHom J (N + 1) i).f r ≫ X.top r ≫ i.f r) = Φ.F.map (P.φ.f r)) :
    SymPoincare.Isometric (X.toClosed Φ hZ) (P.map Φ) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := hiso
  refine ⟨⟨Φ.mapH i, g, ?_, hg, H₂, H₁, Homotopy.ofEq ?_⟩⟩
  · change Φ.mapH X.pD ≫ Φ.mapH i ≫ Φ.mapH P.p = Φ.mapH i
    simp only [← Functor.map_comp, hi]
  · ext r
    simp [← hcap, Φ.map_star]
    erw [HomologicalComplex.comp_f, toClosed_φ_f]
    rfl

end SymPair

end ToClosed

section Lift

variable (U : ObjectProperty V)

/-- A complex with objects in `U`, as a complex in the full subcategory. -/
@[simps]
def liftComplex (C : ChainComplex V ℤ) (h : ∀ r, U (C.X r)) :
    ChainComplex U.FullSubcategory ℤ where
  X r := ⟨C.X r, h r⟩
  d r r' := ObjectProperty.homMk (C.d r r')
  shape r r' hr := ObjectProperty.hom_ext _ (C.shape r r' hr)
  d_comp_d' r r' r'' _ _ := ObjectProperty.hom_ext _ (C.d_comp_d r r' r'')

variable {U}

@[simp]
lemma ObjectProperty.units_smul_hom {X Y : U.FullSubcategory} (u : ℤˣ) (f : X ⟶ Y) :
    (u • f).hom = u • f.hom := rfl

omit [Preadditive V] in
lemma ObjectProperty.eqToHom_hom {X Y : U.FullSubcategory} (h : X = Y) :
    (eqToHom h).hom = eqToHom (congrArg ObjectProperty.FullSubcategory.obj h) := by
  subst h; rfl

/-- Lift a family of maps between complexes in `U` to a chain map. -/
@[simps]
def liftHom {K L : ChainComplex U.FullSubcategory ℤ}
    (f : (U.ι.mapHomologicalComplex _).obj K ⟶ (U.ι.mapHomologicalComplex _).obj L) : K ⟶ L where
  f r := ObjectProperty.homMk (f.f r)
  comm' r r' _ := ObjectProperty.hom_ext _ (f.comm r r')

/-- The inclusion of `U` reflects homotopies. -/
def liftHomotopy {K L : ChainComplex U.FullSubcategory ℤ} {f g : K ⟶ L}
    (H : Homotopy ((U.ι.mapHomologicalComplex _).map f) ((U.ι.mapHomologicalComplex _).map g)) :
    Homotopy f g where
  hom i j := ObjectProperty.homMk (H.hom i j)
  zero i j h := ObjectProperty.hom_ext _ (H.zero i j h)
  comm i := ObjectProperty.hom_ext _ (by
    have h := H.comm i
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel i (i - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (i + 1) i by simp)] at h ⊢
    exact h)

variable (J U) in
/-- The restricted involution on `U` is the involution of `A.sub U`. -/
abbrev subInv : StrictInvolution U.FullSubcategory := subInvolution J U

/-- Lift a Poincaré complex with objects in `U` to the full subcategory `U`. -/
def SymPoincare.lift (P : SymPoincare J N) (h : ∀ r, U (P.C.X r)) : SymPoincare (subInv J U) N where
  C := liftComplex U P.C h
  p := liftHom P.p
  p_idem := by ext r; exact congrArg (fun f ↦ f.f r) P.p_idem
  support r hr := ObjectProperty.hom_ext _ (P.support r hr)
  φ := liftHom (L := liftComplex U P.C h) P.φ
  φ_kar := by ext r; exact congrArg (fun f ↦ f.f r) P.φ_kar
  symm := by
    ext r
    have h' := congrArg (fun f ↦ f.f r) P.symm
    simp only [transposeHom_f] at h' ⊢
    simp
    exact h'
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := P.poincare
    exact ⟨liftHom (K := liftComplex U P.C h) ψ, by ext r; exact congrArg (fun f ↦ f.f r) hψ,
      ⟨liftHomotopy H₁⟩, ⟨liftHomotopy H₂⟩⟩

/-- Including the lift recovers the complex. -/
@[simp]
lemma SymPoincare.map_lift (P : SymPoincare J N) (h : ∀ r, U (P.C.X r)) :
    (P.lift h).map ⟨U.ι, fun _ ↦ rfl⟩ = P := rfl

end Lift

section Quot

variable {A : InvCat} (F : KaroubiFiltration A)

/-- Objects of `U` vanish in `A/U`. -/
lemma KaroubiFiltration.isZero_proj_obj {Y : A} (hY : F.U Y) : IsZero (F.proj.F.obj Y) := by
  rw [IsZero.iff_id_eq_zero, ← F.proj.F.map_id, ← F.proj.F.map_zero]
  exact (F.proj_map_eq_iff _ _).mpr (by simpa using FactorsThrough.of_mem hY (𝟙 Y) (𝟙 Y))

/-- A split mono whose complement lies in `U` becomes an isomorphism in `A/U`. -/
lemma KaroubiFiltration.isIso_proj_map {Y Z : A} (f : Y ⟶ Z) (t : Z ⟶ Y) (h₁ : f ≫ t = 𝟙 Y)
    (h₂ : FactorsThrough F.U (𝟙 Z - t ≫ f)) : IsIso (F.proj.F.map f) :=
  ⟨F.proj.F.map t, by rw [← F.proj.F.map_comp, h₁, F.proj.F.map_id],
    by rw [← F.proj.F.map_comp, ← F.proj.F.map_id]; exact ((F.proj_map_eq_iff _ _).mpr h₂).symm⟩

namespace SymPair

variable (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r))

/-- **`P.toQuot`** (design §3, H2): a Poincaré pair whose boundary lies in `U` represents the
closed `(N+1)`-dimensional complex `(D, p_D, δφ)` in `A/U` (l. 217–237, [CP95, proof of
Thm. 4.1]). -/
abbrev toQuot : SymPoincare F.quot.inv (N + 1) :=
  X.toClosed F.proj fun r ↦ F.isZero_proj_obj (hU r)

/-- **`P.bdLift`** (design §3, H2): the boundary of a pair with boundary in `U`, as a
Poincaré complex in `U`. -/
abbrev bdLift : SymPoincare F.sub.inv N := X.bd.lift hU

@[simp]
lemma map_incl_bdLift : (X.bdLift F hU).map F.incl = X.bd := rfl

/-- **Excision isometry (R3)** in `A/U`: a map `i : D ⟶ P` into a closed complex which is a
Kar equivalence in `A/U` and whose cap defect `i δφ i^* - φ_P` factors through `U` (on the
cubical route: `D_A ⟶ D_W`, with cokernel and defect `B`-supported) identifies `[P]` with the
pair representative `X.toQuot` in `A/U`. -/
theorem isometric_toQuot (P : SymPoincare A.inv (N + 1)) (i : X.D ⟶ P.C)
    (hi : X.pD ≫ i ≫ P.p = i)
    (hiso : IsKarEquiv (F.proj.mapH X.pD) (F.proj.mapH P.p) (F.proj.mapH i))
    (hcap : ∀ r, FactorsThrough F.U ((dualHom A.inv (N + 1) i).f r ≫ X.top r ≫ i.f r - P.φ.f r)) :
    SymPoincare.Isometric (X.toQuot F hU) (P.map F.proj) :=
  X.isometric_toClosed _ _ P i hi hiso fun r ↦ (F.proj_map_eq_iff _ _).mpr (hcap r)

/-- **R3 for based complexes**: with identity idempotents, `i : D ⟶ P` degreewise split by
`t` with complement in `U` (`1 - t i` factors through `U`) and cap defect in `U`. -/
theorem isometric_toQuot_of_split (P : SymPoincare A.inv (N + 1)) (i : X.D ⟶ P.C)
    (hpD : X.pD = 𝟙 _) (hp : P.p = 𝟙 _) (t : ∀ r, P.C.X r ⟶ X.D.X r)
    (ht : ∀ r, i.f r ≫ t r = 𝟙 _) (hc : ∀ r, FactorsThrough F.U (𝟙 _ - t r ≫ i.f r))
    (hcap : ∀ r, FactorsThrough F.U ((dualHom A.inv (N + 1) i).f r ≫ X.top r ≫ i.f r - P.φ.f r)) :
    SymPoincare.Isometric (X.toQuot F hU) (P.map F.proj) := by
  refine X.isometric_toQuot F hU P i (by simp [hpD, hp]) ?_ hcap
  have : ∀ r, IsIso ((F.proj.mapH i).f r) := fun r ↦ F.isIso_proj_map _ (t r) (ht r) (hc r)
  have := Hom.isIso_of_components (F.proj.mapH i)
  rw [hpD, hp, InvFunctor.mapH, CategoryTheory.Functor.map_id, InvFunctor.mapH,
    CategoryTheory.Functor.map_id]
  exact IsKarEquiv.of_isIso _

variable {B : InvCat} {F' : KaroubiFiltration B} (Φ : FiltrationHom F F')

/-- Naturality of the pair representative under maps of filtrations (with H1's
`bdry_natural`, this is how Lemma 4.1 passes through the excision (4.3)). -/
theorem toQuot_map (hU' : ∀ r, F'.U ((X.map Φ.toHom).bd.C.X r)) :
    (X.toQuot F hU).map Φ.quot = (X.map Φ.toHom).toQuot F' hU' :=
  (toClosed_map X F.proj _ Φ.quot fun r ↦ F'.isZero_proj_obj (hU' r)).trans
    (toClosed_comp X Φ.toHom F'.proj fun r ↦ F'.isZero_proj_obj (hU' r))

/-- Naturality of the boundary lift under maps of filtrations. -/
theorem bdLift_map (hU' : ∀ r, F'.U ((X.map Φ.toHom).bd.C.X r)) :
    (X.bdLift F hU).map Φ.sub = (X.map Φ.toHom).bdLift F' hU' := rfl

end SymPair

end Quot

end

end HSFormal.LTheory

end

end _Consolidated_003

-- Source: HSFormal.LTheory.BoundaryPoincare
section _Consolidated_004

@[expose] public section

/-!
# The boundary of a Poincaré pair is Poincaré (R1)

[Ran80I, Prop. 3.4] for pairs `(j : C ⟶ D, (δφ, φ))` with `j` degreewise split (the case of
the cubical route: inclusions of based subcomplexes), proved by R2 on the strict ladder

  `0 ⟶ R^{N-*} ⟶ D^{N-*} ⟶ C^{N-*} ⟶ 0`  (dual of `0 ⟶ C ⟶ D ⟶ R ⟶ 0`)
  `0 ⟶ Σ⁻¹D ⟶ Σ⁻¹Cone(j) ⟶ C ⟶ 0`

with vertical maps `Σ⁻¹(Ψ q^*)`, `Σ⁻¹(TΨ)` and `-φ` (desuspension avoids index casts on `C`;
the squares commute strictly by `Tφ = φ` and `T δφ = δφ`).

* `boundaryHomotopyEquiv`, `isPoincare_of_degreewiseSplit`: R1.
* `SymPair.ofSplit`: based pairs (identity idempotents) whose relative duality map is an
  equivalence are `SymPair`s, the boundary being Poincaré by R1 (l. 1084).
* `isKarEquiv_relDuality_of_split`: `Ψ` is an equivalence iff the relative cap `Ψ q^*` is.
* `isKarEquiv_left`/`isKarEquiv_right`: R2 in `IsKarEquiv` form.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V]

section Desusp

variable {K L : ChainComplex V ℤ}

/-- The desuspension `Σ⁻¹K`: `(Σ⁻¹K)_n = K_{n+1}`, `d = -d`. -/
@[simps, reducible]
def desusp (K : ChainComplex V ℤ) : ChainComplex V ℤ where
  X n := K.X (n + 1)
  d n n' := -K.d (n + 1) (n' + 1)
  shape n n' h := by
    rw [K.shape, neg_zero]
    simp only [ComplexShape.down_Rel] at h ⊢
    omega
  d_comp_d' n n' n'' _ _ := by simp

/-- The desuspension of a chain map. -/
@[simps]
def desuspMap (f : K ⟶ L) : desusp K ⟶ desusp L where
  f n := f.f (n + 1)

@[simp]
lemma desuspMap_comp {M : ChainComplex V ℤ} (f : K ⟶ L) (g : L ⟶ M) :
    desuspMap (f ≫ g) = desuspMap f ≫ desuspMap g := rfl

@[simp]
lemma desuspMap_id (K : ChainComplex V ℤ) : desuspMap (𝟙 K) = 𝟙 _ := rfl

/-- The desuspension of a homotopy. -/
def desuspHomotopy {f g : K ⟶ L} (H : Homotopy f g) : Homotopy (desuspMap f) (desuspMap g) where
  hom n m := -H.hom (n + 1) (m + 1)
  zero n m h := by
    rw [H.zero, neg_zero]
    simp only [ComplexShape.down_Rel] at h ⊢
    omega
  comm n := by
    rw [dNext_eq _ (down_rel_pred n), prevD_eq _ (down_rel_succ n)]
    have h := homotopy_comm H (n + 1) (n - 1 + 1) (n + 1 + 1) (by simp) (by simp)
    simp only [desuspMap_f, neg_comp, comp_neg, neg_neg, h]

/-- The desuspension of a homotopy equivalence. -/
@[simps]
def desuspHomotopyEquiv (e : HomotopyEquiv K L) : HomotopyEquiv (desusp K) (desusp L) where
  hom := desuspMap e.hom
  inv := desuspMap e.inv
  homotopyHomInvId := homotopyCongr (desuspHomotopy e.homotopyHomInvId) rfl rfl
  homotopyInvHomId := homotopyCongr (desuspHomotopy e.homotopyInvHomId) rfl rfl

/-- The sign change `f ↦ -f` of a homotopy equivalence. -/
@[simps]
def HomotopyEquiv.negHom {X Y : ChainComplex V ℤ} (e : HomotopyEquiv X Y) : HomotopyEquiv X Y where
  hom := -e.hom
  inv := -e.inv
  homotopyHomInvId := homotopyCongr e.homotopyHomInvId (by simp) rfl
  homotopyInvHomId := homotopyCongr e.homotopyInvHomId (by simp) rfl

/-- A homotopy equivalence whose underlying map is replaced by a homotopic one. -/
@[simps]
def HomotopyEquiv.ofHomotopy {X Y : ChainComplex V ℤ} (e : HomotopyEquiv X Y) {f : X ⟶ Y}
    (H : Homotopy e.hom f) : HomotopyEquiv X Y where
  hom := f
  inv := e.inv
  homotopyHomInvId := (H.symm.compRight e.inv).trans e.homotopyHomInvId
  homotopyInvHomId := (H.symm.compLeft e.inv).trans e.homotopyInvHomId

variable (J : StrictInvolution V) (N : ℤ)

/-- `K^{N-*} ≅ Σ⁻¹ K^{N+1-*}`. -/
def dualDesuspIso (K : ChainComplex V ℤ) : dualComplex J N K ≅ desusp (dualComplex J (N + 1) K) :=
  Hom.isoOfComponents (fun n ↦ K.XIsoOfEq (by omega : N - n = N + 1 - (n + 1))) (fun n n' h ↦ by
    simp only [ComplexShape.down_Rel] at h
    simp only [Linear.units_smul_comp, Linear.comp_units_smul,
      Int.negOnePow_succ, Units.neg_smul, neg_neg]
    congr 1
    exact XIsoOfEq_star_d K (by omega) (by omega))

@[simp]
lemma dualDesuspIso_hom_f (K : ChainComplex V ℤ) (n : ℤ) :
    (dualDesuspIso J N K).hom.f n = (K.XIsoOfEq (by omega : N - n = N + 1 - (n + 1))).hom := rfl

@[reassoc]
lemma dualHom_comp_dualDesuspIso_hom (f : K ⟶ L) :
    dualHom J N f ≫ (dualDesuspIso J N K).hom =
      (dualDesuspIso J N L).hom ≫ desuspMap (dualHom J (N + 1) f) := by
  ext n
  simp only [comp_f, dualHom_f, dualDesuspIso_hom_f, desuspMap_f]
  exact star_f_XIsoOfEq f (by omega)

end Desusp

section BottomRow

variable [HasBinaryBiproducts V] {C D : ChainComplex V ℤ} (j : C ⟶ D)

/-- `Σ⁻¹Cone(j) ⟶ C`, `(x, c) ↦ c`. -/
@[simps]
def coneFst : desusp (cone j) ⟶ C where
  f n := fstX j (n + 1) n (down_rel_succ n)
  comm' n n' h := by
    obtain rfl : n = n' + 1 := by simp at h; omega
    simp [d_fstX j (n' + 1 + 1) (n' + 1) n' (down_rel_succ _) (down_rel_succ _)]

/-- The degreewise split sequence `0 ⟶ Σ⁻¹D ⟶ Σ⁻¹Cone(j) ⟶ C ⟶ 0`. -/
@[simps]
def coneSplit : DegreewiseSplit (desuspMap (inr j)) (coneFst j) where
  t n := sndX j (n + 1)
  s n := inlX j n (n + 1) (down_rel_succ n)
  it n := by simp
  sq n := by simp
  total n := by
    dsimp
    exact (add_comm _ _).trans (cone.id_X j (n + 1) n (down_rel_succ n)).symm

variable {j}

lemma inrX_eqToHom_fstX {a b k : ℤ} (h : a = b) (h' : (cone j).X a = (cone j).X b)
    (hb : (ComplexShape.down ℤ).Rel b k) :
    inrX j a ≫ eqToHom h' ≫ fstX j b k hb = 0 := by
  subst h; simp

lemma inlX_eqToHom_fstX {c a b k : ℤ} (hc : (ComplexShape.down ℤ).Rel a c) (h : a = b)
    (h' : (cone j).X a = (cone j).X b) (hb : (ComplexShape.down ℤ).Rel b k) :
    inlX j c a hc ≫ eqToHom h' ≫ fstX j b k hb =
      eqToHom (congrArg C.X (by simp at hc hb; omega : c = k)) := by
  subst h
  obtain rfl : c = k := by simp at hc hb; omega
  simp

end BottomRow

section R1

variable [HasBinaryBiproducts V] {J : StrictInvolution V} {N : ℤ} {C D R : ChainComplex V ℤ}
  {j : C ⟶ D} {q : D ⟶ R} (S : DegreewiseSplit j q) {φ : dualComplex J N C ⟶ C}
  (δφ : Homotopy (dualHom J N j ≫ φ ≫ j) 0)

omit [HasBinaryBiproducts V] in
include S in
@[reassoc (attr := simp)]
lemma star_q_star_j (n : ℤ) : J.star (q.f n) ≫ J.star (j.f n) = 0 := by
  rw [← J.star_comp, S.i_q, J.star_zero]

/-- The left square of the ladder, in dimension `N + 1`: `q^* ∘ TΨ = inr ∘ Ψ ∘ (Cone(j) ⟶ R)^*`. -/
lemma dualHom_comp_transposeHom_relDuality (hδφ : IsSymmHomotopy J N δφ) :
    dualHom J (N + 1) q ≫ transposeHom J (N + 1) (relDuality δφ) =
      dualHom J (N + 1) (coneToCoker S) ≫ relDuality δφ ≫ inr j := by
  ext n
  simp [transposeHom_f, J.star_comp, J.star_add, comp_add, add_comp, star_q_star_j_assoc S]
  rw [← relTop_transpose δφ hδφ n]
  simp

omit [HasBinaryBiproducts V] in
lemma XIsoOfEq_star_star_eqToHom {a b n : ℤ} (h : a = b) (h₁ : C.X (N - b) = C.X n)
    (h₂ : C.X (N - a) = C.X n) :
    (D.XIsoOfEq h).hom ≫ J.star (j.f b) ≫ J.star (φ.f b) ≫ eqToHom h₁ =
      J.star (j.f a) ≫ J.star (φ.f a) ≫ eqToHom h₂ := by
  subst h; simp

/-- The right square of the ladder: `Σ⁻¹(TΨ)` followed by `Σ⁻¹Cone(j) ⟶ C` is `-φ j^*`. -/
lemma dualDesuspIso_comp_transposeHom_relDuality (hφ : IsStrictSymm J N φ) :
    (dualDesuspIso J N D).hom ≫ desuspMap (transposeHom J (N + 1) (relDuality δφ)) ≫ coneFst j =
      dualHom J N j ≫ (-φ) := by
  ext n
  have hφn := congrArg (fun f ↦ f.f n) hφ
  simp only [transposeHom_f] at hφn
  simp [transposeHom_f, J.star_comp, J.star_add, comp_add, add_comp]
  rw [inrX_eqToHom_fstX (by omega), inlX_eqToHom_fstX _ (by omega), ← hφn, comp_zero, comp_zero,
    smul_zero, zero_add, XIsoOfEq_star_star_eqToHom (h₂ := congrArg C.X (by omega)), smul_smul,
    ← Int.negOnePow_add,
    negOnePow_eq_of_eq (N - n)
      (show (n + 1) * (N - n) + (N - n + 1) = n * (N - n) + 1 + 2 * (N - n) by ring),
    Int.negOnePow_succ]
  simp

/-- **R1** ([Ran80I, Prop. 3.4], degreewise split case): for a pair `(j : C ⟶ D, (δφ, φ))`
with `j` degreewise split (cokernel `R`), if the relative duality map
`Ψ : Cone(j)^{N+1-*} ⟶ D` is a homotopy equivalence, then so is the boundary
`φ : C^{N-*} ⟶ C`.  Proof: two-out-of-three (`homotopyEquivRight`) on the strict ladder from
`0 ⟶ R^{N-*} ⟶ D^{N-*} ⟶ C^{N-*} ⟶ 0` to `0 ⟶ Σ⁻¹D ⟶ Σ⁻¹Cone(j) ⟶ C ⟶ 0` with vertical maps
`Σ⁻¹(Ψ ∘ (Cone(j) ⟶ R)^*)`, `Σ⁻¹(TΨ)` and `-φ`. -/
def boundaryHomotopyEquiv (hφ : IsStrictSymm J N φ) (hδφ : IsSymmHomotopy J N δφ)
    (eΨ : HomotopyEquiv (dualComplex J (N + 1) (cone j)) D) (heΨ : eΨ.hom = relDuality δφ) :
    HomotopyEquiv (dualComplex J N C) C :=
  HomotopyEquiv.negHom <| homotopyEquivRight (S.dual J N) (coneSplit j)
    ((HomotopyEquiv.ofIso (dualDesuspIso J N R)).trans (desuspHomotopyEquiv
      ((dualHomotopyEquiv J (N + 1) (coneToCokerEquiv S)).trans eΨ)))
    ((HomotopyEquiv.ofIso (dualDesuspIso J N D)).trans (desuspHomotopyEquiv
      ((dualHomotopyEquiv J (N + 1) eΨ).trans (HomotopyEquiv.ofIso (bidual J (N + 1) (cone j))))))
    (-φ) (by
      dsimp only [HomotopyEquiv.trans, HomotopyEquiv.ofIso]
      simp only [desuspHomotopyEquiv_hom, dualHomotopyEquiv_hom]
      simp only [heΨ, dualHom_comp_dualDesuspIso_hom_assoc, assoc, ← desuspMap_comp]
      congr 2
      exact dualHom_comp_transposeHom_relDuality S δφ hδφ) (by
      dsimp only [HomotopyEquiv.trans, HomotopyEquiv.ofIso]
      simp only [desuspHomotopyEquiv_hom, dualHomotopyEquiv_hom]
      simp only [heΨ, assoc]
      exact (dualDesuspIso_comp_transposeHom_relDuality δφ hφ).symm)

@[simp]
lemma boundaryHomotopyEquiv_hom (hφ : IsStrictSymm J N φ) (hδφ : IsSymmHomotopy J N δφ)
    (eΨ : HomotopyEquiv (dualComplex J (N + 1) (cone j)) D) (heΨ : eΨ.hom = relDuality δφ) :
    (boundaryHomotopyEquiv S δφ hφ hδφ eΨ heΨ).hom = φ := by
  simp [boundaryHomotopyEquiv]

omit [HasBinaryBiproducts V] in
/-- With identity idempotents, a Kar equivalence is a homotopy equivalence. -/
lemma isKarEquiv_id_iff {X Y : ChainComplex V ℤ} (f : X ⟶ Y) :
    IsKarEquiv (𝟙 X) (𝟙 Y) f ↔ ∃ e : HomotopyEquiv X Y, e.hom = f :=
  ⟨fun ⟨g, _, ⟨H₁⟩, ⟨H₂⟩⟩ ↦ ⟨⟨f, g, H₂, H₁⟩, rfl⟩,
    fun ⟨e, he⟩ ↦ he ▸ ⟨e.inv, by simp, ⟨e.homotopyInvHomId⟩, ⟨e.homotopyHomInvId⟩⟩⟩

include S in
/-- **R1**, `IsPoincare` form: the boundary of a degreewise split pair with identity idempotents
whose relative duality map is an equivalence is Poincaré. -/
theorem isPoincare_of_degreewiseSplit (hφ : IsStrictSymm J N φ) (hδφ : IsSymmHomotopy J N δφ)
    (hΨ : IsKarEquiv (𝟙 _) (𝟙 D) (relDuality δφ)) : IsPoincare J N (𝟙 C) φ := by
  obtain ⟨eΨ, he⟩ := (isKarEquiv_id_iff _).mp hΨ
  rw [isPoincare_iff, dualHom_id]
  exact (isKarEquiv_id_iff _).mpr ⟨_, boundaryHomotopyEquiv_hom S δφ hφ hδφ eΨ he⟩

include S in
/-- For degreewise split `j`, the relative duality map `Ψ` is an equivalence as soon as the
relative cap `Ψ q^* : R^{N+1-*} ⟶ D` is (l. 1015: "`Ψq^*` is precisely cap from relative
cochains to absolute chains"). -/
theorem isKarEquiv_relDuality_of_split
    (h : IsKarEquiv (𝟙 _) (𝟙 D) (dualHom J (N + 1) (coneToCoker S) ≫ relDuality δφ)) :
    IsKarEquiv (𝟙 _) (𝟙 D) (relDuality δφ) := by
  obtain ⟨e, he⟩ := (isKarEquiv_id_iff _).mp h
  let e' := (dualHomotopyEquiv J (N + 1) (coneToCokerEquiv S)).symm.trans e
  have H : Homotopy e'.hom (relDuality δφ) := by
    refine homotopyCongr (((dualHomotopy J (N + 1)
      (coneToCokerEquiv S).homotopyHomInvId).compRight (relDuality δφ))) ?_ (by simp)
    simp [e', HomotopyEquiv.trans, HomotopyEquiv.symm, he, coneToCokerEquiv]
  exact (isKarEquiv_id_iff _).mpr ⟨HomotopyEquiv.ofHomotopy e' H, rfl⟩

end R1

section TwoOutOfThree

variable [HasBinaryBiproducts V] {K M Q K' M' Q' : ChainComplex V ℤ} {i : K ⟶ M} {q : M ⟶ Q}
  {i' : K' ⟶ M'} {q' : M' ⟶ Q'} (S : DegreewiseSplit i q) (S' : DegreewiseSplit i' q')
  {l : K ⟶ K'} {m : M ⟶ M'} {r : Q ⟶ Q'}

include S S' in
/-- **R2** in `IsKarEquiv` form (identity idempotents), left. -/
theorem isKarEquiv_left (h₁ : i ≫ m = l ≫ i') (h₂ : q ≫ r = m ≫ q')
    (hm : IsKarEquiv (𝟙 M) (𝟙 M') m) (hr : IsKarEquiv (𝟙 Q) (𝟙 Q') r) :
    IsKarEquiv (𝟙 K) (𝟙 K') l := by
  obtain ⟨em, rfl⟩ := (isKarEquiv_id_iff _).mp hm
  obtain ⟨er, rfl⟩ := (isKarEquiv_id_iff _).mp hr
  exact (isKarEquiv_id_iff _).mpr ⟨homotopyEquivLeft S S' em er l h₁ h₂, rfl⟩

include S S' in
/-- **R2** in `IsKarEquiv` form (identity idempotents), right. -/
theorem isKarEquiv_right (h₁ : i ≫ m = l ≫ i') (h₂ : q ≫ r = m ≫ q')
    (hl : IsKarEquiv (𝟙 K) (𝟙 K') l) (hm : IsKarEquiv (𝟙 M) (𝟙 M') m) :
    IsKarEquiv (𝟙 Q) (𝟙 Q') r := by
  obtain ⟨el, rfl⟩ := (isKarEquiv_id_iff _).mp hl
  obtain ⟨em, rfl⟩ := (isKarEquiv_id_iff _).mp hm
  exact (isKarEquiv_id_iff _).mpr ⟨homotopyEquivRight S S' el em r h₁ h₂, rfl⟩

end TwoOutOfThree

section OfSplit

variable [HasBinaryBiproducts V] {J : StrictInvolution V} {N : ℤ}

lemma coneMap_id {B D : ChainComplex V ℤ} (j : B ⟶ D) :
    coneMap (j := j) (j' := j) (𝟙 B) (𝟙 D) (by simp) = 𝟙 _ := by
  ext i
  apply ext_from_X j (i - 1) i (down_rel_pred i) <;> simp

/-- **Based Poincaré pairs (R1)**: a strictly symmetric pair `(j : C ⟶ D, (δφ, φ))` of complexes
with identity idempotents, `j` degreewise split, whose relative duality map `Ψ` is a homotopy
equivalence.  The boundary `(C, φ)` is Poincaré by `isPoincare_of_degreewiseSplit` (l. 1084:
"a closed controlled duality on each interface"), so this is a `SymPair`. -/
@[simps]
def SymPair.ofSplit {C D R : ChainComplex V ℤ} (hC : SupportedIn (𝟙 C) 0 N)
    (hD : SupportedIn (𝟙 D) 0 (N + 1)) (φ : dualComplex J N C ⟶ C) (hφ : IsStrictSymm J N φ)
    {j : C ⟶ D} {q : D ⟶ R} (S : DegreewiseSplit j q)
    (δφ : Homotopy (dualHom J N j ≫ φ ≫ j) 0) (hδφ : IsSymmHomotopy J N δφ)
    (hΨ : IsKarEquiv (𝟙 _) (𝟙 D) (relDuality δφ)) : SymPair J N where
  bd :=
    { C := C
      p := 𝟙 C
      p_idem := by simp
      support := hC
      φ := φ
      φ_kar := by simp
      symm := hφ
      poincare := isPoincare_of_degreewiseSplit S δφ hφ hδφ hΨ }
  D := D
  pD := 𝟙 D
  pD_idem := by simp
  support := hD
  j := j
  j_kar := by simp
  δφ := δφ
  δφ_kar r r' := by simp
  symm := hδφ
  poincare := by
    rw [coneMap_id, dualHom_id J (N + 1) (cone j)]
    exact hΨ

end OfSplit

end

end HSFormal.LTheory

end

end _Consolidated_004

-- Source: HSFormal.LTheory.Interface
section _Consolidated_005

@[expose] public section

/-!
# The hypothesis interface `LowerLTheory` (L-theory module M6)

`LowerLTheory` bundles the ultimate lower L-groups `L = L^{⟨-∞⟩}` of [CP95, Definition 4.16] and
[Ran92, §17] with exactly the published properties used by the manuscript (design §3, H1–H5):
functoriality, unitary invariance and additivity (H4), the decoration maps from the concrete
groups `Lconc` (H3), the localization sequence of every Karoubi filtration with natural boundary
(H1), the pair-boundary formula up to a universal sign (H2), and the Rothenberg isomorphism for
finite-support sums of `Free(ℚ[G])` in degrees `n ≥ 0` (H5).  `BS01` (H6) is a separate `Prop`.

**Non-vacuity (design W7).**  Every field holds for the real `L^{⟨-∞⟩}`; each docstring records
the source and the reason.  Decorations follow the warnings W1–W3: exactness is only asserted for
`L` (never for `Lconc = L^p`), `cls` is a homomorphism `L^p → L^{⟨-∞⟩}` in all degrees, and
bijectivity is only asserted for categories with vanishing negative K-theory and `n ≥ 0`
(for `n < 0`, `Lconc A n = 0` by `Lconc.cls_eq_zero_of_neg`).  H2 carries a sign parameter (W4).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits HSFormal.Compression

noncomputable section

/-! ### `∏ᵢ Free(ℚ[Gᵢ])` and its finite-support subcategories -/

section FreeQG

open AsymptoticObject

variable {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]

variable (π : ∀ i, G i →* H) (X : Type) [MulAction H X] [PseudoEMetricSpace X] in
/-- The prequotient asymptotic category (controlled equivariant matrix sequences, no
identifications) with transpose duality; based direct sums are unitary. -/
@[implicit_reducible] def preAsymptoticInvCat : InvCat where
  carrier := AsymptoticObject π X
  inv :=
    { star := transpose
      star_comp := transpose_comp
      star_id _ := transpose_id
      star_add := transpose_add
      star_star := transpose_transpose }
  unitary M N := ⟨{ toBinaryBicone := biprodBicone M N
                    isBilimit := isBinaryBilimitOfTotal _ (biprodBicone_total M N)
                    star_inl := OrbitEmbedding.transpose_incl _
                    star_inr := OrbitEmbedding.transpose_incl _ }⟩

variable (G) in
/-- `∏ᵢ Free(ℚ[Gᵢ])`: based free modules `ℚ[Fin nᵢ × Gᵢ]` with equivariant rational matrices and
transpose duality (the asymptotic prequotient over a point, where control is vacuous). -/
abbrev prodFreeQG : InvCat := preAsymptoticInvCat (fun i ↦ (1 : G i →* Unit)) PUnit

open scoped Classical in
lemma rank_eq_zero_of_id {M : prodFreeQG G} {i : ℕ} (h : (𝟙 M : M ⟶ M).1 i = 0) :
    M.rank i = 0 := by
  by_contra hM
  have : Nonempty (Fin (M.rank i)) := ⟨⟨0, by omega⟩⟩
  exact one_ne_zero (show (1 : Matrix (Fin (M.rank i) × G i) _ ℚ) = 0 from h)

lemma mul_eq_zero_of_rank {α β : Type*} {M : prodFreeQG G} {i : ℕ} (hM : M.rank i = 0)
    (a : Matrix α (Fin (M.rank i) × G i) ℚ) (b : Matrix (Fin (M.rank i) × G i) β ℚ) :
    a * b = 0 := by
  have : IsEmpty (Fin (M.rank i) × G i) := ⟨fun x ↦ by have := x.1.2; omega⟩
  ext; simp [Matrix.mul_apply]

variable (G) in
/-- Objects of `∏ᵢ Free(ℚ[Gᵢ])` of finite support contained in `T`. -/
def finSuppIn (T : Set ℕ) : ObjectProperty (prodFreeQG G) :=
  fun M ↦ {i | M.rank i ≠ 0}.Finite ∧ ∀ i ∉ T, M.rank i = 0

lemma rank_eq_zero_of_iso {M N : prodFreeQG G} (e : M ≅ N) {i : ℕ} (h : M.rank i = 0) :
    N.rank i = 0 :=
  rank_eq_zero_of_id <| by
    rw [← e.inv_hom_id]
    erw [AsymptoticObject.comp_val]
    rw [mul_eq_zero_of_rank h]

instance (T : Set ℕ) : IsAdditiveSub (finSuppIn G T) where
  of_iso e h := ⟨h.1.subset fun i hi h' ↦ hi (rank_eq_zero_of_iso e h'),
    fun i hi ↦ rank_eq_zero_of_iso e (h.2 i hi)⟩
  exists_zero := ⟨zeroObj, isZero_zeroObj, by simp [finSuppIn, zeroObj]⟩
  biprod_mem {M N} b hb hM hN := by
    have key (i : ℕ) (h₁ : M.rank i = 0) (h₂ : N.rank i = 0) : b.pt.rank i = 0 :=
      rank_eq_zero_of_id <| by
        rw [← IsBilimit.binary_total hb]
        erw [AsymptoticObject.add_val, AsymptoticObject.comp_val, AsymptoticObject.comp_val]
        rw [mul_eq_zero_of_rank h₁, mul_eq_zero_of_rank h₂, add_zero]
    refine ⟨(hM.1.union hN.1).subset fun i hi ↦ ?_, fun i hi ↦ key i (hM.2 i hi) (hN.2 i hi)⟩
    by_contra h
    simp only [Set.mem_union, Set.mem_ofPred_eq, not_or, not_not] at h
    exact hi (key i h.1 h.2)

variable (G) in
/-- `⊕_{i ∈ T} Free(ℚ[Gᵢ])`, the finite-support subcategory of `∏_{i ∈ T} Free(ℚ[Gᵢ])`;
`T = {i}` gives a single `Free(ℚ[Gᵢ])`, `T = univ` the sum of manuscript l. 156–162. -/
abbrev finSuppFreeQG (T : Set ℕ) : InvCat := (prodFreeQG G).sub (finSuppIn G T)

end FreeQG

/-! ### Idempotent splitting [BS01] -/

/-- The complex `C` is concentrated in degrees `[lo, hi]`. -/
def BoundedIn {V : Type*} [Category V] [Preadditive V] (C : ChainComplex V ℤ) (lo hi : ℤ) :
    Prop :=
  ∀ r, r < lo ∨ hi < r → IsZero (C.X r)

/-- **H6** ([BS01, Theorem 2.8] for the split exact structure on `Kar A`, where
`D^b(Kar A) = K^b(Kar A)`): `K^b(Kar A)` is idempotent complete, i.e. a homotopy idempotent `e` of
a bounded complex over `A` splits through a bounded Kar complex `(D, q)`.  Stated on `Kar A`,
never on `A` itself (design W6). -/
def BS01 : Prop :=
  ∀ (A : InvCat) (C : ChainComplex A ℤ) (lo hi : ℤ), BoundedIn C lo hi →
    ∀ e : C ⟶ C, Homotopy (e ≫ e) e →
      ∃ (D : ChainComplex A ℤ) (q : D ⟶ D) (lo' hi' : ℤ) (ι : D ⟶ C) (r : C ⟶ D),
        q ≫ q = q ∧ SupportedIn q lo' hi' ∧ q ≫ ι = ι ∧ r ≫ q = r ∧
          Nonempty (Homotopy (r ≫ ι) e) ∧ Nonempty (Homotopy (ι ≫ r) q)

/-! ### The interface -/

/-- **Ultimate lower L-theory** `L = L^{⟨-∞⟩}` with its published properties (design §3).
The real theory: `L A n = π_n 𝐋^{-∞}(A)` of [CP95, Definition 4.16], identified with Ranicki's
`L^{⟨-∞⟩}_n(A) = colim_j L^{⟨-j⟩}_n(A)` [Ran92, §17]; over `ℚ` quadratic and symmetric
L-groups agree [Ran80I, Prop. 3.3].  Using one `L` for CP95's spectrum and Ranicki's decorations
is design I1. -/
structure LowerLTheory where
  /-- The groups `L^{⟨-∞⟩}_n(A)`, defined for every small additive category with involution and
  every `n ∈ ℤ` ([Ran92, §17]; 4-periodic). -/
  L : InvCat → ℤ → Type
  [grp : ∀ A n, AddCommGroup (L A n)]
  /-- **H4** Functoriality along duality-preserving functors: `L^{⟨-∞⟩}` is a functor on
  additive categories with involution ([Ran92, §17]; [CP95, Definition 4.16]); `InvFunctor`s are
  strict morphisms of such, so this is a restriction. -/
  map : ∀ {A B : InvCat}, (A ⟶ B) → ∀ n, L A n →+ L B n
  map_id : ∀ (A : InvCat) n, map (𝟙 A) n = AddMonoidHom.id _
  map_comp : ∀ {A B C : InvCat} (Φ : A ⟶ B) (Ψ : B ⟶ C) n,
    map (Φ ≫ Ψ) n = (map Ψ n).comp (map Φ n)
  /-- **H4** A unitary natural isomorphism `η : Φ ≅ Ψ` (`η^* = η⁻¹`) induces the same map
  ([Ran89, §§3–6]): `η` is an isomorphism of Poincaré complexes `Φ(C, φ) ≅ Ψ(C, φ)` over every
  bounded category `C_{ℤ^j}(A)` defining `L^{⟨-j⟩}` [Ran92, §17], hence also on the colimit.
  Proved for `Lconc` in `Lconc.map_eq_of_unitaryIso`. -/
  map_unitaryIso : ∀ {A B : InvCat} {Φ Ψ : A ⟶ B}, InvCat.UnitaryIso Φ Ψ → ∀ n, map Φ n = map Ψ n
  /-- **H4** Additivity: if `S` is a finite unitary sum of the `Φᵢ`, then `S(C, φ) ≅ ⊕ᵢ Φᵢ(C, φ)`
  isometrically (on every `C_{ℤ^j}(A)`), so `S_* = ∑ᵢ (Φᵢ)_*` ([Ran89, §§3–6], [Ran92, §17]).
  Proved for `Lconc` in `Lconc.map_finSum`. -/
  map_finSum : ∀ {A B : InvCat} {ι : Type} [Fintype ι] {Φ : ι → (A ⟶ B)} {S : A ⟶ B},
    InvCat.IsFinSum Φ S → ∀ n, map S n = ∑ i, map (Φ i) n
  /-- **H3** The decoration map `L^p_N(A) → L^{⟨-∞⟩}_N(A)` of [Ran92, Theorem 17.2 and
  Definition 17.7] on `Lconc A N`, which is `L^p_N(A) = L_N(Kar A)` for `N ≥ 0` (design §2.1:
  strict structures are exact over `ℚ`; relations hold in `L^p`) and `0` for `N < 0`. -/
  cls : ∀ (A : InvCat) N, Lconc A N →+ L A N
  /-- **H3** Naturality of the decoration maps ([Ran92, Theorem 17.2]). -/
  cls_map : ∀ {A B : InvCat} (Φ : A ⟶ B) N x, cls B N (Lconc.map Φ x) = map Φ N (cls A N x)
  /-- **H1** The boundary `∂ : L_{n+1}(A/U) → L_n(U)` of the localization sequence of
  [CP95, Theorem 4.2] (homotopy fibration `𝐋^{-∞}(U) → 𝐋^{-∞}(A) → 𝐋^{-∞}(A/U)`), for a
  Karoubi filtration in the sense of [CP95, Definition 1.27]; `KaroubiFiltration` implies all of
  its axioms (design W5), and `U` is invariant under the object-fixing involution.  No negative
  K-theory hypothesis is needed for localization (manuscript l. 34). -/
  bdry : ∀ {A : InvCat} (F : KaroubiFiltration A) n, L F.quot (n + 1) →+ L F.sub n
  /-- **H1** Exactness at `L_n(A)` ([CP95, Theorem 4.2], long exact sequence of homotopy groups;
  for `L^{⟨-∞⟩}` only, never for `L^p`, design W1). -/
  exact_A : ∀ {A : InvCat} (F : KaroubiFiltration A) n,
    Function.Exact (map F.incl n) (map F.proj n)
  /-- **H1** Exactness at `L_{n+1}(A/U)` ([CP95, Theorem 4.2]). -/
  exact_Q : ∀ {A : InvCat} (F : KaroubiFiltration A) n,
    Function.Exact (map F.proj (n + 1)) (bdry F n)
  /-- **H1** Exactness at `L_n(U)` ([CP95, Theorem 4.2]). -/
  exact_U : ∀ {A : InvCat} (F : KaroubiFiltration A) n,
    Function.Exact (bdry F n) (map F.incl n)
  /-- **H1** Naturality of `∂` for maps of filtered categories: the fibration of
  [CP95, Theorem 4.2] is functorial in functors `(A, U) → (A', U')` ([CP95, Definition 4.16]),
  so the induced map of long exact sequences commutes with `∂`. -/
  bdry_natural : ∀ {A B : InvCat} {F : KaroubiFiltration A} {F' : KaroubiFiltration B}
    (Φ : FiltrationHom F F') n,
    (bdry F' n).comp (map Φ.quot (n + 1)) = (map Φ.sub n).comp (bdry F n)
  /-- **H2** The universal sign relating `∂` to boundaries of pairs in our cone/dual conventions
  (design W4, I2). -/
  bsign : ℤ → ℤˣ
  /-- **H2** An `(N+1)`-dimensional Poincaré pair over `A` whose boundary lies in `U` represents
  a closed complex over `A/U` (`SymPair.toQuot`, M3), and `∂` sends its class to the class of the
  boundary lifted to `U` (`SymPair.bdLift`), up to the universal sign `bsign N`
  ([CP95, proof of Theorem 4.1]; manuscript Lemma 4.1, l. 217–237). -/
  bdry_pair : ∀ {A : InvCat} (F : KaroubiFiltration A) {N : ℤ} (X : SymPair A.inv N)
    (hU : ∀ r, F.U (X.bd.C.X r)),
    bdry F N (cls F.quot (N + 1) (Lconc.cls (X.toQuot F hU))) =
      bsign N • cls F.sub N (Lconc.cls (X.bdLift F hU))
  /-- **H5** For `⊕_{i ∈ T} Free(ℚ[Gᵢ])` with `Gᵢ` finite and `n ≥ 0`, the decoration map
  `L^p_n → L^{⟨-∞⟩}_n` is bijective: by the Rothenberg sequences [Ran92, Theorem 17.2] it
  suffices that `K_{-k} = 0` for `k ≥ 1`, which holds for each semisimple `ℚ[Gᵢ]`
  [Wei13, III.4.1] with `K_{-k}(Free R) = K_{-k}(R)` [Ran92, §11, p. 101], and for the
  finite-support sum by the finite-block argument (manuscript l. 156–162).  Restricted to these
  categories (design W2) and to `n ≥ 0`, where `Lconc = L^p` (audit addendum). -/
  dec_bij : ∀ (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ) (n : ℤ),
    0 ≤ n → Function.Bijective (cls (finSuppFreeQG G T) n)

attribute [instance] LowerLTheory.grp

namespace LowerLTheory

variable (𝕃 : LowerLTheory) {A B : InvCat}

/-- A unitary equivalence of `InvCat`s induces an isomorphism of L-groups. -/
def mapAddEquiv (Φ : A ⟶ B) (Ψ : B ⟶ A) (h₁ : InvCat.UnitaryIso (Φ ≫ Ψ) (𝟙 A))
    (h₂ : InvCat.UnitaryIso (Ψ ≫ Φ) (𝟙 B)) (n : ℤ) : 𝕃.L A n ≃+ 𝕃.L B n :=
  AddEquiv.ofBijective (𝕃.map Φ n) <| Function.bijective_iff_has_inverse.mpr
    ⟨𝕃.map Ψ n,
      fun x ↦ by rw [← AddMonoidHom.comp_apply, ← 𝕃.map_comp, 𝕃.map_unitaryIso h₁, 𝕃.map_id]; rfl,
      fun x ↦ by rw [← AddMonoidHom.comp_apply, ← 𝕃.map_comp, 𝕃.map_unitaryIso h₂, 𝕃.map_id]; rfl⟩

lemma proj_comp_incl (F : KaroubiFiltration A) (n : ℤ) (x : 𝕃.L F.sub n) :
    𝕃.map F.proj n (𝕃.map F.incl n x) = 0 :=
  (𝕃.exact_A F n _).mpr ⟨x, rfl⟩

lemma bdry_proj (F : KaroubiFiltration A) (n : ℤ) (x : 𝕃.L A (n + 1)) :
    𝕃.bdry F n (𝕃.map F.proj (n + 1) x) = 0 :=
  (𝕃.exact_Q F n _).mpr ⟨x, rfl⟩

lemma incl_bdry (F : KaroubiFiltration A) (n : ℤ) (x : 𝕃.L F.quot (n + 1)) :
    𝕃.map F.incl n (𝕃.bdry F n x) = 0 :=
  (𝕃.exact_U F n _).mpr ⟨x, rfl⟩

end LowerLTheory

namespace Lconc

variable {A B : InvCat} {N : ℤ}

/-- A unitary equivalence of `InvCat`s induces an isomorphism of concrete L-groups. -/
def mapAddEquiv (Φ : A ⟶ B) (Ψ : B ⟶ A) (h₁ : InvCat.UnitaryIso (Φ ≫ Ψ) (𝟙 A))
    (h₂ : InvCat.UnitaryIso (Ψ ≫ Φ) (𝟙 B)) : Lconc A N ≃+ Lconc B N :=
  AddEquiv.ofBijective (map Φ) <| Function.bijective_iff_has_inverse.mpr
    ⟨map Ψ,
      fun x ↦ by rw [← AddMonoidHom.comp_apply, ← map_comp, map_eq_of_unitaryIso h₁, map_id]; rfl,
      fun x ↦ by rw [← AddMonoidHom.comp_apply, ← map_comp, map_eq_of_unitaryIso h₂, map_id]; rfl⟩

end Lconc

end

end HSFormal.LTheory

end

end _Consolidated_005

-- Source: HSFormal.LTheory.Model.BoundaryConstruction
section _Consolidated_006

@[expose] public section

/-!
# The boundary construction ([Ran80I, Prop. 3.4], absolute case; L-model module 9)

For an `(N+1)`-dimensional strictly symmetric complex `X = (C, p, φ)` in `Kar V` which is **not**
assumed Poincaré (`SymComplex`; in the paper's use `φ` is only an equivalence modulo `U`):

* `bdC = ∂C := Σ⁻¹ Cone(φ)` (mathlib's `homotopyCofiber`, `desusp` of `BoundaryPoincare`):
  `(∂C)_r = C^{N+1-r} ⊞ C_{r+1}` (`fstX`/`sndX` of `Cone(φ)_{r+1}`), `d(x, c) = (δx, -φx - dc)`,
  with Kar idempotent `bdP = p^* ⊕ p`.
* `bdφ = ∂φ₀ p_∂`, where `∂φ₀ = bdSwap` is, in the dual coordinates `(α, β) ∈ C_{r+1} ⊕ C^{N+1-r}`
  of `(∂C)^{N-r}` (`α = inlX^*`, `β = inrX^*`), the swap `∂φ₀(α, β) = ((-1)^{N+r} β, (-1)^{rN} α)`.
  Since `Tφ = φ` the structure is strictly symmetric with Ranicki's `φ_1 = 0`, so `∂φ_s = 0` for
  `s ≥ 1`.  `∂φ₀` is a chain **isomorphism** (`IsIso bdSwap`), hence `bdφ_poincare`.
* `bdJ = j : ∂C ⟶ C^{N+1-*}`, `(x, c) ↦ p^* x`, with `j ∂φ j^* = 0` strictly, so the relative
  boundary is `bdRel = 0`; `boundaryPair` is the `(N+1)`-dimensional Poincaré pair
  `(j : ∂C ⟶ C^{N+1-*}, (0, ∂φ))`: its relative duality map is `Ψ = (-1)^{N+1} (p ι)^*`
  (`relDuality_bdRel`) for `ι : C ⟶ Cone(j)`, `c ↦ ((0, c), 0)`, which has the strict left
  inverse `π((x, c), e) = c - φe` with `π ι ≃ 1` via `h((x, c), e) = ((e, 0), 0)`.
* Naturality: `mapBdIso : F(∂C) ≅ ∂(FC)` intertwines `p_∂`, `∂φ` and `j`; `boundaryMap` is the
  resulting strict isometry `F(∂X) ≃ ∂(FX)`.

**Sign conventions** (all checked by the identities, not cited).  Dual complex
`δ_r = (-1)^r d^*` and `(Tφ)_r = (-1)^{r(N-r)} φ_{N-r}^*` as in `SymmetricComplex`; mathlib cone
`d(x, c) = (-dx, φx + dc)`, `Σ⁻¹`: `d ↦ -d`.  Writing `∂φ₀(α, β) = (b_r β, a_r α)`, the chain map
condition forces `b_r = -b_{r-1}`, `a_r = (-1)^N a_{r-1}` and (with `Tφ = φ`)
`b_r = (-1)^{r + r(N+1-r)} a_{r-1}`; strict symmetry forces `b_r = (-1)^{r(N-r)} a_{N-r}`.  The
only free choice is the global sign `a_0`; we take `a_0 = 1`, i.e. `a_r = (-1)^{rN}`,
`b_r = (-1)^{N+r}`.  Under `diag(1, (-1)^r)` on `C^{n-r} ⊕ C_{r+1}` (`n = N + 1`), which converts
Ranicki's `d_{∂C} = [[d, (-)^r φ₀], [0, (-)^r d^*]]` into ours, this becomes the entries `1` on
`C^{n-r}` and `(-1)^{r(n-r-1)}` on `C_{r+1}` of Ranicki's `∂φ₀` (with `φ_1 = 0`).

**Support.**  `∂C_r` lives in `[-1, N+1]` (`∂C_{-1} = C_0`, `∂C_{N+1} = C^0`), as for Ranicki
(whose `∂C` is `N`-dimensional only for connected `C`).  `SymPoincare`/`SymPair` require
`[0, N]`, so `boundary`/`boundaryPair` assume `SupportedIn p 1 (N + 1)`; all raw statements
(`bdφ_poincare`, `isKarEquiv_relDuality`, …) hold without support hypotheses.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

universe v v' u u'

variable {V : Type u} [Category.{v} V] [Preadditive V] (J : StrictInvolution V) (N : ℤ)

/-- An `N`-dimensional strictly symmetric complex in `Kar V`, **not** necessarily Poincaré:
the data of `SymPoincare` without `support` and `poincare`. -/
structure SymComplex where
  C : ChainComplex V ℤ
  p : C ⟶ C
  p_idem : p ≫ p = p
  φ : dualComplex J N C ⟶ C
  φ_kar : dualHom J N p ≫ φ ≫ p = φ
  symm : IsStrictSymm J N φ

/-- Closes `u = v` for products and negations of `Int.negOnePow`s by parity. -/
macro "bd_sign_tac" : tactic =>
  `(tactic| (simp only [← Int.negOnePow_add, ← Int.negOnePow_succ, neg_neg]
             rw [Int.negOnePow_eq_iff]
             simp [parity_simps, ← Int.not_even_iff_odd]
             try tauto))

namespace SymComplex

variable {J N} (X : SymComplex J N)

attribute [reassoc (attr := simp)] p_idem

@[reassoc (attr := simp)]
lemma φ_comp_p : X.φ ≫ X.p = X.φ := by
  rw [← X.φ_kar]; simp

@[reassoc (attr := simp)]
lemma dualHom_p_comp_φ : dualHom J N X.p ≫ X.φ = X.φ := by
  conv_lhs => rw [← X.φ_kar]
  rw [← assoc, ← dualHom_comp, X.p_idem, X.φ_kar]

lemma comm : dualHom J N X.p ≫ X.φ = X.φ ≫ X.p := by simp

@[reassoc (attr := simp)]
lemma star_p_f_comp_φ_f (k : ℤ) : J.star (X.p.f (N - k)) ≫ X.φ.f k = X.φ.f k := by
  rw [← dualHom_f, ← comp_f, X.dualHom_p_comp_φ]

@[reassoc (attr := simp)]
lemma star_p_f_idem (k : ℤ) : J.star (X.p.f k) ≫ J.star (X.p.f k) = J.star (X.p.f k) := by
  rw [← J.star_comp, ← comp_f, X.p_idem]

@[reassoc (attr := simp)]
lemma φ_f_comp_p_f (k : ℤ) : X.φ.f k ≫ X.p.f k = X.φ.f k := by
  rw [← comp_f, X.φ_comp_p]

@[reassoc (attr := simp)]
lemma dualHom_p_idem : dualHom J N X.p ≫ dualHom J N X.p = dualHom J N X.p := by
  rw [← dualHom_comp, X.p_idem]

end SymComplex

/-- A Poincaré complex is in particular a symmetric complex. -/
@[simps]
def SymPoincare.toSymComplex {J : StrictInvolution V} {N : ℤ} (P : SymPoincare J N) :
    SymComplex J N :=
  ⟨P.C, P.p, P.p_idem, P.φ, P.φ_kar, P.symm⟩

namespace BoundaryConstruction

/-! Generic helpers (casts, stars of cone structure maps). -/

variable {J N} in
lemma dualComplex_XIsoOfEq_hom (K : ChainComplex V ℤ) {a b : ℤ} (h : a = b) :
    ((dualComplex J N K).XIsoOfEq h).hom = (K.XIsoOfEq (by omega : N - a = N - b)).hom := by
  subst h; simp

variable {J} in
@[simp]
lemma star_XIsoOfEq_hom (K : ChainComplex V ℤ) {a b : ℤ} (h : a = b) :
    J.star (K.XIsoOfEq h).hom = (K.XIsoOfEq h.symm).hom := by
  subst h; simp

variable {J} in
@[reassoc (attr := simp)]
lemma XIsoOfEq_hom_star_d (K : ChainComplex V ℤ) {b b' : ℤ} (h : b = b') (a : ℤ) :
    (K.XIsoOfEq h).hom ≫ J.star (K.d a b') = J.star (K.d a b) := by
  subst h; simp

@[reassoc (attr := simp)]
lemma XIsoOfEq_comp_f_comp_XIsoOfEq {K L : ChainComplex V ℤ} (f : K ⟶ L) {n n' : ℤ} (h : n = n')
    (h' : n' = n) : (K.XIsoOfEq h).hom ≫ f.f n' ≫ (L.XIsoOfEq h').hom = f.f n := by
  subst h; simp

section ConeStar

variable {J} [HasBinaryBiproducts V] {A B : ChainComplex V ℤ} (f : A ⟶ B)

@[reassoc (attr := simp)]
lemma star_d_star_inrX (i j : ℤ) :
    J.star (homotopyCofiber.d f i j) ≫ J.star (inrX f i) =
      J.star (inrX f j) ≫ J.star (B.d i j) := by
  rw [← J.star_comp, ← J.star_comp, inrX_d]

@[reassoc]
lemma star_d_star_inlX (i j k : ℤ) (hij : (ComplexShape.down ℤ).Rel i j)
    (hjk : (ComplexShape.down ℤ).Rel j k) :
    J.star (homotopyCofiber.d f i j) ≫ J.star (inlX f j i hij) =
      -(J.star (inlX f k j hjk) ≫ J.star (A.d j k)) + J.star (inrX f j) ≫ J.star (f.f j) := by
  rw [← J.star_comp, inlX_d f i j k hij hjk, J.star_add, J.star_neg, J.star_comp, J.star_comp]

@[reassoc (attr := simp)]
lemma eqToHom_desusp_fstX {a b : ℤ} (h : a = b) (k : ℤ) (hk : (ComplexShape.down ℤ).Rel (b + 1) k) :
    eqToHom (congrArg (desusp (cone f)).X h) ≫ fstX f (b + 1) k hk =
      fstX f (a + 1) k (by simp at hk ⊢; omega) := by
  subst h; simp

@[reassoc (attr := simp)]
lemma eqToHom_desusp_sndX {a b : ℤ} (h : a = b) :
    eqToHom (congrArg (desusp (cone f)).X h) ≫ sndX f (b + 1) =
      sndX f (a + 1) ≫ (B.XIsoOfEq (by rw [h])).hom := by
  subst h; simp

@[reassoc (attr := simp)]
lemma inlX_fstX_of_rel {a b c : ℤ} (h : (ComplexShape.down ℤ).Rel c a)
    (h' : (ComplexShape.down ℤ).Rel c b) :
    inlX f a c h ≫ fstX f c b h' = (A.XIsoOfEq (by simp at h h'; omega : a = b)).hom := by
  obtain rfl : b = a := by simp at h h'; omega
  simp

variable {B' D' : ChainComplex V ℤ} {j : A ⟶ B} {j' : D' ⟶ B'} {m : A ⟶ D'} {n : B ⟶ B'}
  (hmn : m ≫ j' = j ≫ n)

@[reassoc (attr := simp)]
lemma star_fstX_star_coneMap (i k : ℤ) (hk : (ComplexShape.down ℤ).Rel i k) :
    J.star (fstX j' i k hk) ≫ J.star ((coneMap m n hmn).f i) =
      J.star (m.f k) ≫ J.star (fstX j i k hk) := by
  rw [← J.star_comp, ← J.star_comp, coneMap_f_fstX]

@[reassoc (attr := simp)]
lemma star_sndX_star_coneMap (i : ℤ) :
    J.star (sndX j' i) ≫ J.star ((coneMap m n hmn).f i) = J.star (n.f i) ≫ J.star (sndX j i) := by
  rw [← J.star_comp, ← J.star_comp, coneMap_f_sndX]

end ConeStar

end BoundaryConstruction

open BoundaryConstruction

variable {J N} in
/-- A chain isomorphism `φ : C^{N-*} ≅ C` commuting with an idempotent `p` gives the Kar
equivalence `φ p : (C^{N-*}, p^*) ⟶ (C, p)`, with inverse `p φ⁻¹ p^*`. -/
lemma isPoincare_comp_of_isIso {C : ChainComplex V ℤ} {p : C ⟶ C} (hp : p ≫ p = p)
    (φ : dualComplex J N C ⟶ C) [IsIso φ] (h : dualHom J N p ≫ φ = φ ≫ p) :
    IsPoincare J N p (φ ≫ p) := by
  have hp' : dualHom J N p ≫ dualHom J N p = dualHom J N p := by rw [← dualHom_comp, hp]
  have hi : p ≫ inv φ = inv φ ≫ dualHom J N p := by
    rw [← cancel_epi φ, IsIso.hom_inv_id_assoc, ← reassoc_of% h, IsIso.hom_inv_id, comp_id]
  refine ⟨p ≫ inv φ ≫ dualHom J N p, by simp [reassoc_of% hp, hp'], ⟨Homotopy.ofEq ?_⟩,
    ⟨Homotopy.ofEq ?_⟩⟩
  · simp [reassoc_of% h, hp]
  · rw [assoc, reassoc_of% hp, reassoc_of% hi, IsIso.hom_inv_id_assoc, hp']

namespace SymComplex

variable {J N} [HasBinaryBiproducts V] (X : SymComplex J (N + 1))

/-- `∂C = Σ⁻¹ Cone(φ₀)`: `(∂C)_r = C^{N+1-r} ⊞ C_{r+1}` (`fstX`- and `sndX`-summand of
`Cone(φ)_{r+1}`), `d(x, c) = (δx, -φx - dc)`. -/
abbrev bdC : ChainComplex V ℤ := desusp (cone X.φ)

/-- The Kar idempotent `p^* ⊕ p` of `∂C`. -/
abbrev bdP : X.bdC ⟶ X.bdC := desuspMap (coneMap (dualHom J (N + 1) X.p) X.p X.comm)

lemma bdP_idem : X.bdP ≫ X.bdP = X.bdP := by
  rw [← desuspMap_comp, coneMap_idem _ X.dualHom_p_idem X.p_idem]

/-- The components of the uncompressed structure `∂φ₀ : ∂C^{N-*} ⟶ ∂C`: in the dual coordinates
`(α, β) ∈ C_{r+1} ⊕ C^{N+1-r}` of `∂C^{N-r}`, `∂φ₀(α, β) = ((-1)^{N+r} β, (-1)^{rN} α)`. -/
def swapF (r : ℤ) : (dualComplex J N X.bdC).X r ⟶ X.bdC.X r :=
  (r * N).negOnePow • (J.star (inlX X.φ (N - r) (N - r + 1) (down_rel_succ _)) ≫
      (X.C.XIsoOfEq (by omega : N + 1 - (N - r) = r + 1)).hom ≫ inrX X.φ (r + 1)) +
    (N + r).negOnePow • (J.star (inrX X.φ (N - r + 1)) ≫
      (X.C.XIsoOfEq (by omega : N - r + 1 = N + 1 - r)).hom ≫
        inlX X.φ r (r + 1) (down_rel_succ r))

@[reassoc]
lemma star_fstX_swapF (r b : ℤ) (h : (ComplexShape.down ℤ).Rel (N - r + 1) b) :
    J.star (fstX X.φ (N - r + 1) b h) ≫ X.swapF r = (r * N).negOnePow •
      ((X.C.XIsoOfEq (by simp at h; omega : N + 1 - b = r + 1)).hom ≫ inrX X.φ (r + 1)) := by
  obtain rfl : b = N - r := by simp at h; omega
  simp [swapF]

@[reassoc]
lemma star_sndX_swapF (r : ℤ) :
    J.star (sndX X.φ (N - r + 1)) ≫ X.swapF r = (N + r).negOnePow •
      ((X.C.XIsoOfEq (by omega : N - r + 1 = N + 1 - r)).hom ≫
        inlX X.φ r (r + 1) (down_rel_succ r)) := by
  simp [swapF]

@[reassoc]
lemma swapF_fstX (r c : ℤ) (h : (ComplexShape.down ℤ).Rel (r + 1) c) :
    X.swapF r ≫ fstX X.φ (r + 1) c h = (N + r).negOnePow •
      (J.star (inrX X.φ (N - r + 1)) ≫
        (X.C.XIsoOfEq (by simp at h; omega : N - r + 1 = N + 1 - c)).hom) := by
  obtain rfl : c = r := by simp at h; omega
  simp [swapF]

@[reassoc]
lemma swapF_sndX (r b : ℤ) (h : (ComplexShape.down ℤ).Rel (N - r + 1) b) :
    X.swapF r ≫ sndX X.φ (r + 1) = (r * N).negOnePow •
      (J.star (inlX X.φ b (N - r + 1) h) ≫
        (X.C.XIsoOfEq (by simp at h; omega : N + 1 - b = r + 1)).hom) := by
  obtain rfl : b = N - r := by simp at h; omega
  simp [swapF]

omit [HasBinaryBiproducts V] in
/-- Strict symmetry `Tφ = φ` in components: `φ_a^* = (-1)^{s(N+1-s)} φ_s` for `a + s = N + 1`. -/
@[reassoc]
lemma star_φ_f_XIsoOfEq (a s : ℤ) (h : N + 1 - a = s) :
    J.star (X.φ.f a) ≫ (X.C.XIsoOfEq h).hom = (s * (N + 1 - s)).negOnePow •
      ((X.C.XIsoOfEq (by omega : a = N + 1 - s)).hom ≫ X.φ.f s) := by
  have hs := congrArg (fun f ↦ f.f s) X.symm
  simp only [transposeHom_f] at hs
  obtain rfl : a = N + 1 - s := by omega
  rw [← hs]
  simp [smul_smul, XIsoOfEq]

lemma star_swapF (r : ℤ) :
    J.star (X.swapF r) = (r * N).negOnePow • (J.star (inrX X.φ (r + 1)) ≫
      (X.C.XIsoOfEq (by omega : r + 1 = N + 1 - (N - r))).hom ≫
        inlX X.φ (N - r) (N - r + 1) (down_rel_succ _)) +
    (N + r).negOnePow • (J.star (inlX X.φ r (r + 1) (down_rel_succ r)) ≫
      (X.C.XIsoOfEq (by omega : N + 1 - r = N - r + 1)).hom ≫ inrX X.φ (N - r + 1)) := by
  simp [swapF, J.star_add, J.star_comp, star_XIsoOfEq_hom]

/-- `∂φ₀` is a chain map. -/
def bdSwap : dualComplex J N X.bdC ⟶ X.bdC where
  f := X.swapF
  comm' r r' h := by
    obtain rfl : r = r' + 1 := by simp at h; omega
    apply ext_to_X X.φ (r' + 1) r' (down_rel_succ r')
    · simp [d_fstX X.φ (r' + 1 + 1) (r' + 1) r' (down_rel_succ _) (down_rel_succ _), swapF_fstX,
        swapF_fstX_assoc, star_d_XIsoOfEq]
      simp only [smul_smul, ← Units.neg_smul]
      congr 1
      bd_sign_tac
    · simp [d_sndX X.φ (r' + 1 + 1) (r' + 1) (down_rel_succ _), swapF_fstX_assoc,
        swapF_sndX_assoc X (r' + 1) (N - (r' + 1)) (down_rel_succ _),
        swapF_sndX X r' (N - (r' + 1) + 1) (by simp; omega),
        star_d_star_inlX_assoc X.φ (N - r' + 1) (N - (r' + 1) + 1) (N - (r' + 1)) (by simp; omega)
          (down_rel_succ _), star_φ_f_XIsoOfEq, smul_smul]
      simp only [← Units.neg_smul]
      refine Eq.trans (add_comm _ _) ?_
      congr 1 <;> congr 1 <;> bd_sign_tac

@[simp]
lemma bdSwap_f (r : ℤ) : X.bdSwap.f r = X.swapF r := rfl

/-- `∂φ₀` is strictly symmetric: `T ∂φ₀ = ∂φ₀`. -/
lemma bdSwap_symm : IsStrictSymm J N X.bdSwap := by
  ext r
  apply ext_to_X X.φ (r + 1) r (down_rel_succ r)
  · apply cone.ext_star (J := J) X.φ (N - r + 1) (N - r) (down_rel_succ _)
    · simp [transposeHom_f, swapF_fstX, star_swapF]
    · simp [transposeHom_f, swapF_fstX, star_swapF, smul_smul]
      simp only [XIsoOfEq, eqToIso.hom, eqToHom_trans]
      congr 1
      bd_sign_tac
  · apply cone.ext_star (J := J) X.φ (N - r + 1) (N - r) (down_rel_succ _)
    · simp [transposeHom_f, swapF_sndX X r (N - r) (down_rel_succ _), star_swapF, smul_smul]
      simp only [XIsoOfEq, eqToIso.hom, eqToHom_trans]
      congr 1
      bd_sign_tac
    · simp [transposeHom_f, swapF_sndX X r (N - r) (down_rel_succ _), star_swapF]

/-- `∂φ₀` commutes with the Kar idempotents: `p_∂^* ∂φ₀ = ∂φ₀ p_∂`. -/
lemma dualHom_bdP_comp_bdSwap : dualHom J N X.bdP ≫ X.bdSwap = X.bdSwap ≫ X.bdP := by
  ext r
  apply ext_to_X X.φ (r + 1) r (down_rel_succ r) <;>
    apply cone.ext_star (J := J) X.φ (N - r + 1) (N - r) (down_rel_succ _)
  · simp [star_fstX_swapF_assoc, swapF_fstX]
  · simp [star_sndX_swapF_assoc, swapF_fstX, star_f_XIsoOfEq]
  · simp [star_fstX_swapF_assoc, swapF_sndX X r (N - r) (down_rel_succ _), XIsoOfEq_hom_naturality]
  · simp [star_sndX_swapF_assoc, swapF_sndX X r (N - r) (down_rel_succ _)]

/-- The inverse components `(x, c) ↦ (α, β) = ((-1)^{rN} c, (-1)^{N+r} x)`. -/
def swapInvF (r : ℤ) : X.bdC.X r ⟶ (dualComplex J N X.bdC).X r :=
  (r * N).negOnePow • (sndX X.φ (r + 1) ≫
      (X.C.XIsoOfEq (by omega : r + 1 = N + 1 - (N - r))).hom ≫
        J.star (fstX X.φ (N - r + 1) (N - r) (down_rel_succ _))) +
    (N + r).negOnePow • (fstX X.φ (r + 1) r (down_rel_succ r) ≫
      (X.C.XIsoOfEq (by omega : N + 1 - r = N - r + 1)).hom ≫ J.star (sndX X.φ (N - r + 1)))

instance : IsIso X.bdSwap := by
  have (r : ℤ) : IsIso (X.bdSwap.f r) := by
    refine ⟨X.swapInvF r, ?_, ?_⟩
    · apply cone.ext_star (J := J) X.φ (N - r + 1) (N - r) (down_rel_succ _)
      · simp [star_fstX_swapF_assoc, swapInvF, smul_smul]
      · simp [star_sndX_swapF_assoc, swapInvF, smul_smul]
    · apply ext_to_X X.φ (r + 1) r (down_rel_succ r)
      · simp [swapF_fstX, swapInvF, smul_smul]
      · simp [swapF_sndX X r (N - r) (down_rel_succ _), swapInvF, smul_smul]
  exact Hom.isIso_of_components _

/-- **The boundary structure** `∂φ = ∂φ₀ p_∂ : (∂C^{N-*}, p_∂^*) ⟶ (∂C, p_∂)` (`φ_1 = 0` since `φ`
is strictly symmetric, so `∂φ` is Ranicki's `∂φ₀` and `∂φ_s = 0` for `s ≥ 1`). -/
@[implicit_reducible] def bdφ : dualComplex J N X.bdC ⟶ X.bdC := X.bdSwap ≫ X.bdP

lemma bdφ_kar : dualHom J N X.bdP ≫ X.bdφ ≫ X.bdP = X.bdφ := by
  rw [bdφ, assoc, reassoc_of% X.dualHom_bdP_comp_bdSwap, X.bdP_idem, X.bdP_idem]

lemma bdφ_symm : IsStrictSymm J N X.bdφ := by
  have h := transposeHom_comp (J := J) (N := N) (𝟙 X.bdC) X.bdSwap X.bdP
  simp only [dualHom_id, id_comp, comp_id] at h
  rw [IsStrictSymm, bdφ, h, X.bdSwap_symm, X.dualHom_bdP_comp_bdSwap]

/-- **∂C is Poincaré** ([Ran80I, Prop. 3.4]): `∂φ₀` is even a chain isomorphism. -/
lemma bdφ_poincare : IsPoincare J N X.bdP X.bdφ :=
  isPoincare_comp_of_isIso X.bdP_idem X.bdSwap X.dualHom_bdP_comp_bdSwap

/-- `p_∂` is compatible with the projection `∂C = Σ⁻¹Cone(φ) ⟶ C^{N+1-*}`. -/
@[reassoc]
lemma bdP_comp_coneFst : X.bdP ≫ coneFst X.φ = coneFst X.φ ≫ dualHom J (N + 1) X.p := by
  ext n; simp

/-- The relative boundary vanishes strictly: `i ∂φ₀ i^* = 0` for the projection `i`. -/
lemma dualHom_coneFst_comp_bdSwap_comp_coneFst :
    dualHom J N (coneFst X.φ) ≫ X.bdSwap ≫ coneFst X.φ = 0 := by
  ext r
  simp [star_fstX_swapF_assoc]

/-- **The boundary map** `j = i p^* : ∂C ⟶ C^{N+1-*}`, `(x, c) ↦ p^* x`. -/
def bdJ : X.bdC ⟶ dualComplex J (N + 1) X.C := coneFst X.φ ≫ dualHom J (N + 1) X.p

@[simp]
lemma bdJ_f (n : ℤ) :
    X.bdJ.f n = fstX X.φ (n + 1) n (down_rel_succ n) ≫ (dualHom J (N + 1) X.p).f n := rfl

lemma bdJ_kar : X.bdP ≫ X.bdJ ≫ dualHom J (N + 1) X.p = X.bdJ := by
  simp [bdJ, X.bdP_comp_coneFst_assoc]

lemma bdJ_rel : dualHom J N X.bdJ ≫ X.bdφ ≫ X.bdJ = 0 := by
  rw [bdJ, bdφ, dualHom_comp]
  simp only [assoc, X.bdP_comp_coneFst_assoc,
    reassoc_of% X.dualHom_coneFst_comp_bdSwap_comp_coneFst, zero_comp, comp_zero]

/-- The relative boundary `δ∂φ = 0` (a pair `(0, ∂φ)` as in [Ran80I, Prop. 3.4]). -/
def bdRel : Homotopy (dualHom J N X.bdJ ≫ X.bdφ ≫ X.bdJ) 0 := Homotopy.ofEq X.bdJ_rel

/-- `ι : C ⟶ Cone(j)`, `c ↦ ((0, c), 0)`. -/
def coneι : X.C ⟶ cone X.bdJ where
  f s := (X.C.XIsoOfEq (by omega : s = s - 1 + 1)).hom ≫ inrX X.φ (s - 1 + 1) ≫
    inlX X.bdJ (s - 1) s (down_rel_pred s)
  comm' s s' h := by
    obtain rfl : s' = s - 1 := by simp at h; omega
    apply ext_to_X X.bdJ (s - 1) (s - 1 - 1) (down_rel_pred _)
    · simp [inlX_d_assoc X.bdJ s (s - 1) (s - 1 - 1) (down_rel_pred s) (down_rel_pred _)]
    · simp [d_sndX X.bdJ s (s - 1) (down_rel_pred s)]

/-- `π : Cone(j) ⟶ C`, `((x, c), e) ↦ c - φ e`. -/
def coneπ : cone X.bdJ ⟶ X.C where
  f s := fstX X.bdJ s (s - 1) (down_rel_pred s) ≫ sndX X.φ (s - 1 + 1) ≫
      (X.C.XIsoOfEq (by omega : s - 1 + 1 = s)).hom - sndX X.bdJ s ≫ X.φ.f s
  comm' s s' h := by
    obtain rfl : s' = s - 1 := by simp at h; omega
    apply ext_from_X X.bdJ (s - 1) s (down_rel_pred s)
    · apply ext_from_X X.φ (s - 1) (s - 1 + 1) (down_rel_succ _)
      · simp [inlX_d_assoc X.bdJ s (s - 1) (s - 1 - 1) (down_rel_pred s) (down_rel_pred _),
          d_sndX_assoc X.φ (s - 1 + 1) (s - 1 - 1 + 1) (by simp)]
      · simp [inlX_d_assoc X.bdJ s (s - 1) (s - 1 - 1) (down_rel_pred s) (down_rel_pred _),
          d_sndX_assoc X.φ (s - 1 + 1) (s - 1 - 1 + 1) (by simp)]
    · simp

@[simp]
lemma coneι_f (s : ℤ) : X.coneι.f s = (X.C.XIsoOfEq (by omega : s = s - 1 + 1)).hom ≫
    inrX X.φ (s - 1 + 1) ≫ inlX X.bdJ (s - 1) s (down_rel_pred s) := rfl

@[simp]
lemma coneπ_f (s : ℤ) : X.coneπ.f s = fstX X.bdJ s (s - 1) (down_rel_pred s) ≫
    sndX X.φ (s - 1 + 1) ≫ (X.C.XIsoOfEq (by omega : s - 1 + 1 = s)).hom -
      sndX X.bdJ s ≫ X.φ.f s := rfl

@[reassoc (attr := simp)]
lemma coneι_coneπ : X.coneι ≫ X.coneπ = 𝟙 X.C := by
  ext s; simp

lemma bdP_comp_bdJ : X.bdP ≫ X.bdJ = X.bdJ ≫ dualHom J (N + 1) X.p := by
  simp [bdJ, X.bdP_comp_coneFst_assoc]

/-- The Kar idempotent `p_∂ ⊕ p^*` of `Cone(j)`. -/
abbrev coneIdem : cone X.bdJ ⟶ cone X.bdJ := coneMap X.bdP (dualHom J (N + 1) X.p) X.bdP_comp_bdJ

lemma coneIdem_comp_coneπ : X.coneIdem ≫ X.coneπ = X.coneπ ≫ X.p := by
  ext n
  apply ext_from_X X.bdJ (n - 1) n (down_rel_pred n)
  · apply ext_from_X X.φ (n - 1) (n - 1 + 1) (down_rel_succ _) <;>
      simp [XIsoOfEq_hom_naturality]
  · simp

set_option linter.unusedSimpArgs false in
/-- `coneIdem ≃ coneIdem π ι` via `h((x, c), e) = ((e, 0), 0)`. -/
def coneHomotopy : Homotopy X.coneIdem (X.coneIdem ≫ X.coneπ ≫ X.coneι) :=
  homotopyCongr ((Homotopy.nullHomotopy' (C := cone X.bdJ) (D := cone X.bdJ) fun a b h ↦
    sndX X.bdJ a ≫ inlX X.φ a (a + 1) (down_rel_succ a) ≫ inlX X.bdJ a b h).add
      (Homotopy.refl (X.coneIdem ≫ X.coneπ ≫ X.coneι))) (by
    ext n
    rw [add_f_apply, Homotopy.nullHomotopicMap'_f (down_rel_succ n) (down_rel_pred n)]
    have h₁ := d_sndX X.bdJ n (n - 1) (down_rel_pred n)
    have h₂ := inlX_d X.bdJ (n + 1) n (n - 1) (down_rel_succ n) (down_rel_pred n)
    have h₃ := d_fstX X.φ (n + 1) (n - 1 + 1) (n - 1) (by simp) (down_rel_succ _)
    have h₄ := d_sndX X.φ (n + 1) (n - 1 + 1) (by simp)
    apply ext_from_X X.bdJ (n - 1) n (down_rel_pred n)
    · apply ext_from_X X.φ (n - 1) (n - 1 + 1) (down_rel_succ _) <;>
        apply ext_to_X X.bdJ n (n - 1) (down_rel_pred n) <;>
        (try apply ext_to_X X.φ (n - 1 + 1) (n - 1) (down_rel_succ _)) <;>
        simp [reassoc_of% h₁, reassoc_of% h₂, reassoc_of% h₃, reassoc_of% h₄,
          XIsoOfEq_hom_naturality]
    · apply ext_to_X X.bdJ n (n - 1) (down_rel_pred n) <;>
        (try apply ext_to_X X.φ (n - 1 + 1) (n - 1) (down_rel_succ _)) <;>
        simp [h₁, h₂, h₃, h₄, reassoc_of% h₁, reassoc_of% h₂, reassoc_of% h₃, reassoc_of% h₄,
          XIsoOfEq_hom_naturality, dualComplex_XIsoOfEq_hom]) (zero_add _)

@[simp]
lemma relTop_bdRel (r : ℤ) : relTop X.bdRel r = 0 := by
  simp [relTop, bdRel, Homotopy.ofEq]

@[reassoc]
lemma star_fstX_star_coneι (s k : ℤ) (h : (ComplexShape.down ℤ).Rel s k) :
    J.star (fstX X.bdJ s k h) ≫ J.star (X.coneι.f s) =
      J.star (inrX X.φ (k + 1)) ≫ (X.C.XIsoOfEq (by simp at h; omega : k + 1 = s)).hom := by
  obtain rfl : k = s - 1 := by simp at h; omega
  simp [← J.star_comp]
  simp [J.star_comp]

@[reassoc]
lemma star_sndX_star_coneι (s : ℤ) : J.star (sndX X.bdJ s) ≫ J.star (X.coneι.f s) = 0 := by
  simp [← J.star_comp]

/-- The relative duality map of the boundary pair is `(-1)^{N+1} (p ι)^*`. -/
lemma relDuality_bdRel :
    relDuality X.bdRel = (N + 1).negOnePow • dualHom J (N + 1) (X.p ≫ X.coneι) := by
  ext r
  apply cone.ext_star (J := J) X.bdJ (N + 1 - r) (N - r) (down_rel_sub N r)
  · simp [-coneι_f, bdφ, swapF_fstX_assoc, star_fstX_star_coneι_assoc, smul_smul]
    congr 1
    bd_sign_tac
  · simp [-coneι_f, bdφ, star_sndX_star_coneι_assoc]

/-- **The boundary pair is Poincaré** ([Ran80I, Prop. 3.4]): `Ψ = ±(p ι)^*` is a Kar equivalence,
with inverse `±(π p)^*`, since `ι π = 1` and `π ι ≃ 1` on `(Cone(j), p_∂ ⊕ p^*)`. -/
theorem isKarEquiv_relDuality :
    IsKarEquiv (dualHom J (N + 1) X.coneIdem) (dualHom J (N + 1) X.p) (relDuality X.bdRel) := by
  rw [relDuality_bdRel]
  suffices h : IsKarEquiv (dualHom J (N + 1) X.coneIdem) (dualHom J (N + 1) X.p)
      (dualHom J (N + 1) (X.p ≫ X.coneι)) by
    rcases Int.units_eq_one_or (N + 1).negOnePow with e | e <;> rw [e]
    · simpa using h
    · simpa using h.neg
  refine ⟨dualHom J (N + 1) (X.coneπ ≫ X.p), ?_, ⟨Homotopy.ofEq ?_⟩, ⟨homotopyCongr
    (dualHomotopy J (N + 1) X.coneHomotopy.symm) ?_ rfl⟩⟩
  · simp only [← dualHom_comp, assoc, reassoc_of% X.coneIdem_comp_coneπ, X.p_idem]
  · simp only [← dualHom_comp, assoc, X.coneι_coneπ_assoc, X.p_idem]
  · simp only [← dualHom_comp, assoc, reassoc_of% X.coneIdem_comp_coneπ, X.p_idem_assoc]

/-- Support: if `(C, p)` is concentrated in `[1, N+1]`, then `∂C` is concentrated in `[0, N]`.
(In general `∂C_r = C^{N+1-r} ⊕ C_{r+1}` lives in `[-1, N+1]`; Ranicki's `∂C` is
`(N)`-dimensional only up to the ends `C_0`, `C^0`.) -/
lemma bdP_support (h : SupportedIn X.p 1 (N + 1)) : SupportedIn X.bdP 0 N := by
  intro r hr
  rw [desuspMap_f, coneMap_f _ (r + 1) r (down_rel_succ r)]
  simp [h (r + 1) (by omega), h (N + 1 - r) (by omega)]

@[reassoc (attr := simp)]
lemma star_fstX_bdφ_f_fstX (r : ℤ) :
    J.star (fstX X.φ (N - r + 1) (N - r) (down_rel_succ _)) ≫ X.bdφ.f r ≫
      fstX X.φ (r + 1) r (down_rel_succ r) = 0 := by
  simp [bdφ, star_fstX_swapF_assoc]

@[reassoc (attr := simp)]
lemma star_fstX_bdφ_f_sndX (r : ℤ) :
    J.star (fstX X.φ (N - r + 1) (N - r) (down_rel_succ _)) ≫ X.bdφ.f r ≫ sndX X.φ (r + 1) =
      (r * N).negOnePow • ((X.C.XIsoOfEq (by omega : N + 1 - (N - r) = r + 1)).hom ≫
        X.p.f (r + 1)) := by
  simp [bdφ, star_fstX_swapF_assoc]

@[reassoc (attr := simp)]
lemma star_sndX_bdφ_f_fstX (r : ℤ) :
    J.star (sndX X.φ (N - r + 1)) ≫ X.bdφ.f r ≫ fstX X.φ (r + 1) r (down_rel_succ r) =
      (N + r).negOnePow • ((X.C.XIsoOfEq (by omega : N - r + 1 = N + 1 - r)).hom ≫
        J.star (X.p.f (N + 1 - r))) := by
  simp [bdφ, star_sndX_swapF_assoc]

@[reassoc (attr := simp)]
lemma star_sndX_bdφ_f_sndX (r : ℤ) :
    J.star (sndX X.φ (N - r + 1)) ≫ X.bdφ.f r ≫ sndX X.φ (r + 1) = 0 := by
  simp [bdφ, star_sndX_swapF_assoc]

/-- **The boundary** `∂(C, φ) = (∂C, p_∂, ∂φ)` ([Ran80I, Prop. 3.4]): an `N`-dimensional
strictly symmetric Poincaré complex (no Poincaré hypothesis on `φ`). -/
@[simps]
def boundary (h : SupportedIn X.p 1 (N + 1)) : SymPoincare J N where
  C := X.bdC
  p := X.bdP
  p_idem := X.bdP_idem
  support := X.bdP_support h
  φ := X.bdφ
  φ_kar := X.bdφ_kar
  symm := X.bdφ_symm
  poincare := X.bdφ_poincare

/-- **The boundary pair** `(j : ∂C ⟶ C^{N+1-*}, (0, ∂φ))` ([Ran80I, Prop. 3.4]): an
`(N+1)`-dimensional strictly symmetric Poincaré pair with boundary `∂(C, φ)`. -/
@[simps]
def boundaryPair (h : SupportedIn X.p 1 (N + 1)) : SymPair J N where
  bd := X.boundary h
  D := dualComplex J (N + 1) X.C
  pD := dualHom J (N + 1) X.p
  pD_idem := X.dualHom_p_idem
  support := (h.dualHom (J := J) (N := N + 1)).mono (by omega) (by omega)
  j := X.bdJ
  j_kar := X.bdJ_kar
  δφ := X.bdRel
  δφ_kar r r' := by simp [bdRel, Homotopy.ofEq]
  symm := by
    unfold IsSymmHomotopy
    erw [transposeHomotopy_hom]
    funext r r'
    simp [bdRel, Homotopy.ofEq, transposeHomFamily]
  poincare := X.isKarEquiv_relDuality

/-- `∂(C, φ)` is null-cobordant. -/
theorem nullCobordant_boundary (h : SupportedIn X.p 1 (N + 1)) :
    NullCobordant (X.boundary h) :=
  ⟨X.boundaryPair h, rfl⟩

end SymComplex

section Map

variable {J N} {W : Type u'} [Category.{v'} W] [Preadditive W] {J' : StrictInvolution W}
  (Φ : InvFunctor J J')

/-- The image `F(C, p, φ)` of a symmetric complex under a duality-preserving functor. -/
@[simps C p, implicit_reducible]
def SymComplex.map (X : SymComplex J N) : SymComplex J' N where
  C := Φ.mapC X.C
  p := Φ.mapH X.p
  p_idem := by rw [← Functor.map_comp, X.p_idem]
  φ := Φ.mapDual X.φ
  φ_kar := by
    rw [Φ.mapDual_eq, Φ.dualHom_mapH]
    simp only [assoc, Iso.hom_inv_id_assoc, ← Functor.map_comp, X.φ_kar]
  symm := by rw [IsStrictSymm, Φ.transposeHom_mapDual, X.symm]

lemma SymComplex.map_φ (X : SymComplex J N) : (X.map Φ).φ = Φ.mapDual X.φ := rfl

@[simp]
lemma SymComplex.map_φ_f (X : SymComplex J N) (r : ℤ) : (X.map Φ).φ.f r = Φ.F.map (X.φ.f r) := rfl

lemma SymPoincare.toSymComplex_map (P : SymPoincare J N) :
    (P.map Φ).toSymComplex = P.toSymComplex.map Φ := rfl

namespace BoundaryConstruction

lemma supportedIn_map {C : ChainComplex V ℤ} {p : C ⟶ C} {lo hi : ℤ} (h : SupportedIn p lo hi) :
    SupportedIn (Φ.mapH p) lo hi :=
  fun r hr ↦ by simp [h r hr]

@[simp]
lemma map_XIsoOfEq_hom (K : ChainComplex V ℤ) {a b : ℤ} (h : a = b) :
    Φ.F.map (K.XIsoOfEq h).hom = ((Φ.mapC K).XIsoOfEq h).hom := by
  subst h; simp

@[simp]
lemma map_units_smul {A B : V} (u : ℤˣ) (f : A ⟶ B) :
    Φ.F.map (u • f) = u • Φ.F.map f := by
  rw [Units.smul_def, Functor.map_zsmul, ← Units.smul_def]

variable [HasBinaryBiproducts V] {A B : ChainComplex V ℤ} (f : A ⟶ B)

@[reassoc (attr := simp)]
lemma map_inlX_fstX (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) :
    Φ.F.map (inlX f k i h) ≫ Φ.F.map (fstX f i k h) = 𝟙 _ := by
  rw [← Φ.F.map_comp, inlX_fstX, Φ.F.map_id]

@[reassoc (attr := simp)]
lemma map_inlX_sndX (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) :
    Φ.F.map (inlX f k i h) ≫ Φ.F.map (sndX f i) = 0 := by
  rw [← Φ.F.map_comp, inlX_sndX, Φ.F.map_zero]

@[reassoc (attr := simp)]
lemma map_inrX_fstX (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) :
    Φ.F.map (inrX f i) ≫ Φ.F.map (fstX f i k h) = 0 := by
  rw [← Φ.F.map_comp, inrX_fstX, Φ.F.map_zero]

@[reassoc (attr := simp)]
lemma map_inrX_sndX (i : ℤ) : Φ.F.map (inrX f i) ≫ Φ.F.map (sndX f i) = 𝟙 _ := by
  rw [← Φ.F.map_comp, inrX_sndX, Φ.F.map_id]

lemma map_cone_ext_from (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) {T : W}
    {a b : Φ.F.obj ((cone f).X i) ⟶ T}
    (h₁ : Φ.F.map (inlX f k i h) ≫ a = Φ.F.map (inlX f k i h) ≫ b)
    (h₂ : Φ.F.map (inrX f i) ≫ a = Φ.F.map (inrX f i) ≫ b) : a = b := by
  have e : 𝟙 (Φ.F.obj ((cone f).X i)) = Φ.F.map (fstX f i k h) ≫ Φ.F.map (inlX f k i h) +
      Φ.F.map (sndX f i) ≫ Φ.F.map (inrX f i) := by
    rw [← Φ.F.map_comp, ← Φ.F.map_comp, ← Φ.F.map_add, ← cone.id_X]
    exact (Φ.F.map_id _).symm
  rw [← id_comp a, ← id_comp b, e]
  simp only [add_comp, assoc, h₁, h₂]

end BoundaryConstruction

variable [HasBinaryBiproducts V]

variable [HasBinaryBiproducts W]

namespace SymComplex

variable (X : SymComplex J (N + 1))

/-- Components of the comparison `F(∂C) ≅ ∂(FC)`. -/
def mapBdIsoX (r : ℤ) : (Φ.mapC X.bdC).X r ≅ (X.map Φ).bdC.X r where
  hom := Φ.F.map (fstX X.φ (r + 1) r (down_rel_succ r)) ≫
      inlX (X.map Φ).φ r (r + 1) (down_rel_succ r) +
    Φ.F.map (sndX X.φ (r + 1)) ≫ inrX (X.map Φ).φ (r + 1)
  inv := fstX (X.map Φ).φ (r + 1) r (down_rel_succ r) ≫
      Φ.F.map (inlX X.φ r (r + 1) (down_rel_succ r)) +
    sndX (X.map Φ).φ (r + 1) ≫ Φ.F.map (inrX X.φ (r + 1))
  hom_inv_id := by
    apply map_cone_ext_from Φ X.φ (r + 1) r (down_rel_succ r) <;> simp
  inv_hom_id := by
    apply ext_from_X (X.map Φ).φ r (r + 1) (down_rel_succ r) <;> simp

@[reassoc (attr := simp)]
lemma map_inlX_mapBdIsoX (r : ℤ) : Φ.F.map (inlX X.φ r (r + 1) (down_rel_succ r)) ≫
    (X.mapBdIsoX Φ r).hom = inlX (X.map Φ).φ r (r + 1) (down_rel_succ r) := by
  simp [mapBdIsoX]

@[reassoc (attr := simp)]
lemma map_inrX_mapBdIsoX (r : ℤ) :
    Φ.F.map (inrX X.φ (r + 1)) ≫ (X.mapBdIsoX Φ r).hom = inrX (X.map Φ).φ (r + 1) := by
  simp [mapBdIsoX]

@[reassoc (attr := simp)]
lemma mapBdIsoX_fstX (r : ℤ) : (X.mapBdIsoX Φ r).hom ≫ fstX (X.map Φ).φ (r + 1) r
    (down_rel_succ r) = Φ.F.map (fstX X.φ (r + 1) r (down_rel_succ r)) := by
  simp [mapBdIsoX]

@[reassoc (attr := simp)]
lemma mapBdIsoX_sndX (r : ℤ) :
    (X.mapBdIsoX Φ r).hom ≫ sndX (X.map Φ).φ (r + 1) = Φ.F.map (sndX X.φ (r + 1)) := by
  simp [mapBdIsoX]

/-- **Naturality**: `F(∂C) ≅ ∂(FC)`. -/
def mapBdIso : Φ.mapC X.bdC ≅ (X.map Φ).bdC :=
  Hom.isoOfComponents (X.mapBdIsoX Φ) (fun r r' h ↦ by
    obtain rfl : r = r' + 1 := by simp at h; omega
    have h₁ := inlX_d (X.map Φ).φ (r' + 1 + 1) (r' + 1) r' (down_rel_succ _) (down_rel_succ _)
    have h₂ := inlX_d X.φ (r' + 1 + 1) (r' + 1) r' (down_rel_succ _) (down_rel_succ _)
    have h₃ := d_sndX (X.map Φ).φ (r' + 1 + 1) (r' + 1) (down_rel_succ _)
    have h₄ := d_sndX X.φ (r' + 1 + 1) (r' + 1) (down_rel_succ _)
    apply map_cone_ext_from Φ X.φ (r' + 1 + 1) (r' + 1) (down_rel_succ _) <;>
      apply ext_to_X (X.map Φ).φ (r' + 1) r' (down_rel_succ _) <;>
      simp <;> simp only [← Functor.map_comp] <;>
      simp [reassoc_of% h₁, reassoc_of% h₂, h₃, h₄, Φ.map_star])

@[simp]
lemma mapBdIso_hom_f (r : ℤ) : (X.mapBdIso Φ).hom.f r = (X.mapBdIsoX Φ r).hom := rfl

@[simp]
lemma mapBdIso_inv_f (r : ℤ) : (X.mapBdIso Φ).inv.f r = (X.mapBdIsoX Φ r).inv := rfl

@[reassoc (attr := simp)]
lemma star_fstX_star_mapBdIsoX (s : ℤ) :
    J'.star (fstX (X.map Φ).φ (s + 1) s (down_rel_succ s)) ≫ J'.star (X.mapBdIsoX Φ s).hom =
      Φ.F.map (J.star (fstX X.φ (s + 1) s (down_rel_succ s))) := by
  rw [← J'.star_comp, Φ.map_star]; congr 1; simp

@[reassoc (attr := simp)]
lemma star_sndX_star_mapBdIsoX (s : ℤ) :
    J'.star (sndX (X.map Φ).φ (s + 1)) ≫ J'.star (X.mapBdIsoX Φ s).hom =
      Φ.F.map (J.star (sndX X.φ (s + 1))) := by
  rw [← J'.star_comp, Φ.map_star]; congr 1; simp

lemma mapBdIso_hom_comp_bdP :
    (X.mapBdIso Φ).hom ≫ (X.map Φ).bdP = Φ.mapH X.bdP ≫ (X.mapBdIso Φ).hom := by
  ext r
  apply map_cone_ext_from Φ X.φ (r + 1) r (down_rel_succ r) <;>
    apply ext_to_X (X.map Φ).φ (r + 1) r (down_rel_succ r) <;>
    simp <;> simp only [← Functor.map_comp] <;> simp [Φ.map_star]

lemma mapBdIso_bdφ :
    dualHom J' N (X.mapBdIso Φ).hom ≫ Φ.mapDual X.bdφ ≫ (X.mapBdIso Φ).hom = (X.map Φ).bdφ := by
  ext r
  apply ext_to_X (X.map Φ).φ (r + 1) r (down_rel_succ r) <;>
    apply cone.ext_star (J := J') (X.map Φ).φ (N - r + 1) (N - r) (down_rel_succ _)
  all_goals simp
  all_goals simp only [← Functor.map_comp]
  all_goals simp [Φ.map_star]

/-- The boundary maps correspond: `F(j) = j_{FC}` under `F(∂C) ≅ ∂(FC)`. -/
lemma mapBdIso_hom_comp_bdJ :
    (X.mapBdIso Φ).hom ≫ (X.map Φ).bdJ = Φ.mapH X.bdJ ≫ (Φ.mapDualIso (N + 1) X.C).hom := by
  ext r
  simp [Φ.map_star]

/-- **Naturality of the boundary** under duality-preserving functors: `F(∂C, ∂φ)` and
`∂(FC, Fφ)` are (strictly) isometric. -/
def boundaryMap (h : SupportedIn X.p 1 (N + 1)) :
    SymPoincare.HomotopyIsometry ((X.boundary h).map Φ)
      ((X.map Φ).boundary (supportedIn_map Φ h)) :=
  .ofIso (X.mapBdIso Φ) (X.mapBdIso_hom_comp_bdP Φ) (X.mapBdIso_bdφ Φ)

lemma boundary_map_isometric (h : SupportedIn X.p 1 (N + 1)) :
    SymPoincare.Isometric ((X.boundary h).map Φ) ((X.map Φ).boundary (supportedIn_map Φ h)) :=
  ⟨X.boundaryMap Φ h⟩

@[simp]
lemma boundaryPair_map_bd (h : SupportedIn X.p 1 (N + 1)) :
    ((X.boundaryPair h).map Φ).bd = (X.boundary h).map Φ := rfl

end SymComplex

end Map

end

end HSFormal.LTheory

end

end _Consolidated_006

-- Source: HSFormal.LTheory.Model.GlueKar
section _Consolidated_007

@[expose] public section

/-!
# Two-out-of-three in the middle, and Kar complexes as complexes in `Karoubi V`

Support for `Model/Glue.lean` (gluing Poincaré pairs).

* `DegreewiseSplit.contractionMiddle`, `homotopyEquivMiddle`: **R2, middle** — for a strictly
  commuting ladder of degreewise split sequences whose outer maps are homotopy equivalences, the
  middle map is one (the cones form a degreewise split sequence with contractible ends).
* `karCx`, `karMap`: a Kar complex `(X, e)` (a chain idempotent `e`) as a complex in
  `Karoubi V`; `isKarEquiv_iff`: `IsKarEquiv e e' f` iff `karMap f` is a homotopy equivalence.
* `KarSplit`: degreewise split sequences of Kar complexes; `isKarEquiv_middle`: **R2, middle,
  in `Kar V`** (by transport to `Karoubi V`), and its dual `KarSplit.dual`.
* `IsKarEquiv.dualHom`, `IsKarEquiv.transposeHom`: duals and transposes of Kar equivalences.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V]

section Middle

variable [HasBinaryBiproducts V] {K M Q : ChainComplex V ℤ} {i : K ⟶ M} {q : M ⟶ Q}
  (S : DegreewiseSplit i q)

/-- **Two-out-of-three, middle**: an extension of contractible complexes along a degreewise split
sequence is contractible; with `θ = s d t`, the contraction is
`t h_K i + q h_Q s - q h_Q θ h_K i`. -/
def DegreewiseSplit.contractionMiddle (hK : Homotopy (𝟙 K) 0) (hQ : Homotopy (𝟙 Q) 0) :
    Homotopy (𝟙 M) 0 :=
  homotopyCongr (Homotopy.nullHomotopy' fun a b _ ↦ S.t a ≫ hK.hom a b ≫ i.f b +
    q.f a ≫ hQ.hom a b ≫ S.s b -
      q.f a ≫ hQ.hom a b ≫ S.s b ≫ M.d b a ≫ S.t a ≫ hK.hom a b ≫ i.f b) (by
      ext n
      rw [Homotopy.nullHomotopicMap'_f (down_rel_succ n) (down_rel_pred n)]
      have cK := contraction_comm hK n (n - 1) (n + 1) (down_rel_pred n) (down_rel_succ n)
      have cQ := contraction_comm hQ n (n - 1) (n + 1) (down_rel_pred n) (down_rel_succ n)
      have e₁ := S.d_t n (n - 1)
      have e₄ := S.s_d (n + 1) n
      have e₇ := S.s_d_t_d (n + 1) n (n - 1)
      have e₃ : M.d n (n - 1) ≫ q.f (n - 1) = q.f n ≫ Q.d n (n - 1) := (q.comm _ _).symm
      have e₂ : i.f (n + 1) ≫ M.d (n + 1) n = K.d (n + 1) n ≫ i.f n := i.comm _ _
      have eK : hK.hom n (n + 1) ≫ K.d (n + 1) n ≫ i.f n =
          i.f n - K.d n (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n := by
        have := congrArg (· ≫ i.f n) cK
        simp only [id_comp, add_comp, assoc] at this
        exact eq_sub_of_add_eq' this.symm
      have tK : S.t n ≫ i.f n = S.t n ≫ K.d n (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n +
          S.t n ≫ hK.hom n (n + 1) ≫ K.d (n + 1) n ≫ i.f n := by
        have := congrArg (fun x ↦ S.t n ≫ x ≫ i.f n) cK
        simpa only [id_comp, add_comp, comp_add, assoc] using this
      have sQ : q.f n ≫ S.s n = q.f n ≫ Q.d n (n - 1) ≫ hQ.hom (n - 1) n ≫ S.s n +
          q.f n ≫ hQ.hom n (n + 1) ≫ Q.d (n + 1) n ≫ S.s n := by
        have := congrArg (fun x ↦ q.f n ≫ x ≫ S.s n) cQ
        simpa only [id_comp, add_comp, comp_add, assoc] using this
      have θQ (Z : V) (x : Q.X n ⟶ Z) : x = Q.d n (n - 1) ≫ hQ.hom (n - 1) n ≫ x +
          hQ.hom n (n + 1) ≫ Q.d (n + 1) n ≫ x := by
        conv_lhs => rw [← id_comp x, cQ]
        simp only [add_comp, assoc]
      have eA : M.d n (n - 1) ≫ S.t (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n +
          S.t n ≫ hK.hom n (n + 1) ≫ i.f (n + 1) ≫ M.d (n + 1) n =
          S.t n ≫ i.f n + q.f n ≫ S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ hK.hom (n - 1) n ≫
            i.f n := by
        conv_lhs => rw [← assoc (M.d n (n - 1)), e₁, e₂]
        rw [tK]
        simp only [add_comp, assoc]
        abel
      have eB : M.d n (n - 1) ≫ q.f (n - 1) ≫ hQ.hom (n - 1) n ≫ S.s n +
          q.f n ≫ hQ.hom n (n + 1) ≫ S.s (n + 1) ≫ M.d (n + 1) n =
          q.f n ≫ S.s n + q.f n ≫ hQ.hom n (n + 1) ≫ S.s (n + 1) ≫ M.d (n + 1) n ≫ S.t n ≫
            i.f n := by
        conv_lhs => rw [← assoc (M.d n (n - 1)), e₃, e₄]
        rw [sQ]
        simp only [comp_add, assoc]
        abel
      have eC : M.d n (n - 1) ≫ q.f (n - 1) ≫ hQ.hom (n - 1) n ≫ S.s n ≫ M.d n (n - 1) ≫
          S.t (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n +
          q.f n ≫ hQ.hom n (n + 1) ≫ S.s (n + 1) ≫ M.d (n + 1) n ≫ S.t n ≫ hK.hom n (n + 1) ≫
            i.f (n + 1) ≫ M.d (n + 1) n =
          q.f n ≫ S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n +
            q.f n ≫ hQ.hom n (n + 1) ≫ S.s (n + 1) ≫ M.d (n + 1) n ≫ S.t n ≫ i.f n := by
        have e₇' : S.s (n + 1) ≫ M.d (n + 1) n ≫ S.t n ≫ K.d n (n - 1) ≫ hK.hom (n - 1) n ≫
            i.f n = -(Q.d (n + 1) n ≫ S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ hK.hom (n - 1) n ≫
            i.f n) := by
          simp only [← assoc] at e₇ ⊢
          rw [e₇, neg_comp, neg_comp]
        conv_lhs => rw [← assoc (M.d n (n - 1)), e₃, e₂, eK]
        conv_rhs => rw [θQ _ (S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n)]
        simp only [comp_sub, comp_add, assoc, e₇', comp_neg]
        abel
      have hsum := sub_eq_zero.mpr (congr_arg₂ (fun x y => x - y) (congr_arg₂ (· + ·) eA eB) eC)
      beta_reduce at hsum
      simp only [comp_add, comp_sub, add_comp, sub_comp, assoc, id_f]
      rw [← S.total n, ← sub_eq_zero]
      refine Eq.trans ?_ hsum
      abel) (by simp)

variable {K' M' Q' : ChainComplex V ℤ} {i' : K' ⟶ M'} {q' : M' ⟶ Q'} (S' : DegreewiseSplit i' q')

/-- **Two-out-of-three (R2), middle**: for a strictly commuting ladder of degreewise split
sequences whose outer maps are homotopy equivalences, the middle map `m` is one. -/
def homotopyEquivMiddle (el : HomotopyEquiv K K') (er : HomotopyEquiv Q Q') (m : M ⟶ M')
    (h₁ : i ≫ m = el.hom ≫ i') (h₂ : q ≫ er.hom = m ≫ q') : HomotopyEquiv M M' :=
  homotopyEquivOfCone ((S.cone S' h₁ h₂).contractionMiddle (coneContraction el)
    (coneContraction er))

@[simp]
lemma homotopyEquivMiddle_hom (el : HomotopyEquiv K K') (er : HomotopyEquiv Q Q') (m : M ⟶ M')
    (h₁ : i ≫ m = el.hom ≫ i') (h₂ : q ≫ er.hom = m ≫ q') :
    (homotopyEquivMiddle S S' el er m h₁ h₂).hom = m := rfl

end Middle

/-! ### Kar complexes as complexes in `Karoubi V` -/

section Kar

open Idempotents

variable {X Y Z : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} {e'' : Z ⟶ Z}

@[reassoc (attr := simp)]
lemma idem_f (he : e ≫ e = e) (r : ℤ) : e.f r ≫ e.f r = e.f r := by rw [← comp_f, he]

lemma kar_left {f : X ⟶ Y} (he : e ≫ e = e) (hf : e ≫ f ≫ e' = f) : e ≫ f = f :=
  calc e ≫ f = e ≫ e ≫ f ≫ e' := by rw [hf]
  _ = e ≫ f ≫ e' := by rw [← assoc, he]
  _ = f := hf

lemma kar_right {f : X ⟶ Y} (he' : e' ≫ e' = e') (hf : e ≫ f ≫ e' = f) : f ≫ e' = f :=
  calc f ≫ e' = (e ≫ f ≫ e') ≫ e' := by rw [hf]
  _ = e ≫ f ≫ e' := by simp only [assoc, he']
  _ = f := hf

@[reassoc]
lemma kar_left_f {f : X ⟶ Y} (he : e ≫ e = e) (hf : e ≫ f ≫ e' = f) (r : ℤ) :
    e.f r ≫ f.f r = f.f r := by
  rw [← comp_f, kar_left he hf]

@[reassoc]
lemma kar_right_f {f : X ⟶ Y} (he' : e' ≫ e' = e') (hf : e ≫ f ≫ e' = f) (r : ℤ) :
    f.f r ≫ e'.f r = f.f r := by
  rw [← comp_f, kar_right he' hf]

lemma kar_f {f : X ⟶ Y} (hf : e ≫ f ≫ e' = f) (r : ℤ) : e.f r ≫ f.f r ≫ e'.f r = f.f r := by
  rw [← comp_f, ← comp_f, hf]

variable (e) in
/-- The Kar complex `(X, e)` as a complex in `Karoubi V`: `(X_r, e_r)` with differential
`e_r d = d e_{r-1}`. -/
@[reducible] def karCx (he : e ≫ e = e) : ChainComplex (Karoubi V) ℤ where
  X r := ⟨X.X r, e.f r, idem_f he r⟩
  d r r' := ⟨e.f r ≫ X.d r r', by simp [e.comm_assoc, he]⟩
  shape r r' h := by ext; simp [X.shape r r' h]
  d_comp_d' r r' r'' _ _ := by ext; simp [e.comm_assoc]

@[simp]
lemma karCx_X_p (he : e ≫ e = e) (r : ℤ) : ((karCx e he).X r).p = e.f r := rfl

@[simp]
lemma karCx_d_f (he : e ≫ e = e) (r r' : ℤ) : ((karCx e he).d r r').f = e.f r ≫ X.d r r' := rfl

/-- A Kar chain map `f : (X, e) ⟶ (Y, e')` (`e f e' = f`) as a chain map in `Karoubi V`. -/
def karMap (he : e ≫ e = e) (he' : e' ≫ e' = e') (f : X ⟶ Y) (hf : e ≫ f ≫ e' = f) :
    karCx e he ⟶ karCx e' he' where
  f r := ⟨f.f r, kar_f hf r⟩
  comm' r r' _ := by
    ext
    simp only [Karoubi.comp_f, assoc]
    rw [← Hom.comm, kar_left_f_assoc he hf, kar_right_f_assoc he' hf]

@[simp]
lemma karMap_f_f (he : e ≫ e = e) (he' : e' ≫ e' = e') (f : X ⟶ Y) (hf : e ≫ f ≫ e' = f)
    (r : ℤ) : ((karMap he he' f hf).f r).f = f.f r := rfl

lemma kar_comp (he : e ≫ e = e) (he'' : e'' ≫ e'' = e'') {f : X ⟶ Y} (hf : e ≫ f ≫ e' = f) {g : Y ⟶ Z} (hg : e' ≫ g ≫ e'' = g) :
    e ≫ (f ≫ g) ≫ e'' = f ≫ g := by
  rw [assoc, kar_right he'' hg, ← assoc, kar_left he hf]

variable (he : e ≫ e = e) (he' : e' ≫ e' = e') (he'' : e'' ≫ e'' = e'')

lemma karMap_comp (f : X ⟶ Y) (hf : e ≫ f ≫ e' = f) (g : Y ⟶ Z) (hg : e' ≫ g ≫ e'' = g) :
    karMap he he' f hf ≫ karMap he' he'' g hg = karMap he he'' (f ≫ g) (kar_comp he he'' hf hg) := by
  ext; rfl

lemma karMap_id : karMap he he e (by simp [he]) = 𝟙 _ := by
  ext; rfl

lemma karMap_congr {f g : X ⟶ Y} (hf : e ≫ f ≫ e' = f) (hg : e ≫ g ≫ e' = g) (h : f = g) :
    karMap he he' f hf = karMap he he' g hg := by
  subst h; rfl

/-- The underlying chain map in `V` of a chain map in `Karoubi V`. -/
def ofKar (g : karCx e he ⟶ karCx e' he') : X ⟶ Y where
  f r := (g.f r).f
  comm' r r' _ := by
    have := congrArg Karoubi.Hom.f (g.comm r r')
    simp only [Karoubi.comp_f, assoc] at this
    have h₁ : e.f r ≫ X.d r r' ≫ (g.f r').f = X.d r r' ≫ (g.f r').f := by
      rw [← assoc, Hom.comm, assoc]
      congr 1
      exact Karoubi.p_comp (g.f r')
    have h₂ : (g.f r).f ≫ e'.f r = (g.f r).f := Karoubi.comp_p (g.f r)
    rw [← h₁, ← this, reassoc_of% h₂]

@[simp]
lemma ofKar_f (g : karCx e he ⟶ karCx e' he') (r : ℤ) : (ofKar he he' g).f r = (g.f r).f := rfl

lemma ofKar_kar (g : karCx e he ⟶ karCx e' he') : e ≫ ofKar he he' g ≫ e' = ofKar he he' g := by
  ext r
  exact (g.f r).comm

lemma karMap_ofKar (g : karCx e he ⟶ karCx e' he') :
    karMap he he' (ofKar he he' g) (ofKar_kar he he' g) = g := by
  ext; rfl

/-- A homotopy of Kar chain maps in `V` gives a homotopy in `Karoubi V`. -/
def karHomotopy' {f g : X ⟶ Y} (hf : e ≫ f ≫ e' = f) (hg : e ≫ g ≫ e' = g) (H : Homotopy f g) :
    Homotopy (karMap he he' f hf) (karMap he he' g hg) where
  hom i j := ⟨e.f i ≫ H.hom i j ≫ e'.f j, by simp [he, he']⟩
  zero i j h := by ext; simp [H.zero i j h]
  comm i := by
    have h := H.comm i
    rw [dNext_eq _ (down_rel_pred i), prevD_eq _ (down_rel_succ i)] at h ⊢
    ext
    have h' := congrArg (fun x ↦ e.f i ≫ x ≫ e'.f i) h
    simp only [comp_add, add_comp, assoc, kar_f hf, kar_f hg] at h'
    simp only [karMap_f_f, add_def, Karoubi.comp_f, assoc]
    rw [h', ← Hom.comm_assoc e, idem_f_assoc he, ← Hom.comm e', idem_f_assoc he']

/-- A homotopy in `Karoubi V` gives a homotopy of the underlying chain maps in `V`. -/
def homotopyOfKar {f g : X ⟶ Y} (hf : e ≫ f ≫ e' = f) (hg : e ≫ g ≫ e' = g)
    (H : Homotopy (karMap he he' f hf) (karMap he he' g hg)) : Homotopy f g where
  hom i j := (H.hom i j).f
  zero i j h := by rw [H.zero i j h]; rfl
  comm i := by
    have h := congrArg Karoubi.Hom.f (H.comm i)
    rw [dNext_eq _ (down_rel_pred i), prevD_eq _ (down_rel_succ i)] at h ⊢
    simp only [karMap_f_f, add_def, Karoubi.comp_f, assoc] at h
    have h₁ : e.f (i - 1) ≫ (H.hom (i - 1) i).f = (H.hom (i - 1) i).f :=
      Karoubi.p_comp (H.hom (i - 1) i)
    have h₂ : (H.hom i (i + 1)).f ≫ e'.f (i + 1) = (H.hom i (i + 1)).f :=
      Karoubi.comp_p (H.hom i (i + 1))
    rw [h, Hom.comm_assoc, h₁, reassoc_of% h₂]

/-- **Kar equivalences are homotopy equivalences in `Karoubi V`.** -/
theorem isKarEquiv_iff {f : X ⟶ Y} (hf : e ≫ f ≫ e' = f) :
    IsKarEquiv e e' f ↔ ∃ E : HomotopyEquiv (karCx e he) (karCx e' he'), E.hom = karMap he he' f hf := by
  constructor
  · rintro ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩
    refine ⟨⟨karMap he he' f hf, karMap he' he g hg,
      homotopyCongr (karHomotopy' he he (kar_comp he he hf hg) (by simp [he]) H₂)
        (karMap_comp he he' he _ _ _ _).symm (karMap_id he),
      homotopyCongr (karHomotopy' he' he' (kar_comp he' he' hg hf) (by simp [he']) H₁)
        (karMap_comp he' he he' _ _ _ _).symm (karMap_id he')⟩, rfl⟩
  · rintro ⟨E, hE⟩
    have hinv := karMap_ofKar he' he E.inv
    refine ⟨ofKar he' he E.inv, ofKar_kar he' he E.inv, ⟨homotopyOfKar he' he'
      (kar_comp he' he' (ofKar_kar he' he E.inv) hf) (by simp [he']) (homotopyCongr
        E.homotopyInvHomId ?_ (karMap_id he').symm)⟩, ⟨homotopyOfKar he he
      (kar_comp he he hf (ofKar_kar he' he E.inv)) (by simp [he]) (homotopyCongr
        E.homotopyHomInvId ?_ (karMap_id he).symm)⟩⟩
    · rw [hE]
      conv_lhs => rw [← hinv]
      exact karMap_comp he' he he' _ _ _ _
    · rw [hE]
      conv_lhs => rw [← hinv]
      exact karMap_comp he he' he _ _ _ _

end Kar

/-! ### Degreewise split sequences of Kar complexes and R2 in `Kar V` -/

section KarSplit

variable {K M Q K' M' Q' : ChainComplex V ℤ} {eK : K ⟶ K} {eM : M ⟶ M} {eQ : Q ⟶ Q}
  {eK' : K' ⟶ K'} {eM' : M' ⟶ M'} {eQ' : Q' ⟶ Q'}

variable (eK eM eQ) in
/-- A degreewise split short exact sequence `0 ⟶ (K, e_K) ⟶ (M, e_M) ⟶ (Q, e_Q) ⟶ 0` of Kar
complexes: Kar chain maps `i`, `q` with a degreewise Kar retraction `t` of `i` and Kar section
`s` of `q`, `ti + qs = e_M`. -/
structure KarSplit (i : K ⟶ M) (q : M ⟶ Q) where
  t : ∀ n, M.X n ⟶ K.X n
  s : ∀ n, Q.X n ⟶ M.X n
  t_kar : ∀ n, eM.f n ≫ t n ≫ eK.f n = t n
  s_kar : ∀ n, eQ.f n ≫ s n ≫ eM.f n = s n
  it : ∀ n, i.f n ≫ t n = eK.f n
  sq : ∀ n, s n ≫ q.f n = eQ.f n
  total : ∀ n, t n ≫ i.f n + q.f n ≫ s n = eM.f n

variable {i : K ⟶ M} {q : M ⟶ Q} {i' : K' ⟶ M'} {q' : M' ⟶ Q'}

open Idempotents in
/-- A Kar degreewise split sequence is a degreewise split sequence in `Karoubi V`. -/
def KarSplit.toKaroubi (S : KarSplit eK eM eQ i q) (heK : eK ≫ eK = eK) (heM : eM ≫ eM = eM)
    (heQ : eQ ≫ eQ = eQ) (hi : eK ≫ i ≫ eM = i) (hq : eM ≫ q ≫ eQ = q) :
    DegreewiseSplit (karMap heK heM i hi) (karMap heM heQ q hq) where
  t n := ⟨S.t n, S.t_kar n⟩
  s n := ⟨S.s n, S.s_kar n⟩
  it n := by ext; exact S.it n
  sq n := by ext; exact S.sq n
  total n := by ext; exact S.total n

variable [HasFiniteBiproducts V]

/-- **R2, middle, in `Kar V`**: for a strictly commuting ladder of Kar degreewise split
sequences whose outer maps are Kar equivalences, the middle map is a Kar equivalence. -/
theorem isKarEquiv_middle (heK : eK ≫ eK = eK) (heM : eM ≫ eM = eM) (heQ : eQ ≫ eQ = eQ)
    (heK' : eK' ≫ eK' = eK') (heM' : eM' ≫ eM' = eM') (heQ' : eQ' ≫ eQ' = eQ')
    (hi : eK ≫ i ≫ eM = i) (hq : eM ≫ q ≫ eQ = q) (hi' : eK' ≫ i' ≫ eM' = i')
    (hq' : eM' ≫ q' ≫ eQ' = q') (S : KarSplit eK eM eQ i q) (S' : KarSplit eK' eM' eQ' i' q')
    {l : K ⟶ K'} {m : M ⟶ M'} {r : Q ⟶ Q'} (hl : eK ≫ l ≫ eK' = l) (hm : eM ≫ m ≫ eM' = m)
    (hr : eQ ≫ r ≫ eQ' = r) (h₁ : i ≫ m = l ≫ i') (h₂ : q ≫ r = m ≫ q')
    (el : IsKarEquiv eK eK' l) (er : IsKarEquiv eQ eQ' r) : IsKarEquiv eM eM' m := by
  have : HasBinaryBiproducts (Idempotents.Karoubi V) := hasBinaryBiproducts_of_finite_biproducts _
  obtain ⟨El, hEl⟩ := (isKarEquiv_iff heK heK' hl).1 el
  obtain ⟨Er, hEr⟩ := (isKarEquiv_iff heQ heQ' hr).1 er
  refine (isKarEquiv_iff heM heM' hm).2 ⟨homotopyEquivMiddle (S.toKaroubi heK heM heQ hi hq)
    (S'.toKaroubi heK' heM' heQ' hi' hq') El Er (karMap heM heM' m hm) ?_ ?_, rfl⟩
  · rw [hEl, karMap_comp, karMap_comp]
    exact karMap_congr _ _ _ _ h₁
  · rw [hEr, karMap_comp, karMap_comp]
    exact karMap_congr _ _ _ _ h₂

end KarSplit

/-! ### Duals -/

section Dual

variable (J : StrictInvolution V) (N : ℤ)

variable {K M Q : ChainComplex V ℤ} {eK : K ⟶ K} {eM : M ⟶ M} {eQ : Q ⟶ Q} {i : K ⟶ M}
  {q : M ⟶ Q}

/-- The `N`-dual of a Kar degreewise split sequence. -/
def KarSplit.dual (S : KarSplit eK eM eQ i q) :
    KarSplit (dualHom J N eQ) (dualHom J N eM) (dualHom J N eK) (dualHom J N q)
      (dualHom J N i) where
  t n := J.star (S.s (N - n))
  s n := J.star (S.t (N - n))
  t_kar n := by simp only [dualHom_f, ← J.star_comp, assoc, S.s_kar]
  s_kar n := by simp only [dualHom_f, ← J.star_comp, assoc, S.t_kar]
  it n := by simp only [dualHom_f, ← J.star_comp, S.sq]
  sq n := by simp only [dualHom_f, ← J.star_comp, S.it]
  total n := by
    simp only [dualHom_f, ← J.star_comp, ← J.star_add]
    rw [add_comm, S.total]

variable {J N}

lemma dualHom_idem {X : ChainComplex V ℤ} {e : X ⟶ X} (he : e ≫ e = e) :
    dualHom J N e ≫ dualHom J N e = dualHom J N e := by
  rw [← dualHom_comp, he]

lemma dualHom_kar {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} {f : X ⟶ Y}
    (hf : e ≫ f ≫ e' = f) : dualHom J N e' ≫ dualHom J N f ≫ dualHom J N e = dualHom J N f := by
  rw [← dualHom_comp, ← dualHom_comp, assoc, hf]

/-- The dual of a Kar equivalence is a Kar equivalence. -/
lemma IsKarEquiv.dualHom {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} {f : X ⟶ Y}
    (h : IsKarEquiv e e' f) :
    IsKarEquiv (HSFormal.Compression.dualHom J N e') (HSFormal.Compression.dualHom J N e)
      (HSFormal.Compression.dualHom J N f) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  exact ⟨HSFormal.Compression.dualHom J N g, dualHom_kar hg,
    ⟨homotopyCongr (dualHomotopy J N H₂) (dualHom_comp _ _ _ _) rfl⟩,
    ⟨homotopyCongr (dualHomotopy J N H₁) (dualHom_comp _ _ _ _) rfl⟩⟩

/-- The bidual isomorphism is a Kar equivalence `(C^{**}, e^{**}) ⟶ (C, e)`. -/
lemma isKarEquiv_bidual {X : ChainComplex V ℤ} {e : X ⟶ X} (he : e ≫ e = e) :
    IsKarEquiv (HSFormal.Compression.dualHom J N (HSFormal.Compression.dualHom J N e)) e
      (bidual J N X).hom := by
  refine ⟨e ≫ (bidual J N X).inv, ?_, ⟨Homotopy.ofEq ?_⟩, ⟨Homotopy.ofEq ?_⟩⟩
  · rw [← cancel_mono (bidual J N X).hom]
    simp [dualHom_dualHom_comp_bidual_hom, he]
  · simp
  · rw [← assoc, ← dualHom_dualHom_comp_bidual_hom, assoc, Iso.hom_inv_id, comp_id]

/-- The transpose of a Kar equivalence `φ : (C^{N-*}, e^*) ⟶ (D, e')` is a Kar equivalence
`Tφ : (D^{N-*}, e'^*) ⟶ (C, e)`. -/
lemma IsKarEquiv.transposeHom {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y}
    {f : dualComplex J N X ⟶ Y} (he : e ≫ e = e) (he' : e' ≫ e' = e')
    (h : IsKarEquiv (HSFormal.Compression.dualHom J N e) e' f) :
    IsKarEquiv (HSFormal.Compression.dualHom J N e') e (HSFormal.LTheory.transposeHom J N f) :=
  h.dualHom.comp (isKarEquiv_bidual he) (dualHom_idem he') (dualHom_idem (dualHom_idem he)) he

end Dual


end

end HSFormal.LTheory

end

end _Consolidated_007

-- Source: HSFormal.LTheory.Model.GlueHomotopy
section _Consolidated_008

@[expose] public section

/-!
# Homotopy lemmas for gluing Poincaré pairs

Generic support for `Model/Glue.lean`:

* `transposeHomFamily_conjMap`, `IsSymmHomotopy.conjMap`: `T` commutes with conjugation by a
  chain map; `conjHomotopy_refl_hom`, `transposeHomotopy_conjHomotopy_hom`: the transpose of the
  conjugation homotopy `K^* ψ f + f'^* ψ K` of `K : f ≃ f'` is the other ordering, and
  `conjHomotopy_sub_transpose`: they differ by the boundary of `L = K^* ψ K` (`conjL`).
* `relTopDiff`, `relDualityHomotopy`, `relTopDiffHomotopy`: two relative boundaries differing by
  a boundary `dL - Ld` have homotopic relative duality maps (used to symmetrize the union).
* `transposeHom_relDuality_f_sndX`/`_fstX`: the components `δφ`, `-φ j^*` of `TΨ`.
* `KarSplit.compress`, `isKarEquiv_middle_of_comm`: R2 (middle) for ladders whose row maps
  commute with the Kar idempotents.
* `kar_conjMap`, `kar_conjHomotopy`: Kar compatibility of conjugated homotopies.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

/-! ### Transposes of conjugated homotopies -/

section TransposeConj

variable {B D U : ChainComplex V ℤ}

/-- `T` commutes with conjugation by a chain map `ι`: `T(ι h ι^*) = ι (T h) ι^*`. -/
lemma transposeHomFamily_conjMap (ι : D ⟶ U) (h : ∀ i k, (dualComplex J N D).X i ⟶ D.X k) :
    transposeHomFamily J N (C := U) (D := U)
        (fun i k ↦ (dualHom J N ι).f i ≫ h i k ≫ ι.f k) =
      fun i k ↦ (dualHom J N ι).f i ≫ transposeHomFamily J N h i k ≫ ι.f k := by
  funext r r'
  simp only [transposeHomFamily, dualHom_f, J.star_comp, J.star_star, bidual_hom_f,
    Linear.units_smul_comp, Linear.comp_units_smul, assoc, f_comp_eqToHom ι (sub_sub_cancel N r')]

/-- Conjugating a symmetric homotopy by a chain map gives a symmetric homotopy. -/
lemma IsSymmHomotopy.conjMap {φ φ' : dualComplex J N D ⟶ D} {H : Homotopy φ φ'}
    (hH : IsSymmHomotopy J N H) (ι : D ⟶ U) :
    IsSymmHomotopy J N ((H.compRight ι).compLeft (dualHom J N ι)) := by
  rw [IsSymmHomotopy, transposeHomotopy_hom] at hH ⊢
  have e : ((H.compRight ι).compLeft (dualHom J N ι)).hom =
      fun i k ↦ (dualHom J N ι).f i ≫ H.hom i k ≫ ι.f k := by
    funext i k; simp
  rw [e, transposeHomFamily_conjMap, hH]

lemma dualHomotopy_compLeft_hom {C : ChainComplex V ℤ} {f g : D ⟶ U} (H : Homotopy f g)
    (e : C ⟶ D) (r r' : ℤ) :
    (dualHomotopy J N (H.compLeft e)).hom r r' =
      (dualHomotopy J N H).hom r r' ≫ (dualHom J N e).f r' := by
  simp [J.star_comp]

lemma dualHomotopy_trans_hom {f g h : D ⟶ U} (H₁ : Homotopy f g) (H₂ : Homotopy g h) (r r' : ℤ) :
    (dualHomotopy J N (H₁.trans H₂)).hom r r' =
      (dualHomotopy J N H₁).hom r r' + (dualHomotopy J N H₂).hom r r' := by
  simp [J.star_add]

variable (ψ : dualComplex J N B ⟶ B) {f f' : B ⟶ U} (K : Homotopy f f')

/-- The conjugation homotopy `f ψ f^* ≃ f' ψ f'^*` of `K : f ≃ f'` (with `ψ` fixed) is
`K^* ψ f + f'^* ψ K` (one of the two orderings). -/
lemma conjHomotopy_refl_hom (i k : ℤ) :
    (conjHomotopy K (Homotopy.refl ψ)).hom i k =
      (dualHomotopy J N K).hom i k ≫ ψ.f k ≫ f.f k + (dualHom J N f').f i ≫ ψ.f i ≫ K.hom i k := by
  simp [conjHomotopy, Homotopy.comp]

/-- The transpose of the conjugation homotopy is the other ordering `f^* ψ K + K^* ψ f'`. -/
lemma transposeHomotopy_conjHomotopy_hom (hψ : IsStrictSymm J N ψ) (i k : ℤ) :
    (transposeHomotopy J N (conjHomotopy K (Homotopy.refl ψ))).hom i k =
      (dualHom J N f).f i ≫ ψ.f i ≫ K.hom i k + (dualHomotopy J N K).hom i k ≫ ψ.f k ≫ f'.f k := by
  have hψ' (r : ℤ) : (dualHom J N ψ).f r ≫ (bidual J N B).hom.f r = ψ.f r := by
    rw [← comp_f]; exact congrArg (fun φ ↦ φ.f r) hψ
  have hf' : (dualHom J N (dualHom J N f')).f k ≫ (bidual J N U).hom.f k =
      (bidual J N B).hom.f k ≫ f'.f k := by
    rw [← comp_f, dualHom_dualHom_comp_bidual_hom, comp_f]
  simp only [transposeHomotopy, Homotopy.compRight_hom, conjHomotopy, Homotopy.comp,
    dualHomotopy_trans_hom, dualHomotopy_compRight_hom, dualHomotopy_compLeft_hom, add_comp,
    assoc, dualHomotopy_dualHomotopy_hom_comp, comp_f, dualHom_comp, hf']
  simp only [Homotopy.refl, Homotopy.ofEq, dualHomotopy_hom, Pi.zero_apply, J.star_zero,
    smul_zero, zero_comp, comp_zero, zero_add, ← assoc, hψ']

/-- The second-order homotopy `L = K^* ψ K` between the two orderings of the conjugation
homotopy. -/
def conjL (i k : ℤ) : (dualComplex J N U).X i ⟶ U.X k :=
  (dualHomotopy J N K).hom i (i + 1) ≫ ψ.f (i + 1) ≫ K.hom (i + 1) k

/-- The two orderings of the conjugation homotopy differ by the boundary `dL - Ld` of
`L = K^* ψ K`. -/
lemma conjHomotopy_sub_transpose (hψ : IsStrictSymm J N ψ) (i i₀ i₁ i₂ : ℤ) (h₀ : i₀ + 1 = i)
    (h₁ : i + 1 = i₁) (h₂ : i₁ + 1 = i₂) :
    (conjHomotopy K (Homotopy.refl ψ)).hom i i₁ -
        (transposeHomotopy J N (conjHomotopy K (Homotopy.refl ψ))).hom i i₁ =
      conjL ψ K i i₂ ≫ U.d i₂ i₁ - (dualComplex J N U).d i i₀ ≫ conjL ψ K i₀ i₁ := by
  subst h₀ h₁ h₂
  rw [conjHomotopy_refl_hom, transposeHomotopy_conjHomotopy_hom ψ K hψ]
  have cK := homotopy_comm K (i₀ + 1 + 1) (i₀ + 1) (i₀ + 1 + 1 + 1) (by simp) (by simp)
  have cD := homotopy_comm (dualHomotopy J N K) (i₀ + 1) i₀ (i₀ + 1 + 1) (by simp) (by simp)
  have cψ : (dualComplex J N B).d (i₀ + 1 + 1) (i₀ + 1) ≫ ψ.f (i₀ + 1) =
      ψ.f (i₀ + 1 + 1) ≫ B.d (i₀ + 1 + 1) (i₀ + 1) := (ψ.comm _ _).symm
  rw [cK, cD]
  simp only [conjL, add_comp, comp_add, assoc, reassoc_of% cψ]
  abel

end TransposeConj

/-! ### Changing the relative boundary by a second-order homotopy -/

section RelTopDiff

variable {C D : ChainComplex V ℤ} {j : C ⟶ D} {φ : dualComplex J N C ⟶ C}
  (H₁ H₂ : Homotopy (dualHom J N j ≫ φ ≫ j) 0)

/-- The difference `δφ₁ - δφ₂` of two relative boundaries is a chain map
`D^{N+1-*} ⟶ D`. -/
def relTopDiff : dualComplex J (N + 1) D ⟶ D where
  f r := relTop H₁ r - relTop H₂ r
  comm' r r' h := by
    rw [sub_comp, relTop_comm H₁ r r' h, relTop_comm H₂ r r' h, comp_sub]
    abel

@[simp]
lemma relTopDiff_f (r : ℤ) : (relTopDiff H₁ H₂).f r = relTop H₁ r - relTop H₂ r := rfl

variable [HasBinaryBiproducts V]

lemma relDuality_eq_add :
    relDuality H₁ = relDuality H₂ + dualHom J (N + 1) (inr j) ≫ relTopDiff H₁ H₂ := by
  ext r
  simp only [relDuality_f, add_f_apply, comp_f, dualHom_f, inr_f, relTopDiff_f, comp_sub]
  abel

/-- Relative boundaries whose difference is null-homotopic have homotopic relative duality
maps. -/
def relDualityHomotopy (hΔ : Homotopy (relTopDiff H₁ H₂) 0) :
    Homotopy (relDuality H₁) (relDuality H₂) :=
  homotopyCongr ((Homotopy.refl (relDuality H₂)).add (hΔ.compLeft (dualHom J (N + 1) (inr j))))
    (relDuality_eq_add H₁ H₂).symm (by simp)

omit [HasBinaryBiproducts V] in
/-- If `δφ₁ - δφ₂ = dL - Ld` for a degree-two family `L`, then `δφ₁ - δφ₂ ≃ 0` as chain maps
`D^{N+1-*} ⟶ D`. -/
def relTopDiffHomotopy (L : ∀ i k, (dualComplex J N D).X i ⟶ D.X k)
    (hL : ∀ i i₀ i₁ i₂, i₀ + 1 = i → i + 1 = i₁ → i₁ + 1 = i₂ →
      H₁.hom i i₁ - H₂.hom i i₁ = L i i₂ ≫ D.d i₂ i₁ - (dualComplex J N D).d i i₀ ≫ L i₀ i₁) :
    Homotopy (relTopDiff H₁ H₂) 0 :=
  homotopyCongr (Homotopy.nullHomotopy' fun r r' _ ↦
    (D.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ L (r - 1) r') (by
      ext r
      rw [Homotopy.nullHomotopicMap'_f (down_rel_succ r) (down_rel_pred r)]
      have h := hL (r - 1) (r - 1 - 1) r (r + 1) (by omega) (by omega) (by omega)
      have e := XIsoOfEq_star_d (J := J) D (by omega : N + 1 - (r - 1) = N - (r - 1 - 1))
        (by omega : N + 1 - r = N - (r - 1))
      simp only [relTopDiff_f, relTop]
      rw [← comp_sub, h]
      simp only [comp_sub, Linear.units_smul_comp, Linear.comp_units_smul,
        reassoc_of% e]
      rw [show (r - 1).negOnePow = -r.negOnePow by rw [Int.negOnePow_sub, Int.negOnePow_one]; simp]
      simp only [Units.neg_smul, sub_neg_eq_add, assoc]
      abel) rfl

end RelTopDiff

variable [HasBinaryBiproducts V]

/-! ### The transpose of a relative duality map -/

section TransposeRelDuality

variable {C D : ChainComplex V ℤ} {j : C ⟶ D} {φ : dualComplex J N C ⟶ C}
  (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0)

@[reassoc]
lemma eqToHom_sndX {a b : ℤ} (h : a = b) (h' : (cone j).X a = (cone j).X b) :
    eqToHom h' ≫ sndX j b = sndX j a ≫ eqToHom (congrArg D.X h) := by
  subst h; simp

@[reassoc]
lemma eqToHom_fstX {a b a' b' : ℤ} (h : a = b) (h' : (cone j).X a = (cone j).X b)
    (ha : (ComplexShape.down ℤ).Rel a a') (hb : (ComplexShape.down ℤ).Rel b b') :
    eqToHom h' ≫ fstX j b b' hb =
      fstX j a a' ha ≫ eqToHom (congrArg C.X (by simp at ha hb; omega : a' = b')) := by
  subst h
  obtain rfl : a' = b' := by simp at ha hb; omega
  simp

lemma star_relDuality_f (r : ℤ) :
    J.star ((relDuality H).f r) = J.star (relTop H r) ≫ inrX j (N + 1 - r) +
      (r + 1).negOnePow • J.star (j.f r) ≫ J.star (φ.f r) ≫ inlX j (N - r) (N + 1 - r)
        (down_rel_sub N r) := by
  simp [J.star_add, J.star_comp]

/-- The `D`-component of the transposed relative duality map is `δφ` (by `T δφ = δφ`). -/
lemma transposeHom_relDuality_f_sndX (hH : IsSymmHomotopy J N H) (r : ℤ) :
    (transposeHom J (N + 1) (relDuality H)).f r ≫ sndX j r = relTop H r := by
  rw [transposeHom_f, Linear.units_smul_comp, assoc, eqToHom_sndX (sub_sub_cancel (N + 1) r),
    star_relDuality_f]
  simp only [add_comp, assoc, inrX_sndX_assoc, Linear.units_smul_comp, inlX_sndX_assoc, zero_comp,
    comp_zero, smul_zero, add_zero]
  exact relTop_transpose H hH r

omit [HasBinaryBiproducts V] in
lemma XIsoOfEq_star_j_star_φ {a b m : ℤ} (h : a = b) (e₁ : C.X (N - b) = C.X m)
    (e₂ : C.X (N - a) = C.X m) :
    (D.XIsoOfEq h).hom ≫ J.star (j.f b) ≫ J.star (φ.f b) ≫ eqToHom e₁ =
      J.star (j.f a) ≫ J.star (φ.f a) ≫ eqToHom e₂ := by
  subst h; simp

/-- The `ΣC`-component of the transposed relative duality map is `-φ j^*`. -/
lemma transposeHom_relDuality_f_fstX (hφ : IsStrictSymm J N φ) (r : ℤ) :
    (transposeHom J (N + 1) (relDuality H)).f r ≫ fstX j r (r - 1) (down_rel_pred r) =
      -((D.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ J.star (j.f (N - (r - 1))) ≫
        φ.f (r - 1)) := by
  rw [transposeHom_f, Linear.units_smul_comp, assoc,
    eqToHom_fstX (sub_sub_cancel (N + 1) r) _ (down_rel_sub N (N + 1 - r)), star_relDuality_f]
  simp only [add_comp, assoc, inrX_fstX_assoc, zero_comp, comp_zero, zero_add,
    Linear.units_smul_comp, inlX_fstX_assoc]
  have hφ' := congrArg (fun ψ ↦ ψ.f (r - 1)) hφ
  simp only [transposeHom_f] at hφ'
  rw [← hφ', Linear.comp_units_smul, Linear.comp_units_smul,
    XIsoOfEq_star_j_star_φ (e₂ := congrArg C.X (by omega)),
    smul_smul, ← Int.negOnePow_add, ← Units.neg_smul, ← Int.negOnePow_succ]
  congr 1
  exact negOnePow_eq_of_eq (N + 1 - r) (by ring)

/-- The relative duality map of a Kar relative boundary is a Kar morphism. -/
lemma relDuality_kar {pB : C ⟶ C} {pD : D ⟶ D} (hpD : pD ≫ pD = pD) (h : pB ≫ j = j ≫ pD)
    (hj : j ≫ pD = j) (hφ : dualHom J N pB ≫ φ = φ)
    (hH : ∀ r r', (dualHom J N pD).f r ≫ H.hom r r' ≫ pD.f r' = H.hom r r') :
    dualHom J (N + 1) (coneMap pB pD h) ≫ relDuality H ≫ pD = relDuality H := by
  have hL (r r' : ℤ) : (dualHom J N pD).f r ≫ H.hom r r' = H.hom r r' := by
    conv_lhs => rw [← hH]
    rw [← assoc, ← comp_f, ← dualHom_comp, hpD, hH]
  have hR (r r' : ℤ) : H.hom r r' ≫ pD.f r' = H.hom r r' := by
    conv_lhs => rw [← hH]
    rw [assoc, assoc, ← comp_f, hpD, hH]
  have hj' (r : ℤ) : j.f r ≫ pD.f r = j.f r := by rw [← comp_f, hj]
  rw [← assoc, dualHom_coneMap_comp_relDuality h H hφ hL]
  ext r
  simp [relTop, hR, hj']

omit [HasBinaryBiproducts V] in
/-- The transpose of a Kar morphism `(C^{N-*}, e^*) ⟶ (D, e')` is a Kar morphism. -/
lemma transposeHom_kar {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y}
    {f : dualComplex J N X ⟶ Y} (hf : dualHom J N e ≫ f ≫ e' = f) :
    dualHom J N e' ≫ transposeHom J N f ≫ e = transposeHom J N f := by
  rw [← transposeHom_comp, hf]

end TransposeRelDuality

/-! ### R2 (middle) for maps commuting with the idempotents -/

section CompressSplit

variable {K M Q K' M' Q' : ChainComplex V ℤ} {eK : K ⟶ K} {eM : M ⟶ M} {eQ : Q ⟶ Q}
  {eK' : K' ⟶ K'} {eM' : M' ⟶ M'} {eQ' : Q' ⟶ Q'} {i : K ⟶ M} {q : M ⟶ Q} {i' : K' ⟶ M'}
  {q' : M' ⟶ Q'}

omit [HasBinaryBiproducts V] in
/-- Compressing the maps of a Kar split sequence whose maps commute with the idempotents. -/
def KarSplit.compress (S : KarSplit eK eM eQ i q) (heK : eK ≫ eK = eK) (heM : eM ≫ eM = eM)
    (heQ : eQ ≫ eQ = eQ) (hq : eM ≫ q = q ≫ eQ) : KarSplit eK eM eQ (eK ≫ i) (eM ≫ q) where
  t := S.t
  s := S.s
  t_kar := S.t_kar
  s_kar := S.s_kar
  it n := by rw [comp_f, assoc, S.it, idem_f heK]
  sq n := by
    have : S.s n ≫ eM.f n = S.s n := by rw [← S.s_kar n]; simp [idem_f heM]
    rw [comp_f, reassoc_of% this, S.sq]
  total n := by
    have h₁ : S.t n ≫ eK.f n = S.t n := by rw [← S.t_kar n]; simp [idem_f heK]
    have h₂ : eQ.f n ≫ S.s n = S.s n := by rw [← S.s_kar n]; simp [idem_f_assoc heQ]
    have h₃ : eM.f n ≫ q.f n = q.f n ≫ eQ.f n := by rw [← comp_f, hq, comp_f]
    simp only [comp_f, assoc, reassoc_of% h₁, reassoc_of% h₃, h₂, S.total]

variable [HasFiniteBiproducts V]

omit [HasBinaryBiproducts V] in
/-- **R2, middle, in `Kar V`**, for maps of the rows commuting with the idempotents. -/
theorem isKarEquiv_middle_of_comm (heK : eK ≫ eK = eK) (heM : eM ≫ eM = eM)
    (heQ : eQ ≫ eQ = eQ) (heK' : eK' ≫ eK' = eK') (heM' : eM' ≫ eM' = eM')
    (heQ' : eQ' ≫ eQ' = eQ') (hi : eK ≫ i = i ≫ eM) (hq : eM ≫ q = q ≫ eQ)
    (hi' : eK' ≫ i' = i' ≫ eM') (hq' : eM' ≫ q' = q' ≫ eQ') (S : KarSplit eK eM eQ i q)
    (S' : KarSplit eK' eM' eQ' i' q') {l : K ⟶ K'} {m : M ⟶ M'} {r : Q ⟶ Q'}
    (hl : eK ≫ l ≫ eK' = l) (hm : eM ≫ m ≫ eM' = m) (hr : eQ ≫ r ≫ eQ' = r)
    (h₁ : i ≫ m = l ≫ i') (h₂ : q ≫ r = m ≫ q') (el : IsKarEquiv eK eK' l)
    (er : IsKarEquiv eQ eQ' r) : IsKarEquiv eM eM' m := by
  have kar_of_comm {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} {f : X ⟶ Y}
      (he : e ≫ e = e) (he' : e' ≫ e' = e') (h : e ≫ f = f ≫ e') : e ≫ (e ≫ f) ≫ e' = e ≫ f := by
    rw [assoc, ← h, reassoc_of% he, reassoc_of% he]
  refine isKarEquiv_middle heK heM heQ heK' heM' heQ' (kar_of_comm heK heM hi)
    (kar_of_comm heM heQ hq) (kar_of_comm heK' heM' hi') (kar_of_comm heM' heQ' hq')
    (S.compress heK heM heQ hq) (S'.compress heK' heM' heQ' hq') hl hm hr ?_ ?_ el er
  · rw [assoc, h₁]
    simp only [← assoc, kar_left heK hl, kar_right heK' hl]
  · rw [assoc, h₂]
    simp only [← assoc, kar_left heM hm, kar_right heM' hm]

end CompressSplit

/-! ### Kar compatibility of conjugated homotopies -/

section KarConj

variable {B D U : ChainComplex V ℤ}

omit [HasBinaryBiproducts V] in
lemma kar_conjMap {pD : D ⟶ D} {pU : U ⟶ U} (ι : D ⟶ U) (hι : ι ≫ pU = pD ≫ ι)
    {φ φ' : dualComplex J N D ⟶ D} (H : Homotopy φ φ')
    (hH : ∀ r r', (dualHom J N pD).f r ≫ H.hom r r' ≫ pD.f r' = H.hom r r') (r r' : ℤ) :
    (dualHom J N pU).f r ≫ ((H.compRight ι).compLeft (dualHom J N ι)).hom r r' ≫ pU.f r' =
      ((H.compRight ι).compLeft (dualHom J N ι)).hom r r' := by
  have h₁ : (dualHom J N pU).f r ≫ (dualHom J N ι).f r =
      (dualHom J N ι).f r ≫ (dualHom J N pD).f r := by
    rw [← comp_f, ← dualHom_comp, hι, dualHom_comp, comp_f]
  have h₂ : ι.f r' ≫ pU.f r' = pD.f r' ≫ ι.f r' := by rw [← comp_f, hι, comp_f]
  simp only [Homotopy.compLeft_hom, Homotopy.compRight_hom, assoc, h₂, reassoc_of% h₁]
  rw [← assoc (H.hom r r'), ← assoc ((dualHom J N pD).f r), hH]

omit [HasBinaryBiproducts V] in
lemma kar_conjHomotopy {pB : B ⟶ B} {pU : U ⟶ U} {f f' : B ⟶ U} (K : Homotopy f f')
    (hK : ∀ i k, K.hom i k ≫ pU.f k = pB.f i ≫ K.hom i k) (hf : f ≫ pU = f) (hf' : f' ≫ pU = f')
    (ψ : dualComplex J N B ⟶ B) (hψ : dualHom J N pB ≫ ψ = ψ) (hψ' : ψ ≫ pB = ψ) (r r' : ℤ) :
    (dualHom J N pU).f r ≫ (conjHomotopy K (Homotopy.refl ψ)).hom r r' ≫ pU.f r' =
      (conjHomotopy K (Homotopy.refl ψ)).hom r r' := by
  have h₁ : (dualHom J N pU).f r ≫ (dualHomotopy J N K).hom r r' =
      (dualHomotopy J N K).hom r r' ≫ (dualHom J N pB).f r' := by
    simp only [dualHom_f, dualHomotopy_hom, Linear.comp_units_smul, Linear.units_smul_comp,
      ← J.star_comp, hK]
  have h₂ : (dualHom J N pU).f r ≫ (dualHom J N f').f r = (dualHom J N f').f r := by
    rw [← comp_f, ← dualHom_comp, hf']
  have h₃ (k : ℤ) : (dualHom J N pB).f k ≫ ψ.f k = ψ.f k := by rw [← comp_f, hψ]
  have h₄ (k : ℤ) : ψ.f k ≫ pB.f k = ψ.f k := by rw [← comp_f, hψ']
  have h₅ (k : ℤ) : f.f k ≫ pU.f k = f.f k := by rw [← comp_f, hf]
  have h₃' (k : ℤ) {Z : V} (x : B.X k ⟶ Z) : (dualHom J N pB).f k ≫ ψ.f k ≫ x = ψ.f k ≫ x := by
    rw [← assoc, h₃]
  simp only [conjHomotopy_refl_hom, add_comp, comp_add, assoc, h₅, hK, reassoc_of% h₄,
    reassoc_of% h₁, reassoc_of% h₂, h₃']

end KarConj

end

end HSFormal.LTheory

end

end _Consolidated_008

-- Source: HSFormal.LTheory.Model.Glue
section _Consolidated_009

@[expose] public section

/-!
# Gluing symmetric Poincaré pairs along a boundary component (Ran80I §3)

For a Poincaré pair `W = (j_W : C_P ⟶ D_W, (δφ_W, φ_P))` whose boundary splits as
`P ≅ A ⊕ B` (`BdSplit`: Kar maps `ι_A, ι_B, π_A, π_B`, `φ_P = ι_A φ_A ι_A^* + ι_B φ_B ι_B^*`) and
a pair `Y = (j_Y : C_B ⟶ D_Y, (δφ_Y, -φ_B))` with boundary `-B`, the **union**

  `U = D_W ∪_{C_B} D_Y = Cone(u)`,  `u = (ι_B j_W, j_Y) : C_B ⟶ D_W ⊕ D_Y`,

with boundary map `a' : C_A ⟶ D_W ⟶ U` is a Poincaré pair with boundary `A` (`PairOn.glue`).

* **Structure.** With `K' : β' ≃ -c'` the cone null-homotopy of `u` (`β' = ι_B j_W`,
  `c' = j_Y`, into `U`), the union structure is
  `Hns = ι_W δφ_W ι_W^* + (K'^*(-φ_B)β' + c'^* φ_B K') + ι_Y δφ_Y ι_Y^*` (`Glue.Hns`), the
  relative boundary of `a'` (signs: M2 conventions of `Pairs.lean`, `δφ : Homotopy (jφj^*) 0`).
* **Poincaré duality** (`Glue.poincare_Hns`): R2 (middle) on the strictly commuting ladder
  `0 ⟶ Cone(j_W)^{N+1-*} ⟶ Cone(a')^{N+1-*} ⟶ D_Y^{N+1-*} ⟶ 0` over
  `0 ⟶ D_W ⟶ U ⟶ Cone(j_Y) ⟶ 0` with verticals `Ψ_W`, `Ψ_Z`, `TΨ_Y`
  (`square_left`, `square_right`); R2 in `Kar V` is transported to `Karoubi V`
  (`GlueKar.lean`).
* **Strict symmetry.** `Hns` is not `T`-invariant (Ranicki's union structure has a `φ_1`); the
  pair uses its symmetrization `δφZ = ½(Hns + T Hns)`, whose relative duality map is homotopic
  to that of `Hns` because `T Hns - Hns = dL - Ld` with `L = -½ K'^*(-φ_B)K'`
  (`relDualityδφZHomotopy`). So the strict-symmetry Karoubi encoding needs **no change**.

The closed union `D ∪_C D'` (both pairs on the whole boundary) and the cobordism consequences
are in `Model/Cobordism.lean`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

variable [HasBinaryBiproducts V]

/-! ### Pairs with prescribed boundary, and splittings of the boundary -/

/-- A Poincaré pair with prescribed boundary `P`: the fields of `SymPair` other than `bd`
(`SymPair.bd` is a field, so `NullCobordant (A.sum B b)` cannot be destructured by `subst`). -/
structure PairOn (P : SymPoincare J N) where
  D : ChainComplex V ℤ
  pD : D ⟶ D
  pD_idem : pD ≫ pD = pD
  support : SupportedIn pD 0 (N + 1)
  j : P.C ⟶ D
  j_kar : P.p ≫ j ≫ pD = j
  δφ : Homotopy (dualHom J N j ≫ P.φ ≫ j) 0
  δφ_kar : ∀ r r', (dualHom J N pD).f r ≫ δφ.hom r r' ≫ pD.f r' = δφ.hom r r'
  symm : IsSymmHomotopy J N δφ
  poincare : IsKarEquiv (dualHom J (N + 1) (coneMap P.p pD (comm_of_kar P.p_idem pD_idem j_kar)))
    pD (relDuality δφ)

namespace PairOn

variable {P : SymPoincare J N}

/-- The pair with boundary `P`. -/
@[simps]
def toPair (T : PairOn P) : SymPair J N :=
  ⟨P, T.D, T.pD, T.pD_idem, T.support, T.j, T.j_kar, T.δφ, T.δφ_kar, T.symm, T.poincare⟩

end PairOn

/-- A pair, as a pair on its boundary. -/
def SymPair.toPairOn (T : SymPair J N) : PairOn T.bd :=
  ⟨T.D, T.pD, T.pD_idem, T.support, T.j, T.j_kar, T.δφ, T.δφ_kar, T.symm, T.poincare⟩

lemma nullCobordant_iff_nonempty_pairOn {P : SymPoincare J N} :
    NullCobordant P ↔ Nonempty (PairOn P) :=
  ⟨fun ⟨T, hT⟩ ↦ hT ▸ ⟨T.toPairOn⟩, fun ⟨T⟩ ↦ ⟨T.toPair, rfl⟩⟩

/-- A splitting `P ≅ A ⊕ B` of a Poincaré complex by Kar maps: `ι_A π_A + ι_B π_B = p_P`,
orthogonality, and `φ_P = ι_A φ_A ι_A^* + ι_B φ_B ι_B^*`. -/
structure BdSplit (P A B : SymPoincare J N) where
  ιA : A.C ⟶ P.C
  ιB : B.C ⟶ P.C
  πA : P.C ⟶ A.C
  πB : P.C ⟶ B.C
  ιA_kar : A.p ≫ ιA ≫ P.p = ιA
  ιB_kar : B.p ≫ ιB ≫ P.p = ιB
  πA_kar : P.p ≫ πA ≫ A.p = πA
  πB_kar : P.p ≫ πB ≫ B.p = πB
  ιA_πA : ιA ≫ πA = A.p
  ιB_πB : ιB ≫ πB = B.p
  ιA_πB : ιA ≫ πB = 0
  ιB_πA : ιB ≫ πA = 0
  total : πA ≫ ιA + πB ≫ ιB = P.p
  φ_eq : P.φ = dualHom J N ιA ≫ A.φ ≫ ιA + dualHom J N ιB ≫ B.φ ≫ ιB

namespace PairOn

variable {P : SymPoincare J N} (T : PairOn P)

@[reassoc (attr := simp)]
lemma pD_idem_f (n : ℤ) : T.pD.f n ≫ T.pD.f n = T.pD.f n := idem_f T.pD_idem n

@[reassoc (attr := simp)]
lemma j_pD_f (n : ℤ) : T.j.f n ≫ T.pD.f n = T.j.f n := by
  rw [← comp_f]; exact congrArg (fun f ↦ f.f n) T.toPair.j_comp_pD

@[reassoc (attr := simp)]
lemma p_j_f (n : ℤ) : P.p.f n ≫ T.j.f n = T.j.f n := by
  rw [← comp_f]; exact congrArg (fun f ↦ f.f n) T.toPair.p_comp_j

/-- The idempotent `p_P ⊕ p_D` of `Cone(j)`. -/
abbrev coneIdem : cone T.j ⟶ cone T.j :=
  coneMap P.p T.pD (comm_of_kar P.p_idem T.pD_idem T.j_kar)

end PairOn

namespace BdSplit

variable {P A B : SymPoincare J N} (σ : BdSplit P A B) (n : ℤ)

omit [HasBinaryBiproducts V]

@[reassoc (attr := simp)]
lemma ιA_πA_f : σ.ιA.f n ≫ σ.πA.f n = A.p.f n := by rw [← comp_f, σ.ιA_πA]
@[reassoc (attr := simp)]
lemma ιB_πB_f : σ.ιB.f n ≫ σ.πB.f n = B.p.f n := by rw [← comp_f, σ.ιB_πB]
@[reassoc (attr := simp)]
lemma ιA_πB_f : σ.ιA.f n ≫ σ.πB.f n = 0 := by rw [← comp_f, σ.ιA_πB, zero_f]
@[reassoc (attr := simp)]
lemma ιB_πA_f : σ.ιB.f n ≫ σ.πA.f n = 0 := by rw [← comp_f, σ.ιB_πA, zero_f]
@[reassoc (attr := simp)]
lemma p_ιA_f : A.p.f n ≫ σ.ιA.f n = σ.ιA.f n := kar_left_f A.p_idem σ.ιA_kar n
@[reassoc (attr := simp)]
lemma ιA_p_f : σ.ιA.f n ≫ P.p.f n = σ.ιA.f n := kar_right_f P.p_idem σ.ιA_kar n
@[reassoc (attr := simp)]
lemma p_ιB_f : B.p.f n ≫ σ.ιB.f n = σ.ιB.f n := kar_left_f B.p_idem σ.ιB_kar n
@[reassoc (attr := simp)]
lemma ιB_p_f : σ.ιB.f n ≫ P.p.f n = σ.ιB.f n := kar_right_f P.p_idem σ.ιB_kar n
@[reassoc (attr := simp)]
lemma p_πA_f : P.p.f n ≫ σ.πA.f n = σ.πA.f n := kar_left_f P.p_idem σ.πA_kar n
@[reassoc (attr := simp)]
lemma πA_p_f : σ.πA.f n ≫ A.p.f n = σ.πA.f n := kar_right_f A.p_idem σ.πA_kar n
@[reassoc (attr := simp)]
lemma p_πB_f : P.p.f n ≫ σ.πB.f n = σ.πB.f n := kar_left_f P.p_idem σ.πB_kar n
@[reassoc (attr := simp)]
lemma πB_p_f : σ.πB.f n ≫ B.p.f n = σ.πB.f n := kar_right_f B.p_idem σ.πB_kar n

lemma total_f : σ.πA.f n ≫ σ.ιA.f n + σ.πB.f n ≫ σ.ιB.f n = P.p.f n := by
  rw [← comp_f, ← comp_f, ← add_f_apply, σ.total]

end BdSplit

/-! ### The union `D_W ∪_B D_Y` -/

namespace Glue

variable {P A B : SymPoincare J N} (σ : BdSplit P A B) (W : PairOn P) (Y : PairOn B.neg)

/-- The bicones of `D_W ⊕ D_Y`. -/
abbrev bS (r : ℤ) : BinaryBicone (W.D.X r) (Y.D.X r) := BinaryBiproduct.bicone _ _

/-- `D_W ⊕ D_Y`. -/
abbrev S : ChainComplex V ℤ := sumComplex (bS W Y)

/-- `β = ι_B j_W : C_B ⟶ D_W`. -/
def β : B.C ⟶ W.D := σ.ιB ≫ W.j

/-- `a = ι_A j_W : C_A ⟶ D_W`. -/
def a : A.C ⟶ W.D := σ.ιA ≫ W.j

/-- `j_Y : C_B ⟶ D_Y` (the boundary of `Y` is `-B`, with underlying complex `C_B`). -/
def jY : B.C ⟶ Y.D := Y.j

lemma jY_f (r : ℤ) : (jY Y).f r = Y.j.f r := rfl

/-- `u = (β, j_Y) : C_B ⟶ D_W ⊕ D_Y`. -/
def u : B.C ⟶ S W Y := β σ W ≫ sumInl (bS W Y) + jY Y ≫ sumInr (bS W Y)

/-- **The union** `U = D_W ∪_{C_B} D_Y = Cone(u)`. -/
abbrev U : ChainComplex V ℤ := cone (u σ W Y)

/-- `D_W ⟶ U`. -/
def ιW : W.D ⟶ U σ W Y := sumInl (bS W Y) ≫ inr (u σ W Y)

/-- `D_Y ⟶ U`. -/
def ιY : Y.D ⟶ U σ W Y := sumInr (bS W Y) ≫ inr (u σ W Y)

/-- The idempotent `p_W ⊕ p_Y` of `D_W ⊕ D_Y`. -/
def pS : S W Y ⟶ S W Y :=
  sumFst (bS W Y) ≫ W.pD ≫ sumInl (bS W Y) + sumSnd (bS W Y) ≫ Y.pD ≫ sumInr (bS W Y)

lemma W_j_comp_pD : W.j ≫ W.pD = W.j := W.toPair.j_comp_pD
lemma Y_j_comp_pD : jY Y ≫ Y.pD = jY Y := Y.toPair.j_comp_pD
lemma p_comp_W_j : P.p ≫ W.j = W.j := W.toPair.p_comp_j
lemma p_comp_Y_j : B.p ≫ jY Y = jY Y := Y.toPair.p_comp_j

omit [HasBinaryBiproducts V] in
include σ in
lemma p_comp_ιB : B.p ≫ σ.ιB = σ.ιB := kar_left B.p_idem σ.ιB_kar

lemma β_pD : β σ W ≫ W.pD = β σ W := by rw [β, assoc, W_j_comp_pD]

lemma p_β : B.p ≫ β σ W = β σ W := by rw [β, ← assoc, p_comp_ιB]

lemma u_pS : B.p ≫ u σ W Y = u σ W Y ≫ pS W Y := by
  simp only [u, pS, comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add]
  rw [reassoc_of% (p_β σ W), reassoc_of% (p_comp_Y_j Y), reassoc_of% (β_pD σ W),
    reassoc_of% (Y_j_comp_pD Y)]

/-- The idempotent `p_B ⊕ p_W ⊕ p_Y` of the union. -/
abbrev pU : U σ W Y ⟶ U σ W Y := coneMap B.p (pS W Y) (u_pS σ W Y)

lemma pS_idem : pS W Y ≫ pS W Y = pS W Y := by
  simp [pS, add_comp, comp_add, reassoc_of% W.pD_idem, reassoc_of% Y.pD_idem]

lemma pU_idem : pU σ W Y ≫ pU σ W Y = pU σ W Y := coneMap_idem _ B.p_idem (pS_idem W Y)

lemma inr_coneMap {B' D' B'' D'' : ChainComplex V ℤ} {j : B' ⟶ D'} {j' : B'' ⟶ D''}
    {m : B' ⟶ B''} {n : D' ⟶ D''} (h : m ≫ j' = j ≫ n) : inr j ≫ coneMap m n h = n ≫ inr j' := by
  ext i; simp

@[reassoc]
lemma ιW_pU : ιW σ W Y ≫ pU σ W Y = W.pD ≫ ιW σ W Y := by
  rw [ιW, assoc, inr_coneMap, ← assoc, ← assoc]
  congr 1
  simp [pS, comp_add]

@[reassoc]
lemma ιY_pU : ιY σ W Y ≫ pU σ W Y = Y.pD ≫ ιY σ W Y := by
  rw [ιY, assoc, inr_coneMap, ← assoc, ← assoc]
  congr 1
  simp [pS, comp_add]

/-- The boundary inclusion `a' : C_A ⟶ D_W ⟶ U` of the glued pair. -/
@[implicit_reducible] def a' : A.C ⟶ U σ W Y := a σ W ≫ ιW σ W Y

/-- `β' : C_B ⟶ D_W ⟶ U`. -/
@[implicit_reducible] def β' : B.C ⟶ U σ W Y := β σ W ≫ ιW σ W Y

/-- `c' : C_B ⟶ D_Y ⟶ U`. -/
@[implicit_reducible] def c' : B.C ⟶ U σ W Y := jY Y ≫ ιY σ W Y

include σ in
omit [HasBinaryBiproducts V] in
lemma p_comp_ιA : A.p ≫ σ.ιA = σ.ιA := kar_left A.p_idem σ.ιA_kar

lemma a'_kar : A.p ≫ a' σ W Y ≫ pU σ W Y = a' σ W Y := by
  rw [a', a, assoc, assoc, ιW_pU, reassoc_of% (W_j_comp_pD W), ← assoc, p_comp_ιA, assoc]

lemma β'_pU : β' σ W Y ≫ pU σ W Y = β' σ W Y := by
  rw [β', assoc, ιW_pU, reassoc_of% (β_pD σ W)]

lemma c'_pU : c' σ W Y ≫ pU σ W Y = c' σ W Y := by
  rw [c', assoc, ιY_pU, reassoc_of% (Y_j_comp_pD Y)]

lemma u_comp_inr : u σ W Y ≫ inr (u σ W Y) = β' σ W Y + c' σ W Y := by
  simp [u, β', c', ιW, ιY, add_comp]
  rfl

/-- The cone null-homotopy `β' + c' ≃ 0`, as `K' : β' ≃ -c'` (its components are
`inlX : C_B ⟶ Σ C_B ⊂ U`). -/
def K' : Homotopy (β' σ W Y) (-c' σ W Y) :=
  homotopyCongr ((inrCompHomotopy (u σ W Y) down_exists_rel).add (Homotopy.refl (-c' σ W Y)))
    (by rw [u_comp_inr]; abel) (by simp)

lemma K'_hom (i k : ℤ) :
    (K' σ W Y).hom i k = (inrCompHomotopy (u σ W Y) down_exists_rel).hom i k := by
  simp [K']

lemma K'_hom_pU (i k : ℤ) :
    (K' σ W Y).hom i k ≫ (pU σ W Y).f k = B.p.f i ≫ (K' σ W Y).hom i k := by
  by_cases h : (ComplexShape.down ℤ).Rel k i
  · rw [K'_hom, inrCompHomotopy_hom _ _ _ _ h]
    simp
  · rw [K'_hom, (inrCompHomotopy _ _).zero _ _ h]
    simp

/-- The `D_W`-part `ι_W δφ_W ι_W^*` of the union structure. -/
def HW : Homotopy (dualHom J N (ιW σ W Y) ≫ (dualHom J N W.j ≫ P.φ ≫ W.j) ≫ ιW σ W Y)
    (dualHom J N (ιW σ W Y) ≫ 0 ≫ ιW σ W Y) :=
  (W.δφ.compRight (ιW σ W Y)).compLeft (dualHom J N (ιW σ W Y))

/-- The `D_Y`-part `ι_Y δφ_Y ι_Y^*` of the union structure. -/
def HY : Homotopy (dualHom J N (ιY σ W Y) ≫ (dualHom J N Y.j ≫ B.neg.φ ≫ Y.j) ≫ ιY σ W Y)
    (dualHom J N (ιY σ W Y) ≫ 0 ≫ ιY σ W Y) :=
  (Y.δφ.compRight (ιY σ W Y)).compLeft (dualHom J N (ιY σ W Y))

/-- The cross term: the conjugation homotopy `β' (-φ_B) β'^* ≃ c' (-φ_B) c'^*` of `K'`. -/
def G : Homotopy (dualHom J N (β' σ W Y) ≫ (-B.φ) ≫ β' σ W Y)
    (dualHom J N (-c' σ W Y) ≫ (-B.φ) ≫ (-c' σ W Y)) :=
  conjHomotopy (K' σ W Y) (Homotopy.refl (-B.φ))

/-- The (non-symmetric) union structure `δφ_W ∪_{φ_B} δφ_Y` on `U`, a relative boundary for
`a' : C_A ⟶ U`: `ι_W δφ_W ι_W^* + (K'^* (-φ_B) β' + c'^* φ_B K') + ι_Y δφ_Y ι_Y^*`. -/
def Hns : Homotopy (dualHom J N (a' σ W Y) ≫ A.φ ≫ a' σ W Y) 0 :=
  homotopyCongr ((HW σ W Y).add ((G σ W Y).trans (homotopyCongr (HY σ W Y)
    (by simp [c', jY]) rfl)))
    (by rw [σ.φ_eq]; simp [a', β', a, β, add_comp, comp_add]) (by simp)

lemma Hns_hom (i k : ℤ) : (Hns σ W Y).hom i k =
    (HW σ W Y).hom i k + ((G σ W Y).hom i k + (HY σ W Y).hom i k) := by
  simp [Hns]

lemma Hns_kar (r r' : ℤ) :
    (dualHom J N (pU σ W Y)).f r ≫ (Hns σ W Y).hom r r' ≫ (pU σ W Y).f r' =
      (Hns σ W Y).hom r r' := by
  have hW : (dualHom J N (pU σ W Y)).f r ≫ (HW σ W Y).hom r r' ≫ (pU σ W Y).f r' =
      (HW σ W Y).hom r r' := kar_conjMap (ιW σ W Y) (ιW_pU σ W Y) W.δφ W.δφ_kar r r'
  have hY : (dualHom J N (pU σ W Y)).f r ≫ (HY σ W Y).hom r r' ≫ (pU σ W Y).f r' =
      (HY σ W Y).hom r r' := kar_conjMap (ιY σ W Y) (ιY_pU σ W Y) Y.δφ Y.δφ_kar r r'
  have hG : (dualHom J N (pU σ W Y)).f r ≫ (G σ W Y).hom r r' ≫ (pU σ W Y).f r' =
      (G σ W Y).hom r r' := kar_conjHomotopy (K' σ W Y) (K'_hom_pU σ W Y) (β'_pU σ W Y)
    (by rw [neg_comp, c'_pU]) (-B.φ) (by simp) (by simp) r r'
  rw [Hns_hom]
  simp only [comp_add, add_comp, hW, hG, hY]

lemma HW_symm : IsSymmHomotopy J N (HW σ W Y) := W.symm.conjMap _

lemma HY_symm : IsSymmHomotopy J N (HY σ W Y) := Y.symm.conjMap _

lemma transposeHomotopy_Hns_hom (i k : ℤ) :
    (transposeHomotopy J N (Hns σ W Y)).hom i k =
      (HW σ W Y).hom i k + ((transposeHomotopy J N (G σ W Y)).hom i k + (HY σ W Y).hom i k) := by
  have e : (Hns σ W Y).hom = (HW σ W Y).hom + ((G σ W Y).hom + (HY σ W Y).hom) := by
    funext i k; exact Hns_hom σ W Y i k
  have hW := HW_symm σ W Y
  have hY := HY_symm σ W Y
  rw [IsSymmHomotopy, transposeHomotopy_hom] at hW hY
  rw [transposeHomotopy_hom, e, transposeHomFamily_add, transposeHomFamily_add, hW, hY,
    ← transposeHomotopy_hom]
  rfl

variable [Linear ℚ V]

omit [Linear ℚ V] in
lemma isStrictSymm_a' : IsStrictSymm J N (dualHom J N (a' σ W Y) ≫ A.φ ≫ a' σ W Y) :=
  A.symm.conj _

omit [Linear ℚ V] in
lemma isStrictSymm_zero : IsStrictSymm J N (0 : dualComplex J N (U σ W Y) ⟶ U σ W Y) := by
  simp [IsStrictSymm]

/-- **The union structure** `δφ_W ∪_{φ_B} δφ_Y`: the symmetrization of `Hns`, a symmetric
relative boundary for `a' : C_A ⟶ U`. -/
def δφZ : Homotopy (dualHom J N (a' σ W Y) ≫ A.φ ≫ a' σ W Y) 0 :=
  symmHomotopy (isStrictSymm_a' σ W Y) (isStrictSymm_zero σ W Y) (Hns σ W Y)

lemma δφZ_symm : IsSymmHomotopy J N (δφZ σ W Y) := isSymmHomotopy_symmHomotopy _ _ _

lemma δφZ_kar (r r' : ℤ) :
    (dualHom J N (pU σ W Y)).f r ≫ (δφZ σ W Y).hom r r' ≫ (pU σ W Y).f r' =
      (δφZ σ W Y).hom r r' :=
  kar_symmHomotopy_hom (pU_idem σ W Y) _ _ _ (Hns_kar σ W Y) r r'

/-- The symmetrization changes the relative duality map only up to homotopy: the defect is
`d L - L d` with `L = -½ K'^* (-φ_B) K'`. -/
def relDualityδφZHomotopy : Homotopy (relDuality (δφZ σ W Y)) (relDuality (Hns σ W Y)) :=
  relDualityHomotopy _ _ (relTopDiffHomotopy _ _
    (fun i k ↦ (-(1 / 2 : ℚ)) • conjL (-B.φ) (K' σ W Y) i k) (by
      intro i i₀ i₁ i₂ h₀ h₁ h₂
      have h := conjHomotopy_sub_transpose (-B.φ) (K' σ W Y) B.symm.neg i i₀ i₁ i₂ h₀ h₁ h₂
      rw [δφZ, symmHomotopy_hom, ← transposeHomotopy_hom]
      simp only [Pi.smul_apply, Pi.add_apply, transposeHomotopy_Hns_hom, Hns_hom]
      change (G σ W Y).hom i i₁ - (transposeHomotopy J N (G σ W Y)).hom i i₁ = _ at h
      rw [Linear.smul_comp, Linear.comp_smul, ← smul_sub, ← h]
      module))

/-! #### The ladder -/

omit [Linear ℚ V]

/-- `n_W : U ⟶ Cone(j_W)`, `(x_B, y_W, y_Y) ↦ (ι_B x_B, y_W)`. -/
def nW : U σ W Y ⟶ cone W.j :=
  coneMap (j := u σ W Y) (j' := W.j) σ.ιB (sumFst (bS W Y)) (by simp [u, β])

lemma ιW_nW : ιW σ W Y ≫ nW σ W Y = inr W.j := by
  rw [ιW, nW, assoc, inr_coneMap, sumInl_sumFst_assoc]

lemma ιY_nW : ιY σ W Y ≫ nW σ W Y = 0 := by
  rw [ιY, nW, assoc, inr_coneMap, sumInr_sumFst_assoc, zero_comp]

/-- The null-homotopy `a' n_W = ι_A j_W inr ≃ 0`. -/
def hπ : Homotopy (a' σ W Y ≫ nW σ W Y) 0 :=
  homotopyCongr ((inrCompHomotopy W.j down_exists_rel).compLeft σ.ιA)
    (by rw [a', a, assoc, assoc, ιW_nW]) (by simp)

/-- `π : Cone(a') ⟶ Cone(j_W)`, `(x_A, x_B, y_W, y_Y) ↦ (ι_A x_A + ι_B x_B, y_W)`. -/
def π : cone (a' σ W Y) ⟶ cone W.j := desc (a' σ W Y) (nW σ W Y) (hπ σ W Y)

@[reassoc (attr := simp)]
lemma inlX_π (i k : ℤ) (h : (ComplexShape.down ℤ).Rel k i) :
    inlX (a' σ W Y) i k h ≫ (π σ W Y).f k = σ.ιA.f i ≫ inlX W.j i k h := by
  rw [π, inlX_desc_f _ _ _ _ _ h, hπ, homotopyCongr_hom, Homotopy.compLeft_hom,
    inrCompHomotopy_hom _ _ _ _ h]

@[reassoc (attr := simp)]
lemma inrX_π (i : ℤ) : inrX (a' σ W Y) i ≫ (π σ W Y).f i = (nW σ W Y).f i := by
  rw [π, inrX_desc_f]

/-- `ι_Y' : D_Y ⟶ U ⟶ Cone(a')`. -/
def ιY' : Y.D ⟶ cone (a' σ W Y) := ιY σ W Y ≫ inr (a' σ W Y)

/-- `ρ : U ⟶ Cone(j_Y)`, `(x_B, y_W, y_Y) ↦ (x_B, y_Y)`. -/
def ρ : U σ W Y ⟶ cone Y.j :=
  coneMap (j := u σ W Y) (j' := Y.j) (𝟙 B.C) (sumSnd (bS W Y)) (by simp [u, jY])

/-- The idempotent of `Cone(a')`. -/
abbrev pM : cone (a' σ W Y) ⟶ cone (a' σ W Y) :=
  coneMap A.p (pU σ W Y) (comm_of_kar A.p_idem (pU_idem σ W Y) (a'_kar σ W Y))

/-- The degreewise split sequence `0 ⟶ D_Y ⟶ Cone(a') ⟶ Cone(j_W) ⟶ 0` (Kar). -/
def splitTop : KarSplit Y.pD (pM σ W Y) W.coneIdem (ιY' σ W Y) (π σ W Y) where
  t n := sndX (a' σ W Y) n ≫ sndX (u σ W Y) n ≫ (bS W Y n).snd ≫ Y.pD.f n
  s n := fstX W.j n (n - 1) (down_rel_pred n) ≫ (σ.πA.f (n - 1) ≫
      inlX (a' σ W Y) (n - 1) n (down_rel_pred n) + σ.πB.f (n - 1) ≫
      inlX (u σ W Y) (n - 1) n (down_rel_pred n) ≫ inrX (a' σ W Y) n) +
    sndX W.j n ≫ W.pD.f n ≫ (bS W Y n).inl ≫ inrX (u σ W Y) n ≫ inrX (a' σ W Y) n
  t_kar n := by simp [pS]
  s_kar n := by simp [pS]
  it n := by simp [ιY', ιY]
  sq n := by
    rw [coneMap_f _ n (n - 1) (down_rel_pred n), ← σ.total_f]
    simp [nW, add_comp, comp_add]
  total n := by
    apply ext_from_X (a' σ W Y) (n - 1) n (down_rel_pred n)
    · simp [ιY']
    · apply ext_from_X (u σ W Y) (n - 1) n (down_rel_pred n)
      · simp [ιY', nW]
      · apply biprod.hom_ext'
        · simp [ιY', nW, pS]
        · simp [ιY', ιY, nW, pS]

/-- The degreewise split sequence `0 ⟶ D_W ⟶ U ⟶ Cone(j_Y) ⟶ 0` (Kar). -/
def splitBot : KarSplit W.pD (pU σ W Y) Y.coneIdem (ιW σ W Y) (ρ σ W Y) where
  t n := sndX (u σ W Y) n ≫ (bS W Y n).fst ≫ W.pD.f n
  s n := fstX Y.j n (n - 1) (down_rel_pred n) ≫ B.p.f (n - 1) ≫
      inlX (u σ W Y) (n - 1) n (down_rel_pred n) +
    sndX Y.j n ≫ Y.pD.f n ≫ (bS W Y n).inr ≫ inrX (u σ W Y) n
  t_kar n := by simp [pS]
  s_kar n := by simp [pS]
  it n := by simp [ιW]
  sq n := by
    rw [coneMap_f _ n (n - 1) (down_rel_pred n)]
    simp [ρ, add_comp]
  total n := by
    apply ext_from_X (u σ W Y) (n - 1) n (down_rel_pred n)
    · simp [ιW, ρ]
    · apply biprod.hom_ext'
      · simp [ιW, ρ, pS]
      · simp [ιW, ρ, pS]

/-! #### The left square -/

@[reassoc (attr := simp)]
lemma star_π_inrX (k : ℤ) :
    J.star ((π σ W Y).f k) ≫ J.star (inrX (a' σ W Y) k) = J.star ((nW σ W Y).f k) := by
  rw [← J.star_comp, inrX_π]

@[reassoc (attr := simp)]
lemma star_π_inlX (m k : ℤ) (h : (ComplexShape.down ℤ).Rel k m) :
    J.star ((π σ W Y).f k) ≫ J.star (inlX (a' σ W Y) m k h) =
      J.star (inlX W.j m k h) ≫ J.star (σ.ιA.f m) := by
  rw [← J.star_comp, inlX_π, J.star_comp]

@[reassoc (attr := simp)]
lemma star_nW_ιW (k : ℤ) :
    J.star ((nW σ W Y).f k) ≫ J.star ((ιW σ W Y).f k) = J.star (inrX W.j k) := by
  rw [← J.star_comp, ← comp_f, ιW_nW, inr_f]

@[reassoc (attr := simp)]
lemma star_nW_ιY (k : ℤ) : J.star ((nW σ W Y).f k) ≫ J.star ((ιY σ W Y).f k) = 0 := by
  rw [← J.star_comp, ← comp_f, ιY_nW, zero_f, J.star_zero]

@[reassoc (attr := simp)]
lemma star_nW_inlX (m k : ℤ) (h : (ComplexShape.down ℤ).Rel k m) :
    J.star ((nW σ W Y).f k) ≫ J.star (inlX (u σ W Y) m k h) =
      J.star (inlX W.j m k h) ≫ J.star (σ.ιB.f m) := by
  rw [← J.star_comp, nW, inlX_coneMap_f, J.star_comp]

@[reassoc]
lemma XIsoOfEq_star_inrX {B' D' : ChainComplex V ℤ} (j : B' ⟶ D') {k k' : ℤ} (h : k = k') :
    ((cone j).XIsoOfEq h).hom ≫ J.star (inrX j k') = J.star (inrX j k) ≫ (D'.XIsoOfEq h).hom := by
  subst h; simp

@[reassoc]
lemma XIsoOfEq_star_inlX {B' D' : ChainComplex V ℤ} (j : B' ⟶ D') {m k k' : ℤ} (h : k = k')
    (hk : (ComplexShape.down ℤ).Rel k m) (hk' : (ComplexShape.down ℤ).Rel k' m) :
    ((cone j).XIsoOfEq h).hom ≫ J.star (inlX j m k' hk') = J.star (inlX j m k hk) := by
  subst h; simp

lemma square_left : dualHom J (N + 1) (π σ W Y) ≫ relDuality (Hns σ W Y) =
    relDuality W.δφ ≫ ιW σ W Y := by
  ext r
  have hk : N + 1 - r = N - (r - 1) := by omega
  simp only [comp_f, dualHom_f, relDuality_f, comp_add, add_comp, assoc, Linear.comp_units_smul,
    Linear.units_smul_comp, star_π_inrX_assoc, star_π_inlX_assoc, relTop, Hns_hom]
  have hrel : (ComplexShape.down ℤ).Rel (N - (r - 1)) (N - r) := by simp; omega
  rw [star_f_XIsoOfEq_assoc (nW σ W Y) hk, star_f_XIsoOfEq_assoc (nW σ W Y) hk,
    star_f_XIsoOfEq_assoc (nW σ W Y) hk, G, conjHomotopy_refl_hom, dualHomotopy_hom, K'_hom,
    inrCompHomotopy_hom _ _ _ _ hrel]
  have hφ : P.φ.f r = J.star (σ.ιA.f (N - r)) ≫ A.φ.f r ≫ σ.ιA.f r +
      J.star (σ.ιB.f (N - r)) ≫ B.φ.f r ≫ σ.ιB.f r := by
    rw [σ.φ_eq]; simp
  rw [hφ]
  simp only [HW, HY, Homotopy.compLeft_hom, Homotopy.compRight_hom, dualHom_f, star_nW_ιW_assoc,
    star_nW_ιY_assoc, zero_comp, comp_zero, add_zero, XIsoOfEq_star_inrX_assoc, comp_add,
    Linear.comp_units_smul, Linear.units_smul_comp, star_nW_inlX_assoc,
    XIsoOfEq_star_inlX_assoc (h := hk) (hk := down_rel_sub N r), c', comp_f, J.star_comp,
    neg_comp, J.star_neg, neg_f_apply, β', a', a, β, assoc, sub_add_cancel, comp_neg, neg_zero,
    add_comp, Int.negOnePow_succ, Units.neg_smul, smul_add]
  abel

/-! #### The right square -/

@[reassoc (attr := simp)]
lemma ιW_f_fstX (r k : ℤ) (h : (ComplexShape.down ℤ).Rel r k) :
    (ιW σ W Y).f r ≫ fstX (u σ W Y) r k h = 0 := by
  simp [ιW]

@[reassoc (attr := simp)]
lemma ιY_f_fstX (r k : ℤ) (h : (ComplexShape.down ℤ).Rel r k) :
    (ιY σ W Y).f r ≫ fstX (u σ W Y) r k h = 0 := by
  simp [ιY]

@[reassoc (attr := simp)]
lemma ιW_f_sndX (r : ℤ) : (ιW σ W Y).f r ≫ sndX (u σ W Y) r = biprod.inl := by
  simp [ιW]

@[reassoc (attr := simp)]
lemma ιY_f_sndX (r : ℤ) : (ιY σ W Y).f r ≫ sndX (u σ W Y) r = biprod.inr := by
  simp [ιY]

lemma square_right : dualHom J (N + 1) (ιY' σ W Y) ≫ transposeHom J (N + 1) (relDuality Y.δφ) =
    relDuality (Hns σ W Y) ≫ ρ σ W Y := by
  ext r
  have hk : N + 1 - r = N - (r - 1) := by omega
  have hrel : (ComplexShape.down ℤ).Rel r (r - 1) := down_rel_pred r
  apply ext_to_X Y.j r (r - 1) hrel
  · rw [comp_f, assoc, transposeHom_relDuality_f_fstX _ (B.neg.symm), comp_f, assoc, ρ,
      coneMap_f_fstX]
    simp only [relDuality_f, add_comp, assoc, relTop, Hns_hom, comp_add, Linear.units_smul_comp,
      HW, HY, G, conjHomotopy_refl_hom, K'_hom, inrCompHomotopy_hom _ _ _ _ hrel,
      Homotopy.compLeft_hom, Homotopy.compRight_hom, dualHom_f, a', β', c', comp_f, ιW_f_fstX,
      ιY_f_fstX, comp_zero, zero_add, add_zero, smul_zero, inlX_fstX, comp_id, ιY', inr_f,
      J.star_comp, neg_f_apply, J.star_neg, neg_comp, comp_neg, neg_neg, SymPoincare.neg_φ,
      jY_f, id_f, neg_zero]
    rw [star_f_XIsoOfEq_assoc (ιY σ W Y) hk]
  · rw [comp_f, assoc, transposeHom_relDuality_f_sndX _ Y.symm, comp_f, assoc, ρ,
      coneMap_f_sndX]
    simp only [relDuality_f, add_comp, assoc, relTop, Hns_hom, comp_add, Linear.units_smul_comp,
      HW, HY, G, conjHomotopy_refl_hom, K'_hom, inrCompHomotopy_hom _ _ _ _ hrel,
      Homotopy.compLeft_hom, Homotopy.compRight_hom, dualHom_f, a', β', c', comp_f,
      ιW_f_sndX_assoc, ιY_f_sndX_assoc, inlX_sndX_assoc, comp_zero, zero_add, add_zero, smul_zero,
      ιY', inr_f, J.star_comp, sumSnd_f, BinaryBiproduct.bicone_snd, biprod.inl_snd,
      biprod.inr_snd, comp_id, zero_comp]
    rw [star_f_XIsoOfEq_assoc (ιY σ W Y) hk]

/-! #### Poincaré duality of the union -/

lemma nW_comm : pU σ W Y ≫ nW σ W Y = nW σ W Y ≫ W.coneIdem := by
  rw [nW, coneMap_comp, coneMap_comp]
  congr 1
  · rw [p_comp_ιB, kar_right P.p_idem σ.ιB_kar]
  · ext r : 1; simp [pS]

lemma π_comm : pM σ W Y ≫ π σ W Y = π σ W Y ≫ W.coneIdem := by
  ext n
  apply ext_from_X (a' σ W Y) (n - 1) n (down_rel_pred n)
  · simp
  · have h := congrArg (fun f ↦ f.f n) (nW_comm σ W Y)
    simp only [comp_f] at h
    simp [h]

lemma ιY'_comm : Y.pD ≫ ιY' σ W Y = ιY' σ W Y ≫ pM σ W Y := by
  rw [ιY', assoc, inr_coneMap, ← assoc, ← assoc, ιY_pU]

lemma ρ_comm : pU σ W Y ≫ ρ σ W Y = ρ σ W Y ≫ Y.coneIdem := by
  rw [ρ, coneMap_comp, coneMap_comp]
  congr 1
  · simp
  · ext r : 1; simp [pS]

lemma coneIdem_idem {Q : SymPoincare J N} (T : PairOn Q) : T.coneIdem ≫ T.coneIdem = T.coneIdem :=
  coneMap_idem _ Q.p_idem T.pD_idem

lemma pM_idem : pM σ W Y ≫ pM σ W Y = pM σ W Y := coneMap_idem _ A.p_idem (pU_idem σ W Y)

variable [HasFiniteBiproducts V]

/-- **The non-symmetric union is Poincaré**, by R2 on the ladder
`0 ⟶ Cone(j_W)^{N+1-*} ⟶ Cone(a')^{N+1-*} ⟶ D_Y^{N+1-*} ⟶ 0` over
`0 ⟶ D_W ⟶ U ⟶ Cone(j_Y) ⟶ 0` with vertical maps `Ψ_W`, `Ψ_Z` and `TΨ_Y`. -/
theorem poincare_Hns :
    IsKarEquiv (dualHom J (N + 1) (pM σ W Y)) (pU σ W Y) (relDuality (Hns σ W Y)) := by
  have hcW := coneIdem_idem W
  have hcY := coneIdem_idem Y
  refine isKarEquiv_middle_of_comm (dualHom_idem hcW) (dualHom_idem (pM_idem σ W Y))
    (dualHom_idem Y.pD_idem) W.pD_idem (pU_idem σ W Y) hcY ?_ ?_ ?_ (ρ_comm σ W Y)
    ((splitTop σ W Y).dual J (N + 1)) (splitBot σ W Y)
    (relDuality_kar W.δφ W.pD_idem _ (W_j_comp_pD W) W.toPair.bd.dualHom_p_comp_φ W.δφ_kar)
    (relDuality_kar (Hns σ W Y) (pU_idem σ W Y) _ ?_ A.dualHom_p_comp_φ (Hns_kar σ W Y))
    (transposeHom_kar (relDuality_kar Y.δφ Y.pD_idem _ (Y_j_comp_pD Y)
      Y.toPair.bd.dualHom_p_comp_φ Y.δφ_kar)) (square_left σ W Y) (square_right σ W Y)
    W.poincare (Y.poincare.transposeHom hcY Y.pD_idem)
  · rw [← dualHom_comp, ← dualHom_comp, π_comm]
  · rw [← dualHom_comp, ← dualHom_comp, ιY'_comm]
  · exact (ιW_pU σ W Y).symm
  · exact kar_right (pU_idem σ W Y) (a'_kar σ W Y)

omit [HasFiniteBiproducts V] in
lemma pU_support : SupportedIn (pU σ W Y) 0 (N + 1) := by
  intro r hr
  rw [coneMap_f _ r (r - 1) (down_rel_pred r), B.support (r - 1) (by omega)]
  simp [pS, W.support r hr, Y.support r hr]

variable [Linear ℚ V]

/-- **The union is Poincaré** (with the symmetrized structure). -/
theorem poincare_δφZ :
    IsKarEquiv (dualHom J (N + 1) (pM σ W Y)) (pU σ W Y) (relDuality (δφZ σ W Y)) :=
  (poincare_Hns σ W Y).of_homotopy (relDualityδφZHomotopy σ W Y).symm

end Glue

variable [HasFiniteBiproducts V] [Linear ℚ V]

/-- **Gluing Poincaré pairs along a boundary component** (Ran80I §3, union of cobordisms): for
a pair `W` with boundary `P ≅ A ⊕ B` and a pair `Y` with boundary `-B`, the union
`D_W ∪_{C_B} D_Y = Cone(C_B ⟶ D_W ⊕ D_Y)` with boundary map `C_A ⟶ D_W ⟶ D_W ∪ D_Y` and the
symmetrized union structure `δφ_W ∪_{φ_B} δφ_Y` is a Poincaré pair with boundary `A`. -/
def PairOn.glue {P A B : SymPoincare J N} (σ : BdSplit P A B) (W : PairOn P) (Y : PairOn B.neg) :
    PairOn A where
  D := Glue.U σ W Y
  pD := Glue.pU σ W Y
  pD_idem := Glue.pU_idem σ W Y
  support := Glue.pU_support σ W Y
  j := Glue.a' σ W Y
  j_kar := Glue.a'_kar σ W Y
  δφ := Glue.δφZ σ W Y
  δφ_kar := Glue.δφZ_kar σ W Y
  symm := Glue.δφZ_symm σ W Y
  poincare := Glue.poincare_δφZ σ W Y


end

end HSFormal.LTheory

end

end _Consolidated_009

-- Source: HSFormal.LTheory.Model.Cobordism
section _Consolidated_010

@[expose] public section

/-!
# Sums, unions and transitivity of cobordism; `Lconc` is the cobordism group

* `PairOn.sum`, `NullCobordant.sum`: direct sums of Poincaré pairs (R2 on the split ladder).
* `NullCobordant.of_sum` (**cancellation**, by gluing along `B`): `A ⊕ B` and `-B`
  null-cobordant ⇒ `A` null-cobordant; `NullCobordant.of_isometry` (cylinder + cancellation).
* `PairOn.union`/`SymPair.union`: the **closed union** `D ∪_C D'` of pairs with boundaries
  `(C, φ)` and `(C, -φ)`, a closed `(N+1)`-dimensional Poincaré complex (gluing with `A = 0`
  and `SymPair.closedOfIsZero`).
* `cobordant_equivalence`: **cobordism is an equivalence relation** (transitivity:
  `(P ⊕ -Q) ⊕ (-R ⊕ Q) ≃ (P ⊕ -R) ⊕ (-Q ⊕ Q)` and cancellation).
* `CobGroup.Cls`: the cobordism group; `Lconc.cls_eq_cls_iff`: `cls P = cls Q ↔ Cobordant P Q`,
  `Lconc.cls_eq_zero_iff`, `Lconc.equivCob : Lconc A N ≃+ CobGroup.Cls A N`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

/-- A Kar split sequence given by chain maps `t`, `s`. -/
def KarSplit.ofHom {K M Q : ChainComplex V ℤ} {eK : K ⟶ K} {eM : M ⟶ M} {eQ : Q ⟶ Q}
    {i : K ⟶ M} {q : M ⟶ Q} (t : M ⟶ K) (s : Q ⟶ M) (t_kar : eM ≫ t ≫ eK = t)
    (s_kar : eQ ≫ s ≫ eM = s) (it : i ≫ t = eK) (sq : s ≫ q = eQ) (total : t ≫ i + q ≫ s = eM) :
    KarSplit eK eM eQ i q where
  t n := t.f n
  s n := s.f n
  t_kar n := by rw [← comp_f, ← comp_f, t_kar]
  s_kar n := by rw [← comp_f, ← comp_f, s_kar]
  it n := by rw [← comp_f, it]
  sq n := by rw [← comp_f, sq]
  total n := by rw [← comp_f, ← comp_f, ← add_f_apply, total]

section StarSum

variable {C D : ChainComplex V ℤ} (c : ∀ r, BinaryBicone (C.X r) (D.X r)) (k : ℤ)

@[reassoc (attr := simp)]
lemma star_sumFst_sumInl : J.star ((sumFst c).f k) ≫ J.star ((sumInl c).f k) = 𝟙 _ := by
  rw [← J.star_comp, ← comp_f, sumInl_sumFst, id_f, J.star_id]

@[reassoc (attr := simp)]
lemma star_sumFst_sumInr : J.star ((sumFst c).f k) ≫ J.star ((sumInr c).f k) = 0 := by
  rw [← J.star_comp, ← comp_f, sumInr_sumFst, zero_f, J.star_zero]

@[reassoc (attr := simp)]
lemma star_sumSnd_sumInl : J.star ((sumSnd c).f k) ≫ J.star ((sumInl c).f k) = 0 := by
  rw [← J.star_comp, ← comp_f, sumInl_sumSnd, zero_f, J.star_zero]

@[reassoc (attr := simp)]
lemma star_sumSnd_sumInr : J.star ((sumSnd c).f k) ≫ J.star ((sumInr c).f k) = 𝟙 _ := by
  rw [← J.star_comp, ← comp_f, sumInr_sumSnd, id_f, J.star_id]

@[reassoc (attr := simp)]
lemma sumInl_f_sumFst_f : (sumInl c).f k ≫ (sumFst c).f k = 𝟙 _ := by
  rw [← comp_f, sumInl_sumFst, id_f]

@[reassoc (attr := simp)]
lemma sumInl_f_sumSnd_f : (sumInl c).f k ≫ (sumSnd c).f k = 0 := by
  rw [← comp_f, sumInl_sumSnd, zero_f]

@[reassoc (attr := simp)]
lemma sumInr_f_sumFst_f : (sumInr c).f k ≫ (sumFst c).f k = 0 := by
  rw [← comp_f, sumInr_sumFst, zero_f]

@[reassoc (attr := simp)]
lemma sumInr_f_sumSnd_f : (sumInr c).f k ≫ (sumSnd c).f k = 𝟙 _ := by
  rw [← comp_f, sumInr_sumSnd, id_f]

end StarSum

variable [HasBinaryBiproducts V]

lemma coneMap_ext' {B' D' B'' D'' : ChainComplex V ℤ} {j : B' ⟶ D'} {j' : B'' ⟶ D''}
    {m m' : B' ⟶ B''} {n n' : D' ⟶ D''} (h : m ≫ j' = j ≫ n) (h' : m' ≫ j' = j ≫ n')
    (hm : m = m') (hn : n = n') : coneMap m n h = coneMap m' n' h' := by
  subst hm hn; rfl

namespace PairOn

variable {P : SymPoincare J N} (T : PairOn P)

@[reassoc (attr := simp)]
lemma j_comp_pD : T.j ≫ T.pD = T.j := T.toPair.j_comp_pD

@[reassoc (attr := simp)]
lemma p_comp_j : P.p ≫ T.j = T.j := T.toPair.p_comp_j

@[reassoc (attr := simp)]
lemma pD_idem' : T.pD ≫ T.pD = T.pD := T.pD_idem

end PairOn

/-! ### Direct sums of Poincaré pairs -/

namespace PairSum

variable {P Q : SymPoincare J N} (X : PairOn P) (Z : PairOn Q)
  (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r))

/-- The bicones of `D_X ⊕ D_Z`. -/
abbrev bD (r : ℤ) : BinaryBicone (X.D.X r) (Z.D.X r) := BinaryBiproduct.bicone _ _

/-- `D_X ⊕ D_Z`. -/
abbrev D : ChainComplex V ℤ := sumComplex (bD X Z)

/-- The idempotent `p_X ⊕ p_Z`. -/
def pD : D X Z ⟶ D X Z :=
  sumFst (bD X Z) ≫ X.pD ≫ sumInl (bD X Z) + sumSnd (bD X Z) ≫ Z.pD ≫ sumInr (bD X Z)

/-- `j_X ⊕ j_Z`. -/
def j : (P.sum Q b).C ⟶ D X Z :=
  sumFst b ≫ X.j ≫ sumInl (bD X Z) + sumSnd b ≫ Z.j ≫ sumInr (bD X Z)

@[reassoc (attr := simp)]
lemma inl_j : sumInl b ≫ j X Z b = X.j ≫ sumInl (bD X Z) := by simp [j]

@[reassoc (attr := simp)]
lemma inr_j : sumInr b ≫ j X Z b = Z.j ≫ sumInr (bD X Z) := by simp [j]

@[reassoc (attr := simp)]
lemma j_fst : j X Z b ≫ sumFst (bD X Z) = sumFst b ≫ X.j := by simp [j]

@[reassoc (attr := simp)]
lemma j_snd : j X Z b ≫ sumSnd (bD X Z) = sumSnd b ≫ Z.j := by simp [j]

@[reassoc]
lemma inl_pD : sumInl (bD X Z) ≫ pD X Z = X.pD ≫ sumInl (bD X Z) := by simp [pD]

@[reassoc]
lemma inr_pD : sumInr (bD X Z) ≫ pD X Z = Z.pD ≫ sumInr (bD X Z) := by simp [pD]

lemma pD_idem : pD X Z ≫ pD X Z = pD X Z := by
  simp [pD, add_comp, comp_add]

lemma j_kar : (P.sum Q b).p ≫ j X Z b ≫ pD X Z = j X Z b := by
  simp [j, pD, add_comp, comp_add]

@[reassoc (attr := simp)]
lemma inl_j_f (r : ℤ) : (sumInl b).f r ≫ (j X Z b).f r = X.j.f r ≫ (sumInl (bD X Z)).f r := by
  rw [← comp_f, inl_j, comp_f]

@[reassoc (attr := simp)]
lemma inr_j_f (r : ℤ) : (sumInr b).f r ≫ (j X Z b).f r = Z.j.f r ≫ (sumInr (bD X Z)).f r := by
  rw [← comp_f, inr_j, comp_f]

variable {X Z b} in
lemma δφ_eq : dualHom J N (sumInl (bD X Z)) ≫ (dualHom J N X.j ≫ P.φ ≫ X.j) ≫ sumInl (bD X Z) +
    dualHom J N (sumInr (bD X Z)) ≫ (dualHom J N Z.j ≫ Q.φ ≫ Z.j) ≫ sumInr (bD X Z) =
      dualHom J N (j X Z b) ≫ (P.sum Q b).φ ≫ j X Z b := by
  simp only [comp_add, add_comp, assoc, inl_j, inr_j]
  simp only [← assoc, ← dualHom_comp, inl_j, inr_j]

/-- The relative boundary `δφ_X ⊕ δφ_Z` of the sum. -/
def δφ : Homotopy (dualHom J N (j X Z b) ≫ (P.sum Q b).φ ≫ j X Z b) 0 :=
  homotopyCongr (((X.δφ.compRight (sumInl (bD X Z))).compLeft (dualHom J N (sumInl (bD X Z)))).add
    ((Z.δφ.compRight (sumInr (bD X Z))).compLeft (dualHom J N (sumInr (bD X Z))))) δφ_eq
    (by simp)

lemma δφ_hom (r r' : ℤ) : (δφ X Z b).hom r r' =
    ((X.δφ.compRight (sumInl (bD X Z))).compLeft (dualHom J N (sumInl (bD X Z)))).hom r r' +
      ((Z.δφ.compRight (sumInr (bD X Z))).compLeft (dualHom J N (sumInr (bD X Z)))).hom r r' := by
  simp [δφ]

lemma δφ_kar (r r' : ℤ) :
    (dualHom J N (pD X Z)).f r ≫ (δφ X Z b).hom r r' ≫ (pD X Z).f r' = (δφ X Z b).hom r r' := by
  rw [δφ_hom, add_comp, comp_add, kar_conjMap _ (inl_pD X Z) _ X.δφ_kar,
    kar_conjMap _ (inr_pD X Z) _ Z.δφ_kar]

lemma δφ_symm : IsSymmHomotopy J N (δφ X Z b) := by
  have h₁ := X.symm.conjMap (sumInl (bD X Z))
  have h₂ := Z.symm.conjMap (sumInr (bD X Z))
  rw [IsSymmHomotopy, transposeHomotopy_hom] at h₁ h₂ ⊢
  have e : (δφ X Z b).hom = _ + _ := funext₂ (δφ_hom X Z b)
  rw [e, transposeHomFamily_add, h₁, h₂]

lemma pD_support : SupportedIn (pD X Z) 0 (N + 1) := by
  intro r hr
  simp [pD, X.support r hr, Z.support r hr]

/-- The idempotent of `Cone(j_X ⊕ j_Z)`. -/
abbrev cS : cone (j X Z b) ⟶ cone (j X Z b) :=
  coneMap (P.sum Q b).p (pD X Z) (comm_of_kar (P.sum Q b).p_idem (pD_idem X Z) (j_kar X Z b))

/-- `Cone(j_Z) ⟶ Cone(j)`. -/
def i₀ : cone Z.j ⟶ cone (j X Z b) :=
  coneMap (j := Z.j) (j' := j X Z b) (sumInr b) (sumInr (bD X Z)) (inr_j X Z b)

/-- `Cone(j) ⟶ Cone(j_X)`. -/
def q₀ : cone (j X Z b) ⟶ cone X.j :=
  coneMap (j := j X Z b) (j' := X.j) (sumFst b) (sumFst (bD X Z)) (j_fst X Z b).symm

/-- The degreewise split sequence `0 ⟶ Cone(j_Z) ⟶ Cone(j) ⟶ Cone(j_X) ⟶ 0`. -/
def splitTop : KarSplit Z.coneIdem (cS X Z b) X.coneIdem (i₀ X Z b) (q₀ X Z b) :=
  KarSplit.ofHom
    (coneMap (j := j X Z b) (j' := Z.j) (sumSnd b) (sumSnd (bD X Z)) (j_snd X Z b).symm ≫
      Z.coneIdem)
    (X.coneIdem ≫ coneMap (j := X.j) (j' := j X Z b) (sumInl b) (sumInl (bD X Z)) (inl_j X Z b))
    (by simp only [coneMap_comp]; exact coneMap_ext' _ _ (by simp) (by simp [pD]))
    (by simp only [coneMap_comp]; exact coneMap_ext' _ _ (by simp) (by simp [pD]))
    (by simp only [i₀, coneMap_comp]; exact coneMap_ext' _ _ (by simp) (by simp))
    (by simp only [q₀, coneMap_comp]; exact coneMap_ext' _ _ (by simp) (by simp))
    (by
      simp only [i₀, q₀, coneMap_comp, ← coneMap_add]
      exact coneMap_ext' _ _ (by simp; abel) (by simp [pD]; abel))

/-- The degreewise split sequence `0 ⟶ D_X ⟶ D ⟶ D_Z ⟶ 0`. -/
def splitBot : KarSplit X.pD (pD X Z) Z.pD (sumInl (bD X Z)) (sumSnd (bD X Z)) :=
  KarSplit.ofHom (sumFst (bD X Z) ≫ X.pD) (Z.pD ≫ sumInr (bD X Z)) (by simp [pD])
    (by simp [pD]) (by simp) (by simp) (by simp [pD])

@[reassoc (attr := simp)]
lemma star_q₀_inrX (k : ℤ) : J.star ((q₀ X Z b).f k) ≫ J.star (inrX (j X Z b) k) =
    J.star (inrX X.j k) ≫ J.star ((sumFst (bD X Z)).f k) := by
  rw [← J.star_comp, q₀, inrX_coneMap_f, J.star_comp]

@[reassoc (attr := simp)]
lemma star_q₀_inlX (m k : ℤ) (h : (ComplexShape.down ℤ).Rel k m) :
    J.star ((q₀ X Z b).f k) ≫ J.star (inlX (j X Z b) m k h) =
      J.star (inlX X.j m k h) ≫ J.star ((sumFst b).f m) := by
  rw [← J.star_comp, q₀, inlX_coneMap_f, J.star_comp]

@[reassoc (attr := simp)]
lemma star_i₀_inrX (k : ℤ) : J.star ((i₀ X Z b).f k) ≫ J.star (inrX Z.j k) =
    J.star (inrX (j X Z b) k) ≫ J.star ((sumInr (bD X Z)).f k) := by
  rw [← J.star_comp, i₀, inrX_coneMap_f, J.star_comp]

@[reassoc (attr := simp)]
lemma star_i₀_inlX (m k : ℤ) (h : (ComplexShape.down ℤ).Rel k m) :
    J.star ((i₀ X Z b).f k) ≫ J.star (inlX Z.j m k h) =
      J.star (inlX (j X Z b) m k h) ≫ J.star ((sumInr b).f m) := by
  rw [← J.star_comp, i₀, inlX_coneMap_f, J.star_comp]

lemma square_left : dualHom J (N + 1) (q₀ X Z b) ≫ relDuality (δφ X Z b) =
    relDuality X.δφ ≫ sumInl (bD X Z) := by
  ext r : 1
  have hk : N + 1 - r = N - (r - 1) := by omega
  simp only [comp_f, dualHom_f, relDuality_f, comp_add, add_comp, assoc, Linear.comp_units_smul,
    Linear.units_smul_comp, star_q₀_inrX_assoc, star_q₀_inlX_assoc, relTop, δφ_hom]
  simp only [star_f_XIsoOfEq_assoc (sumFst (bD X Z)) hk, Homotopy.compLeft_hom,
    Homotopy.compRight_hom, dualHom_f, add_f_apply, comp_f, add_comp, comp_add,
    assoc, star_sumFst_sumInl_assoc, star_sumFst_sumInr_assoc, inl_j_f, inr_j_f, zero_comp,
    comp_zero, add_zero]

@[reassoc (attr := simp)]
lemma j_snd_f (r : ℤ) : (j X Z b).f r ≫ (sumSnd (bD X Z)).f r = (sumSnd b).f r ≫ Z.j.f r := by
  rw [← comp_f, j_snd, comp_f]

lemma square_right : dualHom J (N + 1) (i₀ X Z b) ≫ relDuality Z.δφ =
    relDuality (δφ X Z b) ≫ sumSnd (bD X Z) := by
  ext r
  have hk : N + 1 - r = N - (r - 1) := by omega
  simp only [comp_f, dualHom_f, relDuality_f, comp_add, add_comp, assoc, Linear.comp_units_smul,
    Linear.units_smul_comp, star_i₀_inrX_assoc, star_i₀_inlX_assoc, relTop, δφ_hom,
    star_f_XIsoOfEq_assoc (sumInr (bD X Z)) hk, Homotopy.compLeft_hom,
    Homotopy.compRight_hom, SymPoincare.sum_φ, add_f_apply, j_snd_f, sumInl_f_sumSnd_f_assoc,
    sumInr_f_sumSnd_f_assoc, sumInl_f_sumSnd_f, sumInr_f_sumSnd_f, comp_zero, zero_comp, comp_id,
    smul_add, smul_zero, zero_add]

lemma i₀_comm : Z.coneIdem ≫ i₀ X Z b = i₀ X Z b ≫ cS X Z b := by
  simp only [i₀, coneMap_comp]; exact coneMap_ext' _ _ (by simp) (by simp [pD])

lemma q₀_comm : cS X Z b ≫ q₀ X Z b = q₀ X Z b ≫ X.coneIdem := by
  simp only [q₀, coneMap_comp]; exact coneMap_ext' _ _ (by simp) (by simp [pD])

variable [HasFiniteBiproducts V]

/-- The sum of pairs is Poincaré: R2 on `0 ⟶ Cone(j_X)^* ⟶ Cone(j)^* ⟶ Cone(j_Z)^* ⟶ 0` over
`0 ⟶ D_X ⟶ D_X ⊕ D_Z ⟶ D_Z ⟶ 0`. -/
theorem poincare :
    IsKarEquiv (dualHom J (N + 1) (cS X Z b)) (pD X Z) (relDuality (δφ X Z b)) := by
  have hcX := Glue.coneIdem_idem X
  have hcZ := Glue.coneIdem_idem Z
  have hcS : cS X Z b ≫ cS X Z b = cS X Z b := coneMap_idem _ (P.sum Q b).p_idem (pD_idem X Z)
  refine isKarEquiv_middle_of_comm (dualHom_idem hcX) (dualHom_idem hcS) (dualHom_idem hcZ)
    X.pD_idem (pD_idem X Z) Z.pD_idem ?_ ?_ (inl_pD X Z).symm ?_
    ((splitTop X Z b).dual J (N + 1)) (splitBot X Z)
    (relDuality_kar X.δφ X.pD_idem _ X.j_comp_pD P.dualHom_p_comp_φ X.δφ_kar)
    (relDuality_kar (δφ X Z b) (pD_idem X Z) _ ?_ (P.sum Q b).dualHom_p_comp_φ (δφ_kar X Z b))
    (relDuality_kar Z.δφ Z.pD_idem _ Z.j_comp_pD Q.dualHom_p_comp_φ Z.δφ_kar)
    (square_left X Z b) (square_right X Z b) X.poincare Z.poincare
  · rw [← dualHom_comp, ← dualHom_comp, q₀_comm]
  · rw [← dualHom_comp, ← dualHom_comp, i₀_comm]
  · simp [pD]
  · exact kar_right (pD_idem X Z) (j_kar X Z b)

end PairSum

variable [HasFiniteBiproducts V]

/-- **The direct sum of Poincaré pairs** `(j_X ⊕ j_Z : P ⊕ Q ⟶ D_X ⊕ D_Z, δφ_X ⊕ δφ_Z)`. -/
def PairOn.sum {P Q : SymPoincare J N} (X : PairOn P) (Z : PairOn Q)
    (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) : PairOn (P.sum Q b) where
  D := PairSum.D X Z
  pD := PairSum.pD X Z
  pD_idem := PairSum.pD_idem X Z
  support := PairSum.pD_support X Z
  j := PairSum.j X Z b
  j_kar := PairSum.j_kar X Z b
  δφ := PairSum.δφ X Z b
  δφ_kar := PairSum.δφ_kar X Z b
  symm := PairSum.δφ_symm X Z b
  poincare := PairSum.poincare X Z b

/-- Sums of null-cobordant complexes (along any bicones) are null-cobordant. -/
theorem NullCobordant.sum {P Q : SymPoincare J N} (hP : NullCobordant P) (hQ : NullCobordant Q)
    (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) : NullCobordant (P.sum Q b) := by
  obtain ⟨X⟩ := nullCobordant_iff_nonempty_pairOn.1 hP
  obtain ⟨Z⟩ := nullCobordant_iff_nonempty_pairOn.1 hQ
  exact nullCobordant_iff_nonempty_pairOn.2 ⟨X.sum Z b⟩

/-! ### Cancellation and the closed union -/

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
/-- The splitting `A ⊕ B ≅ A ⊕ B` of a sum (along any bicones). -/
def BdSplit.ofSum (A B : SymPoincare J N) (b : ∀ r, BinaryBicone (A.C.X r) (B.C.X r)) :
    BdSplit (A.sum B b) A B where
  ιA := A.p ≫ sumInl b
  ιB := B.p ≫ sumInr b
  πA := sumFst b ≫ A.p
  πB := sumSnd b ≫ B.p
  ιA_kar := by simp
  ιB_kar := by simp
  πA_kar := by simp [add_comp]
  πB_kar := by simp [add_comp]
  ιA_πA := by simp
  ιB_πB := by simp
  ιA_πB := by simp
  ιB_πA := by simp
  total := by simp
  φ_eq := by simp

variable [Linear ℚ V]

/-- **Cancellation** (gluing along `B`): if `A ⊕ B` and `-B` are null-cobordant, so is `A`. -/
theorem NullCobordant.of_sum {A B : SymPoincare J N} {b : ∀ r, BinaryBicone (A.C.X r) (B.C.X r)}
    (h : NullCobordant (A.sum B b)) (h' : NullCobordant B.neg) : NullCobordant A := by
  obtain ⟨W⟩ := nullCobordant_iff_nonempty_pairOn.1 h
  obtain ⟨Y⟩ := nullCobordant_iff_nonempty_pairOn.1 h'
  exact nullCobordant_iff_nonempty_pairOn.2 ⟨W.glue (BdSplit.ofSum A B b) Y⟩

omit [HasBinaryBiproducts V] [Linear ℚ V] in
/-- The Poincaré complex `0` on the zero complex. -/
abbrev zeroP : SymPoincare J N := SymPoincare.zero HomologicalComplex.zero

omit [HasBinaryBiproducts V] [Linear ℚ V] in
lemma isZero_zeroP_X (r : ℤ) : IsZero ((zeroP (J := J) (N := N)).C.X r) := isZero_zero V

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V] in
/-- The splitting `B ≅ 0 ⊕ B`. -/
def BdSplit.ofRight (B Z : SymPoincare J N) (hZ : Z.p = 0) : BdSplit B Z B where
  ιA := 0
  ιB := B.p
  πA := 0
  πB := B.p
  ιA_kar := by simp
  ιB_kar := by simp
  πA_kar := by simp
  πB_kar := by simp
  ιA_πA := by simp [hZ]
  ιB_πB := by simp
  ιA_πB := by simp
  ιB_πA := by simp
  total := by simp
  φ_eq := by simp

/-- **The union of two Poincaré pairs along their common boundary** (Ran80I §3): for pairs
`(f : C ⟶ D, (δφ, φ))` and `(f' : C ⟶ D', (δφ', -φ))`, the closed `(N+1)`-dimensional Poincaré
complex `D ∪_C D' = Cone((f, f') : C ⟶ D ⊕ D')` with the (symmetrized) union structure
`δφ ∪_φ δφ'`. -/
def PairOn.union {B : SymPoincare J N} (X : PairOn B) (Y : PairOn B.neg) : SymPoincare J (N + 1) :=
  (X.glue (BdSplit.ofRight B zeroP rfl) Y).toPair.closedOfIsZero isZero_zeroP_X

lemma PairOn.union_C {B : SymPoincare J N} (X : PairOn B) (Y : PairOn B.neg) :
    (X.union Y).C = cone (Glue.u (BdSplit.ofRight B zeroP rfl) X Y) := rfl

/-- The union `D ∪_C D'` of two pairs with boundaries `(C, φ)` and `(C, -φ)`. -/
def SymPair.union (X Y : SymPair J N) (h : Y.bd = X.bd.neg) : SymPoincare J (N + 1) :=
  X.toPairOn.union (h ▸ Y.toPairOn)

/-- Null-cobordance is invariant under homotopy isometries (cylinder + cancellation). -/
theorem NullCobordant.of_isometry {P Q : SymPoincare J N} (e : P.HomotopyIsometry Q)
    (h : NullCobordant P) : NullCobordant Q :=
  NullCobordant.of_sum (e.symm.nullCobordant_sum_neg fun _ ↦ BinaryBiproduct.bicone _ _)
    (by rwa [SymPoincare.neg_neg])

/-! ### Strict isometries rearranging sums -/

namespace SymPoincare

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] [Linear ℚ V]

variable (P Q R S : SymPoincare J N)

/-- `P ⊕ Q ≃ Q ⊕ P`. -/
def sumComm (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r))
    (b' : ∀ r, BinaryBicone (Q.C.X r) (P.C.X r)) : (P.sum Q b).HomotopyIsometry (Q.sum P b') := by
  refine .ofEq (sumFst b ≫ P.p ≫ sumInr b' + sumSnd b ≫ Q.p ≫ sumInl b')
    (sumFst b' ≫ Q.p ≫ sumInr b + sumSnd b' ≫ P.p ≫ sumInl b) ?_ ?_ ?_ ?_ ?_ <;>
    simp [add_comp, comp_add] <;> abel

/-- `(P ⊕ Q) ⊕ R ≃ P ⊕ (Q ⊕ R)`. -/
def sumAssoc (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r))
    (c : ∀ r, BinaryBicone ((P.sum Q b).C.X r) (R.C.X r))
    (b' : ∀ r, BinaryBicone (Q.C.X r) (R.C.X r))
    (c' : ∀ r, BinaryBicone (P.C.X r) ((Q.sum R b').C.X r)) :
    ((P.sum Q b).sum R c).HomotopyIsometry (P.sum (Q.sum R b') c') := by
  refine .ofEq (sumFst c ≫ sumFst b ≫ P.p ≫ sumInl c' +
      sumFst c ≫ sumSnd b ≫ Q.p ≫ sumInl b' ≫ sumInr c' + sumSnd c ≫ R.p ≫ sumInr b' ≫ sumInr c')
    (sumFst c' ≫ P.p ≫ sumInl b ≫ sumInl c + sumSnd c' ≫ sumFst b' ≫ Q.p ≫ sumInr b ≫ sumInl c +
      sumSnd c' ≫ sumSnd b' ≫ R.p ≫ sumInr c) ?_ ?_ ?_ ?_ ?_ <;>
    simp [add_comp, comp_add] <;> abel

/-- `P ⊕ 0 ≃ P` for a complex `Z` with `p_Z = 0`. -/
def sumZero (Z : SymPoincare J N) (hZ : Z.p = 0) (b : ∀ r, BinaryBicone (P.C.X r) (Z.C.X r)) :
    (P.sum Z b).HomotopyIsometry P := by
  have hφ : Z.φ = 0 := by rw [← Z.φ_comp_p, hZ, comp_zero]
  refine .ofEq (sumFst b ≫ P.p) (P.p ≫ sumInl b) ?_ ?_ ?_ ?_ ?_ <;>
    simp [hZ, hφ]

/-- `-(P ⊕ Q) ≃ -P ⊕ -Q`. -/
def negSum (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r))
    (b' : ∀ r, BinaryBicone (P.neg.C.X r) (Q.neg.C.X r)) :
    (P.sum Q b).neg.HomotopyIsometry (P.neg.sum Q.neg b') := by
  refine .ofEq (sumFst b ≫ P.p ≫ sumInl b' + sumSnd b ≫ Q.p ≫ sumInr b')
    (sumFst b' ≫ P.p ≫ sumInl b + sumSnd b' ≫ Q.p ≫ sumInr b) ?_ ?_ ?_ ?_ ?_ <;>
    simp [add_comp, comp_add]

/-- `-(P ⊕ -Q) ≃ Q ⊕ -P`. -/
def negSumSwap (b : ∀ r, BinaryBicone (P.C.X r) (Q.neg.C.X r))
    (b' : ∀ r, BinaryBicone (Q.C.X r) (P.neg.C.X r)) :
    (P.sum Q.neg b).neg.HomotopyIsometry (Q.sum P.neg b') := by
  refine .ofEq (sumFst b ≫ P.p ≫ sumInr b' + sumSnd b ≫ Q.p ≫ sumInl b')
    (sumFst b' ≫ Q.p ≫ sumInr b + sumSnd b' ≫ P.p ≫ sumInl b) ?_ ?_ ?_ ?_ ?_ <;>
    simp [add_comp, comp_add] <;> abel

/-- The interchange `(P ⊕ Q) ⊕ (R ⊕ S) ≃ (P ⊕ R) ⊕ (Q ⊕ S)`. -/
def sumInterchange (b₁ : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r))
    (b₂ : ∀ r, BinaryBicone (R.C.X r) (S.C.X r))
    (c : ∀ r, BinaryBicone ((P.sum Q b₁).C.X r) ((R.sum S b₂).C.X r))
    (b₃ : ∀ r, BinaryBicone (P.C.X r) (R.C.X r)) (b₄ : ∀ r, BinaryBicone (Q.C.X r) (S.C.X r))
    (c' : ∀ r, BinaryBicone ((P.sum R b₃).C.X r) ((Q.sum S b₄).C.X r)) :
    ((P.sum Q b₁).sum (R.sum S b₂) c).HomotopyIsometry ((P.sum R b₃).sum (Q.sum S b₄) c') := by
  refine .ofEq (sumFst c ≫ sumFst b₁ ≫ P.p ≫ sumInl b₃ ≫ sumInl c' +
      sumFst c ≫ sumSnd b₁ ≫ Q.p ≫ sumInl b₄ ≫ sumInr c' +
      sumSnd c ≫ sumFst b₂ ≫ R.p ≫ sumInr b₃ ≫ sumInl c' +
      sumSnd c ≫ sumSnd b₂ ≫ S.p ≫ sumInr b₄ ≫ sumInr c')
    (sumFst c' ≫ sumFst b₃ ≫ P.p ≫ sumInl b₁ ≫ sumInl c +
      sumSnd c' ≫ sumFst b₄ ≫ Q.p ≫ sumInr b₁ ≫ sumInl c +
      sumFst c' ≫ sumSnd b₃ ≫ R.p ≫ sumInl b₂ ≫ sumInr c +
      sumSnd c' ≫ sumSnd b₄ ≫ S.p ≫ sumInr b₂ ≫ sumInr c) ?_ ?_ ?_ ?_ ?_ <;>
    simp [add_comp, comp_add] <;> abel

/-- `(-Q ⊕ Q)^- ≃ Q ⊕ -Q`. -/
def negSumNeg (b : ∀ r, BinaryBicone (Q.neg.C.X r) (Q.C.X r))
    (b' : ∀ r, BinaryBicone (Q.C.X r) (Q.neg.C.X r)) :
    (Q.neg.sum Q b).neg.HomotopyIsometry (Q.sum Q.neg b') := by
  refine .ofEq (sumFst b ≫ Q.p ≫ sumInl b' + sumSnd b ≫ Q.p ≫ sumInr b')
    (sumFst b' ≫ Q.p ≫ sumInl b + sumSnd b' ≫ Q.p ≫ sumInr b) ?_ ?_ ?_ ?_ ?_ <;>
    simp [add_comp, comp_add]

/-- `(P ⊕ -P') ⊕ (Q ⊕ -Q') ≃ (P ⊕ Q) ⊕ -(P' ⊕ Q')`. -/
def sumInterchangeNeg (P' Q' : SymPoincare J N) (b₁ : ∀ r, BinaryBicone (P.C.X r) (P'.neg.C.X r))
    (b₂ : ∀ r, BinaryBicone (Q.C.X r) (Q'.neg.C.X r))
    (c : ∀ r, BinaryBicone ((P.sum P'.neg b₁).C.X r) ((Q.sum Q'.neg b₂).C.X r))
    (b₃ : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) (b₄ : ∀ r, BinaryBicone (P'.C.X r) (Q'.C.X r))
    (c' : ∀ r, BinaryBicone ((P.sum Q b₃).C.X r) ((P'.sum Q' b₄).neg.C.X r)) :
    ((P.sum P'.neg b₁).sum (Q.sum Q'.neg b₂) c).HomotopyIsometry
      ((P.sum Q b₃).sum (P'.sum Q' b₄).neg c') := by
  refine .ofEq (sumFst c ≫ sumFst b₁ ≫ P.p ≫ sumInl b₃ ≫ sumInl c' +
      sumFst c ≫ sumSnd b₁ ≫ P'.p ≫ sumInl b₄ ≫ sumInr c' +
      sumSnd c ≫ sumFst b₂ ≫ Q.p ≫ sumInr b₃ ≫ sumInl c' +
      sumSnd c ≫ sumSnd b₂ ≫ Q'.p ≫ sumInr b₄ ≫ sumInr c')
    (sumFst c' ≫ sumFst b₃ ≫ P.p ≫ sumInl b₁ ≫ sumInl c +
      sumSnd c' ≫ sumFst b₄ ≫ P'.p ≫ sumInr b₁ ≫ sumInl c +
      sumFst c' ≫ sumSnd b₃ ≫ Q.p ≫ sumInl b₂ ≫ sumInr c +
      sumSnd c' ≫ sumSnd b₄ ≫ Q'.p ≫ sumInr b₂ ≫ sumInr c) ?_ ?_ ?_ ?_ ?_ <;>
    simp [add_comp, comp_add] <;> abel

end SymPoincare

/-! ### Cobordism is an equivalence relation -/

section CobordismRel

open SymPoincare

/-- Chosen bicones `X_r ⊞ Y_r`. -/
abbrev bb (P Q : SymPoincare J N) (r : ℤ) : BinaryBicone (P.C.X r) (Q.C.X r) :=
  BinaryBiproduct.bicone _ _

variable (hU : ∀ X Y : V, Nonempty (UnitaryBicone J X Y))
include hU

/-- Cobordism can be tested along any bicones. -/
theorem cobordant_iff {P Q : SymPoincare J N} (b : ∀ r, BinaryBicone (P.C.X r) (Q.neg.C.X r)) :
    Cobordant P Q ↔ NullCobordant (P.sum Q.neg b) := by
  constructor
  · rintro ⟨u, hu⟩
    exact hu.of_isometry (sumIsometry P Q.neg _ b)
  · intro h
    let u : ∀ r, UnitaryBicone J (P.C.X r) (Q.C.X r) := fun r ↦ (hU _ _).some
    exact ⟨u, h.of_isometry (sumIsometry P Q.neg b _)⟩

theorem cobordant_refl' (P : SymPoincare J N) : Cobordant P P :=
  (cobordant_iff hU (bb P P.neg)).2 (nullCobordant_sum_neg_self P _)

theorem Cobordant.symm' {P Q : SymPoincare J N} (h : Cobordant P Q) : Cobordant Q P :=
  (cobordant_iff hU (bb Q P.neg)).2
    (((cobordant_iff hU (bb P Q.neg)).1 h).neg.of_isometry (negSumSwap P Q _ _))

/-- **Transitivity of cobordism** (gluing two cobordisms along `Q`): `(P ⊕ -Q) ⊕ (-R ⊕ Q) ≃
(P ⊕ -R) ⊕ (-Q ⊕ Q)`, and the second summand is cancelled by `Q ⊕ -Q`. -/
theorem Cobordant.trans' {P Q R : SymPoincare J N} (h₁ : Cobordant P Q) (h₂ : Cobordant Q R) :
    Cobordant P R := by
  have h₁' := (cobordant_iff hU (bb P Q.neg)).1 h₁
  have h₂' := ((cobordant_iff hU (bb Q R.neg)).1 h₂).of_isometry (sumComm Q R.neg _ (bb _ _))
  have h₃ := (h₁'.sum h₂' (bb _ _)).of_isometry
    (sumInterchange P Q.neg R.neg Q _ _ _ (bb _ _) (bb _ _) (bb _ _))
  have h₄ : NullCobordant (Q.neg.sum Q (bb _ _)).neg :=
    (nullCobordant_sum_neg_self Q (bb _ _)).of_isometry (negSumNeg Q (bb _ _) (bb _ _)).symm
  exact (cobordant_iff hU (bb P R.neg)).2 (h₃.of_sum h₄)

/-- **Cobordism is an equivalence relation.** -/
theorem cobordant_equivalence : Equivalence (Cobordant (J := J) (N := N)) :=
  ⟨cobordant_refl' hU, fun h ↦ h.symm' hU, fun h₁ h₂ ↦ h₁.trans' hU h₂⟩

end CobordismRel

/-! ### `Lconc` is the cobordism group -/

namespace CobGroup

open SymPoincare

variable (A : InvCat) (N : ℤ)

/-- The cobordism relation as a setoid. -/
def setoid : Setoid (SymPoincare A.inv N) := ⟨Cobordant, cobordant_equivalence A.unitary⟩

/-- Cobordism classes of `N`-dimensional Poincaré complexes in `Kar A`. -/
def Cls : Type := Quotient (setoid A N)

variable {A N}

/-- The class of a complex. -/
def mk (P : SymPoincare A.inv N) : Cls A N := Quotient.mk (setoid A N) P

lemma mk_eq_mk {P Q : SymPoincare A.inv N} : mk P = mk Q ↔ Cobordant P Q := Quotient.eq

lemma add_compat {P P' Q Q' : SymPoincare A.inv N} (h : Cobordant P P') (h' : Cobordant Q Q') :
    Cobordant (P.sum Q (bb P Q)) (P'.sum Q' (bb P' Q')) :=
  (cobordant_iff A.unitary (bb _ _)).2
    ((((cobordant_iff A.unitary (bb P P'.neg)).1 h).sum
      ((cobordant_iff A.unitary (bb Q Q'.neg)).1 h') (bb _ _)).of_isometry
        (sumInterchangeNeg P Q P' Q' _ _ _ (bb _ _) (bb _ _) (bb _ _)))

lemma neg_compat {P Q : SymPoincare A.inv N} (h : Cobordant P Q) : Cobordant P.neg Q.neg :=
  (cobordant_iff A.unitary (bb _ _)).2
    (((cobordant_iff A.unitary (bb P Q.neg)).1 h).neg.of_isometry (negSum P Q.neg _ _))

instance : Zero (Cls A N) := ⟨mk zeroP⟩

instance : Add (Cls A N) :=
  ⟨Quotient.map₂ (fun P Q ↦ P.sum Q (bb P Q)) (fun _ _ h _ _ h' ↦ add_compat h h')⟩

instance : Neg (Cls A N) := ⟨Quotient.map SymPoincare.neg (fun _ _ h ↦ neg_compat h)⟩

lemma mk_add (P Q : SymPoincare A.inv N) : mk P + mk Q = mk (P.sum Q (bb P Q)) := rfl

lemma mk_neg (P : SymPoincare A.inv N) : -mk P = mk P.neg := rfl

lemma mk_eq_of_isometry {P Q : SymPoincare A.inv N} (e : P.HomotopyIsometry Q) : mk P = mk Q :=
  Quotient.sound (e.cobordant fun _ ↦ (A.unitary _ _).some)

lemma mk_eq_zero {P : SymPoincare A.inv N} (h : NullCobordant P) : mk P = 0 :=
  Quotient.sound ((cobordant_iff A.unitary (bb _ _)).2
    (h.of_isometry (sumZero P zeroP.neg rfl _).symm))

/-- **The cobordism group**: cobordism classes under direct sum. -/
instance : AddCommGroup (Cls A N) where
  add_assoc := by
    rintro ⟨P⟩ ⟨Q⟩ ⟨R⟩
    exact mk_eq_of_isometry (sumAssoc P Q R _ _ _ _)
  zero_add := by
    rintro ⟨P⟩
    exact mk_eq_of_isometry ((sumComm _ _ _ (bb _ _)).trans (sumZero P zeroP rfl _))
  add_zero := by
    rintro ⟨P⟩
    exact mk_eq_of_isometry (sumZero P zeroP rfl _)
  add_comm := by
    rintro ⟨P⟩ ⟨Q⟩
    exact mk_eq_of_isometry (sumComm P Q _ _)
  neg_add_cancel := by
    rintro ⟨P⟩
    exact mk_eq_zero ((nullCobordant_sum_neg_self P (bb _ _)).of_isometry (sumComm _ _ _ _))
  nsmul := nsmulRec
  zsmul := zsmulRec

end CobGroup

namespace Lconc

open CobGroup

variable {A : InvCat} {N : ℤ}

/-- The comparison map `Lconc A N ⟶ cobordism group`. -/
def toCob : Lconc A N →+ Cls A N :=
  lift CobGroup.mk (fun P Q _ ↦ mk_eq_of_isometry (P.sumIsometry Q _ (bb P Q)))
    (fun _ hP ↦ mk_eq_zero hP)

@[simp]
lemma toCob_cls (P : SymPoincare A.inv N) : toCob (cls P) = CobGroup.mk P := lift_cls _ _ _ P

/-- **`Lconc` is literally the cobordism group**: two complexes have the same class iff they
are cobordant (transitivity of cobordism makes the relations of `Lconc` coincide with
cobordism). -/
theorem cls_eq_cls_iff {P Q : SymPoincare A.inv N} : cls P = cls Q ↔ Cobordant P Q :=
  ⟨fun h ↦ mk_eq_mk.1 (by simpa using congrArg toCob h), cls_eq_of_cobordant⟩

/-- A complex has class zero iff it is null-cobordant. -/
theorem cls_eq_zero_iff {P : SymPoincare A.inv N} : cls P = 0 ↔ NullCobordant P := by
  refine ⟨fun h ↦ ?_, cls_eq_zero⟩
  rw [← cls_eq_zero_of_p_eq_zero (P := zeroP) rfl, cls_eq_cls_iff,
    cobordant_iff A.unitary (bb _ _)] at h
  exact h.of_isometry (SymPoincare.sumZero P zeroP.neg rfl _)

/-- `Lconc A N` is isomorphic to the cobordism group. -/
def equivCob : Lconc A N ≃+ Cls A N :=
  AddEquiv.ofBijective toCob ⟨fun x y h ↦ by
    obtain ⟨P, rfl⟩ := cls_surjective x
    obtain ⟨Q, rfl⟩ := cls_surjective y
    simp only [toCob_cls] at h
    exact cls_eq_of_cobordant (mk_eq_mk.1 h), fun x ↦ by
    obtain ⟨P⟩ := x
    exact ⟨cls P, toCob_cls P⟩⟩

end Lconc

end

end HSFormal.LTheory

end

end _Consolidated_010
