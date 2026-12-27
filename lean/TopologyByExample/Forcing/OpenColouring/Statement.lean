/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Cardinals.Powerset
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Sentences.BlocksReals

/-!
# The open colouring axiom inside a model

Todorčević's open colouring axiom in a transitive model, its restriction to sets of size at most
`ℵ₁`, and both as closed sentences.

This file was written by Gemini (Google's AI model), Claude (Anthropic's AI model) and Antigravity
(Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The open subset of `ω^ω × ω^ω` coded by a set `B ⊆ (ω^{<ω}) × (ω^{<ω})` of pairs of finite
sequences: `(x, y) ∈ openOf B` iff some `(s, t) ∈ B` has `s ⊆ x` and `t ⊆ y`. -/
def OCAOpenPair (B x y : ZFSet.{u}) : Prop :=
  ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
    ZFSet.pair s t ∈ B ∧ s ⊆ x ∧ t ⊆ y

/-- Symmetry of a basis `B ⊆ (ω^{<ω}) × (ω^{<ω})` for an open graph on `ω^ω`. -/
def OCABasisSymm (B : ZFSet.{u}) : Prop :=
  ∀ s t, ZFSet.pair s t ∈ B → ZFSet.pair t s ∈ B

/-- `X` is `σ`-`K₁`-homogeneous for `B` inside `M`: there is a function `C : ω → 𝒫^M(X)` in `M`
covering `X` such that no `C(n)` contains a distinct pair in `OCAOpenPair B`. -/
def OCASigmaK1HomIn (M : Set ZFSet.{u}) [TransitiveModel M] (X B : ZFSet.{u}) : Prop :=
  ∃ C ∈ M, ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M X) C ∧
    (∀ x ∈ X, ∃ n ∈ ZFSet.omega.{u}, x ∈ apply C n) ∧
    ∀ n ∈ ZFSet.omega.{u}, ∀ x ∈ apply C n, ∀ y ∈ apply C n, x ≠ y → ¬ OCAOpenPair B x y

/-- For every subspace `X ⊆ ω^ω` in `M` of size `≤ ℵ₁^M` and every symmetric basis `B ⊆ (ω^{<ω}) ×
(ω^{<ω})` in `M`, either `X` has an uncountable `K₀`-homogeneous subset `H ∈ M` or `X` is
`σ`-`K₁`-homogeneous in `M`. -/
def OCAAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ X ∈ M, X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u} →
    HasInjectionIn M X (aleph1In M) →
    ∀ B ∈ M, B ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}) →
      OCABasisSymm B →
      (∃ H ∈ M, H ⊆ X ∧ ¬ IsCountableIn M H ∧
        ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair B x y) ∨
      OCASigmaK1HomIn M X B

theorem oca_snd_mem_of_pair_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ M) : b ∈ M :=
  TransitiveModel.trans (TransitiveModel.trans h (ZFSet.mem_pair.mpr (Or.inr rfl)))
    (ZFSet.mem_pair.mpr (Or.inr rfl))

theorem oca_fst_mem_of_pair_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ M) : a ∈ M :=
  TransitiveModel.trans (TransitiveModel.trans h (ZFSet.mem_pair.mpr (Or.inl rfl)))
    (ZFSet.mem_singleton.mpr rfl)

theorem oca_funsIn_omega_eq_omegaFunsIn :
    TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u} = omegaFunsIn M := by
  ext f
  rw [TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem,
    mem_omegaFunsIn]

theorem oca_openPair_symm {B x y : ZFSet.{u}} (hSymm : OCABasisSymm B)
    (h : OCAOpenPair B x y) : OCAOpenPair B y x := by
  obtain ⟨s, hs, t, ht, hst, hsx, hty⟩ := h
  exact ⟨t, ht, s, hs, hSymm s t hst, hty, hsx⟩

