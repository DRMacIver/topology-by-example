/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AxiomConsistency
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.Examples.CountablyClosedForcing

/-!
# Cardinal Characteristics (`𝔰`, `𝔭`), Martin's Axiom (`MA(σ-centred)`, `MA(ℵ₁)`),
Countably Closed Forcing, and Models 5a & 5b

This file completes the remaining four set-theoretic axiom predicates from `content/axioms/` and
develops countably closed forcing (`Add(ω₁, κ)`) to construct Models 5a and 5b:

* **Part 1 — Four Remaining Axioms, ZFC Implications, Cohen Preservation, and ZFC Independence:**
  - Internal predicates: `SplittingNumberEqAleph1In` (`𝔰 = ℵ₁`),
    `PseudoIntersectionNumberEqContinuumIn` (`𝔭 = 𝔠`), `MartinAxiomSigmaCentredIn`
    (`MA(σ-centred)`), alongside `MartinAxiomAleph1In` (`MA(ℵ₁)` from `MartinAxiom.lean`).
  - ZFC implications: `CH → 𝔰 = ℵ₁`, `CH → 𝔭 = 𝔠`, `CH → MA(σ-centred)`, `CH → ¬ MA(ℵ₁)`,
    `𝔭 = 𝔠 → 𝔱 = 𝔠`, `MA(σ-centred) → 𝔭 = 𝔠`, `MA(ℵ₁) ∧ 𝔠 = ℵ₂ → MA(σ-centred)`,
    `𝔰 = ℵ₁ → 𝔱 = ℵ₁`, and `MA(ℵ₁) → ¬ (𝔰 = ℵ₁)`.
  - Cohen preservation: `cohenPoset_preserves_splitting_aleph1` (`M ⊨ CH → M[Add(ω, κ)] ⊨ 𝔰 = ℵ₁`).
  - Closed first-order sentences and full syntactic independence from `zfcTheory` for all four.
