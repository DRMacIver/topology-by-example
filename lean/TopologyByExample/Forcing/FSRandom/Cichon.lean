/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Real
public import TopologyByExample.Forcing.Examples.ModelProfiles
public import TopologyByExample.Forcing.Examples.CichonCohen
import all TopologyByExample.Forcing.Examples.CichonCohen
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.FSRandom.TreeSpec

/-!
# Cardinal Invariants and Cichoń's Diagram in FS-Iterated Random Forcing

This module proves the cardinal-arithmetic and Cichoń's-diagram invariants of the length-`ω₂`
finite-support iteration of single-real random forcing over a countable transitive model
`M ⊨ GCH` (Model A):

* `fsIter_aleph1_subset_stage`: every size-`≤ ℵ₁` family in `M[G]` of subsets of a ground-model
  set of size `≤ ℵ₁` is already absorbed into `M[G_α]` for some `α ∈ ω₂^M`.
* `fsRandom_cardinals`: `𝔠 = 2^{ℵ₁} = ℵ₂`, `¬ CH`, and `¬ (ℵ_ω ≤ 2^𝔠)`.
* `fsRandom_not_meagreUniformityEqAleph1In` and `fsRandom_not_existsLuzinSetIn`:
  `non(ℳ) > ℵ₁` (and hence no Luzin set), because every `X ⊆ 2^ω` of size `≤ ℵ₁` lies in
  `M[G_α]` and is covered by the countable Rothberger-XOR nowhere-dense family centered at the
  fresh stage-`α` random real `r_α`.
* `fsRandom_not_meagreCoveringEqAleph1In`, `fsRandom_not_dominatingNumberEqAleph1In`, and
  `fsRandom_not_existsSierpinskiSetIn`: `cov(ℳ) > ℵ₁` (and hence `𝔡 > ℵ₁` and no Sierpiński
  set), because for any family `ℱ ⊆ M[G_α]` of nowhere-dense trees, the `ω`-sequence of 0-th bits
  `c(n) := r_{α + n}(0)` of the next `ω` random reals is Cohen-generic over `M[G_α]`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

section FSRandomCichon

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Section 1: Stage-Bounding for `≤ ℵ₁`-Sized Families -/

/-- Helper: given a nice antichain map `Φ : Dom → antichainsIn M P₂` where `Dom ↪ ω₁^M`, the union
of supports of all conditions appearing in `ran Φ` is bounded below `ω₂^M`. -/
private theorem fsIter_nice_map_support_bound (M : CTM.{u}) {book Dom Φ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hDomM : Dom ∈ M.carrier) (hDomInj : HasInjectionIn M.carrier Dom (aleph1In M.carrier))
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M.carrier Dom
      (antichainsIn M.carrier (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)))) :
    ∃ α ∈ aleph2In M.carrier, ∀ x ∈ Dom, ∀ p ∈ apply Φ x, p ∈ fsDomain M.carrier α := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hAntM : antichainsIn M.carrier P₂ ∈ M.carrier := antichainsIn_mem P₂
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM hAntM).mp hΦFuns
  let FamA := ran Φ
  have hFamAM : FamA ∈ M.carrier := ran_mem hΦM
  have hFamAInj : HasInjectionIn M.carrier FamA (aleph1In M.carrier) := by
    have hSurj : HasSurjectionIn M.carrier Dom FamA :=
      ⟨Φ, hΦM, ⟨fun pr hpr => let ⟨x, hx, A, _, hE⟩ := ZFSet.mem_prod.mp (hΦFunc.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hE ▸ hpr⟩⟩, hΦFunc.2⟩,
       fun A hA => let ⟨x, hxA⟩ := mem_ran.mp hA
          ⟨x, (ZFSet.pair_mem_prod.mp (hΦFunc.1 hxA)).1, hxA⟩⟩
    exact hasInjectionIn_trans hFamAM hDomM h1M
      (hasInjectionIn_of_hasSurjectionIn hFamAM hDomM hSurj) hDomInj
  let U := ZFSet.sUnion FamA
  have hUM : U ∈ M.carrier := TransitiveModel.sUnion_mem hFamAM
  have hUInj : HasInjectionIn M.carrier U (aleph1In M.carrier) := by
    refine hasInjectionIn_sUnion_of_aleph1 hFamAM hFamAInj fun A hAFam => ?_
    obtain ⟨x, hxA⟩ := mem_ran.mp hAFam
    have hAAnt : A ∈ antichainsIn M.carrier P₂ := (ZFSet.pair_mem_prod.mp (hΦFunc.1 hxA)).2
    obtain ⟨hAM, hAA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P₂)).mp hAAnt
    exact hasInjectionIn_trans hAM TransitiveModel.omega_mem h1M (hCCC₂ A hAM hAA)
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In)
  have hUSub : U ⊆ P₂.P := fun p hpU => by
    obtain ⟨A, hAFam, hpA⟩ := ZFSet.mem_sUnion.mp hpU
    obtain ⟨x, hxA⟩ := mem_ran.mp hAFam
    have hAAnt : A ∈ antichainsIn M.carrier P₂ := (ZFSet.pair_mem_prod.mp (hΦFunc.1 hxA)).2
    exact ((mem_antichainsIn (M := M.carrier) (poset := P₂)).mp hAAnt).2.1 hpA
  let Pow2 := TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)
  have hPow2M : Pow2 ∈ M.carrier := TransitiveModel.powersetIn_mem h2M
  let FamD := ZFSet.sep (fun d => ∃ p ∈ U, d = dom p) Pow2
  have hDomEqDef : DefinablePred M.carrier (fun ρ =>
      (∀ x ∈ ρ 0, x ∈ dom (ρ 1)) ∧ (∀ z ∈ ρ 1, ∃ x ∈ ρ 0, ∃ y ∈ aleph1In M.carrier,
        z = ZFSet.pair x y)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ x ∈ ρ 0, x ∈ dom (ρ 1)) ∧
        (∀ z ∈ ρ 1, ∃ x ∈ ρ 0, ∃ y ∈ ρ 2, z = ZFSet.pair x y)) :=
      (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
        (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2))))
    obtain ⟨φ, _, hReal⟩ := hRaw.exists_formula
    let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | _ => 1
    refine ⟨φ.reindex mp, fun _ => aleph1In M.carrier, fun _ => h1M, fun ρ hρ => ?_⟩
    rw [realize_reindex]
    refine Iff.trans ?_ (hReal M.carrier TransitiveModel.trans _
      (fun i => interleave_mem hρ (fun _ => h1M) (mp i))).symm
    have h0 : interleave ρ (fun _ => aleph1In M.carrier) (mp 0) = ρ 0 := interleave_even ρ _ 0
    have h1 : interleave ρ (fun _ => aleph1In M.carrier) (mp 1) = ρ 1 := interleave_even ρ _ 1
    have h2 : interleave ρ (fun _ => aleph1In M.carrier) (mp 2) = aleph1In M.carrier :=
      interleave_odd ρ _ 0
    dsimp only [Function.comp_apply]; rw [h0, h1, h2]
  have hDomEqIff : ∀ d, ∀ p ∈ U, d = dom p ↔
      (∀ x ∈ d, x ∈ dom p) ∧ (∀ z ∈ p, ∃ x ∈ d, ∃ y ∈ aleph1In M.carrier, z = ZFSet.pair x y) := by
    intro d p hpU
    have hpSub := ((mem_fsDomain h2M).mp (hUSub hpU)).2.1
    constructor
    · rintro rfl
      refine ⟨fun _ hx => hx, fun z hz => ?_⟩
      obtain ⟨x, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
      exact ⟨x, mem_dom.mpr ⟨y, hz⟩, y, hy, rfl⟩
    · rintro ⟨h1, h2⟩
      ext x; constructor
      · exact h1 x
      · intro hx; obtain ⟨y, hxy⟩ := mem_dom.mp hx
        obtain ⟨x', hx'd, y', _, hp⟩ := h2 _ hxy
        exact (ZFSet.pair_inj.mp hp).1 ▸ hx'd
  have hFamDM : FamD ∈ M.carrier := by
    have hEx := ((DefinablePred.mem_const hUM 0).and
      (hDomEqDef.reindex (fun | 0 => 1 | _ => 0))).ex
    refine TransitiveModel.sep_mem_of_definable (hEx.of_iff fun _ _ => ?_) hPow2M
    simp only [envCons_zero]
    exact exists_congr fun p =>
      ⟨fun ⟨_, hpU, hC⟩ => ⟨hpU, (hDomEqIff _ p hpU).mpr hC⟩,
       fun ⟨hpU, hEq⟩ => ⟨TransitiveModel.trans hUM hpU, hpU, (hDomEqIff _ p hpU).mp hEq⟩⟩
  have hFamDInj : HasInjectionIn M.carrier FamD (aleph1In M.carrier) := by
    let g := ZFSet.sep (fun pr => ∃ p ∈ U, ∃ d ∈ FamD, pr = ZFSet.pair p d ∧ d = dom p)
      (ZFSet.prod U FamD)
    have hgM : g ∈ M.carrier := by
      have hExD := ((DefinablePred.mem_const hFamDM 0).and
        ((b3_pureDelta0_toDefinablePred (PureDelta0.isPair 1 0 2)).and
          (hDomEqDef.reindex (fun | 0 => 0 | _ => 1)))).ex
      have hExP := ((DefinablePred.mem_const hUM 0).and hExD).ex
      refine TransitiveModel.sep_mem_of_definable (hExP.of_iff fun _ _ => ?_)
        (TransitiveModel.prod_mem hUM hFamDM)
      simp only [envCons_zero]
      exact exists_congr fun p => ⟨fun ⟨_, hpU, d, _, hd, hpr, hC⟩ =>
          ⟨hpU, d, hd, hpr, (hDomEqIff d p hpU).mpr hC⟩,
        fun ⟨hpU, d, hd, hpr, hEq⟩ => ⟨TransitiveModel.trans hUM hpU, hpU, d,
          TransitiveModel.trans hFamDM hd, hd, hpr, (hDomEqIff d p hpU).mp hEq⟩⟩
    have hgSurj : HasSurjectionIn M.carrier U FamD := by
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun p hpU => ?_⟩, fun d hdF => ?_⟩
      · have hdpM : dom p ∈ M.carrier := dom_mem (TransitiveModel.trans hUM hpU)
        have hdpSub : dom p ⊆ aleph2In M.carrier :=
          ((mem_fsDomain_iff_dom_subset h2M h2M (fun _ h => h)).mp (hUSub hpU)).2
        have hdpFam : dom p ∈ FamD := ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn h2M).mpr ⟨hdpM, hdpSub⟩, p, hpU, rfl⟩
        refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpU, hdpFam⟩,
            p, hpU, _, hdpFam, rfl, rfl⟩, fun d' hd' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hd'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
      · obtain ⟨_, p, hpU, rfl⟩ := ZFSet.mem_sep.mp hdF
        exact ⟨p, hpU, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpU, hdF⟩,
          p, hpU, _, hdF, rfl, rfl⟩⟩
    exact hasInjectionIn_trans hFamDM hUM h1M
      (hasInjectionIn_of_hasSurjectionIn hFamDM hUM hgSurj) hUInj
  let S := ZFSet.sUnion FamD
  have hSM : S ∈ M.carrier := TransitiveModel.sUnion_mem hFamDM
  have hSSub : S ⊆ aleph2In M.carrier := fun γ hγ => by
    obtain ⟨d, hdFam, hγd⟩ := ZFSet.mem_sUnion.mp hγ
    exact ((TransitiveModel.mem_powersetIn h2M).mp (ZFSet.mem_sep.mp hdFam).1).2 hγd
  have hSInj : HasInjectionIn M.carrier S (aleph1In M.carrier) := by
    refine hasInjectionIn_sUnion_of_aleph1 hFamDM hFamDInj fun d hdFam => ?_
    obtain ⟨_, p, hpU, rfl⟩ := ZFSet.mem_sep.mp hdFam
    have hdpM := dom_mem (TransitiveModel.trans hUM hpU)
    have hdpFin := ((mem_fsDomain h2M).mp (hUSub hpU)).2.2.2
    exact hasInjectionIn_trans hdpM TransitiveModel.omega_mem h1M
      (isCountableIn_of_isFiniteIn hdpM hdpFin)
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In)
  obtain ⟨α, hα2, hSα⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hSM hSSub hSInj
  have hαM := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  refine ⟨α, hα2, fun x hxDom p hp => ?_⟩
  have hAIn : apply Φ x ∈ FamA := mem_ran.mpr
    ⟨x, pair_apply_mem (isFunction_of_isFunc hΦFunc) ((dom_eq_of_isFunc hΦFunc).symm ▸ hxDom)⟩
  have hpU : p ∈ U := ZFSet.mem_sUnion.mpr ⟨apply Φ x, hAIn, hp⟩
  refine (mem_fsDomain_iff_dom_subset hαM h2M hαSub).mpr ⟨hUSub hpU, fun γ hγ => ?_⟩
  have hdpM := dom_mem (TransitiveModel.trans hUM hpU)
  have hdpSub := ((mem_fsDomain_iff_dom_subset h2M h2M (fun _ h => h)).mp (hUSub hpU)).2
  have hdpFam : dom p ∈ FamD := ZFSet.mem_sep.mpr
    ⟨(TransitiveModel.mem_powersetIn h2M).mpr ⟨hdpM, hdpSub⟩, p, hpU, rfl⟩
  exact hSα (ZFSet.mem_sUnion.mpr ⟨dom p, hdpFam, hγ⟩)

