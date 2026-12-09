/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# TBE-OP-3876: Alexandroff spaces containing the Sierpiński space and consonance

We prove `Opit2Ch01To17.GeorgiouIliadisMynardAlexandroffSierpinskiConsonance`
(Georgiou–Iliadis–Mynard, *Open Problems in Topology II*, Ch. 3, Problem 8, Alexandroff case,
p. 16): if `Z` is an Alexandroff space containing a copy of the Sierpiński space `S` and `Y` is
`Z`-consonant, then `Y` is consonant.

## Proof

In fact, neither the Alexandroff nor the local-finiteness hypothesis on `Z` is needed; the
implication holds for any topological space `Z` admitting a topological embedding `e : S ↪ Z`:

1. For any inducing map `e : A → Z`, post-composition `Φ : C(Y, A) → C(Y, Z)`, `f ↦ e ∘ f`,
   pulls back both the compact-open subbase (`MapsTo (e ∘ f) K W ↔ MapsTo f K (e ⁻¹' W)`) and the
   Isbell subbase (`{y | e (f y) ∈ W} ∈ ℋ ↔ {y | f y ∈ e ⁻¹' W} ∈ ℋ`) onto the corresponding
   subbases on `C(Y, A)`. Hence `Z`-consonance of `Y` implies `A`-consonance of `Y`.
2. Taking `A` to be the Sierpiński space `S`, `Z`-consonance of `Y` implies `S`-consonance of `Y`.
3. `S`-consonance of `Y` implies `Z'`-consonance of `Y` for every topological space `Z'`:
   - Every compact-open subbasic set `{f | MapsTo f K W}` is Isbell-open via the Scott-open family
     `ℋ_K = {U | IsOpen U ∧ K ⊆ U}`.
   - Conversely, for any Scott-open `ℋ`, open `W ⊆ Z'`, and `f ∈ C(Y, Z')` with `f ⁻¹' W ∈ ℋ`,
     the continuous indicator `χ_f : Y → S` of `f ⁻¹' W` lies in the Isbell-open (hence
     compact-open) set `{φ : C(Y, S) | φ ⁻¹' {true} ∈ ℋ}`. Extracting a basic compact-open
     neighborhood `⋂ i, [K_i, O_i]` of `χ_f` and taking the compact union
     `K = ⋃ {K_i | O_i = {true}}` yields `f ∈ [K, W] ⊆ {g | g ⁻¹' W ∈ ℋ}`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3876

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17
open Set Filter Topology