theorem oca_sigmaK1HomIn_subset {X Y B : ZFSet.{u}} (hXM : X ∈ M) (hYM : Y ∈ M)
    (hSub : Y ⊆ X) (hSig : OCASigmaK1HomIn M X B) : OCASigmaK1HomIn M Y B := by
  obtain ⟨C, hCM, hCFunc, hCov, hHom⟩ := hSig
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPY : TransitiveModel.powersetIn M Y ∈ M := TransitiveModel.powersetIn_mem hYM
  let C' := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ D ∈ TransitiveModel.powersetIn M Y,
      pr = ZFSet.pair n D ∧
      (∀ x ∈ D, x ∈ Y ∧ ∃ A ∈ ran C, ZFSet.pair n A ∈ C ∧ x ∈ A) ∧
      (∀ x ∈ Y, (∃ A ∈ ran C, ZFSet.pair n A ∈ C ∧ x ∈ A) → x ∈ D))
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M Y))
  have hC'M : C' ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair n D ∧
          (∀ x ∈ D, x ∈ ρ 3 ∧ ∃ A ∈ ran (ρ 4), ZFSet.pair n A ∈ ρ 4 ∧ x ∈ A) ∧
          (∀ x ∈ ρ 3, (∃ A ∈ ran (ρ 4), ZFSet.pair n A ∈ ρ 4 ∧ x ∈ A) → x ∈ D)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
          (PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 3 0 8).and (PureDelta0.mem 1 0))))).and
         (PureDelta0.ball 5 ((PureDelta0.bex_ran 7
          ((PureDelta0.pair_mem 3 0 8).and (PureDelta0.mem 1 0))).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, TransitiveModel.powersetIn M Y, Y, C] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW hPY)
  have hAppIff : ∀ n x, (∃ A ∈ ran C, ZFSet.pair n A ∈ C ∧ x ∈ A) ↔ x ∈ apply C n := by
    intro n x; simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
    exact ⟨fun ⟨A, hA, hnA, hxA⟩ => ⟨A, ⟨hA, hnA⟩, hxA⟩,
      fun ⟨A, ⟨hA, hnA⟩, hxA⟩ => ⟨A, hA, hnA, hxA⟩⟩
  have hC'Func : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M Y) C' := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨A, hnA, _⟩ := hCFunc.2 n hn
    have hAM : A ∈ M := ((TransitiveModel.mem_powersetIn hXM).mp
      (ZFSet.pair_mem_prod.mp (hCFunc.1 hnA)).2).1
    have hAEq : apply C n = A := apply_eq_of_mem (isFunction_of_isFunc hCFunc) hnA
    let D := Y ∩ A
    have hDM : D ∈ M := TransitiveModel.inter_mem hYM hAM
    have hDPY : D ∈ TransitiveModel.powersetIn M Y :=
      (TransitiveModel.mem_powersetIn hYM).mpr ⟨hDM, fun _ hx => (ZFSet.mem_inter.mp hx).1⟩
    refine ⟨D, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hDPY⟩, n, hn, D, hDPY, rfl,
      fun x hx => let ⟨hxY, hxA⟩ := ZFSet.mem_inter.mp hx
        ⟨hxY, (hAppIff n x).mpr (hAEq ▸ hxA)⟩,
      fun x hxY hxApp => ZFSet.mem_inter.mpr ⟨hxY, hAEq ▸ (hAppIff n x).mp hxApp⟩⟩,
      fun D' hD' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    ext x; rw [ZFSet.mem_inter]
    exact ⟨fun hx => let ⟨hxY, hxApp⟩ := h1 x hx; ⟨hxY, hAEq ▸ (hAppIff n x).mp hxApp⟩,
      fun ⟨hxY, hxA⟩ => h2 x hxY ((hAppIff n x).mpr (hAEq ▸ hxA))⟩
  have hApplyC' : ∀ n ∈ ZFSet.omega.{u}, apply C' n = Y ∩ apply C n := by
    intro n hn
    have hPr := pair_apply_mem (isFunction_of_isFunc hC'Func) ((dom_eq_of_isFunc hC'Func).symm ▸ hn)
    obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hPr
    obtain ⟨rfl, hDEq⟩ := ZFSet.pair_inj.mp hEq
    ext x; rw [ZFSet.mem_inter]
    exact ⟨fun hx => let ⟨hxY, hxApp⟩ := h1 x (hDEq.symm ▸ hx); ⟨hxY, (hAppIff n x).mp hxApp⟩,
      fun ⟨hxY, hxApp⟩ => hDEq ▸ h2 x hxY ((hAppIff n x).mpr hxApp)⟩
  refine ⟨C', hC'M, hC'Func, fun y hyY => ?_, fun n hn x hx y hy hxy => ?_⟩
  · obtain ⟨n, hn, hyC⟩ := hCov y (hSub hyY)
    exact ⟨n, hn, (hApplyC' n hn).symm ▸ ZFSet.mem_inter.mpr ⟨hyY, hyC⟩⟩
  · rw [hApplyC' n hn, ZFSet.mem_inter] at hx hy
    exact hHom n hn x hx.2 y hy.2 hxy

/-! ### Closed First-Order Sentence `ocaAleph1Sentence` -/

/-- `v_fs = finSeqs ω` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.ocaIsFinSeqsOmegaF (w fs : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (fs + 1)).iff (bex (w + 1) (isFunc 0 (w + 2) 1)))

theorem realize_ocaIsFinSeqsOmegaF {w fs : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega.{u}) (hfs : ρ fs ∈ M) :
    Realize M (ocaIsFinSeqsOmegaF w fs) ρ ↔ ρ fs = finSeqs ZFSet.omega.{u} := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFSM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  rw [ocaIsFinSeqsOmegaF, realize_all]
  constructor
  · intro hall; ext s; rw [mem_finSeqs]; constructor
    · intro hs
      have hsM := hT hfs hs
      have h := hall s hsM
      rw [realize_iff, realize_mem, realize_bex_of_transitive hT (by simpa [hw] using hW)] at h
      obtain ⟨n, hnW, hF⟩ := h.mp hs
      have hnM := hT (by simpa [hw] using hW) hnW
      rw [realize_isFunc hT hnM (by simpa [hw] using hW) hsM] at hF
      exact ⟨n, by simpa [hw] using hnW, by simpa [hw] using hF⟩
    · rintro ⟨n, hnW, hF⟩
      have hsM := hT hFSM (mem_finSeqs.mpr ⟨n, hnW, hF⟩)
      have hnM := hT hW hnW
      have h := hall s hsM
      rw [realize_iff, realize_mem, realize_bex_of_transitive hT (by simpa [hw] using hW)] at h
      refine h.mpr ⟨n, by simpa [hw] using hnW, ?_⟩
      rw [realize_isFunc hT hnM (by simpa [hw] using hW) hsM]
      simpa [hw] using hF
  · intro heq s hsM
    rw [realize_iff, realize_mem, realize_bex_of_transitive hT (by simpa [hw] using hW)]
    simp only [envCons_zero, envCons_succ, heq, hw, mem_finSeqs]
    exact exists_congr fun n => and_congr_right fun hnW => by
      have hnM := hT hW hnW
      rw [realize_isFunc hT hnM (by simpa [hw] using hW) hsM]
      simp only [envCons_zero, envCons_succ, hw]

/-- `OCAOpenPair v_B v_x v_y` (assuming `ρ fs = finSeqs ω`). -/
def ZFFormula.ocaOpenPairF (fs B x y : ℕ) : ZFFormula :=
  bex fs (bex (fs + 1)
    (.and (pairMemF 1 0 (B + 2))
      (.and (subset 1 (x + 2)) (subset 0 (y + 2)))))

theorem realize_ocaOpenPairF {fs B x y : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfs : ρ fs = finSeqs ZFSet.omega.{u}) (hBM : ρ B ∈ M) :
    Realize M (ocaOpenPairF fs B x y) ρ ↔ OCAOpenPair (ρ B) (ρ x) (ρ y) := by
  have hT := TransitiveModel.trans (M := M)
  have hFSM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hfsM : ρ fs ∈ M := hfs ▸ hFSM
  rw [ocaOpenPairF, realize_bex_of_transitive hT hfsM]
  simp only [OCAOpenPair, hfs]
  refine exists_congr fun s => and_congr_right fun hs => ?_
  have hsM := hT hFSM hs
  rw [realize_bex_of_transitive hT (by simpa [hfs] using hFSM)]
  simp only [envCons_succ, hfs]
  refine exists_congr fun t => and_congr_right fun ht => ?_
  have htM := hT hFSM ht
  rw [realize_and, realize_pairMemF (by simpa using hBM), realize_and,
    realize_subset hT (by simpa using hsM), realize_subset hT (by simpa using htM)]
  simp only [envCons_zero, envCons_succ]

/-- `OCASigmaK1HomIn M v_X v_B` (assuming `ρ w = ω`, `ρ fs = finSeqs ω`). -/
def ZFFormula.ocaSigmaK1HomF (w fs X B : ℕ) : ZFFormula :=
  -- `0 = C`; we avoid binding `𝒫(X)` by stating `C : ω → 𝒫(X)` directly.
  .ex (.and (ball 0 (bex (w + 2) (.ex (.and (isPair 1 0 2) (subset 0 (X + 4))))))
    (.and (ball (w + 1) (.ex (.and (pairMemF 1 0 2)
        (all ((pairMemF 2 0 3).imp (.eq 0 1))))))
      (.and (ball (X + 1) (bex (w + 2) (.ex (.and (pairMemF 1 0 3) (ZFFormula.mem 2 0)))))
        (ball (w + 1) (all ((pairMemF 1 0 2).imp
          (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
            (.not (ocaOpenPairF (fs + 5) (B + 5) 1 0)))))))))))