/-- **Stage-bounding lemma (`fsIter_aleph1_subset_stage`):** every size-`≤ ℵ₁` family `A` in `M[G]`
consisting of subsets of a ground-model set `B ∈ M` of size `≤ ℵ₁` is already contained in
`M[G_α]` for some `α ∈ ω₂^M`. -/
theorem fsIter_aleph1_subset_stage (M : CTM.{u}) {book B A : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hBM : B ∈ M.carrier) (hBInj : HasInjectionIn M.carrier B (aleph1In M.carrier))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hAMG : A ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier)
    (hASub : A ⊆ TransitiveModel.powersetIn
      (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier B)
    (hAInj : HasInjectionIn
      (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier A
      (aleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier)) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    ∃ α, ∃ hα : α ∈ aleph2In M.carrier, ∀ X ∈ A,
      X ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα))
        (fsIter_generic_restrict hBookM hBookFunc hω2Ins (ZFSet.mem_insert_of_mem _ hα)
          (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα hγ) hG)).carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hSubMG : M.carrier ⊆ MG := subset_genericExtension P₂ hG.toIsFilter.one_mem
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M P₂ hCCC₂ hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hBMG : B ∈ MG := hSubMG hBM
  dsimp only
  by_cases hAEmp : A = ∅
  · refine ⟨∅, omega_subset_alephNatIn 2 ZFSet.omega_zero, fun X hX => ?_⟩
    rw [hAEmp] at hX; exact (ZFSet.notMem_empty _ hX).elim
  have hExA : ∃ X₀, X₀ ∈ A := by
    by_contra hNone; push Not at hNone
    exact hAEmp (ZFSet.ext fun x => ⟨fun hx => (hNone x hx).elim,
      fun hx => (ZFSet.notMem_empty _ hx).elim⟩)
  obtain ⟨X₀, hX₀A⟩ := hExA
  have hAMG' : A ∈ MG := hAMG
  have hAInj1 : HasInjectionIn MG A (aleph1In M.carrier) := h1Eq ▸ hAInj
  obtain ⟨f, hfMG, hfFunc, hfSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn (M := MG) hAMG' (hSubMG h1M) hX₀A hAInj1
  let Dom := ZFSet.prod (aleph1In M.carrier) B
  have hDomM : Dom ∈ M.carrier := TransitiveModel.prod_mem h1M hBM
  let R := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M.carrier, ∃ b ∈ B,
      pr = ZFSet.pair ξ b ∧ ∃ X ∈ A, ZFSet.pair ξ X ∈ f ∧ b ∈ X) Dom
  have hRMG : R ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair ξ b ∧
          ∃ X ∈ ρ 3, ZFSet.pair ξ X ∈ ρ 4 ∧ b ∈ X) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))
    have hD1 := hRaw.toDefinable1 (M := MG) [aleph1In M.carrier, B, A, f]
      (by simp [hSubMG h1M, hBMG, hAMG', hfMG])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubMG hDomM)
  obtain ⟨τ, hτM, hτName, hREq⟩ := hRMG
  obtain ⟨Φ, hΦFuns, _, hΦIff⟩ := ccc_nice_antichain_map M P₂ hDomM hτM hτName
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem P₂)).mp hΦFuns
  have hDomInj : HasInjectionIn M.carrier Dom (aleph1In M.carrier) := by
    obtain ⟨fB, hfBM, hfBInj⟩ := hBInj
    let g := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M.carrier, ∃ b ∈ B, ∃ η ∈ aleph1In M.carrier,
        ZFSet.pair b η ∈ fB ∧ pr = ZFSet.pair (ZFSet.pair ξ b) (ZFSet.pair ξ η))
      (ZFSet.prod Dom (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)))
    have hgM : g ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ b ∈ ρ 2, ∃ η ∈ ρ 1, ZFSet.pair b η ∈ ρ 3 ∧
            ∃ ab ∈ ρ 4, ab = ZFSet.pair ξ b ∧ ∃ cd ∈ ρ 5, cd = ZFSet.pair ξ η ∧
              ρ 0 = ZFSet.pair ab cd) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 6).and
          (PureDelta0.bex 7 ((PureDelta0.isPair 3 2 0).and
            (PureDelta0.bex 9 ((PureDelta0.isPair 4 2 0).and (PureDelta0.isPair 1 0 5))))))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [aleph1In M.carrier, B, fB, Dom, ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)]
        (by simp [h1M, hBM, hfBM, hDomM, TransitiveModel.prod_mem h1M h1M])
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
        (TransitiveModel.prod_mem hDomM (TransitiveModel.prod_mem h1M h1M))
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ => and_congr_right fun hξ =>
        exists_congr fun b => and_congr_right fun hb =>
        exists_congr fun η => and_congr_right fun hη => and_congr_right fun _ => ?_
      exact ⟨fun ⟨_, _, rfl, _, _, rfl, hp⟩ => hp, fun hp =>
        ⟨_, ZFSet.pair_mem_prod.mpr ⟨hξ, hb⟩, rfl, _, ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, rfl, hp⟩⟩
    have hProd1 : HasInjectionIn M.carrier Dom
        (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) := by
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
      · obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
        obtain ⟨η, hbη, hUniq⟩ := hfBInj.1.2 b hb
        have hη1 : η ∈ aleph1In M.carrier := (ZFSet.pair_mem_prod.mp (hfBInj.1.1 hbη)).2
        refine ⟨ZFSet.pair ξ η, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hx, ZFSet.pair_mem_prod.mpr ⟨hξ, hη1⟩⟩, ξ, hξ, b, hb, η, hη1, hbη, rfl⟩,
          fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, η', _, hbη', hp⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [hUniq η' hbη']
      · obtain ⟨_, ξ₁, _, b₁, hb₁, η₁, hη₁, h1f, hp1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, ξ₂, _, b₂, hb₂, η₂, _, h2f, hp2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨rfl, hEqY⟩ := ZFSet.pair_inj.mp hp2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqY
        rw [hfBInj.2 b₁ hb₁ b₂ hb₂ η₁ hη₁ h1f h2f]
    exact hasInjectionIn_trans hDomM (TransitiveModel.prod_mem h1M h1M) h1M hProd1
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  obtain ⟨α, hα2, hSupp⟩ := fsIter_nice_map_support_bound M hBookM hBookFunc hDomM hDomInj hΦFuns
  refine ⟨α, hα2, fun X hXA => ?_⟩
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
    (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
  let MGα := (M.extend Pα hGα).carrier
  have : TransitiveModel MGα := (M.extend Pα hGα).model
  have hSubMGα : M.carrier ⊆ MGα := subset_genericExtension Pα hGα.toIsFilter.one_mem
  have hGαSet : genericSet Pα Gα ∈ MGα := genericSet_mem_genericExtension Pα hGα.toIsFilter
  obtain ⟨ξ, hξ1, hfξ⟩ := hfSurj X hXA
  have hXSubB : X ⊆ B := ((TransitiveModel.mem_powersetIn hBMG).mp (hASub hXA)).2
  have hXEq : X = ZFSet.sep (fun b => ∃ pr ∈ Dom, pr = ZFSet.pair ξ b ∧
      ∃ A' ∈ antichainsIn M.carrier P₂, ZFSet.pair pr A' ∈ Φ ∧
      ∃ p ∈ A', p ∈ genericSet Pα Gα) B := by
    ext b; rw [ZFSet.mem_sep]; constructor
    · intro hbX
      have hbB : b ∈ B := hXSubB hbX
      have hprDom : ZFSet.pair ξ b ∈ Dom := ZFSet.pair_mem_prod.mpr ⟨hξ1, hbB⟩
      have hprR : ZFSet.pair ξ b ∈ R := ZFSet.mem_sep.mpr
        ⟨hprDom, ξ, hξ1, b, hbB, rfl, X, hXA, hfξ, hbX⟩
      obtain ⟨p, hpΦ, hpG⟩ := (hΦIff _ hprDom G hG).mp (hREq ▸ hprR)
      have hpPα : p ∈ fsDomain M.carrier α := hSupp _ hprDom p hpΦ
      have hApp := pair_apply_mem (isFunction_of_isFunc hΦFunc)
        ((dom_eq_of_isFunc hΦFunc).symm ▸ hprDom)
      exact ⟨hbB, _, hprDom, rfl, apply Φ (ZFSet.pair ξ b), apply_mem_codomain hΦFunc hprDom,
        hApp, p, hpΦ, (mem_genericSet hGα.toIsFilter.subset).mpr ⟨hpG, hpPα⟩⟩
    · rintro ⟨hbB, _, hprDom, rfl, A', _, hprA', p, hpA', hpGα⟩
      have hApp := pair_apply_mem (isFunction_of_isFunc hΦFunc)
        ((dom_eq_of_isFunc hΦFunc).symm ▸ hprDom)
      have hAEq : A' = apply Φ (ZFSet.pair ξ b) := (isFunction_of_isFunc hΦFunc).2 _ _ _ hprA' hApp
      have hpG : p ∈ G := ((mem_genericSet hGα.toIsFilter.subset).mp hpGα).1
      have hprR : ZFSet.pair ξ b ∈ R := hREq.symm ▸ (hΦIff _ hprDom G hG).mpr ⟨p, hAEq ▸ hpA', hpG⟩
      obtain ⟨_, _, _, _, _, hp, X', _, hfξ', hbX'⟩ := ZFSet.mem_sep.mp hprR
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ((isFunction_of_isFunc hfFunc).2 _ _ _ hfξ' hfξ) ▸ hbX'
  rw [hXEq]
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ pr ∈ ρ 1, pr = ZFSet.pair (ρ 2) (ρ 0) ∧
        ∃ A' ∈ ρ 3, ZFSet.pair pr A' ∈ ρ 4 ∧ ∃ p ∈ A', p ∈ ρ 5) :=
    PureDelta0.bex 1 ((PureDelta0.isPair 3 1 0).and
      (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 6).and
        (PureDelta0.bex 0 (PureDelta0.mem 0 8)))))
  have hD1 := hRaw.toDefinable1 (M := MGα)
    [Dom, ξ, antichainsIn M.carrier P₂, Φ, genericSet Pα Gα] (by
      simp [hSubMGα hDomM, hSubMGα (TransitiveModel.trans h1M hξ1),
        hSubMGα (antichainsIn_mem P₂), hSubMGα hΦM, hGαSet])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]) (hSubMGα hBM)

/-! ## Section 2: Cardinal Arithmetic (`𝔠 = 2^{ℵ₁} = ℵ₂`, `¬ CH`) -/