/-- The open sets of `sierpinskiTopology` on `Bool` are precisely `∅`, `{true}`, and `univ`. -/
lemma sierpinski_isOpen_iff (O : Set Bool) :
    @IsOpen Bool sierpinskiTopology O ↔ O = ∅ ∨ O = {true} ∨ O = univ := by
  constructor
  · intro hO
    induction hO with
    | basic s hs =>
      exact Or.inr (Or.inl hs)
    | univ =>
      exact Or.inr (Or.inr rfl)
    | inter s t _ _ ihs iht =>
      rcases ihs with rfl | rfl | rfl <;> rcases iht with rfl | rfl | rfl <;> simp
    | sUnion S _ ih =>
      by_cases huniv : (univ : Set Bool) ∈ S
      · right; right
        exact eq_univ_iff_forall.mpr fun b ↦ ⟨univ, huniv, trivial⟩
      · by_cases htrue : ({true} : Set Bool) ∈ S
        · right; left
          ext b
          constructor
          · rintro ⟨s, hsS, hbs⟩
            rcases ih s hsS with rfl | rfl | rfl
            · exact False.elim hbs
            · exact hbs
            · exact False.elim (huniv hsS)
          · intro hb
            exact ⟨{true}, htrue, hb⟩
        · left
          ext b
          simp only [mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
          intro s hsS
          rcases ih s hsS with rfl | rfl | rfl
          · exact id
          · exact False.elim (htrue hsS)
          · exact False.elim (huniv hsS)
  · rintro (rfl | rfl | rfl)
    · exact @isOpen_empty Bool sierpinskiTopology
    · exact TopologicalSpace.isOpen_generateFrom_of_mem rfl
    · exact @isOpen_univ Bool sierpinskiTopology

/-- For an inducing map `e : A → Z`, post-composition induces the compact-open topology on
`C(Y, A)` from the compact-open topology on `C(Y, Z)`. -/
lemma compactOpen_eq_induced_postcomp
    {Y A Z : Type} [TopologicalSpace Y] [TopologicalSpace A] [TopologicalSpace Z]
    {e : A → Z} (he : IsInducing e) :
    (ContinuousMap.compactOpen : TopologicalSpace C(Y, A)) =
      TopologicalSpace.induced
        (fun f : C(Y, A) ↦ (⟨e, he.continuous⟩ : C(A, Z)).comp f)
        (ContinuousMap.compactOpen : TopologicalSpace C(Y, Z)) := by
  rw [ContinuousMap.compactOpen_eq, ContinuousMap.compactOpen_eq,
    induced_generateFrom_eq]
  congr 1
  ext S
  simp only [mem_image, mem_image2, mem_ofPred_eq]
  constructor
  · rintro ⟨K, hK, U, hU, rfl⟩
    obtain ⟨W, hW, rfl⟩ := he.isOpen_iff.mp hU
    refine ⟨{g : C(Y, Z) | MapsTo g K W}, ⟨K, hK, W, hW, rfl⟩, ?_⟩
    ext f
    simp [MapsTo]
  · rintro ⟨_, ⟨K, hK, W, hW, rfl⟩, rfl⟩
    refine ⟨K, hK, e ⁻¹' W, he.continuous.isOpen_preimage W hW, ?_⟩
    ext f
    simp [MapsTo]

/-- For an inducing map `e : A → Z`, post-composition induces the Isbell topology on `C(Y, A)`
from the Isbell topology on `C(Y, Z)`. -/
lemma isbellTopology_eq_induced_postcomp
    {Y A Z : Type} [TopologicalSpace Y] [TopologicalSpace A] [TopologicalSpace Z]
    {e : A → Z} (he : IsInducing e) :
    isbellTopology Y A =
      TopologicalSpace.induced
        (fun f : C(Y, A) ↦ (⟨e, he.continuous⟩ : C(A, Z)).comp f)
        (isbellTopology Y Z) := by
  unfold isbellTopology
  rw [induced_generateFrom_eq]
  congr 1
  ext S
  simp only [mem_image, mem_ofPred_eq]
  constructor
  · rintro ⟨H, U, hH1, hH2, hH3, hU, rfl⟩
    obtain ⟨W, hW, rfl⟩ := he.isOpen_iff.mp hU
    refine ⟨{g : C(Y, Z) | {y : Y | g y ∈ W} ∈ H},
      ⟨H, W, hH1, hH2, hH3, hW, rfl⟩, ?_⟩
    ext f
    rfl
  · rintro ⟨_, ⟨H, W, hH1, hH2, hH3, hW, rfl⟩, rfl⟩
    exact ⟨H, e ⁻¹' W, hH1, hH2, hH3, he.continuous.isOpen_preimage W hW, rfl⟩

/-- `Z`-consonance passes to every subspace (indeed every inducing preimage) of `Z`. -/
lemma isZConsonant_of_isInducing
    {Y A Z : Type} [TopologicalSpace Y] [TopologicalSpace A] [TopologicalSpace Z]
    {e : A → Z} (he : IsInducing e) (hZ : IsZConsonant Y Z) :
    IsZConsonant Y A := by
  unfold IsZConsonant at hZ ⊢
  rw [compactOpen_eq_induced_postcomp he, isbellTopology_eq_induced_postcomp he, hZ]

/-- The Isbell topology is always finer than (i.e. `≤` in Lean's topology order) the compact-open
topology. -/
lemma isbellTopology_le_compactOpen (Y Z : Type) [TopologicalSpace Y] [TopologicalSpace Z] :
    isbellTopology Y Z ≤ ContinuousMap.compactOpen := by
  rw [ContinuousMap.compactOpen_eq]
  apply le_generateFrom
  rintro S ⟨K, hK, W, hW, rfl⟩
  apply TopologicalSpace.isOpen_generateFrom_of_mem
  refine ⟨{U : Set Y | IsOpen U ∧ K ⊆ U}, W, ?_, ?_, ?_, hW, ?_⟩
  · exact fun _ h ↦ h.1
  · exact fun _ hU _ hV hUV ↦ ⟨hV, hU.2.trans hUV⟩
  · intro 𝒰 h𝒰o h𝒰mem
    have hKcov : K ⊆ ⋃ U ∈ 𝒰, U := by
      simpa [sUnion_eq_biUnion] using h𝒰mem.2
    obtain ⟨t, ht𝒰, htfin, hKt⟩ := hK.elim_finite_subcover_image (fun U hU ↦ h𝒰o U hU) hKcov
    refine ⟨htfin.toFinset, fun U hU ↦ ht𝒰 (htfin.mem_toFinset.mp hU), ?_, ?_⟩
    · exact isOpen_biUnion fun U hU ↦ h𝒰o U (ht𝒰 (htfin.mem_toFinset.mp hU))
    · refine hKt.trans ?_
      exact biUnion_mono (fun U hU ↦ htfin.mem_toFinset.mpr hU) (fun _ _ ↦ subset_rfl)
  · ext f
    simp only [mem_ofPred_eq]
    constructor
    · intro hf
      exact ⟨f.continuous.isOpen_preimage W hW, fun y hy ↦ hf hy⟩
    · intro hf y hy
      exact hf.2 hy

/-- A space that is `S`-consonant (for the Sierpiński space `S`) is consonant. -/
lemma isConsonantSpace_of_sierpinski {Y : Type} [TopologicalSpace Y]
    (hS : @IsZConsonant Y Bool _ sierpinskiTopology) :
    IsConsonantSpace Y := by
  classical
  let _ : TopologicalSpace Bool := sierpinskiTopology
  intro Z _
  apply le_antisymm _ (isbellTopology_le_compactOpen Y Z)
  unfold isbellTopology
  apply le_generateFrom
  rintro S ⟨H, W, hH1, hH2, hH3, hW, rfl⟩
  rw [isOpen_iff_forall_mem_open]
  intro f hf
  let mkInd : C(Y, Z) → C(Y, Bool) := fun g ↦
    ⟨fun y ↦ decide (g y ∈ W), by
      rw [continuous_generateFrom_iff]
      rintro O rfl
      have hpre : (fun y : Y ↦ decide (g y ∈ W)) ⁻¹' {true} = g ⁻¹' W := by
        ext y
        simp
      rw [hpre]
      exact g.continuous.isOpen_preimage W hW⟩
  let SB : Set C(Y, Bool) := {φ : C(Y, Bool) | {y : Y | φ y ∈ ({true} : Set Bool)} ∈ H}
  have hSB_open_isbell : @IsOpen C(Y, Bool) (isbellTopology Y Bool) SB := by
    apply TopologicalSpace.isOpen_generateFrom_of_mem
    exact ⟨H, {true}, hH1, hH2, hH3,
      TopologicalSpace.isOpen_generateFrom_of_mem rfl, rfl⟩
  have hSB_open_co : @IsOpen C(Y, Bool) ContinuousMap.compactOpen SB := by
    rwa [hS]
  have hf_mem_SB : mkInd f ∈ SB := by
    have heq : {y : Y | mkInd f y ∈ ({true} : Set Bool)} = {y : Y | f y ∈ W} := by
      ext y
      simp [mkInd]
    change {y : Y | mkInd f y ∈ ({true} : Set Bool)} ∈ H
    rwa [heq]
  have hbasis := TopologicalSpace.isTopologicalBasis_of_subbasis
    (ContinuousMap.compactOpen_eq (X := Y) (Y := Bool))
  obtain ⟨B, ⟨F, ⟨hFfin, hFsub⟩, rfl⟩, hfB, hBSB⟩ :=
    hbasis.isOpen_iff.mp hSB_open_co (mkInd f) hf_mem_SB
  have hchoose : ∀ A : F, ∃ (K : Set Y) (O : Set Bool),
      IsCompact K ∧ IsOpen O ∧ A.val = {φ : C(Y, Bool) | MapsTo φ K O} := by
    intro A
    obtain ⟨K, hK, O, hO, hA⟩ := hFsub A.property
    exact ⟨K, O, hK, hO, hA.symm⟩
  choose K_of O_of hK_of hO_of hA_of using hchoose
  have _ : Finite F := hFfin.to_subtype
  let _ : Fintype F := Fintype.ofFinite F
  let Ftrue : Finset F := Finset.univ.filter fun A : F ↦ O_of A = {true}
  let Ktot : Set Y := ⋃ A ∈ Ftrue, K_of A
  have hKtot_compact : IsCompact Ktot :=
    Ftrue.isCompact_biUnion fun A _ ↦ hK_of A
  refine ⟨{g : C(Y, Z) | MapsTo g Ktot W}, ?_,
    ContinuousMap.isOpen_setOfPred_mapsTo hKtot_compact hW, ?_⟩
  · intro g hg
    have hg_mem_B : mkInd g ∈ ⋂₀ F := by
      intro A hAF
      let A' : F := ⟨A, hAF⟩
      have hAeq : A = {φ : C(Y, Bool) | MapsTo φ (K_of A') (O_of A')} := hA_of A'
      rw [hAeq]
      rcases (sierpinski_isOpen_iff (O_of A')).mp (hO_of A') with hO | hO | hO
      · have hfA : mkInd f ∈ A := hfB A hAF
        rw [hAeq, hO] at hfA
        intro y hy
        exact False.elim (hfA hy)
      · rw [hO]
        intro y hy
        have hA'true : A' ∈ Ftrue := by simp [Ftrue, hO]
        have hyKtot : y ∈ Ktot := mem_biUnion hA'true hy
        have hgyW : g y ∈ W := hg hyKtot
        simp [mkInd, hgyW]
      · rw [hO]
        exact mapsTo_univ _ _
    have hgSB : mkInd g ∈ SB := hBSB hg_mem_B
    have heq : {y : Y | mkInd g y ∈ ({true} : Set Bool)} = {y : Y | g y ∈ W} := by
      ext y
      simp [mkInd]
    change {y : Y | g y ∈ W} ∈ H
    rwa [← heq]
  · intro y hy
    obtain ⟨A, hAtrue, hyA⟩ := mem_iUnion₂.mp hy
    have hOeq : O_of A = {true} := (Finset.mem_filter.mp hAtrue).2
    have hfA : mkInd f ∈ A.val := hfB A.val A.property
    rw [hA_of A, hOeq] at hfA
    have hfy : mkInd f y ∈ ({true} : Set Bool) := hfA hyA
    simpa [mkInd] using hfy

/-- General theorem: if a topological space `Z` contains a copy of the Sierpiński space, then
every `Z`-consonant space `Y` is consonant. -/
theorem isConsonantSpace_of_sierpinski_embedding
    {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    (e : Bool → Z) (he : @IsEmbedding Bool Z sierpinskiTopology _ e)
    (hZ : IsZConsonant Y Z) :
    IsConsonantSpace Y := by
  let _ : TopologicalSpace Bool := sierpinskiTopology
  exact isConsonantSpace_of_sierpinski (isZConsonant_of_isInducing he.isInducing hZ)

/-- **TBE-OP-3876** holds: if `Z` is an Alexandroff space containing a copy of the Sierpiński
space, then `Z`-consonance of `Y` implies consonance of `Y`. -/
theorem proved : Opit2Ch01To17.GeorgiouIliadisMynardAlexandroffSierpinskiConsonance := by
  intro Y Z _ _ _ ⟨e, he⟩ hZ
  exact isConsonantSpace_of_sierpinski_embedding e he hZ

end TopologyByExample.OpenProblems.Solutions.TbeOp3876