* **Part 2 — Countably Closed Forcing, `Add(ω₁, κ)`, and Models 5a & 5b:**
  - `IsCountablyClosedIn`, `countablyClosed_no_new_funs_omega`,
    `countablyClosed_powersetIn_omega_eq`, `countablyClosed_aleph1In_eq`,
    `countablyClosed_preserves_chIn`, and `countablyClosed_preserves_souslin_tree`.
  - `addOmega1Poset M κ` (`Add(ω₁, κ)`), countable closure, `ℵ₂`-cc under `CH`, cardinal
    preservation, and adding `κ`-many subsets of `ω₁`.
  - **Model 5a** (`exists_ctm_model5a_ch_large_power`): `L[Add(ω₁, ℵ_{ω+1})]` with `CH`,
    `ℵ_ω ≤ 2^𝔠`, and a Souslin tree.
  - **Model 5b** (`exists_ctm_model5b_st_s1_large_2aleph1`): `L[Add(ω₁, ℵ₃)][Add(ω, ℵ₂)]` with
    a Souslin tree, `𝔰 = ℵ₁`, `𝔠 = ℵ₂`, and `¬ (2^{ℵ₁} = 𝔠)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ## Models 1–4 Evaluations, Sentences, Independence, and Models 5a & 5b -/

section CohenSplittingAndModels

/-- **Model 1 (`L`)** satisfies `𝔰 = ℵ₁`, `𝔭 = 𝔠`, `MA(σ-centred)`, and `¬ MA(ℵ₁)`. -/
theorem exists_ctm_model1_batch2_axioms :
    ∃ M : CTM.{u},
      SplittingNumberEqAleph1In M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M, hCH, _⟩ := exists_ctm_model1_L_profile.{u}
  exact ⟨M,
    chIn_implies_splittingNumberEqAleph1In hCH,
    chIn_implies_pseudoIntersectionNumberEqContinuumIn hCH,
    chIn_implies_martinAxiomSigmaCentredIn hCH,
    chIn_implies_not_martinAxiomAleph1In hCH⟩

/-- **Model 2 (`L[Add(ω, ω₂)]`)** satisfies `𝔰 = ℵ₁`, `¬ (𝔭 = 𝔠)`, `¬ MA(σ-centred)`, and
`¬ MA(ℵ₁)`. -/
theorem exists_ctm_model2_batch2_axioms :
    ∃ M : CTM.{u},
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (aleph2In M₀.carrier) aleph2In_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := chIn_implies_towerNumberEqAleph1In hCH₀
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨_, _, hNotCH, _⟩ := cohenPoset_aleph2_cardinal_axioms M₀ hGCH hG
  have hS1 := cohenPoset_preserves_splitting_aleph1 M₀ hCH₀ aleph2In_mem hG
  have hT1 : TowerNumberEqAleph1In (M₀.extend poset hG).carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      cohenPoset_preserves_omega1_tower M₀ aleph2In_mem hG hT₀M hT₀⟩
  have hNotTC := not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn (M₀.extend poset hG).carrier :=
    fun hPC => hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  exact ⟨M₀.extend poset hG, hS1, hNotPC,
    fun hMA => hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1⟩

/-- **Model 3 (`L[Add(ω, ℵ_ω)]`)** satisfies `𝔰 = ℵ₁`, `¬ (𝔭 = 𝔠)`, `¬ MA(σ-centred)`, and
`¬ MA(ℵ₁)`. -/
theorem exists_ctm_model3_batch2_axioms :
    ∃ M : CTM.{u},
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  let poset := cohenPoset M₀.carrier (alephOmegaIn M₀.carrier) alephOmegaIn_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := chIn_implies_towerNumberEqAleph1In hCH₀
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  obtain ⟨hGeAω, _, _⟩ := cohenPoset_alephOmega_axioms M₀ hG
  have hNotCH := continuumGeAlephOmegaIn_implies_not_chIn hGeAω
  have hS1 := cohenPoset_preserves_splitting_aleph1 M₀ hCH₀ alephOmegaIn_mem hG
  have hT1 : TowerNumberEqAleph1In (M₀.extend poset hG).carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      cohenPoset_preserves_omega1_tower M₀ alephOmegaIn_mem hG hT₀M hT₀⟩
  have hNotTC := not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn (M₀.extend poset hG).carrier :=
    fun hPC => hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  exact ⟨M₀.extend poset hG, hS1, hNotPC,
    fun hMA => hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1⟩

/-- **Model 4 (Solovay–Tennenbaum `MA(ℵ₁)`)** satisfies `¬ (𝔰 = ℵ₁)`, `𝔭 = 𝔠`,
`MA(σ-centred)`, and `MA(ℵ₁)`. -/
theorem exists_ctm_model4_batch2_axioms :
    ∃ M : CTM.{u},
      ¬ SplittingNumberEqAleph1In M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      MartinAxiomAleph1In M.carrier := by
  obtain ⟨M, _, hC2, _, _, _, _, _, _, _, _, _, _, hMA⟩ := exists_ctm_model4_ma_aleph1_profile.{u}
  have hMAS := martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn hMA hC2
  exact ⟨M,
    martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA,
    martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMAS,
    hMAS, hMA⟩

end CohenSplittingAndModels

/-! ### First-Order Sentences and Syntactic ZFC Independence for All Four Axioms -/

section Batch2SentencesAndIndependence

open ZFFormula

section FormulaBlocks

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `IsFiniteIn M v_x` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isFiniteF (w x : ℕ) : ZFFormula :=
  bex w (.ex (.and (isInjectionF 1 (x + 2) 0)
    (ball (x + 2) (bex 2 (pairMemF 0 1 2)))))

theorem realize_isFiniteF {w x : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hx : ρ x ∈ M) :
    Realize M (isFiniteF w x) ρ ↔ IsFiniteIn M (ρ x) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isFiniteF, realize_bex_of_transitive hT hwM, hw, IsFiniteIn]
  constructor
  · rintro ⟨n, hnW, hf⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    rw [realize_ex] at hf
    obtain ⟨f, hfM, hfBody⟩ := hf
    rw [realize_and, realize_isInjectionF hT (by simpa using hT TransitiveModel.omega_mem hnW)
      (by simpa using hx) hfM, realize_ball_of_transitive hT (by simpa using hx)] at hfBody
    refine ⟨k, f, hfM, hfBody.1, hfBody.1.1, fun y hy => ?_⟩
    have h1 := hfBody.2 y hy
    rw [realize_bex_of_transitive hT (by simpa using hT TransitiveModel.omega_mem hnW)] at h1
    obtain ⟨i, hi, hp⟩ := h1
    rw [realize_pairMemF (by simpa using hfM)] at hp
    exact ⟨i, hi, hp⟩
  · rintro ⟨k, f, hfM, hfInj, _, hfSurj⟩
    refine ⟨zfNat k, zfNat_mem_omega k, ?_⟩
    rw [realize_ex]
    refine ⟨f, hfM, ?_⟩
    rw [realize_and, realize_isInjectionF hT
      (by simpa using hT TransitiveModel.omega_mem (zfNat_mem_omega k))
      (by simpa using hx) hfM, realize_ball_of_transitive hT (by simpa using hx)]
    refine ⟨hfInj, fun y hy => ?_⟩
    rw [realize_bex_of_transitive hT
      (by simpa using hT TransitiveModel.omega_mem (zfNat_mem_omega k))]
    obtain ⟨i, hi, hp⟩ := hfSurj y hy
    exact ⟨i, hi, (realize_pairMemF (by simpa using hfM)).mpr hp⟩

/-- `v_S` splits `v_A` (`IsInfiniteSubOmega (v_A ∩ v_S) ∧ IsInfiniteSubOmega (v_A \ v_S)`,
assuming `ρ w = ω` and `ρ A ⊆ ω`). -/
def ZFFormula.splitsF (w S A : ℕ) : ZFFormula :=
  .and
    (ball w (bex (A + 1) (.and (.mem 0 (S + 2)) (.mem 1 0))))
    (ball w (bex (A + 1) (.and (.not (.mem 0 (S + 2))) (.mem 1 0))))

theorem realize_splitsF {w S A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hAM : ρ A ∈ M) (hASub : ρ A ⊆ ZFSet.omega) :
    Realize M (splitsF w S A) ρ ↔
      IsInfiniteSubOmega (ρ A ∩ ρ S) ∧ IsInfiniteSubOmega (ρ A \ ρ S) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [splitsF, realize_and, realize_ball_of_transitive hT hwM, realize_ball_of_transitive hT hwM,
    hw, IsInfiniteSubOmega, IsInfiniteSubOmega]
  have hSub1 : ρ A ∩ ρ S ⊆ ZFSet.omega := fun x hx => hASub (ZFSet.mem_inter.mp hx).1
  have hSub2 : ρ A \ ρ S ⊆ ZFSet.omega := fun x hx => hASub (ZFSet.mem_sdiff.mp hx).1
  refine and_congr ?_ ?_
  · constructor
    · intro h
      refine ⟨hSub1, fun N hNW => ?_⟩
      have h1 := h N hNW
      rw [realize_bex_of_transitive hT (by simpa using hAM)] at h1
      obtain ⟨n, hnA, hn⟩ := h1
      rw [realize_and, realize_mem, realize_mem] at hn
      exact ⟨n, ZFSet.mem_inter.mpr ⟨hnA, hn.1⟩, hn.2⟩
    · rintro ⟨_, hCof⟩ N hNW
      rw [realize_bex_of_transitive hT (by simpa using hAM)]
      obtain ⟨n, hnInt, hNn⟩ := hCof N hNW
      obtain ⟨hnA, hnS⟩ := ZFSet.mem_inter.mp hnInt
      exact ⟨n, hnA, by rw [realize_and, realize_mem, realize_mem]; exact ⟨hnS, hNn⟩⟩
  · constructor
    · intro h
      refine ⟨hSub2, fun N hNW => ?_⟩
      have h1 := h N hNW
      rw [realize_bex_of_transitive hT (by simpa using hAM)] at h1
      obtain ⟨n, hnA, hn⟩ := h1
      rw [realize_and, realize_not, realize_mem, realize_mem] at hn
      exact ⟨n, ZFSet.mem_sdiff.mpr ⟨hnA, hn.1⟩, hn.2⟩
    · rintro ⟨_, hCof⟩ N hNW
      rw [realize_bex_of_transitive hT (by simpa using hAM)]
      obtain ⟨n, hnDiff, hNn⟩ := hCof N hNW
      obtain ⟨hnA, hnNS⟩ := ZFSet.mem_sdiff.mp hnDiff
      exact ⟨n, hnA, by
        rw [realize_and, realize_not, realize_mem, realize_mem]; exact ⟨hnNS, hNn⟩⟩

/-- `HasSFIPIn M v_ℱ` (assuming `ρ w = ω`, `ρ pw = 𝒫^M(ω)`). -/
def ZFFormula.hasSFIPF (w pw ℱ : ℕ) : ZFFormula :=
  .and (subset ℱ pw)
    (.and (.not (isEmpty ℱ))
      (all ((ZFFormula.and (subset 0 (ℱ + 1)) (.and (.not (isEmpty 0)) (isFiniteF (w + 1) 0))).imp
        (ball (w + 1) (bex (w + 2) (.and (.mem 1 0) (ball 2 (.mem 1 0))))))))

theorem realize_hasSFIPF {w pw ℱ : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hℱM : ρ ℱ ∈ M) :
    Realize M (hasSFIPF w pw ℱ) ρ ↔ HasSFIPIn M (ρ ℱ) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [hasSFIPF, realize_and, realize_and, realize_subset hT hℱM, realize_not,
    realize_isEmpty hT hℱM, realize_all, HasSFIPIn, hpw]
  refine and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun F => imp_congr_right fun hFM => ?_
  rw [realize_imp, realize_and, realize_and, realize_subset hT hFM, realize_not,
    realize_isEmpty hT hFM, realize_isFiniteF (by simpa using hw) hFM,
    realize_ball_of_transitive hT (by simpa using hwM)]
  simp only [envCons_zero, envCons_succ, hw]
  refine ⟨fun h hSub hNe hFin N hNW => ?_, fun h ⟨hSub, hNe, hFin⟩ N hNW => ?_⟩
  · have h1 := h ⟨hSub, hNe, hFin⟩ N hNW
    rw [realize_bex_of_transitive hT (by simpa using hwM)] at h1
    simp only [envCons_succ, hw] at h1
    obtain ⟨n, hnW, hn⟩ := h1
    rw [realize_and, realize_mem, realize_ball_of_transitive hT (by simpa using hFM)] at hn
    exact ⟨n, hnW, hn.1, fun X hXF => by simpa using hn.2 X hXF⟩
  · rw [realize_bex_of_transitive hT (by simpa using hwM)]
    simp only [envCons_succ, hw]
    obtain ⟨n, hnW, hNn, hnAll⟩ := h hSub hNe hFin N hNW
    refine ⟨n, hnW, ?_⟩
    rw [realize_and, realize_mem, realize_ball_of_transitive hT (by simpa using hFM)]
    exact ⟨hNn, fun X hXF => by simpa using hnAll X hXF⟩

/-- `(v_P, v_le, v_one)` forms a `ForcingPoset M`. -/
def ZFFormula.isForcingPosetF (P le one : ℕ) : ZFFormula :=
  .and (.mem one P)
    (.and (ball le (bex (P + 1) (bex (P + 2) (isPair 1 0 2))))
      (.and (ball P (pairMemF 0 0 (le + 1)))
        (.and (ball P (ball (P + 1) (ball (P + 2)
          ((ZFFormula.and (pairMemF 2 1 (le + 3)) (pairMemF 1 0 (le + 3))).imp
            (pairMemF 2 0 (le + 3))))))
          (ball P (pairMemF 0 (one + 1) (le + 1))))))

theorem realize_isForcingPosetF {P le one : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (isForcingPosetF P le one) ρ ↔
      (ρ one ∈ ρ P ∧ ρ le ⊆ ZFSet.prod (ρ P) (ρ P) ∧
       (∀ p ∈ ρ P, ZFSet.pair p p ∈ ρ le) ∧
       (∀ p q r, ZFSet.pair p q ∈ ρ le → ZFSet.pair q r ∈ ρ le → ZFSet.pair p r ∈ ρ le) ∧
       (∀ p ∈ ρ P, ZFSet.pair p (ρ one) ∈ ρ le)) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isForcingPosetF, realize_and, realize_and, realize_and, realize_and, realize_mem,
    realize_ball_of_transitive hT hleM, realize_ball_of_transitive hT hPM,
    realize_ball_of_transitive hT hPM, realize_ball_of_transitive hT hPM]
  have hSubIff : (∀ z ∈ ρ le, Realize M (bex (P + 1) (bex (P + 2) (isPair 1 0 2)))
      (envCons z ρ)) ↔ ρ le ⊆ ZFSet.prod (ρ P) (ρ P) := by
    refine forall_congr' fun z => imp_congr_right fun hz => ?_
    rw [realize_bex_of_transitive hT (by simpa using hPM), ZFSet.mem_prod]
    refine exists_congr fun p => and_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hPM)]
    refine exists_congr fun q => and_congr_right fun _ => ?_
    rw [realize_isPair hT (by simpa using hT hleM hz)]
    simp only [envCons_zero, envCons_succ]
  have hReflIff : (∀ p ∈ ρ P, Realize M (pairMemF 0 0 (le + 1)) (envCons p ρ)) ↔
      ∀ p ∈ ρ P, ZFSet.pair p p ∈ ρ le :=
    forall_congr' fun p => imp_congr_right fun _ => by
      rw [realize_pairMemF (by simpa using hleM)]; simp
  have hOneIff : (∀ p ∈ ρ P, Realize M (pairMemF 0 (one + 1) (le + 1)) (envCons p ρ)) ↔
      ∀ p ∈ ρ P, ZFSet.pair p (ρ one) ∈ ρ le :=
    forall_congr' fun p => imp_congr_right fun _ => by
      rw [realize_pairMemF (by simpa using hleM)]; simp
  rw [hSubIff, hReflIff, hOneIff]
  refine and_congr_right fun _ => and_congr_right fun hSub => and_congr_right fun _ =>
    and_congr ?_ Iff.rfl
  constructor
  · intro hTr p q r hpq hqr
    have hp := (ZFSet.pair_mem_prod.mp (hSub hpq)).1
    have hq := (ZFSet.pair_mem_prod.mp (hSub hpq)).2
    have hr := (ZFSet.pair_mem_prod.mp (hSub hqr)).2
    have h1 := hTr p hp
    rw [realize_ball_of_transitive hT (by simpa using hPM)] at h1
    have h2 := h1 q hq
    rw [realize_ball_of_transitive hT (by simpa using hPM)] at h2
    have h3 := h2 r hr
    rw [realize_imp, realize_and, realize_pairMemF (by simpa using hleM),
      realize_pairMemF (by simpa using hleM), realize_pairMemF (by simpa using hleM)] at h3
    exact h3 ⟨hpq, hqr⟩
  · intro hTr p hp
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    intro q hq
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    intro r hr
    rw [realize_imp, realize_and, realize_pairMemF (by simpa using hleM),
      realize_pairMemF (by simpa using hleM), realize_pairMemF (by simpa using hleM)]
    rintro ⟨hpq, hqr⟩
    exact hTr p q r hpq hqr

/-- `poset.IsDense v_D`. -/
def ZFFormula.isDenseF (P le D : ℕ) : ZFFormula :=
  ball P (bex (D + 1) (pairMemF 0 1 (le + 2)))

theorem realize_isDenseF {P le D : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hDM : ρ D ∈ M) :
    Realize M (isDenseF P le D) ρ ↔
      ∀ p ∈ ρ P, ∃ q ∈ ρ D, ZFSet.pair q p ∈ ρ le := by
  have hT := TransitiveModel.trans (M := M)
  rw [isDenseF, realize_ball_of_transitive hT hPM]
  refine forall_congr' fun p => imp_congr_right fun _ => ?_
  rw [realize_bex_of_transitive hT (by simpa using hDM)]
  refine exists_congr fun q => and_congr_right fun _ => ?_
  rw [realize_pairMemF (by simpa using hleM)]; simp

/-- `v_H` is a filter on `(v_P, v_le, v_one)`. -/
def ZFFormula.isFilterF (P le one H : ℕ) : ZFFormula :=
  .and (subset H P)
    (.and (.mem one H)
      (.and (ball H (ball (P + 1) ((pairMemF 1 0 (le + 2)).imp (.mem 0 (H + 2)))))
        (ball H (ball (H + 1) (bex (H + 2)
          (.and (pairMemF 0 2 (le + 3)) (pairMemF 0 1 (le + 3))))))))

theorem realize_isFilterF {P le one H : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hHM : ρ H ∈ M) :
    Realize M (isFilterF P le one H) ρ ↔
      (ρ H ⊆ ρ P ∧ ρ one ∈ ρ H ∧
       (∀ p ∈ ρ H, ∀ q ∈ ρ P, ZFSet.pair p q ∈ ρ le → q ∈ ρ H) ∧
       (∀ p ∈ ρ H, ∀ q ∈ ρ H, ∃ r ∈ ρ H, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le)) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isFilterF, realize_and, realize_and, realize_and, realize_subset hT hHM, realize_mem,
    realize_ball_of_transitive hT hHM, realize_ball_of_transitive hT hHM]
  refine and_congr_right fun _ => and_congr_right fun _ => and_congr ?_ ?_
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hPM)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_pairMemF (by simpa using hleM), realize_mem]; simp
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hHM)]
    refine forall_congr' fun q => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hHM)]
    refine exists_congr fun r => and_congr_right fun _ => ?_
    rw [realize_and, realize_pairMemF (by simpa using hleM),
      realize_pairMemF (by simpa using hleM)]; simp

/-- `v_A` is an antichain of `(v_P, v_le)`. -/
def ZFFormula.isAntichainF (P le A : ℕ) : ZFFormula :=
  .and (subset A P)
    (ball A (ball (A + 1) ((ZFFormula.not (.eq 1 0)).imp
      (.not (bex (P + 2) (.and (pairMemF 0 2 (le + 3)) (pairMemF 0 1 (le + 3))))))))

theorem realize_isAntichainF {P le A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hAM : ρ A ∈ M) :
    Realize M (isAntichainF P le A) ρ ↔
      (ρ A ⊆ ρ P ∧ ∀ p ∈ ρ A, ∀ q ∈ ρ A, p ≠ q →
        ¬ ∃ r ∈ ρ P, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isAntichainF, realize_and, realize_subset hT hAM, realize_ball_of_transitive hT hAM]
  refine and_congr_right fun _ => forall_congr' fun p => imp_congr_right fun _ => ?_
  rw [realize_ball_of_transitive hT (by simpa using hAM)]
  refine forall_congr' fun q => imp_congr_right fun _ => ?_
  rw [realize_imp, realize_not, realize_eq, realize_not,
    realize_bex_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ]
  refine imp_congr_right fun _ => not_congr (exists_congr fun r => and_congr_right fun _ => ?_)
  rw [realize_and, realize_pairMemF (by simpa using hleM),
    realize_pairMemF (by simpa using hleM)]; simp

/-- `(v_P, v_le)` has the countable chain condition (`HasCCC M`). -/
def ZFFormula.isCCCF (w P le : ℕ) : ZFFormula :=
  all ((isAntichainF (P + 1) (le + 1) 0).imp (hasInjectionF 0 (w + 1)))

theorem realize_isCCCF {w P le : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (isCCCF w P le) ρ ↔
      ∀ A ∈ M, (A ⊆ ρ P ∧ ∀ p ∈ A, ∀ q ∈ A, p ≠ q →
        ¬ ∃ r ∈ ρ P, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le) → IsCountableIn M A := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isCCCF, realize_all]
  refine forall_congr' fun A => imp_congr_right fun hAM => ?_
  rw [realize_imp, realize_isAntichainF (by simpa using hPM) (by simpa using hleM) hAM,
    realize_hasInjectionF hT hAM (by simpa using hwM)]
  simp only [envCons_zero, envCons_succ, hw, IsCountableIn]

/-- `v_C` is centred in `(v_P, v_le)` (assuming `ρ w = ω`). -/
def ZFFormula.isCentredF (w P le C : ℕ) : ZFFormula :=
  .and (subset C P)
    (all ((ZFFormula.and (subset 0 (C + 1)) (isFiniteF (w + 1) 0)).imp
      (bex (P + 1) (ball 1 (pairMemF 1 0 (le + 3))))))

theorem realize_isCentredF {w P le C : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hCM : ρ C ∈ M) :
    Realize M (isCentredF w P le C) ρ ↔
      (ρ C ⊆ ρ P ∧ ∀ F ∈ M, F ⊆ ρ C → IsFiniteIn M F →
        ∃ q ∈ ρ P, ∀ p ∈ F, ZFSet.pair q p ∈ ρ le) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isCentredF, realize_and, realize_subset hT hCM, realize_all]
  refine and_congr_right fun _ => forall_congr' fun F => imp_congr_right fun hFM => ?_
  rw [realize_imp, realize_and, realize_subset hT hFM,
    realize_isFiniteF (by simpa using hw) hFM,
    realize_bex_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ]
  refine ⟨fun h hSub hFin => ?_, fun h ⟨hSub, hFin⟩ => ?_⟩
  · obtain ⟨q, hqP, hq⟩ := h ⟨hSub, hFin⟩
    rw [realize_ball_of_transitive hT (by simpa using hFM)] at hq
    refine ⟨q, hqP, fun p hpF => ?_⟩
    have h1 := hq p hpF
    rw [realize_pairMemF (by simpa using hleM)] at h1; exact h1
  · obtain ⟨q, hqP, hq⟩ := h hSub hFin
    refine ⟨q, hqP, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using hFM)]
    intro p hpF
    rw [realize_pairMemF (by simpa using hleM)]; exact hq p hpF

/-- `(v_P, v_le)` is `σ`-centred inside `M` (assuming `ρ w = ω`). -/
def ZFFormula.isSigmaCentredF (w P le : ℕ) : ZFFormula :=
  .ex (.and (hasInjectionF 0 (w + 1))
    (.and (ball 0 (isCentredF (w + 2) (P + 2) (le + 2) 0))
      (ball (P + 1) (bex 1 (.mem 1 0)))))

theorem realize_isSigmaCentredF {w P le : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (isSigmaCentredF w P le) ρ ↔
      ∃ 𝒞 ∈ M, IsCountableIn M 𝒞 ∧
        (∀ C ∈ 𝒞, C ⊆ ρ P ∧ ∀ F ∈ M, F ⊆ C → IsFiniteIn M F →
          ∃ q ∈ ρ P, ∀ p ∈ F, ZFSet.pair q p ∈ ρ le) ∧
        ∀ p ∈ ρ P, ∃ C ∈ 𝒞, p ∈ C := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isSigmaCentredF, realize_ex]
  refine exists_congr fun 𝒞 => and_congr_right fun h𝒞M => ?_
  rw [realize_and, realize_and, realize_hasInjectionF hT h𝒞M (by simpa using hwM),
    realize_ball_of_transitive hT h𝒞M, realize_ball_of_transitive hT (by simpa using hPM)]
  simp only [envCons_zero, envCons_succ, hw, IsCountableIn]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · refine forall_congr' fun C => imp_congr_right fun hC => ?_
    rw [realize_isCentredF (by simpa using hw) (by simpa using hPM) (by simpa using hleM)
      (hT h𝒞M hC)]; simp
  · refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using h𝒞M)]; simp

end FormulaBlocks

/-! ### The Four Closed Sentences and Realization Equivalences -/

/-- Closed first-order sentence for `𝔰 = ℵ₁`. -/
def splittingNumberEqAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 2 0)
        (.ex (.and (ball 0 (isInfSubOmegaF 4 0))
          (.and (hasInjectionF 0 2)
            (ball 1 ((isInfSubOmegaF 4 0).imp (bex 1 (splitsF 5 0 1))))))))))))

theorem isSentence_splittingNumberEqAleph1Sentence :
    splittingNumberEqAleph1Sentence.IsSentence := rfl

theorem satisfies_splittingNumberEqAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M splittingNumberEqAleph1Sentence ↔ SplittingNumberEqAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hW1 : aleph1In M ∈ M := aleph1In_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  unfold Satisfies splittingNumberEqAleph1Sentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨w1, hw1M, hw1, h2⟩ := h1
    rw [realize_isCardSuccF_omega (by simp) hw1M] at hw1; subst hw1
    rw [realize_ex] at h2
    obtain ⟨pw, hpwM, hpw, h3⟩ := h2
    rw [realize_isPowersetF (by simpa using hW) hpwM] at hpw
    simp only [envCons_zero, envCons_succ] at hpw; subst hpw
    rw [realize_ex] at h3
    obtain ⟨𝒮, h𝒮M, hInf, hInj, hSplit⟩ := h3
    rw [realize_ball_of_transitive hT h𝒮M] at hInf
    rw [realize_hasInjectionF hT h𝒮M (by simpa using hW1)] at hInj
    rw [realize_ball_of_transitive hT (by simpa using hPW)] at hSplit
    refine ⟨𝒮, h𝒮M, fun S hS => ?_, by simpa using hInj, fun A hAP hAInf => ?_⟩
    · have hS' := hInf S hS
      rw [realize_isInfSubOmegaF (by simp) (hT h𝒮M hS)] at hS'; exact hS'
    · have hA1 := hSplit A hAP
      rw [realize_imp, realize_isInfSubOmegaF (by simp) (hT hPW hAP),
        realize_bex_of_transitive hT (by simpa using h𝒮M)] at hA1
      obtain ⟨S, hS, hSp⟩ := hA1 hAInf
      rw [realize_splitsF (by simp) (by simpa using hT hPW hAP)
        ((TransitiveModel.mem_powersetIn hW).mp hAP).2] at hSp
      exact ⟨S, hS, hSp⟩
  · rintro ⟨𝒮, h𝒮M, h𝒮Inf, h𝒮Inj, h𝒮Split⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨aleph1In M, hW1, (realize_isCardSuccF_omega (by simp) hW1).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨𝒮, h𝒮M, ?_, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT h𝒮M]
      intro S hS; exact (realize_isInfSubOmegaF (by simp) (hT h𝒮M hS)).mpr (h𝒮Inf S hS)
    · rw [realize_hasInjectionF hT h𝒮M (by simpa using hW1)]; simpa using h𝒮Inj
    · rw [realize_ball_of_transitive hT (by simpa using hPW)]
      intro A hAP
      rw [realize_imp, realize_isInfSubOmegaF (by simp) (hT hPW hAP),
        realize_bex_of_transitive hT (by simpa using h𝒮M)]
      intro hAInf
      obtain ⟨S, hS, hSp⟩ := h𝒮Split A hAP hAInf
      exact ⟨S, hS, (realize_splitsF (by simp) (by simpa using hT hPW hAP)
        ((TransitiveModel.mem_powersetIn hW).mp hAP).2).mpr hSp⟩

/-- Closed first-order sentence for `𝔭 = 𝔠`. -/
def pseudoIntersectionNumberEqContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (all ((ZFFormula.and (isOrdinal 0) (.not (hasInjectionF 1 0))).imp
        (all ((ZFFormula.and (hasInjectionF 0 1) (hasSFIPF 3 2 0)).imp
          (bex 2 (.and (isInfSubOmegaF 4 0) (ball 1 (almostSubsetF 5 1 0)))))))))))

theorem isSentence_pseudoIntersectionNumberEqContinuumSentence :
    pseudoIntersectionNumberEqContinuumSentence.IsSentence := rfl

theorem satisfies_pseudoIntersectionNumberEqContinuumSentence_iff
    {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M pseudoIntersectionNumberEqContinuumSentence ↔
      PseudoIntersectionNumberEqContinuumIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  unfold Satisfies pseudoIntersectionNumberEqContinuumSentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨pw, hpwM, hpw, h2⟩ := h1
    rw [realize_isPowersetF (by simpa using hW) hpwM] at hpw
    simp only [envCons_zero, envCons_succ] at hpw; subst hpw
    rw [realize_all] at h2
    intro κ hκM hκOrd hκLt ℱ hℱM hℱInj hSFIP
    have h3 := h2 κ hκM
    rw [realize_imp, realize_and, realize_isOrdinal hT hκM, realize_not,
      realize_hasInjectionF hT (by simpa using hPW) hκM, realize_all] at h3
    have h4 := h3 ⟨hκOrd, hκLt⟩ ℱ hℱM
    rw [realize_imp, realize_and, realize_hasInjectionF hT hℱM (by simpa using hκM),
      realize_hasSFIPF (by simp) (by simp) hℱM,
      realize_bex_of_transitive hT (by simpa using hPW)] at h4
    obtain ⟨P, hPP, hPBody⟩ := h4 ⟨hℱInj, hSFIP⟩
    rw [realize_and, realize_isInfSubOmegaF (by simp) (hT hPW hPP),
      realize_ball_of_transitive hT (by simpa using hℱM)] at hPBody
    refine ⟨P, hPP, hPBody.1, fun X hX => ?_⟩
    have hX' := hPBody.2 X hX
    rw [realize_almostSubsetF (by simp) (by simpa using hT hPW hPP)] at hX'; exact hX'
  · intro hP
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl, ?_⟩
    rw [realize_all]
    intro κ hκM
    rw [realize_imp, realize_and, realize_isOrdinal hT hκM, realize_not,
      realize_hasInjectionF hT (by simpa using hPW) hκM, realize_all]
    rintro ⟨hκOrd, hκLt⟩ ℱ hℱM
    rw [realize_imp, realize_and, realize_hasInjectionF hT hℱM (by simpa using hκM),
      realize_hasSFIPF (by simp) (by simp) hℱM,
      realize_bex_of_transitive hT (by simpa using hPW)]
    rintro ⟨hℱInj, hSFIP⟩
    obtain ⟨P, hPP, hPInf, hPAS⟩ := hP κ hκM hκOrd hκLt ℱ hℱM hℱInj hSFIP
    refine ⟨P, hPP, ?_⟩
    rw [realize_and, realize_isInfSubOmegaF (by simp) (hT hPW hPP),
      realize_ball_of_transitive hT (by simpa using hℱM)]
    exact ⟨hPInf, fun X hX =>
      (realize_almostSubsetF (by simp) (by simpa using hT hPW hPP)).mpr (hPAS X hX)⟩

/-- Closed first-order sentence for `MA(σ-centred)`. -/
def martinAxiomSigmaCentredSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (all (all (all
        ((ZFFormula.and (isForcingPosetF 2 1 0) (isSigmaCentredF 4 2 1)).imp
          (all ((ZFFormula.and (.not (hasInjectionF 4 0)) (ball 0 (isDenseF 4 3 0))).imp
            (.ex (.and (isFilterF 4 3 2 0) (ball 1 (bex 1 (.mem 0 1))))))))))))))

theorem isSentence_martinAxiomSigmaCentredSentence :
    martinAxiomSigmaCentredSentence.IsSentence := rfl

theorem satisfies_martinAxiomSigmaCentredSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M martinAxiomSigmaCentredSentence ↔ MartinAxiomSigmaCentredIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  unfold Satisfies martinAxiomSigmaCentredSentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨pw, hpwM, hpw, h2⟩ := h1
    rw [realize_isPowersetF (by simpa using hW) hpwM] at hpw
    simp only [envCons_zero, envCons_succ] at hpw; subst hpw
    intro poset hSig 𝒟 h𝒟M h𝒟Lt h𝒟Dense
    rw [realize_all] at h2; have h3 := h2 poset.P poset.P_mem
    rw [realize_all] at h3; have h4 := h3 poset.le poset.le_mem
    rw [realize_all] at h4; have h5 := h4 poset.one poset.one_mem
    rw [realize_imp, realize_and,
      realize_isForcingPosetF (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_isSigmaCentredF (by simp) (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_all] at h5
    have hPos : poset.one ∈ poset.P ∧ poset.le ⊆ ZFSet.prod poset.P poset.P ∧
        (∀ p ∈ poset.P, ZFSet.pair p p ∈ poset.le) ∧
        (∀ p q r, ZFSet.pair p q ∈ poset.le → ZFSet.pair q r ∈ poset.le →
          ZFSet.pair p r ∈ poset.le) ∧
        (∀ p ∈ poset.P, ZFSet.pair p poset.one ∈ poset.le) :=
      ⟨poset.one_mem_P, poset.le_subset, poset.le_refl,
        fun _ _ _ h1 h2 => poset.le_trans h1 h2, poset.le_one⟩
    have h6 := h5 ⟨hPos, hSig⟩ 𝒟 h𝒟M
    rw [realize_imp, realize_and, realize_not, realize_hasInjectionF hT (by simpa using hPW) h𝒟M,
      realize_ball_of_transitive hT h𝒟M, realize_ex] at h6
    have hDense' : ∀ D ∈ 𝒟, Realize M (isDenseF 4 3 0)
        (envCons D (envCons 𝒟 (envCons poset.one (envCons poset.le (envCons poset.P
          (envCons (TransitiveModel.powersetIn M ZFSet.omega)
            (envCons ZFSet.omega (fun _ => ∅)))))))) :=
      fun D hD => (realize_isDenseF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
        (hT h𝒟M hD)).mpr (h𝒟Dense D hD)
    obtain ⟨H, hHM, hHBody⟩ := h6 ⟨h𝒟Lt, hDense'⟩
    rw [realize_and, realize_isFilterF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
      hHM, realize_ball_of_transitive hT (by simpa using h𝒟M)] at hHBody
    refine ⟨H, hHM, hHBody.1.1, hHBody.1.2.1, hHBody.1.2.2.1, hHBody.1.2.2.2, fun D hD => ?_⟩
    have h7 := hHBody.2 D hD
    rw [realize_bex_of_transitive hT (by simpa using hHM)] at h7
    obtain ⟨p, hpH, hpD⟩ := h7
    exact ⟨p, hpH, by simpa using hpD⟩
  · intro hMA
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl, ?_⟩
    rw [realize_all]; intro P hPM
    rw [realize_all]; intro le hleM
    rw [realize_all]; intro one honeM
    rw [realize_imp, realize_and,
      realize_isForcingPosetF (by simpa using hPM) (by simpa using hleM),
      realize_isSigmaCentredF (by simp) (by simpa using hPM) (by simpa using hleM), realize_all]
    rintro ⟨⟨hOneP, hLeSub, hRefl, hTr, hOne⟩, hSig⟩ 𝒟 h𝒟M
    let poset : ForcingPoset M :=
      { P := P, le := le, one := one, P_mem := hPM, le_mem := hleM, one_mem := honeM,
        one_mem_P := hOneP, le_subset := hLeSub, le_refl := hRefl, le_trans := @hTr,
        le_one := hOne }
    rw [realize_imp, realize_and, realize_not, realize_hasInjectionF hT (by simpa using hPW) h𝒟M,
      realize_ball_of_transitive hT h𝒟M, realize_ex]
    rintro ⟨h𝒟Lt, h𝒟Dense⟩
    have hDense' : ∀ D ∈ 𝒟, poset.IsDense D := fun D hD =>
      (realize_isDenseF (by simpa using hPM) (by simpa using hleM) (hT h𝒟M hD)).mp (h𝒟Dense D hD)
    obtain ⟨H, hHM, hHSub, hHOne, hHUp, hHDir, hHMeet⟩ := hMA poset hSig 𝒟 h𝒟M h𝒟Lt hDense'
    refine ⟨H, hHM, ?_⟩
    rw [realize_and, realize_isFilterF (by simpa using hPM) (by simpa using hleM) hHM,
      realize_ball_of_transitive hT (by simpa using h𝒟M)]
    refine ⟨⟨hHSub, hHOne, hHUp, hHDir⟩, fun D hD => ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hHM)]
    obtain ⟨p, hpH, hpD⟩ := hHMeet D hD
    exact ⟨p, hpH, by simpa using hpD⟩

/-- Closed first-order sentence for `MA(ℵ₁)` (`MartinAxiomAleph1In`). -/
def martinAxiomAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (all (all (all
        ((ZFFormula.and (isForcingPosetF 2 1 0) (.and (isCCCF 4 2 1) (hasInjectionF 2 3))).imp
          (all ((ZFFormula.and (hasInjectionF 0 4) (ball 0 (isDenseF 4 3 0))).imp
            (.ex (.and (isFilterF 4 3 2 0) (ball 1 (bex 1 (.mem 0 1))))))))))))))

theorem isSentence_martinAxiomAleph1Sentence :
    martinAxiomAleph1Sentence.IsSentence := rfl

theorem satisfies_martinAxiomAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M martinAxiomAleph1Sentence ↔ MartinAxiomAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hW1 : aleph1In M ∈ M := aleph1In_mem
  unfold Satisfies martinAxiomAleph1Sentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, h1⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_ex] at h1
    obtain ⟨w1, hw1M, hw1, h2⟩ := h1
    rw [realize_isCardSuccF_omega (by simp) hw1M] at hw1; subst hw1
    intro poset hCCC hPInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
    rw [realize_all] at h2; have h3 := h2 poset.P poset.P_mem
    rw [realize_all] at h3; have h4 := h3 poset.le poset.le_mem
    rw [realize_all] at h4; have h5 := h4 poset.one poset.one_mem
    rw [realize_imp, realize_and, realize_and,
      realize_isForcingPosetF (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_isCCCF (by simp) (by simpa using poset.P_mem) (by simpa using poset.le_mem),
      realize_hasInjectionF hT (by simpa using poset.P_mem) (by simpa using hW1), realize_all] at h5
    have hPos : poset.one ∈ poset.P ∧ poset.le ⊆ ZFSet.prod poset.P poset.P ∧
        (∀ p ∈ poset.P, ZFSet.pair p p ∈ poset.le) ∧
        (∀ p q r, ZFSet.pair p q ∈ poset.le → ZFSet.pair q r ∈ poset.le →
          ZFSet.pair p r ∈ poset.le) ∧
        (∀ p ∈ poset.P, ZFSet.pair p poset.one ∈ poset.le) :=
      ⟨poset.one_mem_P, poset.le_subset, poset.le_refl,
        fun _ _ _ h1 h2 => poset.le_trans h1 h2, poset.le_one⟩
    have h6 := h5 ⟨hPos, hCCC, hPInj⟩ 𝒟 h𝒟M
    rw [realize_imp, realize_and, realize_hasInjectionF hT h𝒟M (by simpa using hW1),
      realize_ball_of_transitive hT h𝒟M, realize_ex] at h6
    have hDense' : ∀ D ∈ 𝒟, Realize M (isDenseF 4 3 0)
        (envCons D (envCons 𝒟 (envCons poset.one (envCons poset.le (envCons poset.P
          (envCons (aleph1In M) (envCons ZFSet.omega (fun _ => ∅)))))))) :=
      fun D hD => (realize_isDenseF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
        (hT h𝒟M hD)).mpr (h𝒟Dense D hD)
    obtain ⟨H, hHM, hHBody⟩ := h6 ⟨h𝒟Inj, hDense'⟩
    rw [realize_and, realize_isFilterF (by simpa using poset.P_mem) (by simpa using poset.le_mem)
      hHM, realize_ball_of_transitive hT (by simpa using h𝒟M)] at hHBody
    refine ⟨H, hHM, hHBody.1.1, hHBody.1.2.1, hHBody.1.2.2.1, hHBody.1.2.2.2, fun D hD => ?_⟩
    have h7 := hHBody.2 D hD
    rw [realize_bex_of_transitive hT (by simpa using hHM)] at h7
    obtain ⟨p, hpH, hpD⟩ := h7
    exact ⟨p, hpH, by simpa using hpD⟩
  · intro hMA
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, ?_⟩
    rw [realize_ex]
    refine ⟨aleph1In M, hW1, (realize_isCardSuccF_omega (by simp) hW1).mpr rfl, ?_⟩
    rw [realize_all]; intro P hPM
    rw [realize_all]; intro le hleM
    rw [realize_all]; intro one honeM
    rw [realize_imp, realize_and, realize_and,
      realize_isForcingPosetF (by simpa using hPM) (by simpa using hleM),
      realize_isCCCF (by simp) (by simpa using hPM) (by simpa using hleM),
      realize_hasInjectionF hT (by simpa using hPM) (by simpa using hW1), realize_all]
    rintro ⟨⟨hOneP, hLeSub, hRefl, hTr, hOne⟩, hCCC, hPInj⟩ 𝒟 h𝒟M
    let poset : ForcingPoset M :=
      { P := P, le := le, one := one, P_mem := hPM, le_mem := hleM, one_mem := honeM,
        one_mem_P := hOneP, le_subset := hLeSub, le_refl := hRefl, le_trans := @hTr,
        le_one := hOne }
    rw [realize_imp, realize_and, realize_hasInjectionF hT h𝒟M (by simpa using hW1),
      realize_ball_of_transitive hT h𝒟M, realize_ex]
    rintro ⟨h𝒟Inj, h𝒟Dense⟩
    have hDense' : ∀ D ∈ 𝒟, poset.IsDense D := fun D hD =>
      (realize_isDenseF (by simpa using hPM) (by simpa using hleM) (hT h𝒟M hD)).mp (h𝒟Dense D hD)
    obtain ⟨H, hHM, hHSub, hHOne, hHUp, hHDir, hHMeet⟩ := hMA poset hCCC hPInj 𝒟 h𝒟M h𝒟Inj hDense'
    refine ⟨H, hHM, ?_⟩
    rw [realize_and, realize_isFilterF (by simpa using hPM) (by simpa using hleM) hHM,
      realize_ball_of_transitive hT (by simpa using h𝒟M)]
    refine ⟨⟨hHSub, hHOne, hHUp, hHDir⟩, fun D hD => ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hHM)]
    obtain ⟨p, hpH, hpD⟩ := hHMeet D hD
    exact ⟨p, hpH, by simpa using hpD⟩

/-! ### Full Syntactic ZFC Independence for All Four Axioms -/

-- 13. `𝔰 = ℵ₁`
theorem not_provable_zfc_splittingNumberEqAleph1 :
    ¬ Provable zfcTheory splittingNumberEqAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h, _⟩ := exists_ctm_model4_batch2_axioms.{0}
    ⟨M, fun hsat => h (satisfies_splittingNumberEqAleph1Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_splittingNumberEqAleph1 :
    ¬ Provable zfcTheory (.not splittingNumberEqAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h, _⟩ := exists_ctm_model1_batch2_axioms.{0}
    ⟨M, satisfies_splittingNumberEqAleph1Sentence_iff.mpr h⟩

/-- `𝔰 = ℵ₁` is independent of `ZFC`. -/
theorem splittingNumberEqAleph1_independent_of_zfc :
    ¬ Provable zfcTheory splittingNumberEqAleph1Sentence ∧
    ¬ Provable zfcTheory (.not splittingNumberEqAleph1Sentence) :=
  ⟨not_provable_zfc_splittingNumberEqAleph1, not_provable_zfc_not_splittingNumberEqAleph1⟩

-- 14. `𝔭 = 𝔠`
theorem not_provable_zfc_pseudoIntersectionNumberEqContinuum :
    ¬ Provable zfcTheory pseudoIntersectionNumberEqContinuumSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, h, _⟩ := exists_ctm_model2_batch2_axioms.{0}
    ⟨M, fun hsat => h (satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_pseudoIntersectionNumberEqContinuum :
    ¬ Provable zfcTheory (.not pseudoIntersectionNumberEqContinuumSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, _, h, _⟩ := exists_ctm_model1_batch2_axioms.{0}
    ⟨M, satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mpr h⟩

/-- `𝔭 = 𝔠` is independent of `ZFC`. -/
theorem pseudoIntersectionNumberEqContinuum_independent_of_zfc :
    ¬ Provable zfcTheory pseudoIntersectionNumberEqContinuumSentence ∧
    ¬ Provable zfcTheory (.not pseudoIntersectionNumberEqContinuumSentence) :=
  ⟨not_provable_zfc_pseudoIntersectionNumberEqContinuum,
   not_provable_zfc_not_pseudoIntersectionNumberEqContinuum⟩

-- 15. `MA(σ-centred)`
theorem not_provable_zfc_martinAxiomSigmaCentred :
    ¬ Provable zfcTheory martinAxiomSigmaCentredSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, _, h, _⟩ := exists_ctm_model2_batch2_axioms.{0}
    ⟨M, fun hsat => h (satisfies_martinAxiomSigmaCentredSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_martinAxiomSigmaCentred :
    ¬ Provable zfcTheory (.not martinAxiomSigmaCentredSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, _, _, h, _⟩ := exists_ctm_model1_batch2_axioms.{0}
    ⟨M, satisfies_martinAxiomSigmaCentredSentence_iff.mpr h⟩

/-- `MA(σ-centred)` is independent of `ZFC`. -/
theorem martinAxiomSigmaCentred_independent_of_zfc :
    ¬ Provable zfcTheory martinAxiomSigmaCentredSentence ∧
    ¬ Provable zfcTheory (.not martinAxiomSigmaCentredSentence) :=
  ⟨not_provable_zfc_martinAxiomSigmaCentred, not_provable_zfc_not_martinAxiomSigmaCentred⟩

-- 16. `MA(ℵ₁)`
theorem not_provable_zfc_martinAxiomAleph1 :
    ¬ Provable zfcTheory martinAxiomAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, _, _, h⟩ := exists_ctm_model1_batch2_axioms.{0}
    ⟨M, fun hsat => h (satisfies_martinAxiomAleph1Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_martinAxiomAleph1 :
    ¬ Provable zfcTheory (.not martinAxiomAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, _, _, _, h⟩ := exists_ctm_model4_batch2_axioms.{0}
    ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr h⟩

/-- `MA(ℵ₁)` is independent of `ZFC`. -/
theorem martinAxiomAleph1_independent_of_zfc :
    ¬ Provable zfcTheory martinAxiomAleph1Sentence ∧
    ¬ Provable zfcTheory (.not martinAxiomAleph1Sentence) :=
  ⟨not_provable_zfc_martinAxiomAleph1, not_provable_zfc_not_martinAxiomAleph1⟩

end Batch2SentencesAndIndependence

section Models5aAnd5b

/-- **Model 5a (`L[Add(ω₁, ℵ_{ω+1})]`)**: a countable transitive model of ZFC satisfying `CH`,
`¬ (ℵ_ω ≤ 𝔠)`, `ℵ_ω ≤ 2^𝔠` (separating `2^𝔠` from `𝔠`), a normal binary Souslin tree, `𝔰 = ℵ₁`,
`𝔭 = 𝔠`, `MA(σ-centred)`, `¬ (2^{ℵ₁} = 𝔠)`, and `¬ MA(ℵ₁)`. -/
theorem exists_ctm_model5a_ch_large_power :
    ∃ M : CTM.{u},
      CHIn M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  let κ := cardSuccIn M₀.carrier (alephOmegaIn M₀.carrier)
  have hκM : κ ∈ M₀.carrier := cardSuccIn_mem (M := M₀.carrier) alephOmegaIn_mem
  let poset := addOmega1Poset M₀.carrier κ hκM
  have hClosed : IsCountablyClosedIn M₀.carrier poset := addOmega1Poset_isCountablyClosed hκM
  have hcc : HasAleph2CC M₀.carrier poset := addOmega1Poset_aleph2_cc_of_ch hCH₀ hκM
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let M5a := M₀.extend poset hG
  have hCH : CHIn M5a.carrier := countablyClosed_preserves_chIn M₀ poset hClosed hG hCH₀
  have hST : ExistsBinarySouslinTreeIn M5a.carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      countablyClosed_preserves_souslin_tree M₀ poset hClosed hG hT₀M hT₀⟩
  have hAωEq : alephOmegaIn M5a.carrier = alephOmegaIn M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephOmega M₀ poset hClosed hcc hG
  have hκToPow1 := addOmega1Poset_adds_kappa_subsets M₀ hκM hG
  have hPowGe : PowerContinuumGeAlephOmegaIn M5a.carrier := by
    have : TransitiveModel M5a.carrier := M5a.model
    have hAωSubκ : alephOmegaIn M5a.carrier ⊆ κ := by
      rw [hAωEq]
      have : TransitiveModel M₀.carrier := M₀.model
      exact (isOrdinal_cardSuccIn alephOmegaIn_mem).isTransitive _
        (mem_cardSuccIn_of_isOrdinal alephOmegaIn_mem isOrdinal_alephOmegaIn)
    have h1ToPowW : HasInjectionIn M5a.carrier (aleph1In M5a.carrier)
        (TransitiveModel.powersetIn M5a.carrier ZFSet.omega) :=
      hasInjectionIn_cardSuccIn_powersetIn TransitiveModel.omega_mem
    have hPow1ToPPW : HasInjectionIn M5a.carrier
        (TransitiveModel.powersetIn M5a.carrier (aleph1In M5a.carrier))
        (TransitiveModel.powersetIn M5a.carrier
          (TransitiveModel.powersetIn M5a.carrier ZFSet.omega)) :=
      hasInjectionIn_powersetIn_of_hasInjectionIn aleph1In_mem
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) h1ToPowW
    exact hasInjectionIn_trans alephOmegaIn_mem (subset_genericExtension poset hG.one_mem hκM)
      (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
      (hasInjectionIn_of_subset alephOmegaIn_mem hAωSubκ)
      (hasInjectionIn_trans (subset_genericExtension poset hG.one_mem hκM)
        (TransitiveModel.powersetIn_mem aleph1In_mem)
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        hκToPow1 hPow1ToPPW)
  exact ⟨M5a, hCH,
    chIn_implies_not_continuumGeAlephOmegaIn hCH,
    hPowGe, hST,
    chIn_implies_splittingNumberEqAleph1In hCH,
    chIn_implies_pseudoIntersectionNumberEqContinuumIn hCH,
    chIn_implies_martinAxiomSigmaCentredIn hCH,
    chIn_implies_not_powerAleph1EqContinuumIn hCH,
    chIn_implies_not_martinAxiomAleph1In hCH⟩

/-- **Model 5b (`L[Add(ω₁, ℵ₃)][Add(ω, ω₂)]`)**: two-step forcing over `L` yielding a countable
transitive model of ZFC with a normal binary Souslin tree, `𝔰 = ℵ₁`, `¬ CH`, `𝔠 = ℵ₂`,
`¬ (2^{ℵ₁} = 𝔠)` (since `ℵ₃ ≤ 2^{ℵ₁}`), `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, `¬ (𝔱 = 𝔠)`, `¬ (𝔭 = 𝔠)`,
`¬ MA(σ-centred)`, and `¬ MA(ℵ₁)`. -/
theorem exists_ctm_model5b_st_s1_large_2aleph1 :
    ∃ M : CTM.{u},
      ExistsBinarySouslinTreeIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  -- Step 1: force over `L` with `Add(ω₁, ℵ₃)` to get `M₁ ⊨ CH + ST + (ℵ₃ ↪ 𝒫(ω₁))`.
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  let pos1 := addOmega1Poset M₀.carrier (aleph3In M₀.carrier) (aleph3In_mem (M := M₀.carrier))
  have hClosed₁ : IsCountablyClosedIn M₀.carrier pos1 :=
    addOmega1Poset_isCountablyClosed (aleph3In_mem (M := M₀.carrier))
  have hcc₁ : HasAleph2CC M₀.carrier pos1 :=
    addOmega1Poset_aleph2_cc_of_ch hCH₀ (aleph3In_mem (M := M₀.carrier))
  obtain ⟨G₁, hG₁, _⟩ := exists_generic M₀ pos1 pos1.one_mem_P
  let M₁ := M₀.extend pos1 hG₁
  have hCH₁ : CHIn M₁.carrier := countablyClosed_preserves_chIn M₀ pos1 hClosed₁ hG₁ hCH₀
  have hT₁M : T₀ ∈ M₁.carrier := subset_genericExtension pos1 hG₁.one_mem hT₀M
  have hT₁ : IsBinarySouslinTreeIn M₁.carrier T₀ :=
    countablyClosed_preserves_souslin_tree M₀ pos1 hClosed₁ hG₁ hT₀M hT₀
  have h3Eq₁ : aleph3In M₁.carrier = aleph3In M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M₀ pos1 hClosed₁ hcc₁ hG₁ 3
  have h3ToPow1₁ : HasInjectionIn M₁.carrier (aleph3In M₁.carrier)
      (TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier)) := by
    rw [h3Eq₁]; exact addOmega1Poset_adds_kappa_subsets M₀ (aleph3In_mem (M := M₀.carrier)) hG₁
  -- Step 2: force over `M₁` with `Add(ω, ω₂^{M₁})` to get `M₂`.
  let pos2 := cohenPoset M₁.carrier (aleph2In M₁.carrier) (aleph2In_mem (M := M₁.carrier))
  have hccc₂ : HasCCC M₁.carrier pos2 := cohenPoset_hasCCC (M := M₁.carrier) aleph2In_mem
  obtain ⟨Tw₁, hTw₁M, hTw₁⟩ := chIn_implies_towerNumberEqAleph1In hCH₁
  obtain ⟨G₂, hG₂, _⟩ := exists_generic M₁ pos2 pos2.one_mem_P
  let M₂ := M₁.extend pos2 hG₂
  have h1Eq₂ : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ pos2 hccc₂ hG₂
  have h2Eq₂ : aleph2In M₂.carrier = aleph2In M₁.carrier := ccc_aleph2In_eq M₁ pos2 hccc₂ hG₂
  have h3Eq₂ : aleph3In M₂.carrier = aleph3In M₁.carrier := ccc_alephNatIn_eq M₁ pos2 hccc₂ hG₂ 3
  have hST₂ : ExistsBinarySouslinTreeIn M₂.carrier :=
    ⟨T₀, subset_genericExtension pos2 hG₂.one_mem hT₁M,
      cohenPoset_preserves_binarySouslinTree M₁ aleph2In_mem hG₂ hT₁M hT₁⟩
  have hS1₂ : SplittingNumberEqAleph1In M₂.carrier :=
    cohenPoset_preserves_splitting_aleph1 M₁ hCH₁ aleph2In_mem hG₂
  have hC2₂ : ContinuumEqAleph2In M₂.carrier :=
    cohenPoset_aleph2_continuumEqAleph2_of_ch M₁ hCH₁ hG₂
  have hNotCH₂ : ¬ CHIn M₂.carrier := continuumEqAleph2In_implies_not_chIn hC2₂
  have hB1₂ : BoundingNumberEqAleph1In M₂.carrier :=
    cohenPoset_preserves_boundingNumberEqAleph1 M₁ hCH₁ aleph2In_mem hG₂
  have hT1₂ : TowerNumberEqAleph1In M₂.carrier :=
    ⟨Tw₁, subset_genericExtension pos2 hG₂.one_mem hTw₁M,
      cohenPoset_preserves_omega1_tower M₁ aleph2In_mem hG₂ hTw₁M hTw₁⟩
  have hNotTC₂ : ¬ TowerNumberEqContinuumIn M₂.carrier :=
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH₂ hT1₂
  have hNotPC₂ : ¬ PseudoIntersectionNumberEqContinuumIn M₂.carrier :=
    fun hPC => hNotTC₂ (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  have hNotP1₂ : ¬ PowerAleph1EqContinuumIn M₂.carrier := by
    intro hP1
    obtain ⟨f, hfM₁, hfInj⟩ := h3ToPow1₁
    have hPowSub : TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier) ⊆
        TransitiveModel.powersetIn M₂.carrier (aleph1In M₂.carrier) := fun S hS => by
      have : TransitiveModel M₁.carrier := M₁.model
      have : TransitiveModel M₂.carrier := M₂.model
      obtain ⟨hSM₁, hSSub⟩ := (TransitiveModel.mem_powersetIn aleph1In_mem).mp hS
      exact (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
        ⟨subset_genericExtension pos2 hG₂.one_mem hSM₁, h1Eq₂.symm ▸ hSSub⟩
    have : TransitiveModel M₂.carrier := M₂.model
    have h3ToPow1₂ : HasInjectionIn M₂.carrier (aleph3In M₂.carrier)
        (TransitiveModel.powersetIn M₂.carrier (aleph1In M₂.carrier)) :=
      hasInjectionIn_trans aleph3In_mem
        (subset_genericExtension pos2 hG₂.one_mem
          (TransitiveModel.powersetIn_mem (M := M₁.carrier) aleph1In_mem))
        (TransitiveModel.powersetIn_mem aleph1In_mem)
        ⟨f, subset_genericExtension pos2 hG₂.one_mem hfM₁, by rw [h3Eq₂]; exact hfInj⟩
        (hasInjectionIn_of_subset
          (subset_genericExtension pos2 hG₂.one_mem
            (TransitiveModel.powersetIn_mem (M := M₁.carrier) aleph1In_mem)) hPowSub)
    have h3To2 : HasInjectionIn M₂.carrier (aleph3In M₂.carrier) (aleph2In M₂.carrier) :=
      hasInjectionIn_trans aleph3In_mem (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
        h3ToPow1₂
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem)
          (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hP1 hC2₂.2)
    exact not_hasInjectionIn_cardSuccIn aleph2In_mem h3To2
  exact ⟨M₂, hST₂, hS1₂, hNotCH₂, hC2₂, hNotP1₂, hB1₂, hT1₂, hNotTC₂, hNotPC₂,
    fun hMA =>
      hNotPC₂ (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1₂⟩

end Models5aAnd5b

end TopologyByExample.Forcing