theorem realize_ocaSigmaK1HomF {w fs X B : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega.{u}) (hfs : ρ fs = finSeqs ZFSet.omega.{u})
    (hXM : ρ X ∈ M) (hBM : ρ B ∈ M) :
    Realize M (ocaSigmaK1HomF w fs X B) ρ ↔ OCASigmaK1HomIn M (ρ X) (ρ B) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  rw [ocaSigmaK1HomF, realize_ex]
  unfold OCASigmaK1HomIn
  refine exists_congr fun C => and_congr_right fun hCM => ?_
  rw [realize_and, realize_and, realize_and]
  have hPart1 : Realize M (ball 0 (bex (w + 2) (.ex (.and (isPair 1 0 2) (subset 0 (X + 4))))))
        (envCons C ρ) ↔
      C ⊆ ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M (ρ X)) := by
    rw [realize_ball_of_transitive hT hCM]; constructor
    · intro h pr hpr
      have hprM := hT hCM hpr
      have h1 := h pr hpr
      rw [realize_bex_of_transitive hT (by simpa [hw] using hW)] at h1
      obtain ⟨n, hnW, h2⟩ := h1
      rw [realize_ex] at h2
      obtain ⟨A, hAM, h3⟩ := h2
      rw [realize_and, realize_isPair hT (by simpa using hprM),
        realize_subset hT (by simpa using hAM)] at h3
      simp only [envCons_zero, envCons_succ, hw] at h3 hnW
      rw [h3.1]
      exact ZFSet.pair_mem_prod.mpr ⟨hnW, (TransitiveModel.mem_powersetIn hXM).mpr ⟨hAM, h3.2⟩⟩
    · intro hSub pr hpr
      have hprM := hT hCM hpr
      obtain ⟨n, hnW, A, hAP, rfl⟩ := ZFSet.mem_prod.mp (hSub hpr)
      obtain ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn hXM).mp hAP
      rw [realize_bex_of_transitive hT (by simpa [hw] using hW)]
      refine ⟨n, by simpa [hw] using hnW, ?_⟩
      rw [realize_ex]
      refine ⟨A, hAM, ?_⟩
      rw [realize_and, realize_isPair hT (by simpa using hprM),
        realize_subset hT (by simpa using hAM)]
      exact ⟨rfl, hASub⟩
  have hPart2 : Realize M (ball (w + 1) (.ex (.and (pairMemF 1 0 2)
        (all ((pairMemF 2 0 3).imp (.eq 0 1)))))) (envCons C ρ) ↔
      ∀ n ∈ ZFSet.omega.{u}, ∃! A, ZFSet.pair n A ∈ C := by
    rw [realize_ball_of_transitive hT (by simpa [hw] using hW)]
    simp only [envCons_succ, hw]
    refine forall_congr' fun n => imp_congr_right fun hnW => ?_
    rw [realize_ex]; constructor
    · rintro ⟨A, hAM, h1⟩
      rw [realize_and, realize_pairMemF (by simpa using hCM), realize_all] at h1
      simp only [envCons_zero, envCons_succ] at h1
      refine ⟨A, h1.1, fun A' hA' => ?_⟩
      have hA'M : A' ∈ M := oca_snd_mem_of_pair_mem (hT hCM hA')
      have h2 := h1.2 A' hA'M
      rw [realize_imp, realize_pairMemF (by simpa using hCM), realize_eq] at h2
      exact h2 hA'
    · rintro ⟨A, hnA, hUniq⟩
      have hAM : A ∈ M := oca_snd_mem_of_pair_mem (hT hCM hnA)
      refine ⟨A, hAM, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa using hCM), realize_all]
      refine ⟨hnA, fun A' hA'M => ?_⟩
      rw [realize_imp, realize_pairMemF (by simpa using hCM), realize_eq]
      exact fun hA' => hUniq A' hA'
  rw [hPart1, hPart2]
  constructor
  · rintro ⟨hSub, hUniq, hCov, hHom⟩
    have hCFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M (ρ X)) C :=
      ⟨hSub, hUniq⟩
    refine ⟨hCFunc, fun x hxX => ?_, fun n hnW x hx y hy hxy => ?_⟩
    · rw [realize_ball_of_transitive hT (by simpa using hXM)] at hCov
      have h1 := hCov x hxX
      rw [realize_bex_of_transitive hT (by simpa [hw] using hW)] at h1
      obtain ⟨n, hnW, h2⟩ := h1
      rw [realize_ex] at h2
      obtain ⟨A, hAM, h3⟩ := h2
      rw [realize_and, realize_pairMemF (by simpa using hCM), realize_mem] at h3
      simp only [envCons_zero, envCons_succ, hw] at h3 hnW
      exact ⟨n, hnW, (apply_eq_of_mem (isFunction_of_isFunc hCFunc) h3.1).symm ▸ h3.2⟩
    · rw [realize_ball_of_transitive hT (by simpa [hw] using hW)] at hHom
      have h1 := hHom n (by simpa [hw] using hnW)
      rw [realize_all] at h1
      have hPair := pair_apply_mem (isFunction_of_isFunc hCFunc)
        ((dom_eq_of_isFunc hCFunc).symm ▸ hnW)
      have hAM : apply C n ∈ M := oca_snd_mem_of_pair_mem (hT hCM hPair)
      have h2 := h1 (apply C n) hAM
      rw [realize_imp, realize_pairMemF (by simpa using hCM)] at h2
      have h3 := h2 hPair
      rw [realize_ball_of_transitive hT hAM] at h3
      have h4 := h3 x hx
      rw [realize_ball_of_transitive hT (by simpa using hAM)] at h4
      have h5 := h4 y hy
      rw [realize_imp, realize_not, realize_eq, realize_not,
        realize_ocaOpenPairF (by simpa using hfs) (by simpa using hBM)] at h5
      exact h5 hxy
  · rintro ⟨⟨hSub, hUniq⟩, hCov, hHom⟩
    have hCFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M (ρ X)) C :=
      ⟨hSub, hUniq⟩
    refine ⟨hSub, hUniq, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT (by simpa using hXM)]
      intro x hxX
      obtain ⟨n, hnW, hxCn⟩ := hCov x hxX
      have hPair := pair_apply_mem (isFunction_of_isFunc hCFunc)
        ((dom_eq_of_isFunc hCFunc).symm ▸ hnW)
      have hAM : apply C n ∈ M := oca_snd_mem_of_pair_mem (hT hCM hPair)
      rw [realize_bex_of_transitive hT (by simpa [hw] using hW)]
      refine ⟨n, by simpa [hw] using hnW, ?_⟩
      rw [realize_ex]
      refine ⟨apply C n, hAM, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa using hCM), realize_mem]
      exact ⟨hPair, hxCn⟩
    · rw [realize_ball_of_transitive hT (by simpa [hw] using hW)]
      intro n hnW
      rw [realize_all]
      intro A hAM
      rw [realize_imp, realize_pairMemF (by simpa using hCM)]
      intro hnA
      have hAEq : apply C n = A := apply_eq_of_mem (isFunction_of_isFunc hCFunc) hnA
      rw [realize_ball_of_transitive hT hAM]
      intro x hxA
      rw [realize_ball_of_transitive hT (by simpa using hAM)]
      intro y hyA
      rw [realize_imp, realize_not, realize_eq, realize_not,
        realize_ocaOpenPairF (by simpa using hfs) (by simpa using hBM)]
      intro hxy
      exact hHom n (by simpa [hw] using hnW) x (hAEq.symm ▸ hxA) y (hAEq.symm ▸ hyA) hxy

