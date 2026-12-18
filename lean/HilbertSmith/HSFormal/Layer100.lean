/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer068
public import HSFormal.Layer070
public import HSFormal.Layer091
public import HSFormal.Layer095

/-!
# `HSFormal.Layer100`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.Cubical.CutClass
section _Consolidated_001

@[expose] public section

/-!
# The L-class equations of a cut (cubical module C8, the step of Lemma 11.2)

For a cut `K : SeqCut X` of a controlled Poincaré complex `(W, ψ)` the A-pair (`SeqCut.toSymPair`)
is mapped to `𝒜(X)` (`SeqCut.Xamb`) and the excision isometry R3 is checked on the realized
matrices: the complement `1 - t i` of the A-side and the cap defect `i (cutTop ψ W_A) i^* - ψ` are
carried by the cells off `W_A` (and their `ψ`-neighbours), hence lie in `I_S` as soon as those
cells are labelled near `S` (`SeqCut.r3_hc`, `SeqCut.r3_hcap`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Filter Matrix CategoryTheory CategoryTheory.Limits HSFormal.LTheory HSFormal.Compression
  Metric AsymptoticCategory AsymptoticObject
open scoped ENNReal Topology Pointwise

namespace BasedComplex

open ControlledSeq

namespace SeqCut

variable {X : Type} [PseudoEMetricSpace X] (K : SeqCut X)
  {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H X] [IsIsometricSMul H X]

/-- The realized inclusion `W_A → W` in `𝒜(X)`. -/
abbrev iAmb : (asymptoticQuotInv π X).mapC (K.WA.toComplex π) ⟶
    (asymptoticQuotInv π X).mapC (K.W.toComplex π) :=
  (asymptoticQuotInv π X).mapH ((K.W.inclSeq K.hA).toComplex π)

/-- Its degreewise retraction. -/
abbrev tAmb (r : ℤ) : AsymptoticCategory.functor.obj (K.W.obj π r) ⟶
    AsymptoticCategory.functor.obj (K.WA.obj π r) :=
  AsymptoticCategory.functor.map ((K.W.splitSeq π K.hA).t r)

theorem r3_ht (r : ℤ) : (K.iAmb π).f r ≫ K.tAmb π r = 𝟙 _ := by
  change AsymptoticCategory.functor.map _ ≫ AsymptoticCategory.functor.map _ = _
  rw [← CategoryTheory.Functor.map_comp, (K.W.splitSeq π K.hA).it, CategoryTheory.Functor.map_id]
  rfl

/-- The complement `1 - t i` is the realized projection onto the cells off `W_A`. -/
theorem r3_hc {S : Set X} (hS : ∀ h : H, h • S = S) (hc : K.WnA.LabelsNear S) (r : ℤ) :
    InIdeal S (𝟙 _ - K.tAmb π r ≫ (K.iAmb π).f r) := by
  have e : 𝟙 _ - K.tAmb π r ≫ (K.iAmb π).f r = AsymptoticCategory.functor.map
      (((K.W.projSeq K.hA).toComplex π).f r ≫ (K.W.splitSeq π K.hA).s r) := by
    have := (K.W.splitSeq π K.hA).total r
    change _ = AsymptoticCategory.functor.map _
    rw [← sub_eq_of_eq_add' this.symm, CategoryTheory.Functor.map_sub,
      CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_comp]
    rfl
  rw [e, Hom.toComplex_f]
  change InIdeal S (AsymptoticCategory.functor.map (hom (A := K.W) (B := K.WnA) π _ _ r r ≫
    hom (A := K.WnA) (B := K.W) π (fun i ↦ (projHom (K.hA i)).fᵀ)
      (K.W.projSeq_transpose_tendsto K.hA) r r))
  erw [hom_comp (A := K.W) (B := K.WnA) (B' := K.W) _ _ _ _ fun i κ σ h hσ ↦ by
    exact ((projHom (K.hA i)).deg0 κ σ h).trans ((add_zero _).trans hσ)]
  refine inIdeal_hom π _ _ r r hS (tendsto_zero_of_le hc fun i ↦ iSup_le fun κ ↦ iSup_le fun σ ↦
    iSup_le fun h ↦ ?_)
  change ((projHom (K.hA i)).fᵀ * (projHom (K.hA i)).f) κ σ ≠ 0 at h
  rw [projHom_transpose_mul_apply] at h
  by_cases hκ : K.SA i κ
  · rw [dite_eq_right (not_not.mpr hκ)] at h
    exact absurd rfl h
  · rw [dite_eq_left hκ] at h
    have hκσ : κ = σ := by
      by_contra hne
      exact h (by simp only [projHom, of_apply, hne, ↓reduceIte])
    subst hκσ
    rw [max_self]
    exact le_iSup_of_le (⟨κ, hκ⟩ : (K.WnA.C i).X) le_rfl

/-- The A-pair in `𝒜(X)`. -/
abbrev Xamb (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR)) :
    SymPair (asymptoticInvCat π X).inv K.N :=
  (K.toSymPair π hψ hR).map (asymptoticQuotInv π X)

/-- The closed complex `(W, ψ)` in `𝒜(X)`. -/
abbrev Wamb (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ)) :
    SymPoincare (asymptoticInvCat π X).inv ((K.N : ℤ) + 1) :=
  (symPoincareOf π K.hW K.ψ K.hψ hψ).map (asymptoticQuotInv π X)

