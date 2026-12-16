/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.LargePowerSingularFamily
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Examples.BucketDGCH
import TopologyByExample.Forcing.LargeCardinals.Supercompact
import TopologyByExample.Forcing.Layer020
public import TopologyByExample.Forcing.Layer025

/-!
# `TopologyByExample.Forcing.Layer026`

Sparse DAG bundle of 9 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.JointPreservation
section _Consolidated_001

/-!
# Preservation of the two first-countable witnesses under higher Souslin forcing

A long disjoint family or a basic cover without a small subcover gives a function
on ω₂. A condition forcing the obstruction allows us to reflect it to the ground
model, since every pair of indices and every small subcover is bounded in ω₂.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Tests

variable {N : Set ZFSet.{u}} [TransitiveModel N] {ρ : ℕ → ZFSet.{u}} {i j : ℕ} {φ : ZFFormula}

private def bindApply (i j : ℕ) (φ : ZFFormula) : ZFFormula :=
  .ex (.and (isApplyF (i + 1) (j + 1) 0) φ)

private theorem realize_bindApply (hi : ρ i ∈ N) (hj : ρ j ∈ N) :
    Realize N (bindApply i j φ) ρ ↔
      Realize N φ (envCons (apply (ρ i) (ρ j)) ρ) := by
  rw [bindApply, realize_ex]
  constructor
  · rintro ⟨w, hw, h⟩
    rw [realize_and, realize_isApplyF (by simpa using hi) hw] at h
    simp only [envCons_zero, envCons_succ] at h
    exact h.1 ▸ h.2
  · intro h
    refine ⟨_, apply_mem hi hj, ?_⟩
    rw [realize_and, realize_isApplyF (by simpa using hi) (apply_mem hi hj)]
    exact ⟨rfl, h⟩

private def bindPair (i j : ℕ) (φ : ZFFormula) : ZFFormula :=
  .ex (.and (isPair (i + 1) (j + 1) 0) φ)

private theorem realize_bindPair (hi : ρ i ∈ N) (hj : ρ j ∈ N) :
    Realize N (bindPair i j φ) ρ ↔
      Realize N φ (envCons (ZFSet.pair (ρ i) (ρ j)) ρ) := by
  have hT := TransitiveModel.trans (M := N)
  rw [bindPair, realize_ex]
  constructor
  · rintro ⟨w, hw, h⟩
    rw [realize_and, realize_isPair hT hw] at h
    simp only [envCons_zero, envCons_succ] at h
    exact h.1 ▸ h.2
  · intro h
    refine ⟨_, TransitiveModel.pair_mem hi hj, ?_⟩
    rw [realize_and, realize_isPair hT (TransitiveModel.pair_mem hi hj)]
    exact ⟨rfl, h⟩

/-- A sequence of distinct indices of pairwise disjoint basic opens. -/
private def LongFamily (X B f : ZFSet.{u}) : Prop :=
  ∀ i ∈ X, ∀ j ∈ X, i ≠ j → apply f i ≠ apply f j ∧
    apply B (apply f i) ∩ apply B (apply f j) = ∅

private def longFamilyF : ZFFormula :=
  ball 0 (ball 1 (.imp (.not (.eq 1 0))
    (bindApply 4 1 (bindApply 5 1 (.and (.not (.eq 1 0))
      (bindApply 5 1 (bindApply 6 1 (ball 1 (.not (.mem 0 1))))))))))

private theorem realize_longFamilyF (hX : ρ 0 ∈ N) (hB : ρ 1 ∈ N) (hf : ρ 2 ∈ N) :
    Realize N longFamilyF ρ ↔ LongFamily (ρ 0) (ρ 1) (ρ 2) := by
  have hT := TransitiveModel.trans (M := N)
  rw [longFamilyF, LongFamily, realize_ball_of_transitive hT hX]
  refine forall_congr' fun a ↦ imp_congr_right fun ha ↦ ?_
  rw [realize_ball_of_transitive hT (by simpa using hX)]
  refine forall_congr' fun b ↦ imp_congr_right fun hb ↦ ?_
  have haN := hT hX ha
  have hbN := hT hX hb
  have hfa := apply_mem hf haN
  have hfb := apply_mem hf hbN
  rw [realize_imp, realize_not, realize_eq,
    realize_bindApply (by simpa using hf) (by simpa using haN),
    realize_bindApply (by simpa using hf) (by simpa using hbN),
    realize_and, realize_not, realize_eq,
    realize_bindApply (by simpa using hB) (by simpa using hfa),
    realize_bindApply (by simpa using hB) (by simpa using hfb),
    realize_ball_of_transitive hT (by simpa using apply_mem hB hfa)]
  simp only [envCons_zero, envCons_succ, realize_not, realize_mem]
  refine imp_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  constructor
  · intro h
    ext z
    simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
    exact h z
  · intro h z hz hz'
    exact ZFSet.notMem_empty z (h ▸ ZFSet.mem_inter.mpr ⟨hz, hz'⟩)

/-- No bounded initial segment of the chosen basic opens covers the space. -/
private def NoPrefixCover (X B f : ZFSet.{u}) : Prop :=
  ∀ δ ∈ X, ¬ ∀ β ∈ X, ∃ i ∈ δ, β ∈ apply B (ZFSet.pair i (apply f i))

private def noPrefixCoverF : ZFFormula :=
  ball 0 (.not (ball 1 (bex 1 (bindApply 5 0 (bindPair 1 0 (bindApply 6 0 (.mem 4 0)))))))

private theorem realize_noPrefixCoverF (hX : ρ 0 ∈ N) (hB : ρ 1 ∈ N) (hf : ρ 2 ∈ N) :
    Realize N noPrefixCoverF ρ ↔ NoPrefixCover (ρ 0) (ρ 1) (ρ 2) := by
  have hT := TransitiveModel.trans (M := N)
  rw [noPrefixCoverF, NoPrefixCover, realize_ball_of_transitive hT hX]
  refine forall_congr' fun δ ↦ imp_congr_right fun hδ ↦ ?_
  rw [realize_not, realize_ball_of_transitive hT (by simpa using hX)]
  refine not_congr (forall_congr' fun β ↦ imp_congr_right fun _ ↦ ?_)
  rw [realize_bex_of_transitive hT (by simpa using hT hX hδ)]
  refine exists_congr fun a ↦ and_congr_right fun ha ↦ ?_
  have haN := hT (hT hX hδ) ha
  have hfa := apply_mem hf haN
  rw [realize_bindApply (by simpa using hf) (by simpa using haN),
    realize_bindPair (by simpa using haN) (by simpa using hfa),
    realize_bindApply (by simpa using hB) (by simpa using TransitiveModel.pair_mem haN hfa),
    realize_mem]
  rfl

end Tests

section Cellularity

variable {N : Set ZFSet.{u}} [TransitiveModel N] {B : ZFSet.{u}}

/-- Enumerate ω₂ members of a family too large to inject into ω₁. -/
private theorem exists_longFamily {A : ZFSet.{u}} (hAN : A ∈ N)
    (hA : A ⊆ ZFSet.prod (aleph2In N) ZFSet.omega)
    (hd : ∀ p ∈ A, ∀ q ∈ A, p ≠ q → apply B p ∩ apply B q = ∅)
    (hLarge : ¬ HasInjectionIn N A (aleph1In N)) :
    ∃ f ∈ N, ZFSet.IsFunc (aleph2In N) (ZFSet.prod (aleph2In N) ZFSet.omega) f ∧
      LongFamily (aleph2In N) B f := by
  have hInj : HasInjectionIn N (aleph2In N) A := by
    by_contra hNo
    obtain ⟨γ, hγ, hAγ⟩ := exists_mem_hasInjectionIn_of_not_hasInjectionIn (M := N)
      aleph2In_mem isOrdinal_aleph2In hAN hNo
    exact hLarge (hasInjectionIn_trans hAN (TransitiveModel.trans aleph2In_mem hγ)
      aleph1In_mem hAγ (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hγ))
  obtain ⟨f, hfN, hf, hi⟩ := hInj
  refine ⟨f, hfN, ⟨?_, hf.2⟩, ?_⟩
  · intro p hp
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hA hb⟩
  · intro i hi' j hj hne
    have hg (x) (hx : x ∈ aleph2In N) : ZFSet.pair x (apply f x) ∈ f :=
      pair_apply_mem (isFunction_of_isFunc hf) (dom_eq_of_isFunc hf ▸ hx)
    have hfi := apply_mem_codomain hf hi'
    have hfj := apply_mem_codomain hf hj
    have hne' : apply f i ≠ apply f j := fun he ↦
      hne (hi i hi' j hj _ hfj (he ▸ hg i hi') (hg j hj))
    exact ⟨hne', hd _ hfi _ hfj hne'⟩

/-- The range of a long family contradicts the cellularity bound in its model. -/
private theorem not_longFamily {g : ZFSet.{u}} (hc : HasBasicCellularityAleph1In N B)
    (hgN : g ∈ N) (hg : ZFSet.IsFunc (aleph2In N) (ZFSet.prod (aleph2In N) ZFSet.omega) g)
    (hfam : LongFamily (aleph2In N) B g) : False := by
  have hg' := isFunction_of_isFunc hg
  have hInj : IsInjection (aleph2In N) (ran g) g := by
    refine ⟨dom_eq_of_isFunc hg ▸ hg'.isFunc_dom_ran, ?_⟩
    intro i hi j hj y _ hy hy'
    by_contra hne
    exact (hfam i hi j hj hne).1 ((apply_eq_of_mem hg' hy).trans (apply_eq_of_mem hg' hy').symm)
  apply not_hasInjectionIn_aleph2In_aleph1In (M := N)
  apply hasInjectionIn_trans aleph2In_mem (ran_mem hgN) aleph1In_mem ⟨g, hgN, hInj⟩
  apply hc _ (ran_mem hgN)
  · intro p hp
    obtain ⟨i, hi⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hg.1 hi)).2
  · intro p hp q hq hne
    obtain ⟨i, hi⟩ := mem_ran.mp hp
    obtain ⟨j, hj⟩ := mem_ran.mp hq
    have hne' : i ≠ j := fun h ↦ hne (hg'.2 j p q (h ▸ hi) hj)
    rw [← apply_eq_of_mem hg' hi, ← apply_eq_of_mem hg' hj]
    exact (hfam i (ZFSet.pair_mem_prod.mp (hg.1 hi)).1 j
      (ZFSet.pair_mem_prod.mp (hg.1 hj)).1 hne').2

/-- A bounded prefix contains any given pair of distinct indices. -/
private theorem longFamily_of_prefixes {g : ZFSet.{u}}
    (h : ∀ δ ∈ aleph2In N, ∃ t, LongFamily (aleph2In N) B t ∧
      ∀ ξ ∈ δ, apply t ξ = apply g ξ) :
    LongFamily (aleph2In N) B g := by
  intro i hi j hj hne
  have hδ : ∃ δ ∈ aleph2In N, i ∈ δ ∧ j ∈ δ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hi)
      (isOrdinal_aleph2In.mem hj) with hij | he | hji
    · exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ hj, ZFSet.mem_insert_iff.mpr (Or.inr hij),
        ZFSet.mem_insert_iff.mpr (Or.inl rfl)⟩
    · exact (hne he).elim
    · exact ⟨_, isLimitOrdinal_aleph2In.2.2 _ hi, ZFSet.mem_insert_iff.mpr (Or.inl rfl),
        ZFSet.mem_insert_iff.mpr (Or.inr hji)⟩
  obtain ⟨δ, hδ, hiδ, hjδ⟩ := hδ
  obtain ⟨t, ht, hEq⟩ := h δ hδ
  rw [← hEq _ hiδ, ← hEq _ hjδ]
  exact ht i hi j hj hne

end Cellularity

section Preservation

variable (M : CTM.{u}) (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
  (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ)
  {G : Set ZFSet.{u}}
  (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1
    (hκReg.1.1.isTransitive _ hWκLt)) G)

include hGCH hG