/-- The matrix shared by the two sentences for the open colouring axiom: with `B`, `X` and the set
of finite sequences as the first three values, the formula says that if `B` is a symmetric basis
then `X` has an uncountable `K₀`-homogeneous subset or is `σ`-`K₁`-homogeneous. -/
theorem realize_ocaDichotomy {w : ℕ} {ρ : ℕ → ZFSet.{u}} {X B : ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hXM : X ∈ M) (hBM : B ∈ M) :
    Realize M ((ZFFormula.and (ball 0 (bex 3 (bex 4 (isPair 1 0 2))))
        (ball 2 (ball 3 ((pairMemF 1 0 2).imp (pairMemF 0 1 2))))).imp
      (.or (.ex (.and (subset 0 2)
        (.and (.not (hasInjectionF 0 (w + 4)))
          (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp (ocaOpenPairF 5 3 1 0)))))))
        (ocaSigmaK1HomF (w + 3) 2 1 0)))
      (envCons B (envCons X (envCons (finSeqs ZFSet.omega.{u}) ρ))) ↔
    (B ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}) → OCABasisSymm B →
      (∃ H ∈ M, H ⊆ X ∧ ¬ IsCountableIn M H ∧
        ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair B x y) ∨
      OCASigmaK1HomIn M X B) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  rw [realize_imp, realize_and]
  have hBSubIff : Realize M (ball 0 (bex 3 (bex 4 (isPair 1 0 2))))
        (envCons B (envCons X (envCons (finSeqs ZFSet.omega.{u}) ρ))) ↔
      B ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}) := by
    rw [realize_ball_of_transitive hT hBM]; constructor
    · intro h p hp
      have hpM := hT hBM hp
      have h1 := h p hp
      rw [realize_bex_of_transitive hT (by simpa using hFS)] at h1
      obtain ⟨s, hs, h2⟩ := h1
      rw [realize_bex_of_transitive hT (by simpa using hFS)] at h2
      obtain ⟨t, ht, h3⟩ := h2
      rw [realize_isPair hT (by simpa using hpM)] at h3
      simp only [envCons_zero, envCons_succ] at h3
      exact h3 ▸ ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩
    · intro hSub p hp
      have hpM := hT hBM hp
      obtain ⟨s, hs, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hSub hp)
      rw [realize_bex_of_transitive hT (by simpa using hFS)]
      refine ⟨s, hs, ?_⟩
      rw [realize_bex_of_transitive hT (by simpa using hFS)]
      refine ⟨t, ht, ?_⟩
      rw [realize_isPair hT (by simpa using hpM)]; rfl
  have hBSymmIff : B ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}) →
      (Realize M (ball 2 (ball 3 ((pairMemF 1 0 2).imp (pairMemF 0 1 2))))
        (envCons B (envCons X (envCons (finSeqs ZFSet.omega.{u}) ρ))) ↔ OCABasisSymm B) := by
    intro hBSub
    rw [realize_ball_of_transitive hT (by simpa using hFS)]
    constructor
    · intro h s t hst
      obtain ⟨hs, ht⟩ := ZFSet.pair_mem_prod.mp (hBSub hst)
      have h1 := h s hs
      rw [realize_ball_of_transitive hT (by simpa using hFS)] at h1
      have h2 := h1 t ht
      rw [realize_imp, realize_pairMemF (by simpa using hBM),
        realize_pairMemF (by simpa using hBM)] at h2
      exact h2 hst
    · intro hSymm s hs
      rw [realize_ball_of_transitive hT (by simpa using hFS)]
      intro t ht
      rw [realize_imp, realize_pairMemF (by simpa using hBM),
        realize_pairMemF (by simpa using hBM)]
      exact hSymm s t
  rw [hBSubIff, and_imp]
  refine imp_congr_right fun hBSub => ?_
  rw [hBSymmIff hBSub]
  refine imp_congr_right fun _ => ?_
  rw [realize_or, realize_ocaSigmaK1HomF (w := w + 3) (fs := 2) (X := 1) (B := 0) hw rfl hXM hBM]
  refine or_congr_left ?_
  rw [realize_ex]
  refine exists_congr fun H => and_congr_right fun hHM => ?_
  rw [realize_and, realize_subset hT hHM,
    realize_and, realize_not, realize_hasInjectionF hT hHM (by simpa [hw] using hW)]
  simp only [envCons_zero, envCons_succ, hw]
  refine and_congr_right fun _ => and_congr_right fun _ => ?_
  rw [realize_ball_of_transitive hT hHM]
  refine forall_congr' fun x => imp_congr_right fun hxH => ?_
  rw [realize_ball_of_transitive hT (by simpa using hHM)]
  refine forall_congr' fun y => imp_congr_right fun hyH => ?_
  rw [realize_imp, realize_not, realize_eq,
    realize_ocaOpenPairF (fs := 5) (B := 3) (x := 1) (y := 0) rfl (by simpa using hBM)]
  rfl

