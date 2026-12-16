/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.LTheory.Part01
public import Mathlib.Algebra.Homology.HomotopyCofiber
public import Mathlib.CategoryTheory.Idempotents.Biproducts
public import Mathlib.GroupTheory.FreeAbelianGroup
public import Mathlib.GroupTheory.QuotientGroup.Defs

/-!
# `HSFormal.LTheory.Part02`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.LTheory.Model.CZFiltration
section _Consolidated_001

@[expose] public section

/-!
# Karoubi filtrations of `C_ℤ(A)` (lower L-theory model, module 3)

For a Karoubi filtration `F : U ⊂ A` ([CP95, 1.27], `KaroubiFiltration`), `F.cz` is the
Karoubi filtration `C_ℤ(U) ⊂ C_ℤ(A)`:

* `U' = CZ.indexwise F.U`: all entries lie in `U`;
* the splittings of `X` are the indexwise ones `CZ.diagSplitting σ` (`F.czSplittings X`), `σ v`
  a splitting of `X_v` in the family of `F` (diagonal, hence of propagation `0`); they are
  self-dual since those of `F` are;
* factorization: a bounded matrix all of whose entries lie in `I_U` factors through a single
  indexwise splitting (`exists_row`, `exists_col`): the window of a row/column is finite, so
  finitely many splittings of `X_w` are dominated by one (`exists_forall_of_directed`); the
  factorization `f = (f ≫ πE) ≫ ιE` keeps the propagation of `f`;
* the sum axiom holds for *every* bilimit bicone of `C_ℤ(A)`, as it follows formally from the
  other axioms in any preadditive category (`HSFormal.KaroubiFiltration.ofFactor`).

