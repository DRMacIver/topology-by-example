/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer018
public import HSFormal.Layer019
public import Mathlib.GroupTheory.GroupAction.SubMulAction

/-!
# `HSFormal.Layer025`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.AsymptoticKaroubi
section _Consolidated_001

@[expose] public section

/-!
# Karoubi filtrations and Lemma 2.1

We state [CP95, Definition 1.27] for a full subcategory `𝒰` of a preadditive category: every
object carries a filtered family of splittings `A = E_α ⊕ A_α` with `E_α ∈ 𝒰`, such that maps
from (to) objects of `𝒰` factor through the inclusion of (projection to) some `E_α`, and the
families of a direct sum `A ⊕ A'` and of the sum splittings are mutually cofinal.  The order
`E_α ⊕ A_α ≤ E_β ⊕ A_β` (`E_α ⊆ E_β`, `A_β ⊆ A_α`) is `e_α e_β = e_β e_α = e_α` on idempotents.

Lemma 2.1: `𝒜_S(X) ⊂ 𝒜(X)` is a Karoubi filtration, by the splittings `E_r M ⊕ U_r M` at null
radii `r`, and these splittings are fixed by transpose duality.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits Metric
open scoped Classical ENNReal Topology

universe u

section Abstract

variable {C : Type*} [Category C] [Preadditive C]

/-- A decomposition `A = E ⊕ U`. -/
structure Splitting (A : C) where
  E : C
  U : C
  ιE : E ⟶ A
  πE : A ⟶ E
  ιU : U ⟶ A
  πU : A ⟶ U
  ιE_πE : ιE ≫ πE = 𝟙 E
  ιU_πU : ιU ≫ πU = 𝟙 U
  ιE_πU : ιE ≫ πU = 0
  ιU_πE : ιU ≫ πE = 0
  total : πE ≫ ιE + πU ≫ ιU = 𝟙 A

/-- The idempotent of `A` with image `E`. -/
def Splitting.idem {A : C} (σ : Splitting A) : A ⟶ A :=
  σ.πE ≫ σ.ιE

/-- The order on splittings: `E ⊆ E'` and `U' ⊆ U`. -/
def IdemLE {A : C} (e e' : A ⟶ A) : Prop :=
  e ≫ e' = e ∧ e' ≫ e = e

/-- [CP95, Definition 1.27]: `C` is `𝒰`-filtered, i.e. `𝒰 ⊂ C` is a Karoubi filtration. -/
structure KaroubiFiltration (𝒰 : ObjectProperty C) where
  splittings : ∀ A : C, Set (Splitting A)
  mem : ∀ A, ∀ σ ∈ splittings A, 𝒰 σ.E
  nonempty : ∀ A, (splittings A).Nonempty
  directed : ∀ A, ∀ σ ∈ splittings A, ∀ τ ∈ splittings A,
    ∃ ρ ∈ splittings A, IdemLE σ.idem ρ.idem ∧ IdemLE τ.idem ρ.idem
  factor_to : ∀ {V A : C}, 𝒰 V → ∀ f : V ⟶ A,
    ∃ σ ∈ splittings A, ∃ g : V ⟶ σ.E, f = g ≫ σ.ιE
  factor_from : ∀ {A V : C}, 𝒰 V → ∀ f : A ⟶ V,
    ∃ σ ∈ splittings A, ∃ g : σ.E ⟶ V, f = σ.πE ≫ g
  sum : ∀ {A A' : C} (b : BinaryBicone A A'), b.IsBilimit →
    (∀ σ ∈ splittings b.pt, ∃ α ∈ splittings A, ∃ β ∈ splittings A',
      IdemLE σ.idem (b.fst ≫ α.idem ≫ b.inl + b.snd ≫ β.idem ≫ b.inr)) ∧
    (∀ α ∈ splittings A, ∀ β ∈ splittings A', ∃ σ ∈ splittings b.pt,
      IdemLE (b.fst ≫ α.idem ≫ b.inl + b.snd ≫ β.idem ≫ b.inr) σ.idem)

end Abstract

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X]

namespace AsymptoticObject

variable (S : Set X)

/-- The orbits at distance at most `r i` from `S`. -/
def nearPred (M : AsymptoticObject π X) (r : ℕ → ℝ≥0∞) : ∀ i, Fin (M.rank i) → Prop :=
  fun i k ↦ M.orbitDist S i k ≤ r i

variable {S}

theorem diagProj_nearPred_mono (M : AsymptoticObject π X) {r s : ℕ → ℝ≥0∞} (h : ∀ i, r i ≤ s i) :
    IdemLE (M.diagProj (M.nearPred S r)) (M.diagProj (M.nearPred S s)) :=
  M.diagProj_comp_diagProj _ _ fun i _ hk ↦ hk.trans (h i)

theorem diagProj_nearPred_supportDist (M : AsymptoticObject π X) :
    M.diagProj (M.nearPred S (M.supportDist S)) = 𝟙 M := by
  rw [← diagProj_true]
  congr
  funext i k
  simpa only [nearPred, eq_iff_iff, iff_true] using orbitDist_le_supportDist i k

/-- Absorption: rows reached from `E_t` by `f` lie in `E_r` when `t + prop f ≤ r`. -/
theorem diagProj_comp_diagProj_of_le {M N : AsymptoticObject π X} (f : M ⟶ N)
    {t r : ℕ → ℝ≥0∞} (h : ∀ i, t i + propSeq M N f.1 i ≤ r i) :
    M.diagProj (M.nearPred S t) ≫ f ≫ N.diagProj (N.nearPred S r) =
      M.diagProj (M.nearPred S t) ≫ f := by
  refine hom_ext fun i ↦ ?_
  simp only [comp_val, diagProj_val]
  ext c a
  simp only [diagonal_mul, mul_diagonal]
  by_cases ha : M.nearPred S t i a.1
  · by_cases hca : f.1 i c a = 0
    · simp only [hca, mul_zero, mul_ite, mul_one, ite_self]
    · have hc : N.nearPred S r i c.1 :=
        (orbitDist_target_le f i c a hca).trans ((add_le_add ha le_rfl).trans (h i))
      simp only [hc, ↓reduceIte, one_mul, ha, mul_one]
  · simp only [ite_mul, one_mul, zero_mul, ha, ↓reduceIte, mul_zero]

/-- Absorption: columns reaching `E_t` through `f` lie in `E_r` when `t + prop f ≤ r`. -/
theorem diagProj_comp_diagProj_of_le' {M N : AsymptoticObject π X} (f : M ⟶ N)
    {t r : ℕ → ℝ≥0∞} (h : ∀ i, t i + propSeq M N f.1 i ≤ r i) :
    M.diagProj (M.nearPred S r) ≫ f ≫ N.diagProj (N.nearPred S t) =
      f ≫ N.diagProj (N.nearPred S t) := by
  refine hom_ext fun i ↦ ?_
  simp only [comp_val, diagProj_val]
  ext c a
  simp only [diagonal_mul, mul_diagonal]
  by_cases hc : N.nearPred S t i c.1
  · by_cases hca : f.1 i c a = 0
    · simp only [hca, mul_zero, mul_ite, mul_one, ite_self]
    · have ha : M.nearPred S r i a.1 :=
        (orbitDist_source_le f i c a hca).trans ((add_le_add hc le_rfl).trans (h i))
      simp only [hc, ↓reduceIte, one_mul, ha, mul_one]
  · simp only [hc, ↓reduceIte, zero_mul, mul_ite, mul_one, mul_zero, ite_self]

