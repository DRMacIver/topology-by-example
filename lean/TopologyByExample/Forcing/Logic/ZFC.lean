/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Omega
public import TopologyByExample.Forcing.Logic.Provable

/-!
# The theory ZFC

The axioms and schemes of ZFC as a set `zfcTheory` of sentences. Every transitive model in the sense
of `TransitiveModel` satisfies all of them. So a sentence which fails in some countable transitive
model is not provable in ZFC.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Axiom of Extensionality: `∀ x ∀ y, (∀ z, z ∈ x ↔ z ∈ y) → x = y`. -/
def zfcExtensionality : ZFFormula :=
  all (all ((all ((ZFFormula.mem 0 2).iff (.mem 0 1))).imp (.eq 1 0)))

/-- Axiom of Foundation (Regularity): `∀ x, (∃ y, y ∈ x) → ∃ y ∈ x, ¬ ∃ z ∈ x, z ∈ y`. -/
def zfcFoundation : ZFFormula :=
  all ((ZFFormula.ex (.mem 0 1)).imp (bex 0 (.not (bex 1 (.mem 0 1)))))

/-- Axiom of Pairing: `∀ x ∀ y ∃ u, u = {x, y}`. -/
def zfcPairing : ZFFormula :=
  all (all (.ex (isUPair 2 1 0)))

/-- Axiom of Union: `∀ x ∃ u, u = ⋃₀ x`. -/
def zfcUnion : ZFFormula :=
  all (.ex (.and (ball 1 (ball 0 (.mem 0 2))) (ball 0 (bex 2 (.mem 1 0)))))

/-- Axiom of Infinity: `∃ ω, isOmega ω`. -/
def zfcInfinity : ZFFormula :=
  .ex (isOmega 0)

/-- Axiom of Powerset: `∀ x ∃ p ∀ y, y ∈ p ↔ y ⊆ x`. -/
def zfcPowerset : ZFFormula :=
  all (.ex (all ((ZFFormula.mem 0 1).iff (subset 0 2))))

/-- Axiom Schema of Separation for a formula `φ` with `φ.freeBound ≤ n + 1`:
`∀ p₁ … p_n ∀ a ∃ b ∀ x, x ∈ b ↔ x ∈ a ∧ φ(x, p₁, …, p_n)`. -/
def zfcSeparation (φ : ZFFormula) (n : ℕ) : ZFFormula :=
  allN n (all (.ex (all ((ZFFormula.mem 0 1).iff
    (.and (.mem 0 2) (φ.reindex (fun | 0 => 0 | k + 1 => k + 3)))))))

/-- Axiom Schema of Collection for a formula `φ` with `φ.freeBound ≤ n + 2`:
`∀ p₁ … p_n ∀ a, (∀ x ∈ a, ∃ y, φ(x, y, p⃗)) → ∃ b, ∀ x ∈ a, ∃ y ∈ b, φ(x, y, p⃗)`. -/
def zfcCollection (φ : ZFFormula) (n : ℕ) : ZFFormula :=
  allN n (all ((ball 0 (.ex (φ.reindex (fun | 0 => 1 | 1 => 0 | k + 2 => k + 3)))).imp
    (.ex (ball 1 (bex 1 (φ.reindex (fun | 0 => 1 | 1 => 0 | k + 2 => k + 4)))))))

/-- Axiom of Choice (well-ordering / ordinal surjection form):
`∀ a ∃ α, isOrdinal α ∧ ∃ f, isFunc α a f ∧ ∀ y ∈ a, ∃ ξ ∈ α, (ξ, y) ∈ f`. -/
def zfcChoice : ZFFormula :=
  all (.ex (.and (isOrdinal 0)
    (.ex (.and (isFunc 1 2 0) (ball 2 (bex 2 (bex 2 (isPair 1 2 0))))))))

/-- The first-order theory `ZFC` as a set of closed `ZFFormula` sentences. -/
def zfcTheory : Set ZFFormula :=
  { zfcExtensionality, zfcFoundation, zfcPairing, zfcUnion, zfcInfinity, zfcPowerset, zfcChoice } ∪
  { ψ | ∃ (φ : ZFFormula) (n : ℕ), φ.freeBound ≤ n + 1 ∧ ψ = zfcSeparation φ n } ∪
  { ψ | ∃ (φ : ZFFormula) (n : ℕ), φ.freeBound ≤ n + 2 ∧ ψ = zfcCollection φ n }

theorem isSentence_zfcSeparation {φ : ZFFormula} {n : ℕ} (hφ : φ.freeBound ≤ n + 1) :
    (zfcSeparation φ n).IsSentence := by
  unfold IsSentence zfcSeparation
  rw [freeBound_allN]
  have hr : (φ.reindex (fun | 0 => 0 | k + 1 => k + 3)).freeBound ≤ n + 3 :=
    freeBound_reindex_le hφ fun i hi => by
      cases i with
      | zero => dsimp only; omega
      | succ k => dsimp only; omega
  simp only [ZFFormula.all, ZFFormula.iff, ZFFormula.imp, freeBound]
  omega

