/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer073
public import HSFormal.Layer090
public import HSFormal.Layer101
public import HSFormal.Layer103

/-!
# `HSFormal.Layer108`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.Cubical.CubeMV
section _Consolidated_001

@[expose] public section

/-!
# The hemisphere cuts of the cube flag (cubical module C8, Lemma 11.2)

The `k`-th hemisphere cut of the flag cuts the level `∂K_{k+2}` (`facePair (k+2)`) into the rest
`R` and the top face `F` (`mvSeqCut`, a `SeqCut` with the data of `CubeFaceBased` (c)); the
B-pair of the top face is the controlled cube pair duality (`mvSeqCut_hR`), the interface
`R ∩ F ≅ ∂K_{k+1}` carries the B-side boundary structure to the next level (`cubeFace_sigIso_bdHom`)
and the labels match (G1).  The supports of all pieces are near the flag sets (G6, G7).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical.BasedComplex.CubeGeom

open Filter Matrix Metric Topology HSFormal.RoundSphere HSFormal.LTheory CategoryTheory
open scoped ENNReal
open ControlledSeq

variable {r : ℝ} (hr : 0 < r) (n : ℕ)

/-- **The `k`-th hemisphere cut** `∂K_{k+2} = R ∪ F` of the level `∂K_{k+2}`. -/
def mvSeqCut (k : ℕ) (hk : k + 2 ≤ n) : SeqCut (RoundSphere n) where
  W := (facePair hr n (k + 2) hk).Bd
  N := k + 4
  hW := (facePair hr n (k + 2) hk).hBd
  ψ := (facePair hr n (k + 2) hk).bdHom
  hψ := (facePair hr n (k + 2) hk).bdHom_symm
  SA i σ := cube.Rest (mBox r (germMesh i) + 1) σ.1.1
  SB i σ := cube.Top (mBox r (germMesh i) + 1) σ.1.1
  hA _ := cubeFace.isSub_rest _ k
  hB _ := cubeFace.isSub_top _ k
  cover _ σ := cubeFace.cover _ k σ
  loc _ σ τ h hτ := cubeCP.bdHom_loc _ k σ τ h hτ
  loc' _ σ τ h hτ := cubeCP.bdHom_loc' _ k σ τ h hτ
  hSig _ σ hA hB := cubeFace.hSig _ k σ hA hB

/-- The B-pair of the top face as a controlled equivalence (`cubeFace_ladderEquiv`). -/
def mvSeqCut_ladderEquiv (k : ℕ) (hk : k + 2 ≤ n) :
    ControlledSeq.HtpyEquiv ((mvSeqCut hr n k hk).WB.dual ((mvSeqCut hr n k hk).N + 1)
      (mvSeqCut hr n k hk).hWB) (mvSeqCut hr n k hk).WnA :=
  ControlledSeq.HtpyEquiv.ofPropLE (fun i ↦ cubeFace_ladderEquiv (mBox r (germMesh i)) k)
    (ucont_germCollapse n)
    (a := fun i (q : {x : (cubeCP.bdry (mBox r (germMesh i)) (k + 2)).X //
      cube.Top (mBox r (germMesh i) + 1) x.1.1}) ↦ facePt r (germMesh i) n (k + 2) q.1.1.1)
    (b := fun i (q : {x : (cubeCP.bdry (mBox r (germMesh i)) (k + 2)).X //
      ¬cube.Rest (mBox r (germMesh i) + 1) x.1.1}) ↦ facePt r (germMesh i) n (k + 2) q.1.1.1)
    (fun _ ↦ rfl) (fun _ ↦ rfl) (tendsto_halfMesh) (tendsto_ofReal_mesh 16 tendsto_germMesh)
    fun i ↦ (cubeFace_ladderEquiv_propLE (mBox r (germMesh i)) k 16 (germMesh i)
      (mBox_lt hr (two_le_germMesh i)) fun _ ↦ aBox r (germMesh i)).facePt hr
        (two_le_germMesh i) hk

