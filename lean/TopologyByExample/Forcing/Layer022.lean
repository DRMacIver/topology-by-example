/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.Examples.MartinAxiom
public import TopologyByExample.Forcing.Examples.OCAModel
public import TopologyByExample.Forcing.Layer020
public import TopologyByExample.Forcing.Layer021

/-!
# `TopologyByExample.Forcing.Layer022`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.OCAFull
section _Consolidated_001

/-!
# The full Open Coloring Axiom inside a transitive model

`OCAIn M` is Todorčević's Open Coloring Axiom evaluated in a transitive model `M`: it is
`OCAAleph1In M` with the restriction `|X| ≤ ℵ₁` removed. For every `X ⊆ ω^ω` in `M` and every
symmetric basis `B ⊆ ω^{<ω} × ω^{<ω}` in `M`, either `X` has an uncountable `K₀`-homogeneous
subset in `M`, or `X` is `σ`-`K₁`-homogeneous in `M`.

## Main results

* `OCAIn`: the axiom; `ocaIn_implies_ocaAleph1In`: it implies the `ℵ₁` form.
* `ocaSentence`, `isSentence_ocaSentence`: the closed first-order sentence.
* `satisfies_ocaSentence`: `Satisfies M ocaSentence ↔ OCAIn M` for every transitive model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section OCAFullDefs

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- **Todorčević's Open Coloring Axiom inside `M`**: for every `X ⊆ ω^ω` in `M` and every
symmetric basis `B ⊆ (ω^{<ω}) × (ω^{<ω})` in `M`, either `X` has an uncountable
`K₀`-homogeneous subset `H ∈ M` or `X` is `σ`-`K₁`-homogeneous in `M`. -/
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

/-! The `Realize` lemmas for `ocaIsFinSeqsOmegaF`, `ocaOpenPairF` and `ocaSigmaK1HomF` are
private to `OCAModel`; they are restated here. -/

private theorem realize_ocaIsFinSeqsOmegaF {w fs : ℕ} {ρ : ℕ → ZFSet.{u}}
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


private theorem realize_ocaOpenPairF {fs B x y : ℕ} {ρ : ℕ → ZFSet.{u}}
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


private theorem realize_ocaSigmaK1HomF {w fs X B : ℕ} {ρ : ℕ → ZFSet.{u}}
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