/-- **Cardinal arithmetic in FS-iterated random forcing over `M ⊨ GCH`:**
`𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠 = ℵ₂`, `¬ CH`, and `¬ (ℵ_ω ≤ 2^𝔠)`. -/
theorem fsRandom_cardinals (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {book eBook bitIdx : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let MG := (M.extend (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier
    ContinuumEqAleph2In MG ∧ PowerAleph1EqContinuumIn MG ∧
      ¬ CHIn MG ∧ ¬ PowerContinuumGeAlephOmegaIn MG := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have h2Eq : aleph2In MG = aleph2In M.carrier := ccc_aleph2In_eq M P₂ hCCC₂ hG
  have ⟨hPowWTo2, hPow1To2, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M P₂ hCCC₂ (hasInjectionIn_fsDomain_aleph2 (M := M.carrier))
      hGCH hG
  have h2ToC : HasInjectionIn MG (aleph2In MG) (cantorRealsIn MG) := h2Eq.symm ▸
    fsRndReal_inj_aleph2 M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
      hBitM hBitFunc hBitSpec hG
  have h2ToPowW : HasInjectionIn MG (aleph2In MG)
      (TransitiveModel.powersetIn MG ZFSet.omega.{u}) :=
    hasInjectionIn_trans aleph2In_mem cantorRealsIn_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) h2ToC
      (hasInjectionIn_cantorRealsIn_powerset_omega (M := MG))
  have hC2 : ContinuumEqAleph2In MG := ⟨h2ToPowW, hPowWTo2⟩
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  exact ⟨hC2, hP1, continuumEqAleph2In_implies_not_chIn hC2, hNotPowGe⟩

/-! ## Section 3: `non(ℳ) > ℵ₁` and No Luzin Set -/

/-- **Meagre uniformity fails to be `ℵ₁` (`non(ℳ) > ℵ₁`)** in FS-iterated random forcing:
every `X ⊆ 2^ω` of size `≤ ℵ₁` in `M[G]` is absorbed into `M[G_α]` and covered by the countable
nowhere-dense Rothberger-XOR family centered at the fresh random real `r_α`. -/
theorem fsRandom_not_meagreUniformityEqAleph1In (M : CTM.{u})
    {book eBook bitIdx : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ MeagreUniformityEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hSubMG : M.carrier ⊆ MG := subset_genericExtension P₂ hG.toIsFilter.one_mem
  rintro ⟨X, hXMG, hXInj, hXSub, hXNonMeag⟩
  let NB := ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hTwoM : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hWM (zfNat_mem_omega 2)
  have hNBM : NB ∈ M.carrier := TransitiveModel.prod_mem hWM hTwoM
  have hNBInj : HasInjectionIn M.carrier NB (aleph1In M.carrier) := by
    have hSubWW : NB ⊆ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} := fun z hz => by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩
    have hCardW : IsCardinalIn M.carrier ZFSet.omega.{u} := isCardinalIn_alephNatIn 0
    exact hasInjectionIn_trans hNBM hWM aleph1In_mem
      (hasInjectionIn_trans hNBM (TransitiveModel.prod_mem hWM hWM) hWM
        (hasInjectionIn_of_subset hNBM hSubWW)
        (hasInjectionIn_card_prod_self hWM hCardW (fun _ h => h)))
      (hasInjectionIn_of_subset hWM omega_subset_aleph1In)
  have hXSubPow : X ⊆ TransitiveModel.powersetIn MG NB := fun x hxX => by
    obtain ⟨hxM, hxF⟩ := (mem_cantorRealsIn (M := MG)).mp (hXSub hxX)
    exact (TransitiveModel.mem_powersetIn (hSubMG hNBM)).mpr ⟨hxM, hxF.1⟩
  obtain ⟨α, hα2, hXInα⟩ := fsIter_aleph1_subset_stage M hBookM hBookFunc hNBM hNBInj hG
    hXMG hXSubPow hXInj
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
    (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
  let MGα := (M.extend Pα hGα).carrier
  have : TransitiveModel MGα := (M.extend Pα hGα).model
  have hSubMGα : M.carrier ⊆ MGα := subset_genericExtension Pα hGα.toIsFilter.one_mem
  have hCardW : IsCardinalIn M.carrier ZFSet.omega.{u} := isCardinalIn_alephNatIn 0
  obtain ⟨π₀, hπ₀M, hπ₀Inj⟩ := hasInjectionIn_card_prod_self (M := M.carrier) hWM
    hCardW (fun _ h => h)
  let r := fsRndReal bitIdx (genericSet P₂ G) α
  have hrC : r ∈ cantorRealsIn MG := (fsRndReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc
    hAllStageWith hAllGood hBitM hBitFunc hBitSpec hα2 hG).1
  obtain ⟨hrMG, hrF⟩ := (mem_cantorRealsIn (M := MG)).mp hrC
  obtain ⟨cr, hcrMG, hcrFunc, _, hcrApp⟩ :=
    exists_xorRothCode (M := MG) (hSubMG hπ₀M) hπ₀Inj hrMG hrF
  let ℱ := ran cr
  have hℱMG : ℱ ∈ MG := ran_mem hcrMG
  have hℱCnt : IsCountableIn MG ℱ := isCountableIn_of_hasSurjectionIn hℱMG TransitiveModel.omega_mem
    ⟨cr, hcrMG, ⟨fun pr hpr => let ⟨k, hk, _, _, hE⟩ := ZFSet.mem_prod.mp (hcrFunc.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hE ▸ hpr⟩⟩, hcrFunc.2⟩,
     fun T hT => let ⟨k, hkT⟩ := mem_ran.mp hT
        ⟨k, (ZFSet.pair_mem_prod.mp (hcrFunc.1 hkT)).1, hkT⟩⟩ isCountableIn_omega
  have hℱNwd : ∀ T ∈ ℱ, IsNowhereDenseTree T := fun T hT => by
    obtain ⟨kW, hkT⟩ := mem_ran.mp hT
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hcrFunc.1 hkT)).1
    have hTEq : T = xorRothTree π₀ r (zfNat.{u} k) :=
      (apply_eq_of_mem (isFunction_of_isFunc hcrFunc) hkT).symm.trans (hcrApp k)
    exact hTEq ▸ xorRothTree_isNowhereDense hπ₀Inj hrF (zfNat_mem_omega k)
  obtain ⟨x, hxX, hxMiss⟩ := hXNonMeag ℱ hℱMG hℱCnt hℱNwd
  have hxMGα : x ∈ MGα := hXInα x hxX
  have hxF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) x :=
    ((mem_cantorRealsIn (M := MG)).mp (hXSub hxX)).2
  obtain ⟨cx, hcxMGα, _, hcxNull, hcxApp⟩ :=
    exists_xorRothCode (M := MGα) (hSubMGα hπ₀M) hπ₀Inj hxMGα hxF
  have hNotNull := fsRndReal_avoids_nullCode M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
    hBitM hBitFunc hBitSpec hα2 hG cx hcxMGα hcxNull
  unfold InNullCode at hNotNull; push Not at hNotNull
  obtain ⟨k, hkBody⟩ := hNotNull
  rw [hcxApp k] at hkBody
  have hxBody : InTreeBody x (xorRothTree π₀ r (zfNat.{u} k)) :=
    xorRothTree_inTreeBody_symm hrF hxF hkBody
  have hMemℱ : xorRothTree π₀ r (zfNat.{u} k) ∈ ℱ := by
    rw [← hcrApp k]
    exact mem_ran.mpr ⟨zfNat k, pair_apply_mem (isFunction_of_isFunc hcrFunc)
      ((dom_eq_of_isFunc hcrFunc).symm ▸ zfNat_mem_omega k)⟩
  exact hxMiss _ hMemℱ hxBody

/-- **No Luzin set** in FS-iterated random forcing. -/
theorem fsRandom_not_existsLuzinSetIn (M : CTM.{u}) {book eBook bitIdx : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ ExistsLuzinSetIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := fun hLuz =>
  fsRandom_not_meagreUniformityEqAleph1In M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
    hBitM hBitFunc hBitSpec hG (existsLuzinSetIn_implies_meagreUniformityEqAleph1In hLuz)

/-! ## Section 4: `cov(ℳ) > ℵ₁`, `𝔡 > ℵ₁`, and No Sierpiński Set -/

/-- Helper: `n`-th ordinal successor of `α`. -/
private def fsSuccStep (α : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => α
  | n + 1 => insert (fsSuccStep α n) (fsSuccStep α n)

/-- Helper: construct inside `M` the `ω`-sequence `seqα : ω → ω₂^M` starting at `α ∈ ω₂^M` and
iterating ordinal successor `γ ↦ insert γ γ`. -/
private theorem exists_fsRandom_succSeq {α : ZFSet.{u}} (hα2 : α ∈ aleph2In M) :
    ∃ seqα ∈ M, ZFSet.IsFunc ZFSet.omega.{u} (aleph2In M) seqα ∧
      apply seqα (zfNat.{u} 0) = α ∧
      (∀ n : ℕ, apply seqα (zfNat.{u} (n + 1)) =
        insert (apply seqα (zfNat.{u} n)) (apply seqα (zfNat.{u} n))) ∧
      (∀ m n : ℕ, m < n → apply seqα (zfNat.{u} m) ∈ apply seqα (zfNat.{u} n)) ∧
      (∀ n : ℕ, α ⊆ apply seqα (zfNat.{u} n)) := by
  have hWM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hαM : α ∈ M := TransitiveModel.trans h2M hα2
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hFinM : finSeqs (aleph2In M) ∈ M := finSeqs_mem_of_mem h2M
  let step : ℕ → ZFSet.{u} := fsSuccStep α
  have hStep2 : ∀ n : ℕ, step n ∈ aleph2In M := fun n => by
    induction n with
    | zero => exact hα2
    | succ n ih => exact succ_mem_aleph2In ih
  let seqα := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ γ ∈ aleph2In M,
      pr = ZFSet.pair n γ ∧ ∃ f ∈ finSeqs (aleph2In M),
      ZFSet.pair (∅ : ZFSet.{u}) α ∈ f ∧ ZFSet.pair n γ ∈ f ∧
      (∀ k ∈ n, ∀ δ ∈ aleph2In M, ZFSet.pair k δ ∈ f →
        ∃ k' ∈ ZFSet.omega.{u}, ((∀ x ∈ k', x ∈ k ∨ x = k) ∧ (k ∈ k' ∧ ∀ x ∈ k, x ∈ k')) ∧
        ∃ δ' ∈ aleph2In M, ((∀ x ∈ δ', x ∈ δ ∨ x = δ) ∧ (δ ∈ δ' ∧ ∀ x ∈ δ, x ∈ δ')) ∧
        ZFSet.pair k' δ' ∈ f)) (ZFSet.prod ZFSet.omega.{u} (aleph2In M))
  have hSuccIff : ∀ a b : ZFSet.{u},
      ((∀ x ∈ b, x ∈ a ∨ x = a) ∧ (a ∈ b ∧ ∀ x ∈ a, x ∈ b)) ↔ b = insert a a := by
    intro a b; constructor
    · rintro ⟨h1, h2a, h2b⟩; ext x; rw [ZFSet.mem_insert_iff]
      exact ⟨fun hx => (h1 x hx).symm, fun hx => hx.elim (fun h => h ▸ h2a) (h2b x)⟩
    · rintro rfl; exact ⟨fun x hx => (ZFSet.mem_insert_iff.mp hx).symm,
        ZFSet.mem_insert _ _, fun x hx => ZFSet.mem_insert_of_mem _ hx⟩
  have hSeqM : seqα ∈ M := by
    let hSucc (ia ib : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ x ∈ ρ ib, x ∈ ρ ia ∨ x = ρ ia) ∧ (ρ ia ∈ ρ ib ∧ ∀ x ∈ ρ ia, x ∈ ρ ib)) :=
      (PureDelta0.ball ib ((PureDelta0.mem 0 (ia + 1)).or (PureDelta0.eq 0 (ia + 1)))).and
        ((PureDelta0.mem ia ib).and (PureDelta0.ball ia (PureDelta0.mem 0 (ib + 1))))
    have hStepRaw := PureDelta0.ball 2 (PureDelta0.ball 6
      ((PureDelta0.pair_mem 1 0 2).imp
        (PureDelta0.bex 6 ((hSucc 2 0).and
          (PureDelta0.bex 8 ((hSucc 2 0).and (PureDelta0.pair_mem 1 0 4)))))))
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 ((PureDelta0.pair_mem 7 8 0).and
        ((PureDelta0.pair_mem 2 1 0).and hStepRaw)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, aleph2In M, finSeqs (aleph2In M), ∅, α]
      (by simp [hWM, h2M, hFinM, h0M, hαM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hWM h2M)
  have hFinWitness : ∀ n : ℕ, ∃ f ∈ finSeqs (aleph2In M), dom f = zfNat.{u} (n + 1) ∧
      ZFSet.pair (∅ : ZFSet.{u}) α ∈ f ∧ ZFSet.pair (zfNat.{u} n) (step n) ∈ f ∧
      ∀ k ∈ zfNat.{u} n, ∀ δ ∈ aleph2In M, ZFSet.pair k δ ∈ f →
        ZFSet.pair (insert k k) (insert δ δ) ∈ f := by
    intro n
    induction n with
    | zero =>
      let f0 : ZFSet.{u} := {(ZFSet.pair (∅ : ZFSet.{u}) α)}
      have hf0F : ZFSet.IsFunc (zfNat.{u} 1) (aleph2In M) f0 := by
        refine ⟨fun z hz => by
            rw [ZFSet.mem_singleton.mp hz]
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hα2⟩,
          fun x hx => ?_⟩
        have hx0 : x = ∅ :=
          (ZFSet.mem_insert_iff.mp hx).elim id fun h => (ZFSet.notMem_empty _ h).elim
        subst hx0
        exact ⟨α, ZFSet.mem_singleton.mpr rfl, fun y hy =>
          (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩
      exact ⟨f0, mem_finSeqs.mpr ⟨zfNat 1, zfNat_mem_omega 1, hf0F⟩, dom_eq_of_isFunc hf0F,
        ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl,
        fun k hk => (ZFSet.notMem_empty _ hk).elim⟩
    | succ n ih =>
      obtain ⟨fn, hfnB, hDomFn, h0, hn, hStep⟩ := ih
      obtain ⟨mW, _, hfnF⟩ := mem_finSeqs.mp hfnB
      have hmEq : mW = zfNat.{u} (n + 1) := (dom_eq_of_isFunc hfnF).symm.trans hDomFn
      subst hmEq
      let f' := insert (ZFSet.pair (zfNat.{u} (n + 1)) (step (n + 1))) fn
      have hf'F : ZFSet.IsFunc (zfNat.{u} (n + 2)) (aleph2In M) f' := by
        refine ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hStep2 (n + 1)⟩)
            (fun h => let ⟨a, ha, b, hb, hE⟩ := ZFSet.mem_prod.mp (hfnF.1 h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ ha, hb⟩),
          fun x hx => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hxn
        · refine ⟨step (n + 1), ZFSet.mem_insert _ _, fun y hy => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with hp | hyfn
          · exact (ZFSet.pair_inj.mp hp).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hfnF.1 hyfn)).1).elim
        · obtain ⟨y, hxy, hUniq⟩ := hfnF.2 x hxn
          refine ⟨y, ZFSet.mem_insert_of_mem _ hxy, fun y' hy' => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with hp | hy'fn
          · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hxn)).elim
          · exact hUniq y' hy'fn
      refine ⟨f', mem_finSeqs.mpr ⟨zfNat (n + 2), zfNat_mem_omega (n + 2), hf'F⟩,
        dom_eq_of_isFunc hf'F, ZFSet.mem_insert_of_mem _ h0, ZFSet.mem_insert _ _,
        fun k hk δ hδ hkδ => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hk with rfl | hkn
      · rcases ZFSet.mem_insert_iff.mp hkδ with hp | hfn'
        · have hEqN : zfNat.{u} n = zfNat.{u} (n + 1) := (ZFSet.pair_inj.mp hp).1
          exact (Nat.ne_of_lt (Nat.lt_succ_self n) (zfNat_injective hEqN)).elim
        · have hδEq : δ = step n := (isFunction_of_isFunc hfnF).2 _ _ _ hfn' hn
          subst hδEq
          exact ZFSet.mem_insert _ _
      · rcases ZFSet.mem_insert_iff.mp hkδ with hp | hfn'
        · have hkLt : k ∈ zfNat.{u} (n + 1) := ZFSet.mem_insert_of_mem _ hkn
          exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hkLt)).elim
        · exact ZFSet.mem_insert_of_mem _ (hStep k hkn δ hδ hfn')
  have hSeqUniq : ∀ n : ℕ, ∀ f ∈ finSeqs (aleph2In M),
      ZFSet.pair (∅ : ZFSet.{u}) α ∈ f →
      (∀ k ∈ zfNat.{u} n, ∀ δ ∈ aleph2In M, ZFSet.pair k δ ∈ f →
        ZFSet.pair (insert k k) (insert δ δ) ∈ f) →
      ∀ m : ℕ, m ≤ n → ZFSet.pair (zfNat.{u} m) (step m) ∈ f := by
    intro n f hfB h0 hSt m
    induction m with
    | zero => intro _; exact h0
    | succ m ih =>
      intro hmn
      have hmIn : zfNat.{u} m ∈ zfNat.{u} n := zfNat_mem_iff.mpr hmn
      exact hSt (zfNat m) hmIn (step m) (hStep2 m) (ih (Nat.le_of_succ_le hmn))
  have hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph2In M) seqα := by
    refine ⟨ZFSet.sep_subset, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    obtain ⟨f, hfB, _, h0, hn, hSt⟩ := hFinWitness n
    have hMem : ZFSet.pair (zfNat.{u} n) (step n) ∈ seqα := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hStep2 n⟩, zfNat n, hnW, step n, hStep2 n, rfl, f, hfB, h0, hn,
       fun k hk δ hδ hkδ => ⟨insert k k, isOrdinal_omega.isTransitive _ hnW hk |> fun hkW => by
          obtain ⟨kv, rfl⟩ := mem_omega_iff.mp hkW; exact zfNat_mem_omega (kv + 1),
          (hSuccIff k (insert k k)).mpr rfl, insert δ δ, succ_mem_aleph2In hδ,
          (hSuccIff δ (insert δ δ)).mpr rfl, hSt k hk δ hδ hkδ⟩⟩
    refine ⟨step n, hMem, fun γ hγ => ?_⟩
    obtain ⟨_, _, _, _, _, hp, f', hf'B, h0', hγ', hSt'⟩ := ZFSet.mem_sep.mp hγ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hSt'' : ∀ k ∈ zfNat.{u} n, ∀ δ ∈ aleph2In M, ZFSet.pair k δ ∈ f' →
        ZFSet.pair (insert k k) (insert δ δ) ∈ f' := fun k hk δ hδ hkδ => by
      obtain ⟨k', _, hk'Eq, δ', _, hδ'Eq, hk'δ'⟩ := hSt' k hk δ hδ hkδ
      rw [(hSuccIff k k').mp hk'Eq, (hSuccIff δ δ').mp hδ'Eq] at hk'δ'
      exact hk'δ'
    obtain ⟨_, _, hf'F⟩ := mem_finSeqs.mp hf'B
    exact (isFunction_of_isFunc hf'F).2 _ _ _ hγ' (hSeqUniq n f' hf'B h0' hSt'' n le_rfl)
  have hApp : ∀ n : ℕ, apply seqα (zfNat.{u} n) = step n := fun n => by
    obtain ⟨f, hfB, _, h0, hn, hSt⟩ := hFinWitness n
    exact apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hStep2 n⟩, zfNat n, zfNat_mem_omega n,
       step n, hStep2 n, rfl, f, hfB, h0, hn, fun k hk δ hδ hkδ =>
        ⟨insert k k, by
          obtain ⟨kv, rfl⟩ :=
            mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk)
          exact zfNat_mem_omega (kv + 1),
         (hSuccIff k (insert k k)).mpr rfl, insert δ δ, succ_mem_aleph2In hδ,
         (hSuccIff δ (insert δ δ)).mpr rfl, hSt k hk δ hδ hkδ⟩⟩)
  have hLt : ∀ m n : ℕ, m < n → step m ∈ step n := by
    intro m n hmn
    induction n with
    | zero => exact (Nat.not_lt_zero m hmn).elim
    | succ n ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.mp hmn with hlt | rfl
      · exact ZFSet.mem_insert_of_mem _ (ih hlt)
      · exact ZFSet.mem_insert _ _
  have hSub : ∀ n : ℕ, α ⊆ step n := fun n => by
    induction n with
    | zero => exact fun _ h => h
    | succ n ih => exact fun _ h => ZFSet.mem_insert_of_mem _ (ih h)
  refine ⟨seqα, hSeqM, hSeqFunc, hApp 0, fun n => by rw [hApp (n + 1), hApp n]; rfl,
    fun m n hmn => by rw [hApp m, hApp n]; exact hLt m n hmn,
    fun n => by rw [hApp n]; exact hSub n⟩

/-- The Cohen real extracted from the 0-th bits of the `ω`-sequence of stage random reals along
`seqα : ω → ω₂^M`. -/
def fsRandomCohenReal (bitIdx seqα GSet : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      pr = ZFSet.pair n b ∧ ∃ p ∈ GSet,
      ZFSet.pair (apply seqα n) (apply bitIdx (ZFSet.pair (apply seqα n) (ZFSet.pair ∅ b))) ∈ p)
    (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))

/-- Helper: `fsRandomCohenReal bitIdx seqα (genericSet P₂ G) ∈ cantorRealsIn MG`. -/
private theorem fsRandomCohenReal_mem_cantorRealsIn (M : CTM.{u})
    {book eBook bitIdx seqα : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    (hSeqM : seqα ∈ M.carrier)
    (hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph2In M.carrier) seqα)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)
    fsRandomCohenReal bitIdx seqα (genericSet P₂ G) ∈ cantorRealsIn (M.extend P₂ hG).carrier := by
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hSubMG : M.carrier ⊆ MG := subset_genericExtension P₂ hG.toIsFilter.one_mem
  have hGSetMG : genericSet P₂ G ∈ MG := genericSet_mem_genericExtension P₂ hG.toIsFilter
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hTwoMG : zfNat.{u} 2 ∈ MG := TransitiveModel.trans hWMG (zfNat_mem_omega 2)
  have h0MG : (∅ : ZFSet.{u}) ∈ MG := TransitiveModel.empty_mem MG
  let NB := ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)
  have hNBMG : NB ∈ MG := TransitiveModel.prod_mem hWMG hTwoMG
  let DomB := ZFSet.prod (aleph2In M.carrier) NB
  have hDomBMG : DomB ∈ MG := TransitiveModel.prod_mem (hSubMG aleph2In_mem) hNBMG
  have hcMG : fsRandomCohenReal bitIdx seqα (genericSet P₂ G) ∈ MG := by
    -- `0=pr, 1=ω, 2=2, 3=ω₂, 4=seqα, 5=NB, 6=∅, 7=DomB, 8=ω₁, 9=bitIdx, 10=GSet`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair n b ∧
          ∃ γ ∈ ρ 3, ZFSet.pair n γ ∈ ρ 4 ∧
          ∃ nb ∈ ρ 5, nb = ZFSet.pair (ρ 6) b ∧
          ∃ k ∈ ρ 7, k = ZFSet.pair γ nb ∧
          ∃ ξ ∈ ρ 8, ZFSet.pair k ξ ∈ ρ 9 ∧
          ∃ p ∈ ρ 10, ZFSet.pair γ ξ ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          (PureDelta0.bex 8 ((PureDelta0.isPair 10 2 0).and
            (PureDelta0.bex 11 ((PureDelta0.isPair 2 1 0).and
              (PureDelta0.bex 13 ((PureDelta0.pair_mem 1 0 15).and
                (PureDelta0.bex 16 (PureDelta0.pair_mem 4 1 0))))))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [ZFSet.omega.{u}, zfNat.{u} 2, aleph2In M.carrier, seqα, NB, ∅, DomB,
        aleph1In M.carrier, bitIdx, genericSet P₂ G]
      (by simp [hWMG, hTwoMG, hSubMG aleph2In_mem, hSubMG hSeqM, hNBMG, h0MG, hDomBMG,
        hSubMG aleph1In_mem, hSubMG hBitM, hGSetMG])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) hNBMG
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn =>
      exists_congr fun b => and_congr_right fun hb => and_congr_right fun _ => ?_
    have hγ2 : apply seqα n ∈ aleph2In M.carrier := apply_mem_codomain hSeqFunc hn
    have hnγ := pair_apply_mem (isFunction_of_isFunc hSeqFunc)
      ((dom_eq_of_isFunc hSeqFunc).symm ▸ hn)
    have hnb : ZFSet.pair (∅ : ZFSet.{u}) b ∈ NB := ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hb⟩
    have hk : ZFSet.pair (apply seqα n) (ZFSet.pair (∅ : ZFSet.{u}) b) ∈
        ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)) :=
      ZFSet.pair_mem_prod.mpr ⟨hγ2, hnb⟩
    have hApp := pair_apply_mem (isFunction_of_isFunc hBitFunc)
      ((dom_eq_of_isFunc hBitFunc).symm ▸ hk)
    constructor
    · rintro ⟨γ, _, h1, _, _, rfl, _, _, rfl, ξ, _, h2, p, hpG, h3⟩
      have hγEq : γ = apply seqα n := (isFunction_of_isFunc hSeqFunc).2 _ _ _ h1 hnγ
      subst hγEq
      rw [(isFunction_of_isFunc hBitFunc).2 _ _ _ h2 hApp] at h3
      exact ⟨p, hpG, h3⟩
    · rintro ⟨p, hpG, h3⟩
      exact ⟨apply seqα n, hγ2, hnγ, _, hnb, rfl, _, hk, rfl,
        _, apply_mem_codomain hBitFunc hk, hApp, p, hpG, h3⟩
  refine (mem_cantorRealsIn (M := MG)).mpr ⟨hcMG, ZFSet.sep_subset, fun n hn => ?_⟩
  have hγ2 : apply seqα n ∈ aleph2In M.carrier := apply_mem_codomain hSeqFunc hn
  have hrC := (fsRndReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc hAllStageWith
    hAllGood hBitM hBitFunc hBitSpec hγ2 hG).1
  have hrF := ((mem_cantorRealsIn (M := MG)).mp hrC).2
  obtain ⟨b, h0b, hUniq⟩ := hrF.2 ∅ ZFSet.omega_zero
  have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hrF.1 h0b)).2
  have hIff : ∀ b' ∈ zfNat.{u} 2,
      ZFSet.pair n b' ∈ fsRandomCohenReal bitIdx seqα (genericSet P₂ G) ↔
      ZFSet.pair (∅ : ZFSet.{u}) b' ∈ fsRndReal bitIdx (genericSet P₂ G) (apply seqα n) := by
    intro b' hb'
    simp only [fsRandomCohenReal, fsRndReal, ZFSet.mem_sep, ZFSet.pair_mem_prod, hn, hb',
      ZFSet.omega_zero, true_and]
    constructor
    · rintro ⟨_, _, _, _, hp, hEx⟩; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨∅, ZFSet.omega_zero, b', hb', rfl, hEx⟩
    · rintro ⟨_, _, _, _, hp, hEx⟩; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨n, hn, b', hb', rfl, hEx⟩
  refine ⟨b, (hIff b hb2).mpr h0b, fun b' hb' => ?_⟩
  have hb'2 : b' ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hb')).2
  exact hUniq b' ((hIff b' hb'2).mp hb')