omit [∀ i, Fintype (G i)] in
theorem isSupported_restrict_nearPred (M : AsymptoticObject π X) {r : ℕ → ℝ≥0∞}
    (hr : Tendsto r atTop (𝓝 0)) : (M.restrict (M.nearPred S r)).IsSupported S := by
  refine tendsto_zero_of_le hr fun i ↦ iSup_le fun b ↦ ?_
  have hb : (M.restrict (M.nearPred S r)).fullLabel i b =
      M.fullLabel i ((M.restrictEmb (M.nearPred S r)).toFun i b.1, b.2) := by
    simp only [fullLabel, (M.restrictEmb _).label_toFun]
  rw [hb]
  exact (infEDist_le_orbitDist i _ b.2).trans
    ((M.mem_range_restrictEmb (M.nearPred S r) i _).mp ⟨b.1, rfl⟩)

end AsymptoticObject

open AsymptoticObject

namespace AsymptoticCategory

/-- The splitting of `functor.obj M` by a based summand and its complement. -/
def restrictSplitting (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop) :
    Splitting (functor.obj M) where
  E := functor.obj (M.restrict P)
  U := functor.obj (M.restrict fun i k ↦ ¬ P i k)
  ιE := functor.map (M.restrictEmb P).incl
  πE := functor.map (M.restrictEmb P).proj
  ιU := functor.map (M.restrictEmb _).incl
  πU := functor.map (M.restrictEmb _).proj
  ιE_πE := by rw [← Functor.map_comp, OrbitEmbedding.incl_proj, CategoryTheory.Functor.map_id]
  ιU_πU := by rw [← Functor.map_comp, OrbitEmbedding.incl_proj, CategoryTheory.Functor.map_id]
  ιE_πU := by rw [← Functor.map_comp, ← Functor.map_zero functor]; congr 1;
                exact (M.restrictBicone P).inl_snd
  ιU_πE := by rw [← Functor.map_comp, ← Functor.map_zero functor]; congr 1;
                exact (M.restrictBicone P).inr_fst
  total := by
    rw [← Functor.map_comp, ← Functor.map_comp, ← Functor.map_add, ← CategoryTheory.Functor.map_id]
    exact congrArg _ (M.restrictBicone_total P)

theorem restrictSplitting_idem (M : AsymptoticObject π X) (P : ∀ i, Fin (M.rank i) → Prop) :
    (restrictSplitting M P).idem = functor.map (M.diagProj P) := by
  rw [Splitting.idem, restrictSplitting, ← Functor.map_comp, restrict_proj_incl]

/-- The splitting `A = E_r A ⊕ U_r A` at radius `r` from `S`. -/
def supportSplitting (S : Set X) (A : AsymptoticCategory π X) (r : ℕ → ℝ≥0∞) : Splitting A :=
  restrictSplitting A.as (A.as.nearPred S r)

variable {S : Set X}

theorem supportSplitting_idem (A : AsymptoticCategory π X) (r : ℕ → ℝ≥0∞) :
    (supportSplitting S A r).idem = functor.map (A.as.diagProj (A.as.nearPred S r)) :=
  restrictSplitting_idem _ _

/-- The splittings are fixed by transpose duality. -/
theorem supportSplitting_transpose (A : AsymptoticCategory π X) (r : ℕ → ℝ≥0∞) :
    transpose (supportSplitting S A r).ιE = (supportSplitting S A r).πE ∧
      transpose (supportSplitting S A r).ιU = (supportSplitting S A r).πU :=
  ⟨rfl, rfl⟩

theorem idem_absorb {A B : AsymptoticCategory π X} (f : A.as ⟶ B.as) {t r : ℕ → ℝ≥0∞}
    (h : ∀ i, t i + propSeq A.as B.as f.1 i ≤ r i) :
    (supportSplitting S A t).idem ≫ functor.map f ≫ (supportSplitting S B r).idem =
      (supportSplitting S A t).idem ≫ functor.map f := by
  simp only [supportSplitting_idem, ← Functor.map_comp]
  exact congrArg _ (diagProj_comp_diagProj_of_le f h)