variable {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H (RoundSphere n)] [@IsIsometricSMul H (RoundSphere n) _
    (@SemigroupAction.toSMul _ _ _ MulAction.toSemigroupAction)]

/-- **The B-pair of the top-face cut is Poincaré** (realized). -/
theorem mvSeqCut_hR (k : ℕ) (hk : k + 2 ≤ n) :
    IsKarEquiv (𝟙 _) (𝟙 _)
      (dualityMap π (mvSeqCut hr n k hk).hWB (mvSeqCut hr n k hk).ladderR) := by
  have h := ControlledSeq.isKarEquiv_dualityMap π (mvSeqCut hr n k hk).hWB
    (mvSeqCut_ladderEquiv hr n k hk)
  have e : ∀ i, ((mvSeqCut_ladderEquiv hr n k hk).hom.f i).f =
      ((mvSeqCut hr n k hk).ladderR.f i).f := fun i ↦ by
    have e := congrArg BasedComplex.Hom.f (cubeFace_ladderEquiv_hom (mBox r (germMesh i)) k)
    exact e
  rwa [ControlledSeq.dualityMap_congr π _ e] at h

/-- The cut complex is the level `∂K_{k+2}`, Poincaré. -/
theorem mvSeqCut_hψ (k : ℕ) (hk : k + 2 ≤ n) :
    IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π (mvSeqCut hr n k hk).hW (mvSeqCut hr n k hk).ψ) :=
  levelPoincare hr n π (k + 2) hk