/-- Helper: inserting a fresh coordinate `(γ, ξ)` (`γ ∉ dom p`) into `p ∈ fsDomain M ω₂^M`
produces a stronger condition `insert (γ, ξ) p ≤_{ω₂} p` whenever every stage is a preorder. -/
private theorem fsIter_insert_fresh_le (M : CTM.{u}) {book p γ ξ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hAllGood : ∀ δ ∈ aleph2In M.carrier,
      FSStageGood M.carrier δ (fsIterLe M.carrier book δ) (apply book δ))
    (hpP : p ∈ fsDomain M.carrier (aleph2In M.carrier))
    (hγ2 : γ ∈ aleph2In M.carrier) (hξ1 : ξ ∈ aleph1In M.carrier) (hFresh : γ ∉ dom p) :
    let q := insert (ZFSet.pair γ ξ) p
    q ∈ fsDomain M.carrier (aleph2In M.carrier) ∧
    ZFSet.pair q p ∈ fsIterLe M.carrier book (aleph2In M.carrier) ∧
    ZFSet.pair q {(ZFSet.pair γ ξ)} ∈ fsIterLe M.carrier book (aleph2In M.carrier) := by
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hγM : γ ∈ M.carrier := TransitiveModel.trans h2M hγ2
  have hξM : ξ ∈ M.carrier := TransitiveModel.trans h1M hξ1
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_fsDomain h2M).mp hpP
  let q := insert (ZFSet.pair γ ξ) p
  have hqM : q ∈ M.carrier := TransitiveModel.insert_mem (TransitiveModel.pair_mem hγM hξM) hpM
  have hqFn : IsFunction q :=
    ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨γ, ξ, h⟩) (hpFn.1 z),
     fun a b₁ b₂ h1 h2 => by
      rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1p <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2p
      · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
        exact (hFresh (mem_dom.mpr ⟨b₂, h2p⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
        exact (hFresh (mem_dom.mpr ⟨b₁, h1p⟩)).elim
      · exact hpFn.2 a b₁ b₂ h1p h2p⟩
  have hDomQ : dom q = insert γ (dom p) := by
    ext a; rw [mem_dom, ZFSet.mem_insert_iff]
    exact ⟨fun ⟨b, hb⟩ => (ZFSet.mem_insert_iff.mp hb).elim
        (fun h => Or.inl (ZFSet.pair_inj.mp h).1) (fun h => Or.inr (mem_dom.mpr ⟨b, h⟩)),
      fun h => h.elim (fun hE => hE ▸ ⟨ξ, ZFSet.mem_insert _ _⟩)
        (fun hD => let ⟨b, hb⟩ := mem_dom.mp hD; ⟨b, ZFSet.mem_insert_of_mem _ hb⟩)⟩
  have hqP : q ∈ fsDomain M.carrier (aleph2In M.carrier) :=
    (mem_fsDomain h2M).mpr ⟨hqM, fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
      (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨hγ2, hξ1⟩) (fun h => hpSub h),
      hqFn, hDomQ ▸ isFiniteIn_insert hγM (dom_mem hpM) hpFin⟩
  have hSingP : ({(ZFSet.pair γ ξ)} : ZFSet.{u}) ∈ fsDomain M.carrier (aleph2In M.carrier) := by
    have hSM : ({(ZFSet.pair γ ξ)} : ZFSet.{u}) ∈ M.carrier :=
      TransitiveModel.singleton_mem (TransitiveModel.pair_mem hγM hξM)
    have hDomS : dom ({(ZFSet.pair γ ξ)} : ZFSet.{u}) = {γ} := by
      ext a; rw [mem_dom, ZFSet.mem_singleton]
      exact ⟨fun ⟨_, hb⟩ => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).1,
        fun h => h ▸ ⟨ξ, ZFSet.mem_singleton.mpr rfl⟩⟩
    exact (mem_fsDomain h2M).mpr ⟨hSM, fun z hz =>
      (ZFSet.mem_singleton.mp hz) ▸ ZFSet.pair_mem_prod.mpr ⟨hγ2, hξ1⟩,
      ⟨fun z hz => ⟨γ, ξ, ZFSet.mem_singleton.mp hz⟩, fun _ _ _ h1 h2 =>
        (ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp h1).trans
          (ZFSet.mem_singleton.mp h2).symm)).2⟩,
      hDomS ▸ isFiniteIn_insert hγM (TransitiveModel.empty_mem M.carrier) isFiniteIn_empty⟩
  -- Reflexivity of `FSNameMem` at any good stage `δ ∈ ω₂^M`.
  have hReflStage : ∀ δ ∈ aleph2In M.carrier, ∀ r ∈ fsDomain M.carrier δ, ∀ ζ ∈ aleph1In M.carrier,
      FSNameMem (fsDomain M.carrier δ) (fsIterLe M.carrier book δ) (apply book δ) r ζ ζ := by
    intro δ hδ2 r hrP ζ hζ1
    have hδIns : δ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hδ2
    have hPre := (fsIter_isPreorder_iff M hBookM hBookFunc hδIns
      (apply_mem_codomain hBookFunc hδ2)).mp (hAllGood δ hδ2).1
    exact (fsNameMem_iff_forall_generic M hBookM hBookFunc hδIns
      (apply_mem_codomain hBookFunc hδ2) hrP hζ1 hζ1).mpr fun K hK _ => (hPre K hK).1 ζ hζ1
  refine ⟨hqP, (mem_fsIterLe_iff (fun _ h => h) h2M).mpr ⟨hqP, hpP,
      fun a ha => hDomQ ▸ ZFSet.mem_insert_of_mem _ ha, fun β hβp _ => ?_⟩,
    (mem_fsIterLe_iff (fun _ h => h) h2M).mpr ⟨hqP, hSingP, fun a ha => ?_, fun β hβs _ => ?_⟩⟩
  · have hβ2 : β ∈ aleph2In M.carrier :=
      ((mem_fsDomain_iff_dom_subset h2M h2M (fun _ h => h)).mp hpP).2 hβp
    have hβM := TransitiveModel.trans h2M hβ2
    have hβSub : β ⊆ aleph2In M.carrier := fun d hd => isOrdinal_aleph2In.isTransitive _ hβ2 hd
    have hAppEq : apply q β = apply p β := by
      have hPair := pair_apply_mem hpFn hβp
      exact apply_eq_of_mem hqFn (ZFSet.mem_insert_of_mem _ hPair)
    have hζ1 : apply p β ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (hpSub (pair_apply_mem hpFn hβp))).2
    rw [hAppEq]
    exact hReflStage β hβ2 (restrict q β) (restrict_mem_fsDomain h2M hβM hβSub hqP) _ hζ1
  · obtain ⟨_, hb⟩ := mem_dom.mp ha
    exact hDomQ ▸ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).1 ▸ ZFSet.mem_insert _ _
  · obtain ⟨_, hb⟩ := mem_dom.mp hβs
    have hβEq : β = γ := (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).1
    subst β
    have hAppQ : apply q γ = ξ := apply_eq_of_mem hqFn (ZFSet.mem_insert _ _)
    have hAppS : apply ({(ZFSet.pair γ ξ)} : ZFSet.{u}) γ = ξ :=
      apply_eq_of_mem ((mem_fsDomain h2M).mp hSingP).2.2.1 (ZFSet.mem_singleton.mpr rfl)
    rw [hAppQ, hAppS]
    exact hReflStage γ hγ2 (restrict q γ)
      (restrict_mem_fsDomain h2M hγM (fun d hd => isOrdinal_aleph2In.isTransitive _ hγ2 hd) hqP)
      ξ hξ1

