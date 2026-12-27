/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.HigherSouslin.ApproximateNames
public import TopologyByExample.Forcing.HigherSouslin.CofinalChains
public import TopologyByExample.Forcing.HigherSouslin.DenseChains
public import TopologyByExample.Forcing.HigherSouslin.Iterate
public import TopologyByExample.Forcing.LeftSeparated.Amalgamation
public import TopologyByExample.Forcing.LeftSeparated.Blocks
public import TopologyByExample.Forcing.LeftSeparated.Cellularity
public import TopologyByExample.Forcing.LeftSeparated.ChainCondition
public import TopologyByExample.Forcing.LeftSeparated.Closed
public import TopologyByExample.Forcing.LeftSeparated.CodeDefinable
public import TopologyByExample.Forcing.LeftSeparated.Codes
public import TopologyByExample.Forcing.LeftSeparated.FreshPoints
public import TopologyByExample.Forcing.LeftSeparated.GenericBase
public import TopologyByExample.Forcing.LeftSeparated.Isomorphism
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Lindelof
public import TopologyByExample.Forcing.LeftSeparated.Model
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.LeftSeparated.Principles
public import TopologyByExample.Forcing.LeftSeparated.Reflection
public import TopologyByExample.Forcing.LeftSeparated.Sentences
public import TopologyByExample.Forcing.Preservation.GCHAleph2CC

/-!
# Preservation of the two first-countable witnesses under higher Souslin forcing

Over a model of GCH the forcing which adds a higher Souslin tree preserves the two principles about
small neighbourhood bases on `ω₂`.

A long disjoint family or a basic cover without a small subcover gives a function on `ω₂`. A
condition forcing the obstruction allows us to reflect it to the ground model, since every pair of
indices and every small subcover is bounded in `ω₂`.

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

/-- Over a model of GCH, both principles about first-countable bases on `ω₂` survive the forcing
that adds the higher Souslin tree. We use the original bases on the unchanged ordinal `ω₂`. -/
theorem higherSouslinPoset_preserves_leftSepBase
    (hD₁ : ExistsSmallLindelofBaseIn M.carrier) (hD₂ : ExistsClosedDiscreteBaseIn M.carrier) :
    ExistsSmallLindelofBaseIn (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier ∧
    ExistsClosedDiscreteBaseIn (M.extend (higherSouslinPoset M.carrier hκM hκReg.1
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

assert_standard_axioms higherSouslinPoset_preserves_leftSepBase

end TopologyByExample.Forcing
