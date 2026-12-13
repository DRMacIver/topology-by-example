/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import Mathlib.CategoryTheory.Abelian.Projective.Resolution

/-!
# Second homology and partial projective resolutions

A projective chain complex resolving an object in degrees zero and one can be
completed to a projective resolution by adjoining projective syzygies in degrees
three and higher. The resulting chain map induces an epimorphism on second
homology after applying an additive functor.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open CategoryTheory CategoryTheory.Limits

namespace TopologyByExample

variable {C : Type*} [Category C] [Abelian C] [EnoughProjectives C]

set_option backward.isDefEq.respectTransparency false in
private def extendBySyzygy (S : ShortComplex C) :
    Σ' (X : C) (f : X ⟶ S.X₁), f ≫ S.f = 0 :=
  ⟨_, Projective.d S.f, by simp only [Projective.d, Category.assoc, kernel.condition, comp_zero]⟩

private def completedComplex (K : ChainComplex C ℕ) : ChainComplex C ℕ :=
  ChainComplex.mk (K.X 0) (K.X 1) (K.X 2) (K.d 1 0) (K.d 2 1) (K.d_comp_d 2 1 0)
    extendBySyzygy

set_option backward.isDefEq.respectTransparency false in
private theorem completedComplex_exact_tail (K : ChainComplex C ℕ) (n : ℕ) :
    (completedComplex K).ExactAt (n + 2) := by
  let L := completedComplex K
  rw [HomologicalComplex.exactAt_iff' _ (n + 3) (n + 2) (n + 1) (by simp) (by simp)]
  change (ShortComplex.mk _ _ (L.d_comp_d (n + 3) (n + 2) (n + 1))).Exact
  have hd : L.d (n + 3) (n + 2) =
      (ChainComplex.mkXIso _ _ _ _ _ (K.d_comp_d 2 1 0) extendBySyzygy n).hom ≫
        Projective.d (L.d (n + 2) (n + 1)) := ChainComplex.mk_d _ _ _ _ _ _ _ n
  let i := ChainComplex.mkXIso _ _ _ _ _ (K.d_comp_d 2 1 0) extendBySyzygy n
  let S := ShortComplex.mk _ _ (L.d_comp_d (n + 3) (n + 2) (n + 1))
  let T := ShortComplex.mk (Projective.d (L.d (n + 2) (n + 1))) (L.d (n + 2) (n + 1))
    (by simp only [Projective.d, Category.assoc, kernel.condition, comp_zero])
  have e : S ≅ T := ShortComplex.isoMk i (Iso.refl _) (Iso.refl _)
    (by simpa [S, T, i] using hd.symm) (by simp [S, T])
  exact (ShortComplex.exact_iff_of_iso e).2 (exact_d_f _)

set_option backward.isDefEq.respectTransparency false in
private def completedResolution {Z : C} (K : ChainComplex C ℕ)
    (proj : ∀ n, Projective (K.X n)) (aug : K.X 0 ⟶ Z)
    (comp : K.d 1 0 ≫ aug = 0) [Epi aug]
    (h0 : (ShortComplex.mk _ _ comp).Exact) (h1 : K.ExactAt 1) : ProjectiveResolution Z where
  complex := completedComplex K
  projective n := by
    obtain (_ | _ | _ | n) := n
    · exact proj 0
    · exact proj 1
    · exact proj 2
    · let i := ChainComplex.mkXIso _ _ _ _ _ (K.d_comp_d 2 1 0) extendBySyzygy n
      exact Projective.of_iso i.symm (by change Projective (Projective.syzygies _); infer_instance)
  π := (ChainComplex.toSingle₀Equiv _ _).symm
    ⟨aug, by
      rw [show (completedComplex K).d 1 0 = K.d 1 0 from ChainComplex.mk_d_1_0 ..]
      exact comp⟩
  quasiIso := ⟨fun n => by
    cases n with
    | zero =>
      rw [ChainComplex.quasiIsoAt₀_iff, ShortComplex.quasiIso_iff_of_zeros']
      · dsimp
        refine (ShortComplex.exact_and_epi_g_iff_of_iso ?_).2 ⟨h0, inferInstance⟩
        exact ShortComplex.isoMk (Iso.refl _) (Iso.refl _) (Iso.refl _)
          (by simp [completedComplex]) (by simp)
      all_goals rfl
    | succ n =>
      rw [quasiIsoAt_iff_exactAt' _ _ (ChainComplex.exactAt_succ_single_obj _ _)]
      cases n with
      | zero =>
        rw [HomologicalComplex.exactAt_iff' _ 2 1 0 (by simp) (by simp)] at h1 ⊢
        have e : (completedComplex K).sc' 2 1 0 ≅ K.sc' 2 1 0 :=
          ShortComplex.isoMk (Iso.refl _) (Iso.refl _) (Iso.refl _)
            (by simp [HomologicalComplex.sc', HomologicalComplex.shortComplexFunctor',
              completedComplex]) (by simp [HomologicalComplex.sc',
                HomologicalComplex.shortComplexFunctor', completedComplex])
        exact (ShortComplex.exact_iff_of_iso e).2 h1
      | succ n => exact completedComplex_exact_tail K n⟩

private def completionMap {Z : C} (K : ChainComplex C ℕ)
    (proj : ∀ n, Projective (K.X n)) (aug : K.X 0 ⟶ Z)
    (comp : K.d 1 0 ≫ aug = 0) [Epi aug]
    (h0 : (ShortComplex.mk _ _ comp).Exact) (h1 : K.ExactAt 1) :
    K ⟶ completedComplex K := by
  classical
  refine ChainComplex.mkHom _ _ (𝟙 _) (𝟙 _) (by simp [completedComplex]) ?_
  intro n
  rintro ⟨g, g', w⟩
  let Q := completedResolution K proj aug comp h0 h1
  letI := proj (n + 2)
  have h := Q.exact_succ n
  have hz : (K.d (n + 2) (n + 1) ≫ g') ≫ Q.complex.d (n + 1) n = 0 := by
    change (K.d (n + 2) (n + 1) ≫ g') ≫ (completedComplex K).d (n + 1) n = 0
    rw [Category.assoc, w, ← Category.assoc, K.d_comp_d, zero_comp]
  let lifted : Σ' f : K.X (n + 2) ⟶ (completedComplex K).X (n + 2),
      f ≫ (completedComplex K).d (n + 2) (n + 1) = K.d (n + 2) (n + 1) ≫ g' :=
    ⟨h.liftFromProjective _ hz, h.liftFromProjective_comp _ hz⟩
  cases n with
  | zero =>
    exact if hg : g' = 𝟙 _ then ⟨𝟙 _, by simp [completedComplex, hg]⟩ else lifted
  | succ n => exact lifted

set_option backward.isDefEq.respectTransparency false in
/-- A partial resolution gives an epimorphism on second homology after applying an additive
functor, with target computed from any projective resolution. -/
theorem exists_epi_secondHomology_of_partial_resolution
    {D : Type*} [Category D] [Abelian D] (F : C ⥤ D) [F.Additive]
    {Z : C} (K : ChainComplex C ℕ) (proj : ∀ n, Projective (K.X n)) (aug : K.X 0 ⟶ Z)
    (comp : K.d 1 0 ≫ aug = 0) [Epi aug]
    (h0 : (ShortComplex.mk _ _ comp).Exact) (h1 : K.ExactAt 1) (P : ProjectiveResolution Z) :
    ∃ f : ((F.mapHomologicalComplex _).obj K).homology 2 ⟶
        ((F.mapHomologicalComplex _).obj P.complex).homology 2, Epi f := by
  let Q := completedResolution K proj aug comp h0 h1
  let m := completionMap K proj aug comp h0 h1
  let M := F.mapHomologicalComplex (ComplexShape.down ℕ)
  let φ := (HomologicalComplex.shortComplexFunctor D (ComplexShape.down ℕ) 2).map (M.map m)
  have hm₂ : m.f 2 = 𝟙 _ := by
    simp [m, completionMap, ChainComplex.mkHom, ChainComplex.mkHomAux]
  have h₂ : IsIso φ.τ₂ := by
    change IsIso (F.map (m.f 2))
    rw [hm₂, F.map_id]
    infer_instance
  have h₁ : Mono φ.τ₃ := by
    change Mono (F.map (m.f ((ComplexShape.down ℕ).next 2)))
    rw [show (ComplexShape.down ℕ).next 2 = 1 by simp]
    change Mono (F.map (𝟙 _))
    rw [F.map_id]
    infer_instance
  have := ShortComplex.isIso_cyclesMap_of_isIso_of_mono' φ h₂ h₁
  have : Epi (HomologicalComplex.homologyMap (M.map m) 2) :=
    ShortComplex.epi_homologyMap_of_epi_cyclesMap' φ inferInstance
  let e := (F.mapHomotopyEquiv (Q.homotopyEquiv P)).hom
  exact ⟨HomologicalComplex.homologyMap (M.map m) 2 ≫
    (isoOfQuasiIsoAt e 2).hom, inferInstance⟩

assert_standard_axioms exists_epi_secondHomology_of_partial_resolution

end TopologyByExample