/-- Helper: build the ground-model table `singMap : (ω × 2) → P₂.P` mapping `(n, b)` to
`{(apply seqα n, apply bitIdx (apply seqα n, (∅, b)))}`. -/
private theorem exists_fsRandom_singMap {bitIdx seqα : ZFSet.{u}}
    (hBitM : bitIdx ∈ M)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M) bitIdx)
    (hSeqM : seqα ∈ M) (hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph2In M) seqα) :
    ∃ singMap ∈ M,
      ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)) (fsDomain M (aleph2In M)) singMap ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
        apply singMap (ZFSet.pair n b) =
          {(ZFSet.pair (apply seqα n)
            (apply bitIdx (ZFSet.pair (apply seqα n) (ZFSet.pair ∅ b))))} := by
  have hWM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hTwoM : zfNat.{u} 2 ∈ M := TransitiveModel.trans hWM (zfNat_mem_omega 2)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem h2M
  let NB := ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)
  have hNBM : NB ∈ M := TransitiveModel.prod_mem hWM hTwoM
  let DomB := ZFSet.prod (aleph2In M) NB
  have hDomBM : DomB ∈ M := TransitiveModel.prod_mem h2M hNBM
  let singMap := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ∃ nb ∈ NB, nb = ZFSet.pair n b ∧ ∃ q ∈ fsDomain M (aleph2In M),
      pr = ZFSet.pair nb q ∧ ∃ γ ∈ aleph2In M, ZFSet.pair n γ ∈ seqα ∧
      ∃ nb0 ∈ NB, nb0 = ZFSet.pair (∅ : ZFSet.{u}) b ∧
      ∃ k ∈ DomB, k = ZFSet.pair γ nb0 ∧ ∃ ξ ∈ aleph1In M, ZFSet.pair k ξ ∈ bitIdx ∧
      (∀ z ∈ q, z = ZFSet.pair γ ξ) ∧ ZFSet.pair γ ξ ∈ q)
    (ZFSet.prod NB (fsDomain M (aleph2In M)))
  have hSM : singMap ∈ M := by
    -- `0=pr, 1=ω, 2=2, 3=NB, 4=P₂, 5=ω₂, 6=seqα, 7=∅, 8=DomB, 9=ω₁, 10=bitIdx`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ b ∈ ρ 2, ∃ nb ∈ ρ 3, nb = ZFSet.pair n b ∧
        ∃ q ∈ ρ 4, ρ 0 = ZFSet.pair nb q ∧
        ∃ γ ∈ ρ 5, ZFSet.pair n γ ∈ ρ 6 ∧
        ∃ nb0 ∈ ρ 3, nb0 = ZFSet.pair (ρ 7) b ∧
        ∃ k ∈ ρ 8, k = ZFSet.pair γ nb0 ∧
        ∃ ξ ∈ ρ 9, ZFSet.pair k ξ ∈ ρ 10 ∧
        (∀ z ∈ q, z = ZFSet.pair γ ξ) ∧ ZFSet.pair γ ξ ∈ q) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 4).and
          (PureDelta0.bex 9 ((PureDelta0.pair_mem 4 0 11).and
            (PureDelta0.bex 8 ((PureDelta0.isPair 13 4 0).and
              (PureDelta0.bex 14 ((PureDelta0.isPair 2 1 0).and
                (PureDelta0.bex 16 ((PureDelta0.pair_mem 1 0 18).and
                  ((PureDelta0.ball 4 (PureDelta0.isPair 4 1 0)).and
                    (PureDelta0.pair_mem 3 0 4)))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, zfNat.{u} 2, NB, fsDomain M (aleph2In M), aleph2In M, seqα, ∅, DomB,
        aleph1In M, bitIdx]
      (by simp [hWM, hTwoM, hNBM, hP2M, h2M, hSeqM, h0M, hDomBM, h1M, hBitM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hNBM hP2M)
  have hSingInP : ∀ γ ∈ aleph2In M, ∀ ξ ∈ aleph1In M,
      ({(ZFSet.pair γ ξ)} : ZFSet.{u}) ∈ fsDomain M (aleph2In M) := fun γ hγ ξ hξ => by
    have hγM := TransitiveModel.trans h2M hγ; have hξM := TransitiveModel.trans h1M hξ
    have hDomS : dom ({(ZFSet.pair γ ξ)} : ZFSet.{u}) = {γ} := by
      ext a; rw [mem_dom, ZFSet.mem_singleton]
      exact ⟨fun ⟨_, hb⟩ => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).1,
        fun h => h ▸ ⟨ξ, ZFSet.mem_singleton.mpr rfl⟩⟩
    exact (mem_fsDomain h2M).mpr ⟨TransitiveModel.singleton_mem (TransitiveModel.pair_mem hγM hξM),
      fun z hz => (ZFSet.mem_singleton.mp hz) ▸ ZFSet.pair_mem_prod.mpr ⟨hγ, hξ⟩,
      ⟨fun z hz => ⟨γ, ξ, ZFSet.mem_singleton.mp hz⟩, fun _ _ _ h1 h2 =>
        (ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp h1).trans
          (ZFSet.mem_singleton.mp h2).symm)).2⟩,
      hDomS ▸ isFiniteIn_insert hγM h0M isFiniteIn_empty⟩
  have hFunc : ZFSet.IsFunc NB (fsDomain M (aleph2In M)) singMap := by
    refine ⟨ZFSet.sep_subset, fun x hxNB => ?_⟩
    obtain ⟨n, hn, b, hb, rfl⟩ := ZFSet.mem_prod.mp hxNB
    have hγ2 := apply_mem_codomain hSeqFunc hn
    have hnγ := pair_apply_mem (isFunction_of_isFunc hSeqFunc)
      ((dom_eq_of_isFunc hSeqFunc).symm ▸ hn)
    have hnb0 : ZFSet.pair (∅ : ZFSet.{u}) b ∈ NB := ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hb⟩
    have hk : ZFSet.pair (apply seqα n) (ZFSet.pair (∅ : ZFSet.{u}) b) ∈
        ZFSet.prod (aleph2In M) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)) :=
      ZFSet.pair_mem_prod.mpr ⟨hγ2, hnb0⟩
    have hξ1 := apply_mem_codomain hBitFunc hk
    have hkξ := pair_apply_mem (isFunction_of_isFunc hBitFunc)
      ((dom_eq_of_isFunc hBitFunc).symm ▸ hk)
    let q0 : ZFSet.{u} := {(ZFSet.pair (apply seqα n)
      (apply bitIdx (ZFSet.pair (apply seqα n) (ZFSet.pair ∅ b))))}
    have hq0P : q0 ∈ fsDomain M (aleph2In M) := hSingInP _ hγ2 _ hξ1
    refine ⟨q0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxNB, hq0P⟩, n, hn, b, hb,
        ZFSet.pair n b, hxNB, rfl, q0, hq0P, rfl, apply seqα n, hγ2, hnγ,
        _, hnb0, rfl, _, hk, rfl, _, hξ1, hkξ,
        fun z hz => ZFSet.mem_singleton.mp hz, ZFSet.mem_singleton.mpr rfl⟩, fun q' hq' => ?_⟩
    obtain ⟨_, n', _, b', _, nb', _, hnb', q'', _, hp, γ', _, hnγ', _, _, rfl,
      _, _, rfl, ξ', _, hkξ', hAll, hIn⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨hEq1, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq1.trans hnb')
    have hγEq : γ' = apply seqα n := (isFunction_of_isFunc hSeqFunc).2 _ _ _ hnγ' hnγ
    subst hγEq
    have hξEq : ξ' = apply bitIdx (ZFSet.pair (apply seqα n) (ZFSet.pair ∅ b)) :=
      (isFunction_of_isFunc hBitFunc).2 _ _ _ hkξ' hkξ
    subst hξEq
    exact ZFSet.ext fun z => ⟨fun hz => ZFSet.mem_singleton.mpr (hAll z hz),
      fun hz => (ZFSet.mem_singleton.mp hz) ▸ hIn⟩
  refine ⟨singMap, hSM, hFunc, fun n hn b hb => ?_⟩
  have hxNB : ZFSet.pair n b ∈ NB := ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hFunc) ((dom_eq_of_isFunc hFunc).symm ▸ hxNB)
  obtain ⟨_, n', _, b', _, nb', _, hnb', q', _, hp, γ', _, hnγ', _, _, rfl,
    _, _, rfl, ξ', _, hkξ', hAll, hIn⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨hEq1, hEqQ⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq1.trans hnb')
  have hnγ := pair_apply_mem (isFunction_of_isFunc hSeqFunc) ((dom_eq_of_isFunc hSeqFunc).symm ▸ hn)
  have hγEq : γ' = apply seqα n := (isFunction_of_isFunc hSeqFunc).2 _ _ _ hnγ' hnγ
  subst hγEq
  have hk : ZFSet.pair (apply seqα n) (ZFSet.pair (∅ : ZFSet.{u}) b) ∈
      ZFSet.prod (aleph2In M) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)) :=
    ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hSeqFunc hn,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hb⟩⟩
  have hkξ := pair_apply_mem (isFunction_of_isFunc hBitFunc) ((dom_eq_of_isFunc hBitFunc).symm ▸ hk)
  have hξEq : ξ' = apply bitIdx (ZFSet.pair (apply seqα n) (ZFSet.pair ∅ b)) :=
    (isFunction_of_isFunc hBitFunc).2 _ _ _ hkξ' hkξ
  subst hξEq
  rw [hEqQ]; exact ZFSet.ext fun z => ⟨fun hz => ZFSet.mem_singleton.mpr (hAll z hz),
    fun hz => (ZFSet.mem_singleton.mp hz) ▸ hIn⟩

