/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Basic

/-!
# Definable predicates

A predicate on assignments is definable in `M` if some formula with parameters from `M` expresses it
(`DefinablePred`), and `Δ₀` definable if a formula with bounded quantifiers does (`Delta0Pred`).
Both classes are closed under the logical operations. Bounded formulas mean the same in all
transitive classes. `Definable1`, `Definable2` and `Definable3` are the versions for predicates with
a fixed number of arguments.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### Absoluteness of `Δ₀` formulas -/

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

/-! ### Assignments made from variables and parameters -/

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

/-! ### Definable and `Δ₀`-definable predicates -/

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

/-! ### Predicates with one, two and three arguments -/

/-- A unary predicate `P : ZFSet.{u} → Prop` is definable in `M` (with parameters). -/
def Definable1 (M : Set ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  DefinablePred M (fun ρ => P (ρ 0))

/-- A binary relation `P : ZFSet.{u} → ZFSet.{u} → Prop` is definable in `M` (with parameters). -/
def Definable2 (M : Set ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  DefinablePred M (fun ρ => P (ρ 0) (ρ 1))

/-- A ternary relation `P` is definable in `M` (with parameters). -/
def Definable3 (M : Set ZFSet.{u}) (P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  DefinablePred M (fun ρ => P (ρ 0) (ρ 1) (ρ 2))

end TopologyByExample.Forcing