theorem isSentence_zfcCollection {φ : ZFFormula} {n : ℕ} (hφ : φ.freeBound ≤ n + 2) :
    (zfcCollection φ n).IsSentence := by
  unfold IsSentence zfcCollection
  rw [freeBound_allN]
  have hr1 : (φ.reindex (fun | 0 => 1 | 1 => 0 | k + 2 => k + 3)).freeBound ≤ n + 3 :=
    freeBound_reindex_le hφ fun i hi => by
      rcases i with _ | _ | k <;> dsimp only <;> omega
  have hr2 : (φ.reindex (fun | 0 => 1 | 1 => 0 | k + 2 => k + 4)).freeBound ≤ n + 4 :=
    freeBound_reindex_le hφ fun i hi => by
      rcases i with _ | _ | k <;> dsimp only <;> omega
  simp only [ZFFormula.all, ZFFormula.imp, ZFFormula.ball, ZFFormula.bex, freeBound]
  omega

theorem isSentence_zfcTheory : ∀ ψ ∈ zfcTheory, ψ.IsSentence := by
  intro ψ hψ
  rcases hψ with (hfin | ⟨φ, n, hφ, rfl⟩) | ⟨φ, n, hφ, rfl⟩
  · rcases hfin with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> rfl
  · exact isSentence_zfcSeparation hφ
  · exact isSentence_zfcCollection hφ

/-- Helper: `Realize M (allN n ψ) ρ` iff `Realize M ψ ρ'` for every `n`-step `envCons` extension
`ρ'` of `ρ` with values in `M`. -/
private theorem realize_allN_of_forall {M : Set ZFSet.{u}} (n : ℕ) (ψ : ZFFormula)
    (ρ : ℕ → ZFSet.{u}) (hρ : ∀ i, ρ i ∈ M)
    (h : ∀ σ : ℕ → ZFSet.{u}, (∀ i, σ i ∈ M) → Realize M ψ σ) :
    Realize M (allN n ψ) ρ := by
  induction n generalizing ρ with
  | zero => exact h ρ hρ
  | succ n ih =>
    rw [allN, realize_all]
    intro x hxM
    exact ih (envCons x ρ) (fun | 0 => hxM | i + 1 => hρ i)