/-- Helper: definability in `M` of the density set `D` for `fsRandom_cohenReal_avoids_nwd`. -/
private theorem fsRandom_cohen_dense_set_mem (M : CTM.{u}) {book α F_T singMap : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hFTFuns : F_T ∈ TransitiveModel.funsIn M.carrier rndBinSeqs.{u}
      (antichainsIn M.carrier (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2))))
    (hSingM : singMap ∈ M.carrier)
    (hSingFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))
      (fsDomain M.carrier (aleph2In M.carrier)) singMap) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    ZFSet.sep (fun p =>
      (∃ s ∈ rndBinSeqs.{u}, ∀ t ∈ rndBinSeqs.{u}, s ⊆ t →
        ∀ u ∈ Pα.P, Pα.Le u (restrict p α) →
          ∃ v ∈ Pα.P, Pα.Le v u ∧ ∃ w ∈ apply F_T t, Pα.Le v w) ∨
      (∃ t ∈ rndBinSeqs.{u},
        (∀ w ∈ apply F_T t, ∀ v ∈ Pα.P, ¬ (Pα.Le v (restrict p α) ∧ Pα.Le v w)) ∧
        ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair n b ∈ t →
          P₂.Le p (apply singMap (ZFSet.pair n b)))) P₂.P ∈ M.carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hTwoM : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hWM (zfNat_mem_omega 2)
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hAntM : antichainsIn M.carrier Pα ∈ M.carrier := antichainsIn_mem Pα
  obtain ⟨hFTM, hFTFunc⟩ := (TransitiveModel.mem_funsIn hB hAntM).mp hFTFuns
  let NB := ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)
  have hNBM : NB ∈ M.carrier := TransitiveModel.prod_mem hWM hTwoM
  -- Parameters: `1=Pα.P, 2=α, 3=ω₁, 4=B, 5=Pα.le, 6=Ant, 7=F_T, 8=ω, 9=2, 10=NB, 11=P₂.P,
  -- 12=singMap, 13=P₂.le`
  -- Inside `∃ r ∈ Pα.P`: `0=r, 1=p, 2=Pα.P, 3=α, 4=ω₁, 5=B, 6=Pα.le, 7=Ant, 8=F_T, 9=ω, 10=2,
  -- 11=NB, 12=P₂.P, 13=singMap, 14=P₂.le`
  have hRestrDef : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, z ∈ ρ 1 ∧ ∃ γ ∈ ρ 3, ∃ ξ ∈ ρ 4, z = ZFSet.pair γ ξ) ∧
      (∀ z ∈ ρ 1, (∃ γ ∈ ρ 3, ∃ ξ ∈ ρ 4, z = ZFSet.pair γ ξ) → z ∈ ρ 0)) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
      (PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))))).and
    (PureDelta0.ball 1 ((PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1)))
  -- DisjA inside `∃ r`: `∃ s ∈ B, ∀ t ∈ B, s ⊆ t → ∀ u ∈ Pα.P, (u, r) ∈ leα →
  --   ∃ v ∈ Pα.P, (v, u) ∈ leα ∧ ∃ A ∈ Ant, (t, A) ∈ F_T ∧ ∃ w ∈ A, (v, w) ∈ leα`
  have hDisjA : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ s ∈ ρ 5, ∀ t ∈ ρ 5, s ⊆ t → ∀ u ∈ ρ 2, ZFSet.pair u (ρ 0) ∈ ρ 6 →
        ∃ v ∈ ρ 2, ZFSet.pair v u ∈ ρ 6 ∧
          ∃ A ∈ ρ 7, ZFSet.pair t A ∈ ρ 8 ∧ ∃ w ∈ A, ZFSet.pair v w ∈ ρ 6) :=
    PureDelta0.bex 5 (PureDelta0.ball 6 ((PureDelta0.subset 1 0).imp
      (PureDelta0.ball 4 ((PureDelta0.pair_mem 0 3 9).imp
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 10).and
          (PureDelta0.bex 11 ((PureDelta0.pair_mem 3 0 13).and
            (PureDelta0.bex 0 (PureDelta0.pair_mem 2 0 12))))))))))
  -- DisjB inside `∃ r`: `∃ t ∈ B, (∀ A ∈ Ant, (t, A) ∈ F_T → ∀ w ∈ A, ∀ v ∈ Pα.P,
  --   ¬ ((v, r) ∈ leα ∧ (v, w) ∈ leα)) ∧ ∀ n ∈ ω, ∀ b ∈ 2, (n, b) ∈ t →
  --   ∃ nb ∈ NB, nb = (n, b) ∧ ∃ q ∈ P₂.P, (nb, q) ∈ singMap ∧ (p, q) ∈ le₂`
  have hDisjB : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ t ∈ ρ 5,
        (∀ A ∈ ρ 7, ZFSet.pair t A ∈ ρ 8 → ∀ w ∈ A, ∀ v ∈ ρ 2,
          ¬ (ZFSet.pair v (ρ 0) ∈ ρ 6 ∧ ZFSet.pair v w ∈ ρ 6)) ∧
        (∀ n ∈ ρ 9, ∀ b ∈ ρ 10, ZFSet.pair n b ∈ t →
          ∃ nb ∈ ρ 11, nb = ZFSet.pair n b ∧ ∃ q ∈ ρ 12, ZFSet.pair nb q ∈ ρ 13 ∧
            ZFSet.pair (ρ 1) q ∈ ρ 14)) :=
    PureDelta0.bex 5
      ((PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 10).imp
        (PureDelta0.ball 0 (PureDelta0.ball 5
          (((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 1 10)).not))))).and
       (PureDelta0.ball 10 (PureDelta0.ball 12 ((PureDelta0.pair_mem 1 0 2).imp
         (PureDelta0.bex 14 ((PureDelta0.isPair 2 1 0).and
           (PureDelta0.bex 16 ((PureDelta0.pair_mem 1 0 18).and
             (PureDelta0.pair_mem 6 0 19)))))))))
  have hRaw := PureDelta0.bex 1 (hRestrDef.and (hDisjA.or hDisjB))
  have hD1 := hRaw.toDefinable1 (M := M.carrier)
    [Pα.P, α, aleph1In M.carrier, rndBinSeqs.{u}, Pα.le, antichainsIn M.carrier Pα, F_T,
      ZFSet.omega.{u}, zfNat.{u} 2, NB, P₂.P, singMap, P₂.le]
    (by simp [Pα.P_mem, hαM, h1M, hB, Pα.le_mem, hAntM, hFTM, hWM, hTwoM, hNBM,
      P₂.P_mem, hSingM, P₂.le_mem])
  -- Prove equivalence on `p ∈ P₂.P` via `restrict_mem_fsDomain`!
  let D' := ZFSet.sep (fun p => ∃ r ∈ Pα.P,
      ((∀ z ∈ r, z ∈ p ∧ ∃ γ ∈ α, ∃ ξ ∈ aleph1In M.carrier, z = ZFSet.pair γ ξ) ∧
       (∀ z ∈ p, (∃ γ ∈ α, ∃ ξ ∈ aleph1In M.carrier, z = ZFSet.pair γ ξ) → z ∈ r)) ∧
      ((∃ s ∈ rndBinSeqs.{u}, ∀ t ∈ rndBinSeqs.{u}, s ⊆ t → ∀ u ∈ Pα.P, ZFSet.pair u r ∈ Pα.le →
          ∃ v ∈ Pα.P, ZFSet.pair v u ∈ Pα.le ∧ ∃ A ∈ antichainsIn M.carrier Pα,
            ZFSet.pair t A ∈ F_T ∧ ∃ w ∈ A, ZFSet.pair v w ∈ Pα.le) ∨
       (∃ t ∈ rndBinSeqs.{u},
          (∀ A ∈ antichainsIn M.carrier Pα, ZFSet.pair t A ∈ F_T → ∀ w ∈ A, ∀ v ∈ Pα.P,
            ¬ (ZFSet.pair v r ∈ Pα.le ∧ ZFSet.pair v w ∈ Pα.le)) ∧
          (∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair n b ∈ t →
            ∃ nb ∈ NB, nb = ZFSet.pair n b ∧ ∃ q ∈ P₂.P, ZFSet.pair nb q ∈ singMap ∧
              ZFSet.pair p q ∈ P₂.le)))) P₂.P
  have hD'M : D' ∈ M.carrier := TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    P₂.P_mem
  have hEq : ZFSet.sep (fun p =>
      (∃ s ∈ rndBinSeqs.{u}, ∀ t ∈ rndBinSeqs.{u}, s ⊆ t →
        ∀ u ∈ Pα.P, Pα.Le u (restrict p α) →
          ∃ v ∈ Pα.P, Pα.Le v u ∧ ∃ w ∈ apply F_T t, Pα.Le v w) ∨
      (∃ t ∈ rndBinSeqs.{u},
        (∀ w ∈ apply F_T t, ∀ v ∈ Pα.P, ¬ (Pα.Le v (restrict p α) ∧ Pα.Le v w)) ∧
        ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair n b ∈ t →
          P₂.Le p (apply singMap (ZFSet.pair n b)))) P₂.P = D' := by
    ext p; rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hpP => ?_
    have hrP : restrict p α ∈ Pα.P := restrict_mem_fsDomain aleph2In_mem hαM hαSub hpP
    have hRestrIff : ∀ r, ((∀ z ∈ r, z ∈ p ∧ ∃ γ ∈ α, ∃ ξ ∈ aleph1In M.carrier,
        z = ZFSet.pair γ ξ) ∧
        (∀ z ∈ p, (∃ γ ∈ α, ∃ ξ ∈ aleph1In M.carrier, z = ZFSet.pair γ ξ) → z ∈ r)) ↔
        r = restrict p α := fun r => by
      have hpSub := ((mem_fsDomain aleph2In_mem).mp hpP).2.1
      constructor
      · rintro ⟨h1, h2⟩; ext z; constructor
        · intro hz; obtain ⟨hzp, γ, hγ, ξ, _, rfl⟩ := h1 z hz
          exact mem_restrict.mpr ⟨hzp, γ, hγ, ξ, rfl⟩
        · intro hz; obtain ⟨hzp, γ, hγ, ξ, rfl⟩ := mem_restrict.mp hz
          exact h2 _ hzp ⟨γ, hγ, ξ, (ZFSet.pair_mem_prod.mp (hpSub hzp)).2, rfl⟩
      · rintro rfl; exact ⟨fun z hz => let ⟨hzp, γ, hγ, ξ, hE⟩ := mem_restrict.mp hz
            ⟨hzp, γ, hγ, ξ, (ZFSet.pair_mem_prod.mp (hpSub (hE ▸ hzp))).2, hE⟩,
          fun z hzp ⟨γ, hγ, ξ, _, hE⟩ => mem_restrict.mpr ⟨hzp, γ, hγ, ξ, hE⟩⟩
    have hFTIff : ∀ t ∈ rndBinSeqs.{u}, ∀ A,
        (A ∈ antichainsIn M.carrier Pα ∧ ZFSet.pair t A ∈ F_T) ↔ A = apply F_T t := fun t ht A => by
      have hApp := pair_apply_mem (isFunction_of_isFunc hFTFunc)
        ((dom_eq_of_isFunc hFTFunc).symm ▸ ht)
      exact ⟨fun ⟨_, h⟩ => (isFunction_of_isFunc hFTFunc).2 _ _ _ h hApp,
        fun h => h ▸ ⟨apply_mem_codomain hFTFunc ht, hApp⟩⟩
    have hSingIff : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ∀ q,
        (∃ nb ∈ NB, nb = ZFSet.pair n b ∧ q ∈ P₂.P ∧ ZFSet.pair nb q ∈ singMap) ↔
        q = apply singMap (ZFSet.pair n b) := fun n hn b hb q => by
      have hnb : ZFSet.pair n b ∈ ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2) :=
        ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩
      have hApp := pair_apply_mem (isFunction_of_isFunc hSingFunc)
        ((dom_eq_of_isFunc hSingFunc).symm ▸ hnb)
      exact ⟨fun ⟨_, _, rfl, _, h⟩ => (isFunction_of_isFunc hSingFunc).2 _ _ _ h hApp,
        fun h => h ▸ ⟨_, hnb, rfl, apply_mem_codomain hSingFunc hnb, hApp⟩⟩
    constructor
    · intro h
      refine ⟨restrict p α, hrP, (hRestrIff _).mpr rfl, ?_⟩
      rcases h with ⟨s, hsB, hA⟩ | ⟨t, htB, hB1, hB2⟩
      · left; refine ⟨s, hsB, fun t htB hst u huP hur => ?_⟩
        obtain ⟨v, hvP, hvu, w, hwFT, hvw⟩ := hA t htB hst u huP hur
        exact ⟨v, hvP, hvu, apply F_T t, ((hFTIff t htB _).mpr rfl).1,
          ((hFTIff t htB _).mpr rfl).2, w, hwFT, hvw⟩
      · right; refine ⟨t, htB, fun A hAAnt htA w hwA v hvP =>
            hB1 w (((hFTIff t htB A).mp ⟨hAAnt, htA⟩) ▸ hwA) v hvP,
          fun n hn b hb hnbT => ?_⟩
        obtain ⟨nb, hnbNB, hnbEq, hqP, hnbQ⟩ := (hSingIff n hn b hb _).mpr rfl
        exact ⟨nb, hnbNB, hnbEq, _, hqP, hnbQ, hB2 n hn b hb hnbT⟩
    · rintro ⟨r, _, hR, hBody⟩
      rw [(hRestrIff r).mp hR] at hBody
      rcases hBody with ⟨s, hsB, hA⟩ | ⟨t, htB, hB1, hB2⟩
      · left; refine ⟨s, hsB, fun t htB hst u huP hur => ?_⟩
        obtain ⟨v, hvP, hvu, A, hAAnt, htA, w, hwA, hvw⟩ := hA t htB hst u huP hur
        exact ⟨v, hvP, hvu, w, ((hFTIff t htB A).mp ⟨hAAnt, htA⟩) ▸ hwA, hvw⟩
      · right; refine ⟨t, htB, fun w hw v hvP =>
            hB1 _ ((hFTIff t htB _).mpr rfl).1 ((hFTIff t htB _).mpr rfl).2 w hw v hvP,
          fun n hn b hb hnbT => ?_⟩
        obtain ⟨nb, hnbNB, hnbEq, q, hqP, hnbQ, hpq⟩ := hB2 n hn b hb hnbT
        exact ((hSingIff n hn b hb q).mp ⟨nb, hnbNB, hnbEq, hqP, hnbQ⟩) ▸ hpq
  dsimp only
  rw [hEq]
  exact hD'M

/-- Helper: insert tail coordinates `(seqα k, bitIdx(seqα k, ∅, t(k)))` for `N ≤ k < L`
into a condition `q₂` whose domain avoids `seqα k` for all `k ≥ N`. -/
private theorem fsRandom_cohen_extend_tail (M : CTM.{u})
    {book eBook bitIdx α seqα singMap q₂ t : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    (hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph2In M.carrier) seqα)
    (hSeqLt : ∀ m n : ℕ, m < n → apply seqα (zfNat.{u} m) ∈ apply seqα (zfNat.{u} n))
    (hSeqSub : ∀ n : ℕ, α ⊆ apply seqα (zfNat.{u} n))
    (hSingApp : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      apply singMap (ZFSet.pair n b) =
        {(ZFSet.pair (apply seqα n)
          (apply bitIdx (ZFSet.pair (apply seqα n) (ZFSet.pair ∅ b))))})
    (N L : ℕ) (htF : ZFSet.IsFunc (zfNat.{u} L) (zfNat.{u} 2) t)
    (hq₂P : q₂ ∈ fsDomain M.carrier (aleph2In M.carrier))
    (hq₂Fresh : ∀ k : ℕ, N ≤ k → apply seqα (zfNat.{u} k) ∉ dom q₂) :
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)
    ∃ q ∈ P₂.P, P₂.Le q q₂ ∧ restrict q α = restrict q₂ α ∧
      ∀ k : ℕ, N ≤ k → k < L → ∀ b ∈ zfNat.{u} 2, ZFSet.pair (zfNat.{u} k) b ∈ t →
        P₂.Le q (apply singMap (ZFSet.pair (zfNat.{u} k) b)) := by
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  have hBuild : ∀ m : ℕ, m ≤ L → ∃ q ∈ P₂.P, P₂.Le q q₂ ∧
      restrict q α = restrict q₂ α ∧
      (∀ k : ℕ, max N m ≤ k → apply seqα (zfNat.{u} k) ∉ dom q) ∧
      (∀ k : ℕ, N ≤ k → k < m → ∀ b ∈ zfNat.{u} 2, ZFSet.pair (zfNat.{u} k) b ∈ t →
        P₂.Le q (apply singMap (ZFSet.pair (zfNat.{u} k) b))) := by
    intro m
    induction m with
    | zero =>
      intro _; exact ⟨q₂, hq₂P, P₂.le_refl q₂ hq₂P, rfl,
        fun k hk => hq₂Fresh k (le_trans (le_max_left N 0) hk), fun k _ hk0 => by omega⟩
    | succ m ih =>
      intro hmL
      obtain ⟨q', hq'P, hq'q₂, hq'R, hq'Fr, hq'Bits⟩ := ih (Nat.le_of_succ_le hmL)
      by_cases hmN : m < N
      · exact ⟨q', hq'P, hq'q₂, hq'R, fun k hk => hq'Fr k (by omega),
          fun k hkN hkm => by omega⟩
      · obtain ⟨b₀, hmb₀, _⟩ := htF.2 (zfNat m) (zfNat_mem_iff.mpr hmL)
        have hb₀2 : b₀ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (htF.1 hmb₀)).2
        let γm := apply seqα (zfNat.{u} m)
        have hγm2 : γm ∈ aleph2In M.carrier := apply_mem_codomain hSeqFunc (zfNat_mem_omega m)
        let ξm := apply bitIdx (ZFSet.pair γm (ZFSet.pair ∅ b₀))
        have hξm1 : ξm ∈ aleph1In M.carrier := (hBitSpec γm hγm2 ∅ ZFSet.omega_zero b₀ hb₀2).1
        have hFrM : γm ∉ dom q' := hq'Fr m (by omega)
        obtain ⟨hqP, hqq', hqSing⟩ :=
          fsIter_insert_fresh_le M hBookM hBookFunc hAllGood hq'P hγm2 hξm1 hFrM
        have hγmNotα : γm ∉ α := fun hIn => ZFSet.mem_irrefl _ (hSeqSub m hIn)
        have hRestrIns : restrict (insert (ZFSet.pair γm ξm) q') α = restrict q' α := by
          ext z; constructor
          · intro hz; obtain ⟨hzI, a, ha, b, rfl⟩ := mem_restrict.mp hz
            rcases ZFSet.mem_insert_iff.mp hzI with hp | hzq'
            · exact (hγmNotα ((ZFSet.pair_inj.mp hp).1 ▸ ha)).elim
            · exact mem_restrict.mpr ⟨hzq', a, ha, b, rfl⟩
          · intro hz; obtain ⟨hzq', a, ha, b, rfl⟩ := mem_restrict.mp hz
            exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzq', a, ha, b, rfl⟩
        refine ⟨insert (ZFSet.pair γm ξm) q', hqP, P₂.le_trans hqq' hq'q₂,
          hRestrIns.trans hq'R, fun k hk hIn => ?_, fun k hkN hkm b hb hkb => ?_⟩
        · obtain ⟨y, hy⟩ := mem_dom.mp hIn
          rcases ZFSet.mem_insert_iff.mp hy with hp | hyq'
          · exact ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hSeqLt m k (by omega))
          · exact hq'Fr k (by omega) (mem_dom.mpr ⟨y, hyq'⟩)
        · rcases Nat.lt_succ_iff_lt_or_eq.mp hkm with hlt | rfl
          · exact P₂.le_trans hqq' (hq'Bits k hkN hlt b hb hkb)
          · have hbEq : b = b₀ := (isFunction_of_isFunc htF).2 _ _ _ hkb hmb₀
            subst hbEq; rw [hSingApp _ (zfNat_mem_omega k) _ hb]; exact hqSing
  obtain ⟨q₃, hq₃P, hq₃q₂, hq₃R, _, hq₃Bits⟩ := hBuild L le_rfl
  exact ⟨q₃, hq₃P, hq₃q₂, hq₃R, hq₃Bits⟩