/-- Fix a condition forcing both functionality and a test on the sequence. For each
bounded prefix of a single ground sequence there is a sequence passing the test
and agreeing with the ground sequence on that prefix. -/
private theorem reflect_test {Test : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {φ : ZFFormula}
    (hφ : ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {ρ : ℕ → ZFSet.{u}},
      ρ 0 ∈ N → ρ 1 ∈ N → ρ 2 ∈ N →
        (Realize N φ ρ ↔ Test (ρ 0) (ρ 1) (ρ 2)))
    {B A f : ZFSet.{u}} (hBM : B ∈ M.carrier) (hAM : A ∈ M.carrier)
    (hfMG : f ∈ (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier)
    (hf : ZFSet.IsFunc (aleph2In M.carrier) A f) (hTest : Test (aleph2In M.carrier) B f) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) A g ∧
      ∀ δ ∈ aleph2In M.carrier, ∃ t, Test (aleph2In M.carrier) B t ∧
        ∀ ξ ∈ δ, apply t ξ = apply g ξ := by
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  have : TransitiveModel M.carrier := M.model
  have hXM : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  obtain ⟨τ, hτM, hτName, rfl⟩ := hfMG
  let ψ := ZFFormula.and (isFunc 0 3 2) φ
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => check P.one (aleph2In M.carrier)
    | 1 => check P.one B
    | 2 => τ
    | _ => check P.one A
  have hσM : ∀ i, σ i ∈ M.carrier := by
    rintro (_ | _ | _ | _)
    · exact check_mem P.one_mem hXM
    · exact check_mem P.one_mem hBM
    · exact hτM
    · exact check_mem P.one_mem hAM
  have hσName : ∀ i, IsName P.P (σ i) := by
    rintro (_ | _ | _ | _) <;> first | exact isName_check P.one_mem_P _ | exact hτName
  have hEval {H : Set ZFSet.{u}} (hH : IsGeneric P H) :
      Realize (M.extend P hH).carrier ψ (val H ∘ σ) ↔
        ZFSet.IsFunc (aleph2In M.carrier) A (val H τ) ∧
          Test (aleph2In M.carrier) B (val H τ) := by
    let N := (M.extend P hH).carrier
    have : TransitiveModel N := (M.extend P hH).model
    have hρ (i : ℕ) : (val H ∘ σ) i ∈ N := ⟨σ i, hσM i, hσName i, rfl⟩
    dsimp only [ψ]
    rw [realize_and, realize_isFunc (TransitiveModel.trans (M := N)) (hρ 0) (hρ 3) (hρ 2),
      hφ (hρ 0) (hρ 1) (hρ 2)]
    simp only [Function.comp_apply, σ, val_check hH.one_mem]
  obtain ⟨p, hpG, hp⟩ := (truth_lemma hG ψ hσM hσName).mp ((hEval hG).mpr ⟨hf, hTest⟩)
  have hSpec {H : Set ZFSet.{u}} (hH : IsGeneric P H) (hpH : p ∈ H) :
      ZFSet.IsFunc (aleph2In M.carrier) A (val H τ) ∧
        Test (aleph2In M.carrier) B (val H τ) :=
    (hEval hH).mp ((truth_lemma hH ψ hσM hσName).mpr ⟨p, hpH, hp⟩)
  obtain ⟨g, hgM, hg, hApprox⟩ := exists_ground_func_approx M hGCH hκM hκReg hWκLt
    hAM hτM hτName (hG.subset hpG) (fun hH hpH ↦ (hSpec hH hpH).1)
  refine ⟨g, hgM, hg, fun δ hδ ↦ ?_⟩
  obtain ⟨H, hH, hpH, hEq⟩ := hApprox δ hδ
  exact ⟨val H τ, (hSpec hH hpH).2, hEq⟩

/-- Any disjoint family that is too large in the extension gives one in the ground model. -/
private theorem preserves_cellularity {B : ZFSet.{u}} (hBM : B ∈ M.carrier)
    (hc : HasBasicCellularityAleph1In M.carrier B) :
    HasBasicCellularityAleph1In (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier B := by
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  let N := (M.extend P hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel N := (M.extend P hG).model
  have h₂ : aleph2In N = aleph2In M.carrier :=
    higherSouslinPoset_preserves_alephNatIn M hGCH hκM hκReg hWκLt hG 2
  intro A hAN hA hd
  by_contra hLarge
  obtain ⟨f, hfN, hf, hFam⟩ := exists_longFamily (N := N) hAN hA hd hLarge
  rw [h₂] at hf hFam
  have hAM : ZFSet.prod (aleph2In M.carrier) ZFSet.omega ∈ M.carrier :=
    TransitiveModel.prod_mem aleph2In_mem TransitiveModel.omega_mem
  obtain ⟨g, hgM, hg, hApprox⟩ := reflect_test M hGCH hκM hκReg hWκLt hG
    (φ := longFamilyF) (Test := LongFamily) realize_longFamilyF hBM hAM hfN hf hFam
  exact not_longFamily hc hgM hg (longFamily_of_prefixes hApprox)

/-- A ground-model subcover has bounded support in ω₂, so it already covers
for a single prefix of the approximating sequence. -/
private theorem preserves_lindelof {B : ZFSet.{u}} (hBM : B ∈ M.carrier)
    (hL : HasBasicLindelofAleph1In M.carrier B) :
    HasBasicLindelofAleph1In (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier B := by
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  let N := (M.extend P hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel N := (M.extend P hG).model
  have h₂ : aleph2In N = aleph2In M.carrier :=
    higherSouslinPoset_preserves_alephNatIn M hGCH hκM hκReg hWκLt hG 2
  intro f hf
  obtain ⟨hfN, hfFunc⟩ := (TransitiveModel.mem_funsIn (M := N)
    aleph2In_mem TransitiveModel.omega_mem).mp hf
  by_contra hLarge
  have hNo : NoPrefixCover (aleph2In N) B f := by
    intro δ hδ hcov
    exact hLarge ⟨δ, TransitiveModel.trans (M := N) aleph2In_mem hδ,
      isOrdinal_aleph2In.isTransitive _ hδ,
      hasInjectionIn_of_mem_cardSuccIn (M := N) aleph1In_mem hδ, hcov⟩
  rw [h₂] at hfFunc hNo
  obtain ⟨g, hgM, hg, hApprox⟩ := reflect_test M hGCH hκM hκReg hWκLt hG
    (φ := noPrefixCoverF) (Test := NoPrefixCover) realize_noPrefixCoverF
    hBM TransitiveModel.omega_mem hfN hfFunc hNo
  obtain ⟨S, hSM, hS, hSmall, hCov⟩ := hL g
    ((TransitiveModel.mem_funsIn aleph2In_mem TransitiveModel.omega_mem).mpr ⟨hgM, hg⟩)
  obtain ⟨δ, hδ, hSδ⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hSM hS hSmall
  obtain ⟨t, ht, hEq⟩ := hApprox δ hδ
  apply ht δ hδ
  intro β hβ
  obtain ⟨i, hi, hβi⟩ := hCov β hβ
  exact ⟨i, hSδ hi, by rw [hEq i (hSδ hi)]; exact hβi⟩

/-- Both first-countable witnesses survive the forcing that adds the higher Souslin tree.
We use the original bases on the unchanged ordinal ω₂. -/
theorem higherSouslinPoset_preserves_bucketD
    (hD₁ : ExistsBucketD1WitnessIn M.carrier) (hD₂ : ExistsBucketD2WitnessIn M.carrier) :
    ExistsBucketD1WitnessIn (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier ∧
    ExistsBucketD2WitnessIn (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier := by
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  let N := (M.extend P hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel N := (M.extend P hG).model
  have hSub : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have h₂ : aleph2In N = aleph2In M.carrier :=
    higherSouslinPoset_preserves_alephNatIn M hGCH hκM hκReg hWκLt hG 2
  have hBase {B : ZFSet.{u}} (hb : IsFirstCountableOmegaTwoBaseIn M.carrier B) :
      IsFirstCountableOmegaTwoBaseIn N B := by
    rw [IsFirstCountableOmegaTwoBaseIn, h₂]
    refine ⟨⟨?_, hb.1.2⟩, hb.2⟩
    intro p hp
    obtain ⟨a, ha, U, hU, rfl⟩ := ZFSet.mem_prod.mp (hb.1.1 hp)
    obtain ⟨hUM, hUsub⟩ := (TransitiveModel.mem_powersetIn aleph2In_mem).mp hU
    exact ZFSet.pair_mem_prod.mpr ⟨ha,
      (TransitiveModel.mem_powersetIn (hSub aleph2In_mem)).mpr ⟨hSub hUM, hUsub⟩⟩
  have hDisc {B : ZFSet.{u}} (hd : HasClosedDiscreteAleph2In M.carrier B) :
      HasClosedDiscreteAleph2In N B := by
    rw [HasClosedDiscreteAleph2In, h₂]
    obtain ⟨E, hEM, hE, ⟨f, hfM, hf⟩, h⟩ := hd
    exact ⟨E, hSub hEM, hE, ⟨f, hSub hfM, hf⟩, h⟩
  obtain ⟨B₁, hB₁M, hb₁, hc₁, hL⟩ := hD₁
  obtain ⟨B₂, hB₂M, hb₂, hc₂, hd⟩ := hD₂
  exact ⟨⟨B₁, hSub hB₁M, hBase hb₁,
      preserves_cellularity M hGCH hκM hκReg hWκLt hG hB₁M hc₁,
      preserves_lindelof M hGCH hκM hκReg hWκLt hG hB₁M hL⟩,
    ⟨B₂, hSub hB₂M, hBase hb₂,
      preserves_cellularity M hGCH hκM hκReg hWκLt hG hB₂M hc₂, hDisc hd⟩⟩

end Preservation

assert_standard_axioms higherSouslinPoset_preserves_bucketD

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerPlateauCertificate
section _Consolidated_002

/-!
# A constant power function from ℵ₁ to a prescribed continuum

In the constructible model put κ = ℵ_(ω+1). Adding κ subsets of ℵ₁
preserves CH and gives at least κ subsets of ℵ₁. At the same time it
gives at most κ subsets of each finite-index aleph. Adding ℵ_(n+1)
Cohen reals then makes the continuum ℵ_(n+1) and preserves these bounds
at ℵ₁ and ℵ_(n+1). Thus the power function is constant from ℵ₁ to the
continuum, with value at least ℵ_ω.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The internal statement that the power sets of ℵ₁ and of the reals
inject into each other. -/
def PowerAleph1EqPowerContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  let P := TransitiveModel.powersetIn M
  HasInjectionIn M (P (aleph1In M)) (P (P ZFSet.omega)) ∧
    HasInjectionIn M (P (P ZFSet.omega)) (P (aleph1In M))

/-- A closed sentence for equality of the two powers. -/
def powerAleph1EqPowerContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isPowersetF 3 0)
          (.ex (.and (isPowersetF 1 0) (.and (hasInjectionF 2 0) (hasInjectionF 0 2)))))))))))

theorem isSentence_powerAleph1EqPowerContinuumSentence :
    powerAleph1EqPowerContinuumSentence.IsSentence := rfl

theorem satisfies_powerAleph1EqPowerContinuumSentence_iff {M : Set ZFSet.{u}}
    [TransitiveModel M] :
    Satisfies M powerAleph1EqPowerContinuumSentence ↔ PowerAleph1EqPowerContinuumIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := TransitiveModel.powersetIn_mem h1
  have hR := TransitiveModel.powersetIn_mem hW
  have hQ := TransitiveModel.powersetIn_mem hR
  unfold Satisfies powerAleph1EqPowerContinuumSentence PowerAleph1EqPowerContinuumIn
  constructor
  · rintro ⟨w, hwM, hw, a, haM, ha, P, hPM, hp, R, hRM, hr, Q, hQM, hq, h₁, h₂⟩
    rw [realize_isOmega_iff hT hwM] at hw
    simp only [envCons_zero] at hw
    subst w
    rw [realize_isCardSuccF_omega rfl haM] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_isPowersetF (by simpa using h1) hPM] at hp
    simp only [envCons_zero, envCons_succ] at hp
    subst P
    rw [realize_isPowersetF (by simpa using hW) hRM] at hr
    simp only [envCons_zero, envCons_succ] at hr
    subst R
    rw [realize_isPowersetF (by simpa using hR) hQM] at hq
    simp only [envCons_zero, envCons_succ] at hq
    subst Q
    rw [realize_hasInjectionF hT (by simpa using hP) hQM] at h₁
    rw [realize_hasInjectionF hT hQM (by simpa using hP)] at h₂
    exact ⟨h₁, h₂⟩
  · rintro ⟨h₁, h₂⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, h1, (realize_isCardSuccF_omega rfl h1).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP,
      (realize_isPowersetF (by simpa using h1) hP).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hR,
      (realize_isPowersetF (by simpa using hW) hR).mpr rfl,
      TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega), hQ,
      (realize_isPowersetF (by simpa using hR) hQ).mpr rfl, ?_, ?_⟩
    · exact (realize_hasInjectionF hT (by simpa using hP) hQ).mpr h₁
    · exact (realize_hasInjectionF hT hQ (by simpa using hP)).mpr h₂

theorem satisfies_powerAleph1EqPowerContinuumSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) powerAleph1EqPowerContinuumSentence ↔
      (2 : Cardinal.{0}) ^ ℵ₁ = (2 : Cardinal.{0}) ^ 𝔠 := by
  rw [satisfies_powerAleph1EqPowerContinuumSentence_iff, PowerAleph1EqPowerContinuumIn]
  dsimp only
  rw [hasInjectionIn_univ_iff, hasInjectionIn_univ_iff, powersetIn_univ, powersetIn_univ,
    powersetIn_univ, ZFSet.card_powerset, ZFSet.card_powerset, card_powerset_omega,
    card_aleph1In_univ]
  exact ⟨fun h ↦ le_antisymm h.1 h.2, fun h ↦ ⟨h.le, h.ge⟩⟩