/-- Closed first-order ZF sentence asserting `OCAAleph1In`. -/
def ocaAleph1Sentence : ZFFormula :=
  -- `3=w, 2=w1, 1=bw, 0=fs`;
  -- inside `∀ X`: `4=w, 3=w1, 2=bw, 1=fs, 0=X`;
  -- inside `∀ B`: `5=w, 4=w1, 3=bw, 2=fs, 1=X, 0=B`.
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isOmegaFunsF 2 0)
        (.ex (.and (ocaIsFinSeqsOmegaF 3 0)
          (.all ((ZFFormula.and (subset 0 2) (hasInjectionF 0 3)).imp
            (.all ((ZFFormula.and (ball 0 (bex 3 (bex 4 (isPair 1 0 2))))
                    (ball 2 (ball 3 ((pairMemF 1 0 2).imp (pairMemF 0 1 2))))).imp
              (.or (.ex (.and (subset 0 2)
                (.and (.not (hasInjectionF 0 6))
                  (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
                    (ocaOpenPairF 5 3 1 0)))))))
                (ocaSigmaK1HomF 5 2 1 0)))))))))))))

theorem isSentence_ocaAleph1Sentence : ocaAleph1Sentence.IsSentence := rfl

theorem satisfies_ocaAleph1Sentence {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M ocaAleph1Sentence ↔ OCAAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hW1 : aleph1In M ∈ M := aleph1In_mem
  have hBW : omegaFunsIn M ∈ M := omegaFunsIn_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  unfold Satisfies ocaAleph1Sentence OCAAleph1In
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1', bw, hbwM, hBW', fs, hfsM, hFS', hBody⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1'; simp only [envCons_zero] at hW1'; subst hW1'
    rw [realize_isOmegaFunsF (w := 2) (W := 0) rfl hbwM] at hBW'
    simp only [envCons_zero] at hBW'; subst hBW'
    rw [realize_ocaIsFinSeqsOmegaF (w := 3) (fs := 0) rfl hfsM] at hFS'
    simp only [envCons_zero] at hFS'; subst hFS'
    rw [realize_all] at hBody
    intro X hXM hXSub hXInj B hBM
    have h := hBody X hXM
    rw [realize_imp, realize_and, realize_subset hT hXM,
      realize_hasInjectionF hT hXM (by simpa using hW1), realize_all] at h
    exact (realize_ocaDichotomy (w := 2) rfl hXM hBM).mp
      (h ⟨oca_funsIn_omega_eq_omegaFunsIn (M := M) ▸ hXSub, hXInj⟩ B hBM)
  · intro hOCA
    refine ⟨ZFSet.omega.{u}, hW, ?_, aleph1In M, hW1, ?_, omegaFunsIn M, hBW, ?_,
      finSeqs ZFSet.omega.{u}, hFS, ?_, ?_⟩
    · rw [realize_isOmega_iff hT hW]; rfl
    · rw [realize_isCardSuccF_omega rfl hW1]; rfl
    · rw [realize_isOmegaFunsF (w := 2) (W := 0) rfl hBW]; rfl
    · rw [realize_ocaIsFinSeqsOmegaF (w := 3) (fs := 0) rfl hFS]; rfl
    · rw [realize_all]
      intro X hXM
      rw [realize_imp, realize_and, realize_subset hT hXM,
        realize_hasInjectionF hT hXM (by simpa using hW1), realize_all]
      exact fun hX B hBM => (realize_ocaDichotomy (w := 2) rfl hXM hBM).mpr
        (hOCA X hXM (oca_funsIn_omega_eq_omegaFunsIn (M := M) ▸ hX.1) hX.2 B hBM)

/-- For every `X ⊆ ω^ω` in `M` and every symmetric basis `B ⊆ (ω^{<ω}) × (ω^{<ω})` in `M`, either
`X` has an uncountable `K₀`-homogeneous subset `H ∈ M` or `X` is `σ`-`K₁`-homogeneous in `M`. -/
def OCAIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ X ∈ M, X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u} →
    ∀ B ∈ M, B ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}) →
      OCABasisSymm B →
      (∃ H ∈ M, H ⊆ X ∧ ¬ IsCountableIn M H ∧
        ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair B x y) ∨
      OCASigmaK1HomIn M X B

