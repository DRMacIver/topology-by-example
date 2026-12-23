/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.FilterMiller.Calculus

/-!
# Predicates given by one formula in all extensions of a model

Let `M` be a transitive model. A predicate of a transitive model `N ⊇ M` and an assignment in `N` is
uniform if it is given in all such models by one formula with parameters in `M`. The rules for
definable predicates and for definable functions with values in numbered types hold for uniform
predicates. Relations between natural numbers which are definable in `M` need no formulas: they are
parameters.

* `UPred`: uniform predicates.
* `UTerm`, `USTerm`: uniform functions with values in a numbered type, and in its subsets.
* `UPred.exists_pure`: finitely many parameters can be joined to one, so that a uniform predicate
  is given by a formula with one parameter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.TrivialAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller

/-- The predicate `P` is given by one formula with parameters in `M` in all transitive models which
contain `M`. -/
@[expose] def UPred (M : Set ZFSet.{u}) (P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) : Prop :=
  ∃ (φ : ZFFormula) (σ : ℕ → ZFSet.{u}), (∀ i, σ i ∈ M) ∧ ∀ (N : Set ZFSet.{u})
    [TransitiveModel N], M ⊆ N → ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ N) →
      (P N ρ ↔ Realize N φ (interleave ρ σ))

namespace UPred