/-- In the first extension CH still holds, and the power set of any given
finite-index aleph injects into the power set of ℵ₁. -/
theorem exists_ctm_ch_large_power_alephNat (n : ℕ) :
    ∃ N : CTM.{u}, CHIn N.carrier ∧ PowerAleph1GeAlephOmegaIn N.carrier ∧
      HasInjectionIn N.carrier (TransitiveModel.powersetIn N.carrier (alephNatIn N.carrier n))
        (TransitiveModel.powersetIn N.carrier (aleph1In N.carrier)) := by
  obtain ⟨M, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  let κ := cardSuccIn M.carrier (alephOmegaIn M.carrier)
  have hκ : κ ∈ M.carrier := cardSuccIn_mem hA
  obtain ⟨hReg, hωκ⟩ := isRegularCardinalIn_cardSuccIn hA isCardinalIn_alephOmegaIn
    (alephNatIn_subset_alephOmegaIn 0)
  have hSub : alephOmegaIn M.carrier ⊆ κ :=
    hReg.1.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hA isOrdinal_alephOmegaIn)
  let P := addOmega1Poset M.carrier κ hκ
  have hClosed : IsCountablyClosedIn M.carrier P := addOmega1Poset_isCountablyClosed hκ
  have hcc : HasAleph2CC M.carrier P := addOmega1Poset_aleph2_cc_of_ch hCH hκ
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hκN : κ ∈ N.carrier := subset_genericExtension P hG.one_mem hκ
  have hP1 := TransitiveModel.powersetIn_mem (aleph1In_mem (M := N.carrier))
  have hLower := addOmega1Poset_adds_kappa_subsets M hκ hG
  refine ⟨N, countablyClosed_preserves_chIn M P hClosed hG hCH, ?_, ?_⟩
  · have hAκ : alephOmegaIn N.carrier ⊆ κ := by
      rw [aleph2CC_and_countablyClosed_preserves_alephOmega M P hClosed hcc hG]
      exact hSub
    exact hasInjectionIn_trans alephOmegaIn_mem hκN hP1
      (hasInjectionIn_of_subset alephOmegaIn_mem hAκ) hLower
  · rw [aleph2CC_and_countablyClosed_preserves_alephNat M P hClosed hcc hG n]
    have hα := hSub (alephNatIn_mem_alephOmegaIn n)
    have hUpper := addOmega1Poset_powerset_bound M hGCH hκ hReg hωκ
      (hSub (alephNatIn_mem_alephOmegaIn 1)) hG hα
    exact hasInjectionIn_trans
      (TransitiveModel.powersetIn_mem (subset_genericExtension P hG.one_mem (alephNatIn_mem n)))
      hκN hP1 hUpper hLower

/-- A forcing of size at most the infinite cardinal κ bounds the power set
of κ in the extension by the old power set of κ. -/
theorem forcing_powersetIn_bound_of_small (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκ : IsCardinalIn M.carrier κ) (hωκ : ZFSet.omega ⊆ κ)
    (hP : HasInjectionIn M.carrier P.P κ) :
    let N := (M.extend P hG).carrier
    HasInjectionIn N (TransitiveModel.powersetIn N κ)
      (TransitiveModel.powersetIn M.carrier κ) := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hprod := TransitiveModel.prod_mem P.P_mem hκM
  have hprodκ := hasInjectionIn_prod_of_bounds hκM hκ hωκ P.P_mem hκM hP
    (hasInjectionIn_refl hκM)
  have hBound := hasInjectionIn_powersetIn_of_hasInjectionIn hprod hκM hprodκ
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN hκM))
    (hMN (TransitiveModel.powersetIn_mem hprod)) (hMN (TransitiveModel.powersetIn_mem hκM))
    (forcing_powersetIn_bound M P hG hκM) (hBound.in_larger_model hMN)

/-- Adding ℵ_(n+1) Cohen reals to the first extension preserves both
comparisons and yields the prescribed continuum. -/
theorem exists_ctm_large_power_plateau (n : ℕ) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (n + 1)) ∧
      Satisfies N.carrier powerAleph1GeAlephOmegaSentence ∧
      Satisfies N.carrier powerAleph1EqPowerContinuumSentence := by
  obtain ⟨M, hCH, hp, hUpper⟩ := exists_ctm_ch_large_power_alephNat.{u} (n + 1)
  have hκM := alephNatIn_mem (M := M.carrier) (n + 1)
  have hκ := isCardinalIn_alephNatIn (M := M.carrier) (n + 1)
  have hωκ := omega_subset_alephNatIn (M := M.carrier) (n + 1)
  let P := cohenPoset M.carrier (alephNatIn M.carrier (n + 1)) hκM
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκM
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hEq := cohenPoset_alephNat_continuumEqAlephNat_of_ch M hCH n hG
  refine ⟨N, (satisfies_continuumAtSentence_iff _).mpr hEq,
    satisfies_powerAleph1GeAlephOmegaSentence_iff.mpr
      (ccc_preserves_powerAleph1GeAlephOmega M P hccc hG hp),
    satisfies_powerAleph1EqPowerContinuumSentence_iff.mpr ?_⟩
  have hw := TransitiveModel.omega_mem (M := N.carrier)
  have hR := TransitiveModel.powersetIn_mem hw
  refine ⟨hasInjectionIn_powersetIn_of_hasInjectionIn aleph1In_mem hR
    (hasInjectionIn_cardSuccIn_powersetIn hw), ?_⟩
  have hNew := hasInjectionIn_powersetIn_of_hasInjectionIn hR (alephNatIn_mem (n + 1)) hEq.2
  rw [ccc_alephNatIn_eq M P hccc hG (n + 1)] at hNew
  have hBound := forcing_powersetIn_bound_of_small M P hG hκM hκ hωκ
    (hasInjectionIn_cohenPoset_card hκM hκ hωκ)
  have hOld := hasInjectionIn_old_powerset hMN aleph1In_mem
  have hPκ := hMN (TransitiveModel.powersetIn_mem hκM)
  have hP1 := hMN (TransitiveModel.powersetIn_mem aleph1In_mem)
  have hQ := TransitiveModel.powersetIn_mem (hMN aleph1In_mem)
  rw [ccc_aleph1In_eq M P hccc hG]
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hR)
    (TransitiveModel.powersetIn_mem (hMN hκM)) hQ hNew
    (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN hκM)) hPκ hQ hBound
      (hasInjectionIn_trans hPκ hP1 hQ (hUpper.in_larger_model hMN) hOld))

/-- Faithful certificate with the continuum at ℵ₇ and equal powers at ℵ₁
and the continuum, both at least ℵ_ω. -/
def largePowerPlateauConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
      (2 : Cardinal.{0}) ^ ℵ₁ = (2 : Cardinal.{0}) ^ 𝔠) where
  sentence := (continuumAtSentence 7).and
    (powerAleph1GeAlephOmegaSentence.and powerAleph1EqPowerContinuumSentence)
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    (and_congr satisfies_powerAleph1GeAlephOmegaSentence_univ_iff
      satisfies_powerAleph1EqPowerContinuumSentence_univ_iff)
  model := exists_ctm_large_power_plateau.{0} 6

assert_standard_axioms largePowerPlateauConsistentWithZFC

end TopologyByExample.Forcing

end
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularAbsolute
section _Consolidated_003

/-!
# Finite tuples and Cohen conditions between transitive models

A function with finite domain and all pairs in a transitive model belongs
to that model, by adjoining one pair at a time. This keeps the finite
tuple space and the entire Cohen order fixed between forcing extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

private theorem finite_graph_ground {f : ZFSet.{u}} (hf : f ∈ N) (h : IsFunction f)
    (hfin : IsFiniteIn N (dom f)) (hpair : ∀ z ∈ f, z ∈ M) :
    f ∈ M ∧ IsFiniteIn M (dom f) := by
  obtain ⟨k, hbij⟩ := hfin
  induction k generalizing f with
  | zero =>
    have he : f = ∅ := by
      ext z
      rw [iff_false_intro (ZFSet.notMem_empty z), iff_false]
      intro hz
      obtain ⟨x, y, rfl⟩ := h.1 z hz
      obtain ⟨_, _, _, hs⟩ := hbij
      obtain ⟨a, ha, _⟩ := hs.2 x (mem_dom.mpr ⟨y, hz⟩)
      exact ZFSet.notMem_empty _ ha
    have hd : dom f = ∅ := by ext; simp [he, mem_dom]
    rw [hd, he]
    exact ⟨TransitiveModel.empty_mem M, isFiniteIn_empty⟩
  | succ k ih =>
    obtain ⟨x, hx, _⟩ := hbij.choose_spec.2.2.1.2 (zfNat k) (ZFSet.mem_insert _ _)
    have hxd := (ZFSet.pair_mem_prod.mp (hbij.choose_spec.2.2.1.1 hx)).2
    obtain ⟨y, hxy⟩ := mem_dom.mp hxd
    have hxM := TransitiveModel.trans (dom_mem (TransitiveModel.singleton_mem (hpair _ hxy)))
      (mem_dom.mpr ⟨y, ZFSet.mem_singleton.mpr rfl⟩)
    let d := dom f \ {x}
    have hdN : d ∈ N := TransitiveModel.sdiff_mem (dom_mem hf)
      (TransitiveModel.singleton_mem (TransitiveModel.trans (dom_mem hf) hxd))
    have hd : dom (restrict f d) = d := by
      rw [dom_restrict]
      ext z
      exact ZFSet.mem_inter.trans ⟨And.right, fun hz ↦ ⟨(ZFSet.mem_sdiff.mp hz).1, hz⟩⟩
    obtain ⟨hg, hfin⟩ := ih (restrict_mem hf hdN) (isFunction_restrict h)
      (fun _ hz ↦ hpair _ (mem_restrict.mp hz).1)
      (hd.symm ▸ hasBijectionIn_sdiff_singleton (dom_mem hf) hxd hbij)
    have he : f = insert (ZFSet.pair x y) (restrict f d) := by
      ext z
      rw [ZFSet.mem_insert_iff]
      constructor
      · intro hz
        obtain ⟨a, b, rfl⟩ := h.1 _ hz
        by_cases ha : a = x
        · subst a
          exact Or.inl (by rw [h.2 _ _ _ hz hxy])
        · exact Or.inr (pair_mem_restrict.mpr ⟨hz, ZFSet.mem_sdiff.mpr
            ⟨mem_dom.mpr ⟨b, hz⟩, fun hx ↦ ha (ZFSet.mem_singleton.mp hx)⟩⟩)
      · rintro (rfl | hz)
        · exact hxy
        · exact (mem_restrict.mp hz).1
    have he' : dom f = insert x (dom (restrict f d)) := by
      rw [hd]
      ext z
      rw [ZFSet.mem_insert_iff, ZFSet.mem_sdiff, ZFSet.mem_singleton]
      by_cases hz : z = x
      · subst z
        simp [hxd]
      · simp [hz]
    exact ⟨he.symm ▸ TransitiveModel.insert_mem (hpair _ hxy) hg,
      he'.symm ▸ isFiniteIn_insert hxM (dom_mem hg) hfin⟩

theorem tuple_ground {n A x : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hA : A ∈ M)
    (hx : x ∈ N) (h : ZFSet.IsFunc n A x) : x ∈ M := by
  have hnM : n ∈ M := TransitiveModel.trans TransitiveModel.omega_mem hn
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  exact (finite_graph_ground hx (isFunction_of_isFunc h)
    (by rw [dom_eq_of_isFunc h]; exact ⟨k, hasBijectionIn_refl
      (TransitiveModel.trans TransitiveModel.omega_mem hn)⟩)
    (fun _ hz ↦ TransitiveModel.trans (TransitiveModel.prod_mem hnM hA) (h.1 hz))).1