/-- The full axiom implies its `ℵ₁` restriction. -/
theorem ocaIn_implies_ocaAleph1In (h : OCAIn M) : OCAAleph1In M :=
  fun X hXM hXSub _ B hBM hBSub hBSymm => h X hXM hXSub B hBM hBSub hBSymm

/-- Closed first-order ZF sentence asserting `OCAIn`. -/
def ocaSentence : ZFFormula :=
  -- outer binders: `2=w, 1=bw, 0=fs` after the three `∃`;
  -- inside `∀ X`: `3=w, 2=bw, 1=fs, 0=X`;
  -- inside `∀ B`: `4=w, 3=bw, 2=fs, 1=X, 0=B`.
  .ex (.and (isOmega 0)
    (.ex (.and (isOmegaFunsF 1 0)
      (.ex (.and (ocaIsFinSeqsOmegaF 2 0)
        (.all ((subset 0 2).imp
          (.all ((ZFFormula.and (ball 0 (bex 3 (bex 4 (isPair 1 0 2))))
                  (ball 2 (ball 3 ((pairMemF 1 0 2).imp (pairMemF 0 1 2))))).imp
            (.or (.ex (.and (subset 0 2)
              (.and (.not (hasInjectionF 0 5))
                (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
                  (ocaOpenPairF 5 3 1 0)))))))
              (ocaSigmaK1HomF 4 2 1 0)))))))))))