theorem satisfies_ocaSentence {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M ocaSentence ↔ OCAIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hBW : omegaFunsIn M ∈ M := omegaFunsIn_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  unfold Satisfies ocaSentence OCAIn
  have hBodyIff : Realize M
      (.all ((subset 0 2).imp
        (.all ((ZFFormula.and (ball 0 (bex 3 (bex 4 (isPair 1 0 2))))
                (ball 2 (ball 3 ((pairMemF 1 0 2).imp (pairMemF 0 1 2))))).imp
          (.or (.ex (.and (subset 0 2)
            (.and (.not (hasInjectionF 0 5))
              (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
                (ocaOpenPairF 5 3 1 0)))))))
            (ocaSigmaK1HomF 4 2 1 0))))))
      (envCons (finSeqs ZFSet.omega.{u}) (envCons (omegaFunsIn M)
        (envCons ZFSet.omega.{u} (fun _ => ∅)))) ↔
      ∀ X ∈ M, X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u} →
        ∀ B ∈ M, B ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}) →
          OCABasisSymm B →
          (∃ H ∈ M, H ⊆ X ∧ ¬ IsCountableIn M H ∧
            ∀ x ∈ H, ∀ y ∈ H, x ≠ y → OCAOpenPair B x y) ∨
          OCASigmaK1HomIn M X B := by
    rw [realize_all]
    refine forall_congr' fun X => imp_congr_right fun hXM => ?_
    rw [realize_imp, realize_subset hT hXM]
    simp only [envCons_zero, envCons_succ, oca_funsIn_omega_eq_omegaFunsIn]
    refine imp_congr_right fun _ => ?_
    rw [realize_all]
    refine forall_congr' fun B => imp_congr_right fun hBM => ?_
    rw [realize_imp, realize_and]
    have hBSubIff : Realize M (ball 0 (bex 3 (bex 4 (isPair 1 0 2))))
          (envCons B (envCons X (envCons (finSeqs ZFSet.omega.{u})
            (envCons (omegaFunsIn M) (envCons ZFSet.omega.{u} (fun _ => ∅)))))) ↔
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
          (envCons B (envCons X (envCons (finSeqs ZFSet.omega.{u})
            (envCons (omegaFunsIn M) (envCons ZFSet.omega.{u} (fun _ => ∅)))))) ↔
          OCABasisSymm B) := by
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
    rw [realize_or, realize_ocaSigmaK1HomF (w := 4) (fs := 2) (X := 1) (B := 0) rfl rfl hXM hBM]
    refine or_congr_left ?_
    rw [realize_ex]
    refine exists_congr fun H => and_congr_right fun hHM => ?_
    rw [realize_and, realize_subset hT hHM,
      realize_and, realize_not, realize_hasInjectionF hT hHM (by simpa using hW)]
    refine and_congr_right fun _ => and_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT hHM]
    refine forall_congr' fun x => imp_congr_right fun hxH => ?_
    rw [realize_ball_of_transitive hT (by simpa using hHM)]
    refine forall_congr' fun y => imp_congr_right fun hyH => ?_
    rw [realize_imp, realize_not, realize_eq,
      realize_ocaOpenPairF (fs := 5) (B := 3) (x := 1) (y := 0) rfl (by simpa using hBM)]
    rfl
  constructor
  · rintro ⟨w, hwM, hΩ, bw, hbwM, hBW', fs, hfsM, hFS', hBody⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isOmegaFunsF (w := 1) (W := 0) rfl hbwM] at hBW'
    simp only [envCons_zero] at hBW'; subst hBW'
    rw [realize_ocaIsFinSeqsOmegaF (w := 2) (fs := 0) rfl hfsM] at hFS'
    simp only [envCons_zero] at hFS'; subst hFS'
    exact hBodyIff.mp hBody
  · intro hOCA
    refine ⟨ZFSet.omega.{u}, hW, ?_, omegaFunsIn M, hBW, ?_,
      finSeqs ZFSet.omega.{u}, hFS, ?_, hBodyIff.mpr hOCA⟩
    · rw [realize_isOmega_iff hT hW]; rfl
    · rw [realize_isOmegaFunsF (w := 1) (W := 0) rfl hBW]; rfl
    · rw [realize_ocaIsFinSeqsOmegaF (w := 2) (fs := 0) rfl hFS]; rfl

end OCAFullDefs

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.SmallPrecaliber.Martin
section _Consolidated_002

/-!
# Martin's axiom at `ℵ₁` implies the small precaliber principle

In a transitive model `M` of Martin's axiom at `ℵ₁` the small precaliber principle
`SmallPrecaliberIn M` holds (`smallPrecaliberIn_of_martinAxiomAleph1In`).