theorem cohen_absolute (hMN : M ⊆ N) {κ : ZFSet.{u}} (hκ : κ ∈ M) :
    (cohenPoset N κ (hMN hκ)).P = (cohenPoset M κ hκ).P ∧
    (cohenPoset N κ (hMN hκ)).le = (cohenPoset M κ hκ).le := by
  have he : (cohenPoset N κ (hMN hκ)).P = (cohenPoset M κ hκ).P := by
    ext p
    rw [mem_cohenPoset_P, mem_cohenPoset_P]
    constructor
    · rintro ⟨hp, hs, h, hf⟩
      have hD : ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat 2) ∈ M :=
        TransitiveModel.prod_mem (TransitiveModel.prod_mem hκ TransitiveModel.omega_mem)
          (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
      obtain ⟨hpm, hfm⟩ := finite_graph_ground hp h hf
        (fun _ hz ↦ TransitiveModel.trans hD (hs hz))
      exact ⟨hpm, hs, h, hfm⟩
    · rintro ⟨hp, hs, h, k, f, hf, hb⟩
      exact ⟨hMN hp, hs, h, k, f, hMN hf, hb⟩
  refine ⟨he, ?_⟩
  have he' : finPartialFunsIn N (ZFSet.prod κ ZFSet.omega) (zfNat 2) =
    finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat 2) := he
  ext z
  simp only [cohenPoset, ZFSet.mem_sep, he']

end TopologyByExample.Forcing.Singular

end
end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBridgeRows
section _Consolidated_004

/-!
# Coding branches of height ω₁ by binary relations

The branch labels are indexed by the elements of the initial ordinal of
ℵ_ω. Membership in a relation records the binary value at each level.
Distinct rows correspond to distinct branches. We identify the levels
in order, so a first splitting coordinate is the same in both descriptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Function
open TopologyByExample.Cardinals.SingularTests (I Branch)

namespace TopologyByExample.Forcing.Singular.Bridge

/-- The ordinal indexing the branches. -/
abbrev A := alephOmegaIn (Set.univ : Set ZFSet.{0})

/-- The ordinal indexing the levels. -/
abbrev H := aleph1In (Set.univ : Set ZFSet.{0})

/-- Identify the levels with the members of ω₁, in order. -/
def level : I ≃o H :=
  toZFSetOrderIsoOfEq (o := (aleph 1).ord) (by rw [H, ord_aleph, aleph1In_univ])

theorem level_mem {i j : I} : (level i).val ∈ (level j).val ↔ i < j := by
  rw [level, coe_toZFSetOrderIsoOfEq, coe_toZFSetOrderIsoOfEq, toZFSetOrderIso_mem_iff]

theorem exists_level {x : ZFSet.{0}} (hx : x ∈ H) : ∃ i : I, (level i).val = x := by
  obtain ⟨i, hi⟩ := level.surjective ⟨x, hx⟩
  exact ⟨i, congrArg Subtype.val hi⟩

theorem level_injective : Injective fun i ↦ (level i).val :=
  Subtype.val_injective.comp level.injective

theorem level_above (i : I) : ∃ j : I, i < j := by
  by_contra! h
  have hs : (Set.Iic i : Set I) = Set.univ := Set.eq_univ_of_forall h
  have hl := Cardinal.mk_Iic_lt i (by rw [mk_ord_toType, Ordinal.type_toType])
    ((aleph0_le_aleph _).trans_eq (mk_ord_toType _).symm)
  rw [hs, mk_univ] at hl
  exact lt_irrefl _ hl

theorem mk_le_card {X : Type} {Y : ZFSet.{0}} {g : X → Y} (h : Injective g) :
    #X ≤ Y.card := by
  have h' := lift_mk_le'.mpr ⟨⟨g, h⟩⟩
  simpa only [ZFSet.cardinalMk_coe_sort, lift_lift, lift_le] using h'

theorem card_le_mk {X : Type} {Y : ZFSet.{0}} {g : Y → X} (h : Injective g) :
    Y.card ≤ #X := by
  have h' := lift_mk_le'.mpr ⟨⟨g, h⟩⟩
  simpa only [ZFSet.cardinalMk_coe_sort, lift_lift, lift_le] using h'

theorem card_range_le {X : Type} (g : X → ZFSet.{0}) : (ZFSet.range g).card ≤ #X := by
  simpa only [lift_id] using ZFSet.lift_card_range_le (f := g)

theorem mk_le_card_range {X : Type} {g : X → ZFSet.{0}} (hg : Injective g) :
    #X ≤ (ZFSet.range g).card :=
  mk_le_card (g := fun x ↦ ⟨g x, ZFSet.mem_range.mpr ⟨x, rfl⟩⟩)
    fun _ _ h ↦ hg (congrArg Subtype.val h)

theorem enum {X : Type} (hX : #X = aleph Ordinal.omega0) : Nonempty (X ≃ A) := by
  apply lift_mk_eq'.mp
  rw [ZFSet.cardinalMk_coe_sort, card_alephOmegaIn_univ, hX, lift_lift]

/-- A relation stores the bits of a set of branches in its rows. -/
structure Rows (B : Set Branch) (R : ZFSet.{0}) where
  /-- Identify each branch with its index. -/
  index : B ≃ A
  /-- The meaning of each pair in the relation. -/
  bit : ∀ b : B, ∀ i : I, ZFSet.pair (index b).val (level i).val ∈ R ↔ b.val i = true

variable {B : Set Branch} {R : ZFSet.{0}}

theorem Rows.same_bit (r : Rows B R) (a b : B) (i : I) :
    (ZFSet.pair (r.index a).val (level i).val ∈ R ↔
      ZFSet.pair (r.index b).val (level i).val ∈ R) ↔ a.val i = b.val i := by
  rw [r.bit, r.bit, ← Bool.eq_iff_iff]

theorem Rows.separated (r : Rows B R) : Separated A H R := by
  intro a ha b hb he
  obtain ⟨x, hx⟩ := r.index.surjective ⟨a, ha⟩
  obtain ⟨y, hy⟩ := r.index.surjective ⟨b, hb⟩
  have h : x = y := by
    refine Subtype.ext (funext fun i ↦ (r.same_bit x y i).mp ?_)
    rw [hx, hy]
    exact he _ (level i).property
  exact congrArg Subtype.val (hx.symm.trans ((congrArg r.index h).trans hy))

theorem of_separated (h : Separated A H R) :
    ∃ B : Set Branch, #B = aleph Ordinal.omega0 ∧ Nonempty (Rows B R) := by
  classical
  let X := (aleph.{0} Ordinal.omega0).ord.ToType
  obtain ⟨e⟩ := enum (mk_ord_toType (aleph.{0} Ordinal.omega0))
  let bits (x : X) (i : I) := decide (ZFSet.pair (e x).val (level i).val ∈ R)
  have hi : Injective bits := by
    intro x y he
    apply e.injective
    refine Subtype.ext (h _ (e x).property _ (e y).property ?_)
    intro z hz
    obtain ⟨i, rfl⟩ := exists_level hz
    simpa [bits] using (Bool.eq_iff_iff.mp (congrFun he i))
  let d := Equiv.ofInjective bits hi
  refine ⟨Set.range bits, (mk_range_eq _ hi).trans (mk_ord_toType _),
    ⟨⟨d.symm.trans e, fun b i ↦ ?_⟩⟩⟩
  obtain ⟨x, rfl⟩ := d.surjective b
  rw [Equiv.trans_apply, Equiv.symm_apply_apply]
  exact (decide_eq_true_iff).symm

theorem to_rows (hB : #B = aleph Ordinal.omega0) : ∃ R, Nonempty (Rows B R) := by
  obtain ⟨e⟩ := enum hB
  let D := {p : B × I // p.1.val p.2 = true}
  let g (p : D) := ZFSet.pair (e p.val.1).val (level p.val.2).val
  refine ⟨ZFSet.range g, ⟨⟨e, fun b i ↦ ⟨fun h ↦ ?_,
    fun h ↦ ZFSet.mem_range.mpr ⟨⟨(b, i), h⟩, rfl⟩⟩⟩⟩⟩
  obtain ⟨p, hp⟩ := ZFSet.mem_range.mp h
  obtain ⟨hb, hi⟩ := ZFSet.pair_inj.mp hp
  rw [← e.injective (Subtype.ext hb), ← level_injective hi]
  exact p.property

assert_standard_axioms of_separated
assert_standard_axioms to_rows

end TopologyByExample.Forcing.Singular.Bridge

end
end _Consolidated_004

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularColors
section _Consolidated_005

/-!
# A cofinal set of levels for each natural number in a transitive model

Pair a countable ordinal and a natural number into a countable ordinal.
The second coordinate gives a partial colouring. Every colour occurs
cofinally, since each column has uncountable size in the model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

private theorem column {M : Set ZFSet.{u}} [TransitiveModel M]
    {A n : ZFSet.{u}} (hA : A ∈ M) (hn : n ∈ M) :
    HasInjectionIn M A (ZFSet.prod A {n}) := by
  let B := ZFSet.prod A {n}
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have hS := TransitiveModel.singleton_mem hn
  have hB := TransitiveModel.prod_mem hA hS
  let g := ZFSet.sep (fun z ↦ ∃ x ∈ A, ∃ y ∈ B, z = ZFSet.pair x y ∧
    ∃ b ∈ ({n} : ZFSet), y = ZFSet.pair x b) (ZFSet.prod A B)
  have hg : g ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ (TransitiveModel.prod_mem hA hB)
    exact DefinablePred.bex_const hT hA (DefinablePred.bex_const hT hB
      ((Delta0Pred.isPair hT hN 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hS (Delta0Pred.isPair hT hN 2 0 1).toDefinable)))
  have he {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ g) : y = ZFSet.pair x n := by
    obtain ⟨_, _, _, _, _, he, b, hb, h'⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rwa [ZFSet.mem_singleton.mp hb] at h'
  refine ⟨g, hg, ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).1, ?_⟩, ?_⟩
  · intro x hx
    have h : ZFSet.pair x n ∈ B := ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, h⟩, x, hx,
      _, h, rfl, n, ZFSet.mem_singleton.mpr rfl, rfl⟩, fun _ h ↦ he h⟩
  exact fun _ _ _ _ _ _ h k ↦ (ZFSet.pair_inj.mp ((he h).symm.trans (he k))).1

/-- Every threshold is admitted at arbitrarily large countable ordinals. -/
theorem exists_colors (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ C ∈ M, BoundedColors (aleph1In M) C ∧ ∀ N ∈ ZFSet.omega, ∀ β ∈ aleph1In M,
      ∃ γ ∈ aleph1In M, β ∈ γ ∧ ZFSet.pair γ N ∈ C := by
  let H := aleph1In M
  let D := ZFSet.prod H ZFSet.omega
  have hH : H ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hD : D ∈ M := TransitiveModel.prod_mem hH hW
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  obtain ⟨f, hfM, hf⟩ := hasInjectionIn_infinite_ord_prod_omega hH isOrdinal_aleph1In
    omega_subset_aleph1In
  let C := ZFSet.sep (fun z ↦ ∃ i ∈ H, ∃ n ∈ ZFSet.omega, z = ZFSet.pair i n ∧
    ∃ x ∈ H, ∃ p ∈ D, p = ZFSet.pair x n ∧ ∃ w ∈ f, w = ZFSet.pair p i) D
  have hc : C ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ hD
    exact DefinablePred.bex_const hT hH (DefinablePred.bex_const hT hW
      ((Delta0Pred.isPair hT hN 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hH (DefinablePred.bex_const hT hD
          ((Delta0Pred.isPair hT hN 1 2 0).toDefinable.and
            (DefinablePred.bex_const hT hfM (Delta0Pred.isPair hT hN 1 4 0).toDefinable))))))
  have unpack {i n} (h : ZFSet.pair i n ∈ C) :
      ∃ x, ZFSet.pair x n ∈ D ∧ ZFSet.pair (ZFSet.pair x n) i ∈ f := by
    obtain ⟨_, _, _, _, _, e, x, _, p, hp, rfl, w, hw, rfl⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨x, hp, hw⟩
  refine ⟨C, hc, ?_, ?_⟩
  · intro i hi
    by_cases h : ∃ n ∈ ZFSet.omega, ZFSet.pair i n ∈ C
    · obtain ⟨n, hn, h⟩ := h
      obtain ⟨x, hx, hfx⟩ := unpack h
      refine ⟨insert n n, ZFSet.omega_succ hn, ?_⟩
      intro m _ hm
      obtain ⟨y, hy, hfy⟩ := unpack hm
      exact ZFSet.mem_insert_iff.mpr (Or.inl (ZFSet.pair_inj.mp
        (hf.2 _ hy _ hx i hi hfy hfx)).2)
    exact ⟨_, zfNat_mem_omega 0, fun n hn h' ↦ (h ⟨n, hn, h'⟩).elim⟩
  intro n hn β hβ
  have hnM := hT hW hn
  have hbM := hT hH hβ
  have hs := TransitiveModel.prod_mem hH (TransitiveModel.singleton_mem hnM)
  have hb := TransitiveModel.insert_mem hbM hbM
  by_contra h
  apply not_isCountableIn_aleph1In (M := M)
  refine isCountableIn_of_hasInjectionIn hH hb
    (hasInjectionIn_trans hH hs hb (column hH hnM) ?_)
    (isCountableIn_insert hbM hbM (isCountableIn_of_mem_aleph1In hβ))
  refine hasInjectionIn_of_isInjection_restrict hfM hf hs ?_ hb ?_ ?_
  · intro z hz
    obtain ⟨x, hx, n', hn', rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton.mp hn']
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩
  · intro z hz
    exact (ZFSet.mem_insert_iff.mp hz).elim (fun he ↦ he.symm ▸ hβ)
      (fun hz ↦ isOrdinal_aleph1In.subset_of_mem hβ hz)
  intro z hz
  obtain ⟨x, hx, n', hn', rfl⟩ := ZFSet.mem_prod.mp hz
  rw [ZFSet.mem_singleton.mp hn']
  have hx' : ZFSet.pair x n ∈ D := ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩
  obtain ⟨γ, hγ, -⟩ := hf.1.2 _ hx'
  have hg := (ZFSet.pair_mem_prod.mp (hf.1.1 hγ)).2
  refine ⟨γ, ZFSet.mem_insert_iff.mpr ?_, hγ⟩
  refine ((isOrdinal_aleph1In.mem hg).subset_iff_eq_or_mem (isOrdinal_aleph1In.mem hβ)).mp ?_
  apply ((isOrdinal_aleph1In.mem hβ).notMem_iff_subset (isOrdinal_aleph1In.mem hg)).mp
  exact fun hlt ↦ h ⟨γ, hg, hlt, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hg, hn⟩,
    γ, hg, n, hn, rfl, x, hx, _, hx', rfl, _, hγ, rfl⟩⟩

assert_standard_axioms exists_colors

end TopologyByExample.Forcing.Singular

end
end _Consolidated_005

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularLevels
section _Consolidated_006

/-!
# Distinct generic branches with small levels

Under CH the power set of each countable ordinal provides the required
prefix listing. For separation, take a level unused anywhere in a given
condition and give the two labels different values there. The unused
level exists since taking two unions of a countable set of ordered pairs
still gives a countable set containing all their coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- CH bounds all levels of the tree determined by a relation. -/
theorem smallLevels_of_ch (hch : CHIn M) {A R : ZFSet.{u}} (ha : A ∈ M) (hr : R ∈ M) :
    SmallLevels M A (aleph1In M) R := by
  intro β hβ
  have ht := TransitiveModel.trans (M := M)
  have hβM := ht aleph1In_mem hβ
  have hw := TransitiveModel.omega_mem (M := M)
  have hp := TransitiveModel.powersetIn_mem hβM
  have hi := hasInjectionIn_powersetIn_of_hasInjectionIn hβM hw
    (isCountableIn_of_mem_aleph1In hβ)
  refine ⟨_, hp, hasInjectionIn_trans hp (TransitiveModel.powersetIn_mem hw)
    aleph1In_mem hi hch, fun a h ↦ ?_⟩
  have hd : Definable1 M (fun i ↦ ZFSet.pair a i ∈ R) :=
    ((Delta0Pred.pair_mem_const ht TransitiveModel.nonempty hr 0 1).spec (ht ha h)).toDefinable
  exact ⟨ZFSet.sep _ β, (TransitiveModel.mem_powersetIn hβM).mpr
    ⟨TransitiveModel.sep_mem_of_definable hd hβM, ZFSet.sep_subset⟩,
    fun _ hi ↦ ⟨fun hs ↦ (ZFSet.mem_sep.mp hs).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hi, h⟩⟩⟩

private theorem fresh_level {A p : ZFSet.{u}} (ha : A ∈ M)
    (hp : p ∈ (addOmega1Poset M A ha).P) :
    ∃ i ∈ aleph1In M, ∀ a : ZFSet.{u}, ZFSet.pair a i ∉ dom p := by
  obtain ⟨hpM, hs, _, hc⟩ := (mem_addOmega1Poset_P ha).mp hp
  have ht := TransitiveModel.trans (M := M)
  have hm := dom_mem hpM
  have split (z) (hz : z ∈ dom p) :
      ∃ a ∈ A, ∃ i ∈ aleph1In M, z = ZFSet.pair a i := by
    obtain ⟨v, hv⟩ := mem_dom.mp hz
    exact ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hs hv)).1
  have hu := TransitiveModel.sUnion_mem hm
  have huc : IsCountableIn M (ZFSet.sUnion (dom p)) := by
    refine isCountableIn_sUnion_of_isCountableIn hm hc (fun z hz ↦ ?_)
    obtain ⟨a, hA, i, hi, rfl⟩ := split z hz
    exact isCountableIn_upair (TransitiveModel.singleton_mem (ht ha hA))
      (TransitiveModel.upair_mem (ht ha hA) (ht aleph1In_mem hi))
  have hc' : IsCountableIn M (ZFSet.sUnion (ZFSet.sUnion (dom p))) := by
    refine isCountableIn_sUnion_of_isCountableIn hu huc (fun u hu ↦ ?_)
    obtain ⟨z, hz, huz⟩ := ZFSet.mem_sUnion.mp hu
    obtain ⟨a, hA, i, hi, rfl⟩ := split z hz
    rcases ZFSet.mem_pair.mp huz with rfl | rfl
    · exact isCountableIn_singleton (ht ha hA)
    · exact isCountableIn_upair (ht ha hA) (ht aleph1In_mem hi)
  by_contra! h
  refine not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem
    (TransitiveModel.sUnion_mem hu) ?_ hc')
  intro i hi
  obtain ⟨a, h⟩ := h i hi
  exact snd_mem_sUnion_sUnion h

/-- Assign a bit at one fresh coordinate of a condition. -/
theorem insert_bit {A p z b : ZFSet.{u}} (ha : A ∈ M)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hz : z ∈ ZFSet.prod A (aleph1In M))
    (hf : z ∉ dom p) (hb : b ∈ zfNat 2) :
    insert (ZFSet.pair z b) p ∈ (addOmega1Poset M A ha).P := by
  obtain ⟨hpM, hs, hn, hc⟩ := (mem_addOmega1Poset_P ha).mp hp
  have ht := TransitiveModel.trans (M := M)
  have hzm := ht (TransitiveModel.prod_mem ha aleph1In_mem) hz
  have hbm := ht (ht TransitiveModel.omega_mem (zfNat_mem_omega 2)) hb
  refine (mem_addOmega1Poset_P ha).mpr
    ⟨TransitiveModel.insert_mem (TransitiveModel.pair_mem hzm hbm) hpM,
      fun u hu ↦ ?_, ⟨fun u hu ↦ ?_, fun x y y' h h' ↦ ?_⟩, ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hu with rfl | h
    · exact ZFSet.pair_mem_prod.mpr ⟨hz, hb⟩
    exact hs h
  · rcases ZFSet.mem_insert_iff.mp hu with rfl | h
    · exact ⟨_, _, rfl⟩
    exact hn.1 _ h
  · rcases ZFSet.mem_insert_iff.mp h with h | h <;>
      rcases ZFSet.mem_insert_iff.mp h' with h' | h'
    · exact (ZFSet.pair_inj.mp (h.trans h'.symm)).2
    · exact (hf ((ZFSet.pair_inj.mp h).1 ▸ mem_dom.mpr ⟨_, h'⟩)).elim
    · exact (hf ((ZFSet.pair_inj.mp h').1 ▸ mem_dom.mpr ⟨_, h⟩)).elim
    exact hn.2 _ _ _ h h'
  · have he : dom (insert (ZFSet.pair z b) p) = insert z (dom p) := by
      ext x
      simp only [mem_dom, ZFSet.mem_insert_iff, ZFSet.pair_inj, exists_or]
      simp
    rw [he]
    exact isCountableIn_insert hzm (dom_mem hpM) hc

private theorem bit_definable {a : ZFSet.{u}} (ha : a ∈ M) (n : ℕ) :
    Definable2 M (fun i p ↦ ZFSet.pair (ZFSet.pair a i) (zfNat n) ∈ p) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have hnm := ht TransitiveModel.omega_mem (zfNat_mem_omega n)
  have hd := DefinablePred.ex
    (((Delta0Pred.isPair ht hn 0 2 1).spec ha).toDefinable.and
      ((Delta0Pred.pair_mem ht hn 1 0 3).spec hnm).toDefinable)
  refine hd.of_iff fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
    fun h ↦ ⟨_, TransitiveModel.pair_mem ha (hρ 0), rfl, h⟩⟩

/-- Distinct rows of the generic relation are different branches. -/
theorem separated_of_generic {A R : ZFSet.{u}} (ha : A ∈ M) {G : Set ZFSet.{u}}
    (hg : IsGeneric (addOmega1Poset M A ha) G)
    (hr : ∀ z ∈ ZFSet.prod A (aleph1In M), z ∈ R ↔
      ∃ p ∈ G, ZFSet.pair z (zfNat 1) ∈ p) : Separated A (aleph1In M) R := by
  intro a hA b hB he
  by_contra hne
  let P := addOmega1Poset M A ha
  let splits (p : ZFSet.{u}) := ∃ i ∈ aleph1In M,
    ZFSet.pair (ZFSet.pair a i) (zfNat 1) ∈ p ∧ ZFSet.pair (ZFSet.pair b i) (zfNat 0) ∈ p
  let D := ZFSet.sep splits P.P
  have ht := TransitiveModel.trans (M := M)
  have hdef : Definable1 M splits :=
    (DefinablePred.bex_const ht aleph1In_mem
      ((bit_definable (ht ha hA) 1).and (bit_definable (ht ha hB) 0))).of_iff fun _ _ ↦ by
        simp only [splits, envCons_zero, envCons_succ]
  have hd : D ∈ M := TransitiveModel.sep_mem_of_definable hdef P.P_mem
  have hD : P.IsDense D := by
    intro p hp
    obtain ⟨i, hi, hf⟩ := fresh_level ha hp
    let q := insert (ZFSet.pair (ZFSet.pair a i) (zfNat 1)) p
    have hq : q ∈ P.P := insert_bit ha hp (ZFSet.pair_mem_prod.mpr ⟨hA, hi⟩)
      (hf a) (zfNat_mem_iff.mpr (by decide))
    have hb : ZFSet.pair b i ∉ dom q := by
      intro h
      obtain ⟨v, hv⟩ := mem_dom.mp h
      rcases ZFSet.mem_insert_iff.mp hv with h | h
      · exact hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).1).1.symm
      exact hf b (mem_dom.mpr ⟨v, h⟩)
    have hw := insert_bit ha hq (ZFSet.pair_mem_prod.mpr ⟨hB, hi⟩)
      hb (zfNat_mem_iff.mpr (show 0 < 2 by decide))
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hw, i, hi,
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _), ZFSet.mem_insert _ _⟩,
      (addOmega1Poset_le_iff ha).mpr ⟨hw, hp, fun _ h ↦
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ h)⟩⟩
  obtain ⟨p, hpg, hpd⟩ := hg.meets_dense D hd hD
  obtain ⟨_, i, hi, h₁, h₀⟩ := ZFSet.mem_sep.mp hpd
  have haR := (hr _ (ZFSet.pair_mem_prod.mpr ⟨hA, hi⟩)).mpr ⟨p, hpg, h₁⟩
  obtain ⟨q, hqg, hq⟩ := (hr _ (ZFSet.pair_mem_prod.mpr ⟨hB, hi⟩)).mp ((he i hi).mp haR)
  obtain ⟨u, hu, hup, huq⟩ := hg.directed hpg hqg
  have fn := ((mem_addOmega1Poset_P ha).mp (hg.subset hu)).2.2.1
  exact Nat.one_ne_zero (zfNat_injective (fn.2 _ _ _
    (((addOmega1Poset_le_iff ha).mp huq).2.2 hq) (((addOmega1Poset_le_iff ha).mp hup).2.2 h₀)))

assert_standard_axioms smallLevels_of_ch
assert_standard_axioms separated_of_generic

end TopologyByExample.Forcing.Singular

end
end _Consolidated_006

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularSelect
section _Consolidated_007

/-!
# Bounding possible labels by the chain condition

Choose one condition per label inside the model by minimizing an ordinal
index in a fixed enumeration. If compatible conditions always have the
same label, this defines an injection onto an antichain. The argument
abstracts the selection step of the cardinal preservation proof.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Uniformize a definable relation on two sets in the model by choosing
the first witness for each argument in an ordinal enumeration. -/
theorem select_rel {X Y : ZFSet.{u}} (hx : X ∈ M) (hy : Y ∈ M)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 M R)
    (hex : ∀ x ∈ X, ∃ y ∈ Y, R x y) :
    ∃ g ∈ M, ZFSet.IsFunc X Y g ∧ ∀ x y, ZFSet.pair x y ∈ g → R x y := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  obtain ⟨γ, hγ, ho, e, he, hf, hs⟩ := TransitiveModel.choice hy
  let first (x y : ZFSet.{u}) := R x y ∧ ∃ i ∈ γ, ZFSet.pair i y ∈ e ∧
    ∀ j ∈ i, ∀ z ∈ Y, ZFSet.pair j z ∈ e → ¬ R x z
  have hd : Definable2 M first :=
    (hr.and (DefinablePred.bex_const ht hγ
      ((Delta0Pred.pair_mem_const ht hn he 0 2).toDefinable.and
        (DefinablePred.ball ht 0 (DefinablePred.ball_const ht hy
          ((Delta0Pred.pair_mem_const ht hn he 1 0).toDefinable.imp
            (hr.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not)))))).of_iff fun _ _ ↦ by
      simp only [first, Function.comp_apply, envCons_zero, envCons_succ]
  let g := ZFSet.sep (fun t ↦ ∃ x ∈ X, ∃ y ∈ Y, t = ZFSet.pair x y ∧ first x y)
    (ZFSet.prod X Y)
  have hg : g ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const ht hx (DefinablePred.bex_const ht hy
      ((Delta0Pred.isPair ht hn 1 0 2).toDefinable.and
        (hd.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ ↦ by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hx hy)
  have hm {x y} (h : ZFSet.pair x y ∈ g) : first x y := by
    obtain ⟨_, _, _, _, _, heq, hf'⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact hf'
  refine ⟨g, hg, ⟨ZFSet.sep_subset, fun x hX ↦ ?_⟩, fun _ _ h ↦ (hm h).1⟩
  let D : Set ZFSet.{u} := {i | i ∈ γ ∧ ∃ y ∈ Y, ZFSet.pair i y ∈ e ∧ R x y}
  have hdne : D.Nonempty := by
    obtain ⟨y, hY, hR⟩ := hex x hX
    obtain ⟨i, hi, hey⟩ := hs y hY
    exact ⟨i, hi, y, hY, hey, hR⟩
  let wf := InvImage.wf ZFSet.rank (wellFounded_lt (α := Ordinal.{u}))
  let i := WellFounded.min wf D hdne
  have hi : i ∈ D := WellFounded.min_mem wf D hdne
  obtain ⟨y, hY, hey, hR⟩ := hi.2
  have hmin : ∀ j ∈ i, ∀ z ∈ Y, ZFSet.pair j z ∈ e → ¬ R x z :=
    fun j hj z hz hez hrz ↦ WellFounded.not_lt_min wf D
      (show j ∈ D from ⟨ho.isTransitive _ hi.1 hj, z, hz, hez, hrz⟩) (ZFSet.rank_lt_of_mem hj)
  refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hY⟩, x, hX, y, hY,
    rfl, hR, i, hi.1, hey, hmin⟩, fun z hz ↦ ?_⟩
  obtain ⟨hrz, j, hj, hez, hmin'⟩ := hm hz
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hj) (ho.mem hi.1) with hlt | h | hgt
  · exact (hmin j hlt z (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hz)).2 hez hrz).elim
  · rw [h] at hez
    exact (isFunction_of_isFunc hf).2 i z y hez hey
  · exact (hmin' i hgt y hY hey hR).elim

/-- Labels determined by compatible conditions inject into the first
uncountable ordinal when the forcing satisfies the ℵ₂ chain condition. -/
theorem bound_by_cc (poset : ForcingPoset M) (cc : HasAleph2CC M poset)
    {X : ZFSet.{u}} (hx : X ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 M R) (hex : ∀ x ∈ X, ∃ p ∈ poset.P, R x p)
    (uniq : ∀ x ∈ X, ∀ y ∈ X, ∀ p ∈ poset.P, ∀ q ∈ poset.P,
      R x p → R y q → poset.Compat p q → x = y) :
    HasInjectionIn M X (aleph1In M) := by
  obtain ⟨g, hg, hf, hs⟩ := select_rel hx poset.P_mem hr hex
  have fn := isFunction_of_isFunc hf
  have hcomp {x y p q} (h : ZFSet.pair x p ∈ g) (h' : ZFSet.pair y q ∈ g) :
      poset.Compat p q → x = y := by
    obtain ⟨hx, hp⟩ := ZFSet.pair_mem_prod.mp (hf.1 h)
    obtain ⟨hy, hq⟩ := ZFSet.pair_mem_prod.mp (hf.1 h')
    exact uniq x hx y hy p hp q hq (hs _ _ h) (hs _ _ h')
  have hi : IsInjection X (ran g) g := by
    refine ⟨?_, fun x _ y _ p _ h h' ↦ hcomp h h' ?_⟩
    · rw [← dom_eq_of_isFunc hf]
      exact fn.isFunc_dom_ran
    · have hp := (ZFSet.pair_mem_prod.mp (hf.1 h)).2
      exact ⟨p, hp, poset.le_refl _ hp, poset.le_refl _ hp⟩
  have ha : poset.IsAntichain (ran g) := by
    constructor
    · intro p hp
      obtain ⟨x, h⟩ := mem_ran.mp hp
      exact (ZFSet.pair_mem_prod.mp (hf.1 h)).2
    intro p hp q hq hne hc
    obtain ⟨x, h⟩ := mem_ran.mp hp
    obtain ⟨y, h'⟩ := mem_ran.mp hq
    rw [← hcomp h h' hc] at h'
    exact hne (fn.2 x p q h h')
  exact hasInjectionIn_trans hx (ran_mem hg) aleph1In_mem ⟨g, hg, hi⟩
    (cc (ran g) (ran_mem hg) ha)

assert_standard_axioms bound_by_cc

end TopologyByExample.Forcing.Singular

end
end _Consolidated_007

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularSentence
section _Consolidated_008

/-!
# A closed sentence for the high-splitting family

The formula quantifies over the two coding relations, the set of
branches indexed by ℵ_ω and the level ordinals below ω₁. Tuple families
are sets of functions from a finite ordinal to the branch index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M] {ρ : ℕ → ZFSet.{u}}

/-- Each level admits thresholds only below some natural number. -/
def boundedF (w H C : ℕ) : ZFFormula :=
  ball H (bex (w + 1) (ball (w + 2) ((pairMemF 2 0 (C + 3)).imp (.mem 0 1))))

private theorem bounded_iff {w H C : ℕ} (hw : ρ w = ZFSet.omega)
    (hh : ρ H ∈ M) (hc : ρ C ∈ M) :
    Realize M (boundedF w H C) ρ ↔ BoundedColors (ρ H) (ρ C) := by
  have ht := TransitiveModel.trans (M := M)
  have hω : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [boundedF, BoundedColors, realize_ball_of_transitive ht hh]
  refine forall_congr' fun i ↦ forall_congr' fun _ ↦ ?_
  rw [realize_bex_of_transitive ht (by simpa using hω), envCons_succ, hw]
  refine exists_congr fun m ↦ and_congr_right fun _ ↦ ?_
  rw [realize_ball_of_transitive ht (by simpa using hω), envCons_succ, envCons_succ, hw]
  refine forall_congr' fun n ↦ forall_congr' fun _ ↦ ?_
  rw [realize_imp, realize_pairMemF (by simpa using hc), realize_mem]
  rfl

/-- Distinct branch indices give distinct bit strings. -/
def separatedF (A H R : ℕ) : ZFFormula :=
  ball A (ball (A + 1)
    ((ball (H + 2) ((pairMemF 2 0 (R + 3)).iff (pairMemF 1 0 (R + 3)))).imp (.eq 1 0)))

private theorem separated_iff {A H R : ℕ} (ha : ρ A ∈ M) (hh : ρ H ∈ M) (hr : ρ R ∈ M) :
    Realize M (separatedF A H R) ρ ↔ Separated (ρ A) (ρ H) (ρ R) := by
  have ht := TransitiveModel.trans (M := M)
  rw [separatedF, Separated, realize_ball_of_transitive ht ha]
  refine forall_congr' fun a ↦ forall_congr' fun _ ↦ ?_
  rw [realize_ball_of_transitive ht (by simpa using ha), envCons_succ]
  refine forall_congr' fun b ↦ forall_congr' fun _ ↦ ?_
  rw [realize_imp, realize_eq, realize_ball_of_transitive ht (by simpa using hh),
    envCons_succ, envCons_succ]
  refine imp_congr (forall_congr' fun i ↦ forall_congr' fun _ ↦ ?_) Iff.rfl
  rw [realize_iff, realize_pairMemF (by simpa using hr), realize_pairMemF (by simpa using hr)]
  rfl

/-- The small cover of prefixes at each level. -/
def levelsF (A H R : ℕ) : ZFFormula :=
  ball H (.ex (.and (hasInjectionF 0 (H + 2))
    (ball (A + 2) (bex 1 (ball 3 ((.mem 0 1 : ZFFormula).iff (pairMemF 2 0 (R + 5))))))))

private theorem levels_iff {A H R : ℕ} (ha : ρ A ∈ M) (hh : ρ H ∈ M) (hr : ρ R ∈ M) :
    Realize M (levelsF A H R) ρ ↔ SmallLevels M (ρ A) (ρ H) (ρ R) := by
  have ht := TransitiveModel.trans (M := M)
  rw [levelsF, SmallLevels, realize_ball_of_transitive ht hh]
  refine forall_congr' fun β ↦ forall_congr' fun hβ ↦ ?_
  rw [realize_ex]
  refine exists_congr fun P ↦ and_congr_right fun hp ↦ ?_
  rw [realize_and, realize_hasInjectionF ht hp (by simpa using hh),
    realize_ball_of_transitive ht (by simpa using ha), envCons_succ, envCons_succ]
  refine and_congr_right fun _ ↦ forall_congr' fun a ↦ forall_congr' fun _ ↦ ?_
  rw [realize_bex_of_transitive ht (by simpa using hp)]
  refine exists_congr fun s ↦ and_congr_right fun _ ↦ ?_
  rw [realize_ball_of_transitive ht (ht hh hβ)]
  refine forall_congr' fun i ↦ forall_congr' fun _ ↦ ?_
  rw [realize_iff, realize_mem, realize_pairMemF (by simpa using hr)]
  rfl

/-- Test the first differing coordinate of two branches. -/
def highF (H R C N a b : ℕ) : ZFFormula :=
  ball H ((ball 0 ((pairMemF (a + 2) 0 (R + 2)).iff (pairMemF (b + 2) 0 (R + 2)))).imp
    ((.not ((pairMemF (a + 1) 0 (R + 1)).iff (pairMemF (b + 1) 0 (R + 1))) : ZFFormula).imp
      (pairMemF 0 (N + 1) (C + 1))))

private theorem high_iff {H R C N a b : ℕ} (hh : ρ H ∈ M) (hr : ρ R ∈ M) (hc : ρ C ∈ M) :
    Realize M (highF H R C N a b) ρ ↔ High (ρ H) (ρ R) (ρ C) (ρ N) (ρ a) (ρ b) := by
  have ht := TransitiveModel.trans (M := M)
  rw [highF, High, realize_ball_of_transitive ht hh]
  refine forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
  rw [realize_imp, realize_imp, realize_not, realize_iff,
    realize_pairMemF (by simpa using hr), realize_pairMemF (by simpa using hr),
    realize_pairMemF (by simpa using hc), realize_ball_of_transitive ht (ht hh hi)]
  refine imp_congr (forall_congr' fun j ↦ forall_congr' fun _ ↦ ?_) Iff.rfl
  rw [realize_iff, realize_pairMemF (by simpa using hr), realize_pairMemF (by simpa using hr)]
  rfl

/-- Simultaneous high splits over a finite tuple. -/
def matchF (H R C N n x y : ℕ) : ZFFormula :=
  ball n (.ex (.and (isApplyF (x + 2) 1 0)
    (.ex (.and (isApplyF (y + 3) 2 0) (highF (H + 3) (R + 3) (C + 3) (N + 3) 1 0)))))

theorem match_iff {H R C N n x y : ℕ} (hh : ρ H ∈ M) (hr : ρ R ∈ M)
    (hc : ρ C ∈ M) (hn : ρ n ∈ M) (hx : ρ x ∈ M) (hy : ρ y ∈ M) :
    Realize M (matchF H R C N n x y) ρ ↔
      Match (ρ H) (ρ R) (ρ C) (ρ N) (ρ n) (ρ x) (ρ y) := by
  have ht := TransitiveModel.trans (M := M)
  rw [matchF, Match, realize_ball_of_transitive ht hn]
  refine forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
  rw [realize_ex]
  constructor
  · rintro ⟨a, ha, h⟩
    rw [realize_and, realize_isApplyF (by simpa using hx) ha, realize_ex] at h
    obtain ⟨ha', b, hb, h⟩ := h
    rw [realize_and, realize_isApplyF (by simpa using hy) hb,
      high_iff (by simpa using hh) (by simpa using hr) (by simpa using hc)] at h
    simp only [envCons_zero, envCons_succ] at ha' h
    exact ha' ▸ h.1 ▸ h.2
  · intro h
    refine ⟨_, apply_mem hx (ht hn hi), ?_⟩
    rw [realize_and, realize_isApplyF (by simpa using hx) (apply_mem hx (ht hn hi)), realize_ex]
    refine ⟨rfl, _, apply_mem hy (ht hn hi), ?_⟩
    rw [realize_and, realize_isApplyF (by simpa using hy) (apply_mem hy (ht hn hi)),
      high_iff (by simpa using hh) (by simpa using hr) (by simpa using hc)]
    exact ⟨rfl, h⟩

/-- Any set of finite tuples without a matching pair injects into the level set. -/
def richF (w A H R C : ℕ) : ZFFormula :=
  ball w (ball (w + 1) (.all
    ((ball 0 (isFunc 3 (A + 4) 0)).imp
      ((ball 0 (ball 1 ((matchF (H + 5) (R + 5) (C + 5) 3 4 1 0).imp (.eq 1 0)))).imp
        (hasInjectionF 0 (H + 3))))))

private theorem rich_iff {w A H R C : ℕ} (hw : ρ w = ZFSet.omega) (ha : ρ A ∈ M)
    (hh : ρ H ∈ M) (hr : ρ R ∈ M) (hc : ρ C ∈ M) :
    Realize M (richF w A H R C) ρ ↔ Rich M (ρ A) (ρ H) (ρ R) (ρ C) := by
  have ht := TransitiveModel.trans (M := M)
  have hω : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [richF, Rich, realize_ball_of_transitive ht hω, hw]
  refine forall_congr' fun n ↦ forall_congr' fun hn ↦ ?_
  rw [realize_ball_of_transitive ht (by simpa using hω), envCons_succ, hw]
  refine forall_congr' fun N ↦ forall_congr' fun _ ↦ ?_
  rw [realize_all]
  refine forall_congr' fun S ↦ forall_congr' fun hs ↦ ?_
  rw [realize_imp, realize_imp, realize_hasInjectionF ht hs (by simpa using hh),
    realize_ball_of_transitive ht hs, realize_ball_of_transitive ht hs]
  refine imp_congr ?_ (imp_congr ?_ Iff.rfl)
  · refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
    exact realize_isFunc ht (ht TransitiveModel.omega_mem hn) ha (ht hs hx)
  · refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
    rw [realize_ball_of_transitive ht hs]
    refine forall_congr' fun y ↦ forall_congr' fun hy ↦ ?_
    rw [realize_imp, realize_eq, match_iff (by simpa using hh) (by simpa using hr)
      (by simpa using hc) (ht TransitiveModel.omega_mem hn) (ht hs hx) (ht hs hy)]
    rfl

/-- A sentence asserting existence of a family with small levels and high splits. -/
def familySentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isAlephOmegaF 2 0)
        (.ex (.ex (.and (boundedF 4 3 0) (.and (separatedF 2 3 1)
          (.and (levelsF 2 3 1) (richF 4 2 3 1 0)))))))))))

theorem isSentence_familySentence : familySentence.IsSentence := rfl

theorem satisfies_familySentence_iff : Satisfies M familySentence ↔ ExistsFamilyIn M := by
  have ht := TransitiveModel.trans (M := M)
  have hω : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hh : aleph1In M ∈ M := aleph1In_mem
  have ha : alephOmegaIn M ∈ M := alephOmegaIn_mem
  unfold Satisfies familySentence ExistsFamilyIn
  constructor
  · rintro ⟨w, hw, he, H, hH, heH, A, hA, heA, R, hR, C, hC, h⟩
    rw [realize_isOmega_iff ht hw] at he
    simp only [envCons_zero] at he
    subst w
    rw [realize_isCardSuccF_omega rfl hH] at heH
    simp only [envCons_zero] at heH
    subst H
    rw [realize_isAlephOmegaF rfl hA] at heA
    simp only [envCons_zero] at heA
    subst A
    rw [realize_and, realize_and, realize_and, bounded_iff rfl hh hC,
      separated_iff ha hh hR, levels_iff ha hh hR, rich_iff rfl ha hh hR hC] at h
    exact ⟨R, hR, C, hC, h⟩
  · rintro ⟨R, hR, C, hC, h⟩
    refine ⟨ZFSet.omega, hω, (realize_isOmega_iff ht hω).mpr rfl,
      aleph1In M, hh, (realize_isCardSuccF_omega rfl hh).mpr rfl,
      alephOmegaIn M, ha, (realize_isAlephOmegaF rfl ha).mpr rfl, R, hR, C, hC, ?_⟩
    rw [realize_and, realize_and, realize_and, bounded_iff rfl hh hC,
      separated_iff ha hh hR, levels_iff ha hh hR, rich_iff rfl ha hh hR hC]
    exact h

assert_standard_axioms satisfies_familySentence_iff

end TopologyByExample.Forcing.Singular

end
end _Consolidated_008

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Bound
section _Consolidated_009

/-!
# The canonical bound of a descending chain of conditions

A descending sequence `c : ζ → P` of conditions of `sqPoset M` indexed by a nonzero limit ordinal
`ζ ∈ ω₂^M`, with tops `t η`, has a lower bound provided that

* (H1) the tops have no largest element,
* (H2) at every nonzero limit `η ∈ ζ` the condition `c η` has value `{t η' | η' ∈ η}` at the
  supremum of those tops, and
* (H3) every set `{t η' | η' ∈ η}` is countable in `M`.

The bound is the union of the chain together with the new value `{t η | η ∈ ζ}` at the supremum of
all the tops.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Bound

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of the values of `t` below `η`. -/
def tImg (t η : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun y => ∃ x ∈ η, ZFSet.pair x y ∈ t) (ran t)

theorem mem_tImg {t η y : ZFSet.{u}} : y ∈ tImg t η ↔ ∃ x ∈ η, ZFSet.pair x y ∈ t := by
  unfold tImg
  rw [ZFSet.mem_sep]
  exact ⟨fun h => h.2, fun ⟨x, hx, h⟩ => ⟨mem_ran.mpr ⟨x, h⟩, x, hx, h⟩⟩

theorem tImg_mem {t η : ZFSet.{u}} (htM : t ∈ M) (hηM : η ∈ M) : tImg t η ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ZFSet.pair x (ρ 0) ∈ ρ 2) :=
    PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
  have hD1 := hRaw.toDefinable1 (M := M) [η, t] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact hηM
    · exact htM)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) (ran_mem htM)

