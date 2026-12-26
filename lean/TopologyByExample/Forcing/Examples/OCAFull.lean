/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.OCADefs

/-!
# Full Open Coloring Axiom inside a Countable Transitive Model

Extracted from `Forcing.Layer022` so unrelated forcing layers do not wait on `OCAModel`.

This file was refactored by Antigravity (Google's AI model) working under the
direction of David R. MacIver.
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
