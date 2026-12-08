/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.Cohen
public import TopologyByExample.Forcing.Examples.Collapse

/-!
# First-Order Soundness and Syntactic Independence of `CH` from `ZFC`

This file connects our semantic models of ZFC (`CTM`, Cohen forcing for `¬ CH`, and `σ`-closed
collapse forcing for `CH`) to syntactic unprovability in first-order logic with equality:

* `Provable T φ`: a Hilbert-style first-order deduction system over `ZFFormula` (with modus ponens,
  complete classical propositional axioms, de Bruijn existential introduction/elimination, and
  equality axioms for `=` and `∈`).
* `Provable.sound`: soundness of `Provable` with respect to Tarski satisfaction `Realize M`.
* `zfcTheory : Set ZFFormula`: the first-order sentences of ZFC (Extensionality, Foundation,
  Pairing, Union, Infinity, Powerset, Separation schema, Collection schema, Choice).
* `satisfies_zfcTheory`: every `[TransitiveModel M]` satisfies every sentence in `zfcTheory`.
* `chSentence : ZFFormula`: the closed first-order sentence expressing the Continuum Hypothesis,
  proved equivalent to `CHIn M` in every `[TransitiveModel M]`.
* `ch_independent_of_zfc`:
  `¬ Provable zfcTheory chSentence ∧ ¬ Provable zfcTheory (.not chSentence)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### Substitution, Shifting, and Free-Variable Bounds -/

/-- Substitute variable `k` for variable `0`, shifting all higher free variables down by `1`. -/
def ZFFormula.subst0 (k : ℕ) (φ : ZFFormula) : ZFFormula :=
  φ.reindex (fun | 0 => k | n + 1 => n)

theorem realize_subst0 {M : Set ZFSet.{u}} (k : ℕ) (φ : ZFFormula) (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.subst0 k) ρ ↔ Realize M φ (envCons (ρ k) ρ) := by
  unfold ZFFormula.subst0
  rw [realize_reindex]
  refine realize_congr fun i _ => ?_
  cases i <;> rfl

theorem realize_shift_one {M : Set ZFSet.{u}} (φ : ZFFormula) (x : ZFSet.{u})
    (ρ : ℕ → ZFSet.{u}) :
    Realize M (φ.shift 1) (envCons x ρ) ↔ Realize M φ ρ := by
  unfold ZFFormula.shift
  rw [realize_reindex]
  refine realize_congr fun i _ => rfl

/-- `Realize M φ ρ` depends only on the values of `ρ` at indices `< φ.freeBound`. -/
theorem realize_congr_freeBound {M : Set ZFSet.{u}} {φ : ZFFormula} {ρ₁ ρ₂ : ℕ → ZFSet.{u}}
    (h : ∀ i < φ.freeBound, ρ₁ i = ρ₂ i) :
    Realize M φ ρ₁ ↔ Realize M φ ρ₂ := by
  induction φ generalizing ρ₁ ρ₂ with
  | mem i j =>
    have hi : i < max (i + 1) (j + 1) := lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_left _ _)
    have hj : j < max (i + 1) (j + 1) := lt_of_lt_of_le (Nat.lt_succ_self j) (le_max_right _ _)
    simp only [realize_mem, h i hi, h j hj]
  | eq i j =>
    have hi : i < max (i + 1) (j + 1) := lt_of_lt_of_le (Nat.lt_succ_self i) (le_max_left _ _)
    have hj : j < max (i + 1) (j + 1) := lt_of_lt_of_le (Nat.lt_succ_self j) (le_max_right _ _)
    simp only [realize_eq, h i hi, h j hj]
  | not φ ih =>
    exact not_congr (ih h)
  | and φ ψ ih₁ ih₂ =>
    refine and_congr (ih₁ fun i hi => h i (lt_of_lt_of_le hi (le_max_left _ _)))
      (ih₂ fun i hi => h i (lt_of_lt_of_le hi (le_max_right _ _)))
  | ex φ ih =>
    refine exists_congr fun x => and_congr_right fun _ => ih fun i hi => ?_
    cases i with
    | zero => rfl
    | succ i =>
      exact h i (by simp only [freeBound]; omega)

/-- For a closed sentence `φ`, `Realize M φ ρ` is independent of the assignment `ρ`. -/
theorem realize_iff_satisfies_of_isSentence {M : Set ZFSet.{u}} {φ : ZFFormula}
    (h : φ.IsSentence) (ρ : ℕ → ZFSet.{u}) :
    Realize M φ ρ ↔ Satisfies M φ :=
  realize_congr_freeBound fun i hi => (Nat.not_lt_zero i (h ▸ hi)).elim

theorem freeBound_reindex_le {φ : ZFFormula} {f : ℕ → ℕ} {m k : ℕ}
    (hφ : φ.freeBound ≤ m) (hf : ∀ i < m, f i < k) :
    (φ.reindex f).freeBound ≤ k := by
  induction φ generalizing f m k with
  | mem i j =>
    simp only [reindex, freeBound] at hφ ⊢
    exact max_le (hf i (by omega)) (hf j (by omega))
  | eq i j =>
    simp only [reindex, freeBound] at hφ ⊢
    exact max_le (hf i (by omega)) (hf j (by omega))
  | not φ ih => exact ih hφ hf
  | and φ ψ ih₁ ih₂ =>
    simp only [reindex, freeBound] at hφ ⊢
    exact max_le (ih₁ (le_trans (le_max_left _ _) hφ) hf)
      (ih₂ (le_trans (le_max_right _ _) hφ) hf)
  | ex φ ih =>
    simp only [reindex, freeBound] at hφ ⊢
    have h1 : (φ.reindex (liftMap f)).freeBound ≤ k + 1 := by
      refine ih (m := m + 1) (by omega) fun i hi => ?_
      cases i with
      | zero => simp [liftMap]
      | succ i =>
        simp only [liftMap]
        exact Nat.succ_lt_succ (hf i (by omega))
    omega

/-- Prepend `n` universal quantifiers to a formula. -/
def ZFFormula.allN : ℕ → ZFFormula → ZFFormula
  | 0, φ => φ
  | n + 1, φ => (allN n φ).all

theorem freeBound_allN (n : ℕ) (φ : ZFFormula) : (allN n φ).freeBound = φ.freeBound - n := by
  induction n with
  | zero => simp [allN]
  | succ n ih =>
    simp only [allN, ZFFormula.all, freeBound, ih]
    omega

/-! ### Hilbert Proof System and Soundness -/

/-- Hilbert-style first-order provability with equality over `ZFFormula`. -/
inductive Provable (T : Set ZFFormula) : ZFFormula → Prop
  /-- Non-logical axiom from `T`. -/
  | ax {φ : ZFFormula} : φ ∈ T → Provable T φ
  /-- Modus ponens. -/
  | mp {φ ψ : ZFFormula} : Provable T (φ.imp ψ) → Provable T φ → Provable T ψ
  /-- Propositional axiom K: `φ → (ψ → φ)`. -/
  | propK (φ ψ : ZFFormula) : Provable T (φ.imp (ψ.imp φ))
  /-- Propositional axiom S: `(φ → (ψ → χ)) → ((φ → ψ) → (φ → χ))`. -/
  | propS (φ ψ χ : ZFFormula) :
      Provable T ((φ.imp (ψ.imp χ)).imp ((φ.imp ψ).imp (φ.imp χ)))
  /-- Contraposition: `(¬ φ → ¬ ψ) → (ψ → φ)`. -/
  | propContra (φ ψ : ZFFormula) :
      Provable T (((ZFFormula.not φ).imp (.not ψ)).imp (ψ.imp φ))
  /-- Conjunction introduction: `φ → (ψ → φ ∧ ψ)`. -/
  | andIntro (φ ψ : ZFFormula) : Provable T (φ.imp (ψ.imp (.and φ ψ)))
  /-- Conjunction left elimination: `φ ∧ ψ → φ`. -/
  | andElimL (φ ψ : ZFFormula) : Provable T ((ZFFormula.and φ ψ).imp φ)
  /-- Conjunction right elimination: `φ ∧ ψ → ψ`. -/
  | andElimR (φ ψ : ZFFormula) : Provable T ((ZFFormula.and φ ψ).imp ψ)
  /-- Existential introduction: `φ[v_k / v_0] → ∃ v_0, φ`. -/
  | exIntro (φ : ZFFormula) (k : ℕ) : Provable T ((φ.subst0 k).imp (.ex φ))
  /-- Existential elimination: from `φ → ψ↑1`, derive `(∃ v_0, φ) → ψ`. -/
  | exElim {φ ψ : ZFFormula} :
      Provable T (φ.imp (ψ.shift 1)) → Provable T ((ZFFormula.ex φ).imp ψ)
  /-- Equality reflexivity: `v_i = v_i`. -/
  | eqRefl (i : ℕ) : Provable T (.eq i i)
  /-- Equality symmetry: `v_i = v_j → v_j = v_i`. -/
  | eqSymm (i j : ℕ) : Provable T ((ZFFormula.eq i j).imp (.eq j i))
  /-- Equality transitivity: `v_i = v_j → (v_j = v_k → v_i = v_k)`. -/
  | eqTrans (i j k : ℕ) :
      Provable T ((ZFFormula.eq i j).imp ((ZFFormula.eq j k).imp (.eq i k)))
  /-- Membership congruence:
  `v_{i₁} = v_{i₂} → (v_{j₁} = v_{j₂} → (v_{i₁} ∈ v_{j₁} → v_{i₂} ∈ v_{j₂}))`. -/
  | eqMem (i₁ i₂ j₁ j₂ : ℕ) :
      Provable T ((ZFFormula.eq i₁ i₂).imp
        ((ZFFormula.eq j₁ j₂).imp ((ZFFormula.mem i₁ j₁).imp (.mem i₂ j₂))))

/-- **Soundness of first-order logic:** if every axiom of `T` holds in `M` under every assignment
in `M`, then every formula provable from `T` holds in `M` under every assignment in `M`. -/
theorem Provable.sound {T : Set ZFFormula} {φ : ZFFormula} (h : Provable T φ)
    {M : Set ZFSet.{u}} (hT : ∀ ψ ∈ T, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) → Realize M ψ ρ) :
    ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) → Realize M φ ρ := by
  induction h with
  | ax hmem => exact hT _ hmem
  | mp _ _ ih₁ ih₂ =>
    intro ρ hρ
    exact (realize_imp M _ _ ρ).mp (ih₁ ρ hρ) (ih₂ ρ hρ)
  | propK _ _ => intro ρ _; simp only [realize_imp]; tauto
  | propS _ _ _ => intro ρ _; simp only [realize_imp]; tauto
  | propContra _ _ => intro ρ _; simp only [realize_imp, realize_not]; tauto
  | andIntro _ _ => intro ρ _; simp only [realize_imp, realize_and]; tauto
  | andElimL _ _ => intro ρ _; simp only [realize_imp, realize_and]; tauto
  | andElimR _ _ => intro ρ _; simp only [realize_imp, realize_and]; tauto
  | exIntro φ k =>
    intro ρ hρ
    rw [realize_imp, realize_ex, realize_subst0]
    exact fun hφ => ⟨ρ k, hρ k, hφ⟩
  | exElim _ ih =>
    intro ρ hρ
    rw [realize_imp, realize_ex]
    rintro ⟨x, hxM, hφ⟩
    have h' := ih (envCons x ρ) (fun | 0 => hxM | i + 1 => hρ i)
    rw [realize_imp, realize_shift_one] at h'
    exact h' hφ
  | eqRefl _ => intro ρ _; rfl
  | eqSymm _ _ => intro ρ _; simp only [realize_imp, realize_eq]; exact Eq.symm
  | eqTrans _ _ _ => intro ρ _; simp only [realize_imp, realize_eq]; exact Eq.trans
  | eqMem _ _ _ _ =>
    intro ρ _
    simp only [realize_imp, realize_eq, realize_mem]
    intro hi hj hmem
    rwa [← hi, ← hj]

/-- Sentence soundness for a transitive model `M`: if every sentence in `T` is satisfied by `M`,
then every formula provable from `T` is satisfied by `M`. -/
theorem Provable.satisfies_of_sentences {T : Set ZFFormula} {φ : ZFFormula} (h : Provable T φ)
    {M : Set ZFSet.{u}} [TransitiveModel M]
    (hSent : ∀ ψ ∈ T, ψ.IsSentence) (hSat : ∀ ψ ∈ T, Satisfies M ψ) :
    Satisfies M φ :=
  h.sound (fun ψ hψ ρ _ => (realize_iff_satisfies_of_isSentence (hSent ψ hψ) ρ).mpr (hSat ψ hψ))
    (fun _ => ∅) (fun _ => TransitiveModel.empty_mem M)

/-! ### The First-Order Axioms of ZFC -/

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

/-! ### The First-Order Sentence `CH` and Its Independence from `ZFC` -/

/-- First-order formula expressing `IsInjection v_a v_b v_f`. -/
def ZFFormula.isInjectionF (a b f : ℕ) : ZFFormula :=
  .and (isFunc a b f)
    (ball a (ball (a + 1) (ball (b + 2)
      ((ZFFormula.and (bex (f + 3) (isPair 3 1 0)) (bex (f + 3) (isPair 2 1 0))).imp (.eq 2 1)))))

theorem realize_isInjectionF {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {a b f : ℕ} {ρ : ℕ → ZFSet.{u}} (ha : ρ a ∈ M) (hb : ρ b ∈ M) (hf : ρ f ∈ M) :
    Realize M (isInjectionF a b f) ρ ↔ IsInjection (ρ a) (ρ b) (ρ f) := by
  rw [isInjectionF, realize_and, realize_isFunc hM ha hb hf,
    realize_ball_of_transitive hM ha]
  refine and_congr_right fun _ => ?_
  refine forall_congr' fun x₁ => imp_congr_right fun _ => ?_
  rw [realize_ball_of_transitive hM (by simpa using ha)]
  refine forall_congr' fun x₂ => imp_congr_right fun _ => ?_
  rw [realize_ball_of_transitive hM (by simpa using hb)]
  refine forall_congr' fun y => imp_congr_right fun _ => ?_
  rw [realize_imp, realize_and,
    realize_bex_of_transitive hM (by simpa using hf),
    realize_bex_of_transitive hM (by simpa using hf), realize_eq]
  simp only [envCons_zero, envCons_succ]
  have h1 : (∃ p ∈ ρ f, Realize M (isPair 3 1 0)
      (envCons p (envCons y (envCons x₂ (envCons x₁ ρ))))) ↔ ZFSet.pair x₁ y ∈ ρ f := by
    constructor
    · rintro ⟨p, hpf, hp⟩
      rw [realize_isPair hM (hM hf hpf)] at hp
      simp only [envCons_zero, envCons_succ] at hp
      exact hp ▸ hpf
    · intro hxy
      exact ⟨ZFSet.pair x₁ y, hxy, (realize_isPair hM (hM hf hxy)).mpr rfl⟩
  have h2 : (∃ p ∈ ρ f, Realize M (isPair 2 1 0)
      (envCons p (envCons y (envCons x₂ (envCons x₁ ρ))))) ↔ ZFSet.pair x₂ y ∈ ρ f := by
    constructor
    · rintro ⟨p, hpf, hp⟩
      rw [realize_isPair hM (hM hf hpf)] at hp
      simp only [envCons_zero, envCons_succ] at hp
      exact hp ▸ hpf
    · intro hxy
      exact ⟨ZFSet.pair x₂ y, hxy, (realize_isPair hM (hM hf hxy)).mpr rfl⟩
  rw [h1, h2]
  exact and_imp

/-- First-order formula expressing `∃ f, IsInjection v_a v_b f`. -/
def ZFFormula.hasInjectionF (a b : ℕ) : ZFFormula :=
  .ex (isInjectionF (a + 1) (b + 1) 0)

theorem realize_hasInjectionF {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {a b : ℕ} {ρ : ℕ → ZFSet.{u}} (ha : ρ a ∈ M) (hb : ρ b ∈ M) :
    Realize M (hasInjectionF a b) ρ ↔ HasInjectionIn M (ρ a) (ρ b) := by
  rw [hasInjectionF, realize_ex]
  refine exists_congr fun f => and_congr_right fun hfM => ?_
  exact realize_isInjectionF hM (by simpa using ha) (by simpa using hb) hfM

/-- First-order formula expressing `v_p = powersetIn M v_a`. -/
def ZFFormula.isPowersetF (a p : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (p + 1)).iff (subset 0 (a + 1)))

theorem realize_isPowersetF {M : Set ZFSet.{u}} [TransitiveModel M]
    {a p : ℕ} {ρ : ℕ → ZFSet.{u}} (ha : ρ a ∈ M) (hp : ρ p ∈ M) :
    Realize M (isPowersetF a p) ρ ↔ ρ p = TransitiveModel.powersetIn M (ρ a) := by
  have hTrans := TransitiveModel.trans (M := M)
  rw [isPowersetF, realize_all]
  constructor
  · intro hall
    ext y
    rw [TransitiveModel.mem_powersetIn ha]
    constructor
    · intro hyp
      have hyM := hTrans hp hyp
      have h := hall y hyM
      rw [realize_iff, realize_mem, realize_subset hTrans hyM] at h
      exact ⟨hyM, h.mp hyp⟩
    · rintro ⟨hyM, hsub⟩
      have h := hall y hyM
      rw [realize_iff, realize_mem, realize_subset hTrans hyM] at h
      exact h.mpr hsub
  · intro heq y hyM
    rw [realize_iff, realize_mem, realize_subset hTrans hyM]
    simp only [envCons_zero, envCons_succ, heq, TransitiveModel.mem_powersetIn ha]
    exact ⟨And.right, fun hsub => ⟨hyM, hsub⟩⟩

/-- The closed first-order sentence expressing the Continuum Hypothesis:
there exist `ω`, `P = P(ω)`, and the least uncountable ordinal `κ = ω₁` such that `P` injects
into `κ`. -/
def chSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isOrdinal 0)
        (.and (.not (hasInjectionF 0 2))
          (.and (ball 0 (hasInjectionF 0 3))
            (hasInjectionF 1 0))))))))

theorem isSentence_chSentence : chSentence.IsSentence := rfl

/-- In any transitive model `M` of ZFC, `Satisfies M chSentence` holds iff `CHIn M` holds. -/
theorem satisfies_chSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M chSentence ↔ CHIn M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowM : TransitiveModel.powersetIn M ZFSet.omega ∈ M :=
    TransitiveModel.powersetIn_mem hW
  unfold Satisfies chSentence
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, κ, hκM, hκOrd, hκUnc, hκMin, hInj⟩
    rw [realize_isOmega_iff hTrans hwM] at hΩ
    simp only [envCons_zero] at hΩ
    subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP
    subst hP
    rw [realize_isOrdinal hTrans hκM] at hκOrd
    rw [realize_not, realize_hasInjectionF hTrans hκM (by simpa using hW)] at hκUnc
    rw [realize_ball_of_transitive hTrans hκM] at hκMin
    rw [realize_hasInjectionF hTrans (by simpa using hPowM) hκM] at hInj
    simp only [envCons_zero, envCons_succ] at hκOrd hκUnc hInj
    have hκMin' : ∀ α ∈ κ, IsCountableIn M α := fun α hα => by
      have h := hκMin α hα
      rw [realize_hasInjectionF hTrans (hTrans hκM hα) (by simpa using hW)] at h
      simpa [IsCountableIn] using h
    have hκEq : κ = aleph1In M := eq_aleph1In_of_char hκM hκOrd hκUnc hκMin'
    rwa [hκEq] at hInj
  · intro hCH
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hTrans hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPowM,
      (realize_isPowersetF (by simpa using hW) hPowM).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isOrdinal hTrans aleph1In_mem).mpr isOrdinal_aleph1In,
      ?_, ?_, ?_⟩
    · rw [realize_not, realize_hasInjectionF hTrans aleph1In_mem (by simpa using hW)]
      exact not_isCountableIn_aleph1In
    · rw [realize_ball_of_transitive hTrans aleph1In_mem]
      intro α hα
      rw [realize_hasInjectionF hTrans (hTrans aleph1In_mem hα) (by simpa using hW)]
      exact isCountableIn_of_mem_aleph1In hα
    · rw [realize_hasInjectionF hTrans (by simpa using hPowM) aleph1In_mem]
      exact hCH

/-- `ZFC` does not prove `CH` (by Cohen forcing + soundness). -/
theorem not_provable_zfc_ch : ¬ Provable zfcTheory chSentence := by
  intro hprov
  obtain ⟨M, hnotCH⟩ := exists_ctm_not_CH.{0}
  have hsat : Satisfies M.carrier chSentence :=
    hprov.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory
  exact hnotCH (satisfies_chSentence_iff.mp hsat)

/-- `ZFC` does not prove `¬ CH` (by `σ`-closed collapse forcing + soundness). -/
theorem not_provable_zfc_not_ch : ¬ Provable zfcTheory (.not chSentence) := by
  intro hprov
  obtain ⟨M, hCH⟩ := exists_ctm_CH.{0}
  have hsat : Satisfies M.carrier (.not chSentence) :=
    hprov.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory
  exact hsat (satisfies_chSentence_iff.mpr hCH)

/-- **Independence of the Continuum Hypothesis from `ZFC`:** neither `CH` nor `¬ CH` is
provable in first-order logic from `zfcTheory`. -/
theorem ch_independent_of_zfc :
    ¬ Provable zfcTheory chSentence ∧ ¬ Provable zfcTheory (.not chSentence) :=
  ⟨not_provable_zfc_ch, not_provable_zfc_not_ch⟩

end TopologyByExample.Forcing