/-- The interface labels: `R ∩ F ≅ ∂K_{k+1}` preserves labels (G1). -/
theorem mvSeqCut_hl (k : ℕ) (hk : k + 2 ≤ n) (i : ℕ) (σ) :
    (facePair hr n (k + 1) (by omega)).Bd.label i
        ((cubeFace_sigIso (mBox r (germMesh i)) k).toEquiv σ) =
      (mvSeqCut hr n k hk).W.label i σ.1 := by
  change cubeLabel r (germMesh i) n (k + 1)
      ((cubeFace_sigIso (mBox r (germMesh i)) k).toEquiv σ).1.1 =
    cubeLabel r (germMesh i) n (k + 2) σ.1.1.1
  rw [cubeFace_sigIso_label]
  obtain ⟨⟨⟨⟨x₀, x'⟩, c⟩, hb⟩, hR, hT⟩ := σ
  change x₀ = _ at hT
  subst hT
  exact (cubeLabel_topEmb (by omega) x').symm

/-! ### Supports of the hemisphere cut (G6, G7) -/

section Supports

variable (hr1 : r ≤ 1)

include hr1

theorem mvSeqCut_W_near (k : ℕ) (hk : k + 2 ≤ n) :
    (mvSeqCut hr n k hk).W.LabelsNear (chartV '' cubeBdryV r (n - (k + 2))) :=
  labelsNear_bd hr hr1 n (k + 2) hk

theorem mvSeqCut_WA_near (k : ℕ) (hk : k + 2 ≤ n) :
    (mvSeqCut hr n k hk).WA.LabelsNear (chartV '' cubeRestV r (n - (k + 2))) :=
  labelsNear_of_face hr hr1 n (A := (mvSeqCut hr n k hk).WA) (j := k + 2) (fun _ σ ↦ σ.1.1.1)
    (fun _ _ ↦ rfl) (fun i x ↦ cube.Rest (mBox r (germMesh i) + 1) x) (fun _ σ ↦ σ.2) _
    (clampV_mem_rest hr hr1 (k := k + 1) hk)

theorem mvSeqCut_Bd_near (k : ℕ) (hk : k + 2 ≤ n) :
    (mvSeqCut hr n k hk).Apair.Bd.LabelsNear
      (chartV '' cubeRestV r (n - (k + 2)) ∩ chartV '' cubeFaceV r (n - (k + 1))) :=
  LabelsNear.mono (labelsNear_of_face hr hr1 n (A := (mvSeqCut hr n k hk).Apair.Bd) (j := k + 2)
    (fun _ σ ↦ σ.1.1.1.1) (fun _ _ ↦ rfl)
    (fun i x ↦ cube.Rest (mBox r (germMesh i) + 1) x ∧ cube.Top (mBox r (germMesh i) + 1) x)
    (fun _ σ ↦ ⟨σ.1.2, σ.2⟩) (cubeRestV r (n - (k + 2)) ∩ cubeFaceV r (n - (k + 1)))
    (by
      filter_upwards [clampV_mem_rest hr hr1 (k := k + 1) hk, clampV_mem_top hr hr1 (k := k + 1) hk]
        with i h₁ h₂ x hx
      exact ⟨h₁ x hx.1, h₂ x hx.2⟩)) (Set.image_inter_subset _ _ _)

theorem mvSeqCut_WnA_near (k : ℕ) (hk : k + 2 ≤ n) :
    (mvSeqCut hr n k hk).WnA.LabelsNear (chartV '' cubeFaceV r (n - (k + 1))) :=
  labelsNear_of_face hr hr1 n (A := (mvSeqCut hr n k hk).WnA) (j := k + 2) (fun _ σ ↦ σ.1.1.1)
    (fun _ _ ↦ rfl) (fun i x ↦ cube.Top (mBox r (germMesh i) + 1) x)
    (fun _ σ ↦ (cubeFace.cover _ k σ.1).resolve_left σ.2) _
    (clampV_mem_top hr hr1 (k := k + 1) hk)

end Supports

/-! ### The hemisphere step -/

/-- The realized level `∂K_j` with its boundary structure, in `𝒜(Sⁿ)`. -/
abbrev levelAmb (j : ℕ) (hj : j ≤ n) :
    SymPoincare (asymptoticInvCat π (RoundSphere n)).inv
      (((facePair hr n j hj).N : ℕ) : ℤ) :=
  (symPoincareOf π (facePair hr n j hj).hBd (facePair hr n j hj).bdHom
    (facePair hr n j hj).bdHom_symm (levelPoincare hr n π j hj)).map
      (asymptoticQuotInv π (RoundSphere n))

/-- **The hemisphere step on the cube flag**: the `k`-th hemisphere boundary of the level
`[∂K_{k+2}]` (near `Y'`) is `-bsign` times the level `[∂K_{k+1}]` (near `Y`). -/
theorem mvStep_cube (hr1 : r ≤ 1) (𝕃 : LowerLTheory) (k : ℕ) (hk : k + 2 ≤ n)
    {a b Y Y' : Set (RoundSphere n)} (ha : IsClosedInv H a) (hb : IsClosedInv H b)
    (hY : IsClosedInv H Y) (hY' : IsClosedInv H Y') (hsucc : Y' ⊆ a ∪ b) (hinter : a ∩ b ⊆ Y)
    (hYe : chartV '' cubeBdryV r (n - (k + 1)) ⊆ Y)
    (hY'e : chartV '' cubeBdryV r (n - (k + 2)) ⊆ Y')
    (hae : chartV '' cubeRestV r (n - (k + 2)) ⊆ a)
    (hbe : chartV '' cubeFaceV r (n - (k + 1)) ⊆ b) :
    𝕃.map (supportIncl hinter) ((k + 4 : ℕ) : ℤ) (mvBdry41 π 𝕃 ha hb ((k + 4 : ℕ) : ℤ)
      (𝕃.map (supportIncl hsucc) (((k + 4 : ℕ) : ℤ) + 1) (𝕃.cls _ (((k + 4 : ℕ) : ℤ) + 1)
        (Lconc.cls ((levelAmb hr n π (k + 2) hk).lift (SeqCut.supp_mapC π hY'
          ((labelsNear_bd hr hr1 n (k + 2) hk).mono hY'e))))))) =
      (-𝕃.bsign ((k + 4 : ℕ) : ℤ)) • 𝕃.cls _ ((k + 4 : ℕ) : ℤ) (Lconc.cls
        ((levelAmb hr n π (k + 1) (by omega)).lift (SeqCut.supp_mapC π hY
          ((labelsNear_bd hr hr1 n (k + 1) (by omega)).mono hYe)))) :=
  (mvSeqCut hr n k hk).mvStep π 𝕃 (mvSeqCut_hψ hr n π k hk) (mvSeqCut_hR hr n π k hk) ha hb hY hY'
    hsucc hinter ((mvSeqCut_W_near hr n hr1 k hk).mono hY'e)
    ((mvSeqCut_WA_near hr n hr1 k hk).mono hae)
    ((mvSeqCut_Bd_near hr n hr1 k hk).mono (Set.inter_subset_inter hae hbe))
    ((mvSeqCut_WnA_near hr n hr1 k hk).mono hbe) (facePair hr n (k + 1) (by omega)).bdHom_symm
    (levelPoincare hr n π (k + 1) (by omega)) (fun i ↦ cubeFace_sigIso (mBox r (germMesh i)) k)
    (mvSeqCut_hl hr n k hk) (fun i σ τ ↦ cubeFace_sigIso_bdHom (mBox r (germMesh i)) k σ τ)
    ((labelsNear_bd hr hr1 n (k + 1) (by omega)).mono hYe)

end HSFormal.Cubical.BasedComplex.CubeGeom

end
end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.LiftingClosedSubAux
section _Consolidated_002

@[expose] public section

/-!
# Raw closed complexes and the trace cobordism in general degrees (for `LiftingClosedSub`)

Infrastructure for `Model/LiftingClosedSub.lean`.

* `RawSym`: a strictly symmetric Poincaré complex **without** the support condition (the new face
  `Z_D` of the relative boundary construction lives in `[-1, N + 2]`); `ofSymPoincare`, `neg`,
  `sum` (copies of the `SymPoincare` constructions, which never use the support), and
  `RawSym.transport`, the honest `SymPoincare` obtained by transporting along a Kar equivalence
  with an idempotent supported in `[0, N]`.
* `RelRawPair.rawClosed`: a raw pair on a boundary with zero chain objects is a raw closed
  complex (as `SymPair.closedOfIsZero`).
* `KarHtpyEquiv.sum`: direct sums of Kar homotopy equivalences.
* `zcone K = Cone(K ⟶ 0)`, `zconeIso : K ≅ Σ⁻¹ zcone K` and
  `zconeDualIso : (zcone K)^{M+1-*} ≅ K^{M-*}` (with the signs `(-1)^r`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

variable {V : Type*} [Category V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

/-! ### Raw strictly symmetric Poincaré complexes -/

variable (J N) in
/-- An `N`-dimensional strictly symmetric Poincaré complex in `Kar V` **without** the support
condition. -/
structure RawSym where
  C : ChainComplex V ℤ
  p : C ⟶ C
  p_idem : p ≫ p = p
  φ : dualComplex J N C ⟶ C
  φ_kar : dualHom J N p ≫ φ ≫ p = φ
  symm : IsStrictSymm J N φ
  poincare : IsPoincare J N p φ

namespace RawSym

attribute [reassoc (attr := simp)] p_idem

variable (P Q : RawSym J N)

/-- A Poincaré complex as a raw one. -/
@[simps, implicit_reducible]
def ofSymPoincare (P : SymPoincare J N) : RawSym J N :=
  ⟨P.C, P.p, P.p_idem, P.φ, P.φ_kar, P.symm, P.poincare⟩

/-- `-(C, φ) = (C, -φ)`. -/
@[simps, implicit_reducible]
def neg : RawSym J N where
  C := P.C
  p := P.p
  p_idem := P.p_idem
  φ := -P.φ
  φ_kar := by simp only [neg_comp, comp_neg, P.φ_kar]
  symm := P.symm.neg
  poincare := P.poincare.neg

@[reassoc (attr := simp)]
lemma φ_comp_p : P.φ ≫ P.p = P.φ := by
  rw [← P.φ_kar]; simp only [assoc, p_idem]

@[reassoc (attr := simp)]
lemma dualHom_p_comp_φ : dualHom J N P.p ≫ P.φ = P.φ := by
  conv_lhs => rw [← P.φ_kar]
  rw [← assoc, ← dualHom_comp, P.p_idem, P.φ_kar]

/-- The direct sum along degreewise bicones (as `SymPoincare.sum`). -/
@[simps, implicit_reducible]
def sum (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) : RawSym J N where
  C := sumComplex b
  p := sumFst b ≫ P.p ≫ sumInl b + sumSnd b ≫ Q.p ≫ sumInr b
  p_idem := by simp only [comp_add, add_comp, assoc, sumInl_sumFst_assoc, p_idem_assoc,
      sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero, sumInl_sumSnd_assoc,
      sumInr_sumSnd_assoc, zero_add]
  φ := dualHom J N (sumInl b) ≫ P.φ ≫ sumInl b + dualHom J N (sumInr b) ≫ Q.φ ≫ sumInr b
  φ_kar := by simp only [dualHom_add, dualHom_comp, assoc, comp_add, add_comp, sumInl_sumFst_assoc,
      φ_comp_p_assoc, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero, sumInl_sumSnd_assoc,
      sumInr_sumSnd_assoc, zero_add, dualHom_sumFst_dualHom_sumInl_assoc, dualHom_p_comp_φ_assoc,
      dualHom_sumSnd_dualHom_sumInl_assoc, dualHom_sumFst_dualHom_sumInr_assoc,
      dualHom_sumSnd_dualHom_sumInr_assoc]
  symm := (P.symm.conj _).add (Q.symm.conj _)
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := P.poincare
    obtain ⟨ψ', hψ', ⟨H₁'⟩, ⟨H₂'⟩⟩ := Q.poincare
    refine ⟨sumFst b ≫ ψ ≫ dualHom J N (sumFst b) + sumSnd b ≫ ψ' ≫ dualHom J N (sumSnd b),
      by simp [reassoc_of% hψ, reassoc_of% hψ'], ⟨homotopyCongr
        (((H₁.compLeft (sumFst b)).compRight (sumInl b)).add
          ((H₁'.compLeft (sumSnd b)).compRight (sumInr b))) (by simp) (by simp)⟩,
      ⟨homotopyCongr
        (((H₂.compLeft (dualHom J N (sumInl b))).compRight (dualHom J N (sumFst b))).add
          ((H₂'.compLeft (dualHom J N (sumInr b))).compRight (dualHom J N (sumSnd b))))
        (by simp) (by simp)⟩⟩

/-- **Transport to an honest Poincaré complex** along `e : (C, p) ≃ (C', p')`, `p'` in `[0, N]`:
`(C', p', f φ f^*)` (as `RawPair.bdTransport`). -/
@[simps, implicit_reducible]
def transport {C' : ChainComplex V ℤ} {p' : C' ⟶ C'} (e : KarHtpyEquiv P.p p')
    (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) : SymPoincare J N where
  C := C'
  p := p'
  p_idem := hp'
  support := hs
  φ := dualHom J N e.f ≫ P.φ ≫ e.f
  φ_kar := by simp only [assoc, e.fp]; rw [← assoc, ← dualHom_comp, e.fp]
  symm := P.symm.conj e.f
  poincare := (e.dual J N).isKarEquiv.comp (IsKarEquiv.comp P.poincare e.isKarEquiv
    (dualHom_idem P.p_idem) P.p_idem hp') (dualHom_idem hp') (dualHom_idem P.p_idem) hp'

end RawSym

/-! ### Sums of Kar homotopy equivalences -/

namespace KarHtpyEquiv

variable {C C' D D' : ChainComplex V ℤ} {p : C ⟶ C} {p' : C' ⟶ C'} {q : D ⟶ D}
  {q' : D' ⟶ D'} (e : KarHtpyEquiv p p') (e' : KarHtpyEquiv q q')
  (b : ∀ r, BinaryBicone (C.X r) (D.X r)) (b' : ∀ r, BinaryBicone (C'.X r) (D'.X r))

/-- The direct sum `e ⊕ e'` of Kar homotopy equivalences. -/
@[simps]
def sum : KarHtpyEquiv (sumFst b ≫ p ≫ sumInl b + sumSnd b ≫ q ≫ sumInr b)
    (sumFst b' ≫ p' ≫ sumInl b' + sumSnd b' ≫ q' ≫ sumInr b') where
  f := sumFst b ≫ e.f ≫ sumInl b' + sumSnd b ≫ e'.f ≫ sumInr b'
  g := sumFst b' ≫ e.g ≫ sumInl b + sumSnd b' ≫ e'.g ≫ sumInr b
  pf := by simp only [comp_add, add_comp, assoc, sumInl_sumFst_assoc, pf_assoc,
      sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero, sumInl_sumSnd_assoc,
      sumInr_sumSnd_assoc, zero_add]
  fp := by simp only [comp_add, add_comp, assoc, sumInl_sumFst_assoc, fp_assoc,
      sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero, sumInl_sumSnd_assoc,
      sumInr_sumSnd_assoc, zero_add]
  pg := by simp only [comp_add, add_comp, assoc, sumInl_sumFst_assoc, pg_assoc,
      sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero, sumInl_sumSnd_assoc,
      sumInr_sumSnd_assoc, zero_add]
  gp := by simp only [comp_add, add_comp, assoc, sumInl_sumFst_assoc, gp_assoc,
      sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero, sumInl_sumSnd_assoc,
      sumInr_sumSnd_assoc, zero_add]
  fg := homotopyCongr (((e.fg.compLeft (sumFst b)).compRight (sumInl b)).add
      ((e'.fg.compLeft (sumSnd b)).compRight (sumInr b))) (by simp [add_comp, comp_add])
      (by simp)
  gf := homotopyCongr (((e.gf.compLeft (sumFst b')).compRight (sumInl b')).add
      ((e'.gf.compLeft (sumSnd b')).compRight (sumInr b'))) (by simp [add_comp, comp_add])
      (by simp)

end KarHtpyEquiv

/-! ### A raw pair on a vanishing boundary is a raw closed complex -/

namespace RelRawPair

variable [HasBinaryBiproducts V] {P : SymPoincare J N} (X : RelRawPair P)
  (hZ : ∀ r, IsZero (P.C.X r))
include hZ

lemma j_f_eq_zero (r : ℤ) : X.j.f r = 0 := (hZ r).eq_of_src _ _

/-- With vanishing boundary, the relative top `δφ` is a chain map `D^{N+1-*} ⟶ D`. -/
@[simps, implicit_reducible]
def topHom : dualComplex J (N + 1) X.D ⟶ X.D where
  f r := relTop X.δφ r
  comm' r r' h := by simp only [dualComplex_X, relTop_comm X.δφ r r' h, Linear.units_smul_comp,
      comp_f, dualHom_f, X.j_f_eq_zero hZ, StrictInvolution.star_zero, comp_zero, add_zero]

/-- With vanishing boundary, the projection `Cone(j) ⟶ D` is a chain map. -/
@[simps]
def coneSnd : cone X.j ⟶ X.D where
  f i := sndX X.j i
  comm' i i' h := by simp only [homotopyCofiber_X, homotopyCofiber_d, d_sndX X.j i i' h,
      X.j_f_eq_zero hZ, comp_zero, zero_add]

/-- With vanishing boundary, `inr : D ⟶ Cone(j)` is an isomorphism. -/
@[simps]
def coneIso : cone X.j ≅ X.D where
  hom := X.coneSnd hZ
  inv := inr X.j
  hom_inv_id := by
    ext i
    have h : fstX X.j i (i - 1) (by simp) = 0 := (hZ _).eq_of_tgt _ _
    rw [comp_f, id_f, cone.id_X X.j i (i - 1) (by simp), h]
    simp only [homotopyCofiber_X, coneSnd_f, inr_f, zero_comp, zero_add]
  inv_hom_id := by ext; simp only [comp_f, homotopyCofiber_X, inr_f, coneSnd_f, inrX_sndX, id_f]

lemma relDuality_eq_of_isZero : relDuality X.δφ = dualHom J (N + 1) (inr X.j) ≫ X.topHom hZ := by
  ext r
  simp only [dualComplex_X, homotopyCofiber_X, relDuality_f, X.j_f_eq_zero hZ, comp_zero,
      smul_zero, add_zero, comp_f, dualHom_f, inr_f, topHom_f]

lemma inr_comp_coneIdem_comp_coneSnd :
    inr X.j ≫ coneMap P.p X.pD (comm_of_kar P.p_idem X.pD_idem X.j_kar) ≫ X.coneSnd hZ =
      X.pD := by
  ext; simp only [comp_f, homotopyCofiber_X, inr_f, coneSnd_f, coneMap_f_sndX, inrX_sndX_assoc]

omit hZ in
lemma dualHom_pD_comp_δφ_hom (r r' : ℤ) :
    (dualHom J N X.pD).f r ≫ X.δφ.hom r r' = X.δφ.hom r r' := by
  conv_lhs => rw [← X.δφ_kar]
  rw [← assoc, ← comp_f, ← dualHom_comp, X.pD_idem, X.δφ_kar]

omit hZ in
lemma δφ_hom_comp_pD (r r' : ℤ) : X.δφ.hom r r' ≫ X.pD.f r' = X.δφ.hom r r' := by
  conv_lhs => rw [← X.δφ_kar]
  rw [assoc, assoc, ← comp_f, X.pD_idem, X.δφ_kar]

/-- **A raw pair on a vanishing boundary is a raw closed complex** `(D, p_D, δφ)` of dimension
`N + 1` (as `SymPair.closedOfIsZero`). -/
@[simps, implicit_reducible]
def rawClosed : RawSym J (N + 1) where
  C := X.D
  p := X.pD
  p_idem := X.pD_idem
  φ := X.topHom hZ
  φ_kar := by
    ext r
    simp only [comp_f, dualHom_f, topHom_f]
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

end RelRawPair

/-! ### The cone of a map to zero -/

section ZeroCone

variable [HasBinaryBiproducts V] [HasFiniteBiproducts V] (K : ChainComplex V ℤ)

/-- `ΣK = Cone(K ⟶ 0)`. -/
abbrev zcone : ChainComplex V ℤ := cone (0 : K ⟶ (HomologicalComplex.zero : ChainComplex V ℤ))

@[reassoc (attr := simp)]
lemma zcone_fstX_inlX (n k : ℤ) (h : (ComplexShape.down ℤ).Rel n k) :
    fstX (0 : K ⟶ HomologicalComplex.zero) n k h ≫ inlX (0 : K ⟶ HomologicalComplex.zero) k n h =
      𝟙 _ := by
  have h0 : sndX (0 : K ⟶ HomologicalComplex.zero) n = 0 := (isZero_zero V).eq_of_tgt _ _
  apply ext_to_X _ n k h
  · simp only [assoc, inlX_fstX, comp_id, id_comp]
  · simp only [h0, comp_zero]

/-- `K ≅ Σ⁻¹ Cone(K ⟶ 0)`, `x ↦ (x, 0)`. -/
@[simps]
def zconeIso : K ≅ desusp (zcone K) where
  hom :=
    { f := fun r ↦ inlX (0 : K ⟶ HomologicalComplex.zero) r (r + 1) (down_rel_succ r)
      comm' := fun r r' h ↦ by
        obtain rfl : r = r' + 1 := by simp at h; omega
        simp [inlX_d _ (r' + 1 + 1) (r' + 1) r' (down_rel_succ _) (down_rel_succ _)] }
  inv := coneFst (0 : K ⟶ HomologicalComplex.zero)
  hom_inv_id := by ext; simp only [coneFst, comp_f, desusp_X, homotopyCofiber_X, inlX_fstX, id_f]
  inv_hom_id := by ext n; simp only [desusp_X, homotopyCofiber_X, coneFst, comp_f, zcone_fstX_inlX,
      id_f]

variable (J : StrictInvolution V) (M : ℤ)

/-- The components of `(Cone(K ⟶ 0))^{M+1-*} ≅ K^{M-*}`. -/
@[simps]
def zconeDualIsoX (r : ℤ) : (dualComplex J (M + 1) (zcone K)).X r ≅ (dualComplex J M K).X r where
  hom := r.negOnePow • J.star (inlX (0 : K ⟶ HomologicalComplex.zero) (M - r) (M + 1 - r)
    (down_rel_sub M r))
  inv := r.negOnePow • J.star (fstX (0 : K ⟶ HomologicalComplex.zero) (M + 1 - r) (M - r)
    (down_rel_sub M r))
  hom_inv_id := by
    simp only [dualComplex_X, Linear.units_smul_comp, Linear.comp_units_smul, smul_smul,
      Int.units_mul_self, one_smul, ← J.star_comp, zcone_fstX_inlX]
    exact J.star_id _
  inv_hom_id := by
    simp only [dualComplex_X, Linear.units_smul_comp, Linear.comp_units_smul, smul_smul,
      Int.units_mul_self, one_smul, cone.star_fstX_inlX]

/-- `(Cone(K ⟶ 0))^{M+1-*} ≅ K^{M-*}` (with the signs `(-1)^r`). -/
def zconeDualIso : dualComplex J (M + 1) (zcone K) ≅ dualComplex J M K :=
  Hom.isoOfComponents (zconeDualIsoX K J M) fun r r' h ↦ by
    obtain rfl : r = r' + 1 := by simp at h; omega
    apply cone.ext_star (J := J) (0 : K ⟶ HomologicalComplex.zero) (M + 1 - (r' + 1))
      (M - (r' + 1)) (down_rel_sub M (r' + 1))
    · simp only [zconeDualIsoX_hom, Linear.units_smul_comp, Linear.comp_units_smul,
        cone.star_fstX_inlX_assoc, smul_smul, cone.star_fstX_d_assoc _ (M + 1 - r')
          (M + 1 - (r' + 1)) (M - (r' + 1)) (by simp; omega) (down_rel_sub M (r' + 1)), neg_comp,
        assoc, cone.star_fstX_inlX' _ (by simp; omega : (ComplexShape.down ℤ).Rel
          (M + 1 - r') (M + 1 - (r' + 1))) (down_rel_sub M r'), smul_neg, star_d_XIsoOfEq]
      rw [Int.negOnePow_succ]
      simp only [mul_neg, neg_mul, Int.units_mul_self, neg_neg, one_smul, Units.neg_smul]
    · exact (isZero_zero V).eq_of_src _ _

@[simp]
lemma zconeDualIso_hom_f (r : ℤ) : (zconeDualIso K J M).hom.f r = (zconeDualIsoX K J M r).hom :=
  rfl

@[simp]
lemma zconeDualIso_inv_f (r : ℤ) : (zconeDualIso K J M).inv.f r = (zconeDualIsoX K J M r).inv :=
  rfl

end ZeroCone

end

end HSFormal.LTheory

end

end _Consolidated_002