/-- Every transitive model `M` satisfies every axiom of `zfcTheory`. -/
theorem satisfies_zfcTheory {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∀ ψ ∈ zfcTheory, Satisfies M ψ := by
  have hTrans := TransitiveModel.trans (M := M)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  intro ψ hψ
  rcases hψ with (hfin | ⟨φ, n, _, rfl⟩) | ⟨φ, n, _, rfl⟩
  · rcases hfin with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    · -- Extensionality
      unfold Satisfies zfcExtensionality
      simp only [realize_all, realize_imp, realize_iff, realize_mem, realize_eq,
        envCons_zero, envCons_succ]
      intro x hxM y hyM hiff
      ext z
      exact ⟨fun hzx => (hiff z (hTrans hxM hzx)).mp hzx,
        fun hzy => (hiff z (hTrans hyM hzy)).mpr hzy⟩
    · -- Foundation
      unfold Satisfies zfcFoundation
      rw [realize_all]
      intro x hxM
      rw [realize_imp, realize_ex, realize_bex_of_transitive hTrans hxM]
      rintro ⟨y₀, _, hy₀x⟩
      let S : Set Ordinal.{u} := { α | ∃ y ∈ x, α = y.rank }
      have hSne : S.Nonempty := ⟨y₀.rank, y₀, hy₀x, rfl⟩
      obtain ⟨y, hyx, hyr⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      refine ⟨y, hyx, ?_⟩
      rw [realize_not, realize_bex_of_transitive hTrans (by simpa using hxM)]
      rintro ⟨z, hzx, hzy⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨z, hzx, rfl⟩ (hyr ▸ ZFSet.rank_lt_of_mem hzy)
    · -- Pairing
      unfold Satisfies zfcPairing
      simp only [realize_all, realize_ex]
      intro x hxM y hyM
      refine ⟨{x, y}, TransitiveModel.upair_mem hxM hyM, ?_⟩
      exact (realize_isUPair hTrans (TransitiveModel.upair_mem hxM hyM)).mpr rfl
    · -- Union
      unfold Satisfies zfcUnion
      rw [realize_all]
      intro x hxM
      rw [realize_ex]
      refine ⟨ZFSet.sUnion x, TransitiveModel.sUnion_mem hxM, ?_⟩
      rw [realize_and, realize_ball_of_transitive hTrans (by simpa using hxM),
        realize_ball_of_transitive hTrans (TransitiveModel.sUnion_mem hxM)]
      refine ⟨fun w hwx => ?_, fun z hz => ?_⟩
      · rw [realize_ball_of_transitive hTrans (hTrans hxM hwx)]
        intro z hzw
        exact ZFSet.mem_sUnion.mpr ⟨w, hwx, hzw⟩
      · rw [realize_bex_of_transitive hTrans (by simpa using hxM)]
        exact ZFSet.mem_sUnion.mp hz
    · -- Infinity
      unfold Satisfies zfcInfinity
      rw [realize_ex]
      exact ⟨ZFSet.omega, TransitiveModel.omega_mem,
        (realize_isOmega_iff hTrans TransitiveModel.omega_mem).mpr rfl⟩
    · -- Powerset
      unfold Satisfies zfcPowerset
      rw [realize_all]
      intro x hxM
      rw [realize_ex]
      obtain ⟨p, hpM, hp⟩ := TransitiveModel.powerset hxM
      refine ⟨p, hpM, ?_⟩
      rw [realize_all]
      intro y hyM
      rw [realize_iff, realize_mem, realize_subset hTrans hyM]
      simp only [envCons_zero, envCons_succ, hp]
      exact ⟨And.right, fun hsub => ⟨hyM, hsub⟩⟩
    · -- Choice
      unfold Satisfies zfcChoice
      rw [realize_all]
      intro a haM
      obtain ⟨α, hαM, hαOrd, f, hfM, hfFunc, hfSurj⟩ := TransitiveModel.choice haM
      refine ⟨α, hαM, (realize_isOrdinal hTrans hαM).mpr hαOrd,
        f, hfM, (realize_isFunc hTrans hαM haM hfM).mpr hfFunc, ?_⟩
      rw [realize_ball_of_transitive hTrans (by simpa using haM)]
      intro y hy
      rw [realize_bex_of_transitive hTrans (by simpa using hαM)]
      obtain ⟨ξ, hξα, hξy⟩ := hfSurj y hy
      refine ⟨ξ, hξα, ?_⟩
      rw [realize_bex_of_transitive hTrans (by simpa using hfM)]
      exact ⟨ZFSet.pair ξ y, hξy, (realize_isPair hTrans (hTrans hfM hξy)).mpr rfl⟩
  · -- Separation schema
    unfold Satisfies zfcSeparation
    refine realize_allN_of_forall n _ _ (fun _ => h0M) fun σ hσ => ?_
    rw [realize_all]
    intro a haM
    rw [realize_ex]
    obtain ⟨b, hbM, hb⟩ := TransitiveModel.separation φ σ hσ a haM
    refine ⟨b, hbM, ?_⟩
    rw [realize_all]
    intro x hxM
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex]
    simp only [envCons_zero, envCons_succ, hb]
    refine and_congr_right fun _ => realize_congr fun i _ => ?_
    cases i <;> rfl
  · -- Collection schema
    unfold Satisfies zfcCollection
    refine realize_allN_of_forall n _ _ (fun _ => h0M) fun σ hσ => ?_
    rw [realize_all]
    intro a haM
    rw [realize_imp, realize_ball_of_transitive hTrans haM, realize_ex]
    intro hprem
    have hex : ∀ x ∈ a, ∃ y ∈ M, Realize M φ (envCons x (envCons y σ)) := by
      intro x hx
      obtain ⟨y, hyM, hxy⟩ := hprem x hx
      rw [realize_reindex] at hxy
      exact ⟨y, hyM, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hxy⟩
    obtain ⟨b, hbM, hb⟩ := TransitiveModel.collection φ σ hσ a haM hex
    refine ⟨b, hbM, ?_⟩
    rw [realize_ball_of_transitive hTrans (by simpa using haM)]
    intro x hx
    rw [realize_bex_of_transitive hTrans (by simpa using hbM)]
    obtain ⟨y, hyb, hxy⟩ := hb x hx
    refine ⟨y, hyb, ?_⟩
    rw [realize_reindex]
    exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hxy

/-! ### Unprovability from countable transitive models -/

/-- If a closed sentence `φ` fails in some countable transitive model of ZFC, then `ZFC` does not
prove `φ`. -/
theorem not_provable_zfc_of_ctm {φ : ZFFormula}
    (h : ∃ M : CTM.{0}, ¬ Satisfies M.carrier φ) :
    ¬ Provable zfcTheory φ := by
  intro hprov
  obtain ⟨M, hnot⟩ := h
  exact hnot (hprov.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory)

/-- If a closed sentence `φ` holds in some countable transitive model of ZFC, then `ZFC` does not
prove `¬ φ` (i.e., `φ` is consistent with `ZFC`). -/
theorem not_provable_zfc_not_of_ctm {φ : ZFFormula}
    (h : ∃ M : CTM.{0}, Satisfies M.carrier φ) :
    ¬ Provable zfcTheory (.not φ) := by
  intro hprov
  obtain ⟨M, hsat⟩ := h
  exact (hprov.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory) hsat

end TopologyByExample.Forcing