theorem isSentence_ocaSentence : ocaSentence.IsSentence := rfl

theorem satisfies_ocaSentence {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M ocaSentence ↔ OCAIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hBW : omegaFunsIn M ∈ M := omegaFunsIn_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  unfold Satisfies ocaSentence OCAIn
  constructor
  · rintro ⟨w, hwM, hΩ, bw, hbwM, hBW', fs, hfsM, hFS', hBody⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isOmegaFunsF (w := 1) (W := 0) rfl hbwM] at hBW'
    simp only [envCons_zero] at hBW'; subst hBW'
    rw [realize_ocaIsFinSeqsOmegaF (w := 2) (fs := 0) rfl hfsM] at hFS'
    simp only [envCons_zero] at hFS'; subst hFS'
    rw [realize_all] at hBody
    intro X hXM hXSub B hBM
    have h := hBody X hXM
    rw [realize_imp, realize_subset hT hXM, realize_all] at h
    exact (realize_ocaDichotomy (w := 1) rfl hXM hBM).mp
      (h (oca_funsIn_omega_eq_omegaFunsIn (M := M) ▸ hXSub) B hBM)
  · intro hOCA
    refine ⟨ZFSet.omega.{u}, hW, ?_, omegaFunsIn M, hBW, ?_,
      finSeqs ZFSet.omega.{u}, hFS, ?_, ?_⟩
    · rw [realize_isOmega_iff hT hW]; rfl
    · rw [realize_isOmegaFunsF (w := 1) (W := 0) rfl hBW]; rfl
    · rw [realize_ocaIsFinSeqsOmegaF (w := 2) (fs := 0) rfl hFS]; rfl
    · rw [realize_all]
      intro X hXM
      rw [realize_imp, realize_subset hT hXM, realize_all]
      exact fun hX B hBM => (realize_ocaDichotomy (w := 1) rfl hXM hBM).mpr
        (hOCA X hXM (oca_funsIn_omega_eq_omegaFunsIn (M := M) ▸ hX) B hBM)

end

end TopologyByExample.Forcing