variable {M : Set ZFSet.{u}} {P Q : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

theorem of_iff (hP : UPred M P) (h : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M ⊆ N →
    ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ N) → (P N ρ ↔ Q N ρ)) : UPred M Q := by
  obtain ⟨φ, σ, hσ, h'⟩ := hP
  exact ⟨φ, σ, hσ, fun N _ hN ρ hρ ↦ (h N hN ρ hρ).symm.trans (h' N hN ρ hρ)⟩

theorem mem (hM : M.Nonempty) (i j : ℕ) : UPred M (fun _ ρ ↦ ρ i ∈ ρ j) := by
  obtain ⟨c, hc⟩ := hM
  exact ⟨.mem (2 * i) (2 * j), fun _ ↦ c, fun _ ↦ hc, fun N _ _ ρ _ ↦ by simp⟩

theorem eq (hM : M.Nonempty) (i j : ℕ) : UPred M (fun _ ρ ↦ ρ i = ρ j) := by
  obtain ⟨c, hc⟩ := hM
  exact ⟨.eq (2 * i) (2 * j), fun _ ↦ c, fun _ ↦ hc, fun N _ _ ρ _ ↦ by simp⟩

theorem not (hP : UPred M P) : UPred M (fun N ρ ↦ ¬ P N ρ) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  exact ⟨.not φ, σ, hσ, fun N _ hN ρ hρ ↦ not_congr (h N hN ρ hρ)⟩

theorem and (hP : UPred M P) (hQ : UPred M Q) : UPred M (fun N ρ ↦ P N ρ ∧ Q N ρ) := by
  obtain ⟨φ₁, σ₁, hσ₁, h₁⟩ := hP
  obtain ⟨φ₂, σ₂, hσ₂, h₂⟩ := hQ
  refine ⟨.and (φ₁.reindex leftParamMap) (φ₂.reindex rightParamMap), interleave σ₁ σ₂,
    interleave_mem hσ₁ hσ₂, fun N _ hN ρ hρ ↦ ?_⟩
  simp only [realize_and, realize_reindex, interleave_comp_leftParamMap,
    interleave_comp_rightParamMap]
  exact and_congr (h₁ N hN ρ hρ) (h₂ N hN ρ hρ)

theorem or (hP : UPred M P) (hQ : UPred M Q) : UPred M (fun N ρ ↦ P N ρ ∨ Q N ρ) :=
  (hP.not.and hQ.not).not.of_iff fun _ _ _ _ _ ↦ by tauto

theorem imp (hP : UPred M P) (hQ : UPred M Q) : UPred M (fun N ρ ↦ P N ρ → Q N ρ) :=
  (hP.and hQ.not).not.of_iff fun _ _ _ _ _ ↦ by tauto

theorem iff (hP : UPred M P) (hQ : UPred M Q) : UPred M (fun N ρ ↦ P N ρ ↔ Q N ρ) :=
  ((hP.imp hQ).and (hQ.imp hP)).of_iff fun _ _ _ _ _ ↦ by tauto

theorem reindex (hP : UPred M P) (f : ℕ → ℕ) : UPred M (fun N ρ ↦ P N (ρ ∘ f)) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  refine ⟨φ.reindex (reindexInterleaveMap f), σ, hσ, fun N _ hN ρ hρ ↦ ?_⟩
  rw [realize_reindex, interleave_comp_reindexInterleaveMap]
  exact h N hN (ρ ∘ f) fun i ↦ hρ (f i)

theorem shift (hP : UPred M P) : UPred M (fun N ρ ↦ P N (fun n ↦ ρ (n + 1))) := hP.reindex (· + 1)

/-- Members of `M` can be substituted for the first variable. -/
theorem spec (hP : UPred M P) {c : ZFSet.{u}} (hc : c ∈ M) :
    UPred M (fun N ρ ↦ P N (envCons c ρ)) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  refine ⟨φ.reindex specParamMap, envCons c σ,
    fun i ↦ by cases i with | zero => exact hc | succ i => exact hσ i, fun N _ hN ρ hρ ↦ ?_⟩
  rw [realize_reindex, interleave_comp_specParamMap]
  exact h N hN (envCons c ρ)
    fun i ↦ by cases i with | zero => exact hN hc | succ i => exact hρ i

theorem ex {P : ZFSet.{u} → Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : UPred M (fun N ρ ↦ P (ρ 0) N (fun n ↦ ρ (n + 1)))) :
    UPred M (fun N ρ ↦ ∃ x ∈ N, P x N ρ) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  refine ⟨.ex (φ.reindex consInterleaveMap), σ, hσ, fun N _ hN ρ hρ ↦ ?_⟩
  simp only [realize_ex, realize_reindex, envCons_interleave_comp]
  refine exists_congr fun x ↦ and_congr_right fun hx ↦ ?_
  exact h N hN (envCons x ρ) fun i ↦ by cases i with | zero => exact hx | succ i => exact hρ i

theorem all {P : ZFSet.{u} → Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : UPred M (fun N ρ ↦ P (ρ 0) N (fun n ↦ ρ (n + 1)))) :
    UPred M (fun N ρ ↦ ∀ x ∈ N, P x N ρ) :=
  (ex (P := fun x N ρ ↦ ¬ P x N ρ) hP.not).not.of_iff fun _ _ _ _ _ ↦ by simp

theorem bex (hM : M.Nonempty) (k : ℕ) {P : ZFSet.{u} → Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : UPred M (fun N ρ ↦ P (ρ 0) N (fun n ↦ ρ (n + 1)))) :
    UPred M (fun N ρ ↦ ∃ x ∈ ρ k, P x N ρ) :=
  (ex (P := fun x N ρ ↦ x ∈ ρ k ∧ P x N ρ) ((mem hM 0 (k + 1)).and hP)).of_iff
    fun _ _ _ _ hρ ↦ ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩, fun ⟨x, h, h'⟩ ↦ ⟨x, trans (hρ k) h, h, h'⟩⟩

theorem ball (hM : M.Nonempty) (k : ℕ) {P : ZFSet.{u} → Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : UPred M (fun N ρ ↦ P (ρ 0) N (fun n ↦ ρ (n + 1)))) :
    UPred M (fun N ρ ↦ ∀ x ∈ ρ k, P x N ρ) :=
  (bex hM k (P := fun x N ρ ↦ ¬ P x N ρ) hP.not).not.of_iff fun _ _ _ _ _ ↦ by simp

theorem mem_const {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) : UPred M (fun _ ρ ↦ ρ i ∈ c) :=
  ((mem ⟨c, hc⟩ (i + 1) 0).spec hc).of_iff fun _ _ _ _ _ ↦ Iff.rfl

theorem eq_const {c : ZFSet.{u}} (hc : c ∈ M) (i : ℕ) : UPred M (fun _ ρ ↦ ρ i = c) :=
  ((eq ⟨c, hc⟩ (i + 1) 0).spec hc).of_iff fun _ _ _ _ _ ↦ Iff.rfl

theorem bex_const {c : ZFSet.{u}} (hc : c ∈ M)
    {P : ZFSet.{u} → Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : UPred M (fun N ρ ↦ P (ρ 0) N (fun n ↦ ρ (n + 1)))) :
    UPred M (fun N ρ ↦ ∃ x ∈ c, P x N ρ) :=
  (ex (P := fun x N ρ ↦ x ∈ c ∧ P x N ρ) ((mem_const hc 0).and hP)).of_iff
    fun _ _ hN _ _ ↦ ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩, fun ⟨x, h, h'⟩ ↦ ⟨x, trans (hN hc) h, h, h'⟩⟩

theorem ball_const {c : ZFSet.{u}} (hc : c ∈ M)
    {P : ZFSet.{u} → Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : UPred M (fun N ρ ↦ P (ρ 0) N (fun n ↦ ρ (n + 1)))) :
    UPred M (fun N ρ ↦ ∀ x ∈ c, P x N ρ) :=
  (bex_const hc (P := fun x N ρ ↦ ¬ P x N ρ) hP.not).not.of_iff fun _ _ _ _ _ ↦ by simp

/-- Predicates given by pure formulas are uniform. -/
theorem of_pure (hM : M.Nonempty) (hP : PureFormula P) : UPred M P := by
  obtain ⟨c, hc⟩ := hM
  obtain ⟨φ, h⟩ := hP
  refine ⟨φ.reindex (2 * ·), fun _ ↦ c, fun _ ↦ hc, fun N _ _ ρ hρ ↦ ?_⟩
  rw [realize_reindex, show interleave ρ (fun _ ↦ c) ∘ (2 * ·) = ρ from
    funext fun _ ↦ interleave_even _ _ _]
  exact (h N trans ρ hρ).symm

/-- A uniform predicate is definable in each model. -/
theorem definable (hP : UPred M P) {N : Set ZFSet.{u}} [TransitiveModel N] (hN : M ⊆ N) :
    DefinablePred N (P N) :=
  let ⟨φ, σ, hσ, h⟩ := hP
  ⟨φ, σ, fun i ↦ hN (hσ i), h N hN⟩

/-- The assignment `σ 0, …, σ (m - 1), ρ 0, ρ 1, …`. -/
private def pre (σ : ℕ → ZFSet.{u}) (m : ℕ) (ρ : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u} :=
  fun i ↦ if i < m then σ i else ρ (i - m)

private theorem pre_mem {N : Set ZFSet.{u}} {σ ρ : ℕ → ZFSet.{u}} (hσ : ∀ i, σ i ∈ N)
    (hρ : ∀ i, ρ i ∈ N) (m i : ℕ) : pre σ m ρ i ∈ N := by
  unfold pre
  split_ifs
  exacts [hσ i, hρ _]

private theorem cons_mem {N : Set ZFSet.{u}} {x : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} (hx : x ∈ N)
    (hρ : ∀ i, ρ i ∈ N) (i : ℕ) : envCons x ρ i ∈ N := by
  cases i with
  | zero => exact hx
  | succ i => exact hρ i

/-- Finitely many parameters are joined to one. -/
private theorem exists_joined [TransitiveModel M] (m : ℕ) :
    ∀ (Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop), PureFormula Ψ → ∀ σ : ℕ → ZFSet.{u},
      (∀ i, σ i ∈ M) → ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧ ∃ c ∈ M,
        ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M ⊆ N → ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ N) →
          (Φ N (envCons c ρ) ↔ Ψ N (pre σ m ρ)) := by
  induction m with
  | zero =>
    intro Ψ hΨ σ hσ
    exact ⟨_, hΨ.reindex (· + 1), σ 0, hσ 0, fun N _ hN ρ hρ ↦ Iff.rfl⟩
  | succ m ih =>
    intro Ψ hΨ σ hσ
    obtain ⟨Φ, hΦ, c, hc, h⟩ := ih _
      (hΨ.reindex fun | 0 => m | i + 1 => if i < m then i else i + 1) (fun i ↦ σ (i + 1))
      fun i ↦ hσ (i + 1)
    have h1 := ((PureDelta0.isPair 1 0 2).toPureFormula.and
      (hΦ.reindex fun | 0 => 0 | 1 => 1 | i + 2 => i + 3)).ex.ex
    refine ⟨_, h1, ZFSet.pair (σ 0) c, pair_mem (hσ 0) hc, fun N _ hN ρ hρ ↦ ?_⟩
    have he : pre (fun i ↦ σ (i + 1)) m (envCons (σ 0) ρ) ∘
        (fun | 0 => m | i + 1 => if i < m then i else i + 1 : ℕ → ℕ) = pre σ (m + 1) ρ := by
      funext i
      cases i with
      | zero => simp [pre]
      | succ i =>
        by_cases hi : i < m
        · simp [pre, hi]
        · have h2 : i + 1 - m = i - m + 1 := by omega
          simp [pre, hi, h2, show ¬ i + 1 < m by omega]
    have hc' (a b : ZFSet.{u}) : (envCons b (envCons a (envCons (ZFSet.pair (σ 0) c) ρ))) ∘
        (fun | 0 => 0 | 1 => 1 | i + 2 => i + 3 : ℕ → ℕ) = envCons b (envCons a ρ) := by
      funext i
      match i with
      | 0 => rfl
      | 1 => rfl
      | _ + 2 => rfl
    have h2 := h N hN (envCons (σ 0) ρ) (cons_mem (hN (hσ 0)) hρ)
    rw [he] at h2
    rw [← h2]
    constructor
    · rintro ⟨a, -, b, -, h3, h4⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h3 : ZFSet.pair (σ 0) c = ZFSet.pair a b)
      rwa [hc'] at h4
    · intro h3
      exact ⟨_, hN (hσ 0), c, hN hc, rfl, by rwa [hc']⟩

/-- **One parameter.** A uniform predicate is given by a pure formula with one parameter. -/
theorem exists_pure [TransitiveModel M] (hP : UPred M P) :
    ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧ ∃ c ∈ M,
      ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M ⊆ N → ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ N) →
        (Φ N (envCons c ρ) ↔ P N ρ) := by
  obtain ⟨φ, σ, hσ, h⟩ := hP
  let g : ℕ → ℕ := fun n ↦ if n % 2 = 0 then n / 2 + φ.freeBound else n / 2
  obtain ⟨Φ, hΦ, c, hc, h'⟩ := exists_joined (M := M) φ.freeBound
    (fun N ρ ↦ Realize N (φ.reindex g) ρ) ⟨φ.reindex g, fun _ _ _ _ ↦ Iff.rfl⟩ σ hσ
  refine ⟨Φ, hΦ, c, hc, fun N _ hN ρ hρ ↦ ?_⟩
  rw [h' N hN ρ hρ, h N hN ρ hρ, realize_reindex]
  refine realize_congr_freeBound fun i hi ↦ ?_
  obtain ⟨n, rfl | rfl⟩ : ∃ n, i = 2 * n ∨ i = 2 * n + 1 := ⟨i / 2, by omega⟩
  · rw [interleave_even]
    simp [g, pre]
  · rw [interleave_odd]
    have h1 : n < φ.freeBound := by omega
    simp [g, pre, show (2 * n + 1) / 2 = n by omega, h1]

end UPred

end TopologyByExample.TrivialAutomorphisms