Let `f` be an injection of the conditions into `ω₁` and let `A` be a set of conditions such
that every condition is compatible with a member of `A` outside any countable subset of `A`.
For `ξ < ω₁` the conditions below a member `a` of `A` with `f a ∉ ξ` form a dense set, because
the members of `A` with `f a ∈ ξ` form a countable set. A filter meeting these `ℵ₁` dense sets
contains members of `A` with arbitrarily large value of `f`, so its intersection with `A` is
uncountable.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Martin's axiom at `ℵ₁` in `M` implies the small precaliber principle in `M`. -/
theorem smallPrecaliberIn_of_martinAxiomAleph1In (hMA : MartinAxiomAleph1In M) :
    SmallPrecaliberIn M := by
  intro poset hCCC hPInj _ A hAM hAP hAb
  obtain ⟨f, hfM, hf⟩ := hPInj
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hPM : poset.P ∈ M := poset.P_mem
  have hleM : poset.le ∈ M := poset.le_mem
  -- the conditions below a member of `A` whose image under `f` is not in `ξ`
  let Dξ (ξ : ZFSet.{u}) := ZFSet.sep (fun q => ∃ a ∈ A,
    (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) poset.P
  let 𝒟 := ZFSet.sep (fun D => ∃ ξ ∈ aleph1In M,
      (∀ q ∈ D, ∃ a ∈ A, (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) ∧
      (∀ q ∈ poset.P, (∃ a ∈ A, (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) →
        q ∈ D)) (TransitiveModel.powersetIn M poset.P)
  have h𝒟M : 𝒟 ∈ M := by
    have hφ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 4, (∀ y ∈ ρ 1, ZFSet.pair a y ∉ ρ 5) ∧ ZFSet.pair (ρ 0) a ∈ ρ 6) :=
      PureDelta0.bex 4 ((PureDelta0.ball 2 (PureDelta0.pair_mem 1 0 7).not).and
        (PureDelta0.pair_mem 1 0 7))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ ξ ∈ ρ 1,
        (∀ q ∈ ρ 0, ∃ a ∈ ρ 2, (∀ y ∈ ξ, ZFSet.pair a y ∉ ρ 3) ∧ ZFSet.pair q a ∈ ρ 4) ∧
        (∀ q ∈ ρ 5, (∃ a ∈ ρ 2, (∀ y ∈ ξ, ZFSet.pair a y ∉ ρ 3) ∧ ZFSet.pair q a ∈ ρ 4) →
          q ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 hφ).and
        (PureDelta0.ball 6 (hφ.imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, A, f, poset.le, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hω1M
      · exact hAM
      · exact hfM
      · exact hleM
      · exact hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem hPM)
  have hDξMem : ∀ ξ ∈ aleph1In M, Dξ ξ ∈ 𝒟 := by
    intro ξ hξ
    have hM : Dξ ξ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a ∈ ρ 2, (∀ y ∈ ρ 1, ZFSet.pair a y ∉ ρ 3) ∧ ZFSet.pair (ρ 0) a ∈ ρ 4) :=
        PureDelta0.bex 2 ((PureDelta0.ball 2 (PureDelta0.pair_mem 1 0 5).not).and
          (PureDelta0.pair_mem 1 0 5))
      have hD1 := hRaw.toDefinable1 (M := M) [ξ, A, f, poset.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact TransitiveModel.trans hω1M hξ
        · exact hAM
        · exact hfM
        · exact hleM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hPM
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hPM).mpr ⟨hM, ZFSet.sep_subset⟩,
      ξ, hξ, fun q hq => (ZFSet.mem_sep.mp hq).2, fun q hq h => ZFSet.mem_sep.mpr ⟨hq, h⟩⟩
  have h𝒟Surj : HasSurjectionIn M (aleph1In M) 𝒟 := by
    let g := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M, ∃ D ∈ 𝒟, pr = ZFSet.pair ξ D ∧
        (∀ q ∈ D, ∃ a ∈ A, (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) ∧
        (∀ q ∈ poset.P, (∃ a ∈ A, (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) →
          q ∈ D)) (ZFSet.prod (aleph1In M) 𝒟)
    have hgM : g ∈ M := by
      have hφ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a ∈ ρ 6, (∀ y ∈ ρ 2, ZFSet.pair a y ∉ ρ 7) ∧ ZFSet.pair (ρ 0) a ∈ ρ 8) :=
        PureDelta0.bex 6 ((PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 9).not).and
          (PureDelta0.pair_mem 1 0 9))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair ξ D ∧
            (∀ q ∈ D, ∃ a ∈ ρ 3, (∀ y ∈ ξ, ZFSet.pair a y ∉ ρ 4) ∧ ZFSet.pair q a ∈ ρ 5) ∧
            (∀ q ∈ ρ 6, (∃ a ∈ ρ 3, (∀ y ∈ ξ, ZFSet.pair a y ∉ ρ 4) ∧ ZFSet.pair q a ∈ ρ 5) →
              q ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 hφ).and (PureDelta0.ball 8 (hφ.imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, 𝒟, A, f, poset.le, poset.P]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hω1M
          · exact h𝒟M
          · exact hAM
          · exact hfM
          · exact hleM
          · exact hPM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M h𝒟M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩, fun D hD => ?_⟩
    · refine ⟨Dξ ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hDξMem ξ hξ⟩,
        ξ, hξ, Dξ ξ, hDξMem ξ hξ, rfl, fun q hq => (ZFSet.mem_sep.mp hq).2,
        fun q hq h => ZFSet.mem_sep.mpr ⟨hq, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn hPM).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun q => ⟨fun hq => ZFSet.mem_sep.mpr ⟨hSub hq, h1 q hq⟩,
        fun hq => h2 q (ZFSet.mem_sep.mp hq).1 (ZFSet.mem_sep.mp hq).2⟩
    · obtain ⟨_, ξ, hξ, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨ξ, hξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hD⟩, ξ, hξ, D, hD, rfl, h1, h2⟩⟩
  have hDense : ∀ D ∈ 𝒟, poset.IsDense D := by
    intro D hD p hp
    obtain ⟨_, ξ, hξ, _, h2⟩ := ZFSet.mem_sep.mp hD
    have hξM : ξ ∈ M := TransitiveModel.trans hω1M hξ
    -- the members of `A` sent into `ξ` form a countable set
    let Z := ZFSet.sep (fun a => ∃ y ∈ ξ, ZFSet.pair a y ∈ f) A
    have hZM : Z ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
      have hD1 := hRaw.toDefinable1 (M := M) [ξ, f] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hξM
        · exact hfM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hAM
    have hZc : IsCountableIn M Z :=
      isCountableIn_of_hasInjectionIn hZM hξM
        (hasInjectionIn_of_isInjection_restrict hfM hf hZM
          (fun a ha => hAP (ZFSet.mem_sep.mp ha).1) hξM (isOrdinal_aleph1In.isTransitive ξ hξ)
          fun a ha => (ZFSet.mem_sep.mp ha).2)
        (isCountableIn_of_mem_aleph1In hξ)
    obtain ⟨a, haA, haZ, r, hr, hra, hrp⟩ := hAb p hp Z hZM ZFSet.sep_subset hZc
    exact ⟨r, h2 r hr ⟨a, haA, fun y hy hpair => haZ (ZFSet.mem_sep.mpr ⟨haA, y, hy, hpair⟩),
      hra⟩, hrp⟩
  obtain ⟨H, hHM, hHsub, hHone, hHup, hHdir, hHmeet⟩ := hMA poset hCCC ⟨f, hfM, hf⟩ 𝒟 h𝒟M
    (hasInjectionIn_of_hasSurjectionIn h𝒟M hω1M h𝒟Surj) hDense
  have hZM : A ∩ H ∈ M := TransitiveModel.inter_mem hAM hHM
  refine ⟨H, hHM, hHsub, hHone, hHup, hHdir, A ∩ H, hZM, fun a ha => (ZFSet.mem_inter.mp ha).1,
    fun a ha => (ZFSet.mem_inter.mp ha).2, fun hZc => ?_⟩
  -- a countable subset of `A` is sent by `f` into a bounded subset of `ω₁`
  obtain ⟨W, hWM, hWsub, hWc, hW⟩ := exists_isCountableIn_image hfM hf.1 hω1M hZM
    (fun a ha => hAP (ZFSet.mem_inter.mp ha).1) hZc
  obtain ⟨ξ, hξ, hbound⟩ := exists_bound_of_isCountableIn_aleph1 hWM hWsub hWc
  obtain ⟨q, hqH, hqD⟩ := hHmeet (Dξ ξ) (hDξMem ξ hξ)
  obtain ⟨-, a, haA, hfar, hqa⟩ := ZFSet.mem_sep.mp hqD
  have haH : a ∈ H := hHup q hqH a (hAP haA) hqa
  obtain ⟨y, hay, -⟩ := hf.1.2 a (hAP haA)
  exact hfar y (hbound y (hW a (ZFSet.mem_inter.mpr ⟨haA, haH⟩) y hay)) hay

end TopologyByExample.Forcing

end
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.SmallPrecaliber.Souslin
section _Consolidated_003

/-!
# A Souslin tree refutes the small precaliber principle

If a transitive model `M` has a normal binary Souslin tree `T`, then the small precaliber
principle fails in `M` (`not_smallPrecaliberIn_of_existsBinarySouslinTreeIn`).

The poset is the tree under reverse inclusion and the set `A` is the whole tree. Two compatible
nodes are comparable, so the longer one is their weakest common extension. A set of nodes that
is countable in `M` has its lengths bounded below `ω₁`, so by normality every node has an
extension outside it. Finally a filter is a chain, and a chain that is uncountable in `M` has
nodes of unbounded length, so its union would be a cofinal branch of `T`.

The last step, building the branch from the filter, follows the proof of
`martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn` in
`TopologyByExample.Forcing.Examples.MartinAxiom` (written by Gemini, Google's AI model, working
under the direction of David R. MacIver).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A normal binary Souslin tree in `M` refutes the small precaliber principle in `M`. -/
theorem not_smallPrecaliberIn_of_existsBinarySouslinTreeIn (h : ExistsBinarySouslinTreeIn M) :
    ¬ SmallPrecaliberIn M := by
  intro hSPC
  obtain ⟨T, hTM, hT⟩ := h
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hEmptyT, hTInj⟩ := souslinTree_empty_and_inj hTM hT
  let poset := souslinTreePoset M hTM hEmptyT
  have hLeIff : ∀ s t, poset.Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := fun s t => by
    rw [ForcingPoset.Le]; simp only [poset, souslinTreePoset]
    exact ⟨fun h => let ⟨_, s1, hs1, t1, ht1, hEq, hsub⟩ := ZFSet.mem_sep.mp h
        let ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq; h1 ▸ h2 ▸ ⟨hs1, ht1, hsub⟩,
      fun ⟨hs, ht, hsub⟩ => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
        s, hs, t, ht, rfl, hsub⟩⟩
  have hCCC : HasCCC M poset := fun A hAM ⟨hASub, hAAnti⟩ =>
    hT.2.2.2.2.2 A hAM hASub fun s hs t ht hne hst =>
      hAAnti s hs t ht hne ⟨t, hASub ht, (hLeIff t s).mpr ⟨hASub ht, hASub hs, hst⟩,
        poset.le_refl t (hASub ht)⟩
  -- two nodes below a common node are comparable
  have hcomp : ∀ s ∈ T, ∀ t ∈ T, ∀ r ∈ T, s ⊆ r → t ⊆ r → s ⊆ t ∨ t ⊆ s := by
    intro s hs t ht r hr hsr htr
    obtain ⟨α, hα, hsF⟩ := hT.1 s hs
    obtain ⟨β, hβ, htF⟩ := hT.1 t ht
    obtain ⟨δ, -, hrF⟩ := hT.1 r hr
    have hrFn := isFunction_of_isFunc hrF
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα)
        (isOrdinal_aleph1In.mem hβ) with hlt | rfl | hgt
    · exact Or.inl (subset_of_subset_of_subset_isFunction hsF htF hrFn hsr htr
        ((isOrdinal_aleph1In.mem hβ).isTransitive _ hlt))
    · exact Or.inl (subset_of_subset_of_subset_isFunction hsF htF hrFn hsr htr fun _ h => h)
    · exact Or.inr (subset_of_subset_of_subset_isFunction htF hsF hrFn htr hsr
        ((isOrdinal_aleph1In.mem hα).isTransitive _ hgt))
  have hMeet : ∀ p ∈ poset.P, ∀ q ∈ poset.P, poset.Compat p q →
      ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q ∧
        ∀ s ∈ poset.P, poset.Le s p → poset.Le s q → poset.Le s r := by
    rintro p hp q hq ⟨r, hr, hrp, hrq⟩
    rcases hcomp p hp q hq r hr ((hLeIff r p).mp hrp).2.2 ((hLeIff r q).mp hrq).2.2 with
      hpq | hqp
    · exact ⟨q, hq, (hLeIff q p).mpr ⟨hq, hp, hpq⟩, poset.le_refl q hq, fun s _ _ hsq => hsq⟩
    · exact ⟨p, hp, poset.le_refl p hp, (hLeIff p q).mpr ⟨hp, hq, hqp⟩, fun s _ hsp _ => hsp⟩
  -- every node has an extension outside a given countable set of nodes
  have hAb : ∀ p ∈ poset.P, ∀ Z ∈ M, Z ⊆ T → IsCountableIn M Z →
      ∃ a ∈ T, a ∉ Z ∧ poset.Compat a p := by
    intro p hp Z hZM hZT hZc
    obtain ⟨W, hWM, hWsub, hWiff, g, hgM, hgF, hgiff⟩ := exists_domFunction hT.1 hZM hZT
    have hWc : IsCountableIn M W :=
      isCountableIn_of_hasSurjectionIn hWM hZM ⟨g, hgM, hgF, fun α hα => by
        obtain ⟨t, ht, hd⟩ := (hWiff α).mp hα
        exact ⟨t, ht, (hgiff t α).mpr ⟨ht, hd⟩⟩⟩ hZc
    obtain ⟨β, hβ, hbound⟩ := exists_bound_of_isCountableIn_aleph1 hWM hWsub hWc
    obtain ⟨α, hα, hpF⟩ := hT.1 p hp
    have hdomp : dom p ⊆ α ∪ β := by
      rw [dom_eq_of_isFunc hpF]
      exact fun z hz => ZFSet.mem_union.mpr (Or.inl hz)
    obtain ⟨s, hsT, hsdom, hps⟩ := hT.2.2.2.2.1 p hp (α ∪ β) (union_mem_aleph1In hα hβ) hdomp
    refine ⟨s, hsT, fun hsZ => ?_, s, hsT, poset.le_refl s hsT, (hLeIff s p).mpr ⟨hsT, hp, hps⟩⟩
    have hmem : α ∪ β ∈ β := hbound _ ((hWiff _).mpr ⟨s, hsZ, hsdom⟩)
    exact ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hmem))
  obtain ⟨H, hHM, hHsub, -, -, hHdir, Z, hZM, hZT, hZH, hZnc⟩ :=
    hSPC poset hCCC hTInj hMeet T hTM (fun _ h => h) hAb
  -- the filter has nodes of every countable length
  have hcof : ∀ β ∈ aleph1In M, ∃ s ∈ H, β ∈ dom s := by
    intro β hβ
    by_contra hno
    push Not at hno
    apply hZnc
    obtain ⟨W, hWM, hWsub, hWiff, g, hgM, hgF, hgiff⟩ := exists_domFunction hT.1 hZM hZT
    have hβ' : insert β β ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 β hβ
    have hWβ : W ⊆ insert β β := by
      intro α hα
      obtain ⟨t, ht, hd⟩ := (hWiff α).mp hα
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hWsub hα))
          (isOrdinal_aleph1In.mem hβ) with hlt | heq | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · rw [heq]; exact ZFSet.mem_insert _ _
      · exact (hno t (hZH ht) (hd ▸ hgt)).elim
    have hWc : IsCountableIn M W :=
      isCountableIn_of_subset hWM (TransitiveModel.trans hω1M hβ') hWβ
        (isCountableIn_of_mem_aleph1In hβ')
    refine isCountableIn_of_hasInjectionIn hZM hWM
      ⟨g, hgM, hgF, fun t₁ ht₁ t₂ ht₂ α _ h₁ h₂ => ?_⟩ hWc
    have hd : dom t₁ = dom t₂ := ((hgiff t₁ α).mp h₁).2.trans ((hgiff t₂ α).mp h₂).2.symm
    obtain ⟨u, huH, hu₁, hu₂⟩ := hHdir t₁ (hZH ht₁) t₂ (hZH ht₂)
    obtain ⟨_, _, hF₁⟩ := hT.1 t₁ (hZT ht₁)
    obtain ⟨_, _, hF₂⟩ := hT.1 t₂ (hZT ht₂)
    rcases hcomp t₁ (hZT ht₁) t₂ (hZT ht₂) u (hHsub huH) ((hLeIff u t₁).mp hu₁).2.2
        ((hLeIff u t₂).mp hu₂).2.2 with h12 | h21
    · exact eq_of_subset_of_dom_eq hF₁ hF₂ h12 hd
    · exact (eq_of_subset_of_dom_eq hF₂ hF₁ h21 hd.symm).symm
  -- the union of the filter is a cofinal branch
  let B := ZFSet.sUnion H
  have hBM : B ∈ M := TransitiveModel.sUnion_mem hHM
  have hBFunc : ZFSet.IsFunc (aleph1In M) (zfNat.{u} 2) B := by
    refine ⟨fun pr hpr => ?_, fun α hα1 => ?_⟩
    · obtain ⟨s, hsH, hprs⟩ := ZFSet.mem_sUnion.mp hpr
      obtain ⟨γ, hγ1, hsF⟩ := hT.1 s (hHsub hsH)
      obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hγ1 hξ, hb⟩
    · obtain ⟨s, hsH, hαs⟩ := hcof α hα1
      obtain ⟨_, _, hsF⟩ := hT.1 s (hHsub hsH)
      have hαb := pair_apply_mem (isFunction_of_isFunc hsF) hαs
      refine ⟨apply s α, ZFSet.mem_sUnion.mpr ⟨s, hsH, hαb⟩, fun b' hb' => ?_⟩
      obtain ⟨s', hs'H, hαb'⟩ := ZFSet.mem_sUnion.mp hb'
      obtain ⟨u, huH, hus, hus'⟩ := hHdir s hsH s' hs'H
      obtain ⟨_, _, huF⟩ := hT.1 u (hHsub huH)
      exact (isFunction_of_isFunc huF).2 α b' _ (((hLeIff u s').mp hus').2.2 hαb')
        (((hLeIff u s).mp hus).2.2 hαb)
  have hRestrT : ∀ α ∈ aleph1In M, restrict B α ∈ T := by
    intro α hα1
    obtain ⟨s, hsH, hαs⟩ := hcof α hα1
    have hSeg := hT.2.2.1 s (hHsub hsH) α hαs
    have hEq : restrict B α =
        ZFSet.sep (fun p => ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) s := by
      ext z; constructor
      · intro hz
        obtain ⟨hzB, γ, hγα, b, rfl⟩ := mem_restrict.mp hz
        obtain ⟨δ, hδ1, hsF'⟩ := hT.1 s (hHsub hsH)
        have hγs' : γ ∈ dom s := (dom_eq_of_isFunc hsF').symm ▸
          (isOrdinal_aleph1In.mem hδ1).isTransitive _ ((dom_eq_of_isFunc hsF') ▸ hαs) hγα
        have hPair := pair_apply_mem (isFunction_of_isFunc hsF') hγs'
        have hbEq : b = apply s γ := (isFunction_of_isFunc hBFunc).2 γ b _ hzB
          (ZFSet.mem_sUnion.mpr ⟨s, hsH, hPair⟩)
        exact ZFSet.mem_sep.mpr ⟨hbEq.symm ▸ hPair, γ, hγα, b,
          (ZFSet.pair_mem_prod.mp (hBFunc.1 hzB)).2, rfl⟩
      · intro hz
        obtain ⟨hzs, γ, hγα, b, _, rfl⟩ := ZFSet.mem_sep.mp hz
        exact mem_restrict.mpr ⟨ZFSet.mem_sUnion.mpr ⟨s, hsH, hzs⟩, γ, hγα, b, rfl⟩
    exact hEq.symm ▸ hSeg
  exact souslinTree_no_cofinal_branch hTM hT hBM hBFunc hRestrT

end TopologyByExample.Forcing

end
end _Consolidated_003
