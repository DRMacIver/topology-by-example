/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Semantics

/-!
# Absoluteness and Definability Automation

This file proves the master `Δ₀`-absoluteness theorem for transitive classes and develops a
compositional, parameter-friendly definability API (`DefinablePred`, `Delta0Pred`, `Definable1`,
`Definable2`, `Definable3`) together with closure lemmas and Separation / Collection / Replacement
corollaries.

The key implementation trick is interleaving variable slots `ρ` at even indices with parameter
slots `σ` at odd indices (`interleave ρ σ`). This makes `DefinablePred` and `Delta0Pred` closed
under all boolean connectives, quantifiers, reindexing, and parameter specialization without any
list-length or arity-offset bookkeeping.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### `Δ₀` absoluteness -/

/-- Every `Δ₀` formula is absolute between nested transitive classes `M ⊆ N` on assignments
taking values in `M`. -/
theorem realize_delta0_iff {M N : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    (hN : IsTransitiveClass N) (hMN : M ⊆ N) {φ : ZFFormula} (hφ : IsDelta0Formula φ)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    Realize M φ ρ ↔ Realize N φ ρ := by
  induction hφ generalizing ρ with
  | mem i j => rfl
  | eq i j => rfl
  | not _ ih => exact not_congr (ih hρ)
  | and _ _ ih₁ ih₂ => exact and_congr (ih₁ hρ) (ih₂ hρ)
  | bex k _ ih =>
    rw [realize_bex_of_transitive hM (hρ k), realize_bex_of_transitive hN (hMN (hρ k))]
    refine exists_congr fun x => and_congr_right fun hx => ih fun i => ?_
    cases i with
    | zero => exact hM (hρ k) hx
    | succ i => exact hρ i

/-- Every `Δ₀` formula is absolute between a transitive class `M` and the full universe
`Set.univ : Set ZFSet.{u}` on assignments in `M`. -/
theorem realize_delta0_univ {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {φ : ZFFormula} (hφ : IsDelta0Formula φ) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    Realize M φ ρ ↔ Realize Set.univ φ ρ :=
  realize_delta0_iff hM (fun _ _ _ _ => trivial) (Set.subset_univ M) hφ hρ

/-- `Δ₀` absoluteness phrased directly for `TransitiveSubmodel M N`. -/
theorem realize_delta0_submodel {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    [TransitiveSubmodel M N] {φ : ZFFormula} (hφ : IsDelta0Formula φ)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    Realize M φ ρ ↔ Realize N φ ρ :=
  realize_delta0_iff TransitiveModel.trans TransitiveModel.trans TransitiveSubmodel.subset hφ hρ

/-! ### Even/odd assignment interleaving -/

/-- Interleave variable values `ρ` (at even indices `2k`) with parameter values `σ`
(at odd indices `2k + 1`). -/
def interleave (ρ σ : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u} :=
  fun n => if n % 2 = 0 then ρ (n / 2) else σ (n / 2)

@[simp]
theorem interleave_even (ρ σ : ℕ → ZFSet.{u}) (k : ℕ) :
    interleave ρ σ (2 * k) = ρ k := by
  simp [interleave]

@[simp]
theorem interleave_odd (ρ σ : ℕ → ZFSet.{u}) (k : ℕ) :
    interleave ρ σ (2 * k + 1) = σ k := by
  unfold interleave
  have h2 : (2 * k + 1) / 2 = k := by omega
  simp [h2]

theorem interleave_mem {M : Set ZFSet.{u}} {ρ σ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) (hσ : ∀ i, σ i ∈ M) (n : ℕ) :
    interleave ρ σ n ∈ M := by
  unfold interleave
  split_ifs
  · exact hρ _
  · exact hσ _

/-- Index map pulling back `interleave ρ (interleave σ₁ σ₂)` to `interleave ρ σ₁`. -/
def leftParamMap : ℕ → ℕ :=
  fun n => if n % 2 = 0 then n else 2 * (2 * (n / 2)) + 1

/-- Index map pulling back `interleave ρ (interleave σ₁ σ₂)` to `interleave ρ σ₂`. -/
def rightParamMap : ℕ → ℕ :=
  fun n => if n % 2 = 0 then n else 2 * (2 * (n / 2) + 1) + 1

theorem interleave_comp_leftParamMap (ρ σ₁ σ₂ : ℕ → ZFSet.{u}) :
    interleave ρ (interleave σ₁ σ₂) ∘ leftParamMap = interleave ρ σ₁ := by
  funext n
  simp only [Function.comp_apply, leftParamMap, interleave]
  by_cases h : n % 2 = 0
  · simp [h]
  · have h1 : (2 * (2 * (n / 2)) + 1) % 2 = 1 := by omega
    have h2 : (2 * (2 * (n / 2)) + 1) / 2 = 2 * (n / 2) := by omega
    simp [h, h1, h2]

theorem interleave_comp_rightParamMap (ρ σ₁ σ₂ : ℕ → ZFSet.{u}) :
    interleave ρ (interleave σ₁ σ₂) ∘ rightParamMap = interleave ρ σ₂ := by
  funext n
  simp only [Function.comp_apply, rightParamMap, interleave]
  by_cases h : n % 2 = 0
  · simp [h]
  · have h1 : (2 * (2 * (n / 2) + 1) + 1) % 2 = 1 := by omega
    have h2 : (2 * (2 * (n / 2) + 1) + 1) / 2 = 2 * (n / 2) + 1 := by omega
    have h3 : (2 * (n / 2) + 1) % 2 = 1 := by omega
    have h4 : (2 * (n / 2) + 1) / 2 = n / 2 := by omega
    simp [h, h1, h2, h3, h4]

/-- Index map pulling back `envCons x (interleave ρ σ)` to `interleave (envCons x ρ) σ`. -/
def consInterleaveMap : ℕ → ℕ
  | 0 => 0
  | n + 1 => if (n + 1) % 2 = 0 then 2 * ((n + 1) / 2 - 1) + 1 else 2 * ((n + 1) / 2) + 2

theorem envCons_interleave_comp (x : ZFSet.{u}) (ρ σ : ℕ → ZFSet.{u}) :
    envCons x (interleave ρ σ) ∘ consInterleaveMap = interleave (envCons x ρ) σ := by
  funext n
  cases n with
  | zero => simp [consInterleaveMap, interleave]
  | succ m =>
    simp only [Function.comp_apply, consInterleaveMap, interleave]
    by_cases h : (m + 1) % 2 = 0
    · have hk : (m + 1) / 2 = ((m + 1) / 2 - 1) + 1 := by omega
      simp only [h, ↓reduceIte, envCons_succ, interleave_even]
      conv_rhs => rw [hk]
      rfl
    · simp only [h, ↓reduceIte]
      change envCons x (interleave ρ σ) ((2 * ((m + 1) / 2) + 1) + 1) = σ ((m + 1) / 2)
      rw [envCons_succ, interleave_odd]

/-- Index map pulling back `interleave ρ σ` to `interleave (ρ ∘ f) σ`. -/
def reindexInterleaveMap (f : ℕ → ℕ) : ℕ → ℕ :=
  fun n => if n % 2 = 0 then 2 * f (n / 2) else n

theorem interleave_comp_reindexInterleaveMap (f : ℕ → ℕ) (ρ σ : ℕ → ZFSet.{u}) :
    interleave ρ σ ∘ reindexInterleaveMap f = interleave (ρ ∘ f) σ := by
  funext n
  simp only [Function.comp_apply, reindexInterleaveMap, interleave]
  by_cases h : n % 2 = 0
  · simp [h]
  · simp [h]

/-- Index map pulling back `interleave ρ (envCons c σ)` to `interleave (envCons c ρ) σ`. -/
def specParamMap : ℕ → ℕ
  | 0 => 1
  | n + 1 => if (n + 1) % 2 = 0 then 2 * ((n + 1) / 2 - 1) else 2 * ((n + 1) / 2 + 1) + 1

theorem interleave_comp_specParamMap (c : ZFSet.{u}) (ρ σ : ℕ → ZFSet.{u}) :
    interleave ρ (envCons c σ) ∘ specParamMap = interleave (envCons c ρ) σ := by
  funext n
  cases n with
  | zero => simp [specParamMap, interleave]
  | succ m =>
    simp only [Function.comp_apply, specParamMap, interleave]
    by_cases h : (m + 1) % 2 = 0
    · have hk : (m + 1) / 2 = ((m + 1) / 2 - 1) + 1 := by omega
      have hev : (2 * ((m + 1) / 2 - 1)) % 2 = 0 := by omega
      have hdiv : (2 * ((m + 1) / 2 - 1)) / 2 = (m + 1) / 2 - 1 := by omega
      simp only [h, ↓reduceIte, hev, hdiv]
      conv_rhs => rw [hk]
      rfl
    · have hodd : (2 * ((m + 1) / 2 + 1) + 1) % 2 = 1 := by omega
      have hdiv : (2 * ((m + 1) / 2 + 1) + 1) / 2 = (m + 1) / 2 + 1 := by omega
      simp [h, hodd, hdiv]

/-! ### Parameterized Definability and `Δ₀` Definability -/

/-- `DefinablePred M P` holds if `P` is definable in `M` by some `ZFFormula` with parameters
from `M`. -/
def DefinablePred (M : Set ZFSet.{u}) (P : (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∃ (φ : ZFFormula) (σ : ℕ → ZFSet.{u}),
    (∀ i, σ i ∈ M) ∧ ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) → (P ρ ↔ Realize M φ (interleave ρ σ))

/-- `Delta0Pred M P` holds if `P` is definable in `M` by a `Δ₀` formula with parameters in `M`. -/
def Delta0Pred (M : Set ZFSet.{u}) (P : (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∃ (φ : ZFFormula) (σ : ℕ → ZFSet.{u}),
    IsDelta0Formula φ ∧ (∀ i, σ i ∈ M) ∧
    ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) → (P ρ ↔ Realize M φ (interleave ρ σ))

theorem Delta0Pred.toDefinable {M : Set ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (h : Delta0Pred M P) : DefinablePred M P :=
  let ⟨φ, σ, _, hσ, hP⟩ := h
  ⟨φ, σ, hσ, hP⟩

/-- A `Δ₀`-definable predicate is preserved across any transitive extension `M ⊆ N`
(when evaluated by the same formula on `M`). -/
theorem Delta0Pred.iff_realize_univ {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {P : (ℕ → ZFSet.{u}) → Prop} (h : Delta0Pred M P) :
    ∃ (φ : ZFFormula) (σ : ℕ → ZFSet.{u}),
      IsDelta0Formula φ ∧ (∀ i, σ i ∈ M) ∧
      ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ M) → (P ρ ↔ Realize Set.univ φ (interleave ρ σ)) := by
  obtain ⟨φ, σ, hΔ, hσ, hP⟩ := h
  refine ⟨φ, σ, hΔ, hσ, fun ρ hρ => ?_⟩
  rw [hP ρ hρ, realize_delta0_univ hM hΔ (interleave_mem hρ hσ)]

namespace Delta0Pred

variable {M : Set ZFSet.{u}}

theorem of_iff {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P)
    (hiff : ∀ ρ, (∀ i, ρ i ∈ M) → (P ρ ↔ Q ρ)) : Delta0Pred M Q := by
  obtain ⟨φ, σ, hΔ, hσ, h⟩ := hP
  exact ⟨φ, σ, hΔ, hσ, fun ρ hρ => (hiff ρ hρ).symm.trans (h ρ hρ)⟩

theorem mem (hM : M.Nonempty) (i j : ℕ) : Delta0Pred M (fun ρ => ρ i ∈ ρ j) := by
  obtain ⟨c, hc⟩ := hM
  refine ⟨.mem (2 * i) (2 * j), fun _ => c, .mem _ _, fun _ => hc, fun ρ _ => ?_⟩
  simp

theorem eq (hM : M.Nonempty) (i j : ℕ) : Delta0Pred M (fun ρ => ρ i = ρ j) := by
  obtain ⟨c, hc⟩ := hM
  refine ⟨.eq (2 * i) (2 * j), fun _ => c, .eq _ _, fun _ => hc, fun ρ _ => ?_⟩
  simp

theorem top (hM : M.Nonempty) : Delta0Pred M (fun _ => True) := by
  obtain ⟨c, hc⟩ := hM
  refine ⟨ZFFormula.top, fun _ => c, .top, fun _ => hc, fun _ _ => ?_⟩
  simp [realize_top]

theorem bot (hM : M.Nonempty) : Delta0Pred M (fun _ => False) := by
  obtain ⟨c, hc⟩ := hM
  refine ⟨ZFFormula.bot, fun _ => c, .bot, fun _ => hc, fun _ _ => ?_⟩
  simp [realize_bot]

theorem eq_const {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) :
    Delta0Pred M (fun ρ => ρ i = c) := by
  refine ⟨.eq (2 * i) 1, fun _ => c, .eq _ _, fun _ => hc, fun ρ _ => ?_⟩
  change ρ i = c ↔ interleave ρ (fun _ => c) (2 * i) = interleave ρ (fun _ => c) (2 * 0 + 1)
  rw [interleave_even, interleave_odd]

theorem mem_const {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) :
    Delta0Pred M (fun ρ => ρ i ∈ c) := by
  refine ⟨.mem (2 * i) 1, fun _ => c, .mem _ _, fun _ => hc, fun ρ _ => ?_⟩
  change ρ i ∈ c ↔ interleave ρ (fun _ => c) (2 * i) ∈ interleave ρ (fun _ => c) (2 * 0 + 1)
  rw [interleave_even, interleave_odd]

theorem const_mem {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) :
    Delta0Pred M (fun ρ => c ∈ ρ i) := by
  refine ⟨.mem 1 (2 * i), fun _ => c, .mem _ _, fun _ => hc, fun ρ _ => ?_⟩
  change c ∈ ρ i ↔ interleave ρ (fun _ => c) (2 * 0 + 1) ∈ interleave ρ (fun _ => c) (2 * i)
  rw [interleave_even, interleave_odd]

theorem not {P : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) :
    Delta0Pred M (fun ρ => ¬ P ρ) := by
  obtain ⟨φ, σ, hΔ, hσ, h⟩ := hP
  exact ⟨.not φ, σ, .not hΔ, hσ, fun ρ hρ => not_congr (h ρ hρ)⟩

theorem and {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) (hQ : Delta0Pred M Q) :
    Delta0Pred M (fun ρ => P ρ ∧ Q ρ) := by
  obtain ⟨φ₁, σ₁, hΔ₁, hσ₁, h₁⟩ := hP
  obtain ⟨φ₂, σ₂, hΔ₂, hσ₂, h₂⟩ := hQ
  refine ⟨.and (φ₁.reindex leftParamMap) (φ₂.reindex rightParamMap), interleave σ₁ σ₂,
    .and (hΔ₁.reindex _) (hΔ₂.reindex _), interleave_mem hσ₁ hσ₂, fun ρ hρ => ?_⟩
  simp only [realize_and, realize_reindex, interleave_comp_leftParamMap,
    interleave_comp_rightParamMap]
  exact and_congr (h₁ ρ hρ) (h₂ ρ hρ)

theorem or {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) (hQ : Delta0Pred M Q) :
    Delta0Pred M (fun ρ => P ρ ∨ Q ρ) :=
  (hP.not.and hQ.not).not.of_iff fun _ _ => by tauto

theorem imp {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) (hQ : Delta0Pred M Q) :
    Delta0Pred M (fun ρ => P ρ → Q ρ) :=
  (hP.and hQ.not).not.of_iff fun _ _ => by tauto

theorem iff {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) (hQ : Delta0Pred M Q) :
    Delta0Pred M (fun ρ => P ρ ↔ Q ρ) :=
  ((hP.imp hQ).and (hQ.imp hP)).of_iff fun _ _ => by tauto

theorem reindex {P : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) (f : ℕ → ℕ) :
    Delta0Pred M (fun ρ => P (ρ ∘ f)) := by
  obtain ⟨φ, σ, hΔ, hσ, h⟩ := hP
  refine ⟨φ.reindex (reindexInterleaveMap f), σ, hΔ.reindex _, hσ, fun ρ hρ => ?_⟩
  rw [realize_reindex, interleave_comp_reindexInterleaveMap]
  exact h (ρ ∘ f) (fun i => hρ (f i))

theorem spec {P : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) {c : ZFSet.{u}} (hc : c ∈ M) :
    Delta0Pred M (fun ρ => P (envCons c ρ)) := by
  obtain ⟨φ, σ, hΔ, hσ, h⟩ := hP
  refine ⟨φ.reindex specParamMap, envCons c σ, hΔ.reindex _,
    fun i => by cases i with | zero => exact hc | succ i => exact hσ i, fun ρ hρ => ?_⟩
  rw [realize_reindex, interleave_comp_specParamMap]
  exact h (envCons c ρ) (fun i => by cases i with | zero => exact hc | succ i => exact hρ i)

theorem bex (hM : IsTransitiveClass M) (k : ℕ) {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : Delta0Pred M P) :
    Delta0Pred M (fun ρ => ∃ x ∈ ρ k, P (envCons x ρ)) := by
  obtain ⟨φ, σ, hΔ, hσ, h⟩ := hP
  refine ⟨ZFFormula.bex (2 * k) (φ.reindex consInterleaveMap), σ,
    .bex (2 * k) (hΔ.reindex _), hσ, fun ρ hρ => ?_⟩
  rw [realize_bex_of_transitive hM (by simpa using hρ k)]
  simp only [interleave_even, realize_reindex, envCons_interleave_comp]
  refine exists_congr fun x => and_congr_right fun hx => ?_
  exact h (envCons x ρ) fun i => by
    cases i with | zero => exact hM (hρ k) hx | succ i => exact hρ i

theorem ball (hM : IsTransitiveClass M) (k : ℕ) {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : Delta0Pred M P) :
    Delta0Pred M (fun ρ => ∀ x ∈ ρ k, P (envCons x ρ)) :=
  (bex hM k hP.not).not.of_iff fun _ _ => by simp

theorem bex_const (hM : IsTransitiveClass M) {c : ZFSet.{u}} (hc : c ∈ M)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) :
    Delta0Pred M (fun ρ => ∃ x ∈ c, P (envCons x ρ)) := by
  have h1 := hP.reindex (fun | 0 => 0 | n + 1 => n + 2)
  have h2 := (bex hM 0 h1).spec hc
  refine h2.of_iff fun ρ _ => ?_
  refine exists_congr fun x => and_congr_right fun _ => ?_
  have heq : (envCons x (envCons c ρ) ∘ fun | 0 => 0 | n + 1 => n + 2) = envCons x ρ := by
    funext i
    cases i <;> rfl
  rw [heq]

theorem ball_const (hM : IsTransitiveClass M) {c : ZFSet.{u}} (hc : c ∈ M)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : Delta0Pred M P) :
    Delta0Pred M (fun ρ => ∀ x ∈ c, P (envCons x ρ)) :=
  (bex_const hM hc hP.not).not.of_iff fun _ _ => by simp

end Delta0Pred

namespace DefinablePred

variable {M : Set ZFSet.{u}}

theorem of_iff {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P)
    (hiff : ∀ ρ, (∀ i, ρ i ∈ M) → (P ρ ↔ Q ρ)) : DefinablePred M Q := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  exact ⟨φ, σ, hσ, fun ρ hρ => (hiff ρ hρ).symm.trans (h ρ hρ)⟩

theorem mem (hM : M.Nonempty) (i j : ℕ) : DefinablePred M (fun ρ => ρ i ∈ ρ j) :=
  (Delta0Pred.mem hM i j).toDefinable

theorem eq (hM : M.Nonempty) (i j : ℕ) : DefinablePred M (fun ρ => ρ i = ρ j) :=
  (Delta0Pred.eq hM i j).toDefinable

theorem top (hM : M.Nonempty) : DefinablePred M (fun _ => True) :=
  (Delta0Pred.top hM).toDefinable

theorem bot (hM : M.Nonempty) : DefinablePred M (fun _ => False) :=
  (Delta0Pred.bot hM).toDefinable

theorem eq_const {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) :
    DefinablePred M (fun ρ => ρ i = c) :=
  (Delta0Pred.eq_const hc i).toDefinable

theorem mem_const {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) :
    DefinablePred M (fun ρ => ρ i ∈ c) :=
  (Delta0Pred.mem_const hc i).toDefinable

theorem const_mem {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) :
    DefinablePred M (fun ρ => c ∈ ρ i) :=
  (Delta0Pred.const_mem hc i).toDefinable

theorem not {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ¬ P ρ) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  exact ⟨.not φ, σ, hσ, fun ρ hρ => not_congr (h ρ hρ)⟩

theorem and {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) (hQ : DefinablePred M Q) :
    DefinablePred M (fun ρ => P ρ ∧ Q ρ) := by
  obtain ⟨φ₁, σ₁, hσ₁, h₁⟩ := hP
  obtain ⟨φ₂, σ₂, hσ₂, h₂⟩ := hQ
  refine ⟨.and (φ₁.reindex leftParamMap) (φ₂.reindex rightParamMap), interleave σ₁ σ₂,
    interleave_mem hσ₁ hσ₂, fun ρ hρ => ?_⟩
  simp only [realize_and, realize_reindex, interleave_comp_leftParamMap,
    interleave_comp_rightParamMap]
  exact and_congr (h₁ ρ hρ) (h₂ ρ hρ)

theorem or {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) (hQ : DefinablePred M Q) :
    DefinablePred M (fun ρ => P ρ ∨ Q ρ) :=
  (hP.not.and hQ.not).not.of_iff fun _ _ => by tauto

theorem imp {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) (hQ : DefinablePred M Q) :
    DefinablePred M (fun ρ => P ρ → Q ρ) :=
  (hP.and hQ.not).not.of_iff fun _ _ => by tauto

theorem iff {P Q : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) (hQ : DefinablePred M Q) :
    DefinablePred M (fun ρ => P ρ ↔ Q ρ) :=
  ((hP.imp hQ).and (hQ.imp hP)).of_iff fun _ _ => by tauto

theorem reindex {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) (f : ℕ → ℕ) :
    DefinablePred M (fun ρ => P (ρ ∘ f)) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  refine ⟨φ.reindex (reindexInterleaveMap f), σ, hσ, fun ρ hρ => ?_⟩
  rw [realize_reindex, interleave_comp_reindexInterleaveMap]
  exact h (ρ ∘ f) (fun i => hρ (f i))

theorem spec {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) {c : ZFSet.{u}} (hc : c ∈ M) :
    DefinablePred M (fun ρ => P (envCons c ρ)) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  refine ⟨φ.reindex specParamMap, envCons c σ,
    fun i => by cases i with | zero => exact hc | succ i => exact hσ i, fun ρ hρ => ?_⟩
  rw [realize_reindex, interleave_comp_specParamMap]
  exact h (envCons c ρ) (fun i => by cases i with | zero => exact hc | succ i => exact hρ i)

theorem ex {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∃ x ∈ M, P (envCons x ρ)) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  refine ⟨.ex (φ.reindex consInterleaveMap), σ, hσ, fun ρ hρ => ?_⟩
  simp only [realize_ex, realize_reindex, envCons_interleave_comp]
  refine exists_congr fun x => and_congr_right fun hx => ?_
  exact h (envCons x ρ) (fun i => by cases i with | zero => exact hx | succ i => exact hρ i)

theorem all {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ x ∈ M, P (envCons x ρ)) :=
  (ex hP.not).not.of_iff fun _ _ => by simp

theorem bex (hM : IsTransitiveClass M) (k : ℕ) {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∃ x ∈ ρ k, P (envCons x ρ)) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  refine ⟨ZFFormula.bex (2 * k) (φ.reindex consInterleaveMap), σ, hσ, fun ρ hρ => ?_⟩
  rw [realize_bex_of_transitive hM (by simpa using hρ k)]
  simp only [interleave_even, realize_reindex, envCons_interleave_comp]
  refine exists_congr fun x => and_congr_right fun hx => ?_
  exact h (envCons x ρ) fun i => by
    cases i with | zero => exact hM (hρ k) hx | succ i => exact hρ i

theorem ball (hM : IsTransitiveClass M) (k : ℕ) {P : (ℕ → ZFSet.{u}) → Prop}
    (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ x ∈ ρ k, P (envCons x ρ)) :=
  (bex hM k hP.not).not.of_iff fun _ _ => by simp

theorem bex_const (hM : IsTransitiveClass M) {c : ZFSet.{u}} (hc : c ∈ M)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∃ x ∈ c, P (envCons x ρ)) := by
  have h1 := hP.reindex (fun | 0 => 0 | n + 1 => n + 2)
  have h2 := (bex hM 0 h1).spec hc
  refine h2.of_iff fun ρ _ => ?_
  refine exists_congr fun x => and_congr_right fun _ => ?_
  have heq : (envCons x (envCons c ρ) ∘ fun | 0 => 0 | n + 1 => n + 2) = envCons x ρ := by
    funext i
    cases i <;> rfl
  rw [heq]

theorem ball_const (hM : IsTransitiveClass M) {c : ZFSet.{u}} (hc : c ∈ M)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : DefinablePred M P) :
    DefinablePred M (fun ρ => ∀ x ∈ c, P (envCons x ρ)) :=
  (bex_const hM hc hP.not).not.of_iff fun _ _ => by simp

end DefinablePred

/-! ### Arity-specialized definability and ZFC schema corollaries -/

/-- A unary predicate `P : ZFSet.{u} → Prop` is definable in `M` (with parameters). -/
def Definable1 (M : Set ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  DefinablePred M (fun ρ => P (ρ 0))

/-- A binary relation `P : ZFSet.{u} → ZFSet.{u} → Prop` is definable in `M` (with parameters). -/
def Definable2 (M : Set ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  DefinablePred M (fun ρ => P (ρ 0) (ρ 1))

/-- A ternary relation `P` is definable in `M` (with parameters). -/
def Definable3 (M : Set ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  DefinablePred M (fun ρ => P (ρ 0) (ρ 1) (ρ 2))

namespace TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Separation in `M` for any `Definable1 M` predicate `P`. -/
theorem sep_mem_of_definable {P : ZFSet.{u} → Prop} (hP : Definable1 M P)
    {a : ZFSet.{u}} (ha : a ∈ M) : ZFSet.sep P a ∈ M := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  let ρ0 : ℕ → ZFSet.{u} := fun _ => ∅
  have hρ0 : ∀ i, ρ0 i ∈ M := fun _ => TransitiveModel.empty_mem M
  let ψ : ZFFormula := φ.reindex consInterleaveMap
  have hmem := TransitiveModel.sep_mem (M := M) (φ := ψ) (ρ := interleave ρ0 σ)
    (interleave_mem hρ0 hσ) ha
  have heq : ZFSet.sep P a = ZFSet.sep (fun x => Realize M ψ (envCons x (interleave ρ0 σ))) a := by
    ext x
    simp only [ZFSet.mem_sep, ψ, realize_reindex, envCons_interleave_comp]
    refine and_congr_right fun hx => ?_
    have hxM : x ∈ M := TransitiveModel.trans ha hx
    exact h (envCons x ρ0) (fun i => by cases i with | zero => exact hxM | succ i => exact hρ0 i)
  exact heq ▸ hmem

/-- Collection in `M` for any `Definable2 M` relation `P`. -/
theorem collection_of_definable {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 M P)
    {a : ZFSet.{u}} (ha : a ∈ M) (hex : ∀ x ∈ a, ∃ y ∈ M, P x y) :
    ∃ b ∈ M, ∀ x ∈ a, ∃ y ∈ b, P x y := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  let ρ0 : ℕ → ZFSet.{u} := fun _ => ∅
  have hρ0 : ∀ i, ρ0 i ∈ M := fun _ => TransitiveModel.empty_mem M
  -- Pull back `envCons x (envCons y (interleave ρ0 σ))`
  -- to `interleave (envCons x (envCons y ρ0)) σ`.
  let f2 : ℕ → ℕ := fun n =>
    match n with
    | 0 => 0
    | 2 => 1
    | n => if n % 2 = 0 then 2 * (n / 2 - 2) + 2 else 2 * (n / 2) + 3
  have hf2 : ∀ x y, envCons x (envCons y (interleave ρ0 σ)) ∘ f2 =
      interleave (envCons x (envCons y ρ0)) σ := by
    intro x y
    funext n
    rcases n with _ | _ | _ | m
    · simp [f2, interleave]
    · simp [f2, interleave]
    · simp [f2, interleave]
    · simp only [Function.comp_apply, f2, interleave]
      by_cases hpar : (m + 3) % 2 = 0
      · have hk : (m + 3) / 2 = ((m + 3) / 2 - 2) + 2 := by omega
        simp only [hpar, ↓reduceIte]
        change envCons x (envCons y (interleave ρ0 σ)) ((2 * ((m + 3) / 2 - 2) + 1) + 1) = _
        rw [envCons_succ, envCons_succ, interleave_even, hk, envCons_succ, envCons_succ]
      · simp only [hpar, ↓reduceIte]
        change envCons x (envCons y (interleave ρ0 σ)) (((2 * ((m + 3) / 2) + 1) + 1) + 1) = _
        rw [envCons_succ, envCons_succ, interleave_odd]
  let ψ : ZFFormula := φ.reindex f2
  have hiff : ∀ x ∈ M, ∀ y ∈ M,
      P x y ↔ Realize M ψ (envCons x (envCons y (interleave ρ0 σ))) := by
    intro x hx y hy
    simp only [ψ, realize_reindex, hf2]
    exact h (envCons x (envCons y ρ0)) (fun i => by
      rcases i with _ | _ | i
      · exact hx
      · exact hy
      · exact hρ0 i)
  have hex' : ∀ x ∈ a, ∃ y ∈ M, Realize M ψ (envCons x (envCons y (interleave ρ0 σ))) := by
    intro x hx
    obtain ⟨y, hyM, hxy⟩ := hex x hx
    exact ⟨y, hyM, (hiff x (TransitiveModel.trans ha hx) y hyM).mp hxy⟩
  obtain ⟨b, hbM, hb⟩ := TransitiveModel.collection ψ (interleave ρ0 σ)
    (interleave_mem hρ0 hσ) a ha hex'
  refine ⟨b, hbM, fun x hx => ?_⟩
  obtain ⟨y, hyb, hxy⟩ := hb x hx
  exact ⟨y, hyb, (hiff x (TransitiveModel.trans ha hx) y (TransitiveModel.trans hbM hyb)).mpr hxy⟩

/-- Replacement in `M` for any `Definable2 M` functional relation `P`. -/
theorem replacement_of_definable {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 M P)
    {a : ZFSet.{u}} (ha : a ∈ M) (hfun : ∀ x ∈ a, ∃! y, y ∈ M ∧ P x y) :
    ∃ b ∈ M, ∀ y : ZFSet.{u}, y ∈ b ↔ y ∈ M ∧ ∃ x ∈ a, P x y := by
  have hex : ∀ x ∈ a, ∃ y ∈ M, P x y := fun x hx =>
    let ⟨y, hy, _⟩ := hfun x hx
    ⟨y, hy⟩
  obtain ⟨c, hcM, hc⟩ := collection_of_definable hP ha hex
  have hQ : Definable1 M (fun y => ∃ x ∈ a, P x y) := by
    have hP' : DefinablePred M (fun ρ => P (ρ 0) (ρ 1)) := hP
    exact DefinablePred.bex_const TransitiveModel.trans ha hP'
  refine ⟨ZFSet.sep (fun y => ∃ x ∈ a, P x y) c, sep_mem_of_definable hQ hcM, fun y => ?_⟩
  rw [ZFSet.mem_sep]
  refine ⟨fun ⟨hyc, h⟩ => ⟨TransitiveModel.trans hcM hyc, h⟩,
    fun ⟨hyM, x, hx, hxy⟩ => ⟨?_, x, hx, hxy⟩⟩
  obtain ⟨y', hy'c, hxy'⟩ := hc x hx
  have hy'M : y' ∈ M := TransitiveModel.trans hcM hy'c
  obtain ⟨z, _, hzuniq⟩ := hfun x hx
  have hyz : y = z := hzuniq y ⟨hyM, hxy⟩
  have hy'z : y' = z := hzuniq y' ⟨hy'M, hxy'⟩
  exact hyz.symm ▸ hy'z ▸ hy'c

end TransitiveModel

/-! ### Concrete `Δ₀` Formulas for Basic Set-Theoretic Predicates -/

namespace ZFFormula

/-- `v_i ⊆ v_j`, i.e. `∀ x ∈ v_i, x ∈ v_j`. -/
def subset (i j : ℕ) : ZFFormula :=
  ball i (.mem 0 (j + 1))

theorem isDelta0_subset (i j : ℕ) : IsDelta0Formula (subset i j) :=
  .ball i (.mem 0 (j + 1))

theorem realize_subset {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {i j : ℕ} {ρ : ℕ → ZFSet.{u}} (hi : ρ i ∈ M) :
    Realize M (subset i j) ρ ↔ ρ i ⊆ ρ j := by
  rw [subset, realize_ball_of_transitive hM hi]
  rfl

/-- `v_i = ∅`, i.e. `∀ x ∈ v_i, ⊥`. -/
def isEmpty (i : ℕ) : ZFFormula :=
  ball i bot

theorem isDelta0_isEmpty (i : ℕ) : IsDelta0Formula (isEmpty i) :=
  .ball i .bot

theorem realize_isEmpty {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {i : ℕ} {ρ : ℕ → ZFSet.{u}} (hi : ρ i ∈ M) :
    Realize M (isEmpty i) ρ ↔ ρ i = ∅ := by
  rw [isEmpty, realize_ball_of_transitive hM hi]
  simp [realize_bot, ZFSet.eq_empty]

/-- `v_u = {v_x, v_y}`. -/
def isUPair (x y u : ℕ) : ZFFormula :=
  .and (.and (.mem x u) (.mem y u))
    (ball u ((ZFFormula.eq 0 (x + 1)).or (ZFFormula.eq 0 (y + 1))))

theorem isDelta0_isUPair (x y u : ℕ) : IsDelta0Formula (isUPair x y u) :=
  .and (.and (.mem x u) (.mem y u)) (.ball u (.or (.eq 0 (x + 1)) (.eq 0 (y + 1))))

theorem realize_isUPair {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x y u : ℕ} {ρ : ℕ → ZFSet.{u}} (hu : ρ u ∈ M) :
    Realize M (isUPair x y u) ρ ↔ ρ u = ({ρ x, ρ y} : ZFSet.{u}) := by
  rw [isUPair, realize_and, realize_and, realize_mem, realize_mem,
    realize_ball_of_transitive hM hu]
  simp only [realize_or, realize_eq, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨⟨hx, hy⟩, hall⟩
    ext z
    rw [ZFSet.mem_pair]
    exact ⟨hall z, by rintro (rfl | rfl) <;> assumption⟩
  · intro h
    rw [ZFSet.ext_iff] at h
    exact ⟨⟨(h _).mpr (ZFSet.mem_pair.mpr (Or.inl rfl)),
      (h _).mpr (ZFSet.mem_pair.mpr (Or.inr rfl))⟩,
      fun z hz => ZFSet.mem_pair.mp ((h z).mp hz)⟩

/-- `v_s = {v_x}`. -/
def isSingleton (x s : ℕ) : ZFFormula :=
  isUPair x x s

theorem isDelta0_isSingleton (x s : ℕ) : IsDelta0Formula (isSingleton x s) :=
  isDelta0_isUPair x x s

theorem realize_isSingleton {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x s : ℕ} {ρ : ℕ → ZFSet.{u}} (hs : ρ s ∈ M) :
    Realize M (isSingleton x s) ρ ↔ ρ s = ({ρ x} : ZFSet.{u}) := by
  rw [isSingleton, realize_isUPair hM hs, ZFSet.pair_eq_singleton]

/-- `v_p = ZFSet.pair v_x v_y = { {v_x}, {v_x, v_y} }`. -/
def isPair (x y p : ℕ) : ZFFormula :=
  .and
    (bex p (isSingleton (x + 1) 0))
    (.and
      (bex p (isUPair (x + 1) (y + 1) 0))
      (ball p ((isSingleton (x + 1) 0).or (isUPair (x + 1) (y + 1) 0))))

theorem isDelta0_isPair (x y p : ℕ) : IsDelta0Formula (isPair x y p) :=
  .and (.bex p (isDelta0_isSingleton _ _))
    (.and (.bex p (isDelta0_isUPair _ _ _))
      (.ball p (.or (isDelta0_isSingleton _ _) (isDelta0_isUPair _ _ _))))

theorem realize_isPair {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x y p : ℕ} {ρ : ℕ → ZFSet.{u}} (hp : ρ p ∈ M) :
    Realize M (isPair x y p) ρ ↔ ρ p = ZFSet.pair (ρ x) (ρ y) := by
  rw [isPair, realize_and, realize_and, realize_bex_of_transitive hM hp,
    realize_bex_of_transitive hM hp, realize_ball_of_transitive hM hp]
  have h1 : ∀ z ∈ ρ p, Realize M (isSingleton (x + 1) 0) (envCons z ρ) ↔ z = {ρ x} :=
    fun z hz => realize_isSingleton hM (hM hp hz)
  have h2 : ∀ z ∈ ρ p, Realize M (isUPair (x + 1) (y + 1) 0) (envCons z ρ) ↔ z = {ρ x, ρ y} :=
    fun z hz => realize_isUPair hM (hM hp hz)
  constructor
  · rintro ⟨⟨a, ha, ha'⟩, ⟨b, hb, hb'⟩, hall⟩
    rw [h1 a ha] at ha'
    rw [h2 b hb] at hb'
    ext z
    simp only [ZFSet.pair, ZFSet.mem_pair]
    constructor
    · intro hz
      have h' := hall z hz
      rw [realize_or, h1 z hz, h2 z hz] at h'
      exact h'
    · rintro (rfl | rfl)
      · exact ha' ▸ ha
      · exact hb' ▸ hb
  · intro heq
    refine ⟨⟨{ρ x}, ?_, ?_⟩, ⟨{ρ x, ρ y}, ?_, ?_⟩, ?_⟩
    · rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inl rfl)
    · rw [h1 _ (by rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inl rfl))]
    · rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inr rfl)
    · rw [h2 _ (by rw [heq, ZFSet.pair]; exact ZFSet.mem_pair.mpr (Or.inr rfl))]
    · intro z hz
      rw [realize_or, h1 z hz, h2 z hz]
      rw [heq, ZFSet.pair, ZFSet.mem_pair] at hz
      exact hz

/-- `v_y = insert v_x v_x` (ordinal successor). -/
def isSucc (x y : ℕ) : ZFFormula :=
  .and (.mem x y)
    (.and (subset x y)
      (ball y ((ZFFormula.eq 0 (x + 1)).or (ZFFormula.mem 0 (x + 1)))))

theorem isDelta0_isSucc (x y : ℕ) : IsDelta0Formula (isSucc x y) :=
  .and (.mem x y) (.and (isDelta0_subset x y) (.ball y (.or (.eq 0 (x + 1)) (.mem 0 (x + 1)))))

theorem realize_isSucc {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x y : ℕ} {ρ : ℕ → ZFSet.{u}} (hx : ρ x ∈ M) (hy : ρ y ∈ M) :
    Realize M (isSucc x y) ρ ↔ ρ y = insert (ρ x) (ρ x) := by
  rw [isSucc, realize_and, realize_and, realize_mem, realize_subset hM hx,
    realize_ball_of_transitive hM hy]
  simp only [realize_or, realize_eq, realize_mem, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hxy, hsub, hall⟩
    ext z
    rw [ZFSet.mem_insert_iff]
    exact ⟨hall z, fun h => h.elim (fun h => h ▸ hxy) (fun h => hsub h)⟩
  · intro h
    rw [ZFSet.ext_iff] at h
    exact ⟨(h _).mpr (ZFSet.mem_insert_iff.mpr (Or.inl rfl)),
      fun z hz => (h z).mpr (ZFSet.mem_insert_iff.mpr (Or.inr hz)),
      fun z hz => ZFSet.mem_insert_iff.mp ((h z).mp hz)⟩

/-- `ZFSet.IsTransitive v_x`: every element of `v_x` is a subset of `v_x`. -/
def isTransitive (x : ℕ) : ZFFormula :=
  ball x (subset 0 (x + 1))

theorem isDelta0_isTransitive (x : ℕ) : IsDelta0Formula (isTransitive x) :=
  .ball x (isDelta0_subset 0 (x + 1))

theorem realize_isTransitive {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x : ℕ} {ρ : ℕ → ZFSet.{u}} (hx : ρ x ∈ M) :
    Realize M (isTransitive x) ρ ↔ ZFSet.IsTransitive (ρ x) := by
  rw [isTransitive, realize_ball_of_transitive hM hx]
  refine forall_congr' fun y => imp_congr_right fun hy => ?_
  exact realize_subset hM (hM hx hy)

/-- `ZFSet.IsOrdinal v_x`: transitive set of transitive sets. -/
def isOrdinal (x : ℕ) : ZFFormula :=
  .and (isTransitive x) (ball x (isTransitive 0))

theorem isDelta0_isOrdinal (x : ℕ) : IsDelta0Formula (isOrdinal x) :=
  .and (isDelta0_isTransitive x) (.ball x (isDelta0_isTransitive 0))

theorem realize_isOrdinal {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {x : ℕ} {ρ : ℕ → ZFSet.{u}} (hx : ρ x ∈ M) :
    Realize M (isOrdinal x) ρ ↔ ZFSet.IsOrdinal (ρ x) := by
  rw [isOrdinal, realize_and, realize_isTransitive hM hx, realize_ball_of_transitive hM hx,
    ZFSet.isOrdinal_iff_forall_mem_isTransitive]
  refine and_congr_right fun _ => forall_congr' fun y => imp_congr_right fun hy => ?_
  exact realize_isTransitive hM (hM hx hy)

/-- `ZFSet.IsFunc v_a v_b v_f`: `v_f` is a ZFC function from `v_a` to `v_b`. -/
def isFunc (a b f : ℕ) : ZFFormula :=
  .and
    (ball f (bex (a + 1) (bex (b + 2) (isPair 1 0 2))))
    (ball a
      (bex (b + 1)
        (.and
          (bex (f + 2) (isPair 2 1 0))
          (ball (b + 2)
            ((bex (f + 3) (isPair 3 1 0)).imp (.eq 0 1))))))

theorem isDelta0_isFunc (a b f : ℕ) : IsDelta0Formula (isFunc a b f) :=
  .and
    (.ball f (.bex _ (.bex _ (isDelta0_isPair _ _ _))))
    (.ball a (.bex _ (.and (.bex _ (isDelta0_isPair _ _ _))
      (.ball _ (.imp (.bex _ (isDelta0_isPair _ _ _)) (.eq 0 1))))))

theorem realize_isFunc {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {a b f : ℕ} {ρ : ℕ → ZFSet.{u}} (ha : ρ a ∈ M) (hb : ρ b ∈ M) (hf : ρ f ∈ M) :
    Realize M (isFunc a b f) ρ ↔ ZFSet.IsFunc (ρ a) (ρ b) (ρ f) := by
  rw [isFunc, realize_and, realize_ball_of_transitive hM hf, realize_ball_of_transitive hM ha]
  unfold ZFSet.IsFunc
  have hsub : (∀ z ∈ ρ f, Realize M (bex (a + 1) (bex (b + 2) (isPair 1 0 2))) (envCons z ρ)) ↔
      ρ f ⊆ ZFSet.prod (ρ a) (ρ b) := by
    refine forall_congr' fun z => imp_congr_right fun hz => ?_
    rw [realize_bex_of_transitive hM (by simpa using ha), ZFSet.mem_prod]
    refine exists_congr fun x => and_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hM (by simpa using hb)]
    refine exists_congr fun y => and_congr_right fun _ => ?_
    exact realize_isPair hM (hM hf hz)
  rw [hsub]
  refine and_congr_right fun hfp => forall_congr' fun x => imp_congr_right fun hx => ?_
  rw [realize_bex_of_transitive hM (by simpa using hb)]
  constructor
  · rintro ⟨w, _, hconj⟩
    rw [realize_and, realize_bex_of_transitive hM (by simpa using hf),
      realize_ball_of_transitive hM (by simpa using hb)] at hconj
    obtain ⟨⟨p, hpf, hp⟩, huniq⟩ := hconj
    rw [realize_isPair hM (hM hf hpf)] at hp
    simp only [envCons_zero, envCons_succ] at hp
    have hxw : ZFSet.pair x w ∈ ρ f := hp ▸ hpf
    refine ⟨w, hxw, fun w' hxw' => ?_⟩
    have hw'b : w' ∈ ρ b := (ZFSet.pair_mem_prod.mp (hfp hxw')).2
    have h' := huniq w' hw'b
    rw [realize_imp, realize_bex_of_transitive hM (by simpa using hf), realize_eq] at h'
    exact h' ⟨ZFSet.pair x w', hxw', (realize_isPair hM (hM hf hxw')).mpr rfl⟩
  · rintro ⟨w, hxw, huniq⟩
    have hwb : w ∈ ρ b := (ZFSet.pair_mem_prod.mp (hfp hxw)).2
    refine ⟨w, hwb, ?_⟩
    rw [realize_and, realize_bex_of_transitive hM (by simpa using hf),
      realize_ball_of_transitive hM (by simpa using hb)]
    refine ⟨⟨ZFSet.pair x w, hxw, (realize_isPair hM (hM hf hxw)).mpr rfl⟩, fun w' _ => ?_⟩
    rw [realize_imp, realize_bex_of_transitive hM (by simpa using hf), realize_eq]
    rintro ⟨p, hpf, hp⟩
    rw [realize_isPair hM (hM hf hpf)] at hp
    simp only [envCons_zero, envCons_succ] at hp
    rw [hp] at hpf
    exact huniq w' hpf

end ZFFormula

end TopologyByExample.Forcing
