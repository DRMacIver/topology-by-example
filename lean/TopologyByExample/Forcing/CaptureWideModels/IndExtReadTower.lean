/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtReadMatches
public import TopologyByExample.Forcing.CaptureTheta.FanReadLift
public import TopologyByExample.Forcing.CaptureFinal.FinalCutHelpers
public import TopologyByExample.Forcing.PPoint.Recursion
public import TopologyByExample.Forcing.CaptureWideModels.BorelCodeLift

/-!
# Pure-`Δ₀` `GoodCodeDec`, `readMatches_of_tower`, and `fanTrace_of_readMatches`

Extends `IndExtReadMatches` with unconditional tower-level reading and
elementary ultrafilter trace agreement (no `ReadMatches` or `hTrace` field
needed on `IndExtState`):

1. `evalNicePair` & `mem_evalNicePair_iff_forcesInNice`: evaluating nice names
   `R ⊆ B × P₀.P` directly against `G₀`.
2. `IsCodeRankNice` & `hasEval_of_isCodeRankNice`: purely bounded `Δ₀`
   witness that a nice code name admits a well-founded evaluation ranked into
   `aleph1In M` in `M[G₀]` (via `PPoint.Recursion.exists_recursion_of_definable`).
3. `exists_goodCodeDec_in_N`: reflects `(C_nice, rk_nice, Hpos, Hneg)` into
   `N` from `TowerRO.read_cond` + `hasEval_countable_rank` +
   `ccc_preserves_aleph1` with zero `ForcesMemRel` for `HasEval`.
4. `readMatches_of_tower` & `fanTrace_of_readMatches`: proves
   `q ∈ G_x ↔ evalCodeOn W₀ n C x` for every `q ∈ (S.iters n).poset.P ∩ N`,
   and elementary trace agreement for `liftUltraOfPairs` ultrafilters.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition Tools

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 6. Pure-`Δ₀` `IsCodeRankNice`, `GoodCodeDec`, and `readMatches_of_tower` -/

/-- Direct evaluation of a nice `P₀`-name `R ⊆ B × P₀.P` against a filter `G₀`. -/
def evalNicePair (G₀ : Set ZFSet.{u}) (B R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u ↦ ∃ w ∈ G₀, ZFSet.pair u w ∈ R) B

/-- Membership in `evalNicePair`. -/
theorem mem_evalNicePair {G₀ : Set ZFSet.{u}} {B R u : ZFSet.{u}} :
    u ∈ evalNicePair G₀ B R ↔ u ∈ B ∧ ∃ w ∈ G₀, ZFSet.pair u w ∈ R :=
  ZFSet.mem_sep

/-- For a full `M`-generic `G₀`, `u ∈ evalNicePair G₀ B R ↔ ∃ p ∈ G₀, ForcesInNice P₀ R p u`
whenever `u ∈ B`, `B ∈ M`, `R ∈ M`, and `R ⊆ B × P₀.P`. -/
theorem mem_evalNicePair_iff_forcesInNice {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₀ : ForcingPoset M} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀)
    {B R u : ZFSet.{u}} (hBm : B ∈ M) (hRm : R ∈ M)
    (hR : R ⊆ ZFSet.prod B P₀.P) (hu : u ∈ B) :
    u ∈ evalNicePair G₀ B R ↔ ∃ p ∈ G₀, ForcesInNice P₀ R p u := by
  constructor
  · intro h
    obtain ⟨_, w, hwG, hpair⟩ := mem_evalNicePair.mp h
    have hwP := (ZFSet.pair_mem_prod.mp (hR hpair)).2
    exact ⟨w, hwG, hwP, fun q hq hqw ↦ ⟨q, hq, P₀.le_refl q hq, w, hwP, hqw, hpair⟩⟩
  · rintro ⟨p, hpG, _, hden⟩
    let D := ZFSet.sep (fun q ↦ (∃ w ∈ P₀.P, P₀.Le q w ∧ ZFSet.pair u w ∈ R) ∨
        ¬ P₀.Compat q p) P₀.P
    have hD_def : Definable1 M fun q ↦
        (∃ w ∈ P₀.P, P₀.Le q w ∧ ZFSet.pair u w ∈ R) ∨ ¬ P₀.Compat q p := by
      have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := hRm
      have _ : u ∈ M := TransitiveModel.trans hBm hu
      have _ : p ∈ M := TransitiveModel.trans P₀.P_mem (hG₀.subset hpG)
      have hle := CapturePatterns.le_def P₀
      unfold ForcingPoset.Compat
      zfdef [hle]
    have hD_dense : P₀.IsDense D := fun q hq ↦ by
      by_cases hc : P₀.Compat q p
      · obtain ⟨w, hw, hwq, hwp⟩ := hc
        obtain ⟨q', hq', hq'w, v, hv, hq'v, hmem⟩ := hden w hw hwp
        exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inl ⟨v, hv, hq'v, hmem⟩⟩, hq'w.trans hwq⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr hc⟩, P₀.le_refl q hq⟩
    obtain ⟨q, hqG, hqD⟩ := hG₀.meets_dense D (sep_mem_of_definable hD_def P₀.P_mem) hD_dense
    rcases (ZFSet.mem_sep.mp hqD).2 with ⟨v, hv, hqv, hmem⟩ | hnc
    · exact mem_evalNicePair.mpr ⟨hu, v, hG₀.upward hqG hv hqv, hmem⟩
    · exact (hnc (hG₀.compat hqG hpG)).elim

/-- `evalNicePair G₀ B R ∈ M[G₀]` when `B, R ∈ M`. -/
theorem evalNicePair_mem_ext {M : CTM.{u}} {P₀ : ForcingPoset M.carrier}
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀)
    {B R : ZFSet.{u}} (hBm : B ∈ M.carrier) (hRm : R ∈ M.carrier) :
    evalNicePair G₀ B R ∈ (M.extend P₀ hG₀).carrier := by
  let W₀ := (M.extend P₀ hG₀).carrier
  let gName := gDot P₀.P P₀.one
  have hgName_m : gName ∈ M.carrier := gDot_mem P₀
  have hgName_is : IsName P₀.P gName := isName_gDot P₀.one_mem_P
  have hg_mem : val G₀ gName ∈ W₀ := ⟨gName, hgName_m, hgName_is, rfl⟩
  have hmem_g : ∀ w, w ∈ val G₀ gName ↔ w ∈ G₀ := fun w ↦ by
    constructor
    · intro h
      obtain ⟨σ, p, hσp, hpG, rfl⟩ := mem_val.mp h
      obtain ⟨p', _, heq⟩ := mem_gDot.mp hσp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      rwa [val_check hG₀.one_mem p]
    · intro hwG
      exact mem_val.mpr ⟨check P₀.one w, w, mem_gDot.mpr ⟨w, hG₀.subset hwG, rfl⟩,
        hwG, val_check hG₀.one_mem w⟩
  have hsub := subset_genericExtension P₀ hG₀.one_mem
  have heq : evalNicePair G₀ B R = ZFSet.sep (fun u ↦ ∃ w ∈ val G₀ gName, ZFSet.pair u w ∈ R) B :=
    ZFSet.ext fun u ↦ by simp only [evalNicePair, ZFSet.mem_sep, hmem_g]
  rw [heq]
  have _ : B ∈ W₀ := hsub hBm
  have _ : R ∈ W₀ := hsub hRm
  have _ := hg_mem
  exact sep_mem_of_definable (by zfdef) (hsub hBm)

/-- Purely bounded `Δ₀` witness asserting that `C_nice` is a deterministic code
below `p` ranked into `aleph1In M` by the nice name `rk_nice`. -/
def IsCodeRankNice {M : Set ZFSet.{u}} [TransitiveModel M] (P₀ : ForcingPoset M)
    (n : ℕ) (C_nice rk_nice p : ZFSet.{u}) : Prop :=
  p ∈ P₀.P ∧
  C_nice ⊆ ZFSet.prod (codeBase (zfNat n)) P₀.P ∧
  rk_nice ⊆ ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega.{u}) (aleph1In M)) P₀.P ∧
  (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ l₁ ∈ codeLabel (zfNat n), ∀ l₂ ∈ codeLabel (zfNat n),
    ∀ q ∈ P₀.P, P₀.Le q p →
      ForcesInNice P₀ C_nice q (ZFSet.pair t l₁) →
      ForcesInNice P₀ C_nice q (ZFSet.pair t l₂) → l₁ = l₂) ∧
  (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ β₁ ∈ aleph1In M, ∀ β₂ ∈ aleph1In M,
    ∀ q ∈ P₀.P, P₀.Le q p →
      ForcesInNice P₀ rk_nice q (ZFSet.pair t β₁) →
      ForcesInNice P₀ rk_nice q (ZFSet.pair t β₂) → β₁ = β₂) ∧
  (∀ q ∈ P₀.P, P₀.Le q p → ∃ q' ∈ P₀.P, P₀.Le q' q ∧
    ∃ β ∈ aleph1In M, ForcesInNice P₀ rk_nice q' (ZFSet.pair ∅ β)) ∧
  (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ β ∈ aleph1In M, ∀ q ∈ P₀.P, P₀.Le q p →
    ForcesInNice P₀ rk_nice q (ZFSet.pair t β) →
    ∃ q' ∈ P₀.P, P₀.Le q' q ∧
      ((∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ForcesInNice P₀ C_nice q'
            (ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))))) ∨
       (ForcesInNice P₀ C_nice q' (ZFSet.pair t (zfNat 0)) ∧
          ∃ γ ∈ β, ForcesInNice P₀ rk_nice q' (ZFSet.pair (snocSeq t (zfNat 0)) γ)) ∨
       (ForcesInNice P₀ C_nice q' (ZFSet.pair t (zfNat 1)) ∧
          ∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ P₀.P, P₀.Le r q' →
            ∃ r' ∈ P₀.P, P₀.Le r' r ∧
              ∃ γ ∈ β, ForcesInNice P₀ rk_nice r' (ZFSet.pair (snocSeq t k) γ))))

set_option linter.longDeclaration false in
/-- From `IsCodeRankNice P₀ n C_nice rk_nice p` and `p ∈ G₀`, build a genuine
`HasEval` witness in `W₀ = M[G₀]` for `evalNicePair G₀ (codeBase (zfNat n)) C_nice`. -/
theorem hasEval_of_isCodeRankNice {M : CTM.{u}} {P₀ : ForcingPoset M.carrier}
    {n : ℕ} {C_nice rk_nice p : ZFSet.{u}} {G₀ : Set ZFSet.{u}}
    (hG₀ : IsGeneric P₀ G₀) (hpG : p ∈ G₀)
    (hCm : C_nice ∈ M.carrier) (hrkm : rk_nice ∈ M.carrier)
    (hRN : IsCodeRankNice P₀ n C_nice rk_nice p) :
    ∃ A ∈ (M.extend P₀ hG₀).carrier,
      HasEval (M.extend P₀ hG₀).carrier (cantorRealsIn (M.extend P₀ hG₀).carrier) (zfNat n)
        (evalNicePair G₀ (codeBase (zfNat n)) C_nice) A := by
  let W₀ := (M.extend P₀ hG₀).carrier
  let α := aleph1In M.carrier
  let B_C := codeBase (zfNat n)
  let B_r := ZFSet.prod (finSeqs ZFSet.omega.{u}) α
  let C := evalNicePair G₀ B_C C_nice
  let rk := evalNicePair G₀ B_r rk_nice
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ M.carrier := TransitiveModel.trans omega_mem hnw
  have hBCm : B_C ∈ M.carrier := codeBase_mem hnv
  have hBrm : B_r ∈ M.carrier := prod_mem (finSeqs_mem_of_mem omega_mem) aleph1In_mem
  have hC_sub : C ⊆ B_C := ZFSet.sep_subset
  have hrk_sub : rk ⊆ B_r := ZFSet.sep_subset
  have hC_mem : C ∈ W₀ := evalNicePair_mem_ext hG₀ hBCm hCm
  have hrk_mem : rk ∈ W₀ := evalNicePair_mem_ext hG₀ hBrm hrkm
  have hα_mem : α ∈ W₀ := subset_genericExtension P₀ hG₀.one_mem aleph1In_mem
  have hα_ord : α.IsOrdinal := isOrdinal_aleph1In
  obtain ⟨hpP, hC_rsub, hrk_rsub, hC_det, hrk_det, hroot_den, hstep_den⟩ := hRN
  have hC_isDet : IsDetCode C := fun t l₁ l₂ h₁ h₂ ↦ by
    obtain ⟨ht₁, hl₁⟩ := ZFSet.pair_mem_prod.mp (hC_sub h₁)
    obtain ⟨_, hl₂⟩ := ZFSet.pair_mem_prod.mp (hC_sub h₂)
    obtain ⟨p₁, hp₁G, hF₁⟩ := (mem_evalNicePair_iff_forcesInNice hG₀ hBCm hCm hC_rsub
      (hC_sub h₁)).mp h₁
    obtain ⟨p₂, hp₂G, hF₂⟩ := (mem_evalNicePair_iff_forcesInNice hG₀ hBCm hCm hC_rsub
      (hC_sub h₂)).mp h₂
    obtain ⟨q₁, hq₁G, hq₁1, hq₁2⟩ := hG₀.directed hp₁G hp₂G
    obtain ⟨q, hqG, hqq₁, hqp⟩ := hG₀.directed hq₁G hpG
    exact hC_det t ht₁ l₁ hl₁ l₂ hl₂ q (hG₀.subset hqG) hqp
      (hF₁.mono (hG₀.subset hqG) (hqq₁.trans hq₁1))
      (hF₂.mono (hG₀.subset hqG) (hqq₁.trans hq₁2))
  have hrk_fun : IsFunction rk := by
    refine ⟨fun z hz ↦ let ⟨t, _, β, _, he⟩ := ZFSet.mem_prod.mp (hrk_sub hz); ⟨t, β, he⟩,
      fun t β₁ β₂ h₁ h₂ ↦ ?_⟩
    obtain ⟨ht₁, hβ₁⟩ := ZFSet.pair_mem_prod.mp (hrk_sub h₁)
    obtain ⟨_, hβ₂⟩ := ZFSet.pair_mem_prod.mp (hrk_sub h₂)
    obtain ⟨p₁, hp₁G, hF₁⟩ := (mem_evalNicePair_iff_forcesInNice hG₀ hBrm hrkm hrk_rsub
      (hrk_sub h₁)).mp h₁
    obtain ⟨p₂, hp₂G, hF₂⟩ := (mem_evalNicePair_iff_forcesInNice hG₀ hBrm hrkm hrk_rsub
      (hrk_sub h₂)).mp h₂
    obtain ⟨q₁, hq₁G, hq₁1, hq₁2⟩ := hG₀.directed hp₁G hp₂G
    obtain ⟨q, hqG, hqq₁, hqp⟩ := hG₀.directed hq₁G hpG
    exact hrk_det t ht₁ β₁ hβ₁ β₂ hβ₂ q (hG₀.subset hqG) hqp
      (hF₁.mono (hG₀.subset hqG) (hqq₁.trans hq₁1))
      (hF₂.mono (hG₀.subset hqG) (hqq₁.trans hq₁2))
  have h0_dom : ∅ ∈ dom rk := by
    let D := ZFSet.sep (fun q ↦ (∃ β ∈ α, ForcesInNice P₀ rk_nice q (ZFSet.pair ∅ β)) ∨
        ¬ P₀.Compat q p) P₀.P
    have hD_def : Definable1 M.carrier fun q ↦
        (∃ β ∈ α, ForcesInNice P₀ rk_nice q (ZFSet.pair ∅ β)) ∨ ¬ P₀.Compat q p := by
      have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := hrkm
      have _ := aleph1In_mem (M := M.carrier)
      have _ : p ∈ M.carrier := TransitiveModel.trans P₀.P_mem hpP
      have hle := CapturePatterns.le_def P₀
      unfold ForcesInNice ForcingPoset.Compat; zfdef [hle]
    have hD_den : P₀.IsDense D := fun q hq ↦ by
      by_cases hc : P₀.Compat q p
      · obtain ⟨w, hw, hwq, hwp⟩ := hc
        obtain ⟨q', hq', hq'w, β, hβ, hF⟩ := hroot_den w hw hwp
        exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inl ⟨β, hβ, hF⟩⟩, hq'w.trans hwq⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr hc⟩, P₀.le_refl q hq⟩
    obtain ⟨q, hqG, hqD⟩ := hG₀.meets_dense D (sep_mem_of_definable hD_def P₀.P_mem) hD_den
    rcases (ZFSet.mem_sep.mp hqD).2 with ⟨β, hβ, hF⟩ | hnc
    · exact mem_dom.mpr ⟨β, (mem_evalNicePair_iff_forcesInNice hG₀ hBrm hrkm hrk_rsub
        (ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hβ⟩)).mpr ⟨q, hqG, hF⟩⟩
    · exact (hnc (hG₀.compat hqG hpG)).elim
  have hstep_ok : ∀ t ∈ dom rk,
      (∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
        ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C) ∨
      (ZFSet.pair t (zfNat 0) ∈ C ∧ snocSeq t (zfNat 0) ∈ dom rk ∧
        apply rk (snocSeq t (zfNat 0)) ∈ apply rk t) ∨
      (ZFSet.pair t (zfNat 1) ∈ C ∧
        ∀ k ∈ ZFSet.omega.{u}, snocSeq t k ∈ dom rk ∧
          apply rk (snocSeq t k) ∈ apply rk t) := by
    intro t ht
    obtain ⟨β, hβ_m⟩ := mem_dom.mp ht
    have ⟨htf, hβα⟩ := ZFSet.pair_mem_prod.mp (hrk_sub hβ_m)
    have hβ_eq : apply rk t = β := apply_eq_of_mem hrk_fun hβ_m
    obtain ⟨p₁, hp₁G, hF₁⟩ := (mem_evalNicePair_iff_forcesInNice hG₀ hBrm hrkm hrk_rsub
      (hrk_sub hβ_m)).mp hβ_m
    obtain ⟨p₀, hp₀G, hp₀1, hp₀p⟩ := hG₀.directed hp₁G hpG
    have hF₀ := hF₁.mono (hG₀.subset hp₀G) hp₀1
    let D := ZFSet.sep (fun q ↦ ¬ P₀.Compat q p₀ ∨
      (∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ForcesInNice P₀ C_nice q
            (ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))))) ∨
      (ForcesInNice P₀ C_nice q (ZFSet.pair t (zfNat 0)) ∧
          ∃ γ ∈ β, ForcesInNice P₀ rk_nice q (ZFSet.pair (snocSeq t (zfNat 0)) γ)) ∨
      (ForcesInNice P₀ C_nice q (ZFSet.pair t (zfNat 1)) ∧
          ∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ P₀.P, P₀.Le r q →
            ∃ r' ∈ P₀.P, P₀.Le r' r ∧
              ∃ γ ∈ β, ForcesInNice P₀ rk_nice r' (ZFSet.pair (snocSeq t k) γ))) P₀.P
    have hD_def : Definable1 M.carrier fun q ↦ ¬ P₀.Compat q p₀ ∨
      (∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ForcesInNice P₀ C_nice q
            (ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))))) ∨
      (ForcesInNice P₀ C_nice q (ZFSet.pair t (zfNat 0)) ∧
          ∃ γ ∈ β, ForcesInNice P₀ rk_nice q (ZFSet.pair (snocSeq t (zfNat 0)) γ)) ∨
      (ForcesInNice P₀ C_nice q (ZFSet.pair t (zfNat 1)) ∧
          ∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ P₀.P, P₀.Le r q →
            ∃ r' ∈ P₀.P, P₀.Le r' r ∧
              ∃ γ ∈ β, ForcesInNice P₀ rk_nice r' (ZFSet.pair (snocSeq t k) γ)) := by
      have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := hCm; have _ := hrkm
      have _ : p₀ ∈ M.carrier := TransitiveModel.trans P₀.P_mem (hG₀.subset hp₀G)
      have _ : t ∈ M.carrier := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) htf
      have _ : β ∈ M.carrier := TransitiveModel.trans aleph1In_mem hβα
      have _ := hnv
      have _ : zfNat.{u} 0 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
      have _ : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
      have _ : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
      have hle := CapturePatterns.le_def P₀
      have hsn : ∀ a ∈ M.carrier, ∀ b ∈ M.carrier, snocSeq a b ∈ M.carrier :=
        fun _ ha _ hb ↦ snocSeq_mem ha hb
      unfold ForcesInNice ForcingPoset.Compat
      zfdef [hle, def_snocSeq, hsn]
    have hD_den : P₀.IsDense D := fun q hq ↦ by
      by_cases hc : P₀.Compat q p₀
      · obtain ⟨w, hw, hwq, hwp₀⟩ := hc
        obtain ⟨q', hq', hq'w, hbr⟩ :=
          hstep_den t htf β hβα w hw (hwp₀.trans hp₀p) (hF₀.mono hw hwp₀)
        exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inr hbr⟩, hq'w.trans hwq⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inl hc⟩, P₀.le_refl q hq⟩
    obtain ⟨q', hq'G, hq'D⟩ := hG₀.meets_dense D (sep_mem_of_definable hD_def P₀.P_mem) hD_den
    rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | hleaf | ⟨hF0, γ, hγβ, hFγ⟩ | ⟨hF1, hku⟩
    · exact (hnc (hG₀.compat hq'G hp₀G)).elim
    · obtain ⟨i, hi, j, hj, k, hk, hFi⟩ := hleaf
      refine Or.inl ⟨i, hi, j, hj, k, hk,
        (mem_evalNicePair_iff_forcesInNice hG₀ hBCm hCm hC_rsub
          (ZFSet.pair_mem_prod.mpr ⟨htf, ZFSet.mem_union.mpr (Or.inr
            (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
              ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩,
              i, hi, j, hj, k, hk, rfl⟩))⟩)).mpr ⟨q', hq'G, hFi⟩⟩
    · have hγm := (mem_evalNicePair_iff_forcesInNice hG₀ hBrm hrkm hrk_rsub
        (ZFSet.pair_mem_prod.mpr ⟨snocSeq_mem_finSeqs htf (zfNat_mem_omega 0),
          isOrdinal_aleph1In.isTransitive β hβα hγβ⟩)).mpr ⟨q', hq'G, hFγ⟩
      refine Or.inr (Or.inl ⟨(mem_evalNicePair_iff_forcesInNice hG₀ hBCm hCm hC_rsub
        (ZFSet.pair_mem_prod.mpr ⟨htf, ZFSet.mem_union.mpr (Or.inl
          (ZFSet.mem_pair.mpr (Or.inl rfl)))⟩)).mpr ⟨q', hq'G, hF0⟩,
        mem_dom.mpr ⟨γ, hγm⟩, by rw [apply_eq_of_mem hrk_fun hγm, hβ_eq]; exact hγβ⟩)
    · refine Or.inr (Or.inr ⟨(mem_evalNicePair_iff_forcesInNice hG₀ hBCm hCm hC_rsub
        (ZFSet.pair_mem_prod.mpr ⟨htf, ZFSet.mem_union.mpr (Or.inl
          (ZFSet.mem_pair.mpr (Or.inr rfl)))⟩)).mpr ⟨q', hq'G, hF1⟩, fun k hk ↦ ?_⟩)
      let Dk := ZFSet.sep (fun r ↦ ¬ P₀.Compat r q' ∨
        ∃ γ ∈ β, ForcesInNice P₀ rk_nice r (ZFSet.pair (snocSeq t k) γ)) P₀.P
      have hDk_def : Definable1 M.carrier fun r ↦ ¬ P₀.Compat r q' ∨
          ∃ γ ∈ β, ForcesInNice P₀ rk_nice r (ZFSet.pair (snocSeq t k) γ) := by
        have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := hrkm
        have _ : q' ∈ M.carrier := TransitiveModel.trans P₀.P_mem (hG₀.subset hq'G)
        have _ : β ∈ M.carrier := TransitiveModel.trans aleph1In_mem hβα
        have _ : snocSeq t k ∈ M.carrier := snocSeq_mem
          (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) htf)
          (TransitiveModel.trans omega_mem hk)
        have hle := CapturePatterns.le_def P₀
        unfold ForcesInNice ForcingPoset.Compat; zfdef [hle]
      have hDk_den : P₀.IsDense Dk := fun r hr ↦ by
        by_cases hc : P₀.Compat r q'
        · obtain ⟨w, hw, hwr, hwq'⟩ := hc
          obtain ⟨r', hr', hr'w, γ, hγβ, hFγ⟩ := hku k hk w hw hwq'
          exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', Or.inr ⟨γ, hγβ, hFγ⟩⟩, hr'w.trans hwr⟩
        · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, Or.inl hc⟩, P₀.le_refl r hr⟩
      obtain ⟨r', hr'G, hr'D⟩ := hG₀.meets_dense Dk (sep_mem_of_definable hDk_def P₀.P_mem) hDk_den
      rcases (ZFSet.mem_sep.mp hr'D).2 with hnc | ⟨γ, hγβ, hFγ⟩
      · exact (hnc (hG₀.compat hr'G hq'G)).elim
      · have hγm := (mem_evalNicePair_iff_forcesInNice hG₀ hBrm hrkm hrk_rsub
          (ZFSet.pair_mem_prod.mpr ⟨snocSeq_mem_finSeqs htf hk,
            isOrdinal_aleph1In.isTransitive β hβα hγβ⟩)).mpr ⟨r', hr'G, hFγ⟩
        exact ⟨mem_dom.mpr ⟨γ, hγm⟩, by rw [apply_eq_of_mem hrk_fun hγm, hβ_eq]; exact hγβ⟩
  -- Build `E` by transfinite recursion on `α` in `W₀` via `exists_recursion_of_definable`.
  let Tup := tuples W₀ (cantorRealsIn W₀) (zfNat n)
  let P_B := ZFSet.prod (finSeqs ZFSet.omega.{u}) (powersetIn W₀ Tup)
  let B := powersetIn W₀ P_B
  have hTup_m : Tup ∈ W₀ := tuples_mem _ cantorRealsIn_mem _
    (TransitiveModel.trans omega_mem hnw)
  have hPB_m : P_B ∈ W₀ := prod_mem (finSeqs_mem_of_mem omega_mem) (powersetIn_mem hTup_m)
  have hB_m : B ∈ W₀ := powersetIn_mem hPB_m
  let Step (β prev y : ZFSet.{u}) : Prop :=
    y ∈ B ∧ ∀ z ∈ P_B, z ∈ y ↔ ∃ t ∈ dom rk, ∃ A ∈ powersetIn W₀ Tup,
      z = ZFSet.pair t A ∧ apply rk t = β ∧
      ((∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C ∧
          ∀ u ∈ Tup, u ∈ A ↔ apply (apply u i) j = k) ∨
       (ZFSet.pair t (zfNat 0) ∈ C ∧
          ∀ u ∈ Tup, u ∈ A ↔ u ∉ apply (apply prev (apply rk (snocSeq t (zfNat 0))))
            (snocSeq t (zfNat 0))) ∨
       (ZFSet.pair t (zfNat 1) ∈ C ∧
          ∀ u ∈ Tup, u ∈ A ↔ ∃ k ∈ ZFSet.omega.{u},
            u ∈ apply (apply prev (apply rk (snocSeq t k))) (snocSeq t k)))
  have hdom_rk_m : dom rk ∈ W₀ := dom_mem hrk_mem
  have hsn_m : ∀ a ∈ W₀, ∀ b ∈ W₀, snocSeq a b ∈ W₀ := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have hR_def : Definable3 W₀ Step := by
    have _ := hB_m; have _ := hPB_m; have _ := hrk_mem; have _ := hC_mem; have _ := hTup_m
    have _ := hdom_rk_m
    have _ : zfNat.{u} n ∈ W₀ := TransitiveModel.trans omega_mem hnw
    have _ : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
    have _ : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
    have _ : zfNat.{u} 2 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    have _ := powersetIn_mem hTup_m
    unfold Step
    zfdef [def_app, app_mem, def_dom, def_snocSeq, hsn_m]
  have h0B : (∅ : ZFSet.{u}) ∈ B := (mem_powersetIn hPB_m).mpr
    ⟨empty_mem W₀, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨T, hTm, hTf, hTstep⟩ :=
    exists_recursion_of_definable hα_mem hα_ord hB_m h0B hR_def
  let E := ZFSet.sUnion (ran T)
  have hEm : E ∈ W₀ := sUnion_mem (ran_mem hTm)
  have hT_ok : ∀ β ∈ α, Step β (restrict T β) (apply T β) := fun β hβ ↦
    hTstep β hβ (by
      let prev := restrict T β
      let y := ZFSet.sep (fun z ↦ ∃ t ∈ dom rk, ∃ A ∈ powersetIn W₀ Tup,
        z = ZFSet.pair t A ∧ apply rk t = β ∧
        ((∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
            ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C ∧
            ∀ u ∈ Tup, u ∈ A ↔ apply (apply u i) j = k) ∨
         (ZFSet.pair t (zfNat 0) ∈ C ∧
            ∀ u ∈ Tup, u ∈ A ↔ u ∉ apply (apply prev (apply rk (snocSeq t (zfNat 0))))
              (snocSeq t (zfNat 0))) ∨
         (ZFSet.pair t (zfNat 1) ∈ C ∧
            ∀ u ∈ Tup, u ∈ A ↔ ∃ k ∈ ZFSet.omega.{u},
              u ∈ apply (apply prev (apply rk (snocSeq t k))) (snocSeq t k)))) P_B
      have hym : y ∈ W₀ := by
        have _ := hrk_mem; have _ := hC_mem; have _ := hTup_m; have _ := hdom_rk_m
        have _ : prev ∈ W₀ := restrict_mem hTm (TransitiveModel.trans hα_mem hβ)
        have _ : β ∈ W₀ := TransitiveModel.trans hα_mem hβ
        have _ : zfNat.{u} n ∈ W₀ := TransitiveModel.trans omega_mem hnw
        have _ : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
        have _ : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
        have _ : zfNat.{u} 2 ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
        have _ := powersetIn_mem hTup_m
        exact sep_mem_of_definable (by zfdef [def_app, app_mem, def_dom, def_snocSeq, hsn_m]) hPB_m
      exact ⟨y, (mem_powersetIn hPB_m).mpr ⟨hym, ZFSet.sep_subset⟩,
        (mem_powersetIn hPB_m).mpr ⟨hym, ZFSet.sep_subset⟩,
        fun z hz ↦ by rw [ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hz, h⟩⟩⟩)
  have hT_sub_B : ∀ β ∈ α, apply T β ∈ B := fun β hβ ↦ apply_mem_codomain hTf hβ
  have hrk_dom : ∀ t ∈ dom rk, apply rk t ∈ α := fun t ht ↦ by
    obtain ⟨β, hβ⟩ := mem_dom.mp ht
    rw [apply_eq_of_mem hrk_fun hβ]
    exact (ZFSet.pair_mem_prod.mp (hrk_sub hβ)).2
  have hE_eq_T : ∀ t A, ZFSet.pair t A ∈ E ↔
      t ∈ dom rk ∧ ZFSet.pair t A ∈ apply T (apply rk t) := by
    intro t A; constructor
    · intro h
      obtain ⟨y, hy, hmem⟩ := ZFSet.mem_sUnion.mp h
      obtain ⟨β, hβT⟩ := mem_ran.mp hy
      have hβα : β ∈ α := (ZFSet.pair_mem_prod.mp (hTf.1 hβT)).1
      have hβ_eq : y = apply T β := (apply_eq_of_mem (isFunction_of_isFunc hTf) hβT).symm
      rw [hβ_eq] at hmem
      have hzB : ZFSet.pair t A ∈ P_B :=
        ((mem_powersetIn hPB_m).mp (hT_sub_B β hβα)).2 hmem
      obtain ⟨t', ht', A', _, heq, hrk_eq, _⟩ := ((hT_ok β hβα).2 _ hzB).mp hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨ht', by rwa [hrk_eq]⟩
    · rintro ⟨ht, h⟩
      have hβ : apply rk t ∈ dom T := (dom_eq_of_isFunc hTf).symm ▸ hrk_dom t ht
      exact ZFSet.mem_sUnion.mpr ⟨apply T (apply rk t),
        mem_ran.mpr ⟨apply rk t, pair_apply_mem (isFunction_of_isFunc hTf) hβ⟩, h⟩
  have hp_ne_0 : ∀ a b, ZFSet.pair a b ≠ zfNat.{u} 0 := fun a b h ↦ by
    have hmem : ({a} : ZFSet.{u}) ∈ ZFSet.pair a b := ZFSet.mem_pair.mpr (Or.inl rfl)
    rw [h] at hmem; exact ZFSet.notMem_empty _ hmem
  have hp_ne_1 : ∀ a b, ZFSet.pair a b ≠ zfNat.{u} 1 := fun a b h ↦ by
    have hmem : ({a} : ZFSet.{u}) ∈ ZFSet.pair a b := ZFSet.mem_pair.mpr (Or.inl rfl)
    rw [h] at hmem
    obtain ⟨k, hk, he⟩ := mem_zfNat_nat_iff.mp hmem
    have hk0 : k = 0 := by omega
    subst hk0
    have ha0 : a ∈ zfNat.{u} 0 := he ▸ ZFSet.mem_singleton.mpr rfl
    exact ZFSet.notMem_empty a ha0
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun e ↦ by have := zfNat_injective e; omega
  have hset_eq : ∀ {A₁ A₂ : ZFSet.{u}}, A₁ ⊆ Tup → A₂ ⊆ Tup →
      (∀ u ∈ Tup, u ∈ A₁ ↔ u ∈ A₂) → A₁ = A₂ := fun h1 h2 hi ↦
    ZFSet.ext fun u ↦ ⟨fun hu ↦ (hi u (h1 hu)).mp hu, fun hu ↦ (hi u (h2 hu)).mpr hu⟩
  have hE_tot : ∀ t ∈ dom rk, ∃ A ∈ powersetIn W₀ Tup,
      ZFSet.pair t A ∈ E ∧
      ((∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C ∧
          ∀ u ∈ Tup, u ∈ A ↔ apply (apply u i) j = k) ∨
       (ZFSet.pair t (zfNat 0) ∈ C ∧
          ∀ u ∈ Tup, u ∈ A ↔ u ∉ apply (apply (restrict T (apply rk t))
            (apply rk (snocSeq t (zfNat 0)))) (snocSeq t (zfNat 0))) ∨
       (ZFSet.pair t (zfNat 1) ∈ C ∧
          ∀ u ∈ Tup, u ∈ A ↔ ∃ k ∈ ZFSet.omega.{u},
            u ∈ apply (apply (restrict T (apply rk t))
              (apply rk (snocSeq t k))) (snocSeq t k))) := by
    intro t ht
    obtain ⟨β_m, hβ_m⟩ := mem_dom.mp ht
    have ⟨htf, hβα⟩ := ZFSet.pair_mem_prod.mp (hrk_sub hβ_m)
    have hβ_eq : apply rk t = β_m := apply_eq_of_mem hrk_fun hβ_m
    have hbr := hstep_ok t ht
    have hpack : ∃ A ∈ powersetIn W₀ Tup,
        ((∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
            ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C ∧
            ∀ u ∈ Tup, u ∈ A ↔ apply (apply u i) j = k) ∨
         (ZFSet.pair t (zfNat 0) ∈ C ∧
            ∀ u ∈ Tup, u ∈ A ↔ u ∉ apply (apply (restrict T (apply rk t))
              (apply rk (snocSeq t (zfNat 0)))) (snocSeq t (zfNat 0))) ∨
         (ZFSet.pair t (zfNat 1) ∈ C ∧
            ∀ u ∈ Tup, u ∈ A ↔ ∃ k ∈ ZFSet.omega.{u},
              u ∈ apply (apply (restrict T (apply rk t))
                (apply rk (snocSeq t k))) (snocSeq t k))) := by
      rcases hbr with ⟨i, hi, j, hj, k, hk, hc⟩ | ⟨hc, _, hlt⟩ | ⟨hc, _⟩
      · refine ⟨cylSet W₀ (cantorRealsIn W₀) (zfNat n) i j k, ?_,
          Or.inl ⟨i, hi, j, hj, k, hk, hc, fun u hu ↦ by
            rw [cylSet, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hu, h⟩⟩⟩⟩
        have hcm : cylSet W₀ (cantorRealsIn W₀) (zfNat n) i j k ∈ W₀ := by
          have _ := hTup_m
          have _ : i ∈ W₀ := TransitiveModel.trans (TransitiveModel.trans omega_mem hnw) hi
          have _ : j ∈ W₀ := TransitiveModel.trans omega_mem hj
          have _ : k ∈ W₀ := TransitiveModel.trans omega_mem hk
          exact sep_mem_of_definable (by zfdef [def_app, app_mem]) hTup_m
        exact (mem_powersetIn hTup_m).mpr ⟨hcm, ZFSet.sep_subset⟩
      · let S := apply (apply (restrict T (apply rk t))
            (apply rk (snocSeq t (zfNat 0)))) (snocSeq t (zfNat 0))
        have hcm : CaptureTraces.neg Tup S ∈ W₀ := by
          have _ := hTup_m
          have _ : S ∈ W₀ := apply_mem (apply_mem (restrict_mem hTm
            (TransitiveModel.trans hα_mem (hβ_eq ▸ hβα)))
            (TransitiveModel.trans hα_mem (hα_ord.isTransitive _ (hβ_eq ▸ hβα) hlt)))
            (snocSeq_mem (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) htf)
              (TransitiveModel.trans omega_mem (zfNat_mem_omega 0)))
          exact sep_mem_of_definable (by zfdef) hTup_m
        exact ⟨CaptureTraces.neg Tup S, (mem_powersetIn hTup_m).mpr ⟨hcm, ZFSet.sep_subset⟩,
          Or.inr (Or.inl ⟨hc, fun u hu ↦ by
            rw [CaptureTraces.neg, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hu, h⟩⟩⟩)⟩
      · let U := ZFSet.sep (fun u ↦ ∃ k ∈ ZFSet.omega.{u},
            u ∈ apply (apply (restrict T (apply rk t))
              (apply rk (snocSeq t k))) (snocSeq t k)) Tup
        have hcm : U ∈ W₀ := by
          have _ := hTup_m; have _ := hrk_mem
          have _ : restrict T (apply rk t) ∈ W₀ :=
            restrict_mem hTm (TransitiveModel.trans hα_mem (hβ_eq ▸ hβα))
          have _ : t ∈ W₀ := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) htf
          exact sep_mem_of_definable (by zfdef [def_app, app_mem, def_snocSeq, hsn_m]) hTup_m
        exact ⟨U, (mem_powersetIn hTup_m).mpr ⟨hcm, ZFSet.sep_subset⟩,
          Or.inr (Or.inr ⟨hc, fun u hu ↦ by
            rw [ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hu, h⟩⟩⟩)⟩
    obtain ⟨A, hAB, hcase⟩ := hpack
    have hzB : ZFSet.pair t A ∈ P_B := ZFSet.pair_mem_prod.mpr ⟨htf, hAB⟩
    exact ⟨A, hAB, (hE_eq_T t A).mpr ⟨ht, ((hT_ok (apply rk t) (hβ_eq ▸ hβα)).2 _ hzB).mpr
      ⟨t, ht, A, hAB, rfl, rfl, hcase⟩⟩, hcase⟩
  have hE_fun : IsFunction E := by
    refine ⟨fun z hz ↦ by
      obtain ⟨y, hy, hm⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨β, hβT⟩ := mem_ran.mp hy
      have hβα := (ZFSet.pair_mem_prod.mp (hTf.1 hβT)).1
      rw [← apply_eq_of_mem (isFunction_of_isFunc hTf) hβT] at hm
      obtain ⟨t, _, A, _, heq⟩ :=
        ZFSet.mem_prod.mp (((mem_powersetIn hPB_m).mp (hT_sub_B β hβα)).2 hm)
      exact ⟨t, A, heq⟩,
      fun t A₁ A₂ h₁ h₂ ↦ ?_⟩
    obtain ⟨ht, h₁'⟩ := (hE_eq_T t A₁).mp h₁
    obtain ⟨_, h₂'⟩ := (hE_eq_T t A₂).mp h₂
    have hβα : apply rk t ∈ α := hrk_dom t ht
    have hz₁ := ((mem_powersetIn hPB_m).mp (hT_sub_B _ hβα)).2 h₁'
    have hz₂ := ((mem_powersetIn hPB_m).mp (hT_sub_B _ hβα)).2 h₂'
    obtain ⟨_, _, _, hA₁, he₁, _, hc₁⟩ := ((hT_ok _ hβα).2 _ hz₁).mp h₁'
    obtain ⟨_, _, _, hA₂, he₂, _, hc₂⟩ := ((hT_ok _ hβα).2 _ hz₂).mp h₂'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨hteq, rfl⟩ := ZFSet.pair_inj.mp he₂
    subst hteq
    have hsub₁ := ((mem_powersetIn hTup_m).mp hA₁).2
    have hsub₂ := ((mem_powersetIn hTup_m).mp hA₂).2
    rcases hc₁ with ⟨i₁, _, j₁, _, k₁, _, hm₁, hi₁⟩ | ⟨hm₁, hi₁⟩ | ⟨hm₁, hi₁⟩ <;>
      rcases hc₂ with ⟨i₂, _, j₂, _, k₂, _, hm₂, hi₂⟩ | ⟨hm₂, hi₂⟩ | ⟨hm₂, hi₂⟩
    · obtain ⟨_, h1⟩ := ZFSet.pair_inj.mp (hC_isDet t _ _ hm₁ hm₂)
      obtain ⟨rfl, h2⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      exact hset_eq hsub₁ hsub₂ fun u hu ↦ (hi₁ u hu).trans (hi₂ u hu).symm
    · exact (hp_ne_0 _ _ (hC_isDet t _ _ hm₁ hm₂)).elim
    · exact (hp_ne_1 _ _ (hC_isDet t _ _ hm₁ hm₂)).elim
    · exact (hp_ne_0 _ _ (hC_isDet t _ _ hm₂ hm₁)).elim
    · exact hset_eq hsub₁ hsub₂ fun u hu ↦ (hi₁ u hu).trans (hi₂ u hu).symm
    · exact (h01 (hC_isDet t _ _ hm₁ hm₂)).elim
    · exact (hp_ne_1 _ _ (hC_isDet t _ _ hm₂ hm₁)).elim
    · exact (h01.symm (hC_isDet t _ _ hm₁ hm₂)).elim
    · exact hset_eq hsub₁ hsub₂ fun u hu ↦ (hi₁ u hu).trans (hi₂ u hu).symm
  have hT_fun : ∀ β ∈ α, IsFunction (apply T β) := fun β hβ ↦
    ⟨fun z hz ↦ by
      obtain ⟨t, _, A, _, heq⟩ :=
        ZFSet.mem_prod.mp (((mem_powersetIn hPB_m).mp (hT_sub_B β hβ)).2 hz)
      exact ⟨t, A, heq⟩,
     fun t A₁ A₂ h₁ h₂ ↦ by
      have hz₁ := ((mem_powersetIn hPB_m).mp (hT_sub_B β hβ)).2 h₁
      have hz₂ := ((mem_powersetIn hPB_m).mp (hT_sub_B β hβ)).2 h₂
      obtain ⟨_, ht₁, _, _, he₁, hr₁, _⟩ := ((hT_ok β hβ).2 _ hz₁).mp h₁
      obtain ⟨_, _, _, _, he₂, hr₂, _⟩ := ((hT_ok β hβ).2 _ hz₂).mp h₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨hteq, rfl⟩ := ZFSet.pair_inj.mp he₂
      rw [← hteq] at hr₂
      exact hE_fun.2 t A₁ A₂
        ((hE_eq_T t A₁).mpr ⟨ht₁, hr₁ ▸ h₁⟩) ((hE_eq_T t A₂).mpr ⟨ht₁, hr₂ ▸ h₂⟩)⟩
  have hprev_app : ∀ β ∈ α, ∀ s ∈ dom rk, apply rk s ∈ β →
      apply (apply (restrict T β) (apply rk s)) s = apply E s := fun β hβ s hs hlt ↦ by
    have hβs := hα_ord.isTransitive β hβ hlt
    have hm := pair_apply_mem (isFunction_of_isFunc hTf) ((dom_eq_of_isFunc hTf).symm ▸ hβs)
    have hres_eq : apply (restrict T β) (apply rk s) = apply T (apply rk s) :=
      apply_eq_of_mem (isFunction_restrict (isFunction_of_isFunc hTf))
        (mem_restrict.mpr ⟨hm, apply rk s, hlt, apply T (apply rk s), rfl⟩)
    obtain ⟨A, _, hAE, _⟩ := hE_tot s hs
    rw [hres_eq, apply_eq_of_mem (hT_fun _ hβs) ((hE_eq_T s A).mp hAE).2,
      apply_eq_of_mem hE_fun hAE]
  have hdom_eq : dom E = dom rk := ZFSet.ext fun t ↦ by
    simp only [mem_dom]
    exact ⟨fun ⟨A, hA⟩ ↦ let ⟨ht, _⟩ := (hE_eq_T t A).mp hA; mem_dom.mp ht,
      fun ht ↦ let ⟨A, _, hA, _⟩ := hE_tot t (mem_dom.mpr ht); ⟨A, hA⟩⟩
  have hce : IsCodeEval W₀ (cantorRealsIn W₀) (zfNat n) C E α rk :=
    { ord := hα_ord
      eFun := hE_fun
      rFun := hrk_fun
      dom_eq := hdom_eq.symm
      rank_mem := fun t ht ↦ hrk_dom t (hdom_eq ▸ ht)
      node := fun t ht ↦ by
        have htr : t ∈ dom rk := hdom_eq ▸ ht
        have hβα : apply rk t ∈ α := hrk_dom t htr
        obtain ⟨A, hAB, hAE, hcase⟩ := hE_tot t htr
        have hEA : apply E t = A := apply_eq_of_mem hE_fun hAE
        have hsubA := ((mem_powersetIn hTup_m).mp hAB).2
        rw [hEA]
        rcases hcase with ⟨i, hi, j, hj, k, hk, hc, hiff⟩ | ⟨hc, hiff⟩ | ⟨hc, hiff⟩
        · exact Or.inl ⟨i, hi, j, hj, k, hk, hc,
            hset_eq hsubA ZFSet.sep_subset fun u hu ↦
              (hiff u hu).trans (by
                rw [cylSet, ZFSet.mem_sep]; exact ⟨fun h ↦ ⟨hu, h⟩, And.right⟩)⟩
        · rcases hstep_ok t htr with ⟨_, _, _, _, _, _, hc'⟩ | ⟨_, hch, hrk'⟩ | ⟨hc', _⟩
          · exact (hp_ne_0 _ _ (hC_isDet t _ _ hc' hc)).elim
          · refine Or.inr (Or.inl ⟨hc, hdom_eq.symm ▸ hch, hrk',
              hset_eq hsubA ZFSet.sep_subset fun u hu ↦ ?_⟩)
            rw [hiff u hu, CaptureTraces.neg, ZFSet.mem_sep, ← hprev_app _ hβα _ hch hrk']
            exact ⟨fun h ↦ ⟨hu, h⟩, And.right⟩
          · exact (h01 (hC_isDet t _ _ hc hc')).elim
        · rcases hstep_ok t htr with ⟨_, _, _, _, _, _, hc'⟩ | ⟨hc', _, _⟩ | ⟨_, hch⟩
          · exact (hp_ne_1 _ _ (hC_isDet t _ _ hc' hc)).elim
          · exact (h01.symm (hC_isDet t _ _ hc hc')).elim
          · refine Or.inr (Or.inr ⟨hc, fun k hk ↦ ⟨hdom_eq.symm ▸ (hch k hk).1, (hch k hk).2⟩,
              hset_eq hsubA ZFSet.sep_subset fun u hu ↦ ?_⟩)
            rw [hiff u hu, ZFSet.mem_sep]
            exact ⟨fun ⟨k, hk, hm⟩ ↦ ⟨hu, k, hk, by
                rwa [← hprev_app _ hβα _ (hch k hk).1 (hch k hk).2]⟩,
              fun ⟨_, k, hk, hm⟩ ↦ ⟨k, hk, by
                rwa [hprev_app _ hβα _ (hch k hk).1 (hch k hk).2]⟩⟩ }
  refine ⟨apply E ∅, apply_mem hEm (empty_mem W₀), hC_sub, hC_isDet,
    E, hEm, α, hα_mem, rk, hrk_mem, hce, hdom_eq.symm ▸ h0_dom, rfl⟩

/-! ### 7. `pairIter_le_of_base_le`, `nameOfNice`, and pure-`Δ₀` `GoodCodeDec` -/

/-- Strengthening the base coordinate in `S.iters n` preserves validity and strengthens
the pair condition directly (via `PairIter.extends_of_subset`). -/
theorem pairIter_le_of_base_le (S : RemapStageData s c P_tag δ) (n : ℕ)
    {a a' u : ZFSet.{u}} (hP : ZFSet.pair a u ∈ (S.iters n).poset.P)
    (ha' : a' ∈ (extraZeroLift s c n).P) (hle : (extraZeroLift s c n).Le a' a) :
    ZFSet.pair a' u ∈ (S.iters n).poset.P ∧
      (S.iters n).poset.Le (ZFSet.pair a' u) (ZFSet.pair a u) := by
  obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hP
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha', hu⟩,
    (S.iters n).le_iff.mpr ⟨ha', hu, ha, hu, hle,
      (S.iters n).extends_of_subset ha' (mem_pool.mp hu) (mem_pool.mp hu) fun _ h ↦ h⟩⟩

/-- Canonical `P₀`-name associated to a nice name `R ⊆ B × P₀.P`. -/
def nameOfNice (one B P R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ u ∈ B, ∃ w ∈ P, ZFSet.pair u w ∈ R ∧ z = ZFSet.pair (check one u) w)
    (ZFSet.prod (ZFSet.range fun u : B ↦ check one u.val) P)

/-- Membership in `nameOfNice`. -/
theorem mem_nameOfNice {one B P R z : ZFSet.{u}} :
    z ∈ nameOfNice one B P R ↔
      ∃ u ∈ B, ∃ w ∈ P, ZFSet.pair u w ∈ R ∧ z = ZFSet.pair (check one u) w := by
  simp only [nameOfNice, ZFSet.mem_sep, ZFSet.mem_prod, ZFSet.mem_range]
  constructor
  · exact And.right
  · rintro ⟨u, hu, w, hw, hR, rfl⟩
    exact ⟨⟨check one u, ⟨⟨u, hu⟩, rfl⟩, w, hw, rfl⟩, u, hu, w, hw, hR, rfl⟩

/-- `nameOfNice one B P R ∈ M` whenever `one, B, P, R ∈ M`. -/
theorem nameOfNice_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {one B P R : ZFSet.{u}} (h1 : one ∈ M) (hB : B ∈ M) (hP : P ∈ M) (hR : R ∈ M) :
    nameOfNice one B P R ∈ M := by
  have hchk := defTerm_check h1 (DefTerm.var (0 + 1))
  have hdef_rng : Definable2 M fun u y ↦ y = check one u :=
    (definable2_check h1).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨rng, hrng_m, hrng⟩ := TransitiveModel.replacement_of_definable hdef_rng hB
    fun u hu ↦ ⟨check one u, ⟨check_mem h1 (TransitiveModel.trans hB hu), rfl⟩,
      fun _ ⟨_, h⟩ ↦ h⟩
  have heq : ZFSet.range (fun u : B ↦ check one u.val) = rng := ZFSet.ext fun y ↦ by
    rw [ZFSet.mem_range, hrng]
    exact ⟨fun ⟨⟨u, hu⟩, h⟩ ↦ ⟨h ▸ check_mem h1 (TransitiveModel.trans hB hu), u, hu, h.symm⟩,
      fun ⟨_, u, hu, h⟩ ↦ ⟨⟨u, hu⟩, h.symm⟩⟩
  rw [nameOfNice, heq]
  have _ := hB; have _ := hP; have _ := hR
  have hdef_sep : Definable1 M fun z ↦
      ∃ u ∈ B, ∃ w ∈ P, ZFSet.pair u w ∈ R ∧ z = ZFSet.pair (check one u) w :=
    DefinablePred.of_iff (by zfdef [hchk]) fun _ _ ↦ Iff.rfl
  exact sep_mem_of_definable hdef_sep (prod_mem hrng_m hP)

/-- `nameOfNice one B P R` is a valid `P`-name when `one ∈ P`. -/
theorem isName_nameOfNice {one B P R : ZFSet.{u}} (hone : one ∈ P) :
    IsName P (nameOfNice one B P R) := by
  rw [isName_iff]
  intro z hz
  obtain ⟨u, _, w, hw, _, rfl⟩ := mem_nameOfNice.mp hz
  exact ⟨check one u, w, rfl, hw, isName_check hone u⟩

/-- Evaluating `nameOfNice P₀.one B P₀.P R` gives `evalNicePair G₀ B R`. -/
theorem val_nameOfNice {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₀ : ForcingPoset M} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀)
    {B R : ZFSet.{u}} (hR : R ⊆ ZFSet.prod B P₀.P) :
    val G₀ (nameOfNice P₀.one B P₀.P R) = evalNicePair G₀ B R := ZFSet.ext fun u ↦ by
  rw [mem_val, mem_evalNicePair]
  constructor
  · rintro ⟨σ, w, hσw, hwG, rfl⟩
    obtain ⟨u', hu', w', _, hmem, heq⟩ := mem_nameOfNice.mp hσw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    rw [val_check hG₀.one_mem u']
    exact ⟨hu', w, hwG, hmem⟩
  · rintro ⟨hu, w, hwG, hmem⟩
    have hwP := (ZFSet.pair_mem_prod.mp (hR hmem)).2
    exact ⟨check P₀.one u, w, mem_nameOfNice.mpr ⟨u, hu, w, hwP, hmem, rfl⟩,
      hwG, val_check hG₀.one_mem u⟩

/-- `ForcesInNice` on `niceOfCodeName (nameOfNice R)` agrees identically with `ForcesInNice R`. -/
theorem forcesInNice_niceOfCodeName_nameOfNice_iff {M : CTM.{u}}
    (P₀ : ForcingPoset M.carrier) {n : ℕ}
    {R p u : ZFSet.{u}} (hRm : R ∈ M.carrier)
    (hR : R ⊆ ZFSet.prod (codeBase (zfNat n)) P₀.P)
    (hu : u ∈ codeBase (zfNat n)) (hp : p ∈ P₀.P) :
    (∀ G₀ : Set ZFSet.{u}, IsGeneric P₀ G₀ → p ∈ G₀ →
        u ∈ val G₀ (nameOfNice P₀.one (codeBase (zfNat n)) P₀.P R)) ↔
      ForcesInNice P₀ R p u := by
  have hBm : codeBase (zfNat n) ∈ M.carrier :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  constructor
  · intro hall
    refine ⟨hp, fun q hq hqp ↦ ?_⟩
    obtain ⟨G₀, hG₀, hqG⟩ := exists_generic M P₀ hq
    have hmem : u ∈ evalNicePair G₀ (codeBase (zfNat n)) R := by
      rw [← val_nameOfNice hG₀ hR]
      exact hall G₀ hG₀ (hG₀.upward hqG hp hqp)
    obtain ⟨_, w, hwG, hpair⟩ := mem_evalNicePair.mp hmem
    obtain ⟨q', hq'G, hq'q, hq'w⟩ := hG₀.directed hqG hwG
    exact ⟨q', hG₀.subset hq'G, hq'q, w, hG₀.subset hwG, hq'w, hpair⟩
  · intro hF G₀ hG₀ hpG
    rw [val_nameOfNice hG₀ hR]
    exact (mem_evalNicePair_iff_forcesInNice hG₀ hBm hRm hR hu).mpr ⟨p, hpG, hF⟩

/-- `nameOfNice one B P R ∈ N` when `one, B, P, R ∈ N` (using `dom (check one B)`). -/
theorem nameOfNice_mem_N {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N one B P R : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (h1N : one ∈ N) (hBN : B ∈ N) (hPN : P ∈ N) (hRN : R ∈ N) :
    nameOfNice one B P R ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have h1m := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h1N)).1
  have hBm := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hBN)).1
  have hPm := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hPN)).1
  have hRm := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hRN)).1
  have hname_m : nameOfNice one B P R ∈ M := nameOfNice_mem h1m hBm hPm hRm
  have hdom_eq : ZFSet.range (fun u : B ↦ check one u.val) = dom (check one B) :=
    ZFSet.ext fun y ↦ by
      rw [ZFSet.mem_range, mem_dom]
      constructor
      · rintro ⟨⟨u, hu⟩, rfl⟩
        exact ⟨one, mem_check.mpr ⟨u, hu, rfl⟩⟩
      · rintro ⟨v, hv⟩
        obtain ⟨u, hu, heq⟩ := mem_check.mp hv
        exact ⟨⟨u, hu⟩, (ZFSet.pair_inj.mp heq).1.symm⟩
  have hchkB_H : check one B ∈ heredCardLtIn M θ :=
    check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1N) (hEl.1 hBN)
  have himg_H : dom (check one B) ∈ heredCardLtIn M θ :=
    dom_mem_heredCardLtIn_h hθM hθReg.1 hchkB_H
  have hprod_H : ZFSet.prod (dom (check one B)) P ∈ heredCardLtIn M θ :=
    prod_mem_heredCardLtIn hθM hθReg hωθ himg_H (hEl.1 hPN)
  have hname_H : nameOfNice one B P R ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hname_m hprod_H (by
      rw [nameOfNice, hdom_eq]; exact ZFSet.sep_subset)
  have hchk_eq : HThetaFormula M θ (fun ρ ↦ ρ 0 = check (ρ 1) (ρ 2)) :=
    HThetaFormula.eq (HThetaTerm.var 0)
      (HThetaTerm.check hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 2))
  have hpair_eq : HThetaFormula M θ (fun ρ ↦ ρ 0 = ZFSet.pair (ρ 1) (ρ 2)) := by htheta_auto
  have hpair_mem : HThetaFormula M θ (fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) := by htheta_auto
  have hht_body : HThetaFormula M θ (fun ρ ↦
      ∃ u ∈ ρ 2, ∃ w ∈ ρ 3, ZFSet.pair u w ∈ ρ 4 ∧
        ∃ cu ∈ heredCardLtIn M θ, cu = check (ρ 1) u ∧ ρ 0 = ZFSet.pair cu w) :=
    HThetaFormula.bex hθM hθReg.1 2
      (HThetaFormula.bex hθM hθReg.1 4
        ((hpair_mem.reindex fun | 0 => 1 | 1 => 0 | _ => 6).and
          (HThetaFormula.ex
            ((hchk_eq.reindex fun | 0 => 0 | 1 => 4 | _ => 2).and
              (hpair_eq.reindex fun | 0 => 3 | 1 => 0 | _ => 1)))))
  obtain ⟨φ, hφ⟩ := hht_body
  let ψ : ZFFormula := .all (.iff (.mem 0 1) (φ.reindex fun | 0 => 0 | n + 1 => n + 2))
  have huniq : ∀ y ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } ψ
        (envCons y (envCons one (envCons B (envCons P (fun _ ↦ R))))) ↔
      y = nameOfNice one B P R := by
    intro y hyH
    simp only [ψ, realize_all, realize_iff, realize_mem, realize_reindex,
      envCons_zero, envCons_succ]
    have hiff : ∀ z ∈ heredCardLtIn M θ,
        Realize { w | w ∈ heredCardLtIn M θ } φ
          (envCons z (envCons y (envCons one (envCons B (envCons P (fun _ ↦ R))))) ∘
            fun | 0 => 0 | n + 1 => n + 2) ↔
        z ∈ nameOfNice one B P R := fun z hz ↦ by
      have heq_env : (envCons z (envCons y (envCons one (envCons B (envCons P (fun _ ↦ R))))) ∘
          fun | 0 => 0 | n + 1 => n + 2) =
          envCons z (envCons one (envCons B (envCons P (fun _ ↦ R)))) :=
        funext fun | 0 => rfl | n + 1 => rfl
      rw [heq_env]
      have h1 := hφ (envCons z (envCons one (envCons B (envCons P (fun _ ↦ R))))) fun i ↦ by
        rcases i with _ | _ | _ | _ | _
        · exact hz
        · exact hEl.1 h1N
        · exact hEl.1 hBN
        · exact hEl.1 hPN
        · exact hEl.1 hRN
      simp only [envCons_zero, envCons_succ] at h1
      rw [h1, mem_nameOfNice]
      constructor
      · rintro ⟨u, hu, w, hw, hRw, _, _, rfl, hz⟩; exact ⟨u, hu, w, hw, hRw, hz⟩
      · rintro ⟨u, hu, w, hw, hRw, hz⟩
        exact ⟨u, hu, w, hw, hRw, check one u,
          check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1N) (hH _ (hEl.1 hBN) hu), rfl, hz⟩
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ heredCardLtIn M θ
      · exact (hall z hz).trans (hiff z hz)
      · exact ⟨fun h ↦ (hz (hH _ hyH h)).elim, fun h ↦ (hz (hH _ hname_H h)).elim⟩
    · rintro rfl z hz; exact (hiff z hz).symm
  obtain ⟨y, hyN, hyR⟩ := elemSubmodel_witness hEl (φ := ψ)
    (ρ := envCons one (envCons B (envCons P (fun _ ↦ R))))
    (fun i ↦ by rcases i with _ | _ | _ | _ <;> assumption)
    ⟨nameOfNice one B P R, hname_H, (huniq _ hname_H).mpr rfl⟩
  rwa [(huniq y (hEl.1 hyN)).mp hyR] at hyN

/-- Local `HThetaFormula` for `ForcesInNice` (purely bounded `Δ₀`). -/
private theorem htheta_forcesInNice_rt {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) :
    HThetaFormula M θ (fun ρ ↦
      ρ 2 ∈ ρ 0 ∧ ∀ q ∈ ρ 0, ZFSet.pair q (ρ 2) ∈ ρ 1 →
        ∃ q' ∈ ρ 0, ZFSet.pair q' q ∈ ρ 1 ∧
          ∃ w ∈ ρ 0, ZFSet.pair q' w ∈ ρ 1 ∧ ZFSet.pair (ρ 3) w ∈ ρ 4) := by
  have hle : HThetaFormula M θ (fun ρ ↦ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) := by htheta_auto
  exact (HThetaFormula.memVar 2 0).and
    (HThetaFormula.ball hθM hθReg.1 0
      ((hle.reindex fun | 0 => 0 | 1 => 3 | _ => 2).imp
        (HThetaFormula.bex hθM hθReg.1 1
          ((hle.reindex fun | 0 => 0 | 1 => 1 | _ => 3).and
            (HThetaFormula.bex hθM hθReg.1 2
              ((hle.reindex fun | 0 => 1 | 1 => 0 | _ => 4).and
                (hle.reindex fun | 0 => 6 | 1 => 0 | _ => 7)))))))

/-- Local `HThetaTerm` for `snocSeq t k = insert (pair (dom t) k) t`. -/
private theorem hthetaTerm_snocSeq {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {ts tk : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hs : HThetaTerm M θ ts) (hk : HThetaTerm M θ tk) :
    HThetaTerm M θ (fun ρ ↦ snocSeq (ts ρ) (tk ρ)) :=
  HThetaTerm.insert hθM hθReg hωθ
    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.dom hθM hθReg.1 hs) hk) hs

/-- Local `HThetaFormula` for `ZFSet.pair a b ∈ c` on arbitrary `HThetaTerm`s. -/
private theorem htheta_pair_mem_at {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {ta tb tc : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : HThetaTerm M θ ta) (hb : HThetaTerm M θ tb) (hc : HThetaTerm M θ tc) :
    HThetaFormula M θ (fun ρ ↦ ZFSet.pair (ta ρ) (tb ρ) ∈ tc ρ) :=
  HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ ha hb) hc

/-- Local `HThetaFormula` for `ball` over an arbitrary `HThetaTerm` `tA`. -/
private theorem htheta_ball_t {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {tA : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (hA : HThetaTerm M θ tA) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ (fun ρ ↦ ∀ x ∈ tA ρ, P (envCons x ρ)) :=
  (HThetaFormula.ex (hA.graph.and (HThetaFormula.ball hθM hθReg.1 0
    (hP.reindex fun | 0 => 0 | n + 1 => n + 2)))).of_iff fun ρ hρ ↦ by
    simp only [envCons_zero, envCons_succ]
    have heq : ∀ x, (envCons x (envCons (tA ρ) ρ) ∘ fun | 0 => 0 | n + 1 => n + 2) =
        envCons x ρ := fun _ ↦ funext fun | 0 => rfl | _ + 1 => rfl
    constructor
    · rintro ⟨_, _, rfl, h⟩ x hx; exact (heq x) ▸ h x hx
    · intro h; exact ⟨tA ρ, hA.mem ρ hρ, rfl, fun x hx ↦ (heq x).symm ▸ h x hx⟩

/-- Local `HThetaFormula` for `bex` over an arbitrary `HThetaTerm` `tA`. -/
private theorem htheta_bex_t {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {tA : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (hA : HThetaTerm M θ tA) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ (fun ρ ↦ ∃ x ∈ tA ρ, P (envCons x ρ)) :=
  (HThetaFormula.ex (hA.graph.and (HThetaFormula.bex hθM hθReg.1 0
    (hP.reindex fun | 0 => 0 | n + 1 => n + 2)))).of_iff fun ρ hρ ↦ by
    simp only [envCons_zero, envCons_succ]
    have heq : ∀ x, (envCons x (envCons (tA ρ) ρ) ∘ fun | 0 => 0 | n + 1 => n + 2) =
        envCons x ρ := fun _ ↦ funext fun | 0 => rfl | _ + 1 => rfl
    constructor
    · rintro ⟨_, _, rfl, x, hx, h⟩; exact ⟨x, hx, (heq x) ▸ h⟩
    · rintro ⟨x, hx, h⟩; exact ⟨tA ρ, hA.mem ρ hρ, rfl, x, hx, (heq x).symm ▸ h⟩

/-- Local `HThetaFormula` for `ForcesInNice` on arbitrary `HThetaTerm`s. -/
private theorem htheta_forcesInNice_at {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tP tL tR tp tu : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hP : HThetaTerm M θ tP) (hL : HThetaTerm M θ tL) (hR : HThetaTerm M θ tR)
    (hp : HThetaTerm M θ tp) (hu : HThetaTerm M θ tu) :
    HThetaFormula M θ (fun ρ ↦
      tp ρ ∈ tP ρ ∧ ∀ q ∈ tP ρ, ZFSet.pair q (tp ρ) ∈ tL ρ →
        ∃ q' ∈ tP ρ, ZFSet.pair q' q ∈ tL ρ ∧
          ∃ w ∈ tP ρ, ZFSet.pair q' w ∈ tL ρ ∧ ZFSet.pair (tu ρ) w ∈ tR ρ) := by
  have h1 := HThetaFormula.mem hp hP
  have h2 := htheta_ball_t hθM hθReg hP
    ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0) hp.shift hL.shift).imp
      (htheta_bex_t hθM hθReg hP.shift
        ((htheta_pair_mem_at hθM hθReg hωθ
            (HThetaTerm.var 0) (HThetaTerm.var 1) (hL.shiftN 2)).and
          (htheta_bex_t hθM hθReg (hP.shiftN 2)
            ((htheta_pair_mem_at hθM hθReg hωθ
                (HThetaTerm.var 1) (HThetaTerm.var 0) (hL.shiftN 3)).and
              (htheta_pair_mem_at hθM hθReg hωθ
                (hu.shiftN 3) (HThetaTerm.var 0) (hR.shiftN 3)))))))
  exact h1.and h2

/-- Helper: `HThetaFormula` for `IsCodeRankNice` parameterized by arbitrary `HThetaTerm`s. -/
theorem htheta_isCodeRankNice {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (P₀ : ForcingPoset M) (n : ℕ)
    {tP tL tfs tcb tcl ta1 tC trk tp : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hP : HThetaTerm M θ tP) (hL : HThetaTerm M θ tL) (hfs : HThetaTerm M θ tfs)
    (hcb : HThetaTerm M θ tcb) (hcl : HThetaTerm M θ tcl) (ha1 : HThetaTerm M θ ta1)
    (hC : HThetaTerm M θ tC) (hrk : HThetaTerm M θ trk) (hp : HThetaTerm M θ tp) :
    ∃ φ : ZFFormula, ∀ ρ, (∀ i, ρ i ∈ heredCardLtIn M θ) →
      tP ρ = P₀.P → tL ρ = P₀.le → tfs ρ = finSeqs ZFSet.omega.{u} →
      tcb ρ = codeBase (zfNat n) → tcl ρ = codeLabel (zfNat n) → ta1 ρ = aleph1In M →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔
        IsCodeRankNice P₀ n (tC ρ) (trk ρ) (tp ρ)) := by
  have hn : HThetaTerm M θ (fun _ ↦ zfNat.{u} n) := HThetaTerm.zfNat hθM hθReg hωθ n
  have hω : HThetaTerm M θ (fun _ ↦ ZFSet.omega.{u}) := HThetaTerm.omega hθM hθReg.1 hωθ
  have h0 : HThetaTerm M θ (fun _ ↦ zfNat.{u} 0) := HThetaTerm.zfNat hθM hθReg hωθ 0
  have h1 : HThetaTerm M θ (fun _ ↦ zfNat.{u} 1) := HThetaTerm.zfNat hθM hθReg hωθ 1
  have h2 : HThetaTerm M θ (fun _ ↦ zfNat.{u} 2) := HThetaTerm.zfNat hθM hθReg hωθ 2
  have he : HThetaTerm M θ (fun _ ↦ (∅ : ZFSet.{u})) := HThetaTerm.empty hθM hθReg.1 hωθ
  have hpair := @HThetaTerm.pair M _ θ hθM hθReg hωθ
  have hprod := @HThetaTerm.prod M _ θ hθM hθReg hωθ
  have hsub := @HThetaFormula.sub M _ θ hθM hθReg.1
  have hfin := @htheta_forcesInNice_at M _ θ hθM hθReg hωθ
  have hball := @htheta_ball_t M _ θ hθM hθReg
  have hbex := @htheta_bex_t M _ θ hθM hθReg
  have hpm := @htheta_pair_mem_at M _ θ hθM hθReg hωθ
  have hsn := @hthetaTerm_snocSeq M _ θ hθM hθReg hωθ
  have hc1 := HThetaFormula.mem hp hP
  have hc2 := hsub hC (hprod hcb hP)
  have hc3 := hsub hrk (hprod (hprod hfs ha1) hP)
  have hc4 :=
    hball hfs (hball hcl.shift (hball (hcl.shiftN 2) (hball (hP.shiftN 3)
      ((hpm (HThetaTerm.var 0) (hp.shiftN 4) (hL.shiftN 4)).imp
        ((hfin (hP.shiftN 4) (hL.shiftN 4) (hC.shiftN 4) (HThetaTerm.var 0)
            (hpair (HThetaTerm.var 3) (HThetaTerm.var 2))).imp
          ((hfin (hP.shiftN 4) (hL.shiftN 4) (hC.shiftN 4) (HThetaTerm.var 0)
              (hpair (HThetaTerm.var 3) (HThetaTerm.var 1))).imp
            (HThetaFormula.eq (HThetaTerm.var 2) (HThetaTerm.var 1))))))))
  have hc5 :=
    hball hfs (hball ha1.shift (hball (ha1.shiftN 2) (hball (hP.shiftN 3)
      ((hpm (HThetaTerm.var 0) (hp.shiftN 4) (hL.shiftN 4)).imp
        ((hfin (hP.shiftN 4) (hL.shiftN 4) (hrk.shiftN 4) (HThetaTerm.var 0)
            (hpair (HThetaTerm.var 3) (HThetaTerm.var 2))).imp
          ((hfin (hP.shiftN 4) (hL.shiftN 4) (hrk.shiftN 4) (HThetaTerm.var 0)
              (hpair (HThetaTerm.var 3) (HThetaTerm.var 1))).imp
            (HThetaFormula.eq (HThetaTerm.var 2) (HThetaTerm.var 1))))))))
  have hc6 :=
    hball hP
      ((hpm (HThetaTerm.var 0) hp.shift hL.shift).imp
        (hbex hP.shift
          ((hpm (HThetaTerm.var 0) (HThetaTerm.var 1) (hL.shiftN 2)).and
            (hbex (ha1.shiftN 2)
              (hfin (hP.shiftN 3) (hL.shiftN 3) (hrk.shiftN 3) (HThetaTerm.var 1)
                (hpair he (HThetaTerm.var 0)))))))
  have hc7 :=
    hball hfs (hball ha1.shift (hball (hP.shiftN 2)
      ((hpm (HThetaTerm.var 0) (hp.shiftN 3) (hL.shiftN 3)).imp
        ((hfin (hP.shiftN 3) (hL.shiftN 3) (hrk.shiftN 3) (HThetaTerm.var 0)
            (hpair (HThetaTerm.var 2) (HThetaTerm.var 1))).imp
          (hbex (hP.shiftN 3)
            ((hpm (HThetaTerm.var 0) (HThetaTerm.var 1) (hL.shiftN 4)).and
              ((hbex hn (hbex hω (hbex hω
                  (hfin (hP.shiftN 7) (hL.shiftN 7) (hC.shiftN 7) (HThetaTerm.var 3)
                    (hpair (HThetaTerm.var 6)
                      (hpair h2 (hpair (HThetaTerm.var 2)
                        (hpair (HThetaTerm.var 1) (HThetaTerm.var 0))))))))).or
               (((hfin (hP.shiftN 4) (hL.shiftN 4) (hC.shiftN 4) (HThetaTerm.var 0)
                    (hpair (HThetaTerm.var 3) h0)).and
                  (hbex (HThetaTerm.var 2)
                    (hfin (hP.shiftN 5) (hL.shiftN 5) (hrk.shiftN 5) (HThetaTerm.var 1)
                      (hpair (hsn (HThetaTerm.var 4) h0) (HThetaTerm.var 0))))).or
                ((hfin (hP.shiftN 4) (hL.shiftN 4) (hC.shiftN 4) (HThetaTerm.var 0)
                    (hpair (HThetaTerm.var 3) h1)).and
                  (hball hω (hball (hP.shiftN 5)
                    ((hpm (HThetaTerm.var 0) (HThetaTerm.var 2) (hL.shiftN 6)).imp
                      (hbex (hP.shiftN 6)
                        ((hpm (HThetaTerm.var 0) (HThetaTerm.var 1) (hL.shiftN 7)).and
                          (hbex (HThetaTerm.var 5)
                            (hfin (hP.shiftN 8) (hL.shiftN 8) (hrk.shiftN 8) (HThetaTerm.var 1)
                              (hpair (hsn (HThetaTerm.var 7) (HThetaTerm.var 3))
                                (HThetaTerm.var 0))))))))))))))))))
  obtain ⟨φ, hφ⟩ := hc1.and (hc2.and (hc3.and (hc4.and (hc5.and (hc6.and hc7)))))
  exact ⟨φ, fun ρ hρ eP eL efs ecb ecl ea1 ↦ (hφ ρ hρ).trans (by
    simp only [IsCodeRankNice, ForcesInNice, ForcingPoset.Le, eP, eL, efs, ecb, ecl, ea1,
      envCons_zero, envCons_succ])⟩

/-- Bundled purely bounded `Δ₀` witness asserting `C_nice` is a ranked
deterministic code below `p₀` with a `CodeDecRel` witness `(Hpos, Hneg)`
agreeing with `q` at the root `∅`. -/
def GoodCodeDec (s : WideSource.{u}) (c : Construction s.ground.carrier) (δ : ZFSet.{u})
    {P₀ Pₙ : ForcingPoset s.middle.carrier} (emb : CompleteEmbedding P₀ Pₙ)
    (n : ℕ) (q p₀ C_nice rk_nice Hpos Hneg : ZFSet.{u}) : Prop :=
  IsCodeRankNice P₀ n C_nice rk_nice p₀ ∧
  CodeDecRel s c δ emb n C_nice p₀ Hpos Hneg ∧
  (∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p₀) →
    (Pₙ.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
    (¬ Pₙ.Compat r q → ZFSet.pair ∅ r ∉ Hpos))

set_option linter.longDeclaration false in
/-- Helper: `HThetaFormula` for `CodeDecRel` (purely bounded `Δ₀`). -/
theorem htheta_codeDecRel
    {s : WideSource.{u}} {c : Construction s.ground.carrier} {δ θ : ZFSet.{u}}
    (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    {P₀ Pₙ : ForcingPoset s.middle.carrier} (emb : CompleteEmbedding P₀ Pₙ) (n : ℕ)
    {tP₀ tL₀ tPₙ tLₙ temb tB₀ tPool tfs tC tp₀ tHpos tHneg :
      (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hP₀ : HThetaTerm s.middle.carrier θ tP₀) (hL₀ : HThetaTerm s.middle.carrier θ tL₀)
    (hPₙ : HThetaTerm s.middle.carrier θ tPₙ) (hLₙ : HThetaTerm s.middle.carrier θ tLₙ)
    (hemb : HThetaTerm s.middle.carrier θ temb) (hB₀ : HThetaTerm s.middle.carrier θ tB₀)
    (hPool : HThetaTerm s.middle.carrier θ tPool) (hfs : HThetaTerm s.middle.carrier θ tfs)
    (hC : HThetaTerm s.middle.carrier θ tC) (hp₀ : HThetaTerm s.middle.carrier θ tp₀)
    (hHpos : HThetaTerm s.middle.carrier θ tHpos) (hHneg : HThetaTerm s.middle.carrier θ tHneg) :
    ∃ φ : ZFFormula, ∀ ρ, (∀ i, ρ i ∈ heredCardLtIn s.middle.carrier θ) →
      tP₀ ρ = P₀.P → tL₀ ρ = P₀.le → tPₙ ρ = Pₙ.P → tLₙ ρ = Pₙ.le →
      temb ρ = emb.fn → tB₀ ρ = (extraZeroLift s c n).P → tPool ρ = s.base.pool δ →
      tfs ρ = finSeqs ZFSet.omega.{u} →
      (Realize { z | z ∈ heredCardLtIn s.middle.carrier θ } φ ρ ↔
        CodeDecRel s c δ emb n (tC ρ) (tp₀ ρ) (tHpos ρ) (tHneg ρ)) := by
  let M := s.middle.carrier
  have hn : HThetaTerm M θ (fun _ ↦ zfNat.{u} n) := HThetaTerm.zfNat hθM hθReg hωθ n
  have hω : HThetaTerm M θ (fun _ ↦ ZFSet.omega.{u}) := HThetaTerm.omega hθM hθReg.1 hωθ
  have h0 : HThetaTerm M θ (fun _ ↦ zfNat.{u} 0) := HThetaTerm.zfNat hθM hθReg hωθ 0
  have h1 : HThetaTerm M θ (fun _ ↦ zfNat.{u} 1) := HThetaTerm.zfNat hθM hθReg hωθ 1
  have h2 : HThetaTerm M θ (fun _ ↦ zfNat.{u} 2) := HThetaTerm.zfNat hθM hθReg hωθ 2
  have he : HThetaTerm M θ (fun _ ↦ (∅ : ZFSet.{u})) := HThetaTerm.empty hθM hθReg.1 hωθ
  have hpair := @HThetaTerm.pair M _ θ hθM hθReg hωθ
  have hprod := @HThetaTerm.prod M _ θ hθM hθReg hωθ
  have happ := @HThetaTerm.apply M _ θ hθM hθReg.1
  have hdom := @HThetaTerm.dom M _ θ hθM hθReg.1
  have hsub := @HThetaFormula.sub M _ θ hθM hθReg.1
  have hfin := @htheta_forcesInNice_at M _ θ hθM hθReg hωθ
  have hball := @htheta_ball_t M _ θ hθM hθReg
  have hbex := @htheta_bex_t M _ θ hθM hθReg
  have hpm := @htheta_pair_mem_at M _ θ hθM hθReg hωθ
  have hsn := @hthetaTerm_snocSeq M _ θ hθM hθReg hωθ
  have hlp (ta ti tj tk : (ℕ → ZFSet.{u}) → ZFSet.{u}) (ha : HThetaTerm M θ ta)
      (hi : HThetaTerm M θ ti) (hj : HThetaTerm M θ tj) (hk : HThetaTerm M θ tk)
      (hB : HThetaTerm M θ fun ρ ↦ tB₀ (ρ ∘ fun m ↦ m + 7)) :
      HThetaFormula M θ (fun ρ ↦
        ta ρ ∈ tB₀ (ρ ∘ fun m ↦ m + 7) ∧
        (∃ t ∈ apply (ta ρ) (ti ρ), tj ρ ∈ dom t ∧ apply t (tj ρ) = tk ρ) ∧
        ∀ t ∈ apply (ta ρ) (ti ρ), tj ρ ∈ dom t → apply t (tj ρ) = tk ρ) :=
    ((HThetaFormula.mem ha hB).and
      ((hbex (happ ha hi)
          ((HThetaFormula.mem hj.shift (hdom (HThetaTerm.var 0))).and
            (HThetaFormula.eq (happ (HThetaTerm.var 0) hj.shift) hk.shift))).and
        (hball (happ ha hi)
          ((HThetaFormula.mem hj.shift (hdom (HThetaTerm.var 0))).imp
            (HThetaFormula.eq (happ (HThetaTerm.var 0) hj.shift) hk.shift))))).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  have hln (ta ti tj tk : (ℕ → ZFSet.{u}) → ZFSet.{u}) (ha : HThetaTerm M θ ta)
      (hi : HThetaTerm M θ ti) (hj : HThetaTerm M θ tj) (hk : HThetaTerm M θ tk)
      (hB : HThetaTerm M θ fun ρ ↦ tB₀ (ρ ∘ fun m ↦ m + 7)) :
      HThetaFormula M θ (fun ρ ↦
        ta ρ ∈ tB₀ (ρ ∘ fun m ↦ m + 7) ∧
        (∃ t ∈ apply (ta ρ) (ti ρ), tj ρ ∈ dom t ∧ apply t (tj ρ) ≠ tk ρ) ∧
        ∀ t ∈ apply (ta ρ) (ti ρ), tj ρ ∈ dom t → apply t (tj ρ) ≠ tk ρ) :=
    ((HThetaFormula.mem ha hB).and
      ((hbex (happ ha hi)
          ((HThetaFormula.mem hj.shift (hdom (HThetaTerm.var 0))).and
            (HThetaFormula.ne (happ (HThetaTerm.var 0) hj.shift) hk.shift))).and
        (hball (happ ha hi)
          ((HThetaFormula.mem hj.shift (hdom (HThetaTerm.var 0))).imp
            (HThetaFormula.ne (happ (HThetaTerm.var 0) hj.shift) hk.shift))))).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  have hc1 := hsub hHpos (hprod hfs hPₙ)
  have hc2 := hsub hHneg (hprod hfs hPₙ)
  have hc3 := hball hHpos (HThetaFormula.mem (HThetaTerm.var 0) hHneg.shift).not
  have hc4 := hball hfs (hball hPₙ.shift (hball (hPₙ.shiftN 2)
    ((hpm (HThetaTerm.var 2) (HThetaTerm.var 1) (hHpos.shiftN 3)).imp
      ((hpm (HThetaTerm.var 0) (HThetaTerm.var 1) (hLₙ.shiftN 3)).imp
        (hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHpos.shiftN 3))))))
  have hc5 := hball hfs (hball hPₙ.shift (hball (hPₙ.shiftN 2)
    ((hpm (HThetaTerm.var 2) (HThetaTerm.var 1) (hHneg.shiftN 3)).imp
      ((hpm (HThetaTerm.var 0) (HThetaTerm.var 1) (hLₙ.shiftN 3)).imp
        (hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHneg.shiftN 3))))))
  have hc6 :=
    hball hfs (hball hn (hball hω (hball hω (hball (hP₀.shiftN 4)
      ((hfin (hP₀.shiftN 5) (hL₀.shiftN 5) (hC.shiftN 5) (HThetaTerm.var 0)
          (hpair (HThetaTerm.var 4)
            (hpair h2 (hpair (HThetaTerm.var 3)
              (hpair (HThetaTerm.var 2) (HThetaTerm.var 1)))))).imp
        (hball (hB₀.shiftN 5) (hball (hPool.shiftN 6)
          ((HThetaFormula.mem (hpair (HThetaTerm.var 1) (HThetaTerm.var 0)) (hPₙ.shiftN 7)).imp
            ((hpm (hpair (HThetaTerm.var 1) (HThetaTerm.var 0))
                (happ (hemb.shiftN 7) (HThetaTerm.var 2)) (hLₙ.shiftN 7)).imp
              (((hpm (HThetaTerm.var 6) (hpair (HThetaTerm.var 1) (HThetaTerm.var 0))
                    (hHpos.shiftN 7)).or
                 (hpm (HThetaTerm.var 6) (hpair (HThetaTerm.var 1) (HThetaTerm.var 0))
                    (hHneg.shiftN 7))).imp
                (((hpm (HThetaTerm.var 6) (hpair (HThetaTerm.var 1) (HThetaTerm.var 0))
                      (hHpos.shiftN 7)).imp
                    (hlp (fun ρ ↦ ρ 1) (fun ρ ↦ ρ 5) (fun ρ ↦ ρ 4) (fun ρ ↦ ρ 3)
                      (HThetaTerm.var 1) (HThetaTerm.var 5)
                      (HThetaTerm.var 4) (HThetaTerm.var 3) (hB₀.shiftN 7))).and
                 ((hpm (HThetaTerm.var 6) (hpair (HThetaTerm.var 1) (HThetaTerm.var 0))
                      (hHneg.shiftN 7)).imp
                    (hln (fun ρ ↦ ρ 1) (fun ρ ↦ ρ 5) (fun ρ ↦ ρ 4) (fun ρ ↦ ρ 3)
                      (HThetaTerm.var 1) (HThetaTerm.var 5)
                      (HThetaTerm.var 4) (HThetaTerm.var 3) (hB₀.shiftN 7))))))))))))))
  have hc7 :=
    hball hfs (hball hP₀.shift
      ((hfin (hP₀.shiftN 2) (hL₀.shiftN 2) (hC.shiftN 2) (HThetaTerm.var 0)
          (hpair (HThetaTerm.var 1) h0)).imp
        (hball (hPₙ.shiftN 2)
          ((hpm (HThetaTerm.var 0) (happ (hemb.shiftN 3) (HThetaTerm.var 1)) (hLₙ.shiftN 3)).imp
            (((hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHpos.shiftN 3)).imp
                (hpm (hsn (HThetaTerm.var 2) h0) (HThetaTerm.var 0) (hHneg.shiftN 3))).and
             (((hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHneg.shiftN 3)).imp
                (hpm (hsn (HThetaTerm.var 2) h0) (HThetaTerm.var 0) (hHpos.shiftN 3))).and
              (((hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHpos.shiftN 3)).or
                  (hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHneg.shiftN 3))).imp
                (((hpm (hsn (HThetaTerm.var 2) h0) (HThetaTerm.var 0) (hHneg.shiftN 3)).imp
                    (hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHpos.shiftN 3))).and
                 ((hpm (hsn (HThetaTerm.var 2) h0) (HThetaTerm.var 0) (hHpos.shiftN 3)).imp
                    (hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHneg.shiftN 3)))))))))))
  have hc8 :=
    hball hfs (hball hP₀.shift
      ((hfin (hP₀.shiftN 2) (hL₀.shiftN 2) (hC.shiftN 2) (HThetaTerm.var 0)
          (hpair (HThetaTerm.var 1) h1)).imp
        (hball (hPₙ.shiftN 2)
          ((hpm (HThetaTerm.var 0) (happ (hemb.shiftN 3) (HThetaTerm.var 1)) (hLₙ.shiftN 3)).imp
            (((hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHpos.shiftN 3)).imp
                (hball (hPₙ.shiftN 3)
                  ((hpm (HThetaTerm.var 0) (HThetaTerm.var 1) (hLₙ.shiftN 4)).imp
                    (hbex (hPₙ.shiftN 4)
                      ((hpm (HThetaTerm.var 0) (HThetaTerm.var 1) (hLₙ.shiftN 5)).and
                        (hbex hω
                          (hpm (hsn (HThetaTerm.var 5) (HThetaTerm.var 0))
                            (HThetaTerm.var 1) (hHpos.shiftN 6)))))))).and
             ((((hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHpos.shiftN 3)).or
                  (hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHneg.shiftN 3))).imp
                ((hbex hω
                    (hpm (hsn (HThetaTerm.var 3) (HThetaTerm.var 0))
                      (HThetaTerm.var 1) (hHpos.shiftN 4))).imp
                  (hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHpos.shiftN 3)))).and
              ((hpm (HThetaTerm.var 2) (HThetaTerm.var 0) (hHneg.shiftN 3)).imp
                (hball hω (hball (hPₙ.shiftN 4)
                  ((hpm (HThetaTerm.var 0) (HThetaTerm.var 2) (hLₙ.shiftN 5)).imp
                    (hpm (hsn (HThetaTerm.var 4) (HThetaTerm.var 1))
                      (HThetaTerm.var 0) (hHpos.shiftN 5)).not))))))))))
  have hc9 :=
    hball hPₙ
      ((hpm (HThetaTerm.var 0) (happ hemb.shift hp₀.shift) hLₙ.shift).imp
        (hbex hPₙ.shift
          ((hpm (HThetaTerm.var 0) (HThetaTerm.var 1) (hLₙ.shiftN 2)).and
            ((hpm he (HThetaTerm.var 0) (hHpos.shiftN 2)).or
             (hpm he (HThetaTerm.var 0) (hHneg.shiftN 2))))))
  have hc10 :=
    hball hfs (hball hPₙ.shift
      (((hpm (HThetaTerm.var 1) (HThetaTerm.var 0) (hHpos.shiftN 2)).or
          (hpm (HThetaTerm.var 1) (HThetaTerm.var 0) (hHneg.shiftN 2))).imp
        (hball hω (hball (hP₀.shiftN 3)
          ((hpm (HThetaTerm.var 0) (hp₀.shiftN 4) (hL₀.shiftN 4)).imp
            ((hpm (HThetaTerm.var 2) (happ (hemb.shiftN 4) (HThetaTerm.var 0)) (hLₙ.shiftN 4)).imp
              ((hfin (hP₀.shiftN 4) (hL₀.shiftN 4) (hC.shiftN 4) (HThetaTerm.var 0)
                  (hpair (HThetaTerm.var 3) h1)).imp
                (hball (hPₙ.shiftN 4)
                  ((hpm (HThetaTerm.var 0) (HThetaTerm.var 3) (hLₙ.shiftN 5)).imp
                    (hbex (hPₙ.shiftN 5)
                      ((hpm (HThetaTerm.var 0) (HThetaTerm.var 1) (hLₙ.shiftN 6)).and
                        ((hpm (hsn (HThetaTerm.var 5) (HThetaTerm.var 3))
                            (HThetaTerm.var 0) (hHpos.shiftN 6)).or
                         (hpm (hsn (HThetaTerm.var 5) (HThetaTerm.var 3))
                            (HThetaTerm.var 0) (hHneg.shiftN 6))))))))))))))
  obtain ⟨φ, hφ⟩ := hc1.and (hc2.and (hc3.and (hc4.and (hc5.and
      (hc6.and (hc7.and (hc8.and (hc9.and hc10))))))))
  refine ⟨φ, fun ρ hρ eP₀ eL₀ ePₙ eLₙ eemb eB₀ ePool efs ↦ (hφ ρ hρ).trans ?_⟩
  constructor
  · rintro ⟨a1, a2, a3, a4, a5, a6, a7, a8, a9, a10⟩
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simpa only [efs, ePₙ] using a1
    · simpa only [efs, ePₙ] using a2
    · exact a3
    · intro t r r' hm hr' hle
      rw [efs, ePₙ] at a1
      obtain ⟨ht, hr⟩ := ZFSet.pair_mem_prod.mp (a1 hm)
      exact a4 t (by simpa only [efs] using ht)
        r (by simpa only [envCons_zero, envCons_succ, ePₙ] using hr)
        r' (by simpa only [envCons_zero, envCons_succ, ePₙ] using hr') hm
        (by simpa only [eLₙ, ForcingPoset.Le, envCons_zero, envCons_succ] using hle)
    · intro t r r' hm hr' hle
      rw [efs, ePₙ] at a2
      obtain ⟨ht, hr⟩ := ZFSet.pair_mem_prod.mp (a2 hm)
      exact a5 t (by simpa only [efs] using ht)
        r (by simpa only [envCons_zero, envCons_succ, ePₙ] using hr)
        r' (by simpa only [envCons_zero, envCons_succ, ePₙ] using hr') hm
        (by simpa only [eLₙ, ForcingPoset.Le, envCons_zero, envCons_succ] using hle)
    · simpa only [Function.comp_def, efs, eP₀, eL₀, eB₀, ePool, ePₙ, eLₙ, eemb, leafPos, leafNeg,
        ZFSet.mem_sep, ForcesInNice, ForcingPoset.Le, envCons_zero, envCons_succ] using a6
    · simpa only [Function.comp_def, efs, eP₀, eL₀, ePₙ, eLₙ, eemb, ForcesInNice, ForcingPoset.Le,
        envCons_zero, envCons_succ] using a7
    · simpa only [Function.comp_def, efs, eP₀, eL₀, ePₙ, eLₙ, eemb, ForcesInNice, ForcingPoset.Le,
        envCons_zero, envCons_succ] using a8
    · simpa only [Function.comp_def, ePₙ, eLₙ, eemb, ForcingPoset.Le, envCons_zero,
        envCons_succ] using a9
    · simpa only [Function.comp_def, efs, eP₀, eL₀, ePₙ, eLₙ, eemb, ForcesInNice, ForcingPoset.Le,
        envCons_zero, envCons_succ] using a10
  · intro h
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · simpa only [efs, ePₙ] using h.pos_sub
    · simpa only [efs, ePₙ] using h.neg_sub
    · exact h.disj
    · intro t _ r _ r' hr' hm hle
      exact h.pos_down t r r' hm (by simpa only [envCons_zero, envCons_succ, ePₙ] using hr')
        (by simpa only [eLₙ, ForcingPoset.Le, envCons_zero, envCons_succ] using hle)
    · intro t _ r _ r' hr' hm hle
      exact h.neg_down t r r' hm (by simpa only [envCons_zero, envCons_succ, ePₙ] using hr')
        (by simpa only [eLₙ, ForcingPoset.Le, envCons_zero, envCons_succ] using hle)
    · simpa only [Function.comp_def, efs, eP₀, eL₀, eB₀, ePool, ePₙ, eLₙ, eemb, leafPos, leafNeg,
        ZFSet.mem_sep, ForcesInNice, ForcingPoset.Le, envCons_zero, envCons_succ] using h.leaf
    · simpa only [Function.comp_def, efs, eP₀, eL₀, ePₙ, eLₙ, eemb, ForcesInNice, ForcingPoset.Le,
        envCons_zero, envCons_succ] using h.compl
    · simpa only [Function.comp_def, efs, eP₀, eL₀, ePₙ, eLₙ, eemb, ForcesInNice, ForcingPoset.Le,
        envCons_zero, envCons_succ] using h.union
    · simpa only [Function.comp_def, ePₙ, eLₙ, eemb, ForcingPoset.Le, envCons_zero,
        envCons_succ] using h.dense_root
    · simpa only [Function.comp_def, efs, eP₀, eL₀, ePₙ, eLₙ, eemb, ForcesInNice, ForcingPoset.Le,
        envCons_zero, envCons_succ] using h.dense_union_child

/-- `HThetaFormula` for `GoodCodeDec` (purely bounded `Δ₀`). -/
theorem htheta_goodCodeDec
    {s : WideSource.{u}} {c : Construction s.ground.carrier} {δ θ : ZFSet.{u}}
    (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    {P₀ Pₙ : ForcingPoset s.middle.carrier} (emb : CompleteEmbedding P₀ Pₙ) (n : ℕ)
    {tP₀ tL₀ tPₙ tLₙ temb tB₀ tPool tfs tcb tcl ta1 tq tp₀ tC trk tHpos tHneg :
      (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hP₀ : HThetaTerm s.middle.carrier θ tP₀) (hL₀ : HThetaTerm s.middle.carrier θ tL₀)
    (hPₙ : HThetaTerm s.middle.carrier θ tPₙ) (hLₙ : HThetaTerm s.middle.carrier θ tLₙ)
    (hemb : HThetaTerm s.middle.carrier θ temb) (hB₀ : HThetaTerm s.middle.carrier θ tB₀)
    (hPool : HThetaTerm s.middle.carrier θ tPool) (hfs : HThetaTerm s.middle.carrier θ tfs)
    (hcb : HThetaTerm s.middle.carrier θ tcb) (hcl : HThetaTerm s.middle.carrier θ tcl)
    (ha1 : HThetaTerm s.middle.carrier θ ta1)
    (hq : HThetaTerm s.middle.carrier θ tq) (tp : HThetaTerm s.middle.carrier θ tp₀)
    (hC : HThetaTerm s.middle.carrier θ tC) (hrk : HThetaTerm s.middle.carrier θ trk)
    (hHpos : HThetaTerm s.middle.carrier θ tHpos) (hHneg : HThetaTerm s.middle.carrier θ tHneg) :
    ∃ φ : ZFFormula, ∀ ρ, (∀ i, ρ i ∈ heredCardLtIn s.middle.carrier θ) →
      tP₀ ρ = P₀.P → tL₀ ρ = P₀.le → tPₙ ρ = Pₙ.P → tLₙ ρ = Pₙ.le →
      temb ρ = emb.fn → tB₀ ρ = (extraZeroLift s c n).P → tPool ρ = s.base.pool δ →
      tfs ρ = finSeqs ZFSet.omega.{u} → tcb ρ = codeBase (zfNat n) →
      tcl ρ = codeLabel (zfNat n) → ta1 ρ = aleph1In s.middle.carrier →
      (Realize { z | z ∈ heredCardLtIn s.middle.carrier θ } φ ρ ↔
        GoodCodeDec s c δ emb n (tq ρ) (tp₀ ρ) (tC ρ) (trk ρ) (tHpos ρ) (tHneg ρ)) := by
  have he : HThetaTerm s.middle.carrier θ (fun _ ↦ (∅ : ZFSet.{u})) :=
    HThetaTerm.empty hθM hθReg.1 hωθ
  have hcompat := htheta_bex_t hθM hθReg hPₙ.shift
    ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1) (hLₙ.shiftN 2)).and
      (htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0) (hq.shiftN 2) (hLₙ.shiftN 2)))
  have hag := htheta_ball_t hθM hθReg hPₙ
    ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0)
        (HThetaTerm.apply hθM hθReg.1 hemb.shift tp.shift) hLₙ.shift).imp
      (((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0) hq.shift hLₙ.shift).imp
          (htheta_pair_mem_at hθM hθReg hωθ he (HThetaTerm.var 0) hHneg.shift).not).and
        (hcompat.not.imp
          (htheta_pair_mem_at hθM hθReg hωθ he (HThetaTerm.var 0) hHpos.shift).not)))
  obtain ⟨φ1, hφ1⟩ := htheta_isCodeRankNice hθM hθReg hωθ P₀ n hP₀ hL₀ hfs hcb hcl ha1 hC hrk tp
  obtain ⟨φ2, hφ2⟩ := htheta_codeDecRel hθM hθReg hωθ emb n hP₀ hL₀ hPₙ hLₙ hemb hB₀ hPool hfs
    hC tp hHpos hHneg
  obtain ⟨φ3, hφ3⟩ := hag
  refine ⟨.and φ1 (.and φ2 φ3), fun ρ hρ eP₀ eL₀ ePₙ eLₙ eemb eB₀ ePool efs ecb ecl ea1 ↦ ?_⟩
  simp only [realize_and, GoodCodeDec]
  exact and_congr (hφ1 ρ hρ eP₀ eL₀ efs ecb ecl ea1)
    (and_congr (hφ2 ρ hρ eP₀ eL₀ ePₙ eLₙ eemb eB₀ ePool efs)
      ((hφ3 ρ hρ).trans (by
        simp only [ForcingPoset.Compat, ForcingPoset.Le, ePₙ, eLₙ, eemb,
          envCons_zero, envCons_succ])))

/-- `IsCodeRankNice` is downward closed in the base condition `p`. -/
theorem isCodeRankNice_of_le {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₀ : ForcingPoset M} {n : ℕ} {C_nice rk_nice p p' : ZFSet.{u}}
    (h : IsCodeRankNice P₀ n C_nice rk_nice p) (hp' : p' ∈ P₀.P) (hle : P₀.Le p' p) :
    IsCodeRankNice P₀ n C_nice rk_nice p' :=
  ⟨hp', h.2.1, h.2.2.1,
    fun t ht l₁ hl₁ l₂ hl₂ q hq hqp ↦ h.2.2.2.1 t ht l₁ hl₁ l₂ hl₂ q hq (hqp.trans hle),
    fun t ht β₁ hβ₁ β₂ hβ₂ q hq hqp ↦ h.2.2.2.2.1 t ht β₁ hβ₁ β₂ hβ₂ q hq (hqp.trans hle),
    fun q hq hqp ↦ h.2.2.2.2.2.1 q hq (hqp.trans hle),
    fun t ht β hβ q hq hqp ↦ h.2.2.2.2.2.2 t ht β hβ q hq (hqp.trans hle)⟩

/-- Helper: given `emb : CompleteEmbedding P₀ Pₙ`, two conditions `p₁, p₂ ∈ P₀.P`
whose images lie above a common `r ∈ Pₙ.P` are compatible in `P₀`. -/
private theorem emb_compat_reflect {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₀ Pₙ : ForcingPoset M} (emb : CompleteEmbedding P₀ Pₙ)
    {p₁ p₂ r : ZFSet.{u}} (hp₁ : p₁ ∈ P₀.P) (hp₂ : p₂ ∈ P₀.P) (hr : r ∈ Pₙ.P)
    (h₁ : Pₙ.Le r (apply emb.fn p₁)) (h₂ : Pₙ.Le r (apply emb.fn p₂)) :
    P₀.Compat p₁ p₂ := by
  by_contra hinc
  exact emb.incompat p₁ hp₁ p₂ hp₂ hinc ⟨r, hr, h₁, h₂⟩

/-- Helper: `ZFSet.pair a b` is distinct from `zfNat 0` and `zfNat 1`. -/
private theorem pair_ne_zfNat01 (a b : ZFSet.{u}) :
    ZFSet.pair a b ≠ zfNat.{u} 0 ∧ ZFSet.pair a b ≠ zfNat.{u} 1 := by
  refine ⟨fun h ↦ ZFSet.notMem_empty ({a} : ZFSet.{u}) ?_, fun h ↦ ?_⟩
  · have hm : ({a} : ZFSet.{u}) ∈ zfNat.{u} 0 := h ▸ ZFSet.mem_pair.mpr (Or.inl rfl)
    simp [zfNat] at hm
  · have hm : ({a} : ZFSet.{u}) ∈ zfNat.{u} 1 := h ▸ ZFSet.mem_pair.mpr (Or.inl rfl)
    obtain ⟨k, hk, he⟩ := mem_zfNat_nat_iff.mp hm
    have : k = 0 := by omega
    subst this
    have ha : a ∈ zfNat.{u} 0 := he ▸ ZFSet.mem_singleton.mpr rfl
    simp [zfNat] at ha

/-- Soundness of `leafPos` and `leafNeg` for `On (zfNat n) x a` over any transitive model `W`. -/
private theorem leaf_sound_on_W {W : Set ZFSet.{u}} [TransitiveModel W]
    {n : ℕ} {i j k x a : ZFSet.{u}}
    (hi : i ∈ zfNat.{u} n) (hj : j ∈ ZFSet.omega.{u})
    (hx : x ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hon : CaptureVertices.On (zfNat n) x a) :
    (a ∈ leafPos s c n i j k → apply (apply x i) j = k) ∧
    (a ∈ leafNeg s c n i j k → apply (apply x i) j ≠ k) := by
  have hxi : apply x i ∈ cantorRealsIn W :=
    apply_mem_codomain ((mem_tuples (cantorRealsIn_mem (M := W)) (zfNat_mem_omega n)).mp hx) hi
  obtain ⟨_, hxd⟩ := mem_cantorRealsIn.mp hxi
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
  let t := restrict (apply x i) (zfNat (m + 1))
  have ht_sub : t ⊆ apply x i := fun _ hz ↦ (mem_restrict.mp hz).1
  have ht_mem : t ∈ rndBinSeqs.{u} := by
    refine mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1),
      ⟨fun z hz ↦ ?_, fun l hl ↦ ?_⟩⟩
    · obtain ⟨hzx, l, hl, w, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (hxd.1 hzx)).2⟩
    · have hlω : l ∈ ZFSet.omega.{u} :=
        let ⟨r, _, he⟩ := mem_zfNat_nat_iff.mp hl; he ▸ zfNat_mem_omega r
      obtain ⟨w, hw, hwu⟩ := hxd.2 l hlω
      exact ⟨w, mem_restrict.mpr ⟨hw, l, hl, w, rfl⟩,
        fun w' hw' ↦ hwu w' (mem_restrict.mp hw').1⟩
  have ht_a : t ∈ apply a i := hon i hi t ht_mem ht_sub
  obtain ⟨w, hw, _⟩ := hxd.2 (zfNat m) (zfNat_mem_omega m)
  have hwt : ZFSet.pair (zfNat m) w ∈ t :=
    mem_restrict.mpr ⟨hw, zfNat m, mem_zfNat_nat_iff.mpr ⟨m, Nat.lt_succ_self m, rfl⟩, w, rfl⟩
  have hj_dom : zfNat m ∈ dom t := mem_dom.mpr ⟨w, hwt⟩
  have hval_eq : apply t (zfNat m) = apply (apply x i) (zfNat m) :=
    (apply_eq_of_mem (isFunction_restrict (isFunction_of_isFunc hxd)) hwt).trans
      (apply_eq_of_mem (isFunction_of_isFunc hxd) hw).symm
  exact ⟨fun hp ↦ hval_eq ▸ (ZFSet.mem_sep.mp hp).2.2 t ht_a hj_dom,
    fun hn ↦ hval_eq ▸ (ZFSet.mem_sep.mp hn).2.2 t ht_a hj_dom⟩

set_option linter.longDeclaration false in
/-- Soundness half of `buildCodeDec_of_isCodeRankNice` (split out to keep context small). -/
private theorem buildCodeDec_sound_aux
    {S : RemapStageData s c P_tag δ}
    {n : ℕ} (emb : CompleteEmbedding (S.iters 0).poset (S.iters n).poset)
    {C_nice p₀ Hpos Hneg x : ZFSet.{u}}
    (hCm : C_nice ∈ s.middle.carrier)
    (hHpos_m : Hpos ∈ s.middle.carrier) (hHneg_m : Hneg ∈ s.middle.carrier)
    (hC_rsub : C_nice ⊆ ZFSet.prod (codeBase (zfNat n)) (S.iters 0).poset.P)
    (hDec : CodeDecRel s c δ emb n C_nice p₀ Hpos Hneg)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (S.iters n).poset G₁)
    (hproj : emb.preimage G₁ = G₀) (hp₀G : p₀ ∈ G₀)
    (hx_c : x ∈ tuples (s.middle.extend (S.iters n).poset hG₁).carrier
      (cantorRealsIn (s.middle.extend (S.iters n).poset hG₁).carrier) (zfNat n))
    (hx_on : ∀ a ∈ (extraZeroLift s c n).P,
      a ∈ (baseEmbedIter S n).preimage G₁ → CaptureVertices.On (zfNat n) x a)
    {E α' rk' : ZFSet.{u}}
    (hEv : IsCodeEval (s.middle.extend (S.iters n).poset hG₁).carrier
      (cantorRealsIn (s.middle.extend (S.iters n).poset hG₁).carrier)
      (zfNat n) (evalNicePair G₀ (codeBase (zfNat n)) C_nice) E α' rk')
    (hdom0 : ∅ ∈ dom E) :
    (x ∈ apply E ∅ ↔ ∃ r ∈ G₁, ZFSet.pair ∅ r ∈ Hpos) ∧
    (x ∉ apply E ∅ ↔ ∃ r ∈ G₁, ZFSet.pair ∅ r ∈ Hneg) := by
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters n).poset
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ M := TransitiveModel.trans omega_mem hnw
  have hfs_m : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem omega_mem
  have hsn_m : ∀ a ∈ M, ∀ b ∈ M, snocSeq a b ∈ M := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have hp₀P : p₀ ∈ P₀.P := hG₀.subset hp₀G
  have hp₀m : p₀ ∈ M := TransitiveModel.trans P₀.P_mem hp₀P
  have hBCm : codeBase (zfNat n) ∈ M := codeBase_mem hnv
  have hC_sub : evalNicePair G₀ (codeBase (zfNat n)) C_nice ⊆ codeBase (zfNat n) :=
    ZFSet.sep_subset
  have hlift_tag : ∀ {u}, u ∈ codeBase (zfNat n) →
      u ∈ evalNicePair G₀ (codeBase (zfNat n)) C_nice →
      ∃ p ∈ G₀, P₀.Le p p₀ ∧ ForcesInNice P₀ C_nice p u := fun hu hm ↦ by
    obtain ⟨p₁, hp₁G, hF₁⟩ :=
      (mem_evalNicePair_iff_forcesInNice hG₀ hBCm hCm hC_rsub hu).mp hm
    obtain ⟨p, hpG, hpp₁, hpp₀⟩ := hG₀.directed hp₁G hp₀G
    exact ⟨p, hpG, hpp₀, hF₁.mono (hG₀.subset hpG) hpp₁⟩
  have hproj_mem : ∀ {p}, p ∈ G₀ → apply emb.fn p ∈ G₁ := fun {p} hp ↦ by
    have : p ∈ emb.preimage G₁ := by rwa [hproj]
    exact this.2
  have hbase_mem : ∀ {a u}, a ∈ (extraZeroLift s c n).P → u ∈ s.base.pool δ →
      ZFSet.pair a u ∈ G₁ → a ∈ (baseEmbedIter S n).preimage G₁ := fun {a u} ha hu hwG ↦
    ⟨ha, by
      rw [apply_baseEmbedIter S n ha]
      exact hG₁.upward hwG
        (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩)
        ((S.iters n).le_iff.mpr ⟨ha, hu, ha, mem_pool.mpr (s.base.empty_valid δ),
          (extraZeroLift s c n).le_refl a ha,
          (S.iters n).extends_of_subset ha (mem_pool.mp hu) (s.base.empty_valid δ)
            fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)⟩
  have hmain : ∀ β, ∀ s ∈ dom E, apply rk' s = β →
      (∃ r ∈ G₁, ZFSet.pair s r ∈ Hpos ∨ ZFSet.pair s r ∈ Hneg) →
      (x ∈ apply E s ↔ ∃ r ∈ G₁, ZFSet.pair s r ∈ Hpos) ∧
      (x ∉ apply E s ↔ ∃ r ∈ G₁, ZFSet.pair s r ∈ Hneg) := by
    intro β; induction β using ZFSet.inductionOn with
    | h β ih =>
      intro nd hs hβ ⟨r_h, hr_hG, hr_h⟩
      have hsf : nd ∈ finSeqs ZFSet.omega.{u} := by
        rcases hEv.node nd hs with ⟨_, _, _, _, _, _, hc, _⟩ | ⟨hc, _, _, _⟩ | ⟨hc, _, _⟩ <;>
          exact (ZFSet.pair_mem_prod.mp (hC_sub hc)).1
      rcases hEv.node nd hs with ⟨i, hi, j, hj, k, hk, hc, hEs⟩ |
        ⟨hc, hch, hrk, hEs⟩ | ⟨hc, hch, hEs⟩
      · obtain ⟨p, hpG, _, hFp⟩ := hlift_tag (hC_sub hc) hc
        have hcyl : x ∈ apply E nd ↔ apply (apply x i) j = k := by
          rw [hEs, cylSet, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hx_c, h⟩⟩
        have hpos_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hpos → x ∈ apply E nd := fun r hrG hrH ↦ by
          obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hwG)
          have hwp' := hDec.pos_down nd r _ hrH (hG₁.subset hwG) hwr
          have ha_l := (hDec.leaf nd hsf i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu (hG₁.subset hwG) hwp (Or.inl hwp')).1 hwp'
          exact hcyl.mpr ((leaf_sound_on_W hi hj hx_c (hx_on a ha (hbase_mem ha hu hwG))).1 ha_l)
        have hneg_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hneg → x ∉ apply E nd := fun r hrG hrH hm ↦ by
          obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hwG)
          have hwn' := hDec.neg_down nd r _ hrH (hG₁.subset hwG) hwr
          have ha_l := (hDec.leaf nd hsf i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu (hG₁.subset hwG) hwp (Or.inr hwn')).2 hwn'
          exact (leaf_sound_on_W hi hj hx_c (hx_on a ha (hbase_mem ha hu hwG))).2 ha_l (hcyl.mp hm)
        exact ⟨⟨fun hm ↦ hr_h.elim (fun h ↦ ⟨r_h, hr_hG, h⟩)
            (fun h ↦ (hneg_i r_h hr_hG h hm).elim), fun ⟨r, hrG, hrH⟩ ↦ hpos_i r hrG hrH⟩,
          ⟨fun hnm ↦ hr_h.elim (fun h ↦ (hnm (hpos_i r_h hr_hG h)).elim)
            (fun h ↦ ⟨r_h, hr_hG, h⟩), fun ⟨r, hrG, hrH⟩ ↦ hneg_i r hrG hrH⟩⟩
      · obtain ⟨p, hpG, _, hFp⟩ := hlift_tag (hC_sub hc) hc
        obtain ⟨w₀, hw₀G, hw₀h, hw₀p⟩ := hG₁.directed hr_hG (hproj_mem hpG)
        have hch_dec : ∃ r ∈ G₁,
            ZFSet.pair (snocSeq nd (zfNat 0)) r ∈ Hpos ∨
            ZFSet.pair (snocSeq nd (zfNat 0)) r ∈ Hneg := by
          rcases hr_h with h | h
          · exact ⟨w₀, hw₀G, Or.inr
              ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).1
                (hDec.pos_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h))⟩
          · exact ⟨w₀, hw₀G, Or.inl
              ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).2.1
                (hDec.neg_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h))⟩
        obtain ⟨ihp, ihn⟩ := ih _ (hβ ▸ hrk) _ hch rfl hch_dec
        have hcmp : x ∈ apply E nd ↔ x ∉ apply E (snocSeq nd (zfNat 0)) := by
          rw [hEs, mem_neg]; exact ⟨And.right, fun h ↦ ⟨hx_c, h⟩⟩
        refine ⟨⟨fun hm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ ?_⟩,
          ⟨fun hnm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ ?_⟩⟩
        · obtain ⟨r, hrG, hrN⟩ := ihn.mp (hcmp.mp hm)
          obtain ⟨w, hwG, hwr, hww₀⟩ := hG₁.directed hrG hw₀G
          have hor := hr_h.imp
            (fun h ↦ hDec.pos_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h))
            (fun h ↦ hDec.neg_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h))
          exact ⟨w, hwG,
            ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG) (hww₀.trans hw₀p)).2.2
              hor).1 (hDec.neg_down _ r w hrN (hG₁.subset hwG) hwr)⟩
        · obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          exact hcmp.mpr (ihn.mpr ⟨w, hwG,
            (hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG) hwp).1
              (hDec.pos_down nd r w hrH (hG₁.subset hwG) hwr)⟩)
        · obtain ⟨r, hrG, hrP⟩ := ihp.mp (not_not.mp (mt hcmp.mpr hnm))
          obtain ⟨w, hwG, hwr, hww₀⟩ := hG₁.directed hrG hw₀G
          have hor := hr_h.imp
            (fun h ↦ hDec.pos_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h))
            (fun h ↦ hDec.neg_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h))
          exact ⟨w, hwG,
            ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG) (hww₀.trans hw₀p)).2.2
              hor).2 (hDec.pos_down _ r w hrP (hG₁.subset hwG) hwr)⟩
        · obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          exact mt hcmp.mp (not_not.mpr (ihp.mpr ⟨w, hwG,
            (hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG) hwp).2.1
              (hDec.neg_down nd r w hrH (hG₁.subset hwG) hwr)⟩))
      · obtain ⟨p, hpG, hp0, hFp⟩ := hlift_tag (hC_sub hc) hc
        obtain ⟨w₀, hw₀G, hw₀h, hw₀p⟩ := hG₁.directed hr_hG (hproj_mem hpG)
        have hch_dec : ∀ k ∈ ZFSet.omega.{u}, ∃ r ∈ G₁,
            ZFSet.pair (snocSeq nd k) r ∈ Hpos ∨ ZFSet.pair (snocSeq nd k) r ∈ Hneg := fun k hk ↦ by
          let Dk := ZFSet.sep (fun q ↦ ¬ Pₙ.Compat q w₀ ∨
            ZFSet.pair (snocSeq nd k) q ∈ Hpos ∨ ZFSet.pair (snocSeq nd k) q ∈ Hneg) Pₙ.P
          have hDk_m : Dk ∈ M := by
            have _ := Pₙ.P_mem; have _ := Pₙ.le_mem; have _ := hHpos_m; have _ := hHneg_m
            have _ : w₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hw₀G)
            have _ : snocSeq nd k ∈ M :=
              TransitiveModel.trans hfs_m (snocSeq_mem_finSeqs hsf hk)
            have hleN := CapturePatterns.le_def Pₙ
            exact sep_mem_of_definable (by unfold ForcingPoset.Compat; zfdef [hleN]) Pₙ.P_mem
          have hDk_d : Pₙ.IsDense Dk := fun q hq ↦ by
            by_cases hc' : Pₙ.Compat q w₀
            · obtain ⟨z, hz, hzq, hzw₀⟩ := hc'
              have hor := hr_h.imp
                (fun h ↦ hDec.pos_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h)
                (fun h ↦ hDec.neg_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h)
              obtain ⟨q', hq', hq'z, hm⟩ :=
                hDec.dense_union_child nd hsf w₀ (hG₁.subset hw₀G) hor k hk p
                  (hG₀.subset hpG) hp0 hw₀p hFp z hz hzw₀
              exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inr hm⟩, hq'z.trans hzq⟩
            · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inl hc'⟩, Pₙ.le_refl q hq⟩
          obtain ⟨q', hq'G, hq'D⟩ := hG₁.meets_dense Dk hDk_m hDk_d
          rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | hm
          · exact (hnc (hG₁.compat hq'G hw₀G)).elim
          · exact ⟨q', hq'G, hm⟩
        have hun : x ∈ apply E nd ↔ ∃ k ∈ ZFSet.omega.{u}, x ∈ apply E (snocSeq nd k) := by
          rw [hEs, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hx_c, h⟩⟩
        have hpos_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hpos → x ∈ apply E nd := fun r hrG hrH ↦ by
          obtain ⟨w₁, hw₁G, hw₁r, hw₁p⟩ := hG₁.directed hrG (hproj_mem hpG)
          let Dw := ZFSet.sep (fun q ↦ ¬ Pₙ.Compat q w₁ ∨
            ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq nd k) q ∈ Hpos) Pₙ.P
          have hDw_m : Dw ∈ M := by
            have _ := Pₙ.P_mem; have _ := Pₙ.le_mem; have _ := hHpos_m
            have _ : w₁ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hw₁G)
            have _ : nd ∈ M := TransitiveModel.trans hfs_m hsf
            have hleN := CapturePatterns.le_def Pₙ
            exact sep_mem_of_definable (by
              unfold ForcingPoset.Compat
              zfdef [hleN, def_snocSeq, hsn_m]) Pₙ.P_mem
          have hDw_d : Pₙ.IsDense Dw := fun q hq ↦ by
            by_cases hc' : Pₙ.Compat q w₁
            · obtain ⟨z, hz, hzq, hzw₁⟩ := hc'
              obtain ⟨q', hq', hq'z, k, hk, hkq'⟩ :=
                (hDec.union nd hsf p (hG₀.subset hpG) hFp w₁ (hG₁.subset hw₁G) hw₁p).1
                  (hDec.pos_down nd r w₁ hrH (hG₁.subset hw₁G) hw₁r) z hz hzw₁
              exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inr ⟨k, hk, hkq'⟩⟩, hq'z.trans hzq⟩
            · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inl hc'⟩, Pₙ.le_refl q hq⟩
          obtain ⟨q', hq'G, hq'D⟩ := hG₁.meets_dense Dw hDw_m hDw_d
          rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | ⟨k, hk, hkq'⟩
          · exact (hnc (hG₁.compat hq'G hw₁G)).elim
          · exact hun.mpr ⟨k, hk, (ih _ (hβ ▸ (hch k hk).2) _ (hch k hk).1 rfl (hch_dec k hk)).1.mpr
              ⟨q', hq'G, hkq'⟩⟩
        have hneg_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hneg → x ∉ apply E nd := fun r hrG hrH hm ↦ by
          obtain ⟨k, hk, hxk⟩ := hun.mp hm
          obtain ⟨r', hr'G, hr'P⟩ :=
            (ih _ (hβ ▸ (hch k hk).2) _ (hch k hk).1 rfl (hch_dec k hk)).1.mp hxk
          obtain ⟨w, hwG, hwr, hwr'⟩ := hG₁.directed hrG hr'G
          obtain ⟨z, hzG, hzw, hzp⟩ := hG₁.directed hwG (hproj_mem hpG)
          exact (hDec.union nd hsf p (hG₀.subset hpG) hFp z (hG₁.subset hzG) hzp).2.2
            (hDec.neg_down nd r z hrH (hG₁.subset hzG) (hzw.trans hwr)) k hk z (hG₁.subset hzG)
            (Pₙ.le_refl z (hG₁.subset hzG))
            (hDec.pos_down _ r' z hr'P (hG₁.subset hzG) (hzw.trans hwr'))
        exact ⟨⟨fun hm ↦ hr_h.elim (fun h ↦ ⟨r_h, hr_hG, h⟩)
            (fun h ↦ (hneg_i r_h hr_hG h hm).elim), fun ⟨r, hrG, hrH⟩ ↦ hpos_i r hrG hrH⟩,
          ⟨fun hnm ↦ hr_h.elim (fun h ↦ (hnm (hpos_i r_h hr_hG h)).elim)
            (fun h ↦ ⟨r_h, hr_hG, h⟩), fun ⟨r, hrG, hrH⟩ ↦ hneg_i r hrG hrH⟩⟩
  have hdec0 : ∃ r ∈ G₁, ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg := by
    let Dr := ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r (apply emb.fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₙ.P
    have hDr_m : Dr ∈ M := by
      have _ := Pₙ.P_mem; have _ := Pₙ.le_mem; have _ := hHpos_m; have _ := hHneg_m
      have _ : apply emb.fn p₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (emb.apply_mem_P hp₀P)
      have hleN := CapturePatterns.le_def Pₙ
      exact sep_mem_of_definable (by unfold ForcingPoset.Compat; zfdef [hleN]) Pₙ.P_mem
    have hDr_d : Pₙ.IsDense Dr := fun r hr ↦ by
      by_cases hc : Pₙ.Compat r (apply emb.fn p₀)
      · obtain ⟨w, hw, hwr, hwp₀⟩ := hc
        obtain ⟨r', hr', hr'w, hm⟩ := hDec.dense_root w hw hwp₀
        exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', Or.inr hm⟩, hr'w.trans hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, Or.inl hc⟩, Pₙ.le_refl r hr⟩
    obtain ⟨r, hrG, hrD⟩ := hG₁.meets_dense Dr hDr_m hDr_d
    rcases (ZFSet.mem_sep.mp hrD).2 with hnc | hm
    · exact (hnc (hG₁.compat hrG (hproj_mem hp₀G))).elim
    · exact ⟨r, hrG, hm⟩
  exact hmain (apply rk' ∅) ∅ hdom0 rfl hdec0

/-- Wrapper instantiating `buildCodeDec_sound_aux` at `val G₁ (iterZName)`. -/
private theorem buildCodeDec_sound
    {S : RemapStageData s c P_tag δ}
    {n : ℕ} (emb : CompleteEmbedding (S.iters 0).poset (S.iters n).poset)
    {C_nice p₀ Hpos Hneg : ZFSet.{u}}
    (hCm : C_nice ∈ s.middle.carrier)
    (hHpos_m : Hpos ∈ s.middle.carrier) (hHneg_m : Hneg ∈ s.middle.carrier)
    (hC_rsub : C_nice ⊆ ZFSet.prod (codeBase (zfNat n)) (S.iters 0).poset.P)
    (hDec : CodeDecRel s c δ emb n C_nice p₀ Hpos Hneg)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (S.iters n).poset G₁)
    (hproj : emb.preimage G₁ = G₀) (hp₀G : p₀ ∈ G₀)
    {E α' rk' : ZFSet.{u}}
    (hEv : IsCodeEval (s.middle.extend (S.iters n).poset hG₁).carrier
      (cantorRealsIn (s.middle.extend (S.iters n).poset hG₁).carrier)
      (zfNat n) (evalNicePair G₀ (codeBase (zfNat n)) C_nice) E α' rk')
    (hdom0 : ∅ ∈ dom E) :
    (val G₁ ((baseEmbedIter S n).mapName ((baseTowerLift s c).z_name n)) ∈ apply E ∅ ↔
      ∃ r ∈ G₁, ZFSet.pair ∅ r ∈ Hpos) ∧
    (val G₁ ((baseEmbedIter S n).mapName ((baseTowerLift s c).z_name n)) ∉ apply E ∅ ↔
      ∃ r ∈ G₁, ZFSet.pair ∅ r ∈ Hneg) := by
  have hx_c : val G₁ ((baseEmbedIter S n).mapName ((baseTowerLift s c).z_name n)) ∈
      tuples (s.middle.extend (S.iters n).poset hG₁).carrier
        (cantorRealsIn (s.middle.extend (S.iters n).poset hG₁).carrier) (zfNat n) := by
    have ⟨hH₁, hW₁⟩ := Tools.ro_generic_of hG₁
    have hz := iterZName_mem_tuples S n hH₁
    have hv := val_iterZName S n hG₁
    have hval_z : val G₁ ((baseEmbedIter S n).mapName ((baseTowerLift s c).z_name n)) =
        val ((baseEmbedIter S n).preimage G₁) ((baseTowerLift s c).z_name n) :=
      (baseEmbedIter S n).val_mapName ((baseTowerLift s c).z_isName n).isName
    have hcast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
        {z : ZFSet.{u}}, W₁ = W₂ →
        z ∈ tuples W₁ (cantorRealsIn W₁) (zfNat n) →
        z ∈ tuples W₂ (cantorRealsIn W₂) (zfNat n) := by
      rintro _ _ _ _ _ rfl; exact id
    rw [hval_z, ← hv]; exact hcast hW₁ hz
  have hx_on : ∀ a ∈ (extraZeroLift s c n).P,
      a ∈ (baseEmbedIter S n).preimage G₁ →
        CaptureVertices.On (zfNat n)
          (val G₁ ((baseEmbedIter S n).mapName ((baseTowerLift s c).z_name n))) a := by
    intro a _ haG i hi
    have hGb := generic_down_ground ((baseEmbedIter S n).preimage_isGeneric hG₁)
    have hv : val G₁ ((baseEmbedIter S n).mapName ((baseTowerLift s c).z_name n)) =
        val ((baseEmbedIter S n).preimage G₁) (sacksTupleName c n) :=
      (baseEmbedIter S n).val_mapName ((baseTowerLift s c).z_isName n).isName
    rw [hv, apply_val_sacksTupleName c hGb hi]
    exact inTreeBody_of_generic c hGb hi haG
  exact buildCodeDec_sound_aux emb hCm hHpos_m hHneg_m hC_rsub hDec hG₀ hG₁ hproj hp₀G
    hx_c hx_on hEv hdom0

set_option linter.longDeclaration false in
/-- From `IsCodeRankNice P₀ n C_nice rk_nice p₀` in `M`, construct a genuine
`CodeDecRel` pair `(Hpos, Hneg) ∈ M` by transfinite recursion on `aleph1In M`
(via `exists_recursion_of_definable`), completely avoiding `ZFFormula` encoding
of `IsCodeEval`. -/
theorem buildCodeDec_of_isCodeRankNice
    {S : RemapStageData s c P_tag δ}
    {n : ℕ} (emb : CompleteEmbedding (S.iters 0).poset (S.iters n).poset)
    {C_nice rk_nice p₀ : ZFSet.{u}}
    (hCm : C_nice ∈ s.middle.carrier) (hrkm : rk_nice ∈ s.middle.carrier)
    (hRN : IsCodeRankNice (S.iters 0).poset n C_nice rk_nice p₀) :
    ∃ Hpos ∈ s.middle.carrier, ∃ Hneg ∈ s.middle.carrier,
      CodeDecRel s c δ emb n C_nice p₀ Hpos Hneg ∧
      ∀ (G₀ : Set ZFSet.{u}) (_hG₀ : IsGeneric (S.iters 0).poset G₀)
        (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (S.iters n).poset G₁),
        emb.preimage G₁ = G₀ → p₀ ∈ G₀ →
        ∀ E α rk, IsCodeEval (s.middle.extend (S.iters n).poset hG₁).carrier
          (cantorRealsIn (s.middle.extend (S.iters n).poset hG₁).carrier)
          (zfNat n) (evalNicePair G₀ (codeBase (zfNat n)) C_nice) E α rk →
        ∅ ∈ dom E →
          (val G₁ ((baseEmbedIter S n).mapName ((baseTowerLift s c).z_name n)) ∈ apply E ∅ ↔
            ∃ r ∈ G₁, ZFSet.pair ∅ r ∈ Hpos) ∧
          (val G₁ ((baseEmbedIter S n).mapName ((baseTowerLift s c).z_name n)) ∉ apply E ∅ ↔
            ∃ r ∈ G₁, ZFSet.pair ∅ r ∈ Hneg) := by
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters n).poset
  let α := aleph1In M
  let P_H := ZFSet.prod ({zfNat.{u} 0, zfNat.{u} 1} : ZFSet.{u})
    (ZFSet.prod (finSeqs ZFSet.omega.{u}) Pₙ.P)
  let B := powersetIn M P_H
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ M := TransitiveModel.trans omega_mem hnw
  have h0m : zfNat.{u} 0 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have h01m : ({zfNat.{u} 0, zfNat.{u} 1} : ZFSet.{u}) ∈ M :=
    TransitiveModel.upair_mem h0m h1m
  have hfs_m : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem omega_mem
  have hPH_m : P_H ∈ M := prod_mem h01m (prod_mem hfs_m Pₙ.P_mem)
  have hB_m : B ∈ M := powersetIn_mem hPH_m
  have hα_m : α ∈ M := aleph1In_mem
  have hα_ord : α.IsOrdinal := isOrdinal_aleph1In
  have ⟨hp₀P, hC_rsub, hrk_sub, hC_det, hrk_det, hroot_den, hstep_den⟩ := hRN
  have hp₀m : p₀ ∈ M := TransitiveModel.trans P₀.P_mem hp₀P
  -- Unique label helper: only `p₂` needs to lie below `p₀` (since `w ≤ p₂ ≤ p₀`!).
  have hC_uniq : ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ l₁ ∈ codeLabel (zfNat n), ∀ l₂ ∈ codeLabel (zfNat n),
      ∀ p₁ ∈ P₀.P, ∀ p₂ ∈ P₀.P, P₀.Le p₂ p₀ →
      ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p₁) → Pₙ.Le r (apply emb.fn p₂) →
      ForcesInNice P₀ C_nice p₁ (ZFSet.pair t l₁) →
      ForcesInNice P₀ C_nice p₂ (ZFSet.pair t l₂) → l₁ = l₂ := by
    intro t ht l₁ hl₁ l₂ hl₂ p₁ hp₁ p₂ hp₂ hp₂0 r hr hle₁ hle₂ hF₁ hF₂
    obtain ⟨w, hw, hwp₁, hwp₂⟩ := emb_compat_reflect emb hp₁ hp₂ hr hle₁ hle₂
    exact hC_det t ht l₁ hl₁ l₂ hl₂ w hw (hwp₂.trans hp₂0) (hF₁.mono hw hwp₁) (hF₂.mono hw hwp₂)
  have hcl_leaf : ∀ i ∈ zfNat.{u} n, ∀ j ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) ∈ codeLabel (zfNat n) :=
    fun i hi j hj k hk ↦ ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
        ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩,
        i, hi, j, hj, k, hk, rfl⟩))
  have hcl_0 : zfNat.{u} 0 ∈ codeLabel (zfNat n) :=
    ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_pair.mpr (Or.inl rfl)))
  have hcl_1 : zfNat.{u} 1 ∈ codeLabel (zfNat n) :=
    ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))
  have h01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun e ↦ by have := zfNat_injective e; omega
  let RawPos (Hp : ZFSet.{u}) (β t r : ZFSet.{u}) : Prop :=
    ∃ p ∈ P₀.P, P₀.Le p p₀ ∧ Pₙ.Le r (apply emb.fn p) ∧
      ForcesInNice P₀ rk_nice p (ZFSet.pair t β) ∧
      ((∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ForcesInNice P₀ C_nice p
            (ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)))) ∧
          ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
            r = ZFSet.pair a u ∧ a ∈ leafPos s c n i j k) ∨
       (ForcesInNice P₀ C_nice p (ZFSet.pair t (zfNat 0)) ∧
          ZFSet.pair (zfNat 1) (ZFSet.pair (snocSeq t (zfNat 0)) r) ∈ Hp) ∨
       (ForcesInNice P₀ C_nice p (ZFSet.pair t (zfNat 1)) ∧
          ∃ k ∈ ZFSet.omega.{u},
            ZFSet.pair (zfNat 0) (ZFSet.pair (snocSeq t k) r) ∈ Hp))
  let RawNeg (Hp : ZFSet.{u}) (β t r : ZFSet.{u}) : Prop :=
    ∃ p ∈ P₀.P, P₀.Le p p₀ ∧ Pₙ.Le r (apply emb.fn p) ∧
      ForcesInNice P₀ rk_nice p (ZFSet.pair t β) ∧
      ((∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ForcesInNice P₀ C_nice p
            (ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)))) ∧
          ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
            r = ZFSet.pair a u ∧ a ∈ leafNeg s c n i j k) ∨
       (ForcesInNice P₀ C_nice p (ZFSet.pair t (zfNat 0)) ∧
          ZFSet.pair (zfNat 0) (ZFSet.pair (snocSeq t (zfNat 0)) r) ∈ Hp) ∨
       (ForcesInNice P₀ C_nice p (ZFSet.pair t (zfNat 1)) ∧
          ∀ k ∈ ZFSet.omega.{u}, ∀ q ∈ Pₙ.P, Pₙ.Le q r →
            ZFSet.pair (zfNat 0) (ZFSet.pair (snocSeq t k) q) ∉ Hp))
  let Step (β prev y : ZFSet.{u}) : Prop :=
    y ∈ B ∧ ∀ z ∈ P_H, z ∈ y ↔ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ r ∈ Pₙ.P,
      ∃ Hp ∈ M, (∀ w ∈ M, w ∈ Hp ↔ ∃ u ∈ ran prev, w ∈ u) ∧
      ((z = ZFSet.pair (zfNat 0) (ZFSet.pair t r) ∧ RawPos Hp β t r) ∨
       (z = ZFSet.pair (zfNat 1) (ZFSet.pair t r) ∧ RawNeg Hp β t r))
  have hsn_m : ∀ a ∈ M, ∀ b ∈ M, snocSeq a b ∈ M := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have hdef_fin_C : Definable2 M fun p u ↦ ForcesInNice P₀ C_nice p u := by
    have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := hCm
    have hle0 := CapturePatterns.le_def P₀
    dsimp only [ForcesInNice]; zfdef [hle0]
  have hdef_fin_rk : Definable2 M fun p u ↦ ForcesInNice P₀ rk_nice p u := by
    have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := hrkm
    have hle0 := CapturePatterns.le_def P₀
    dsimp only [ForcesInNice]; zfdef [hle0]
  have hdef_lp : DefinablePred M fun ρ ↦ ρ 0 ∈ leafPos s c n (ρ 1) (ρ 2) (ρ 3) := by
    have _ := (extraZeroLift s c n).P_mem
    have h1 : DefinablePred M fun ρ ↦
        ρ 0 ∈ (extraZeroLift s c n).P ∧
        (∃ t ∈ apply (ρ 0) (ρ 1), ρ 2 ∈ dom t ∧ apply t (ρ 2) = ρ 3) ∧
        (∀ t ∈ apply (ρ 0) (ρ 1), ρ 2 ∈ dom t → apply t (ρ 2) = ρ 3) := by
      zfdef [def_app, app_mem, def_dom]
    exact h1.of_iff fun _ _ ↦ by simp only [leafPos, ZFSet.mem_sep]
  have hdef_ln : DefinablePred M fun ρ ↦ ρ 0 ∈ leafNeg s c n (ρ 1) (ρ 2) (ρ 3) := by
    have _ := (extraZeroLift s c n).P_mem
    have h1 : DefinablePred M fun ρ ↦
        ρ 0 ∈ (extraZeroLift s c n).P ∧
        (∃ t ∈ apply (ρ 0) (ρ 1), ρ 2 ∈ dom t ∧ apply t (ρ 2) ≠ ρ 3) ∧
        (∀ t ∈ apply (ρ 0) (ρ 1), ρ 2 ∈ dom t → apply t (ρ 2) ≠ ρ 3) := by
      zfdef [def_app, app_mem, def_dom]
    exact h1.of_iff fun _ _ ↦ by simp only [leafNeg, ZFSet.mem_sep]
  have hdef_sn : Definable3 M fun y t k ↦ y = snocSeq t k :=
    (def_snocSeq (V := M)).of_iff fun _ _ ↦ Iff.rfl
  have hdef_rp : DefinablePred M fun ρ ↦ RawPos (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
    have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
    have _ := emb.fn_mem; have _ := hp₀m; have _ := hnv; have _ := h0m; have _ := h1m; have _ := h2m
    have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem (S.iters n).mem
    have hle0 := CapturePatterns.le_def P₀; have hleN := CapturePatterns.le_def Pₙ
    have h1 : DefinablePred M fun ρ ↦
        ∃ p ∈ P₀.P, P₀.Le p p₀ ∧ Pₙ.Le (ρ 3) (apply emb.fn p) ∧
          ForcesInNice P₀ rk_nice p (ZFSet.pair (ρ 2) (ρ 1)) ∧
          ((∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
              ForcesInNice P₀ C_nice p
                (ZFSet.pair (ρ 2) (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)))) ∧
              ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
                ρ 3 = ZFSet.pair a u ∧
                (∃ t ∈ apply a i, j ∈ dom t ∧ apply t j = k) ∧
                (∀ t ∈ apply a i, j ∈ dom t → apply t j = k)) ∨
           (ForcesInNice P₀ C_nice p (ZFSet.pair (ρ 2) (zfNat 0)) ∧
              ∃ sc ∈ M, sc = snocSeq (ρ 2) (zfNat 0) ∧
                ZFSet.pair (zfNat 1) (ZFSet.pair sc (ρ 3)) ∈ ρ 0) ∨
           (ForcesInNice P₀ C_nice p (ZFSet.pair (ρ 2) (zfNat 1)) ∧
              ∃ k ∈ ZFSet.omega.{u}, ∃ sc ∈ M, sc = snocSeq (ρ 2) k ∧
                ZFSet.pair (zfNat 0) (ZFSet.pair sc (ρ 3)) ∈ ρ 0)) := by
      zfdef [hle0, hleN, hdef_fin_C, hdef_fin_rk, def_app, app_mem, def_dom, hdef_sn]
    exact h1.of_iff fun ρ hρ ↦ by
      dsimp only [RawPos]
      refine exists_congr fun p ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ or_congr ?_ (or_congr ?_ ?_)
      · exact exists_congr fun i ↦ and_congr_right fun _ ↦
          exists_congr fun j ↦ and_congr_right fun _ ↦
          exists_congr fun k ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun a ↦ and_congr_right fun ha ↦
          exists_congr fun u ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
            simp only [leafPos, ZFSet.mem_sep, ha, true_and]
      · exact and_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
           fun hm ↦ ⟨_, hsn_m _ (hρ 2) _ h0m, rfl, hm⟩⟩
      · exact and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦
          ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
           fun hm ↦ ⟨_, hsn_m _ (hρ 2) _ (TransitiveModel.trans omega_mem hk), rfl, hm⟩⟩
  have hdef_rn : DefinablePred M fun ρ ↦ RawNeg (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
    have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
    have _ := emb.fn_mem; have _ := hp₀m; have _ := hnv; have _ := h0m; have _ := h1m; have _ := h2m
    have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem (S.iters n).mem
    have hle0 := CapturePatterns.le_def P₀; have hleN := CapturePatterns.le_def Pₙ
    have h1 : DefinablePred M fun ρ ↦
        ∃ p ∈ P₀.P, P₀.Le p p₀ ∧ Pₙ.Le (ρ 3) (apply emb.fn p) ∧
          ForcesInNice P₀ rk_nice p (ZFSet.pair (ρ 2) (ρ 1)) ∧
          ((∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
              ForcesInNice P₀ C_nice p
                (ZFSet.pair (ρ 2) (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)))) ∧
              ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
                ρ 3 = ZFSet.pair a u ∧
                (∃ t ∈ apply a i, j ∈ dom t ∧ apply t j ≠ k) ∧
                (∀ t ∈ apply a i, j ∈ dom t → apply t j ≠ k)) ∨
           (ForcesInNice P₀ C_nice p (ZFSet.pair (ρ 2) (zfNat 0)) ∧
              ∃ sc ∈ M, sc = snocSeq (ρ 2) (zfNat 0) ∧
                ZFSet.pair (zfNat 0) (ZFSet.pair sc (ρ 3)) ∈ ρ 0) ∨
           (ForcesInNice P₀ C_nice p (ZFSet.pair (ρ 2) (zfNat 1)) ∧
              ∀ k ∈ ZFSet.omega.{u}, ∀ q ∈ Pₙ.P, Pₙ.Le q (ρ 3) →
                ∀ sc ∈ M, sc = snocSeq (ρ 2) k →
                  ZFSet.pair (zfNat 0) (ZFSet.pair sc q) ∉ ρ 0)) := by
      zfdef [hle0, hleN, hdef_fin_C, hdef_fin_rk, def_app, app_mem, def_dom, hdef_sn]
    exact h1.of_iff fun ρ hρ ↦ by
      dsimp only [RawNeg]
      refine exists_congr fun p ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ or_congr ?_ (or_congr ?_ ?_)
      · exact exists_congr fun i ↦ and_congr_right fun _ ↦
          exists_congr fun j ↦ and_congr_right fun _ ↦
          exists_congr fun k ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          exists_congr fun a ↦ and_congr_right fun ha ↦
          exists_congr fun u ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
            simp only [leafNeg, ZFSet.mem_sep, ha, true_and]
      · exact and_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
           fun hm ↦ ⟨_, hsn_m _ (hρ 2) _ h0m, rfl, hm⟩⟩
      · exact and_congr_right fun _ ↦ forall_congr' fun k ↦ imp_congr_right fun hk ↦
          forall_congr' fun q ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
          ⟨fun h hm ↦ h _ (hsn_m _ (hρ 2) _ (TransitiveModel.trans omega_mem hk)) rfl hm,
           fun h _ _ he hm ↦ h (he ▸ hm)⟩
  have hdef_step : Definable3 M Step := by
    have hT := TransitiveModel.trans (M := M)
    have hN := TransitiveModel.nonempty (M := M)
    have hmem_ran : Definable2 M fun u prev ↦ u ∈ ran prev :=
      (DefinablePred.ex (Delta0Pred.pair_mem hT hN 0 1 2).toDefinable).of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ, mem_ran]
        exact ⟨fun ⟨a, _, ha⟩ ↦ ⟨a, ha⟩,
          fun ⟨a, ha⟩ ↦ ⟨a, hT (dom_mem (hρ 1)) (mem_dom.mpr ⟨ρ 0, ha⟩), ha⟩⟩
    have hHp_def : Definable2 M fun Hp prev ↦ ∀ w ∈ M, w ∈ Hp ↔ ∃ u ∈ ran prev, w ∈ u :=
      (DefinablePred.all ((DefinablePred.mem hN 0 1).iff
        (DefinablePred.ex ((hmem_ran.reindex fun | 0 => 0 | _ => 3).and
          (DefinablePred.mem hN 1 0))))).of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        refine forall_congr' fun w ↦ imp_congr_right fun _ ↦ iff_congr Iff.rfl ?_
        exact ⟨fun ⟨u, _, hr, hw⟩ ↦ ⟨u, hr, hw⟩,
          fun ⟨u, hr, hw⟩ ↦ ⟨u, hT (ran_mem (hρ 1)) hr, hr, hw⟩⟩
    have hbody : DefinablePred M fun ρ ↦
        (ρ 0 = ZFSet.pair (zfNat 0) (ZFSet.pair (ρ 3) (ρ 2)) ∧
          RawPos (ρ 1) (ρ 4) (ρ 3) (ρ 2)) ∨
        (ρ 0 = ZFSet.pair (zfNat 1) (ZFSet.pair (ρ 3) (ρ 2)) ∧
          RawNeg (ρ 1) (ρ 4) (ρ 3) (ρ 2)) := by
      have hp0 : DefinablePred M fun ρ ↦
          ρ 0 = ZFSet.pair (zfNat 0) (ZFSet.pair (ρ 3) (ρ 2)) := by
        have _ := h0m; zfdef
      have hp1 : DefinablePred M fun ρ ↦
          ρ 0 = ZFSet.pair (zfNat 1) (ZFSet.pair (ρ 3) (ρ 2)) := by
        have _ := h1m; zfdef
      exact (hp0.and (hdef_rp.reindex fun | 0 => 1 | 1 => 4 | 2 => 3 | _ => 2)).or
        (hp1.and (hdef_rn.reindex fun | 0 => 1 | 1 => 4 | 2 => 3 | _ => 2))
    have hiff_z : DefinablePred M fun ρ ↦
        ρ 0 ∈ ρ 3 ↔ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ r ∈ Pₙ.P, ∃ Hp ∈ M,
          (∀ w ∈ M, w ∈ Hp ↔ ∃ u ∈ ran (ρ 2), w ∈ u) ∧
          ((ρ 0 = ZFSet.pair (zfNat 0) (ZFSet.pair t r) ∧ RawPos Hp (ρ 1) t r) ∨
           (ρ 0 = ZFSet.pair (zfNat 1) (ZFSet.pair t r) ∧ RawNeg Hp (ρ 1) t r)) :=
      ((DefinablePred.mem hN 0 3).iff
        (DefinablePred.bex_const hT hfs_m
          (DefinablePred.bex_const hT Pₙ.P_mem
            (DefinablePred.ex
              ((hHp_def.reindex fun | 0 => 0 | _ => 5).and
                (hbody.reindex fun | 0 => 3 | 1 => 0 | 2 => 1 | 3 => 2 | _ => 4)))))).of_iff
        fun _ _ ↦ Iff.rfl
    exact ((DefinablePred.mem_const hB_m 2).and
      (DefinablePred.ball_const hT hPH_m
        (hiff_z.reindex fun | 0 => 0 | 1 => 1 | 2 => 2 | _ => 3))).of_iff
      fun _ _ ↦ by dsimp only [Step]; exact Iff.rfl
  have h0B : (∅ : ZFSet.{u}) ∈ B := (mem_powersetIn hPH_m).mpr
    ⟨empty_mem M, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨T, hTm, hTf, hTstep⟩ := exists_recursion_of_definable hα_m hα_ord hB_m h0B hdef_step
  have hHp_eq : ∀ prev ∈ M, ∀ Hp ∈ M,
      (∀ w ∈ M, w ∈ Hp ↔ ∃ u ∈ ran prev, w ∈ u) ↔ Hp = ZFSet.sUnion (ran prev) := by
    intro prev hprev Hp hHp
    have hsm : ZFSet.sUnion (ran prev) ∈ M := sUnion_mem (ran_mem hprev)
    constructor
    · intro h; refine ZFSet.ext fun w ↦ ?_
      by_cases hw : w ∈ M
      · exact (h w hw).trans ZFSet.mem_sUnion.symm
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans hHp h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans hsm h1)).elim⟩
    · rintro rfl w _; exact ZFSet.mem_sUnion
  have hT_ok : ∀ β ∈ α,
      apply T β ∈ B ∧ ∀ z ∈ P_H, z ∈ apply T β ↔ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ r ∈ Pₙ.P,
        (z = ZFSet.pair (zfNat 0) (ZFSet.pair t r) ∧
          RawPos (ZFSet.sUnion (ran (restrict T β))) β t r) ∨
        (z = ZFSet.pair (zfNat 1) (ZFSet.pair t r) ∧
          RawNeg (ZFSet.sUnion (ran (restrict T β))) β t r) := fun β hβ ↦ by
    let prev := restrict T β
    let Hp := ZFSet.sUnion (ran prev)
    have hprevm : prev ∈ M := restrict_mem hTm (TransitiveModel.trans hα_m hβ)
    have hHpm : Hp ∈ M := sUnion_mem (ran_mem hprevm)
    have hst := hTstep β hβ (by
      let y := ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ r ∈ Pₙ.P,
        (z = ZFSet.pair (zfNat 0) (ZFSet.pair t r) ∧ RawPos Hp β t r) ∨
        (z = ZFSet.pair (zfNat 1) (ZFSet.pair t r) ∧ RawNeg Hp β t r)) P_H
      have hym : y ∈ M := by
        have hT := TransitiveModel.trans (M := M)
        have hβm : β ∈ M := TransitiveModel.trans hα_m hβ
        have hp0 : DefinablePred M fun ρ ↦
            ρ 0 = ZFSet.pair (zfNat 0) (ZFSet.pair (ρ 2) (ρ 1)) := by
          have _ := h0m; zfdef
        have hp1 : DefinablePred M fun ρ ↦
            ρ 0 = ZFSet.pair (zfNat 1) (ZFSet.pair (ρ 2) (ρ 1)) := by
          have _ := h1m; zfdef
        have hdef_y : Definable1 M fun z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ r ∈ Pₙ.P,
            (z = ZFSet.pair (zfNat 0) (ZFSet.pair t r) ∧ RawPos Hp β t r) ∨
            (z = ZFSet.pair (zfNat 1) (ZFSet.pair t r) ∧ RawNeg Hp β t r) := by
          have hrp2 : Definable2 M fun r t ↦ RawPos Hp β t r :=
            (((hdef_rp.spec hHpm).spec hβm).reindex fun | 0 => 1 | _ => 0).of_iff fun ρ _ ↦ by
              simp only [envCons_zero, envCons_succ, Function.comp_apply]
          have hrn2 : Definable2 M fun r t ↦ RawNeg Hp β t r :=
            (((hdef_rn.spec hHpm).spec hβm).reindex fun | 0 => 1 | _ => 0).of_iff fun ρ _ ↦ by
              simp only [envCons_zero, envCons_succ, Function.comp_apply]
          have hpair_d : DefinablePred M fun ρ ↦
              (ρ 2 = ZFSet.pair (zfNat 0) (ZFSet.pair (ρ 1) (ρ 0)) ∧ RawPos Hp β (ρ 1) (ρ 0)) ∨
              (ρ 2 = ZFSet.pair (zfNat 1) (ZFSet.pair (ρ 1) (ρ 0)) ∧ RawNeg Hp β (ρ 1) (ρ 0)) :=
            ((hp0.reindex fun | 0 => 2 | 1 => 0 | _ => 1).and hrp2).or
            ((hp1.reindex fun | 0 => 2 | 1 => 0 | _ => 1).and hrn2)
          exact (DefinablePred.bex_const hT hfs_m
            (DefinablePred.bex_const hT Pₙ.P_mem hpair_d)).of_iff fun _ _ ↦ by
            simp only [envCons_zero, envCons_succ]
        exact sep_mem_of_definable hdef_y hPH_m
      exact ⟨y, (mem_powersetIn hPH_m).mpr ⟨hym, ZFSet.sep_subset⟩,
        (mem_powersetIn hPH_m).mpr ⟨hym, ZFSet.sep_subset⟩,
        fun z hz ↦ by
          rw [ZFSet.mem_sep]
          constructor
          · rintro ⟨_, t, ht, r, hr, hor⟩
            exact ⟨t, ht, r, hr, Hp, hHpm, (hHp_eq prev hprevm Hp hHpm).mpr rfl, hor⟩
          · rintro ⟨t, ht, r, hr, Hp', hHp'm, heq, hor⟩
            have := (hHp_eq prev hprevm Hp' hHp'm).mp heq
            subst this; exact ⟨hz, t, ht, r, hr, hor⟩⟩)
    refine ⟨hst.1, fun z hz ↦ (hst.2 z hz).trans ?_⟩
    constructor
    · rintro ⟨t, ht, r, hr, Hp', hHp'm, heq, hor⟩
      have := (hHp_eq prev hprevm Hp' hHp'm).mp heq
      subst this; exact ⟨t, ht, r, hr, hor⟩
    · rintro ⟨t, ht, r, hr, hor⟩
      exact ⟨t, ht, r, hr, Hp, hHpm, (hHp_eq prev hprevm Hp hHpm).mpr rfl, hor⟩
  let H_all := ZFSet.sUnion (ran T)
  have hHall_m : H_all ∈ M := sUnion_mem (ran_mem hTm)
  have hHall_iff : ∀ s_tag t r, ZFSet.pair s_tag (ZFSet.pair t r) ∈ H_all ↔
      t ∈ finSeqs ZFSet.omega.{u} ∧ r ∈ Pₙ.P ∧ ∃ β ∈ α,
        (s_tag = zfNat 0 ∧ RawPos (ZFSet.sUnion (ran (restrict T β))) β t r) ∨
        (s_tag = zfNat 1 ∧ RawNeg (ZFSet.sUnion (ran (restrict T β))) β t r) := by
    intro s_tag t r; constructor
    · intro h
      obtain ⟨y, hy, hm⟩ := ZFSet.mem_sUnion.mp h
      obtain ⟨β, hβT⟩ := mem_ran.mp hy
      have hβα := (ZFSet.pair_mem_prod.mp (hTf.1 hβT)).1
      rw [← apply_eq_of_mem (isFunction_of_isFunc hTf) hβT] at hm
      have hok := hT_ok β hβα
      have hzPH := ((mem_powersetIn hPH_m).mp hok.1).2 hm
      obtain ⟨t', ht', r', hr', hor⟩ := (hok.2 _ hzPH).mp hm
      rcases hor with ⟨he, hrp⟩ | ⟨he, hrn⟩
      · obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        exact ⟨ht', hr', β, hβα, Or.inl ⟨rfl, hrp⟩⟩
      · obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        exact ⟨ht', hr', β, hβα, Or.inr ⟨rfl, hrn⟩⟩
    · rintro ⟨ht, hr, β, hβα, hor⟩
      have hok := hT_ok β hβα
      have hmem_pair : ∀ s', (s' = zfNat 0 ∨ s' = zfNat 1) →
          ZFSet.pair s' (ZFSet.pair t r) ∈ P_H := fun s' hs' ↦
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr hs', ZFSet.pair_mem_prod.mpr ⟨ht, hr⟩⟩
      have hmem_y : ZFSet.pair s_tag (ZFSet.pair t r) ∈ apply T β := by
        rcases hor with ⟨rfl, hrp⟩ | ⟨rfl, hrn⟩
        · exact (hok.2 _ (hmem_pair _ (Or.inl rfl))).mpr ⟨t, ht, r, hr, Or.inl ⟨rfl, hrp⟩⟩
        · exact (hok.2 _ (hmem_pair _ (Or.inr rfl))).mpr ⟨t, ht, r, hr, Or.inr ⟨rfl, hrn⟩⟩
      exact ZFSet.mem_sUnion.mpr ⟨apply T β,
        mem_ran.mpr ⟨β, pair_apply_mem (isFunction_of_isFunc hTf)
          ((dom_eq_of_isFunc hTf).symm ▸ hβα)⟩, hmem_y⟩
  have hHall_sub : ∀ {β : ZFSet.{u}}, β ∈ α → ∀ {s_tag t r : ZFSet.{u}},
      ZFSet.pair s_tag (ZFSet.pair t r) ∈ ZFSet.sUnion (ran (restrict T β)) →
      ZFSet.pair s_tag (ZFSet.pair t r) ∈ H_all := fun _ _ _ _ hm ↦ by
    obtain ⟨y, hy, hmy⟩ := ZFSet.mem_sUnion.mp hm
    obtain ⟨γ, hγ⟩ := mem_ran.mp hy
    exact ZFSet.mem_sUnion.mpr ⟨y, mem_ran.mpr ⟨γ, (mem_restrict.mp hγ).1⟩, hmy⟩
  have hleafPos_down : ∀ {i j k a a'}, i ∈ zfNat.{u} n → j ∈ ZFSet.omega.{u} →
      a ∈ leafPos s c n i j k → a' ∈ (extraZeroLift s c n).P →
      (extraZeroLift s c n).Le a' a → a' ∈ leafPos s c n i j k := by
    intro i j k a a' hi hj ha ha' hle
    have hsub := (c.forest.le_iff.mp hle).2.2 i hi
    have hS : IsSacksTree s.ground.carrier (apply a' i) :=
      c.forest.tree (apply_mem_codomain (c.forest.mem_power.mp ha') hi)
    obtain ⟨t, ht, hjt⟩ := sacks_exists_mem_dom hS hj
    exact ZFSet.mem_sep.mpr ⟨ha',
      ⟨t, ht, hjt, (ZFSet.mem_sep.mp ha).2.2 t (hsub ht) hjt⟩,
      fun t' ht' hjt' ↦ (ZFSet.mem_sep.mp ha).2.2 t' (hsub ht') hjt'⟩
  have hleafNeg_down : ∀ {i j k a a'}, i ∈ zfNat.{u} n → j ∈ ZFSet.omega.{u} →
      a ∈ leafNeg s c n i j k → a' ∈ (extraZeroLift s c n).P →
      (extraZeroLift s c n).Le a' a → a' ∈ leafNeg s c n i j k := by
    intro i j k a a' hi hj ha ha' hle
    have hsub := (c.forest.le_iff.mp hle).2.2 i hi
    have hS : IsSacksTree s.ground.carrier (apply a' i) :=
      c.forest.tree (apply_mem_codomain (c.forest.mem_power.mp ha') hi)
    obtain ⟨t, ht, hjt⟩ := sacks_exists_mem_dom hS hj
    exact ZFSet.mem_sep.mpr ⟨ha',
      ⟨t, ht, hjt, (ZFSet.mem_sep.mp ha).2.2 t (hsub ht) hjt⟩,
      fun t' ht' hjt' ↦ (ZFSet.mem_sep.mp ha).2.2 t' (hsub ht') hjt'⟩
  have hHall_down : ∀ {s_tag t r r'},
      ZFSet.pair s_tag (ZFSet.pair t r) ∈ H_all → r' ∈ Pₙ.P → Pₙ.Le r' r →
      ZFSet.pair s_tag (ZFSet.pair t r') ∈ H_all := by
    have haux : ∀ β, ∀ s_tag t r r',
        ZFSet.pair s_tag (ZFSet.pair t r) ∈ ZFSet.sUnion (ran (restrict T β)) →
        r' ∈ Pₙ.P → Pₙ.Le r' r →
        ZFSet.pair s_tag (ZFSet.pair t r') ∈ ZFSet.sUnion (ran (restrict T β)) := by
      intro β; induction β using ZFSet.inductionOn with
      | h β ih =>
        intro s_tag t r r' hm hr' hle
        obtain ⟨y, hy, hmy⟩ := ZFSet.mem_sUnion.mp hm
        obtain ⟨γ, hγ⟩ := mem_ran.mp hy
        obtain ⟨hγT, γ', hγ', w, heq⟩ := mem_restrict.mp hγ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        have hγα : γ ∈ α := (ZFSet.pair_mem_prod.mp (hTf.1 hγT)).1
        rw [← apply_eq_of_mem (isFunction_of_isFunc hTf) hγT] at hmy
        have hok := hT_ok γ hγα
        have hzPH := ((mem_powersetIn hPH_m).mp hok.1).2 hmy
        obtain ⟨t', ht', r₀, _, hor⟩ := (hok.2 _ hzPH).mp hmy
        have hmem_back : ZFSet.pair s_tag (ZFSet.pair t r') ∈ apply T γ →
            ZFSet.pair s_tag (ZFSet.pair t r') ∈ ZFSet.sUnion (ran (restrict T β)) := fun h ↦
          ZFSet.mem_sUnion.mpr ⟨apply T γ, mem_ran.mpr ⟨γ,
            mem_restrict.mpr ⟨(apply_eq_of_mem (isFunction_of_isFunc hTf) hγT) ▸ hγT,
              γ, hγ', apply T γ, rfl⟩⟩, h⟩
        rcases hor with ⟨he, p, hp, hp0, hrp, hFrk, hbr⟩ | ⟨he, p, hp, hp0, hrp, hFrk, hbr⟩
        · obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp he
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          apply hmem_back
          refine (hok.2 _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inl rfl),
            ZFSet.pair_mem_prod.mpr ⟨ht', hr'⟩⟩)).mpr
            ⟨t, ht', r', hr', Or.inl ⟨rfl, p, hp, hp0, hle.trans hrp, hFrk, ?_⟩⟩
          rcases hbr with ⟨i, hi, j, hj, k, hk, hFC, a, ha, u, hu, rfl, ha_l⟩ |
            ⟨hFC, hprev⟩ | ⟨hFC, k, hk, hprev⟩
          · obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hr'
            obtain ⟨_, _, _, _, ha'a, _⟩ := (S.iters n).le_iff.mp hle
            exact Or.inl ⟨i, hi, j, hj, k, hk, hFC, a', ha', u', hu', rfl,
              hleafPos_down hi hj ha_l ha' ha'a⟩
          · exact Or.inr (Or.inl ⟨hFC, ih γ hγ' _ _ _ _ hprev hr' hle⟩)
          · exact Or.inr (Or.inr ⟨hFC, k, hk, ih γ hγ' _ _ _ _ hprev hr' hle⟩)
        · obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp he
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          apply hmem_back
          refine (hok.2 _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inr rfl),
            ZFSet.pair_mem_prod.mpr ⟨ht', hr'⟩⟩)).mpr
            ⟨t, ht', r', hr', Or.inr ⟨rfl, p, hp, hp0, hle.trans hrp, hFrk, ?_⟩⟩
          rcases hbr with ⟨i, hi, j, hj, k, hk, hFC, a, ha, u, hu, rfl, ha_l⟩ |
            ⟨hFC, hprev⟩ | ⟨hFC, hall⟩
          · obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hr'
            obtain ⟨_, _, _, _, ha'a, _⟩ := (S.iters n).le_iff.mp hle
            exact Or.inl ⟨i, hi, j, hj, k, hk, hFC, a', ha', u', hu', rfl,
              hleafNeg_down hi hj ha_l ha' ha'a⟩
          · exact Or.inr (Or.inl ⟨hFC, ih γ hγ' _ _ _ _ hprev hr' hle⟩)
          · exact Or.inr (Or.inr ⟨hFC, fun k hk q hq hqr' ↦ hall k hk q hq (hqr'.trans hle)⟩)
    intro s_tag t r r' hm hr' hle
    obtain ⟨ht, hr, β, hβα, hor⟩ := (hHall_iff s_tag t r).mp hm
    refine (hHall_iff s_tag t r').mpr ⟨ht, hr', β, hβα, ?_⟩
    rcases hor with ⟨rfl, p, hp, hp0, hrp, hFrk, hbr⟩ | ⟨rfl, p, hp, hp0, hrp, hFrk, hbr⟩
    · refine Or.inl ⟨rfl, p, hp, hp0, hle.trans hrp, hFrk, ?_⟩
      rcases hbr with ⟨i, hi, j, hj, k, hk, hFC, a, ha, u, hu, rfl, ha_l⟩ |
        ⟨hFC, hprev⟩ | ⟨hFC, k, hk, hprev⟩
      · obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hr'
        obtain ⟨_, _, _, _, ha'a, _⟩ := (S.iters n).le_iff.mp hle
        exact Or.inl ⟨i, hi, j, hj, k, hk, hFC, a', ha', u', hu', rfl,
          hleafPos_down hi hj ha_l ha' ha'a⟩
      · exact Or.inr (Or.inl ⟨hFC, haux β _ _ _ _ hprev hr' hle⟩)
      · exact Or.inr (Or.inr ⟨hFC, k, hk, haux β _ _ _ _ hprev hr' hle⟩)
    · refine Or.inr ⟨rfl, p, hp, hp0, hle.trans hrp, hFrk, ?_⟩
      rcases hbr with ⟨i, hi, j, hj, k, hk, hFC, a, ha, u, hu, rfl, ha_l⟩ |
        ⟨hFC, hprev⟩ | ⟨hFC, hall⟩
      · obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hr'
        obtain ⟨_, _, _, _, ha'a, _⟩ := (S.iters n).le_iff.mp hle
        exact Or.inl ⟨i, hi, j, hj, k, hk, hFC, a', ha', u', hu', rfl,
          hleafNeg_down hi hj ha_l ha' ha'a⟩
      · exact Or.inr (Or.inl ⟨hFC, haux β _ _ _ _ hprev hr' hle⟩)
      · exact Or.inr (Or.inr ⟨hFC, fun k hk q hq hqr' ↦ hall k hk q hq (hqr'.trans hle)⟩)
  have hHall_disj : ∀ {t r},
      ZFSet.pair (zfNat 0) (ZFSet.pair t r) ∈ H_all →
      ZFSet.pair (zfNat 1) (ZFSet.pair t r) ∉ H_all := by
    have haux : ∀ β, ∀ t r,
        ZFSet.pair (zfNat 0) (ZFSet.pair t r) ∈ H_all →
        ZFSet.pair (zfNat 1) (ZFSet.pair t r) ∈ H_all →
        (∃ p ∈ P₀.P, P₀.Le p p₀ ∧ Pₙ.Le r (apply emb.fn p) ∧
          ForcesInNice P₀ rk_nice p (ZFSet.pair t β)) → False := by
      intro β; induction β using ZFSet.inductionOn with
      | h β ih =>
        intro t r h0 h1 ⟨p, hp, hp0, hrp, hFrk⟩
        obtain ⟨ht, hr, β₁, hβ₁α, hor₁⟩ := (hHall_iff _ t r).mp h0
        obtain ⟨_, _, β₂, hβ₂α, hor₂⟩ := (hHall_iff _ t r).mp h1
        rcases hor₁ with ⟨_, p₁, hp₁, hp₁0, hrp₁, hFrk₁, hbr₁⟩ | ⟨he, _⟩
        · rcases hor₂ with ⟨he, _⟩ | ⟨_, p₂, hp₂, hp₂0, hrp₂, hFrk₂, hbr₂⟩
          · exact h01 he.symm
          · have hβeq : ∀ {β' p'}, p' ∈ P₀.P → P₀.Le p' p₀ → Pₙ.Le r (apply emb.fn p') →
                β' ∈ α → ForcesInNice P₀ rk_nice p' (ZFSet.pair t β') → β' = β := by
              intro β' p' hp' hp'0 hrp' hβ'α hF'
              obtain ⟨w, hw, hwp, hwp'⟩ := emb_compat_reflect emb hp hp' hr hrp hrp'
              have hβα : β ∈ α := by
                obtain ⟨q', hq', _, v, hv, _, hmem⟩ := hFrk.2 p hp (P₀.le_refl p hp)
                exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hrk_sub hmem)).1).2
              exact hrk_det t ht β' hβ'α β hβα w hw (hwp.trans hp0)
                (hF'.mono hw hwp') (hFrk.mono hw hwp)
            have e1 := hβeq hp₁ hp₁0 hrp₁ hβ₁α hFrk₁
            have e2 := hβeq hp₂ hp₂0 hrp₂ hβ₂α hFrk₂
            subst e1; subst e2
            rcases hbr₁ with ⟨i₁, hi₁, j₁, hj₁, k₁, hk₁, hFC₁, a₁, ha₁, u₁, hu₁, rfl, hl₁⟩ |
              ⟨hFC₁, hp₁'⟩ | ⟨hFC₁, k, hk, hp₁'⟩ <;>
              rcases hbr₂ with ⟨i₂, hi₂, j₂, hj₂, k₂, hk₂, hFC₂, a₂, ha₂, u₂, hu₂, heq, hl₂⟩ |
                ⟨hFC₂, hp₂'⟩ | ⟨hFC₂, hall₂⟩
            · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
              have he := hC_uniq t ht _ (hcl_leaf i₁ hi₁ j₁ hj₁ k₁ hk₁)
                _ (hcl_leaf i₂ hi₂ j₂ hj₂ k₂ hk₂) p₁ hp₁ p₂ hp₂ hp₂0
                (ZFSet.pair a₁ u₁) hr hrp₁ hrp₂ hFC₁ hFC₂
              obtain ⟨_, h'⟩ := ZFSet.pair_inj.mp he
              obtain ⟨rfl, h''⟩ := ZFSet.pair_inj.mp h'
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h''
              exact leafPos_incompat_leafNeg hi₁ hj₁ hl₁ hl₂
                ⟨a₁, ha₁, (extraZeroLift s c n).le_refl a₁ ha₁,
                  (extraZeroLift s c n).le_refl a₁ ha₁⟩
            · exact (pair_ne_zfNat01 _ _).1 (hC_uniq t ht _
                (hcl_leaf i₁ hi₁ j₁ hj₁ k₁ hk₁) _ hcl_0 p₁ hp₁ p₂ hp₂ hp₂0 _ hr hrp₁ hrp₂
                hFC₁ hFC₂)
            · exact (pair_ne_zfNat01 _ _).2 (hC_uniq t ht _
                (hcl_leaf i₁ hi₁ j₁ hj₁ k₁ hk₁) _ hcl_1 p₁ hp₁ p₂ hp₂ hp₂0 _ hr hrp₁ hrp₂
                hFC₁ hFC₂)
            · exact (pair_ne_zfNat01 _ _).1 (hC_uniq t ht _
                (hcl_leaf i₂ hi₂ j₂ hj₂ k₂ hk₂) _ hcl_0 p₂ hp₂ p₁ hp₁ hp₁0 _ hr hrp₂ hrp₁
                hFC₂ hFC₁)
            · obtain ⟨y, hy, hmy⟩ := ZFSet.mem_sUnion.mp hp₁'
              obtain ⟨γ, hγ⟩ := mem_ran.mp hy
              obtain ⟨hγT, γ', hγ_lt, w, heq'⟩ := mem_restrict.mp hγ
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
              have hγα : γ ∈ α := (ZFSet.pair_mem_prod.mp (hTf.1 hγT)).1
              rw [← apply_eq_of_mem (isFunction_of_isFunc hTf) hγT] at hmy
              have hok := hT_ok γ hγα
              obtain ⟨t', _, r', _, hor'⟩ :=
                (hok.2 _ (((mem_powersetIn hPH_m).mp hok.1).2 hmy)).mp hmy
              rcases hor' with ⟨he, _⟩ | ⟨he, p', hp', hp'0, hrp', hFrk', _⟩
              · exact h01 (ZFSet.pair_inj.mp he).1.symm
              · obtain ⟨_, hp''⟩ := ZFSet.pair_inj.mp he
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp''
                exact ih γ hγ_lt _ r (hHall_sub hβ₁α hp₂') (hHall_sub hβ₁α hp₁')
                  ⟨p', hp', hp'0, hrp', hFrk'⟩
            · exact h01 (hC_uniq t ht _ hcl_0 _ hcl_1 p₁ hp₁ p₂ hp₂ hp₂0 _ hr hrp₁ hrp₂
                hFC₁ hFC₂)
            · exact (pair_ne_zfNat01 _ _).2 (hC_uniq t ht _
                (hcl_leaf i₂ hi₂ j₂ hj₂ k₂ hk₂) _ hcl_1 p₂ hp₂ p₁ hp₁ hp₁0 _ hr hrp₂ hrp₁
                hFC₂ hFC₁)
            · exact h01 (hC_uniq t ht _ hcl_0 _ hcl_1 p₂ hp₂ p₁ hp₁ hp₁0 _ hr hrp₂ hrp₁
                hFC₂ hFC₁)
            · exact hall₂ k hk r hr (Pₙ.le_refl r hr) hp₁'
        · exact h01 he
    intro t r h0 h1
    obtain ⟨_, _, β, _, hor⟩ := (hHall_iff _ t r).mp h0
    rcases hor with ⟨_, p, hp, hp0, hrp, hFrk, _⟩ | ⟨he, _⟩
    · exact haux β t r h0 h1 ⟨p, hp, hp0, hrp, hFrk⟩
    · exact h01 he
  -- Build the regularized pair `(Hpos, Hneg) ∈ M` from `H_all`.
  let Hpos := ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ r ∈ Pₙ.P,
    z = ZFSet.pair t r ∧ ∀ q ∈ Pₙ.P, Pₙ.Le q r →
      ∃ q' ∈ Pₙ.P, Pₙ.Le q' q ∧ ZFSet.pair (zfNat 0) (ZFSet.pair t q') ∈ H_all)
    (ZFSet.prod (finSeqs ZFSet.omega.{u}) Pₙ.P)
  let Hneg := ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ r ∈ Pₙ.P,
    z = ZFSet.pair t r ∧ ∀ q ∈ Pₙ.P, Pₙ.Le q r →
      ∃ q' ∈ Pₙ.P, Pₙ.Le q' q ∧ ZFSet.pair (zfNat 1) (ZFSet.pair t q') ∈ H_all)
    (ZFSet.prod (finSeqs ZFSet.omega.{u}) Pₙ.P)
  have hHpos_m : Hpos ∈ M := by
    have _ := hHall_m; have _ := hfs_m; have _ := Pₙ.P_mem; have _ := Pₙ.le_mem; have _ := h0m
    have hleN := CapturePatterns.le_def Pₙ
    exact sep_mem_of_definable (by zfdef [hleN]) (prod_mem hfs_m Pₙ.P_mem)
  have hHneg_m : Hneg ∈ M := by
    have _ := hHall_m; have _ := hfs_m; have _ := Pₙ.P_mem; have _ := Pₙ.le_mem; have _ := h1m
    have hleN := CapturePatterns.le_def Pₙ
    exact sep_mem_of_definable (by zfdef [hleN]) (prod_mem hfs_m Pₙ.P_mem)
  have hpos_iff : ∀ t r, ZFSet.pair t r ∈ Hpos ↔
      t ∈ finSeqs ZFSet.omega.{u} ∧ r ∈ Pₙ.P ∧ ∀ q ∈ Pₙ.P, Pₙ.Le q r →
        ∃ q' ∈ Pₙ.P, Pₙ.Le q' q ∧ ZFSet.pair (zfNat 0) (ZFSet.pair t q') ∈ H_all := by
    intro t r; simp only [Hpos, ZFSet.mem_sep, ZFSet.mem_prod]
    constructor
    · rintro ⟨_, t', ht', r', hr', he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨ht', hr', h⟩
    · rintro ⟨ht, hr, h⟩; exact ⟨⟨t, ht, r, hr, rfl⟩, t, ht, r, hr, rfl, h⟩
  have hneg_iff : ∀ t r, ZFSet.pair t r ∈ Hneg ↔
      t ∈ finSeqs ZFSet.omega.{u} ∧ r ∈ Pₙ.P ∧ ∀ q ∈ Pₙ.P, Pₙ.Le q r →
        ∃ q' ∈ Pₙ.P, Pₙ.Le q' q ∧ ZFSet.pair (zfNat 1) (ZFSet.pair t q') ∈ H_all := by
    intro t r; simp only [Hneg, ZFSet.mem_sep, ZFSet.mem_prod]
    constructor
    · rintro ⟨_, t', ht', r', hr', he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨ht', hr', h⟩
    · rintro ⟨ht, hr, h⟩; exact ⟨⟨t, ht, r, hr, rfl⟩, t, ht, r, hr, rfl, h⟩
  -- Local helper: `emb.reduction` lifts any `p' ≤ p` into `r' ≤ r` whenever `r ≤ emb p`.
  have hlift_emb : ∀ {p r : ZFSet.{u}}, p ∈ P₀.P → r ∈ Pₙ.P → Pₙ.Le r (apply emb.fn p) →
      ∀ (D : ZFSet.{u} → Prop), (∀ w ∈ P₀.P, P₀.Le w p → ∃ p' ∈ P₀.P, P₀.Le p' w ∧ D p') →
        ∃ p' ∈ P₀.P, P₀.Le p' p ∧ D p' ∧ ∃ r' ∈ Pₙ.P, Pₙ.Le r' r ∧ Pₙ.Le r' (apply emb.fn p') := by
    intro p r hp hr hrp D hD
    obtain ⟨q₀, hq₀, hred⟩ := emb.reduction r hr
    obtain ⟨r₀, hr₀, hr₀q₀, hr₀r⟩ := hred q₀ hq₀ (P₀.le_refl q₀ hq₀)
    obtain ⟨q₁, hq₁, hq₁q₀, hq₁p⟩ := emb_compat_reflect emb hq₀ hp hr₀ hr₀q₀ (hr₀r.trans hrp)
    obtain ⟨p', hp', hp'q₁, hDp'⟩ := hD q₁ hq₁ hq₁p
    obtain ⟨r', hr', hr'p', hr'r⟩ := hred p' hp' (hp'q₁.trans hq₁q₀)
    exact ⟨p', hp', hp'q₁.trans hq₁p, hDp', r', hr', hr'r, hr'p'⟩
  -- Key density lemma: below any `p ≤ p₀` deciding `rk(t) = β`, `H_all` decides `t` densely.
  have hnode_dense : ∀ β, β ∈ α → ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ p ∈ P₀.P, P₀.Le p p₀ → ForcesInNice P₀ rk_nice p (ZFSet.pair t β) →
      ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p) →
        ∃ r' ∈ Pₙ.P, Pₙ.Le r' r ∧
          (ZFSet.pair (zfNat 0) (ZFSet.pair t r') ∈ H_all ∨
           ZFSet.pair (zfNat 1) (ZFSet.pair t r') ∈ H_all) := by
    intro β; induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβα t ht p hp hp0 hFrk r hr hrp
      obtain ⟨p₁, hp₁, hp₁p, hbr, r₁, hr₁, hr₁r, hr₁p₁⟩ :=
        hlift_emb hp hr hrp _ fun w hw hwp ↦
          hstep_den t ht β hβα w hw (hwp.trans hp0) (hFrk.mono hw hwp)
      have hp₁0 : P₀.Le p₁ p₀ := hp₁p.trans hp0
      have hF₁ : ForcesInNice P₀ rk_nice p₁ (ZFSet.pair t β) := hFrk.mono hp₁ hp₁p
      rcases hbr with ⟨i, hi, j, hj, k, hk, hFC⟩ | ⟨hFC, γ, hγβ, hFγ⟩ | ⟨hFC, hku⟩
      · obtain ⟨a₁, ha₁, u₁, hu₁, rfl⟩ := ZFSet.mem_prod.mp hr₁
        obtain ⟨a', ha', ha'a₁⟩ := leaf_dense (s := s) (c := c) hi hj a₁ ha₁
        obtain ⟨hr'P, hr'le⟩ := pairIter_le_of_base_le S n hr₁ ha'a₁.mem_left ha'a₁
        rcases ZFSet.mem_union.mp ha' with ha_p | ha_n
        · refine ⟨ZFSet.pair a' u₁, hr'P, hr'le.trans hr₁r, Or.inl ?_⟩
          exact (hHall_iff _ t _).mpr ⟨ht, hr'P, β, hβα, Or.inl ⟨rfl, p₁, hp₁, hp₁0,
            hr'le.trans hr₁p₁, hF₁, Or.inl ⟨i, hi, j, hj, k, hk, hFC,
              a', ha'a₁.mem_left, u₁, hu₁, rfl, ha_p⟩⟩⟩
        · refine ⟨ZFSet.pair a' u₁, hr'P, hr'le.trans hr₁r, Or.inr ?_⟩
          exact (hHall_iff _ t _).mpr ⟨ht, hr'P, β, hβα, Or.inr ⟨rfl, p₁, hp₁, hp₁0,
            hr'le.trans hr₁p₁, hF₁, Or.inl ⟨i, hi, j, hj, k, hk, hFC,
              a', ha'a₁.mem_left, u₁, hu₁, rfl, ha_n⟩⟩⟩
      · have hγα : γ ∈ α := hα_ord.isTransitive β hβα hγβ
        have hchf : snocSeq t (zfNat 0) ∈ finSeqs ZFSet.omega.{u} :=
          snocSeq_mem_finSeqs ht (zfNat_mem_omega 0)
        obtain ⟨r', hr', hr'r₁, hmem⟩ := ih γ hγβ hγα _ hchf p₁ hp₁ hp₁0 hFγ r₁ hr₁ hr₁p₁
        -- Restrict witness rank to `γ' < β` via `hT_ok` at `β`!
        have hprev_hit : ∃ r'' ∈ Pₙ.P, Pₙ.Le r'' r₁ ∧
            (ZFSet.pair (zfNat 0) (ZFSet.pair (snocSeq t (zfNat 0)) r'') ∈
              ZFSet.sUnion (ran (restrict T β)) ∨
             ZFSet.pair (zfNat 1) (ZFSet.pair (snocSeq t (zfNat 0)) r'') ∈
              ZFSet.sUnion (ran (restrict T β))) := by
          have hpack : ∀ s_tag, ZFSet.pair s_tag (ZFSet.pair (snocSeq t (zfNat 0)) r') ∈ H_all →
              ZFSet.pair s_tag (ZFSet.pair (snocSeq t (zfNat 0)) r') ∈
                ZFSet.sUnion (ran (restrict T β)) := by
            intro s_tag hst
            obtain ⟨_, _, γ', hγ'α, hor'⟩ := (hHall_iff s_tag _ r').mp hst
            have hmemT : ∀ (tag : ZFSet.{u}), tag ∈ ({zfNat.{u} 0, zfNat.{u} 1} : ZFSet.{u}) →
                (tag = zfNat 0 ∧ RawPos (ZFSet.sUnion (ran (restrict T γ'))) γ'
                    (snocSeq t (zfNat 0)) r' ∨
                 tag = zfNat 1 ∧ RawNeg (ZFSet.sUnion (ran (restrict T γ'))) γ'
                    (snocSeq t (zfNat 0)) r') →
                γ' = γ → ZFSet.pair tag (ZFSet.pair (snocSeq t (zfNat 0)) r') ∈
                  ZFSet.sUnion (ran (restrict T β)) := by
              intro tag htag hor'' hγeq
              have hzPH : ZFSet.pair tag (ZFSet.pair (snocSeq t (zfNat 0)) r') ∈ P_H :=
                ZFSet.pair_mem_prod.mpr ⟨htag, ZFSet.pair_mem_prod.mpr ⟨hchf, hr'⟩⟩
              exact ZFSet.mem_sUnion.mpr ⟨apply T γ, mem_ran.mpr ⟨γ,
                mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hTf)
                  ((dom_eq_of_isFunc hTf).symm ▸ hγα), γ, hγβ, apply T γ, rfl⟩⟩,
                ((hT_ok γ hγα).2 _ hzPH).mpr ⟨_, hchf, r', hr', by
                  rcases hor'' with ⟨he, h⟩ | ⟨he, h⟩
                  · exact Or.inl ⟨congrArg (fun x ↦ ZFSet.pair x _) he, hγeq ▸ h⟩
                  · exact Or.inr ⟨congrArg (fun x ↦ ZFSet.pair x _) he, hγeq ▸ h⟩⟩⟩
            rcases hor' with ⟨he, p', hp', hp'0, hr'p', hF', hbr'⟩ |
              ⟨he, p', hp', hp'0, hr'p', hF', hbr'⟩
            · obtain ⟨w, hw, hwp₁, hwp'⟩ :=
                emb_compat_reflect emb hp₁ hp' hr' (hr'r₁.trans hr₁p₁) hr'p'
              have hγeq : γ' = γ := hrk_det _ hchf γ' hγ'α γ hγα w hw (hwp₁.trans hp₁0)
                (hF'.mono hw hwp') (hFγ.mono hw hwp₁)
              exact hmemT s_tag (ZFSet.mem_pair.mpr (Or.inl he))
                (Or.inl ⟨he, p', hp', hp'0, hr'p', hF', hbr'⟩) hγeq
            · obtain ⟨w, hw, hwp₁, hwp'⟩ :=
                emb_compat_reflect emb hp₁ hp' hr' (hr'r₁.trans hr₁p₁) hr'p'
              have hγeq : γ' = γ := hrk_det _ hchf γ' hγ'α γ hγα w hw (hwp₁.trans hp₁0)
                (hF'.mono hw hwp') (hFγ.mono hw hwp₁)
              exact hmemT s_tag (ZFSet.mem_pair.mpr (Or.inr he))
                (Or.inr ⟨he, p', hp', hp'0, hr'p', hF', hbr'⟩) hγeq
          exact ⟨r', hr', hr'r₁, hmem.imp (hpack _) (hpack _)⟩
        obtain ⟨r'', hr'', hr''r₁, hp' | hn'⟩ := hprev_hit
        · exact ⟨r'', hr'', hr''r₁.trans hr₁r, Or.inr ((hHall_iff _ t _).mpr
            ⟨ht, hr'', β, hβα, Or.inr ⟨rfl, p₁, hp₁, hp₁0, hr''r₁.trans hr₁p₁, hF₁,
              Or.inr (Or.inl ⟨hFC, hp'⟩)⟩⟩)⟩
        · exact ⟨r'', hr'', hr''r₁.trans hr₁r, Or.inl ((hHall_iff _ t _).mpr
            ⟨ht, hr'', β, hβα, Or.inl ⟨rfl, p₁, hp₁, hp₁0, hr''r₁.trans hr₁p₁, hF₁,
              Or.inr (Or.inl ⟨hFC, hn'⟩)⟩⟩)⟩
      · by_cases hex : ∃ q ∈ Pₙ.P, Pₙ.Le q r₁ ∧ ∃ k ∈ ZFSet.omega.{u},
            ZFSet.pair (zfNat 0) (ZFSet.pair (snocSeq t k) q) ∈
              ZFSet.sUnion (ran (restrict T β))
        · obtain ⟨q, hq, hqr₁, k, hk, hqk⟩ := hex
          exact ⟨q, hq, hqr₁.trans hr₁r, Or.inl ((hHall_iff _ t q).mpr
            ⟨ht, hq, β, hβα, Or.inl ⟨rfl, p₁, hp₁, hp₁0, hqr₁.trans hr₁p₁, hF₁,
              Or.inr (Or.inr ⟨hFC, k, hk, hqk⟩)⟩⟩)⟩
        · push Not at hex
          exact ⟨r₁, hr₁, hr₁r, Or.inr ((hHall_iff _ t r₁).mpr
            ⟨ht, hr₁, β, hβα, Or.inr ⟨rfl, p₁, hp₁, hp₁0, hr₁p₁, hF₁,
              Or.inr (Or.inr ⟨hFC, fun k hk q hq hqr₁ ↦ hex q hq hqr₁ k hk⟩)⟩⟩)⟩
  have hDec_disj_aux : ∀ {t r}, ZFSet.pair t r ∈ Hpos → ZFSet.pair t r ∈ Hneg → False := by
    intro t r hp hn
    obtain ⟨_, hr, hp'⟩ := (hpos_iff t r).mp hp
    obtain ⟨_, _, hn'⟩ := (hneg_iff t r).mp hn
    obtain ⟨q₁, hq₁, hq₁r, h0⟩ := hp' r hr (Pₙ.le_refl r hr)
    obtain ⟨q₂, hq₂, hq₂q₁, h1⟩ := hn' q₁ hq₁ hq₁r
    exact hHall_disj (hHall_down h0 hq₂ hq₂q₁) h1
  have hDec : CodeDecRel s c δ emb n C_nice p₀ Hpos Hneg := by
    refine
      { pos_sub := ZFSet.sep_subset
        neg_sub := ZFSet.sep_subset
        disj := fun pr hp hn ↦ by
          obtain ⟨t, _, r, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
          exact hDec_disj_aux hp hn
        pos_down := fun t r r' hm hr' hle ↦ by
          obtain ⟨ht, _, h⟩ := (hpos_iff t r).mp hm
          exact (hpos_iff t r').mpr ⟨ht, hr', fun q hq hqr' ↦ h q hq (hqr'.trans hle)⟩
        neg_down := fun t r r' hm hr' hle ↦ by
          obtain ⟨ht, _, h⟩ := (hneg_iff t r).mp hm
          exact (hneg_iff t r').mpr ⟨ht, hr', fun q hq hqr' ↦ h q hq (hqr'.trans hle)⟩
        leaf := fun t ht i hi j hj k hk p hp hFC a ha u hu hP hrp hor ↦ by
          have hsub_at : ∀ {t₀}, t₀ ∈ apply a i → j ∈ dom t₀ →
              ∃ a' ∈ (extraZeroLift s c n).P, (extraZeroLift s c n).Le a' a ∧
                ((apply t₀ j = k → a' ∈ leafPos s c n i j k) ∧
                 (apply t₀ j ≠ k → a' ∈ leafNeg s c n i j k)) := fun {t₀} ht₀ hjt₀ ↦ by
            have haf := c.forest.mem_power.mp ha
            have hai_J : apply a i ∈ c.J := apply_mem_codomain haf hi
            have hai_S : IsSacksTree s.ground.carrier (apply a i) := c.forest.tree hai_J
            have ht₀_f := hai_S.subset_finSeqs ht₀
            let T' := sacksSubtree (apply a i) t₀
            have hT'_J : T' ∈ c.J := c.forest.cone _ hai_J t₀ ht₀
            let a' := insert (ZFSet.pair i T')
              (ZFSet.sep (fun z ↦ z ≠ ZFSet.pair i (apply a i)) a)
            have ha'_f : ZFSet.IsFunc (zfNat.{u} n) c.J a' := by
              refine ⟨fun z hz ↦ ?_, fun l hl ↦ ?_⟩
              · rcases ZFSet.mem_insert_iff.mp hz with rfl | hza
                · exact ZFSet.pair_mem_prod.mpr ⟨hi, hT'_J⟩
                · exact haf.1 (ZFSet.sep_subset hza)
              · by_cases hli : l = i
                · subst hli
                  refine ⟨T', ZFSet.mem_insert _ _, fun w hw ↦ ?_⟩
                  rcases ZFSet.mem_insert_iff.mp hw with heq | hza
                  · exact (ZFSet.pair_inj.mp heq).2
                  · have ⟨hza_a, hne⟩ := ZFSet.mem_sep.mp hza
                    exact (hne (apply_eq_of_mem (isFunction_of_isFunc haf) hza_a ▸ rfl)).elim
                · obtain ⟨w, hw, hwu⟩ := haf.2 l hl
                  have hne : ZFSet.pair l w ≠ ZFSet.pair i (apply a i) :=
                    fun h ↦ hli (ZFSet.pair_inj.mp h).1
                  refine ⟨w, ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hw, hne⟩),
                    fun w' hw' ↦ ?_⟩
                  rcases ZFSet.mem_insert_iff.mp hw' with heq | hza
                  · exact (hli (ZFSet.pair_inj.mp heq).1).elim
                  · exact hwu w' (ZFSet.sep_subset hza)
            have ha'_P : a' ∈ (extraZeroLift s c n).P := c.forest.mem_power.mpr ha'_f
            have ha'_app : apply a' i = T' :=
              apply_eq_of_mem (isFunction_of_isFunc ha'_f) (ZFSet.mem_insert _ _)
            have ha'_le : (extraZeroLift s c n).Le a' a := by
              refine c.forest.le_iff.mpr ⟨ha'_f, haf, fun l hl ↦ ?_⟩
              by_cases hli : l = i
              · subst hli; rw [ha'_app]; exact laverSubtree_subset _ _
              · obtain ⟨w, hw, _⟩ := haf.2 l hl
                have hne : ZFSet.pair l w ≠ ZFSet.pair i (apply a i) :=
                  fun h ↦ hli (ZFSet.pair_inj.mp h).1
                rw [apply_eq_of_mem (isFunction_of_isFunc ha'_f)
                    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hw, hne⟩)),
                  apply_eq_of_mem (isFunction_of_isFunc haf) hw]
            have ht₀_T' : t₀ ∈ T' := ZFSet.mem_sep.mpr ⟨ht₀, .inl fun _ h ↦ h⟩
            have hagree : ∀ t ∈ T', j ∈ dom t → apply t j = apply t₀ j := fun t ht hjt ↦ by
              obtain ⟨ht_a, hcmp⟩ := ZFSet.mem_sep.mp ht
              rcases hcmp with htt₀ | ht₀t
              · obtain ⟨w, hw⟩ := mem_dom.mp hjt
                exact (apply_eq_of_mem (finSeqs_isFunction (hai_S.subset_finSeqs ht_a)) hw).trans
                  (apply_eq_of_mem (finSeqs_isFunction ht₀_f) (htt₀ hw)).symm
              · obtain ⟨w, hw⟩ := mem_dom.mp hjt₀
                exact (apply_eq_of_mem (finSeqs_isFunction (hai_S.subset_finSeqs ht_a))
                    (ht₀t hw)).trans
                  (apply_eq_of_mem (finSeqs_isFunction ht₀_f) hw).symm
            exact ⟨a', ha'_P, ha'_le,
              fun heq ↦ ZFSet.mem_sep.mpr ⟨ha'_P, ⟨t₀, ha'_app ▸ ht₀_T', hjt₀, heq⟩,
                fun t ht hjt ↦ (hagree t (ha'_app ▸ ht) hjt).trans heq⟩,
              fun hne ↦ ZFSet.mem_sep.mpr ⟨ha'_P, ⟨t₀, ha'_app ▸ ht₀_T', hjt₀, hne⟩,
                fun t ht hjt h ↦ hne ((hagree t (ha'_app ▸ ht) hjt).symm.trans h)⟩⟩
          have hcheck : ∀ s_tag,
              (∀ q ∈ Pₙ.P, Pₙ.Le q (ZFSet.pair a u) →
                ∃ q' ∈ Pₙ.P, Pₙ.Le q' q ∧ ZFSet.pair s_tag (ZFSet.pair t q') ∈ H_all) →
              (s_tag = zfNat 0 → a ∈ leafPos s c n i j k) ∧
              (s_tag = zfNat 1 → a ∈ leafNeg s c n i j k) := by
            intro s_tag hreg
            have hai_S : IsSacksTree s.middle.carrier (apply a i) :=
              let ht := c.forest.tree (apply_mem_codomain (c.forest.mem_power.mp ha) hi)
              ⟨s.ground_sub ht.1, ht.2⟩
            constructor
            · rintro rfl; by_contra hna
              have hbad : ∃ t₀ ∈ apply a i, j ∈ dom t₀ ∧ apply t₀ j ≠ k := by
                obtain ⟨t₁, ht₁, hjt₁⟩ := sacks_exists_mem_dom hai_S hj
                by_contra hall; push Not at hall
                exact hna (ZFSet.mem_sep.mpr ⟨ha, ⟨t₁, ht₁, hjt₁, hall t₁ ht₁ hjt₁⟩, hall⟩)
              obtain ⟨t₀, ht₀, hjt₀, hne⟩ := hbad
              obtain ⟨a', ha'P, ha'a, _, hneg⟩ := hsub_at ht₀ hjt₀
              have ha_n : a' ∈ leafNeg s c n i j k := hneg hne
              obtain ⟨hP', hle'⟩ := pairIter_le_of_base_le S n hP ha'P ha'a
              obtain ⟨q', hq', hq'le, hq'm⟩ := hreg _ hP' hle'
              obtain ⟨_, _, _, _, hor'⟩ := (hHall_iff _ t q').mp hq'm
              rcases hor' with ⟨_, p', hp', hp'0, hq'p', _, hbr⟩ | ⟨he, _⟩
              · rcases hbr with ⟨i', hi', j', hj', k', hk', hFC', a'', ha'', u'', _, rfl, hl⟩ |
                  ⟨hFC', _⟩ | ⟨hFC', _⟩
                · have he := hC_uniq t ht _ (hcl_leaf i hi j hj k hk)
                    _ (hcl_leaf i' hi' j' hj' k' hk') p hp p' hp' hp'0 _ hq'
                    ((hq'le.trans hle').trans hrp) hq'p' hFC hFC'
                  obtain ⟨_, h1'⟩ := ZFSet.pair_inj.mp he
                  obtain ⟨rfl, h2'⟩ := ZFSet.pair_inj.mp h1'
                  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2'
                  obtain ⟨_, _, _, _, ha''a', _⟩ := (S.iters n).le_iff.mp hq'le
                  exact leafPos_incompat_leafNeg hi hj hl ha_n ⟨a'', ha'',
                    (extraZeroLift s c n).le_refl a'' ha'', ha''a'⟩
                · exact (pair_ne_zfNat01 _ _).1 (hC_uniq t ht _
                    (hcl_leaf i hi j hj k hk) _ hcl_0 p hp p' hp' hp'0 _ hq'
                    ((hq'le.trans hle').trans hrp) hq'p' hFC hFC')
                · exact (pair_ne_zfNat01 _ _).2 (hC_uniq t ht _
                    (hcl_leaf i hi j hj k hk) _ hcl_1 p hp p' hp' hp'0 _ hq'
                    ((hq'le.trans hle').trans hrp) hq'p' hFC hFC')
              · exact h01 he
            · rintro rfl; by_contra hna
              have hbad : ∃ t₀ ∈ apply a i, j ∈ dom t₀ ∧ apply t₀ j = k := by
                obtain ⟨t₁, ht₁, hjt₁⟩ := sacks_exists_mem_dom hai_S hj
                by_contra hall; push Not at hall
                exact hna (ZFSet.mem_sep.mpr ⟨ha, ⟨t₁, ht₁, hjt₁, hall t₁ ht₁ hjt₁⟩, hall⟩)
              obtain ⟨t₀, ht₀, hjt₀, heq⟩ := hbad
              obtain ⟨a', ha'P, ha'a, hpos, _⟩ := hsub_at ht₀ hjt₀
              have ha_p : a' ∈ leafPos s c n i j k := hpos heq
              obtain ⟨hP', hle'⟩ := pairIter_le_of_base_le S n hP ha'P ha'a
              obtain ⟨q', hq', hq'le, hq'm⟩ := hreg _ hP' hle'
              obtain ⟨_, _, _, _, hor'⟩ := (hHall_iff _ t q').mp hq'm
              rcases hor' with ⟨he, _⟩ | ⟨_, p', hp', hp'0, hq'p', _, hbr⟩
              · exact h01 he.symm
              · rcases hbr with ⟨i', hi', j', hj', k', hk', hFC', a'', ha'', u'', _, rfl, hl⟩ |
                  ⟨hFC', _⟩ | ⟨hFC', _⟩
                · have he := hC_uniq t ht _ (hcl_leaf i hi j hj k hk)
                    _ (hcl_leaf i' hi' j' hj' k' hk') p hp p' hp' hp'0 _ hq'
                    ((hq'le.trans hle').trans hrp) hq'p' hFC hFC'
                  obtain ⟨_, h1'⟩ := ZFSet.pair_inj.mp he
                  obtain ⟨rfl, h2'⟩ := ZFSet.pair_inj.mp h1'
                  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2'
                  obtain ⟨_, _, _, _, ha''a', _⟩ := (S.iters n).le_iff.mp hq'le
                  exact leafPos_incompat_leafNeg hi hj ha_p hl ⟨a'', ha'', ha''a',
                    (extraZeroLift s c n).le_refl a'' ha''⟩
                · exact (pair_ne_zfNat01 _ _).1 (hC_uniq t ht _
                    (hcl_leaf i hi j hj k hk) _ hcl_0 p hp p' hp' hp'0 _ hq'
                    ((hq'le.trans hle').trans hrp) hq'p' hFC hFC')
                · exact (pair_ne_zfNat01 _ _).2 (hC_uniq t ht _
                    (hcl_leaf i hi j hj k hk) _ hcl_1 p hp p' hp' hp'0 _ hq'
                    ((hq'le.trans hle').trans hrp) hq'p' hFC hFC')
          exact ⟨fun hm ↦ (hcheck _ ((hpos_iff t _).mp hm).2.2).1 rfl,
            fun hm ↦ (hcheck _ ((hneg_iff t _).mp hm).2.2).2 rfl⟩
        compl := fun t ht p hp hFC r hr hrp ↦ by
          have hchf := snocSeq_mem_finSeqs ht (zfNat_mem_omega 0)
          have h01_step : ∀ {q' β}, q' ∈ Pₙ.P → Pₙ.Le q' r → β ∈ α →
              (RawPos (ZFSet.sUnion (ran (restrict T β))) β t q' →
                ZFSet.pair (zfNat 1) (ZFSet.pair (snocSeq t (zfNat 0)) q') ∈ H_all) ∧
              (RawNeg (ZFSet.sUnion (ran (restrict T β))) β t q' →
                ZFSet.pair (zfNat 0) (ZFSet.pair (snocSeq t (zfNat 0)) q') ∈ H_all) := by
            intro q' β hq' hq'r hβα
            constructor
            · rintro ⟨p', hp', hp'0, hq'p', _, hbr⟩
              rcases hbr with ⟨i', hi', j', hj', k', hk', hFC', _⟩ | ⟨_, hpr⟩ | ⟨hFC', _⟩
              · exact ((pair_ne_zfNat01 _ _).1 (hC_uniq t ht _ hcl_0 _
                  (hcl_leaf i' hi' j' hj' k' hk') p hp p' hp' hp'0 q' hq'
                  (hq'r.trans hrp) hq'p' hFC hFC').symm).elim
              · exact hHall_sub hβα hpr
              · exact (h01 (hC_uniq t ht _ hcl_0 _ hcl_1 p hp p' hp' hp'0 q' hq'
                  (hq'r.trans hrp) hq'p' hFC hFC')).elim
            · rintro ⟨p', hp', hp'0, hq'p', _, hbr⟩
              rcases hbr with ⟨i', hi', j', hj', k', hk', hFC', _⟩ | ⟨_, hpr⟩ | ⟨hFC', _⟩
              · exact ((pair_ne_zfNat01 _ _).1 (hC_uniq t ht _ hcl_0 _
                  (hcl_leaf i' hi' j' hj' k' hk') p hp p' hp' hp'0 q' hq'
                  (hq'r.trans hrp) hq'p' hFC hFC').symm).elim
              · exact hHall_sub hβα hpr
              · exact (h01 (hC_uniq t ht _ hcl_0 _ hcl_1 p hp p' hp' hp'0 q' hq'
                  (hq'r.trans hrp) hq'p' hFC hFC')).elim
          have hpos_to_neg : ZFSet.pair t r ∈ Hpos →
              ZFSet.pair (snocSeq t (zfNat 0)) r ∈ Hneg := fun hm ↦
            (hneg_iff _ r).mpr ⟨hchf, hr, fun q hq hqr ↦ by
              obtain ⟨q', hq', hq'q, h0m⟩ := ((hpos_iff t r).mp hm).2.2 q hq hqr
              obtain ⟨_, _, β, hβα, ⟨_, hrp⟩ | ⟨he, _⟩⟩ := (hHall_iff _ t q').mp h0m
              · exact ⟨q', hq', hq'q, (h01_step hq' (hq'q.trans hqr) hβα).1 hrp⟩
              · exact (h01 he).elim⟩
          have hneg_to_pos : ZFSet.pair t r ∈ Hneg →
              ZFSet.pair (snocSeq t (zfNat 0)) r ∈ Hpos := fun hm ↦
            (hpos_iff _ r).mpr ⟨hchf, hr, fun q hq hqr ↦ by
              obtain ⟨q', hq', hq'q, h1m⟩ := ((hneg_iff t r).mp hm).2.2 q hq hqr
              obtain ⟨_, _, β, hβα, ⟨he, _⟩ | ⟨_, hrn⟩⟩ := (hHall_iff _ t q').mp h1m
              · exact (h01 he.symm).elim
              · exact ⟨q', hq', hq'q, (h01_step hq' (hq'q.trans hqr) hβα).2 hrn⟩⟩
          refine ⟨hpos_to_neg, hneg_to_pos, fun hor ↦ ⟨fun hcn ↦ ?_, fun hcp ↦ ?_⟩⟩
          · rcases hor with hp' | hn'
            · exact hp'
            · exact (hDec_disj_aux (hneg_to_pos hn') hcn).elim
          · rcases hor with hp' | hn'
            · exact (hDec_disj_aux hcp (hpos_to_neg hp')).elim
            · exact hn'
        union := fun t ht p hp hFC r hr hrp ↦ by
          have hpos_imp : ZFSet.pair t r ∈ Hpos → ∀ q ∈ Pₙ.P, Pₙ.Le q r →
              ∃ q' ∈ Pₙ.P, Pₙ.Le q' q ∧ ∃ k ∈ ZFSet.omega.{u},
                ZFSet.pair (snocSeq t k) q' ∈ Hpos := fun hm q hq hqr ↦ by
            obtain ⟨q', hq', hq'q, h0m⟩ := ((hpos_iff t r).mp hm).2.2 q hq hqr
            obtain ⟨_, _, β, hβα, ⟨_, p', hp', hp'0, hq'p', _, hbr⟩ | ⟨he, _⟩⟩ :=
              (hHall_iff _ t q').mp h0m
            · rcases hbr with ⟨i', hi', j', hj', k', hk', hFC', _⟩ | ⟨hFC', _⟩ |
                ⟨_, k, hk, hpr⟩
              · exact ((pair_ne_zfNat01 _ _).2 (hC_uniq t ht _ hcl_1 _
                  (hcl_leaf i' hi' j' hj' k' hk') p hp p' hp' hp'0 q' hq'
                  ((hq'q.trans hqr).trans hrp) hq'p' hFC hFC').symm).elim
              · exact (h01 (hC_uniq t ht _ hcl_1 _ hcl_0 p hp p' hp' hp'0 q' hq'
                  ((hq'q.trans hqr).trans hrp) hq'p' hFC hFC').symm).elim
              · exact ⟨q', hq', hq'q, k, hk, (hpos_iff _ q').mpr
                  ⟨snocSeq_mem_finSeqs ht hk, hq', fun q'' hq'' hq''q' ↦
                    ⟨q'', hq'', Pₙ.le_refl q'' hq'',
                      hHall_down (hHall_sub hβα hpr) hq'' hq''q'⟩⟩⟩
            · exact (h01 he).elim
          have hneg_imp : ZFSet.pair t r ∈ Hneg → ∀ k ∈ ZFSet.omega.{u},
              ∀ q ∈ Pₙ.P, Pₙ.Le q r → ZFSet.pair (snocSeq t k) q ∉ Hpos :=
            fun hm k hk q hq hqr hkp ↦ by
              obtain ⟨q₁, hq₁, hq₁q, h1m⟩ := ((hneg_iff t r).mp hm).2.2 q hq hqr
              obtain ⟨q₂, hq₂, hq₂q₁, h0k⟩ := ((hpos_iff _ q).mp hkp).2.2 q₁ hq₁ hq₁q
              obtain ⟨_, _, β, hβα, ⟨he, _⟩ | ⟨_, p', hp', hp'0, hq₁p', hFrk₁, hbr⟩⟩ :=
                (hHall_iff _ t q₁).mp h1m
              · exact h01 he.symm
              · rcases hbr with ⟨i', hi', j', hj', k', hk', hFC', _⟩ | ⟨hFC', _⟩ |
                  ⟨hFC₁, hall⟩
                · exact ((pair_ne_zfNat01 _ _).2 (hC_uniq t ht _ hcl_1 _
                    (hcl_leaf i' hi' j' hj' k' hk') p hp p' hp' hp'0 q₁ hq₁
                    ((hq₁q.trans hqr).trans hrp) hq₁p' hFC hFC').symm).elim
                · exact (h01 (hC_uniq t ht _ hcl_1 _ hcl_0 p hp p' hp' hp'0 q₁ hq₁
                    ((hq₁q.trans hqr).trans hrp) hq₁p' hFC hFC').symm).elim
                · obtain ⟨_, _, γ, hγα, ⟨_, p'', hp'', hp''0, hq₂p'', hFγ, hbr₂⟩ | ⟨he, _⟩⟩ :=
                    (hHall_iff _ _ q₂).mp h0k
                  · have hγβ : γ ∈ β := by
                      obtain ⟨p₂, hp₂, hp₂p', hbr₂', q₃, hq₃, hq₃q₂, hq₃p₂⟩ :=
                        hlift_emb hp' hq₂ (hq₂q₁.trans hq₁p') _ fun w hw hwp' ↦
                          hstep_den t ht β hβα w hw (hwp'.trans hp'0) (hFrk₁.mono hw hwp')
                      rcases hbr₂' with ⟨i₂, hi₂, j₂, hj₂, k₂, hk₂, hFC₂⟩ | ⟨hFC₂, _⟩ |
                          ⟨_, hku₂⟩
                      · exact ((pair_ne_zfNat01 _ _).2 (hC_uniq t ht _
                          (hcl_leaf i₂ hi₂ j₂ hj₂ k₂ hk₂) _ hcl_1 p₂ hp₂ p' hp' hp'0 q₃ hq₃
                          hq₃p₂ ((hq₃q₂.trans hq₂q₁).trans hq₁p') hFC₂ hFC₁)).elim
                      · exact (h01 (hC_uniq t ht _ hcl_0 _ hcl_1 p₂ hp₂ p' hp' hp'0 q₃ hq₃
                          hq₃p₂ ((hq₃q₂.trans hq₂q₁).trans hq₁p') hFC₂ hFC₁)).elim
                      · obtain ⟨p₃, hp₃, hp₃p₂, ⟨γ', hγ'β, hFγ'⟩, q₄, hq₄, hq₄q₃, hq₄p₃⟩ :=
                          hlift_emb hp₂ hq₃ hq₃p₂ _ (hku₂ k hk)
                        obtain ⟨w, hw, hwp'', hwp₃⟩ := emb_compat_reflect emb hp'' hp₃ hq₄
                          ((hq₄q₃.trans hq₃q₂).trans hq₂p'') hq₄p₃
                        have he := hrk_det _ (snocSeq_mem_finSeqs ht hk) γ hγα γ'
                          (hα_ord.isTransitive β hβα hγ'β) w hw
                          (hwp''.trans hp''0) (hFγ.mono hw hwp'') (hFγ'.mono hw hwp₃)
                        exact he ▸ hγ'β
                    have hok := hT_ok γ hγα
                    have hzPH : ZFSet.pair (zfNat 0) (ZFSet.pair (snocSeq t k) q₂) ∈ P_H :=
                      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inl rfl),
                        ZFSet.pair_mem_prod.mpr ⟨snocSeq_mem_finSeqs ht hk, hq₂⟩⟩
                    have hmem_prev : ZFSet.pair (zfNat 0) (ZFSet.pair (snocSeq t k) q₂) ∈
                        ZFSet.sUnion (ran (restrict T β)) :=
                      ZFSet.mem_sUnion.mpr ⟨apply T γ, mem_ran.mpr ⟨γ,
                        mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hTf)
                          ((dom_eq_of_isFunc hTf).symm ▸ hγα), γ, hγβ, apply T γ, rfl⟩⟩,
                        (hok.2 _ hzPH).mpr ⟨_, snocSeq_mem_finSeqs ht hk, q₂, hq₂,
                          Or.inl ⟨rfl, p'', hp'', hp''0, hq₂p'', hFγ, hbr₂⟩⟩⟩
                    exact hall k hk q₂ hq₂ hq₂q₁ hmem_prev
                  · exact h01 he
          refine ⟨hpos_imp, fun hor ⟨k, hk, hkp⟩ ↦ ?_, hneg_imp⟩
          · rcases hor with hp' | hn'
            · exact hp'
            · exact (hneg_imp hn' k hk r hr (Pₙ.le_refl r hr) hkp).elim
        dense_root := fun r hr hrp ↦ by
          obtain ⟨p₁, hp₁, hp₁0, hFrk, r₁, hr₁, hr₁r, hr₁p₁⟩ :=
            hlift_emb hp₀P hr hrp _ fun w hw hwp ↦ hroot_den w hw hwp
          obtain ⟨β, hβα, hFβ⟩ := hFrk
          obtain ⟨r', hr', hr'r₁, hm | hm⟩ :=
            hnode_dense β hβα ∅ empty_mem_finSeqs_omega p₁ hp₁ hp₁0 hFβ r₁ hr₁ hr₁p₁
          · exact ⟨r', hr', hr'r₁.trans hr₁r, Or.inl ((hpos_iff ∅ r').mpr
              ⟨empty_mem_finSeqs_omega, hr', fun q hq hqr' ↦
                ⟨q, hq, Pₙ.le_refl q hq, hHall_down hm hq hqr'⟩⟩)⟩
          · exact ⟨r', hr', hr'r₁.trans hr₁r, Or.inr ((hneg_iff ∅ r').mpr
              ⟨empty_mem_finSeqs_omega, hr', fun q hq hqr' ↦
                ⟨q, hq, Pₙ.le_refl q hq, hHall_down hm hq hqr'⟩⟩)⟩
        dense_union_child := fun t ht r hr hor k hk p hp hp0 hrp hFC q hq hqr ↦ by
          obtain ⟨q₁, hq₁, hq₁q, h01m⟩ : ∃ q₁ ∈ Pₙ.P, Pₙ.Le q₁ q ∧
              (ZFSet.pair (zfNat 0) (ZFSet.pair t q₁) ∈ H_all ∨
               ZFSet.pair (zfNat 1) (ZFSet.pair t q₁) ∈ H_all) := by
            rcases hor with hm | hm
            · obtain ⟨q₁, hq₁, hq₁q, h⟩ := ((hpos_iff t r).mp hm).2.2 q hq hqr
              exact ⟨q₁, hq₁, hq₁q, Or.inl h⟩
            · obtain ⟨q₁, hq₁, hq₁q, h⟩ := ((hneg_iff t r).mp hm).2.2 q hq hqr
              exact ⟨q₁, hq₁, hq₁q, Or.inr h⟩
          obtain ⟨β, hβα, p', hp', hp'0, hq₁p', hFrk⟩ : ∃ β ∈ α, ∃ p' ∈ P₀.P, P₀.Le p' p₀ ∧
              Pₙ.Le q₁ (apply emb.fn p') ∧ ForcesInNice P₀ rk_nice p' (ZFSet.pair t β) := by
            rcases h01m with h | h <;>
            · obtain ⟨_, _, β, hβα, ⟨_, p', hp', hp'0, hq₁p', hFrk, _⟩ |
                ⟨_, p', hp', hp'0, hq₁p', hFrk, _⟩⟩ := (hHall_iff _ t q₁).mp h
              · exact ⟨β, hβα, p', hp', hp'0, hq₁p', hFrk⟩
              · exact ⟨β, hβα, p', hp', hp'0, hq₁p', hFrk⟩
          obtain ⟨p₂, hp₂, hp₂p', hbr, q₂, hq₂, hq₂q₁, hq₂p₂⟩ :=
            hlift_emb hp' hq₁ hq₁p' _ fun w hw hwp' ↦
              hstep_den t ht β hβα w hw (hwp'.trans hp'0) (hFrk.mono hw hwp')
          rcases hbr with ⟨i', hi', j', hj', k', hk', hFC'⟩ | ⟨hFC', _⟩ | ⟨_, hku⟩
          · exact ((pair_ne_zfNat01 _ _).2 (hC_uniq t ht _
              (hcl_leaf i' hi' j' hj' k' hk') _ hcl_1 p₂ hp₂ p hp hp0 q₂ hq₂
              hq₂p₂ (((hq₂q₁.trans hq₁q).trans hqr).trans hrp) hFC' hFC)).elim
          · exact (h01 (hC_uniq t ht _ hcl_0 _ hcl_1 p₂ hp₂ p hp hp0 q₂ hq₂
              hq₂p₂ (((hq₂q₁.trans hq₁q).trans hqr).trans hrp) hFC' hFC)).elim
          · obtain ⟨p₃, hp₃, hp₃p₂, ⟨γ, hγβ, hFγ⟩, q₃, hq₃, hq₃q₂, hq₃p₃⟩ :=
              hlift_emb hp₂ hq₂ hq₂p₂ _ (hku k hk)
            obtain ⟨q', hq', hq'q₃, hm | hm⟩ :=
              hnode_dense γ (hα_ord.isTransitive β hβα hγβ) _ (snocSeq_mem_finSeqs ht hk)
                p₃ hp₃ ((hp₃p₂.trans hp₂p').trans hp'0) hFγ q₃ hq₃ hq₃p₃
            · exact ⟨q', hq', ((hq'q₃.trans hq₃q₂).trans hq₂q₁).trans hq₁q,
                Or.inl ((hpos_iff _ q').mpr ⟨snocSeq_mem_finSeqs ht hk, hq',
                  fun w hw hwm ↦ ⟨w, hw, Pₙ.le_refl w hw, hHall_down hm hw hwm⟩⟩)⟩
            · exact ⟨q', hq', ((hq'q₃.trans hq₃q₂).trans hq₂q₁).trans hq₁q,
                Or.inr ((hneg_iff _ q').mpr ⟨snocSeq_mem_finSeqs ht hk, hq',
                  fun w hw hwm ↦ ⟨w, hw, Pₙ.le_refl w hw, hHall_down hm hw hwm⟩⟩)⟩ }
  exact ⟨Hpos, hHpos_m, Hneg, hHneg_m, hDec, fun G₀ hG₀ G₁ hG₁ hproj hp₀G E α' rk' hEv hdom0 ↦
    buildCodeDec_sound emb hCm hHpos_m hHneg_m hRN.2.1 hDec hG₀ hG₁ hproj hp₀G hEv hdom0⟩

/-! ### 8. `nicePair`, `exists_goodCodeDec_in_N`, and `readMatches_of_tower` -/

/-- Canonical nice name for `val G₀ τ ∩ B` given `B, τ ∈ M` and `IsName P₀.P τ`. -/
private def nicePair {M : Set ZFSet.{u}} [TransitiveModel M] (P₀ : ForcingPoset M)
    (B τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ u ∈ B, ∃ p ∈ P₀.P, z = ZFSet.pair u p ∧
    ForcesMem P₀ p (check P₀.one u) τ)
    (ZFSet.prod B P₀.P)

/-- `nicePair P₀ B τ ∈ M`. -/
private theorem nicePair_mem {M : Set ZFSet.{u}} [TransitiveModel M] (P₀ : ForcingPoset M)
    {B τ : ZFSet.{u}} (hBm : B ∈ M) (hτm : τ ∈ M) : nicePair P₀ B τ ∈ M := by
  have _ := P₀.P_mem; have _ := P₀.le_mem
  have h1m : P₀.one ∈ M := TransitiveModel.trans P₀.P_mem P₀.one_mem_P
  have hfm := definable3_forcesMem_tool P₀
  have hchk := definable2_check (M := M) h1m
  have hd : Definable3 M fun p u τ ↦ ∃ c ∈ M, c = check P₀.one u ∧ ForcesMem P₀ p c τ := by
    zfdef [hchk, hfm]
  have hfm' : Definable3 M fun p u τ ↦ ForcesMem P₀ p (check P₀.one u) τ :=
    hd.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, he, h⟩ ↦ by dsimp only at he h ⊢; rwa [← he],
       fun h ↦ ⟨_, check_mem h1m (hρ 1), rfl, h⟩⟩
  have heq : nicePair P₀ B τ = ZFSet.sep (fun z ↦ ∃ u ∈ B, ∃ p ∈ P₀.P,
      z = ZFSet.pair u p ∧ ForcesMem P₀ p (check P₀.one u) τ) (ZFSet.prod B P₀.P) := rfl
  rw [heq]; exact sep_mem_of_definable (by zfdef [hfm']) (prod_mem hBm P₀.P_mem)

/-- `ForcesInNice` equivalence for `nicePair P₀ B τ`. -/
private theorem forcesInNice_nicePair_iff {M : CTM.{u}} (P₀ : ForcingPoset M.carrier)
    {B τ p u : ZFSet.{u}} (hBm : B ∈ M.carrier) (hτm : τ ∈ M.carrier) (hτN : IsName P₀.P τ)
    (hu : u ∈ B) (hp : p ∈ P₀.P) :
    ForcesInNice P₀ (nicePair P₀ B τ) p u ↔
      ∀ G₀ : Set ZFSet.{u}, IsGeneric P₀ G₀ → p ∈ G₀ → u ∈ val G₀ τ := by
  have h1m : P₀.one ∈ M.carrier := TransitiveModel.trans P₀.P_mem P₀.one_mem_P
  have hchkM : check P₀.one u ∈ M.carrier := check_mem h1m (TransitiveModel.trans hBm hu)
  have hchkN : IsName P₀.P (check P₀.one u) := isName_check P₀.one_mem_P u
  constructor
  · intro hF G₀ hG₀ hpG
    have hhit : ∃ q ∈ G₀, ∃ v ∈ P₀.P, P₀.Le q v ∧ ZFSet.pair u v ∈ nicePair P₀ B τ := by
      let D := ZFSet.sep (fun q ↦ ¬ P₀.Compat q p ∨
        ∃ v ∈ P₀.P, P₀.Le q v ∧ ZFSet.pair u v ∈ nicePair P₀ B τ) P₀.P
      have hDm : D ∈ M.carrier := by
        have _ := P₀.P_mem; have _ := P₀.le_mem
        have _ : nicePair P₀ B τ ∈ M.carrier := nicePair_mem P₀ hBm hτm
        have _ : p ∈ M.carrier := TransitiveModel.trans P₀.P_mem hp
        have _ : u ∈ M.carrier := TransitiveModel.trans hBm hu
        exact sep_mem_of_definable (by
          unfold ForcingPoset.Compat
          zfdef [CapturePatterns.le_def P₀]) P₀.P_mem
      have hDd : P₀.IsDense D := fun q hq ↦ by
        by_cases hc : P₀.Compat q p
        · obtain ⟨w, hw, hwq, hwp⟩ := hc
          obtain ⟨q', hq', hq'w, v, hv, hq'v, hm⟩ := hF.2 w hw hwp
          exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inr ⟨v, hv, hq'v, hm⟩⟩, hq'w.trans hwq⟩
        · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inl hc⟩, P₀.le_refl q hq⟩
      obtain ⟨q, hqG, hqD⟩ := hG₀.meets_dense D hDm hDd
      rcases (ZFSet.mem_sep.mp hqD).2 with hnc | hw
      · exact (hnc (hG₀.compat hqG hpG)).elim
      · exact ⟨q, hqG, hw⟩
    obtain ⟨q, hqG, v, hv, hqv, hpair⟩ := hhit
    have hFv : ForcesMem P₀ v (check P₀.one u) τ := by
      obtain ⟨_, u', _, v', _, he, h⟩ := ZFSet.mem_sep.mp hpair
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact h
    have hr := (forcesMem_iff_forall_generic M P₀ hv hchkM hτm hchkN hτN).mp hFv G₀ hG₀
      (hG₀.upward hqG hv hqv)
    simpa [val_check hG₀.one_mem u] using hr
  · intro hall
    refine ⟨hp, fun q hq hqp ↦ ?_⟩
    have hFq := (forcesMem_iff_forall_generic M P₀ hq hchkM hτm hchkN hτN).mpr
      fun G₀ hG₀ hqG ↦ by simpa [val_check hG₀.one_mem u] using hall G₀ hG₀ (hG₀.upward hqG hp hqp)
    exact ⟨q, hq, P₀.le_refl q hq, q, hq, P₀.le_refl q hq,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hq⟩, u, hu, q, hq, rfl, hFq⟩⟩

set_option linter.longDeclaration false in
/-- From `IsCodeEval` in `W₀ = M[G₀]` with rank bound `α ∈ aleph1In M`, produce
nice names `C_nice, rk_nice ∈ M` and a condition `p₀ ∈ G₀` satisfying `IsCodeRankNice`. -/
private theorem isCodeRankNice_of_eval {M : CTM.{u}} {P₀ : ForcingPoset M.carrier}
    {n : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀)
    {C E α₀ rk : ZFSet.{u}}
    (hCsub : C ⊆ codeBase (zfNat n)) (hdet : IsDetCode C)
    (hEv : IsCodeEval (M.extend P₀ hG₀).carrier (cantorRealsIn (M.extend P₀ hG₀).carrier)
      (zfNat n) C E α₀ rk)
    (hdom0 : ∅ ∈ dom E) (hα₀ : α₀ ∈ aleph1In M.carrier)
    (hCm : C ∈ (M.extend P₀ hG₀).carrier) (hrkm : rk ∈ (M.extend P₀ hG₀).carrier) :
    ∃ C_nice ∈ M.carrier, ∃ rk_nice ∈ M.carrier, ∃ p₀ ∈ G₀,
      evalNicePair G₀ (codeBase (zfNat n)) C_nice = C ∧
      IsCodeRankNice P₀ n C_nice rk_nice p₀ := by
  let W₀ := (M.extend P₀ hG₀).carrier
  let α := aleph1In M.carrier
  let B_C := codeBase (zfNat n)
  let B_r := ZFSet.prod (finSeqs ZFSet.omega.{u}) α
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ M.carrier := TransitiveModel.trans omega_mem hnw
  have hfs_m : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hBCm : B_C ∈ M.carrier := codeBase_mem hnv
  have hBrm : B_r ∈ M.carrier := prod_mem hfs_m aleph1In_mem
  have hα_ord : α.IsOrdinal := isOrdinal_aleph1In
  have hrk_sub : rk ⊆ B_r := fun z hz ↦ by
    obtain ⟨t, β, rfl⟩ := hEv.rFun.1 z hz
    have ht_dom : t ∈ dom E := hEv.dom_eq.symm ▸ mem_dom.mpr ⟨β, hz⟩
    have ht_f : t ∈ finSeqs ZFSet.omega.{u} := by
      rcases hEv.node t ht_dom with ⟨_, _, _, _, _, _, hc, _⟩ | ⟨hc, _, _, _⟩ | ⟨hc, _, _⟩ <;>
        exact (ZFSet.pair_mem_prod.mp (hCsub hc)).1
    have hβ_lt : β ∈ α₀ := by
      rw [← apply_eq_of_mem hEv.rFun hz]; exact hEv.rank_mem t ht_dom
    exact ZFSet.pair_mem_prod.mpr ⟨ht_f, hα_ord.isTransitive α₀ hα₀ hβ_lt⟩
  have h1m : P₀.one ∈ M.carrier := TransitiveModel.trans P₀.P_mem P₀.one_mem_P
  obtain ⟨C_n, hCnM, hCnN, hCn_eq⟩ := hCm
  obtain ⟨rk_n, hrknM, hrknN, hrkn_eq⟩ := hrkm
  let C_nice := nicePair P₀ B_C C_n
  let rk_nice := nicePair P₀ B_r rk_n
  have hCnice_m : C_nice ∈ M.carrier := nicePair_mem P₀ hBCm hCnM
  have hrknice_m : rk_nice ∈ M.carrier := nicePair_mem P₀ hBrm hrknM
  have hCnice_sub : C_nice ⊆ ZFSet.prod B_C P₀.P := ZFSet.sep_subset
  have hrknice_sub : rk_nice ⊆ ZFSet.prod B_r P₀.P := ZFSet.sep_subset
  -- Build a `P₀`-check table for `snocSeq` on `finSeqs ω × ω`.
  let snP := ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u}
  have hsnP_m : snP ∈ M.carrier := prod_mem hfs_m omega_mem
  obtain ⟨snF, hsnF_m, hsnF_f, hsnF_eq⟩ := exists_selector_of_definable hsnP_m hfs_m
    (P := fun p y ↦ ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      p = ZFSet.pair t k ∧ y = snocSeq t k)
    (by
      have hds := def_snocSeq (V := M.carrier)
      zfdef [hds])
    (fun p hp ↦ by
      obtain ⟨t, ht, k, hk, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ⟨snocSeq t k, snocSeq_mem_finSeqs ht hk, t, ht, k, hk, rfl, rfl⟩)
  have hsnF_app : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      apply snF (ZFSet.pair t k) = snocSeq t k := fun t ht k hk ↦ by
    obtain ⟨t', _, k', _, he, h⟩ := hsnF_eq _ (ZFSet.pair_mem_prod.mpr ⟨ht, hk⟩)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact h
  -- Express the 4 conditions as pure `Δ₀` `D0F` formulas over `W₀` (via `truth_lemma`).
  have hW_t : IsTransitiveClass W₀ := fun _ _ hu hv ↦ TransitiveModel.trans hu hv
  have hcb_m : codeLabel (zfNat n) ∈ M.carrier :=
    codeLabel_mem hnv
  have hdet_d : ∀ (A B : ZFSet.{u}), A ∈ M.carrier → B ∈ M.carrier →
      ∀ (Rn : ZFSet.{u}), Rn ∈ M.carrier → IsName P₀.P Rn →
      (∀ t ∈ A, ∀ l₁ ∈ B, ∀ l₂ ∈ B, ZFSet.pair t l₁ ∈ val G₀ Rn →
        ZFSet.pair t l₂ ∈ val G₀ Rn → l₁ = l₂) →
      ∃ p ∈ G₀, ∀ G' : Set ZFSet.{u}, IsGeneric P₀ G' → p ∈ G' →
        ∀ t ∈ A, ∀ l₁ ∈ B, ∀ l₂ ∈ B, ZFSet.pair t l₁ ∈ val G' Rn →
          ZFSet.pair t l₂ ∈ val G' Rn → l₁ = l₂ := fun A B hAm hBm Rn hRnM hRnN hval ↦ by
    let φ : D0F := D0F.ball 0 (D0F.ball 2 (D0F.ball 3 (D0F.imp
      (D0F.and (D0F.pairMem 5 2 1) (D0F.pairMem 5 2 0)) (D0F.eq 1 0))))
    have hev : ∀ ρ : ℕ → ZFSet.{u}, φ.eval ρ ↔
        ∀ t ∈ ρ 0, ∀ l₁ ∈ ρ 1, ∀ l₂ ∈ ρ 1,
          ZFSet.pair t l₁ ∈ ρ 2 → ZFSet.pair t l₂ ∈ ρ 2 → l₁ = l₂ := fun ρ ↦ by
      simp only [φ, D0F.eval, D0F.eval_ball, D0F.eval_imp, D0F.eval_pairMem,
        envCons_zero, envCons_succ]
      exact forall_congr' fun _ ↦ imp_congr_right fun _ ↦
        forall_congr' fun _ ↦ imp_congr_right fun _ ↦
          forall_congr' fun _ ↦ imp_congr_right fun _ ↦ by tauto
    let σ : ℕ → ZFSet.{u} := envCons (check P₀.one A)
      (envCons (check P₀.one B) (fun _ ↦ Rn))
    have hσM : ∀ i, σ i ∈ M.carrier := fun i ↦ by
      rcases i with _ | _ | _ <;>
        first | exact check_mem h1m hAm | exact check_mem h1m hBm | exact hRnM
    have hσN : ∀ i, IsName P₀.P (σ i) := fun i ↦ by
      rcases i with _ | _ | _ <;>
        first | exact isName_check P₀.one_mem_P A | exact isName_check P₀.one_mem_P B | exact hRnN
    have hreal : Realize W₀ φ.toZFFormula (val G₀ ∘ σ) := by
      have hsub : ∀ i, (val G₀ ∘ σ) i ∈ W₀ := fun i ↦ ⟨σ i, hσM i, hσN i, rfl⟩
      exact (D0F.realize_toZFFormula hW_t φ hsub).mpr ((hev _).mpr
        (by simpa [σ, val_check hG₀.one_mem] using hval))
    obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG₀ φ.toZFFormula hσM hσN).mp hreal
    refine ⟨p, hpG, fun G' hG' hpG' ↦ ?_⟩
    have hr' := (truth_lemma hG' φ.toZFFormula hσM hσN).mpr ⟨p, hpG', hpF⟩
    have hW'_t : IsTransitiveClass (genericExtension M.carrier P₀.P G') :=
      fun _ _ hu hv ↦ TransitiveModel.trans (M := (M.extend P₀ hG').carrier) hu hv
    have hr'' := (hev _).mp ((D0F.realize_toZFFormula hW'_t φ
      (fun i ↦ ⟨σ i, hσM i, hσN i, rfl⟩)).mp hr')
    simpa [σ, val_check hG'.one_mem] using hr''
  obtain ⟨p1, hp1G, hp1⟩ := hdet_d (finSeqs ZFSet.omega.{u}) (codeLabel (zfNat n))
    hfs_m hcb_m C_n hCnM hCnN (fun t _ l₁ _ l₂ _ h1 h2 ↦ by
      rw [hCn_eq] at h1 h2; exact hdet t l₁ l₂ h1 h2)
  obtain ⟨p2, hp2G, hp2⟩ := hdet_d (finSeqs ZFSet.omega.{u}) α
    hfs_m aleph1In_mem rk_n hrknM hrknN (fun t _ β₁ _ β₂ _ h1 h2 ↦ by
      rw [hrkn_eq] at h1 h2
      exact (apply_eq_of_mem hEv.rFun h1).symm.trans (apply_eq_of_mem hEv.rFun h2))
  -- Root clause: `∃ β ∈ α, pair ∅ β ∈ rk`.
  obtain ⟨p3, hp3G, hp3⟩ : ∃ p ∈ G₀, ∀ G' : Set ZFSet.{u}, IsGeneric P₀ G' → p ∈ G' →
      ∃ β ∈ α, ZFSet.pair ∅ β ∈ val G' rk_n := by
    let φ : D0F := D0F.bex 0 (D0F.pairMem 3 2 0)
    have hev : ∀ ρ : ℕ → ZFSet.{u}, φ.eval ρ ↔ ∃ β ∈ ρ 0, ZFSet.pair (ρ 1) β ∈ ρ 2 := fun ρ ↦ by
      simp only [φ, D0F.eval, D0F.eval_pairMem, envCons_zero, envCons_succ]
    let σ : ℕ → ZFSet.{u} := envCons (check P₀.one α)
      (envCons (check P₀.one ∅) (fun _ ↦ rk_n))
    have hσM : ∀ i, σ i ∈ M.carrier := fun i ↦ by
      rcases i with _ | _ | _ <;>
        first | exact check_mem h1m aleph1In_mem
              | exact check_mem h1m (empty_mem M.carrier) | exact hrknM
    have hσN : ∀ i, IsName P₀.P (σ i) := fun i ↦ by
      rcases i with _ | _ | _ <;>
        first | exact isName_check P₀.one_mem_P _ | exact hrknN
    have hreal : Realize W₀ φ.toZFFormula (val G₀ ∘ σ) := by
      have hsub : ∀ i, (val G₀ ∘ σ) i ∈ W₀ := fun i ↦ ⟨σ i, hσM i, hσN i, rfl⟩
      refine (D0F.realize_toZFFormula hW_t φ hsub).mpr ((hev _).mpr ?_)
      simp only [σ, Function.comp_apply, envCons_zero, envCons_succ, val_check hG₀.one_mem, hrkn_eq]
      obtain ⟨β, hβ⟩ := mem_dom.mp (hEv.dom_eq.symm ▸ hdom0)
      exact ⟨β, (ZFSet.pair_mem_prod.mp (hrk_sub hβ)).2, hβ⟩
    obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG₀ φ.toZFFormula hσM hσN).mp hreal
    refine ⟨p, hpG, fun G' hG' hpG' ↦ ?_⟩
    have hr' := (truth_lemma hG' φ.toZFFormula hσM hσN).mpr ⟨p, hpG', hpF⟩
    have hW'_t : IsTransitiveClass (genericExtension M.carrier P₀.P G') :=
      fun _ _ hu hv ↦ TransitiveModel.trans (M := (M.extend P₀ hG').carrier) hu hv
    have hr'' := (hev _).mp ((D0F.realize_toZFFormula hW'_t φ
      (fun i ↦ ⟨σ i, hσM i, hσN i, rfl⟩)).mp hr')
    simpa [σ, val_check hG'.one_mem] using hr''
  -- Step clause: pure bounded `Δ₀` using `snF`, `leafP1 := ω × ω`, `leafP2 := zfNat n × leafP1`.
  let leafP1 := ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}
  let leafP2 := ZFSet.prod (zfNat.{u} n) leafP1
  have hlp1_m : leafP1 ∈ M.carrier := prod_mem omega_mem omega_mem
  have hlp2_m : leafP2 ∈ M.carrier := prod_mem hnv hlp1_m
  -- Helper: check `l = pair 2 (pair i (pair j k))` purely inside `codeLabel`, `leafP1`, `leafP2`.
  let φ_s : D0F :=
    D0F.ball 0 (D0F.ball 2 (D0F.imp (D0F.pairMem 4 1 0)
      (D0F.or
        (D0F.bex 12 (D0F.and (D0F.pairMem 9 2 0)
          (D0F.bex 6 (D0F.bex 8 (D0F.bex 9
            (D0F.bex 18 (D0F.bex 20 (D0F.and (D0F.isPair 1 3 2)
              (D0F.and (D0F.isPair 0 4 1) (D0F.isPair 5 13 0))))))))))
        (D0F.or
          (D0F.and (D0F.pairMem 8 1 9)
            (D0F.bex 0 (D0F.bex 3 (D0F.bex 15
              (D0F.and (D0F.isPair 0 4 12)
                (D0F.and (D0F.pairMem 13 0 1) (D0F.pairMem 7 1 2)))))))
          (D0F.and (D0F.pairMem 8 1 11)
            (D0F.ball 6 (D0F.bex 1 (D0F.bex 4 (D0F.bex 16
              (D0F.and (D0F.isPair 0 5 3)
                (D0F.and (D0F.pairMem 14 0 1) (D0F.pairMem 8 1 2))))))))))))
  let σ_s : ℕ → ZFSet.{u} := fun i ↦ match i with
    | 0 => check P₀.one (finSeqs ZFSet.omega.{u})
    | 1 => check P₀.one α
    | 2 => rk_n
    | 3 => check P₀.one (zfNat n)
    | 4 => check P₀.one ZFSet.omega.{u}
    | 5 => check P₀.one (zfNat 2)
    | 6 => C_n
    | 7 => check P₀.one (zfNat 0)
    | 8 => check P₀.one snF
    | 9 => check P₀.one (zfNat 1)
    | 10 => check P₀.one (codeLabel (zfNat n))
    | 11 => check P₀.one snP
    | 12 => check P₀.one leafP1
    | _ => check P₀.one leafP2
  have hσsM : ∀ i, σ_s i ∈ M.carrier := fun i ↦ by
    match i with
    | 0 => exact check_mem h1m hfs_m
    | 1 => exact check_mem h1m aleph1In_mem
    | 2 => exact hrknM
    | 3 => exact check_mem h1m hnv
    | 4 => exact check_mem h1m omega_mem
    | 5 => exact check_mem h1m (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
    | 6 => exact hCnM
    | 7 => exact check_mem h1m (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
    | 8 => exact check_mem h1m hsnF_m
    | 9 => exact check_mem h1m (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))
    | 10 => exact check_mem h1m hcb_m
    | 11 => exact check_mem h1m hsnP_m
    | 12 => exact check_mem h1m hlp1_m
    | _ + 13 => exact check_mem h1m hlp2_m
  have hσsN : ∀ i, IsName P₀.P (σ_s i) := fun i ↦ by
    match i with
    | 0 | 1 | 3 | 4 | 5 | 7 | 8 | 9 | 10 | 11 | 12 | _ + 13 =>
      exact isName_check P₀.one_mem_P _
    | 2 => exact hrknN
    | 6 => exact hCnN
  have hφs_eval : ∀ ρ : ℕ → ZFSet.{u}, φ_s.eval ρ ↔
      ∀ t ∈ ρ 0, ∀ β ∈ ρ 1, ZFSet.pair t β ∈ ρ 2 →
        (∃ l ∈ ρ 10, ZFSet.pair t l ∈ ρ 6 ∧ ∃ i ∈ ρ 3, ∃ j ∈ ρ 4, ∃ k ∈ ρ 4,
          ∃ p1 ∈ ρ 12, ∃ p2 ∈ ρ 13, p1 = ZFSet.pair j k ∧ p2 = ZFSet.pair i p1 ∧
            l = ZFSet.pair (ρ 5) p2) ∨
        (ZFSet.pair t (ρ 7) ∈ ρ 6 ∧ ∃ γ ∈ β, ∃ u ∈ ρ 0,
          ∃ pk ∈ ρ 11, pk = ZFSet.pair t (ρ 7) ∧ ZFSet.pair pk u ∈ ρ 8 ∧ ZFSet.pair u γ ∈ ρ 2) ∨
        (ZFSet.pair t (ρ 9) ∈ ρ 6 ∧ ∀ k ∈ ρ 4, ∃ γ ∈ β, ∃ u ∈ ρ 0,
          ∃ pk ∈ ρ 11, pk = ZFSet.pair t k ∧ ZFSet.pair pk u ∈ ρ 8 ∧ ZFSet.pair u γ ∈ ρ 2) :=
    fun ρ ↦ by
      simp only [φ_s, D0F.eval, D0F.eval_ball, D0F.eval_imp, D0F.eval_or,
        D0F.eval_pairMem, D0F.eval_isPair, envCons_zero, envCons_succ]
  obtain ⟨p4, hp4G, hp4⟩ : ∃ p ∈ G₀, ∀ G' : Set ZFSet.{u}, IsGeneric P₀ G' → p ∈ G' →
      ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ β ∈ α, ZFSet.pair t β ∈ val G' rk_n →
        (∃ i ∈ zfNat.{u} n, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ val G' C_n) ∨
        (ZFSet.pair t (zfNat 0) ∈ val G' C_n ∧
          ∃ γ ∈ β, ZFSet.pair (snocSeq t (zfNat 0)) γ ∈ val G' rk_n) ∨
        (ZFSet.pair t (zfNat 1) ∈ val G' C_n ∧
          ∀ k ∈ ZFSet.omega.{u}, ∃ γ ∈ β, ZFSet.pair (snocSeq t k) γ ∈ val G' rk_n) := by
    have hreal : Realize W₀ φ_s.toZFFormula (val G₀ ∘ σ_s) := by
      refine (D0F.realize_toZFFormula hW_t φ_s
        (fun i ↦ ⟨σ_s i, hσsM i, hσsN i, rfl⟩)).mpr ((hφs_eval _).mpr ?_)
      simp only [σ_s, val_check hG₀.one_mem, hCn_eq, hrkn_eq]
      intro t ht β hβ hmem
      have ht_d : t ∈ dom E := hEv.dom_eq.symm ▸ mem_dom.mpr ⟨β, hmem⟩
      have hβeq : apply rk t = β := apply_eq_of_mem hEv.rFun hmem
      have hsnF_pair : ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair t k) (snocSeq t k) ∈ snF :=
        fun k hk ↦ by
          have hp := ZFSet.pair_mem_prod.mpr ⟨ht, hk⟩
          obtain ⟨y, hy, _⟩ := hsnF_f.2 _ hp
          have he : y = snocSeq t k :=
            (apply_eq_of_mem (isFunction_of_isFunc hsnF_f) hy).symm.trans (hsnF_app t ht k hk)
          exact he ▸ hy
      rcases hEv.node t ht_d with ⟨i, hi, j, hj, k, hk, hc, _⟩ |
        ⟨hc, hch, hrk, _⟩ | ⟨hc, hch, _⟩
      · exact Or.inl ⟨_, (ZFSet.pair_mem_prod.mp (hCsub hc)).2, hc, i, hi, j, hj, k, hk,
          _, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩,
          _, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩, rfl, rfl, rfl⟩
      · obtain ⟨γ, hγ⟩ := mem_dom.mp (hEv.dom_eq.symm ▸ hch)
        have hγeq : apply rk (snocSeq t (zfNat 0)) = γ := apply_eq_of_mem hEv.rFun hγ
        exact Or.inr (Or.inl ⟨hc, γ, hβeq ▸ hγeq ▸ hrk, _,
          snocSeq_mem_finSeqs ht (zfNat_mem_omega 0), _,
          ZFSet.pair_mem_prod.mpr ⟨ht, zfNat_mem_omega 0⟩, rfl,
          hsnF_pair (zfNat 0) (zfNat_mem_omega 0), hγ⟩)
      · refine Or.inr (Or.inr ⟨hc, fun k hk ↦ ?_⟩)
        obtain ⟨γ, hγ⟩ := mem_dom.mp (hEv.dom_eq.symm ▸ (hch k hk).1)
        have hγeq : apply rk (snocSeq t k) = γ := apply_eq_of_mem hEv.rFun hγ
        exact ⟨γ, hβeq ▸ hγeq ▸ (hch k hk).2, _, snocSeq_mem_finSeqs ht hk, _,
          ZFSet.pair_mem_prod.mpr ⟨ht, hk⟩, rfl, hsnF_pair k hk, hγ⟩
    obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG₀ φ_s.toZFFormula hσsM hσsN).mp hreal
    refine ⟨p, hpG, fun G' hG' hpG' ↦ ?_⟩
    have hr' := (truth_lemma hG' φ_s.toZFFormula hσsM hσsN).mpr ⟨p, hpG', hpF⟩
    have hW'_t : IsTransitiveClass (genericExtension M.carrier P₀.P G') :=
      fun _ _ hu hv ↦ TransitiveModel.trans (M := (M.extend P₀ hG').carrier) hu hv
    have hr'' := (hφs_eval _).mp ((D0F.realize_toZFFormula hW'_t φ_s
      (fun i ↦ ⟨σ_s i, hσsM i, hσsN i, rfl⟩)).mp hr')
    simp only [σ_s, val_check hG'.one_mem] at hr''
    intro t ht β hβ hmem
    rcases hr'' t ht β hβ hmem with ⟨l, _, hcl, i, hi, j, hj, k, hk, p1, _, p2, _, rfl, rfl, rfl⟩ |
      ⟨hc, γ, hγβ, u, _, pk, _, rfl, hsn, hrm⟩ | ⟨hc, hall⟩
    · exact Or.inl ⟨i, hi, j, hj, k, hk, hcl⟩
    · have hu : u = snocSeq t (zfNat 0) :=
        (apply_eq_of_mem (isFunction_of_isFunc hsnF_f) hsn).symm.trans
          (hsnF_app t ht (zfNat 0) (zfNat_mem_omega 0))
      exact Or.inr (Or.inl ⟨hc, γ, hγβ, hu ▸ hrm⟩)
    · refine Or.inr (Or.inr ⟨hc, fun k hk ↦ ?_⟩)
      obtain ⟨γ, hγβ, u, _, pk, _, rfl, hsn, hrm⟩ := hall k hk
      have hu : u = snocSeq t k :=
        (apply_eq_of_mem (isFunction_of_isFunc hsnF_f) hsn).symm.trans (hsnF_app t ht k hk)
      exact ⟨γ, hγβ, hu ▸ hrm⟩
  obtain ⟨p12, hp12G, hp12_1, hp12_2⟩ := hG₀.directed hp1G hp2G
  obtain ⟨p34, hp34G, hp34_3, hp34_4⟩ := hG₀.directed hp3G hp4G
  obtain ⟨p₀, hp₀G, hp₀_12, hp₀_34⟩ := hG₀.directed hp12G hp34G
  have hp₀P : p₀ ∈ P₀.P := hG₀.subset hp₀G
  have hmemC : ∀ {q u}, u ∈ B_C → q ∈ P₀.P → ForcesInNice P₀ C_nice q u →
      ∀ G', IsGeneric P₀ G' → q ∈ G' → u ∈ val G' C_n := fun {q u} hu hq hF G' hG' hqG' ↦
    (forcesInNice_nicePair_iff P₀ hBCm hCnM hCnN hu hq).mp hF G' hG' hqG'
  have hmemR : ∀ {q u}, u ∈ B_r → q ∈ P₀.P → ForcesInNice P₀ rk_nice q u →
      ∀ G', IsGeneric P₀ G' → q ∈ G' → u ∈ val G' rk_n := fun {q u} hu hq hF G' hG' hqG' ↦
    (forcesInNice_nicePair_iff P₀ hBrm hrknM hrknN hu hq).mp hF G' hG' hqG'
  have hEval_C : evalNicePair G₀ B_C C_nice = C := ZFSet.ext fun u ↦ by
    rw [← hCn_eq]; constructor
    · intro hu; have hB := (ZFSet.mem_sep.mp hu).1
      obtain ⟨p, hpG, hF⟩ :=
        (mem_evalNicePair_iff_forcesInNice hG₀ hBCm hCnice_m hCnice_sub hB).mp hu
      exact hmemC hB (hG₀.subset hpG) hF G₀ hG₀ hpG
    · intro hu; have hB : u ∈ B_C := hCsub (hCn_eq ▸ hu)
      have hρM : ∀ i, envCons (check P₀.one u) (fun _ ↦ C_n) i ∈ M.carrier := fun i ↦ by
        cases i with
        | zero => exact check_mem h1m (TransitiveModel.trans hBCm hB)
        | succ _ => exact hCnM
      have hρN : ∀ i, IsName P₀.P (envCons (check P₀.one u) (fun _ ↦ C_n) i) := fun i ↦ by
        cases i with
        | zero => exact isName_check P₀.one_mem_P _
        | succ _ => exact hCnN
      obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG₀ (.mem 0 1) hρM hρN).mp
        (by simpa [val_check hG₀.one_mem] using hu)
      exact (mem_evalNicePair_iff_forcesInNice hG₀ hBCm hCnice_m hCnice_sub hB).mpr
        ⟨p, hpG, (forcesInNice_nicePair_iff P₀ hBCm hCnM hCnN hB (hG₀.subset hpG)).mpr
          fun G' hG' hpG' ↦ by simpa [val_check hG'.one_mem] using
            (truth_lemma hG' (.mem 0 1) hρM hρN).mpr ⟨p, hpG', hpF⟩⟩
  refine ⟨C_nice, hCnice_m, rk_nice, hrknice_m, p₀, hp₀G, hEval_C,
    hp₀P, hCnice_sub, hrknice_sub, ?_, ?_, ?_, ?_⟩
  · intro t ht l₁ hl₁ l₂ hl₂ q hq hqp hF₁ hF₂
    obtain ⟨G', hG', hqG'⟩ := exists_generic M P₀ hq
    exact hp1 G' hG' (hG'.upward hqG' (hG₀.subset hp1G) ((hqp.trans hp₀_12).trans hp12_1))
      t ht l₁ hl₁ l₂ hl₂
      (hmemC (ZFSet.pair_mem_prod.mpr ⟨ht, hl₁⟩) hq hF₁ G' hG' hqG')
      (hmemC (ZFSet.pair_mem_prod.mpr ⟨ht, hl₂⟩) hq hF₂ G' hG' hqG')
  · intro t ht β₁ hβ₁ β₂ hβ₂ q hq hqp hF₁ hF₂
    obtain ⟨G', hG', hqG'⟩ := exists_generic M P₀ hq
    exact hp2 G' hG' (hG'.upward hqG' (hG₀.subset hp2G) ((hqp.trans hp₀_12).trans hp12_2))
      t ht β₁ hβ₁ β₂ hβ₂
      (hmemR (ZFSet.pair_mem_prod.mpr ⟨ht, hβ₁⟩) hq hF₁ G' hG' hqG')
      (hmemR (ZFSet.pair_mem_prod.mpr ⟨ht, hβ₂⟩) hq hF₂ G' hG' hqG')
  · intro q hq hqp
    obtain ⟨G', hG', hqG'⟩ := exists_generic M P₀ hq
    obtain ⟨β, hβα, hβm⟩ :=
      hp3 G' hG' (hG'.upward hqG' (hG₀.subset hp3G) ((hqp.trans hp₀_34).trans hp34_3))
    have hB : ZFSet.pair ∅ β ∈ B_r := ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hβα⟩
    have hρM : ∀ i, envCons (check P₀.one (ZFSet.pair ∅ β)) (fun _ ↦ rk_n) i ∈ M.carrier :=
      fun i ↦ by
        cases i with
        | zero => exact check_mem h1m (TransitiveModel.trans hBrm hB)
        | succ _ => exact hrknM
    have hρN : ∀ i, IsName P₀.P (envCons (check P₀.one (ZFSet.pair ∅ β)) (fun _ ↦ rk_n) i) :=
      fun i ↦ by cases i <;> first | exact isName_check P₀.one_mem_P _ | exact hrknN
    obtain ⟨w, hwG', hwF⟩ := (truth_lemma hG' (.mem 0 1) hρM hρN).mp
      (by simpa [val_check hG'.one_mem] using hβm)
    obtain ⟨q', hq'G', hq'q, hq'w⟩ := hG'.directed hqG' hwG'
    exact ⟨q', hG'.subset hq'G', hq'q, β, hβα,
      (forcesInNice_nicePair_iff P₀ hBrm hrknM hrknN hB (hG'.subset hq'G')).mpr
        fun G'' hG'' hq'G'' ↦ by
          simpa [val_check hG''.one_mem] using
            (truth_lemma hG'' (.mem 0 1) hρM hρN).mpr
              ⟨w, hG''.upward hq'G'' (hG'.subset hwG') hq'w, hwF⟩⟩
  · intro t ht β hβα q hq hqp hFrk
    obtain ⟨G', hG', hqG'⟩ := exists_generic M P₀ hq
    have hp4G' := hG'.upward hqG' (hG₀.subset hp4G) ((hqp.trans hp₀_34).trans hp34_4)
    have htr := hmemR (ZFSet.pair_mem_prod.mpr ⟨ht, hβα⟩) hq hFrk G' hG' hqG'
    have hpick_C : ∀ u ∈ B_C, u ∈ val G' C_n →
        ∃ w ∈ G', P₀.Le w q ∧ ForcesInNice P₀ C_nice w u := fun u hu hmem ↦ by
      have hρM : ∀ i, envCons (check P₀.one u) (fun _ ↦ C_n) i ∈ M.carrier := fun i ↦ by
        cases i <;> first | exact check_mem h1m (TransitiveModel.trans hBCm hu) | exact hCnM
      have hρN : ∀ i, IsName P₀.P (envCons (check P₀.one u) (fun _ ↦ C_n) i) := fun i ↦ by
        cases i <;> first | exact isName_check P₀.one_mem_P _ | exact hCnN
      obtain ⟨w₀, hw₀, hF₀⟩ := (truth_lemma hG' (.mem 0 1) hρM hρN).mp
        (by simpa [val_check hG'.one_mem] using hmem)
      obtain ⟨w, hwG', hwq, hww₀⟩ := hG'.directed hqG' hw₀
      exact ⟨w, hwG', hwq, (forcesInNice_nicePair_iff P₀ hBCm hCnM hCnN hu (hG'.subset hwG')).mpr
        fun G'' hG'' hwG'' ↦ by
          simpa [val_check hG''.one_mem] using
            (truth_lemma hG'' (.mem 0 1) hρM hρN).mpr
              ⟨w₀, hG''.upward hwG'' (hG'.subset hw₀) hww₀, hF₀⟩⟩
    have hpick_R : ∀ u ∈ B_r, u ∈ val G' rk_n →
        ∃ w ∈ G', P₀.Le w q ∧ ForcesInNice P₀ rk_nice w u := fun u hu hmem ↦ by
      have hρM : ∀ i, envCons (check P₀.one u) (fun _ ↦ rk_n) i ∈ M.carrier := fun i ↦ by
        cases i <;> first | exact check_mem h1m (TransitiveModel.trans hBrm hu) | exact hrknM
      have hρN : ∀ i, IsName P₀.P (envCons (check P₀.one u) (fun _ ↦ rk_n) i) := fun i ↦ by
        cases i <;> first | exact isName_check P₀.one_mem_P _ | exact hrknN
      obtain ⟨w₀, hw₀, hF₀⟩ := (truth_lemma hG' (.mem 0 1) hρM hρN).mp
        (by simpa [val_check hG'.one_mem] using hmem)
      obtain ⟨w, hwG', hwq, hww₀⟩ := hG'.directed hqG' hw₀
      exact ⟨w, hwG', hwq, (forcesInNice_nicePair_iff P₀ hBrm hrknM hrknN hu (hG'.subset hwG')).mpr
        fun G'' hG'' hwG'' ↦ by
          simpa [val_check hG''.one_mem] using
            (truth_lemma hG'' (.mem 0 1) hρM hρN).mpr
              ⟨w₀, hG''.upward hwG'' (hG'.subset hw₀) hww₀, hF₀⟩⟩
    rcases hp4 G' hG' hp4G' t ht β hβα htr with ⟨i, hi, j, hj, k, hk, hcl⟩ |
      ⟨hc, γ, hγβ, hrm⟩ | ⟨hc, hall⟩
    · have hB : ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ B_C :=
        ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
            ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩,
            i, hi, j, hj, k, hk, rfl⟩))⟩
      obtain ⟨w, hwG', hwq, hFw⟩ := hpick_C _ hB hcl
      exact ⟨w, hG'.subset hwG', hwq, Or.inl ⟨i, hi, j, hj, k, hk, hFw⟩⟩
    · have hB0 : ZFSet.pair t (zfNat 0) ∈ B_C :=
        ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_pair.mpr (Or.inl rfl)))⟩
      have hBr : ZFSet.pair (snocSeq t (zfNat 0)) γ ∈ B_r :=
        ZFSet.pair_mem_prod.mpr ⟨snocSeq_mem_finSeqs ht (zfNat_mem_omega 0),
          hα_ord.isTransitive β hβα hγβ⟩
      obtain ⟨w1, hw1, hw1q, hF1⟩ := hpick_C _ hB0 hc
      obtain ⟨w2, hw2, _, hF2⟩ := hpick_R _ hBr hrm
      obtain ⟨w, hwG', hw1', hw2'⟩ := hG'.directed hw1 hw2
      exact ⟨w, hG'.subset hwG', hw1'.trans hw1q, Or.inr (Or.inl
        ⟨hF1.mono (hG'.subset hwG') hw1', γ, hγβ, hF2.mono (hG'.subset hwG') hw2'⟩)⟩
    · have hB1 : ZFSet.pair t (zfNat 1) ∈ B_C :=
        ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))⟩
      obtain ⟨w1, hw1, hw1q, hF1⟩ := hpick_C _ hB1 hc
      refine ⟨w1, hG'.subset hw1, hw1q, Or.inr (Or.inr ⟨hF1, fun k hk r hr hrw1 ↦ ?_⟩)⟩
      obtain ⟨G'', hG'', hrG''⟩ := exists_generic M P₀ hr
      have hp4G'' := hG''.upward hrG'' (hG₀.subset hp4G)
        (((hrw1.trans hw1q).trans hqp).trans hp₀_34 |>.trans hp34_4)
      have htr'' := hmemR (ZFSet.pair_mem_prod.mpr ⟨ht, hβα⟩) hq hFrk G'' hG''
        (hG''.upward hrG'' hq (hrw1.trans hw1q))
      have hF1'' := (forcesInNice_nicePair_iff P₀ hBCm hCnM hCnN hB1 (hG'.subset hw1)).mp hF1
        G'' hG'' (hG''.upward hrG'' (hG'.subset hw1) hrw1)
      rcases hp4 G'' hG'' hp4G'' t ht β hβα htr'' with ⟨i, hi, j, hj, k', hk', hcl⟩ |
        ⟨hc0, _⟩ | ⟨_, hall''⟩
      · exfalso
        have he := hp1 G'' hG'' (hG''.upward hrG'' (hG₀.subset hp1G)
            (((hrw1.trans hw1q).trans hqp).trans hp₀_12 |>.trans hp12_1))
          t ht _ (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
              ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk'⟩⟩⟩,
              i, hi, j, hj, k', hk', rfl⟩)))
          _ (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))) hcl hF1''
        exact (pair_ne_zfNat01 _ _).2 he
      · exfalso
        have he := hp1 G'' hG'' (hG''.upward hrG'' (hG₀.subset hp1G)
            (((hrw1.trans hw1q).trans hqp).trans hp₀_12 |>.trans hp12_1))
          t ht _ (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_pair.mpr (Or.inl rfl))))
          _ (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))) hc0 hF1''
        have h0in1 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := by simp [zfNat]
        rw [← he] at h0in1; exact ZFSet.notMem_empty _ h0in1
      · obtain ⟨γ, hγβ, hrm⟩ := hall'' k hk
        have hBr : ZFSet.pair (snocSeq t k) γ ∈ B_r :=
          ZFSet.pair_mem_prod.mpr ⟨snocSeq_mem_finSeqs ht hk, hα_ord.isTransitive β hβα hγβ⟩
        have hρM : ∀ i, envCons (check P₀.one (ZFSet.pair (snocSeq t k) γ)) (fun _ ↦ rk_n) i ∈
            M.carrier := fun i ↦ by
          cases i with
          | zero => exact check_mem h1m (TransitiveModel.trans hBrm hBr)
          | succ _ => exact hrknM
        have hρN : ∀ i, IsName P₀.P
            (envCons (check P₀.one (ZFSet.pair (snocSeq t k) γ)) (fun _ ↦ rk_n) i) := fun i ↦ by
          cases i <;> first | exact isName_check P₀.one_mem_P _ | exact hrknN
        obtain ⟨w₀, hw₀, hF₀⟩ := (truth_lemma hG'' (.mem 0 1) hρM hρN).mp
          (by simpa [val_check hG''.one_mem] using hrm)
        obtain ⟨r', hr'G'', hr'r, hr'w₀⟩ := hG''.directed hrG'' hw₀
        have hFin : ForcesInNice P₀ rk_nice r' (ZFSet.pair (snocSeq t k) γ) :=
          (forcesInNice_nicePair_iff P₀ hBrm hrknM hrknN hBr (hG''.subset hr'G'')).mpr
            fun G''' hG''' hr'G''' ↦ by
              simpa [val_check hG'''.one_mem] using
                (truth_lemma hG''' (.mem 0 1) hρM hρN).mpr
                  ⟨w₀, hG'''.upward hr'G''' (hG''.subset hw₀) hr'w₀, hF₀⟩
        exact ⟨r', hG''.subset hr'G'', hr'r, γ, hγβ, hFin⟩

/-- Realization of any `ZFFormula` inside a set `H ∈ M` is definable in `M`. -/
private theorem definablePred_realize_set {M : Set ZFSet.{u}} [TransitiveModel M]
    {H : ZFSet.{u}} (hHm : H ∈ M) (φ : ZFFormula) :
    DefinablePred M fun ρ ↦ Realize { z | z ∈ H } φ ρ := by
  induction φ with
  | mem i j => exact DefinablePred.mem ⟨∅, empty_mem M⟩ i j
  | eq i j => exact DefinablePred.eq ⟨∅, empty_mem M⟩ i j
  | not _ ih => exact ih.not
  | and _ _ ih₁ ih₂ => exact ih₁.and ih₂
  | ex _ ih => exact DefinablePred.bex_const TransitiveModel.trans hHm ih

/-- Specialization of `definablePred_realize_set` to a unary predicate with fixed
tail parameters `σ` in `M`. -/
private theorem definable1_realize_set {M : Set ZFSet.{u}} [TransitiveModel M]
    {H : ZFSet.{u}} (hHm : H ∈ M) (φ : ZFFormula) {σ : ℕ → ZFSet.{u}} (hσ : ∀ i, σ i ∈ M) :
    Definable1 M fun p ↦ Realize { z | z ∈ H } φ (envCons p σ) := by
  obtain ⟨ψ, τ, hτ, hψ⟩ := definablePred_realize_set hHm φ
  let τ' : ℕ → ZFSet.{u} := fun i ↦ if i % 2 = 0 then σ (i / 2) else τ (i / 2)
  have hτ' : ∀ i, τ' i ∈ M := fun i ↦ by
    dsimp [τ']; split_ifs <;> [exact hσ _; exact hτ _]
  refine ⟨ψ.reindex fun i ↦ if i = 0 then 0 else if i % 2 = 0 then 2 * i - 3 else 2 * i + 1,
    τ', hτ', fun ρ hρ ↦ ?_⟩
  rw [hψ (envCons (ρ 0) σ) (fun i ↦ by cases i <;> [exact hρ 0; exact hσ _]), realize_reindex]
  have heq : (interleave ρ τ' ∘ fun i ↦
      if i = 0 then 0 else if i % 2 = 0 then 2 * i - 3 else 2 * i + 1) =
      interleave (envCons (ρ 0) σ) τ := funext fun i ↦ by
    cases i with
    | zero => rfl
    | succ m =>
      change interleave ρ τ' (if (m + 1) % 2 = 0 then 2 * (m + 1) - 3 else 2 * (m + 1) + 1) = _
      by_cases he : (m + 1) % 2 = 0
      · obtain ⟨k, hk⟩ : ∃ k, m + 1 = 2 * (k + 1) := ⟨m / 2, by omega⟩
        simp only [hk, Nat.mul_mod_right, ↓reduceIte]
        have hidx : 2 * (2 * (k + 1)) - 3 = 2 * (2 * k) + 1 := by omega
        rw [hidx, interleave_odd, interleave_even]
        simp [τ', envCons_succ]
      · obtain ⟨k, hk⟩ : ∃ k, m + 1 = 2 * k + 1 := ⟨m / 2, by omega⟩
        simp only [hk, Nat.add_mod, Nat.mul_mod_right, Nat.zero_add,
          show (1 : ℕ) % 2 ≠ 0 by omega, ↓reduceIte]
        have hidx : 2 * (2 * k + 1) + 1 = 2 * (2 * k + 1) + 1 := rfl
        rw [hidx, interleave_odd, interleave_odd]
        simp [τ', Nat.add_div_of_dvd_right (by omega : 2 ∣ 2 * k)]
  rw [heq]

set_option linter.longDeclaration false in
/-- Unconditionally reflect a `GoodCodeDec` witness for any `q ∈ (S.iters n).poset.P ∩ N`
into `gm.middleSubmodel` from `TowerRO.read_cond` + `hasEval_countable_rank` +
`ccc_preserves_aleph1` (zero `ForcesMem` encoding of `HasEval`). -/
theorem exists_goodCodeDec_in_N
    {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (h1_0N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {n : ℕ} (hn : 0 < n) (hEmb0N : (S.emb 0 n).fn ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {q : ZFSet.{u}} (hqP : q ∈ (S.iters (0 + n)).poset.P) (hqN : q ∈ gm.middleSubmodel) :
    ∃ p₀ ∈ gm.middleSubmodel, p₀ ∈ G₀ ∧
      ∃ C_nice ∈ gm.middleSubmodel, ∃ rk_nice ∈ gm.middleSubmodel,
      ∃ Hpos ∈ gm.middleSubmodel, ∃ Hneg ∈ gm.middleSubmodel,
        GoodCodeDec s c δ (S.emb 0 n) (0 + n) q p₀ C_nice rk_nice Hpos Hneg := by
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let emb := S.emb 0 n
  let N := gm.middleSubmodel
  let α := aleph1In M
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix0 := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix0.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have hP₀N := mp.iterP_mem 0
  have hL₀N := mp.iterLe_mem 0
  have hPₙN : Pₙ.P ∈ N := mp.iterP_mem (0 + n)
  have hLₙN : Pₙ.le ∈ N := mp.iterLe_mem (0 + n)
  have hB₀N : (extraZeroLift s c (0 + n)).P ∈ N := mp.baseP_mem (0 + n)
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hnv : zfNat.{u} n ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have hαN : α ∈ N := by
    have hαH : α ∈ heredCardLtIn M θ := by
      refine (mem_heredCardLtIn hθM hθReg.1).mpr ⟨aleph1In_mem, α, h1θ, ?_⟩
      have htc_eq : tc α = α := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          have aux : ∀ x, x ⊆ α → ∀ w ∈ tc x, w ∈ α := fun x ↦ by
            induction x using ZFSet.inductionOn with
            | h x ih =>
              intro hx w hw
              rcases mem_tc_iff.mp hw with h | ⟨y, hy, hwy⟩
              · exact hx h
              · exact ih y hy (fun _ hz' ↦ isOrdinal_aleph1In.isTransitive y (hx hy) hz') w hwy
          exact aux α (fun _ h ↦ h) z hz,
         fun hz ↦ mem_tc_iff.mpr (Or.inl hz)⟩
      rw [htc_eq]
      let idF := ZFSet.sep (fun z ↦ ∃ x ∈ α, z = ZFSet.pair x x) (ZFSet.prod α α)
      have _ : α ∈ M := aleph1In_mem
      have hid_m : idF ∈ M := sep_mem_of_definable (by zfdef) (prod_mem aleph1In_mem aleph1In_mem)
      have hid_f : ZFSet.IsFunc α α idF :=
        ⟨ZFSet.sep_subset, fun x hx ↦ ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩,
            x, hx, rfl⟩,
          fun y hy ↦ by
            obtain ⟨_, x', _, he⟩ := ZFSet.mem_sep.mp hy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl⟩⟩
      exact ⟨idF, hid_m, hid_f, fun a _ b _ m _ h1 h2 ↦ by
        obtain ⟨_, a', _, e1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, b', _, e2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
        exact (ZFSet.pair_inj.mp e2).2.trans (ZFSet.pair_inj.mp e2).1.symm⟩
    have hord_ht : HThetaFormula M θ (fun ρ ↦ (ρ 0).IsOrdinal) := by
      have h1 : HThetaFormula M θ (fun ρ ↦
          (∀ x ∈ ρ 0, ∀ y ∈ x, y ∈ ρ 0) ∧
          (∀ w ∈ ρ 0, ∀ z ∈ w, ∀ y ∈ z, y ∈ w)) := by htheta_auto
      exact h1.of_iff fun ρ _ ↦
        ⟨fun ⟨ht, hmem⟩ ↦ ⟨fun x hx y hy ↦ ht x hx y hy, fun hyz hzw hw ↦ hmem _ hw _ hzw _ hyz⟩,
         fun h ↦ ⟨fun x hx y hy ↦ h.isTransitive x hx hy,
            fun w hw z hzw y hyz ↦ (h.mem hw).isTransitive z hzw hyz⟩⟩
    have hcnt_ht : HThetaFormula M θ (fun ρ ↦
        ∃ f ∈ heredCardLtIn M θ, ZFSet.IsFunc (ρ 0) (ρ 1) f ∧
          ∀ a ∈ ρ 0, ∀ b ∈ ρ 0, ∀ m ∈ ρ 1,
            ZFSet.pair a m ∈ f → ZFSet.pair b m ∈ f → a = b) := by
      have hfn : HThetaFormula M θ (fun ρ ↦ ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0)) := by
        have hsub := htheta_ball_t hθM hθReg (HThetaTerm.var 0)
          (htheta_bex_t hθM hθReg (HThetaTerm.var 2)
            (htheta_bex_t hθM hθReg (HThetaTerm.var 4)
              (HThetaFormula.eq (HThetaTerm.var 2)
                (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))))
        have htot := htheta_ball_t hθM hθReg (HThetaTerm.var 1)
          (htheta_bex_t hθM hθReg (HThetaTerm.var 3)
            ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)
                (HThetaTerm.var 2)).and
              (htheta_ball_t hθM hθReg (HThetaTerm.var 4)
                ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0)
                    (HThetaTerm.var 3)).imp
                  (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 1))))))
        exact (hsub.and htot).of_iff fun ρ _ ↦ by
          simp only [ZFSet.IsFunc, envCons_zero, envCons_succ]
          constructor
          · rintro ⟨hs, ht⟩
            have hsub' : ρ 0 ⊆ ZFSet.prod (ρ 1) (ρ 2) := fun z hz ↦ by
              obtain ⟨a, ha, b, hb, rfl⟩ := hs z hz
              exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
            exact ⟨hsub', fun a ha ↦ by
              obtain ⟨b, hb, hpair, huniq⟩ := ht a ha
              exact ⟨b, hpair, fun b' hb' ↦
                huniq b' (ZFSet.pair_mem_prod.mp (hsub' hb')).2 hb'⟩⟩
          · rintro ⟨hsub', ht⟩
            exact ⟨fun z hz ↦ by
              obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsub' hz)
              exact ⟨a, ha, b, hb, rfl⟩,
              fun a ha ↦ by
                obtain ⟨b, hpair, huniq⟩ := ht a ha
                exact ⟨b, (ZFSet.pair_mem_prod.mp (hsub' hpair)).2, hpair,
                  fun b' _ hb' ↦ huniq b' hb'⟩⟩
      have hinj := htheta_ball_t hθM hθReg (HThetaTerm.var 1)
        (htheta_ball_t hθM hθReg (HThetaTerm.var 2)
          (htheta_ball_t hθM hθReg (HThetaTerm.var 4)
            ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0)
                (HThetaTerm.var 3)).imp
              ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)
                  (HThetaTerm.var 3)).imp
                (HThetaFormula.eq (HThetaTerm.var 2) (HThetaTerm.var 1))))))
      exact (hfn.and hinj).ex
    have hcnt_iff : ∀ β ∈ heredCardLtIn M θ,
        (∃ f ∈ heredCardLtIn M θ, ZFSet.IsFunc β ZFSet.omega.{u} f ∧
          ∀ a ∈ β, ∀ b ∈ β, ∀ m ∈ ZFSet.omega.{u},
            ZFSet.pair a m ∈ f → ZFSet.pair b m ∈ f → a = b) ↔ IsCountableIn M β :=
      fun β hβH ↦ by
        constructor
        · rintro ⟨f, hfH, hff, hfi⟩
          exact ⟨f, ((mem_heredCardLtIn hθM hθReg.1).mp hfH).1, hff, hfi⟩
        · rintro ⟨f, hfM, hff, hfi⟩
          have hprodH := prod_mem_heredCardLtIn hθM hθReg hωθ hβH
            (omega_mem_heredCardLtIn hθM hθReg.1 hωθ)
          exact ⟨f, subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfM hprodH hff.1, hff, hfi⟩
    obtain ⟨φo, hφo⟩ := hord_ht
    obtain ⟨φc, hφc⟩ := hcnt_ht
    let ψ : ZFFormula := .and φo (.and (.not φc) (.all (.imp (.mem 0 1)
      (φc.reindex fun i ↦ match i with | 0 => 0 | _ => 2))))
    have huniq : ∀ β ∈ heredCardLtIn M θ,
        Realize { z | z ∈ heredCardLtIn M θ } ψ (envCons β (fun _ ↦ ZFSet.omega.{u})) ↔
          β = α := fun β hβH ↦ by
      have hωH := omega_mem_heredCardLtIn hθM hθReg.1 hωθ
      simp only [ψ, realize_and, realize_not, realize_all, realize_imp, realize_mem,
        envCons_zero, envCons_succ]
      have ho : Realize { z | z ∈ heredCardLtIn M θ } φo (envCons β (fun _ ↦ ZFSet.omega.{u})) ↔
          β.IsOrdinal := hφo _ fun i ↦ by cases i <;> first | exact hβH | exact hωH
      have hc : Realize { z | z ∈ heredCardLtIn M θ } φc (envCons β (fun _ ↦ ZFSet.omega.{u})) ↔
          IsCountableIn M β :=
        (hφc _ fun i ↦ by cases i <;> first | exact hβH | exact hωH).trans (hcnt_iff β hβH)
      rw [ho, hc]
      constructor
      · rintro ⟨hord, hnc, hall⟩
        by_contra hne
        rcases ZFSet.IsOrdinal.mem_trichotomous hord (isOrdinal_aleph1In (M := M)) with
          hlt | heq | hgt
        · exact hnc (isCountableIn_of_mem_aleph1In (M := M) hlt)
        · exact hne heq
        · have hR := hall α hαH hgt
          have hR' : Realize { z | z ∈ heredCardLtIn M θ } φc
              (envCons α (fun _ ↦ ZFSet.omega.{u})) := by
            have hev : (envCons α (envCons β (fun _ ↦ ZFSet.omega.{u})) ∘
                fun i ↦ match i with | 0 => 0 | _ => 2) =
                envCons α (fun _ ↦ ZFSet.omega.{u}) := funext fun i ↦ by cases i <;> rfl
            rw [realize_reindex, hev] at hR; exact hR
          exact not_isCountableIn_aleph1In
            ((hcnt_iff α hαH).mp ((hφc _ fun i ↦ by
              cases i <;> first | exact hαH | exact hωH).mp hR'))
      · rintro rfl
        refine ⟨isOrdinal_aleph1In, not_isCountableIn_aleph1In, fun γ hγH hγα ↦ ?_⟩
        have hev : (envCons γ (envCons α (fun _ ↦ ZFSet.omega.{u})) ∘
            fun i ↦ match i with | 0 => 0 | _ => 2) =
            envCons γ (fun _ ↦ ZFSet.omega.{u}) := funext fun i ↦ by cases i <;> rfl
        rw [realize_reindex, hev]
        exact (hφc _ fun i ↦ by cases i <;> first | exact hγH | exact hωH).mpr
          ((hcnt_iff γ hγH).mpr (isCountableIn_of_mem_aleph1In hγα))
    obtain ⟨β, hβN, hβR⟩ := elemSubmodel_witness hEl (φ := ψ) (fun _ ↦ hωN)
      ⟨α, hαH, (huniq α hαH).mpr rfl⟩
    have hβ_eq := (huniq β (hEl.1 hβN)).mp hβR
    rwa [hβ_eq] at hβN
  have hfs_m : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem omega_mem
  have hfsN : finSeqs ZFSet.omega.{u} ∈ N := by
    have hfc : HThetaFormula M θ (fun ρ ↦
        ∃ m ∈ ρ 2, ZFSet.IsFunc m (ρ 2) (ρ 0)) := by htheta_auto
    obtain ⟨φ, hφ⟩ := hfc
    let ψ : ZFFormula := .all (.iff (.mem 0 1) φ)
    have hfsH := finSeqs_mem_heredCardLtIn hθM hθReg hωθ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ)
    have huniq : ∀ F ∈ heredCardLtIn M θ,
        Realize { z | z ∈ heredCardLtIn M θ } ψ (envCons F (fun _ ↦ ZFSet.omega.{u})) ↔
          F = finSeqs ZFSet.omega.{u} := by
      intro F hFH
      simp only [ψ, realize_all, realize_iff, realize_mem, envCons_zero, envCons_succ]
      have hiff : ∀ z ∈ heredCardLtIn M θ,
          Realize { w | w ∈ heredCardLtIn M θ } φ
            (envCons z (envCons F (fun _ ↦ ZFSet.omega.{u}))) ↔
            z ∈ finSeqs ZFSet.omega.{u} := fun z hz ↦ by
        rw [hφ _ (fun i ↦ by rcases i with _ | _ | _ <;>
          first | exact hz | exact hFH | exact omega_mem_heredCardLtIn hθM hθReg.1 hωθ)]
        exact mem_finSeqs.symm
      constructor
      · intro h; exact ZFSet.ext fun z ↦
          ⟨fun hz ↦ (hiff z (hH _ hFH hz)).mp ((h z (hH _ hFH hz)).mp hz),
           fun hz ↦ (h z (hH _ hfsH hz)).mpr ((hiff z (hH _ hfsH hz)).mpr hz)⟩
      · rintro rfl z hz; exact (hiff z hz).symm
    obtain ⟨F, hFN, hFR⟩ := elemSubmodel_witness hEl (φ := ψ) (fun _ ↦ hωN)
      ⟨finSeqs ZFSet.omega.{u}, hfsH, (huniq _ hfsH).mpr rfl⟩
    have hF_eq := (huniq F (hEl.1 hFN)).mp hFR
    rwa [hF_eq] at hFN
  have hcbN : codeBase (zfNat n) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN n
  have hran_mem_N : ∀ {A : ZFSet.{u}}, A ∈ N → ran A ∈ N := fun {A} hAN ↦ by
    have hRH : ran A ∈ heredCardLtIn M θ := ran_mem_heredCardLtIn_h hθM hθReg.1 (hEl.1 hAN)
    have hRdef : HThetaFormula M θ (fun ρ ↦ ρ 0 = ran (ρ 1)) :=
      (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.ran hθM hθReg.1 (HThetaTerm.var 1)))
    obtain ⟨φ, hφ⟩ := hRdef
    obtain ⟨y, hyN, hyR⟩ := elemSubmodel_witness hEl (φ := φ) (fun _ ↦ hAN)
      ⟨ran A, hRH, (hφ _ (fun i ↦ by cases i <;> first | exact hRH | exact hEl.1 hAN)).mpr rfl⟩
    exact ((hφ _ (fun i ↦ by cases i <;> first | exact hEl.1 hyN | exact hEl.1 hAN)).mp hyR) ▸ hyN
  have hclN : codeLabel (zfNat n) ∈ N := by
    have heq : codeLabel (zfNat n) = ran (codeBase (zfNat n)) :=
      ZFSet.ext fun y ↦ by
        rw [mem_ran]; constructor
        · intro hy; exact ⟨∅, ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hy⟩⟩
        · rintro ⟨_, hx⟩; exact (ZFSet.pair_mem_prod.mp hx).2
    rw [heq]; exact hran_mem_N hcbN
  have hPoolN : s.base.pool δ ∈ N := by
    have heq : s.base.pool δ = ran Pₙ.P :=
      ZFSet.ext fun u ↦ by
        rw [mem_ran]; constructor
        · intro hu; exact ⟨(extraZeroLift s c (0 + n)).one,
            ZFSet.pair_mem_prod.mpr ⟨(extraZeroLift s c (0 + n)).one_mem_P, hu⟩⟩
        · rintro ⟨_, hx⟩; obtain ⟨_, _, _, hu, he⟩ := ZFSet.mem_prod.mp hx
          exact (ZFSet.pair_inj.mp he).2 ▸ hu
    rw [heq]; exact hran_mem_N hPₙN
  -- Step 1: Read `rq := Tools.roCone Pₙ q` via `R.read_cond (0 + n)` in `M[H₀] = M[G₀]`.
  obtain ⟨hH₀, hW₀⟩ := Tools.ro_generic_of hG₀
  let rq := Tools.roCone Pₙ q
  have hrqP : rq ∈ (CaptureTheta.roPoset Pₙ).P := Tools.roCone_mem_ro hqP
  obtain ⟨C, hCm0, hCsub, ⟨B, _, hEv0⟩, hread⟩ := R.read_cond (0 + n) (by omega) rq hrqP _ hH₀
  have hcast_ev : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
      W₁ = W₂ →
      HasEval W₁ (cantorRealsIn W₁) (zfNat (0 + n)) C B →
      HasEval W₂ (cantorRealsIn W₂) (zfNat (0 + n)) C B := by
    rintro _ _ _ _ rfl; exact id
  have hEv := hcast_ev hW₀ hEv0
  obtain ⟨E, hEm0, α₀, hα₀, rk, hrkm, hce, hdom0, hEA⟩ := hasEval_countable_rank hEv
  have hα₀_M : α₀ ∈ α := by
    have h1 := CaptureFinal.ccc_preserves_aleph1 P₀ (S.cccs 0) hG₀
    rwa [h1] at hα₀
  obtain ⟨C_nice, hCnm, rk_nice, hrknm, p₀, hp₀G, hEC, hRN⟩ :=
    isCodeRankNice_of_eval hG₀ hCsub hEv.2.1 hce hdom0 hα₀_M (hW₀ ▸ hCm0) hrkm
  -- Step 2: Build `(Hpos, Hneg) ∈ M` via `buildCodeDec_of_isCodeRankNice`.
  obtain ⟨Hpos, hHpos_m, Hneg, hHneg_m, hDec, hsound⟩ :=
    buildCodeDec_of_isCodeRankNice emb hCnm hrknm hRN
  -- Step 3: Strengthen `p₀` in `G₀` so `Hpos, Hneg` agree with `q` at the root `∅`.
  let Bad := ZFSet.sep (fun r ↦ (Pₙ.Le r q ∧ ZFSet.pair ∅ r ∈ Hneg) ∨
    (¬ Pₙ.Compat r q ∧ ZFSet.pair ∅ r ∈ Hpos)) Pₙ.P
  have hBad_m : Bad ∈ M := by
    have _ := Pₙ.P_mem; have _ := Pₙ.le_mem; have _ := hHpos_m; have _ := hHneg_m
    have _ : q ∈ M := TransitiveModel.trans Pₙ.P_mem hqP
    have hleN := CapturePatterns.le_def Pₙ
    exact sep_mem_of_definable (by unfold ForcingPoset.Compat; zfdef [hleN]) Pₙ.P_mem
  have hp₀P : p₀ ∈ P₀.P := hG₀.subset hp₀G
  let D₀ := ZFSet.sep (fun p' ↦ ¬ P₀.Compat p' p₀ ∨
    (P₀.Le p' p₀ ∧ ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p') → r ∉ Bad) ∨
    (P₀.Le p' p₀ ∧ ∃ r ∈ Bad, ∀ w' ∈ P₀.P, P₀.Le w' p' → Pₙ.Compat (apply emb.fn w') r)) P₀.P
  have hD₀_m : D₀ ∈ M := by
    have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
    have _ := emb.fn_mem; have _ := hBad_m
    have _ : p₀ ∈ M := TransitiveModel.trans P₀.P_mem hp₀P
    have hle0 := CapturePatterns.le_def P₀; have hleN := CapturePatterns.le_def Pₙ
    exact sep_mem_of_definable (by
      unfold ForcingPoset.Compat; zfdef [hle0, hleN, def_app, app_mem]) P₀.P_mem
  have hD₀_d : P₀.IsDense D₀ := fun p hp ↦ by
    by_cases hc : P₀.Compat p p₀
    · obtain ⟨w, hw, hwp, hwp₀⟩ := hc
      by_cases hhit : ∃ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn w) ∧ r ∈ Bad
      · obtain ⟨r, hr, hrw, hrB⟩ := hhit
        obtain ⟨u, hu, hred⟩ := emb.reduction r hr
        obtain ⟨r₀, hr₀, hr₀u, hr₀r⟩ := hred u hu (P₀.le_refl u hu)
        obtain ⟨w₁, hw₁, hw₁u, hw₁w⟩ := emb_compat_reflect emb hu hw hr₀ hr₀u (hr₀r.trans hrw)
        refine ⟨w₁, ZFSet.mem_sep.mpr ⟨hw₁, Or.inr (Or.inr ⟨hw₁w.trans hwp₀, r, hrB,
          fun w' hw' hw'1 ↦ ?_⟩)⟩, hw₁w.trans hwp⟩
        obtain ⟨r', hr', hr'w', hr'r⟩ := hred w' hw' (hw'1.trans hw₁u)
        exact ⟨r', hr', hr'w', hr'r⟩
      · push Not at hhit
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr (Or.inl ⟨hwp₀, hhit⟩)⟩, hwp⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, Or.inl hc⟩, P₀.le_refl p hp⟩
  obtain ⟨p₁, hp₁G, hp₁D⟩ := hG₀.meets_dense D₀ hD₀_m hD₀_d
  have hp₁0 : P₀.Le p₁ p₀ := by
    rcases (ZFSet.mem_sep.mp hp₁D).2 with hnc | ⟨h, _⟩ | ⟨h, _⟩
    · exact (hnc (hG₀.compat hp₁G hp₀G)).elim
    · exact h
    · exact h
  have hag : ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p₁) →
      (Pₙ.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
      (¬ Pₙ.Compat r q → ZFSet.pair ∅ r ∉ Hpos) := by
    rcases (ZFSet.mem_sep.mp hp₁D).2 with hnc | ⟨_, hno⟩ | ⟨_, r, hrB, hcmp⟩
    · exact (hnc (hG₀.compat hp₁G hp₀G)).elim
    · intro r hr hrp; refine ⟨fun hle hn ↦ hno r hr hrp (ZFSet.mem_sep.mpr ⟨hr, Or.inl ⟨hle, hn⟩⟩),
        fun hnc hp ↦ hno r hr hrp (ZFSet.mem_sep.mpr ⟨hr, Or.inr ⟨hnc, hp⟩⟩)⟩
    · exfalso
      have hrP : r ∈ Pₙ.P := ZFSet.sep_subset hrB
      have hπ : CaptureTheta.HasProjection (CaptureTheta.roPoset P₀) (CaptureTheta.roPoset Pₙ)
          (CaptureTheta.roProjGraph emb) :=
        CaptureTheta.hasProjection_roProj emb
      have hrc_ro : Tools.roCone Pₙ r ∈ (CaptureTheta.roPoset Pₙ).P := Tools.roCone_mem_ro hrP
      have hrc_q : Tools.roCone Pₙ r ∈
          quotientCarrier (CaptureTheta.roPoset P₀) (CaptureTheta.roPoset Pₙ)
            (CaptureTheta.roProjGraph emb) (CaptureTheta.roFilter P₀ G₀) := by
        refine (mem_quotientCarrier (hπ := hπ) hH₀).mpr ⟨hrc_ro, ?_⟩
        refine hH₀.upward ⟨Tools.roCone_mem_ro (hG₀.subset hp₁G), p₁, hp₁G,
          Tools.mem_roCone_self (hG₀.subset hp₁G)⟩
          (apply_mem_codomain hπ.func hrc_ro)
          (Tools.roPoset_le.mpr ⟨Tools.roCone_mem_ro (hG₀.subset hp₁G),
            apply_mem_codomain hπ.func hrc_ro, ?_⟩)
        rw [CaptureTheta.roProjGraph_apply emb hrc_ro]
        exact fun w hw ↦ ZFSet.mem_sep.mpr ⟨(Tools.mem_roCone.mp hw).1, fun w' hw' hw'w ↦ by
          obtain ⟨u, hu, huw', hup₁⟩ := (Tools.mem_roCone.mp hw).2 w' hw' hw'w
          obtain ⟨r', hr', hr'u, hr'r⟩ := hcmp u hu hup₁
          exact ⟨r', Tools.mem_roCone.mpr ⟨hr', fun x' hx' hx'r' ↦
              ⟨x', hx', Pₙ.le_refl x' hx', hx'r'.trans hr'r⟩⟩,
            r', hr', hr'u.trans (emb.mono u hu w' hw' huw'), Pₙ.le_refl r' hr'⟩⟩
      obtain ⟨H₁, hH₁q, hrc_H₁⟩ :=
        exists_generic (s.middle.extend (CaptureTheta.roPoset P₀) hH₀)
          (quotientPoset (CaptureTheta.roPoset P₀) (CaptureTheta.roPoset Pₙ)
            (CaptureTheta.roProjGraph emb) hπ hH₀) hrc_q
      obtain ⟨hH₁, hproj₁, hW₁⟩ := generic_of_quotientPoset_generic hπ hH₀ hH₁q
      obtain ⟨hG₁, hro₁, hW₁'⟩ := Tools.roPreFilter_generic hH₁
      have hrG₁ : r ∈ Tools.roPreFilter Pₙ H₁ := ⟨hrP, hrc_H₁⟩
      have hprojG₁ : emb.preimage (Tools.roPreFilter Pₙ H₁) = G₀ := by
        have h1 := CaptureTheta.roProjImage_eq_roFilter_preimage emb hH₁
        rw [hproj₁] at h1
        have h2 := congrArg (Tools.roPreFilter P₀) h1
        have hro_eq1 : Tools.roPreFilter P₀ (Tools.roFilter P₀ G₀) = G₀ :=
          Tools.roPreFilter_roFilter_eq hG₀
        have hro_eq2 : Tools.roPreFilter P₀
            (CaptureTheta.roFilter P₀ (emb.preimage (CaptureTheta.roPreFilter Pₙ H₁))) =
            emb.preimage (CaptureTheta.roPreFilter Pₙ H₁) :=
          Tools.roPreFilter_roFilter_eq (emb.preimage_isGeneric hG₁)
        rw [hro_eq1, hro_eq2] at h2
        exact h2.symm
      have hsub01 : (s.middle.extend P₀ hG₀).carrier ⊆ (s.middle.extend Pₙ hG₁).carrier := by
        intro z hz
        have hW₁_eq : (s.middle.extend (Tools.roPoset Pₙ) hH₁).carrier =
            ((s.middle.extend (CaptureTheta.roPoset P₀) hH₀).extend
              (quotientPoset (CaptureTheta.roPoset P₀) (CaptureTheta.roPoset Pₙ)
                (CaptureTheta.roProjGraph emb) hπ hH₀) hH₁q).carrier := hW₁.symm
        rw [← hW₁', hW₁_eq]
        exact subset_genericExtension _ hH₁q.one_mem (hW₀.symm ▸ hz)
      obtain ⟨E₁, hE₁m, hce₁, hdom₁⟩ := isCodeEval_cantor_lift hsub01 hEv.2.1
        (hW₀ ▸ hCm0) hEm0 (subset_genericExtension P₀ hG₀.one_mem
          (TransitiveModel.trans aleph1In_mem hα₀_M)) hrkm hce
      have hev1 : HasEval (s.middle.extend Pₙ hG₁).carrier
          (cantorRealsIn (s.middle.extend Pₙ hG₁).carrier) (zfNat (0 + n)) C (apply E₁ ∅) :=
        ⟨hCsub, hEv.2.1, E₁, hE₁m, α₀, hsub01 (subset_genericExtension P₀ hG₀.one_mem
          (aleph1In_mem |> fun h ↦ TransitiveModel.trans h hα₀_M)),
          rk, hsub01 hrkm, hce₁, hdom₁.symm ▸ hdom0, rfl⟩
      have hce1' : IsCodeEval (s.middle.extend Pₙ hG₁).carrier
          (cantorRealsIn (s.middle.extend Pₙ hG₁).carrier) (zfNat (0 + n))
          (evalNicePair G₀ (codeBase (zfNat (0 + n))) C_nice) E₁ α₀ rk := by
        rwa [hEC]
      have habs := hsound G₀ hG₀ _ hG₁ hprojG₁ hp₀G E₁ α₀ rk hce1' (hdom₁.symm ▸ hdom0)
      have hz_eq : val (Tools.roPreFilter Pₙ H₁)
            ((baseEmbedIter S (0 + n)).mapName ((baseTowerLift s c).z_name (0 + n))) =
          val H₁ (iterZName S (0 + n)) := by
        have hv := val_iterZName S (0 + n) hG₁
        have hval := (baseEmbedIter S (0 + n)).val_mapName (G := Tools.roPreFilter Pₙ H₁)
          ((baseTowerLift s c).z_isName (0 + n)).isName
        rw [hval, ← hv]; exact congrArg (fun F ↦ val F _) hro₁
      have hev_iff : evalCodeOn (s.middle.extend (CaptureTheta.roPoset Pₙ) hH₁).carrier (0 + n) C
          (val H₁ (iterZName S (0 + n))) ↔
          val (Tools.roPreFilter Pₙ H₁)
            ((baseEmbedIter S (0 + n)).mapName
              ((baseTowerLift s c).z_name (0 + n))) ∈ apply E₁ ∅ := by
        rw [hz_eq]
        have hev1' : HasEval (s.middle.extend (CaptureTheta.roPoset Pₙ) hH₁).carrier
            (cantorRealsIn (s.middle.extend (CaptureTheta.roPoset Pₙ) hH₁).carrier)
            (zfNat (0 + n)) C (apply E₁ ∅) := by
          have hc : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
              W₁ = W₂ →
              HasEval W₁ (cantorRealsIn W₁) (zfNat (0 + n)) C (apply E₁ ∅) →
              HasEval W₂ (cantorRealsIn W₂) (zfNat (0 + n)) C (apply E₁ ∅) := by
            rintro _ _ _ _ rfl; exact id
          exact hc hW₁'.symm hev1
        exact evalCodeOn_iff_of_hasEval hev1'
      have hproj₁' : CaptureTheta.projImage (CaptureTheta.roPoset (S.iters 0).poset)
          (CaptureTheta.roProjGraph (S.emb 0 (0 + n))) H₁ =
          CaptureTheta.roFilter (S.iters 0).poset G₀ := by
        have hcast : ∀ {k₁ k₂ : ℕ} (hk : k₁ = k₂)
            {H : Set ZFSet.{u}},
            CaptureTheta.projImage (CaptureTheta.roPoset (S.iters 0).poset)
              (CaptureTheta.roProjGraph (S.emb 0 k₁)) H =
              CaptureTheta.roFilter (S.iters 0).poset G₀ →
            CaptureTheta.projImage (CaptureTheta.roPoset (S.iters 0).poset)
              (CaptureTheta.roProjGraph (S.emb 0 k₂)) H =
              CaptureTheta.roFilter (S.iters 0).poset G₀ := by
          rintro _ _ rfl _ h; exact h
        exact hcast (Nat.zero_add n).symm hproj₁
      rcases (ZFSet.mem_sep.mp hrB).2 with ⟨hrq, hneg⟩ | ⟨hnrq, hpos⟩
      · have hno := habs.2.mpr ⟨r, hrG₁, hneg⟩
        have hyes := (hread H₁ hH₁ hproj₁').mp
          (hH₁.upward hrc_H₁ hrqP (Tools.roPoset_le.mpr
            ⟨Tools.roCone_mem_ro hrP, hrqP, Tools.roCone_mono hrq⟩))
        exact hno (hev_iff.mp hyes)
      · have hyes := habs.1.mpr ⟨r, hrG₁, hpos⟩
        have hrq_in := (hread H₁ hH₁ hproj₁').mpr (hev_iff.mpr hyes)
        have hcmp_r := hH₁.compat hrc_H₁ hrq_in
        exact hnrq ((Tools.roCone_compat_iff hrP hqP).mp hcmp_r)
  -- Step 4: Reflect `p₀` (and `C_nice, rk_nice, Hpos, Hneg`) into `N` via `htheta_goodCodeDec`.
  have hGood_p₁ : GoodCodeDec s c δ emb (0 + n) q p₁ C_nice rk_nice Hpos Hneg :=
    ⟨isCodeRankNice_of_le hRN (hG₀.subset hp₁G) hp₁0,
      ⟨hDec.pos_sub, hDec.neg_sub, hDec.disj, hDec.pos_down, hDec.neg_down,
        hDec.leaf, hDec.compl, hDec.union,
        fun r hr hrp ↦ hDec.dense_root r hr
          (hrp.trans (emb.mono p₁ (hG₀.subset hp₁G) p₀ hp₀P hp₁0)),
        fun t ht r hr hor k hk p hp hpp₁ hrp hFC ↦
          hDec.dense_union_child t ht r hr hor k hk p hp (hpp₁.trans hp₁0) hrp hFC⟩, hag⟩
  let BC := ZFSet.prod (codeBase (zfNat (0 + n))) P₀.P
  let BR := ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega.{u}) α) P₀.P
  let PH := ZFSet.prod (finSeqs ZFSet.omega.{u}) Pₙ.P
  have hBCm : BC ∈ M := prod_mem (codeBase_mem (by simpa only [Nat.zero_add] using hnv)) P₀.P_mem
  have hBRm : BR ∈ M := prod_mem (prod_mem hfs_m aleph1In_mem) P₀.P_mem
  have hPHm : PH ∈ M := prod_mem hfs_m Pₙ.P_mem
  have hBCH : BC ∈ heredCardLtIn M θ :=
    prod_mem_heredCardLtIn hθM hθReg hωθ
      (hEl.1 (by simpa only [Nat.zero_add] using hcbN)) (hEl.1 hP₀N)
  have hBRH : BR ∈ heredCardLtIn M θ :=
    prod_mem_heredCardLtIn hθM hθReg hωθ
      (prod_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hfsN) (hEl.1 hαN))
      (hEl.1 hP₀N)
  have hPHH : PH ∈ heredCardLtIn M θ :=
    prod_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hfsN) (hEl.1 hPₙN)
  let P_E : ZFSet.{u} → Prop := fun p ↦
    ∃ C' ∈ powersetIn M BC, ∃ rk' ∈ powersetIn M BR,
    ∃ Hp ∈ powersetIn M PH, ∃ Hn ∈ powersetIn M PH,
      GoodCodeDec s c δ emb (0 + n) q p C' rk' Hp Hn
  let E_N := ZFSet.sep P_E P₀.P
  obtain ⟨φG, hφG⟩ := htheta_goodCodeDec (c := c) (δ := δ) hθM hθReg hωθ emb (0 + n)
    (HThetaTerm.var 6) (HThetaTerm.var 7) (HThetaTerm.var 8) (HThetaTerm.var 9)
    (HThetaTerm.var 10) (HThetaTerm.var 11) (HThetaTerm.var 12) (HThetaTerm.var 13)
    (HThetaTerm.var 14) (HThetaTerm.var 15) (HThetaTerm.var 16)
    (HThetaTerm.var 1) (HThetaTerm.var 0) (HThetaTerm.var 2) (HThetaTerm.var 3)
    (HThetaTerm.var 4) (HThetaTerm.var 5)
  let lE : List ZFSet.{u} :=
    [q, P₀.P, P₀.le, Pₙ.P, Pₙ.le, emb.fn, (extraZeroLift s c (0 + n)).P, s.base.pool δ,
     finSeqs ZFSet.omega.{u}, codeBase (zfNat (0 + n)), codeLabel (zfNat (0 + n)), α]
  have hlE : ∀ x ∈ lE, x ∈ N := by
    simp only [lE, List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    · exact hqN
    · exact hP₀N
    · exact hL₀N
    · exact hPₙN
    · exact hLₙN
    · exact hEmb0N
    · exact hB₀N
    · exact hPoolN
    · exact hfsN
    · simpa only [Nat.zero_add] using hcbN
    · simpa only [Nat.zero_add] using hclN
    · exact hαN
  let φ4 : ZFFormula := φG.reindex fun i ↦ match i with
    | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 2 | 4 => 1 | 5 => 0 | k + 6 => k + 6
  have hρlE_N : ∀ i, envOfList lE i ∈ N := envOfList_mem_N h0N hlE
  have hρlE_H : ∀ i, envOfList lE i ∈ heredCardLtIn M θ := fun i ↦ hEl.1 (hρlE_N i)
  have hφ4_iff : ∀ {p' C' rk' Hp Hn}, p' ∈ heredCardLtIn M θ → C' ∈ heredCardLtIn M θ →
      rk' ∈ heredCardLtIn M θ → Hp ∈ heredCardLtIn M θ → Hn ∈ heredCardLtIn M θ →
      (Realize { z | z ∈ heredCardLtIn M θ } φ4
          (envCons Hn (envCons Hp (envCons rk' (envCons C' (envCons p' (envOfList lE)))))) ↔
        GoodCodeDec s c δ emb (0 + n) q p' C' rk' Hp Hn) :=
    fun {p' C' rk' Hp Hn} hp'H hC'H hrk'H hHpH hHnH ↦ by
      rw [show φ4 = φG.reindex _ from rfl, realize_reindex]
      exact hφG _ (fun i ↦ by
        match i with
        | 0 => exact hp'H | 1 => exact hEl.1 hqN | 2 => exact hC'H
        | 3 => exact hrk'H | 4 => exact hHpH | 5 => exact hHnH
        | k + 6 => exact hρlE_H (k + 1))
        rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl rfl
  have hEN_m : E_N ∈ M := by
    have hdef : Definable1 M fun p ↦
        Realize { z | z ∈ heredCardLtIn M θ } (.ex (.ex (.ex (.ex φ4))))
          (envCons p (envOfList lE)) :=
      definable1_realize_set (heredCardLtIn_mem hθM) (.ex (.ex (.ex (.ex φ4))))
        fun k ↦ ((mem_heredCardLtIn hθM hθReg.1).mp (hρlE_H k)).1
    have hE_eq : E_N = ZFSet.sep (fun p ↦
        Realize { z | z ∈ heredCardLtIn M θ } (.ex (.ex (.ex (.ex φ4))))
          (envCons p (envOfList lE))) P₀.P := ZFSet.ext fun p ↦ by
      simp only [E_N, ZFSet.mem_sep, P_E, realize_ex, and_congr_right_iff]
      intro hpP
      constructor
      · rintro ⟨C', hC', rk', hrk', Hp, hHp, Hn, hHn, hG⟩
        have hC'H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_powersetIn hBCm).mp hC').1
          hBCH ((mem_powersetIn hBCm).mp hC').2
        have hrk'H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_powersetIn hBRm).mp hrk').1
          hBRH ((mem_powersetIn hBRm).mp hrk').2
        have hHpH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_powersetIn hPHm).mp hHp).1
          hPHH ((mem_powersetIn hPHm).mp hHp).2
        have hHnH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_powersetIn hPHm).mp hHn).1
          hPHH ((mem_powersetIn hPHm).mp hHn).2
        exact ⟨C', hC'H, rk', hrk'H, Hp, hHpH, Hn, hHnH,
          (hφ4_iff (hH _ (hEl.1 hP₀N) hpP) hC'H hrk'H hHpH hHnH).mpr hG⟩
      · rintro ⟨C', hC'H, rk', hrk'H, Hp, hHpH, Hn, hHnH, hR⟩
        have hG := (hφ4_iff (hH _ (hEl.1 hP₀N) hpP) hC'H hrk'H hHpH hHnH).mp hR
        exact ⟨C', (mem_powersetIn hBCm).mpr
            ⟨((mem_heredCardLtIn hθM hθReg.1).mp hC'H).1, hG.1.2.1⟩,
          rk', (mem_powersetIn hBRm).mpr ⟨((mem_heredCardLtIn hθM hθReg.1).mp hrk'H).1, hG.1.2.2.1⟩,
          Hp, (mem_powersetIn hPHm).mpr
            ⟨((mem_heredCardLtIn hθM hθReg.1).mp hHpH).1, hG.2.1.pos_sub⟩,
          Hn, (mem_powersetIn hPHm).mpr
            ⟨((mem_heredCardLtIn hθM hθReg.1).mp hHnH).1, hG.2.1.neg_sub⟩,
          hG⟩
    rw [hE_eq]; exact sep_mem_of_definable hdef P₀.P_mem
  have hEN_N : E_N ∈ N := by
    have hEN_H : E_N ∈ heredCardLtIn M θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hEN_m (hEl.1 hP₀N) ZFSet.sep_subset
    refine elemSubmodel_sep_mem hEl hH (φ := .ex (.ex (.ex (.ex φ4)))) hρlE_N hP₀N hEN_H
      ZFSet.sep_subset fun p hpP ↦ ?_
    simp only [E_N, ZFSet.mem_sep, P_E, realize_ex]
    constructor
    · rintro ⟨_, C', hC', rk', hrk', Hp, hHp, Hn, hHn, hG⟩
      have hC'H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_powersetIn hBCm).mp hC').1
        hBCH ((mem_powersetIn hBCm).mp hC').2
      have hrk'H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_powersetIn hBRm).mp hrk').1
        hBRH ((mem_powersetIn hBRm).mp hrk').2
      have hHpH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_powersetIn hPHm).mp hHp).1
        hPHH ((mem_powersetIn hPHm).mp hHp).2
      have hHnH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_powersetIn hPHm).mp hHn).1
        hPHH ((mem_powersetIn hPHm).mp hHn).2
      exact ⟨C', hC'H, rk', hrk'H, Hp, hHpH, Hn, hHnH,
        (hφ4_iff (hH _ (hEl.1 hP₀N) hpP) hC'H hrk'H hHpH hHnH).mpr hG⟩
    · rintro ⟨C', hC'H, rk', hrk'H, Hp, hHpH, Hn, hHnH, hR⟩
      have hG := (hφ4_iff (hH _ (hEl.1 hP₀N) hpP) hC'H hrk'H hHpH hHnH).mp hR
      exact ⟨hpP,
        C', (mem_powersetIn hBCm).mpr ⟨((mem_heredCardLtIn hθM hθReg.1).mp hC'H).1, hG.1.2.1⟩,
        rk', (mem_powersetIn hBRm).mpr ⟨((mem_heredCardLtIn hθM hθReg.1).mp hrk'H).1, hG.1.2.2.1⟩,
        Hp, (mem_powersetIn hPHm).mpr ⟨((mem_heredCardLtIn hθM hθReg.1).mp hHpH).1, hG.2.1.pos_sub⟩,
        Hn, (mem_powersetIn hPHm).mpr ⟨((mem_heredCardLtIn hθM hθReg.1).mp hHnH).1, hG.2.1.neg_sub⟩,
        hG⟩
  have hG₀N := elem_generic_inter hθM hθReg h1θ hEl (S.cccs 0) hP₀N hL₀N h1_0N hG₀
  let D_N := ZFSet.sep (fun p ↦ p ∈ E_N ∨ ∀ p' ∈ P₀.P, P₀.Le p' p → p' ∉ E_N) P₀.P
  have hDN_N : D_N ∈ N := by
    have _ : E_N ∈ M := hEN_m
    have _ : P₀.P ∈ M := P₀.P_mem
    have _ : P₀.le ∈ M := P₀.le_mem
    have hle0 := CapturePatterns.le_def P₀
    have hDdef : Definable1 M fun p ↦ p ∈ E_N ∨ ∀ p' ∈ P₀.P, P₀.Le p' p → p' ∉ E_N := by
      zfdef [hle0]
    exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hP₀N
      ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).or
        (htheta_ball_t hθM hθReg (HThetaTerm.var 2)
          ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)
            (HThetaTerm.var 4)).imp
            (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).not)))
      hDdef [E_N, P₀.P, P₀.le] (fun x hx ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl <;> assumption) fun p _ ↦ by
        simp [ForcingPoset.Le, envCons_zero, envCons_succ]
  obtain ⟨p_N, hp_NG, hp_ND⟩ := hG₀N.meets_dense D_N hDN_N fun p hp ↦ by
    by_cases h : ∃ p' ∈ P₀.P, P₀.Le p' p ∧ p' ∈ E_N
    · obtain ⟨p', _, hp'p, hp'E⟩ := h
      exact ⟨p', ZFSet.mem_sep.mpr ⟨hp'p.mem_left, Or.inl hp'E⟩, hp'p⟩
    · push Not at h
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, Or.inr h⟩, P₀.le_refl p hp⟩
  have hp_NE : p_N ∈ E_N := by
    rcases (ZFSet.mem_sep.mp hp_ND).2 with h | hno
    · exact h
    · exfalso
      obtain ⟨w, hwG, hwpN, hwp1⟩ := hG₀.directed hp_NG.1 hp₁G
      have hGood_w : GoodCodeDec s c δ emb (0 + n) q w C_nice rk_nice Hpos Hneg :=
        ⟨isCodeRankNice_of_le hGood_p₁.1 (hG₀.subset hwG) hwp1,
          ⟨hDec.pos_sub, hDec.neg_sub, hDec.disj, hDec.pos_down, hDec.neg_down,
            hDec.leaf, hDec.compl, hDec.union,
            fun r hr hrp ↦ hGood_p₁.2.1.dense_root r hr
              (hrp.trans (emb.mono w (hG₀.subset hwG) p₁ (hG₀.subset hp₁G) hwp1)),
            fun t ht r hr hor k hk p hp hpw hrp hFC ↦
              hGood_p₁.2.1.dense_union_child t ht r hr hor k hk p hp (hpw.trans hwp1) hrp hFC⟩,
          fun r hr hrw ↦ hGood_p₁.2.2 r hr
            (hrw.trans (emb.mono w (hG₀.subset hwG) p₁ (hG₀.subset hp₁G) hwp1))⟩
      exact hno w (hG₀.subset hwG) hwpN (ZFSet.mem_sep.mpr ⟨hG₀.subset hwG,
        C_nice, (mem_powersetIn hBCm).mpr ⟨hCnm, hRN.2.1⟩,
        rk_nice, (mem_powersetIn hBRm).mpr ⟨hrknm, hRN.2.2.1⟩,
        Hpos, (mem_powersetIn hPHm).mpr ⟨hHpos_m, hDec.pos_sub⟩,
        Hneg, (mem_powersetIn hPHm).mpr ⟨hHneg_m, hDec.neg_sub⟩, hGood_w⟩)
  obtain ⟨_, C₁, hC₁, rk₁, hrk₁, Hp₁, hHp₁, Hn₁, hHn₁, hG₁⟩ := ZFSet.mem_sep.mp hp_NE
  have hC₁H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_powersetIn hBCm).mp hC₁).1 hBCH
    ((mem_powersetIn hBCm).mp hC₁).2
  have hrk₁H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_powersetIn hBRm).mp hrk₁).1 hBRH
    ((mem_powersetIn hBRm).mp hrk₁).2
  have hHp₁H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_powersetIn hPHm).mp hHp₁).1 hPHH
    ((mem_powersetIn hPHm).mp hHp₁).2
  have hHn₁H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 ((mem_powersetIn hPHm).mp hHn₁).1 hPHH
    ((mem_powersetIn hPHm).mp hHn₁).2
  obtain ⟨C_N, hC_NN, rk_N, hrk_NN, Hp_N, hHp_NN, Hn_N, hHn_NN, hGood_N⟩ :
      ∃ C_N ∈ N, ∃ rk_N ∈ N, ∃ Hp_N ∈ N, ∃ Hn_N ∈ N,
        GoodCodeDec s c δ emb (0 + n) q p_N C_N rk_N Hp_N Hn_N := by
    have hstep : ∀ (φ : ZFFormula) (l : List ZFSet.{u}), (∀ x ∈ l, x ∈ N) →
        (∃ x ∈ heredCardLtIn M θ, Realize { z | z ∈ heredCardLtIn M θ } φ
          (envCons x (envOfList l))) →
        ∃ x ∈ N, Realize { z | z ∈ heredCardLtIn M θ } φ (envCons x (envOfList l)) :=
      fun φ l hl hex ↦ elemSubmodel_witness hEl (envOfList_mem_N h0N hl) hex
    have hcons : ∀ (a : ZFSet.{u}) (l : List ZFSet.{u}),
        envOfList (a :: l) = envCons a (envOfList l) := fun a l ↦
      funext fun i ↦ by cases i <;> rfl
    obtain ⟨C_N, hC_NN, h1⟩ := hstep (.ex (.ex (.ex φ4))) (p_N :: lE)
      (fun x hx ↦ (List.mem_cons.mp hx).elim (· ▸ hp_NG.2) (hlE x))
      ⟨C₁, hC₁H, by
        simp only [realize_ex, hcons]
        exact ⟨rk₁, hrk₁H, Hp₁, hHp₁H, Hn₁, hHn₁H,
          (hφ4_iff (hEl.1 hp_NG.2) hC₁H hrk₁H hHp₁H hHn₁H).mpr hG₁⟩⟩
    obtain ⟨rk_N, hrk_NN, h2⟩ := hstep (.ex (.ex φ4)) (C_N :: p_N :: lE)
      (fun x hx ↦ (List.mem_cons.mp hx).elim (· ▸ hC_NN)
        fun hx ↦ (List.mem_cons.mp hx).elim (· ▸ hp_NG.2) (hlE x))
      (by simp only [realize_ex, hcons] at h1 ⊢; exact h1)
    obtain ⟨Hp_N, hHp_NN, h3⟩ := hstep (.ex φ4) (rk_N :: C_N :: p_N :: lE)
      (fun x hx ↦ (List.mem_cons.mp hx).elim (· ▸ hrk_NN)
        fun hx ↦ (List.mem_cons.mp hx).elim (· ▸ hC_NN)
          fun hx ↦ (List.mem_cons.mp hx).elim (· ▸ hp_NG.2) (hlE x))
      (by simp only [realize_ex, hcons] at h2 ⊢; exact h2)
    obtain ⟨Hn_N, hHn_NN, h4⟩ := hstep φ4 (Hp_N :: rk_N :: C_N :: p_N :: lE)
      (fun x hx ↦ (List.mem_cons.mp hx).elim (· ▸ hHp_NN)
        fun hx ↦ (List.mem_cons.mp hx).elim (· ▸ hrk_NN)
          fun hx ↦ (List.mem_cons.mp hx).elim (· ▸ hC_NN)
            fun hx ↦ (List.mem_cons.mp hx).elim (· ▸ hp_NG.2) (hlE x))
      (by simp only [realize_ex, hcons] at h3 ⊢; exact h3)
    simp only [hcons] at h4
    exact ⟨C_N, hC_NN, rk_N, hrk_NN, Hp_N, hHp_NN, Hn_N, hHn_NN,
      (hφ4_iff (hEl.1 hp_NG.2) (hEl.1 hC_NN) (hEl.1 hrk_NN) (hEl.1 hHp_NN) (hEl.1 hHn_NN)).mp h4⟩
  exact ⟨p_N, hp_NG.2, hp_NG.1, C_N, hC_NN, rk_N, hrk_NN, Hp_N, hHp_NN, Hn_N, hHn_NN, hGood_N⟩

set_option linter.longDeclaration false in
/-- Unconditional `ReadMatches`: from `TowerRO S`, `N`-genericity of `G_x`,
`MatchesBase`, and `ExtendsElem`, every condition `q ∈ (S.iters n).poset.P ∩ N`
is read by a Cantor-code name `C_name ∈ N` evaluated in `W₀ = M[G₀]` so that
`q ∈ G_x ↔ x ∈ A`. -/
theorem readMatches_of_tower
    {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (h1_0N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {n : ℕ} (hn : 0 < n)
    (hEmb0N : (S.emb 0 n).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {x : ZFSet.{u}} (hx : x ∈ tuples s.middle.carrier c.X (zfNat (0 + n)))
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters (0 + n)).poset gm.middleSubmodel G_x)
    (hBase : MatchesBase S (0 + n) gm.middleSubmodel x G_x)
    (hExt : ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      (p ∈ G₀ ↔ ∃ r ∈ G_x, (S.iters (0 + n)).poset.Le r (apply (S.emb 0 n).fn p)))
    {q : ZFSet.{u}} (hqP : q ∈ (S.iters (0 + n)).poset.P) (hqN : q ∈ gm.middleSubmodel) :
    ∃ C_name ∈ gm.middleSubmodel, IsName (S.iters 0).poset.P C_name ∧
      ∃ A ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        HasEval (s.middle.extend (S.iters 0).poset hG₀).carrier
          (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
          (zfNat (0 + n)) (val G₀ C_name) A ∧
        (q ∈ G_x ↔ x ∈ A) := by
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let emb := S.emb 0 n
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hP₀N := mp.iterP_mem 0
  have hL₀N := mp.iterLe_mem 0
  have hPₙN := mp.iterP_mem (0 + n)
  have hLₙN := mp.iterLe_mem (0 + n)
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hcbN : codeBase (zfNat (0 + n)) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN (0 + n)
  obtain ⟨p₀, hp₀N, hp₀G, C_nice, hCN, rk_nice, hrkN, Hpos, hHpN, Hneg, hHnN, hGood⟩ :=
    exists_goodCodeDec_in_N mp R h1_0N h0N hn hEmb0N hG₀ hqP hqN
  have hCnm : C_nice ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCN)).1
  have hrknm : rk_nice ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hrkN)).1
  have hHpm : Hpos ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHpN)).1
  have hHnm : Hneg ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHnN)).1
  have hp₀m : p₀ ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hp₀N)).1
  let C_name := nameOfNice P₀.one (codeBase (zfNat (0 + n))) P₀.P C_nice
  have hCname_N : C_name ∈ N := nameOfNice_mem_N hθM hθReg hωθ hEl h1_0N hcbN hP₀N hCN
  have hCname_is : IsName P₀.P C_name := isName_nameOfNice P₀.one_mem_P
  have hC_val : val G₀ C_name = evalNicePair G₀ (codeBase (zfNat (0 + n))) C_nice :=
    val_nameOfNice hG₀ hGood.1.2.1
  have hC_sub : val G₀ C_name ⊆ codeBase (zfNat (0 + n)) := hC_val ▸ ZFSet.sep_subset
  obtain ⟨A, hAm, hEv⟩ := hasEval_of_isCodeRankNice hG₀ hp₀G hCnm hrknm hGood.1
  obtain ⟨E, _, α₀, _, rk, _, hce, hdom0, hEA⟩ := hasEval_countable_rank hEv
  have hfin_iff : ∀ {p u}, u ∈ codeBase (zfNat (0 + n)) → p ∈ P₀.P →
      (ForcesInNice P₀ (niceOfCodeName P₀ (0 + n) C_name) p u ↔ ForcesInNice P₀ C_nice p u) :=
    fun {p u} hu hp ↦ by
      have hCM : C_name ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCname_N)).1
      have h1m : P₀.one ∈ M := TransitiveModel.trans P₀.P_mem P₀.one_mem_P
      have hum : u ∈ M :=
        TransitiveModel.trans
          (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))) hu
      exact (forcesInNice_niceOfCodeName_iff P₀ hCM hCname_is hu hp).trans
        ((forcesMem_iff_forall_generic s.middle P₀ hp (check_mem h1m hum) hCM
          (isName_check P₀.one_mem_P u) hCname_is).trans
          ((forall_congr' fun G₀' ↦ imp_congr_right fun hG₀' ↦ imp_congr_right fun _ ↦ by
            rw [val_check hG₀'.one_mem u]).trans
            (forcesInNice_niceOfCodeName_nameOfNice_iff P₀ hCnm hGood.1.2.1 hu hp)))
  have hDec : CodeDecRel s c δ emb (0 + n) (niceOfCodeName P₀ (0 + n) C_name) p₀ Hpos Hneg :=
    ⟨hGood.2.1.pos_sub, hGood.2.1.neg_sub, hGood.2.1.disj, hGood.2.1.pos_down, hGood.2.1.neg_down,
      fun t ht i hi j hj k hk p hp hF ↦ hGood.2.1.leaf t ht i hi j hj k hk p hp
        ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
            ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩,
            i, hi, j, hj, k, hk, rfl⟩))⟩) hp).mp hF),
      fun t ht p hp hF ↦ hGood.2.1.compl t ht p hp
        ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_pair.mpr (Or.inl rfl)))⟩) hp).mp hF),
      fun t ht p hp hF ↦ hGood.2.1.union t ht p hp
        ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))⟩) hp).mp hF),
      hGood.2.1.dense_root,
      fun t ht r hr hor k hk p hp hpp₀ hrp hF ↦ hGood.2.1.dense_union_child t ht r hr hor k hk p hp
        hpp₀ hrp ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))⟩) hp).mp hF)⟩
  have hnice_N : niceOfCodeName P₀ (0 + n) C_name ∈ N :=
    niceOfCodeName_mem_N hθM hθReg hωθ hEl hP₀N hL₀N h1_0N hcbN hCname_N
  have hle0 := CapturePatterns.le_def P₀
  have hleN := CapturePatterns.le_def Pₙ
  have hmem_cb_N : ∀ u ∈ val G₀ C_name, u ∈ N := fun u hu ↦
    elemSubmodel_countable_subset hθM hθReg hωθ hEl hcbN
      (codeBase_countable (zfNat_mem_omega (0 + n))) (hC_sub hu)
  have hfs_m : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem omega_mem
  have ht_sub_N : finSeqs ZFSet.omega.{u} ⊆ N := by
    have hfsH := finSeqs_mem_heredCardLtIn hθM hθReg hωθ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ)
    have hfc : HThetaFormula M θ (fun ρ ↦ ∃ m ∈ ρ 2, ZFSet.IsFunc m (ρ 2) (ρ 0)) := by htheta_auto
    obtain ⟨φ, hφ⟩ := hfc
    let ψ : ZFFormula := .all (.iff (.mem 0 1) φ)
    have huniq : ∀ F ∈ heredCardLtIn M θ,
        Realize { z | z ∈ heredCardLtIn M θ } ψ (envCons F (fun _ ↦ ZFSet.omega.{u})) ↔
          F = finSeqs ZFSet.omega.{u} := fun F hFH ↦ by
      simp only [ψ, realize_all, realize_iff, realize_mem, envCons_zero, envCons_succ]
      have hiff : ∀ z ∈ heredCardLtIn M θ,
          Realize { w | w ∈ heredCardLtIn M θ } φ
            (envCons z (envCons F (fun _ ↦ ZFSet.omega.{u}))) ↔ z ∈ finSeqs ZFSet.omega.{u} :=
        fun z hz ↦ (hφ _ (fun i ↦ by rcases i with _ | _ | _ <;>
          first | exact hz | exact hFH | exact omega_mem_heredCardLtIn hθM hθReg.1 hωθ)).trans
          mem_finSeqs.symm
      exact ⟨fun h ↦ ZFSet.ext fun z ↦
        ⟨fun hz ↦ (hiff z (hH _ hFH hz)).mp ((h z (hH _ hFH hz)).mp hz),
         fun hz ↦ (h z (hH _ hfsH hz)).mpr ((hiff z (hH _ hfsH hz)).mpr hz)⟩,
        fun he z hz ↦ he ▸ (hiff z hz).symm⟩
    obtain ⟨F, hFN, hFR⟩ := elemSubmodel_witness hEl (φ := ψ) (fun _ ↦ hωN)
      ⟨finSeqs ZFSet.omega.{u}, hfsH, (huniq _ hfsH).mpr rfl⟩
    exact elemSubmodel_countable_subset hθM hθReg hωθ hEl
      ((huniq F (hEl.1 hFN)).mp hFR ▸ hFN) isCountableIn_finSeqs_omega
  have _ := P₀.P_mem; have _ := P₀.le_mem; have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
  have _ := emb.fn_mem; have _ : ZFSet.omega.{u} ∈ M := omega_mem
  have _ : niceOfCodeName P₀ (0 + n) C_name ∈ M :=
    ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hnice_N)).1
  have hsep_of_ht : ∀ (A : ZFSet.{u}), A ∈ N → ∀ (l : List ZFSet.{u}), (∀ x ∈ l, x ∈ N) →
      ∀ (P : ZFSet.{u} → Prop) (φ : ZFFormula),
      (∀ r ∈ A, P r ↔ Realize { z | z ∈ heredCardLtIn M θ } φ (envCons r (envOfList l))) →
      ZFSet.sep P A ∈ N := fun A hAN l hl P φ hiff ↦ by
    have hPm : ZFSet.sep P A ∈ M := by
      have heq : ZFSet.sep P A = ZFSet.sep (fun r ↦ Realize { z | z ∈ heredCardLtIn M θ } φ
          (envCons r (envOfList l))) A := ZFSet.ext fun r ↦ by
        simp only [ZFSet.mem_sep, and_congr_right_iff]; exact hiff r
      rw [heq]
      exact sep_mem_of_definable (definable1_realize_set (heredCardLtIn_mem hθM) φ
        fun k ↦ ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 (envOfList_mem_N h0N hl k))).1)
        ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
    exact elemSubmodel_sep_mem hEl hH (φ := φ) (envOfList_mem_N h0N hl) hAN
      (subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hPm (hEl.1 hAN) ZFSet.sep_subset)
      ZFSet.sep_subset fun r hr ↦ by
        rw [ZFSet.mem_sep]; exact ⟨fun ⟨_, h⟩ ↦ (hiff r hr).mp h, fun h ↦ ⟨hr, (hiff r hr).mpr h⟩⟩
  have hcm_ht : ∀ {a b c d : (ℕ → ZFSet.{u}) → ZFSet.{u}},
      HThetaTerm M θ a → HThetaTerm M θ b → HThetaTerm M θ c → HThetaTerm M θ d →
      HThetaFormula M θ fun ρ ↦ ∃ z ∈ c ρ, ZFSet.pair z (a ρ) ∈ d ρ ∧ ZFSet.pair z (b ρ) ∈ d ρ :=
    fun ha hb hc hd ↦ htheta_bex_t hθM hθReg hc
      ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0) ha.shift hd.shift).and
        (htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0) hb.shift hd.shift))
  have hsep_D₀ : ∀ u ∈ N, ZFSet.sep (fun q' ↦ P₀.Le q' p₀ ∧
      (ForcesInNice P₀ (niceOfCodeName P₀ (0 + n) C_name) q' u ∨
       ∀ q'' ∈ P₀.P, P₀.Le q'' q' →
         ¬ ForcesInNice P₀ (niceOfCodeName P₀ (0 + n) C_name) q'' u) ∨
      ¬ P₀.Compat q' p₀) P₀.P ∈ N := fun u huN ↦ by
    let R := niceOfCodeName P₀ (0 + n) C_name
    obtain ⟨φ, hφ⟩ : HThetaFormula M θ (fun ρ ↦
        (ZFSet.pair (ρ 0) (ρ 3) ∈ ρ 2 ∧
          ((ρ 0 ∈ ρ 1 ∧ ∀ q'' ∈ ρ 1, ZFSet.pair q'' (ρ 0) ∈ ρ 2 →
              ∃ q''' ∈ ρ 1, ZFSet.pair q''' q'' ∈ ρ 2 ∧
                ∃ w ∈ ρ 1, ZFSet.pair q''' w ∈ ρ 2 ∧ ZFSet.pair (ρ 5) w ∈ ρ 4) ∨
           ∀ q'' ∈ ρ 1, ZFSet.pair q'' (ρ 0) ∈ ρ 2 →
             ¬ (q'' ∈ ρ 1 ∧ ∀ q''' ∈ ρ 1, ZFSet.pair q''' q'' ∈ ρ 2 →
                 ∃ q4 ∈ ρ 1, ZFSet.pair q4 q''' ∈ ρ 2 ∧
                   ∃ w ∈ ρ 1, ZFSet.pair q4 w ∈ ρ 2 ∧ ZFSet.pair (ρ 5) w ∈ ρ 4))) ∨
        ¬ (∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2 ∧ ZFSet.pair z (ρ 3) ∈ ρ 2)) :=
      ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
          (HThetaTerm.var 2)).and
        ((htheta_forcesInNice_at hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 2)
            (HThetaTerm.var 4) (HThetaTerm.var 0) (HThetaTerm.var 5)).or
          (htheta_ball_t hθM hθReg (HThetaTerm.var 1)
            ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)
                (HThetaTerm.var 3)).imp
              (htheta_forcesInNice_at hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 3)
                (HThetaTerm.var 5) (HThetaTerm.var 0) (HThetaTerm.var 6)).not)))).or
        (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not
    let l : List ZFSet.{u} := [P₀.P, P₀.le, p₀, R, u]
    have hl : ∀ x ∈ l, x ∈ N := fun x hx ↦ by
      simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl <;>
        first | exact hP₀N | exact hL₀N | exact hp₀N | exact hnice_N | exact huN
    refine hsep_of_ht P₀.P hP₀N l hl _ φ fun r hr ↦ ?_
    have hR := hφ (envCons r (envOfList l)) fun i ↦ by
      cases i <;> [exact hH _ (hEl.1 hP₀N) hr; exact hEl.1 (envOfList_mem_N h0N hl _)]
    exact (by simp [ForcesInNice, ForcingPoset.Compat, ForcingPoset.Le, l, R,
      envCons_zero, envCons_succ] : _ ↔ _).trans hR.symm
  have hsep_hit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ N,
      ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r ep ∨ ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) Pₙ.P ∈
        N := fun t ht ep hepN ↦ by
    obtain ⟨φ, hφ⟩ : HThetaFormula M θ (fun ρ ↦
        ¬ (∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2 ∧ ZFSet.pair z (ρ 3) ∈ ρ 2) ∨
        ZFSet.pair (ρ 4) (ρ 0) ∈ ρ 5 ∨ ZFSet.pair (ρ 4) (ρ 0) ∈ ρ 6) :=
      (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
        ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 0)
            (HThetaTerm.var 5)).or
          (htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 0)
            (HThetaTerm.var 6)))
    let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, ep, t, Hpos, Hneg]
    have hl : ∀ x ∈ l, x ∈ N := fun x hx ↦ by
      simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;>
        first | exact hPₙN | exact hLₙN | exact hepN | exact ht_sub_N ht | exact hHpN | exact hHnN
    refine hsep_of_ht Pₙ.P hPₙN l hl _ φ fun r hr ↦ ?_
    have hR := hφ (envCons r (envOfList l)) fun i ↦ by
      cases i <;> [exact hH _ (hEl.1 hPₙN) hr; exact hEl.1 (envOfList_mem_N h0N hl _)]
    exact (by simp [ForcingPoset.Compat, ForcingPoset.Le, l,
      envCons_zero, envCons_succ] : _ ↔ _).trans hR.symm
  have hsep_wit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ N,
      ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
        ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t k) q' ∈ Hpos) Pₙ.P ∈ N :=
    fun t ht w₀ hw₀N ↦ by
      obtain ⟨φ, hφ⟩ : HThetaFormula M θ (fun ρ ↦
          ¬ (∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2 ∧ ZFSet.pair z (ρ 3) ∈ ρ 2) ∨
          ∃ k ∈ ρ 4, ZFSet.pair (snocSeq (ρ 5) k) (ρ 0) ∈ ρ 6) :=
        (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
          (htheta_bex_t hθM hθReg (HThetaTerm.var 4)
            (htheta_pair_mem_at hθM hθReg hωθ
              (hthetaTerm_snocSeq hθM hθReg hωθ (HThetaTerm.var 6) (HThetaTerm.var 0))
              (HThetaTerm.var 1) (HThetaTerm.var 7)))
      let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, w₀, ZFSet.omega.{u}, t, Hpos]
      have hl : ∀ x ∈ l, x ∈ N := fun x hx ↦ by
        simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;>
          first | exact hPₙN | exact hLₙN | exact hw₀N | exact hωN | exact ht_sub_N ht | exact hHpN
      refine hsep_of_ht Pₙ.P hPₙN l hl _ φ fun r hr ↦ ?_
      have hR := hφ (envCons r (envOfList l)) fun i ↦ by
        cases i <;> [exact hH _ (hEl.1 hPₙN) hr; exact hEl.1 (envOfList_mem_N h0N hl _)]
      exact (by simp [ForcingPoset.Compat, ForcingPoset.Le, l,
        envCons_zero, envCons_succ] : _ ↔ _).trans hR.symm
  have hsep_q : ZFSet.sep (fun p ↦ ¬ P₀.Compat p p₀ ∨
      (P₀.Le p p₀ ∧ ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p) →
        (Pₙ.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
        (¬ Pₙ.Compat r q → ZFSet.pair ∅ r ∉ Hpos))) P₀.P ∈ N := by
    obtain ⟨φ, hφ⟩ : HThetaFormula M θ (fun ρ ↦
        ¬ (∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2 ∧ ZFSet.pair z (ρ 3) ∈ ρ 2) ∨
        (ZFSet.pair (ρ 0) (ρ 3) ∈ ρ 2 ∧ ∀ r ∈ ρ 4, ZFSet.pair r (apply (ρ 6) (ρ 0)) ∈ ρ 5 →
          (ZFSet.pair r (ρ 7) ∈ ρ 5 → ZFSet.pair (ρ 8) r ∉ ρ 9) ∧
          (¬ (∃ z ∈ ρ 4, ZFSet.pair z r ∈ ρ 5 ∧ ZFSet.pair z (ρ 7) ∈ ρ 5) →
            ZFSet.pair (ρ 8) r ∉ ρ 10))) :=
      (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
        ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
            (HThetaTerm.var 2)).and
          (htheta_ball_t hθM hθReg (HThetaTerm.var 4)
            ((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0)
              (HThetaTerm.apply hθM hθReg.1 (HThetaTerm.var 7) (HThetaTerm.var 1))
              (HThetaTerm.var 6)).imp
              (((htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 8)
                  (HThetaTerm.var 6)).imp
                (htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 9) (HThetaTerm.var 0)
                  (HThetaTerm.var 10)).not).and
               ((hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 8) (HThetaTerm.var 5)
                  (HThetaTerm.var 6)).not.imp
                (htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 9) (HThetaTerm.var 0)
                  (HThetaTerm.var 11)).not)))))
    let l : List ZFSet.{u} := [P₀.P, P₀.le, p₀, Pₙ.P, Pₙ.le, emb.fn, q, ∅, Hneg, Hpos]
    have hl : ∀ x ∈ l, x ∈ N := fun x hx ↦ by
      simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
        first | exact hP₀N | exact hL₀N | exact hp₀N | exact hPₙN | exact hLₙN
              | exact hEmb0N | exact hqN | exact h0N | exact hHnN | exact hHpN
    refine hsep_of_ht P₀.P hP₀N l hl _ φ fun p hp ↦ ?_
    have hR := hφ (envCons p (envOfList l)) fun i ↦ by
      cases i <;> [exact hH _ (hEl.1 hP₀N) hp; exact hEl.1 (envOfList_mem_N h0N hl _)]
    exact (by simp [ForcingPoset.Compat, ForcingPoset.Le, l,
      envCons_zero, envCons_succ] : _ ↔ _).trans hR.symm
  have hsep_decq : ZFSet.sep (fun r ↦ Pₙ.Le r q ∨ ¬ Pₙ.Compat r q) Pₙ.P ∈ N := by
    obtain ⟨φ, hφ⟩ : HThetaFormula M θ (fun ρ ↦
        ZFSet.pair (ρ 0) (ρ 3) ∈ ρ 2 ∨
        ¬ (∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2 ∧ ZFSet.pair z (ρ 3) ∈ ρ 2)) :=
      (htheta_pair_mem_at hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
          (HThetaTerm.var 2)).or
        (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not
    let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, q]
    have hl : ∀ x ∈ l, x ∈ N := fun x hx ↦ by
      simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl <;> first | exact hPₙN | exact hLₙN | exact hqN
    refine hsep_of_ht Pₙ.P hPₙN l hl _ φ fun r hr ↦ ?_
    have hR := hφ (envCons r (envOfList l)) fun i ↦ by
      cases i <;> [exact hH _ (hEl.1 hPₙN) hr; exact hEl.1 (envOfList_mem_N h0N hl _)]
    exact (by simp [ForcingPoset.Compat, ForcingPoset.Le, l,
      envCons_zero, envCons_succ] : _ ↔ _).trans hR.symm
  have hiff := readMatches_any_code mp h1_0N h0N hG₀ hx hGx hBase hExt hCname_N hCname_is
    hp₀G hqP hqN hDec (hC_val ▸ hce) hdom0 hEA hC_sub hmem_cb_N hsep_D₀ hsep_hit hsep_wit
    hsep_q hsep_decq hemb_appN
    (fun r hr hrp hrq ↦ (hGood.2.2 r hr hrp).1 hrq)
    (fun r hr hrp hnc ↦ (hGood.2.2 r hr hrp).2 hnc)
  exact ⟨C_name, hCname_N, hCname_is, A, hAm, hC_val ▸ hEv, hiff⟩

end TopologyByExample.Forcing.CaptureWideModels