theorem idem_absorb' {A B : AsymptoticCategory π X} (f : A.as ⟶ B.as) {t r : ℕ → ℝ≥0∞}
    (h : ∀ i, t i + propSeq A.as B.as f.1 i ≤ r i) :
    (supportSplitting S A r).idem ≫ functor.map f ≫ (supportSplitting S B t).idem =
      functor.map f ≫ (supportSplitting S B t).idem := by
  simp only [supportSplitting_idem, ← Functor.map_comp]
  exact congrArg _ (diagProj_comp_diagProj_of_le' f h)

variable (S) in
/-- **Lemma 2.1 (support filtration).** `𝒜_S(X) ⊂ 𝒜(X)` is a Karoubi filtration, with the
splittings `E_r M ⊕ U_r M` over null radii `r`. -/
def supportFiltration : KaroubiFiltration (supportProperty (π := π) S) where
  splittings A := {σ | ∃ r, Tendsto r atTop (𝓝 0) ∧ σ = supportSplitting S A r}
  mem := by
    rintro A _ ⟨r, hr, rfl⟩
    exact A.as.isSupported_restrict_nearPred hr
  nonempty A := ⟨_, 0, tendsto_const_nhds, rfl⟩
  directed := by
    rintro A _ ⟨r, hr, rfl⟩ _ ⟨s, hs, rfl⟩
    refine ⟨_, ⟨r ⊔ s, by simpa [Pi.sup_def] using hr.max hs, rfl⟩, ?_, ?_⟩ <;>
      simp only [supportSplitting_idem, IdemLE, ← Functor.map_comp]
    · exact ⟨congrArg _ (A.as.diagProj_nearPred_mono fun i ↦ le_sup_left).1,
        congrArg _ (A.as.diagProj_nearPred_mono fun i ↦ le_sup_left).2⟩
    · exact ⟨congrArg _ (A.as.diagProj_nearPred_mono fun i ↦ le_sup_right).1,
        congrArg _ (A.as.diagProj_nearPred_mono fun i ↦ le_sup_right).2⟩
  factor_to := by
    intro V A hV φ
    obtain ⟨f, rfl⟩ := exists_rep φ
    set r := fun i ↦ V.as.supportDist S i + propSeq V.as A.as f.1 i
    refine ⟨_, ⟨r, by simpa using hV.add (tendsto_propSeq f), rfl⟩,
      functor.map (f ≫ (A.as.restrictEmb _).proj), ?_⟩
    have h : f ≫ A.as.diagProj (A.as.nearPred S r) = f := by
      have := diagProj_comp_diagProj_of_le (S := S) f (t := V.as.supportDist S) (r := r)
        fun i ↦ le_rfl
      simpa only [diagProj_nearPred_supportDist, Category.id_comp] using this
    change functor.map f = functor.map _ ≫ functor.map (A.as.restrictEmb _).incl
    rw [← Functor.map_comp, Category.assoc, restrict_proj_incl, h]
  factor_from := by
    intro A V hV φ
    obtain ⟨f, rfl⟩ := exists_rep φ
    set r := fun i ↦ V.as.supportDist S i + propSeq A.as V.as f.1 i
    refine ⟨_, ⟨r, by simpa using hV.add (tendsto_propSeq f), rfl⟩,
      functor.map ((A.as.restrictEmb _).incl ≫ f), ?_⟩
    have h : A.as.diagProj (A.as.nearPred S r) ≫ f = f := by
      have := diagProj_comp_diagProj_of_le' (S := S) f (t := V.as.supportDist S) (r := r)
        fun i ↦ le_rfl
      simpa only [diagProj_nearPred_supportDist, Category.comp_id] using this
    change functor.map f = functor.map (A.as.restrictEmb _).proj ≫ functor.map _
    rw [← Functor.map_comp, ← Category.assoc, restrict_proj_incl, h]
  sum := by
    intro A A' b hb
    have htot := IsBilimit.binary_total hb
    obtain ⟨fst, hfst⟩ := exists_rep b.fst
    obtain ⟨snd, hsnd⟩ := exists_rep b.snd
    obtain ⟨inl, hinl⟩ := exists_rep b.inl
    obtain ⟨inr, hinr⟩ := exists_rep b.inr
    set ε : ℕ → ℝ≥0∞ := fun i ↦ max (max (propSeq _ _ fst.1 i) (propSeq _ _ snd.1 i))
      (max (propSeq _ _ inl.1 i) (propSeq _ _ inr.1 i))
    have hε : Tendsto ε atTop (𝓝 0) := by
      simpa using ((tendsto_propSeq fst).max (tendsto_propSeq snd)).max
        ((tendsto_propSeq inl).max (tendsto_propSeq inr))
    have h1 : ∀ i, propSeq _ _ fst.1 i ≤ ε i := fun i ↦ le_max_left _ _ |>.trans (le_max_left _ _)
    have h2 : ∀ i, propSeq _ _ snd.1 i ≤ ε i := fun i ↦ le_max_right _ _ |>.trans (le_max_left _ _)
    have h3 : ∀ i, propSeq _ _ inl.1 i ≤ ε i := fun i ↦ le_max_left _ _ |>.trans (le_max_right _ _)
    have h4 : ∀ i, propSeq _ _ inr.1 i ≤ ε i := fun i ↦ le_max_right _ _ |>.trans (le_max_right _ _)
    constructor
    · rintro _ ⟨t, ht, rfl⟩
      have hr : Tendsto (t + ε) atTop (𝓝 0) := by simpa only [Pi.add_def, add_zero] using ht.add hε
      refine ⟨_, ⟨t + ε, hr, rfl⟩, _, ⟨t + ε, hr, rfl⟩, ?_, ?_⟩
      · have ha := idem_absorb (S := S) (A := b.pt) (B := A) fst (t := t) (r := t + ε)
          fun i ↦ add_le_add le_rfl (h1 i)
        have hb' := idem_absorb (S := S) (A := b.pt) (B := A') snd (t := t) (r := t + ε)
          fun i ↦ add_le_add le_rfl (h2 i)
        rw [hfst] at ha
        rw [hsnd] at hb'
        rw [Preadditive.comp_add, ← Category.assoc, ← Category.assoc, ← Category.assoc,
          ← Category.assoc, Category.assoc _ b.fst, Category.assoc _ b.snd, ha, hb',
          Category.assoc, Category.assoc, ← Preadditive.comp_add, htot, Category.comp_id]
      · have ha := idem_absorb' (S := S) (A := A) (B := b.pt) inl (t := t) (r := t + ε)
          fun i ↦ add_le_add le_rfl (h3 i)
        have hb' := idem_absorb' (S := S) (A := A') (B := b.pt) inr (t := t) (r := t + ε)
          fun i ↦ add_le_add le_rfl (h4 i)
        rw [hinl] at ha
        rw [hinr] at hb'
        rw [Preadditive.add_comp, Category.assoc, Category.assoc, Category.assoc,
          Category.assoc, ha, hb', ← Category.assoc, ← Category.assoc, ← Preadditive.add_comp,
          htot, Category.id_comp]
    · rintro _ ⟨r, hr, rfl⟩ _ ⟨r', hr', rfl⟩
      have hs : Tendsto ((r ⊔ r') + ε) atTop (𝓝 0) := by
        simpa only [Pi.sup_def, Pi.add_def, max_self, add_zero] using (hr.max hr').add hε
      refine ⟨_, ⟨(r ⊔ r') + ε, hs, rfl⟩, ?_, ?_⟩
      · have ha := idem_absorb (S := S) (A := A) (B := b.pt) inl (t := r) (r := (r ⊔ r') + ε)
          fun i ↦ add_le_add le_sup_left (h3 i)
        have hb' := idem_absorb (S := S) (A := A') (B := b.pt) inr (t := r') (r := (r ⊔ r') + ε)
          fun i ↦ add_le_add le_sup_right (h4 i)
        rw [hinl] at ha
        rw [hinr] at hb'
        rw [Preadditive.add_comp, Category.assoc, Category.assoc, Category.assoc,
          Category.assoc, ha, hb']
      · have ha := idem_absorb' (S := S) (A := b.pt) (B := A) fst (t := r) (r := (r ⊔ r') + ε)
          fun i ↦ add_le_add le_sup_left (h1 i)
        have hb' := idem_absorb' (S := S) (A := b.pt) (B := A') snd (t := r') (r := (r ⊔ r') + ε)
          fun i ↦ add_le_add le_sup_right (h2 i)
        rw [hfst] at ha
        rw [hsnd] at hb'
        rw [Preadditive.comp_add, ← Category.assoc, ← Category.assoc, ← Category.assoc,
          ← Category.assoc, ← Category.assoc, ← Category.assoc, Category.assoc _ b.fst,
          Category.assoc _ b.snd, ha, hb']

/-- **Lemma 2.1, duality:** the filtration is fixed by transpose duality. -/
theorem supportFiltration_transpose (A : AsymptoticCategory π X) :
    ∀ σ ∈ (supportFiltration (π := π) S).splittings A,
      transpose σ.ιE = σ.πE ∧ transpose σ.ιU = σ.πU := by
  rintro _ ⟨r, -, rfl⟩
  exact supportSplitting_transpose A r

end AsymptoticCategory

end HSFormal

end
end

end _Consolidated_001

-- Source: HSFormal.AsymptoticRelabel
section _Consolidated_002

@[expose] public section

/-!
# Lemma 2.4: relabeling onto a support

For an isometric equivariant embedding `j : Y → X` of a compact nonempty `H`-space, pushing
labels forward along `j` is an equivalence `𝒜_G(Y) ≌ 𝒜_{j(Y)}(X)`.  For a closed invariant
`S ⊆ X` (a `SubMulAction`) and `j` the inclusion, this is manuscript Lemma 2.4.  Essential
surjectivity moves each orbit representative to a nearest point of `j(Y)`; the identity matrix
from old to new labels has propagation at most the support distance.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits Metric
open scoped Classical ENNReal Topology

universe u v

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X]
  {Y : Type v} [MulAction H Y] [PseudoEMetricSpace Y]

theorem prop_one_le {A Z : Type*} [DecidableEq A] [PseudoEMetricSpace Z] (ℓ ℓ' : A → Z)
    {r : ℝ≥0∞} (h : ∀ a, edist (ℓ' a) (ℓ a) ≤ r) : prop (1 : Matrix A A ℚ) ℓ ℓ' ≤ r :=
  prop_le_iff.mpr fun b a hba ↦ by
    obtain rfl : b = a := by
      by_contra hne
      exact hba (one_apply_ne hne)
    exact h b

namespace AsymptoticObject

variable (j : Y → X)

/-- Push-forward of the labels along `j`. -/
def push (M : AsymptoticObject π Y) : AsymptoticObject π X :=
  ⟨M.rank, fun i k ↦ j (M.label i k)⟩

variable {j} (hj : Isometry j) (hjeq : ∀ (h : H) (y : Y), j (h • y) = h • j y)
include hjeq

omit [∀ i, Fintype (G i)] [PseudoEMetricSpace X] [PseudoEMetricSpace Y] in
theorem fullLabel_push (M : AsymptoticObject π Y) (i : ℕ) (b : Fin ((M.push j).rank i) × G i) :
    (M.push j).fullLabel i b = j (M.fullLabel i b) := by
  simp only [fullLabel, push, hjeq]

include hj in
omit [∀ i, Fintype (G i)] in
theorem propSeq_push {M N : AsymptoticObject π Y} (f : Family M N) :
    propSeq (M.push j) (N.push j) f = propSeq M N f := by
  funext i
  simp only [propSeq, prop, fullLabel_push hjeq, hj.edist_eq]
  rfl

/-- Uniformly continuous equivariant push-forward preserves (2.1). -/
theorem tendsto_propSeq_push (hj : UniformContinuous j) {M N : AsymptoticObject π Y}
    (f : M ⟶ N) : Tendsto (propSeq (M.push j) (N.push j) f.1) atTop (𝓝 0) := by
  refine ENNReal.tendsto_nhds_zero.mpr fun ε hε ↦ ?_
  obtain ⟨δ, hδ, hjδ⟩ := EMetric.uniformContinuous_iff.mp hj ε hε
  filter_upwards [(tendsto_order.1 (tendsto_propSeq f)).2 δ hδ] with i hi
  refine prop_le_iff.mpr fun c a hca ↦ ?_
  rw [fullLabel_push hjeq, fullLabel_push hjeq]
  exact (hjδ ((edist_le_prop hca).trans_lt hi)).le

/-- Push-forward of controlled families along a uniformly continuous equivariant map; the
matrices are unchanged. -/
def pushFunctor (hj : UniformContinuous j) : AsymptoticObject π Y ⥤ AsymptoticObject π X where
  obj M := M.push j
  map {M N} f := show M.push j ⟶ N.push j from
    ⟨f.1, (⟨equivariant f, tendsto_propSeq_push hjeq hj f⟩ :
      IsControlled (M.push j) (N.push j) f.1)⟩

omit [∀ i, Fintype (G i)] [PseudoEMetricSpace Y] in
theorem isSupported_push (M : AsymptoticObject π Y) : (M.push j).IsSupported (Set.range j) :=
  tendsto_zero_of_forall_eq_zero fun i ↦ le_antisymm (iSup_le fun b ↦ by
    rw [fullLabel_push hjeq]
    exact (infEDist_zero_of_mem (Set.mem_range_self _)).le) bot_le

end AsymptoticObject

open AsymptoticObject

namespace AsymptoticCategory

variable {j : Y → X} (hjeq : ∀ (h : H) (y : Y), j (h • y) = h • j y)

/-- Push-forward `𝒜_G(Y) → 𝒜_G(X)` along a uniformly continuous equivariant map. -/
def pushTail (hj : UniformContinuous j) : AsymptoticCategory π Y ⥤ AsymptoticCategory π X :=
  CategoryTheory.Quotient.lift _ (pushFunctor hjeq hj ⋙ functor) fun _ _ _ _ h ↦
    (functor_map_eq_iff _ _).mpr h

/-- Push-forward preserves duality. -/
theorem pushTail_transpose (hj : UniformContinuous j) {A B : AsymptoticCategory π Y}
    (φ : A ⟶ B) : (pushTail hjeq hj).map (transpose φ) = transpose ((pushTail hjeq hj).map φ) := by
  obtain ⟨f, rfl⟩ := exists_rep φ
  rfl

variable (hj : Isometry j) {T : Set X} (hT : Set.range j = T)

/-- Push-forward into the support category `𝒜_T(X)`, `T = j(Y)`. -/
def relabelFunctor : AsymptoticCategory π Y ⥤ SupportCategory π T :=
  ObjectProperty.lift _ (pushTail hjeq hj.uniformContinuous) fun A ↦ hT ▸ isSupported_push hjeq A.as

/-- **Lemma 2.4 (relabeling onto a support).** For an isometric equivariant embedding of a
compact nonempty `H`-space, `𝒜_G(Y) → 𝒜_{j(Y)}(X)` is an equivalence. -/
theorem relabelFunctor_isEquivalence [IsIsometricSMul H X] [CompactSpace Y] [Nonempty Y] :
    (relabelFunctor (π := π) hjeq hj hT).IsEquivalence := by
  subst hT
  exact { faithful := ⟨fun {A B} φ ψ h ↦ by
    obtain ⟨f, rfl⟩ := exists_rep φ
    obtain ⟨g, rfl⟩ := exists_rep ψ
    have h' := congrArg InducedCategory.Hom.hom h
    change functor.map ((pushFunctor hjeq hj.uniformContinuous).map f) =
      functor.map ((pushFunctor hjeq hj.uniformContinuous).map g) at h'
    rw [functor_map_eq_iff] at h' ⊢
    exact h'⟩
          full := ⟨fun {A B} φ ↦ by
    obtain ⟨f, hf⟩ := exists_rep φ.hom
    refine ⟨functor.map ⟨f.1, ⟨equivariant f, ?_⟩⟩, ?_⟩
    · exact (congrArg (fun s => Tendsto s atTop (𝓝 0))
        (propSeq_push hj hjeq (M := A.as) (N := B.as) f.1)).mp (tendsto_propSeq f)
    · ext1
      exact hf⟩
          essSurj := ⟨fun O ↦ by
    set N := O.obj.as
    have hK : IsCompact (Set.range j) := isCompact_range hj.continuous
    choose z hz hzeq using fun x : X ↦ hK.exists_infEDist_eq_edist (Set.range_nonempty j) x
    choose y hy using hz
    let M : AsymptoticObject π Y := ⟨N.rank, fun i k ↦ y (N.label i k)⟩
    have hbound : ∀ i (b : Fin (N.rank i) × G i),
        edist (N.fullLabel i b) ((M.push j).fullLabel i b) ≤ N.supportDist (Set.range j) i := by
      intro i b
      have : (M.push j).fullLabel i b = π i b.2 • j (y (N.label i b.1)) := rfl
      rw [this, fullLabel, edist_smul_left, hy, ← hzeq, ← fullLabel_one N i b.1]
      exact infEDist_le_supportDist i _
    let u : M.push j ⟶ N := ⟨fun i ↦ (1 : Matrix (Fin (N.rank i) × G i) (Fin (N.rank i) × G i) ℚ),
      ⟨fun _ ↦ IsEquivariant.one, tendsto_zero_of_le O.property fun i ↦
        prop_one_le _ _ fun b ↦ hbound i b⟩⟩
    let w : N ⟶ M.push j := ⟨fun i ↦ (1 : Matrix (Fin (N.rank i) × G i) (Fin (N.rank i) × G i) ℚ),
      ⟨fun _ ↦ IsEquivariant.one, tendsto_zero_of_le O.property fun i ↦
        prop_one_le _ _ fun b ↦ (edist_comm _ _).trans_le (hbound i b)⟩⟩
    refine ⟨functor.obj M, ⟨ObjectProperty.isoMk _ (functor.mapIso
      { hom := u, inv := w, hom_inv_id := ?_, inv_hom_id := ?_ })⟩⟩ <;>
      exact hom_ext fun i ↦ Matrix.one_mul 1⟩ }

/-- **Lemma 2.4** for a closed invariant nonempty `S ⊆ X` (compact `X`): the inclusion
induces an equivalence `𝒜_G(S) ≌ 𝒜_S(X)`. -/
theorem relabelFunctor_subtype_isEquivalence [IsIsometricSMul H X] [CompactSpace X]
    (S : SubMulAction H X) (hS : IsClosed (S : Set X)) [Nonempty S] :
    (relabelFunctor (π := π) (j := ((↑) : S → X)) (fun h y ↦ SubMulAction.val_smul h y)
      (fun _ _ ↦ rfl) Subtype.range_coe).IsEquivalence := by
  have : CompactSpace S := isCompact_iff_compactSpace.mp hS.isCompact
  exact relabelFunctor_isEquivalence _ _ _

end AsymptoticCategory

end HSFormal

end
end

end _Consolidated_002

-- Source: HSFormal.FixedData
section _Consolidated_003

@[expose] public section

/-!
# Section 7: the fixed geometric data from a hypothetical effective action

`HSFormal.FixedData` packages the fixed data of Section 7 of `fullHS_final.md` (L456–539) in the
paper's choice order `(x₀, chart, H) ≺ (ρ₊, ρ, f, Z⁺, T, ρ̃, r, R, t, u) ≺ K_i`:

* the fields are the free choices, with their defining properties;
* `Ω`, `F₀`, `Z⁺`, `f`, `fhat`, `Z₀`, `Z` are derived definitions, given by the paper's formulas;
* the properties (7.1)–(7.9) are theorems below;
* `HSFormal.exists_fixedData`: the data exist for every effective jointly continuous
  `ℤ_[p]`-action on a connected manifold without boundary, given Montgomery's theorem
  `HSFormal.PointwisePeriodicIsPeriodic`.

Degree one (L500) is proved in its homotopy form: the compactified map `fhat` is homotopic rel `∞`
to the identity of `Sⁿ = OnePoint ℝⁿ`, through the homotopy (7.6) and the scaling homotopy of the
pinch. The only further consequence drawn here, `Z⁺ ≠ ∅`, uses the non-contractibility of spheres,
isolated as the explicit hypothesis `HSFormal.SphereSelfMapSurjective`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Set Filter Metric MeasureTheory OnePoint Topology
open scoped unitInterval

namespace HSFormal

/-- The fixed data of Section 7 for an action of `ℤ_[p]` on `M` with charts in `ℝⁿ`. -/
structure FixedData (p : ℕ) [Fact p.Prime] (n : ℕ) (M : Type*) [TopologicalSpace M]
    [AddAction ℤ_[p] M] extends ChartData p n M where
  /-- `ρ₊ < 1/4` such that `B̄(0,ρ₊)` misses `Fix(H)` (L483). -/
  ρplus : ℝ
  ρplus_pos : 0 < ρplus
  ρplus_lt : ρplus < 1 / 4
  notMem_fixH : ∀ x ∈ φ.source, ‖φ x‖ ≤ ρplus → x ∉ toChartData.fixH
  /-- The pinch radius `0 < ρ < ρ₊` (L492). -/
  ρ : ℝ
  ρ_pos : 0 < ρ
  ρ_lt : ρ < ρplus
  /-- The equivariant map `ρ̃ : Z⁺ → T = S^{2m-1} ⊆ ℂ^m` of (7.7), continuous with values in `T`
  on an open neighbourhood of `Z⁺`. -/
  m : ℕ
  ρtilde : M → EuclideanSpace ℂ (Fin m)
  ρtilde_spec : ∃ U, IsOpen U ∧ toChartData.carrier ρplus ⊆ U ∧ ContinuousOn ρtilde U ∧
    ∀ x ∈ U, ‖ρtilde x‖ = 1
  ρtilde_vadd : ∀ h ∈ padicPowerSubgroup p j, ∀ x,
    ρtilde (h +ᵥ x) = (padicChar p j h : ℂ) • ρtilde x
  /-- The radii `0 < r < R < t < u < d(y, ∞)` of (7.8), for the round metric, `y = s_ρ(0)`. -/
  r : ℝ
  R : ℝ
  t : ℝ
  u : ℝ
  r_pos : 0 < r
  r_lt_R : r < R
  R_lt_t : R < t
  t_lt_u : t < u
  u_lt : u < roundDist (pinch ρ (0 : EuclideanSpace ℝ (Fin n))) ∞

namespace FixedData

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]
  (d : FixedData p n M)

/-- The carrier `Z⁺ = F₀⁻¹ B̄(0,ρ₊)` (7.4). -/
abbrev Zplus : Set M := d.carrier d.ρplus

/-- `T = S^{2m-1} ⊆ ℂ^m`, with `C_p` acting by the scalars `χ(h)` (L517). -/
abbrev T : Set (EuclideanSpace ℂ (Fin d.m)) := sphere 0 1

/-- `y = s_ρ(0)` (L519). -/
abbrev y : OnePoint (EuclideanSpace ℝ (Fin n)) := pinch d.ρ 0

/-- `Z₀ = {z : d(y,z) ≥ R}` (7.8). -/
def Z₀ : Set (OnePoint (EuclideanSpace ℝ (Fin n))) := {z | d.R ≤ roundDist d.y z}

/-- The fixed exterior `Z = T × Z₀` (7.8). -/
def Z : Set (EuclideanSpace ℂ (Fin d.m) × OnePoint (EuclideanSpace ℝ (Fin n))) := d.T ×ˢ d.Z₀

open scoped Classical in
/-- The invariant map `f = s_ρ ∘ F₀` on `Ω`, `f = ∞` elsewhere (7.5). -/
def f (x : M) : OnePoint (EuclideanSpace ℝ (Fin n)) :=
  if x ∈ d.Ω then pinch d.ρ (d.F₀ x) else ∞

theorem ρ_add_two_D_lt : d.ρ + 2 * d.D < 1 / 2 := by
  linarith [d.ρ_lt, d.ρplus_lt, d.D_lt]

/-- The cutoff annulus `|x| ≥ 1/2 - 2D` stays outside the nonconstant locus (L538, L617). -/
theorem ρ_add_two_D_lt_half_sub : d.ρ + 2 * d.D < 1 / 2 - 2 * d.D := by
  linarith [d.ρ_lt, d.ρplus_lt, d.D_lt]

theorem roundDist_y_infty : roundDist d.y ∞ = 2 := by
  rw [y, pinch_zero d.ρ_pos, roundDist_zero_infty]

theorem f_ne_infty_iff {x : M} : d.f x ≠ ∞ ↔ x ∈ d.Ω ∧ ‖d.F₀ x‖ < d.ρ := by
  by_cases hx : x ∈ d.Ω <;> simp [f, hx, pinch_eq_infty_iff]

/-- `f` is `H`-invariant. -/
theorem f_vadd {h : ℤ_[p]} (hh : h ∈ d.H) (x : M) : d.f (h +ᵥ x) = d.f x := by
  by_cases hx : x ∈ d.Ω
  · simp only [f, (d.vadd_mem_Ω_iff hh).2 hx, ↓reduceIte, d.F₀_vadd hh, hx]
  · have hx' : h +ᵥ x ∉ d.Ω := fun h' => hx ((d.vadd_mem_Ω_iff hh).1 h')
    simp only [f, hx', ↓reduceIte, hx]

theorem mem_Zplus_of_F₀_eq_zero {x : M} (hx : x ∈ d.Ω) (h0 : d.F₀ x = 0) : x ∈ d.Zplus :=
  ⟨hx, by simp [h0, d.ρplus_pos.le]⟩

theorem notMem_fixH_of_mem_Zplus {x : M} (hx : x ∈ d.Zplus) : x ∉ d.fixH :=
  d.notMem_fixH_of_mem_carrier d.notMem_fixH hx

theorem continuousOn_ρtilde : ContinuousOn d.ρtilde d.Zplus := by
  obtain ⟨U, -, hZU, hcont, -⟩ := d.ρtilde_spec
  exact hcont.mono hZU

theorem ρtilde_mem_T {x : M} (hx : x ∈ d.Zplus) : d.ρtilde x ∈ d.T := by
  obtain ⟨U, -, hZU, -, hnorm⟩ := d.ρtilde_spec
  exact mem_sphere_zero_iff_norm.2 (hnorm x (hZU hx))

/-- `C_p` acts freely on `T` (L517). -/
theorem mem_H'_of_smul_eq {h : ℤ_[p]} {v : EuclideanSpace ℂ (Fin d.m)} (hv : v ∈ d.T)
    (heq : (padicChar p d.j h : ℂ) • v = v) : h ∈ d.H' :=
  mem_of_padicChar_smul_eq (ne_zero_of_mem_unit_sphere ⟨v, hv⟩) heq

/-- `K_i = H_{ℓ_i} ⊆ H'` once `ℓ_i > j` (7.9). -/
theorem tail_le_H' {l : ℕ} (hl : d.j + 1 ≤ l) : padicPowerSubgroup p l ≤ d.H' :=
  (padicPowerSubgroup_le_iff l (d.j + 1)).2 hl

/-- The homotopy `s_ρ((1-t) F₀ + t x)` of (7.6), in chart coordinates. -/
def chartHomotopyFun (q : I × EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n)) :=
  if ‖q.2‖ < 2 then
    pinch d.ρ ((1 - (q.1 : ℝ)) • d.F₀ (d.φ.symm q.2) + (q.1 : ℝ) • q.2)
  else ∞

section Action

variable [ContinuousVAdd ℤ_[p] M]

/-- The nonconstant locus of `f` lies in `φ⁻¹ B(0, ρ + 2D)` (L500). -/
theorem mem_of_f_ne_infty {x : M} (hx : d.f x ≠ ∞) :
    x ∈ d.φ.source ∧ ‖d.φ x‖ < d.ρ + 2 * d.D := by
  obtain ⟨hΩ, hF⟩ := d.f_ne_infty_iff.1 hx
  refine ⟨d.Ω_subset_source hΩ, ?_⟩
  have h := d.norm_F₀_sub_le hΩ
  calc ‖d.φ x‖ = ‖d.F₀ x - (d.F₀ x - d.φ x)‖ := by rw [sub_sub_cancel]
    _ ≤ ‖d.F₀ x‖ + ‖d.F₀ x - d.φ x‖ := norm_sub_le _ _
    _ < d.ρ + 2 * d.D := by linarith

theorem norm_F₀_symm_sub_le {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ < 2) :
    ‖d.F₀ (d.φ.symm v) - v‖ ≤ 2 * d.D := by
  have h := d.norm_F₀_sub_le (d.symm_mem_Ω hv)
  rwa [d.φ.right_inv (d.mem_target_of_norm_lt hv.le (by norm_num))] at h

/-- (7.6) is `∞` outside the fixed compact set `B̄(0, ρ + 2D)`, uniformly in `t` (L507). -/
theorem chartHomotopyFun_eq_infty {q : I × EuclideanSpace ℝ (Fin n)}
    (hq : d.ρ + 2 * d.D < ‖q.2‖) : d.chartHomotopyFun q = ∞ := by
  obtain ⟨t, v⟩ := q
  simp only at hq
  unfold chartHomotopyFun
  split_ifs with h2
  · apply pinch_of_le
    set F := d.F₀ (d.φ.symm v)
    have hFv := d.norm_F₀_symm_sub_le h2
    have ht0 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.2 t.2.2
    have hw : v = ((1 - (t : ℝ)) • F + (t : ℝ) • v) - (1 - (t : ℝ)) • (F - v) := by
      simp only [smul_sub, sub_smul, one_smul]
      abel
    have h := norm_sub_le ((1 - (t : ℝ)) • F + (t : ℝ) • v) ((1 - (t : ℝ)) • (F - v))
    rw [← hw, norm_smul, Real.norm_of_nonneg ht0] at h
    nlinarith [mul_nonneg t.2.1 (norm_nonneg (F - v))]
  · rfl

/-- Stabilizers on `Z⁺` lie in `H' = H_{j+1}`, so `C_p = H/H'` acts freely on `Z⁺/H'` (L509). -/
theorem stabilizer_le_H' [T2Space M] {x : M} (hx : x ∈ d.Zplus) :
    AddAction.stabilizer ℤ_[p] x ≤ d.H' :=
  padicStabilizer_le_nextPower_of_not_fixed d.j x (d.notMem_fixH_of_mem_Zplus hx)

/-- (7.9): for depths `ℓ_i → ∞`, the displacement of `K_i = H_{ℓ_i}` on the fixed compact chart
saturation `Q = H · φ⁻¹ B̄(0,2) ⊇ Ω` tends to zero uniformly, and `K_i` keeps `Q` in the chart. -/
theorem eventually_displacement_lt {ℓ : ℕ → ℕ} (hℓ : Tendsto ℓ atTop atTop) {ε : ℝ}
    (hε : 0 < ε) :
    ∀ᶠ i in atTop, ∀ k ∈ padicPowerSubgroup p (ℓ i), ∀ x ∈ d.Q,
      k +ᵥ x ∈ d.φ.source ∧ ‖d.φ (k +ᵥ x) - d.φ x‖ < ε := by
  obtain ⟨V, hV, hVQ⟩ :=
    exists_nhds_chart_displacement (p := p) d.φ d.isCompact_Q d.Q_subset_source hε
  exact (hℓ.eventually (padic_power_subgroups_shrink p V hV)).mono fun i hi k hk x hx =>
    hVQ k (hi hk) x hx

section Homotopy

/-! ### Degree one: the homotopy (7.6) on the compactified chart -/

variable [LocallyCompactSpace M] [FirstCountableTopology M]

theorem continuous_chartHomotopyFun : Continuous d.chartHomotopyFun := by
  set A : Set (I × EuclideanSpace ℝ (Fin n)) := {q | ‖q.2‖ < 2}
  have hA : IsOpen A := isOpen_lt (continuous_norm.comp continuous_snd) continuous_const
  have hF : ContinuousOn (fun q : I × EuclideanSpace ℝ (Fin n) => d.F₀ (d.φ.symm q.2)) A :=
    d.continuousOn_F₀.comp (d.φ.continuousOn_symm.comp continuous_snd.continuousOn
      fun q hq => d.mem_target_of_norm_lt (le_of_lt hq) (by norm_num))
      fun q hq => d.symm_mem_Ω hq
  have hw : ContinuousOn (fun q : I × EuclideanSpace ℝ (Fin n) =>
      (1 - (q.1 : ℝ)) • d.F₀ (d.φ.symm q.2) + (q.1 : ℝ) • q.2) A :=
    ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).continuousOn.smul
      hF).add ((continuous_subtypeVal.comp continuous_fst).smul continuous_snd).continuousOn
  have hlt := d.ρ_add_two_D_lt
  refine continuous_iff_continuousAt.2 fun q => ?_
  by_cases hq : ‖q.2‖ < 2
  · have hev : (fun q' : I × EuclideanSpace ℝ (Fin n) =>
        pinch d.ρ ((1 - (q'.1 : ℝ)) • d.F₀ (d.φ.symm q'.2) + (q'.1 : ℝ) • q'.2)) =ᶠ[𝓝 q]
        d.chartHomotopyFun := by
      filter_upwards [hA.mem_nhds hq] with q' hq'
      simp only [chartHomotopyFun, ite_eq_left (show ‖q'.2‖ < 2 from hq')]
    exact ((continuous_pinch d.ρ_pos).continuousAt.comp
      (hw.continuousAt (hA.mem_nhds hq))).congr hev
  · have hq' : d.ρ + 2 * d.D < ‖q.2‖ := by push Not at hq; linarith
    have hev : (fun _ => ∞) =ᶠ[𝓝 q] d.chartHomotopyFun := by
      filter_upwards [(isOpen_lt continuous_const (continuous_norm.comp continuous_snd)).mem_nhds
        hq'] with q' hq'
      exact (d.chartHomotopyFun_eq_infty hq').symm
    exact continuousAt_const.congr hev

/-- The homotopy (7.6) on the compactified chart `I × Sⁿ → Sⁿ`. -/
def chartHomotopy : C(I × OnePoint (EuclideanSpace ℝ (Fin n)), OnePoint (EuclideanSpace ℝ (Fin n)))
    where
  toFun q := q.2.elim ∞ fun v => d.chartHomotopyFun (q.1, v)
  continuous_toFun := continuous_elim_prod d.continuous_chartHomotopyFun fun s hs =>
    ⟨closedBall 0 (d.ρ + 2 * d.D), isClosed_closedBall, isCompact_closedBall _ _, fun t v hv => by
      rw [d.chartHomotopyFun_eq_infty (by simpa using hv)]
      exact mem_of_mem_nhds hs⟩

/-- `f` on the artificial sphere obtained by compactifying coordinate space (L500). -/
def fhat : C(OnePoint (EuclideanSpace ℝ (Fin n)), OnePoint (EuclideanSpace ℝ (Fin n))) :=
  d.chartHomotopy.comp ⟨fun z => (0, z), by fun_prop⟩

@[simp]
theorem fhat_infty : d.fhat ∞ = ∞ := rfl

theorem fhat_coe (v : EuclideanSpace ℝ (Fin n)) :
    d.fhat v = if ‖v‖ < 2 then pinch d.ρ (d.F₀ (d.φ.symm v)) else ∞ := by
  simp only [fhat, chartHomotopy, chartHomotopyFun, ContinuousMap.comp_apply, ContinuousMap.coe_mk,
      Icc.coe_zero, sub_zero, one_smul, zero_smul, add_zero, elim_some]

/-- `fhat` is `f` read in the chart, and `∞` off the chart. -/
theorem fhat_coe_of_mem_target {v : EuclideanSpace ℝ (Fin n)} (hv : v ∈ d.φ.target) :
    d.fhat v = d.f (d.φ.symm v) := by
  rw [fhat_coe]
  split_ifs with h2
  · simp only [f, d.symm_mem_Ω h2, ↓reduceIte]
  · by_contra hne
    have h := (d.mem_of_f_ne_infty (Ne.symm hne)).2
    rw [d.φ.right_inv hv] at h
    linarith [d.ρ_add_two_D_lt]

/-- (7.6): a homotopy rel `∞` from `fhat` to the chart pinch, constant `∞` outside the fixed
compact set `B̄(0, ρ + 2D)`. -/
def homotopy76 : d.fhat.HomotopyRel (pinchMap d.ρ_pos) {∞} where
  toContinuousMap := d.chartHomotopy
  map_zero_left _ := rfl
  map_one_left z := by
    induction z using OnePoint.rec with
    | infty => rfl
    | coe v =>
      change d.chartHomotopyFun (1, v) = pinch d.ρ v
      unfold chartHomotopyFun
      split_ifs with h2
      · simp only [Icc.coe_one, sub_self, zero_smul, one_smul, zero_add]
      · have h2' : 2 ≤ ‖v‖ := not_lt.1 h2
        exact (pinch_of_le (by linarith [d.ρ_add_two_D_lt, d.D_nonneg])).symm
  prop' t z hz := by
    rw [mem_singleton_iff] at hz
    subst hz
    rfl

/-- **Degree one** (L500): `fhat` is homotopic rel `∞` to the identity of `Sⁿ`. -/
theorem fhat_homotopicRel_id : d.fhat.HomotopicRel (ContinuousMap.id _) {∞} :=
  ⟨d.homotopy76.trans (pinchHomotopy d.ρ_pos (by linarith [d.ρ_lt, d.ρplus_lt])).symm⟩

/-- A degree-one consequence: `F₀` vanishes somewhere on `Ω`. -/
theorem exists_F₀_eq_zero (hB : SphereSelfMapSurjective) : ∃ x ∈ d.Ω, d.F₀ x = 0 := by
  obtain ⟨z, hz⟩ := hB n d.fhat d.fhat_homotopicRel_id.homotopic
    ((0 : EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n)))
  have hz' : z ≠ ∞ := by
    rintro rfl
    exact infty_ne_coe _ hz
  obtain ⟨v, rfl⟩ := OnePoint.ne_infty_iff_exists.1 hz'
  rw [fhat_coe] at hz
  split_ifs at hz with h2
  · have hne : pinch d.ρ (d.F₀ (d.φ.symm v)) ≠ ∞ := by rw [hz]; exact coe_ne_infty _
    have hlt : ‖d.F₀ (d.φ.symm v)‖ < d.ρ := not_le.1 fun h => hne (pinch_of_le h)
    rw [pinch_of_lt hlt, OnePoint.coe_eq_coe, smul_eq_zero] at hz
    refine ⟨d.φ.symm v, d.symm_mem_Ω h2, hz.resolve_left ?_⟩
    exact inv_ne_zero (sub_pos.2 hlt).ne'
  · exact absurd hz (infty_ne_coe _)

/-- `Z⁺ ≠ ∅`, by degree one and the non-contractibility of spheres. -/
theorem Zplus_nonempty (hB : SphereSelfMapSurjective) : d.Zplus.Nonempty := by
  obtain ⟨x, hx, h0⟩ := d.exists_F₀_eq_zero hB
  exact ⟨x, d.mem_Zplus_of_F₀_eq_zero hx h0⟩

/-! ### Continuity of `f`, compactness of `Z⁺`, the labels (7.8) -/

variable [T2Space M]

theorem continuous_f : Continuous d.f := by
  set K := d.φ.source ∩ d.φ ⁻¹' closedBall 0 (d.ρ + 2 * d.D)
  have hlt := d.ρ_add_two_D_lt
  have hK : IsCompact K := d.isCompact_chartBall (by linarith)
  refine continuous_iff_continuousAt.2 fun x => ?_
  by_cases hx : x ∈ d.Ω
  · have hev : (fun y => pinch d.ρ (d.F₀ y)) =ᶠ[𝓝 x] d.f := by
      filter_upwards [d.isOpen_Ω.mem_nhds hx] with y hy
      simp only [f, hy, ↓reduceIte]
    exact ((continuous_pinch d.ρ_pos).continuousAt.comp
      (d.continuousOn_F₀.continuousAt (d.isOpen_Ω.mem_nhds hx))).congr hev
  · have hxK : x ∉ K := fun hxK => hx (d.mem_Ω_of_norm_lt hxK.1
      ((mem_closedBall_zero_iff.1 hxK.2).trans_lt (by linarith)))
    have hev : (fun _ => ∞) =ᶠ[𝓝 x] d.f := by
      filter_upwards [hK.isClosed.isOpen_compl.mem_nhds hxK] with y hy
      by_contra hne
      obtain ⟨hs, hφ⟩ := d.mem_of_f_ne_infty (Ne.symm hne)
      exact hy ⟨hs, mem_closedBall_zero_iff.2 hφ.le⟩
    exact continuousAt_const.congr hev

theorem isCompact_Zplus : IsCompact d.Zplus := d.isCompact_carrier d.ρplus_lt

/-- For every closed `C ⊆ Sⁿ` avoiding `∞`, `f⁻¹ C` is a compact subset of `int Z⁺`. -/
theorem preimage_subset_interior_Zplus {C : Set (OnePoint (EuclideanSpace ℝ (Fin n)))}
    (hC : IsClosed C) (hinf : ∞ ∉ C) :
    IsCompact (d.f ⁻¹' C) ∧ d.f ⁻¹' C ⊆ interior d.Zplus := by
  have hW : IsOpen (d.Ω ∩ d.F₀ ⁻¹' ball 0 d.ρplus) :=
    d.continuousOn_F₀.isOpen_inter_preimage d.isOpen_Ω isOpen_ball
  have hWZ : d.Ω ∩ d.F₀ ⁻¹' ball 0 d.ρplus ⊆ interior d.Zplus :=
    interior_maximal (inter_subset_inter_right _ (preimage_mono ball_subset_closedBall)) hW
  have hsub : d.f ⁻¹' C ⊆ interior d.Zplus := fun x hx => by
    obtain ⟨hΩ, hF⟩ := d.f_ne_infty_iff.1 fun h => hinf (h ▸ hx)
    exact hWZ ⟨hΩ, mem_ball_zero_iff.2 (hF.trans d.ρ_lt)⟩
  exact ⟨d.isCompact_Zplus.of_isClosed_subset (hC.preimage d.continuous_f)
    (hsub.trans interior_subset), hsub⟩

/-- (7.8): `f⁻¹ B̄(y,u)` is compact and lies inside `int Z⁺` (L527). -/
theorem label_preimage :
    IsCompact (d.f ⁻¹' {z | roundDist d.y z ≤ d.u}) ∧
      d.f ⁻¹' {z | roundDist d.y z ≤ d.u} ⊆ interior d.Zplus := by
  have hc : Continuous fun z : OnePoint (EuclideanSpace ℝ (Fin n)) => roundDist d.y z :=
    continuous_roundDist_left _
  have hu : d.u < 2 := d.u_lt.trans_eq d.roundDist_y_infty
  refine d.preimage_subset_interior_Zplus (isClosed_le hc continuous_const) fun h => ?_
  have h' : roundDist d.y ∞ ≤ d.u := h
  rw [d.roundDist_y_infty] at h'
  exact absurd (h'.trans_lt hu) (lt_irrefl 2)

end Homotopy

end Action

end FixedData

/-! ### Existence -/

section Existence

variable (hMon : PointwisePeriodicIsPeriodic) {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type}
  [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
  [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M]
  [AddAction ℤ_[p] M] [ContinuousVAdd ℤ_[p] M] [FaithfulVAdd ℤ_[p] M]
include hMon

/-- The data `(x₀, φ, H, D)` of (7.1) exist for an effective action (L458–466). -/
theorem exists_chartData : Nonempty (ChartData p n M) := by
  obtain ⟨x₀, hx₀⟩ := exists_stabilizer_eq_bot (p := p) hMon (n := n) (M := M)
  obtain ⟨φ, hx₀s, hφx₀, hball⟩ := exists_chart_ball (n := n) x₀
  have hsub : closedBall (0 : EuclideanSpace ℝ (Fin n)) 2 ⊆ φ.target := fun v hv =>
    hball (mem_ball_zero_iff.2 ((mem_closedBall_zero_iff.1 hv).trans_lt (by norm_num)))
  have hK : IsCompact (φ.source ∩ φ ⁻¹' closedBall 0 2) := by
    rw [← φ.symm_image_eq_source_inter_preimage hsub]
    exact (isCompact_closedBall 0 2).image_of_continuousOn (φ.continuousOn_symm.mono hsub)
  obtain ⟨V, hV, hVK⟩ := exists_nhds_chart_displacement (p := p) φ hK inter_subset_left
    (by norm_num : (0 : ℝ) < 1 / 128)
  obtain ⟨j, hj⟩ := (padic_power_subgroups_shrink p V hV).exists
  exact ⟨{
    x₀ := x₀
    stabilizer_x₀ := hx₀
    φ := φ
    x₀_mem_source := hx₀s
    φ_x₀ := hφx₀
    ball_subset_target := hball
    j := j
    D := 1 / 128
    D_nonneg := by norm_num
    D_lt := by norm_num
    vadd_mem_source := fun h hh x hx hx2 =>
      (hVK h (hj hh) x ⟨hx, mem_closedBall_zero_iff.2 hx2⟩).1
    displacement_le := fun h hh x hx hx2 =>
      (hVK h (hj hh) x ⟨hx, mem_closedBall_zero_iff.2 hx2⟩).2.le }⟩

/-- **Section 7**: an effective jointly continuous `ℤ_[p]`-action on a connected manifold without
boundary has the fixed data `HSFormal.FixedData`, given Montgomery's theorem. -/
theorem exists_fixedData : Nonempty (FixedData p n M) := by
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  obtain ⟨c⟩ := exists_chartData (p := p) (n := n) (M := M) hMon
  obtain ⟨ρplus, hρ0, hρ1, hfix⟩ := c.exists_ρplus
  obtain ⟨m, ρt, hU, hvadd⟩ := exists_equivariant_sphere_map c.j (c.isCompact_carrier hρ1)
    fun x hx => c.notMem_fixH_of_mem_carrier hfix hx
  have hd : roundDist (pinch (ρplus / 2) (0 : EuclideanSpace ℝ (Fin n))) ∞ = 2 := by
    rw [pinch_zero (by positivity), roundDist_zero_infty]
  exact ⟨{ c with
    ρplus := ρplus
    ρplus_pos := hρ0
    ρplus_lt := hρ1
    notMem_fixH := hfix
    ρ := ρplus / 2
    ρ_pos := by positivity
    ρ_lt := half_lt_self hρ0
    m := m
    ρtilde := ρt
    ρtilde_spec := hU
    ρtilde_vadd := hvadd
    r := 1 / 2
    R := 1
    t := 3 / 2
    u := 7 / 4
    r_pos := by norm_num
    r_lt_R := by norm_num
    R_lt_t := by norm_num
    t_lt_u := by norm_num
    u_lt := by rw [hd]; norm_num }⟩

end Existence

end HSFormal

end
end

end _Consolidated_003