/-- A nonzero ordinal that is not a limit is a successor. -/
theorem exists_succ_of_not_limit {η : ZFSet.{u}} (ho : ZFSet.IsOrdinal η) (h0 : η ≠ ∅)
    (hl : ¬ IsLimitOrdinal η) : ∃ η₀, η = zfSucc η₀ := by
  have : ∃ β ∈ η, zfSucc β ∉ η := by
    by_contra hcon
    push Not at hcon
    exact hl ⟨ho, h0, hcon⟩
  obtain ⟨β, hβ, hsβ⟩ := this
  refine ⟨β, ?_⟩
  have hβo : ZFSet.IsOrdinal β := ho.mem hβ
  have hsub : zfSucc β ⊆ η := fun z hz =>
    (mem_zfSucc.mp hz).elim (fun e => e ▸ hβ) fun hz => ho.isTransitive _ hβ hz
  rcases ZFSet.IsOrdinal.mem_trichotomous ho (isOrdinal_zfSucc hβo) with h1 | h1 | h1
  · rcases mem_zfSucc.mp h1 with e | e
    · rw [e] at hβ; exact (ZFSet.mem_irrefl _ hβ).elim
    · exact (ZFSet.mem_asymm e hβ).elim
  · exact h1
  · exact (hsβ h1).elim