/-- Helper: any finite-support condition `p ∈ fsDomain M ω₂^M` avoids `seqα k` for all
sufficiently large `k : ℕ`. -/
private theorem fsRandom_exists_bound_dom_seq {seqα p : ZFSet.{u}}
    (hSeqLt : ∀ m n : ℕ, m < n → apply seqα (zfNat.{u} m) ∈ apply seqα (zfNat.{u} n))
    (hpP : p ∈ fsDomain M (aleph2In M)) :
    ∃ N : ℕ, ∀ k : ℕ, N ≤ k → apply seqα (zfNat.{u} k) ∉ dom p := by
  obtain ⟨d, g, _, hgBij⟩ := ((mem_fsDomain aleph2In_mem).mp hpP).2.2.2
  classical
  let idx : Fin d → ℕ := fun i =>
    if h : ∃ k : ℕ, apply seqα (zfNat.{u} k) = apply g (zfNat.{u} i.val) then
      Classical.choose h
    else 0
  refine ⟨Finset.univ.sup idx + 1, fun k hk hIn => ?_⟩
  obtain ⟨x, hxD, hxg⟩ := hgBij.2.2 (apply seqα (zfNat.{u} k)) hIn
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega d) hxD)
  have hi : i < d := zfNat_mem_iff.mp hxD
  have hAppG : apply g (zfNat.{u} i) = apply seqα (zfNat.{u} k) :=
    apply_eq_of_mem (isFunction_of_isFunc hgBij.1.1) hxg
  have hExK : ∃ k' : ℕ, apply seqα (zfNat.{u} k') = apply g (zfNat.{u} i) := ⟨k, hAppG.symm⟩
  have hCh : apply seqα (zfNat.{u} (idx ⟨i, hi⟩)) = apply seqα (zfNat.{u} k) := by
    dsimp only [idx]; simp only [hExK, ↓reduceDIte]
    exact (Classical.choose_spec hExK).trans hAppG
  have hLtK : idx ⟨i, hi⟩ < k :=
    lt_of_le_of_lt (Finset.le_sup (f := idx) (Finset.mem_univ (⟨i, hi⟩ : Fin d))) hk
  exact ZFSet.mem_irrefl _ (hCh ▸ hSeqLt _ _ hLtK)