Hence `I_{U'}` is exactly the set of bounded matrices with entries in `I_U`
(`factorsThrough_cz_iff`), and there are strict `InvCat` isomorphisms
`F.czSubIso : F.cz.sub ≅ F.sub.cz` and `F.czQuotIso : F.cz.quot ≅ F.quot.cz` compatible with
inclusions and projections.  `FiltrationHom.cz` is functorial and compatible with both isos;
`F.czRestrictHom`/`F.czRestrictInv` identify `(F.cz).restrict (indexwise V)` with
`(F.restrict V).cz` (via the strict iso `CZ.subIso V`).  The iterates are `F.czIter k`,
`Φ.czIter k`, `F.czIterSubIso k`, `F.czIterQuotIso k` (built with `CZ.mapIso`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive

noncomputable section

/-! ### Generic facts on Karoubi filtrations -/

section Generic

variable {C : Type*} [Category C] [Preadditive C] {𝒰 : ObjectProperty C} {X : C}

omit [Preadditive C] in
lemma IdemLE.trans {e e' e'' : X ⟶ X} (h : IdemLE e e') (h' : IdemLE e' e'') : IdemLE e e'' :=
  ⟨by rw [← h.1, assoc, h'.1], by rw [← h.2, ← assoc, h'.2]⟩

/-- A condition on splittings stable under enlarging the splitting. -/
def UpClosed (P : Splitting X → Prop) : Prop :=
  ∀ σ ρ : Splitting X, P σ → IdemLE σ.idem ρ.idem → P ρ

lemma upClosed_absorbR {V : C} (f : V ⟶ X) : UpClosed fun σ : Splitting X ↦ f ≫ σ.idem = f :=
  fun σ ρ (h : f ≫ σ.idem = f) hle ↦ show f ≫ ρ.idem = f by rw [← h, assoc, hle.1]

lemma upClosed_absorbL {V : C} (g : X ⟶ V) : UpClosed fun σ : Splitting X ↦ σ.idem ≫ g = g :=
  fun σ ρ (h : σ.idem ≫ g = g) hle ↦ show ρ.idem ≫ g = g by rw [← h, ← assoc, hle.2]

/-- A map factoring through `ιE` is absorbed by the idempotent. -/
lemma absorbR_of_eq {V : C} {f : V ⟶ X} {σ : Splitting X} {g : V ⟶ σ.E} (h : f = g ≫ σ.ιE) :
    f ≫ σ.idem = f := by
  rw [h, Splitting.idem, assoc, ← assoc σ.ιE, σ.ιE_πE, id_comp]

/-- A map factoring through `πE` is absorbed by the idempotent. -/
lemma absorbL_of_eq {V : C} {f : X ⟶ V} {σ : Splitting X} {g : σ.E ⟶ V} (h : f = σ.πE ≫ g) :
    σ.idem ≫ f = f := by
  rw [h, Splitting.idem, assoc, ← assoc σ.ιE, σ.ιE_πE, id_comp]

section Directed

variable {S : Set (Splitting X)}
  (hd : ∀ σ ∈ S, ∀ τ ∈ S, ∃ ρ ∈ S, IdemLE σ.idem ρ.idem ∧ IdemLE τ.idem ρ.idem)
include hd

/-- Two up-closed conditions satisfiable in a directed family are simultaneously satisfiable. -/
lemma exists_and_of_directed {P Q : Splitting X → Prop} (hP : UpClosed P) (hQ : UpClosed Q)
    (h₁ : ∃ σ ∈ S, P σ) (h₂ : ∃ σ ∈ S, Q σ) : ∃ ρ ∈ S, P ρ ∧ Q ρ := by
  obtain ⟨σ, hσ, hPσ⟩ := h₁
  obtain ⟨τ, hτ, hQτ⟩ := h₂
  obtain ⟨ρ, hρ, h, h'⟩ := hd σ hσ τ hτ
  exact ⟨ρ, hρ, hP σ ρ hPσ h, hQ τ ρ hQτ h'⟩

/-- Finitely many up-closed conditions satisfiable in a nonempty directed family are
simultaneously satisfiable. -/
lemma exists_forall_of_directed (hne : S.Nonempty) {ι : Type*} (s : Finset ι)
    {P : ι → Splitting X → Prop} (hP : ∀ i, UpClosed (P i)) (h : ∀ i ∈ s, ∃ σ ∈ S, P i σ) :
    ∃ ρ ∈ S, ∀ i ∈ s, P i ρ := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨hne.some, hne.some_mem, by simp⟩
  | insert a s ha ih =>
    obtain ⟨ρ, hρ, hρ'⟩ := ih fun i hi ↦ h i (Finset.mem_insert_of_mem hi)
    obtain ⟨σ, hσ, h₁, h₂⟩ := exists_and_of_directed hd (P := fun ρ ↦ ∀ i ∈ s, P i ρ)
      (fun σ ρ h hle i hi ↦ hP i σ ρ (h i hi) hle) (hP a) ⟨ρ, hρ, hρ'⟩
      (h a (Finset.mem_insert_self a s))
    refine ⟨σ, hσ, fun i hi ↦ ?_⟩
    rcases Finset.mem_insert.mp hi with rfl | hi
    · exact h₂
    · exact h₁ i hi

end Directed

variable (𝒰) in
/-- [CP95, 1.27] from axioms (i)–(iii): the sum axiom (iv) is a formal consequence of the
factorization axioms and directedness, for every bilimit bicone. -/
def _root_.HSFormal.KaroubiFiltration.ofFactor (splittings : ∀ X : C, Set (Splitting X)) (mem : ∀ X, ∀ σ ∈ splittings X, 𝒰 σ.E)
    (nonempty : ∀ X, (splittings X).Nonempty)
    (directed : ∀ X, ∀ σ ∈ splittings X, ∀ τ ∈ splittings X,
      ∃ ρ ∈ splittings X, IdemLE σ.idem ρ.idem ∧ IdemLE τ.idem ρ.idem)
    (factor_to : ∀ {V X : C}, 𝒰 V → ∀ f : V ⟶ X,
      ∃ σ ∈ splittings X, ∃ g : V ⟶ σ.E, f = g ≫ σ.ιE)
    (factor_from : ∀ {X V : C}, 𝒰 V → ∀ f : X ⟶ V,
      ∃ σ ∈ splittings X, ∃ g : σ.E ⟶ V, f = σ.πE ≫ g) :
    HSFormal.KaroubiFiltration 𝒰 where
  splittings := splittings
  mem := mem
  nonempty := nonempty
  directed := directed
  factor_to := factor_to
  factor_from := factor_from
  sum := by
    intro X Y b hb
    have htot := IsBilimit.binary_total hb
    have absR : ∀ {V Z : C}, 𝒰 V → ∀ f : V ⟶ Z, ∃ σ ∈ splittings Z, f ≫ σ.idem = f :=
      fun hV f ↦ by
        obtain ⟨σ, hσ, g, hg⟩ := factor_to hV f
        exact ⟨σ, hσ, absorbR_of_eq hg⟩
    have absL : ∀ {V Z : C}, 𝒰 V → ∀ f : Z ⟶ V, ∃ σ ∈ splittings Z, σ.idem ≫ f = f :=
      fun hV f ↦ by
        obtain ⟨σ, hσ, g, hg⟩ := factor_from hV f
        exact ⟨σ, hσ, absorbL_of_eq hg⟩
    constructor
    · intro σ hσ
      have hE := mem _ σ hσ
      obtain ⟨α, hα, hα₁, hα₂⟩ := exists_and_of_directed (directed X)
        (upClosed_absorbR (σ.ιE ≫ b.fst)) (upClosed_absorbL (b.inl ≫ σ.πE))
        (absR hE _) (absL hE _)
      obtain ⟨β, hβ, hβ₁, hβ₂⟩ := exists_and_of_directed (directed Y)
        (upClosed_absorbR (σ.ιE ≫ b.snd)) (upClosed_absorbL (b.inr ≫ σ.πE))
        (absR hE _) (absL hE _)
      refine ⟨α, hα, β, hβ, ?_, ?_⟩
      · have e₁ : σ.idem ≫ b.fst ≫ α.idem ≫ b.inl = σ.idem ≫ b.fst ≫ b.inl := by
          simp only [Splitting.idem, assoc] at hα₁ ⊢
          rw [reassoc_of% hα₁]
        have e₂ : σ.idem ≫ b.snd ≫ β.idem ≫ b.inr = σ.idem ≫ b.snd ≫ b.inr := by
          simp only [Splitting.idem, assoc] at hβ₁ ⊢
          rw [reassoc_of% hβ₁]
        rw [comp_add, e₁, e₂, ← comp_add, htot, comp_id]
      · have e₁ : (b.fst ≫ α.idem ≫ b.inl) ≫ σ.idem = b.fst ≫ b.inl ≫ σ.idem := by
          simp only [Splitting.idem, assoc] at hα₂ ⊢
          rw [reassoc_of% hα₂]
        have e₂ : (b.snd ≫ β.idem ≫ b.inr) ≫ σ.idem = b.snd ≫ b.inr ≫ σ.idem := by
          simp only [Splitting.idem, assoc] at hβ₂ ⊢
          rw [reassoc_of% hβ₂]
        rw [add_comp, e₁, e₂, ← assoc, ← assoc, ← add_comp, htot, id_comp]
    · intro α hα β hβ
      obtain ⟨σ₁, hσ₁, h₁, h₂⟩ := exists_and_of_directed (directed b.pt)
        (upClosed_absorbR (α.ιE ≫ b.inl)) (upClosed_absorbR (β.ιE ≫ b.inr))
        (absR (mem _ α hα) _) (absR (mem _ β hβ) _)
      obtain ⟨σ₂, hσ₂, h₃, h₄⟩ := exists_and_of_directed (directed b.pt)
        (upClosed_absorbL (b.fst ≫ α.πE)) (upClosed_absorbL (b.snd ≫ β.πE))
        (absL (mem _ α hα) _) (absL (mem _ β hβ) _)
      obtain ⟨σ, hσ, H₁, H₂⟩ := exists_and_of_directed (directed b.pt)
        (P := fun σ ↦ (α.ιE ≫ b.inl) ≫ σ.idem = α.ιE ≫ b.inl ∧
          (β.ιE ≫ b.inr) ≫ σ.idem = β.ιE ≫ b.inr)
        (Q := fun σ ↦ σ.idem ≫ b.fst ≫ α.πE = b.fst ≫ α.πE ∧
          σ.idem ≫ b.snd ≫ β.πE = b.snd ≫ β.πE)
        (fun σ ρ h hle ↦ ⟨upClosed_absorbR _ σ ρ h.1 hle, upClosed_absorbR _ σ ρ h.2 hle⟩)
        (fun σ ρ h hle ↦ ⟨upClosed_absorbL _ σ ρ h.1 hle, upClosed_absorbL _ σ ρ h.2 hle⟩)
        ⟨σ₁, hσ₁, h₁, h₂⟩ ⟨σ₂, hσ₂, h₃, h₄⟩
      refine ⟨σ, hσ, ?_, ?_⟩
      · simp only [Splitting.idem, assoc, add_comp] at H₁ ⊢
        rw [H₁.1, H₁.2]
      · simp only [Splitting.idem, assoc, comp_add] at H₂ ⊢
        rw [reassoc_of% H₂.1, reassoc_of% H₂.2]

end Generic

/-! ### Indexwise subcategories of `C_ℤ(A)` -/

section Retract

variable {V : Type*} [Category V] [Preadditive V] (P : ObjectProperty V)

omit [Preadditive V] in
/-- An object whose identity factors through `P` is a retract of a `P`-object. -/
lemma prop_of_factorsThrough_id [P.IsStableUnderRetracts] {X : V} (h : FactorsThrough P (𝟙 X)) :
    P X := by
  obtain ⟨W, hW, u, u', h⟩ := h
  exact P.prop_of_retract ⟨u, u', h.symm⟩ hW

variable {P} in
lemma factorsThrough_sum [HasBinaryBiproducts V] [IsAdditiveSub P] {X Y : V} {ι : Type*}
    (s : Finset ι) (f : ι → (X ⟶ Y)) (h : ∀ i ∈ s, FactorsThrough P (f i)) :
    FactorsThrough P (∑ i ∈ s, f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using FactorsThrough.zero
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact (h a (Finset.mem_insert_self a s)).add (ih fun i hi ↦ h i (Finset.mem_insert_of_mem hi))

end Retract

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A)

/-- The subcategory of a Karoubi filtration is closed under retracts: a retract `X` of
`W ∈ U` is isomorphic to the summand `E_α` of `X` through which `W → X` factors. -/
instance isStableUnderRetracts : F.U.IsStableUnderRetracts where
  of_retract {X W} r hW := by
    obtain ⟨σ, hσ, g, hg⟩ := F.filt.factor_to hW r.r
    have h₁ : (r.i ≫ g) ≫ σ.ιE = 𝟙 X := by rw [assoc, ← hg, r.retract]
    have h₂ : σ.πE ≫ σ.ιE = 𝟙 X := by
      calc σ.πE ≫ σ.ιE = ((r.i ≫ g) ≫ σ.ιE) ≫ σ.πE ≫ σ.ιE := by rw [h₁, id_comp]
        _ = (r.i ≫ g) ≫ (σ.ιE ≫ σ.πE) ≫ σ.ιE := by simp only [assoc]
        _ = 𝟙 X := by rw [σ.ιE_πE, id_comp, h₁]
    exact F.U.prop_of_iso ⟨σ.ιE, σ.πE, σ.ιE_πE, h₂⟩ (F.filt.mem _ σ hσ)

end KaroubiFiltration

namespace CZ

variable {A : InvCat}

/-- The indexwise extension of a property of objects: all entries satisfy `P`. -/
def indexwise (P : ObjectProperty A) : ObjectProperty A.cz := fun X ↦ ∀ v, P (X.obj v)

lemma id_apply_self (X : A.cz) (v : ℤ) : (𝟙 X : X ⟶ X).1 v v = 𝟙 (X.obj v) :=
  diagMat_self (fun v ↦ 𝟙 (X.obj v)) v

lemma id_apply_ne (X : A.cz) {w v : ℤ} (h : v ≠ w) : (𝟙 X : X ⟶ X).1 w v = 0 :=
  diagMat_ne (fun v ↦ 𝟙 (X.obj v)) h

variable (P : ObjectProperty A) [IsAdditiveSub P]

/-- The entries of a composite through an object of `indexwise P` lie in `I_P`. -/
lemma factorsThrough_comp_apply {X Y Z : A.cz} (f : X ⟶ Y) (g : Y ⟶ Z) (hY : indexwise P Y)
    (u v : ℤ) : FactorsThrough P ((f ≫ g).1 u v) := by
  obtain ⟨b, hb⟩ := f.2
  rw [comp_apply_left f hb]
  exact factorsThrough_sum _ _ fun w _ ↦ FactorsThrough.of_mem (hY w) _ _

/-- The entries of a map in `I_{indexwise P}` lie in `I_P`. -/
lemma factorsThrough_apply {X Y : A.cz} {f : X ⟶ Y} (hf : FactorsThrough (indexwise P) f)
    (w v : ℤ) : FactorsThrough P (f.1 w v) := by
  obtain ⟨W, hW, u, u', rfl⟩ := hf
  exact factorsThrough_comp_apply P u u' hW w v

variable [P.IsStableUnderRetracts]

lemma indexwise_of_comp_eq_id {X Y : A.cz} (f : X ⟶ Y) (g : Y ⟶ X) (h : f ≫ g = 𝟙 X)
    (hY : indexwise P Y) : indexwise P X := fun v ↦ prop_of_factorsThrough_id P <| by
  have := factorsThrough_comp_apply P f g hY v v
  rwa [h, id_apply_self] at this

instance indexwise_isStableUnderRetracts : (indexwise P).IsStableUnderRetracts where
  of_retract r hY := indexwise_of_comp_eq_id P r.i r.r r.retract hY

instance indexwise_isAdditiveSub : IsAdditiveSub (indexwise P) where
  of_iso e h := indexwise_of_comp_eq_id P e.inv e.hom e.inv_hom_id h
  exists_zero := by
    obtain ⟨Z, hZ, hP⟩ := P.exists_prop_of_containsZero
    exact ⟨⟨fun _ ↦ Z⟩, isZero_of_forall fun _ ↦ hZ, fun _ ↦ hP⟩
  biprod_mem b hb hX hY v := prop_of_factorsThrough_id P <| by
    have := congrArg (fun φ ↦ φ.1 v v) (IsBilimit.binary_total hb)
    simp only [add_apply] at this
    rw [id_apply_self] at this
    rw [← this]
    exact (factorsThrough_comp_apply P _ _ hX v v).add (factorsThrough_comp_apply P _ _ hY v v)

/-! ### Indexwise splittings -/

/-- The indexwise (diagonal) splitting of `X : C_ℤ(A)` with components `σ v`. -/
@[simps]
def diagSplitting {X : A.cz} (σ : ∀ v, Splitting (X.obj v)) : Splitting X where
  E := ⟨fun v ↦ (σ v).E⟩
  U := ⟨fun v ↦ (σ v).U⟩
  ιE := diag fun v ↦ (σ v).ιE
  πE := diag fun v ↦ (σ v).πE
  ιU := diag fun v ↦ (σ v).ιU
  πU := diag fun v ↦ (σ v).πU
  ιE_πE := by rw [diag_comp_diag, ← diag_id]; exact diag_ext fun v ↦ (σ v).ιE_πE
  ιU_πU := by rw [diag_comp_diag, ← diag_id]; exact diag_ext fun v ↦ (σ v).ιU_πU
  ιE_πU := by rw [diag_comp_diag, ← diag_zero]; exact diag_ext fun v ↦ (σ v).ιE_πU
  ιU_πE := by rw [diag_comp_diag, ← diag_zero]; exact diag_ext fun v ↦ (σ v).ιU_πE
  total := by
    rw [diag_comp_diag, diag_comp_diag, ← diag_add, ← diag_id]
    exact diag_ext fun v ↦ (σ v).total

lemma diagSplitting_idem {X : A.cz} (σ : ∀ v, Splitting (X.obj v)) :
    (diagSplitting σ).idem = diag fun v ↦ (σ v).idem :=
  diag_comp_diag _ _

lemma idemLE_diag {X : A.cz} {d e : ∀ v, X.obj v ⟶ X.obj v} (h : ∀ v, IdemLE (d v) (e v)) :
    IdemLE (diag d) (diag e) :=
  ⟨by rw [diag_comp_diag]; exact diag_ext fun v ↦ (h v).1,
    by rw [diag_comp_diag]; exact diag_ext fun v ↦ (h v).2⟩

end CZ

namespace KaroubiFiltration

open CZ

variable {A B C : InvCat} (F : KaroubiFiltration A)

/-- **Rows.** A bounded matrix with entries in `I_U` is absorbed by one indexwise splitting of
its target: each row meets only a finite window. -/
lemma exists_row {X Y : A.cz} (f : X ⟶ Y) (h : ∀ w v, FactorsThrough F.U (f.1 w v)) :
    ∃ ρ : ∀ w, Splitting (Y.obj w), (∀ w, ρ w ∈ F.filt.splittings (Y.obj w)) ∧
      f ≫ (diagSplitting ρ).idem = f := by
  obtain ⟨b, hb⟩ := f.2
  have key : ∀ w, ∃ ρ ∈ F.filt.splittings (Y.obj w),
      ∀ v ∈ window w b, f.1 w v ≫ ρ.idem = f.1 w v := fun w ↦
    exists_forall_of_directed (F.filt.directed _) (F.filt.nonempty _) _
      (fun v ↦ upClosed_absorbR (f.1 w v)) fun v _ ↦ by
        obtain ⟨σ, hσ, g, hg⟩ := (F.factorsThrough_iff_target _).mp (h w v)
        exact ⟨σ, hσ, absorbR_of_eq hg⟩
  choose ρ hρ hρ' using key
  refine ⟨ρ, hρ, hom_ext fun w v ↦ ?_⟩
  rw [diagSplitting_idem, comp_diag_apply]
  by_cases hv : v ∈ window w b
  · exact hρ' w v hv
  · rw [hb.eq_zero_row hv, zero_comp]

/-- **Columns.** A bounded matrix with entries in `I_U` is absorbed by one indexwise splitting
of its source. -/
lemma exists_col {X Y : A.cz} (f : X ⟶ Y) (h : ∀ w v, FactorsThrough F.U (f.1 w v)) :
    ∃ ρ : ∀ v, Splitting (X.obj v), (∀ v, ρ v ∈ F.filt.splittings (X.obj v)) ∧
      (diagSplitting ρ).idem ≫ f = f := by
  obtain ⟨b, hb⟩ := f.2
  have key : ∀ v, ∃ ρ ∈ F.filt.splittings (X.obj v),
      ∀ w ∈ window v b, ρ.idem ≫ f.1 w v = f.1 w v := fun v ↦
    exists_forall_of_directed (F.filt.directed _) (F.filt.nonempty _) _
      (fun w ↦ upClosed_absorbL (f.1 w v)) fun w _ ↦ by
        obtain ⟨σ, hσ, g, hg⟩ := (F.factorsThrough_iff_source _).mp (h w v)
        exact ⟨σ, hσ, absorbL_of_eq hg⟩
  choose ρ hρ hρ' using key
  refine ⟨ρ, hρ, hom_ext fun w v ↦ ?_⟩
  rw [diagSplitting_idem, diag_comp_apply]
  by_cases hw : w ∈ window v b
  · exact hρ' v w hw
  · rw [hb.eq_zero_col hw, comp_zero]

/-- The indexwise splittings of `X : C_ℤ(A)`. -/
def czSplittings (X : A.cz) : Set (Splitting X) :=
  {τ | ∃ σ : ∀ v, Splitting (X.obj v), (∀ v, σ v ∈ F.filt.splittings (X.obj v)) ∧
    τ = diagSplitting σ}

lemma factorsThrough_apply_of_mem {X Y : A.cz} (hX : indexwise F.U X) (f : X ⟶ Y) (w v : ℤ) :
    FactorsThrough F.U (f.1 w v) := by
  simpa using FactorsThrough.of_mem (hX v) (𝟙 _) (f.1 w v)

lemma factorsThrough_apply_of_mem' {X Y : A.cz} (hY : indexwise F.U Y) (f : X ⟶ Y) (w v : ℤ) :
    FactorsThrough F.U (f.1 w v) := by
  simpa using FactorsThrough.of_mem (hY w) (f.1 w v) (𝟙 _)

/-- **[CP95, 1.27] for `C_ℤ`**: the Karoubi filtration `C_ℤ(U) ⊂ C_ℤ(A)` with indexwise
splittings. -/
def cz : KaroubiFiltration A.cz where
  U := indexwise F.U
  filt := HSFormal.KaroubiFiltration.ofFactor _ F.czSplittings
    (by
      rintro X _ ⟨σ, hσ, rfl⟩ v
      exact F.filt.mem _ _ (hσ v))
    (fun X ↦ ⟨_, fun v ↦ (F.filt.nonempty (X.obj v)).some,
      fun v ↦ (F.filt.nonempty (X.obj v)).some_mem, rfl⟩)
    (by
      rintro X _ ⟨σ, hσ, rfl⟩ _ ⟨τ, hτ, rfl⟩
      choose ρ hρ h₁ h₂ using fun v ↦ F.filt.directed _ _ (hσ v) _ (hτ v)
      refine ⟨_, ⟨ρ, hρ, rfl⟩, ?_, ?_⟩ <;> rw [diagSplitting_idem, diagSplitting_idem]
      exacts [idemLE_diag h₁, idemLE_diag h₂])
    (by
      intro V X hV f
      obtain ⟨ρ, hρ, hf⟩ := F.exists_row f (F.factorsThrough_apply_of_mem hV f)
      exact ⟨_, ⟨ρ, hρ, rfl⟩, f ≫ (diagSplitting ρ).πE, by rw [assoc]; exact hf.symm⟩)
    (by
      intro X V hV f
      obtain ⟨ρ, hρ, hf⟩ := F.exists_col f (F.factorsThrough_apply_of_mem' hV f)
      exact ⟨_, ⟨ρ, hρ, rfl⟩, (diagSplitting ρ).ιE ≫ f, by rw [← assoc]; exact hf.symm⟩)
  star_ιE := by
    rintro X _ ⟨σ, hσ, rfl⟩
    exact (star_diag _).trans (diag_ext fun v ↦ F.star_ιE _ _ (hσ v))
  star_ιU := by
    rintro X _ ⟨σ, hσ, rfl⟩
    exact (star_diag _).trans (diag_ext fun v ↦ F.star_ιU _ _ (hσ v))

@[simp] lemma cz_U : F.cz.U = indexwise F.U := rfl

instance cz_isAdditiveSub : IsAdditiveSub F.cz.U := F.cz.additive

instance cz_isStableUnderRetracts : F.cz.U.IsStableUnderRetracts :=
  inferInstanceAs (indexwise F.U).IsStableUnderRetracts

lemma cz_splittings (X : A.cz) : F.cz.filt.splittings X = F.czSplittings X := rfl

/-- **The ideal `I_{C_ℤ(U)}`** consists of the bounded matrices with entries in `I_U`. -/
theorem factorsThrough_cz_iff {X Y : A.cz} (f : X ⟶ Y) :
    FactorsThrough F.cz.U f ↔ ∀ w v, FactorsThrough F.U (f.1 w v) := by
  refine ⟨fun h ↦ factorsThrough_apply F.U h, fun h ↦ ?_⟩
  obtain ⟨ρ, hρ, hf⟩ := F.exists_row f h
  rw [← hf]
  exact FactorsThrough.of_mem (W := (diagSplitting ρ).E) (fun w ↦ F.filt.mem _ _ (hρ w)) _ _
    |>.comp_left f

end KaroubiFiltration

/-! ### The subcategory: `C_ℤ(A) ⊇ indexwise P` is `C_ℤ(P)` -/

namespace CZ

variable {A : InvCat} (P : ObjectProperty A) [IsAdditiveSub P] [P.IsStableUnderRetracts]

omit [P.IsStableUnderRetracts] in
/-- `C_ℤ` of the inclusion is faithful. -/
lemma map_subIncl_injective {X Y : (A.sub P).cz} {f g : X ⟶ Y}
    (h : (map (A.subIncl P)).F.map f = (map (A.subIncl P)).F.map g) : f = g :=
  hom_ext fun w v ↦ ObjectProperty.hom_ext _ (congrArg (fun φ ↦ φ.1 w v) h)

omit [P.IsStableUnderRetracts] in
/-- A `C_ℤ(A)`-matrix between `P`-families as a `C_ℤ(P)`-matrix. -/
@[simps obj]
def subToFunctor : (indexwise P).FullSubcategory ⥤ Obj (A.sub P) where
  obj X := ⟨fun v ↦ ⟨X.obj.obj v, X.2 v⟩⟩
  map f := ⟨fun w v ↦ ObjectProperty.homMk (f.hom.1 w v),
    f.hom.2.elim fun b hb ↦ ⟨b, fun w v h ↦ ObjectProperty.hom_ext _ (hb w v h)⟩⟩
  map_id X := map_subIncl_injective P (by rw [CategoryTheory.Functor.map_id]; rfl)
  map_comp f g := map_subIncl_injective P (by rw [CategoryTheory.Functor.map_comp]; rfl)

omit [P.IsStableUnderRetracts] in
@[simp] lemma subToFunctor_map_apply {X Y : (indexwise P).FullSubcategory} (f : X ⟶ Y)
    (w v : ℤ) : ((subToFunctor P).map f).1 w v = ObjectProperty.homMk (f.hom.1 w v) := rfl

/-- **`C_ℤ(P)` is the subcategory of `P`-families of `C_ℤ(A)`** (strict `InvCat` iso). -/
def subIso : A.cz.sub (indexwise P) ≅ (A.sub P).cz where
  hom :=
    { F := subToFunctor P
      additive := ⟨hom_ext fun _ _ ↦ ObjectProperty.hom_ext _ rfl⟩
      map_star _ := hom_ext fun _ _ ↦ ObjectProperty.hom_ext _ rfl }
  inv :=
    { F := (indexwise P).lift (map (A.subIncl P)).F fun Y v ↦ (Y.obj v).2
      additive := ⟨ObjectProperty.hom_ext _ (map (A.subIncl P)).F.map_add⟩
      map_star f := ObjectProperty.hom_ext _ ((map (A.subIncl P)).map_star f) }
  hom_inv_id := rfl
  inv_hom_id := rfl

lemma subIso_hom_F : (subIso P).hom.F = subToFunctor P := rfl

/-- The iso is compatible with the inclusions. -/
@[simp] lemma subIso_hom_comp_map_subIncl :
    (subIso P).hom ≫ map (A.subIncl P) = A.cz.subIncl (indexwise P) := rfl

@[simp] lemma subIso_inv_comp_subIncl :
    (subIso P).inv ≫ A.cz.subIncl (indexwise P) = map (A.subIncl P) := rfl

end CZ

/-! ### The quotient: `C_ℤ(A)/C_ℤ(U) = C_ℤ(A/U)` -/

namespace KaroubiFiltration

open CZ

variable {A B C : InvCat} (F : KaroubiFiltration A)

/-- **`F.cz.sub ≅ F.sub.cz`** (strict). -/
abbrev czSubIso : F.cz.sub ≅ F.sub.cz := CZ.subIso F.U

lemma czSubIso_hom_comp_map_incl : F.czSubIso.hom ≫ CZ.map F.incl = F.cz.incl := rfl

lemma czSubIso_inv_comp_incl : F.czSubIso.inv ≫ F.cz.incl = CZ.map F.incl := rfl

/-- The comparison functor `C_ℤ(A)/C_ℤ(U) → C_ℤ(A/U)` induced by `C_ℤ` of the projection. -/
def czQuotHom : F.cz.quot ⟶ F.quot.cz where
  F := CategoryTheory.Quotient.lift (factorRel F.cz.U) (CZ.map F.proj).F
    fun _ _ f g (h : FactorsThrough F.cz.U (f - g)) ↦ hom_ext fun w v ↦
      (F.proj_map_eq_iff _ _).mpr (by simpa using (F.factorsThrough_cz_iff _).mp h w v)
  additive := ⟨by
    rintro _ _ ⟨f⟩ ⟨g⟩
    exact (CZ.map F.proj).F.map_add⟩
  map_star := by
    rintro _ _ ⟨f⟩
    exact (CZ.map F.proj).map_star f

@[simp] lemma czQuotHom_map_mk {X Y : A.cz} (f : X ⟶ Y) :
    F.czQuotHom.F.map ((CategoryTheory.Quotient.functor (factorRel F.cz.U)).map f) =
      (CZ.map F.proj).F.map f := rfl

/-- **Faithfulness**: a bounded matrix whose entries vanish in `A/U` factors through
`C_ℤ(U)`. -/
lemma czQuotHom_map_injective {X Y : F.cz.quot} {f g : X ⟶ Y}
    (h : F.czQuotHom.F.map f = F.czQuotHom.F.map g) : f = g := by
  rcases f with ⟨f⟩
  rcases g with ⟨g⟩
  refine (quot_map_eq_iff f g).mpr ((F.factorsThrough_cz_iff _).mpr fun w v ↦ ?_)
  have := congrArg (fun φ ↦ φ.1 w v) h
  exact (F.proj_map_eq_iff _ _).mp this

open Classical in
/-- A representative of a class in `A/U`, chosen to be `0` on the zero class. -/
def quotRep {X Y : F.quot} (g : X ⟶ Y) : X.as ⟶ Y.as := if g = 0 then 0 else Quot.out g

lemma proj_map_quotRep {X Y : F.quot} (g : X ⟶ Y) : F.proj.F.map (F.quotRep g) = g := by
  unfold quotRep
  split_ifs with h
  · rw [h, Functor.map_zero]
  · exact Quot.out_eq g

/-- A bounded representative of a matrix over `A/U` (same propagation). -/
def czQuotRep {X Y : F.quot.cz} (g : X ⟶ Y) :
    (⟨fun v ↦ (X.obj v).as⟩ : A.cz) ⟶ ⟨fun v ↦ (Y.obj v).as⟩ :=
  ⟨fun w v ↦ F.quotRep (g.1 w v), g.2.elim fun b hb ↦ ⟨b, fun w v h ↦ by
    change F.quotRep (g.1 w v) = 0
    rw [quotRep, ite_eq_left (hb w v h)]⟩⟩

/-- The class of the bounded representative. -/
def czQuotLift {X Y : F.quot.cz} (g : X ⟶ Y) :
    (⟨⟨fun v ↦ (X.obj v).as⟩⟩ : F.cz.quot) ⟶ ⟨⟨fun v ↦ (Y.obj v).as⟩⟩ :=
  (CategoryTheory.Quotient.functor _).map (F.czQuotRep g)

lemma czQuotHom_map_lift {X Y : F.quot.cz} (g : X ⟶ Y) : F.czQuotHom.F.map (F.czQuotLift g) = g :=
  hom_ext fun w v ↦ F.proj_map_quotRep (g.1 w v)

/-- The inverse comparison functor: bounded representatives. -/
@[simps]
def czQuotInvFunctor : Obj F.quot ⥤ QuotCat F.cz.U where
  obj Y := ⟨⟨fun v ↦ (Y.obj v).as⟩⟩
  map g := F.czQuotLift g
  map_id Y := F.czQuotHom_map_injective (by
    erw [czQuotHom_map_lift, CategoryTheory.Functor.map_id]; rfl)
  map_comp f g := F.czQuotHom_map_injective (by
    erw [czQuotHom_map_lift, CategoryTheory.Functor.map_comp, czQuotHom_map_lift,
      czQuotHom_map_lift]; rfl)

/-- **`F.cz.quot ≅ F.quot.cz`**: the comparison functor is a strict `InvCat` isomorphism. -/
def czQuotIso : F.cz.quot ≅ F.quot.cz where
  hom := F.czQuotHom
  inv :=
    { F := F.czQuotInvFunctor
      additive := ⟨F.czQuotHom_map_injective (by
        erw [czQuotInvFunctor_map, czQuotHom_map_lift, CategoryTheory.Functor.map_add,
          czQuotInvFunctor_map, czQuotInvFunctor_map, czQuotHom_map_lift, czQuotHom_map_lift]; rfl)⟩
      map_star g := F.czQuotHom_map_injective (by
        erw [czQuotInvFunctor_map, czQuotHom_map_lift, F.czQuotHom.map_star,
          czQuotInvFunctor_map, czQuotHom_map_lift]; rfl) }
  hom_inv_id := InvCat.hom_ext <| CategoryTheory.Functor.ext (fun _ ↦ rfl) fun X Y f ↦ by
    erw [eqToHom_refl, eqToHom_refl, comp_id, id_comp]
    exact F.czQuotHom_map_injective (F.czQuotHom_map_lift _)
  inv_hom_id := InvCat.hom_ext <| CategoryTheory.Functor.ext (fun _ ↦ rfl) fun X Y g ↦ by
    erw [eqToHom_refl, eqToHom_refl, comp_id, id_comp]
    exact F.czQuotHom_map_lift g

lemma czQuotIso_hom : F.czQuotIso.hom = F.czQuotHom := rfl

/-- The iso is compatible with the projections. -/
lemma proj_comp_czQuotIso_hom : F.cz.proj ≫ F.czQuotIso.hom = CZ.map F.proj := rfl

end KaroubiFiltration

/-! ### Maps of filtrations and restriction -/

namespace FiltrationHom

variable {A B C : InvCat} {F : KaroubiFiltration A} {F' : KaroubiFiltration B}
  {F'' : KaroubiFiltration C} (Φ : FiltrationHom F F')

/-- `C_ℤ` of a map of filtrations. -/
@[simps]
def cz : FiltrationHom F.cz F'.cz := ⟨CZ.map Φ.toHom, fun _ h v ↦ Φ.map_mem _ (h v)⟩

variable (F) in
@[simp] lemma cz_id : (FiltrationHom.id F).cz = FiltrationHom.id F.cz := rfl

@[simp] lemma cz_comp (Ψ : FiltrationHom F' F'') : (Φ.comp Ψ).cz = Φ.cz.comp Ψ.cz := rfl

/-- Compatibility with `czSubIso`: `Φ.cz.sub` is `C_ℤ(Φ.sub)`. -/
lemma cz_sub_comp_czSubIso : Φ.cz.sub ≫ F'.czSubIso.hom = F.czSubIso.hom ≫ CZ.map Φ.sub := rfl

/-- Compatibility with `czQuotIso`: `Φ.cz.quot` is `C_ℤ(Φ.quot)`. -/
lemma cz_quot_comp_czQuotIso :
    Φ.cz.quot ≫ F'.czQuotIso.hom = F.czQuotIso.hom ≫ CZ.map Φ.quot :=
  InvCat.hom_ext (CategoryTheory.Quotient.lift_unique' _ _ _ rfl)

end FiltrationHom

namespace KaroubiFiltration

open CZ

variable {A B : InvCat} (F : KaroubiFiltration A) (V : ObjectProperty A) [IsAdditiveSub V]
  [V.IsStableUnderRetracts]

/-- **Restriction commutes with `C_ℤ`**: `F.cz` restricted to `indexwise V` maps to
`(F.restrict V).cz` by the strict iso `CZ.subIso V` (inverse `czRestrictInv`). -/
def czRestrictHom : FiltrationHom (F.cz.restrict (indexwise V)) (F.restrict V).cz :=
  ⟨(CZ.subIso V).hom, fun _ h v ↦ h v⟩

/-- The inverse of `czRestrictHom`. -/
def czRestrictInv : FiltrationHom (F.restrict V).cz (F.cz.restrict (indexwise V)) :=
  ⟨(CZ.subIso V).inv, fun _ h v ↦ h v⟩

lemma czRestrictHom_comp_inv :
    (F.czRestrictHom V).comp (F.czRestrictInv V) = FiltrationHom.id _ := rfl

lemma czRestrictInv_comp_hom :
    (F.czRestrictInv V).comp (F.czRestrictHom V) = FiltrationHom.id _ := rfl

/-- Compatibility with the inclusions `restrictHom`. -/
lemma czRestrictHom_comp_restrictHom :
    (F.czRestrictHom V).comp (F.restrictHom V).cz = F.cz.restrictHom (indexwise V) := rfl

end KaroubiFiltration

/-! ### Iterates -/

namespace CZ

/-- `C_ℤ` of a strict isomorphism of `InvCat`s. -/
@[simps]
def mapIso {A B : InvCat} (e : A ≅ B) : A.cz ≅ B.cz where
  hom := map e.hom
  inv := map e.inv
  hom_inv_id := by rw [← map_comp, e.hom_inv_id, map_id]
  inv_hom_id := by rw [← map_comp, e.inv_hom_id, map_id]

end CZ

namespace KaroubiFiltration

variable {A B C : InvCat} (F : KaroubiFiltration A)

/-- The iterates `C_ℤ^{∘k}(U) ⊂ C_ℤ^{∘k}(A)`. -/
def czIter : ∀ k : ℕ, KaroubiFiltration (A.czIter k)
  | 0 => F
  | k + 1 => (czIter k).cz

@[simp] lemma czIter_zero : F.czIter 0 = F := rfl

@[simp] lemma czIter_succ (k : ℕ) : F.czIter (k + 1) = (F.czIter k).cz := rfl

/-- `(F.czIter k).sub ≅ C_ℤ^{∘k}(U)` (strict). -/
def czIterSubIso : ∀ k : ℕ, (F.czIter k).sub ≅ F.sub.czIter k
  | 0 => Iso.refl _
  | k + 1 => (F.czIter k).czSubIso ≪≫ CZ.mapIso (czIterSubIso k)

/-- `(F.czIter k).quot ≅ C_ℤ^{∘k}(A/U)` (strict). -/
def czIterQuotIso : ∀ k : ℕ, (F.czIter k).quot ≅ F.quot.czIter k
  | 0 => Iso.refl _
  | k + 1 => (F.czIter k).czQuotIso ≪≫ CZ.mapIso (czIterQuotIso k)

lemma czIterSubIso_hom_comp_mapIter_incl :
    ∀ k : ℕ, (F.czIterSubIso k).hom ≫ CZ.mapIter k F.incl = (F.czIter k).incl
  | 0 => Category.id_comp _
  | k + 1 => by
    change ((F.czIter k).czSubIso.hom ≫ CZ.map (F.czIterSubIso k).hom) ≫
      CZ.map (CZ.mapIter k F.incl) = _
    rw [assoc, ← CZ.map_comp, czIterSubIso_hom_comp_mapIter_incl k]
    rfl

lemma proj_comp_czIterQuotIso_hom :
    ∀ k : ℕ, (F.czIter k).proj ≫ (F.czIterQuotIso k).hom = CZ.mapIter k F.proj
  | 0 => Category.comp_id _
  | k + 1 => by
    change (F.czIter k).cz.proj ≫ (F.czIter k).czQuotIso.hom ≫ CZ.map (F.czIterQuotIso k).hom = _
    rw [← assoc, proj_comp_czQuotIso_hom, ← CZ.map_comp, proj_comp_czIterQuotIso_hom k]
    rfl

end KaroubiFiltration

namespace FiltrationHom

variable {A B C : InvCat} {F : KaroubiFiltration A} {F' : KaroubiFiltration B}
  {F'' : KaroubiFiltration C} (Φ : FiltrationHom F F')

/-- The iterates `C_ℤ^{∘k}(Φ)`. -/
def czIter : ∀ k : ℕ, FiltrationHom (F.czIter k) (F'.czIter k)
  | 0 => Φ
  | k + 1 => (czIter k).cz

@[simp] lemma czIter_zero : Φ.czIter 0 = Φ := rfl

@[simp] lemma czIter_succ (k : ℕ) : Φ.czIter (k + 1) = (Φ.czIter k).cz := rfl

lemma czIter_toHom : ∀ k : ℕ, (Φ.czIter k).toHom = CZ.mapIter k Φ.toHom
  | 0 => rfl
  | k + 1 => congrArg CZ.map (czIter_toHom k)

variable (F) in
lemma czIter_id : ∀ k : ℕ, (FiltrationHom.id F).czIter k = FiltrationHom.id (F.czIter k)
  | 0 => rfl
  | k + 1 => by rw [czIter_succ, czIter_id k]; rfl

lemma czIter_comp (Ψ : FiltrationHom F' F'') :
    ∀ k : ℕ, (Φ.comp Ψ).czIter k = (Φ.czIter k).comp (Ψ.czIter k)
  | 0 => rfl
  | k + 1 => by rw [czIter_succ, czIter_comp Ψ k]; rfl

lemma czIter_sub_comp_czIterSubIso : ∀ k : ℕ,
    (Φ.czIter k).sub ≫ (F'.czIterSubIso k).hom = (F.czIterSubIso k).hom ≫ CZ.mapIter k Φ.sub
  | 0 => by simp [KaroubiFiltration.czIterSubIso, CZ.mapIter_zero]
  | k + 1 => by
    change (Φ.czIter k).cz.sub ≫ (F'.czIter k).czSubIso.hom ≫ CZ.map (F'.czIterSubIso k).hom =
      ((F.czIter k).czSubIso.hom ≫ CZ.map (F.czIterSubIso k).hom) ≫ CZ.map (CZ.mapIter k Φ.sub)
    rw [← assoc, cz_sub_comp_czSubIso, assoc, assoc, ← CZ.map_comp, ← CZ.map_comp,
      czIter_sub_comp_czIterSubIso k]

lemma czIter_quot_comp_czIterQuotIso : ∀ k : ℕ,
    (Φ.czIter k).quot ≫ (F'.czIterQuotIso k).hom = (F.czIterQuotIso k).hom ≫ CZ.mapIter k Φ.quot
  | 0 => by simp [KaroubiFiltration.czIterQuotIso, CZ.mapIter_zero]
  | k + 1 => by
    change (Φ.czIter k).cz.quot ≫ (F'.czIter k).czQuotIso.hom ≫ CZ.map (F'.czIterQuotIso k).hom =
      ((F.czIter k).czQuotIso.hom ≫ CZ.map (F.czIterQuotIso k).hom) ≫ CZ.map (CZ.mapIter k Φ.quot)
    rw [← assoc, cz_quot_comp_czQuotIso, assoc, assoc, ← CZ.map_comp, ← CZ.map_comp,
      czIter_quot_comp_czIterQuotIso k]

end FiltrationHom

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.Cascade
section _Consolidated_002

@[expose] public section

/-!
# Cascades of Karoubi splittings (lower L-theory model, module 12)

[CP95, 1.27] cascades for a `KaroubiFiltration F : U ⊂ A` (plan §3.2 (L1-ii), (L1-iv)).

* **Compression kills finite `I_U`-families.**  The splittings of `X` form a directed set; its
  filter of tails is `F.cofinal X`.  A map `f : W ⟶ X` lies in `I_U` iff eventually
  `f ≫ σ.πU = 0` (`factorsThrough_iff_eventually`), i.e. `f` factors through the `E_σ`-part;
  dually for maps out of `X` (`eventually_ιU_comp`).  Finitely many conditions hold for a
  single splitting (`exists_splitting_kill`).  For self-dual splittings the two are exchanged
  by the involution (`star_comp_πU`).
* **Downward cascades.**  For `d : X i ⟶ X (i-1)` vanishing above `top`, and conditions `P r`
  that hold eventually in each degree, `F.exists_cascade` chooses splittings `σ r` downward with
  `ιE_{r+1} ≫ d ≫ πU_r = 0` (the `E`-parts are closed under `d`) and `P r (σ r)`.
* **`E`-part subcomplexes.**  For an honest complex `D` this gives the subcomplex
  `Cascade.ePart` with objects in `U`, its inclusion, and the quotient `Cascade.uPart`
  (`= Compression.compressed`, `farClosed`); chain maps killed by the cascade factor through
  `ePart` (`Cascade.factor`).
* **Honest strict lifts.**  `SymLift F N`: objects of `A`, `d̃` with `d̃² ∈ I_U`, `φ̃` a chain
  map modulo `I_U`, `d̃` bounded.  A `SymLift.Cascade` (exists: `SymLift.nonempty_cascade`)
  kills `d̃²` and the chain defect of `φ̃`; then `C'' = (U_σ, ιU d̃ πU)` is an honest complex
  (`complex`), `φ'' = ιU φ̃ πU = π^* φ̃ π` an honest chain map (`sym`), strictly symmetric if `φ̃`
  is (`isStrictSymm_sym`, self-duality of the splittings), and `C''` is isomorphic in `A/U` to
  the quotient complex, carrying `φ''` to `[φ̃]` (`quotIso`, `quot_sym`).
  `exists_strictLift`: a bounded strictly symmetric complex in `A/U` is the image of an honest
  strictly symmetric complex in `A`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

/-! ### Splittings -/

namespace Casc

variable {C : Type*} [Category C] [Preadditive C] {X : C} (σ : Splitting X)

@[reassoc (attr := simp)]
lemma idem_idem : σ.idem ≫ σ.idem = σ.idem := by
  simp [Splitting.idem, reassoc_of% σ.ιE_πE]

lemma idemLE_refl : IdemLE σ.idem σ.idem := ⟨idem_idem σ, idem_idem σ⟩

omit [Preadditive C] in
lemma idemLE_trans {e e' e'' : X ⟶ X} (h : IdemLE e e') (h' : IdemLE e' e'') : IdemLE e e'' :=
  ⟨by rw [← h.1, assoc, h'.1], by rw [← h.2, ← assoc, h'.2]⟩

@[reassoc (attr := simp)]
lemma ιE_idem : σ.ιE ≫ σ.idem = σ.ιE := by simp [Splitting.idem, reassoc_of% σ.ιE_πE]

@[reassoc (attr := simp)]
lemma idem_πE : σ.idem ≫ σ.πE = σ.πE := by simp [Splitting.idem, σ.ιE_πE]

@[reassoc (attr := simp)]
lemma idem_πU : σ.idem ≫ σ.πU = 0 := by simp [Splitting.idem, σ.ιE_πU]

@[reassoc (attr := simp)]
lemma ιU_idem : σ.ιU ≫ σ.idem = 0 := by simp [Splitting.idem, reassoc_of% σ.ιU_πE]

@[reassoc]
lemma πU_ιU : σ.πU ≫ σ.ιU = 𝟙 X - σ.idem := by
  rw [← σ.total, Splitting.idem]; abel

/-- `f` is killed by compression to `U_σ` iff it factors through `E_σ`. -/
lemma comp_πU_eq_zero_iff {W : C} (f : W ⟶ X) :
    f ≫ σ.πU = 0 ↔ f = (f ≫ σ.πE) ≫ σ.ιE := by
  constructor
  · intro h
    conv_lhs => rw [← comp_id f, ← σ.total]
    simp [reassoc_of% h]
  · intro h; rw [h]; simp [σ.ιE_πU]

lemma comp_πU_eq_zero_iff_idem {W : C} (f : W ⟶ X) : f ≫ σ.πU = 0 ↔ f ≫ σ.idem = f := by
  rw [comp_πU_eq_zero_iff, Splitting.idem, assoc, eq_comm]

/-- `g` is killed by restriction to `U_σ` iff it factors through `E_σ`. -/
lemma ιU_comp_eq_zero_iff {W : C} (g : X ⟶ W) :
    σ.ιU ≫ g = 0 ↔ g = σ.πE ≫ σ.ιE ≫ g := by
  constructor
  · intro h
    conv_lhs => rw [← id_comp g, ← σ.total]
    simp [h]
  · intro h; rw [h, reassoc_of% σ.ιU_πE, zero_comp]

lemma ιU_comp_eq_zero_iff_idem {W : C} (g : X ⟶ W) : σ.ιU ≫ g = 0 ↔ σ.idem ≫ g = g := by
  rw [ιU_comp_eq_zero_iff, Splitting.idem, assoc, eq_comm]

variable {σ} {τ : Splitting X}

/-- `E_σ ⊆ E_τ`. -/
@[reassoc]
lemma ιE_πU_of_le (h : IdemLE σ.idem τ.idem) : σ.ιE ≫ τ.πU = 0 := by
  rw [← ιE_idem σ, assoc, ← h.1, assoc, idem_πU, comp_zero, comp_zero]

/-- `U_τ ⊆ U_σ`. -/
@[reassoc]
lemma ιU_πE_of_le (h : IdemLE σ.idem τ.idem) : τ.ιU ≫ σ.πE = 0 := by
  rw [← idem_πE σ, ← h.2, assoc, reassoc_of% (ιU_idem τ), zero_comp]

end Casc

/-! ### The cofinal filter of splittings -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A)

/-- The filter of tails `{σ | σ₀ ≤ σ}` of the directed set of splittings of `X` (axiom (i)). -/
def cofinal (X : A) : Filter (Splitting X) where
  sets := {S | ∃ σ₀ ∈ F.filt.splittings X, ∀ σ ∈ F.filt.splittings X, IdemLE σ₀.idem σ.idem → σ ∈ S}
  univ_sets := let ⟨σ₀, h⟩ := F.filt.nonempty X; ⟨σ₀, h, fun _ _ _ ↦ trivial⟩
  sets_of_superset := fun ⟨σ₀, h, H⟩ hST ↦ ⟨σ₀, h, fun σ hσ hle ↦ hST (H σ hσ hle)⟩
  inter_sets := fun ⟨σ₀, h₀, H₀⟩ ⟨σ₁, h₁, H₁⟩ ↦ by
    obtain ⟨ρ, hρ, h0, h1⟩ := F.filt.directed _ σ₀ h₀ σ₁ h₁
    exact ⟨ρ, hρ, fun σ hσ hle ↦
      ⟨H₀ σ hσ (Casc.idemLE_trans h0 hle), H₁ σ hσ (Casc.idemLE_trans h1 hle)⟩⟩

variable {F} {X W : A}

lemma mem_cofinal {S : Set (Splitting X)} : S ∈ F.cofinal X ↔
    ∃ σ₀ ∈ F.filt.splittings X, ∀ σ ∈ F.filt.splittings X, IdemLE σ₀.idem σ.idem → σ ∈ S :=
  Iff.rfl

instance (X : A) : (F.cofinal X).NeBot :=
  Filter.forall_mem_nonempty_iff_neBot.mp fun _ ⟨σ₀, h, H⟩ ↦ ⟨σ₀, H σ₀ h (Casc.idemLE_refl σ₀)⟩

variable (F) in
lemma eventually_mem (X : A) : ∀ᶠ σ in F.cofinal X, σ ∈ F.filt.splittings X :=
  let ⟨σ₀, h⟩ := F.filt.nonempty X; ⟨σ₀, h, fun _ hσ _ ↦ hσ⟩

lemma eventually_idemLE {σ₀ : Splitting X} (h : σ₀ ∈ F.filt.splittings X) :
    ∀ᶠ σ in F.cofinal X, IdemLE σ₀.idem σ.idem :=
  ⟨σ₀, h, fun _ _ hle ↦ hle⟩

/-- **Compression kills `I_U`** (target side): eventually `f ≫ πU = 0`. -/
lemma eventually_comp_πU {f : W ⟶ X} (hf : FactorsThrough F.U f) :
    ∀ᶠ σ in F.cofinal X, f ≫ σ.πU = 0 := by
  obtain ⟨σ₀, hσ₀, g, rfl⟩ := (F.factorsThrough_iff_target f).mp hf
  exact ⟨σ₀, hσ₀, fun σ _ hle ↦ by simp [Casc.ιE_πU_of_le hle]⟩

/-- **Compression kills `I_U`** (source side): eventually `ιU ≫ g = 0`. -/
lemma eventually_ιU_comp {g : X ⟶ W} (hg : FactorsThrough F.U g) :
    ∀ᶠ σ in F.cofinal X, σ.ιU ≫ g = 0 := by
  obtain ⟨σ₀, hσ₀, g, rfl⟩ := (F.factorsThrough_iff_source g).mp hg
  exact ⟨σ₀, hσ₀, fun σ _ hle ↦ by simp [Casc.ιU_πE_of_le_assoc hle]⟩

lemma eventually_comp_idem {f : W ⟶ X} (hf : FactorsThrough F.U f) :
    ∀ᶠ σ in F.cofinal X, f ≫ σ.idem = f :=
  (eventually_comp_πU hf).mono fun σ h ↦ (Casc.comp_πU_eq_zero_iff_idem σ f).mp h

lemma eventually_idem_comp {g : X ⟶ W} (hg : FactorsThrough F.U g) :
    ∀ᶠ σ in F.cofinal X, σ.idem ≫ g = g :=
  (eventually_ιU_comp hg).mono fun σ h ↦ (Casc.ιU_comp_eq_zero_iff_idem σ g).mp h

lemma factorsThrough_of_comp_πU {σ : Splitting X} (hσ : σ ∈ F.filt.splittings X) {f : W ⟶ X}
    (h : f ≫ σ.πU = 0) : FactorsThrough F.U f := by
  rw [(Casc.comp_πU_eq_zero_iff σ f).mp h]
  exact FactorsThrough.of_mem (F.filt.mem X σ hσ) _ _

lemma factorsThrough_of_ιU_comp {σ : Splitting X} (hσ : σ ∈ F.filt.splittings X) {g : X ⟶ W}
    (h : σ.ιU ≫ g = 0) : FactorsThrough F.U g := by
  rw [(Casc.ιU_comp_eq_zero_iff σ g).mp h]
  exact FactorsThrough.of_mem (F.filt.mem X σ hσ) _ _

lemma factorsThrough_ιE_comp {σ : Splitting X} (hσ : σ ∈ F.filt.splittings X) (g : X ⟶ W) :
    FactorsThrough F.U (σ.ιE ≫ g) := by
  rw [← id_comp (σ.ιE ≫ g)]
  exact FactorsThrough.of_mem (F.filt.mem X σ hσ) _ _

lemma factorsThrough_comp_πE {σ : Splitting X} (hσ : σ ∈ F.filt.splittings X) (f : W ⟶ X) :
    FactorsThrough F.U (f ≫ σ.πE) := by
  rw [← comp_id (f ≫ σ.πE)]
  exact FactorsThrough.of_mem (F.filt.mem X σ hσ) _ _

/-- `I_U` is exactly the set of maps killed by eventually all compressions. -/
theorem factorsThrough_iff_eventually (f : W ⟶ X) :
    FactorsThrough F.U f ↔ ∀ᶠ σ in F.cofinal X, f ≫ σ.πU = 0 := by
  refine ⟨eventually_comp_πU, fun h ↦ ?_⟩
  obtain ⟨σ, h, hσ⟩ := (h.and (F.eventually_mem X)).exists
  exact factorsThrough_of_comp_πU hσ h

theorem factorsThrough_iff_eventually' (g : X ⟶ W) :
    FactorsThrough F.U g ↔ ∀ᶠ σ in F.cofinal X, σ.ιU ≫ g = 0 := by
  refine ⟨eventually_ιU_comp, fun h ↦ ?_⟩
  obtain ⟨σ, h, hσ⟩ := (h.and (F.eventually_mem X)).exists
  exact factorsThrough_of_ιU_comp hσ h

/-- **[CP95, 1.27] for finite families.**  Finitely many `I_U`-maps into and out of `X` all
factor through the `E`-part of a single splitting `σ`, i.e. compression to `U_σ` kills them. -/
theorem exists_splitting_kill {ι κ : Type*} [Finite ι] [Finite κ] {V : ι → A} {V' : κ → A}
    (f : ∀ i, V i ⟶ X) (g : ∀ k, X ⟶ V' k) (hf : ∀ i, FactorsThrough F.U (f i))
    (hg : ∀ k, FactorsThrough F.U (g k)) :
    ∃ σ ∈ F.filt.splittings X, (∀ i, f i ≫ σ.πU = 0) ∧ (∀ k, σ.ιU ≫ g k = 0) := by
  obtain ⟨σ, hσ, h₁, h₂⟩ := ((F.eventually_mem X).and ((Filter.eventually_all.mpr fun i ↦
    eventually_comp_πU (hf i)).and (Filter.eventually_all.mpr fun k ↦
      eventually_ιU_comp (hg k)))).exists
  exact ⟨σ, hσ, h₁, h₂⟩

/-- Self-duality exchanges the two kinds of compression: `(f πU)^* = ιU f^*`. -/
lemma star_comp_πU {σ : Splitting X} (hσ : σ ∈ F.filt.splittings X) (f : W ⟶ X) :
    A.inv.star (f ≫ σ.πU) = σ.ιU ≫ A.inv.star f := by
  rw [A.inv.star_comp, star_πU hσ]

lemma star_ιU_comp {σ : Splitting X} (hσ : σ ∈ F.filt.splittings X) (g : X ⟶ W) :
    A.inv.star (σ.ιU ≫ g) = A.inv.star g ≫ σ.πU := by
  rw [A.inv.star_comp, F.star_ιU X σ hσ]

lemma star_ιE_comp {σ : Splitting X} (hσ : σ ∈ F.filt.splittings X) (g : X ⟶ W) :
    A.inv.star (σ.ιE ≫ g) = A.inv.star g ≫ σ.πE := by
  rw [A.inv.star_comp, F.star_ιE X σ hσ]

/-- In `A/U`, `[πU] [ιU] = 1`: compression to `U_σ` is an isomorphism modulo `I_U`. -/
@[reassoc]
lemma proj_map_πU_ιU {σ : Splitting X} (hσ : σ ∈ F.filt.splittings X) :
    F.proj.F.map σ.πU ≫ F.proj.F.map σ.ιU = 𝟙 _ := by
  rw [← Functor.map_comp, ← CategoryTheory.Functor.map_id, F.proj_map_eq_iff, Casc.πU_ιU,
    sub_sub_cancel_left, Splitting.idem]
  exact (FactorsThrough.of_mem (F.filt.mem X σ hσ) _ _).neg

lemma proj_map_ιU_πU (σ : Splitting X) : F.proj.F.map σ.ιU ≫ F.proj.F.map σ.πU = 𝟙 _ := by
  rw [← Functor.map_comp, σ.ιU_πU, CategoryTheory.Functor.map_id]

end KaroubiFiltration

/-! ### Downward cascades -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A)

open Classical in
/-- A splitting in the family of `Y` satisfying `Q`, if there is one. -/
def chooseSplitting {Y : A} (Q : Splitting Y → Prop) : Splitting Y :=
  if h : ∃ σ ∈ F.filt.splittings Y, Q σ then h.choose else (F.filt.nonempty Y).some

lemma chooseSplitting_mem {Y : A} (Q : Splitting Y → Prop) :
    F.chooseSplitting Q ∈ F.filt.splittings Y := by
  unfold chooseSplitting
  split_ifs with h
  · exact h.choose_spec.1
  · exact (F.filt.nonempty Y).some_mem

lemma chooseSplitting_spec {Y : A} {Q : Splitting Y → Prop} (hQ : ∀ᶠ σ in F.cofinal Y, Q σ) :
    Q (F.chooseSplitting Q) := by
  have h : ∃ σ ∈ F.filt.splittings Y, Q σ := by
    obtain ⟨σ, h₁, h₂⟩ := ((F.eventually_mem Y).and hQ).exists
    exact ⟨σ, h₁, h₂⟩
  unfold chooseSplitting
  rw [dite_eq_left h]
  exact h.choose_spec.2

variable {X : ℤ → A} (d : ∀ i j, X i ⟶ X j) (top : ℤ) (P : ∀ r, Splitting (X r) → Prop)

/-- The downward cascade: `σ r` satisfies `P r`, and for `r < top` it absorbs `d(E_{r+1})`. -/
def cascade (r : ℤ) : Splitting (X r) :=
  if top ≤ r then F.chooseSplitting (P r)
  else F.chooseSplitting fun τ ↦ P r τ ∧ (cascade (r + 1)).ιE ≫ d (r + 1) r ≫ τ.πU = 0
termination_by (top - r).toNat
decreasing_by omega

/-- Splittings `X r = E_r ⊕ U_r` from the families of `F` whose `E`-parts are closed under `d`:
`ιE ≫ d ≫ πU = 0` (the plan's `π_{r-1} d̃ ιE_r = 0`). -/
structure Cascade where
  σ : ∀ r, Splitting (X r)
  mem : ∀ r, σ r ∈ F.filt.splittings (X r)
  ιE_d_πU : ∀ i j, (σ i).ιE ≫ d i j ≫ (σ j).πU = 0

/-- **Downward cascade.**  If `d` has degree `-1` and vanishes above `top`, then for conditions
`P r` holding eventually in each degree there are splittings `σ r ⊨ P r` whose `E`-parts are
closed under `d`. -/
theorem exists_cascade (hshape : ∀ i j, ¬ (ComplexShape.down ℤ).Rel i j → d i j = 0)
    (htop : ∀ i j, top < i → d i j = 0) (hP : ∀ r, ∀ᶠ σ in F.cofinal (X r), P r σ) :
    ∃ c : F.Cascade d, ∀ r, P r (c.σ r) := by
  have mem : ∀ r, F.cascade d top P r ∈ F.filt.splittings (X r) := fun r ↦ by
    rw [cascade]; split_ifs <;> exact F.chooseSplitting_mem _
  have key : ∀ r, P r (F.cascade d top P r) ∧
      (F.cascade d top P (r + 1)).ιE ≫ d (r + 1) r ≫ (F.cascade d top P r).πU = 0 := fun r ↦ by
    by_cases h : top ≤ r
    · refine ⟨?_, by rw [htop _ _ (by omega)]; simp⟩
      rw [cascade, ite_eq_left h]
      exact F.chooseSplitting_spec (hP r)
    · rw [cascade, ite_eq_right h]
      exact F.chooseSplitting_spec ((hP r).and ((eventually_comp_πU
        (factorsThrough_ιE_comp (mem (r + 1)) (d (r + 1) r))).mono fun τ h ↦ by rwa [assoc] at h))
  refine ⟨⟨F.cascade d top P, mem, fun i j ↦ ?_⟩, fun r ↦ (key r).1⟩
  by_cases hij : i = j + 1
  · subst hij; exact (key j).2
  · rw [hshape i j (by simp; omega)]; simp

namespace Cascade

variable {F} {d} (c : F.Cascade d)

/-- The `E`-parts are closed under `d`: `ιE d = (ιE d πE) ιE`. -/
@[reassoc]
lemma ιE_d_πE_ιE (i j : ℤ) :
    (c.σ i).ιE ≫ d i j ≫ (c.σ j).πE ≫ (c.σ j).ιE = (c.σ i).ιE ≫ d i j := by
  have := (Casc.comp_πU_eq_zero_iff_idem (c.σ j) ((c.σ i).ιE ≫ d i j)).mp
    (by rw [assoc]; exact c.ιE_d_πU i j)
  simpa [Splitting.idem] using this

/-- Dually, `πU d = πU (ιU d πU)` on the `U`-parts. -/
@[reassoc]
lemma πU_ιU_d_πU (i j : ℤ) :
    (c.σ i).πU ≫ (c.σ i).ιU ≫ d i j ≫ (c.σ j).πU = d i j ≫ (c.σ j).πU := by
  rw [Casc.πU_ιU_assoc, sub_comp, id_comp, Splitting.idem, assoc, c.ιE_d_πU, comp_zero,
    sub_zero]

/-- The dual statement, using self-duality of the splittings. -/
@[reassoc]
lemma ιU_star_d_πU_ιU (i j : ℤ) :
    (c.σ j).ιU ≫ A.inv.star (d i j) ≫ (c.σ i).πU ≫ (c.σ i).ιU =
      (c.σ j).ιU ≫ A.inv.star (d i j) := by
  have := congrArg A.inv.star (c.πU_ιU_d_πU i j)
  simpa only [A.inv.star_comp, star_πU (c.mem _), F.star_ιU _ _ (c.mem _), assoc] using this

/-- The `U`-part complex `(U_σ, ιU d πU)`, given that the cascade kills `d²`. -/
@[simps, reducible]
def uComplex (hshape : ∀ i j, ¬ (ComplexShape.down ℤ).Rel i j → d i j = 0)
    (hdd : ∀ i j k, d i j ≫ d j k ≫ (c.σ k).πU = 0) : ChainComplex A ℤ where
  X r := (c.σ r).U
  d i j := (c.σ i).ιU ≫ d i j ≫ (c.σ j).πU
  shape i j h := by rw [hshape i j h]; simp
  d_comp_d' i j k _ _ := by
    simp only [assoc]
    rw [c.πU_ιU_d_πU j k, hdd, comp_zero]

end Cascade

end KaroubiFiltration

/-! ### `E`-part subcomplexes of honest complexes -/

namespace KaroubiFiltration

namespace Cascade

variable {A : InvCat} {F : KaroubiFiltration A} {D : ChainComplex A ℤ} (c : F.Cascade D.d)

/-- The `E`-part subcomplex `K ⊂ D`; its objects lie in `U` (`ePart_mem`). -/
@[simps, reducible]
def ePart : ChainComplex A ℤ where
  X r := (c.σ r).E
  d i j := (c.σ i).ιE ≫ D.d i j ≫ (c.σ j).πE
  shape i j h := by rw [D.shape i j h]; simp
  d_comp_d' i j k _ _ := by simp only [assoc]; rw [c.ιE_d_πE_ιE_assoc]; simp

lemma ePart_mem (r : ℤ) : F.U (c.ePart.X r) := F.filt.mem _ _ (c.mem r)

/-- The inclusion `K ⟶ D`. -/
@[simps]
def ι : c.ePart ⟶ D where
  f r := (c.σ r).ιE
  comm' i j _ := by simp only [assoc]; rw [c.ιE_d_πE_ιE]

/-- The quotient `D/K = (U_σ, ιU d πU)`. -/
abbrev uPart : ChainComplex A ℤ := c.uComplex D.shape fun i j k ↦ by simp

/-- The projection `D ⟶ D/K`. -/
@[simps]
def π : D ⟶ c.uPart where
  f r := (c.σ r).πU
  comm' i j _ := by rw [c.πU_ιU_d_πU]

@[reassoc (attr := simp)]
lemma ι_π : c.ι ≫ c.π = 0 := by ext r; simp [(c.σ r).ιE_πU]

/-- A chain map killed by the compressions `πU` factors through the `E`-part subcomplex. -/
@[simps]
def factor {W : ChainComplex A ℤ} (e : W ⟶ D) (he : ∀ r, e.f r ≫ (c.σ r).πU = 0) :
    W ⟶ c.ePart where
  f r := e.f r ≫ (c.σ r).πE
  comm' i j _ := by
    have h : e.f i ≫ (c.σ i).πE ≫ (c.σ i).ιE = e.f i := by
      rw [← assoc]; exact ((Casc.comp_πU_eq_zero_iff _ _).mp (he i)).symm
    simp only [assoc]
    rw [reassoc_of% h, e.comm_assoc]

@[reassoc (attr := simp)]
lemma factor_ι {W : ChainComplex A ℤ} (e : W ⟶ D) (he : ∀ r, e.f r ≫ (c.σ r).πU = 0) :
    c.factor e he ≫ c.ι = e := by
  ext r
  simpa using ((Casc.comp_πU_eq_zero_iff _ _).mp (he r)).symm

/-- The `U`-parts as a near part of `D` in the sense of `Compression` (§9). -/
def toNearPart : NearPart (fun r ↦ (c.σ r).U) D :=
  fun r ↦ ⟨(c.σ r).ιU, (c.σ r).πU, (c.σ r).ιU_πU⟩

lemma far_toNearPart (r : ℤ) : far (c.toNearPart r) = (c.σ r).idem := by
  simp [far, toNearPart, Casc.πU_ιU]

/-- The far (`E`-) parts form a subcomplex. -/
theorem farClosed : FarClosed c.toNearPart := fun i j ↦ by
  rw [far_toNearPart, Splitting.idem]
  simp [toNearPart, c.ιE_d_πU]

theorem compressed_eq : compressed c.toNearPart (.inl c.farClosed) = c.uPart := rfl

end Cascade

variable {A : InvCat} (F : KaroubiFiltration A)

/-- **Absorbing an `I_U` chain map** (input of plan (L1-iv)): for `D` bounded above and a chain
map `e` with components in `I_U` there is a cascade whose `E`-part subcomplex (objects in `U`)
absorbs `e`, i.e. `e` factors through `ePart` (`Cascade.factor`). -/
theorem exists_cascade_absorb {D W : ChainComplex A ℤ} (top : ℤ)
    (htop : ∀ i j, top < i → D.d i j = 0) (e : W ⟶ D) (he : ∀ r, FactorsThrough F.U (e.f r)) :
    ∃ c : F.Cascade D.d, ∀ r, e.f r ≫ (c.σ r).πU = 0 :=
  F.exists_cascade D.d top _ D.shape htop fun r ↦ eventually_comp_πU (he r)

end KaroubiFiltration

/-! ### Honest strict lifts (plan (L1-ii)) -/

namespace Casc

lemma map_units_smul {V W : Type*} [Category V] [Preadditive V] [Category W] [Preadditive W]
    (Φ : V ⥤ W) [Φ.Additive] {X Y : V} (u : ℤˣ) (f : X ⟶ Y) : Φ.map (u • f) = u • Φ.map f := by
  rw [Units.smul_def, Units.smul_def, Functor.map_zsmul]

lemma comp_eqToHom_fam {V : Type*} [Category V] {X Y : ℤ → V} (g : ∀ k, X k ⟶ Y k) {a b : ℤ}
    (h : a = b) : g a ≫ eqToHom (congrArg Y h) = eqToHom (congrArg X h) ≫ g b := by
  subst h; simp

end Casc

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A) (N : ℤ)

/-- Input of plan (L1-ii): a symmetric complex of `A/U` lifted to `A` modulo `I_U`.  Objects of
`A`, `d̃` of degree `-1` with `d̃² ∈ I_U`, vanishing above `top`, and `φ̃_r : X_{N-r} ⟶ X_r` a
chain map `X^{N-*} ⟶ X` modulo `I_U`, for Ranicki's dual differential `(-1)^r d̃^*_{N-r+1}`. -/
structure SymLift where
  X : ℤ → A
  d : ∀ i j, X i ⟶ X j
  shape : ∀ i j, ¬ (ComplexShape.down ℤ).Rel i j → d i j = 0
  d_comp_d : ∀ i j k, FactorsThrough F.U (d i j ≫ d j k)
  top : ℤ
  d_eq_zero : ∀ i j, top < i → d i j = 0
  φ : ∀ r, X (N - r) ⟶ X r
  comm : ∀ r r', FactorsThrough F.U
    (φ r ≫ d r r' - (r.negOnePow • A.inv.star (d (N - r') (N - r))) ≫ φ r')

namespace SymLift

variable {F N} (L : F.SymLift N)

/-- The dual differential `δ_{r,r'} = (-1)^r d̃^*_{N-r',N-r}`. -/
def dualD (r r' : ℤ) : L.X (N - r) ⟶ L.X (N - r') :=
  r.negOnePow • A.inv.star (L.d (N - r') (N - r))

/-- A (self-dual) cascade adapted to `L`: `E`-parts closed under `d̃`, and the compressions
`πU` kill `d̃²` and the chain defect of `φ̃`. -/
structure Cascade extends F.Cascade L.d where
  dd : ∀ i j k, L.d i j ≫ L.d j k ≫ (σ k).πU = 0
  comm : ∀ r r', (L.φ r ≫ L.d r r' - L.dualD r r' ≫ L.φ r') ≫ (σ r').πU = 0

/-- **Self-dual cascade** (plan (L1-ii)): downward choice of splittings `σ_{r}` from `σ_{r+1}`. -/
theorem nonempty_cascade : Nonempty L.Cascade := by
  obtain ⟨c, hc⟩ := F.exists_cascade L.d L.top
    (fun r τ ↦ L.d (r + 1 + 1) (r + 1) ≫ L.d (r + 1) r ≫ τ.πU = 0 ∧
      (L.φ (r + 1) ≫ L.d (r + 1) r - L.dualD (r + 1) r ≫ L.φ r) ≫ τ.πU = 0)
    L.shape L.d_eq_zero fun r ↦
      ((eventually_comp_πU (L.d_comp_d _ _ _)).mono fun τ h ↦ by rwa [assoc] at h).and
        (eventually_comp_πU (L.comm _ _))
  refine ⟨⟨c, fun i j k ↦ ?_, fun r r' ↦ ?_⟩⟩
  · by_cases hjk : j = k + 1
    · by_cases hij : i = j + 1
      · subst hjk hij; exact (hc k).1
      · rw [L.shape i j (by simp; omega)]; simp
    · rw [L.shape j k (by simp; omega)]; simp
  · by_cases h : r = r' + 1
    · subst h; exact (hc r').2
    · rw [L.shape r r' (by simp; omega), dualD, L.shape (N - r') (N - r) (by simp; omega)]; simp

/-- A chosen adapted cascade. -/
def cascade : L.Cascade := Classical.choice L.nonempty_cascade

/-- The complex of `A/U` represented by `L`. -/
@[simps, reducible]
def quotComplex : ChainComplex F.quot ℤ where
  X r := F.proj.F.obj (L.X r)
  d i j := F.proj.F.map (L.d i j)
  shape i j h := by rw [L.shape i j h, Functor.map_zero]
  d_comp_d' i j k _ _ := by
    rw [← Functor.map_comp, ← Functor.map_zero F.proj.F (L.X i) (L.X k), F.proj_map_eq_iff,
      sub_zero]
    exact L.d_comp_d i j k

/-- The chain map `[φ̃] : C^{N-*} ⟶ C` of `A/U`. -/
@[simps]
def quotSym : dualComplex F.quot.inv N L.quotComplex ⟶ L.quotComplex where
  f r := F.proj.F.map (L.φ r)
  comm' r r' _ := by
    simp only [quotComplex_X, ← F.proj.map_star,
      ← Casc.map_units_smul, ← Functor.map_comp]
    exact (F.proj_map_eq_iff _ _).mpr (L.comm r r')

namespace Cascade

variable {L} (c : L.Cascade)

/-- The honest lift `C'' = (U_σ, ιU d̃ πU)` in `A`. -/
abbrev complex : ChainComplex A ℤ := c.toCascade.uComplex L.shape c.dd

lemma complex_d_eq_zero {i j : ℤ} (h : L.d i j = 0) : c.complex.d i j = 0 := by
  simp [h]

/-- `φ'' = ιU φ̃ πU = π^* φ̃ π`: an honest chain map `C''^{N-*} ⟶ C''`.  The cross terms vanish
by `E`-closedness and its dual, which uses the self-duality of the splittings. -/
@[simps]
def sym : dualComplex A.inv N c.complex ⟶ c.complex where
  f r := (c.σ (N - r)).ιU ≫ L.φ r ≫ (c.σ r).πU
  comm' r r' _ := by
    have h := c.comm r r'
    rw [sub_comp, sub_eq_zero, assoc, assoc, dualD, Linear.units_smul_comp] at h
    simp only [A.inv.star_comp, star_πU (c.mem _),
      F.star_ιU _ _ (c.mem _), assoc, Linear.units_smul_comp]
    rw [c.toCascade.πU_ιU_d_πU r r', c.toCascade.ιU_star_d_πU_ιU_assoc, h,
      Linear.comp_units_smul]

/-- **Self-duality**: if `φ̃` is strictly symmetric (`Tφ̃ = φ̃`), so is `φ''`. -/
theorem isStrictSymm_sym (hφ : ∀ r, L.φ r = transposeFamily A.inv N L.X L.φ r) :
    IsStrictSymm A.inv N c.sym := by
  ext r
  rw [transposeHom_f, sym_f, sym_f]
  simp only [A.inv.star_comp, star_πU (c.mem _), F.star_ιU _ _ (c.mem _), assoc]
  rw [Casc.comp_eqToHom_fam (Y := c.complex.X) (fun k ↦ (c.σ k).πU) (sub_sub_cancel N r),
    hφ r, transposeFamily]
  simp [Linear.comp_units_smul, Linear.units_smul_comp]

/-- In `A/U`, `C''` is isomorphic to the represented complex, by `[ιU]` with inverse `[πU]`. -/
def quotIso : (F.proj : InvFunctor A.inv F.quot.inv).mapC c.complex ≅ L.quotComplex :=
  Hom.isoOfComponents
    (fun r ↦ { hom := F.proj.F.map (c.σ r).ιU
               inv := F.proj.F.map (c.σ r).πU
               hom_inv_id := proj_map_ιU_πU _
               inv_hom_id := proj_map_πU_ιU (c.mem r) })
    (fun i j _ ↦ by
      simp only [Functor.mapHomologicalComplex_obj_d, ← Functor.map_comp, assoc]
      have : L.d i j - L.d i j ≫ (c.σ j).πU ≫ (c.σ j).ιU = L.d i j ≫ (c.σ j).idem := by
        rw [Casc.πU_ιU, comp_sub, comp_id, sub_sub_cancel]
      rw [F.proj_map_eq_iff, ← comp_sub, this, Splitting.idem, ← assoc, ← assoc]
      exact (F.factorsThrough_comp_πE (c.mem j) _).comp_right _)

@[simp] lemma quotIso_hom_f (r : ℤ) : c.quotIso.hom.f r = F.proj.F.map (c.σ r).ιU := rfl
@[simp] lemma quotIso_inv_f (r : ℤ) : c.quotIso.inv.f r = F.proj.F.map (c.σ r).πU := rfl

/-- `quotIso` carries `φ''` to `[φ̃]`. -/
theorem quot_sym : dualHom F.quot.inv N c.quotIso.hom ≫
    (F.proj : InvFunctor A.inv F.quot.inv).mapDual c.sym ≫ c.quotIso.hom = L.quotSym := by
  ext r
  simp only [comp_f, dualHom_f, quotIso_hom_f, InvFunctor.mapDual_f, sym_f, quotSym_f,
    ← F.proj.map_star, F.star_ιU _ _ (c.mem _), Functor.map_comp, assoc]
  rw [proj_map_πU_ιU_assoc (c.mem _), proj_map_πU_ιU (c.mem _), comp_id]

end Cascade

end SymLift

end KaroubiFiltration

/-! ### Lifting strictly symmetric complexes of `A/U` -/

lemma Casc.mapDual_symmetrize {V W : Type*} [Category V] [Preadditive V] [Linear ℚ V]
    [Category W] [Preadditive W] [Linear ℚ W] {J : StrictInvolution V} {J' : StrictInvolution W}
    (Φ : InvFunctor J J') [Φ.F.Linear ℚ] (N : ℤ) {C : ChainComplex V ℤ}
    (φ : dualComplex J N C ⟶ C) :
    Φ.mapDual (symmetrize J N φ) = symmetrize J' N (Φ.mapDual φ) := by
  ext r
  simp [symmetrize, Φ.transposeHom_mapDual]

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- The projection `A → A/U` is `ℚ`-linear. -/
lemma proj_linear : F.proj.F.Linear ℚ :=
  inferInstanceAs ((Quotient.functor (factorRel F.U)).Linear ℚ)

/-- A lift to `A` of a morphism of `A/U`, chosen to be `0` on `0`. -/
def liftQuotHom {X Y : A} (f : F.proj.F.obj X ⟶ F.proj.F.obj Y) : X ⟶ Y :=
  open Classical in if f = 0 then 0 else Quot.out f

@[simp]
lemma map_liftQuotHom {X Y : A} (f : F.proj.F.obj X ⟶ F.proj.F.obj Y) :
    F.proj.F.map (F.liftQuotHom f) = f := by
  unfold liftQuotHom
  split_ifs with h
  · rw [h, Functor.map_zero]
  · exact Quot.out_eq f

lemma liftQuotHom_zero {X Y : A} {f : F.proj.F.obj X ⟶ F.proj.F.obj Y} (h : f = 0) :
    F.liftQuotHom f = 0 := by
  unfold liftQuotHom; rw [ite_eq_left h]

namespace SymLift

variable (N) in
/-- Lifting a complex `C` of `A/U`, bounded above, with a chain map `φ : C^{N-*} ⟶ C`: choose
lifts `d̃`, `φ̃` (plan (L1-ii); `A/U` is full on objects and morphisms). -/
@[simps]
def ofQuot (C : ChainComplex F.quot ℤ) (φ : dualComplex F.quot.inv N C ⟶ C) (top : ℤ)
    (hC : ∀ i j, top < i → C.d i j = 0) : F.SymLift N where
  X r := (C.X r).as
  d i j := F.liftQuotHom (C.d i j)
  shape i j h := F.liftQuotHom_zero (C.shape i j h)
  d_comp_d i j k := by
    simpa using (F.proj_map_eq_iff (F.liftQuotHom (C.d i j) ≫ F.liftQuotHom (C.d j k)) 0).mp
      (by erw [Functor.map_comp, map_liftQuotHom, map_liftQuotHom, C.d_comp_d, Functor.map_zero])
  top := top
  d_eq_zero i j h := F.liftQuotHom_zero (hC i j h)
  φ r := F.liftQuotHom (φ.f r)
  comm r r' := by
    erw [← F.proj_map_eq_iff, Functor.map_comp, Functor.map_comp, Casc.map_units_smul,
      F.proj.map_star, map_liftQuotHom, map_liftQuotHom, map_liftQuotHom, map_liftQuotHom]
    exact φ.comm r r'

variable {F}

/-- The represented complex of `ofQuot` is `C` (identity components). -/
def ofQuotIso (C : ChainComplex F.quot ℤ) (φ : dualComplex F.quot.inv N C ⟶ C) (top : ℤ)
    (hC : ∀ i j, top < i → C.d i j = 0) : (ofQuot F N C φ top hC).quotComplex ≅ C :=
  Hom.isoOfComponents (fun r ↦ Iso.refl _) (fun i j _ ↦ by
    simp only [Iso.refl_hom, ofQuot_d]
    erw [id_comp, map_liftQuotHom, comp_id])

lemma ofQuot_quotSym (C : ChainComplex F.quot ℤ) (φ : dualComplex F.quot.inv N C ⟶ C) (top : ℤ)
    (hC : ∀ i j, top < i → C.d i j = 0) :
    (ofQuot F N C φ top hC).quotSym =
      dualHom F.quot.inv N (ofQuotIso C φ top hC).inv ≫ φ ≫ (ofQuotIso C φ top hC).inv := by
  ext r
  simp only [ofQuotIso, comp_f, dualHom_f, quotSym_f, ofQuot_φ]
  erw [F.quot.inv.star_id, id_comp, comp_id, map_liftQuotHom]

namespace Cascade

variable {L : F.SymLift N} (c : L.Cascade)

/-- The strict structure `φ''_s = (φ'' + Tφ'')/2` on `C''`. -/
def liftSym : dualComplex A.inv N c.complex ⟶ c.complex := symmetrize A.inv N c.sym

lemma isStrictSymm_liftSym : IsStrictSymm A.inv N c.liftSym := isStrictSymm_symmetrize _

/-- If `[φ̃]` is strictly symmetric in `A/U`, `quotIso` carries `φ''_s` to it. -/
theorem quot_liftSym (h : IsStrictSymm F.quot.inv N L.quotSym) :
    dualHom F.quot.inv N c.quotIso.hom ≫
      (F.proj : InvFunctor A.inv F.quot.inv).mapDual c.liftSym ≫ c.quotIso.hom = L.quotSym := by
  have := F.proj_linear
  have hT : dualHom F.quot.inv N c.quotIso.hom ≫
      transposeHom F.quot.inv N ((F.proj : InvFunctor A.inv F.quot.inv).mapDual c.sym) ≫
        c.quotIso.hom = L.quotSym := by
    rw [← transposeHom_comp, c.quot_sym, h]
  rw [liftSym, Casc.mapDual_symmetrize, symmetrize]
  simp only [Linear.smul_comp, Linear.comp_smul, add_comp, comp_add, c.quot_sym, hT]
  rw [← two_smul ℚ L.quotSym, smul_smul]
  norm_num

end Cascade

end SymLift

/-- **Honest strict lift** (plan (L1-ii)).  A strictly symmetric complex `(C, φ)` of `A/U`,
bounded above, is the image of an honest strictly symmetric complex `(C'', φ'')` of `A`: an
isomorphism `e : F(C'') ≅ C` carries `F φ''` to `φ`.  Here `C'' = (U_σ, ιU d̃ πU)` for a self-dual
cascade `σ` (`SymLift.Cascade.complex`); `d''` and `φ''` vanish wherever `d` and `φ` do, so
support conditions (e.g. a degree truncation idempotent onto `[0, N]`) transfer to `C''`. -/
theorem exists_strictLift (C : ChainComplex F.quot ℤ) (φ : dualComplex F.quot.inv N C ⟶ C)
    (hφ : IsStrictSymm F.quot.inv N φ) (top : ℤ) (hC : ∀ i j, top < i → C.d i j = 0) :
    ∃ (C'' : ChainComplex A ℤ) (φ'' : dualComplex A.inv N C'' ⟶ C'')
      (e : (F.proj : InvFunctor A.inv F.quot.inv).mapC C'' ≅ C),
      IsStrictSymm A.inv N φ'' ∧
      dualHom F.quot.inv N e.hom ≫ (F.proj : InvFunctor A.inv F.quot.inv).mapDual φ'' ≫ e.hom =
        φ ∧ (∀ i j, C.d i j = 0 → C''.d i j = 0) ∧ ∀ r, φ.f r = 0 → φ''.f r = 0 := by
  set L := SymLift.ofQuot F N C φ top hC
  set e₀ := SymLift.ofQuotIso C φ top hC
  have hq : L.quotSym = dualHom F.quot.inv N e₀.inv ≫ φ ≫ e₀.inv := SymLift.ofQuot_quotSym ..
  have hL : IsStrictSymm F.quot.inv N L.quotSym := hq ▸ hφ.conj e₀.inv
  have hφ₀ : ∀ r, φ.f r = 0 → φ.f (N - r) = 0 := fun r h ↦ by
    have h' : φ.f (N - (N - r)) = 0 := by rw [show N - (N - r) = r by omega]; exact h
    rw [← show transposeHom _ N φ = φ from hφ, transposeHom_f, h', StrictInvolution.star_zero,
      zero_comp, smul_zero]
  refine ⟨L.cascade.complex, L.cascade.liftSym, L.cascade.quotIso ≪≫ e₀,
    L.cascade.isStrictSymm_liftSym, ?_, fun i j h ↦ L.cascade.complex_d_eq_zero
      (F.liftQuotHom_zero h), fun r h ↦ ?_⟩
  swap
  · simp only [SymLift.Cascade.liftSym, symmetrize, HomologicalComplex.smul_f_apply,
      HomologicalComplex.add_f_apply, transposeHom_f, SymLift.Cascade.sym_f]
    rw [show L.φ r = 0 from F.liftQuotHom_zero h,
      show L.φ (N - r) = 0 from F.liftQuotHom_zero (hφ₀ r h)]
    simp
  have key := dualHom F.quot.inv N e₀.hom ≫= (L.cascade.quot_liftSym hL =≫ e₀.hom)
  simp only [assoc] at key
  rw [Iso.trans_hom, dualHom_comp]
  simp only [assoc]
  rw [key, hq]
  simp only [assoc, Iso.inv_hom_id, comp_id]
  rw [← assoc, ← dualHom_comp, Iso.inv_hom_id, dualHom_id, id_comp]

end KaroubiFiltration

end

end HSFormal.LTheory

end

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.NegK
section _Consolidated_003

@[expose] public section

/-!
# `NegK`: vanishing of `K₋ₖ(B)` for `k ≥ 1` (input of lower-L modules 21–23)

`blueprint/lower-L-construction.md` §3.2 "H5 from NegK" and `blueprint/negK.md` §1.

* `KarStablyFree e F F'`: `(M, e) ⊕ F ≅ F'` in the Karoubi envelope, in the Kar convention of
  `SymPoincare` (objects are pairs `(X, e)`, morphisms `f` with `e f e' = f`), with `⊕` the
  biproduct `M ⊞ F` of the underlying category carrying the idempotent `e ⊞ 1`.
  `KarAbsorbs e F := KarStablyFree e F F`.
* `NegK B`: for every `k ≥ 1`, every object of `Kar (C_ℤ^{∘k} B)` is absorbed by a free object:
  `P ⊕ F ≅ F`.  `negK_iff_karoubi` restates it verbatim in mathlib's Karoubi envelope:
  `∀ k ≥ 1, ∀ P : Karoubi (B.czIter k), ∃ F, P ⊞ F ≅ F`.
* `NegKStablyFree B`: the form `P ⊕ F ≅ F'` of `negK.md` §1 (`NegKAt`); `NegK.stablyFree`.
  The Wall trick (`Model/Wall.lean`) only needs this weaker form.

**Faithfulness.**  In the Grothendieck group of the split-exact category `Kar A`, `[P] = 0` iff
`P ⊕ Q ≅ Q` for some `Q`; adding the complement `Q' = (X, 1 - q)` of `Q = (X, q)` gives
`P ⊕ (X, 1) ≅ (X, 1)`.  So `NegK B` is exactly `K₀(Kar C_ℤ^{∘k} B) = 0` for all `k ≥ 1`, which is
`K₋ₖ(B) = 0` for `k ≥ 1` by [PW85]/[Ped84] applied one `C_ℤ` at a time (`negK.md` §2.2(a)).
`NegKStablyFree B` says that `[P]` lies in the image of `K₀(C_ℤ^{∘k} B)`; that image is `0` by the
Eilenberg swindle in `C_ℤ` (`X ⊕ Σ ≅ Σ`, `Σ = ⊞_{n ≥ 0} tⁿX` on each half line), so for `k ≥ 1`
the two forms are equivalent (not formalized: only `NegK → NegKStablyFree` is used).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive Idempotents

noncomputable section

universe v u

section KarStable

variable {V : Type u} [Category.{v} V] [Preadditive V] [HasBinaryBiproducts V]

/-- `(M, e) ⊕ F ≅ F'` in the Karoubi envelope `Kar V`: Kar-morphisms
`u : (M ⊞ F, e ⊞ 1) ⟶ (F', 1)` and `v` back with `u v = e ⊞ 1` and `v u = 1` (the Kar conditions
`(e ⊞ 1) u = u` and `v (e ⊞ 1) = v` follow). -/
def KarStablyFree {M : V} (e : M ⟶ M) (F F' : V) : Prop :=
  ∃ (u : M ⊞ F ⟶ F') (v : F' ⟶ M ⊞ F), u ≫ v = biprod.map e (𝟙 F) ∧ v ≫ u = 𝟙 F'

/-- `(M, e) ⊕ F ≅ F` in `Kar V`: the free object `F` absorbs `(M, e)`. -/
def KarAbsorbs {M : V} (e : M ⟶ M) (F : V) : Prop :=
  KarStablyFree e F F

end KarStable

/-- **`NegK`** (`blueprint/lower-L-construction.md` §3.2): for every `k ≥ 1` and every object
`P = (M, e)` of `Kar (C_ℤ^{∘k} B)` there is a free object `F` (an object of `C_ℤ^{∘k} B`) with
`P ⊕ F ≅ F`, i.e. `K₀(Kar C_ℤ^{∘k} B) = K₋ₖ(B) = 0`.  Level `k = 0` is excluded (it is false
for `ℚ[G]`, `G ≠ 1`, `negK.md` §2.1). -/
def NegK (B : InvCat) : Prop :=
  ∀ k : ℕ, 1 ≤ k → ∀ (M : B.czIter k) (e : M ⟶ M), e ≫ e = e →
    ∃ F : B.czIter k, KarAbsorbs e F

/-- The stably-free form of `negK.md` §1 (`NegKAt`): `P ⊕ F ≅ F'` with free `F`, `F'`. -/
def NegKStablyFree (B : InvCat) : Prop :=
  ∀ k : ℕ, 1 ≤ k → ∀ (M : B.czIter k) (e : M ⟶ M), e ≫ e = e →
    ∃ F F' : B.czIter k, KarStablyFree e F F'

lemma NegK.stablyFree {B : InvCat} (h : NegK B) : NegKStablyFree B := fun k hk M e he ↦
  let ⟨F, hF⟩ := h k hk M e he
  ⟨F, F, hF⟩

/-! ### The same statement in mathlib's Karoubi envelope -/

section Karoubi

variable {V : Type u} [Category.{v} V] [Preadditive V] [HasBinaryBiproducts V]
  [HasFiniteBiproducts V]

/-- Binary biproducts of `Karoubi V` (from mathlib's finite biproducts). -/
local instance : HasBinaryBiproducts (Karoubi V) := hasBinaryBiproducts_of_finite_biproducts _

/-- The explicit sum `(P.X ⊞ F, P.p ⊞ 1)` of `P` and the free object `F` in `Karoubi V`. -/
@[simps]
def karSumBicone (P : Karoubi V) (F : V) : BinaryBicone P ((toKaroubi V).obj F) where
  pt := ⟨P.X ⊞ F, biprod.map P.p (𝟙 F), by ext <;> simp⟩
  fst := ⟨biprod.fst ≫ P.p, by simp⟩
  snd := ⟨biprod.snd, by simp⟩
  inl := ⟨P.p ≫ biprod.inl, by simp⟩
  inr := ⟨biprod.inr, by simp⟩
  inl_fst := by ext; simp
  inl_snd := by ext; simp
  inr_fst := by ext; simp
  inr_snd := by ext; simp

/-- `karSumBicone` is a biproduct in `Karoubi V`. -/
def karSumBiconeIsBilimit (P : Karoubi V) (F : V) : (karSumBicone P F).IsBilimit :=
  isBinaryBilimitOfTotal _ (by
    ext
    change (biprod.fst ≫ P.p) ≫ P.p ≫ biprod.inl + biprod.snd ≫ biprod.inr =
      biprod.map P.p (𝟙 F)
    rw [Category.assoc, P.idem_assoc, biprod.map_eq, Category.id_comp]
    rfl)

/-- `KarStablyFree` is `P ⊞ F ≅ F'` in mathlib's `Karoubi V`. -/
theorem karStablyFree_iff (P : Karoubi V) (F F' : V) :
    KarStablyFree P.p F F' ↔ Nonempty (P ⊞ (toKaroubi V).obj F ≅ (toKaroubi V).obj F') := by
  let i₀ := biprod.uniqueUpToIso _ _ (karSumBiconeIsBilimit P F)
  constructor
  · rintro ⟨u, v, huv, hvu⟩
    have hu : biprod.map P.p (𝟙 F) ≫ u = u := by rw [← huv, assoc, hvu, comp_id]
    have hv : v ≫ biprod.map P.p (𝟙 F) = v := by rw [← huv, ← assoc, hvu, id_comp]
    exact ⟨i₀.symm ≪≫
      { hom := ⟨u, by change biprod.map P.p (𝟙 F) ≫ u ≫ 𝟙 F' = u; rw [Category.comp_id, hu]⟩
        inv := ⟨v, by change 𝟙 F' ≫ v ≫ biprod.map P.p (𝟙 F) = v; rw [Category.id_comp, hv]⟩
        hom_inv_id := by ext; exact huv
        inv_hom_id := by ext; exact hvu }⟩
  · rintro ⟨i⟩
    let j := i₀ ≪≫ i
    refine ⟨j.hom.f, j.inv.f, ?_, ?_⟩
    · erw [← Karoubi.comp_f, j.hom_inv_id, Karoubi.id_f]; rfl
    · erw [← Karoubi.comp_f, j.inv_hom_id, Karoubi.id_f]; rfl

/-- **`NegK` in mathlib's Karoubi envelope**: for every `k ≥ 1` and every object `P` of
`Karoubi (C_ℤ^{∘k} B)` there is `F : C_ℤ^{∘k} B` with `P ⊞ F ≅ F`. -/
theorem negK_iff_karoubi (B : InvCat) :
    NegK B ↔ ∀ k : ℕ, 1 ≤ k → ∀ P : Karoubi (B.czIter k), ∃ F : B.czIter k,
      Nonempty (P ⊞ (toKaroubi _).obj F ≅ (toKaroubi _).obj F) := by
  constructor
  · intro h k hk P
    obtain ⟨F, hF⟩ := h k hk P.X P.p P.idem
    exact ⟨F, (karStablyFree_iff P F F).mp hF⟩
  · intro h k hk M e he
    obtain ⟨F, hF⟩ := h k hk ⟨M, e, he⟩
    exact ⟨F, (karStablyFree_iff ⟨M, e, he⟩ F F).mpr hF⟩

end Karoubi

end

end HSFormal.LTheory

end

end _Consolidated_003

-- Source: HSFormal.LTheory.Model.NegK.High.Laurent
section _Consolidated_004

@[expose] public section

/-!
# Laurent extensions of additive categories (NegKHigh, module N1)

`blueprint/negK-high.md` §2 "Laurent extension", §7 row N1; review `negK-high-review.md` GAP G2.

**Bundling (fix G2).**  `AddCat` bundles a type with a category, preadditive and finite biproduct
structure (`AddStr`).  Instance search cannot unfold a recursion on a variable `l`, so the
iterated extension `Lpow l D` is again an `AddCat` and all instances on `(Lpow l D).carrier` are
the bundled ones (`AddCat.category`, ...).

**Same objects.**  `Laurent D` has *the same carrier* as `D` (only the morphisms change), and so
does `Lpow l D`, definitionally for every `l`:
* `Lpow_carrier : (Lpow l D).carrier = D.carrier` is `rfl`;
* the frozen unfoldings `Lpow_zero : Lpow 0 D = D` and `Lpow_succ : Lpow (l+1) D = Lpow l (Laurent D)`
  are `rfl` (the newest variable is the innermost one);
* `Lpow.map l F` and `Lpow.incl l D` act on objects by `F.obj` resp. the identity, again
  definitionally (`Lpow.map_obj`, `Lpow.incl_obj` are `rfl`).

Hence an object of `Lpow l Y.cz` *is* an object of `Y.cz` (supports, cuts, half-line membership
apply verbatim), and `Kar(Lpow l (Laurent Y)) = Kar(Lpow (l+1) Y)` holds by `rfl`.

**Hom types and transparency.**  Since the carriers coincide, a type ascription `(X : Lpow l D)`
does *not* select the category structure.  Morphisms in a given bundled category are written
`D.Mor X Y` (`AddCat.Mor`, an abbreviation for `@Quiver.Hom D.carrier _ X Y`), e.g.
`(Lpow l D).Mor X Y`; identities `D.idMor X` (`𝟙 X` takes the category from the type of `X`).
`Laurent`, `Lpow` and `LpowStr` are `@[instance_reducible]`: type class search and `rw`/`simp`
see `(Lpow l D).carrier = D.carrier` (so objects of either type can be used in hom types of
either category) and identify the instances of `Lpow (l+1) D` and `Lpow l (Laurent D)`, while
discrimination-tree keys keep the categories apart.  The functors `Laurent.incl`, `Laurent.map`,
`Lpow.incl`, `Lpow.map` are `@[instance_reducible]` too (their `obj` unfolds when implicit arguments
are compared).  A unification hint (`toAddCat_carrier_hint`) lets `Lpow.map l Φ.F` elaborate for a
functor `Φ` of `InvCat`s.

**Contents.**
* `Laurent D`: `Hom(X, Y) = ℤ →₀ Hom_D(X, Y)` with convolution; `Laurent.coeff`, `Laurent.single`,
  `Laurent.ext`, `Laurent.coeff_comp`, `Laurent.incl` (degree `0`, faithful), the monomials
  `Laurent.T n` (central, `T m ≫ T n = T (m + n)`, `T 0 = 𝟙`), `Laurent.map F` (coefficientwise,
  additive, `Laurent.map_comp`/`map_id`), `Laurent.mapNatTrans`, `Laurent.fullyFaithfulMap`.
* `Lpow l D`, `Lpow.map l F`, `Lpow.incl l D`, `Lpow.mapNatTrans`, `Lpow.mapNatIso`,
  `Lpow.mapIdIso`, `Lpow.mapCompIso`, `Lpow.fullyFaithfulMap`, `Lpow.extend` (the old variables
  `L^l D ⥤ L^{l+1} D`), `Lpow.w` (powers of the newest variable, central), and the coefficient
  calculus `Lpow.coeff γ` (`γ : Fin l → ℤ`, `γ 0` the newest variable): `Lpow.ext`,
  `coeff_incl`, `coeff_incl_comp`, `coeff_comp_incl`, `coeff_map`, `coeff_comp_mem`
  (coefficients of a composite lie in every additive submonoid containing all products of
  coefficients), `finite_coeff_support`, `exists_bound_coeff`.
* `LaurentPos D` (`L⁺ D`): the Laurent morphisms without negative coefficients, with the faithful
  inclusion `LaurentPos.incl D : L⁺ D ⥤ L D` and `LaurentPos.coeff_incl_map_neg`.
* `InvCat.toAddCat` (a coercion): the underlying bundled additive category of an `InvCat`, with
  `Lpow 0 ↑Y = ↑Y` and instances definitionally those of `Y`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive

noncomputable section

universe v u v' u' v'' u''

/-! ### Bundled additive categories -/

/-- An additive category structure (category, preadditive, finite biproducts) on a fixed type. -/
structure AddStr (α : Type u) where
  [cat : Category.{v} α]
  [preadd : Preadditive α]
  [biprod : HasFiniteBiproducts α]

/-- A bundled additive category (preadditive with finite biproducts). -/
structure AddCat where
  /-- The objects. -/
  carrier : Type u
  /-- The additive structure. -/
  str : AddStr.{v} carrier

namespace AddCat

instance : CoeSort AddCat.{v, u} (Type u) := ⟨carrier⟩

instance category (D : AddCat.{v, u}) : Category.{v} D.carrier := D.str.cat

instance preadditive (D : AddCat.{v, u}) : Preadditive D.carrier := D.str.preadd

instance hasFiniteBiproducts (D : AddCat.{v, u}) : HasFiniteBiproducts D.carrier := D.str.biprod

instance hasBinaryBiproducts (D : AddCat.{v, u}) : HasBinaryBiproducts D.carrier :=
  hasBinaryBiproducts_of_finite_biproducts _

/-- Morphisms of the bundled category `D`, between objects given in any type definitionally equal
to `D.carrier` (e.g. objects of `Lpow l D` or `Laurent D`). -/
abbrev Mor (D : AddCat.{v, u}) (X Y : D.carrier) : Type v := X ⟶ Y

/-- The identity of `X` in `D`, for `X` given in a type definitionally equal to `D.carrier`
(`𝟙 X` selects the category structure from the type of `X`). -/
abbrev idMor (D : AddCat.{v, u}) (X : D.carrier) : D.Mor X X := 𝟙 X

/-- The bundled additive category of a type with instances. -/
abbrev of (α : Type u) [Category.{v} α] [Preadditive α] [HasFiniteBiproducts α] :
    AddCat.{v, u} :=
  ⟨α, {}⟩

lemma of_carrier (α : Type u) [Category.{v} α] [Preadditive α] [HasFiniteBiproducts α] :
    (of α).carrier = α := rfl

/-- `AddCat` is determined by its fields (structure eta). -/
lemma eta (D : AddCat.{v, u}) : (⟨D.carrier, D.str⟩ : AddCat.{v, u}) = D := rfl

end AddCat

/-- The underlying bundled additive category of an `InvCat`.  Instance-reducible: instances on its
carrier are found as the bundled ones (`AddCat.category ↑Y`, so generic `AddCat` instances and
lemmas apply), and they unfold to those of `Y` during instance search and `rw`/`simp`. -/
@[coe, instance_reducible]
def InvCat.toAddCat (Y : InvCat) : AddCat.{0, 0} := ⟨Y.carrier, {}⟩

instance : Coe InvCat AddCat.{0, 0} := ⟨InvCat.toAddCat⟩

lemma InvCat.toAddCat_carrier (Y : InvCat) : (Y : AddCat.{0, 0}).carrier = Y.carrier := rfl

/-- Unification hint: `AddCat.carrier ?D =?= Y.carrier` is solved by `?D := ↑Y`, so that functors
`Φ.F : Y.carrier ⥤ B.carrier` of `InvCat`s can be passed to `Laurent.map`/`Lpow.map` without
naming the bundled categories. -/
unif_hint toAddCat_carrier_hint (D : AddCat.{0, 0}) (Y : InvCat) where
  D =?= InvCat.toAddCat Y
  ⊢ AddCat.carrier D =?= InvCat.carrier Y

/-! ### The Laurent extension -/

namespace Laurent

variable {D : AddCat.{v, u}}

/-- Convolution of Laurent coefficient families: `(f * g)_n = ∑_{i + j = n} f_i ≫ g_j`. -/
def conv {X Y Z : D} : (ℤ →₀ D.Mor X Y) →+ (ℤ →₀ D.Mor Y Z) →+ (ℤ →₀ D.Mor X Z) :=
  Finsupp.liftAddHom fun i ↦
    (Finsupp.liftAddHom fun j ↦
      ((Preadditive.compHom : D.Mor X Y →+ D.Mor Y Z →+ D.Mor X Z).compr₂
        (Finsupp.singleAddHom (i + j))).flip).flip

lemma conv_single_single {X Y Z : D} (i j : ℤ) (a : D.Mor X Y) (b : D.Mor Y Z) :
    conv (Finsupp.single i a) (Finsupp.single j b) = Finsupp.single (i + j) (a ≫ b) := by
  simp [conv]; rfl

lemma conv_assoc {X Y Z T : D} (f : ℤ →₀ D.Mor X Y) (g : ℤ →₀ D.Mor Y Z) (h : ℤ →₀ D.Mor Z T) :
    conv (conv f g) h = conv f (conv g h) := by
  induction f using Finsupp.induction_linear with
  | zero => simp
  | add f f' hf hf' => simp only [map_add, AddMonoidHom.add_apply, hf, hf']
  | single i a =>
    induction g using Finsupp.induction_linear with
    | zero => simp
    | add g g' hg hg' => simp only [map_add, AddMonoidHom.add_apply, hg, hg']
    | single j b =>
      induction h using Finsupp.induction_linear with
      | zero => simp
      | add h h' hh hh' => simp only [map_add, hh, hh']
      | single k c => simp only [conv_single_single, assoc, add_assoc]

lemma conv_single_zero_left {X Y Z : D} (a : D.Mor X Y) (g : ℤ →₀ D.Mor Y Z) :
    conv (Finsupp.single 0 a) g = g.mapRange (fun b ↦ a ≫ b) (comp_zero) := by
  induction g using Finsupp.induction_linear with
  | zero => simp
  | add g g' hg hg' =>
    rw [map_add, hg, hg', Finsupp.mapRange_add (fun _ _ ↦ comp_add _ _ _ _ _ _)]
  | single j b => rw [conv_single_single, zero_add, Finsupp.mapRange_single]

lemma conv_single_zero_right {X Y Z : D} (f : ℤ →₀ D.Mor X Y) (b : D.Mor Y Z) :
    conv f (Finsupp.single 0 b) = f.mapRange (fun a ↦ a ≫ b) (zero_comp) := by
  induction f using Finsupp.induction_linear with
  | zero => simp
  | add f f' hf hf' =>
    rw [map_add, AddMonoidHom.add_apply, hf, hf',
      Finsupp.mapRange_add (fun _ _ ↦ add_comp _ _ _ _ _ _)]
  | single i a => rw [conv_single_single, add_zero, Finsupp.mapRange_single]

lemma conv_apply_sum {X Y Z : D} (f : ℤ →₀ D.Mor X Y) (g : ℤ →₀ D.Mor Y Z) (n : ℤ) :
    conv f g n = f.sum fun i a ↦ a ≫ g (n - i) := by
  induction f using Finsupp.induction_linear with
  | zero => simp
  | add f f' hf hf' =>
    rw [map_add, AddMonoidHom.add_apply, Finsupp.add_apply, hf, hf',
      Finsupp.sum_add_index' (fun _ ↦ zero_comp) (fun _ _ _ ↦ add_comp _ _ _ _ _ _)]
  | single i a =>
    rw [Finsupp.sum_single_index zero_comp]
    induction g using Finsupp.induction_linear with
    | zero => simp
    | add g g' hg hg' => rw [map_add, Finsupp.add_apply, hg, hg', Finsupp.add_apply, comp_add]
    | single j b =>
      rw [conv_single_single, Finsupp.single_apply, Finsupp.single_apply]
      by_cases h : i + j = n
      · rw [ite_eq_left h, ite_eq_left (by omega)]
      · rw [ite_eq_right h, ite_eq_right (by omega), comp_zero]

/-- The coefficients of a convolution, summed over any window containing the support of the left
factor. -/
lemma conv_apply {X Y Z : D} (f : ℤ →₀ D.Mor X Y) (g : ℤ →₀ D.Mor Y Z) (n : ℤ) (s : Finset ℤ)
    (hs : f.support ⊆ s) : conv f g n = ∑ i ∈ s, f i ≫ g (n - i) := by
  rw [conv_apply_sum, Finsupp.sum_of_support_subset f hs (fun i a ↦ a ≫ g (n - i))
    fun _ _ ↦ zero_comp]

variable (D) in
/-- Type synonym carrying the Laurent category structure during its construction (internal; use
`Laurent D`). -/
def Obj : Type u := D.carrier

/-- The Laurent category structure (internal; use `Laurent D`). -/
@[instance_reducible]
def categoryObj : Category.{v} (Obj D) where
  Hom (X Y : D) := ℤ →₀ D.Mor X Y
  id (X : D) := Finsupp.single 0 (𝟙 X)
  comp {X Y Z : D} f g := conv f g
  id_comp {X Y : D} f := by
    rw [conv_single_zero_left]
    ext n
    simp
  comp_id {X Y : D} f := by
    rw [conv_single_zero_right]
    ext n
    simp
  assoc {X Y Z T : D} f g h := conv_assoc f g h

attribute [local instance] categoryObj

/-- The Laurent preadditive structure (internal). -/
@[instance_reducible]
def preadditiveObj : Preadditive (Obj D) where
  homGroup (X Y : D) := inferInstanceAs (AddCommGroup (ℤ →₀ D.Mor X Y))
  add_comp {X Y Z : D} (f f' : ℤ →₀ D.Mor X Y) (g : ℤ →₀ D.Mor Y Z) :=
    DFunLike.congr_fun (map_add conv f f') g
  comp_add {X Y Z : D} (f : ℤ →₀ D.Mor X Y) (g g' : ℤ →₀ D.Mor Y Z) := map_add (conv f) g g'

attribute [local instance] preadditiveObj

/-- The degree-`0` inclusion (internal). -/
@[instance_reducible]
def inclObj : D.carrier ⥤ Obj D where
  obj X := X
  map f := Finsupp.single 0 f
  map_id _ := rfl
  map_comp f g := by
    change _ = conv _ _
    rw [conv_single_single, add_zero]

instance : (inclObj (D := D)).Additive where
  map_add := Finsupp.single_add _ _ _

lemma hasBinaryBiproducts_obj : HasBinaryBiproducts (Obj D) :=
  ⟨fun (X Y : D) ↦ HasBinaryBiproduct.mk
    { bicone := inclObj.mapBinaryBicone (BinaryBiproduct.bicone X Y)
      isBilimit := isBinaryBilimitOfTotal _ <| by
        change conv (Finsupp.single 0 (biprod.fst : D.Mor (X ⊞ Y) X))
            (Finsupp.single 0 (biprod.inl : D.Mor X (X ⊞ Y))) +
          conv (Finsupp.single 0 (biprod.snd : D.Mor (X ⊞ Y) Y))
            (Finsupp.single 0 (biprod.inr : D.Mor Y (X ⊞ Y))) = Finsupp.single 0 (𝟙 (X ⊞ Y))
        rw [conv_single_single, conv_single_single, ← Finsupp.single_add, add_zero,
          biprod.total] }⟩

open ZeroObject in
lemma hasFiniteBiproducts_obj : HasFiniteBiproducts (Obj D) := by
  have := hasBinaryBiproducts_obj (D := D)
  have : HasZeroObject (Obj D) :=
    ⟨⟨inclObj.obj (0 : D.carrier), inclObj.map_isZero (isZero_zero _)⟩⟩
  exact hasFiniteBiproducts_of_binary

variable (D) in
/-- The Laurent additive structure on `D.carrier` (internal; use `Laurent D`). -/
def str : AddStr.{v} D.carrier :=
  @AddStr.mk (Obj D) categoryObj preadditiveObj hasFiniteBiproducts_obj

end Laurent

/-- **The Laurent extension** `L D` of an additive category `D`: the same objects, and
`Hom_{L D}(X, Y) = ℤ →₀ Hom_D(X, Y)` with convolution `(f ≫ g)_n = ∑_{i + j = n} f_i ≫ g_j`. -/
@[instance_reducible]
def Laurent (D : AddCat.{v, u}) : AddCat.{v, u} := ⟨D.carrier, Laurent.str D⟩


namespace Laurent

variable {D : AddCat.{v, u}} {D' : AddCat.{v', u'}} {D'' : AddCat.{v'', u''}}
  {X Y Z : Laurent D}

lemma carrier_eq (D : AddCat.{v, u}) : (Laurent D).carrier = D.carrier := rfl

/-- Laurent morphisms are finitely supported families of coefficients. -/
def toFinsupp : (Laurent D).Mor X Y ≃+ (ℤ →₀ D.Mor X Y) := AddEquiv.refl _

lemma toFinsupp_comp (f : (Laurent D).Mor X Y) (g : (Laurent D).Mor Y Z) :
    toFinsupp (f ≫ g) = conv (toFinsupp f) (toFinsupp g) := rfl

lemma toFinsupp_id (X : Laurent D) : toFinsupp (𝟙 X) = Finsupp.single 0 (D.idMor X) := rfl

/-- The coefficient of `wⁿ`. -/
def coeff (n : ℤ) : (Laurent D).Mor X Y →+ D.Mor X Y :=
  (Finsupp.applyAddHom n).comp toFinsupp.toAddMonoidHom

lemma coeff_apply (n : ℤ) (f : (Laurent D).Mor X Y) : coeff n f = toFinsupp f n := rfl

@[ext]
lemma ext {f g : (Laurent D).Mor X Y} (h : ∀ n, coeff n f = coeff n g) : f = g :=
  toFinsupp.injective (Finsupp.ext h)

/-- The support of a Laurent morphism. -/
def support (f : (Laurent D).Mor X Y) : Finset ℤ := (toFinsupp f).support

lemma mem_support_iff {f : (Laurent D).Mor X Y} {n : ℤ} : n ∈ support f ↔ coeff n f ≠ 0 :=
  Finsupp.mem_support_iff

lemma coeff_eq_zero_of_notMem_support {f : (Laurent D).Mor X Y} {n : ℤ} (h : n ∉ support f) :
    coeff n f = 0 :=
  Finsupp.notMem_support_iff.mp h

/-- The monomial `a wⁿ`. -/
def single (n : ℤ) (a : D.Mor X Y) : (Laurent D).Mor X Y := toFinsupp.symm (Finsupp.single n a)

lemma coeff_single (n m : ℤ) (a : D.Mor X Y) :
    coeff m (single n a) = if n = m then a else 0 :=
  Finsupp.single_apply

@[simp] lemma coeff_single_self (n : ℤ) (a : D.Mor X Y) : coeff n (single n a) = a :=
  Finsupp.single_eq_same

lemma coeff_single_ne {n m : ℤ} (h : n ≠ m) (a : D.Mor X Y) : coeff m (single n a) = 0 :=
  Finsupp.single_eq_of_ne' h

@[simp] lemma single_zero (n : ℤ) : single n (0 : D.Mor X Y) = 0 := by
  simp [single]

lemma single_add (n : ℤ) (a b : D.Mor X Y) : single n (a + b) = single n a + single n b := by
  simp [single, Finsupp.single_add]

lemma single_neg (n : ℤ) (a : D.Mor X Y) : single n (-a) = -single n a := by
  simp [single]

lemma single_sub (n : ℤ) (a b : D.Mor X Y) : single n (a - b) = single n a - single n b := by
  simp [single, Finsupp.single_sub]

/-- Induction on Laurent morphisms: monomials and sums. -/
@[elab_as_elim]
lemma induction_linear {motive : (Laurent D).Mor X Y → Prop} (f : (Laurent D).Mor X Y)
    (zero : motive 0) (add : ∀ f g, motive f → motive g → motive (f + g))
    (single : ∀ n a, motive (single n a)) : motive f := by
  obtain ⟨f, rfl⟩ := toFinsupp.symm.surjective f
  induction f using Finsupp.induction_linear with
  | zero => exact zero
  | add f g hf hg => rw [map_add]; exact add _ _ hf hg
  | single n a => exact single n a

lemma single_comp_single (m n : ℤ) (a : D.Mor X Y) (b : D.Mor Y Z) :
    single m a ≫ single n b = single (m + n) (a ≫ b) :=
  conv_single_single m n a b

lemma id_eq_single (X : Laurent D) : 𝟙 X = single 0 (D.idMor X) := rfl

@[simp] lemma coeff_zero (n : ℤ) : coeff n (0 : (Laurent D).Mor X Y) = 0 := rfl

lemma coeff_add (n : ℤ) (f g : (Laurent D).Mor X Y) : coeff n (f + g) = coeff n f + coeff n g :=
  map_add _ _ _

lemma coeff_sub (n : ℤ) (f g : (Laurent D).Mor X Y) : coeff n (f - g) = coeff n f - coeff n g :=
  map_sub _ _ _

lemma coeff_neg (n : ℤ) (f : (Laurent D).Mor X Y) : coeff n (-f) = -coeff n f :=
  map_neg _ _

lemma coeff_sum {ι : Type*} (s : Finset ι) (n : ℤ) (f : ι → (Laurent D).Mor X Y) :
    coeff n (∑ i ∈ s, f i) = ∑ i ∈ s, coeff n (f i) :=
  map_sum _ _ _

/-- **Coefficients of a composite**, summed over any window containing the support of the left
factor. -/
lemma coeff_comp (f : (Laurent D).Mor X Y) (g : (Laurent D).Mor Y Z) (n : ℤ) (s : Finset ℤ)
    (hs : support f ⊆ s) : coeff n (f ≫ g) = ∑ i ∈ s, coeff i f ≫ coeff (n - i) g :=
  conv_apply _ _ n s hs

/-- Coefficients of a composite lie in every additive submonoid containing all products of
coefficients. -/
lemma coeff_comp_mem (f : (Laurent D).Mor X Y) (g : (Laurent D).Mor Y Z)
    (S : AddSubmonoid (D.Mor X Z)) (h : ∀ i j, coeff i f ≫ coeff j g ∈ S) (n : ℤ) :
    coeff n (f ≫ g) ∈ S := by
  rw [coeff_comp f g n _ subset_rfl]
  exact S.sum_mem fun i _ ↦ h _ _

lemma coeff_id (n : ℤ) (X : Laurent D) :
    coeff n (𝟙 X) = if (0 : ℤ) = n then D.idMor X else 0 :=
  coeff_single 0 n _

/-! #### The degree-`0` inclusion -/

variable (D) in
/-- The degree-`0` inclusion `ι : D ⥤ L D` (identity on objects). -/
@[instance_reducible]
def incl : D.carrier ⥤ (Laurent D).carrier := inclObj

@[simp] lemma incl_obj (X : D) : (incl D).obj X = X := rfl

lemma incl_map (a : D.Mor X Y) : (incl D).map a = single 0 a := rfl

instance : (incl D).Additive where
  map_add {X Y f g} := single_add (X := X) (Y := Y) 0 f g

lemma coeff_incl (n : ℤ) (a : D.Mor X Y) :
    coeff n ((incl D).map a) = if (0 : ℤ) = n then a else 0 :=
  coeff_single 0 n a

@[simp] lemma coeff_zero_incl (a : D.Mor X Y) : coeff 0 ((incl D).map a) = a :=
  coeff_single_self 0 a

instance : (incl D).Faithful where
  map_injective {X Y} a b h := by
    have := congrArg (coeff (X := X) (Y := Y) 0) h
    rwa [coeff_zero_incl, coeff_zero_incl] at this

lemma incl_comp_single (a : D.Mor X Y) (n : ℤ) (b : D.Mor Y Z) :
    (incl D).map a ≫ single n b = single n (a ≫ b) := by
  rw [incl_map, single_comp_single, zero_add]

lemma single_comp_incl (n : ℤ) (a : D.Mor X Y) (b : D.Mor Y Z) :
    single n a ≫ (incl D).map b = single n (a ≫ b) := by
  rw [incl_map, single_comp_single, add_zero]

lemma coeff_incl_comp (a : D.Mor X Y) (f : (Laurent D).Mor Y Z) (n : ℤ) :
    coeff n ((incl D).map a ≫ f) = a ≫ coeff n f := by
  induction f using induction_linear with
  | zero => simp
  | add f g hf hg => rw [comp_add, coeff_add, coeff_add, hf, hg, comp_add]
  | single m b =>
    rw [incl_comp_single, coeff_single, coeff_single]
    split_ifs <;> simp

lemma coeff_comp_incl (f : (Laurent D).Mor X Y) (b : D.Mor Y Z) (n : ℤ) :
    coeff n (f ≫ (incl D).map b) = coeff n f ≫ b := by
  induction f using induction_linear with
  | zero => simp
  | add f g hf hg => rw [add_comp, coeff_add, coeff_add, hf, hg, add_comp]
  | single m a =>
    rw [single_comp_incl, coeff_single, coeff_single]
    split_ifs <;> simp

/-! #### Monomials `wⁿ` -/

/-- The monomial `wⁿ = 𝟙 wⁿ` on `X`; `w = T 1` is central and invertible. -/
def T (n : ℤ) (X : Laurent D) : (Laurent D).Mor X X := single n (D.idMor X)

lemma T_zero (X : Laurent D) : T 0 X = 𝟙 X := rfl

lemma T_comp_T (m n : ℤ) (X : Laurent D) : T m X ≫ T n X = T (m + n) X := by
  rw [T, T, single_comp_single]
  exact congrArg _ (id_comp _)

lemma T_comp_T_neg (n : ℤ) (X : Laurent D) : T n X ≫ T (-n) X = 𝟙 X := by
  rw [T_comp_T, add_neg_cancel, T_zero]

lemma T_neg_comp_T (n : ℤ) (X : Laurent D) : T (-n) X ≫ T n X = 𝟙 X := by
  rw [T_comp_T, neg_add_cancel, T_zero]

/-- `wⁿ` is central. -/
lemma T_comm (n : ℤ) (f : (Laurent D).Mor X Y) : T n X ≫ f = f ≫ T n Y := by
  induction f using induction_linear with
  | zero => simp
  | add f g hf hg => rw [comp_add, add_comp, hf, hg]
  | single m a =>
    rw [T, T, single_comp_single, single_comp_single, add_comm]
    exact congrArg _ ((id_comp a).trans (comp_id a).symm)

lemma single_eq_incl_comp_T (n : ℤ) (a : D.Mor X Y) : single n a = (incl D).map a ≫ T n Y := by
  rw [T, incl_comp_single]
  exact congrArg _ (comp_id a).symm

lemma coeff_T_comp (m n : ℤ) (f : (Laurent D).Mor X Y) :
    coeff m (T n X ≫ f) = coeff (m - n) f := by
  induction f using induction_linear with
  | zero => simp
  | add f g hf hg => rw [comp_add, coeff_add, coeff_add, hf, hg]
  | single k a =>
    rw [T, single_comp_single, coeff_single, coeff_single]
    by_cases h : k = m - n
    · rw [ite_eq_left (by omega), ite_eq_left h]
      exact id_comp a
    · rw [ite_eq_right (by omega), ite_eq_right h]

/-- The monomial `wⁿ` as an isomorphism. -/
@[simps]
def TIso (n : ℤ) (X : Laurent D) : X ≅ X where
  hom := T n X
  inv := T (-n) X
  hom_inv_id := T_comp_T_neg n X
  inv_hom_id := T_neg_comp_T n X

/-! #### Coefficientwise functors -/

/-- `L F`: the coefficientwise extension of an additive functor (`F.obj` on objects). -/
@[instance_reducible]
def map (F : D.carrier ⥤ D'.carrier) [F.Additive] : (Laurent D).carrier ⥤ (Laurent D').carrier where
  obj X := F.obj X
  map {X Y} f := toFinsupp.symm ((toFinsupp f).mapRange F.map (F.map_zero _ _))
  map_id X := by
    apply toFinsupp.injective
    simp only [toFinsupp_id, AddEquiv.apply_symm_apply, Finsupp.mapRange_single]
    exact congrArg _ (F.map_id X)
  map_comp {X Y Z} f g := by
    apply ext
    intro n
    rw [coeff_comp _ _ n (support f) (fun i hi ↦ by
      simp only [support, AddEquiv.apply_symm_apply, Finsupp.mem_support_iff,
        Finsupp.mapRange_apply, ne_eq] at hi ⊢
      exact fun h ↦ hi (by rw [h, F.map_zero]))]
    simp only [coeff_apply, toFinsupp_comp, AddEquiv.apply_symm_apply, Finsupp.mapRange_apply]
    rw [conv_apply _ _ n (support f) subset_rfl, F.map_sum]
    exact Finset.sum_congr rfl fun i _ ↦ F.map_comp _ _

variable (F : D.carrier ⥤ D'.carrier) [F.Additive]

@[simp] lemma map_obj (X : Laurent D) : (map F).obj X = F.obj X := rfl

@[simp] lemma coeff_map (n : ℤ) (f : (Laurent D).Mor X Y) :
    coeff n ((map F).map f) = F.map (coeff n f) := by
  simp [coeff_apply, map]

instance : (map F).Additive where
  map_add {X Y f g} := ext fun n ↦ by
    rw [coeff_map, coeff_add, coeff_add, coeff_map, coeff_map, F.map_add]

lemma map_single (n : ℤ) (a : D.Mor X Y) : (map F).map (single n a) = single n (F.map a) :=
  ext fun m ↦ by rw [coeff_map, coeff_single, coeff_single]; split_ifs <;> simp

lemma map_incl (a : D.Mor X Y) : (map F).map ((incl D).map a) = (incl D').map (F.map a) :=
  map_single F 0 a

lemma map_T (n : ℤ) (X : Laurent D) : (map F).map (T n X) = T n (F.obj X) := by
  rw [T, map_single]
  exact congrArg _ (F.map_id X)

lemma map_id_map (f : (Laurent D).Mor X Y) : (map (𝟭 D.carrier)).map f = f :=
  ext fun n ↦ by rw [coeff_map]; rfl

lemma map_comp_map (G : D'.carrier ⥤ D''.carrier) [G.Additive] (f : (Laurent D).Mor X Y) :
    (map (F ⋙ G)).map f = (map G).map ((map F).map f) :=
  ext fun n ↦ by rw [coeff_map, coeff_map G, coeff_map F]; rfl

/-- `L η`: the coefficientwise extension of a natural transformation (degree `0`). -/
@[simps]
def mapNatTrans {F G : D.carrier ⥤ D'.carrier} [F.Additive] [G.Additive] (η : F ⟶ G) :
    map F ⟶ map G where
  app X := (incl D').map (η.app X)
  naturality {X Y} f := ext fun n ↦ by
    change coeff n ((map F).map f ≫ (incl D').map (η.app Y)) =
      coeff n ((incl D').map (η.app X) ≫ (map G).map f)
    rw [coeff_comp_incl, coeff_incl_comp, coeff_map, coeff_map, η.naturality]

/-- `L F` is fully faithful if `F` is. -/
def fullyFaithfulMap {F : D.carrier ⥤ D'.carrier} [F.Additive] (hF : F.FullyFaithful) :
    (map F).FullyFaithful where
  preimage {X Y} f := toFinsupp.symm ((toFinsupp f).mapRange hF.preimage
    (hF.map_injective (by rw [hF.map_preimage, F.map_zero])))
  map_preimage {X Y} f := ext fun n ↦ by
    rw [coeff_map]
    simp [coeff_apply]
  preimage_map {X Y} f := ext fun n ↦ by
    simp only [coeff_apply, AddEquiv.apply_symm_apply, Finsupp.mapRange_apply]
    exact hF.preimage_map _

instance [F.Faithful] : (map F).Faithful where
  map_injective {X Y} f g h := ext fun n ↦ F.map_injective <| by
    rw [← coeff_map, ← coeff_map, h]

end Laurent

/-! ### Iterated Laurent extensions -/

/-- The additive structure of the `l`-fold Laurent extension, on the fixed carrier `D.carrier`
(newest variable innermost).  Instance-reducible, so that instance arguments of `L^{l+1} D` and
`L^l (L D)` are identified by `rw`/`simp`. -/
@[instance_reducible]
def LpowStr : ℕ → (D : AddCat.{v, u}) → AddStr.{v} D.carrier
  | 0, D => D.str
  | l + 1, D => LpowStr l (Laurent D)

/-- **The iterated Laurent extension** `L^l D`, bundled (review fix G2).  Its objects are those
of `D` (`Lpow_carrier`), and the unfoldings `Lpow 0 D = D`, `Lpow (l + 1) D = Lpow l (Laurent D)`
hold by `rfl` (`Lpow_zero`, `Lpow_succ`): the newest Laurent variable is the innermost one. -/
@[instance_reducible]
def Lpow (l : ℕ) (D : AddCat.{v, u}) : AddCat.{v, u} := ⟨D.carrier, LpowStr l D⟩

/-- Frozen unfolding: `L^0 D = D` (definitional). -/
theorem Lpow_zero (D : AddCat.{v, u}) : Lpow 0 D = D := rfl

/-- Frozen unfolding: `L^{l+1} D = L^l (L D)` (definitional). -/
theorem Lpow_succ (l : ℕ) (D : AddCat.{v, u}) : Lpow (l + 1) D = Lpow l (Laurent D) := rfl

/-- The objects of `L^l D` are those of `D` (definitional). -/
theorem Lpow_carrier (l : ℕ) (D : AddCat.{v, u}) : (Lpow l D).carrier = D.carrier := rfl

/-- `L^1 D = L D` (definitional). -/
theorem Lpow_one (D : AddCat.{v, u}) : Lpow 1 D = Laurent D := rfl

namespace Lpow

/-! #### Functoriality -/

/-- The action of `Lpow.map l F` on morphisms (recursion on `l`; internal). -/
def mapHom : ∀ (l : ℕ) {D : AddCat.{v, u}} {D' : AddCat.{v', u'}} (F : D.carrier ⥤ D'.carrier)
    [F.Additive] {X Y : Lpow l D}, (Lpow l D).Mor X Y → (Lpow l D').Mor (F.obj X) (F.obj Y)
  | 0, _, _, F, _, _, _, f => F.map f
  | l + 1, _, _, F, _, _, _, f => mapHom l (Laurent.map F) f

lemma mapHom_id : ∀ (l : ℕ) {D : AddCat.{v, u}} {D' : AddCat.{v', u'}}
    (F : D.carrier ⥤ D'.carrier) [F.Additive] (X : Lpow l D),
    mapHom l F (𝟙 X) = (Lpow l D').idMor (F.obj X)
  | 0, _, _, F, _, X => F.map_id X
  | l + 1, _, _, F, _, X => mapHom_id l (Laurent.map F) X

lemma mapHom_comp : ∀ (l : ℕ) {D : AddCat.{v, u}} {D' : AddCat.{v', u'}}
    (F : D.carrier ⥤ D'.carrier) [F.Additive] {X Y Z : Lpow l D} (f : (Lpow l D).Mor X Y)
    (g : (Lpow l D).Mor Y Z), mapHom l F (f ≫ g) = mapHom l F f ≫ mapHom l F g
  | 0, _, _, F, _, _, _, _, f, g => F.map_comp f g
  | l + 1, _, _, F, _, _, _, _, f, g => mapHom_comp l (Laurent.map F) f g

lemma mapHom_add : ∀ (l : ℕ) {D : AddCat.{v, u}} {D' : AddCat.{v', u'}}
    (F : D.carrier ⥤ D'.carrier) [F.Additive] {X Y : Lpow l D} (f g : (Lpow l D).Mor X Y),
    mapHom l F (f + g) = mapHom l F f + mapHom l F g
  | 0, _, _, F, _, _, _, _, _ => F.map_add
  | l + 1, _, _, F, _, _, _, f, g => mapHom_add l (Laurent.map F) f g

variable {D : AddCat.{v, u}} {D' : AddCat.{v', u'}} {D'' : AddCat.{v'', u''}}

/-- **`L^l F`**: the coefficientwise extension of an additive functor; `F.obj` on objects
(`Lpow.map_obj` is `rfl`), `Lpow.map 0 F = F` and `Lpow.map (l + 1) F = Lpow.map l (Laurent.map F)`
(both `rfl`). -/
@[instance_reducible]
def map (l : ℕ) (F : D.carrier ⥤ D'.carrier) [F.Additive] :
    (Lpow l D).carrier ⥤ (Lpow l D').carrier where
  obj X := F.obj X
  map f := mapHom l F f
  map_id X := mapHom_id l F X
  map_comp f g := mapHom_comp l F f g

@[simp] lemma map_obj (l : ℕ) (F : D.carrier ⥤ D'.carrier) [F.Additive] (X : Lpow l D) :
    (map l F).obj X = F.obj X := rfl

lemma map_zero_eq (F : D.carrier ⥤ D'.carrier) [F.Additive] : map 0 F = F := rfl

lemma map_succ_eq (l : ℕ) (F : D.carrier ⥤ D'.carrier) [F.Additive] :
    map (l + 1) F = map l (Laurent.map F) := rfl

instance (l : ℕ) (F : D.carrier ⥤ D'.carrier) [F.Additive] : (map l F).Additive where
  map_add {_ _ f g} := mapHom_add l F f g

/-- `Lpow.map` does not depend on the (propositional) additivity witness, and respects equality
of functors. -/
lemma map_congr (l : ℕ) {F G : D.carrier ⥤ D'.carrier} [F.Additive] [G.Additive] (h : F = G) :
    map l F = map l G := by
  subst h; rfl

/-! #### The degree-`0` inclusion -/

/-- The action of `Lpow.incl l D` on morphisms (recursion on `l`; internal). -/
def inclHom : ∀ (l : ℕ) {D : AddCat.{v, u}} {X Y : D}, D.Mor X Y → (Lpow l D).Mor X Y
  | 0, _, _, _, f => f
  | l + 1, D, _, _, f => inclHom l ((Laurent.incl D).map f)

lemma inclHom_id : ∀ (l : ℕ) {D : AddCat.{v, u}} (X : D),
    inclHom l (𝟙 X) = (Lpow l D).idMor X
  | 0, _, _ => rfl
  | l + 1, D, X => by
    change inclHom l ((Laurent.incl D).map (𝟙 X)) = _
    rw [(Laurent.incl D).map_id]
    exact inclHom_id l (D := Laurent D) X

lemma inclHom_comp : ∀ (l : ℕ) {D : AddCat.{v, u}} {X Y Z : D} (f : D.Mor X Y) (g : D.Mor Y Z),
    inclHom l (f ≫ g) = inclHom l f ≫ inclHom l g
  | 0, _, _, _, _, _, _ => rfl
  | l + 1, D, _, _, _, f, g => by
    change inclHom l ((Laurent.incl D).map (f ≫ g)) = _
    rw [(Laurent.incl D).map_comp]
    exact inclHom_comp l (D := Laurent D) _ _

lemma inclHom_add : ∀ (l : ℕ) {D : AddCat.{v, u}} {X Y : D} (f g : D.Mor X Y),
    inclHom l (f + g) = inclHom l f + inclHom l g
  | 0, _, _, _, _, _ => rfl
  | l + 1, D, _, _, f, g => by
    change inclHom l ((Laurent.incl D).map (f + g)) = _
    rw [(Laurent.incl D).map_add]
    exact inclHom_add l (D := Laurent D) _ _

variable (D) in
/-- **The degree-`0` inclusion** `ι : D ⥤ L^l D` (identity on objects, `Lpow.incl_obj` is
`rfl`). -/
@[instance_reducible]
def incl (l : ℕ) : D.carrier ⥤ (Lpow l D).carrier where
  obj X := X
  map f := inclHom l f
  map_id X := inclHom_id l X
  map_comp f g := inclHom_comp l f g

@[simp] lemma incl_obj (l : ℕ) (X : D) : (incl D l).obj X = X := rfl

lemma incl_zero_eq : incl D 0 = 𝟭 D.carrier := rfl

lemma incl_succ_map (l : ℕ) {X Y : D} (f : D.Mor X Y) :
    (incl D (l + 1)).map f = (incl (Laurent D) l).map ((Laurent.incl D).map f) := rfl

instance (l : ℕ) : (incl D l).Additive where
  map_add {_ _ f g} := inclHom_add l f g

lemma map_inclHom : ∀ (l : ℕ) {D : AddCat.{v, u}} {D' : AddCat.{v', u'}}
    (F : D.carrier ⥤ D'.carrier) [F.Additive] {X Y : D} (a : D.Mor X Y),
    mapHom l F (inclHom l a) = inclHom l (F.map a)
  | 0, _, _, _, _, _, _, _ => rfl
  | l + 1, D, D', F, _, _, _, a => by
    change mapHom l (Laurent.map F) (inclHom l ((Laurent.incl D).map a)) =
      inclHom l ((Laurent.incl D').map (F.map a))
    rw [map_inclHom l (Laurent.map F), Laurent.map_incl]

/-- `L^l F` commutes with the degree-`0` inclusions. -/
lemma map_incl (l : ℕ) (F : D.carrier ⥤ D'.carrier) [F.Additive] {X Y : D} (a : D.Mor X Y) :
    (map l F).map ((incl D l).map a) = (incl D' l).map (F.map a) :=
  map_inclHom l F a

lemma naturality_aux : ∀ (l : ℕ) {D : AddCat.{v, u}} {D' : AddCat.{v', u'}}
    {F G : D.carrier ⥤ D'.carrier} [F.Additive] [G.Additive] (η : F ⟶ G) {X Y : Lpow l D}
    (f : (Lpow l D).Mor X Y),
    mapHom l F f ≫ inclHom l (η.app Y) = inclHom l (η.app X) ≫ mapHom l G f
  | 0, _, _, _, _, _, _, η, _, _, f => η.naturality f
  | l + 1, _, _, _, _, _, _, η, _, _, f => naturality_aux l (Laurent.mapNatTrans η) f

/-- **`L^l η`**: the degree-`0` extension of a natural transformation between additive
functors; its components are `ι (η.app X)`. -/
@[simps]
def mapNatTrans (l : ℕ) {F G : D.carrier ⥤ D'.carrier} [F.Additive] [G.Additive] (η : F ⟶ G) :
    map l F ⟶ map l G where
  app X := (incl D' l).map (η.app X)
  naturality _ _ f := naturality_aux l η f

/-- **`L^l η`** for a natural isomorphism of additive functors (degree-`0` components). -/
@[simps]
def mapNatIso (l : ℕ) {F G : D.carrier ⥤ D'.carrier} [F.Additive] [G.Additive] (η : F ≅ G) :
    map l F ≅ map l G where
  hom := mapNatTrans l η.hom
  inv := mapNatTrans l η.inv
  hom_inv_id := by
    ext X
    change (incl D' l).map (η.hom.app X) ≫ (incl D' l).map (η.inv.app X) = 𝟙 _
    rw [← Functor.map_comp, η.hom_inv_id_app]
    exact (incl D' l).map_id _
  inv_hom_id := by
    ext X
    change (incl D' l).map (η.inv.app X) ≫ (incl D' l).map (η.hom.app X) = 𝟙 _
    rw [← Functor.map_comp, η.inv_hom_id_app]
    exact (incl D' l).map_id _

/-- `L^l F` is fully faithful if `F` is. -/
def fullyFaithfulMap : ∀ (l : ℕ) {D : AddCat.{v, u}} {D' : AddCat.{v', u'}}
    {F : D.carrier ⥤ D'.carrier} [F.Additive], F.FullyFaithful → (map l F).FullyFaithful
  | 0, _, _, _, _, hF => hF
  | l + 1, _, _, _, _, hF => fullyFaithfulMap l (Laurent.fullyFaithfulMap hF)

instance (l : ℕ) (F : D.carrier ⥤ D'.carrier) [F.Additive] [F.Full] [F.Faithful] :
    (map l F).Full :=
  (fullyFaithfulMap l (Functor.FullyFaithful.ofFullyFaithful F)).full

instance (l : ℕ) (F : D.carrier ⥤ D'.carrier) [F.Additive] [F.Full] [F.Faithful] :
    (map l F).Faithful :=
  (fullyFaithfulMap l (Functor.FullyFaithful.ofFullyFaithful F)).faithful

/-! #### Coefficients -/

/-- **The coefficient of the monomial `w^γ`** of a morphism of `L^l D`, `γ : Fin l → ℤ`; `γ 0`
is the exponent of the newest (innermost) variable. -/
def coeff : ∀ {l : ℕ} {D : AddCat.{v, u}} {X Y : Lpow l D} (_γ : Fin l → ℤ),
    (Lpow l D).Mor X Y →+ D.Mor X Y
  | 0, _, _, _, _ => AddMonoidHom.id _
  | _ + 1, _, _, _, γ => (Laurent.coeff (γ 0)).comp (coeff (Fin.tail γ))

lemma coeff_zero_eq {X Y : Lpow 0 D} (γ : Fin 0 → ℤ) (f : (Lpow 0 D).Mor X Y) :
    coeff γ f = f := rfl

lemma coeff_succ_eq {l : ℕ} {X Y : Lpow (l + 1) D} (γ : Fin (l + 1) → ℤ)
    (f : (Lpow (l + 1) D).Mor X Y) :
    coeff γ f = Laurent.coeff (γ 0) (coeff (D := Laurent D) (Fin.tail γ) f) := rfl

lemma coeff_cons {l : ℕ} {X Y : Lpow (l + 1) D} (n : ℤ) (α : Fin l → ℤ)
    (f : (Lpow (l + 1) D).Mor X Y) :
    coeff (Fin.cons n α : Fin (l + 1) → ℤ) f = Laurent.coeff n (coeff (D := Laurent D) α f) := by
  rw [coeff_succ_eq, Fin.tail_cons, Fin.cons_zero]

/-- Morphisms of `L^l D` are determined by their coefficients. -/
lemma ext : ∀ {l : ℕ} {D : AddCat.{v, u}} {X Y : Lpow l D} {f g : (Lpow l D).Mor X Y},
    (∀ γ, coeff γ f = coeff γ g) → f = g
  | 0, _, _, _, _, _, h => h Fin.elim0
  | l + 1, D, _, _, f, g, h => ext (D := Laurent D) fun α ↦ Laurent.ext fun n ↦ by
    have := h (Fin.cons n α)
    rwa [coeff_succ_eq, coeff_succ_eq, Fin.tail_cons, Fin.cons_zero] at this

lemma coeff_add {l : ℕ} {X Y : Lpow l D} (γ : Fin l → ℤ) (f g : (Lpow l D).Mor X Y) :
    coeff γ (f + g) = coeff γ f + coeff γ g := map_add _ _ _

lemma coeff_sub {l : ℕ} {X Y : Lpow l D} (γ : Fin l → ℤ) (f g : (Lpow l D).Mor X Y) :
    coeff γ (f - g) = coeff γ f - coeff γ g := map_sub _ _ _

lemma coeff_neg {l : ℕ} {X Y : Lpow l D} (γ : Fin l → ℤ) (f : (Lpow l D).Mor X Y) :
    coeff γ (-f) = -coeff γ f := map_neg _ _

@[simp] lemma coeff_zero {l : ℕ} {X Y : Lpow l D} (γ : Fin l → ℤ) :
    coeff γ (0 : (Lpow l D).Mor X Y) = 0 := map_zero _

lemma coeff_sum {l : ℕ} {X Y : Lpow l D} {ι : Type*} (s : Finset ι) (γ : Fin l → ℤ)
    (f : ι → (Lpow l D).Mor X Y) : coeff γ (∑ i ∈ s, f i) = ∑ i ∈ s, coeff γ (f i) :=
  map_sum _ _ _

lemma coeff_inclHom : ∀ {l : ℕ} {D : AddCat.{v, u}} {X Y : D} (γ : Fin l → ℤ) (a : D.Mor X Y),
    coeff γ (inclHom l a) = if γ = 0 then a else 0
  | 0, _, _, _, γ, a => by rw [ite_eq_left (Subsingleton.elim γ 0)]; rfl
  | l + 1, D, _, _, γ, a => by
    rw [coeff_succ_eq]
    change Laurent.coeff (γ 0) (coeff (Fin.tail γ) (inclHom l ((Laurent.incl D).map a))) = _
    rw [coeff_inclHom (D := Laurent D)]
    by_cases h : γ = 0
    · subst h
      have ht : Fin.tail (0 : Fin (l + 1) → ℤ) = 0 := rfl
      rw [ite_eq_left rfl, ite_eq_left ht]
      exact Laurent.coeff_zero_incl a
    · rw [ite_eq_right h]
      by_cases ht : Fin.tail γ = 0
      · rw [ite_eq_left ht, Laurent.coeff_incl, ite_eq_right]
        intro h0
        apply h
        rw [← Fin.cons_self_tail γ, ht, ← h0]
        exact funext fun i ↦ Fin.cases rfl (fun _ ↦ rfl) i
      · rw [ite_eq_right ht, map_zero]

/-- The coefficients of a degree-`0` morphism. -/
lemma coeff_incl {l : ℕ} {X Y : D} (γ : Fin l → ℤ) (a : D.Mor X Y) :
    coeff γ ((incl D l).map a) = if γ = 0 then a else 0 :=
  coeff_inclHom γ a

@[simp] lemma coeff_incl_zero {l : ℕ} {X Y : D} (a : D.Mor X Y) :
    coeff (0 : Fin l → ℤ) ((incl D l).map a) = a := by
  rw [coeff_incl, ite_eq_left rfl]

instance (l : ℕ) : (incl D l).Faithful where
  map_injective {X Y} a b h := by
    have := congrArg (coeff (D := D) (X := X) (Y := Y) (0 : Fin l → ℤ)) h
    rwa [coeff_incl_zero, coeff_incl_zero] at this

lemma coeff_id {l : ℕ} (γ : Fin l → ℤ) (X : Lpow l D) :
    coeff γ (𝟙 X) = if γ = 0 then D.idMor X else 0 := by
  have h := coeff_incl (D := D) (l := l) γ (D.idMor X)
  rw [(incl D l).map_id] at h
  exact h

lemma coeff_inclHom_comp : ∀ {l : ℕ} {D : AddCat.{v, u}} {X Y : D} {Z : Lpow l D}
    (γ : Fin l → ℤ) (a : D.Mor X Y) (f : (Lpow l D).Mor Y Z),
    coeff γ (inclHom l a ≫ f) = a ≫ coeff γ f
  | 0, _, _, _, _, _, _, _ => rfl
  | l + 1, D, _, _, _, γ, a, f => by
    rw [coeff_succ_eq, coeff_succ_eq]
    change Laurent.coeff (γ 0) (coeff (Fin.tail γ) (inclHom l ((Laurent.incl D).map a) ≫ f)) = _
    rw [coeff_inclHom_comp (D := Laurent D), Laurent.coeff_incl_comp]

lemma coeff_comp_inclHom : ∀ {l : ℕ} {D : AddCat.{v, u}} {X : Lpow l D} {Y Z : D}
    (γ : Fin l → ℤ) (f : (Lpow l D).Mor X Y) (b : D.Mor Y Z),
    coeff γ (f ≫ inclHom l b) = coeff γ f ≫ b
  | 0, _, _, _, _, _, _, _ => rfl
  | l + 1, D, _, _, _, γ, f, b => by
    rw [coeff_succ_eq, coeff_succ_eq]
    change Laurent.coeff (γ 0) (coeff (Fin.tail γ) (f ≫ inclHom l ((Laurent.incl D).map b))) = _
    rw [coeff_comp_inclHom (D := Laurent D), Laurent.coeff_comp_incl]

/-- Coefficients of `ι a ≫ f`. -/
lemma coeff_incl_comp {l : ℕ} {X Y : D} {Z : Lpow l D} (γ : Fin l → ℤ) (a : D.Mor X Y)
    (f : (Lpow l D).Mor Y Z) : coeff γ ((incl D l).map a ≫ f) = a ≫ coeff γ f :=
  coeff_inclHom_comp γ a f

/-- Coefficients of `f ≫ ι b`. -/
lemma coeff_comp_incl {l : ℕ} {X : Lpow l D} {Y Z : D} (γ : Fin l → ℤ)
    (f : (Lpow l D).Mor X Y) (b : D.Mor Y Z) : coeff γ (f ≫ (incl D l).map b) = coeff γ f ≫ b :=
  coeff_comp_inclHom γ f b

lemma coeff_mapHom : ∀ {l : ℕ} {D : AddCat.{v, u}} {D' : AddCat.{v', u'}}
    (F : D.carrier ⥤ D'.carrier) [F.Additive] {X Y : Lpow l D} (γ : Fin l → ℤ)
    (f : (Lpow l D).Mor X Y), coeff γ (mapHom l F f) = F.map (coeff γ f)
  | 0, _, _, _, _, _, _, _, _ => rfl
  | l + 1, _, _, F, _, _, _, γ, f => by
    rw [coeff_succ_eq, coeff_succ_eq]
    change Laurent.coeff (γ 0) (coeff (Fin.tail γ) (mapHom l (Laurent.map F) f)) = _
    rw [coeff_mapHom (Laurent.map F), Laurent.coeff_map]

/-- `L^l F` acts coefficientwise. -/
lemma coeff_map {l : ℕ} (F : D.carrier ⥤ D'.carrier) [F.Additive] {X Y : Lpow l D}
    (γ : Fin l → ℤ) (f : (Lpow l D).Mor X Y) : coeff γ ((map l F).map f) = F.map (coeff γ f) :=
  coeff_mapHom F γ f

lemma map_id_map {l : ℕ} {X Y : Lpow l D} (f : (Lpow l D).Mor X Y) :
    (map l (𝟭 D.carrier)).map f = f :=
  ext fun γ ↦ by rw [coeff_map]; rfl

lemma map_comp_map {l : ℕ} (F : D.carrier ⥤ D'.carrier) [F.Additive]
    (G : D'.carrier ⥤ D''.carrier) [G.Additive] {X Y : Lpow l D} (f : (Lpow l D).Mor X Y) :
    (map l (F ⋙ G)).map f = (map l G).map ((map l F).map f) :=
  ext fun γ ↦ by rw [coeff_map, coeff_map G, coeff_map F]; rfl

variable (D) in
/-- `L^l 𝟭 ≅ 𝟭` (identity components). -/
def mapIdIso (l : ℕ) : map l (𝟭 D.carrier) ≅ 𝟭 (Lpow l D).carrier :=
  NatIso.ofComponents (fun X ↦ Iso.refl X) fun f ↦
    (comp_id _).trans ((map_id_map f).trans (id_comp f).symm)

/-- `L^l (F ⋙ G) ≅ L^l F ⋙ L^l G` (identity components). -/
def mapCompIso (l : ℕ) (F : D.carrier ⥤ D'.carrier) [F.Additive]
    (G : D'.carrier ⥤ D''.carrier) [G.Additive] :
    map l (F ⋙ G) ≅ map l F ⋙ map l G :=
  NatIso.ofComponents (fun X ↦ Iso.refl ((map l G).obj ((map l F).obj X))) fun f ↦
    (comp_id _).trans ((map_comp_map F G f).trans (id_comp _).symm)

/-- **Coefficients of a composite** lie in every additive submonoid containing all products of
coefficients (`coeff γ (f ≫ g)` is a finite sum of `coeff α f ≫ coeff β g`). -/
lemma coeff_comp_mem : ∀ {l : ℕ} {D : AddCat.{v, u}} {X Y Z : Lpow l D}
    (f : (Lpow l D).Mor X Y) (g : (Lpow l D).Mor Y Z) (S : AddSubmonoid (D.Mor X Z)),
    (∀ α β, coeff α f ≫ coeff β g ∈ S) → ∀ γ, coeff γ (f ≫ g) ∈ S
  | 0, _, _, _, _, f, g, S, h, γ => h γ γ
  | l + 1, D, X, _, Z, f, g, S, h, γ => by
    let S' : AddSubmonoid ((Laurent D).Mor X Z) := ⨅ n, S.comap (Laurent.coeff n)
    have hS' : coeff (Fin.tail γ) (f ≫ g) ∈ S' :=
      coeff_comp_mem (D := Laurent D) f g S' (fun α β ↦ by
        refine AddSubmonoid.mem_iInf.mpr fun n ↦ AddSubmonoid.mem_comap.mpr ?_
        refine Laurent.coeff_comp_mem _ _ S (fun i j ↦ ?_) n
        have := h (Fin.cons i α) (Fin.cons j β)
        rwa [coeff_succ_eq, coeff_succ_eq, Fin.tail_cons, Fin.tail_cons, Fin.cons_zero,
          Fin.cons_zero] at this) (Fin.tail γ)
    exact AddSubmonoid.mem_comap.mp (AddSubmonoid.mem_iInf.mp hS' (γ 0))

/-- Every morphism of `L^l D` has finitely many nonzero coefficients. -/
lemma finite_coeff_support : ∀ {l : ℕ} {D : AddCat.{v, u}} {X Y : Lpow l D}
    (f : (Lpow l D).Mor X Y), {γ | coeff γ f ≠ 0}.Finite
  | 0, _, _, _, _ => Set.toFinite _
  | l + 1, D, _, _, f => by
    have hS := finite_coeff_support (D := Laurent D) f
    let φ : (Fin (l + 1) → ℤ) → ℤ × (Fin l → ℤ) := fun γ ↦ (γ 0, Fin.tail γ)
    have hφ : Function.Injective φ := fun γ γ' h ↦ by
      rw [← Fin.cons_self_tail γ, ← Fin.cons_self_tail γ']
      simp only [φ, Prod.mk.injEq] at h
      rw [h.1, h.2]
    refine Set.Finite.of_finite_image ?_ hφ.injOn
    refine ((hS.biUnion fun α _ ↦ (Laurent.support (coeff α f)).finite_toSet).prod hS).subset ?_
    rintro _ ⟨γ, hγ, rfl⟩
    have hγ' : Laurent.coeff (γ 0) (coeff (Fin.tail γ) f) ≠ 0 := hγ
    have ht : coeff (Fin.tail γ) f ≠ 0 := fun h0 ↦ hγ' (by rw [h0, map_zero])
    exact ⟨Set.mem_biUnion ht (Laurent.mem_support_iff.mpr hγ'), ht⟩

/-- **Uniform bounds on coefficients**: for a monotone family of properties of `D`-morphisms,
satisfied by `0` and with some level satisfied by each morphism, every morphism of `L^l D` has a
level satisfied by all of its coefficients. -/
lemma exists_bound_coeff {l : ℕ} {X Y : Lpow l D} (P : ℕ → D.Mor X Y → Prop)
    (mono : ∀ {b c : ℕ} {g : D.Mor X Y}, b ≤ c → P b g → P c g) (zero : ∀ b, P b 0)
    (exists_bound : ∀ g, ∃ b, P b g) (f : (Lpow l D).Mor X Y) :
    ∃ b, ∀ γ, P b (coeff γ f) := by
  choose B hB using exists_bound
  obtain ⟨s, hs⟩ := (finite_coeff_support f).exists_finset_coe
  refine ⟨s.sup fun γ ↦ B (coeff γ f), fun γ ↦ ?_⟩
  by_cases hγ : γ ∈ s
  · exact mono (Finset.le_sup (f := fun γ ↦ B (coeff γ f)) hγ) (hB _)
  · have : coeff γ f = 0 := by
      by_contra h
      exact hγ (by rw [← Finset.mem_coe, hs]; exact h)
    rw [this]
    exact zero _

/-! #### Powers of the newest variable -/

/-- The power `wⁿ` of the newest Laurent variable on `X`, in `L^{l+1} D = L^l (L D)`. -/
def w (l : ℕ) (n : ℤ) (X : Lpow (l + 1) D) : (Lpow (l + 1) D).Mor X X :=
  (incl (Laurent D) l).map (Laurent.T n X)

lemma w_zero (l : ℕ) (X : Lpow (l + 1) D) : w l 0 X = 𝟙 X :=
  (incl (Laurent D) l).map_id X

lemma w_comp_w (l : ℕ) (m n : ℤ) (X : Lpow (l + 1) D) : w l m X ≫ w l n X = w l (m + n) X := by
  rw [w, w, w, ← Functor.map_comp, Laurent.T_comp_T]

/-- `wⁿ` is central in `L^{l+1} D`. -/
lemma w_comm (l : ℕ) (n : ℤ) {X Y : Lpow (l + 1) D} (f : (Lpow (l + 1) D).Mor X Y) :
    w l n X ≫ f = f ≫ w l n Y :=
  ext (D := Laurent D) fun γ ↦ by
    rw [w, w, coeff_incl_comp, coeff_comp_incl, Laurent.T_comm]

lemma map_w (l : ℕ) (F : D.carrier ⥤ D'.carrier) [F.Additive] (n : ℤ) (X : Lpow (l + 1) D) :
    (map (l + 1) F).map (w l n X) = w l n (F.obj X) := by
  change (map l (Laurent.map F)).map ((incl (Laurent D) l).map (Laurent.T n X)) = _
  rw [map_incl, Laurent.map_T]
  rfl

variable (D) in
/-- **The old variables inside `L^{l+1} D`**: `L^l D ⥤ L^l (L D) = L^{l+1} D`, the coefficientwise
degree-`0` inclusion of the newest variable. -/
abbrev extend (l : ℕ) : (Lpow l D).carrier ⥤ (Lpow (l + 1) D).carrier :=
  map l (Laurent.incl D)

lemma extend_incl (l : ℕ) {X Y : D} (a : D.Mor X Y) :
    (extend D l).map ((incl D l).map a) = (incl D (l + 1)).map a :=
  map_incl l (Laurent.incl D) a

lemma coeff_extend {l : ℕ} {X Y : Lpow l D} (n : ℤ) (α : Fin l → ℤ)
    (f : (Lpow l D).Mor X Y) :
    coeff (Fin.cons n α : Fin (l + 1) → ℤ) ((extend D l).map f) =
      if (0 : ℤ) = n then coeff α f else 0 := by
  rw [coeff_cons, coeff_map, Laurent.coeff_incl]

/-- The images of the old variables commute with `wⁿ`. -/
lemma w_comm_extend (l : ℕ) (n : ℤ) {X Y : Lpow l D} (f : (Lpow l D).Mor X Y) :
    w l n X ≫ (extend D l).map f = (extend D l).map f ≫ w l n Y :=
  w_comm l n _

/-- `wⁿ` as an isomorphism. -/
@[simps]
def wIso (l : ℕ) (n : ℤ) (X : Lpow (l + 1) D) : X ≅ X where
  hom := w l n X
  inv := w l (-n) X
  hom_inv_id := by rw [w_comp_w, add_neg_cancel, w_zero]
  inv_hom_id := by rw [w_comp_w, neg_add_cancel, w_zero]

end Lpow

/-! ### The polynomial part `L⁺ D` -/

namespace LaurentPos

variable {D : AddCat.{v, u}}

/-- Laurent morphisms without negative coefficients. -/
def posSubgroup (X Y : Laurent D) : AddSubgroup ((Laurent D).Mor X Y) where
  carrier := {f | ∀ n < 0, Laurent.coeff n f = 0}
  zero_mem' := fun _ _ ↦ rfl
  add_mem' {f g} hf hg n hn := by rw [Laurent.coeff_add, hf n hn, hg n hn, add_zero]
  neg_mem' {f} hf n hn := by rw [Laurent.coeff_neg, hf n hn, neg_zero]

lemma comp_mem {X Y Z : Laurent D} {f : (Laurent D).Mor X Y} {g : (Laurent D).Mor Y Z}
    (hf : f ∈ posSubgroup X Y) (hg : g ∈ posSubgroup Y Z) : f ≫ g ∈ posSubgroup X Z := by
  intro n hn
  rw [Laurent.coeff_comp f g n _ subset_rfl]
  refine Finset.sum_eq_zero fun i _ ↦ ?_
  by_cases hi : i < 0
  · rw [hf i hi, zero_comp]
  · rw [hg (n - i) (by omega), comp_zero]

lemma id_mem (X : Laurent D) : 𝟙 X ∈ posSubgroup X X := fun n hn ↦ by
  rw [Laurent.coeff_id, ite_eq_right (by omega)]

variable (D) in
/-- Type synonym carrying the `L⁺` structure during its construction (internal). -/
def Obj : Type u := D.carrier

/-- The `L⁺` category structure (internal; use `LaurentPos D`). -/
@[instance_reducible]
def categoryObj : Category.{v} (Obj D) where
  Hom (X Y : Laurent D) := posSubgroup X Y
  id (X : Laurent D) := ⟨𝟙 X, id_mem X⟩
  comp f g := ⟨f.1 ≫ g.1, comp_mem f.2 g.2⟩
  id_comp f := Subtype.ext (id_comp f.1)
  comp_id f := Subtype.ext (comp_id f.1)
  assoc f g h := Subtype.ext (assoc f.1 g.1 h.1)

attribute [local instance] categoryObj

/-- The `L⁺` preadditive structure (internal). -/
@[instance_reducible]
def preadditiveObj : Preadditive (Obj D) where
  homGroup (X Y : Laurent D) := inferInstanceAs (AddCommGroup (posSubgroup X Y))
  add_comp {X Y Z : Laurent D} (f f' : posSubgroup X Y) (g : posSubgroup Y Z) :=
    Subtype.ext (Preadditive.add_comp _ _ _ f.1 f'.1 g.1)
  comp_add {X Y Z : Laurent D} (f : posSubgroup X Y) (g g' : posSubgroup Y Z) :=
    Subtype.ext (Preadditive.comp_add _ _ _ f.1 g.1 g'.1)

attribute [local instance] preadditiveObj

/-- The degree-`0` inclusion `D ⥤ L⁺ D` (internal). -/
@[instance_reducible]
def inclDObj : D.carrier ⥤ Obj D where
  obj X := X
  map {X Y} f := ⟨(Laurent.incl D).map f, fun n hn ↦ by
    rw [Laurent.coeff_incl, ite_eq_right (by omega)]⟩
  map_id X := Subtype.ext ((Laurent.incl D).map_id X)
  map_comp f g := Subtype.ext ((Laurent.incl D).map_comp f g)

instance : (inclDObj (D := D)).Additive where
  map_add := Subtype.ext ((Laurent.incl D).map_add)

lemma hasBinaryBiproducts_obj : HasBinaryBiproducts (Obj D) :=
  ⟨fun (X Y : D) ↦ HasBinaryBiproduct.mk
    { bicone := inclDObj.mapBinaryBicone (BinaryBiproduct.bicone X Y)
      isBilimit := isBinaryBilimitOfTotal _ <| Subtype.ext <| by
        change (Laurent.incl D).map (biprod.fst : D.Mor (X ⊞ Y) X) ≫
            (Laurent.incl D).map (biprod.inl : D.Mor X (X ⊞ Y)) +
          (Laurent.incl D).map (biprod.snd : D.Mor (X ⊞ Y) Y) ≫
            (Laurent.incl D).map (biprod.inr : D.Mor Y (X ⊞ Y)) = 𝟙 _
        rw [← Functor.map_comp, ← Functor.map_comp, ← Functor.map_add, biprod.total]
        exact (Laurent.incl D).map_id _ }⟩

open ZeroObject in
lemma hasFiniteBiproducts_obj : HasFiniteBiproducts (Obj D) := by
  have := hasBinaryBiproducts_obj (D := D)
  have : HasZeroObject (Obj D) :=
    ⟨⟨inclDObj.obj (0 : D.carrier), inclDObj.map_isZero (isZero_zero _)⟩⟩
  exact hasFiniteBiproducts_of_binary

variable (D) in
/-- The `L⁺` additive structure on `D.carrier` (internal; use `LaurentPos D`). -/
def str : AddStr.{v} D.carrier :=
  @AddStr.mk (Obj D) categoryObj preadditiveObj hasFiniteBiproducts_obj

end LaurentPos

/-- **The polynomial part `L⁺ D`** of the Laurent extension: the same objects, and the Laurent
morphisms with no negative coefficients (`blueprint/negK-high.md` §2). -/
@[instance_reducible]
def LaurentPos (D : AddCat.{v, u}) : AddCat.{v, u} := ⟨D.carrier, LaurentPos.str D⟩

namespace LaurentPos

variable {D : AddCat.{v, u}} {X Y Z : LaurentPos D}

lemma carrier_eq (D : AddCat.{v, u}) : (LaurentPos D).carrier = D.carrier := rfl

/-- The underlying Laurent morphism. -/
def toLaurent : (LaurentPos D).Mor X Y →+ (Laurent D).Mor X Y :=
  (posSubgroup (D := D) X Y).subtype

lemma toLaurent_mem (f : (LaurentPos D).Mor X Y) :
    ∀ n < 0, Laurent.coeff n (toLaurent f) = 0 :=
  (show f.1 ∈ posSubgroup (D := D) X Y from f.2)

lemma toLaurent_injective : Function.Injective (toLaurent (D := D) (X := X) (Y := Y)) :=
  Subtype.val_injective

lemma toLaurent_comp (f : (LaurentPos D).Mor X Y) (g : (LaurentPos D).Mor Y Z) :
    toLaurent (f ≫ g) = toLaurent f ≫ toLaurent g := rfl

lemma toLaurent_id (X : LaurentPos D) : toLaurent (𝟙 X) = (Laurent D).idMor X := rfl

/-- A Laurent morphism without negative coefficients, as a morphism of `L⁺ D`. -/
def ofLaurent (f : (Laurent D).Mor X Y) (hf : ∀ n < 0, Laurent.coeff n f = 0) :
    (LaurentPos D).Mor X Y :=
  ⟨f, hf⟩

@[simp] lemma toLaurent_ofLaurent (f : (Laurent D).Mor X Y)
    (hf : ∀ n < 0, Laurent.coeff n f = 0) : toLaurent (ofLaurent f hf) = f := rfl

variable (D) in
/-- **The inclusion `ι⁺ : L⁺ D ⥤ L D`** (identity on objects, faithful, additive). -/
@[instance_reducible]
def incl : (LaurentPos D).carrier ⥤ (Laurent D).carrier where
  obj X := X
  map f := toLaurent f
  map_id _ := rfl
  map_comp _ _ := rfl

@[simp] lemma incl_obj (X : LaurentPos D) : (incl D).obj X = X := rfl

lemma incl_map (f : (LaurentPos D).Mor X Y) : (incl D).map f = toLaurent f := rfl

instance : (incl D).Additive where
  map_add := rfl

instance : (incl D).Faithful where
  map_injective h := toLaurent_injective h

/-- The image of `ι⁺` has no negative coefficients. -/
lemma coeff_incl_map_neg (f : (LaurentPos D).Mor X Y) {n : ℤ} (hn : n < 0) :
    Laurent.coeff n ((incl D).map f) = 0 :=
  toLaurent_mem f n hn

variable (D) in
/-- The degree-`0` inclusion `D ⥤ L⁺ D`. -/
@[instance_reducible]
def inclD : D.carrier ⥤ (LaurentPos D).carrier := inclDObj

instance : (inclD D).Additive where
  map_add := Subtype.ext ((Laurent.incl D).map_add)

lemma inclD_comp_incl : inclD D ⋙ incl D = Laurent.incl D := rfl

/-- The monomial `wⁿ`, `n ≥ 0`, in `L⁺ D`. -/
def T (n : ℕ) (X : LaurentPos D) : (LaurentPos D).Mor X X :=
  ofLaurent (Laurent.T n X) fun m hm ↦ by
    rw [Laurent.T, Laurent.coeff_single, ite_eq_right (by omega)]

lemma incl_map_T (n : ℕ) (X : LaurentPos D) : (incl D).map (T n X) = Laurent.T n X := rfl

end LaurentPos

end

end HSFormal.LTheory

end

end _Consolidated_004

-- Source: HSFormal.LTheory.Pairs
section _Consolidated_005

@[expose] public section

/-!
# Symmetric Poincaré pairs and cobordism (L-theory module M2)

Mapping cones, strictly symmetric Poincaré pairs `(j : C ⟶ D, (δφ, φ))` and their relative
duality map `Ψ` (manuscript l. 963–983), null-cobordisms and cobordisms, in the Karoubi model of
`blueprint/L-theory-design.md` §2.2.  A pair of dimension `N + 1` has boundary of dimension `N`
(design W8).

**Cone.** `cone j` is mathlib's `homotopyCofiber j`: `Cone(j)_r = B_{r-1} ⊞ D_r` with
`d(x, c) = (dx + jc, -dc)`, which is exactly l. 965 (`fstX`/`inlX` is the `B`-summand).

**Relative boundary sign (l. 966).** The paper's relation (its `N` is our `N + 1`)
`d_D δφ_r - (-1)^r δφ_{r-1} d_D^* = j φ_{r-1} j^*`
says, since `dualComplex J N D` has differential `δ_s = (-1)^s d^*`, that
`j φ j^* = d ∘ δφ + δφ ∘ δ` as maps `D^{N-*} ⟶ D`, with `δφ_{s+1} : D^{N-s} ⟶ D_{s+1}` of
degree `+1`.  Mathlib's `Homotopy f g` is `f - g = dH + Hd`, so the relative boundary is
*literally* `δφ : Homotopy (dualHom J N j ≫ φ ≫ j) 0` with `δφ.hom (r - 1) r = δφ_r` (no sign);
`relTop` is this component with the `(N+1)`-dual indexing, and `IsSymmHomotopy J N δφ` is
Ranicki's `T δφ = δφ` in dimension `N + 1`.  With these conventions the paper's
`Ψ_r = δφ_r ⊕ (-1)^{r+1} j φ_r` (l. 969) is a chain map (`relDuality`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

universe v v' u u'

variable {V : Type u} [Category.{v} V] [Preadditive V] (J : StrictInvolution V) (N : ℤ)

section KarEquiv

variable {X Y Z : ChainComplex V ℤ}

/-- `f : (X, e) ⟶ (Y, e')` is a chain homotopy equivalence in `Kar V` (homotopies in `V`, as in
`IsPoincare`). -/
def IsKarEquiv (e : X ⟶ X) (e' : Y ⟶ Y) (f : X ⟶ Y) : Prop :=
  ∃ g : Y ⟶ X, e' ≫ g ≫ e = g ∧ Nonempty (Homotopy (g ≫ f) e') ∧
    Nonempty (Homotopy (f ≫ g) e)

variable {J N} in
lemma isPoincare_iff {C : ChainComplex V ℤ} {p : C ⟶ C} {φ : dualComplex J N C ⟶ C} :
    IsPoincare J N p φ ↔ IsKarEquiv (dualHom J N p) p φ := Iff.rfl

namespace IsKarEquiv

variable {e : X ⟶ X} {e' : Y ⟶ Y} {e'' : Z ⟶ Z} {f f' : X ⟶ Y}

lemma of_homotopy (h : IsKarEquiv e e' f) (H : Homotopy f f') : IsKarEquiv e e' f' := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  exact ⟨g, hg, ⟨((Homotopy.refl g).comp H).symm.trans H₁⟩,
    ⟨(H.comp (Homotopy.refl g)).symm.trans H₂⟩⟩

lemma of_eq (h : IsKarEquiv e e' f) (hf : f = f') : IsKarEquiv e e' f' := hf ▸ h

lemma neg (h : IsKarEquiv e e' f) : IsKarEquiv e e' (-f) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  exact ⟨-g, by simp [hg], ⟨homotopyCongr H₁ (by simp) rfl⟩,
    ⟨homotopyCongr H₂ (by simp) rfl⟩⟩

lemma comp {g : Y ⟶ Z} (hf : IsKarEquiv e e' f) (hg : IsKarEquiv e' e'' g) (he : e ≫ e = e)
    (he' : e' ≫ e' = e') (he'' : e'' ≫ e'' = e'') : IsKarEquiv e e'' (f ≫ g) := by
  obtain ⟨f', hf', ⟨F₁⟩, ⟨F₂⟩⟩ := hf
  obtain ⟨g', hg', ⟨G₁⟩, ⟨G₂⟩⟩ := hg
  have h₁ : f' ≫ e = f' := by rw [← hf']; simp [he]
  have h₂ : e' ≫ f' = f' := by rw [← hf', ← assoc, he']
  have h₃ : g' ≫ e' = g' := by rw [← hg']; simp [he']
  have h₄ : e'' ≫ g' = g' := by rw [← hg', ← assoc, he'']
  refine ⟨g' ≫ f', by simp [reassoc_of% h₄, h₁], ⟨?_⟩, ⟨?_⟩⟩
  · exact (homotopyCongr ((Homotopy.refl g').comp (F₁.comp (Homotopy.refl g))) (by simp)
      (by simp [reassoc_of% h₃])).trans G₁
  · exact (homotopyCongr ((Homotopy.refl f).comp (G₂.comp (Homotopy.refl f'))) (by simp)
      (by simp [h₂])).trans F₂

/-- Transport along an isomorphism of the source. -/
lemma conjIso (h : IsKarEquiv e e' f) {X' : ChainComplex V ℤ} (α : X ≅ X') :
    IsKarEquiv (α.inv ≫ e ≫ α.hom) e' (α.inv ≫ f) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  refine ⟨g ≫ α.hom, by simp [reassoc_of% hg], ⟨homotopyCongr H₁ (by simp) rfl⟩,
    ⟨homotopyCongr ((H₂.compLeft α.inv).compRight α.hom) (by simp) (by simp)⟩⟩

lemma map {W : Type u'} [Category.{v'} W] [Preadditive W] (F : V ⥤ W) [F.Additive]
    (h : IsKarEquiv e e' f) :
    IsKarEquiv ((F.mapHomologicalComplex _).map e) ((F.mapHomologicalComplex _).map e')
      ((F.mapHomologicalComplex _).map f) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  exact ⟨(F.mapHomologicalComplex _).map g, by simp only [← Functor.map_comp, hg],
    ⟨homotopyCongr (F.mapHomotopy H₁) (Functor.map_comp _ _ _) rfl⟩,
    ⟨homotopyCongr (F.mapHomotopy H₂) (Functor.map_comp _ _ _) rfl⟩⟩

end IsKarEquiv

end KarEquiv

section ConeLemmas

variable {J}

lemma star_injective {X Y : V} : Function.Injective (J.star : (X ⟶ Y) → (Y ⟶ X)) :=
  fun f g h ↦ by rw [← J.star_star f, h, J.star_star]

@[reassoc]
lemma star_f_XIsoOfEq {K L : ChainComplex V ℤ} (f : K ⟶ L) {a a' : ℤ} (h : a = a') :
    J.star (f.f a) ≫ (K.XIsoOfEq h).hom = (L.XIsoOfEq h).hom ≫ J.star (f.f a') := by
  subst h; simp

@[reassoc]
lemma star_d_XIsoOfEq (K : ChainComplex V ℤ) {a a' : ℤ} (b : ℤ) (h : a = a') :
    J.star (K.d a b) ≫ (K.XIsoOfEq h).hom = J.star (K.d a' b) := by
  subst h; simp

@[reassoc]
lemma XIsoOfEq_star_d (K : ChainComplex V ℤ) {a a' b b' : ℤ} (ha : a = a') (hb : b = b') :
    (K.XIsoOfEq hb).hom ≫ J.star (K.d a' b') = J.star (K.d a b) ≫ (K.XIsoOfEq ha).hom := by
  subst ha hb; simp

variable (J) in
/-- The dual `D^{N-*} ≅ C^{N-*}` of an isomorphism `C ≅ D`. -/
@[simps]
def dualIso {C D : ChainComplex V ℤ} (e : C ≅ D) : dualComplex J N D ≅ dualComplex J N C where
  hom := dualHom J N e.hom
  inv := dualHom J N e.inv
  hom_inv_id := by rw [← dualHom_comp, e.inv_hom_id, dualHom_id]
  inv_hom_id := by rw [← dualHom_comp, e.hom_inv_id, dualHom_id]

lemma down_rel_sub (r : ℤ) : (ComplexShape.down ℤ).Rel (N + 1 - r) (N - r) := by
  simp only [ComplexShape.down_Rel]; omega

lemma down_exists_rel (k : ℤ) : ∃ i, (ComplexShape.down ℤ).Rel i k := ⟨k + 1, rfl⟩

end ConeLemmas

section RelTop

variable {J N} {B D : ChainComplex V ℤ} {j : B ⟶ D} {φ : dualComplex J N B ⟶ B}

/-- The top component `δφ_r : D^{N+1-r} ⟶ D_r` of a relative boundary `δφ` (l. 966). -/
def relTop (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) (r : ℤ) : D.X (N + 1 - r) ⟶ D.X r :=
  (D.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫ H.hom (r - 1) r

lemma relTop_eq (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) (s r : ℤ) (h : s + 1 = r) :
    relTop H r = (D.XIsoOfEq (by omega : N + 1 - r = N - s)).hom ≫ H.hom s r := by
  obtain rfl : s = r - 1 := by omega
  rfl

/-- The relative cycle condition (l. 966) in the `(N+1)`-dual indexing:
`δφ_r d = δ δφ_{r-1} + j φ_{r-1} j^*`. -/
lemma relTop_comm (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) (r r' : ℤ)
    (h : (ComplexShape.down ℤ).Rel r r') :
    relTop H r ≫ D.d r r' = ((dualComplex J (N + 1) D).d r r' ≫ relTop H r' :
      D.X (N + 1 - r) ⟶ D.X r') +
      (D.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h; omega : N + 1 - r = N - r')).hom ≫
        (dualHom J N j ≫ φ ≫ j).f r' := by
  obtain rfl : r = r' + 1 := by simp only [ComplexShape.down_Rel] at h; omega
  have hc : H.hom r' (r' + 1) ≫ D.d (r' + 1) r' = (dualHom J N j ≫ φ ≫ j).f r' -
      (dualComplex J N D).d r' (r' - 1) ≫ H.hom (r' - 1) r' := by
    rw [H.comm r', dNext_eq _ (show (ComplexShape.down ℤ).Rel r' (r' - 1) by simp),
      prevD_eq _ h, zero_f, add_zero]
    abel
  rw [relTop_eq H r' _ rfl, relTop_eq H (r' - 1) r' (by omega), assoc, hc]
  simp only [comp_sub, Linear.units_smul_comp, Linear.comp_units_smul,
    XIsoOfEq_star_d_assoc D (show N + 1 - r' = N - (r' - 1) by omega)
      (show N + 1 - (r' + 1) = N - r' by omega)]
  rw [Int.negOnePow_succ, Units.neg_smul]
  abel

lemma star_comp_relTop (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) {pD : D ⟶ D}
    (hH : ∀ r r', (dualHom J N pD).f r ≫ H.hom r r' = H.hom r r') (r : ℤ) :
    J.star (pD.f (N + 1 - r)) ≫ relTop H r = relTop H r := by
  rw [relTop, star_f_XIsoOfEq_assoc, ← dualHom_f, hH]

end RelTop

section Cone

variable [HasBinaryBiproducts V] {B D B' D' B'' D'' : ChainComplex V ℤ} (j : B ⟶ D)

/-- The mapping cone `Cone(j)_r = B_{r-1} ⊞ D_r`, `d(x, c) = (dx + jc, -dc)` (l. 963–966):
mathlib's `homotopyCofiber`, whose `fstX`/`inlX` is the `B`-summand and `sndX`/`inrX` the
`D`-summand. -/
abbrev cone : ChainComplex V ℤ := homotopyCofiber j

namespace cone

open homotopyCofiber

variable {J}

lemma fstX_eq {i k k' : ℤ} (h : (ComplexShape.down ℤ).Rel i k)
    (h' : (ComplexShape.down ℤ).Rel i k') :
    fstX j i k' h' = fstX j i k h ≫
      (B.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h h'; omega)).hom := by
  obtain rfl : k' = k := by simp only [ComplexShape.down_Rel] at h h'; omega
  simp

lemma inlX_eq {i k k' : ℤ} (h : (ComplexShape.down ℤ).Rel i k)
    (h' : (ComplexShape.down ℤ).Rel i k') :
    inlX j k' i h' = (B.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h h'; omega)).hom ≫
      inlX j k i h := by
  obtain rfl : k' = k := by simp only [ComplexShape.down_Rel] at h h'; omega
  simp

lemma id_X (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) :
    𝟙 ((cone j).X i) = fstX j i k h ≫ inlX j k i h + sndX j i ≫ inrX j i := by
  apply ext_to_X j i k h <;> simp

@[reassoc (attr := simp)]
lemma star_fstX_inlX (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) :
    J.star (fstX j i k h) ≫ J.star (inlX j k i h) = 𝟙 _ := by
  rw [← J.star_comp, inlX_fstX, J.star_id]

@[reassoc (attr := simp)]
lemma star_fstX_inrX (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) :
    J.star (fstX j i k h) ≫ J.star (inrX j i) = 0 := by
  rw [← J.star_comp, inrX_fstX, J.star_zero]

@[reassoc (attr := simp)]
lemma star_sndX_inlX (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) :
    J.star (sndX j i) ≫ J.star (inlX j k i h) = 0 := by
  rw [← J.star_comp, inlX_sndX, J.star_zero]

@[reassoc (attr := simp)]
lemma star_sndX_inrX (i : ℤ) : J.star (sndX j i) ≫ J.star (inrX j i) = 𝟙 _ := by
  rw [← J.star_comp, inrX_sndX, J.star_id]

@[reassoc]
lemma star_fstX_inlX' {i k k' : ℤ} (h : (ComplexShape.down ℤ).Rel i k)
    (h' : (ComplexShape.down ℤ).Rel i k') :
    J.star (fstX j i k h) ≫ J.star (inlX j k' i h') =
      (B.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h h'; omega)).hom := by
  obtain rfl : k' = k := by simp only [ComplexShape.down_Rel] at h h'; omega
  simp

/-- Maps out of `Cone(j)_i` are determined on the dual summands `fstX^*`, `sndX^*`. -/
lemma ext_star {A : V} (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) {f g : (cone j).X i ⟶ A}
    (h₁ : J.star (fstX j i k h) ≫ f = J.star (fstX j i k h) ≫ g)
    (h₂ : J.star (sndX j i) ≫ f = J.star (sndX j i) ≫ g) : f = g := by
  have e (x : (cone j).X i ⟶ A) : x = J.star (inlX j k i h) ≫ J.star (fstX j i k h) ≫ x +
      J.star (inrX j i) ≫ J.star (sndX j i) ≫ x := by
    rw [← assoc, ← assoc, ← J.star_comp, ← J.star_comp, ← add_comp, ← J.star_add,
      ← id_X]
    simp
  rw [e f, e g, h₁, h₂]

@[reassoc]
lemma star_fstX_d (i i' k : ℤ) (hi : (ComplexShape.down ℤ).Rel i i')
    (hk : (ComplexShape.down ℤ).Rel i' k) :
    J.star (fstX j i' k hk) ≫ J.star ((cone j).d i i') =
      -J.star (B.d i' k) ≫ J.star (fstX j i i' hi) := by
  rw [← J.star_comp, homotopyCofiber_d, d_fstX j i i' k hi hk, J.star_neg, J.star_comp]

@[reassoc]
lemma star_sndX_d (i i' : ℤ) (hi : (ComplexShape.down ℤ).Rel i i') :
    J.star (sndX j i') ≫ J.star ((cone j).d i i') =
      J.star (j.f i') ≫ J.star (fstX j i i' hi) + J.star (D.d i i') ≫ J.star (sndX j i) := by
  rw [← J.star_comp, homotopyCofiber_d, d_sndX j i i' hi, J.star_add, J.star_comp, J.star_comp]

end cone

open homotopyCofiber

variable {J} {j} {j' : B' ⟶ D'} {j'' : B'' ⟶ D''}

/-- The chain map `diag(m, n) : Cone(j) ⟶ Cone(j')` of a square `m ≫ j' = j ≫ n`. -/
def coneMap (m : B ⟶ B') (n : D ⟶ D') (h : m ≫ j' = j ≫ n) : cone j ⟶ cone j' :=
  desc j (n ≫ inr j')
    (homotopyCongr ((inrCompHomotopy j' down_exists_rel).compLeft m) (by rw [reassoc_of% h])
      (by simp))

section coneMap

variable {m m' : B ⟶ B'} {n n' : D ⟶ D'} (h : m ≫ j' = j ≫ n) (h' : m' ≫ j' = j ≫ n')

@[reassoc (attr := simp)]
lemma inlX_coneMap_f (i k : ℤ) (hk : (ComplexShape.down ℤ).Rel i k) :
    inlX j k i hk ≫ (coneMap m n h).f i = m.f k ≫ inlX j' k i hk := by
  simp [coneMap, inlX_desc_f _ _ _ _ _ hk, inrCompHomotopy_hom _ _ _ _ hk]

@[reassoc (attr := simp)]
lemma inrX_coneMap_f (i : ℤ) : inrX j i ≫ (coneMap m n h).f i = n.f i ≫ inrX j' i := by
  simp [coneMap, inrX_desc_f]

@[reassoc (attr := simp)]
lemma coneMap_f_fstX (i k : ℤ) (hk : (ComplexShape.down ℤ).Rel i k) :
    (coneMap m n h).f i ≫ fstX j' i k hk = fstX j i k hk ≫ m.f k := by
  apply ext_from_X j k i hk <;> simp

@[reassoc (attr := simp)]
lemma coneMap_f_sndX (i : ℤ) : (coneMap m n h).f i ≫ sndX j' i = sndX j i ≫ n.f i := by
  apply ext_from_X j (i - 1) i (by simp) <;> simp

lemma coneMap_f (i k : ℤ) (hk : (ComplexShape.down ℤ).Rel i k) :
    (coneMap m n h).f i =
      fstX j i k hk ≫ m.f k ≫ inlX j' k i hk + sndX j i ≫ n.f i ≫ inrX j' i := by
  conv_lhs => rw [← id_comp ((coneMap m n h).f i), cone.id_X j i k hk]
  simp

lemma star_coneMap_f (i k : ℤ) (hk : (ComplexShape.down ℤ).Rel i k) :
    J.star ((coneMap m n h).f i) = J.star (inlX j' k i hk) ≫ J.star (m.f k) ≫
      J.star (fstX j i k hk) + J.star (inrX j' i) ≫ J.star (n.f i) ≫ J.star (sndX j i) := by
  rw [coneMap_f h i k hk]
  simp only [J.star_add, J.star_comp, assoc]

@[reassoc]
lemma coneMap_comp {m₂ : B' ⟶ B''} {n₂ : D' ⟶ D''} (h₂ : m₂ ≫ j'' = j' ≫ n₂) :
    coneMap m n h ≫ coneMap m₂ n₂ h₂ =
      coneMap (m ≫ m₂) (n ≫ n₂) (by rw [assoc, h₂, reassoc_of% h]) := by
  ext i
  apply ext_from_X j (i - 1) i (by simp) <;> simp

lemma coneMap_idem {m : B ⟶ B} {n : D ⟶ D} (h : m ≫ j = j ≫ n) (hm : m ≫ m = m)
    (hn : n ≫ n = n) : coneMap m n h ≫ coneMap m n h = coneMap m n h := by
  simp [coneMap_comp, hm, hn]

lemma coneMap_add :
    coneMap (m + m') (n + n') (by simp [h, h']) = coneMap m n h + coneMap m' n' h' := by
  ext i
  apply ext_from_X j (i - 1) i (by simp) <;> simp

lemma coneMap_zero :
    coneMap (0 : B ⟶ B') (0 : D ⟶ D') (by simp) = (0 : cone j ⟶ cone j') := by
  ext i
  apply ext_from_X j (i - 1) i (by simp) <;> simp

end coneMap

variable (j j') in
/-- For a chain map `t : D ⟶ B'`, `h(x, c) = (0, t x)` is a null-homotopy of
`diag(j ≫ t, t ≫ j') : Cone(j) ⟶ Cone(j')`. -/
def coneNullHomotopy (t : D ⟶ B') :
    Homotopy (coneMap (j := j) (j' := j') (j ≫ t) (t ≫ j') (by simp)) 0 where
  hom i i' :=
    if hi : (ComplexShape.down ℤ).Rel i' i then sndX j i ≫ t.f i ≫ inlX j' i i' hi else 0
  zero i i' hi := dite_eq_right hi
  comm i := by
    have h₁ : (ComplexShape.down ℤ).Rel i (i - 1) := by simp
    have h₂ : (ComplexShape.down ℤ).Rel (i - 1) (i - 1 - 1) := by simp
    rw [dNext_eq _ h₁, prevD_eq _ (show (ComplexShape.down ℤ).Rel (i + 1) i by simp),
      dite_eq_left h₁, dite_eq_left (show (ComplexShape.down ℤ).Rel (i + 1) i by simp)]
    apply ext_from_X j (i - 1) i h₁
    · simp [homotopyCofiber_d, inlX_d_assoc j i (i - 1) (i - 1 - 1) h₁ h₂]
    · simp only [homotopyCofiber_d, inrX_d_assoc, assoc, inrX_coneMap_f, comp_f, zero_f,
        add_zero, comp_add, inrX_sndX_assoc]
      rw [inlX_d j' (i + 1) i (i - 1) (by simp) h₁, comp_add, comp_neg, t.comm_assoc]
      abel

/-- `diag(j ≫ t + m', t ≫ j' + n') ≃ diag(m', n')`. -/
def coneHomotopy (t : D ⟶ B') {m m' : B ⟶ B'} {n n' : D ⟶ D'} (h : m ≫ j' = j ≫ n)
    (h' : m' ≫ j' = j ≫ n') (hm : m = j ≫ t + m') (hn : n = t ≫ j' + n') :
    Homotopy (coneMap m n h) (coneMap m' n' h') :=
  homotopyCongr ((coneNullHomotopy j j' t).add (Homotopy.refl (coneMap m' n' h')))
    (by subst hm hn; rw [coneMap_add]) (zero_add _)

end Cone

section Dual

variable [HasBinaryBiproducts V] {B D K B' D' : ChainComplex V ℤ} (j : B ⟶ D)

open homotopyCofiber

variable {J N}

/-- The boundary inclusion `ι : B^{N-*} ⟶ Cone(j)^{N+1-*}`, `ι_r = (-1)^r fstX^*` (the dual of
the projection `Cone(j) ⟶ ΣB`). -/
def bdInc : dualComplex J N B ⟶ dualComplex J (N + 1) (cone j) where
  f r := r.negOnePow • J.star (fstX j (N + 1 - r) (N - r) (down_rel_sub N r))
  comm' r r' h := by
    obtain rfl : r = r' + 1 := by simp only [ComplexShape.down_Rel] at h; omega
    apply star_injective (J := J)
    simp only [J.star_comp, J.star_units_smul, J.star_star, Linear.units_smul_comp,
      Linear.comp_units_smul, smul_smul, homotopyCofiber_d]
    rw [d_fstX j _ _ _ (by simp only [ComplexShape.down_Rel]; omega),
      cone.fstX_eq j (down_rel_sub N r') (by simp only [ComplexShape.down_Rel]; omega), assoc,
      XIsoOfEq_hom_comp_d, Int.negOnePow_succ]
    simp

@[simp]
lemma bdInc_f (r : ℤ) :
    (bdInc (J := J) (N := N) j).f r =
      r.negOnePow • J.star (fstX j (N + 1 - r) (N - r) (down_rel_sub N r)) :=
  rfl

variable {j} in
@[reassoc]
lemma bdInc_comp_dualHom_coneMap {j' : B' ⟶ D'} {m : B ⟶ B'} {n : D ⟶ D'}
    (h : m ≫ j' = j ≫ n) :
    bdInc (J := J) (N := N) j' ≫ dualHom J (N + 1) (coneMap m n h) =
      dualHom J N m ≫ bdInc j := by
  ext r
  simp only [comp_f, bdInc_f, dualHom_f, Linear.units_smul_comp, Linear.comp_units_smul,
    ← J.star_comp, coneMap_f_fstX]

/-- For `k : K ⟶ B` with `k ≫ j = 0`, `λ_r = (-1)^r inlX^* k^* : Cone(j)^{N+1-*} ⟶ K^{N-*}`
(the dual of `ΣK ⟶ Cone(j)`). -/
def coneDualFst (k : K ⟶ B) (hk : k ≫ j = 0) :
    dualComplex J (N + 1) (cone j) ⟶ dualComplex J N K where
  f r := r.negOnePow • J.star (inlX j (N - r) (N + 1 - r) (down_rel_sub N r)) ≫ J.star (k.f (N - r))
  comm' r r' h := by
    obtain rfl : r = r' + 1 := by simp only [ComplexShape.down_Rel] at h; omega
    have hk' (i : ℤ) {Z : V} (g : D.X i ⟶ Z) : k.f i ≫ j.f i ≫ g = 0 := by
      rw [← comp_f_assoc, hk, zero_f, zero_comp]
    have hij : (ComplexShape.down ℤ).Rel (N + 1 - r') (N + 1 - (r' + 1)) := by
      simp only [ComplexShape.down_Rel]; omega
    apply star_injective (J := J)
    simp only [J.star_comp, J.star_units_smul, J.star_star, Linear.units_smul_comp,
      Linear.comp_units_smul, smul_smul, homotopyCofiber_d, assoc]
    rw [cone.inlX_eq j hij (down_rel_sub N r')]
    simp only [assoc]
    rw [XIsoOfEq_hom_naturality_assoc, inlX_d j _ _ _ hij (down_rel_sub N (r' + 1))]
    simp only [comp_add, comp_neg, hk', add_zero, k.comm_assoc, XIsoOfEq_hom_comp_d_assoc,
      Int.negOnePow_succ]
    simp

@[simp]
lemma coneDualFst_f (k : K ⟶ B) (hk : k ≫ j = 0) (r : ℤ) :
    (coneDualFst (J := J) (N := N) j k hk).f r =
      r.negOnePow • J.star (inlX j (N - r) (N + 1 - r) (down_rel_sub N r)) ≫ J.star (k.f (N - r)) :=
  rfl

@[reassoc (attr := simp)]
lemma bdInc_comp_coneDualFst (k : K ⟶ B) (hk : k ≫ j = 0) :
    bdInc (J := J) (N := N) j ≫ coneDualFst j k hk = dualHom J N k := by
  ext r
  simp [smul_smul]

lemma coneDualFst_comp_bdInc (k : K ⟶ B) (hk : k ≫ j = 0) (m : B ⟶ K) :
    coneDualFst (J := J) (N := N) j k hk ≫ dualHom J N m ≫ bdInc j =
      dualHom J (N + 1) (coneMap (j := j) (j' := j) (m ≫ k) 0 (by simp [hk])) := by
  ext r
  simp [star_coneMap_f _ (N + 1 - r) (N - r) (down_rel_sub N r), smul_smul, J.star_comp]

variable {j} {φ : dualComplex J N B ⟶ B}

/-- The relative duality map `Ψ : Cone(j)^{N+1-*} ⟶ D`,
`Ψ_r(α, β) = δφ_r α + (-1)^{r+1} j φ_r β` (l. 969). -/
def relDuality (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) :
    dualComplex J (N + 1) (cone j) ⟶ D where
  f r := J.star (inrX j (N + 1 - r)) ≫ relTop H r +
    (r + 1).negOnePow • J.star (inlX j (N - r) (N + 1 - r) (down_rel_sub N r)) ≫ φ.f r ≫ j.f r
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
        relTop_comm H r r' h, comp_zero, smul_zero, add_zero, zero_add, comp_f, dualHom_f,
        star_f_XIsoOfEq_assoc]
      subst hr
      simp [Int.negOnePow_succ, smul_smul]

@[simp]
lemma relDuality_f (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) (r : ℤ) :
    (relDuality H).f r = J.star (inrX j (N + 1 - r)) ≫ relTop H r +
      (r + 1).negOnePow • J.star (inlX j (N - r) (N + 1 - r) (down_rel_sub N r)) ≫ φ.f r ≫
        j.f r :=
  rfl

/-- On the boundary summand, `Ψ ι = -φ j` (l. 969: the `β`-component of `Ψ`). -/
@[reassoc (attr := simp)]
lemma bdInc_comp_relDuality (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) :
    bdInc j ≫ relDuality H = -(φ ≫ j) := by
  ext r
  simp [smul_smul, Int.negOnePow_succ]

/-- `Ψ` is a Kar-morphism `(Cone(j)^{N+1-*}, (p_B ⊕ p_D)^*) ⟶ (D, p_D)` (source side). -/
lemma dualHom_coneMap_comp_relDuality {pB : B ⟶ B} {pD : D ⟶ D} (h : pB ≫ j = j ≫ pD)
    (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) (hφ : dualHom J N pB ≫ φ = φ)
    (hH : ∀ r r', (dualHom J N pD).f r ≫ H.hom r r' = H.hom r r') :
    dualHom J (N + 1) (coneMap pB pD h) ≫ relDuality H = relDuality H := by
  have hφ' (r : ℤ) {Z : V} (g : B.X r ⟶ Z) :
      J.star (pB.f (N - r)) ≫ φ.f r ≫ g = φ.f r ≫ g := by
    rw [← dualHom_f, ← comp_f_assoc, hφ]
  ext r
  simp [star_coneMap_f h _ _ (down_rel_sub N r), star_comp_relTop H hH, hφ']

end Dual

lemma comm_of_kar {B D : ChainComplex V ℤ} {pB : B ⟶ B} {pD : D ⟶ D} {j : B ⟶ D}
    (hB : pB ≫ pB = pB) (hD : pD ≫ pD = pD) (hj : pB ≫ j ≫ pD = j) :
    pB ≫ j = j ≫ pD := by
  have h₁ : pB ≫ j = j := by conv_lhs => rw [← hj]
                             rw [reassoc_of% hB, hj]
  have h₂ : j ≫ pD = j := by conv_lhs => rw [← hj]
                             rw [assoc, assoc, hD, hj]
  rw [h₁, h₂]

variable [HasBinaryBiproducts V]

/-- An `(N+1)`-dimensional strictly symmetric Poincaré pair `(j : C ⟶ D, (δφ, φ))` in `Kar V`
(l. 963–983; [Ran80I, §3] over `ℚ`, design §2.1 (ii)): the boundary `bd = (C, p_C, φ)` is an
`N`-dimensional Poincaré complex, `(D, p_D)` is concentrated in `[0, N+1]`, `j` is a Kar chain
map, `δφ` is the relative boundary `j φ j^* = dδφ + δφδ` (l. 966; see the module docstring
for the sign), strictly symmetric and Kar, and the relative duality map
`Ψ : (Cone(j)^{N+1-*}, (p_C ⊕ p_D)^*) ⟶ (D, p_D)` is a homotopy equivalence in `Kar V`.
Ranicki's definition only asks for the last condition; it implies that the boundary is Poincaré
[Ran80I, Prop. 3.4], so recording `bd` as a `SymPoincare` is no restriction. -/
structure SymPair where
  bd : SymPoincare J N
  D : ChainComplex V ℤ
  pD : D ⟶ D
  pD_idem : pD ≫ pD = pD
  support : SupportedIn pD 0 (N + 1)
  j : bd.C ⟶ D
  j_kar : bd.p ≫ j ≫ pD = j
  δφ : Homotopy (dualHom J N j ≫ bd.φ ≫ j) 0
  δφ_kar : ∀ r r', (dualHom J N pD).f r ≫ δφ.hom r r' ≫ pD.f r' = δφ.hom r r'
  symm : IsSymmHomotopy J N δφ
  poincare : IsKarEquiv (dualHom J (N + 1) (coneMap bd.p pD (comm_of_kar bd.p_idem pD_idem j_kar)))
    pD (relDuality δφ)

namespace SymPair

variable {J N} (X : SymPair J N)

attribute [reassoc (attr := simp)] pD_idem

/-- The Kar idempotent `p_C ⊕ p_D` of `Cone(j)`. -/
abbrev coneIdem : cone X.j ⟶ cone X.j :=
  coneMap X.bd.p X.pD (comm_of_kar X.bd.p_idem X.pD_idem X.j_kar)

/-- The relative duality map `Ψ` (l. 969). -/
abbrev Ψ : dualComplex J (N + 1) (cone X.j) ⟶ X.D := relDuality X.δφ

@[reassoc (attr := simp)]
lemma p_comp_j : X.bd.p ≫ X.j = X.j := by
  conv_lhs => rw [← X.j_kar]
  rw [X.bd.p_idem_assoc, X.j_kar]

@[reassoc (attr := simp)]
lemma j_comp_pD : X.j ≫ X.pD = X.j := by
  conv_lhs => rw [← X.j_kar]
  rw [assoc, assoc, X.pD_idem, X.j_kar]

lemma coneIdem_idem : X.coneIdem ≫ X.coneIdem = X.coneIdem :=
  coneMap_idem _ X.bd.p_idem X.pD_idem

lemma dualHom_coneIdem_idem :
    dualHom J (N + 1) X.coneIdem ≫ dualHom J (N + 1) X.coneIdem =
      dualHom J (N + 1) X.coneIdem := by
  rw [← dualHom_comp, X.coneIdem_idem]

lemma dualHom_pD_comp_δφ_hom (r r' : ℤ) :
    (dualHom J N X.pD).f r ≫ X.δφ.hom r r' = X.δφ.hom r r' := by
  conv_lhs => rw [← X.δφ_kar]
  rw [← assoc, ← comp_f, ← dualHom_comp, X.pD_idem, X.δφ_kar]

@[reassoc (attr := simp)]
lemma dualHom_coneIdem_comp_Ψ : dualHom J (N + 1) X.coneIdem ≫ X.Ψ = X.Ψ :=
  dualHom_coneMap_comp_relDuality _ _ X.bd.dualHom_p_comp_φ X.dualHom_pD_comp_δφ_hom

@[reassoc (attr := simp)]
lemma bdInc_comp_Ψ : bdInc X.j ≫ X.Ψ = -(X.bd.φ ≫ X.j) := bdInc_comp_relDuality _

lemma δφ_hom_comp_pD (r r' : ℤ) : X.δφ.hom r r' ≫ X.pD.f r' = X.δφ.hom r r' := by
  conv_lhs => rw [← X.δφ_kar]
  rw [assoc, assoc, ← comp_f, X.pD_idem, X.δφ_kar]

/-- `Ψ` is a Kar-morphism (target side). -/
@[reassoc (attr := simp)]
lemma Ψ_comp_pD : X.Ψ ≫ X.pD = X.Ψ := by
  have hj (i : ℤ) : X.j.f i ≫ X.pD.f i = X.j.f i := by rw [← comp_f, X.j_comp_pD]
  ext r
  simp [relTop, X.δφ_hom_comp_pD, hj]

/-- The relative top structure `δφ_r : D^{N+1-r} ⟶ D_r`. -/
abbrev top (r : ℤ) : X.D.X (N + 1 - r) ⟶ X.D.X r := relTop X.δφ r

/-- The relative cycle condition `δφ_r d = δ δφ_{r-1} + j φ_{r-1} j^*` (l. 966). -/
lemma top_comm (r r' : ℤ) (h : (ComplexShape.down ℤ).Rel r r') :
    X.top r ≫ X.D.d r r' = ((dualComplex J (N + 1) X.D).d r r' ≫ X.top r' :
      X.D.X (N + 1 - r) ⟶ X.D.X r') +
      (X.D.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h; omega : N + 1 - r = N - r')).hom ≫
        (dualHom J N X.j ≫ X.bd.φ ≫ X.j).f r' :=
  relTop_comm X.δφ r r' h

/-- `-(C ⊂ D, (δφ, φ)) = (C ⊂ D, (-δφ, -φ))`, a pair with boundary `-∂`. -/
@[simps]
def neg : SymPair J N where
  bd := X.bd.neg
  D := X.D
  pD := X.pD
  pD_idem := X.pD_idem
  support := X.support
  j := X.j
  j_kar := X.j_kar
  δφ := homotopyCongr (X.δφ.smul (-1 : ℤ)) (by simp) (by simp)
  δφ_kar r r' := by
    change _ ≫ ((-1 : ℤ) • X.δφ.hom r r') ≫ _ = (-1 : ℤ) • X.δφ.hom r r'
    rw [Preadditive.zsmul_comp, Preadditive.comp_zsmul, X.δφ_kar]
  symm := by
    have := X.symm
    rw [IsSymmHomotopy, transposeHomotopy_hom] at this ⊢
    funext r r'
    simpa [transposeHomFamily] using congrFun (congrFun this r) r'
  poincare := X.poincare.neg.of_eq (by ext r; simp [relTop]; abel)

end SymPair

variable {J N}

/-- `P` is null-cobordant: it is the boundary of a Poincaré pair. -/
def NullCobordant (P : SymPoincare J N) : Prop :=
  ∃ X : SymPair J N, X.bd = P

/-- `P` and `Q` are cobordant: `P ⊕ -Q` (block sum along unitary bicones) bounds a Poincaré
pair. -/
def Cobordant (P Q : SymPoincare J N) : Prop :=
  ∃ b : ∀ r, UnitaryBicone J (P.C.X r) (Q.C.X r),
    NullCobordant (P.sum Q.neg fun r ↦ (b r).toBinaryBicone)

lemma NullCobordant.neg {P : SymPoincare J N} (h : NullCobordant P) : NullCobordant P.neg := by
  obtain ⟨X, rfl⟩ := h
  exact ⟨X.neg, rfl⟩

section Map

open homotopyCofiber

variable {W : Type u'} [Category.{v'} W] [Preadditive W] [HasBinaryBiproducts W]
  {J' : StrictInvolution W} (Φ : InvFunctor J J') {B D : ChainComplex V ℤ}

namespace InvFunctor

/-- The comparison `Cone(F j) ⟶ F(Cone j)`, an isomorphism (`F` preserves biproducts). -/
def coneComparison (j : B ⟶ D) : cone (Φ.mapH j) ⟶ Φ.mapC (cone j) :=
  desc (Φ.mapH j) (Φ.mapH (inr j))
    (homotopyCongr (Φ.F.mapHomotopy (inrCompHomotopy j down_exists_rel)) (Functor.map_comp _ _ _)
      (Functor.map_zero _ _ _))

variable (j : B ⟶ D)

@[reassoc (attr := simp)]
lemma inlX_coneComparison_f (i k : ℤ) (hk : (ComplexShape.down ℤ).Rel i k) :
    inlX (Φ.mapH j) k i hk ≫ (Φ.coneComparison j).f i = Φ.F.map (inlX j k i hk) := by
  simp [coneComparison, inlX_desc_f _ _ _ _ _ hk, inrCompHomotopy_hom _ _ _ _ hk]

@[reassoc (attr := simp)]
lemma inrX_coneComparison_f (i : ℤ) :
    inrX (Φ.mapH j) i ≫ (Φ.coneComparison j).f i = Φ.F.map (inrX j i) := by
  simp [coneComparison, inrX_desc_f]

instance (i : ℤ) : IsIso ((Φ.coneComparison j).f i) := by
  have hi : (ComplexShape.down ℤ).Rel i (i - 1) := by simp
  refine ⟨Φ.F.map (fstX j i (i - 1) hi) ≫ inlX (Φ.mapH j) (i - 1) i hi +
    Φ.F.map (sndX j i) ≫ inrX (Φ.mapH j) i, ?_, ?_⟩
  · apply ext_from_X (Φ.mapH j) (i - 1) i hi <;>
      simp [← Functor.map_comp_assoc]
  · simp only [add_comp, assoc, inlX_coneComparison_f, inrX_coneComparison_f,
      ← Functor.map_comp]
    rw [← Φ.F.map_add, ← cone.id_X j i (i - 1) hi]
    exact Φ.F.map_id _

instance : IsIso (Φ.coneComparison j) := HomologicalComplex.Hom.isIso_of_components _

@[reassoc]
lemma coneComparison_comp_map_coneMap {pB : B ⟶ B} {pD : D ⟶ D} (h : pB ≫ j = j ≫ pD) :
    Φ.coneComparison j ≫ Φ.mapH (coneMap pB pD h) =
      coneMap (Φ.mapH pB) (Φ.mapH pD) (by simp only [← Functor.map_comp, h]) ≫
        Φ.coneComparison j := by
  ext i
  apply ext_from_X (Φ.mapH j) (i - 1) i (by simp) <;>
    simp [← Functor.map_comp]

variable {φ : dualComplex J N B ⟶ B} {j}

/-- The image `F δφ` of a relative boundary. -/
def mapRel (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) :
    Homotopy (dualHom J' N (Φ.mapH j) ≫ Φ.mapDual φ ≫ Φ.mapH j) 0 :=
  homotopyCongr ((Φ.F.mapHomotopy H).compLeft (Φ.mapDualIso N D).inv)
    (by ext; simp [Φ.map_star]) (by simp)

omit [HasBinaryBiproducts V] [HasBinaryBiproducts W] in
@[simp]
lemma mapRel_hom (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) (r r' : ℤ) :
    (Φ.mapRel H).hom r r' = Φ.F.map (H.hom r r') := by
  simp [mapRel]

omit [HasBinaryBiproducts V] [HasBinaryBiproducts W] in
lemma relTop_mapRel (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) (r : ℤ) :
    relTop (Φ.mapRel H) r = Φ.F.map (relTop H r) := by
  simp [relTop, XIsoOfEq, eqToHom_map]

lemma dualHom_coneComparison_comp_relDuality (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) :
    dualHom J' (N + 1) (Φ.coneComparison j) ≫ relDuality (Φ.mapRel H) =
      Φ.mapDual (relDuality H) := by
  ext r
  have h₁ := congrArg J'.star (Φ.inrX_coneComparison_f j (N + 1 - r))
  have h₂ := congrArg J'.star (Φ.inlX_coneComparison_f j _ _ (down_rel_sub N r))
  simp only [J'.star_comp, ← Φ.map_star] at h₁ h₂
  simp [relTop_mapRel, reassoc_of% h₁, reassoc_of% h₂, Φ.map_star]

omit [HasBinaryBiproducts V] [HasBinaryBiproducts W] in
lemma transposeHomFamily_map {C : ChainComplex V ℤ}
    (h : ∀ i k, (dualComplex J N C).X i ⟶ C.X k) :
    transposeHomFamily J' N (C := Φ.mapC C) (D := Φ.mapC C) (fun r r' ↦ Φ.F.map (h r r')) =
      fun r r' ↦ Φ.F.map (transposeHomFamily J N h r r') := by
  funext r r'
  simp [transposeHomFamily, Φ.map_star, eqToHom_map]

end InvFunctor

namespace SymPair

/-- The image `F(C ⊂ D, (δφ, φ))` of a Poincaré pair under a duality-preserving functor. -/
@[simps]
def map (X : SymPair J N) : SymPair J' N where
  bd := X.bd.map Φ
  D := Φ.mapC X.D
  pD := Φ.mapH X.pD
  pD_idem := by rw [← Functor.map_comp, X.pD_idem]
  support r hr := by simp [X.support r hr]
  j := Φ.mapH X.j
  j_kar := by simp only [← Functor.map_comp, X.j_kar]
  δφ := Φ.mapRel X.δφ
  δφ_kar r r' := by
    simp only [InvFunctor.mapRel_hom, dualHom_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, ← Φ.map_star, ← Functor.map_comp]
    rw [← dualHom_f, X.δφ_kar]
  symm := by
    have e : (Φ.mapRel X.δφ).hom = fun r r' ↦ Φ.F.map (X.δφ.hom r r') :=
      funext₂ fun _ _ ↦ InvFunctor.mapRel_hom _ _ _ _
    have hs := X.symm
    rw [IsSymmHomotopy, transposeHomotopy_hom] at hs ⊢
    rw [e, Φ.transposeHomFamily_map, hs]
  poincare := by
    have h := (X.poincare.map Φ.F).conjIso (Φ.mapDualIso (N + 1) (cone X.j))
    rw [← Φ.dualHom_mapH, ← Φ.mapDual_eq,
      ← Φ.dualHom_coneComparison_comp_relDuality] at h
    have h' := h.conjIso (dualIso J' (N + 1) (asIso (Φ.coneComparison X.j)))
    simp only [dualIso_hom, dualIso_inv, asIso_hom, asIso_inv, ← assoc, ← dualHom_comp,
      IsIso.hom_inv_id, dualHom_id, id_comp] at h'
    convert h' using 2
    rw [assoc, Φ.coneComparison_comp_map_coneMap_assoc, IsIso.hom_inv_id, comp_id]

end SymPair

/-- Null-cobordant complexes map to null-cobordant complexes. -/
lemma NullCobordant.map {P : SymPoincare J N} (h : NullCobordant P) : NullCobordant (P.map Φ) := by
  obtain ⟨X, rfl⟩ := h
  exact ⟨X.map Φ, rfl⟩

end Map

end

end HSFormal.LTheory

end

end _Consolidated_005

-- Source: HSFormal.LTheory.ConeEquiv
section _Consolidated_006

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

lemma down_rel_succ (i : ℤ) : (ComplexShape.down ℤ).Rel (i + 1) i := by simp

lemma down_rel_pred (i : ℤ) : (ComplexShape.down ℤ).Rel i (i - 1) := by simp

section ConeContraction

variable {X Y : ChainComplex V ℤ} {f : X ⟶ Y} (H : Homotopy (𝟙 (cone f)) 0)

omit [HasBinaryBiproducts V] in
/-- The relation `ds + sd = 1` of a contraction. -/
lemma contraction_comm {K : ChainComplex V ℤ} (H : Homotopy (𝟙 K) 0) (i k l : ℤ)
    (hk : (ComplexShape.down ℤ).Rel i k) (hl : (ComplexShape.down ℤ).Rel l i) :
    𝟙 (K.X i) = K.d i k ≫ H.hom k i + H.hom i l ≫ K.d l i := by
  have h := H.comm i
  rw [dNext_eq _ hk, prevD_eq _ hl] at h
  simpa using h

/-- The homotopy inverse `g = inr^* s inl` extracted from a contraction `s` of `Cone(f)`. -/
@[simps]
def coneInv : Y ⟶ X where
  f i := inrX f i ≫ H.hom i (i + 1) ≫ fstX f (i + 1) i (down_rel_succ i)
  comm' i i' h := by
    obtain rfl : i = i' + 1 := by simp at h; omega
    have e := congrArg (fun φ ↦ inrX f (i' + 1) ≫ φ ≫ fstX f (i' + 1) i' (down_rel_succ i'))
      (contraction_comm H (i' + 1) i' (i' + 1 + 1) (down_rel_succ i') (down_rel_succ (i' + 1)))
    simp [d_fstX f _ _ _ (down_rel_succ (i' + 1)) (down_rel_succ i')] at e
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
      simp [d_sndX f (i + 1) i (down_rel_succ i)] at e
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
  simp [adjHomotopy]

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
    simp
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
    · simp [coneContractionHom, d_fstX e.hom _ _ _ (down_rel_succ i) (down_rel_pred i)]
    · simp [coneContractionHom, d_sndX e.hom _ _ (down_rel_succ i)]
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
    simp [add_comp]
  simpa using h

omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma s_t (n : ℤ) : S.s n ≫ S.t n = 0 := by
  have h : S.s n ≫ S.t n = S.s n ≫ (S.t n ≫ i.f n + q.f n ≫ S.s n) ≫ S.t n := by
    rw [S.total, id_comp]
  simpa [comp_add, add_comp] using h

omit [HasBinaryBiproducts V] in
/-- `d t = t d + q s d t`. -/
lemma d_t (a b : ℤ) : M.d a b ≫ S.t b = S.t a ≫ K.d a b + q.f a ≫ S.s a ≫ M.d a b ≫ S.t b := by
  conv_lhs => rw [← id_comp (M.d a b), ← S.total a]
  simp [add_comp]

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
  simp [sub_comp, q.comm, S.i_q]

omit [HasBinaryBiproducts V] in
/-- `θ = s d t` anticommutes with the differentials. -/
@[reassoc]
lemma s_d_t_d (a b c : ℤ) :
    S.s a ≫ M.d a b ≫ S.t b ≫ K.d b c = -(Q.d a b ≫ S.s b ≫ M.d b c ≫ S.t c) := by
  have e : S.t b ≫ K.d b c = M.d b c ≫ S.t c - q.f b ≫ S.s b ≫ M.d b c ≫ S.t c :=
    eq_sub_of_add_eq (S.d_t b c).symm
  rw [e, comp_sub, comp_sub, M.d_comp_d_assoc, ← q.comm_assoc, S.sq_assoc]
  simp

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
      abel) (by simp)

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
      abel) (by simp)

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
    · simp [add_comp]
    · simp [add_comp]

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
  comm' n n' h := by simp [d_sndX_assoc j n n' h, S.i_q]

/-- The inverse `τ = (s, -e)` with `je = d s - s d` (l. 1009). -/
@[simps]
def cokerToCone : R ⟶ cone j where
  f n := S.s n ≫ inrX j n - (S.s n ≫ D.d n (n - 1) ≫ S.t (n - 1)) ≫ inlX j (n - 1) n
    (down_rel_pred n)
  comm' n n' h := by
    obtain rfl : n' = n - 1 := by simp at h; omega
    apply ext_to_X j (n - 1) (n - 1 - 1) (down_rel_pred _)
    · simp [d_fstX j n (n - 1) (n - 1 - 1) h (down_rel_pred _), S.s_d_t_d]
    · simp [d_sndX j n (n - 1) h, S.s_d n (n - 1)]

lemma cokerToCone_coneToCoker : cokerToCone S ≫ coneToCoker S = 𝟙 R := by
  ext n; simp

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
        · simp [inlX_d_assoc j n (n - 1) (n - 1 - 1) (down_rel_pred n) (down_rel_pred _)]
        · simp [inlX_d_assoc j n (n - 1) (n - 1 - 1) (down_rel_pred n) (down_rel_pred _)]
      · apply ext_to_X j n (n - 1) (down_rel_pred n)
        · simp [d_fstX j _ _ _ (down_rel_succ n) (down_rel_pred n)]
          nth_rewrite 1 [S.d_t n (n - 1)]
          abel
        · simp [d_sndX j _ _ (down_rel_succ n)]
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
  it n := by simp [← J.star_comp]
  sq n := by simp [← J.star_comp]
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

end _Consolidated_006

-- Source: HSFormal.LTheory.Cylinder
section _Consolidated_007

@[expose] public section

/-!
# The algebraic cylinder (L-theory module M2)

For a homotopy isometry `e = (f, g) : (C, φ) ≃ (C', φ')`, the pair
`j = (f, 1) : C ⊕ C' ⟶ C'` with boundary `(C, φ) ⊕ (C', -φ')` and relative structure the
symmetrized Kar homotopy `δφ : f φ f^* ≃ φ'` is a Poincaré pair [Ran89, 3.10]: on the
boundary summand `ι`, `Ψ ι = -φ f` (`bdInc_comp_relDuality`), and `ι p_C^*` is a Kar homotopy
inverse of
`λ = (-1)^r inlX^* k^*` for the kernel inclusion `k = (p, -f) : C ⟶ C ⊕ C'`, the cone homotopy
being `h(x, c) = (0, x)`.  Hence homotopy-isometric complexes are cobordant and `P ⊕ -P` is
null-cobordant.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

section KarSymm

variable {C : ChainComplex V ℤ}

/-- Ranicki's `T` commutes with Kar compression: `T(q^* h q) = q^* (T h) q`. -/
lemma transposeHomFamily_conj (q : C ⟶ C) (h : ∀ i k, (dualComplex J N C).X i ⟶ C.X k) :
    transposeHomFamily J N (fun i k ↦ (dualHom J N q).f i ≫ h i k ≫ q.f k) =
      fun i k ↦ (dualHom J N q).f i ≫ transposeHomFamily J N h i k ≫ q.f k := by
  funext r r'
  simp only [transposeHomFamily, dualHom_f, J.star_comp, J.star_star, bidual_hom_f,
    Linear.units_smul_comp, Linear.comp_units_smul, assoc, f_comp_eqToHom q (sub_sub_cancel N r')]

variable [Linear ℚ V]

/-- Symmetrizing a Kar homotopy gives a Kar homotopy. -/
lemma kar_symmHomotopy_hom {q : C ⟶ C} (hq : q ≫ q = q) {φ φ' : dualComplex J N C ⟶ C}
    (hφ : IsStrictSymm J N φ) (hφ' : IsStrictSymm J N φ') (H : Homotopy φ φ')
    (hH : ∀ r r', (dualHom J N q).f r ≫ H.hom r r' ≫ q.f r' = H.hom r r') (r r' : ℤ) :
    (dualHom J N q).f r ≫ (symmHomotopy hφ hφ' H).hom r r' ≫ q.f r' =
      (symmHomotopy hφ hφ' H).hom r r' := by
  have e : H.hom = fun i k ↦ (dualHom J N q).f i ≫ H.hom i k ≫ q.f k :=
    funext₂ fun i k ↦ (hH i k).symm
  have hq' (i : ℤ) : q.f i ≫ q.f i = q.f i := by rw [← comp_f, hq]
  have hq'' (i : ℤ) : (dualHom J N q).f i ≫ (dualHom J N q).f i = (dualHom J N q).f i := by
    rw [← comp_f, ← dualHom_comp, hq]
  rw [symmHomotopy_hom, e, transposeHomFamily_conj]
  simp only [Pi.smul_apply, Pi.add_apply, Linear.comp_smul, Linear.smul_comp, comp_add, add_comp,
    assoc, hq', reassoc_of% (hq'' r)]

end KarSymm

namespace SymPoincare.HomotopyIsometry

variable {P Q : SymPoincare J N} (e : HomotopyIsometry P Q)
  (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r))

/-- The boundary map `j = (f, 1) : C ⊕ C' ⟶ C'` of the cylinder. -/
def cylJ : (P.sum Q.neg b).C ⟶ Q.C := sumFst b ≫ e.f + sumSnd b ≫ Q.p

@[reassoc (attr := simp)]
lemma sumInl_cylJ : sumInl b ≫ e.cylJ b = e.f := by simp [cylJ]

@[reassoc (attr := simp)]
lemma sumInr_cylJ : sumInr b ≫ e.cylJ b = Q.p := by simp [cylJ]

lemma cylJ_kar : (P.sum Q.neg b).p ≫ e.cylJ b ≫ Q.p = e.cylJ b := by
  simp [cylJ, add_comp]

@[reassoc (attr := simp)]
lemma dualHom_cylJ_dualHom_sumInl :
    dualHom J N (e.cylJ b) ≫ dualHom J N (sumInl b) = dualHom J N e.f := by
  rw [← dualHom_comp, sumInl_cylJ]

@[reassoc (attr := simp)]
lemma dualHom_cylJ_dualHom_sumInr :
    dualHom J N (e.cylJ b) ≫ dualHom J N (sumInr b) = dualHom J N Q.p := by
  rw [← dualHom_comp, sumInr_cylJ]

lemma dualHom_cylJ_conj : dualHom J N (e.cylJ b) ≫ (P.sum Q.neg b).φ ≫ e.cylJ b =
    dualHom J N e.f ≫ P.φ ≫ e.f + -Q.φ := by
  simp [comp_add, add_comp]

/-- The kernel inclusion `k = (p, -f) : C ⟶ C ⊕ C'` of `j = (f, 1)`. -/
def cylKer : P.C ⟶ (P.sum Q.neg b).C := P.p ≫ sumInl b - e.f ≫ sumInr b

@[reassoc (attr := simp)]
lemma cylKer_cylJ : e.cylKer b ≫ e.cylJ b = 0 := by simp [cylKer, sub_comp]

@[reassoc (attr := simp)]
lemma dualHom_sumFst_p_dualHom_sumInl :
    dualHom J N (sumFst b ≫ P.p) ≫ dualHom J N (sumInl b) = dualHom J N P.p := by
  rw [← dualHom_comp, sumInl_sumFst_assoc]

@[reassoc (attr := simp)]
lemma dualHom_sumFst_p_dualHom_sumInr :
    dualHom J N (sumFst b ≫ P.p) ≫ dualHom J N (sumInr b) = 0 := by
  rw [← dualHom_comp, sumInr_sumFst_assoc, zero_comp, dualHom_zero]

variable [Linear ℚ V]

/-- The symmetrized Kar homotopy `f φ f^* ≃ φ'`. -/
def cylHomotopy : Homotopy (dualHom J N e.f ≫ P.φ ≫ e.f) Q.φ :=
  symmHomotopy (P.symm.conj e.f) Q.symm (karHomotopy (p := dualHom J N Q.p) (q := Q.p) e.conj
    (by simp only [assoc, e.f_comp_p]; rw [← assoc, ← dualHom_comp, e.f_comp_p]) Q.φ_kar)

lemma cylHomotopy_kar (r r' : ℤ) :
    (dualHom J N Q.p).f r ≫ e.cylHomotopy.hom r r' ≫ Q.p.f r' = e.cylHomotopy.hom r r' := by
  refine kar_symmHomotopy_hom Q.p_idem _ _ _ (fun r r' ↦ ?_) r r'
  have h₁ (i : ℤ) : Q.p.f i ≫ Q.p.f i = Q.p.f i := by rw [← comp_f, Q.p_idem]
  have h₂ : J.star (Q.p.f (N - r)) ≫ J.star (Q.p.f (N - r)) = J.star (Q.p.f (N - r)) := by
    rw [← J.star_comp, h₁]
  simp [h₁, reassoc_of% h₂]

/-- The relative structure `δφ` of the cylinder: `j (φ ⊕ -φ') j^* = f φ f^* - φ' ≃ 0`. -/
def cylδφ : Homotopy (dualHom J N (e.cylJ b) ≫ (P.sum Q.neg b).φ ≫ e.cylJ b) 0 :=
  homotopyCongr (e.cylHomotopy.add (Homotopy.refl (-Q.φ))) (e.dualHom_cylJ_conj b).symm (by simp)

@[simp]
lemma cylδφ_hom (r r' : ℤ) : (e.cylδφ b).hom r r' = e.cylHomotopy.hom r r' := by
  simp [cylδφ]

lemma dualHom_pD_comp_cylδφ_hom (r r' : ℤ) :
    (dualHom J N Q.p).f r ≫ (e.cylδφ b).hom r r' = (e.cylδφ b).hom r r' := by
  rw [cylδφ_hom]
  conv_lhs => rw [← e.cylHomotopy_kar r r']
  rw [← assoc, ← comp_f, ← dualHom_comp, Q.p_idem, e.cylHomotopy_kar]

variable [HasBinaryBiproducts V]

lemma cyl_poincare (h : (P.sum Q.neg b).p ≫ e.cylJ b = e.cylJ b ≫ Q.p) :
    IsKarEquiv (dualHom J (N + 1) (coneMap _ _ h)) Q.p (relDuality (e.cylδφ b)) := by
  have hpP : dualHom J N P.p ≫ dualHom J N P.p = dualHom J N P.p := by
    rw [← dualHom_comp, P.p_idem]
  have hpJ : dualHom J (N + 1) (coneMap _ _ h) ≫ dualHom J (N + 1) (coneMap _ _ h) =
      dualHom J (N + 1) (coneMap _ _ h) := by
    rw [← dualHom_comp, coneMap_idem h (P.sum Q.neg b).p_idem Q.p_idem]
  have hH := coneHomotopy (Q.p ≫ sumInr b) h
    (by simp [cylKer] : ((sumFst b ≫ P.p) ≫ e.cylKer b) ≫ e.cylJ b = e.cylJ b ≫ 0)
    (by simp [cylKer, cylJ, comp_sub]; abel) (by simp)
  have hs : dualHom J N P.p ≫
      (dualHom J N (sumFst b ≫ P.p) ≫ bdInc (J := J) (N := N) (e.cylJ b)) ≫
        dualHom J (N + 1) (coneMap _ _ h) = dualHom J N (sumFst b ≫ P.p) ≫ bdInc (e.cylJ b) := by
    simp only [assoc]
    rw [bdInc_comp_dualHom_coneMap]
    simp only [← assoc, ← dualHom_comp]
    congr 2
    simp [add_comp]
  have hπ : IsKarEquiv (dualHom J (N + 1) (coneMap _ _ h)) (dualHom J N P.p)
      (coneDualFst (e.cylJ b) (e.cylKer b) (e.cylKer_cylJ b)) := by
    refine ⟨_, hs, ⟨Homotopy.ofEq ?_⟩, ⟨homotopyCongr (dualHomotopy J (N + 1) hH).symm
      (coneDualFst_comp_bdInc _ _ _ _).symm rfl⟩⟩
    rw [assoc, bdInc_comp_coneDualFst, ← dualHom_comp]
    simp [cylKer]
  have hP : IsKarEquiv (dualHom J N P.p) P.p P.φ := P.poincare
  have hφf : IsKarEquiv (dualHom J N P.p) Q.p (P.φ ≫ e.f) :=
    hP.comp ⟨e.g, e.g_kar, ⟨e.gf⟩, ⟨e.fg⟩⟩ hpP P.p_idem Q.p_idem
  refine (hπ.comp hφf.neg hpJ hpP Q.p_idem).of_homotopy ?_
  have hsΨ : (dualHom J N (sumFst b ≫ P.p) ≫ bdInc (e.cylJ b)) ≫ relDuality (e.cylδφ b) =
      -(P.φ ≫ e.f) := by
    simp [comp_add]
  rw [← hsΨ]
  exact homotopyCongr (((homotopyCongr (dualHomotopy J (N + 1) hH) rfl
    (coneDualFst_comp_bdInc _ _ (e.cylKer_cylJ b) _).symm).symm.compRight
      (relDuality (e.cylδφ b))))
    (by simp only [assoc]) (dualHom_coneMap_comp_relDuality h _ (P.sum Q.neg b).dualHom_p_comp_φ
      (e.dualHom_pD_comp_cylδφ_hom b))

omit [HasBinaryBiproducts V] in
lemma isSymmHomotopy_cylδφ : IsSymmHomotopy J N (e.cylδφ b) := by
  have hs : IsSymmHomotopy J N e.cylHomotopy := isSymmHomotopy_symmHomotopy _ _ _
  rw [IsSymmHomotopy, transposeHomotopy_hom] at hs ⊢
  rwa [show (e.cylδφ b).hom = e.cylHomotopy.hom from funext₂ (e.cylδφ_hom b)]

/-- The algebraic cylinder of a homotopy isometry `e = (f, g) : P ≃ Q`: the Poincaré pair
`((f, 1) : P ⊕ -Q ⟶ Q, (δφ, φ ⊕ -φ'))` with `δφ : f φ f^* ≃ φ'` [Ran89, 3.10]. -/
@[simps]
def cylinder : SymPair J N where
  bd := P.sum Q.neg b
  D := Q.C
  pD := Q.p
  pD_idem := Q.p_idem
  support := Q.support.mono le_rfl (by omega)
  j := e.cylJ b
  j_kar := e.cylJ_kar b
  δφ := e.cylδφ b
  δφ_kar r r' := by rw [cylδφ_hom, e.cylHomotopy_kar]
  symm := e.isSymmHomotopy_cylδφ b
  poincare := e.cyl_poincare b _

include e in
/-- Homotopy-isometric complexes are cobordant: `P ⊕ -Q` bounds the cylinder. -/
theorem nullCobordant_sum_neg : NullCobordant (P.sum Q.neg b) :=
  ⟨e.cylinder b, rfl⟩

include e in
theorem cobordant (b : ∀ r, UnitaryBicone J (P.C.X r) (Q.C.X r)) : Cobordant P Q :=
  ⟨b, e.nullCobordant_sum_neg _⟩

end SymPoincare.HomotopyIsometry

namespace SymPoincare

variable [Linear ℚ V] [HasBinaryBiproducts V]

/-- `P ⊕ -P` is null-cobordant (the cylinder of the identity). -/
theorem nullCobordant_sum_neg_self (P : SymPoincare J N)
    (b : ∀ r, BinaryBicone (P.C.X r) (P.C.X r)) :
    NullCobordant (P.sum P.neg b) :=
  (HomotopyIsometry.refl P).nullCobordant_sum_neg b

/-- `P` is cobordant to itself. -/
theorem cobordant_refl (P : SymPoincare J N) (b : ∀ r, UnitaryBicone J (P.C.X r) (P.C.X r)) :
    Cobordant P P :=
  (HomotopyIsometry.refl P).cobordant b

theorem Isometric.cobordant {P Q : SymPoincare J N} (h : Isometric P Q)
    (b : ∀ r, UnitaryBicone J (P.C.X r) (Q.C.X r)) : Cobordant P Q :=
  h.some.cobordant b

end SymPoincare

end

end HSFormal.LTheory

end

end _Consolidated_007

-- Source: HSFormal.LTheory.ConcreteL
section _Consolidated_008

@[expose] public section

/-!
# The concrete L-group `Lconc` (L-theory module M5)

For an `InvCat` `A`, `Lconc A N` is the abelian group generated by the `N`-dimensional strictly
symmetric Poincaré complexes in `Kar A`, modulo `[P ⊕_b Q] = [P] + [Q]` for unitary bicones `b`
and `[P] = 0` for null-cobordant `P` (`blueprint/L-theory-design.md` §2.3).  By design §2.1 it is
Ranicki's `L^p_N(A)` for `N ≥ 0`; since complexes are supported in `[0, N]`, `Lconc A N = 0` for
`N < 0` (design, audit addendum).

* `Lconc.cls`: the class of a complex; it is additive for any bicone family (`cls_sum`),
  `cls_neg`, invariant under homotopy isometries (`cls_eq_of_isometry`, [Ran89, 3.10]) and
  cobordisms, and every element is a class (`cls_surjective`).
* `SymPoincare.cut`: the summand cut out by a `φ`-self-adjoint chain idempotent; `cls` is additive
  along orthogonal decompositions (`cls_cut_sum`).
* `Lconc.map`: functoriality along `InvFunctor`s, invariance under unitary natural isomorphisms
  (`map_eq_of_unitaryIso`) and additivity along finite unitary sums (`map_finSum`).
* `InvCat.pi`, `InvCat.finSupp`: products and finite-support sums of `InvCat`s, with the
  comparison maps `Lconc (∏ Aᵢ) → ∏ Lconc Aᵢ` (bijective for finite index sets) and
  `Lconc (⊕ Aᵢ) → ∏ Lconc Aᵢ` (injective, with finitely supported image).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

universe v u

section Cut

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

namespace SymPoincare

/-- A homotopy isometry given by strict identities. -/
def HomotopyIsometry.ofEq {P Q : SymPoincare J N} (f : P.C ⟶ Q.C) (g : Q.C ⟶ P.C)
    (f_kar : P.p ≫ f ≫ Q.p = f) (g_kar : Q.p ≫ g ≫ P.p = g) (fg : f ≫ g = P.p)
    (gf : g ≫ f = Q.p) (conj : dualHom J N f ≫ P.φ ≫ f = Q.φ) : HomotopyIsometry P Q :=
  ⟨f, g, f_kar, g_kar, .ofEq fg, .ofEq gf, .ofEq conj⟩

/-- Sums along different bicone families are isometric. -/
def sumIsometry (P Q : SymPoincare J N) (b b' : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) :
    HomotopyIsometry (P.sum Q b) (P.sum Q b') := by
  refine .ofEq (sumFst b ≫ P.p ≫ sumInl b' + sumSnd b ≫ Q.p ≫ sumInr b')
    (sumFst b' ≫ P.p ≫ sumInl b + sumSnd b' ≫ Q.p ≫ sumInr b) ?_ ?_ ?_ ?_ ?_ <;>
    simp [add_comp, comp_add]

variable (P : SymPoincare J N)

/-- A chain idempotent `e` of `P` commuting with `p` and self-adjoint for `φ` (`e^* φ = φ e`). -/
structure IsReducing (e : P.C ⟶ P.C) : Prop where
  idem : e ≫ e = e
  comm : e ≫ P.p = P.p ≫ e
  adj : dualHom J N e ≫ P.φ = P.φ ≫ e

namespace IsReducing

attribute [reassoc] idem comm adj

variable {P} {e e' : P.C ⟶ P.C}

lemma kar (he : P.IsReducing e) : P.p ≫ e ≫ P.p ≫ e = P.p ≫ e := by
  rw [he.comm_assoc, P.p_idem_assoc, he.idem]

lemma zero : P.IsReducing 0 := ⟨by simp, by simp, by simp⟩

/-- The sum of orthogonal reducing idempotents. -/
lemma add (he : P.IsReducing e) (he' : P.IsReducing e') (h : e ≫ e' = 0) (h' : e' ≫ e = 0) :
    P.IsReducing (e + e') :=
  ⟨by simp [add_comp, comp_add, he.idem, he'.idem, h, h'],
    by simp [add_comp, comp_add, he.comm, he'.comm],
    by simp [add_comp, comp_add, he.adj, he'.adj]⟩

/-- Finite sums of pairwise orthogonal reducing idempotents are reducing. -/
lemma sum {ι : Type*} (s : Finset ι) {e : ι → (P.C ⟶ P.C)} (he : ∀ i, P.IsReducing (e i))
    (horth : ∀ i j, i ≠ j → e i ≫ e j = 0) : P.IsReducing (∑ i ∈ s, e i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using zero
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    refine (he a).add ih ?_ ?_
    · rw [comp_sum]; exact Finset.sum_eq_zero fun i hi ↦ horth a i (by rintro rfl; exact ha hi)
    · rw [sum_comp]; exact Finset.sum_eq_zero fun i hi ↦ horth i a (by rintro rfl; exact ha hi)

end IsReducing

/-- The summand `(C, pe, φe)` cut out by a reducing idempotent `e`. -/
@[simps, reducible]
def cut {e : P.C ⟶ P.C} (he : P.IsReducing e) : SymPoincare J N where
  C := P.C
  p := P.p ≫ e
  p_idem := by rw [assoc, he.kar]
  support r hr := by simp [P.support r hr]
  φ := P.φ ≫ e
  φ_kar := by
    simp only [dualHom_comp, assoc, P.dualHom_p_comp_φ_assoc, he.adj_assoc, he.idem_assoc]
    rw [he.comm_assoc, he.idem, P.φ_comp_p_assoc]
  symm := by
    have h : dualHom J N e ≫ P.φ ≫ e = P.φ ≫ e := by rw [he.adj_assoc, he.idem]
    exact h ▸ P.symm.conj e
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := P.poincare
    have hψ' : P.p ≫ ψ = ψ := by rw [← hψ]; simp
    have hd : dualHom J N e ≫ dualHom J N e = dualHom J N e := by rw [← dualHom_comp, he.idem]
    have hdc : dualHom J N e ≫ dualHom J N P.p = dualHom J N P.p ≫ dualHom J N e := by
      rw [← dualHom_comp, ← dualHom_comp, he.comm]
    refine ⟨e ≫ ψ ≫ dualHom J N e, ?_, ⟨homotopyCongr ((H₁.compRight e).compLeft e) ?_ ?_⟩,
      ⟨homotopyCongr ((H₂.compRight (dualHom J N e)).compLeft (dualHom J N e)) ?_ ?_⟩⟩
    · simp only [assoc, dualHom_comp]
      rw [he.idem_assoc, reassoc_of% hd, hdc, ← he.comm_assoc, reassoc_of% hψ]
    · simp [he.adj_assoc, he.idem]
    · rw [he.comm_assoc, he.idem]
    · simp [he.adj_assoc, he.idem_assoc]
    · rw [dualHom_comp, reassoc_of% hdc, hd, hdc]

/-- `P ≃ P.cut e` when `pe = p`. -/
def cutIsometry {e : P.C ⟶ P.C} (he : P.IsReducing e) (h : P.p ≫ e = P.p) :
    HomotopyIsometry P (P.cut he) :=
  have h' : P.φ ≫ e = P.φ := by rw [← P.φ_comp_p, assoc, h]
  .ofIso (Iso.refl _) (by simp [h]) (by simp [h'])

/-- Cuts along equal idempotents are isometric. -/
def cutCongr {e e' : P.C ⟶ P.C} (he : P.IsReducing e) (he' : P.IsReducing e') (h : e = e') :
    HomotopyIsometry (P.cut he) (P.cut he') :=
  .ofIso (Iso.refl _) (by simp [h]) (by simp [h])

/-- `P.cut (e₁ + e₂) ≃ P.cut e₁ ⊕ P.cut e₂` for orthogonal reducing idempotents. -/
def cutAddIsometry {e₁ e₂ : P.C ⟶ P.C} (h₁ : P.IsReducing e₁) (h₂ : P.IsReducing e₂)
    (h₁₂ : e₁ ≫ e₂ = 0) (h₂₁ : e₂ ≫ e₁ = 0) (b : ∀ r, BinaryBicone (P.C.X r) (P.C.X r)) :
    HomotopyIsometry (P.cut (h₁.add h₂ h₁₂ h₂₁)) ((P.cut h₁).sum (P.cut h₂) b) := by
  have h₁₂' {Z} (h : P.C ⟶ Z) : e₁ ≫ e₂ ≫ h = 0 := by rw [← assoc, h₁₂, zero_comp]
  have h₂₁' {Z} (h : P.C ⟶ Z) : e₂ ≫ e₁ ≫ h = 0 := by rw [← assoc, h₂₁, zero_comp]
  refine .ofEq (P.p ≫ e₁ ≫ sumInl b + P.p ≫ e₂ ≫ sumInr b)
    (sumFst b ≫ P.p ≫ e₁ + sumSnd b ≫ P.p ≫ e₂) ?_ ?_ ?_ ?_ ?_ <;>
    simp [add_comp, comp_add, h₁.comm_assoc, h₂.comm_assoc, h₁.idem_assoc, h₂.idem_assoc,
      h₁.idem, h₂.idem, h₁₂, h₂₁, h₁₂', h₂₁', h₁.adj_assoc, h₂.adj_assoc]

/-- The degenerate complex `(C, 0, 0)`. -/
@[simps]
def zero (C : ChainComplex V ℤ) : SymPoincare J N where
  C := C
  p := 0
  p_idem := by simp
  support _ _ := rfl
  φ := 0
  φ_kar := by simp
  symm := by simp [IsStrictSymm]
  poincare := ⟨0, by simp, ⟨.ofEq (by simp)⟩, ⟨.ofEq (by simp)⟩⟩

/-- Two complexes with `p = 0` are isometric. -/
def isometryOfPEqZero {P Q : SymPoincare J N} (hP : P.p = 0) (hQ : Q.p = 0) :
    HomotopyIsometry P Q :=
  have hφ : Q.φ = 0 := by rw [← Q.φ_comp_p, hQ, comp_zero]
  .ofEq 0 0 (by simp) (by simp) (by simp [hP]) (by simp [hQ]) (by simp [hφ])

end SymPoincare

end Cut

/-! ### The group `Lconc` -/

namespace Lconc

variable (A : InvCat) (N : ℤ)

/-- The defining relations of `Lconc A N` (design §2.3). -/
inductive Rel : FreeAddCommGroup (SymPoincare A.inv N) → Prop
  | sum (P Q : SymPoincare A.inv N) (b : ∀ r, UnitaryBicone A.inv (P.C.X r) (Q.C.X r)) :
      Rel (.of (P.sum Q fun r ↦ (b r).toBinaryBicone) - .of P - .of Q)
  | null (P : SymPoincare A.inv N) : NullCobordant P → Rel (.of P)

end Lconc

/-- The concrete L-group: strict `N`-dimensional symmetric Poincaré complexes in `Kar A` modulo
unitary sums and null-cobordisms (design §2.3; `= L^p_N(A)` for `N ≥ 0` by §2.1). -/
def Lconc (A : InvCat) (N : ℤ) : Type :=
  FreeAddCommGroup (SymPoincare A.inv N) ⧸ AddSubgroup.closure {x | Lconc.Rel A N x}

namespace Lconc

variable {A B C : InvCat} {N : ℤ}

instance : AddCommGroup (Lconc A N) :=
  inferInstanceAs (AddCommGroup (_ ⧸ AddSubgroup.closure _))

/-- The class `[P] ∈ Lconc A N` of a Poincaré complex. -/
def cls (P : SymPoincare A.inv N) : Lconc A N :=
  QuotientAddGroup.mk (s := AddSubgroup.closure {x | Rel A N x}) (.of P)

lemma cls_sum_unitary (P Q : SymPoincare A.inv N)
    (b : ∀ r, UnitaryBicone A.inv (P.C.X r) (Q.C.X r)) :
    cls (P.sum Q fun r ↦ (b r).toBinaryBicone) = cls P + cls Q := by
  have h : (QuotientAddGroup.mk (FreeAddCommGroup.of (P.sum Q fun r ↦ (b r).toBinaryBicone) -
      .of P - .of Q) : Lconc A N) = 0 :=
    (QuotientAddGroup.eq_zero_iff _).mpr (AddSubgroup.subset_closure (Rel.sum P Q b))
  rwa [QuotientAddGroup.mk_sub, QuotientAddGroup.mk_sub, sub_sub, sub_eq_zero] at h

lemma cls_eq_zero {P : SymPoincare A.inv N} (h : NullCobordant P) : cls P = 0 :=
  (QuotientAddGroup.eq_zero_iff _).mpr (AddSubgroup.subset_closure (Rel.null P h))

/-- The universal property: a function on complexes, additive on unitary sums and vanishing on
null-cobordant complexes, descends to `Lconc A N`. -/
def lift {M : Type*} [AddCommGroup M] (f : SymPoincare A.inv N → M)
    (hsum : ∀ P Q (b : ∀ r, UnitaryBicone A.inv (P.C.X r) (Q.C.X r)),
      f (P.sum Q fun r ↦ (b r).toBinaryBicone) = f P + f Q)
    (hnull : ∀ P, NullCobordant P → f P = 0) : Lconc A N →+ M :=
  QuotientAddGroup.lift _ (FreeAddCommGroup.lift f) <| (AddSubgroup.closure_le _).mpr <| by
    rintro x (⟨P, Q, b⟩ | ⟨P, hP⟩)
    · simp [hsum]
    · simp [hnull P hP]

@[simp]
lemma lift_cls {M : Type*} [AddCommGroup M] (f : SymPoincare A.inv N → M) (hsum hnull)
    (P : SymPoincare A.inv N) : lift f hsum hnull (cls P) = f P :=
  FreeAddCommGroup.lift_apply_of f P

@[ext]
lemma hom_ext {M : Type*} [AddCommGroup M] {f g : Lconc A N →+ M}
    (h : ∀ P, f (cls P) = g (cls P)) : f = g :=
  QuotientAddGroup.addMonoidHom_ext _ (FreeAddCommGroup.lift_ext _ _ h)

/-- Unitary bicones chosen in `A`. -/
def ub (P Q : SymPoincare A.inv N) (r : ℤ) : UnitaryBicone A.inv (P.C.X r) (Q.C.X r) :=
  (A.unitary _ _).some

lemma cls_neg (P : SymPoincare A.inv N) : cls P.neg = -cls P := by
  rw [eq_neg_iff_add_eq_zero, add_comm, ← cls_sum_unitary P P.neg (ub P P.neg)]
  exact cls_eq_zero (P.nullCobordant_sum_neg_self _)

/-- Homotopy-isometric complexes have equal classes ([Ran89, 3.10] via the cylinder). -/
lemma cls_eq_of_isometry {P Q : SymPoincare A.inv N} (e : P.HomotopyIsometry Q) :
    cls P = cls Q := by
  have h := cls_eq_zero (e.nullCobordant_sum_neg fun r ↦ (ub P Q.neg r).toBinaryBicone)
  rwa [cls_sum_unitary, cls_neg, add_neg_eq_zero] at h

lemma cls_eq_of_isometric {P Q : SymPoincare A.inv N} (h : P.Isometric Q) : cls P = cls Q :=
  cls_eq_of_isometry h.some

/-- Additivity along any family of (not necessarily unitary) bicones. -/
lemma cls_sum (P Q : SymPoincare A.inv N) (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) :
    cls (P.sum Q b) = cls P + cls Q := by
  rw [cls_eq_of_isometry (P.sumIsometry Q b fun r ↦ (ub P Q r).toBinaryBicone), cls_sum_unitary]

lemma cls_eq_of_cobordant {P Q : SymPoincare A.inv N} (h : Cobordant P Q) : cls P = cls Q := by
  obtain ⟨b, h⟩ := h
  rwa [← sub_eq_zero, sub_eq_add_neg, ← cls_neg, ← cls_sum, cls_eq_zero]

lemma cls_cut_add (P : SymPoincare A.inv N) {e₁ e₂ : P.C ⟶ P.C} (h₁ : P.IsReducing e₁)
    (h₂ : P.IsReducing e₂) (h₁₂ : e₁ ≫ e₂ = 0) (h₂₁ : e₂ ≫ e₁ = 0) :
    cls (P.cut (h₁.add h₂ h₁₂ h₂₁)) = cls (P.cut h₁) + cls (P.cut h₂) := by
  rw [cls_eq_of_isometry (P.cutAddIsometry h₁ h₂ h₁₂ h₂₁ fun r ↦ (ub P P r).toBinaryBicone),
    cls_sum]

lemma cls_cut_eq {P : SymPoincare A.inv N} {e e' : P.C ⟶ P.C} (he : P.IsReducing e)
    (he' : P.IsReducing e') (h : e = e') : cls (P.cut he) = cls (P.cut he') :=
  cls_eq_of_isometry (P.cutCongr he he' h)

lemma cls_cut_zero (P : SymPoincare A.inv N) : cls (P.cut .zero) = 0 := by
  have h := cls_cut_add P .zero .zero (by simp) (by simp)
  rwa [cls_cut_eq _ .zero (by simp), left_eq_add] at h

lemma cls_eq_zero_of_p_eq_zero {P : SymPoincare A.inv N} (h : P.p = 0) : cls P = 0 := by
  rw [cls_eq_of_isometry (SymPoincare.isometryOfPEqZero h (by simp : (P.cut .zero).p = 0)),
    cls_cut_zero]

lemma cls_cut_of_eq (P : SymPoincare A.inv N) {e : P.C ⟶ P.C} (he : P.IsReducing e)
    (h : P.p ≫ e = P.p) : cls (P.cut he) = cls P :=
  (cls_eq_of_isometry (P.cutIsometry he h)).symm

/-- `cls` is additive along a finite family of orthogonal reducing idempotents. -/
lemma cls_cut_sum (P : SymPoincare A.inv N) {ι : Type*} (s : Finset ι) (e : ι → (P.C ⟶ P.C))
    (he : ∀ i, P.IsReducing (e i)) (horth : ∀ i j, i ≠ j → e i ≫ e j = 0)
    (hs : P.IsReducing (∑ i ∈ s, e i)) :
    cls (P.cut hs) = ∑ i ∈ s, cls (P.cut (he i)) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using cls_cut_eq hs .zero (by simp) |>.trans (cls_cut_zero P)
  | insert a s ha ih =>
    have hs' := SymPoincare.IsReducing.sum s he horth
    have h₁ : e a ≫ ∑ i ∈ s, e i = 0 := by
      rw [comp_sum]; exact Finset.sum_eq_zero fun i hi ↦ horth a i (by rintro rfl; exact ha hi)
    have h₂ : (∑ i ∈ s, e i) ≫ e a = 0 := by
      rw [sum_comp]; exact Finset.sum_eq_zero fun i hi ↦ horth i a (by rintro rfl; exact ha hi)
    calc cls (P.cut hs) = cls (P.cut ((he a).add hs' h₁ h₂)) :=
          cls_cut_eq _ _ (Finset.sum_insert ha)
      _ = _ := by rw [cls_cut_add P (he a) hs' h₁ h₂, ih hs', Finset.sum_insert ha]

/-- `Lconc A N = 0` for `N < 0`: complexes are concentrated in degrees `[0, N]`. -/
lemma cls_eq_zero_of_neg (hN : N < 0) (P : SymPoincare A.inv N) : cls P = 0 :=
  cls_eq_zero_of_p_eq_zero (by ext r; exact P.support r (by omega))

open ZeroObject in
/-- Every element of `Lconc A N` is the class of a single complex. -/
lemma cls_surjective : Function.Surjective (cls : SymPoincare A.inv N → Lconc A N) := by
  intro x
  obtain ⟨x, rfl⟩ := QuotientAddGroup.mk_surjective x
  induction x using FreeAddCommGroup.induction_on with
  | zero => exact ⟨.zero 0, cls_eq_zero_of_p_eq_zero rfl⟩
  | of P => exact ⟨P, rfl⟩
  | neg P _ => exact ⟨P.neg, cls_neg P⟩
  | add x y hx hy =>
    obtain ⟨P, hP⟩ := hx
    obtain ⟨Q, hQ⟩ := hy
    exact ⟨P.sum Q fun r ↦ (ub P Q r).toBinaryBicone, by
      rw [cls_sum, hP, hQ]; rfl⟩

end Lconc

/-! ### Functoriality -/

section Retract

variable {A B : InvCat} {N : ℤ} {Φ Ψ : A ⟶ B} (ι : Ψ.F ⟶ Φ.F)

/-- The adjoint `ι^* : Φ ⟶ Ψ` of a natural transformation of duality-preserving functors. -/
@[simps]
def adjNatTrans : Φ.F ⟶ Ψ.F where
  app X := B.inv.star (ι.app X)
  naturality X Y f := by
    have := congrArg B.inv.star (ι.naturality (A.inv.star f))
    simpa [B.inv.star_comp, Φ.map_star, Ψ.map_star, B.inv.star_star] using this.symm

@[reassoc (attr := simp)]
lemma map_comp_star_app {X Y : A} (f : X ⟶ Y) :
    Φ.F.map f ≫ B.inv.star (ι.app Y) = B.inv.star (ι.app X) ≫ Ψ.F.map f :=
  (adjNatTrans ι).naturality f

/-- The chain map `ι_C : Ψ(C) ⟶ Φ(C)`. -/
abbrev natChain {Φ Ψ : A ⟶ B} (ι : Ψ.F ⟶ Φ.F) (C : ChainComplex A ℤ) :
    (Ψ : InvFunctor A.inv B.inv).mapC C ⟶ (Φ : InvFunctor A.inv B.inv).mapC C :=
  (NatTrans.mapHomologicalComplex ι _).app C

variable (P : SymPoincare A.inv N)

/-- The idempotent `ι^* ι` of `Φ(C)` for an isometric embedding `ι : Ψ ⟶ Φ`. -/
abbrev retractIdem : (P.map Φ).C ⟶ (P.map Φ).C := natChain (adjNatTrans ι ≫ ι) P.C

omit ι in
@[reassoc (attr := simp)]
lemma map_p_f_idem (F : A ⥤ B) (r : ℤ) :
    F.map (P.p.f r) ≫ F.map (P.p.f r) = F.map (P.p.f r) := by
  rw [← F.map_comp, ← comp_f, P.p_idem]

variable {ι} (hι : ∀ X, ι.app X ≫ B.inv.star (ι.app X) = 𝟙 _)
include hι

lemma isReducing_retractIdem : (P.map Φ).IsReducing (retractIdem ι P) where
  idem := by ext; simp [reassoc_of% (hι _)]
  comm := by ext; simp
  adj := by ext; simp [B.inv.star_comp, B.inv.star_star]

/-- `Φ(P)` cut down by `ι^* ι` is isometric to `Ψ(P)`. -/
def retractIsometry :
    ((P.map Φ).cut (isReducing_retractIdem P hι)).HomotopyIsometry (P.map Ψ) := by
  have hk (r : ℤ) : Ψ.F.map (A.inv.star (P.p.f (N - r))) ≫ Ψ.F.map (P.φ.f r) ≫
      Ψ.F.map (P.p.f r) = Ψ.F.map (P.φ.f r) := by
    have := congrArg (fun φ ↦ Ψ.F.map (φ.f r)) P.φ_kar
    simpa only [comp_f, dualHom_f, Functor.map_comp] using this
  have hι₂ (X : A) {Z : B} (h : Ψ.F.obj X ⟶ Z) : ι.app X ≫ B.inv.star (ι.app X) ≫ h = h := by
    rw [← assoc, hι, id_comp]
  refine .ofEq ((P.map Φ).p ≫ natChain (adjNatTrans ι) P.C) ((P.map Ψ).p ≫ natChain ι P.C)
    ?_ ?_ ?_ ?_ ?_ <;> ext <;> simp [B.inv.star_star, ← Ψ.map_star, hk, hι₂]

end Retract

namespace Lconc

variable {A B C : InvCat} {N : ℤ}

/-- Functoriality of `Lconc` along duality-preserving functors. -/
def map (Φ : A ⟶ B) : Lconc A N →+ Lconc B N :=
  lift (fun P ↦ cls (P.map Φ))
    (fun P Q b ↦ by rw [cls_eq_of_isometry (SymPoincare.mapSum Φ P Q _), cls_sum])
    (fun _ hP ↦ cls_eq_zero (hP.map Φ))

@[simp]
lemma map_cls (Φ : A ⟶ B) (P : SymPoincare A.inv N) : map Φ (cls P) = cls (P.map Φ) :=
  lift_cls _ _ _ P

@[simp]
lemma map_id : map (𝟙 A) = AddMonoidHom.id (Lconc A N) := by
  ext P; simp; rfl

lemma map_comp (Φ : A ⟶ B) (Ψ : B ⟶ C) :
    map (Φ ≫ Ψ) = (map Ψ).comp (map Φ : Lconc A N →+ _) := by
  ext P; simp; rfl

lemma map_retract {Φ Ψ : A ⟶ B} (ι : Ψ.F ⟶ Φ.F)
    (hι : ∀ X, ι.app X ≫ B.inv.star (ι.app X) = 𝟙 _) (P : SymPoincare A.inv N) :
    cls (P.map Ψ) = cls ((P.map Φ).cut (isReducing_retractIdem P hι)) :=
  (cls_eq_of_isometry (retractIsometry P hι)).symm

/-- Unitarily isomorphic functors induce the same map (design U8). -/
theorem map_eq_of_unitaryIso {Φ Ψ : A ⟶ B} (e : InvCat.UnitaryIso Φ Ψ) :
    (map Φ : Lconc A N →+ _) = map Ψ := by
  ext P
  rw [map_cls, map_cls, map_retract e.iso.inv (fun X ↦ by simp [e.star_inv]), cls_cut_of_eq]
  ext; simp [e.star_inv]

lemma hom_sum_f {ι : Type*} {X Y : ChainComplex B ℤ} (s : Finset ι) (f : ι → (X ⟶ Y)) (r : ℤ) :
    (∑ i ∈ s, f i).f r = ∑ i ∈ s, (f i).f r :=
  map_sum (HomologicalComplex.eval B _ r).mapAddHom f s

/-- Additivity along finite unitary sums of functors (design U8). -/
theorem map_finSum {ι : Type*} [Fintype ι] {Φ : ι → (A ⟶ B)} {S : A ⟶ B}
    (h : InvCat.IsFinSum Φ S) : (map S : Lconc A N →+ _) = ∑ i, map (Φ i) := by
  classical
  ext P
  simp only [map_cls, AddMonoidHom.finsetSum_apply]
  have he i := isReducing_retractIdem P (h.inc_star_self i)
  have horth : ∀ i j, i ≠ j → retractIdem (h.inc i) P ≫ retractIdem (h.inc j) P = 0 :=
    fun i j hij ↦ by ext; simp [reassoc_of% (h.inc_star_ne i j hij)]
  have htot : ∑ i, retractIdem (h.inc i) P = 𝟙 _ := by ext; simp [hom_sum_f, h.total]
  rw [← cls_cut_of_eq (P.map S) (SymPoincare.IsReducing.sum Finset.univ he horth)
    (by rw [htot, comp_id]), cls_cut_sum _ _ _ he horth]
  exact Finset.sum_congr rfl fun i _ ↦ (map_retract _ (h.inc_star_self i) P).symm

/-- A functor all of whose values are zero objects induces the zero map. -/
lemma map_eq_zero_of_isZero {Φ : A ⟶ B} (h : ∀ X, IsZero (Φ.F.obj X)) :
    (map Φ : Lconc A N →+ _) = 0 := by
  ext P
  exact cls_eq_zero_of_p_eq_zero (by ext r; exact (h _).eq_of_src _ _)

end Lconc

/-! ### Products and finite-support sums -/

namespace InvCat

variable {ι : Type} (A : ι → InvCat)

instance : Preadditive (∀ i, A i) where
  homGroup X Y := inferInstanceAs (AddCommGroup (∀ i, X i ⟶ Y i))
  add_comp _ _ _ _ _ _ := funext fun _ ↦ add_comp _ _ _ _ _ _
  comp_add _ _ _ _ _ _ := funext fun _ ↦ comp_add _ _ _ _ _ _

instance : Linear ℚ (∀ i, A i) where
  homModule X Y := inferInstanceAs (Module ℚ (∀ i, X i ⟶ Y i))
  smul_comp _ _ _ _ _ _ := funext fun _ ↦ Linear.smul_comp _ _ _ _ _ _
  comp_smul _ _ _ _ _ _ := funext fun _ ↦ Linear.comp_smul _ _ _ _ _ _

lemma pi_isZero {X : ∀ i, A i} (h : ∀ i, IsZero (X i)) : IsZero X :=
  (IsZero.iff_id_eq_zero _).mpr (funext fun i ↦ (h i).eq_of_src _ _)

open ZeroObject in
instance : HasZeroObject (∀ i, A i) := ⟨⟨fun _ ↦ 0, pi_isZero A fun _ ↦ isZero_zero _⟩⟩

variable {A} in
/-- The componentwise bicone. -/
@[simps]
def piBicone {X Y : ∀ i, A i} (b : ∀ i, BinaryBicone (X i) (Y i)) : BinaryBicone X Y where
  pt i := (b i).pt
  fst i := (b i).fst
  snd i := (b i).snd
  inl i := (b i).inl
  inr i := (b i).inr
  inl_fst := funext fun i ↦ (b i).inl_fst
  inl_snd := funext fun i ↦ (b i).inl_snd
  inr_fst := funext fun i ↦ (b i).inr_fst
  inr_snd := funext fun i ↦ (b i).inr_snd

variable {A} in
/-- The componentwise bicone of unitary bicones is a bilimit. -/
def piBiconeIsBilimit {X Y : ∀ i, A i} (b : ∀ i, UnitaryBicone (A i).inv (X i) (Y i)) :
    (piBicone fun i ↦ (b i).toBinaryBicone).IsBilimit :=
  isBinaryBilimitOfTotal _ (funext fun i ↦ IsBilimit.binary_total (b i).isBilimit)

instance : HasBinaryBiproducts (∀ i, A i) :=
  ⟨fun X Y ↦ HasBinaryBiproduct.mk ⟨_, piBiconeIsBilimit fun i ↦ ((A i).unitary (X i) (Y i)).some⟩⟩

instance : HasFiniteBiproducts (∀ i, A i) := hasFiniteBiproducts_of_binary

/-- The componentwise involution. -/
@[simps]
def piInvolution : StrictInvolution (∀ i, A i) where
  star f i := (A i).inv.star (f i)
  star_comp f g := funext fun i ↦ (A i).inv.star_comp (f i) (g i)
  star_id X := funext fun i ↦ (A i).inv.star_id (X i)
  star_add f g := funext fun i ↦ (A i).inv.star_add (f i) (g i)
  star_star f := funext fun i ↦ (A i).inv.star_star (f i)

/-- The product `∏ᵢ Aᵢ` of `InvCat`s. -/
def pi : InvCat where
  carrier := ∀ i, A i
  inv := piInvolution A
  unitary X Y :=
    ⟨{ toBinaryBicone := piBicone fun i ↦ ((A i).unitary (X i) (Y i)).some.toBinaryBicone
       isBilimit := piBiconeIsBilimit fun i ↦ ((A i).unitary (X i) (Y i)).some
       star_inl := funext fun i ↦ ((A i).unitary (X i) (Y i)).some.star_inl
       star_inr := funext fun i ↦ ((A i).unitary (X i) (Y i)).some.star_inr }⟩

/-- The coordinate projection `∏ⱼ Aⱼ → Aᵢ`. -/
@[simps]
def eval (i : ι) : pi A ⟶ A i where
  F := Pi.eval (fun i ↦ (A i).carrier) i
  additive := ⟨rfl⟩
  map_star _ := rfl

variable {A}

@[simp] lemma pi_add_apply {X Y : pi A} (f g : X ⟶ Y) (i : ι) : (f + g) i = f i + g i := rfl

@[simp] lemma pi_zero_apply {X Y : pi A} (i : ι) : (0 : X ⟶ Y) i = 0 := rfl

@[simp] lemma pi_sum_apply {X Y : pi A} {κ : Type*} (s : Finset κ) (f : κ → (X ⟶ Y)) (i : ι) :
    (∑ k ∈ s, f k) i = ∑ k ∈ s, f k i :=
  map_sum (⟨⟨fun g : X ⟶ Y ↦ g i, rfl⟩, fun _ _ ↦ rfl⟩ : (X ⟶ Y) →+ (X i ⟶ Y i)) f s

@[simp] lemma pi_units_smul_apply {X Y : pi A} (u : ℤˣ) (f : X ⟶ Y) (i : ι) :
    (u • f) i = u • f i := rfl

@[simp] lemma pi_comp_apply {X Y Z : pi A} (f : X ⟶ Y) (g : Y ⟶ Z) (i : ι) :
    (f ≫ g) i = f i ≫ g i := rfl

@[simp] lemma pi_id_apply (X : pi A) (i : ι) : (𝟙 X : X ⟶ X) i = 𝟙 (X i) := rfl

@[simp] lemma pi_star_apply {X Y : pi A} (f : X ⟶ Y) (i : ι) :
    (pi A).inv.star f i = (A i).inv.star (f i) := rfl

@[simp] lemma pi_eqToHom_apply {X Y : pi A} (h : X = Y) (i : ι) :
    (eqToHom h : X ⟶ Y) i = eqToHom (congrFun h i) := by
  subst h; rfl

/-- The componentwise chain complex. -/
@[simps]
def piComplex (C : ∀ i, ChainComplex (A i) ℤ) : ChainComplex (pi A) ℤ where
  X r i := (C i).X r
  d r r' i := (C i).d r r'
  shape r r' h := funext fun i ↦ (C i).shape r r' h
  d_comp_d' r r' r'' _ _ := funext fun i ↦ (C i).d_comp_d r r' r''

variable {N : ℤ} {C D : ∀ i, ChainComplex (A i) ℤ}

/-- The componentwise chain map. -/
@[simps]
def piHom (f : ∀ i, C i ⟶ D i) : piComplex C ⟶ piComplex D where
  f r i := (f i).f r
  comm' r r' _ := funext fun i ↦ (f i).comm r r'

/-- The componentwise chain map out of a dual. -/
@[simps]
def piDualHom (f : ∀ i, dualComplex (A i).inv N (C i) ⟶ D i) :
    dualComplex (pi A).inv N (piComplex C) ⟶ piComplex D where
  f r i := (f i).f r
  comm' r r' _ := funext fun i ↦ (f i).comm r r'

/-- The componentwise chain map into a dual. -/
@[simps]
def piToDual (f : ∀ i, C i ⟶ dualComplex (A i).inv N (D i)) :
    piComplex C ⟶ dualComplex (pi A).inv N (piComplex D) where
  f r i := (f i).f r
  comm' r r' _ := funext fun i ↦ (f i).comm r r'

/-- Componentwise homotopies. -/
def piHomotopy {X Y : ChainComplex (pi A) ℤ} {f g : X ⟶ Y}
    (H : ∀ i, Homotopy ((eval A i).mapH f) ((eval A i).mapH g)) : Homotopy f g where
  hom r r' i := (H i).hom r r'
  zero r r' h := funext fun i ↦ (H i).zero r r' h
  comm r := funext fun i ↦ (H i).comm r

end InvCat

namespace SymPoincare

open InvCat

variable {ι : Type} {A : ι → InvCat} {N : ℤ}

/-- The componentwise Poincaré complex in `∏ᵢ Aᵢ`. -/
@[simps]
def pi (P : ∀ i, SymPoincare (A i).inv N) : SymPoincare (InvCat.pi A).inv N where
  C := piComplex fun i ↦ (P i).C
  p := piHom fun i ↦ (P i).p
  p_idem := Hom.ext (funext fun r ↦ funext fun i ↦ congr_hom (P i).p_idem r)
  support r hr := funext fun i ↦ (P i).support r hr
  φ := piDualHom fun i ↦ (P i).φ
  φ_kar := Hom.ext (funext fun r ↦ funext fun i ↦ congr_hom (P i).φ_kar r)
  symm := Hom.ext (funext fun r ↦ funext fun i ↦ by
    have := congr_hom (P i).symm r
    rw [transposeHom_f] at this ⊢
    simp
    exact this)
  poincare := by
    choose ψ hψ H₁ H₂ using fun i ↦ (P i).poincare
    exact ⟨piToDual ψ, Hom.ext (funext fun r ↦ funext fun i ↦ congr_hom (hψ i) r),
      ⟨piHomotopy fun i ↦ (H₁ i).some⟩, ⟨piHomotopy fun i ↦ (H₂ i).some⟩⟩

lemma pi_map_eval (P : ∀ i, SymPoincare (A i).inv N) (i : ι) :
    (SymPoincare.pi P).map (eval A i) = P i := rfl

end SymPoincare

namespace InvCat

variable {ι : Type} [DecidableEq ι] (A : ι → InvCat)

open ZeroObject

/-- The object of `∏ⱼ Aⱼ` concentrated in index `i`. -/
def singleObj (i : ι) (X : A i) : pi A := Function.update (fun j ↦ (0 : A j)) i X

lemma singleObj_isZero {i j : ι} (h : j ≠ i) (X : A i) : IsZero (singleObj A i X j) := by
  rw [singleObj, Function.update_of_ne h]; exact isZero_zero _

lemma singleObj_self (i : ι) (X : A i) : singleObj A i X i = X := Function.update_self ..

/-- The morphism of `∏ⱼ Aⱼ` concentrated in index `i`. -/
def singleMap (i : ι) {X Y : A i} (f : X ⟶ Y) : singleObj A i X ⟶ singleObj A i Y :=
  Function.update (β := fun j ↦ singleObj A i X j ⟶ singleObj A i Y j) (fun _ ↦ 0) i
    (eqToHom (singleObj_self A i X) ≫ f ≫ eqToHom (singleObj_self A i Y).symm)

lemma singleMap_self (i : ι) {X Y : A i} (f : X ⟶ Y) : singleMap A i f i =
    eqToHom (singleObj_self A i X) ≫ f ≫ eqToHom (singleObj_self A i Y).symm :=
  Function.update_self ..

lemma singleMap_ne {i j : ι} (h : j ≠ i) {X Y : A i} (f : X ⟶ Y) : singleMap A i f j = 0 :=
  Function.update_of_ne h ..

/-- The inclusion `Aᵢ → ∏ⱼ Aⱼ` of the `i`-th factor. -/
def single (i : ι) : A i ⟶ pi A where
  F :=
    { obj := singleObj A i
      map := singleMap A i
      map_id X := funext fun j ↦ by
        by_cases h : j = i
        · subst h; simp [singleMap_self]
        · exact (singleObj_isZero A h X).eq_of_src _ _
      map_comp f g := funext fun j ↦ by
        by_cases h : j = i
        · subst h; simp [singleMap_self]
        · simp [singleMap_ne A h] }
  additive := ⟨fun {X Y f g} ↦ funext fun j ↦ by
    by_cases h : j = i
    · subst h; simp [singleMap_self]
    · simp [singleMap_ne A h]⟩
  map_star f := funext fun j ↦ by
    by_cases h : j = i
    · subst h; simp [singleMap_self, (A j).inv.star_comp, star_eqToHom]
    · simp [singleMap_ne A h]

@[simp] lemma single_obj (i : ι) (X : A i) : (single A i).F.obj X = singleObj A i X := rfl

@[simp] lemma single_map (i : ι) {X Y : A i} (f : X ⟶ Y) :
    (single A i).F.map f = singleMap A i f := rfl

/-- The inclusion `ιᵢ : (Xᵢ at i) ⟶ X`. -/
def singleInc (i : ι) : (eval A i ≫ single A i).F ⟶ (𝟙 (pi A) : pi A ⟶ pi A).F where
  app X := Function.update (β := fun j ↦ singleObj A i (X i) j ⟶ X j) (fun _ ↦ 0) i
    (eqToHom (singleObj_self A i (X i)))
  naturality X Y f := funext fun j ↦ by
    erw [pi_comp_apply, pi_comp_apply]
    by_cases h : j = i
    · subst h; simp [singleMap_self]
      erw [Category.assoc, Category.assoc, eqToHom_trans, eqToHom_refl, Category.comp_id]
      rfl
    · simp [Function.update_of_ne h]
      erw [comp_zero, zero_comp]

lemma singleInc_self (i : ι) (X : pi A) :
    (singleInc A i).app X i = eqToHom (singleObj_self A i (X i)) := by
  dsimp only [singleInc]
  exact Function.update_self ..

lemma singleInc_ne {i j : ι} (h : j ≠ i) (X : pi A) : (singleInc A i).app X j = 0 := by
  dsimp only [singleInc]
  exact Function.update_of_ne h ..

lemma singleInc_star_self (i : ι) (X : pi A) :
    (singleInc A i).app X ≫ (pi A).inv.star ((singleInc A i).app X) = 𝟙 _ := funext fun j ↦ by
  erw [pi_comp_apply, pi_star_apply]
  by_cases h : j = i
  · subst h; simp [singleInc_self]
    erw [star_eqToHom, eqToHom_trans, eqToHom_refl]
  · exact (singleObj_isZero A h _).eq_of_src _ _

lemma singleInc_star_ne {i j : ι} (hij : i ≠ j) (X : pi A) :
    (singleInc A i).app X ≫ (pi A).inv.star ((singleInc A j).app X) = 0 := funext fun k ↦ by
  erw [pi_comp_apply, pi_star_apply]
  by_cases h : k = i
  · subst h; simp [singleInc_ne A hij]
    erw [StrictInvolution.star_zero, comp_zero]; rfl
  · simp [singleInc_ne A h]
    erw [zero_comp]; rfl

lemma sum_singleInc_apply (S : Finset ι) (X : pi A) (k : ι) :
    (∑ i ∈ S, (pi A).inv.star ((singleInc A i).app X) ≫ (singleInc A i).app X) k =
      if k ∈ S then 𝟙 _ else 0 := by
  rw [pi_sum_apply]
  split_ifs with hk
  · rw [Finset.sum_eq_single k (fun i _ hi ↦ by
      erw [pi_comp_apply, pi_star_apply]; simp [singleInc_ne A (Ne.symm hi)]
      erw [comp_zero]; rfl) (by simp [hk])]
    erw [pi_comp_apply, pi_star_apply]
    simp [singleInc_self]
    erw [star_eqToHom, eqToHom_trans, eqToHom_refl]
  · exact Finset.sum_eq_zero fun i hi ↦ by
      erw [pi_comp_apply, pi_star_apply]
      simp [singleInc_ne A (show k ≠ i by rintro rfl; exact hk hi)]
      erw [comp_zero]; rfl

/-- `𝟙 = ∑ᵢ ιᵢ πᵢ` on `∏ᵢ Aᵢ` for a finite index set. -/
def isFinSum_single [Fintype ι] : IsFinSum (fun i ↦ eval A i ≫ single A i) (𝟙 (pi A)) where
  inc := singleInc A
  inc_star_self := singleInc_star_self A
  inc_star_ne _ _ := singleInc_star_ne A
  total X := funext fun j ↦ by rw [sum_singleInc_apply, ite_eq_left (Finset.mem_univ j)]; rfl

end InvCat

namespace Lconc

open InvCat

variable {ι : Type} {A : ι → InvCat} {N : ℤ}

/-- The comparison `Lconc (∏ᵢ Aᵢ) → ∏ᵢ Lconc Aᵢ` given by the coordinate projections. -/
def piComparison : Lconc (pi A) N →+ ∀ i, Lconc (A i) N :=
  AddMonoidHom.pi fun i ↦ map (eval A i)

@[simp]
lemma piComparison_apply (x : Lconc (pi A) N) (i : ι) : piComparison x i = map (eval A i) x := rfl

theorem piComparison_surjective : Function.Surjective (piComparison (A := A) (N := N)) := by
  intro x
  choose P hP using fun i ↦ cls_surjective (x i)
  exact ⟨cls (SymPoincare.pi P), funext fun i ↦ by
    rw [piComparison_apply, map_cls, SymPoincare.pi_map_eval, hP]⟩

theorem piComparison_injective [Finite ι] :
    Function.Injective (piComparison (A := A) (N := N)) := by
  classical
  have := Fintype.ofFinite ι
  refine (injective_iff_map_eq_zero _).mpr fun x hx ↦ ?_
  have h := congrArg (· x) (map_finSum (N := N) (isFinSum_single A))
  simp only [map_id, AddMonoidHom.id_apply, AddMonoidHom.finsetSum_apply, map_comp,
    AddMonoidHom.comp_apply] at h
  rw [h]
  exact Finset.sum_eq_zero fun i _ ↦ by
    rw [← piComparison_apply, hx, Pi.zero_apply, AddMonoidHom.map_zero]

/-- For finitely many factors, `Lconc (∏ᵢ Aᵢ) ≅ ∏ᵢ Lconc Aᵢ`. -/
def piComparisonEquiv [Finite ι] : Lconc (pi A) N ≃+ ∀ i, Lconc (A i) N :=
  AddEquiv.ofBijective piComparison ⟨piComparison_injective, piComparison_surjective⟩

end Lconc

namespace InvCat

variable {ι : Type} (A : ι → InvCat)

open ZeroObject

/-- Objects of `∏ᵢ Aᵢ` with finitely many nonzero components. -/
def finSuppProp : ObjectProperty (pi A) := fun X ↦ {i | ¬IsZero (X i)}.Finite

instance : IsAdditiveSub (finSuppProp A) where
  of_iso e h := h.subset fun i hi hz ↦
    hi (hz.of_iso ⟨e.inv i, e.hom i, congrFun e.inv_hom_id i, congrFun e.hom_inv_id i⟩)
  exists_zero := ⟨fun _ ↦ 0, pi_isZero A fun _ ↦ isZero_zero _,
    Set.finite_empty.subset fun _ hi ↦ hi (isZero_zero _)⟩
  biprod_mem b hb hX hY := (hX.union hY).subset fun i hi ↦ by
    by_contra h
    simp only [Set.mem_union, Set.mem_ofPred_eq, not_or, not_not] at h
    refine hi ((IsZero.iff_id_eq_zero _).mpr ?_)
    have := congrFun (IsBilimit.binary_total hb) i
    rw [← pi_id_apply, ← this, pi_add_apply, pi_comp_apply, pi_comp_apply,
      h.1.eq_of_src (b.inl i) 0, h.2.eq_of_src (b.inr i) 0, comp_zero, comp_zero, add_zero]

/-- The finite-support sum `⊕ᵢ Aᵢ ⊂ ∏ᵢ Aᵢ`. -/
abbrev finSupp : InvCat := (pi A).sub (finSuppProp A)

/-- The coordinate projection `⊕ⱼ Aⱼ → Aᵢ`. -/
abbrev evalFS (i : ι) : finSupp A ⟶ A i := (pi A).subIncl _ ≫ eval A i

variable [DecidableEq ι]

/-- The inclusion `Aᵢ → ⊕ⱼ Aⱼ`. -/
def singleFS (i : ι) : A i ⟶ finSupp A where
  F := (finSuppProp A).lift (single A i).F fun X ↦ (Set.finite_singleton i).subset
    fun _ hj ↦ by_contra fun h ↦ hj (singleObj_isZero A h X)
  additive := { map_add := ObjectProperty.hom_ext _ (single A i).F.map_add }
  map_star f := ObjectProperty.hom_ext _ ((single A i).map_star f)

/-- The inclusion `ιᵢ` on `⊕ⱼ Aⱼ`. -/
def singleIncFS (i : ι) :
    (evalFS A i ≫ singleFS A i).F ⟶ (𝟙 (finSupp A) : finSupp A ⟶ _).F where
  app X := ObjectProperty.homMk ((singleInc A i).app X.obj)
  naturality _ _ f := ObjectProperty.hom_ext _ ((singleInc A i).naturality f.hom)

end InvCat

namespace Lconc

open InvCat

variable {ι : Type} {A : ι → InvCat} {N : ℤ}

/-- The comparison `Lconc (⊕ᵢ Aᵢ) → ∏ᵢ Lconc Aᵢ` given by the coordinate projections. -/
def finSuppComparison : Lconc (finSupp A) N →+ ∀ i, Lconc (A i) N :=
  AddMonoidHom.pi fun i ↦ map (evalFS A i)

@[simp]
lemma finSuppComparison_apply (x : Lconc (finSupp A) N) (i : ι) :
    finSuppComparison x i = map (evalFS A i) x := rfl

/-- A complex in `⊕ᵢ Aᵢ` is supported in finitely many indices. -/
lemma exists_support (P : SymPoincare (finSupp A).inv N) :
    ∃ S : Finset ι, ∀ r j, j ∉ S → (P.p.f r).hom j = 0 := by
  classical
  refine ⟨(Finset.Icc 0 N).biUnion fun r ↦ (P.C.X r).property.toFinset, fun r j hj ↦ ?_⟩
  by_cases hr : r ∈ Finset.Icc 0 N
  · refine IsZero.eq_of_src (by_contra fun h ↦ hj (Finset.mem_biUnion.mpr ⟨r, hr, ?_⟩)) _ _
    exact (Set.Finite.mem_toFinset _).mpr h
  · rw [P.support r (by simp at hr; omega)]; rfl

lemma finSuppComparison_cls_eq_zero (P : SymPoincare (finSupp A).inv N) {S : Finset ι}
    (hS : ∀ r j, j ∉ S → (P.p.f r).hom j = 0) {j : ι} (hj : j ∉ S) :
    finSuppComparison (cls P) j = 0 := by
  rw [finSuppComparison_apply, map_cls]
  exact cls_eq_zero_of_p_eq_zero (by ext r; exact hS r j hj)

/-- The image of `Lconc (⊕ᵢ Aᵢ)` consists of finitely supported families. -/
theorem finite_support_finSuppComparison (x : Lconc (finSupp A) N) :
    {i | finSuppComparison x i ≠ 0}.Finite := by
  obtain ⟨P, rfl⟩ := cls_surjective x
  obtain ⟨S, hS⟩ := exists_support P
  exact S.finite_toSet.subset fun j hj ↦
    by_contra fun h ↦ hj (finSuppComparison_cls_eq_zero P hS h)

lemma cls_eq_sum_single [DecidableEq ι] (P : SymPoincare (finSupp A).inv N) {S : Finset ι}
    (hS : ∀ r j, j ∉ S → (P.p.f r).hom j = 0) :
    cls P = ∑ i ∈ S, map (singleFS A i) (finSuppComparison (cls P) i) := by
  have hι i X :
      (singleIncFS A i).app X ≫ (finSupp A).inv.star ((singleIncFS A i).app X) = 𝟙 _ :=
    ObjectProperty.hom_ext _ (singleInc_star_self A i X.obj)
  have hne i j (hij : i ≠ j) X :
      (singleIncFS A i).app X ≫ (finSupp A).inv.star ((singleIncFS A j).app X) = 0 :=
    ObjectProperty.hom_ext _ (singleInc_star_ne A hij X.obj)
  have he i := isReducing_retractIdem P (hι i)
  have horth : ∀ i j, i ≠ j → retractIdem (singleIncFS A i) P ≫
      retractIdem (singleIncFS A j) P = 0 :=
    fun i j hij ↦ by
      ext r : 1
      change (adjNatTrans (singleIncFS A i) ≫ singleIncFS A i).app (P.C.X r) ≫
        (adjNatTrans (singleIncFS A j) ≫ singleIncFS A j).app (P.C.X r) = 0
      erw [NatTrans.comp_app, NatTrans.comp_app]
      simp only [Category.assoc]
      erw [reassoc_of% (hne i j hij), zero_comp, comp_zero]
  have hsum : (P.map (𝟙 (finSupp A) : finSupp A ⟶ _)).p ≫
      ∑ i ∈ S, retractIdem (singleIncFS A i) P = (P.map (𝟙 (finSupp A) : finSupp A ⟶ _)).p := by
    ext r : 1
    refine ObjectProperty.hom_ext _ (funext fun k ↦ ?_)
    have key : (∑ i ∈ S, (retractIdem (singleIncFS A i) P).f r).hom =
        ∑ i ∈ S, (pi A).inv.star ((singleInc A i).app (P.C.X r).obj) ≫
          (singleInc A i).app (P.C.X r).obj := by
      exact Functor.map_sum (ObjectProperty.ι _) _ S
    rw [comp_f, hom_sum_f]
    change ((P.p.f r).hom ≫ (∑ i ∈ S, (retractIdem (singleIncFS A i) P).f r).hom) k =
      (P.p.f r).hom k
    rw [key]
    erw [pi_comp_apply, sum_singleInc_apply]
    split_ifs with hk
    · exact comp_id _
    · erw [comp_zero, hS r k hk]
      rfl
  change cls (P.map (𝟙 (finSupp A) : finSupp A ⟶ _)) = _
  rw [← cls_cut_of_eq _ (SymPoincare.IsReducing.sum S he horth) hsum,
    cls_cut_sum _ _ _ he horth]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  rw [finSuppComparison_apply, map_cls, map_cls, ← map_retract _ (hι i) P]
  rfl

/-- `Lconc (⊕ᵢ Aᵢ) → ∏ᵢ Lconc Aᵢ` is injective. -/
theorem finSuppComparison_injective :
    Function.Injective (finSuppComparison (A := A) (N := N)) := by
  classical
  refine (injective_iff_map_eq_zero _).mpr fun x hx ↦ ?_
  obtain ⟨P, rfl⟩ := cls_surjective x
  obtain ⟨S, hS⟩ := exists_support P
  rw [cls_eq_sum_single P hS, hx]
  simp

end Lconc

end

end HSFormal.LTheory

end

end _Consolidated_008