theorem ordinal_cases {η : ZFSet.{u}} (ho : ZFSet.IsOrdinal η) :
    η = ∅ ∨ (∃ η₀, η = zfSucc η₀) ∨ IsLimitOrdinal η := by
  by_cases h0 : η = ∅
  · exact Or.inl h0
  by_cases hl : IsLimitOrdinal η
  · exact Or.inr (Or.inr hl)
  exact Or.inr (Or.inl (exists_succ_of_not_limit ho h0 hl))

/-- The data of a descending chain of conditions with the hypotheses (H1)-(H3) of the canonical
bound. -/
structure BoundData (M : Set ZFSet.{u}) [TransitiveModel M] (ζ c t : ZFSet.{u}) : Prop where
  zeta_mem : ζ ∈ aleph2In M
  zeta_limit : IsLimitOrdinal ζ
  c_mem : c ∈ M
  t_mem : t ∈ M
  c_func : ZFSet.IsFunc ζ (sqCondSet M) c
  t_func : ZFSet.IsFunc ζ (aleph2In M) t
  t_eq : ∀ η ∈ ζ, apply t η = sqTop (apply c η)
  desc : ∀ η ∈ ζ, ∀ η' ∈ ζ, η ⊆ η' → apply c η ⊆ apply c η'
  h1 : ∀ η ∈ ζ, ∃ η' ∈ ζ, apply t η ∈ apply t η'
  h2 : ∀ η ∈ ζ, IsLimitOrdinal η →
    ZFSet.sUnion (tImg t η) ∈ dom (apply c η) ∧
      apply (apply c η) (ZFSet.sUnion (tImg t η)) = tImg t η
  h3 : ∀ η ∈ ζ, IsCountableIn M (tImg t η)