/-- Helper: density in `P₂` of the set `D` for `fsRandom_cohenReal_avoids_nwd`. -/
private theorem fsRandom_cohen_dense_set_isDense (M : CTM.{u})
    {book eBook bitIdx α seqα F_T singMap : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    (hα2 : α ∈ aleph2In M.carrier)
    (hSeqM : seqα ∈ M.carrier)
    (hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph2In M.carrier) seqα)
    (hSeqLt : ∀ m n : ℕ, m < n → apply seqα (zfNat.{u} m) ∈ apply seqα (zfNat.{u} n))
    (hSeqSub : ∀ n : ℕ, α ⊆ apply seqα (zfNat.{u} n))
    (hSingFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))
      (fsDomain M.carrier (aleph2In M.carrier)) singMap)
    (hSingApp : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      apply singMap (ZFSet.pair n b) =
        {(ZFSet.pair (apply seqα n)
          (apply bitIdx (ZFSet.pair (apply seqα n) (ZFSet.pair ∅ b))))}) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    P₂.IsDense (ZFSet.sep (fun p =>
      (∃ s ∈ rndBinSeqs.{u}, ∀ t ∈ rndBinSeqs.{u}, s ⊆ t →
        ∀ u ∈ Pα.P, Pα.Le u (restrict p α) →
          ∃ v ∈ Pα.P, Pα.Le v u ∧ ∃ w ∈ apply F_T t, Pα.Le v w) ∨
      (∃ t ∈ rndBinSeqs.{u},
        (∀ w ∈ apply F_T t, ∀ v ∈ Pα.P, ¬ (Pα.Le v (restrict p α) ∧ Pα.Le v w)) ∧
        ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair n b ∈ t →
          P₂.Le p (apply singMap (ZFSet.pair n b)))) P₂.P) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  dsimp only
  intro p hpP
  obtain ⟨N, hN⟩ := fsRandom_exists_bound_dom_seq hSeqLt hpP
  obtain ⟨K, hK, hpK⟩ := exists_generic M P₂ hpP
  let cK := fsRandomCohenReal bitIdx seqα (genericSet P₂ K)
  have hcKC := fsRandomCohenReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc hAllStageWith
    hAllGood hBitM hBitFunc hBitSpec hSeqM hSeqFunc hK
  have hcKF := ((mem_cantorRealsIn (M := (M.extend P₂ hK).carrier)).mp hcKC).2
  let s := restrict cK (zfNat.{u} N)
  have hsB : s ∈ rndBinSeqs.{u} := restrict_mem_rndBinSeqs_of_cantor hcKF N
  have hKLower : ∀ m : ℕ, m ≤ N → ∃ q ∈ K, P₂.Le q p ∧
      ∀ i : ℕ, i < m → ∀ b ∈ zfNat.{u} 2, ZFSet.pair (zfNat.{u} i) b ∈ s →
        P₂.Le q (apply singMap (ZFSet.pair (zfNat.{u} i) b)) := by
    intro m
    induction m with
    | zero => intro _; exact ⟨p, hpK, P₂.le_refl p hpP, fun i hi => (Nat.not_lt_zero i hi).elim⟩
    | succ m ih =>
      intro hmN
      obtain ⟨q', hq'K, hq'p, hq'All⟩ := ih (Nat.le_of_succ_le hmN)
      obtain ⟨b₀, hmb₀, _⟩ := hcKF.2 (zfNat m) (zfNat_mem_omega m)
      have hb₀2 : b₀ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hcKF.1 hmb₀)).2
      obtain ⟨_, _, _, _, _, hp', u, huKSet, huPair⟩ := ZFSet.mem_sep.mp hmb₀
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      have huK : u ∈ K := (mem_genericSet hK.toIsFilter.subset).mp huKSet
      have huP : u ∈ P₂.P := hK.toIsFilter.subset huK
      have huSing : P₂.Le u (apply singMap (ZFSet.pair (zfNat.{u} m) b₀)) := by
        rw [hSingApp _ (zfNat_mem_omega m) _ hb₀2]
        change ZFSet.pair u _ ∈ fsIterLe M.carrier book (aleph2In M.carrier)
        have hRefl := (fsIterLe_preorder_and_restrict (M := M.carrier) (book := book)
          (aleph2In M.carrier) hω2Ins).1 u huP
        rw [mem_fsIterLe_iff (fun _ h => h) h2M] at hRefl ⊢
        have hSingP : ({(ZFSet.pair (apply seqα (zfNat.{u} m))
            (apply bitIdx (ZFSet.pair (apply seqα (zfNat.{u} m)) (ZFSet.pair ∅ b₀))))} :
            ZFSet.{u}) ∈ P₂.P := by
          rw [← hSingApp _ (zfNat_mem_omega m) _ hb₀2]
          exact apply_mem_codomain hSingFunc (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, hb₀2⟩)
        refine ⟨huP, hSingP, fun a ha => ?_, fun β hβs hG' => ?_⟩
        · obtain ⟨_, hb⟩ := mem_dom.mp ha
          rw [(ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).1]; exact mem_dom.mpr ⟨_, huPair⟩
        · obtain ⟨_, hb⟩ := mem_dom.mp hβs
          have hβEq := (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).1
          subst hβEq
          have huFn := ((mem_fsDomain h2M).mp huP).2.2.1
          have hSingFn := ((mem_fsDomain h2M).mp hSingP).2.2.1
          have hAppEq : apply ({(ZFSet.pair (apply seqα (zfNat.{u} m))
              (apply bitIdx (ZFSet.pair (apply seqα (zfNat.{u} m)) (ZFSet.pair ∅ b₀))))} :
              ZFSet.{u}) (apply seqα (zfNat.{u} m)) = apply u (apply seqα (zfNat.{u} m)) :=
            (apply_eq_of_mem hSingFn (ZFSet.mem_singleton.mpr rfl)).trans
              (apply_eq_of_mem huFn huPair).symm
          rw [hAppEq]; exact hRefl.2.2.2 _ (mem_dom.mpr ⟨_, huPair⟩) hG'
      obtain ⟨q, hqK, hqq', hqu⟩ := hK.toIsFilter.directed hq'K huK
      refine ⟨q, hqK, P₂.le_trans hqq' hq'p, fun i hi b hb hib => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
      · exact P₂.le_trans hqq' (hq'All i hlt b hb hib)
      · have hbEq : b = b₀ := (isFunction_of_isFunc hcKF).2 _ _ _ (mem_restrict.mp hib).1 hmb₀
        exact hbEq ▸ P₂.le_trans hqu huSing
  obtain ⟨q₀', hq₀'K, hq₀'p, hq₀'Bits⟩ := hKLower N le_rfl
  let αN := apply seqα (zfNat.{u} N)
  have hαN2 : αN ∈ aleph2In M.carrier := apply_mem_codomain hSeqFunc (zfNat_mem_omega N)
  have hαNM : αN ∈ M.carrier := TransitiveModel.trans h2M hαN2
  have hαNSub : αN ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hαN2 hγ
  have hαNIns : αN ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαN2
  let q₀ := restrict q₀' αN
  have hq₀P : q₀ ∈ fsDomain M.carrier αN :=
    restrict_mem_fsDomain h2M hαNM hαNSub (hK.toIsFilter.subset hq₀'K)
  have hq₀pN : ZFSet.pair q₀ (restrict p αN) ∈ fsIterLe M.carrier book αN :=
    fsIter_le_restrict hω2Ins hαNIns hαNSub hq₀'p
  have hSingInN : ∀ i : ℕ, i < N → ∀ b ∈ zfNat.{u} 2,
      apply singMap (ZFSet.pair (zfNat.{u} i) b) ∈ fsDomain M.carrier αN := fun i hi b hb => by
    have hSingP := apply_mem_codomain hSingFunc (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, hb⟩)
    refine (mem_fsDomain_iff_dom_subset hαNM h2M hαNSub).mpr ⟨hSingP, fun γ hγ => ?_⟩
    rw [hSingApp _ (zfNat_mem_omega i) _ hb] at hγ
    obtain ⟨_, hM⟩ := mem_dom.mp hγ
    rw [(ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hM)).1]; exact hSeqLt i N hi
  have hq₀Bits : ∀ i : ℕ, i < N → ∀ b ∈ zfNat.{u} 2, ZFSet.pair (zfNat.{u} i) b ∈ s →
      ZFSet.pair q₀ (apply singMap (ZFSet.pair (zfNat.{u} i) b)) ∈
        fsIterLe M.carrier book αN := fun i hi b hb hib => by
    have hLe := fsIter_le_restrict hω2Ins hαNIns hαNSub (hq₀'Bits i hi b hb hib)
    rwa [restrict_eq_self_of_mem_fsDomain hαNM (hSingInN i hi b hb)] at hLe
  by_cases hCaseA : ∀ t ∈ rndBinSeqs.{u}, s ⊆ t → ∀ u ∈ Pα.P, Pα.Le u (restrict q₀ α) →
      ∃ v ∈ Pα.P, Pα.Le v u ∧ ∃ w ∈ apply F_T t, Pα.Le v w
  · obtain ⟨hq₂P, hq₂R, _, hq₂p⟩ :=
      fsIter_compat_of_le_restrict hω2Ins hαNIns hαNSub hpP hq₀P hq₀pN
    have hRestrEq : restrict (q₀ ∪ (p \ restrict p αN)) α = restrict q₀ α := by
      rw [← restrict_restrict_of_subset (hSeqSub N), hq₂R]
    exact ⟨q₀ ∪ (p \ restrict p αN), ZFSet.mem_sep.mpr ⟨hq₂P, Or.inl ⟨s, hsB,
      hRestrEq.symm ▸ hCaseA⟩⟩, hq₂p⟩
  · push Not at hCaseA
    obtain ⟨t, htB, hst, u, huP, huq₀, hIncomp⟩ := hCaseA
    obtain ⟨hq₁P, hq₁R, _, hq₁q₀⟩ :=
      fsIter_compat_of_le_restrict hαNIns hαIns (hSeqSub N) hq₀P huP huq₀
    let q₁ := u ∪ (q₀ \ restrict q₀ α)
    have hq₁pN : ZFSet.pair q₁ (restrict p αN) ∈ fsIterLe M.carrier book αN :=
      (fsIterLe_preorder_and_restrict (M := M.carrier) (book := book) αN hαNIns).2.1
        _ _ _ hq₁q₀ hq₀pN
    obtain ⟨hq₂P, hq₂R, hq₂q₁, hq₂p⟩ :=
      fsIter_compat_of_le_restrict hω2Ins hαNIns hαNSub hpP hq₁P hq₁pN
    let q₂ := q₁ ∪ (p \ restrict p αN)
    have hq₂Fresh : ∀ k : ℕ, N ≤ k → apply seqα (zfNat.{u} k) ∉ dom q₂ := by
      intro k hk hIn
      obtain ⟨y, hy⟩ := mem_dom.mp hIn
      rcases ZFSet.mem_union.mp hy with hy1 | hy2
      · have hkαN : apply seqα (zfNat.{u} k) ∈ αN :=
          ((mem_fsDomain_iff_dom_subset hαNM h2M hαNSub).mp hq₁P).2 (mem_dom.mpr ⟨y, hy1⟩)
        rcases Nat.lt_or_eq_of_le hk with hlt | rfl
        · have hkOrd := isOrdinal_aleph2In.mem (apply_mem_codomain hSeqFunc (zfNat_mem_omega k))
          exact ZFSet.mem_irrefl _ (hkOrd.isTransitive _ (hSeqLt N k hlt) hkαN)
        · exact ZFSet.mem_irrefl _ hkαN
      · exact hN k hk (mem_dom.mpr ⟨y, (ZFSet.mem_sdiff.mp hy2).1⟩)
    obtain ⟨LW, hLW, htF⟩ := mem_finSeqs.mp htB
    obtain ⟨L, rfl⟩ := mem_omega_iff.mp hLW
    obtain ⟨q₃, hq₃P, hq₃q₂, hq₃R, hq₃High⟩ :=
      fsRandom_cohen_extend_tail M hBookM hBookFunc hAllGood hBitSpec hSeqFunc hSeqLt hSeqSub
        hSingApp N L htF hq₂P hq₂Fresh
    have hRestr3 : restrict q₃ α = u := by
      rw [hq₃R, ← restrict_restrict_of_subset (hSeqSub N), hq₂R, hq₁R]
    refine ⟨q₃, ZFSet.mem_sep.mpr ⟨hq₃P, Or.inr ⟨t, htB, fun w hw v hv ⟨hvr, hvw⟩ =>
        hIncomp v hv (hRestr3 ▸ hvr) w hw hvw, fun nW hnW b hb hnbT => ?_⟩⟩,
      P₂.le_trans hq₃q₂ hq₂p⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    have hkL : k < L := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (htF.1 hnbT)).1
    by_cases hkN : k < N
    · have hsK : ZFSet.pair (zfNat.{u} k) b ∈ s := by
        obtain ⟨b', hkb', _⟩ := hcKF.2 (zfNat k) (zfNat_mem_omega k)
        have hkb'S : ZFSet.pair (zfNat.{u} k) b' ∈ s :=
          mem_restrict.mpr ⟨hkb', zfNat k, zfNat_mem_iff.mpr hkN, b', rfl⟩
        exact ((isFunction_of_isFunc htF).2 _ _ _ hnbT (hst hkb'S)) ▸ hkb'S
      have hq₁Sing : ZFSet.pair q₁ (apply singMap (ZFSet.pair (zfNat.{u} k) b)) ∈
          fsIterLe M.carrier book αN :=
        (fsIterLe_preorder_and_restrict (M := M.carrier) (book := book) αN hαNIns).2.1
          _ _ _ hq₁q₀ (hq₀Bits k hkN b hb hsK)
      have hq₁Sing2 : P₂.Le q₁ (apply singMap (ZFSet.pair (zfNat.{u} k) b)) :=
        (fsIter_le_iff_of_mem hω2Ins hαNIns hαNSub hq₁P (hSingInN k hkN b hb)).mpr hq₁Sing
      exact P₂.le_trans hq₃q₂ (P₂.le_trans hq₂q₁ hq₁Sing2)
    · exact hq₃High k (Nat.le_of_not_lt hkN) hkL b hb hnbT

/-- Helper: `fsRandomCohenReal bitIdx seqα (genericSet P₂ G)` avoids every nowhere-dense tree
`T ∈ M[G_α]`. -/
private theorem fsRandom_cohenReal_avoids_nwd (M : CTM.{u})
    {book eBook bitIdx α seqα : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    (hα2 : α ∈ aleph2In M.carrier)
    (hSeqM : seqα ∈ M.carrier)
    (hSeqFunc : ZFSet.IsFunc ZFSet.omega.{u} (aleph2In M.carrier) seqα)
    (hSeqLt : ∀ m n : ℕ, m < n → apply seqα (zfNat.{u} m) ∈ apply seqα (zfNat.{u} n))
    (hSeqSub : ∀ n : ℕ, α ⊆ apply seqα (zfNat.{u} n))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
      (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
    ∀ T ∈ (M.extend Pα hGα).carrier, IsNowhereDenseTree T →
      ¬ InTreeBody (fsRandomCohenReal bitIdx seqα (genericSet P₂ G)) T := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hαSub : α ⊆ aleph2In M.carrier := fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  obtain ⟨singMap, hSingM, hSingFunc, hSingApp⟩ :=
    exists_fsRandom_singMap hBitM hBitFunc hSeqM hSeqFunc
  dsimp only
  intro T hTMGα hTNwd
  obtain ⟨τ, hτM, hτName, hTEq⟩ := hTMGα
  obtain ⟨F_T, hFTFuns, _, hFTIff⟩ := ccc_nice_antichain_map M Pα rndBinSeqs_mem hτM hτName
  let D := ZFSet.sep (fun p =>
      (∃ s ∈ rndBinSeqs.{u}, ∀ t ∈ rndBinSeqs.{u}, s ⊆ t →
        ∀ u ∈ Pα.P, Pα.Le u (restrict p α) →
          ∃ v ∈ Pα.P, Pα.Le v u ∧ ∃ w ∈ apply F_T t, Pα.Le v w) ∨
      (∃ t ∈ rndBinSeqs.{u},
        (∀ w ∈ apply F_T t, ∀ v ∈ Pα.P, ¬ (Pα.Le v (restrict p α) ∧ Pα.Le v w)) ∧
        ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, ZFSet.pair n b ∈ t →
          P₂.Le p (apply singMap (ZFSet.pair n b)))) P₂.P
  have hDM : D ∈ M.carrier :=
    fsRandom_cohen_dense_set_mem M hBookM hBookFunc hα2 hFTFuns hSingM hSingFunc
  have hDDense : P₂.IsDense D :=
    fsRandom_cohen_dense_set_isDense M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
      hBitM hBitFunc hBitSpec hα2 hSeqM hSeqFunc hSeqLt hSeqSub hSingFunc hSingApp
  -- Meet `D` with `G`, refute Disjunct (a), and extract `t ⊆ c ∧ t ∉ T` from Disjunct (b).
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D hDM hDDense
  have hpR_Gα : restrict p α ∈ Gα :=
    (b3_fsIter_stage_filter_basic M hBookM hBookFunc hα2 (hAllGood α hα2) hG).2.2.2.2.2 p hpG
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨s, hsB, hCaseA⟩ | ⟨t, htB, hB1, hB2⟩
  · -- Disjunct (a) contradicts `IsNowhereDenseTree T`.
    exfalso
    obtain ⟨t, htB, hst, htNotT⟩ := hTNwd.2 s hsB
    let Et := ZFSet.sep (fun v => (∃ w ∈ apply F_T t, Pα.Le v w) ∨
        ∀ x ∈ Pα.P, ¬ (Pα.Le x v ∧ Pα.Le x (restrict p α))) Pα.P
    have hEtM : Et ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ w ∈ ρ 1, ZFSet.pair (ρ 0) w ∈ ρ 2) ∨
          (∀ x ∈ ρ 3, ¬ (ZFSet.pair x (ρ 0) ∈ ρ 2 ∧ ZFSet.pair x (ρ 4) ∈ ρ 2))) :=
        (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
          (PureDelta0.ball 3 (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 5 3)).not))
      have hFTtM : apply F_T t ∈ M.carrier :=
        TransitiveModel.trans (antichainsIn_mem Pα)
          (apply_mem_codomain ((TransitiveModel.mem_funsIn rndBinSeqs_mem
            (antichainsIn_mem Pα)).mp hFTFuns).2 htB)
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [apply F_T t, Pα.le, Pα.P, restrict p α]
        (by simp [hFTtM, Pα.le_mem, Pα.P_mem,
          TransitiveModel.trans Pα.P_mem (hGα.toIsFilter.subset hpR_Gα)])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ForcingPoset.Le]) Pα.P_mem
    have hEtDense : Pα.IsDense Et := by
      intro u huP
      by_cases hCmp : ∃ x ∈ Pα.P, Pα.Le x u ∧ Pα.Le x (restrict p α)
      · obtain ⟨x, hxP, hxu, hxr⟩ := hCmp
        obtain ⟨v, hvP, hvx, w, hwFT, hvw⟩ := hCaseA t htB hst x hxP hxr
        exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, Or.inl ⟨w, hwFT, hvw⟩⟩, Pα.le_trans hvx hxu⟩
      · push Not at hCmp
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr fun x hx ⟨h1, h2⟩ => hCmp x hx h1 h2⟩,
          Pα.le_refl u huP⟩
    obtain ⟨v, hvGα, hvEt⟩ := hGα.meets_dense Et hEtM hEtDense
    rcases (ZFSet.mem_sep.mp hvEt).2 with ⟨w, hwFT, hvw⟩ | hIncomp
    · have hAnt : apply F_T t ∈ antichainsIn M.carrier Pα :=
        apply_mem_codomain ((TransitiveModel.mem_funsIn rndBinSeqs_mem
          (antichainsIn_mem Pα)).mp hFTFuns).2 htB
      have hwP : w ∈ Pα.P := ((mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hAnt).2.1 hwFT
      have hwGα : w ∈ Gα := hGα.toIsFilter.upward hvGα hwP hvw
      exact htNotT (hTEq.symm ▸ (hFTIff t htB Gα hGα).mpr ⟨w, hwFT, hwGα⟩)
    · obtain ⟨x, hxGα, hxv, hxr⟩ := hGα.toIsFilter.directed hvGα hpR_Gα
      exact hIncomp x (hGα.toIsFilter.subset hxGα) ⟨hxv, hxr⟩
  · -- Disjunct (b) gives `t ⊆ c` and `t ∉ T`.
    intro hInBody
    have htSubC : t ⊆ fsRandomCohenReal bitIdx seqα (genericSet P₂ G) := by
      intro z hzt
      obtain ⟨LW, hLW, htF⟩ := mem_finSeqs.mp htB
      obtain ⟨n, hnL, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hzt)
      have hnW : n ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hLW hnL
      have hpSing := hB2 n hnW b hb2 hzt
      have hSingP : apply singMap (ZFSet.pair n b) ∈ P₂.P :=
        apply_mem_codomain hSingFunc (ZFSet.pair_mem_prod.mpr ⟨hnW, hb2⟩)
      have hSingG : apply singMap (ZFSet.pair n b) ∈ G := hG.toIsFilter.upward hpG hSingP hpSing
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hb2⟩, n, hnW, b, hb2, rfl,
        apply singMap (ZFSet.pair n b), (mem_genericSet hG.toIsFilter.subset).mpr hSingG, ?_⟩
      rw [hSingApp n hnW b hb2]; exact ZFSet.mem_singleton.mpr rfl
    have htInT : t ∈ T := hInBody t htB htSubC
    obtain ⟨w, hwFT, hwGα⟩ := (hFTIff t htB Gα hGα).mp (hTEq ▸ htInT)
    obtain ⟨v, hvGα, hvr, hvw⟩ := hGα.toIsFilter.directed hpR_Gα hwGα
    exact hB1 w hwFT v (hGα.toIsFilter.subset hvGα) ⟨hvr, hvw⟩

/-- **Meagre covering fails to be `ℵ₁` (`cov(ℳ) > ℵ₁`)** in FS-iterated random forcing:
any family `ℱ` of `≤ ℵ₁` nowhere-dense trees in `M[G]` is absorbed into `M[G_α]`, and the
`ω`-sequence of 0-th bits of the next `ω` random reals avoids every `T ∈ ℱ`. -/
theorem fsRandom_not_meagreCoveringEqAleph1In (M : CTM.{u})
    {book eBook bitIdx : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ MeagreCoveringEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  rintro ⟨ℱ, hℱMG, hℱInj, hℱNwd, hℱCov⟩
  have hBInj1 : HasInjectionIn M.carrier rndBinSeqs.{u} (aleph1In M.carrier) :=
    hasInjectionIn_trans rndBinSeqs_mem TransitiveModel.omega_mem aleph1In_mem
      (isCountableIn_rndBinSeqs (M := M.carrier))
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In)
  have hℱSubPow : ℱ ⊆ TransitiveModel.powersetIn MG rndBinSeqs.{u} := fun T hT =>
    (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr
      ⟨TransitiveModel.trans hℱMG hT, (hℱNwd T hT).1⟩
  obtain ⟨α, hα2, hℱInα⟩ := fsIter_aleph1_subset_stage M hBookM hBookFunc rndBinSeqs_mem hBInj1 hG
    hℱMG hℱSubPow hℱInj
  obtain ⟨seqα, hSeqM, hSeqFunc, _, _, hSeqLt, hSeqSub⟩ := exists_fsRandom_succSeq hα2
  have hcC := fsRandomCohenReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc hAllStageWith
    hAllGood hBitM hBitFunc hBitSpec hSeqM hSeqFunc hG
  obtain ⟨T, hTℱ, hcT⟩ := hℱCov _ hcC
  exact fsRandom_cohenReal_avoids_nwd M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
    hBitM hBitFunc hBitSpec hα2 hSeqM hSeqFunc hSeqLt hSeqSub hG T (hℱInα T hTℱ) (hℱNwd T hTℱ) hcT

/-- **Dominating number exceeds `ℵ₁` (`𝔡 > ℵ₁`)** in FS-iterated random forcing. -/
theorem fsRandom_not_dominatingNumberEqAleph1In (M : CTM.{u})
    {book eBook bitIdx : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ DominatingNumberEqAleph1In (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := fun hD =>
  fsRandom_not_meagreCoveringEqAleph1In M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
    hBitM hBitFunc hBitSpec hG (dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hD)

/-- **No Sierpiński set** in FS-iterated random forcing. -/
theorem fsRandom_not_existsSierpinskiSetIn (M : CTM.{u})
    {book eBook bitIdx : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ ExistsSierpinskiSetIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier := fun hS =>
  fsRandom_not_meagreCoveringEqAleph1In M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
    hBitM hBitFunc hBitSpec hG (existsSierpinskiSetIn_implies_meagreCoveringEqAleph1In hS)

end FSRandomCichon

end TopologyByExample.Forcing