/-- The realized inclusion `W_A → W` from the A-pair to the closed complex. -/
abbrev iX (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR)) :
    (K.Xamb π hψ hR).D ⟶ (K.Wamb π hψ).C := K.iAmb π

/-- `ψ` as a square matrix. -/
abbrev psiM (i : ℕ) : Matrix (K.W.C i).X (K.W.C i).X ℚ := (K.ψ.f i).f

theorem hom_sub {A B : ControlledSeq X} (u v : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu hv)
    (r r' : ℤ) : hom π (fun i ↦ u i - v i) (hu.sub hv) r r' = hom π u hu r r' - hom π v hv r r' := by
  rw [sub_eq_add_neg, ← neg_one_smul ℚ (hom π v hv r r'), smul_hom, ← hom_add]
  exact hom_congr (funext fun i ↦ by simp only [sub_eq_add_neg, neg_smul, one_smul]) _ _ _ _

/-- The cap defect `i T i^* - ψ` of the A-side on all cells. -/
theorem capDefect_apply (i : ℕ) (κ σ : (K.W.C i).X) :
    ((inclHom (K.hA i)).f * (cutTop (K.hW i) (K.ψ.f i) (K.SA i) *
        ((1 : Matrix {σ // K.SA i σ} {σ // K.SA i σ} ℚ) * (inclHom (K.hA i)).fᵀ)) -
        K.psiM i) κ σ =
      if K.SA i κ ∧ K.SA i σ then 0 else -K.psiM i κ σ := by
  rw [Matrix.one_mul, Matrix.sub_apply, inclHom_mul_apply]
  by_cases hκ : K.SA i κ
  · rw [dite_eq_left hκ, mul_inclHom_transpose_apply]
    by_cases hσ : K.SA i σ
    · rw [dite_eq_left hσ, ite_eq_left ⟨hκ, hσ⟩]; simp only [cutTop, submatrix_apply, sub_self]
    · rw [dite_eq_right hσ, ite_eq_right fun h ↦ hσ h.2]; ring
  · rw [dite_eq_right hκ, ite_eq_right fun h ↦ hκ h.1]; ring

attribute [local implicit_reducible] ControlledSeq.restrict ControlledSeq.inclSeq in
/-- **The cap defect lies in `I_S`** when the cells off `W_A` are labelled near `S`. -/
theorem r3_hcap (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR)) {S : Set X}
    (hS : ∀ h : H, h • S = S) (hc : K.WnA.LabelsNear S) (r : ℤ) :
    InIdeal S ((dualHom (asymptoticInvCat π X).inv ((K.N : ℤ) + 1) (K.iX π hψ hR)).f r ≫
      (K.Xamb π hψ hR).top r ≫ (K.iX π hψ hR).f r - (K.Wamb π hψ).φ.f r) := by
  have e₁ : (dualHom (asymptoticInvCat π X).inv ((K.N : ℤ) + 1) (K.iX π hψ hR)).f r =
      AsymptoticCategory.functor.map (hom (A := K.W) (B := K.WA) π
        (fun i ↦ (inclHom (K.hA i)).fᵀ) (K.W.inclSeq_transpose_tendsto K.hA)
        ((K.N : ℤ) + 1 - r) ((K.N : ℤ) + 1 - r)) := by
    change AsymptoticCategory.functor.map (AsymptoticObject.transpose
      (((K.W.inclSeq K.hA).toComplex π).f ((K.N : ℤ) + 1 - r))) = _
    rw [Hom.toComplex_f, transpose_hom]
    rfl
  have e₂ : (K.Wamb π hψ).φ.f r = AsymptoticCategory.functor.map (hom (A := K.W) (B := K.W) π
      (fun i ↦ K.psiM i) K.ψ.tendsto ((K.N : ℤ) + 1 - r) r) := by
    change AsymptoticCategory.functor.map ((dualityMap π K.hW K.ψ).f r) = _
    rw [dualityMap_f]
    rfl
  have e₃ : (K.Xamb π hψ hR).top r = AsymptoticCategory.functor.map
      (hom (A := K.WA) (B := K.WA) π (fun i ↦ cutTop (K.hW i) (K.ψ.f i) (K.SA i) *
        (1 : Matrix {σ // K.SA i σ} {σ // K.SA i σ} ℚ)) (K.Apair.T_tendsto.mul PropTendsto.one)
        ((K.N : ℤ) + 1 - r) r) := by
    rw [SymPair.map_top]
    change AsymptoticCategory.functor.map (relTop (K.Apair.δφ π) r) = _
    simp only [relTop, HomologicalComplex.XIsoOfEq, eqToIso.hom,
      eqToHom_toComplex_X K.Apair.D (show (K.N : ℤ) + 1 - r = K.N - (r - 1) by ring),
      SeqPair.δφ_hom, SeqPair.topHom]
    change AsymptoticCategory.functor.map (hom (A := K.Apair.D) (B := K.Apair.D) π (fun _ ↦ 1)
      PropTendsto.one ((K.N : ℤ) + 1 - r) ((K.N : ℤ) - (r - 1)) ≫
      hom (A := K.Apair.D) (B := K.Apair.D) π K.Apair.T K.Apair.T_tendsto ((K.N : ℤ) - (r - 1))
        r) = _
    rw [hom_comp (A := K.Apair.D) (B := K.Apair.D) (B' := K.Apair.D) _ _ _ _ fun i κ σ h hσ ↦ by
      obtain rfl := eq_of_one_ne_zero h; omega]
    rfl
  have e₄ : (K.iX π hψ hR).f r = AsymptoticCategory.functor.map
      (hom (A := K.WA) (B := K.W) π (fun i ↦ (inclHom (K.hA i)).f) (K.W.inclSeq K.hA).tendsto
        r r) := rfl
  have := AsymptoticCategory.functor_additive (π := π) (X := X)
  have hψt : PropTendsto (fun i ↦ K.psiM i) K.W.label K.W.label := K.ψ.tendsto
  suffices H : InIdeal S (AsymptoticCategory.functor.map (hom (A := K.W) (B := K.WA) π
        (fun i ↦ (inclHom (K.hA i)).fᵀ) (K.W.inclSeq_transpose_tendsto K.hA)
        ((K.N : ℤ) + 1 - r) ((K.N : ℤ) + 1 - r)) ≫
      AsymptoticCategory.functor.map (hom (A := K.WA) (B := K.WA) π
        (fun i ↦ cutTop (K.hW i) (K.ψ.f i) (K.SA i) *
          (1 : Matrix {σ // K.SA i σ} {σ // K.SA i σ} ℚ))
        (K.Apair.T_tendsto.mul PropTendsto.one) ((K.N : ℤ) + 1 - r) r) ≫
      AsymptoticCategory.functor.map (hom (A := K.WA) (B := K.W) π
        (fun i ↦ (inclHom (K.hA i)).f) (K.W.inclSeq K.hA).tendsto r r) -
      AsymptoticCategory.functor.map (hom (A := K.W) (B := K.W) π
        (fun i ↦ K.psiM i) hψt ((K.N : ℤ) + 1 - r) r)) by
    exact (congrArg (InIdeal S)
      (congrArg₂ (· - ·) (congrArg₂ (· ≫ ·) e₁ (congrArg₂ (· ≫ ·) e₃ e₄)) e₂)).mpr H
  rw [← CategoryTheory.Functor.map_comp, ← CategoryTheory.Functor.map_comp,
    ← CategoryTheory.Functor.map_sub,
    hom_comp (A := K.WA) (B := K.WA) (B' := K.W) _ _ _ _ fun i κ σ h hσ ↦ by
      have h' := K.Apair.T_deg i κ σ
        (by simpa using h : cutTop (K.hW i) (K.ψ.f i) (K.SA i) κ σ ≠ 0)
      change ((K.W.C i).deg κ.1 : ℤ) = r
      change ((K.W.C i).deg σ.1 : ℤ) = (K.N : ℤ) + 1 - r at hσ
      change (K.W.C i).deg κ.1 + (K.W.C i).deg σ.1 = K.N + 1 at h'
      omega,
    hom_comp (A := K.W) (B := K.WA) (B' := K.W) _ _ _ _ fun i κ σ h hσ ↦
      ((inclHom (K.hA i)).deg0.transpose0 κ σ h).trans ((add_zero _).trans hσ),
    ← hom_sub]
  refine inIdeal_hom π _ _ _ _ hS (tendsto_zero_of_le (by simpa using hc.add K.ψ.tendsto)
    fun i ↦ iSup_le fun κ ↦ iSup_le fun σ ↦ iSup_le fun h ↦ ?_)
  have hM : ((inclHom (K.hA i)).f * (cutTop (K.hW i) (K.ψ.f i) (K.SA i) *
      ((1 : Matrix {σ // K.SA i σ} {σ // K.SA i σ} ℚ) * (inclHom (K.hA i)).fᵀ)) - K.psiM i) κ σ ≠ 0 := by
    simpa only [Matrix.one_mul, Matrix.sub_apply, ne_eq, mul_one, Matrix.mul_assoc] using h
  rw [capDefect_apply] at hM
  split_ifs at hM with hκσ
  · exact absurd rfl hM
  have hψ0 : (K.ψ.f i).f κ σ ≠ 0 := fun h0 ↦ hM (by simp only [psiM, dual_C, h0, neg_zero])
  have hp := edist_le_prop (source := K.W.label i) (target := K.W.label i) hψ0
  set c := ⨆ τ, infEDist (K.WnA.label i τ) S
  set p := prop (K.ψ.f i).f ((K.W.dual (K.N + 1) K.hW).label i) (K.W.label i)
  have hp' : edist (K.W.label i κ) (K.W.label i σ) ≤ p := hp
  rcases not_and_or.mp hκσ with hκ | hσ
  · have h₁ : infEDist (K.W.label i κ) S ≤ c := le_iSup_of_le (⟨κ, hκ⟩ : (K.WnA.C i).X) le_rfl
    refine max_le (h₁.trans le_self_add) ?_
    calc infEDist (K.W.label i σ) S ≤ infEDist (K.W.label i κ) S + edist (K.W.label i σ)
          (K.W.label i κ) := infEDist_le_infEDist_add_edist
      _ ≤ c + p := add_le_add h₁ (by rw [edist_comm]; exact hp')
  · have h₁ : infEDist (K.W.label i σ) S ≤ c := le_iSup_of_le (⟨σ, hσ⟩ : (K.WnA.C i).X) le_rfl
    refine max_le ?_ (h₁.trans le_self_add)
    calc infEDist (K.W.label i κ) S ≤ infEDist (K.W.label i σ) S + edist (K.W.label i κ)
          (K.W.label i σ) := infEDist_le_infEDist_add_edist
      _ ≤ c + p := add_le_add h₁ hp'

/-! ### The Mayer–Vietoris step -/

/-- Realized objects of a sequence labelled near `S` lie in `𝒜_S`. -/
theorem supp_mapC {A : ControlledSeq X} {S : Set X} (hS : IsClosedInv H S)
    (hA : A.LabelsNear S) (r : ℤ) :
    (supportKaroubiFiltration π S).U (((asymptoticQuotInv π X).mapC (A.toComplex π)).X r) :=
  supportProperty_obj π hS.2 hA r

theorem _root_.HSFormal.LTheory.SymPoincare.lift_neg {A : InvCat} {U : ObjectProperty A}
    [IsAdditiveSub U] {N : ℤ} (P : SymPoincare A.inv N) (h : ∀ r, U (P.C.X r)) :
    P.neg.lift h = (P.lift h).neg := rfl

variable [CompactSpace X] (𝕃 : LowerLTheory)

/-- **The Mayer–Vietoris step of Lemma 11.2** for a cut `K` of a controlled Poincaré complex
`(W, ψ)` supported near `Y'` along the cover `Y' ⊆ a ∪ b`: the hemisphere boundary of `[W]` is
`-bsign` times the class of the next complex `L` (the boundary of the B-side, `bd_isometric`). -/
theorem mvStep (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR))
    {a b Y Y' : Set X} (ha : IsClosedInv H a) (hb : IsClosedInv H b) (hY : IsClosedInv H Y)
    (hY' : IsClosedInv H Y') (hsucc : Y' ⊆ a ∪ b) (hinter : a ∩ b ⊆ Y)
    (hW : K.W.LabelsNear Y') (hWA : K.WA.LabelsNear a) (hBd : K.Apair.Bd.LabelsNear (a ∩ b))
    (hWnA : K.WnA.LabelsNear b)
    {L : ControlledSeq X} {hL : L.DimLE K.N} {ψL : ControlledSeq.Hom (L.dual K.N hL) L}
    (hψL : ControlledSeq.IsSymm hL ψL) (hPL : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π hL ψL))
    (e : ∀ i, CellIso (K.Sig.C i) (L.C i))
    (hl : ∀ i σ, L.label i ((e i).toEquiv σ) = K.W.label i σ.1)
    (hmatch : ∀ i σ τ, (ψL.f i).f ((e i).toEquiv σ) ((e i).toEquiv τ) = (K.bdB i).f σ τ)
    (hLY : L.LabelsNear Y) :
    𝕃.map (supportIncl hinter) K.N (mvBdry41 π 𝕃 ha hb K.N
      (𝕃.map (supportIncl hsucc) ((K.N : ℤ) + 1) (𝕃.cls _ ((K.N : ℤ) + 1)
        (Lconc.cls ((K.Wamb π hψ).lift (supp_mapC π hY' hW)))))) =
      (-𝕃.bsign K.N) • 𝕃.cls _ K.N (Lconc.cls
        (((symPoincareOf π hL ψL hψL hPL).map (asymptoticQuotInv π X)).lift
          (supp_mapC π hY hLY))) := by
  have hp : (K.Xamb π hψ hR).bd.p = 𝟙 _ := by
    change (asymptoticQuotInv π X).mapH (𝟙 _) = _
    exact CategoryTheory.Functor.map_id _ _
  have hpD : (K.Xamb π hψ hR).pD = 𝟙 _ := by
    change (asymptoticQuotInv π X).mapH (𝟙 _) = _
    exact CategoryTheory.Functor.map_id _ _
  have hC : ∀ r, (supportKaroubiFiltration π a).U ((K.Xamb π hψ hR).bd.C.X r) := fun r ↦
    supp_mapC π ha (hBd.mono Set.inter_subset_left) r
  have hD : ∀ r, (supportKaroubiFiltration π a).U ((K.Xamb π hψ hR).D.X r) := fun r ↦
    supp_mapC π ha hWA r
  have hYV : ∀ r, (supportRestrictFiltration π (a ∩ b) a).U
      (((K.Xamb π hψ hR).liftSub hp hpD hC hD).bd.C.X r) := fun r ↦
    supp_mapC π (ha.inter hb) hBd r
  have hP := SymPair.isometric_toQuot_liftSub_sub (K.Xamb π hψ hR) hp hpD hC hD
    (U₂ := (supportKaroubiFiltration π (a ∪ b)).U) (U₃ := (supportKaroubiFiltration π Y').U)
    (fun _ h ↦ IsSupported.mono Set.subset_union_left h) (fun _ h ↦ IsSupported.mono hsucc h)
    (supportKaroubiFiltration π b) (fun _ h ↦ IsSupported.mono Set.subset_union_right h)
    (fun r ↦ (excisionHom π a b).map_mem _ (hYV r)) (K.Wamb π hψ) (supp_mapC π hY' hW)
    (K.iX π hψ hR) (by
      change (asymptoticQuotInv π X).mapH (𝟙 _) = _; exact CategoryTheory.Functor.map_id _ _) (K.tAmb π) (K.r3_ht π) (K.r3_hc π hb.2 hWnA)
    (K.r3_hcap π hψ hR hb.2 hWnA)
  have hcls := mvSystem_bdry_cls (π := π) 𝕃 ⟨a, ha⟩ ⟨b, hb⟩
    ((K.Xamb π hψ hR).liftSub hp hpD hC hD) hYV _ hP
  have hbd := K.bd_isometric π hψ hR hψL hPL e hl hmatch
  have hbd' : SymPoincare.Isometric (K.Xamb π hψ hR).bd
      ((symPoincareOf π hL ψL hψL hPL).map (asymptoticQuotInv π X)).neg := by
    have h2 : SymPoincare.Isometric ((K.toSymPair π hψ hR).bd.map (asymptoticQuotInv π X))
        ((symPoincareOf π hL ψL hψL hPL).neg.map (asymptoticQuotInv π X)) :=
      ⟨hbd.some.map _⟩
    rw [SymPoincare.map_neg] at h2
    exact h2
  have hYY : ∀ r, (supportKaroubiFiltration π Y).U ((K.Xamb π hψ hR).bd.C.X r) := fun r ↦
    supp_mapC π hY (hBd.mono hinter) r
  have hlift : Lconc.cls (A := (supportKaroubiFiltration π Y).sub) (N := K.N)
      ((K.Xamb π hψ hR).bd.lift hYY) = -Lconc.cls (A := (supportKaroubiFiltration π Y).sub)
      (((symPoincareOf π hL ψL hψL hPL).map (asymptoticQuotInv π X)).lift
        (supp_mapC π hY hLY)) := by
    rw [← Lconc.cls_neg]
    exact Lconc.cls_eq_of_isometric (hbd'.lift _ _)
  rw [← 𝕃.cls_map, Lconc.map_cls]
  change 𝕃.map (supportIncl hinter) K.N ((mvSystem π 𝕃).bdry ⟨a, ha⟩ ⟨b, hb⟩ K.N _) = _
  refine (congrArg (𝕃.map (supportIncl hinter) K.N) hcls).trans ?_
  rw [Units.smul_def, map_zsmul, ← 𝕃.cls_map, Lconc.map_cls]
  change 𝕃.bsign K.N • 𝕃.cls (supportKaroubiFiltration π Y).sub K.N
    (Lconc.cls (A := (supportKaroubiFiltration π Y).sub) ((K.Xamb π hψ hR).bd.lift hYY)) = _
  rw [hlift, map_neg, Units.smul_def, Units.smul_def, Units.val_neg, neg_smul, smul_neg]

/-- **The exterior step of Lemma 11.2** (the cut (4.2) of `X = A ∪ B`, `Z ⊆ A`, `Z ∩ B = ∅`): the
exterior cut of the class of `(W, ψ)` in `ℬ_Z` is `-bsign` times the class of `L` (the boundary of
the B-side, `bd_isometric`). -/
theorem extStep (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR))
    {A B Z Y : Set X} (hA : IsClosedInv H A) (hB : IsClosedInv H B) (hZ : IsClosedInv H Z)
    (hY : IsClosedInv H Y) (hcover : A ∪ B = Set.univ) (hZA : Z ⊆ A) (hZB : Disjoint Z B)
    (htop : A ∩ B ⊆ Y)
    (hWA : K.WA.LabelsNear A) (hBd : K.Apair.Bd.LabelsNear (A ∩ B)) (hWnA : K.WnA.LabelsNear B)
    {L : ControlledSeq X} {hL : L.DimLE K.N} {ψL : ControlledSeq.Hom (L.dual K.N hL) L}
    (hψL : ControlledSeq.IsSymm hL ψL) (hPL : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π hL ψL))
    (e : ∀ i, CellIso (K.Sig.C i) (L.C i))
    (hl : ∀ i σ, L.label i ((e i).toEquiv σ) = K.W.label i σ.1)
    (hmatch : ∀ i σ τ, (ψL.f i).f ((e i).toEquiv σ) ((e i).toEquiv τ) = (K.bdB i).f σ τ)
    (hLY : L.LabelsNear Y) :
    𝕃.map (supportIncl htop) K.N (cutBdry 𝕃 hA hB hZ hcover hZA hZB K.N
      (𝕃.cls _ ((K.N : ℤ) + 1)
        (Lconc.cls ((K.Wamb π hψ).map (supportKaroubiFiltration π Z).proj)))) =
      (-𝕃.bsign K.N) • 𝕃.cls _ K.N (Lconc.cls
        (((symPoincareOf π hL ψL hψL hPL).map (asymptoticQuotInv π X)).lift
          (supp_mapC π hY hLY))) := by
  have hp : (K.Xamb π hψ hR).bd.p = 𝟙 _ := by
    change (asymptoticQuotInv π X).mapH (𝟙 _) = _
    exact CategoryTheory.Functor.map_id _ _
  have hpD : (K.Xamb π hψ hR).pD = 𝟙 _ := by
    change (asymptoticQuotInv π X).mapH (𝟙 _) = _
    exact CategoryTheory.Functor.map_id _ _
  have hC : ∀ r, (supportKaroubiFiltration π A).U ((K.Xamb π hψ hR).bd.C.X r) := fun r ↦
    supp_mapC π hA (hBd.mono Set.inter_subset_left) r
  have hD : ∀ r, (supportKaroubiFiltration π A).U ((K.Xamb π hψ hR).D.X r) := fun r ↦
    supp_mapC π hA hWA r
  have hYV : ∀ r, (supportRestrictFiltration π (A ∩ B) A).U
      (((K.Xamb π hψ hR).liftSub hp hpD hC hD).bd.C.X r) := fun r ↦
    supp_mapC π (hA.inter hB) hBd r
  have hBZ : IsClosedInv H (B ∪ Z) := hB.union hZ
  have hQ := SymPair.isometric_toQuot_liftSub (K.Xamb π hψ hR) hp hpD hC hD
    (supportKaroubiFiltration π (B ∪ Z))
    (fun r ↦ IsSupported.mono (Set.inter_subset_right.trans Set.subset_union_left) (hYV r))
    (K.Wamb π hψ) (K.iX π hψ hR) (by
      change (asymptoticQuotInv π X).mapH (𝟙 _) = _; exact CategoryTheory.Functor.map_id _ _) (K.tAmb π) (K.r3_ht π)
    (K.r3_hc π hBZ.2 (hWnA.mono Set.subset_union_left))
    (K.r3_hcap π hψ hR hBZ.2 (hWnA.mono Set.subset_union_left))
  have hWZ : (K.Wamb π hψ).map (supportKaroubiFiltration π (B ∪ Z)).proj =
      ((K.Wamb π hψ).map (supportKaroubiFiltration π Z).proj).map
        (supportFiltrationHom (π := π) (Set.subset_union_right : Z ⊆ B ∪ Z)).quot := rfl
  rw [hWZ] at hQ
  have hcls := cutBdry_cls (π := π) 𝕃 hA hB hZ hcover hZA hZB
    ((K.Xamb π hψ hR).liftSub hp hpD hC hD) hYV _ hQ
  have hbd := K.bd_isometric π hψ hR hψL hPL e hl hmatch
  have hbd' : SymPoincare.Isometric (K.Xamb π hψ hR).bd
      ((symPoincareOf π hL ψL hψL hPL).map (asymptoticQuotInv π X)).neg := by
    have h2 : SymPoincare.Isometric ((K.toSymPair π hψ hR).bd.map (asymptoticQuotInv π X))
        ((symPoincareOf π hL ψL hψL hPL).neg.map (asymptoticQuotInv π X)) :=
      ⟨hbd.some.map _⟩
    rw [SymPoincare.map_neg] at h2
    exact h2
  have hYY : ∀ r, (supportKaroubiFiltration π Y).U ((K.Xamb π hψ hR).bd.C.X r) := fun r ↦
    supp_mapC π hY (hBd.mono htop) r
  have hlift : Lconc.cls (A := (supportKaroubiFiltration π Y).sub) (N := K.N)
      ((K.Xamb π hψ hR).bd.lift hYY) = -Lconc.cls (A := (supportKaroubiFiltration π Y).sub)
      (((symPoincareOf π hL ψL hψL hPL).map (asymptoticQuotInv π X)).lift
        (supp_mapC π hY hLY)) := by
    rw [← Lconc.cls_neg]
    exact Lconc.cls_eq_of_isometric (hbd'.lift _ _)
  refine (congrArg (𝕃.map (supportIncl htop) K.N) hcls).trans ?_
  rw [Units.smul_def, map_zsmul, ← 𝕃.cls_map, Lconc.map_cls]
  change 𝕃.bsign K.N • 𝕃.cls (supportKaroubiFiltration π Y).sub K.N
    (Lconc.cls (A := (supportKaroubiFiltration π Y).sub) ((K.Xamb π hψ hR).bd.lift hYY)) = _
  rw [hlift, map_neg, Units.smul_def, Units.smul_def, Units.val_neg, neg_smul, smul_neg]

end SeqCut

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.HalfLineData
section _Consolidated_002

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
  subst h; simp only [Functor.mapHomologicalComplex_obj_X, XIsoOfEq_rfl, Iso.refl_hom, comp_id,
      id_comp]

@[reassoc]
lemma star_app_XIsoOfEq (C : ChainComplex A ℤ) {a b : ℤ} (h : a = b) :
    B.inv.star (α.app (C.X a)) ≫ ((Φ.mapC C).XIsoOfEq h).hom =
      ((Ψ.mapC C).XIsoOfEq h).hom ≫ B.inv.star (α.app (C.X b)) := by
  subst h; simp only [Functor.mapHomologicalComplex_obj_X, XIsoOfEq_rfl, Iso.refl_hom, comp_id,
      id_comp]

end InvNat

namespace InvFunctor

variable {A B : InvCat} (Φ : A ⟶ B)

@[reassoc]
lemma XIsoOfEq_map' {C D : ChainComplex A ℤ} (f : C ⟶ D) {a b : ℤ} (h : a = b) :
    ((Φ.mapC C).XIsoOfEq h).hom ≫ Φ.F.map (f.f b) =
      Φ.F.map (f.f a) ≫ ((Φ.mapC D).XIsoOfEq h).hom := by
  subst h; simp only [Functor.mapHomologicalComplex_obj_X, XIsoOfEq_rfl, Iso.refl_hom, id_comp,
      comp_id]

@[reassoc]
lemma XIsoOfEq_star_map' {C D : ChainComplex A ℤ} (f : C ⟶ D) {a b : ℤ} (h : a = b) :
    ((Φ.mapC D).XIsoOfEq h).hom ≫ B.inv.star (Φ.F.map (f.f b)) =
      B.inv.star (Φ.F.map (f.f a)) ≫ ((Φ.mapC C).XIsoOfEq h).hom := by
  subst h; simp only [Functor.mapHomologicalComplex_obj_X, XIsoOfEq_rfl, Iso.refl_hom, id_comp,
      comp_id]

@[reassoc]
lemma XIsoOfEq_map_fam' {C D : ChainComplex A ℤ} (F : ∀ i j, C.X i ⟶ D.X j) {a a' : ℤ}
    (h : a = a') (b : ℤ) :
    ((Φ.mapC C).XIsoOfEq h).hom ≫ Φ.F.map (F a' b) = Φ.F.map (F a b) := by
  subst h; simp only [Functor.mapHomologicalComplex_obj_X, XIsoOfEq_rfl, Iso.refl_hom, id_comp]

@[reassoc]
lemma map_fam_XIsoOfEq' {C D : ChainComplex A ℤ} (F : ∀ i j, C.X i ⟶ D.X j) (a : ℤ) {b b' : ℤ}
    (h : b = b') :
    Φ.F.map (F a b) ≫ ((Φ.mapC D).XIsoOfEq h).hom = Φ.F.map (F a b') := by
  subst h; simp only [Functor.mapHomologicalComplex_obj_X, XIsoOfEq_rfl, Iso.refl_hom, comp_id]

@[reassoc]
lemma XIsoOfEq_star_map_fam' {C D : ChainComplex A ℤ} (F : ∀ i j, C.X i ⟶ D.X j) {b b' : ℤ}
    (h : b = b') (a : ℤ) :
    ((Φ.mapC D).XIsoOfEq h).hom ≫ B.inv.star (Φ.F.map (F a b')) =
      B.inv.star (Φ.F.map (F a b)) := by
  subst h; simp only [Functor.mapHomologicalComplex_obj_X, XIsoOfEq_rfl, Iso.refl_hom, id_comp]

@[reassoc]
lemma star_map_fam_XIsoOfEq' {C D : ChainComplex A ℤ} (F : ∀ i j, C.X i ⟶ D.X j) (b : ℤ)
    {a a' : ℤ} (h : a = a') :
    B.inv.star (Φ.F.map (F a b)) ≫ ((Φ.mapC C).XIsoOfEq h).hom =
      B.inv.star (Φ.F.map (F a' b)) := by
  subst h; simp only [Functor.mapHomologicalComplex_obj_X, XIsoOfEq_rfl, Iso.refl_hom, comp_id]

lemma map_eqToHom_X' (C : ChainComplex A ℤ) {a b : ℤ} (h : a = b) :
    Φ.F.map (eqToHom (congrArg C.X h)) = ((Φ.mapC C).XIsoOfEq h).hom := by
  subst h; simp only [eqToHom_refl, CategoryTheory.Functor.map_id,
      Functor.mapHomologicalComplex_obj_X, XIsoOfEq_rfl, Iso.refl_hom]

lemma mapC_dual_XIsoOfEq' {M : ℤ} (C : ChainComplex A ℤ) {a b : ℤ} (h : a = b) :
    (Φ.mapC (dualComplex A.inv M C)).XIsoOfEq h =
      (Φ.mapC C).XIsoOfEq (show M - a = M - b by omega) := by
  subst h; rfl

lemma mapC_dual_d' (M : ℤ) (C : ChainComplex A ℤ) (r r' : ℤ) :
    (Φ.mapC (dualComplex A.inv M C)).d r r' =
      r.negOnePow • B.inv.star ((Φ.mapC C).d (M - r') (M - r)) := by
  simp only [Functor.mapHomologicalComplex_obj_X, dualComplex_X,
      Functor.mapHomologicalComplex_obj_d, Functor.map_units_smul, Φ.map_star]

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
  ext i; simp only [Functor.mapHomologicalComplex_obj_X, comp_f,
      Functor.mapHomologicalComplex_map_f, g_f, comp_sub, sub_comp, InvNat.app_map]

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
    simp only [Functor.mapHomologicalComplex_obj_X, Functor.mapHomotopy_hom, g_f, comp_sub,
        sub_comp, InvNat.app_map]

lemma map_supportedIn {C : ChainComplex A ℤ} {p : C ⟶ C} {lo hi : ℤ}
    (hp : SupportedIn p lo hi) : SupportedIn (H.map p) lo (hi + 1) := fun r hr ↦ by
  apply ext_from_X (H.g C) (r - 1) r (by simp only [ComplexShape.down_Rel, sub_add_cancel])
  · simp only [Functor.mapHomologicalComplex_obj_X, homotopyCofiber_X, inlX_map,
      hp (r - 1) (by omega), Functor.map_zero, zero_comp, comp_zero]
  · simp only [Functor.mapHomologicalComplex_obj_X, homotopyCofiber_X, inrX_map, hp r (by omega),
      Functor.map_zero, zero_comp, comp_zero]

/-! ### The boundary vertex -/

/-- `β : OC ⟶ VC` as a chain map. -/
def βC (C : ChainComplex A ℤ) : H.O.mapC C ⟶ H.V.mapC C where
  f i := H.β.app (C.X i)
  comm' i j _ := by simp only [Functor.mapHomologicalComplex_obj_X,
      Functor.mapHomologicalComplex_obj_d, InvNat.app_map]

/-- The inclusion `j_C = inr ∘ β : OC ⟶ H.cx C` of the boundary vertex. -/
def jC (C : ChainComplex A ℤ) : H.O.mapC C ⟶ H.cx C := H.βC C ≫ inr (H.g C)

@[simp]
lemma jC_f (C : ChainComplex A ℤ) (i : ℤ) : (H.jC C).f i = H.β.app (C.X i) ≫ inrX (H.g C) i := by
  simp only [Functor.mapHomologicalComplex_obj_X, homotopyCofiber_X, jC, βC, comp_f, inr_f]

lemma jC_natural {C D : ChainComplex A ℤ} (f : C ⟶ D) :
    H.O.mapH f ≫ H.jC D = H.jC C ≫ H.map f := by
  ext i; simp only [Functor.mapHomologicalComplex_obj_X, homotopyCofiber_X, comp_f,
      Functor.mapHomologicalComplex_map_f, jC_f, assoc, inrX_map, InvNat.app_map_assoc]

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
  simp only [dualComplex_X, homotopyCofiber_X, Θ, relDualityH_f, relTopH_δH,
      Functor.mapHomologicalComplex_obj_X, InvFunctor.mapDualIso_inv_f, jC_f, id_comp]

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
    have h₀ : (ComplexShape.down ℤ).Rel r (r - 1) := by simp only [ComplexShape.down_Rel,
        sub_add_cancel]
    have h₃ : (ComplexShape.down ℤ).Rel (r + 1) r := by simp only [ComplexShape.down_Rel]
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

end _Consolidated_002