namespace BoundData

variable {ζ c t : ZFSet.{u}} (D : BoundData M ζ c t)

include D

theorem ordinal_of_mem {η : ZFSet.{u}} (hη : η ∈ ζ) : ZFSet.IsOrdinal η :=
  D.zeta_limit.1.mem hη

theorem cond {η : ZFSet.{u}} (hη : η ∈ ζ) : IsSqCond M (apply c η) :=
  (mem_sqCondSet_iff.mp (apply_mem_codomain D.c_func hη)).2

theorem t_mem_aleph2 {η : ZFSet.{u}} (hη : η ∈ ζ) : apply t η ∈ aleph2In M :=
  apply_mem_codomain D.t_func hη

theorem t_ordinal {η : ZFSet.{u}} (hη : η ∈ ζ) : ZFSet.IsOrdinal (apply t η) :=
  (isOrdinal_aleph2In (M := M)).mem (D.t_mem_aleph2 hη)

theorem dom_c {η : ZFSet.{u}} (hη : η ∈ ζ) : dom (apply c η) = zfSucc (apply t η) := by
  rw [(D.cond hη).dom_eq, D.t_eq η hη]

theorem t_mono {η η' : ZFSet.{u}} (hη : η ∈ ζ) (hη' : η' ∈ ζ) (h : η ⊆ η') :
    apply t η ⊆ apply t η' := by
  rw [D.t_eq η hη, D.t_eq η' hη']
  exact (D.cond hη).top_subset_of_subset (D.cond hη') (D.desc η hη η' hη' h)

/-- `y ∈ ran t` iff `y` is a value of `t`. -/
theorem mem_ran_t {y : ZFSet.{u}} : y ∈ ran t ↔ ∃ η ∈ ζ, y = apply t η := by
  constructor
  · intro hy
    obtain ⟨η, hη⟩ := mem_ran.mp hy
    have hηζ : η ∈ ζ := by
      have := (ZFSet.pair_mem_prod.mp (D.t_func.1 hη)).1
      exact this
    exact ⟨η, hηζ, (apply_eq_of_mem (isFunction_of_isFunc D.t_func) hη).symm⟩
  · rintro ⟨η, hη, rfl⟩
    exact mem_ran.mpr ⟨η, pair_apply_mem (isFunction_of_isFunc D.t_func)
      (by rw [dom_eq_of_isFunc D.t_func]; exact hη)⟩

theorem mem_tImg_iff {η y : ZFSet.{u}} (hη : η ∈ ζ) :
    y ∈ tImg t η ↔ ∃ η' ∈ η, y = apply t η' := by
  rw [mem_tImg]
  constructor
  · rintro ⟨x, hx, h⟩
    exact ⟨x, hx, (apply_eq_of_mem (isFunction_of_isFunc D.t_func) h).symm⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨x, hx, pair_apply_mem (isFunction_of_isFunc D.t_func)
      (by rw [dom_eq_of_isFunc D.t_func]; exact D.zeta_limit.1.isTransitive _ hη hx)⟩

theorem mem_ran_c {y : ZFSet.{u}} : y ∈ ran c ↔ ∃ η ∈ ζ, y = apply c η := by
  constructor
  · intro hy
    obtain ⟨η, hη⟩ := mem_ran.mp hy
    exact ⟨η, (ZFSet.pair_mem_prod.mp (D.c_func.1 hη)).1,
      (apply_eq_of_mem (isFunction_of_isFunc D.c_func) hη).symm⟩
  · rintro ⟨η, hη, rfl⟩
    exact mem_ran.mpr ⟨η, pair_apply_mem (isFunction_of_isFunc D.c_func)
      (by rw [dom_eq_of_isFunc D.c_func]; exact hη)⟩

theorem mem_sup {x : ZFSet.{u}} : x ∈ ZFSet.sUnion (ran t) ↔ ∃ η ∈ ζ, x ∈ apply t η := by
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hx⟩
    obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hy
    exact ⟨η, hη, hx⟩
  · rintro ⟨η, hη, hx⟩
    exact ⟨_, D.mem_ran_t.mpr ⟨η, hη, rfl⟩, hx⟩

theorem mem_union {z : ZFSet.{u}} : z ∈ ZFSet.sUnion (ran c) ↔ ∃ η ∈ ζ, z ∈ apply c η := by
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hx⟩
    obtain ⟨η, hη, rfl⟩ := D.mem_ran_c.mp hy
    exact ⟨η, hη, hx⟩
  · rintro ⟨η, hη, hx⟩
    exact ⟨_, D.mem_ran_c.mpr ⟨η, hη, rfl⟩, hx⟩

theorem sup_ordinal : ZFSet.IsOrdinal (ZFSet.sUnion (ran t)) :=
  isOrdinal_sUnion fun y hy => by
    obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hy
    exact D.t_ordinal hη

theorem sup_mem_aleph2 : ZFSet.sUnion (ran t) ∈ aleph2In M := by
  have hreg := (isRegularCardinalIn_cardSuccIn (M := M) aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In).1
  obtain ⟨β, hβ, hall⟩ := hreg.2.2 ζ D.zeta_mem t D.t_mem D.t_func
  have hβo : ZFSet.IsOrdinal β := (isOrdinal_aleph2In (M := M)).mem hβ
  have hsub : ZFSet.sUnion (ran t) ⊆ β := by
    intro x hx
    obtain ⟨η, hη, hxη⟩ := D.mem_sup.mp hx
    exact hβo.isTransitive _ (hall η hη) hxη
  have : ZFSet.sUnion (ran t) ∈ zfSucc β := by
    rw [mem_zfSucc]
    rcases ZFSet.IsOrdinal.mem_trichotomous D.sup_ordinal hβo with h | h | h
    · exact Or.inr h
    · exact Or.inl h
    · exact (ZFSet.mem_irrefl _ (hsub h)).elim
  exact (isOrdinal_aleph2In (M := M)).isTransitive _ (zfSucc_mem_aleph2In hβ) this

theorem subset_or_supset {η η' : ZFSet.{u}} (hη : η ∈ ζ) (hη' : η' ∈ ζ) :
    apply c η ⊆ apply c η' ∨ apply c η' ⊆ apply c η := by
  rcases ord_subset_or_subset (D.ordinal_of_mem hη) (D.ordinal_of_mem hη') with h | h
  · exact Or.inl (D.desc η hη η' hη' h)
  · exact Or.inr (D.desc η' hη' η hη h)

theorem top_subset_sup {η : ZFSet.{u}} (hη : η ∈ ζ) : apply t η ⊆ ZFSet.sUnion (ran t) :=
  fun _ hx => D.mem_sup.mpr ⟨η, hη, hx⟩

theorem t_mem_sup {η : ZFSet.{u}} (hη : η ∈ ζ) : apply t η ∈ ZFSet.sUnion (ran t) := by
  obtain ⟨η', hη', h⟩ := D.h1 η hη
  exact D.mem_sup.mpr ⟨η', hη', h⟩

theorem union_isFunction : IsFunction (ZFSet.sUnion (ran c)) := by
  refine ⟨fun z hz => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
  · obtain ⟨η, hη, hz⟩ := D.mem_union.mp hz
    exact (D.cond hη).1.1 z hz
  · obtain ⟨η₁, hη₁, h₁⟩ := D.mem_union.mp h₁
    obtain ⟨η₂, hη₂, h₂⟩ := D.mem_union.mp h₂
    rcases D.subset_or_supset hη₁ hη₂ with h | h
    · exact (D.cond hη₂).1.2 a b₁ b₂ (h h₁) h₂
    · exact (D.cond hη₁).1.2 a b₁ b₂ h₁ (h h₂)

theorem mem_dom_union {a : ZFSet.{u}} :
    a ∈ dom (ZFSet.sUnion (ran c)) ↔ a ∈ ZFSet.sUnion (ran t) := by
  rw [mem_dom]
  constructor
  · rintro ⟨b, hb⟩
    obtain ⟨η, hη, hb⟩ := D.mem_union.mp hb
    have ha : a ∈ dom (apply c η) := mem_dom.mpr ⟨b, hb⟩
    rcases (D.cond hη).mem_dom_iff.mp ha with e | e
    · rw [e, ← D.t_eq η hη]; exact D.t_mem_sup hη
    · rw [← D.t_eq η hη] at e
      exact D.mem_sup.mpr ⟨η, hη, e⟩
  · intro ha
    obtain ⟨η, hη, ha⟩ := D.mem_sup.mp ha
    have hdom : a ∈ dom (apply c η) := by
      rw [D.dom_c hη]; exact mem_zfSucc.mpr (Or.inr ha)
    exact ⟨apply (apply c η) a, D.mem_union.mpr ⟨η, hη, pair_apply_mem (D.cond hη).1 hdom⟩⟩

/-- The candidate lower bound. -/
def boundCond (c t : ZFSet.{u}) : ZFSet.{u} :=
  insert (ZFSet.pair (ZFSet.sUnion (ran t)) (ran t)) (ZFSet.sUnion (ran c))

theorem dom_union_eq : dom (ZFSet.sUnion (ran c)) = ZFSet.sUnion (ran t) :=
  ZFSet.ext fun _ => D.mem_dom_union

theorem sup_notMem_dom : ZFSet.sUnion (ran t) ∉ dom (ZFSet.sUnion (ran c)) := by
  rw [D.dom_union_eq]; exact ZFSet.mem_irrefl _

theorem bound_isFunction : IsFunction (boundCond c t) :=
  isFunction_insert_pair D.union_isFunction D.sup_notMem_dom

theorem dom_bound : dom (boundCond c t) = zfSucc (ZFSet.sUnion (ran t)) := by
  unfold boundCond
  rw [dom_insert_pair, D.dom_union_eq]; rfl

theorem apply_bound_sup : apply (boundCond c t) (ZFSet.sUnion (ran t)) = ran t :=
  apply_insert_pair_self D.union_isFunction D.sup_notMem_dom

theorem cond_subset_bound {η : ZFSet.{u}} (hη : η ∈ ζ) : apply c η ⊆ boundCond c t := fun _ hz =>
  ZFSet.mem_insert_of_mem _ (D.mem_union.mpr ⟨η, hη, hz⟩)

theorem bound_mem : boundCond c t ∈ M := by
  unfold boundCond
  exact TransitiveModel.insert_mem
    (TransitiveModel.pair_mem (TransitiveModel.sUnion_mem (ran_mem D.t_mem)) (ran_mem D.t_mem))
    (TransitiveModel.sUnion_mem (ran_mem D.c_mem))

theorem bound_top : sqTop (boundCond c t) = ZFSet.sUnion (ran t) :=
  sqTop_eq D.sup_ordinal D.dom_bound

/-- The clauses of the bound at the points below the supremum of the tops. -/
theorem bound_clause_lt {β : ZFSet.{u}} (hβ : β ∈ ZFSet.sUnion (ran t)) :
    SqClause M (boundCond c t) β := by
  obtain ⟨η, hη, hβη⟩ := D.mem_sup.mp hβ
  have hdom : β ∈ dom (apply c η) := by
    rw [D.dom_c hη]; exact mem_zfSucc.mpr (Or.inr hβη)
  exact (D.cond hη).sqClause_of_subset D.bound_isFunction (D.cond_subset_bound hη) hdom

theorem zeta_mem_M : ζ ∈ M := TransitiveModel.trans aleph2In_mem D.zeta_mem

theorem t_mem_M {η : ZFSet.{u}} (hη : η ∈ ζ) : apply t η ∈ M :=
  apply_mem D.t_mem (TransitiveModel.trans D.zeta_mem_M hη)

theorem clause_a : ran t ⊆ ZFSet.sUnion (ran t) := fun y hy => by
  obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hy
  exact D.t_mem_sup hη

theorem clause_b : ∀ ξ ∈ ZFSet.sUnion (ran t), ∃ c' ∈ ran t, ξ ⊆ c' := fun ξ hξ => by
  obtain ⟨η, hη, hξη⟩ := D.mem_sup.mp hξ
  exact ⟨apply t η, D.mem_ran_t.mpr ⟨η, hη, rfl⟩, (D.t_ordinal hη).subset_of_mem hξη⟩

/-- Earlier tops: a top below `t η` is the top of an earlier index. -/
theorem index_mem_of_mem {η η' : ZFSet.{u}} (hη : η ∈ ζ) (hη' : η' ∈ ζ)
    (h : apply t η' ∈ apply t η) : η' ∈ η := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (D.ordinal_of_mem hη') (D.ordinal_of_mem hη) with
    h1 | h1 | h1
  · exact h1
  · subst h1; exact (ZFSet.mem_irrefl _ h).elim
  · have := D.t_mono hη hη' ((D.ordinal_of_mem hη').subset_of_mem h1)
    exact (ZFSet.mem_irrefl _ (this h)).elim

theorem clause_c : ∀ y ∈ ran t, IsCountableIn M (ran t ∩ y) := fun y hy => by
  obtain ⟨η, hη, rfl⟩ := D.mem_ran_t.mp hy
  have hηM : η ∈ M := TransitiveModel.trans D.zeta_mem_M hη
  refine isCountableIn_of_subset (TransitiveModel.inter_mem (ran_mem D.t_mem) (D.t_mem_M hη))
    (tImg_mem D.t_mem hηM) (fun z hz => ?_) (D.h3 η hη)
  obtain ⟨hz1, hz2⟩ := ZFSet.mem_inter.mp hz
  obtain ⟨η', hη', rfl⟩ := D.mem_ran_t.mp hz1
  exact (D.mem_tImg_iff hη).mpr ⟨η', D.index_mem_of_mem hη hη' hz2, rfl⟩

theorem clause_d {μ : ZFSet.{u}} (hμ : μ ∈ ZFSet.sUnion (ran t)) (hacc : IsAccIn (ran t) μ) :
    apply (boundCond c t) μ = ran t ∩ μ := by
  obtain ⟨η₀, hη₀, hμη₀⟩ := D.mem_sup.mp hμ
  have hμo : ZFSet.IsOrdinal μ := (D.t_ordinal hη₀).mem hμη₀
  obtain ⟨ηs, ⟨hηsζ, hsub⟩, hmin⟩ := ZFSet.mem_wf.has_min
    {η | η ∈ ζ ∧ μ ⊆ apply t η} ⟨η₀, hη₀, (D.t_ordinal hη₀).subset_of_mem hμη₀⟩
  have hηso : ZFSet.IsOrdinal ηs := D.ordinal_of_mem hηsζ
  have hinter : ran t ∩ μ = tImg t ηs := by
    ext y
    rw [ZFSet.mem_inter, D.mem_tImg_iff hηsζ, D.mem_ran_t]
    constructor
    · rintro ⟨⟨η, hη, rfl⟩, hy⟩
      refine ⟨η, ?_, rfl⟩
      rcases ZFSet.IsOrdinal.mem_trichotomous (D.ordinal_of_mem hη) hηso with h | rfl | h
      · exact h
      · exact (ZFSet.mem_irrefl _ (hsub hy)).elim
      · exact (ZFSet.mem_irrefl _ (D.t_mono hηsζ hη ((D.ordinal_of_mem hη).subset_of_mem h)
          (hsub hy))).elim
    · rintro ⟨η', hη', rfl⟩
      have hη'ζ : η' ∈ ζ := D.zeta_limit.1.isTransitive _ hηsζ hη'
      refine ⟨⟨η', hη'ζ, rfl⟩, ?_⟩
      have hns : ¬ μ ⊆ apply t η' := fun hs => hmin η' ⟨hη'ζ, hs⟩ hη'
      rcases ZFSet.IsOrdinal.mem_trichotomous (D.t_ordinal hη'ζ) hμo with h | h | h
      · exact h
      · exact (hns (h ▸ fun _ h => h)).elim
      · exact (hns ((D.t_ordinal hη'ζ).subset_of_mem h)).elim
  rcases ordinal_cases hηso with h0 | ⟨η₀', h1⟩ | hl
  · have hT : ran t ∩ μ = ∅ := by
      rw [hinter, h0]
      ext z
      rw [mem_tImg]
      simp
    have hμ0 : μ = ∅ := by
      rw [ZFSet.eq_empty]
      intro ν hν
      obtain ⟨c', hc', _, hcμ⟩ := hacc ν hν
      have : c' ∈ ran t ∩ μ := ZFSet.mem_inter.mpr ⟨hc', hcμ⟩
      rw [hT] at this
      exact ZFSet.notMem_empty _ this
    rw [hT, hμ0]
    rw [apply_eq_of_subset (D.cond hηsζ).1 D.bound_isFunction (D.cond_subset_bound hηsζ)
      (D.cond hηsζ).empty_mem_dom, (D.cond hηsζ).apply_empty]
  · exfalso
    have hmem0 : η₀' ∈ ηs := by rw [h1]; exact mem_zfSucc_self _
    have hη₀'ζ : η₀' ∈ ζ := D.zeta_limit.1.isTransitive _ hηsζ hmem0
    have hmemT : apply t η₀' ∈ ran t ∩ μ := by
      rw [hinter, D.mem_tImg_iff hηsζ]
      exact ⟨η₀', hmem0, rfl⟩
    obtain ⟨c', hc', hνc, hcμ⟩ := hacc _ (ZFSet.mem_inter.mp hmemT).2
    have hc'T : c' ∈ tImg t ηs := by
      rw [← hinter]; exact ZFSet.mem_inter.mpr ⟨hc', hcμ⟩
    obtain ⟨η, hη, rfl⟩ := (D.mem_tImg_iff hηsζ).mp hc'T
    have hη' : η ∈ zfSucc η₀' := h1 ▸ hη
    have hηζ : η ∈ ζ := D.zeta_limit.1.isTransitive _ hηsζ hη
    have hsubη : η ⊆ η₀' := by
      rcases mem_zfSucc.mp hη' with rfl | h
      · exact fun _ h => h
      · exact (D.ordinal_of_mem hη₀'ζ).subset_of_mem h
    exact ZFSet.mem_irrefl _ (D.t_mono hηζ hη₀'ζ hsubη hνc)
  · have hμeq : μ = ZFSet.sUnion (tImg t ηs) := by
      ext ν
      rw [ZFSet.mem_sUnion]
      constructor
      · intro hν
        obtain ⟨c', hc', hνc, hcμ⟩ := hacc ν hν
        refine ⟨c', ?_, hνc⟩
        rw [← hinter]; exact ZFSet.mem_inter.mpr ⟨hc', hcμ⟩
      · rintro ⟨c', hc', hνc⟩
        have : c' ∈ ran t ∩ μ := by rw [hinter]; exact hc'
        exact hμo.isTransitive _ (ZFSet.mem_inter.mp this).2 hνc
    obtain ⟨hmd, hma⟩ := D.h2 ηs hηsζ hl
    rw [← hμeq] at hmd hma
    rw [apply_eq_of_subset (D.cond hηsζ).1 D.bound_isFunction (D.cond_subset_bound hηsζ) hmd,
      hma, hinter]

theorem bound_isSqCond : IsSqCond M (boundCond c t) := by
  refine ⟨D.bound_isFunction, ⟨_, D.sup_mem_aleph2, D.dom_bound⟩, fun β hβ => ?_⟩
  rw [D.dom_bound, mem_zfSucc] at hβ
  rcases hβ with rfl | hβ
  · rw [SqClause, D.apply_bound_sup]
    exact ⟨D.clause_a, D.clause_b, D.clause_c, fun μ hμ hacc => D.clause_d hμ hacc⟩
  · exact D.bound_clause_lt hβ

/-- **Canonical bound.** The conditions of a chain satisfying (H1)-(H3) have a common extension,
whose top is the supremum of the tops. -/
theorem exists_bound :
    ∃ q ∈ sqCondSet M, (∀ η ∈ ζ, apply c η ⊆ q) ∧ sqTop q = ZFSet.sUnion (ran t) :=
  ⟨boundCond c t, mem_sqCondSet_iff.mpr ⟨D.bound_mem, D.bound_isSqCond⟩,
    fun _ hη => D.cond_subset_bound hη, D.bound_top⟩

end BoundData

end Bound

end TopologyByExample.Forcing

end
end _Consolidated_009
