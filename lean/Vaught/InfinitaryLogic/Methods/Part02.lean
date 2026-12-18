/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import InfinitaryLogic.Descriptive.Part01
public import InfinitaryLogic.Lomega1omega.All
public import InfinitaryLogic.Methods.Part01
public import Mathlib.Data.Finset.Sort
public import Mathlib.ModelTheory.Semantics
public import Mathlib.Order.Interval.Finset.Fin

/-!
# `InfinitaryLogic.Methods.Part02`

Consolidated from 19 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: InfinitaryLogic.Methods.Henkin.CountableCompletion.FairEnumeration
section _Consolidated_001

/-!
# Fair enumeration for a fragment-relative consistency property (issue #8 tranche 2, commit 3)

Generic over a universe `U` and a `ConsistencyPropertyEqOn U`: a finite consistent `S₀ ⊆ U`
extends to a Henkin-complete `S* ⊇ S₀`. The schedule is a **prefix sweep** — `stage (n+1)`
processes requests `0,…,n` starting from `stage n` — so, given a surjection `e : ℕ → Request U`,
each request `e k` is processed during every sweep after `k` (fairness with no arithmetic about
`Nat.pair`), while each sweep adds only finitely many sentences.

Branching / witness rules make a classical choice at the moment the request fires; the
triggering sentence stays present, so re-processing is harmless. The union `S*` is never claimed
to be in `C.sets` (Finding 1) — only that each closure target cohabits a later stage.

Named lemmas exposed for the inseparable-pair instance and the limit proof: the schedule
(`stage_mono`, `subset_stage`, `stage_subset_U`; stage-in-`C.sets` is automatic via the `SetIn`
subtype), the firing API (`request_fires_after` — every request fires in a sweep after any given
stage, via `beforeRequest`/`process_beforeRequest_eq_sweep`/`sweep_mono`), and finite-stage
preservation (`finite_stage`).

The remaining piece (the `HenkinComplete Sstar` acceptance theorem) is the per-field limit proof;
it consumes `request_fires_after` plus per-request "what `process` adds" facts.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure Classical

variable {L : Language.{0, 0}} {U : Set L[[ℕ]].Sentenceω}

/-- A scheduling request. Decomposition rules dispatch on the trigger's outermost shape; `idx`
supplies the per-index parameter (component / instance / which negated-implication conclusion)
and is ignored by the classical-choice rules. -/
inductive Request (U : Set L[[ℕ]].Sentenceω) where
  | decompose (t : U) (idx : ℕ)
  | impC1 (t : U)
  | eqRefl (c : ℕ)
  | eqSymm (a b : ℕ)
  | eqTrans (a b d : ℕ)
  | relCongr (l : ℕ) (R : L.Relations l) (g : Fin l → ℕ) (i : Fin l) (b : ℕ)

namespace Request

/-- The request type is countable when `U` and the relation symbols are. -/
instance instCountable [Countable U] [Countable (Σ l, L.Relations l)] :
    Countable (Request U) := by
  have : ∀ l, Countable (L.Relations l) := countable_relations_each
  let f : Request U → (U × ℕ) ⊕ U ⊕ ℕ ⊕ (ℕ × ℕ) ⊕ (ℕ × ℕ × ℕ) ⊕
      (Σ l, L.Relations l × (Fin l → ℕ) × Fin l × ℕ) :=
    fun r => match r with
      | .decompose t idx => .inl (t, idx)
      | .impC1 t => .inr (.inl t)
      | .eqRefl c => .inr (.inr (.inl c))
      | .eqSymm a b => .inr (.inr (.inr (.inl (a, b))))
      | .eqTrans a b d => .inr (.inr (.inr (.inr (.inl (a, b, d)))))
      | .relCongr l R g i b => .inr (.inr (.inr (.inr (.inr ⟨l, R, g, i, b⟩))))
  have hf : Function.Injective f := by
    intro r₁ r₂ h
    cases r₁ <;> cases r₂ <;>
      simp only [f, reduceCtorEq, Sum.inl.injEq, Sum.inr.injEq, Prod.mk.injEq,
        Sigma.mk.injEq] at h
    · obtain ⟨rfl, rfl⟩ := h; rfl
    · obtain rfl := h; rfl
    · obtain rfl := h; rfl
    · obtain ⟨rfl, rfl⟩ := h; rfl
    · obtain ⟨rfl, rfl, rfl⟩ := h; rfl
    · obtain ⟨rfl, h⟩ := h
      rw [heq_eq_eq] at h
      obtain ⟨rfl, rfl, rfl, rfl⟩ := h; rfl
  exact hf.countable

end Request

/-! ## One processing step -/

/-- A member of the consistency family, bundled with its membership proof. -/
abbrev SetIn (P : ConsistencyPropertyEqOn U) := {T : Set L[[ℕ]].Sentenceω // T ∈ P.sets}

variable {P : ConsistencyPropertyEqOn U}

/-- Process a decomposition request: if the trigger `t` is present, add the target dictated by
its outermost shape (the per-index rules use `idx`; the branching/witness rules choose
classically). -/
noncomputable def processDecompose (S : SetIn P) (t : U) (idx : ℕ) : SetIn P :=
  if hs : (t : L[[ℕ]].Sentenceω) ∈ S.1 then
    match heq : (t : L[[ℕ]].Sentenceω) with
    | .imp (.imp φ ψ) .falsum =>
      -- C1' (also subsumes C2 double-negation when `ψ = falsum`): add `φ` or `ψ.not`.
      have hmem : ((BoundedFormulaInf.imp φ ψ).imp BoundedFormulaInf.falsum) ∈ S.1 := heq ▸ hs
      if idx = 0 then ⟨S.1 ∪ {φ}, (P.C1_neg_imp S.1 S.2 φ ψ hmem).1⟩
      else ⟨S.1 ∪ {ψ.not}, (P.C1_neg_imp S.1 S.2 φ ψ hmem).2⟩
    | .imp (.iInf φs) .falsum =>
      -- C3': choose a component whose negation stays consistent.
      have hmem : ((BoundedFormulaInf.iInf φs).imp BoundedFormulaInf.falsum) ∈ S.1 := heq ▸ hs
      let h := P.C3_neg_iInf S.1 S.2 φs hmem
      ⟨S.1 ∪ {(φs h.choose).not}, h.choose_spec⟩
    | .imp (.iSup φs) .falsum =>
      -- C4': every component's negation is consistent; add the `idx`-th.
      have hmem : ((BoundedFormulaInf.iSup φs).imp BoundedFormulaInf.falsum) ∈ S.1 := heq ▸ hs
      ⟨S.1 ∪ {(φs idx).not}, P.C4_neg_iSup S.1 S.2 φs hmem idx⟩
    | .imp (.all φ) .falsum =>
      -- negated universal: choose a witness.
      have hmem : ((BoundedFormulaInf.all φ).imp BoundedFormulaInf.falsum) ∈ S.1 := heq ▸ hs
      let h := P.neg_all_witness S.1 S.2 φ hmem
      ⟨S.1 ∪ {(instConst h.choose φ).not}, h.choose_spec⟩
    | .imp φ ψ =>
      -- C1: add whichever branch is consistent.
      have hmem : (BoundedFormulaInf.imp φ ψ) ∈ S.1 := heq ▸ hs
      if hb : S.1 ∪ {φ.not} ∈ P.sets then ⟨S.1 ∪ {φ.not}, hb⟩
      else ⟨S.1 ∪ {ψ}, (P.C1_imp S.1 S.2 φ ψ hmem).resolve_left hb⟩
    | .iInf φs =>
      have hmem : (BoundedFormulaInf.iInf φs) ∈ S.1 := heq ▸ hs
      ⟨S.1 ∪ {φs idx}, P.C3_iInf S.1 S.2 φs hmem idx⟩
    | .iSup φs =>
      have hmem : (BoundedFormulaInf.iSup φs) ∈ S.1 := heq ▸ hs
      let h := P.C4_iSup S.1 S.2 φs hmem
      ⟨S.1 ∪ {φs h.choose}, h.choose_spec⟩
    | .all φ =>
      have hmem : (BoundedFormulaInf.all φ) ∈ S.1 := heq ▸ hs
      ⟨S.1 ∪ {instConst idx φ}, P.all_inst S.1 S.2 φ hmem idx⟩
    | _ => S
  else S

/-- Process a `C1` request: inspects only the **outer** `imp` constructor (so it reduces on
`φ.imp ψ` regardless of whether `φ`/`ψ` later specialize to the negation encoding — the field
that a shape-dispatching `decompose` leaves stuck). -/
noncomputable def processImpC1 (S : SetIn P) (t : U) : SetIn P :=
  if hs : (t : L[[ℕ]].Sentenceω) ∈ S.1 then
    match heq : (t : L[[ℕ]].Sentenceω) with
    | .imp φ ψ =>
      have hmem : (BoundedFormulaInf.imp φ ψ) ∈ S.1 := heq ▸ hs
      if hb : S.1 ∪ {φ.not} ∈ P.sets then ⟨S.1 ∪ {φ.not}, hb⟩
      else ⟨S.1 ∪ {ψ}, (P.C1_imp S.1 S.2 φ ψ hmem).resolve_left hb⟩
    | _ => S
  else S

/-- Process one request. -/
noncomputable def process (S : SetIn P) : Request U → SetIn P
  | .decompose t idx => processDecompose S t idx
  | .impC1 t => processImpC1 S t
  | .eqRefl c => ⟨S.1 ∪ {constEq c c}, P.eq_refl S.1 S.2 c⟩
  | .eqSymm a b =>
    if h : constEq a b ∈ S.1 then ⟨S.1 ∪ {constEq b a}, P.eq_symm S.1 S.2 a b h⟩ else S
  | .eqTrans a b d =>
    if h : constEq a b ∈ S.1 ∧ constEq b d ∈ S.1 then
      ⟨S.1 ∪ {constEq a d}, P.eq_trans S.1 S.2 a b d h.1 h.2⟩ else S
  | .relCongr l R g i b =>
    if h : relInst R g ∈ S.1 ∧ constEq (g i) b ∈ S.1 then
      ⟨S.1 ∪ {relInst R (Function.update g i b)}, P.rel_congr S.1 S.2 l R g i b h.1 h.2⟩ else S

/-- Processing only grows the set (`processDecompose`). -/
theorem subset_processDecompose (S : SetIn P) (t : U) (idx : ℕ) :
    S.1 ⊆ (processDecompose S t idx).1 := by
  unfold processDecompose
  split
  · split <;> (try split) <;>
      first | exact Set.subset_union_left | exact subset_rfl
  · exact subset_rfl

theorem subset_processImpC1 (S : SetIn P) (t : U) : S.1 ⊆ (processImpC1 S t).1 := by
  unfold processImpC1
  split
  · split <;> (try split) <;> first | exact Set.subset_union_left | exact subset_rfl
  · exact subset_rfl

/-- Processing only grows the set. -/
theorem subset_process (S : SetIn P) (r : Request U) : S.1 ⊆ (process S r).1 := by
  cases r with
  | decompose t idx => exact subset_processDecompose S t idx
  | impC1 t => exact subset_processImpC1 S t
  | eqRefl c => exact Set.subset_union_left
  | eqSymm a b =>
    simp only [process]; split_ifs <;> first | exact Set.subset_union_left | exact subset_rfl
  | eqTrans a b d =>
    simp only [process]; split_ifs <;> first | exact Set.subset_union_left | exact subset_rfl
  | relCongr l R g i b =>
    simp only [process]; split_ifs <;> first | exact Set.subset_union_left | exact subset_rfl

/-! ## The prefix-sweep schedule -/

variable (e : ℕ → Request U)

/-- One sweep: process requests `e 0, …, e n` in order. -/
noncomputable def sweep (S : SetIn P) : ℕ → SetIn P
  | 0 => process S (e 0)
  | (n + 1) => process (sweep S n) (e (n + 1))

/-- `stage (n+1)` processes requests `0,…,n` starting from `stage n`. -/
noncomputable def stage (S₀ : SetIn P) : ℕ → SetIn P
  | 0 => S₀
  | (n + 1) => sweep e (stage S₀ n) n

theorem subset_sweep (S : SetIn P) (n : ℕ) : S.1 ⊆ (sweep e S n).1 := by
  induction n with
  | zero => exact subset_process S (e 0)
  | succ n ih => exact ih.trans (subset_process (sweep e S n) (e (n + 1)))

/-- **Stage monotonicity** (one step). -/
theorem stage_subset_succ (S₀ : SetIn P) (n : ℕ) : (stage e S₀ n).1 ⊆ (stage e S₀ (n + 1)).1 :=
  subset_sweep e (stage e S₀ n) n

/-- **Stage monotonicity**. -/
theorem stage_mono (S₀ : SetIn P) {m n : ℕ} (h : m ≤ n) :
    (stage e S₀ m).1 ⊆ (stage e S₀ n).1 := by
  induction n with
  | zero => rw [Nat.le_zero.mp h]
  | succ n ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp (Nat.lt_succ_of_le h) with h' | rfl
    · exact (ih (Nat.lt_succ_iff.mp h')).trans (stage_subset_succ e S₀ n)
    · exact subset_rfl

/-- **`S₀ ⊆` every stage**. -/
theorem subset_stage (S₀ : SetIn P) (n : ℕ) : S₀.1 ⊆ (stage e S₀ n).1 :=
  stage_mono e S₀ (Nat.zero_le n)

/-- **Each stage lies in `U`**. -/
theorem stage_subset_U (S₀ : SetIn P) (n : ℕ) : (stage e S₀ n).1 ⊆ U :=
  P.subset_U _ (stage e S₀ n).2

/-- **The limit** of the enumeration. -/
noncomputable def Sstar (S₀ : SetIn P) : Set L[[ℕ]].Sentenceω := ⋃ n, (stage e S₀ n).1

theorem subset_Sstar (S₀ : SetIn P) : S₀.1 ⊆ Sstar e S₀ :=
  fun _ hx => Set.mem_iUnion.mpr ⟨0, hx⟩

theorem Sstar_subset_U (S₀ : SetIn P) : Sstar e S₀ ⊆ U :=
  Set.iUnion_subset fun n => stage_subset_U e S₀ n

theorem mem_Sstar_iff (S₀ : SetIn P) {x : L[[ℕ]].Sentenceω} :
    x ∈ Sstar e S₀ ↔ ∃ n, x ∈ (stage e S₀ n).1 := Set.mem_iUnion

/-! ## The firing API -/

/-- The accumulated set just before request `e k` is processed in a sweep from `S`. -/
noncomputable def beforeRequest (S : SetIn P) : ℕ → SetIn P
  | 0 => S
  | (k + 1) => sweep e S k

theorem subset_beforeRequest (S : SetIn P) (k : ℕ) : S.1 ⊆ (beforeRequest e S k).1 := by
  cases k with
  | zero => exact subset_rfl
  | succ k => exact subset_sweep e S k

/-- Processing `e k` at its accumulated point advances the sweep by one — nearly definitional. -/
theorem process_beforeRequest_eq_sweep (S : SetIn P) (k : ℕ) :
    process (beforeRequest e S k) (e k) = sweep e S k := by
  cases k <;> rfl

/-- Sweeps are monotone in the number of requests processed. -/
theorem sweep_mono (S : SetIn P) {k n : ℕ} (h : k ≤ n) : (sweep e S k).1 ⊆ (sweep e S n).1 := by
  induction n with
  | zero => rw [Nat.le_zero.mp h]
  | succ n ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp (Nat.lt_succ_of_le h) with h' | rfl
    · exact (ih (Nat.lt_succ_iff.mp h')).trans (subset_process (sweep e S n) (e (n + 1)))
    · exact subset_rfl

/-- **The firing consumer lemma** (fairness): for a surjective schedule, every request fires in
some sweep after any given stage `m` — the pre-accumulator contains `stage m`, and the process
output at the firing lands inside `stage (n+1)`. -/
theorem request_fires_after (he : Function.Surjective e) (S₀ : SetIn P) (r : Request U) (m : ℕ) :
    ∃ n, m ≤ n ∧ ∃ acc : SetIn P,
      (stage e S₀ m).1 ⊆ acc.1 ∧ (process acc r).1 ⊆ (stage e S₀ (n + 1)).1 := by
  obtain ⟨k, rfl⟩ := he r
  refine ⟨max m k, le_max_left m k, beforeRequest e (stage e S₀ (max m k)) k,
    (stage_mono e S₀ (le_max_left m k)).trans (subset_beforeRequest e _ k), ?_⟩
  rw [process_beforeRequest_eq_sweep]
  exact sweep_mono e (stage e S₀ (max m k)) (le_max_right m k)

/-! ## Finite-stage preservation -/

theorem finite_processDecompose {S : SetIn P} (t : U) (idx : ℕ) (hS : S.1.Finite) :
    (processDecompose S t idx).1.Finite := by
  unfold processDecompose
  split
  · split <;> (try split) <;>
      first | exact hS.union (Set.finite_singleton _) | exact hS
  · exact hS

theorem finite_processImpC1 {S : SetIn P} (t : U) (hS : S.1.Finite) :
    (processImpC1 S t).1.Finite := by
  unfold processImpC1
  split
  · split <;> (try split) <;> first | exact hS.union (Set.finite_singleton _) | exact hS
  · exact hS

theorem finite_process {S : SetIn P} (r : Request U) (hS : S.1.Finite)
    : (process S r).1.Finite := by
  cases r with
  | decompose t idx => exact finite_processDecompose t idx hS
  | impC1 t => exact finite_processImpC1 t hS
  | eqRefl c => exact hS.union (Set.finite_singleton _)
  | eqSymm a b =>
    simp only [process]; split_ifs <;> first | exact hS.union (Set.finite_singleton _) | exact hS
  | eqTrans a b d =>
    simp only [process]; split_ifs <;> first | exact hS.union (Set.finite_singleton _) | exact hS
  | relCongr l R g i b =>
    simp only [process]; split_ifs <;> first | exact hS.union (Set.finite_singleton _) | exact hS

theorem finite_sweep {S : SetIn P} (hS : S.1.Finite) (n : ℕ) : (sweep e S n).1.Finite := by
  induction n with
  | zero => exact finite_process (e 0) hS
  | succ n ih => exact finite_process (e (n + 1)) ih

/-- **Finite-stage preservation**: from a finite initial set, every stage is finite (documenting
that the construction stays inside the finite-pair instance). -/
theorem finite_stage {S₀ : SetIn P} (hS₀ : S₀.1.Finite) (n : ℕ) : (stage e S₀ n).1.Finite := by
  induction n with
  | zero => exact hS₀
  | succ n ih => exact finite_sweep e ih n

/-! ## What each firing adds (process specs) -/

theorem spec_impC1 (acc : SetIn P) (φ ψ : L[[ℕ]].Sentenceω) (hU : (φ.imp ψ) ∈ U)
    (hmem : φ.imp ψ ∈ acc.1) :
    φ.not ∈ (process acc (.impC1 ⟨φ.imp ψ, hU⟩)).1 ∨ ψ ∈ (process acc (.impC1 ⟨φ.imp ψ,
        hU⟩)).1 := by
  show φ.not ∈ (processImpC1 acc ⟨φ.imp ψ, hU⟩).1 ∨ ψ ∈ (processImpC1 acc ⟨φ.imp ψ, hU⟩).1
  simp only [processImpC1, dite_eq_left hmem]
  split_ifs <;> [left; right] <;> exact Set.mem_union_right _ rfl

theorem spec_negImp (acc : SetIn P) (φ ψ : L[[ℕ]].Sentenceω) (hU : ((φ.imp ψ).not) ∈ U)
    (hmem : (φ.imp ψ).not ∈ acc.1) (idx : ℕ) :
    (idx = 0 → φ ∈ (process acc (.decompose ⟨(φ.imp ψ).not, hU⟩ idx)).1) ∧
    (idx ≠ 0 → ψ.not ∈ (process acc (.decompose ⟨(φ.imp ψ).not, hU⟩ idx)).1) := by
  simp only [process, processDecompose, dite_eq_left hmem]
  by_cases hidx : idx = 0
  · rw [ite_eq_left hidx]
    exact ⟨fun _ => Set.mem_union_right _ rfl, fun h => absurd hidx h⟩
  · rw [ite_eq_right hidx]
    exact ⟨fun h => absurd h hidx, fun _ => Set.mem_union_right _ rfl⟩

theorem spec_iInf (acc : SetIn P) (φs : ℕ → L[[ℕ]].Sentenceω)
    (hU : (BoundedFormulaω.iInf φs) ∈ U) (idx : ℕ) (hmem : BoundedFormulaω.iInf φs ∈ acc.1) :
    φs idx ∈ (process acc (.decompose ⟨BoundedFormulaω.iInf φs, hU⟩ idx)).1 := by
  show φs idx ∈ (processDecompose acc ⟨BoundedFormulaω.iInf φs, hU⟩ idx).1
  simp only [processDecompose, dite_eq_left hmem]
  exact Set.mem_union_right _ rfl

theorem spec_negIInf (acc : SetIn P) (φs : ℕ → L[[ℕ]].Sentenceω)
    (hU : ((BoundedFormulaω.iInf φs).not) ∈ U) (idx : ℕ)
    (hmem : (BoundedFormulaω.iInf φs).not ∈ acc.1) :
    ∃ k, (φs k).not ∈ (process acc (.decompose ⟨(BoundedFormulaω.iInf φs).not, hU⟩ idx)).1 := by
  show ∃ k, (φs k).not ∈ (processDecompose acc ⟨(BoundedFormulaω.iInf φs).not, hU⟩ idx).1
  simp only [processDecompose, dite_eq_left hmem]
  exact ⟨_, Set.mem_union_right _ rfl⟩

theorem spec_iSup (acc : SetIn P) (φs : ℕ → L[[ℕ]].Sentenceω)
    (hU : (BoundedFormulaω.iSup φs) ∈ U) (idx : ℕ) (hmem : BoundedFormulaω.iSup φs ∈ acc.1) :
    ∃ k, φs k ∈ (process acc (.decompose ⟨BoundedFormulaω.iSup φs, hU⟩ idx)).1 := by
  show ∃ k, φs k ∈ (processDecompose acc ⟨BoundedFormulaω.iSup φs, hU⟩ idx).1
  simp only [processDecompose, dite_eq_left hmem]
  exact ⟨_, Set.mem_union_right _ rfl⟩

theorem spec_negISup (acc : SetIn P) (φs : ℕ → L[[ℕ]].Sentenceω)
    (hU : ((BoundedFormulaω.iSup φs).not) ∈ U) (idx : ℕ)
    (hmem : (BoundedFormulaω.iSup φs).not ∈ acc.1) :
    (φs idx).not ∈ (process acc (.decompose ⟨(BoundedFormulaω.iSup φs).not, hU⟩ idx)).1 := by
  show (φs idx).not ∈ (processDecompose acc ⟨(BoundedFormulaω.iSup φs).not, hU⟩ idx).1
  simp only [processDecompose, dite_eq_left hmem]
  exact Set.mem_union_right _ rfl

theorem spec_allInst (acc : SetIn P) (φ : L[[ℕ]].BoundedFormulaω Empty 1)
    (hU : (φ.all) ∈ U) (idx : ℕ) (hmem : φ.all ∈ acc.1) :
    instConst idx φ ∈ (process acc (.decompose ⟨φ.all, hU⟩ idx)).1 := by
  show instConst idx φ ∈ (processDecompose acc ⟨φ.all, hU⟩ idx).1
  simp only [processDecompose, dite_eq_left hmem]
  exact Set.mem_union_right _ rfl

theorem spec_negAll (acc : SetIn P) (φ : L[[ℕ]].BoundedFormulaω Empty 1)
    (hU : (φ.all.not) ∈ U) (idx : ℕ) (hmem : φ.all.not ∈ acc.1) :
    ∃ c, (instConst c φ).not ∈ (process acc (.decompose ⟨φ.all.not, hU⟩ idx)).1 := by
  show ∃ c, (instConst c φ).not ∈ (processDecompose acc ⟨φ.all.not, hU⟩ idx).1
  simp only [processDecompose, dite_eq_left hmem]
  exact ⟨_, Set.mem_union_right _ rfl⟩

theorem spec_eqRefl (acc : SetIn P) (c : ℕ) :
    constEq c c ∈ (process acc (.eqRefl c)).1 := Set.mem_union_right _ rfl

theorem spec_eqSymm (acc : SetIn P) (a b : ℕ) (hmem : constEq a b ∈ acc.1) :
    constEq b a ∈ (process acc (.eqSymm a b)).1 := by
  simp only [process, dite_eq_left hmem]; exact Set.mem_union_right _ rfl

theorem spec_eqTrans (acc : SetIn P) (a b d : ℕ)
    (h1 : constEq a b ∈ acc.1) (h2 : constEq b d ∈ acc.1) :
    constEq a d ∈ (process acc (.eqTrans a b d)).1 := by
  simp only [process, dite_eq_left (⟨h1, h2⟩ : constEq a b ∈ acc.1 ∧ constEq b d ∈ acc.1)]
  exact Set.mem_union_right _ rfl

theorem spec_relCongr (acc : SetIn P) (l : ℕ) (R : L.Relations l) (g : Fin l → ℕ) (i : Fin l)
    (b : ℕ) (h1 : relInst R g ∈ acc.1) (h2 : constEq (g i) b ∈ acc.1) :
    relInst R (Function.update g i b) ∈ (process acc (.relCongr l R g i b)).1 := by
  simp only [process, dite_eq_left (⟨h1, h2⟩ : relInst R g ∈ acc.1 ∧ constEq (g i) b ∈ acc.1)]
  exact Set.mem_union_right _ rfl

/-! ## The limit is Henkin-complete -/

variable (he : Function.Surjective e) (S₀ : SetIn P)

include he

/-- If a firing of `r` on any accumulator containing `member` adds `target`, and `member ∈ S*`,
then `target ∈ S*`. -/
theorem mem_Sstar_of_fires {member target : L[[ℕ]].Sentenceω} (r : Request U)
    (hmem : member ∈ Sstar e S₀)
    (hspec : ∀ acc : SetIn P, member ∈ acc.1 → target ∈ (process acc r).1) :
    target ∈ Sstar e S₀ := by
  obtain ⟨m, hm⟩ := (mem_Sstar_iff e S₀).mp hmem
  obtain ⟨n, _, acc, hacc, hout⟩ := request_fires_after e he S₀ r m
  exact (mem_Sstar_iff e S₀).mpr ⟨n + 1, hout (hspec acc (hacc hm))⟩

/-- Disjunctive variant (for branching fields). -/
theorem or_mem_Sstar_of_fires {member t₁ t₂ : L[[ℕ]].Sentenceω} (r : Request U)
    (hmem : member ∈ Sstar e S₀)
    (hspec : ∀ acc : SetIn P, member ∈ acc.1 →
      t₁ ∈ (process acc r).1 ∨ t₂ ∈ (process acc r).1) :
    t₁ ∈ Sstar e S₀ ∨ t₂ ∈ Sstar e S₀ := by
  obtain ⟨m, hm⟩ := (mem_Sstar_iff e S₀).mp hmem
  obtain ⟨n, _, acc, hacc, hout⟩ := request_fires_after e he S₀ r m
  rcases hspec acc (hacc hm) with h | h
  · exact Or.inl ((mem_Sstar_iff e S₀).mpr ⟨n + 1, hout h⟩)
  · exact Or.inr ((mem_Sstar_iff e S₀).mpr ⟨n + 1, hout h⟩)

/-- Existential variant (for witness fields). -/
theorem exists_mem_Sstar_of_fires {member : L[[ℕ]].Sentenceω} {α : Sort*}
    {motive : α → L[[ℕ]].Sentenceω} (r : Request U) (hmem : member ∈ Sstar e S₀)
    (hspec : ∀ acc : SetIn P, member ∈ acc.1 → ∃ a, motive a ∈ (process acc r).1) :
    ∃ a, motive a ∈ Sstar e S₀ := by
  obtain ⟨m, hm⟩ := (mem_Sstar_iff e S₀).mp hmem
  obtain ⟨n, _, acc, hacc, hout⟩ := request_fires_after e he S₀ r m
  obtain ⟨a, ha⟩ := hspec acc (hacc hm)
  exact ⟨a, (mem_Sstar_iff e S₀).mpr ⟨n + 1, hout ha⟩⟩

/-- Unconditional variant (for reflexivity, which has no trigger). -/
theorem mem_Sstar_of_fires_uncond {target : L[[ℕ]].Sentenceω} (r : Request U)
    (hspec : ∀ acc : SetIn P, target ∈ (process acc r).1) : target ∈ Sstar e S₀ := by
  obtain ⟨n, _, acc, _, hout⟩ := request_fires_after e he S₀ r 0
  exact (mem_Sstar_iff e S₀).mpr ⟨n + 1, hout (hspec acc)⟩

/-- Two-premise variant (for transitivity / relation congruence). -/
theorem mem_Sstar_of_fires₂ {m₁ m₂ target : L[[ℕ]].Sentenceω} (r : Request U)
    (h₁ : m₁ ∈ Sstar e S₀) (h₂ : m₂ ∈ Sstar e S₀)
    (hspec : ∀ acc : SetIn P, m₁ ∈ acc.1 → m₂ ∈ acc.1 → target ∈ (process acc r).1) :
    target ∈ Sstar e S₀ := by
  obtain ⟨n₁, hn₁⟩ := (mem_Sstar_iff e S₀).mp h₁
  obtain ⟨n₂, hn₂⟩ := (mem_Sstar_iff e S₀).mp h₂
  obtain ⟨n, _, acc, hacc, hout⟩ := request_fires_after e he S₀ r (max n₁ n₂)
  exact (mem_Sstar_iff e S₀).mpr ⟨n + 1, hout (hspec acc
    (hacc (stage_mono e S₀ (le_max_left n₁ n₂) hn₁))
    (hacc (stage_mono e S₀ (le_max_right n₁ n₂) hn₂)))⟩

/-- **The limit is Henkin-complete.** -/
theorem henkinComplete_Sstar : HenkinComplete U (Sstar e S₀) where
  subset_U := Sstar_subset_U e S₀
  no_falsum := by
    intro hf
    obtain ⟨n, hn⟩ := (mem_Sstar_iff e S₀).mp hf
    exact P.C0_no_falsum _ (stage e S₀ n).2 hn
  no_contradiction φ := by
    rintro ⟨h₁, h₂⟩
    obtain ⟨m₁, hm₁⟩ := (mem_Sstar_iff e S₀).mp h₁
    obtain ⟨m₂, hm₂⟩ := (mem_Sstar_iff e S₀).mp h₂
    exact P.C0_no_contradiction _ (stage e S₀ (max m₁ m₂)).2 φ
      ⟨stage_mono e S₀ (le_max_left m₁ m₂) hm₁, stage_mono e S₀ (le_max_right m₁ m₂) hm₂⟩
  imp φ ψ h :=
    or_mem_Sstar_of_fires e he S₀ (.impC1 ⟨φ.imp ψ, Sstar_subset_U e S₀ h⟩) h
      (fun acc hacc => spec_impC1 acc φ ψ _ hacc)
  neg_imp φ ψ h :=
    ⟨mem_Sstar_of_fires e he S₀ (.decompose ⟨(φ.imp ψ).not, Sstar_subset_U e S₀ h⟩ 0) h
        (fun acc hacc => (spec_negImp acc φ ψ _ hacc 0).1 rfl),
     mem_Sstar_of_fires e he S₀ (.decompose ⟨(φ.imp ψ).not, Sstar_subset_U e S₀ h⟩ 1) h
        (fun acc hacc => (spec_negImp acc φ ψ _ hacc 1).2 (by decide))⟩
  not_not φ h :=
    mem_Sstar_of_fires e he S₀ (.decompose ⟨φ.not.not, Sstar_subset_U e S₀ h⟩ 0) h
      (fun acc hacc => (spec_negImp acc φ BoundedFormulaω.falsum _ hacc 0).1 rfl)
  iInf φs h k :=
    mem_Sstar_of_fires e he S₀ (.decompose ⟨BoundedFormulaω.iInf φs, Sstar_subset_U e S₀ h⟩ k) h
      (fun acc hacc => spec_iInf acc φs _ k hacc)
  neg_iInf φs h :=
    exists_mem_Sstar_of_fires e he S₀
      (.decompose ⟨(BoundedFormulaω.iInf φs).not, Sstar_subset_U e S₀ h⟩ 0) h
      (fun acc hacc => spec_negIInf acc φs _ 0 hacc)
  iSup φs h :=
    exists_mem_Sstar_of_fires e he S₀
      (.decompose ⟨BoundedFormulaω.iSup φs, Sstar_subset_U e S₀ h⟩ 0) h
      (fun acc hacc => spec_iSup acc φs _ 0 hacc)
  neg_iSup φs h k :=
    mem_Sstar_of_fires e he S₀
      (.decompose ⟨(BoundedFormulaω.iSup φs).not, Sstar_subset_U e S₀ h⟩ k) h
      (fun acc hacc => spec_negISup acc φs _ k hacc)
  eq_refl c := mem_Sstar_of_fires_uncond e he S₀ (.eqRefl c) (fun acc => spec_eqRefl acc c)
  eq_symm a b h :=
    mem_Sstar_of_fires e he S₀ (.eqSymm a b) h (fun acc hacc => spec_eqSymm acc a b hacc)
  eq_trans a b d h₁ h₂ :=
    mem_Sstar_of_fires₂ e he S₀ (.eqTrans a b d) h₁ h₂
      (fun acc hm₁ hm₂ => spec_eqTrans acc a b d hm₁ hm₂)
  rel_congr l R g i b h₁ h₂ :=
    mem_Sstar_of_fires₂ e he S₀ (.relCongr l R g i b) h₁ h₂
      (fun acc hm₁ hm₂ => spec_relCongr acc l R g i b hm₁ hm₂)
  all_inst φ h c :=
    mem_Sstar_of_fires e he S₀ (.decompose ⟨φ.all, Sstar_subset_U e S₀ h⟩ c) h
      (fun acc hacc => spec_allInst acc φ _ c hacc)
  neg_all_witness φ h :=
    exists_mem_Sstar_of_fires e he S₀ (.decompose ⟨φ.all.not, Sstar_subset_U e S₀ h⟩ 0) h
      (fun acc hacc => spec_negAll acc φ _ 0 hacc)

omit he in
/-- **Fair enumeration** (the acceptance theorem): a consistent set in a `ConsistencyPropertyEqOn
U` (over a countable `U` and countable relation symbols) extends to a Henkin-complete `S* ⊇ S₀`
inside `U`. -/
theorem exists_henkinComplete [Countable U] [Countable (Σ l, L.Relations l)] :
    ∃ Sstar : Set L[[ℕ]].Sentenceω,
      S₀.1 ⊆ Sstar ∧ Sstar ⊆ U ∧ HenkinComplete U Sstar := by
  have : Nonempty (Request U) := ⟨.eqRefl 0⟩
  obtain ⟨e', he'⟩ := exists_surjective_nat (Request U)
  exact ⟨Sstar e' S₀, subset_Sstar e' S₀, Sstar_subset_U e' S₀,
    henkinComplete_Sstar e' he' S₀⟩

end FirstOrder.Language

end

end _Consolidated_001

-- Source: InfinitaryLogic.Methods.Henkin.CountableCompletion.QuotientTermModel
section _Consolidated_002

/-!
# The quotient term model and its atomic semantics (issue #8, commit 5a)

From a Henkin-complete set `S` (the output of commit 4b's `exists_henkinComplete_of_root`) over the
relational core `L[[ℕ]]`, this file builds the **closed-term quotient model** and establishes its
atomic semantics — everything the forward truth lemma (commit 5b) needs *below* formula induction.

Over a relational base every closed `L[[ℕ]]`-term collapses to a constant (`exists_eq_constTerm`),
so the equality relation on closed terms is the constant equality `constEq · · ∈ S`, and the
`HenkinComplete` atomic fields (`eq_refl`/`eq_symm`/`eq_trans`, `rel_congr`) supply exactly the
constant-specialized equality and congruence laws.

## Acceptance lemmas

* `qRel_equiv`: the equality-membership relation on closed terms is an equivalence.
* `qmk_eq_iff` / `qmk_constTerm_eq_iff`: `mk t = mk u` iff the collapsed constants are `S`-equal.
* `relInst_congr` / `relInst_congr_iff`: relation membership is invariant, coordinatewise, under
  `S`-equal arguments — the iterated tuple congruence, with the iff via equality symmetry.
* `qModelStructure`: the `L[[ℕ]]`-structure; `RelMap` on quotient tuples is well-defined by
  construction.
* `qterm_realize_eq_mk`: a closed term evaluates to its own quotient class.
* Positive/negative atomic realization: `qmk_eq_of_mem` / `qmk_ne_of_neg_mem` (equality) and
  `relMap_of_mem` / `not_relMap_of_neg_mem` (relations). The negative lemmas *reflect* through the
  representatives chosen by the quotient relation map (`relMap_qmk_iff`) and close with `C0`
  (`no_contradiction`) — not by any decisiveness or maximality of `S`.

**These atomic biconditionals are legitimate** — they follow from the quotient definition, atomic
congruence, and `C0` alone. There is no `M ⊨ φ ↔ φ ∈ S` for arbitrary `φ`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}} [L.IsRelational] {U S : Set L[[ℕ]].Sentenceω}

/-! ## The relational collapse of closed terms -/

/-- The constant a closed term collapses to over the relational core. -/
noncomputable def qtConst (t : L[[ℕ]].Term Empty) : ℕ := (exists_eq_constTerm t).choose

theorem eq_constTerm_qtConst (t : L[[ℕ]].Term Empty) : t = constTerm (qtConst t) :=
  (exists_eq_constTerm t).choose_spec

omit [L.IsRelational] in
theorem constTerm_injective {a b : ℕ}
    (h : (constTerm (L' := L) (J := ℕ) a) = constTerm b) : a = b := by
  simp only [constTerm] at h
  -- `Term.func.injEq` cannot fire: the goal spells the head symbol as `Sum.inr a`, typed
  -- `(constantsOn ℕ).Functions 0`, so it is not type-correct at `implicit` transparency.
  injection h with _ hf _
  exact Sum.inr.inj hf

theorem qtConst_constTerm (c : ℕ) : qtConst (constTerm (L' := L) (J := ℕ) c) = c :=
  constTerm_injective (eq_constTerm_qtConst (constTerm c)).symm

/-! ## The quotient carrier -/

/-- The equality relation on closed terms: their collapsed constants are `S`-equal. -/
def qRel (t u : L[[ℕ]].Term Empty) : Prop := constEq (L := L) (qtConst t) (qtConst u) ∈ S

/-- The equality relation is an equivalence (from the atomic equality fields of `S`). -/
theorem qRel_equiv (hsc : HenkinComplete U S) : Equivalence (qRel (L := L) (S := S)) where
  refl t := HenkinComplete.eq_refl hsc (qtConst t)
  symm {_ _} h := HenkinComplete.eq_symm hsc _ _ h
  trans {_ _ _} h1 h2 := HenkinComplete.eq_trans hsc _ _ _ h1 h2

/-- The setoid on closed terms. -/
def qSetoid (hsc : HenkinComplete U S) : Setoid (L[[ℕ]].Term Empty) :=
  ⟨qRel (S := S), qRel_equiv hsc⟩

/-- The quotient term model. -/
def QModel (hsc : HenkinComplete U S) := Quotient (qSetoid hsc)

/-- The class of a closed term. -/
def qmk (hsc : HenkinComplete U S) (t : L[[ℕ]].Term Empty) : QModel hsc :=
  Quotient.mk (qSetoid hsc) t

theorem qmk_eq_iff (hsc : HenkinComplete U S) (t u : L[[ℕ]].Term Empty) :
    qmk hsc t = qmk hsc u ↔ constEq (qtConst t) (qtConst u) ∈ S :=
  Quotient.eq (r := qSetoid hsc)

theorem qmk_constTerm_eq_iff (hsc : HenkinComplete U S) (a b : ℕ) :
    qmk hsc (constTerm a) = qmk hsc (constTerm b) ↔ constEq a b ∈ S := by
  rw [qmk_eq_iff, qtConst_constTerm, qtConst_constTerm]

/-! ## Iterated tuple congruence for relation instances -/

omit [L.IsRelational] in
/-- **Coordinatewise relation congruence**: `S`-equal argument tuples give the same relation
membership. Iterates the atomic one-coordinate congruence `HenkinComplete.rel_congr`. -/
theorem relInst_congr (hsc : HenkinComplete U S) {l : ℕ} (R : L.Relations l) (g g' : Fin l → ℕ)
    (h : ∀ i, constEq (g i) (g' i) ∈ S) (hg : relInst R g ∈ S) : relInst R g' ∈ S := by
  suffices H : ∀ k : ℕ, relInst R (fun i : Fin l => if (i : ℕ) < k then g' i else g i) ∈ S by
    have hl := H l
    simpa only [Fin.is_lt, ↓reduceIte] using hl
  intro k
  induction k with
  | zero => simpa only [not_lt_zero, ↓reduceIte] using hg
  | succ k ih =>
    by_cases hk : k < l
    · have key := HenkinComplete.rel_congr hsc l R
        (fun i : Fin l => if (i : ℕ) < k then g' i else g i) ⟨k, hk⟩ (g' ⟨k, hk⟩) ih
        (by simpa only [lt_self_iff_false, ↓reduceIte] using h ⟨k, hk⟩)
      have hupd : Function.update (fun i : Fin l => if (i : ℕ) < k then g' i else g i)
            (⟨k, hk⟩ : Fin l) (g' ⟨k, hk⟩)
            = (fun i : Fin l => if (i : ℕ) < k + 1 then g' i else g i) := by
        funext i
        by_cases hik : i = ⟨k, hk⟩
        · subst hik; simp only [Function.update_self, lt_add_iff_pos_right, Order.lt_one_iff,
            ↓reduceIte]
        · rw [Function.update_of_ne hik]
          have hne : (i : ℕ) ≠ k := fun hc => hik (Fin.ext hc)
          by_cases hlt : (i : ℕ) < k
          · rw [ite_eq_left hlt, ite_eq_left (by omega)]
          · rw [ite_eq_right hlt, ite_eq_right (by omega)]
      rw [hupd] at key
      exact key
    · have hstep : (fun i : Fin l => if (i : ℕ) < k + 1 then g' i else g i)
          = (fun i : Fin l => if (i : ℕ) < k then g' i else g i) := by
        funext i
        have hil : (i : ℕ) < l := i.2
        by_cases hlt : (i : ℕ) < k
        · rw [ite_eq_left hlt, ite_eq_left (by omega)]
        · rw [ite_eq_right hlt, ite_eq_right (by omega)]
      rw [hstep]; exact ih

omit [L.IsRelational] in
/-- The tuple congruence as an iff (using equality symmetry for the reverse). -/
theorem relInst_congr_iff (hsc : HenkinComplete U S) {l : ℕ} (R : L.Relations l) (g g' : Fin l → ℕ)
    (h : ∀ i, constEq (g i) (g' i) ∈ S) : relInst R g ∈ S ↔ relInst R g' ∈ S :=
  ⟨relInst_congr hsc R g g' h,
    relInst_congr hsc R g' g fun i => HenkinComplete.eq_symm hsc _ _ (h i)⟩

/-! ## The `L[[ℕ]]`-structure on the quotient -/

instance qfuncSuccIsEmpty (n : ℕ) : IsEmpty (L[[ℕ]].Functions (n + 1)) := by
  have : IsEmpty (L.Functions (n + 1)) := ‹L.IsRelational› (n + 1)
  have : IsEmpty ((constantsOn ℕ).Functions (n + 1)) := isEmpty_functions_constantsOn_succ
  exact instIsEmptySum

/-- The quotient term model as an `L[[ℕ]]`-structure. Function interpretation is the constant
embedding (higher arities are empty over the relational core); `RelMap` on a quotient tuple holds
iff some constant representatives make the atomic relation instance a member of `S`. -/
noncomputable instance qModelStructure (hsc : HenkinComplete U S) :
    L[[ℕ]].Structure (QModel hsc) where
  funMap {n} f _ :=
    match n, f with
    | 0, f => qmk hsc (Term.func f Fin.elim0)
    | (_ + 1), f => isEmptyElim f
  RelMap {n} R ts := ∃ g : Fin n → ℕ,
    (∀ i, ts i = qmk hsc (constTerm (g i))) ∧
    BoundedFormulaω.rel R (fun i => constTermS (g i)) ∈ S

/-- **Closed-term evaluation is its quotient class.** -/
theorem qterm_realize_eq_mk (hsc : HenkinComplete U S) (t : L[[ℕ]].Term Empty) :
    @Term.realize L[[ℕ]] (QModel hsc) (qModelStructure hsc) Empty Empty.elim t = qmk hsc t := by
  obtain ⟨c, rfl⟩ := exists_eq_constTerm t
  show @Structure.funMap L[[ℕ]] (QModel hsc) (qModelStructure hsc) 0 (Sum.inr c) _
    = qmk hsc (constTerm c)
  rfl

/-! ## Positive and negative atomic realization -/

/-- **`RelMap` of a constant tuple reflects to atomic membership.** Forward reflects through the
representatives chosen by the relation map (via the tuple congruence); backward is the identity
representative. -/
theorem relMap_qmk_iff (hsc : HenkinComplete U S) {l : ℕ} (R : L.Relations l) (g : Fin l → ℕ) :
    (qModelStructure hsc).RelMap (Sum.inl R) (fun i => qmk hsc (constTerm (g i)))
      ↔ relInst R g ∈ S := by
  constructor
  · rintro ⟨g', hqmk, hmem⟩
    have hcong : ∀ i, constEq (g i) (g' i) ∈ S :=
      fun i => (qmk_constTerm_eq_iff hsc _ _).mp (hqmk i)
    exact (relInst_congr_iff hsc R g' g
      fun i => HenkinComplete.eq_symm hsc _ _ (hcong i)).mp hmem
  · intro hmem
    exact ⟨g, fun _ => rfl, hmem⟩

/-- **Positive atomic (equality).** -/
theorem qmk_eq_of_mem (hsc : HenkinComplete U S) (a b : ℕ) (hmem : constEq a b ∈ S) :
    qmk hsc (constTerm a) = qmk hsc (constTerm b) :=
  (qmk_constTerm_eq_iff hsc a b).mpr hmem

/-- **Negative atomic (equality).** Closes with `C0` — not maximality. -/
theorem qmk_ne_of_neg_mem (hsc : HenkinComplete U S) (a b : ℕ)
    (hmem : (constEq a b).not ∈ S) :
    qmk hsc (constTerm a) ≠ qmk hsc (constTerm b) := fun heq =>
  HenkinComplete.no_contradiction hsc (constEq a b)
    ⟨(qmk_constTerm_eq_iff hsc a b).mp heq, hmem⟩

/-- **Positive atomic (relation).** -/
theorem relMap_of_mem (hsc : HenkinComplete U S) {l : ℕ} (R : L.Relations l) (g : Fin l → ℕ)
    (hmem : relInst R g ∈ S) :
    (qModelStructure hsc).RelMap (Sum.inl R) (fun i => qmk hsc (constTerm (g i))) :=
  (relMap_qmk_iff hsc R g).mpr hmem

/-- **Negative atomic (relation).** Reflects through the relation map's chosen representatives, then
closes with `C0` — not maximality. -/
theorem not_relMap_of_neg_mem (hsc : HenkinComplete U S) {l : ℕ} (R : L.Relations l) (g : Fin l → ℕ)
    (hmem : (relInst R g).not ∈ S) :
    ¬ (qModelStructure hsc).RelMap (Sum.inl R) (fun i => qmk hsc (constTerm (g i))) := fun hrel =>
  HenkinComplete.no_contradiction hsc (relInst R g) ⟨(relMap_qmk_iff hsc R g).mp hrel, hmem⟩

end FirstOrder.Language

end

end _Consolidated_002

-- Source: InfinitaryLogic.Methods.Henkin.CountableCompletion.QuotientTruthLemma
section _Consolidated_003

/-!
# The forward truth lemma for the quotient term model (issue #8, commit 5b)

From a Henkin-complete set `S` over the relational core `L[[ℕ]]`, `QuotientTermModel.lean` (commit
5a) built the closed-term quotient model `QModel hsc` and its **atomic** semantics.  This file lifts
that to the full **forward, polarity-sensitive truth lemma** and packages a consumer-shaped
model-existence theorem.

## Discipline

The truth lemma is **not** a biconditional `M ⊨ φ ↔ φ ∈ S`.  It is two *separate forward*
implications — one per polarity — proven **together** by a single simultaneous recursion:

* `truth_pos` : `σ ∈ S → M ⊨ σ`   (positive polarity)
* `truth_neg` : `σ.not ∈ S → ¬ M ⊨ σ`   (negative polarity)

No excluded middle / `by_cases` on membership `_ ∈ S`, and no maximality/decisiveness of `S`, is
used anywhere.  Every step is driven by a *constructive* `HenkinComplete` field:

* connectives — `imp` / `neg_imp` / `iInf` / `neg_iInf` / `iSup` / `neg_iSup`;
* quantifiers — `all_inst` (positive) and `neg_all_witness` (negative) **only**;
* atomics — the commit-5a quotient API (`qmk_eq_of_mem` / `qmk_ne_of_neg_mem` / `relMap_of_mem` /
  `not_relMap_of_neg_mem`), with the `Empty ⊕ Fin 0` sentence-term bridge below;
* contradictions — `no_falsum` / `no_contradiction` (`C0`).

## The `all` case (depth-measure recursion)

The quantifier cases are handled by **well-founded recursion on an ordinal depth measure**,
mirroring
the shape of the legacy `Methods/Henkin/Construction.lean` truth lemma: from `(all body) ∈ S` the
`all_inst` field yields, for every constant `c`, the sentence `instConst c body =
(body.openBounds).subst (fun _ => constTerm c)`, whose depth is strictly smaller than that of
`all body`; recursion on that sentence plus `realize_instConst_qmodel` and surjectivity of `qmk`
discharges the universal (dually for the negated universal via `neg_all_witness`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}} [L.IsRelational] {U S : Set L[[ℕ]].Sentenceω}

/-! ## The `Empty ⊕ Fin 0` sentence-term bridge

Sentence atomics `equal t u` / `rel R ts` carry terms in `L[[ℕ]].Term (Empty ⊕ Fin 0)`.  Since both
`Empty` and `Fin 0` are uninhabited, every such term is ground; we collapse it to `L[[ℕ]].Term
Empty`
(a re-statement of the private helpers in `Methods/Henkin/Construction.lean`). -/

/-- Collapse a sentence-atomic term (variables in the uninhabited `Empty ⊕ Fin 0`) to a closed
`Term Empty`. -/
def Term.toGround : L[[ℕ]].Term (Empty ⊕ Fin 0) → L[[ℕ]].Term Empty
  | .var x => match x with
    | Sum.inl e => Empty.elim e
    | Sum.inr i => i.elim0
  | .func f ts => .func f (fun i => (ts i).toGround)

omit [L.IsRelational] in
/-- Relabeling a `toGround`-collapsed term back to `Empty ⊕ Fin 0` recovers the original. -/
theorem Term.toGround_relabel_inl (t : L[[ℕ]].Term (Empty ⊕ Fin 0)) :
    (t.toGround).relabel (Sum.inl : Empty → Empty ⊕ Fin 0) = t := by
  induction t with
  | var x => rcases x with e | i
             · exact e.elim
             · exact i.elim0
  | func f ts ih => simp only [Term.toGround, Term.relabel]; congr 1; funext i; exact ih i

omit [L.IsRelational] in
/-- Evaluating a sentence-atomic term with any assignment equals evaluating its `toGround` collapse
with `Empty.elim` (both variable types are uninhabited). -/
theorem Term.realize_toGround {M : Type*} [L[[ℕ]].Structure M]
    (t : L[[ℕ]].Term (Empty ⊕ Fin 0)) (v : Empty ⊕ Fin 0 → M) :
    t.realize v = (t.toGround).realize (Empty.elim : Empty → M) := by
  induction t with
  | var x => rcases x with e | i
             · exact e.elim
             · exact i.elim0
  | func f ts ih => simp only [Term.toGround, Term.realize]; congr 1; funext i; exact ih i

/-! ## `closeBy` and its realization (validated commit-5b foundation) -/

/-- Realizing `closeBy φ τ` in `QModel hsc` is realizing `φ` at the classes of the constants `τ`. -/
theorem realize_closeBy (hsc : HenkinComplete U S) (φ : L[[ℕ]].BoundedFormulaω Empty n)
    (τ : Fin n → ℕ) :
    @Sentenceω.Realize L[[ℕ]] (closeBy φ τ) (QModel hsc) (qModelStructure hsc)
      ↔ @BoundedFormulaω.Realize L[[ℕ]] (QModel hsc) (qModelStructure hsc) Empty n φ Empty.elim
          (fun i => qmk hsc (constTerm (τ i))) := by
  show @BoundedFormulaω.Realize L[[ℕ]] (QModel hsc) (qModelStructure hsc) Empty 0 (closeBy φ τ)
      Empty.elim Fin.elim0 ↔ _
  rw [closeBy, BoundedFormulaω.realize_subst]
  rw [show (fun i => Term.realize (Empty.elim : Empty → QModel hsc) (constTerm (τ i)))
        = (fun i => qmk hsc (constTerm (τ i))) from funext fun i => qterm_realize_eq_mk hsc _]
  exact realize_openBounds φ (fun i => qmk hsc (constTerm (τ i)))

/-- The constant instance `instConst c body` realizes in `QModel hsc` exactly as `body` at the class
of `c` in its single variable.  This is the semantic bridge the `all` case consumes; it needs no
syntactic substitution-composition identity. -/
theorem realize_instConst_qmodel (hsc : HenkinComplete U S)
    (body : L[[ℕ]].BoundedFormulaω Empty 1) (c : ℕ) :
    @Sentenceω.Realize L[[ℕ]] (instConst c body) (QModel hsc) (qModelStructure hsc)
      ↔ @BoundedFormulaω.Realize L[[ℕ]] (QModel hsc) (qModelStructure hsc) Empty 1 body Empty.elim
          (fun _ : Fin 1 => qmk hsc (constTerm c)) :=
  realize_closeBy hsc body (fun _ : Fin 1 => c)

/-! ## Surjectivity of the quotient map -/

/-- Every element of the quotient term model is the class of some constant. -/
theorem qmk_surjective (hsc : HenkinComplete U S) (x : QModel hsc) :
    ∃ c : ℕ, x = qmk hsc (constTerm c) := by
  obtain ⟨t, ht⟩ := Quotient.exists_rep x
  obtain ⟨c, rfl⟩ := exists_eq_constTerm t
  exact ⟨c, ht.symm⟩

/-! ## Ordinal depth: strict decrease for the constant instance

The generic preservation/strict-decrease calculus for `BoundedFormulaω.depth` now lives in the
neutral `Lomega1omega/Depth.lean` (shared with `Methods/Henkin/Construction.lean`); only the
`instConst` combination is derived here. -/

omit [L.IsRelational]

/-- The constant instance of `body` has strictly smaller depth than `all body`. -/
private theorem depth_instConst_lt (body : L[[ℕ]].BoundedFormulaω Empty 1) (c : ℕ) :
    (instConst c body).depth < (BoundedFormulaω.all body).depth := by
  rw [instConst, depth_subst, depth_openBounds]
  exact depth_lt_all

/-! ## Two small realization bookkeeping facts -/

/-- A single-variable valuation built by `Fin.snoc` on the empty tuple is constant.

Stated at `default`, the empty tuple the sentence semantics actually supplies; it is
definitionally `Fin.elim0`, but `rw` needs the spelling the goal carries. -/
private theorem snoc_elim0_const {M : Type*} (y : M) :
    (Fin.snoc (default : Fin 0 → M) y : Fin 1 → M) = fun _ => y := by
  funext i
  rw [Fin.eq_zero i]
  rfl

variable [L.IsRelational]

/-- A ground sentence-atomic term is the standard constant term of its collapsed constant. -/
theorem constTermS_qtConst_toGround (t : L[[ℕ]].Term (Empty ⊕ Fin 0)) :
    constTermS (qtConst t.toGround) = t := by
  rw [← constTerm_relabel_inl, ← eq_constTerm_qtConst, Term.toGround_relabel_inl]

/-! ## The simultaneous forward truth lemma

`truth_both hsc σ` bundles the two polarities.  It is a **single well-founded recursion** on
`σ.depth`: connectives recurse on structural subformulas (strictly smaller depth), and the `all`
case recurses on `instConst c body` (a sentence of strictly smaller depth). -/

/-- **The forward, polarity-sensitive truth lemma (bundled).**  For every sentence `σ`, membership
in `S` forces truth in `QModel hsc` (positive), and membership of `σ.not` forces falsity (negative).
Proven by one simultaneous well-founded recursion on the ordinal depth of `σ`. -/
theorem truth_both (hsc : HenkinComplete U S) :
    (σ : L[[ℕ]].Sentenceω) →
      (σ ∈ S → @Sentenceω.Realize L[[ℕ]] σ (QModel hsc) (qModelStructure hsc)) ∧
      (σ.not ∈ S → ¬ @Sentenceω.Realize L[[ℕ]] σ (QModel hsc) (qModelStructure hsc))
  | .falsum =>
      ⟨fun hmem => absurd hmem hsc.no_falsum, fun _ => by simp [Sentenceω.realize_def]⟩
  | .equal t₁ t₂ => by
      refine ⟨fun hmem => ?_, fun hmem => ?_⟩
      · -- positive: `equal t₁ t₂ ∈ S` gives the equality of classes
        show t₁.realize (Sum.elim (Empty.elim : Empty → QModel hsc) Fin.elim0)
            = t₂.realize (Sum.elim (Empty.elim : Empty → QModel hsc) Fin.elim0)
        rw [Term.realize_toGround t₁, Term.realize_toGround t₂,
          qterm_realize_eq_mk hsc t₁.toGround, qterm_realize_eq_mk hsc t₂.toGround,
          eq_constTerm_qtConst t₁.toGround, eq_constTerm_qtConst t₂.toGround]
        refine qmk_eq_of_mem hsc _ _ ?_
        have heq : constEq (qtConst t₁.toGround) (qtConst t₂.toGround)
            = BoundedFormulaω.equal t₁ t₂ := by
          simp only [constEq, constTermS_qtConst_toGround]
        rw [heq]; exact hmem
      · -- negative: `(equal t₁ t₂).not ∈ S` gives the disequality of classes
        show ¬ t₁.realize (Sum.elim (Empty.elim : Empty → QModel hsc) Fin.elim0)
            = t₂.realize (Sum.elim (Empty.elim : Empty → QModel hsc) Fin.elim0)
        rw [Term.realize_toGround t₁, Term.realize_toGround t₂,
          qterm_realize_eq_mk hsc t₁.toGround, qterm_realize_eq_mk hsc t₂.toGround,
          eq_constTerm_qtConst t₁.toGround, eq_constTerm_qtConst t₂.toGround]
        refine qmk_ne_of_neg_mem hsc _ _ ?_
        have heq : (constEq (qtConst t₁.toGround) (qtConst t₂.toGround)).not
            = (BoundedFormulaω.equal t₁ t₂).not := by
          simp only [constEq, constTermS_qtConst_toGround]
        rw [heq]; exact hmem
  | .rel R ts => by
      rcases R with R | R
      · -- relation of the base language `L`
        set g : Fin _ → ℕ := fun i => qtConst (ts i).toGround with hg
        have hts : ts = fun i => constTermS (g i) := by
          funext i; rw [hg]; exact (constTermS_qtConst_toGround (ts i)).symm
        refine ⟨fun hmem => ?_, fun hmem => ?_⟩
        · -- positive: `rel (Sum.inl R) ts ∈ S` gives `RelMap`
          show (qModelStructure hsc).RelMap (Sum.inl R)
              (fun i => (ts i).realize (Sum.elim (Empty.elim : Empty → QModel hsc) Fin.elim0))
          have hval : (fun i => (ts i).realize
                (Sum.elim (Empty.elim : Empty → QModel hsc) Fin.elim0))
              = fun i => qmk hsc (constTerm (g i)) := by
            funext i
            rw [Term.realize_toGround (ts i), qterm_realize_eq_mk hsc (ts i).toGround,
              hg, eq_constTerm_qtConst (ts i).toGround]
          rw [hval]
          refine relMap_of_mem hsc R g ?_
          rw [relInst, ← hts]; exact hmem
        · -- negative: `(rel (Sum.inl R) ts).not ∈ S` gives `¬ RelMap`
          show ¬ (qModelStructure hsc).RelMap (Sum.inl R)
              (fun i => (ts i).realize (Sum.elim (Empty.elim : Empty → QModel hsc) Fin.elim0))
          have hval : (fun i => (ts i).realize
                (Sum.elim (Empty.elim : Empty → QModel hsc) Fin.elim0))
              = fun i => qmk hsc (constTerm (g i)) := by
            funext i
            rw [Term.realize_toGround (ts i), qterm_realize_eq_mk hsc (ts i).toGround,
              hg, eq_constTerm_qtConst (ts i).toGround]
          rw [hval]
          refine not_relMap_of_neg_mem hsc R g ?_
          rw [relInst, ← hts]; exact hmem
      · exact isEmptyElim R
  | .imp φ ψ => by
      refine ⟨fun hmem hφ => ?_, fun hmem hif => ?_⟩
      · -- positive: C1
        rcases hsc.imp φ ψ hmem with hn | hy
        · exact absurd hφ ((truth_both hsc φ).2 hn)
        · exact (truth_both hsc ψ).1 hy
      · -- negative: C1'
        obtain ⟨hφmem, hψnmem⟩ := hsc.neg_imp φ ψ hmem
        exact (truth_both hsc ψ).2 hψnmem (hif ((truth_both hsc φ).1 hφmem))
  | .iInf φs => by
      refine ⟨fun hmem k => ?_, fun hmem hall => ?_⟩
      · -- positive: C3
        exact (truth_both hsc (φs k)).1 (hsc.iInf φs hmem k)
      · -- negative: C3'
        obtain ⟨k, hk⟩ := hsc.neg_iInf φs hmem
        exact (truth_both hsc (φs k)).2 hk (hall k)
  | .iSup φs => by
      refine ⟨fun hmem => ?_, fun hmem hex => ?_⟩
      · -- positive: C4
        obtain ⟨k, hk⟩ := hsc.iSup φs hmem
        exact ⟨k, (truth_both hsc (φs k)).1 hk⟩
      · -- negative: C4'
        obtain ⟨k, hk⟩ := hex
        exact (truth_both hsc (φs k)).2 (hsc.neg_iSup φs hmem k) hk
  | .all body => by
      refine ⟨fun hmem x => ?_, fun hmem hall => ?_⟩
      · -- positive: universal instantiation (`all_inst`) + surjectivity of `qmk`
        obtain ⟨c, rfl⟩ := qmk_surjective hsc x
        have hreal := (truth_both hsc (instConst c body)).1 (hsc.all_inst body hmem c)
        rw [realize_instConst_qmodel hsc body c] at hreal
        rw [snoc_elim0_const]
        exact hreal
      · -- negative: fresh witness for the negated universal (`neg_all_witness`)
        obtain ⟨c, hc⟩ := hsc.neg_all_witness body hmem
        have hnreal := (truth_both hsc (instConst c body)).2 hc
        rw [realize_instConst_qmodel hsc body c] at hnreal
        refine hnreal ?_
        have h := hall (qmk hsc (constTerm c))
        rwa [snoc_elim0_const] at h
  termination_by σ => σ.depth
  decreasing_by
    all_goals first
      | exact depth_lt_imp_left
      | exact depth_lt_imp_right
      | exact depth_lt_iSup _

      | exact depth_instConst_lt _ _

/-- **Forward truth lemma, positive polarity** (open form).  If the constant closure `closeBy φ τ`
belongs to `S`, then `φ` is realized in `QModel hsc` at the classes of the constants `τ`.  A thin
`realize_closeBy` wrapper over the sentence-level engine `truth_both`. -/
theorem truth_pos (hsc : HenkinComplete U S) {n : ℕ} (φ : L[[ℕ]].BoundedFormulaω Empty n)
    (τ : Fin n → ℕ) (hmem : closeBy φ τ ∈ S) :
    @BoundedFormulaω.Realize L[[ℕ]] (QModel hsc) (qModelStructure hsc) Empty n φ Empty.elim
      (fun i => qmk hsc (constTerm (τ i))) :=
  (realize_closeBy hsc φ τ).mp ((truth_both hsc (closeBy φ τ)).1 hmem)

/-- **Forward truth lemma, negative polarity** (open form).  If the negation of the constant closure
`closeBy φ τ` belongs to `S`, then `φ` is *not* realized in `QModel hsc` at the classes of the
constants `τ`. -/
theorem truth_neg (hsc : HenkinComplete U S) {n : ℕ} (φ : L[[ℕ]].BoundedFormulaω Empty n)
    (τ : Fin n → ℕ) (hmem : (closeBy φ τ).not ∈ S) :
    ¬ @BoundedFormulaω.Realize L[[ℕ]] (QModel hsc) (qModelStructure hsc) Empty n φ Empty.elim
      (fun i => qmk hsc (constTerm (τ i))) :=
  fun hreal => (truth_both hsc (closeBy φ τ)).2 hmem ((realize_closeBy hsc φ τ).mpr hreal)

/-! ## The consumer model-existence theorem -/

/-- **Model existence from a Henkin-complete set.**  The quotient term model is a nonempty
`L[[ℕ]]`-structure realizing every member of `S` and falsifying every sentence whose negation is in
`S`.  Both polarities are exposed for members of `S`. -/
theorem exists_model_of_henkinComplete (hsc : HenkinComplete U S) :
    ∃ (M : Type) (_ : L[[ℕ]].Structure M) (_ : Nonempty M),
      (∀ φ : L[[ℕ]].Sentenceω, φ ∈ S → Sentenceω.Realize φ M) ∧
      (∀ φ : L[[ℕ]].Sentenceω, φ.not ∈ S → ¬ Sentenceω.Realize φ M) :=
  ⟨QModel hsc, qModelStructure hsc, ⟨qmk hsc (constTerm 0)⟩,
    fun φ => (truth_both hsc φ).1, fun φ => (truth_both hsc φ).2⟩

end FirstOrder.Language

end

end _Consolidated_003

-- Source: InfinitaryLogic.Methods.Interpolation.BaseOccurrenceProjections
section _Consolidated_004

/-!
# Base-symbol occurrence projections (neutral layer)

The generic, **unsigned** occurrence bookkeeping shared by the Craig engine and the Lyndon
refinement: how the base function/relation symbols of a subformula sit inside those of the whole,
their invariance under substitution and `openBounds`, the `instConst` bounds, and the atomic facts
for `constEq` and `relInst`.

Nothing here mentions inseparability, side bounds, the paired family, a consistency property, or
the Henkin completion; the file's own dependency cone stops at the generated universe.  It was
extracted from `PairedInsepFamily.lean` so that the polarity-refined development (issue #14, Units
2-3) can consume these projections without dragging the paired/Henkin assembly into its cone --
the boundary now matches the proof architecture.  Declaration names and namespaces are unchanged,
so no compatibility shims are needed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}}

/-! ## Base-symbol component projections

The dual of the `baseFunctionsIn_*_subset` union bounds: a subformula's base symbols are contained
in the whole's. -/

theorem baseFunctionsIn_imp_left {φ ψ : L[[ℕ]].Sentenceω} :
    φ.baseFunctionsIn ⊆ (φ.imp ψ).baseFunctionsIn := by
  intro s hs
  simp only [BoundedFormulaω.baseFunctionsIn, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq,
    Set.mem_union] at hs ⊢
  exact Or.inl hs

theorem baseFunctionsIn_imp_right {φ ψ : L[[ℕ]].Sentenceω} :
    ψ.baseFunctionsIn ⊆ (φ.imp ψ).baseFunctionsIn := by
  intro s hs
  simp only [BoundedFormulaω.baseFunctionsIn, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq,
    Set.mem_union] at hs ⊢
  exact Or.inr hs

theorem baseRelationsIn_imp_left {φ ψ : L[[ℕ]].Sentenceω} :
    φ.baseRelationsIn ⊆ (φ.imp ψ).baseRelationsIn := by
  intro s hs
  simp only [BoundedFormulaω.baseRelationsIn, BoundedFormulaω.relationsIn, Set.mem_ofPred_eq,
    Set.mem_union] at hs ⊢
  exact Or.inl hs

theorem baseRelationsIn_imp_right {φ ψ : L[[ℕ]].Sentenceω} :
    ψ.baseRelationsIn ⊆ (φ.imp ψ).baseRelationsIn := by
  intro s hs
  simp only [BoundedFormulaω.baseRelationsIn, BoundedFormulaω.relationsIn, Set.mem_ofPred_eq,
    Set.mem_union] at hs ⊢
  exact Or.inr hs

theorem baseFunctionsIn_component_iInf {φs : ℕ → L[[ℕ]].Sentenceω} (k : ℕ) :
    (φs k).baseFunctionsIn ⊆ (BoundedFormulaω.iInf φs).baseFunctionsIn := by
  intro s hs
  simp only [BoundedFormulaω.baseFunctionsIn, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq,
    Set.mem_iUnion] at hs ⊢
  exact ⟨k, hs⟩

theorem baseRelationsIn_component_iInf {φs : ℕ → L[[ℕ]].Sentenceω} (k : ℕ) :
    (φs k).baseRelationsIn ⊆ (BoundedFormulaω.iInf φs).baseRelationsIn := by
  intro s hs
  simp only [BoundedFormulaω.baseRelationsIn, BoundedFormulaω.relationsIn, Set.mem_ofPred_eq,
    Set.mem_iUnion] at hs ⊢
  exact ⟨k, hs⟩

theorem baseFunctionsIn_component_iSup {φs : ℕ → L[[ℕ]].Sentenceω} (k : ℕ) :
    (φs k).baseFunctionsIn ⊆ (BoundedFormulaω.iSup φs).baseFunctionsIn := by
  intro s hs
  simp only [BoundedFormulaω.baseFunctionsIn, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq,
    Set.mem_iUnion] at hs ⊢
  exact ⟨k, hs⟩

theorem baseRelationsIn_component_iSup {φs : ℕ → L[[ℕ]].Sentenceω} (k : ℕ) :
    (φs k).baseRelationsIn ⊆ (BoundedFormulaω.iSup φs).baseRelationsIn := by
  intro s hs
  simp only [BoundedFormulaω.baseRelationsIn, BoundedFormulaω.relationsIn, Set.mem_ofPred_eq,
    Set.mem_iUnion] at hs ⊢
  exact ⟨k, hs⟩

/-! ## Relation occurrences are invariant under `subst` / `openBounds` (for `instConst`) -/

theorem relationsIn_subst_eq {α β : Type} {n : ℕ}
    (φ : L[[ℕ]].BoundedFormulaω α n) (tf : α → L[[ℕ]].Term β) :
    (φ.subst tf).relationsIn = φ.relationsIn := by
  induction φ with
  | falsum => rfl
  | equal t u => rfl
  | rel Rr ts => rfl
  | imp φ ψ ihφ ihψ =>
    simp only [BoundedFormulaω.subst, BoundedFormulaω.relationsIn, ihφ, ihψ]
  | all φ ih => simp only [BoundedFormulaω.subst, BoundedFormulaω.relationsIn, ih]
  | iSup φs ih =>
    simp only [BoundedFormulaω.subst, BoundedFormulaω.relationsIn]; exact iSup_congr fun k => ih k
  | iInf φs ih =>
    simp only [BoundedFormulaω.subst, BoundedFormulaω.relationsIn]; exact iSup_congr fun k => ih k

theorem relationsIn_openBounds_eq {n : ℕ} (φ : L[[ℕ]].BoundedFormulaω Empty n) :
    (φ.openBounds).relationsIn = φ.relationsIn := by
  induction φ with
  | falsum => rfl
  | equal t u => rfl
  | rel Rr ts => rfl
  | imp φ ψ ihφ ihψ =>
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.relationsIn, ihφ, ihψ]
  | all φ ih =>
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.relationsIn,
      BoundedFormulaω.relationsIn_relabel, ih]
  | iSup φs ih =>
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.relationsIn]
    exact iSup_congr fun k => ih k
  | iInf φs ih =>
    simp only [BoundedFormulaω.openBounds, BoundedFormulaω.relationsIn]
    exact iSup_congr fun k => ih k

theorem baseFunctionsIn_instConst_subset (c : ℕ) (φ : L[[ℕ]].BoundedFormulaω Empty 1) :
    (instConst c φ).baseFunctionsIn ⊆ (BoundedFormulaω.all φ).baseFunctionsIn := by
  intro s hs
  simp only [BoundedFormulaω.baseFunctionsIn, Set.mem_ofPred_eq] at hs ⊢
  have hsub :=
    BoundedFormulaω.functionsIn_subst (fun _ : Fin 1 => constTerm (L' := L) c) φ.openBounds
  have hmem := hsub hs
  rw [BoundedFormulaω.functionsIn_openBounds] at hmem
  show (⟨s.1, Sum.inl s.2⟩ : Σ n, L[[ℕ]].Functions n) ∈ (BoundedFormulaω.all φ).functionsIn
  rcases hmem with h | h
  · exact h
  · exfalso
    simp only [Set.mem_iUnion] at h
    obtain ⟨_, ha⟩ := h
    rw [constTerm_functionsIn] at ha
    obtain ⟨n', f⟩ := s
    simp only [Set.mem_singleton_iff] at ha
    -- `rcases` now discharges the `Sum.inl`/`Sum.inr` clash itself.
    obtain ⟨rfl, ha2⟩ := ha

theorem baseRelationsIn_instConst_subset (c : ℕ) (φ : L[[ℕ]].BoundedFormulaω Empty 1) :
    (instConst c φ).baseRelationsIn ⊆ (BoundedFormulaω.all φ).baseRelationsIn := by
  have h1 : (instConst c φ).relationsIn = (BoundedFormulaω.all φ).relationsIn := by
    show ((φ.openBounds).subst _).relationsIn = _
    rw [relationsIn_subst_eq, relationsIn_openBounds_eq]; rfl
  intro s hs
  simp only [BoundedFormulaω.baseRelationsIn, Set.mem_ofPred_eq, h1] at hs ⊢
  exact hs

/-! ## Atomic base symbols

Constant equalities have no base symbols; a relation instance has only its own relation symbol,
independent of the argument constants. -/

theorem baseFunctionsIn_constEq (a b : ℕ) :
    (constEq (L := L) a b).baseFunctionsIn = ∅ := by
  ext s
  obtain ⟨n, f⟩ := s
  simp only [constEq, constTermS, BoundedFormulaω.baseFunctionsIn, BoundedFormulaω.functionsIn,
    Term.functionsIn, Set.mem_ofPred_eq, Set.mem_union, Set.iUnion_of_empty,
    Set.mem_insert_iff, Set.mem_empty_iff_false, or_false, iff_false, not_or]
  -- `rintro` closes both goals outright: the `rfl` pattern is already contradictory
  refine ⟨?_, ?_⟩ <;> rintro ⟨rfl, h⟩

theorem baseRelationsIn_constEq (a b : ℕ) :
    (constEq (L := L) a b).baseRelationsIn = ∅ := by
  ext s
  simp only [constEq, BoundedFormulaω.baseRelationsIn, BoundedFormulaω.relationsIn,
    Set.mem_ofPred_eq, Set.mem_empty_iff_false]

theorem baseFunctionsIn_relInst {l : ℕ} (Rr : L.Relations l) (g : Fin l → ℕ) :
    (relInst Rr g).baseFunctionsIn = ∅ := by
  ext s
  obtain ⟨n, f⟩ := s
  simp only [relInst, constTermS, BoundedFormulaω.baseFunctionsIn, BoundedFormulaω.functionsIn,
    Term.functionsIn, Set.mem_ofPred_eq, Set.mem_iUnion, Set.iUnion_of_empty, Set.mem_insert_iff,
    Set.mem_empty_iff_false, or_false, iff_false, not_exists]
  -- `rintro` now discharges the `Sum.inl`/`Sum.inr` clash itself.
  rintro i ⟨rfl, h⟩

theorem baseRelationsIn_relInst {l : ℕ} (Rr : L.Relations l) (g g' : Fin l → ℕ) :
    (relInst Rr g).baseRelationsIn = (relInst Rr g').baseRelationsIn := by
  ext s
  simp only [relInst, BoundedFormulaω.baseRelationsIn, BoundedFormulaω.relationsIn,
    Set.mem_ofPred_eq]

/-! ## The three constant-expansion transport equalities (the base-`L` ↔ `L[[ℕ]]` boundary) -/

private theorem tag_inl_fun_injective :
    Function.Injective
      (fun p : Σ n, L.Functions n => (⟨p.1, Sum.inl p.2⟩ : Σ n, L[[ℕ]].Functions n)) := by
  rintro ⟨a1, a2⟩ ⟨b1, b2⟩ h
  obtain ⟨rfl, h2⟩ := Sigma.mk.inj_iff.mp h
  exact Sigma.ext rfl (heq_of_eq (Sum.inl_injective (eq_of_heq h2)))

private theorem tag_inl_rel_injective :
    Function.Injective
      (fun p : Σ n, L.Relations n => (⟨p.1, Sum.inl p.2⟩ : Σ n, L[[ℕ]].Relations n)) := by
  rintro ⟨a1, a2⟩ ⟨b1, b2⟩ h
  obtain ⟨rfl, h2⟩ := Sigma.mk.inj_iff.mp h
  exact Sigma.ext rfl (heq_of_eq (Sum.inl_injective (eq_of_heq h2)))

/-- **Base functions of a constant-expansion image** are the sentence's own functions. -/
theorem baseFunctionsIn_mapLanguage_withConstants (r : L.Sentenceω) :
    (BoundedFormulaω.mapLanguage (L.lhomWithConstants ℕ) r).baseFunctionsIn = r.functionsIn := by
  ext s
  simp only [BoundedFormulaω.baseFunctionsIn, Set.mem_ofPred_eq,
    BoundedFormulaω.functionsIn_mapLanguage]
  exact tag_inl_fun_injective.mem_set_image

/-- **Base relations of a constant-expansion image** are the sentence's own relations. -/
theorem baseRelationsIn_mapLanguage_withConstants (r : L.Sentenceω) :
    (BoundedFormulaω.mapLanguage (L.lhomWithConstants ℕ) r).baseRelationsIn = r.relationsIn := by
  ext s
  simp only [BoundedFormulaω.baseRelationsIn, Set.mem_ofPred_eq,
    BoundedFormulaω.relationsIn_mapLanguage]
  exact tag_inl_rel_injective.mem_set_image

end FirstOrder.Language

end

end _Consolidated_004

-- Source: InfinitaryLogic.Methods.Interpolation.ConstantElimination
section _Consolidated_005

/-!
# Constant elimination: the C7 acceptance lemmas (issue #8 kernel step 5)

The fresh-constant elimination sequents of the Craig arc (`docs/craig-audit.md` §6a, correction
3). `genEx j ρ` existentially generalizes the constant `c_j` out of a sentence `ρ`; the two
acceptance lemmas transport an entailment from a `c_j`-mentioning form to its generalization,
under freshness of `c_j` for the fixed side:

* `entails_genEx_of_entails` (side 1): `Γ, φ(c) ⊨ σ(c) ⟹ Γ, ∃x φ(x) ⊨ ∃x σ(x)`, `c` fresh for `Γ`;
* `entails_not_genEx_of_entails_not` (side 2): `Δ ⊨ ¬σ(c) ⟹ Δ ⊨ ¬∃x σ(x)`, `c` fresh for `Δ`.

Both are proved by the reinterpretation engine (`realize_abstractConst`) plus the
invariance-outside-support congruence (`realize_congr_const`), bridged to arbitrary ambient
`L[[ℕ]]`-structures by `ambient_realize_iff_wc`. Together they show that abstraction transports a
separator from constant support `insert c A` back to `A` (the InsepAt C7 step).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}} {M : Type}

/-- Existentially generalize the constant `c_j` out of a sentence: abstract `c_j` into the free
variable `0`, then existentially quantify it. -/
noncomputable def genEx (j : ℕ) (ρ : L[[ℕ]].Sentenceω) : L[[ℕ]].Sentenceω :=
  ((ρ.abstractConst j).relabel (Sum.inr : Fin 1 → Empty ⊕ Fin 1)).ex

/-- Realizing the generalization is existentially witnessing the original with `c_j`
reinterpreted to the witness. -/
theorem realize_genEx (base : L.Structure M) (h : ℕ → M) (j : ℕ) (ρ : L[[ℕ]].Sentenceω) :
    @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 0 (genEx j ρ) Empty.elim Fin.elim0
      ↔ ∃ x, @BoundedFormulaω.Realize L[[ℕ]] M (wc base (Function.update h j x)) Empty 0 ρ
          Empty.elim Fin.elim0 := by
  let : L[[ℕ]].Structure M := wc base h
  have hval : ∀ x : M, (Fin.snoc Fin.elim0 x : Fin 1 → M) = (fun _ => x) := by
    intro x; funext i; simp only [Fin.snoc, Nat.reduceAdd, Fin.eq_zero i, Fin.isValue,
        Fin.val_eq_zero, lt_self_iff_false, ↓reduceDIte, Fin.reduceLast, cast_eq]
  rw [genEx, BoundedFormulaω.realize_ex]
  refine exists_congr fun x => ?_
  rw [BoundedFormulaω.realize_relabel_sumInr_zero (ρ.abstractConst j) (Fin.snoc Fin.elim0 x),
    hval x]
  exact BoundedFormulaω.realize_abstractConst base h j x ρ Fin.elim0

/-- `c_j` is not in the constant support of its own generalization. -/
theorem notMem_sentenceJConsts_genEx (j : ℕ) (ρ : L[[ℕ]].Sentenceω) :
    j ∉ sentenceJConsts (L' := L) (J := ℕ) (genEx j ρ) := by
  rw [genEx]
  intro hmem
  rw [sentenceJConsts_ex] at hmem
  have h2 : sentenceJConsts (L' := L) (J := ℕ)
      ((ρ.abstractConst j).relabel (Sum.inr : Fin 1 → Empty ⊕ Fin 1))
      = sentenceJConsts (L' := L) (J := ℕ) (ρ.abstractConst j) := by
    unfold sentenceJConsts
    rw [BoundedFormulaω.functionsIn_relabel]
  rw [h2] at hmem
  exact BoundedFormulaω.notMem_sentenceJConsts_abstractConst j ρ hmem

/-! ## Occurrence facts for `genEx` -/

/-- `genEx` preserves the relation symbols. -/
theorem relationsIn_genEx (j : ℕ) (ρ : L[[ℕ]].Sentenceω) :
    (genEx j ρ).relationsIn = ρ.relationsIn := by
  rw [genEx, BoundedFormulaω.relationsIn_ex, BoundedFormulaω.relationsIn_relabel,
    BoundedFormulaω.relationsIn_abstractConst]

/-- `genEx` adds no function symbols. -/
theorem functionsIn_genEx_subset (j : ℕ) (ρ : L[[ℕ]].Sentenceω) :
    (genEx j ρ).functionsIn ⊆ ρ.functionsIn := by
  rw [genEx, BoundedFormulaω.functionsIn_ex, BoundedFormulaω.functionsIn_relabel]
  exact BoundedFormulaω.functionsIn_abstractConst_subset j ρ

/-- `genEx` adds no base function symbols. -/
theorem baseFunctionsIn_genEx_subset (j : ℕ) (ρ : L[[ℕ]].Sentenceω) :
    (genEx j ρ).baseFunctionsIn ⊆ ρ.baseFunctionsIn :=
  fun _ hs => functionsIn_genEx_subset j ρ hs

/-- `genEx` preserves the base relation symbols. -/
theorem baseRelationsIn_genEx (j : ℕ) (ρ : L[[ℕ]].Sentenceω) :
    (genEx j ρ).baseRelationsIn = ρ.baseRelationsIn := by
  unfold BoundedFormulaω.baseRelationsIn
  rw [relationsIn_genEx]

/-- `genEx` adds no constants. -/
theorem sentenceJConsts_genEx_subset (j : ℕ) (ρ : L[[ℕ]].Sentenceω) :
    sentenceJConsts (L' := L) (J := ℕ) (genEx j ρ) ⊆ sentenceJConsts (L' := L) (J := ℕ) ρ :=
  fun _ hs => functionsIn_genEx_subset j ρ hs

/-! ## The acceptance lemmas -/

variable {j : ℕ} {φc σc : L[[ℕ]].Sentenceω} {Γ Δ : Set L[[ℕ]].Sentenceω}

/-- Plain `Γ`-side abstraction (**freshness-free**: `∃`-introduction is weakening). `Γ ⊨ σ`
upgrades to `Γ ⊨ ∃x σ(x)`; the witness is the constant's own interpretation. -/
theorem entails_genEx_of_entails_plain (j : ℕ) (σc : L[[ℕ]].Sentenceω)
    (hyp : Theoryω.Entails Γ σc) : Theoryω.Entails Γ (genEx j σc) := by
  intro M instM _ hmodel
  set base := (L.lhomWithConstants ℕ).reduct M with hbase
  set h := ambientConstMap (L := L) M with hh
  have bridge : ∀ (ψ : L[[ℕ]].Sentenceω),
      @Sentenceω.Realize L[[ℕ]] ψ M instM
        ↔ @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 0 ψ Empty.elim Fin.elim0 :=
    fun ψ => ambient_realize_iff_wc (S := instM) ψ Empty.elim Fin.elim0
  have hσ : @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 0 σc Empty.elim Fin.elim0 :=
    (bridge _).mp (hyp M hmodel)
  refine (bridge _).mpr ((realize_genEx base h j σc).mpr ⟨h j, ?_⟩)
  rw [Function.update_eq_self]; exact hσ

/-- **Acceptance, side 1**: `Γ, φ(c) ⊨ σ(c)` upgrades to `Γ, ∃x φ(x) ⊨ ∃x σ(x)` when `c_j` is
fresh for `Γ`. -/
theorem entails_genEx_of_entails
    (hfresh : ∀ γ ∈ Γ, j ∉ sentenceJConsts (L' := L) (J := ℕ) γ)
    (hyp : Theoryω.Entails (insert φc Γ) σc) :
    Theoryω.Entails (insert (genEx j φc) Γ) (genEx j σc) := by
  intro M instM neM hmodel
  set base := (L.lhomWithConstants ℕ).reduct M with hbase
  set h := ambientConstMap (L := L) M with hh
  -- Bridge each sentence's ambient realization to the controlled `wc base h`.
  have bridge : ∀ (ψ : L[[ℕ]].Sentenceω),
      @Sentenceω.Realize L[[ℕ]] ψ M instM
        ↔ @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 0 ψ Empty.elim Fin.elim0 :=
    fun ψ => ambient_realize_iff_wc (S := instM) ψ Empty.elim Fin.elim0
  -- Witness from `∃x φ(x)`.
  have hφ : @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 0
      (genEx j φc) Empty.elim Fin.elim0 :=
    (bridge _).mp (hmodel _ (Set.mem_insert _ _))
  obtain ⟨x, hx⟩ := (realize_genEx base h j φc).mp hφ
  -- The `Γ`-part survives reinterpretation off `j`.
  have hΓ : ∀ γ ∈ Γ,
      @BoundedFormulaω.Realize L[[ℕ]] M (wc base (Function.update h j x)) Empty 0 γ
        Empty.elim Fin.elim0 := by
    intro γ hγ
    have hg : @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 0 γ Empty.elim Fin.elim0 :=
      (bridge _).mp (hmodel _ (Set.mem_insert_of_mem _ hγ))
    have hcongr : ∀ k ∈ sentenceJConsts (L' := L) (J := ℕ) γ, h k = Function.update h j x k := by
      intro k hk
      have hkj : (k : ℕ) ≠ j := fun heq => hfresh γ hγ (heq ▸ hk)
      exact (Function.update_of_ne (α := ℕ) hkj x h).symm
    rwa [BoundedFormulaω.realize_congr_const base γ hcongr Empty.elim Fin.elim0] at hg
  -- Apply the hypothesis in the reinterpreted structure.
  have hσ : @BoundedFormulaω.Realize L[[ℕ]] M (wc base (Function.update h j x)) Empty 0 σc
      Empty.elim Fin.elim0 :=
    @hyp M (wc base (Function.update h j x)) neM (fun ψ hψ => by
      rcases Set.mem_insert_iff.mp hψ with rfl | hψ
      · exact hx
      · exact hΓ ψ hψ)
  -- Conclude `∃x σ(x)`.
  exact (bridge _).mpr ((realize_genEx base h j σc).mpr ⟨x, hσ⟩)

/-- **Acceptance, side 2**: `Δ ⊨ ¬σ(c)` upgrades to `Δ ⊨ ¬∃x σ(x)` when `c_j` is fresh for
`Δ`. -/
theorem entails_not_genEx_of_entails_not
    (hfresh : ∀ δ ∈ Δ, j ∉ sentenceJConsts (L' := L) (J := ℕ) δ)
    (hyp : Theoryω.Entails Δ σc.not) :
    Theoryω.Entails Δ (genEx j σc).not := by
  intro M instM neM hmodel
  set base := (L.lhomWithConstants ℕ).reduct M with hbase
  set h := ambientConstMap (L := L) M with hh
  have bridge : ∀ (ψ : L[[ℕ]].Sentenceω),
      @Sentenceω.Realize L[[ℕ]] ψ M instM
        ↔ @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 0 ψ Empty.elim Fin.elim0 :=
    fun ψ => ambient_realize_iff_wc (S := instM) ψ Empty.elim Fin.elim0
  -- Goal: `¬ ∃x σ(x)`.
  show @Sentenceω.Realize L[[ℕ]] (genEx j σc).not M instM
  -- apply the negation lemma rather than unfolding `Sentenceω.Realize` first: unfolding leaves the
  -- goal in `SentenceInf.Realize`, which `rw` cannot key the alias-stated lemma against
  refine (BoundedFormulaω.realize_not (genEx j σc)).mpr ?_
  intro hcon
  have hcon' : @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 0 (genEx j σc)
      Empty.elim Fin.elim0 := (bridge _).mp hcon
  obtain ⟨x, hx⟩ := (realize_genEx base h j σc).mp hcon'
  -- `Δ` survives reinterpretation off `j`.
  have hΔ : ∀ δ ∈ Δ,
      @BoundedFormulaω.Realize L[[ℕ]] M (wc base (Function.update h j x)) Empty 0 δ
        Empty.elim Fin.elim0 := by
    intro δ hδ
    have hg : @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 0 δ Empty.elim Fin.elim0 :=
      (bridge _).mp (hmodel _ hδ)
    have hcongr : ∀ k ∈ sentenceJConsts (L' := L) (J := ℕ) δ, h k = Function.update h j x k := by
      intro k hk
      have hkj : (k : ℕ) ≠ j := fun heq => hfresh δ hδ (heq ▸ hk)
      exact (Function.update_of_ne (α := ℕ) hkj x h).symm
    rwa [BoundedFormulaω.realize_congr_const base δ hcongr Empty.elim Fin.elim0] at hg
  -- The hypothesis says `¬σ(c)` in the reinterpreted structure.
  have hnot : @BoundedFormulaω.Realize L[[ℕ]] M (wc base (Function.update h j x)) Empty 0 σc.not
      Empty.elim Fin.elim0 := @hyp M (wc base (Function.update h j x)) neM hΔ
  exact hnot hx

end FirstOrder.Language

end

end _Consolidated_005

-- Source: InfinitaryLogic.Methods.Interpolation.GraphAxioms
section _Consolidated_006

/-!
# Graph axioms: totality and functionality (Craig Layer 3, Unit 5a)

The sentences asserting that the graph relations of a symbol set `F` really are function
graphs: for each `f ∈ F`, **totality** `∀ x⃗ ∃ y, G_f(x⃗, y)` and **functionality**
`∀ x⃗ y z, G_f(x⃗,y) → G_f(x⃗,z) → y = z`, bundled as `graphAxioms F` — the countable
conjunction over `F` (hence `[Countable ↥F]`; the sentence does not depend on a choice of proof
of countability, and `F = ∅` correctly produces a tautology).

Quantifier blocks are `forallBlock`/`existsBlock` with the output variable **last**, matching
the graph-relation convention `funMap f args = output`.

## Main Results

* `realize_graphTotality` / `realize_graphFunctionality` — the per-symbol semantic gates.
* `realize_graphAxioms_iff` — realizing the bundle is exactly realizing both gates for every
  `f ∈ F`; `realize_graphAxioms_union` — the semantic union lemma.
* `graphExpansion_realizes_graphAxioms` — the graph expansion of an actual `L`-structure
  satisfies the axioms for every `F`.
* `relationsIn_graphAxioms = graphRelSym L '' F` (and `functionsIn_graphAxioms = ∅`) — the
  exact occurrence identities.

Unit 5b consumes these to reconstruct an `L`-structure from any model of `graphAxioms F`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}}

/-! ## The axiom sentences -/

/-- **Totality** of the graph relation of `f`: `∀ x⃗, ∃ y, G_f(x⃗, y)` — output variable last. -/
def graphTotality {n : ℕ} (f : L.Functions n) : (graphLanguage L).Sentenceω :=
  .forallBlock (k := n) (.existsBlock (k := 1)
    (.rel (GraphRelation.graph f)
      (Fin.snoc (fun j => Term.var (Sum.inr (Fin.castAdd 1 (Fin.natAdd 0 j))))
        (Term.var (Sum.inr (Fin.natAdd (0 + n) 0))))))

/-- **Functionality** of the graph relation of `f`:
`∀ x⃗ y z, G_f(x⃗, y) → G_f(x⃗, z) → y = z` — one universal block of `n + 2` variables, the two
output candidates last. -/
def graphFunctionality {n : ℕ} (f : L.Functions n) : (graphLanguage L).Sentenceω :=
  .forallBlock (k := n + 2)
    ((BoundedFormulaω.rel (GraphRelation.graph f)
        (Fin.snoc (fun j => Term.var (Sum.inr (Fin.natAdd 0 (Fin.castAdd 2 j))))
          (Term.var (Sum.inr (Fin.natAdd 0 (Fin.natAdd n 0)))))).imp
      ((BoundedFormulaω.rel (GraphRelation.graph f)
          (Fin.snoc (fun j => Term.var (Sum.inr (Fin.natAdd 0 (Fin.castAdd 2 j))))
            (Term.var (Sum.inr (Fin.natAdd 0 (Fin.natAdd n 1)))))).imp
        (.equal (Term.var (Sum.inr (Fin.natAdd 0 (Fin.natAdd n 0))))
          (Term.var (Sum.inr (Fin.natAdd 0 (Fin.natAdd n 1)))))))

/-- **The graph axioms** of a symbol set `F`: totality and functionality of `G_f` for every
`f ∈ F`, as one countable conjunction. `F = ∅` produces a tautology. -/
noncomputable def graphAxioms (F : Set (Σ n, L.Functions n)) [Countable ↥F] :
    (graphLanguage L).Sentenceω :=
  letI : Encodable ↥F := Encodable.ofCountable _
  BoundedFormulaω.einf fun p : ↥F => (graphTotality p.1.2).and (graphFunctionality p.1.2)

/-! ## Semantic gates -/

section Semantics

variable {M : Type} [(graphLanguage L).Structure M]

/-- Totality realizes to: every argument tuple has an output related by `G_f`. -/
theorem realize_graphTotality {n : ℕ} (f : L.Functions n) :
    Sentenceω.Realize (graphTotality f) M ↔
      ∀ ws : Fin n → M, ∃ y : M, RelMap (L := graphLanguage L) (GraphRelation.graph f)
          (Fin.snoc ws y) := by
  have htuple : ∀ (ws : Fin n → M) (ys : Fin 1 → M),
      (fun i => Term.realize
          -- the sentence semantics supplies the empty tuple as `default`; it is definitionally
          -- `Fin.elim0`, but the statement has to be in the shape the goal actually carries
          (Sum.elim (Empty.elim : Empty → M) (Fin.append (Fin.append default ws) ys))
          ((Fin.snoc (fun j => Term.var (Sum.inr (Fin.castAdd 1 (Fin.natAdd 0 j))))
            (Term.var (Sum.inr (Fin.natAdd (0 + n) 0))) :
            Fin (n + 1) → (graphLanguage L).Term (Empty ⊕ Fin (0 + n + 1))) i)) =
        Fin.snoc ws (ys 0) := by
    intro ws ys
    funext i
    cases i using Fin.lastCases with
    | last =>
      rw [Fin.snoc_last, Fin.snoc_last]
      exact Fin.append_right _ _ 0
    | cast j =>
      rw [Fin.snoc_castSucc, Fin.snoc_castSucc]
      show Fin.append (Fin.append Fin.elim0 ws) ys (Fin.castAdd 1 (Fin.natAdd 0 j)) = ws j
      rw [Fin.append_left, Fin.append_right]
  show BoundedFormulaω.Realize _ _ _ ↔ _
  rw [graphTotality, BoundedFormulaω.realize_forallBlock]
  refine forall_congr' fun ws => ?_
  rw [BoundedFormulaω.realize_existsBlock]
  constructor
  · rintro ⟨ys, hy⟩
    rw [BoundedFormulaω.realize_rel, htuple ws ys] at hy
    exact ⟨ys 0, hy⟩
  · rintro ⟨y, hy⟩
    refine ⟨fun _ => y, ?_⟩
    rw [BoundedFormulaω.realize_rel, htuple ws fun _ => y]
    exact hy

/-- Functionality realizes to: `G_f` relates each argument tuple to at most one output. -/
theorem realize_graphFunctionality {n : ℕ} (f : L.Functions n) :
    Sentenceω.Realize (graphFunctionality f) M ↔
      ∀ (ws : Fin n → M) (y z : M),
        RelMap (L := graphLanguage L) (GraphRelation.graph f) (Fin.snoc ws y) →
        RelMap (L := graphLanguage L) (GraphRelation.graph f) (Fin.snoc ws z) → y = z := by
  have htuple : ∀ (us : Fin (n + 2) → M) (b : Fin 2),
      (fun i => Term.realize
          -- `default`, not `Fin.elim0`: see the note in `realize_graphTotality`
          (Sum.elim (Empty.elim : Empty → M) (Fin.append default us))
          ((Fin.snoc (fun j => Term.var (Sum.inr (Fin.natAdd 0 (Fin.castAdd 2 j))))
            (Term.var (Sum.inr (Fin.natAdd 0 (Fin.natAdd n b)))) :
            Fin (n + 1) → (graphLanguage L).Term (Empty ⊕ Fin (0 + (n + 2)))) i)) =
        Fin.snoc (fun j => us (Fin.castAdd 2 j)) (us (Fin.natAdd n b)) := by
    intro us b
    funext i
    cases i using Fin.lastCases with
    | last =>
      rw [Fin.snoc_last, Fin.snoc_last]
      show Fin.append Fin.elim0 us (Fin.natAdd 0 (Fin.natAdd n b)) = us (Fin.natAdd n b)
      exact Fin.append_right _ _ _
    | cast j =>
      rw [Fin.snoc_castSucc, Fin.snoc_castSucc]
      show Fin.append Fin.elim0 us (Fin.natAdd 0 (Fin.castAdd 2 j)) = us (Fin.castAdd 2 j)
      exact Fin.append_right _ _ _
  have hvar : ∀ (us : Fin (n + 2) → M) (b : Fin 2),
      Term.realize (Sum.elim (Empty.elim : Empty → M) (Fin.append default us))
        (Term.var (Sum.inr (Fin.natAdd 0 (Fin.natAdd n b))) :
          (graphLanguage L).Term (Empty ⊕ Fin (0 + (n + 2)))) = us (Fin.natAdd n b) := by
    intro us b
    show Fin.append Fin.elim0 us (Fin.natAdd 0 (Fin.natAdd n b)) = us (Fin.natAdd n b)
    exact Fin.append_right _ _ _
  show BoundedFormulaω.Realize _ _ _ ↔ _
  rw [graphFunctionality, BoundedFormulaω.realize_forallBlock]
  constructor
  · intro h ws y z hy hz
    have hu := h (Fin.append ws ![y, z])
    rw [BoundedFormulaω.realize_imp, BoundedFormulaω.realize_imp,
      BoundedFormulaω.realize_rel, BoundedFormulaω.realize_rel, BoundedFormulaω.realize_equal,
      htuple _ 0, htuple _ 1, hvar, hvar] at hu
    have hws : (fun j => Fin.append ws ![y, z] (Fin.castAdd 2 j)) = ws :=
      funext fun j => Fin.append_left ws ![y, z] j
    have hy' : Fin.append ws ![y, z] (Fin.natAdd n 0) = y := Fin.append_right ws ![y, z] 0
    have hz' : Fin.append ws ![y, z] (Fin.natAdd n 1) = z := Fin.append_right ws ![y, z] 1
    rw [hws, hy', hz'] at hu
    exact hu hy hz
  · intro h us
    rw [BoundedFormulaω.realize_imp, BoundedFormulaω.realize_imp,
      BoundedFormulaω.realize_rel, BoundedFormulaω.realize_rel, BoundedFormulaω.realize_equal,
      htuple _ 0, htuple _ 1, hvar, hvar]
    exact h _ _ _

/-- The bundle realizes iff both gates realize for every symbol of `F`. -/
theorem realize_graphAxioms_iff (F : Set (Σ n, L.Functions n)) [Countable ↥F] :
    Sentenceω.Realize (graphAxioms F) M ↔
      ∀ p : ↥F, Sentenceω.Realize (graphTotality p.1.2) M ∧ Sentenceω.Realize
          (graphFunctionality p.1.2) M := by
  let : Encodable ↥F := Encodable.ofCountable _
  show BoundedFormulaω.Realize _ _ _ ↔ _
  rw [graphAxioms, BoundedFormulaω.realize_einf]
  exact forall_congr' fun p => BoundedFormulaω.realize_and _ _

/-- The semantic union lemma: the axioms of a union are the conjunction of the axioms. -/
theorem realize_graphAxioms_union (F₁ F₂ : Set (Σ n, L.Functions n))
    [Countable ↥F₁] [Countable ↥F₂] :
    haveI : Countable ↥(F₁ ∪ F₂) :=
      ((Set.countable_coe_iff.mp ‹_›).union (Set.countable_coe_iff.mp ‹_›)).to_subtype
    (Sentenceω.Realize (graphAxioms (F₁ ∪ F₂)) M ↔
      Sentenceω.Realize (graphAxioms F₁) M ∧ Sentenceω.Realize (graphAxioms F₂) M) := by
  have : Countable ↥(F₁ ∪ F₂) :=
    ((Set.countable_coe_iff.mp ‹_›).union (Set.countable_coe_iff.mp ‹_›)).to_subtype
  rw [realize_graphAxioms_iff, realize_graphAxioms_iff, realize_graphAxioms_iff]
  constructor
  · intro h
    exact ⟨fun p => h ⟨p.1, Or.inl p.2⟩, fun p => h ⟨p.1, Or.inr p.2⟩⟩
  · rintro ⟨h₁, h₂⟩ ⟨p, hp | hp⟩
    exacts [h₁ ⟨p, hp⟩, h₂ ⟨p, hp⟩]

end Semantics

/-- The graph expansion of an `L`-structure satisfies the graph axioms of every symbol set. -/
theorem graphExpansion_realizes_graphAxioms (F : Set (Σ n, L.Functions n)) [Countable ↥F]
    (M : Type) [L.Structure M] :
    letI := graphExpansion L M
    Sentenceω.Realize (graphAxioms F) M := by
  let := graphExpansion L M
  rw [realize_graphAxioms_iff]
  intro p
  constructor
  · rw [realize_graphTotality]
    intro ws
    refine ⟨funMap p.1.2 ws, ?_⟩
    rw [graphExpansion_relMap_graph, Fin.init_snoc, Fin.snoc_last]
  · rw [realize_graphFunctionality]
    intro ws y z hy hz
    rw [graphExpansion_relMap_graph, Fin.init_snoc, Fin.snoc_last] at hy hz
    exact hy.symm.trans hz

/-! ## Occurrence identities -/

theorem relationsIn_graphTotality {n : ℕ} (f : L.Functions n) :
    (graphTotality f).relationsIn = {⟨n + 1, GraphRelation.graph f⟩} := by
  rw [graphTotality, BoundedFormulaω.relationsIn_forallBlock,
    BoundedFormulaω.relationsIn_existsBlock]
  rfl

theorem relationsIn_graphFunctionality {n : ℕ} (f : L.Functions n) :
    (graphFunctionality f).relationsIn = {⟨n + 1, GraphRelation.graph f⟩} := by
  rw [graphFunctionality, BoundedFormulaω.relationsIn_forallBlock]
  show ({⟨n + 1, GraphRelation.graph f⟩} ∪ ({⟨n + 1, GraphRelation.graph f⟩} ∪ ∅) :
    Set (Σ k, (graphLanguage L).Relations k)) = {⟨n + 1, GraphRelation.graph f⟩}
  rw [Set.union_empty, Set.union_self]

/-- **The exact occurrence identity**: the graph axioms of `F` mention exactly the graph
relations of `F`. -/
theorem relationsIn_graphAxioms (F : Set (Σ n, L.Functions n)) [Countable ↥F] :
    (graphAxioms F).relationsIn = graphRelSym L '' F := by
  let : Encodable ↥F := Encodable.ofCountable _
  have hpt : ∀ p : ↥F,
      ((graphTotality p.1.2).and (graphFunctionality p.1.2)).relationsIn =
        {(⟨p.1.1 + 1, GraphRelation.graph p.1.2⟩ : Σ k, (graphLanguage L).Relations k)} := by
    intro p
    rw [BoundedFormulaω.relationsIn_and, relationsIn_graphTotality,
      relationsIn_graphFunctionality, Set.union_self]
  rw [graphAxioms, BoundedFormulaω.relationsIn_einf, Set.iUnion_congr hpt]
  ext q
  simp only [Set.mem_iUnion, Set.mem_singleton_iff]
  constructor
  · rintro ⟨p, rfl⟩
    exact ⟨p.1, p.2, rfl⟩
  · rintro ⟨s, hs, rfl⟩
    exact ⟨⟨s, hs⟩, rfl⟩

/-- No function symbol occurs in the graph axioms (the graph language is relational). -/
theorem functionsIn_graphAxioms (F : Set (Σ n, L.Functions n)) [Countable ↥F] :
    (graphAxioms F).functionsIn = ∅ :=
  BoundedFormulaω.functionsIn_of_isRelational _

end FirstOrder.Language

end

end _Consolidated_006

-- Source: InfinitaryLogic.Methods.Interpolation.Inseparability
section _Consolidated_007

/-!
# Support-parameterized inseparability and the C7 closure step (issue #8 kernel gate)

`InsepAt F R A Γ Δ`: the pair `(Γ, Δ)` of `L[[ℕ]]`-sentence sets admits no separator `σ` whose
base symbols lie in `(F, R)` (the shared vocabulary), whose constant support lies in the finite
allowed set `A`, with `Γ ⊨ σ` and `Δ ⊨ ¬σ`. Parameterizing by the allowed support `A` is what
makes the quantifier (C7) closure step compositional and the root case (`A = ∅`) reachable
(`docs/craig-audit.md` §7).

This file is the **kernel gate** (audit §6a.6): it certifies that the constant-abstraction
machinery composes into the exact C7 closure argument — a separator of the witness-instantiated
pair at support `insert c A` abstracts, via the acceptance lemmas, to a separator of the
existential pair at support `A`. The full inseparability consistency-property instance and the
Henkin model existence belong to tranche 2.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}}

/-- **Support-parameterized inseparability**: no separator with base symbols in `(F, R)`,
constant support in `A`, entailed by `Γ` and refuted on `Δ`. -/
def InsepAt (F : Set (Σ n, L.Functions n)) (R : Set (Σ n, L.Relations n))
    (A : Finset ℕ) (Γ Δ : Set L[[ℕ]].Sentenceω) : Prop :=
  ¬ ∃ σ : L[[ℕ]].Sentenceω,
    σ.baseFunctionsIn ⊆ F ∧ σ.baseRelationsIn ⊆ R ∧
    sentenceJConsts (L' := L) (J := ℕ) σ ⊆ (↑A : Set ℕ) ∧
    Theoryω.Entails Γ σ ∧ Theoryω.Entails Δ σ.not

variable {F : Set (Σ n, L.Functions n)} {R : Set (Σ n, L.Relations n)}
  {A : Finset ℕ} {Γ Δ : Set L[[ℕ]].Sentenceω}

/-- **The C7 closure step** (separator abstraction): if the existential pair is inseparable at
support `A`, then the witness-instantiated pair is inseparable at support `insert c A`, for a
constant `c` fresh for both sides. This is the contrapositive of the acceptance pair: a
separator of `(Γ ∪ {φ(c)}, Δ)` at `insert c A` abstracts to the separator `genEx c σ` of
`(Γ ∪ {∃x φ}, Δ)` at `A`. -/
theorem insepAt_witness_of_insepAt_genEx (c : ℕ) (φc : L[[ℕ]].Sentenceω)
    (hcΓ : ∀ γ ∈ Γ, c ∉ sentenceJConsts (L' := L) (J := ℕ) γ)
    (hcΔ : ∀ δ ∈ Δ, c ∉ sentenceJConsts (L' := L) (J := ℕ) δ)
    (h : InsepAt F R A (insert (genEx c φc) Γ) Δ) :
    InsepAt F R (insert c A) (insert φc Γ) Δ := by
  rintro ⟨σ, hbf, hbr, hsupp, hΓσ, hΔσ⟩
  refine h ⟨genEx c σ, (baseFunctionsIn_genEx_subset c σ).trans hbf, ?_, ?_, ?_, ?_⟩
  · rw [baseRelationsIn_genEx]; exact hbr
  · intro k hk
    have hk1 : k ∈ sentenceJConsts (L' := L) (J := ℕ) σ := sentenceJConsts_genEx_subset c σ hk
    have hk2 : k ≠ c := fun heq => notMem_sentenceJConsts_genEx c σ (heq ▸ hk)
    have hmem := hsupp hk1
    simp only [Finset.coe_insert, Set.mem_insert_iff] at hmem
    exact hmem.resolve_left hk2
  · exact entails_genEx_of_entails hcΓ hΓσ
  · exact entails_not_genEx_of_entails_not hcΔ hΔσ

end FirstOrder.Language

end

end _Consolidated_007

-- Source: InfinitaryLogic.Methods.Interpolation.QuantifierRoundTrip
section _Consolidated_008

/-!
# The quantifier round-trip and the arbitrary-syntax C7 consumers (issue #8 tranche 1.5)

The Henkin truth lemma will meet an arbitrary existential `ψ.ex` (or negated universal
`(ψ.all).not`) and construct its constant instance, not a sentence literally of the form
`genEx c φ`. This file bridges the gap:

* `instConst c ψ := (ψ.openBounds).subst (fun _ => constTerm c)` — the constant instance `ψ(c)`;
* `realize_genEx_instConst` — the substitution round-trip: `genEx c (instConst c ψ)` is
  realization-equivalent to `ψ.ex` under freshness of `c` for `ψ`;
* `insepAt_instConst_of_insepAt_ex` / `insepAt_not_instConst_of_insepAt_not_all` — the actual
  C7 consumers for arbitrary existential / negated-universal parents.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}} {M : Type}

/-- The constant `c_c` realizes to its interpretation `h c`. -/
theorem realize_constTerm (base : L.Structure M) (h : ℕ → M) (c : ℕ) (v : Empty → M) :
    @Term.realize L[[ℕ]] M (wc base h) Empty v (constTerm c) = h c := by
  show @Structure.funMap L[[ℕ]] M (wc base h) 0 (Sum.inr c) _ = h c
  rw [wc_funMap_inr]

/-- Realizing the constant instance `ψ(c)` is realizing `ψ` at the constant's interpretation. -/
theorem realize_instConst (base : L.Structure M) (h : ℕ → M) (c : ℕ)
    (ψ : L[[ℕ]].BoundedFormulaω Empty 1) :
    @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 0 (instConst c ψ) Empty.elim Fin.elim0
      ↔ @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 1 ψ Empty.elim (fun _ => h c) := by
  let : L[[ℕ]].Structure M := wc base h
  rw [instConst, BoundedFormulaω.realize_subst]
  rw [show (fun a : Fin 1 => (constTerm c).realize (Empty.elim : Empty → M))
        = (fun _ : Fin 1 => h c) from funext fun _ => realize_constTerm base h c Empty.elim]
  exact realize_openBounds ψ (fun _ => h c)

/-- **The substitution round-trip**: for `c` fresh for `ψ`, `genEx c (instConst c ψ)` realizes
exactly as `ψ.ex`. -/
theorem realize_genEx_instConst (base : L.Structure M) (h : ℕ → M) (c : ℕ)
    (ψ : L[[ℕ]].BoundedFormulaω Empty 1)
    (hfresh : c ∉ sentenceJConsts (L' := L) (J := ℕ) ψ) :
    @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 0 (genEx c (instConst c ψ))
        Empty.elim Fin.elim0
      ↔ @BoundedFormulaω.Realize L[[ℕ]] M (wc base h) Empty 0 ψ.ex Empty.elim Fin.elim0 := by
  let : L[[ℕ]].Structure M := wc base h
  rw [realize_genEx base h c (instConst c ψ), BoundedFormulaω.realize_ex]
  refine exists_congr fun x => ?_
  have hsnoc : (Fin.snoc Fin.elim0 x : Fin 1 → M) = (fun _ => x) := by
    funext i; simp only [Fin.snoc, Nat.reduceAdd, Fin.eq_zero i, Fin.isValue, Fin.val_eq_zero,
        lt_self_iff_false, ↓reduceDIte, Fin.reduceLast, cast_eq]
  have hupd : (fun _ : Fin 1 => Function.update h c x c) = (fun _ : Fin 1 => x) :=
    funext fun _ => Function.update_self c x h
  rw [realize_instConst base (Function.update h c x) c ψ, hupd, hsnoc]
  -- reinterpretation off `c` does not change `ψ` (freshness)
  refine BoundedFormulaω.realize_congr_const base ψ (fun k hk => ?_) Empty.elim (fun _ => x)
  have hkc : k ≠ c := fun (heq : k = c) => hfresh (heq ▸ hk)
  exact Function.update_of_ne (α := ℕ) hkc x h

/-! ## Ambient semantic equivalence and premise congruence -/

/-- The round-trip as a semantic equivalence over arbitrary ambient structures. -/
theorem realize_genEx_instConst_iff_ex (c : ℕ) (ψ : L[[ℕ]].BoundedFormulaω Empty 1)
    (hfresh : c ∉ sentenceJConsts (L' := L) (J := ℕ) ψ)
    (M : Type) [S : L[[ℕ]].Structure M] :
    @Sentenceω.Realize L[[ℕ]] (genEx c (instConst c ψ)) M S
      ↔ @Sentenceω.Realize L[[ℕ]] ψ.ex M S := by
  show @BoundedFormulaω.Realize L[[ℕ]] M S Empty 0 (genEx c (instConst c ψ)) Empty.elim Fin.elim0
    ↔ @BoundedFormulaω.Realize L[[ℕ]] M S Empty 0 ψ.ex Empty.elim Fin.elim0
  rw [ambient_realize_iff_wc (S := S) (genEx c (instConst c ψ)) Empty.elim Fin.elim0,
    ambient_realize_iff_wc (S := S) ψ.ex Empty.elim Fin.elim0]
  exact realize_genEx_instConst _ _ c ψ hfresh

variable {F : Set (Σ n, L.Functions n)} {R : Set (Σ n, L.Relations n)}
  {A : Finset ℕ} {Γ Δ : Set L[[ℕ]].Sentenceω}

/-- Entailment is invariant under replacing an inserted premise by a semantically equivalent
sentence. -/
theorem entails_insert_congr {σ₁ σ₂ τ : L[[ℕ]].Sentenceω}
    (hequiv : ∀ (M : Type) [L[[ℕ]].Structure M] [Nonempty M],
      Sentenceω.Realize σ₁ M ↔ Sentenceω.Realize σ₂ M) :
    Theoryω.Entails (insert σ₁ Γ) τ ↔ Theoryω.Entails (insert σ₂ Γ) τ := by
  constructor <;> intro hE M _ _ hmodel <;> apply hE <;> intro ψ hψ <;>
    rcases Set.mem_insert_iff.mp hψ with rfl | hψ
  · exact (hequiv M).mpr (hmodel _ (Set.mem_insert _ _))
  · exact hmodel _ (Set.mem_insert_of_mem _ hψ)
  · exact (hequiv M).mp (hmodel _ (Set.mem_insert _ _))
  · exact hmodel _ (Set.mem_insert_of_mem _ hψ)

/-- `InsepAt` is invariant under replacing an inserted premise by a semantically equivalent
sentence. -/
theorem insepAt_insert_congr {σ₁ σ₂ : L[[ℕ]].Sentenceω}
    (hequiv : ∀ (M : Type) [L[[ℕ]].Structure M] [Nonempty M],
      Sentenceω.Realize σ₁ M ↔ Sentenceω.Realize σ₂ M) :
    InsepAt F R A (insert σ₁ Γ) Δ ↔ InsepAt F R A (insert σ₂ Γ) Δ := by
  unfold InsepAt
  constructor <;> intro h ⟨σ, hbf, hbr, hsupp, hΓσ, hΔσ⟩ <;> apply h
  · exact ⟨σ, hbf, hbr, hsupp, (entails_insert_congr hequiv).mpr hΓσ, hΔσ⟩
  · exact ⟨σ, hbf, hbr, hsupp, (entails_insert_congr hequiv).mp hΓσ, hΔσ⟩

/-! ## The arbitrary-syntax C7 consumers -/

/-- **C7 consumer (existential)**: if the existential pair is inseparable at support `A`, then
the constant-instance pair is inseparable at support `insert c A`, for `c` fresh for `ψ`, `Γ`,
`Δ`. -/
theorem insepAt_instConst_of_insepAt_ex (c : ℕ) (ψ : L[[ℕ]].BoundedFormulaω Empty 1)
    (hcψ : c ∉ sentenceJConsts (L' := L) (J := ℕ) ψ)
    (hcΓ : ∀ γ ∈ Γ, c ∉ sentenceJConsts (L' := L) (J := ℕ) γ)
    (hcΔ : ∀ δ ∈ Δ, c ∉ sentenceJConsts (L' := L) (J := ℕ) δ)
    (h : InsepAt F R A (insert ψ.ex Γ) Δ) :
    InsepAt F R (insert c A) (insert (instConst c ψ) Γ) Δ := by
  have h' : InsepAt F R A (insert (genEx c (instConst c ψ)) Γ) Δ :=
    (insepAt_insert_congr (fun M _ _ => realize_genEx_instConst_iff_ex c ψ hcψ M)).mpr h
  exact insepAt_witness_of_insepAt_genEx c (instConst c ψ) hcΓ hcΔ h'

/-- **C7 consumer (negated universal)**: `¬∀x ψ` is `∃x ¬ψ`; the witness is `¬ψ(c)`. -/
theorem insepAt_not_instConst_of_insepAt_not_all (c : ℕ) (ψ : L[[ℕ]].BoundedFormulaω Empty 1)
    (hcψ : c ∉ sentenceJConsts (L' := L) (J := ℕ) ψ.not)
    (hcΓ : ∀ γ ∈ Γ, c ∉ sentenceJConsts (L' := L) (J := ℕ) γ)
    (hcΔ : ∀ δ ∈ Δ, c ∉ sentenceJConsts (L' := L) (J := ℕ) δ)
    (h : InsepAt F R A (insert (ψ.all).not Γ) Δ) :
    InsepAt F R (insert c A) (insert (instConst c ψ.not) Γ) Δ := by
  -- `(ψ.all).not` is semantically `(ψ.not).ex`, so reuse the existential consumer with `ψ.not`.
  have hequiv : ∀ (N : Type) [L[[ℕ]].Structure N] [Nonempty N],
      Sentenceω.Realize (ψ.all).not N ↔ Sentenceω.Realize (ψ.not).ex N := by
    intro N _ _
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, BoundedFormulaω.realize_all,
      BoundedFormulaω.realize_ex, not_forall]
  have h' : InsepAt F R A (insert (ψ.not).ex Γ) Δ :=
    (insepAt_insert_congr (fun N _ _ => hequiv N)).mp h
  exact insepAt_instConst_of_insepAt_ex c ψ.not hcψ hcΓ hcΔ h'

end FirstOrder.Language

end

end _Consolidated_008

-- Source: InfinitaryLogic.Methods.Interpolation.InseparablePairFamily
section _Consolidated_009

/-!
# The finite inseparable-pair consistency family and its structural lemmas (issue #8, commit 4a)

This file assembles the **consistency family** whose members will be packaged, in commit 4b,
into a `ConsistencyPropertyEqOn` instance driving the fair Henkin enumeration of the Craig
interpolation argument (`docs/craig-audit.md` §7–§8).

A *family member* over a fixed shared vocabulary `(F, R)`, right-hand side `Δ`, and enumeration
roots `r₁, r₂` is a **finite** set `Γ` of `L[[ℕ]]`-sentences drawn from the generated universe
`GenU r₁ r₂` that is inseparable from `Δ` at some finite allowed support `A` (`InsepAt F R A Γ Δ`).

The bulk of the file proves the *structural closure lemmas* — one per
`ConsistencyPropertyEqOn` field — showing that each syntactic decomposition step (the
propositional `C0`–`C4` rules, the `L_{ω₁ω}` conjunction/disjunction component rules, the atomic
equality/congruence rules, universal instantiation, and the fresh-witness rule for negated
universals) preserves family membership. These are the exact obligations the consistency-property
packaging will discharge.

The two moving parts are:
* the underlying `InsepAt`-level closures (`insepAt_*`), which certify that inseparability
  survives each decomposition — built on the consequence-preservation workhorse
  `insepAt_insert_of_entails` and a handful of propositional/atomic validities; and
* the family-level closures (`insepFamily_*`), which additionally track `GenU`-membership (via the
  `GeneratedUniverse` reachability lemmas) and finiteness (via `Set.Finite.insert`).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}}

/-! ## Base-symbol / constant-support union bounds

The separators built in the `InsepAt` closures are combinations (`iSup`, `imp`, `falsum`) of the
component separators; these lemmas bound their base symbols and constant support by the
components'. -/

theorem baseFunctionsIn_iSup_subset {A : Set (Σ n, L.Functions n)}
    (σ : ℕ → L[[ℕ]].Sentenceω) (h : ∀ k, (σ k).baseFunctionsIn ⊆ A) :
    (BoundedFormulaω.iSup σ).baseFunctionsIn ⊆ A := by
  intro s hs
  simp only [BoundedFormulaω.baseFunctionsIn, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq,
    Set.mem_iUnion] at hs
  obtain ⟨k, hk⟩ := hs; exact h k hk

theorem baseRelationsIn_iSup_subset {A : Set (Σ n, L.Relations n)}
    (σ : ℕ → L[[ℕ]].Sentenceω) (h : ∀ k, (σ k).baseRelationsIn ⊆ A) :
    (BoundedFormulaω.iSup σ).baseRelationsIn ⊆ A := by
  intro s hs
  simp only [BoundedFormulaω.baseRelationsIn, BoundedFormulaω.relationsIn, Set.mem_ofPred_eq,
    Set.mem_iUnion] at hs
  obtain ⟨k, hk⟩ := hs; exact h k hk

theorem sentenceJConsts_iSup_subset {A : Set ℕ}
    (σ : ℕ → L[[ℕ]].Sentenceω) (h : ∀ k, sentenceJConsts (L' := L) (J := ℕ) (σ k) ⊆ A) :
    sentenceJConsts (L' := L) (J := ℕ) (BoundedFormulaω.iSup σ) ⊆ A := by
  intro j hj
  simp only [sentenceJConsts, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq, Set.mem_iUnion] at hj
  obtain ⟨k, hk⟩ := hj; exact h k hk

theorem baseFunctionsIn_imp_subset {A : Set (Σ n, L.Functions n)} {σ₁ σ₂ : L[[ℕ]].Sentenceω}
    (h₁ : σ₁.baseFunctionsIn ⊆ A) (h₂ : σ₂.baseFunctionsIn ⊆ A) :
    (σ₁.imp σ₂).baseFunctionsIn ⊆ A := by
  intro s hs
  simp only [BoundedFormulaω.baseFunctionsIn, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq,
    Set.mem_union] at hs
  rcases hs with hs | hs
  · exact h₁ hs
  · exact h₂ hs

theorem baseRelationsIn_imp_subset {A : Set (Σ n, L.Relations n)} {σ₁ σ₂ : L[[ℕ]].Sentenceω}
    (h₁ : σ₁.baseRelationsIn ⊆ A) (h₂ : σ₂.baseRelationsIn ⊆ A) :
    (σ₁.imp σ₂).baseRelationsIn ⊆ A := by
  intro s hs
  simp only [BoundedFormulaω.baseRelationsIn, BoundedFormulaω.relationsIn, Set.mem_ofPred_eq,
    Set.mem_union] at hs
  rcases hs with hs | hs
  · exact h₁ hs
  · exact h₂ hs

theorem sentenceJConsts_imp_subset {A : Set ℕ} {σ₁ σ₂ : L[[ℕ]].Sentenceω}
    (h₁ : sentenceJConsts (L' := L) (J := ℕ) σ₁ ⊆ A)
    (h₂ : sentenceJConsts (L' := L) (J := ℕ) σ₂ ⊆ A) :
    sentenceJConsts (L' := L) (J := ℕ) (σ₁.imp σ₂) ⊆ A := by
  intro j hj
  simp only [sentenceJConsts, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq, Set.mem_union] at hj
  rcases hj with hj | hj
  · exact h₁ hj
  · exact h₂ hj

theorem baseFunctionsIn_not (φ : L[[ℕ]].Sentenceω) :
    φ.not.baseFunctionsIn = φ.baseFunctionsIn := by
  ext s
  simp only [BoundedFormulaω.baseFunctionsIn, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq,
    Set.union_empty]

theorem baseRelationsIn_not (φ : L[[ℕ]].Sentenceω) :
    φ.not.baseRelationsIn = φ.baseRelationsIn := by
  ext s
  simp only [BoundedFormulaω.baseRelationsIn, BoundedFormulaω.relationsIn, Set.mem_ofPred_eq,
    Set.union_empty]

theorem baseFunctionsIn_falsum :
    (BoundedFormulaω.falsum : L[[ℕ]].Sentenceω).baseFunctionsIn = ∅ := by
  ext s
  simp only [BoundedFormulaω.baseFunctionsIn, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq,
    Set.mem_empty_iff_false]

theorem baseRelationsIn_falsum :
    (BoundedFormulaω.falsum : L[[ℕ]].Sentenceω).baseRelationsIn = ∅ := by
  ext s
  simp only [BoundedFormulaω.baseRelationsIn, BoundedFormulaω.relationsIn, Set.mem_ofPred_eq,
    Set.mem_empty_iff_false]

theorem sentenceJConsts_falsum :
    sentenceJConsts (L' := L) (J := ℕ) (BoundedFormulaω.falsum : L[[ℕ]].Sentenceω) = ∅ := by
  ext j
  simp only [sentenceJConsts, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq,
    Set.mem_empty_iff_false]

/-! ## The consequence-preservation workhorse and semantic validities -/

/-- **Consequence preservation**: adding an entailed sentence to `Γ` cannot break inseparability,
because the separator's `Γ`-entailment survives a cut. -/
theorem insepAt_insert_of_entails {F : Set (Σ n, L.Functions n)} {R : Set (Σ n, L.Relations n)}
    {A : Finset ℕ} {Γ Δ : Set L[[ℕ]].Sentenceω} {φ : L[[ℕ]].Sentenceω}
    (hcons : Theoryω.Entails Γ φ) (h : InsepAt F R A Γ Δ) : InsepAt F R A (insert φ Γ) Δ := by
  rintro ⟨σ, hbf, hbr, hsupp, hΓφσ, hΔσ⟩
  exact h ⟨σ, hbf, hbr, hsupp, Theoryω.Entails.cut hcons hΓφσ, hΔσ⟩

/-- A membership fact plus a pointwise validity yields a `Γ`-entailment. -/
theorem entails_of_mem_of_entails {Γ : Set L[[ℕ]].Sentenceω} {σ τ : L[[ℕ]].Sentenceω}
    (hmem : σ ∈ Γ) (hval : Sentenceω.Entails σ τ) : Theoryω.Entails Γ τ := by
  intro M _ _ hmodel
  exact hval M (by intro ρ hρ; rw [Set.mem_singleton_iff] at hρ; exact hρ ▸ hmodel σ hmem)

theorem negimp_entails_left (φ ψ : L[[ℕ]].Sentenceω) : Sentenceω.Entails (φ.imp ψ).not φ := by
  intro M _ _ hmodel
  have h := hmodel _ (Set.mem_singleton _)
  simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, BoundedFormulaω.realize_imp,
    Classical.not_imp] at h ⊢
  exact h.1

theorem negimp_entails_right (φ ψ : L[[ℕ]].Sentenceω) : Sentenceω.Entails (φ.imp ψ).not ψ.not := by
  intro M _ _ hmodel
  have h := hmodel _ (Set.mem_singleton _)
  simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, BoundedFormulaω.realize_imp,
    Classical.not_imp] at h ⊢
  exact h.2

theorem not_not_entails (φ : L[[ℕ]].Sentenceω) : Sentenceω.Entails φ.not.not φ := by
  intro M _ _ hmodel
  have h := hmodel _ (Set.mem_singleton _)
  simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, not_not] at h
  exact h

theorem iInf_entails_component (φs : ℕ → L[[ℕ]].Sentenceω) (k : ℕ) :
    Sentenceω.Entails (BoundedFormulaω.iInf φs) (φs k) := by
  intro M _ _ hmodel
  have h := hmodel _ (Set.mem_singleton _)
  simp only [Sentenceω.realize_def, BoundedFormulaω.realize_iInf] at h
  exact h k

theorem neg_iSup_entails_neg_component (φs : ℕ → L[[ℕ]].Sentenceω) (k : ℕ) :
    Sentenceω.Entails (BoundedFormulaω.iSup φs).not (φs k).not := by
  intro M _ _ hmodel
  have h := hmodel _ (Set.mem_singleton _)
  simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, BoundedFormulaω.realize_iSup,
    not_exists] at h ⊢
  exact h k

/-! ## Atomic equality and relation-congruence validities

`cval M c` is the ambient interpretation of the constant `c_c`; a constant equality realizes iff
the interpretations coincide. -/

/-- The ambient interpretation of the constant `c_c` (as the realization of `constTermS c`). -/
noncomputable def cval (M : Type) [S : L[[ℕ]].Structure M] (c : ℕ) : M :=
  (constTermS (L := L) c).realize (Sum.elim Empty.elim Fin.elim0 : Empty ⊕ Fin 0 → M)

theorem realize_constEq (M : Type) [S : L[[ℕ]].Structure M] (a b : ℕ) :
    Sentenceω.Realize (constEq (L := L) a b) M ↔ cval (L := L) M a = cval (L := L) M b := by
  rw [constEq]; exact BoundedFormulaω.realize_equal (M := M) (constTermS a) (constTermS b)

theorem entails_constEq_refl {Γ : Set L[[ℕ]].Sentenceω} (c : ℕ) :
    Theoryω.Entails Γ (constEq (L := L) c c) := by
  intro M _ _ _
  rw [realize_constEq]

theorem entails_constEq_symm {Γ : Set L[[ℕ]].Sentenceω} {a b : ℕ}
    (hmem : constEq (L := L) a b ∈ Γ) : Theoryω.Entails Γ (constEq (L := L) b a) := by
  intro M _ _ hmodel
  have h := hmodel _ hmem
  rw [realize_constEq] at h ⊢
  exact h.symm

theorem entails_constEq_trans {Γ : Set L[[ℕ]].Sentenceω} {a b d : ℕ}
    (h1 : constEq (L := L) a b ∈ Γ) (h2 : constEq (L := L) b d ∈ Γ) :
    Theoryω.Entails Γ (constEq (L := L) a d) := by
  intro M _ _ hmodel
  have hab := hmodel _ h1
  have hbd := hmodel _ h2
  rw [realize_constEq] at hab hbd ⊢
  exact hab.trans hbd

theorem entails_rel_congr {Γ : Set L[[ℕ]].Sentenceω} {l : ℕ} (Rr : L.Relations l) (g : Fin l → ℕ)
    (i : Fin l) (b : ℕ) (h1 : relInst Rr g ∈ Γ) (h2 : constEq (g i) b ∈ Γ) :
    Theoryω.Entails Γ (relInst Rr (Function.update g i b)) := by
  intro M inst _ hmodel
  have hr := hmodel _ h1
  have he := hmodel _ h2
  rw [realize_constEq] at he
  simp only [relInst, Sentenceω.realize_def] at hr ⊢
  -- `BoundedFormulaω.realize_rel` no longer fires: the goal spells the symbol as `Sum.inl Rr`,
  -- typed `L.Relations l ⊕ (constantsOn ℕ).Relations l`, so it is not type-correct at `implicit`
  -- transparency. Supplying the symbol explicitly makes the congruence term-mode.
  refine (Iff.of_eq (congrArg
    (@Structure.RelMap (L[[ℕ]]) M inst l (Sum.inl Rr)) ?_)).mpr hr
  funext j
  dsimp only
  by_cases hji : j = i
  · subst hji
    simp only [Function.update_self]
    exact he.symm
  · rw [Function.update_of_ne hji]

/-! ## Ambient universal instantiation -/

/-- Realizing the constant instance `φ(c)` in an ambient structure is realizing `φ` at the
constant's ambient interpretation. -/
theorem realize_instConst_ambient_iff (c : ℕ) (φ : L[[ℕ]].BoundedFormulaω Empty 1)
    (M : Type) [S : L[[ℕ]].Structure M] :
    @Sentenceω.Realize L[[ℕ]] (instConst c φ) M S ↔
      @BoundedFormulaω.Realize L[[ℕ]] M S Empty 1 φ Empty.elim
        (fun _ => ambientConstMap (L := L) M c) := by
  show @BoundedFormulaω.Realize L[[ℕ]] M S Empty 0 (instConst c φ) Empty.elim Fin.elim0 ↔ _
  rw [ambient_realize_iff_wc (S := S) (instConst c φ) Empty.elim Fin.elim0, realize_instConst,
    ambient_realize_iff_wc (S := S) φ Empty.elim (fun _ => ambientConstMap (L := L) M c)]

theorem all_entails_instConst (c : ℕ) (φ : L[[ℕ]].BoundedFormulaω Empty 1) :
    Sentenceω.Entails φ.all (instConst c φ) := by
  intro M S _ hmodel
  have hall : @BoundedFormulaω.Realize L[[ℕ]] M S Empty 0 φ.all Empty.elim Fin.elim0 :=
    hmodel _ (Set.mem_singleton _)
  rw [BoundedFormulaω.realize_all] at hall
  show @Sentenceω.Realize L[[ℕ]] (instConst c φ) M S
  rw [realize_instConst_ambient_iff]
  have hx := hall (ambientConstMap (L := L) M c)
  have hsnoc : (Fin.snoc Fin.elim0 (ambientConstMap (L := L) M c) : Fin 1 → M)
      = (fun _ => ambientConstMap (L := L) M c) := funext fun i => by simp only [Fin.snoc,
          Nat.reduceAdd, Fin.eq_zero i, Fin.isValue, Fin.val_eq_zero, lt_self_iff_false,
          ↓reduceDIte, Fin.reduceLast, cast_eq]
  rwa [hsnoc] at hx

/-! ## `InsepAt`-level closures under the decomposition rules -/

/-- **C4 (disjunction)**: a disjunction in `Γ` splits off a component preserving inseparability. -/
theorem insepAt_iSup_component {F : Set (Σ n, L.Functions n)} {R : Set (Σ n, L.Relations n)}
    {A : Finset ℕ} {Γ Δ : Set L[[ℕ]].Sentenceω}
    (φs : ℕ → L[[ℕ]].Sentenceω) (hmem : BoundedFormulaω.iSup φs ∈ Γ)
    (h : InsepAt F R A Γ Δ) : ∃ k, InsepAt F R A (insert (φs k) Γ) Δ := by
  by_contra hcon
  push Not at hcon
  simp only [InsepAt, not_not] at hcon
  choose σ hbf hbr hsupp hΓσ hΔσ using hcon
  refine h ⟨BoundedFormulaω.iSup σ, baseFunctionsIn_iSup_subset σ hbf,
    baseRelationsIn_iSup_subset σ hbr, sentenceJConsts_iSup_subset σ hsupp, ?_, ?_⟩
  · intro M _ _ hmodel
    have hsup := hmodel _ hmem
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_iSup] at hsup ⊢
    obtain ⟨k, hk⟩ := hsup
    exact ⟨k, hΓσ k M (by
      intro ρ hρ
      rcases Set.mem_insert_iff.mp hρ with rfl | hρ
      · exact hk
      · exact hmodel ρ hρ)⟩
  · intro M _ _ hmodel
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, BoundedFormulaω.realize_iSup,
      not_exists]
    intro k
    have hk := hΔσ k M hmodel
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not] at hk
    exact hk

/-- **C3' (negated conjunction)**: a negated conjunction in `Γ` splits off a negated component. -/
theorem insepAt_neg_iInf_component {F : Set (Σ n, L.Functions n)} {R : Set (Σ n, L.Relations n)}
    {A : Finset ℕ} {Γ Δ : Set L[[ℕ]].Sentenceω}
    (φs : ℕ → L[[ℕ]].Sentenceω) (hmem : (BoundedFormulaω.iInf φs).not ∈ Γ)
    (h : InsepAt F R A Γ Δ) : ∃ k, InsepAt F R A (insert (φs k).not Γ) Δ := by
  by_contra hcon
  push Not at hcon
  simp only [InsepAt, not_not] at hcon
  choose σ hbf hbr hsupp hΓσ hΔσ using hcon
  refine h ⟨BoundedFormulaω.iSup σ, baseFunctionsIn_iSup_subset σ hbf,
    baseRelationsIn_iSup_subset σ hbr, sentenceJConsts_iSup_subset σ hsupp, ?_, ?_⟩
  · intro M _ _ hmodel
    have hnotinf := hmodel _ hmem
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, BoundedFormulaω.realize_iInf,
      not_forall] at hnotinf
    obtain ⟨k, hk⟩ := hnotinf
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_iSup]
    exact ⟨k, hΓσ k M (by
      intro ρ hρ
      rcases Set.mem_insert_iff.mp hρ with rfl | hρ
      · simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not]; exact hk
      · exact hmodel ρ hρ)⟩
  · intro M _ _ hmodel
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, BoundedFormulaω.realize_iSup,
      not_exists]
    intro k
    have hk := hΔσ k M hmodel
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not] at hk
    exact hk

/-- **C1 (implication)**: an implication in `Γ` yields one of the two possible refinements. -/
theorem insepAt_imp_dichotomy {F : Set (Σ n, L.Functions n)} {R : Set (Σ n, L.Relations n)}
    {A : Finset ℕ} {Γ Δ : Set L[[ℕ]].Sentenceω} {φ ψ : L[[ℕ]].Sentenceω}
    (hmem : φ.imp ψ ∈ Γ) (h : InsepAt F R A Γ Δ) :
    InsepAt F R A (insert φ.not Γ) Δ ∨ InsepAt F R A (insert ψ Γ) Δ := by
  by_contra hcon
  rw [not_or] at hcon
  obtain ⟨h1, h2⟩ := hcon
  simp only [InsepAt, not_not] at h1 h2
  obtain ⟨σ₁, hbf₁, hbr₁, hsupp₁, hΓσ₁, hΔσ₁⟩ := h1
  obtain ⟨σ₂, hbf₂, hbr₂, hsupp₂, hΓσ₂, hΔσ₂⟩ := h2
  apply h
  refine ⟨(σ₁.not).imp σ₂, ?_, ?_, ?_, ?_, ?_⟩
  · exact baseFunctionsIn_imp_subset (by rw [baseFunctionsIn_not]; exact hbf₁) hbf₂
  · exact baseRelationsIn_imp_subset (by rw [baseRelationsIn_not]; exact hbr₁) hbr₂
  · exact sentenceJConsts_imp_subset (by rw [sentenceJConsts_not]; exact hsupp₁) hsupp₂
  · intro M _ _ hmodel
    have himp := hmodel _ hmem
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_imp] at himp
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_imp, BoundedFormulaω.realize_not]
    intro hnσ₁
    by_cases hφ : BoundedFormulaω.Realize φ (Empty.elim : Empty → M) Fin.elim0
    · exact hΓσ₂ M (by
        intro ρ hρ
        rcases Set.mem_insert_iff.mp hρ with rfl | hρ
        · exact himp hφ
        · exact hmodel ρ hρ)
    · exact absurd (hΓσ₁ M (by
        intro ρ hρ
        rcases Set.mem_insert_iff.mp hρ with rfl | hρ
        · simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not]; exact hφ
        · exact hmodel ρ hρ)) hnσ₁
  · intro M _ _ hmodel
    have h1' := hΔσ₁ M hmodel
    have h2' := hΔσ₂ M hmodel
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, BoundedFormulaω.realize_imp]
      at h1' h2' ⊢
    intro hf
    exact h2' (hf h1')

/-- **C0 (falsum)**: `⊥ ∈ Γ` is incompatible with inseparability (`⊥` separates from anything). -/
theorem insepAt_falsum_absurd {F : Set (Σ n, L.Functions n)} {R : Set (Σ n, L.Relations n)}
    {A : Finset ℕ} {Γ Δ : Set L[[ℕ]].Sentenceω}
    (hmem : (BoundedFormulaω.falsum : L[[ℕ]].Sentenceω) ∈ Γ) (h : InsepAt F R A Γ Δ) : False := by
  apply h
  refine ⟨BoundedFormulaω.falsum, ?_, ?_, ?_, ?_, ?_⟩
  · rw [baseFunctionsIn_falsum]; exact Set.empty_subset _
  · rw [baseRelationsIn_falsum]; exact Set.empty_subset _
  · rw [sentenceJConsts_falsum]; exact Set.empty_subset _
  · exact Theoryω.entails_of_mem hmem
  · intro M _ _ _
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, BoundedFormulaω.realize_falsum,
      not_false_eq_true]

/-- A sentence and its negation both in `Γ` is incompatible with inseparability. -/
theorem insepAt_contradiction_absurd {F : Set (Σ n, L.Functions n)} {R : Set (Σ n, L.Relations n)}
    {A : Finset ℕ} {Γ Δ : Set L[[ℕ]].Sentenceω} {φ : L[[ℕ]].Sentenceω}
    (h1 : φ ∈ Γ) (h2 : φ.not ∈ Γ) (h : InsepAt F R A Γ Δ) : False := by
  apply h
  refine ⟨BoundedFormulaω.falsum, ?_, ?_, ?_, ?_, ?_⟩
  · rw [baseFunctionsIn_falsum]; exact Set.empty_subset _
  · rw [baseRelationsIn_falsum]; exact Set.empty_subset _
  · rw [sentenceJConsts_falsum]; exact Set.empty_subset _
  · intro M _ _ hmodel
    have hφ := hmodel _ h1
    have hnφ := hmodel _ h2
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not] at hnφ
    exact absurd hφ hnφ
  · intro M _ _ _
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, BoundedFormulaω.realize_falsum,
      not_false_eq_true]

/-! ## The constant-instance negation identity

The fresh-witness rule produces `instConst c φ.not`; the family field wants `(instConst c φ).not`.
These are literally the same formula (`openBounds` and `subst` distribute over `· .imp ⊥`). -/

theorem instConst_not (c : ℕ) (φ : L[[ℕ]].BoundedFormulaω Empty 1) :
    instConst c φ.not = (instConst c φ).not := rfl

/-! ## The finite inseparable-pair consistency family -/

/-- **A family member**: a finite subset of the generated universe `GenU r₁ r₂` inseparable from
`Δ` at some finite allowed support. This is the underlying condition set of the interpolation
consistency property. -/
def InsepFamilyMem (F : Set (Σ n, L.Functions n)) (R : Set (Σ n, L.Relations n))
    (Δ : Set L[[ℕ]].Sentenceω) (r₁ r₂ : L[[ℕ]].Sentenceω) (Γ : Set L[[ℕ]].Sentenceω) : Prop :=
  Γ.Finite ∧ Γ ⊆ GenU r₁ r₂ ∧ ∃ A : Finset ℕ, InsepAt F R A Γ Δ

variable {F : Set (Σ n, L.Functions n)} {R : Set (Σ n, L.Relations n)}
  {Δ Γ : Set L[[ℕ]].Sentenceω} {r₁ r₂ : L[[ℕ]].Sentenceω}

theorem InsepFamilyMem.finite (h : InsepFamilyMem F R Δ r₁ r₂ Γ) : Γ.Finite := h.1

theorem InsepFamilyMem.subset_genU (h : InsepFamilyMem F R Δ r₁ r₂ Γ) : Γ ⊆ GenU r₁ r₂ := h.2.1

/-- The total constant support of a family member is finite (each member has finite support by
`genU_finite_support`, and a family member is a finite union of members). -/
theorem InsepFamilyMem.support_finite
    (hr₁ : (sentenceJConsts (L' := L) (J := ℕ) r₁).Finite)
    (hr₂ : (sentenceJConsts (L' := L) (J := ℕ) r₂).Finite)
    (h : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    (⋃ γ ∈ Γ, sentenceJConsts (L' := L) (J := ℕ) γ).Finite :=
  h.finite.biUnion fun γ hγ => genU_finite_support hr₁ hr₂ γ (h.subset_genU hγ)

/-! ## The family closure lemmas (one per `ConsistencyPropertyEqOn` field) -/

/-- **C0 field**: `⊥ ∉ Γ` for a family member. -/
theorem insepFamily_no_falsum (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    (BoundedFormulaω.falsum : L[[ℕ]].Sentenceω) ∉ Γ := by
  intro hmem
  obtain ⟨_, _, A, hA⟩ := hfam
  exact insepAt_falsum_absurd hmem hA

/-- **Contradiction field**: no sentence and its negation both lie in a family member. -/
theorem insepFamily_no_contradiction (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    ∀ φ : L[[ℕ]].Sentenceω, ¬(φ ∈ Γ ∧ φ.not ∈ Γ) := by
  rintro φ ⟨h1, h2⟩
  obtain ⟨_, _, A, hA⟩ := hfam
  exact insepAt_contradiction_absurd h1 h2 hA

/-- **C1 field**: an implication yields one of the two refined family members. -/
theorem insepFamily_imp {φ ψ : L[[ℕ]].Sentenceω} (hmem : φ.imp ψ ∈ Γ)
    (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    InsepFamilyMem F R Δ r₁ r₂ (insert φ.not Γ) ∨ InsepFamilyMem F R Δ r₁ r₂ (insert ψ Γ) := by
  obtain ⟨hfin, hsub, A, hA⟩ := hfam
  rcases insepAt_imp_dichotomy hmem hA with hstep | hstep
  · exact Or.inl ⟨hfin.insert _, Set.insert_subset_iff.mpr ⟨imp_negleft_mem (hsub hmem), hsub⟩,
      A, hstep⟩
  · exact Or.inr ⟨hfin.insert _, Set.insert_subset_iff.mpr ⟨imp_right_mem (hsub hmem), hsub⟩,
      A, hstep⟩

/-- **C2 field (negated implication)**: `¬(φ → ψ)` yields both refined family members. -/
theorem insepFamily_neg_imp {φ ψ : L[[ℕ]].Sentenceω} (hmem : (φ.imp ψ).not ∈ Γ)
    (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    InsepFamilyMem F R Δ r₁ r₂ (insert φ Γ) ∧ InsepFamilyMem F R Δ r₁ r₂ (insert ψ.not Γ) := by
  obtain ⟨hfin, hsub, A, hA⟩ := hfam
  refine ⟨⟨hfin.insert _, ?_, A, ?_⟩, ⟨hfin.insert _, ?_, A, ?_⟩⟩
  · exact Set.insert_subset_iff.mpr ⟨negimp_left_mem (hsub hmem), hsub⟩
  · exact insepAt_insert_of_entails (entails_of_mem_of_entails hmem (negimp_entails_left φ ψ)) hA
  · exact Set.insert_subset_iff.mpr ⟨negimp_right_mem (hsub hmem), hsub⟩
  · exact insepAt_insert_of_entails (entails_of_mem_of_entails hmem (negimp_entails_right φ ψ)) hA

/-- **Double-negation field**: `¬¬φ` refines to `φ`. -/
theorem insepFamily_not_not {φ : L[[ℕ]].Sentenceω} (hmem : φ.not.not ∈ Γ)
    (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    InsepFamilyMem F R Δ r₁ r₂ (insert φ Γ) := by
  obtain ⟨hfin, hsub, A, hA⟩ := hfam
  refine ⟨hfin.insert _, ?_, A, ?_⟩
  · exact Set.insert_subset_iff.mpr
      ⟨negimp_left_mem (φ := φ) (ψ := (⊥ : L[[ℕ]].Sentenceω)) (hsub hmem), hsub⟩
  · exact insepAt_insert_of_entails (entails_of_mem_of_entails hmem (not_not_entails φ)) hA

/-- **C3 field (conjunction)**: each component of a conjunction refines the member. -/
theorem insepFamily_iInf {φs : ℕ → L[[ℕ]].Sentenceω} (hmem : BoundedFormulaω.iInf φs ∈ Γ)
    (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    ∀ k, InsepFamilyMem F R Δ r₁ r₂ (insert (φs k) Γ) := by
  obtain ⟨hfin, hsub, A, hA⟩ := hfam
  intro k
  refine ⟨hfin.insert _, ?_, A, ?_⟩
  · exact Set.insert_subset_iff.mpr ⟨iInf_comp_mem k (hsub hmem), hsub⟩
  · exact insepAt_insert_of_entails (entails_of_mem_of_entails hmem
      (iInf_entails_component φs k)) hA

/-- **C3' field (negated conjunction)**: some negated component refines the member. -/
theorem insepFamily_neg_iInf {φs : ℕ → L[[ℕ]].Sentenceω} (hmem : (BoundedFormulaω.iInf φs).not ∈ Γ)
    (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    ∃ k, InsepFamilyMem F R Δ r₁ r₂ (insert (φs k).not Γ) := by
  obtain ⟨hfin, hsub, A, hA⟩ := hfam
  obtain ⟨k, hk⟩ := insepAt_neg_iInf_component φs hmem hA
  exact ⟨k, hfin.insert _, Set.insert_subset_iff.mpr ⟨negiInf_comp_mem k (hsub hmem), hsub⟩, A, hk⟩

/-- **C4 field (disjunction)**: some component refines the member. -/
theorem insepFamily_iSup {φs : ℕ → L[[ℕ]].Sentenceω} (hmem : BoundedFormulaω.iSup φs ∈ Γ)
    (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    ∃ k, InsepFamilyMem F R Δ r₁ r₂ (insert (φs k) Γ) := by
  obtain ⟨hfin, hsub, A, hA⟩ := hfam
  obtain ⟨k, hk⟩ := insepAt_iSup_component φs hmem hA
  exact ⟨k, hfin.insert _, Set.insert_subset_iff.mpr ⟨iSup_comp_mem k (hsub hmem), hsub⟩, A, hk⟩

/-- **C4' field (negated disjunction)**: each negated component refines the member. -/
theorem insepFamily_neg_iSup {φs : ℕ → L[[ℕ]].Sentenceω} (hmem : (BoundedFormulaω.iSup φs).not ∈ Γ)
    (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    ∀ k, InsepFamilyMem F R Δ r₁ r₂ (insert (φs k).not Γ) := by
  obtain ⟨hfin, hsub, A, hA⟩ := hfam
  intro k
  refine ⟨hfin.insert _, ?_, A, ?_⟩
  · exact Set.insert_subset_iff.mpr ⟨negiSup_comp_mem k (hsub hmem), hsub⟩
  · exact insepAt_insert_of_entails
      (entails_of_mem_of_entails hmem (neg_iSup_entails_neg_component φs k)) hA

/-- **Equality reflexivity field**: `c = c` can always be added. -/
theorem insepFamily_eq_refl (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    ∀ c, InsepFamilyMem F R Δ r₁ r₂ (insert (constEq c c) Γ) := by
  obtain ⟨hfin, hsub, A, hA⟩ := hfam
  intro c
  refine ⟨hfin.insert _, ?_, A, ?_⟩
  · exact Set.insert_subset_iff.mpr ⟨eqRefl_mem c, hsub⟩
  · exact insepAt_insert_of_entails (entails_constEq_refl c) hA

/-- **Equality symmetry field**: `a = b ∈ Γ` lets `b = a` be added. -/
theorem insepFamily_eq_symm {a b : ℕ} (hmem : constEq a b ∈ Γ)
    (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    InsepFamilyMem F R Δ r₁ r₂ (insert (constEq b a) Γ) := by
  obtain ⟨hfin, hsub, A, hA⟩ := hfam
  refine ⟨hfin.insert _, ?_, A, ?_⟩
  · exact Set.insert_subset_iff.mpr ⟨constEq_mem b a, hsub⟩
  · exact insepAt_insert_of_entails (entails_constEq_symm hmem) hA

/-- **Equality transitivity field**: `a = b, b = d ∈ Γ` let `a = d` be added. -/
theorem insepFamily_eq_trans {a b d : ℕ} (h1 : constEq a b ∈ Γ) (h2 : constEq b d ∈ Γ)
    (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    InsepFamilyMem F R Δ r₁ r₂ (insert (constEq a d) Γ) := by
  obtain ⟨hfin, hsub, A, hA⟩ := hfam
  refine ⟨hfin.insert _, ?_, A, ?_⟩
  · exact Set.insert_subset_iff.mpr ⟨constEq_mem a d, hsub⟩
  · exact insepAt_insert_of_entails (entails_constEq_trans h1 h2) hA

/-- **Relation-congruence field**: replacing one argument of an atomic relation instance by an
equal constant can be added. -/
theorem insepFamily_rel_congr {l : ℕ} (Rr : L.Relations l) (g : Fin l → ℕ) (i : Fin l) (b : ℕ)
    (h1 : relInst Rr g ∈ Γ) (h2 : constEq (g i) b ∈ Γ)
    (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    InsepFamilyMem F R Δ r₁ r₂ (insert (relInst Rr (Function.update g i b)) Γ) := by
  obtain ⟨hfin, hsub, A, hA⟩ := hfam
  refine ⟨hfin.insert _, ?_, A, ?_⟩
  · exact Set.insert_subset_iff.mpr ⟨relInst_mem Rr (Function.update g i b), hsub⟩
  · exact insepAt_insert_of_entails (entails_rel_congr Rr g i b h1 h2) hA

/-- **Universal instantiation field**: `∀x φ ∈ Γ` lets every constant instance `φ(c)` be added. -/
theorem insepFamily_all_inst {φ : L[[ℕ]].BoundedFormulaω Empty 1} (hmem : φ.all ∈ Γ)
    (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) :
    ∀ c, InsepFamilyMem F R Δ r₁ r₂ (insert (instConst c φ) Γ) := by
  obtain ⟨hfin, hsub, A, hA⟩ := hfam
  intro c
  refine ⟨hfin.insert _, ?_, A, ?_⟩
  · exact Set.insert_subset_iff.mpr ⟨all_inst_mem c (hsub hmem), hsub⟩
  · exact insepAt_insert_of_entails
      (entails_of_mem_of_entails hmem (all_entails_instConst c φ)) hA

/-- **The fresh-witness field (negated universal)**: `¬∀x φ ∈ Γ` produces a *fresh* constant `c`
and the refined family member `insert ¬φ(c) Γ`. Freshness of `c` (for `Γ`, `Δ`, and `φ`) is what
makes the abstracted separator strip cleanly; it exists because the total constant support in
play is finite. -/
theorem insepFamily_neg_all_witness {φ : L[[ℕ]].BoundedFormulaω Empty 1}
    (hr₁ : (sentenceJConsts (L' := L) (J := ℕ) r₁).Finite)
    (hr₂ : (sentenceJConsts (L' := L) (J := ℕ) r₂).Finite)
    (hΔfin : (⋃ δ ∈ Δ, sentenceJConsts (L' := L) (J := ℕ) δ).Finite)
    (hfam : InsepFamilyMem F R Δ r₁ r₂ Γ) (hmem : φ.all.not ∈ Γ) :
    ∃ c, InsepFamilyMem F R Δ r₁ r₂ (insert ((instConst c φ).not) Γ) := by
  obtain ⟨hΓfin, hΓsub, A, hA⟩ := hfam
  have hSΓfin : (⋃ γ ∈ Γ, sentenceJConsts (L' := L) (J := ℕ) γ).Finite :=
    hΓfin.biUnion fun γ hγ => genU_finite_support hr₁ hr₂ γ (hΓsub hγ)
  have hnotallmem : φ.all.not ∈ GenU r₁ r₂ := hΓsub hmem
  have hSφfin : (sentenceJConsts (L' := L) (J := ℕ) φ).Finite := by
    have hx := genU_finite_support hr₁ hr₂ _ hnotallmem
    rwa [sentenceJConsts_not, sentenceJConsts_all] at hx
  -- a fresh constant, avoiding the (finite) constant support of Γ, Δ, φ, and A
  obtain ⟨c, hc⟩ :=
    (((hSΓfin.union hΔfin).union hSφfin).union A.finite_toSet).exists_notMem
  simp only [Set.mem_union, not_or] at hc
  obtain ⟨⟨⟨hcΓ', hcΔ'⟩, hcφ⟩, _hcA⟩ := hc
  have hcΓ : ∀ γ ∈ Γ, c ∉ sentenceJConsts (L' := L) (J := ℕ) γ :=
    fun γ hγ hmem' => hcΓ' (Set.mem_biUnion hγ hmem')
  have hcΔ : ∀ δ ∈ Δ, c ∉ sentenceJConsts (L' := L) (J := ℕ) δ :=
    fun δ hδ hmem' => hcΔ' (Set.mem_biUnion hδ hmem')
  -- `φ.all.not ∈ Γ`, so inserting it changes nothing
  have hAins : InsepAt F R A (insert (φ.all).not Γ) Δ := by
    rw [Set.insert_eq_self.mpr hmem]; exact hA
  have hins := insepAt_not_instConst_of_insepAt_not_all c φ
    (by rw [sentenceJConsts_not]; exact hcφ) hcΓ hcΔ hAins
  rw [instConst_not] at hins
  exact ⟨c, hΓfin.insert _,
    Set.insert_subset_iff.mpr ⟨negall_inst_mem c hnotallmem, hΓsub⟩, insert c A, hins⟩

end FirstOrder.Language

end

end _Consolidated_009

-- Source: InfinitaryLogic.Methods.Interpolation.PairedInseparability
section _Consolidated_010

/-!
# Paired inseparability: the cross-coordinate gates (issue #8, commit 4c — risky core)

Commits 4a/4b built a *one-sided* consistency family (`InsepFamilyMem`: only the `Γ` coordinate,
with `Δ` fixed externally).  That completes only the `Γ`-side: the Henkin limit `S*` contains `r₁`
but nothing forces `r₂`, so the truth lemma yields `M ⊨ r₁` with no handle on `r₂`.  The Craig
contradiction needs **one model of both sides at once**.

This file restores the audit's **paired** finite conditions `S = Γ ∪ Δ` (`docs/craig-audit.md`
§4, §7): `Γ ⊆ Sent₁`, `Δ ⊆ Sent₂` over the two side vocabularies, inseparable at the shared
vocabulary `(F₀, R₀)`.  The one-sided closures of `InseparablePairFamily.lean` remain the
**left-coordinate engine**; the right coordinate is obtained by the swap below, and the genuinely
new content is the three *cross-coordinate* gates the audit flagged as load-bearing.

## The gates (all proved here)

* `insepAt_swap` — **dualization**: inseparability is symmetric under `(Γ, Δ) ↦ (Δ, Γ)` with
  `σ ↦ σ.not`.  This turns every left-coordinate closure into its right-coordinate twin.
* `insepAt_shared_contradiction` — **cross-coordinate contradiction ⟹ shared separator**: a shared
  sentence `φ` with `Γ ⊨ φ` and `Δ ⊨ φ.not` (support in `A`) *is* a separator, so it cannot occur;
  this is the global `C0` for the union (the case `φ ∈ Γ`, `φ.not ∈ Δ`).  A `φ` occurring on both
  sides is automatically shared: `φ ∈ Sent₁` and `φ.not ∈ Sent₂` force `φ`'s base symbols into
  `F₁ ∩ F₂ = F₀`.
* `insepAt_insert_of_shared_entails` — **shared-hypothesis transfer**: if `σ` is shared and
  `Δ ⊨ σ`, and `φ` is a consequence of `Γ ∪ {σ}`, then `φ` may be added to the `Γ` coordinate.  A
  separator `ρ` of the enlarged pair yields the shared separator `σ.imp ρ`.  This single lemma
  discharges both the plain shared-equality transfer and the **cross-coordinate relation
  congruence** (`σ = constEq (g i) b ∈ Δ`, `φ = relInst R (Function.update g i b)`, a consequence
  of `relInst R g ∈ Γ` together with `σ`).

The full paired family (`Sent₁`/`Sent₂` predicates, `PairedInsepFamilyMem`, the right-coordinate
closures, the `ConsistencyPropertyEqOn` instance over the union, and the `{r₁, r₂}` Henkin
endpoint yielding `M ⊨ r₁ ∧ ¬ M ⊨ r₂`) is assembled on top of these gates in the next tranche.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}}
variable {F : Set (Σ n, L.Functions n)} {R : Set (Σ n, L.Relations n)}
  {A : Finset ℕ} {Γ Δ : Set L[[ℕ]].Sentenceω}

/-- **Swap (dualization).** Inseparability is symmetric under `(Γ, Δ) ↦ (Δ, Γ)` with `σ ↦ σ.not`:
a separator `σ` of `(Δ, Γ)` gives the separator `σ.not` of `(Γ, Δ)` (double negation on the `Δ`
side). Applied to swapped arguments this is an iff; every left-coordinate closure becomes a
right-coordinate one through it. -/
theorem insepAt_swap (h : InsepAt F R A Γ Δ) : InsepAt F R A Δ Γ := by
  rintro ⟨σ, hbf, hbr, hsupp, hΔσ, hΓσnot⟩
  refine h ⟨σ.not, ?_, ?_, ?_, hΓσnot, ?_⟩
  · rw [baseFunctionsIn_not]; exact hbf
  · rw [baseRelationsIn_not]; exact hbr
  · rw [sentenceJConsts_not]; exact hsupp
  · intro M _ _ hmodel
    have hσ := hΔσ M hmodel
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, not_not]
    exact hσ

/-- **Gate (a): cross-coordinate contradiction gives a shared separator.** A shared sentence `φ`
entailed by `Γ` and refuted on `Δ` (base symbols in `(F, R)`, support in `A`) is itself a separator,
so it is incompatible with inseparability. This is the union-level `C0` for the mixed case
`φ ∈ Γ`, `φ.not ∈ Δ`. -/
theorem insepAt_shared_contradiction {φ : L[[ℕ]].Sentenceω}
    (hφF : φ.baseFunctionsIn ⊆ F) (hφR : φ.baseRelationsIn ⊆ R)
    (hφA : sentenceJConsts (L' := L) (J := ℕ) φ ⊆ (↑A : Set ℕ))
    (hΓφ : Theoryω.Entails Γ φ) (hΔφ : Theoryω.Entails Δ φ.not)
    (h : InsepAt F R A Γ Δ) : False :=
  h ⟨φ, hφF, hφR, hφA, hΓφ, hΔφ⟩

/-- **Gates (b) and (c): shared-hypothesis transfer.** If `σ` is shared (base symbols in `(F, R)`,
support in `A`) and entailed by `Δ`, and `φ` is a consequence of `Γ ∪ {σ}`, then `φ` may be added to
the `Γ` coordinate without breaking inseparability. A separator `ρ` of the enlarged pair yields the
shared separator `σ.imp ρ`. Instantiating `φ := σ` gives the plain shared-formula transfer (gate b);
instantiating `σ := constEq (g i) b ∈ Δ`, `φ := relInst R (Function.update g i b)` (a consequence of
`relInst R g ∈ Γ` and `σ`) gives the cross-coordinate relation congruence (gate c). -/
theorem insepAt_insert_of_shared_entails {σ φ : L[[ℕ]].Sentenceω}
    (hσF : σ.baseFunctionsIn ⊆ F) (hσR : σ.baseRelationsIn ⊆ R)
    (hσA : sentenceJConsts (L' := L) (J := ℕ) σ ⊆ (↑A : Set ℕ))
    (hΔσ : Theoryω.Entails Δ σ) (hcons : Theoryω.Entails (insert σ Γ) φ)
    (h : InsepAt F R A Γ Δ) : InsepAt F R A (insert φ Γ) Δ := by
  rintro ⟨ρ, hbf, hbr, hsupp, hΓφρ, hΔρnot⟩
  refine h ⟨σ.imp ρ, baseFunctionsIn_imp_subset hσF hbf, baseRelationsIn_imp_subset hσR hbr,
    sentenceJConsts_imp_subset hσA hsupp, ?_, ?_⟩
  · intro M _ _ hmodel
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_imp]
    intro hσreal
    have hφreal : Sentenceω.Realize φ M := hcons M (by
      intro μ hμ
      rcases Set.mem_insert_iff.mp hμ with rfl | hμ
      · exact hσreal
      · exact hmodel μ hμ)
    exact hΓφρ M (by
      intro μ hμ
      rcases Set.mem_insert_iff.mp hμ with rfl | hμ
      · exact hφreal
      · exact hmodel μ hμ)
  · intro M _ _ hmodel
    have hσ := hΔσ M hmodel
    have hρn := hΔρnot M hmodel
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not, BoundedFormulaω.realize_imp,
      Classical.not_imp] at hσ hρn ⊢
    exact ⟨hσ, hρn⟩

/-! ## The allowed-support budget: variance and fresh growth

The paired family carries the invariant `support Γ ∪ support Δ ⊆ ↑A` — `A` is an allowed-support
*budget*, not an exact support. Shrinking the budget is free; growing it by a **fresh** constant
(supplied by the invariant whenever `c ∉ A`) is the one non-trivial move, and it is exactly
constant abstraction. -/

/-- **Variance (shrink the budget).** A smaller allowed support makes inseparability easier: every
separator allowed at `A` is allowed at `B ⊇ A`. -/
theorem insepAt_mono_support {B : Finset ℕ} (hAB : A ⊆ B)
    (h : InsepAt F R B Γ Δ) : InsepAt F R A Γ Δ := by
  rintro ⟨σ, hbf, hbr, hsupp, hΓσ, hΔσ⟩
  exact h ⟨σ, hbf, hbr, hsupp.trans (Finset.coe_subset.mpr hAB), hΓσ, hΔσ⟩

/-- **Fresh growth.** Enlarging the allowed-support budget by a constant `c` fresh for `Δ` preserves
inseparability: a separator using `c` abstracts to `genEx c σ`, whose support lies back in `A`. Only
the `Δ`-side (∀-generalization) needs the freshness; the `Γ`-side is `∃`-weakening. Under the family
invariant, `c ∉ A` already gives `c ∉ support Δ`. -/
theorem insepAt_grow_fresh (c : ℕ)
    (hcΔ : ∀ δ ∈ Δ, c ∉ sentenceJConsts (L' := L) (J := ℕ) δ)
    (h : InsepAt F R A Γ Δ) : InsepAt F R (insert c A) Γ Δ := by
  rintro ⟨σ, hbf, hbr, hsupp, hΓσ, hΔσ⟩
  refine h ⟨genEx c σ, (baseFunctionsIn_genEx_subset c σ).trans hbf, ?_, ?_, ?_, ?_⟩
  · rw [baseRelationsIn_genEx]; exact hbr
  · intro k hk
    have hk2 : k ≠ c := fun heq => notMem_sentenceJConsts_genEx c σ (heq ▸ hk)
    have hmem := hsupp (sentenceJConsts_genEx_subset c σ hk)
    simp only [Finset.coe_insert, Set.mem_insert_iff] at hmem
    exact hmem.resolve_left hk2
  · exact entails_genEx_of_entails_plain c σ hΓσ
  · exact entails_not_genEx_of_entails_not hcΔ hΔσ

end FirstOrder.Language

end

end _Consolidated_010

-- Source: InfinitaryLogic.Methods.Interpolation.PairedInsepFamily
section _Consolidated_011

/-!
# The paired inseparable-pair consistency family and its model (issue #8, commit 4c part 2)

This file assembles the **paired** finite inseparable-pair family on top of the validated
cross-coordinate gates (`PairedInseparability.lean`) and the one-sided left closures
(`InseparablePairFamily.lean`).  A family member is a `U`-bounded, symmetrically support-budgeted
pair `(Γ, Δ)` with `Γ ⊆ SentBnd F₁ R₁`, `Δ ⊆ SentBnd F₂ R₂`, inseparable at the shared vocabulary
`(F₁ ∩ F₂, R₁ ∩ R₂)`.

* `SentBnd F R` — the side vocabulary predicate (base symbols in `(F, R)`).
* `PairedInsepFamilyMem` — the family membership predicate (the `∃ Γ Δ A` decomposition).
* `pairedInsepConsistencyProperty` — the `ConsistencyPropertyEqOn (GenU rL rR)` bundle.  Each field
  case-splits the trigger between `Γ` and `Δ`: the `Γ` case reuses the one-sided left closure; the
  `Δ` case dualizes it through `insepAt_swap`; the cross cases (`C0`, shared-equality/relation
  transfer) use the `PairedInseparability` gates.
* `exists_paired_model` — from a root inseparable pair `{rL}` / `{rR}`, a single model realizing
both
  roots (over a countable relational vocabulary).
* `exists_paired_model_neg` — the public wrapper: instantiating `rR := r₂.not` yields a model with
  `M ⊨ r₁ ∧ ¬ M ⊨ r₂`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}}

/-! ## The side vocabulary predicate `SentBnd` -/

/-- **Side vocabulary bound.** A sentence whose base function/relation symbols lie in `(F, R)`. -/
def SentBnd (F : Set (Σ n, L.Functions n)) (R : Set (Σ n, L.Relations n)) :
    Set L[[ℕ]].Sentenceω :=
  {σ | σ.baseFunctionsIn ⊆ F ∧ σ.baseRelationsIn ⊆ R}

/-! ## `SentBnd` closure lemmas -/

variable {F : Set (Σ n, L.Functions n)} {R : Set (Σ n, L.Relations n)}

theorem sentBnd_not_iff {σ : L[[ℕ]].Sentenceω} : σ.not ∈ SentBnd F R ↔ σ ∈ SentBnd F R := by
  simp only [SentBnd, Set.mem_ofPred_eq, baseFunctionsIn_not, baseRelationsIn_not]

theorem sentBnd_imp_left {φ ψ : L[[ℕ]].Sentenceω} (h : φ.imp ψ ∈ SentBnd F R) : φ ∈ SentBnd F R :=
  ⟨baseFunctionsIn_imp_left.trans h.1, baseRelationsIn_imp_left.trans h.2⟩

theorem sentBnd_imp_right {φ ψ : L[[ℕ]].Sentenceω} (h : φ.imp ψ ∈ SentBnd F R) : ψ ∈ SentBnd F R :=
  ⟨baseFunctionsIn_imp_right.trans h.1, baseRelationsIn_imp_right.trans h.2⟩

theorem sentBnd_component_iInf {φs : ℕ → L[[ℕ]].Sentenceω} (k : ℕ)
    (h : BoundedFormulaω.iInf φs ∈ SentBnd F R) : φs k ∈ SentBnd F R :=
  ⟨(baseFunctionsIn_component_iInf k).trans h.1, (baseRelationsIn_component_iInf k).trans h.2⟩

theorem sentBnd_component_iSup {φs : ℕ → L[[ℕ]].Sentenceω} (k : ℕ)
    (h : BoundedFormulaω.iSup φs ∈ SentBnd F R) : φs k ∈ SentBnd F R :=
  ⟨(baseFunctionsIn_component_iSup k).trans h.1, (baseRelationsIn_component_iSup k).trans h.2⟩

theorem sentBnd_instConst {φ : L[[ℕ]].BoundedFormulaω Empty 1} (c : ℕ)
    (h : BoundedFormulaω.all φ ∈ SentBnd F R) : instConst c φ ∈ SentBnd F R :=
  ⟨(baseFunctionsIn_instConst_subset c φ).trans h.1,
   (baseRelationsIn_instConst_subset c φ).trans h.2⟩

theorem sentBnd_constEq (a b : ℕ) : constEq (L := L) a b ∈ SentBnd F R :=
  ⟨by rw [baseFunctionsIn_constEq]; exact Set.empty_subset _,
   by rw [baseRelationsIn_constEq]; exact Set.empty_subset _⟩

/-! ### Constant-expansion roots as side-bounded sentences

The two shapes every countable interpolation core needs of its labelled roots.  Each replaces a
four-part tuple of base-occurrence and negation rewrites at the call site. -/

/-- A constant-expansion image is bounded by its own base symbols. -/
theorem mapLanguage_withConstants_mem_sentBnd (r : L.Sentenceω) :
    BoundedFormulaω.mapLanguage (L.lhomWithConstants ℕ) r ∈ SentBnd r.functionsIn r.relationsIn :=
  ⟨(baseFunctionsIn_mapLanguage_withConstants r).le,
    (baseRelationsIn_mapLanguage_withConstants r).le⟩

/-- …and so is its negation, `SentBnd` being negation-invariant. -/
theorem mapLanguage_withConstants_not_mem_sentBnd (r : L.Sentenceω) :
    (BoundedFormulaω.mapLanguage (L.lhomWithConstants ℕ) r).not
      ∈ SentBnd r.functionsIn r.relationsIn :=
  ⟨((baseFunctionsIn_not _).trans (baseFunctionsIn_mapLanguage_withConstants r)).le,
    ((baseRelationsIn_not _).trans (baseRelationsIn_mapLanguage_withConstants r)).le⟩

theorem sentBnd_relInst_congr {l : ℕ} (Rr : L.Relations l) {g : Fin l → ℕ} (g' : Fin l → ℕ)
    (h : relInst Rr g ∈ SentBnd F R) : relInst Rr g' ∈ SentBnd F R :=
  ⟨by rw [baseFunctionsIn_relInst]; exact Set.empty_subset _,
   by rw [baseRelationsIn_relInst Rr g' g]; exact h.2⟩

/-! ## Atomic constant-support facts -/

theorem mem_constTermS_jConsts (c : ℕ) :
    c ∈ Term.jConsts (L' := L) (constTermS (L := L) c) := by
  show (⟨0, Sum.inr c⟩ : Σ n, L[[ℕ]].Functions n) ∈ (constTermS (L := L) c).functionsIn
  simp only [constTermS, Term.functionsIn, Set.iUnion_of_empty, Set.mem_insert_iff,
    Set.mem_empty_iff_false, or_false]

theorem mem_sentenceJConsts_constEq_left (a b : ℕ) :
    a ∈ sentenceJConsts (L' := L) (J := ℕ) (constEq a b) :=
  Set.mem_union_left _ (mem_constTermS_jConsts a)

theorem mem_sentenceJConsts_constEq_right (a b : ℕ) :
    b ∈ sentenceJConsts (L' := L) (J := ℕ) (constEq a b) :=
  Set.mem_union_right _ (mem_constTermS_jConsts b)

theorem sentenceJConsts_constEq_subset (a b : ℕ) :
    sentenceJConsts (L' := L) (J := ℕ) (constEq a b) ⊆ ({a, b} : Set ℕ) := by
  intro k hk
  rcases hk with hk | hk
  · exact Or.inl (constTermS_jConsts a hk)
  · exact Or.inr (constTermS_jConsts b hk)

theorem sentenceJConsts_constEq_comm (a b : ℕ) :
    sentenceJConsts (L' := L) (J := ℕ) (constEq a b) =
      sentenceJConsts (L' := L) (J := ℕ) (constEq b a) := by
  ext k
  simp only [constEq, sentenceJConsts, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq,
    Set.mem_union]
  tauto

theorem sentenceJConsts_relInst_eq {l : ℕ} (Rr : L.Relations l) (g : Fin l → ℕ) :
    sentenceJConsts (L' := L) (J := ℕ) (relInst Rr g) = Set.range g := by
  ext k
  simp only [relInst, sentenceJConsts, BoundedFormulaω.functionsIn, Set.mem_ofPred_eq,
    Set.mem_iUnion, Set.mem_range]
  constructor
  · rintro ⟨i, hi⟩; exact ⟨i, (constTermS_jConsts (g i) hi).symm⟩
  · rintro ⟨i, rfl⟩; exact ⟨i, mem_constTermS_jConsts (g i)⟩

/-! ## The paired family -/

/-- **A paired family member**: a symmetrically support-budgeted, `U`-bounded, side-typed pair
`(Γ, Δ)` inseparable at the shared vocabulary `(F₁ ∩ F₂, R₁ ∩ R₂)`. -/
def PairedInsepFamilyMem (F₁ : Set (Σ n, L.Functions n)) (R₁ : Set (Σ n, L.Relations n))
    (F₂ : Set (Σ n, L.Functions n)) (R₂ : Set (Σ n, L.Relations n))
    (rL rR : L[[ℕ]].Sentenceω) (S : Set L[[ℕ]].Sentenceω) : Prop :=
  ∃ (Γ Δ : Set L[[ℕ]].Sentenceω) (A : Finset ℕ),
    Γ.Finite ∧ Δ.Finite ∧ Γ ⊆ GenU rL rR ∧ Δ ⊆ GenU rL rR ∧
    Γ ⊆ SentBnd F₁ R₁ ∧ Δ ⊆ SentBnd F₂ R₂ ∧
    ((⋃ γ ∈ Γ, sentenceJConsts (L' := L) (J := ℕ) γ) ∪
     (⋃ δ ∈ Δ, sentenceJConsts (L' := L) (J := ℕ) δ) ⊆ (↑A : Set ℕ)) ∧
    S = Γ ∪ Δ ∧ InsepAt (F₁ ∩ F₂) (R₁ ∩ R₂) A Γ Δ

variable {F₁ : Set (Σ n, L.Functions n)} {R₁ : Set (Σ n, L.Relations n)}
  {F₂ : Set (Σ n, L.Functions n)} {R₂ : Set (Σ n, L.Relations n)}
  {rL rR : L[[ℕ]].Sentenceω}

/-! ### Support and freshness bookkeeping -/

theorem support_mem_left {Γ Δ : Set L[[ℕ]].Sentenceω} {A : Finset ℕ} {φ : L[[ℕ]].Sentenceω}
    (hmem : φ ∈ Γ)
    (hsupp : ((⋃ γ ∈ Γ, sentenceJConsts (L' := L) (J := ℕ) γ) ∪
      (⋃ δ ∈ Δ, sentenceJConsts (L' := L) (J := ℕ) δ)) ⊆ (↑A : Set ℕ)) :
    sentenceJConsts (L' := L) (J := ℕ) φ ⊆ (↑A : Set ℕ) :=
  (Set.subset_biUnion_of_mem hmem).trans (Set.subset_union_left.trans hsupp)

theorem support_mem_right {Γ Δ : Set L[[ℕ]].Sentenceω} {A : Finset ℕ} {φ : L[[ℕ]].Sentenceω}
    (hmem : φ ∈ Δ)
    (hsupp : ((⋃ γ ∈ Γ, sentenceJConsts (L' := L) (J := ℕ) γ) ∪
      (⋃ δ ∈ Δ, sentenceJConsts (L' := L) (J := ℕ) δ)) ⊆ (↑A : Set ℕ)) :
    sentenceJConsts (L' := L) (J := ℕ) φ ⊆ (↑A : Set ℕ) :=
  (Set.subset_biUnion_of_mem hmem).trans (Set.subset_union_right.trans hsupp)

theorem support_mem {Γ Δ : Set L[[ℕ]].Sentenceω} {A : Finset ℕ} {φ : L[[ℕ]].Sentenceω}
    (hmem : φ ∈ Γ ∪ Δ)
    (hsupp : ((⋃ γ ∈ Γ, sentenceJConsts (L' := L) (J := ℕ) γ) ∪
      (⋃ δ ∈ Δ, sentenceJConsts (L' := L) (J := ℕ) δ)) ⊆ (↑A : Set ℕ)) :
    sentenceJConsts (L' := L) (J := ℕ) φ ⊆ (↑A : Set ℕ) := by
  rcases hmem with h | h
  · exact support_mem_left h hsupp
  · exact support_mem_right h hsupp

theorem support_insert_left {Γ Δ : Set L[[ℕ]].Sentenceω} {φ : L[[ℕ]].Sentenceω} {A : Finset ℕ}
    (hφ : sentenceJConsts (L' := L) (J := ℕ) φ ⊆ (↑A : Set ℕ))
    (h : ((⋃ γ ∈ Γ, sentenceJConsts (L' := L) (J := ℕ) γ) ∪
      (⋃ δ ∈ Δ, sentenceJConsts (L' := L) (J := ℕ) δ)) ⊆ (↑A : Set ℕ)) :
    ((⋃ γ ∈ insert φ Γ, sentenceJConsts (L' := L) (J := ℕ) γ) ∪
      (⋃ δ ∈ Δ, sentenceJConsts (L' := L) (J := ℕ) δ)) ⊆ (↑A : Set ℕ) := by
  rw [Set.biUnion_insert, Set.union_assoc]
  exact Set.union_subset hφ h

theorem support_insert_right {Γ Δ : Set L[[ℕ]].Sentenceω} {φ : L[[ℕ]].Sentenceω} {A : Finset ℕ}
    (hφ : sentenceJConsts (L' := L) (J := ℕ) φ ⊆ (↑A : Set ℕ))
    (h : ((⋃ γ ∈ Γ, sentenceJConsts (L' := L) (J := ℕ) γ) ∪
      (⋃ δ ∈ Δ, sentenceJConsts (L' := L) (J := ℕ) δ)) ⊆ (↑A : Set ℕ)) :
    ((⋃ γ ∈ Γ, sentenceJConsts (L' := L) (J := ℕ) γ) ∪
      (⋃ δ ∈ insert φ Δ, sentenceJConsts (L' := L) (J := ℕ) δ)) ⊆ (↑A : Set ℕ) := by
  rw [Set.biUnion_insert]
  exact Set.union_subset ((Set.subset_union_left).trans h)
    (Set.union_subset hφ ((Set.subset_union_right).trans h))

theorem fresh_left {Γ Δ : Set L[[ℕ]].Sentenceω} {A : Finset ℕ} (c : ℕ) (hc : c ∉ (↑A : Set ℕ))
    (hsupp : ((⋃ γ ∈ Γ, sentenceJConsts (L' := L) (J := ℕ) γ) ∪
      (⋃ δ ∈ Δ, sentenceJConsts (L' := L) (J := ℕ) δ)) ⊆ (↑A : Set ℕ)) :
    ∀ γ ∈ Γ, c ∉ sentenceJConsts (L' := L) (J := ℕ) γ :=
  fun _ hγ hmem => hc (hsupp (Set.mem_union_left _ (Set.mem_biUnion hγ hmem)))

theorem fresh_right {Γ Δ : Set L[[ℕ]].Sentenceω} {A : Finset ℕ} (c : ℕ) (hc : c ∉ (↑A : Set ℕ))
    (hsupp : ((⋃ γ ∈ Γ, sentenceJConsts (L' := L) (J := ℕ) γ) ∪
      (⋃ δ ∈ Δ, sentenceJConsts (L' := L) (J := ℕ) δ)) ⊆ (↑A : Set ℕ)) :
    ∀ δ ∈ Δ, c ∉ sentenceJConsts (L' := L) (J := ℕ) δ :=
  fun _ hδ hmem => hc (hsupp (Set.mem_union_right _ (Set.mem_biUnion hδ hmem)))

/-- Grow the `Δ`-coordinate by an entailed sentence (the right-coordinate twin of
`insepAt_insert_of_entails`, obtained through `insepAt_swap`). -/
theorem insepAt_insert_right_of_entails {F' : Set (Σ n, L.Functions n)}
    {R' : Set (Σ n, L.Relations n)} {A : Finset ℕ} {Γ Δ : Set L[[ℕ]].Sentenceω}
    {φ : L[[ℕ]].Sentenceω} (hcons : Theoryω.Entails Δ φ) (h : InsepAt F' R' A Γ Δ) :
    InsepAt F' R' A Γ (insert φ Δ) :=
  insepAt_swap (insepAt_insert_of_entails hcons (insepAt_swap h))

/-! ### The two coordinate-growth constructors -/

/-- Add `φ` to the `Γ`-coordinate of a paired family member. -/
theorem pairedInsep_insert_left {S Γ Δ : Set L[[ℕ]].Sentenceω} {A : Finset ℕ}
    {φ : L[[ℕ]].Sentenceω} (hSeq : S = Γ ∪ Δ)
    (hΓfin : Γ.Finite) (hΔfin : Δ.Finite)
    (hΓU : Γ ⊆ GenU rL rR) (hΔU : Δ ⊆ GenU rL rR)
    (hΓS : Γ ⊆ SentBnd F₁ R₁) (hΔS : Δ ⊆ SentBnd F₂ R₂)
    (hφU : φ ∈ GenU rL rR) (hφS : φ ∈ SentBnd F₁ R₁)
    (hsupp : ((⋃ γ ∈ insert φ Γ, sentenceJConsts (L' := L) (J := ℕ) γ) ∪
      (⋃ δ ∈ Δ, sentenceJConsts (L' := L) (J := ℕ) δ)) ⊆ (↑A : Set ℕ))
    (hA : InsepAt (F₁ ∩ F₂) (R₁ ∩ R₂) A (insert φ Γ) Δ) :
    PairedInsepFamilyMem F₁ R₁ F₂ R₂ rL rR (S ∪ {φ}) := by
  rw [hSeq, Set.union_singleton, ← Set.insert_union]
  exact ⟨insert φ Γ, Δ, A, hΓfin.insert φ, hΔfin,
    Set.insert_subset_iff.mpr ⟨hφU, hΓU⟩, hΔU,
    Set.insert_subset_iff.mpr ⟨hφS, hΓS⟩, hΔS, hsupp, rfl, hA⟩

/-- Add `φ` to the `Δ`-coordinate of a paired family member. -/
theorem pairedInsep_insert_right {S Γ Δ : Set L[[ℕ]].Sentenceω} {A : Finset ℕ}
    {φ : L[[ℕ]].Sentenceω} (hSeq : S = Γ ∪ Δ)
    (hΓfin : Γ.Finite) (hΔfin : Δ.Finite)
    (hΓU : Γ ⊆ GenU rL rR) (hΔU : Δ ⊆ GenU rL rR)
    (hΓS : Γ ⊆ SentBnd F₁ R₁) (hΔS : Δ ⊆ SentBnd F₂ R₂)
    (hφU : φ ∈ GenU rL rR) (hφS : φ ∈ SentBnd F₂ R₂)
    (hsupp : ((⋃ γ ∈ Γ, sentenceJConsts (L' := L) (J := ℕ) γ) ∪
      (⋃ δ ∈ insert φ Δ, sentenceJConsts (L' := L) (J := ℕ) δ)) ⊆ (↑A : Set ℕ))
    (hA : InsepAt (F₁ ∩ F₂) (R₁ ∩ R₂) A Γ (insert φ Δ)) :
    PairedInsepFamilyMem F₁ R₁ F₂ R₂ rL rR (S ∪ {φ}) := by
  rw [hSeq, Set.union_singleton, ← Set.union_insert]
  exact ⟨Γ, insert φ Δ, A, hΓfin, hΔfin.insert φ, hΓU,
    Set.insert_subset_iff.mpr ⟨hφU, hΔU⟩, hΓS,
    Set.insert_subset_iff.mpr ⟨hφS, hΔS⟩, hsupp, rfl, hA⟩

/-! ## The paired inseparable-pair consistency property -/

/-- **The paired inseparable-pair consistency property.** The finite paired family over the
generated universe `GenU rL rR`, with each `ConsistencyPropertyEqOn` closure field discharged by a
`Γ`/`Δ` case split: the `Γ` case reuses the one-sided left closure, the `Δ` case dualizes it through
`insepAt_swap`, and the cross cases use the `PairedInseparability` gates. The root finiteness
hypotheses enter only in `neg_all_witness` (to choose a fresh witness). -/
def pairedInsepConsistencyProperty (F₁ : Set (Σ n, L.Functions n)) (R₁ : Set (Σ n, L.Relations n))
    (F₂ : Set (Σ n, L.Functions n)) (R₂ : Set (Σ n, L.Relations n))
    (rL rR : L[[ℕ]].Sentenceω)
    (hrL : (sentenceJConsts (L' := L) (J := ℕ) rL).Finite)
    (hrR : (sentenceJConsts (L' := L) (J := ℕ) rR).Finite) :
    ConsistencyPropertyEqOn (GenU rL rR) where
  sets := {S | PairedInsepFamilyMem F₁ R₁ F₂ R₂ rL rR S}
  subset_U := fun S hS => by
    obtain ⟨Γ, Δ, A, _, _, hΓU, hΔU, _, _, _, hSeq, _⟩ := hS
    rw [hSeq]; exact Set.union_subset hΓU hΔU
  C0_no_falsum := fun S hS hmem => by
    obtain ⟨Γ, Δ, A, _, _, _, _, _, _, _, hSeq, hA⟩ := hS
    rw [hSeq] at hmem
    rcases hmem with h | h
    · exact insepAt_falsum_absurd h hA
    · exact insepAt_falsum_absurd h (insepAt_swap hA)
  C0_no_contradiction := fun S hS φ => by
    obtain ⟨Γ, Δ, A, _, _, _, _, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rintro ⟨hφ, hφn⟩
    rw [hSeq] at hφ hφn
    rcases hφ with hφΓ | hφΔ
    · rcases hφn with hφnΓ | hφnΔ
      · exact insepAt_contradiction_absurd hφΓ hφnΓ hA
      · refine insepAt_shared_contradiction ?_ ?_ (support_mem_left hφΓ hsupp)
          (Theoryω.entails_of_mem hφΓ) (Theoryω.entails_of_mem hφnΔ) hA
        · exact Set.subset_inter (hΓS hφΓ).1 (by rw [← baseFunctionsIn_not]; exact (hΔS hφnΔ).1)
        · exact Set.subset_inter (hΓS hφΓ).2 (by rw [← baseRelationsIn_not]; exact (hΔS hφnΔ).2)
    · rcases hφn with hφnΓ | hφnΔ
      · refine insepAt_shared_contradiction ?_ ?_ (support_mem_right hφΔ hsupp)
          (Theoryω.entails_of_mem hφΔ) (Theoryω.entails_of_mem hφnΓ) (insepAt_swap hA)
        · exact Set.subset_inter (by rw [← baseFunctionsIn_not]; exact (hΓS hφnΓ).1) (hΔS hφΔ).1
        · exact Set.subset_inter (by rw [← baseRelationsIn_not]; exact (hΓS hφnΓ).2) (hΔS hφΔ).2
      · exact insepAt_contradiction_absurd hφΔ hφnΔ (insepAt_swap hA)
  C1_imp := fun S hS φ ψ hmem => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rw [hSeq] at hmem
    rcases hmem with hΓ | hΔ
    · rcases insepAt_imp_dichotomy hΓ hA with h | h
      · have hns : sentenceJConsts (L' := L) (J := ℕ) φ.not ⊆ (↑A : Set ℕ) := by
          rw [sentenceJConsts_not]
          exact (sentenceJConsts_imp_left φ ψ).trans (support_mem_left hΓ hsupp)
        exact Or.inl (pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
          (imp_negleft_mem (hΓU hΓ)) (sentBnd_not_iff.mpr (sentBnd_imp_left (hΓS hΓ)))
          (support_insert_left hns hsupp) h)
      · exact Or.inr (pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
          (imp_right_mem (hΓU hΓ)) (sentBnd_imp_right (hΓS hΓ))
          (support_insert_left ((sentenceJConsts_imp_right φ ψ).trans (support_mem_left hΓ hsupp))
            hsupp) h)
    · rcases insepAt_imp_dichotomy hΔ (insepAt_swap hA) with h | h
      · have hns : sentenceJConsts (L' := L) (J := ℕ) φ.not ⊆ (↑A : Set ℕ) := by
          rw [sentenceJConsts_not]
          exact (sentenceJConsts_imp_left φ ψ).trans (support_mem_right hΔ hsupp)
        exact Or.inl (pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
          (imp_negleft_mem (hΔU hΔ)) (sentBnd_not_iff.mpr (sentBnd_imp_left (hΔS hΔ)))
          (support_insert_right hns hsupp) (insepAt_swap h))
      · exact Or.inr (pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
          (imp_right_mem (hΔU hΔ)) (sentBnd_imp_right (hΔS hΔ))
          (support_insert_right ((sentenceJConsts_imp_right φ ψ).trans (support_mem_right hΔ hsupp))
            hsupp) (insepAt_swap h))
  C1_neg_imp := fun S hS φ ψ hmem => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rw [hSeq] at hmem
    rcases hmem with hΓ | hΔ
    · have himpsupp : sentenceJConsts (L' := L) (J := ℕ) (φ.imp ψ) ⊆ (↑A : Set ℕ) := by
        rw [← sentenceJConsts_not]; exact support_mem_left hΓ hsupp
      have hφsupp : sentenceJConsts (L' := L) (J := ℕ) φ ⊆ (↑A : Set ℕ) :=
        (sentenceJConsts_imp_left φ ψ).trans himpsupp
      have hψnsupp : sentenceJConsts (L' := L) (J := ℕ) ψ.not ⊆ (↑A : Set ℕ) := by
        rw [sentenceJConsts_not]; exact (sentenceJConsts_imp_right φ ψ).trans himpsupp
      exact ⟨pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
          (negimp_left_mem (hΓU hΓ)) (sentBnd_imp_left (sentBnd_not_iff.mp (hΓS hΓ)))
          (support_insert_left hφsupp hsupp)
          (insepAt_insert_of_entails (entails_of_mem_of_entails hΓ (negimp_entails_left φ ψ)) hA),
        pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS (negimp_right_mem (hΓU hΓ))
          (sentBnd_not_iff.mpr (sentBnd_imp_right (sentBnd_not_iff.mp (hΓS hΓ))))
          (support_insert_left hψnsupp hsupp)
          (insepAt_insert_of_entails (entails_of_mem_of_entails hΓ (negimp_entails_right φ ψ)) hA)⟩
    · have himpsupp : sentenceJConsts (L' := L) (J := ℕ) (φ.imp ψ) ⊆ (↑A : Set ℕ) := by
        rw [← sentenceJConsts_not]; exact support_mem_right hΔ hsupp
      have hφsupp : sentenceJConsts (L' := L) (J := ℕ) φ ⊆ (↑A : Set ℕ) :=
        (sentenceJConsts_imp_left φ ψ).trans himpsupp
      have hψnsupp : sentenceJConsts (L' := L) (J := ℕ) ψ.not ⊆ (↑A : Set ℕ) := by
        rw [sentenceJConsts_not]; exact (sentenceJConsts_imp_right φ ψ).trans himpsupp
      exact ⟨pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
          (negimp_left_mem (hΔU hΔ)) (sentBnd_imp_left (sentBnd_not_iff.mp (hΔS hΔ)))
          (support_insert_right hφsupp hsupp)
          (insepAt_insert_right_of_entails
            (entails_of_mem_of_entails hΔ (negimp_entails_left φ ψ)) hA),
        pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS (negimp_right_mem (hΔU hΔ))
          (sentBnd_not_iff.mpr (sentBnd_imp_right (sentBnd_not_iff.mp (hΔS hΔ))))
          (support_insert_right hψnsupp hsupp)
          (insepAt_insert_right_of_entails
            (entails_of_mem_of_entails hΔ (negimp_entails_right φ ψ)) hA)⟩
  C2_not_not := fun S hS φ hmem => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rw [hSeq] at hmem
    rcases hmem with hΓ | hΔ
    · have hφsupp : sentenceJConsts (L' := L) (J := ℕ) φ ⊆ (↑A : Set ℕ) := by
        rw [← sentenceJConsts_not, ← sentenceJConsts_not]; exact support_mem_left hΓ hsupp
      exact pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
        (negimp_left_mem (φ := φ) (ψ := (BoundedFormulaω.falsum : L[[ℕ]].Sentenceω)) (hΓU hΓ))
        (sentBnd_not_iff.mp (sentBnd_not_iff.mp (hΓS hΓ))) (support_insert_left hφsupp hsupp)
        (insepAt_insert_of_entails (entails_of_mem_of_entails hΓ (not_not_entails φ)) hA)
    · have hφsupp : sentenceJConsts (L' := L) (J := ℕ) φ ⊆ (↑A : Set ℕ) := by
        rw [← sentenceJConsts_not, ← sentenceJConsts_not]; exact support_mem_right hΔ hsupp
      exact pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
        (negimp_left_mem (φ := φ) (ψ := (BoundedFormulaω.falsum : L[[ℕ]].Sentenceω)) (hΔU hΔ))
        (sentBnd_not_iff.mp (sentBnd_not_iff.mp (hΔS hΔ))) (support_insert_right hφsupp hsupp)
        (insepAt_insert_right_of_entails (entails_of_mem_of_entails hΔ (not_not_entails φ)) hA)
  C3_iInf := fun S hS φs hmem k => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rw [hSeq] at hmem
    rcases hmem with hΓ | hΔ
    · refine pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
        (iInf_comp_mem k (hΓU hΓ)) (sentBnd_component_iInf k (hΓS hΓ)) ?_
        (insepAt_insert_of_entails (entails_of_mem_of_entails hΓ (iInf_entails_component φs k)) hA)
      exact support_insert_left
        ((sentenceJConsts_component_iInf φs k).trans (support_mem_left hΓ hsupp)) hsupp
    · refine pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
        (iInf_comp_mem k (hΔU hΔ)) (sentBnd_component_iInf k (hΔS hΔ)) ?_
        (insepAt_insert_right_of_entails (entails_of_mem_of_entails hΔ
            (iInf_entails_component φs k)) hA)
      exact support_insert_right
        ((sentenceJConsts_component_iInf φs k).trans (support_mem_right hΔ hsupp)) hsupp
  C3_neg_iInf := fun S hS φs hmem => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rw [hSeq] at hmem
    rcases hmem with hΓ | hΔ
    · obtain ⟨k, hk⟩ := insepAt_neg_iInf_component φs hΓ hA
      have hinfsupp : sentenceJConsts (L' := L) (J := ℕ) (BoundedFormulaω.iInf φs) ⊆ (↑A
          : Set ℕ) := by
        rw [← sentenceJConsts_not]; exact support_mem_left hΓ hsupp
      have hns : sentenceJConsts (L' := L) (J := ℕ) (φs k).not ⊆ (↑A : Set ℕ) := by
        rw [sentenceJConsts_not]; exact (sentenceJConsts_component_iInf φs k).trans hinfsupp
      exact ⟨k, pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
        (negiInf_comp_mem k (hΓU hΓ))
        (sentBnd_not_iff.mpr (sentBnd_component_iInf k (sentBnd_not_iff.mp (hΓS hΓ))))
        (support_insert_left hns hsupp) hk⟩
    · obtain ⟨k, hk⟩ := insepAt_neg_iInf_component φs hΔ (insepAt_swap hA)
      have hinfsupp : sentenceJConsts (L' := L) (J := ℕ) (BoundedFormulaω.iInf φs) ⊆ (↑A
          : Set ℕ) := by
        rw [← sentenceJConsts_not]; exact support_mem_right hΔ hsupp
      have hns : sentenceJConsts (L' := L) (J := ℕ) (φs k).not ⊆ (↑A : Set ℕ) := by
        rw [sentenceJConsts_not]; exact (sentenceJConsts_component_iInf φs k).trans hinfsupp
      exact ⟨k, pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
        (negiInf_comp_mem k (hΔU hΔ))
        (sentBnd_not_iff.mpr (sentBnd_component_iInf k (sentBnd_not_iff.mp (hΔS hΔ))))
        (support_insert_right hns hsupp) (insepAt_swap hk)⟩
  C4_iSup := fun S hS φs hmem => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rw [hSeq] at hmem
    rcases hmem with hΓ | hΔ
    · obtain ⟨k, hk⟩ := insepAt_iSup_component φs hΓ hA
      refine ⟨k, pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
        (iSup_comp_mem k (hΓU hΓ)) (sentBnd_component_iSup k (hΓS hΓ)) ?_ hk⟩
      exact support_insert_left
        ((sentenceJConsts_component_iSup φs k).trans (support_mem_left hΓ hsupp)) hsupp
    · obtain ⟨k, hk⟩ := insepAt_iSup_component φs hΔ (insepAt_swap hA)
      refine ⟨k, pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
        (iSup_comp_mem k (hΔU hΔ)) (sentBnd_component_iSup k (hΔS hΔ)) ?_ (insepAt_swap hk)⟩
      exact support_insert_right
        ((sentenceJConsts_component_iSup φs k).trans (support_mem_right hΔ hsupp)) hsupp
  C4_neg_iSup := fun S hS φs hmem k => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rw [hSeq] at hmem
    rcases hmem with hΓ | hΔ
    · have hsupsupp : sentenceJConsts (L' := L) (J := ℕ) (BoundedFormulaω.iSup φs) ⊆ (↑A
        : Set ℕ) := by
        rw [← sentenceJConsts_not]; exact support_mem_left hΓ hsupp
      have hns : sentenceJConsts (L' := L) (J := ℕ) (φs k).not ⊆ (↑A : Set ℕ) := by
        rw [sentenceJConsts_not]; exact (sentenceJConsts_component_iSup φs k).trans hsupsupp
      exact pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
        (negiSup_comp_mem k (hΓU hΓ))
        (sentBnd_not_iff.mpr (sentBnd_component_iSup k (sentBnd_not_iff.mp (hΓS hΓ))))
        (support_insert_left hns hsupp)
        (insepAt_insert_of_entails
          (entails_of_mem_of_entails hΓ (neg_iSup_entails_neg_component φs k)) hA)
    · have hsupsupp : sentenceJConsts (L' := L) (J := ℕ) (BoundedFormulaω.iSup φs) ⊆ (↑A
        : Set ℕ) := by
        rw [← sentenceJConsts_not]; exact support_mem_right hΔ hsupp
      have hns : sentenceJConsts (L' := L) (J := ℕ) (φs k).not ⊆ (↑A : Set ℕ) := by
        rw [sentenceJConsts_not]; exact (sentenceJConsts_component_iSup φs k).trans hsupsupp
      exact pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
        (negiSup_comp_mem k (hΔU hΔ))
        (sentBnd_not_iff.mpr (sentBnd_component_iSup k (sentBnd_not_iff.mp (hΔS hΔ))))
        (support_insert_right hns hsupp)
        (insepAt_insert_right_of_entails
          (entails_of_mem_of_entails hΔ (neg_iSup_entails_neg_component φs k)) hA)
  eq_refl := fun S hS c => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    have hccsupp : sentenceJConsts (L' := L) (J := ℕ) (constEq c c) ⊆ (↑(insert c A) : Set ℕ) := by
      refine (sentenceJConsts_constEq_subset c c).trans ?_
      rw [Finset.coe_insert]
      exact Set.insert_subset_iff.mpr
        ⟨Set.mem_insert c _, Set.singleton_subset_iff.mpr (Set.mem_insert c _)⟩
    have hA' : InsepAt (F₁ ∩ F₂) (R₁ ∩ R₂) (insert c A) (insert (constEq c c) Γ) Δ := by
      by_cases hcA : c ∈ A
      · rw [Finset.insert_eq_self.mpr hcA]; exact insepAt_insert_of_entails
          (entails_constEq_refl c) hA
      · exact insepAt_insert_of_entails (entails_constEq_refl c)
          (insepAt_grow_fresh c (fresh_right c (fun h => hcA (Finset.mem_coe.mp h)) hsupp) hA)
    exact pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS (eqRefl_mem c)
        (sentBnd_constEq c c)
      (support_insert_left hccsupp (hsupp.trans (Finset.coe_subset.mpr
          (Finset.subset_insert c A)))) hA'
  eq_symm := fun S hS a b hmem => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rw [hSeq] at hmem
    have hbasupp : sentenceJConsts (L' := L) (J := ℕ) (constEq b a) ⊆ (↑A : Set ℕ) := by
      rw [← sentenceJConsts_constEq_comm a b]; exact support_mem hmem hsupp
    rcases hmem with hΓ | hΔ
    · exact pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS (constEq_mem b a)
        (sentBnd_constEq b a) (support_insert_left hbasupp hsupp)
        (insepAt_insert_of_entails (entails_constEq_symm hΓ) hA)
    · exact pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS (constEq_mem b a)
        (sentBnd_constEq b a) (support_insert_right hbasupp hsupp)
        (insepAt_insert_right_of_entails (entails_constEq_symm hΔ) hA)
  eq_trans := fun S hS a b d hmem1 hmem2 => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rw [hSeq] at hmem1 hmem2
    have haA : a ∈ (↑A : Set ℕ) := support_mem hmem1 hsupp (mem_sentenceJConsts_constEq_left a b)
    have hdA : d ∈ (↑A : Set ℕ) := support_mem hmem2 hsupp (mem_sentenceJConsts_constEq_right b d)
    have hadsupp : sentenceJConsts (L' := L) (J := ℕ) (constEq a d) ⊆ (↑A : Set ℕ) :=
      (sentenceJConsts_constEq_subset a d).trans
        (Set.insert_subset_iff.mpr ⟨haA, Set.singleton_subset_iff.mpr hdA⟩)
    have habsupp : sentenceJConsts (L' := L) (J := ℕ) (constEq a b) ⊆ (↑A : Set ℕ) :=
      support_mem hmem1 hsupp
    have hbdsupp : sentenceJConsts (L' := L) (J := ℕ) (constEq b d) ⊆ (↑A : Set ℕ) :=
      support_mem hmem2 hsupp
    rcases hmem1 with h1Γ | h1Δ <;> rcases hmem2 with h2Γ | h2Δ
    · exact pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS (constEq_mem a d)
        (sentBnd_constEq a d) (support_insert_left hadsupp hsupp)
        (insepAt_insert_of_entails (entails_constEq_trans h1Γ h2Γ) hA)
    · exact pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS (constEq_mem a d)
        (sentBnd_constEq a d) (support_insert_left hadsupp hsupp)
        (insepAt_insert_of_shared_entails
          (by rw [baseFunctionsIn_constEq]; exact Set.empty_subset _)
          (by rw [baseRelationsIn_constEq]; exact Set.empty_subset _)
          hbdsupp (Theoryω.entails_of_mem h2Δ)
          (entails_constEq_trans (Set.mem_insert_of_mem _ h1Γ) (Set.mem_insert _ _)) hA)
    · exact pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS (constEq_mem a d)
        (sentBnd_constEq a d) (support_insert_left hadsupp hsupp)
        (insepAt_insert_of_shared_entails
          (by rw [baseFunctionsIn_constEq]; exact Set.empty_subset _)
          (by rw [baseRelationsIn_constEq]; exact Set.empty_subset _)
          habsupp (Theoryω.entails_of_mem h1Δ)
          (entails_constEq_trans (Set.mem_insert _ _) (Set.mem_insert_of_mem _ h2Γ)) hA)
    · exact pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS (constEq_mem a d)
        (sentBnd_constEq a d) (support_insert_right hadsupp hsupp)
        (insepAt_swap (insepAt_insert_of_entails (entails_constEq_trans h1Δ h2Δ) (insepAt_swap hA)))
  rel_congr := fun S hS l R g i b hmem1 hmem2 => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rw [hSeq] at hmem1 hmem2
    have hconstsupp : sentenceJConsts (L' := L) (J := ℕ) (constEq (g i) b) ⊆ (↑A : Set ℕ) :=
      support_mem hmem2 hsupp
    have hbA : b ∈ (↑A : Set ℕ) := hconstsupp (mem_sentenceJConsts_constEq_right (g i) b)
    have hrelsupp : sentenceJConsts (L' := L) (J := ℕ) (relInst R g) ⊆ (↑A : Set ℕ) :=
      support_mem hmem1 hsupp
    have hupdsupp : sentenceJConsts (L' := L) (J := ℕ) (relInst R (Function.update g i b))
        ⊆ (↑A : Set ℕ) := by
      rw [sentenceJConsts_relInst_eq]
      intro k hk
      obtain ⟨j, rfl⟩ := hk
      by_cases hji : j = i
      · subst hji; rw [Function.update_self]; exact hbA
      · rw [Function.update_of_ne hji]
        exact hrelsupp (by rw [sentenceJConsts_relInst_eq]; exact ⟨j, rfl⟩)
    rcases hmem1 with h1Γ | h1Δ
    · rcases hmem2 with h2Γ | h2Δ
      · exact pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
          (relInst_mem R (Function.update g i b))
          (sentBnd_relInst_congr R (Function.update g i b) (hΓS h1Γ))
          (support_insert_left hupdsupp hsupp)
          (insepAt_insert_of_entails (entails_rel_congr R g i b h1Γ h2Γ) hA)
      · exact pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
          (relInst_mem R (Function.update g i b))
          (sentBnd_relInst_congr R (Function.update g i b) (hΓS h1Γ))
          (support_insert_left hupdsupp hsupp)
          (insepAt_insert_of_shared_entails
            (by rw [baseFunctionsIn_constEq]; exact Set.empty_subset _)
            (by rw [baseRelationsIn_constEq]; exact Set.empty_subset _)
            hconstsupp (Theoryω.entails_of_mem h2Δ)
            (entails_rel_congr R g i b (Set.mem_insert_of_mem _ h1Γ) (Set.mem_insert _ _)) hA)
    · rcases hmem2 with h2Γ | h2Δ
      · exact pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
          (relInst_mem R (Function.update g i b))
          (sentBnd_relInst_congr R (Function.update g i b) (hΔS h1Δ))
          (support_insert_right hupdsupp hsupp)
          (insepAt_swap (insepAt_insert_of_shared_entails
            (by rw [baseFunctionsIn_constEq]; exact Set.empty_subset _)
            (by rw [baseRelationsIn_constEq]; exact Set.empty_subset _)
            hconstsupp (Theoryω.entails_of_mem h2Γ)
            (entails_rel_congr R g i b (Set.mem_insert_of_mem _ h1Δ) (Set.mem_insert _ _))
            (insepAt_swap hA)))
      · exact pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
          (relInst_mem R (Function.update g i b))
          (sentBnd_relInst_congr R (Function.update g i b) (hΔS h1Δ))
          (support_insert_right hupdsupp hsupp)
          (insepAt_swap (insepAt_insert_of_entails (entails_rel_congr R g i b h1Δ h2Δ)
              (insepAt_swap hA)))
  all_inst := fun S hS φ hmem c => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rw [hSeq] at hmem
    rcases hmem with hΓ | hΔ
    · have hinstsupp : sentenceJConsts (L' := L) (J := ℕ) (instConst c φ)
          ⊆ (↑(insert c A) : Set ℕ) := by
        refine (sentenceJConsts_instConst_subset c φ).trans ?_
        rw [Finset.coe_insert]
        exact Set.union_subset ((support_mem_left hΓ hsupp).trans (Set.subset_insert c _))
          (Set.singleton_subset_iff.mpr (Set.mem_insert c _))
      have hA' : InsepAt (F₁ ∩ F₂) (R₁ ∩ R₂) (insert c A) (insert (instConst c φ) Γ) Δ := by
        by_cases hcA : c ∈ A
        · rw [Finset.insert_eq_self.mpr hcA]
          exact insepAt_insert_of_entails (entails_of_mem_of_entails hΓ
              (all_entails_instConst c φ)) hA
        · exact insepAt_insert_of_entails (entails_of_mem_of_entails hΓ (all_entails_instConst c φ))
            (insepAt_grow_fresh c (fresh_right c (fun h => hcA (Finset.mem_coe.mp h)) hsupp) hA)
      exact pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
        (all_inst_mem c (hΓU hΓ)) (sentBnd_instConst c (hΓS hΓ))
        (support_insert_left hinstsupp
          (hsupp.trans (Finset.coe_subset.mpr (Finset.subset_insert c A)))) hA'
    · have hinstsupp : sentenceJConsts (L' := L) (J := ℕ) (instConst c φ)
          ⊆ (↑(insert c A) : Set ℕ) := by
        refine (sentenceJConsts_instConst_subset c φ).trans ?_
        rw [Finset.coe_insert]
        exact Set.union_subset ((support_mem_right hΔ hsupp).trans (Set.subset_insert c _))
          (Set.singleton_subset_iff.mpr (Set.mem_insert c _))
      have hA' : InsepAt (F₁ ∩ F₂) (R₁ ∩ R₂) (insert c A) Γ (insert (instConst c φ) Δ) := by
        by_cases hcA : c ∈ A
        · rw [Finset.insert_eq_self.mpr hcA]
          exact insepAt_insert_right_of_entails
            (entails_of_mem_of_entails hΔ (all_entails_instConst c φ)) hA
        · exact insepAt_insert_right_of_entails
            (entails_of_mem_of_entails hΔ (all_entails_instConst c φ))
            (insepAt_grow_fresh c (fresh_right c (fun h => hcA (Finset.mem_coe.mp h)) hsupp) hA)
      exact pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS
        (all_inst_mem c (hΔU hΔ)) (sentBnd_instConst c (hΔS hΔ))
        (support_insert_right hinstsupp
          (hsupp.trans (Finset.coe_subset.mpr (Finset.subset_insert c A)))) hA'
  neg_all_witness := fun S hS φ hmem => by
    obtain ⟨Γ, Δ, A, hΓfin, hΔfin, hΓU, hΔU, hΓS, hΔS, hsupp, hSeq, hA⟩ := hS
    rw [hSeq] at hmem
    rcases hmem with hΓ | hΔ
    · have hmemU : (BoundedFormulaω.all φ).not ∈ GenU rL rR := hΓU hΓ
      have hφfin : (sentenceJConsts (L' := L) (J := ℕ) φ).Finite := by
        have hx := genU_finite_support hrL hrR _ hmemU
        rwa [sentenceJConsts_not, sentenceJConsts_all] at hx
      obtain ⟨c, hc⟩ := (A.finite_toSet.union hφfin).exists_notMem
      simp only [Set.mem_union, not_or] at hc
      obtain ⟨hcA, hcφ⟩ := hc
      have hAins : InsepAt (F₁ ∩ F₂) (R₁ ∩ R₂) A (insert (BoundedFormulaω.all φ).not Γ) Δ := by
        rw [Set.insert_eq_self.mpr hΓ]; exact hA
      have hins := insepAt_not_instConst_of_insepAt_not_all c φ
        (by rw [sentenceJConsts_not]; exact hcφ) (fresh_left c hcA hsupp)
            (fresh_right c hcA hsupp) hAins
      rw [instConst_not] at hins
      have hinstsupp : sentenceJConsts (L' := L) (J := ℕ) ((instConst c φ).not)
          ⊆ (↑(insert c A) : Set ℕ) := by
        rw [sentenceJConsts_not]
        refine (sentenceJConsts_instConst_subset c φ).trans ?_
        rw [Finset.coe_insert]
        refine Set.union_subset ?_ (Set.singleton_subset_iff.mpr (Set.mem_insert c _))
        refine (?_ : sentenceJConsts (L' := L) (J := ℕ) (BoundedFormulaω.all φ)
          ⊆ (↑A : Set ℕ)).trans (Set.subset_insert c _)
        have hx := support_mem_left hΓ hsupp
        rwa [sentenceJConsts_not] at hx
      exact ⟨c, pairedInsep_insert_left hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS (negall_inst_mem c hmemU)
        (sentBnd_not_iff.mpr (sentBnd_instConst c (sentBnd_not_iff.mp (hΓS hΓ))))
        (support_insert_left hinstsupp
          (hsupp.trans (Finset.coe_subset.mpr (Finset.subset_insert c A)))) hins⟩
    · have hmemU : (BoundedFormulaω.all φ).not ∈ GenU rL rR := hΔU hΔ
      have hφfin : (sentenceJConsts (L' := L) (J := ℕ) φ).Finite := by
        have hx := genU_finite_support hrL hrR _ hmemU
        rwa [sentenceJConsts_not, sentenceJConsts_all] at hx
      obtain ⟨c, hc⟩ := (A.finite_toSet.union hφfin).exists_notMem
      simp only [Set.mem_union, not_or] at hc
      obtain ⟨hcA, hcφ⟩ := hc
      have hAins : InsepAt (F₁ ∩ F₂) (R₁ ∩ R₂) A (insert (BoundedFormulaω.all φ).not Δ) Γ := by
        rw [Set.insert_eq_self.mpr hΔ]; exact insepAt_swap hA
      have hins := insepAt_not_instConst_of_insepAt_not_all c φ
        (by rw [sentenceJConsts_not]; exact hcφ) (fresh_right c hcA hsupp)
            (fresh_left c hcA hsupp) hAins
      rw [instConst_not] at hins
      have hins' := insepAt_swap hins
      have hinstsupp : sentenceJConsts (L' := L) (J := ℕ) ((instConst c φ).not)
          ⊆ (↑(insert c A) : Set ℕ) := by
        rw [sentenceJConsts_not]
        refine (sentenceJConsts_instConst_subset c φ).trans ?_
        rw [Finset.coe_insert]
        refine Set.union_subset ?_ (Set.singleton_subset_iff.mpr (Set.mem_insert c _))
        refine (?_ : sentenceJConsts (L' := L) (J := ℕ) (BoundedFormulaω.all φ)
          ⊆ (↑A : Set ℕ)).trans (Set.subset_insert c _)
        have hx := support_mem_right hΔ hsupp
        rwa [sentenceJConsts_not] at hx
      exact ⟨c, pairedInsep_insert_right hSeq hΓfin hΔfin hΓU hΔU hΓS hΔS (negall_inst_mem c hmemU)
        (sentBnd_not_iff.mpr (sentBnd_instConst c (sentBnd_not_iff.mp (hΔS hΔ))))
        (support_insert_right hinstsupp
          (hsupp.trans (Finset.coe_subset.mpr (Finset.subset_insert c A)))) hins'⟩

/-! ## The paired model endpoint -/

/-- **Paired model existence.** From a root inseparable pair `{rL}` / `{rR}` (support-budgeted at
`A₀`, side-typed at `(F₁, R₁)` / `(F₂, R₂)`, inseparable at the shared vocabulary), over a countable
relational vocabulary, there is a single `L[[ℕ]]`-model realizing **both** roots. The fair
enumeration produces a Henkin-complete `S* ⊇ {rL, rR}`; its quotient term model realizes every
positive member, and both roots enter positively. -/
theorem exists_paired_model [L.IsRelational] [Countable (Σ l, L.Relations l)]
    (F₁ : Set (Σ n, L.Functions n)) (R₁ : Set (Σ n, L.Relations n))
    (F₂ : Set (Σ n, L.Functions n)) (R₂ : Set (Σ n, L.Relations n))
    (rL rR : L[[ℕ]].Sentenceω)
    (hrL : (sentenceJConsts (L' := L) (J := ℕ) rL).Finite)
    (hrR : (sentenceJConsts (L' := L) (J := ℕ) rR).Finite)
    (hrLsent : rL ∈ SentBnd F₁ R₁) (hrRsent : rR ∈ SentBnd F₂ R₂)
    (A₀ : Finset ℕ)
    (hsupp : sentenceJConsts (L' := L) (J := ℕ) rL ∪ sentenceJConsts (L' := L) (J := ℕ) rR
      ⊆ (↑A₀ : Set ℕ))
    (hroot : InsepAt (F₁ ∩ F₂) (R₁ ∩ R₂) A₀ {rL} {rR}) :
    ∃ (M : Type) (_ : L[[ℕ]].Structure M) (_ : Nonempty M),
      Sentenceω.Realize rL M ∧ Sentenceω.Realize rR M := by
  have : Countable ↥(GenU (L := L) rL rR) := genU_countable.to_subtype
  have hmem : PairedInsepFamilyMem F₁ R₁ F₂ R₂ rL rR ({rL} ∪ {rR}) := by
    refine ⟨{rL}, {rR}, A₀, Set.finite_singleton _, Set.finite_singleton _,
      Set.singleton_subset_iff.mpr root₁_mem, Set.singleton_subset_iff.mpr root₂_mem,
      Set.singleton_subset_iff.mpr hrLsent, Set.singleton_subset_iff.mpr hrRsent, ?_, rfl, hroot⟩
    rw [Set.biUnion_singleton, Set.biUnion_singleton]
    exact hsupp
  obtain ⟨Sstar, hsub, _, hsc⟩ := exists_henkinComplete
    (P := pairedInsepConsistencyProperty F₁ R₁ F₂ R₂ rL rR hrL hrR) ⟨{rL} ∪ {rR}, hmem⟩
  obtain ⟨M, instM, neM, hpos, _⟩ := exists_model_of_henkinComplete hsc
  exact ⟨M, instM, neM, hpos rL (hsub (Set.mem_union_left _ rfl)),
    hpos rR (hsub (Set.mem_union_right _ rfl))⟩

/-- **Public wrapper (interpolation polarity).** Instantiating `rR := r₂.not` yields a single model
with `M ⊨ r₁` and `¬ M ⊨ r₂` — the seed `{r₁, r₂.not}` (not `{r₁, r₂}`). -/
theorem exists_paired_model_neg [L.IsRelational] [Countable (Σ l, L.Relations l)]
    (F₁ : Set (Σ n, L.Functions n)) (R₁ : Set (Σ n, L.Relations n))
    (F₂ : Set (Σ n, L.Functions n)) (R₂ : Set (Σ n, L.Relations n))
    (r₁ r₂ : L[[ℕ]].Sentenceω)
    (hr₁ : (sentenceJConsts (L' := L) (J := ℕ) r₁).Finite)
    (hr₂ : (sentenceJConsts (L' := L) (J := ℕ) r₂).Finite)
    (hr₁sent : r₁ ∈ SentBnd F₁ R₁) (hr₂sent : r₂.not ∈ SentBnd F₂ R₂)
    (A₀ : Finset ℕ)
    (hsupp : sentenceJConsts (L' := L) (J := ℕ) r₁ ∪ sentenceJConsts (L' := L) (J := ℕ) r₂.not
      ⊆ (↑A₀ : Set ℕ))
    (hroot : InsepAt (F₁ ∩ F₂) (R₁ ∩ R₂) A₀ {r₁} {r₂.not}) :
    ∃ (M : Type) (_ : L[[ℕ]].Structure M) (_ : Nonempty M),
      Sentenceω.Realize r₁ M ∧ ¬ Sentenceω.Realize r₂ M := by
  obtain ⟨M, instM, neM, hr1, hr2not⟩ := exists_paired_model F₁ R₁ F₂ R₂ r₁ r₂.not hr₁
    (by rw [sentenceJConsts_not]; exact hr₂) hr₁sent hr₂sent A₀ hsupp hroot
  refine ⟨M, instM, neM, hr1, ?_⟩
  simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not] at hr2not
  exact hr2not

end FirstOrder.Language

end

end _Consolidated_011

-- Source: InfinitaryLogic.Methods.Interpolation.RootGate
section _Consolidated_012

/-!
# The semantic root gate (issue #8 tranche 1.5 item 2)

At the root of the interpolation argument the allowed constant support is empty, so any
separator is constant-free and strips to a base-language sentence (`stripConsts`). This file
turns that *syntactic* left inverse into the *semantic* bridge the argument needs:

* `entails_reduct_of_entails_map` — a cross-language entailment bridge: an `L[[ℕ]]`-entailment
  between `mapLanguage`-images descends to the base `L`-entailment (lift every base structure
  by dummy constants; realization of a `mapLanguage`-image is realization in the reduct);
* `base_interpolant_of_empty_support_separator` — an empty-support `L[[ℕ]]`-separator strips to
  an actual base-language interpolant with the correct symbol-occurrence bounds and both
  `L`-entailments. This makes "`InsepAt ∅` yields no base interpolant" a theorem, not a
  documented future composition.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}} {α : Type}

/-- **Cross-language entailment bridge**: if the `mapLanguage`-images of `Γ₀` entail the
`mapLanguage`-image of `φ` over `L[[ℕ]]`, then `Γ₀` entails `φ` over `L`. Proof: lift an
arbitrary base model by interpreting every fresh constant as a fixed element; realization of a
`mapLanguage`-image equals realization in the reduct (`realize_mapLanguage`). -/
theorem entails_reduct_of_entails_map {Γ₀ : Set L.Sentenceω} {φ : L.Sentenceω}
    (hE : Theoryω.Entails (BoundedFormulaω.mapLanguage (L.lhomWithConstants ℕ) '' Γ₀)
            (φ.mapLanguage (L.lhomWithConstants ℕ))) :
    Theoryω.Entails Γ₀ φ := by
  intro M instM neM hmodel
  let : L[[ℕ]].Structure M := wc instM (fun _ => Classical.arbitrary M)
  have hmodel' : Theoryω.Model
      (BoundedFormulaω.mapLanguage (L.lhomWithConstants ℕ) '' Γ₀) M := by
    intro ψ hψ
    obtain ⟨γ, hγ, rfl⟩ := hψ
    exact (BoundedFormulaω.realize_mapLanguage (L.lhomWithConstants ℕ) γ
      (Empty.elim : Empty → M) Fin.elim0).mpr (hmodel γ hγ)
  exact (BoundedFormulaω.realize_mapLanguage (L.lhomWithConstants ℕ) φ
    (Empty.elim : Empty → M) Fin.elim0).mp (hE M hmodel')

/-- **The root gate**: an empty-support `L[[ℕ]]`-separator of the `mapLanguage`-images of
`(Γ₀, Δ₀)` strips to a genuine base-language interpolant — a sentence with symbols bounded by
the separator's base symbols, entailed by `Γ₀` and refuting `Δ₀`. -/
theorem base_interpolant_of_empty_support_separator {Γ₀ Δ₀ : Set L.Sentenceω}
    (σ : L[[ℕ]].Sentenceω)
    (hsupp : sentenceJConsts (L' := L) (J := ℕ) σ ⊆ ∅)
    (hΓ : Theoryω.Entails (BoundedFormulaω.mapLanguage (L.lhomWithConstants ℕ) '' Γ₀) σ)
    (hΔ : Theoryω.Entails (BoundedFormulaω.mapLanguage (L.lhomWithConstants ℕ) '' Δ₀) σ.not) :
    ∃ θ₀ : L.Sentenceω,
      θ₀.functionsIn ⊆ σ.baseFunctionsIn ∧ θ₀.relationsIn ⊆ σ.baseRelationsIn ∧
      Theoryω.Entails Γ₀ θ₀ ∧ Theoryω.Entails Δ₀ θ₀.not := by
  refine ⟨σ.stripConsts hsupp, BoundedFormulaω.functionsIn_stripConsts σ hsupp,
    BoundedFormulaω.relationsIn_stripConsts σ hsupp, ?_, ?_⟩
  · apply entails_reduct_of_entails_map
    rw [BoundedFormulaω.mapLanguage_stripConsts σ hsupp]
    exact hΓ
  · apply entails_reduct_of_entails_map
    rw [BoundedFormulaω.mapLanguage_not, BoundedFormulaω.mapLanguage_stripConsts σ hsupp]
    exact hΔ

/-! ## The semantic contraposition / singleton bridge -/

/-- **Semantic contraposition (singleton form)**: `{r₂.not} ⊨ θ.not` is `{θ} ⊨ r₂`. -/
theorem entails_singleton_of_neg_entails_neg {r₂ θ : L.Sentenceω}
    (hE : Theoryω.Entails {r₂.not} θ.not) : Theoryω.Entails {θ} r₂ := by
  intro M _ _ hmodel
  by_contra hr₂
  have hnr₂ : Theoryω.Model {r₂.not} M := by
    intro ψ hψ; rw [Set.mem_singleton_iff] at hψ; subst hψ
    simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not]; exact hr₂
  have := hE M hnr₂
  simp only [Sentenceω.realize_def, BoundedFormulaω.realize_not] at this
  exact this (hmodel θ (Set.mem_singleton _))

end FirstOrder.Language

end

end _Consolidated_012

-- Source: InfinitaryLogic.Methods.Interpolation.TermGraph
section _Consolidated_013

/-!
# Term graphs: relationalizing a term's value (Craig Layer 3, Unit 3)

The graph formula of a term: `termGraph t y` asserts, in the relationalized language
`graphLanguage L`, that the value of the `L`-term `t` is (the value of) the variable term `y`.
Nested applications are flattened through auxiliary bound variables — one block of `k` fresh
variables per `k`-ary function application, bound by `existsBlock` — with each argument's value
pinned by its own recursive graph formula and the application itself by one graph atom
`G_f(y⃗, y)`.

## Design

The recursion is **context-polymorphic** (`termGraphAux`): instead of relabeling already-built
graph formulas when the bound context grows, the auxiliary carries a variable embedding
`ρ : β → (graphLanguage L).Term (α ⊕ Fin m)` of the term's variables into the *current* context
and a proposed output term `y`. Recursive calls enlarge `m` by the function arity while still
structurally recurring on a genuine subterm, and `existsBlock` (Unit 2) handles all environment
growth uniformly. Arity `0` (constants) is the same construction with an empty witness block —
no special case.

The semantics is oriented *term value equals output* — matching the landed graph-relation
definition `funMap f args = output` (`graphExpansion_relMap_graph`) — so no symmetry rewrites
are ever needed.

## Main Results

- `realize_termGraphAux`: the stronger context-polymorphic semantics,
  `(termGraphAux t ρ y).Realize v xs ↔ t.realize (fun z => (ρ z).realize (Sum.elim v xs)) =
  y.realize (Sum.elim v xs)` over the graph expansion.
- `realize_termGraph`: the public form, `t.realize (Sum.elim v xs) = y.realize (Sum.elim v xs)`.
- `relationsIn_termGraph`: the graph formula's relation occurrences are **exactly** the
  `graphRelSym`-image of `t.functionsIn` — in particular no base relations occur
  (`relationsIn_termGraph_inter_base`), and no function symbols occur at all
  (`functionsIn_termGraph`, the language is relational).
- The nested-term pilot `f(g(x), h(c))` (genuinely nested, includes a `0`-ary application).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}} {α β : Type} {m : ℕ}

/-! ## Context lifting and witness variables -/

/-- Lift a graph-language term along the bound-context extension `m → m + k` (the existing
context keeps the first `m` coordinates). -/
def graphTermLift (k : ℕ) (u : (graphLanguage L).Term (α ⊕ Fin m)) :
    (graphLanguage L).Term (α ⊕ Fin (m + k)) :=
  u.relabel (Sum.map id (Fin.castAdd k))

/-- The `i`-th auxiliary witness variable of a fresh block of `k` bound variables appended to a
context of size `m`. -/
def graphWitnessVar (m : ℕ) {k : ℕ} (i : Fin k) : (graphLanguage L).Term (α ⊕ Fin (m + k)) :=
  Term.var (Sum.inr (Fin.natAdd m i))

/-! ## The term-graph formula -/

/-- The context-polymorphic term-graph formula: `termGraphAux t ρ y` asserts that the value of
the `L`-term `t` — its variables read through the embedding `ρ` into the current context — is
the value of `y`. A variable is an equality atom; an application `f(t₀, …, t_{k-1})` extends the
context by `k` witness variables, pins each argument's value with a recursive graph formula,
adds the graph atom `G_f(y⃗, y)`, and existentially closes the witness block. -/
def termGraphAux : ∀ {m : ℕ}, L.Term β → (β → (graphLanguage L).Term (α ⊕ Fin m)) →
    (graphLanguage L).Term (α ⊕ Fin m) → (graphLanguage L).BoundedFormulaω α m
  | _, .var z, ρ, y => .equal (ρ z) y
  | m, .func f ts, ρ, y =>
    .existsBlock
      ((BoundedFormulaω.einf fun i =>
          termGraphAux (ts i) (fun z => graphTermLift _ (ρ z)) (graphWitnessVar m i)).and
        (.rel (GraphRelation.graph f)
          (Fin.snoc (fun i => graphWitnessVar m i) (graphTermLift _ y))))

/-- The term-graph formula over the ambient context, via the identity variable embedding:
`termGraph t y` asserts in `graphLanguage L` that the value of `t` is the value of `y`. -/
def termGraph (t : L.Term (α ⊕ Fin m)) (y : (graphLanguage L).Term (α ⊕ Fin m)) :
    (graphLanguage L).BoundedFormulaω α m :=
  termGraphAux t Term.var y

/-! ## Semantics over the graph expansion -/

section Semantics

attribute [local instance] graphExpansion

variable {M : Type} [L.Structure M]

@[simp] theorem realize_graphTermLift {k : ℕ} (u : (graphLanguage L).Term (α ⊕ Fin m))
    (v : α → M) (xs : Fin m → M) (ws : Fin k → M) :
    (graphTermLift k u).realize (Sum.elim v (Fin.append xs ws)) = u.realize (Sum.elim v xs) := by
  have henv : Sum.elim v (Fin.append xs ws) ∘ Sum.map id (Fin.castAdd k) = Sum.elim v xs := by
    funext z
    rcases z with a | i
    · rfl
    · exact Fin.append_left xs ws i
  rw [graphTermLift, Term.realize_relabel, henv]

@[simp] theorem realize_graphWitnessVar {k : ℕ} (i : Fin k)
    (v : α → M) (xs : Fin m → M) (ws : Fin k → M) :
    (graphWitnessVar (L := L) m i).realize (Sum.elim v (Fin.append xs ws)) = ws i :=
  Fin.append_right xs ws i

/-- **Auxiliary semantics** (the stronger, context-polymorphic form): over the graph expansion,
`termGraphAux t ρ y` holds iff the value of `t` — its variables read through `ρ` — equals the
value of `y`. Oriented *term value equals output*, matching `graphExpansion_relMap_graph`. -/
theorem realize_termGraphAux :
    ∀ {m : ℕ} (t : L.Term β) (ρ : β → (graphLanguage L).Term (α ⊕ Fin m))
      (y : (graphLanguage L).Term (α ⊕ Fin m)) (v : α → M) (xs : Fin m → M),
      (termGraphAux t ρ y).Realize v xs ↔
        (t.realize fun z => (ρ z).realize (Sum.elim v xs)) = y.realize (Sum.elim v xs)
  | _, .var z, ρ, y, v, xs => by
    simp only [termGraphAux, BoundedFormulaω.realize_equal, Term.realize]
  | m, Term.func (l := k) f ts, ρ, y, v, xs => by
    have hIH : ∀ (ws : Fin _ → M) (i),
        (termGraphAux (ts i) (fun z => graphTermLift _ (ρ z))
            (graphWitnessVar m i)).Realize v (Fin.append xs ws) ↔
          (ts i).realize (fun z => (ρ z).realize (Sum.elim v xs)) = ws i := by
      intro ws i
      rw [realize_termGraphAux (ts i)]
      simp only [realize_graphTermLift, realize_graphWitnessVar]
    have hinit : ∀ ws : Fin k → M,
        (Fin.init fun j => Term.realize (Sum.elim v (Fin.append xs ws))
          ((Fin.snoc (fun i => graphWitnessVar m i) (graphTermLift k y) :
            Fin (k + 1) → (graphLanguage L).Term (α ⊕ Fin (m + k))) j)) = ws := by
      intro ws
      funext i
      show Term.realize _
        ((Fin.snoc (fun i => graphWitnessVar m i) (graphTermLift k y) :
          Fin (k + 1) → (graphLanguage L).Term (α ⊕ Fin (m + k))) (Fin.castSucc i)) = ws i
      rw [Fin.snoc_castSucc]
      exact realize_graphWitnessVar i v xs ws
    show (BoundedFormulaω.existsBlock _).Realize v xs ↔ _
    rw [BoundedFormulaω.realize_existsBlock]
    constructor
    · rintro ⟨ws, hw⟩
      rw [BoundedFormulaω.realize_and, BoundedFormulaω.realize_einf] at hw
      obtain ⟨hconj, hatom⟩ := hw
      rw [BoundedFormulaω.realize_rel, graphExpansion_relMap_graph] at hatom
      simp only [Fin.snoc_last, realize_graphTermLift] at hatom
      rw [hinit ws] at hatom
      have harg : ∀ i, (ts i).realize (fun z => (ρ z).realize (Sum.elim v xs)) = ws i :=
        fun i => (hIH ws i).mp (hconj i)
      rw [Term.realize_func, funext harg]
      exact hatom
    · intro h
      refine ⟨fun i => (ts i).realize (fun z => (ρ z).realize (Sum.elim v xs)), ?_⟩
      rw [BoundedFormulaω.realize_and, BoundedFormulaω.realize_einf]
      refine ⟨fun i => (hIH _ i).mpr rfl, ?_⟩
      rw [BoundedFormulaω.realize_rel, graphExpansion_relMap_graph]
      simp only [Fin.snoc_last, realize_graphTermLift]
      rw [hinit]
      rw [Term.realize_func] at h
      exact h

/-- **Public semantics**: over the graph expansion, `termGraph t y` holds iff the value of `t`
equals the value of `y` in the ambient environment. -/
theorem realize_termGraph (t : L.Term (α ⊕ Fin m)) (y : (graphLanguage L).Term (α ⊕ Fin m))
    (v : α → M) (xs : Fin m → M) :
    (termGraph t y).Realize v xs ↔
      t.realize (Sum.elim v xs) = y.realize (Sum.elim v xs) := by
  rw [termGraph, realize_termGraphAux]
  simp only [Term.realize_var]

/-! ### The nested-term pilot: `f(g(x), h(c))`

Genuinely nested arguments (each argument is itself an application) and a `0`-ary application
(`c`), all through the same construction — the acceptance gate for the unit. -/

example (f : L.Functions 2) (g h : L.Functions 1) (c : L.Functions 0) (x : α)
    (y : (graphLanguage L).Term (α ⊕ Fin 0)) (v : α → M) (xs : Fin 0 → M) :
    (termGraph (Term.func f ![Term.func g ![Term.var (Sum.inl x)],
        Term.func h ![Term.func c Fin.elim0] ]) y).Realize v xs ↔
      funMap f ![funMap g ![v x], funMap h ![funMap c Fin.elim0] ] =
        y.realize (Sum.elim v xs) := by
  rw [realize_termGraph]
  have h1 : (fun j : Fin 1 => Term.realize (M := M) (Sum.elim v xs)
      ((![Term.var (Sum.inl x)] : Fin 1 → L.Term (α ⊕ Fin 0)) j)) = ![v x] := by
    funext j
    simp only [Matrix.cons_val_fin_one, Term.realize_var, Sum.elim_inl]
  have hc : (fun j : Fin 0 => Term.realize (M := M) (Sum.elim v xs)
      ((Fin.elim0 : Fin 0 → L.Term (α ⊕ Fin 0)) j)) = Fin.elim0 :=
    funext fun j => j.elim0
  have hcc : (fun _ : Fin 1 => funMap (M := M) c Fin.elim0) = ![funMap c Fin.elim0] :=
    funext fun j => (Matrix.cons_val_fin_one _ _ _).symm
  have hargs : (fun i : Fin 2 => Term.realize (M := M) (Sum.elim v xs)
      ((![Term.func g ![Term.var (Sum.inl x)], Term.func h ![Term.func c Fin.elim0] ] :
        Fin 2 → L.Term (α ⊕ Fin 0)) i)) =
      ![funMap g ![v x], funMap h ![funMap c Fin.elim0] ] := by
    funext i
    induction i using Fin.cases
    · simp only [Matrix.cons_val_zero, Term.realize_func, h1]
    · simp only [Matrix.cons_val_succ, Matrix.cons_val_fin_one, Term.realize_func, hc, hcc]
  rw [Term.realize_func, hargs]

end Semantics

/-! ## Occurrence identities -/

/-- The relation symbols of the auxiliary term-graph formula are exactly the graph relations of
the term's function symbols — independent of the embedding `ρ` and the output `y` (graph-language
terms are pure variables and contribute nothing). -/
theorem relationsIn_termGraphAux :
    ∀ {m : ℕ} (t : L.Term β) (ρ : β → (graphLanguage L).Term (α ⊕ Fin m))
      (y : (graphLanguage L).Term (α ⊕ Fin m)),
      (termGraphAux t ρ y).relationsIn = graphRelSym L '' t.functionsIn
  | _, .var z, ρ, y => by
    simp only [termGraphAux, Term.functionsIn, Set.image_empty]
    rfl
  | m, .func f ts, ρ, y => by
    show (BoundedFormulaω.existsBlock _).relationsIn = _
    rw [BoundedFormulaω.relationsIn_existsBlock, BoundedFormulaω.relationsIn_and,
      BoundedFormulaω.relationsIn_einf]
    rw [Set.iUnion_congr fun i => relationsIn_termGraphAux (ts i) _ _]
    show (⋃ i, graphRelSym L '' (ts i).functionsIn) ∪ {graphRelSym L ⟨_, f⟩} = _
    rw [← Set.image_iUnion, Set.union_singleton, ← Set.image_insert_eq]
    rfl

/-- The relation symbols of `termGraph t y` are exactly the graph relations of `t`'s function
symbols. -/
theorem relationsIn_termGraph (t : L.Term (α ⊕ Fin m))
    (y : (graphLanguage L).Term (α ⊕ Fin m)) :
    (termGraph t y).relationsIn = graphRelSym L '' t.functionsIn :=
  relationsIn_termGraphAux t Term.var y

/-- No base relation occurs in a term-graph formula. -/
theorem relationsIn_termGraph_inter_base (t : L.Term (α ⊕ Fin m))
    (y : (graphLanguage L).Term (α ⊕ Fin m)) (R : Set (Σ n, L.Relations n)) :
    (termGraph t y).relationsIn ∩ baseRelSym L '' R = ∅ := by
  rw [relationsIn_termGraph]
  exact graphRelSym_image_inter_baseRelSym_image _ _

/-- No function symbol occurs in a term-graph formula (the graph language is relational). -/
theorem functionsIn_termGraph (t : L.Term (α ⊕ Fin m))
    (y : (graphLanguage L).Term (α ⊕ Fin m)) :
    (termGraph t y).functionsIn = ∅ :=
  BoundedFormulaω.functionsIn_of_isRelational _

end FirstOrder.Language

end

end _Consolidated_013

-- Source: InfinitaryLogic.Methods.Interpolation.Relationalize
section _Consolidated_014

/-!
# Relationalization of formulas (Craig Layer 3, Unit 4)

The formula translation into the relationalized language: `relationalizeFormula` sends an
`L_{ω₁ω}` formula over `L` to one over `graphLanguage L`, replacing every atom by its
term-graph flattening and transporting the connectives and quantifiers structurally.

## Atomic translation

* `equalGraph t u` — **one** witness, not two: `∃ y, termGraph(t, y) ∧ termGraph(u, y)`.
  Smaller than two witnesses plus an equality atom, and its relation-symbol set is exactly the
  graph symbols occurring in `t` or `u`.
* `relGraph R ts` — `∃ y⃗, (⋀ᵢ termGraph(tᵢ, yᵢ)) ∧ R^base(y⃗)`.

Both consume `existsBlock` directly, with the context-polymorphic `termGraphAux` fed by the
lifted variable embedding `ctxLiftEmb` (no term relabeling of built formulas).

## Main Results

* `realize_equalGraph` / `realize_relGraph` — the atomic realization lemmas, kept separate so a
  failure downstream distinguishes term-flattening trouble from connective transport.
* `realize_relationalizeFormula` — over the graph expansion, the translation is
  realization-equivalent to the original formula.
* `relationsIn_relationalizeFormula` — the **exact** occurrence identity
  `(relationalizeFormula φ).relationsIn = relSym L φ.functionsIn φ.relationsIn`; it composes
  immediately with `relSym_inter`, making the final sharp occurrence bound essentially
  algebraic. `functionsIn_relationalizeFormula` is `∅` (the graph language is relational).
* The nested-formula pilot `R(f(g(x), h(c)))`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}} {α : Type} {n : ℕ}

/-! ## The lifted variable embedding and the atomic translations -/

/-- The variable embedding of the ambient context into the context extended by `k` fresh bound
variables — what `termGraphAux` reads the atom's term variables through. -/
def ctxLiftEmb (k : ℕ) (z : α ⊕ Fin n) : (graphLanguage L).Term (α ⊕ Fin (n + k)) :=
  Term.var (Sum.map id (Fin.castAdd k) z)

/-- The equality atom, relationalized with **one** witness: `∃ y, termGraph(t,y) ∧
termGraph(u,y)`. -/
def equalGraph (t u : L.Term (α ⊕ Fin n)) : (graphLanguage L).BoundedFormulaω α n :=
  .existsBlock (k := 1)
    ((termGraphAux t (ctxLiftEmb 1) (graphWitnessVar n 0)).and
      (termGraphAux u (ctxLiftEmb 1) (graphWitnessVar n 0)))

/-- The relation atom, relationalized: `∃ y⃗, (⋀ᵢ termGraph(tᵢ, yᵢ)) ∧ R^base(y⃗)`. -/
def relGraph {k : ℕ} (R : L.Relations k) (ts : Fin k → L.Term (α ⊕ Fin n)) :
    (graphLanguage L).BoundedFormulaω α n :=
  .existsBlock
    ((BoundedFormulaω.einf fun i => termGraphAux (ts i) (ctxLiftEmb k) (graphWitnessVar n i)).and
      (.rel (GraphRelation.base R) fun i => graphWitnessVar n i))

/-! ## The structural translation -/

/-- Relationalize a formula: atoms via their term-graph flattenings (`equalGraph`/`relGraph`),
connectives and quantifiers structurally. -/
def relationalizeFormula : ∀ {n : ℕ}, L.BoundedFormulaω α n →
    (graphLanguage L).BoundedFormulaω α n
  | _, .falsum => .falsum
  | _, .equal t u => equalGraph t u
  | _, .rel R ts => relGraph R ts
  | _, .imp φ ψ => (relationalizeFormula φ).imp (relationalizeFormula ψ)
  | _, .all φ => (relationalizeFormula φ).all
  | _, .iSup φs => .iSup fun i => relationalizeFormula (φs i)
  | _, .iInf φs => .iInf fun i => relationalizeFormula (φs i)

/-! Stable rewrite points for Units 5–7 (all definitional). -/

@[simp] theorem relationalizeFormula_falsum :
    relationalizeFormula (.falsum : L.BoundedFormulaω α n) = .falsum := rfl

@[simp] theorem relationalizeFormula_equal (t u : L.Term (α ⊕ Fin n)) :
    relationalizeFormula (.equal t u) = equalGraph t u := rfl

@[simp] theorem relationalizeFormula_rel {k : ℕ} (R : L.Relations k)
    (ts : Fin k → L.Term (α ⊕ Fin n)) :
    relationalizeFormula (.rel R ts) = relGraph R ts := rfl

@[simp] theorem relationalizeFormula_imp (φ ψ : L.BoundedFormulaω α n) :
    relationalizeFormula (φ.imp ψ) =
      (relationalizeFormula φ).imp (relationalizeFormula ψ) := rfl

@[simp] theorem relationalizeFormula_all (φ : L.BoundedFormulaω α (n + 1)) :
    relationalizeFormula φ.all = (relationalizeFormula φ).all := rfl

@[simp] theorem relationalizeFormula_iSup (φs : ℕ → L.BoundedFormulaω α n) :
    relationalizeFormula (.iSup φs) = .iSup fun i => relationalizeFormula (φs i) := rfl

@[simp] theorem relationalizeFormula_iInf (φs : ℕ → L.BoundedFormulaω α n) :
    relationalizeFormula (.iInf φs) = .iInf fun i => relationalizeFormula (φs i) := rfl

/-! ## Semantics over the graph expansion -/

section Semantics

attribute [local instance] graphExpansion

variable {M : Type} [L.Structure M]

@[simp] theorem realize_ctxLiftEmb {k : ℕ} (z : α ⊕ Fin n)
    (v : α → M) (xs : Fin n → M) (ws : Fin k → M) :
    (ctxLiftEmb (L := L) k z).realize (Sum.elim v (Fin.append xs ws)) = Sum.elim v xs z := by
  rcases z with a | i
  · rfl
  · exact Fin.append_left xs ws i

/-- The single-witness value lemma shared by both atomic realization proofs. -/
private theorem realize_termGraphAux_ctxLift {k : ℕ} (w : L.Term (α ⊕ Fin n)) (i : Fin k)
    (v : α → M) (xs : Fin n → M) (ws : Fin k → M) :
    (termGraphAux w (ctxLiftEmb k) (graphWitnessVar n i)).Realize v (Fin.append xs ws) ↔
      w.realize (Sum.elim v xs) = ws i := by
  rw [realize_termGraphAux]
  simp only [realize_ctxLiftEmb, realize_graphWitnessVar]

/-- **Atomic realization, equality**: the one-witness translation of `t = u` realizes to value
equality. -/
theorem realize_equalGraph (t u : L.Term (α ⊕ Fin n)) (v : α → M) (xs : Fin n → M) :
    (equalGraph t u).Realize v xs ↔
      t.realize (Sum.elim v xs) = u.realize (Sum.elim v xs) := by
  rw [equalGraph, BoundedFormulaω.realize_existsBlock]
  constructor
  · rintro ⟨ws, hw⟩
    rw [BoundedFormulaω.realize_and, realize_termGraphAux_ctxLift,
      realize_termGraphAux_ctxLift] at hw
    exact hw.1.trans hw.2.symm
  · intro h
    refine ⟨fun _ => u.realize (Sum.elim v xs), ?_⟩
    rw [BoundedFormulaω.realize_and, realize_termGraphAux_ctxLift, realize_termGraphAux_ctxLift]
    exact ⟨h, rfl⟩

/-- **Atomic realization, relations**: the translation of `R(t₀, …, t_{k-1})` realizes to the
base relation on the terms' values. -/
theorem realize_relGraph {k : ℕ} (R : L.Relations k) (ts : Fin k → L.Term (α ⊕ Fin n))
    (v : α → M) (xs : Fin n → M) :
    (relGraph R ts).Realize v xs ↔
      RelMap R fun i => (ts i).realize (Sum.elim v xs) := by
  rw [relGraph, BoundedFormulaω.realize_existsBlock]
  constructor
  · rintro ⟨ws, hw⟩
    rw [BoundedFormulaω.realize_and, BoundedFormulaω.realize_einf] at hw
    obtain ⟨hconj, hatom⟩ := hw
    rw [BoundedFormulaω.realize_rel, graphExpansion_relMap_base] at hatom
    simp only [realize_graphWitnessVar] at hatom
    rw [show (fun i => (ts i).realize (Sum.elim v xs)) = ws from
      funext fun i => (realize_termGraphAux_ctxLift (ts i) i v xs ws).mp (hconj i)]
    exact hatom
  · intro h
    refine ⟨fun i => (ts i).realize (Sum.elim v xs), ?_⟩
    rw [BoundedFormulaω.realize_and, BoundedFormulaω.realize_einf]
    refine ⟨fun i => (realize_termGraphAux_ctxLift _ i v xs _).mpr rfl, ?_⟩
    rw [BoundedFormulaω.realize_rel, graphExpansion_relMap_base]
    simpa only [realize_graphWitnessVar] using h

/-- **The realize bridge**: over the graph expansion, the relationalized formula is
realization-equivalent to the original. -/
theorem realize_relationalizeFormula :
    ∀ {n : ℕ} (φ : L.BoundedFormulaω α n) (v : α → M) (xs : Fin n → M),
      (relationalizeFormula φ).Realize v xs ↔ φ.Realize v xs
  | _, .falsum, _, _ => Iff.rfl
  | _, .equal t u, v, xs => realize_equalGraph t u v xs
  | _, .rel R ts, v, xs => realize_relGraph R ts v xs
  | _, .imp φ ψ, v, xs => by
    rw [relationalizeFormula_imp, BoundedFormulaω.realize_imp, BoundedFormulaω.realize_imp,
      realize_relationalizeFormula φ, realize_relationalizeFormula ψ]
  | _, .all φ, v, xs => by
    rw [relationalizeFormula_all, BoundedFormulaω.realize_all, BoundedFormulaω.realize_all]
    exact forall_congr' fun x => realize_relationalizeFormula φ v _
  | _, .iSup φs, v, xs => by
    rw [relationalizeFormula_iSup, BoundedFormulaω.realize_iSup, BoundedFormulaω.realize_iSup]
    exact exists_congr fun i => realize_relationalizeFormula (φs i) v xs
  | _, .iInf φs, v, xs => by
    rw [relationalizeFormula_iInf, BoundedFormulaω.realize_iInf, BoundedFormulaω.realize_iInf]
    exact forall_congr' fun i => realize_relationalizeFormula (φs i) v xs

/-! ### The nested-formula pilot: `R(f(g(x), h(c)))` -/

example (R : L.Relations 1) (f : L.Functions 2) (g h : L.Functions 1) (c : L.Functions 0)
    (x : α) (v : α → M) (xs : Fin 0 → M) :
    (relationalizeFormula (BoundedFormulaω.rel R
        ![Term.func f ![Term.func g ![Term.var (Sum.inl x)],
          Term.func h ![Term.func c Fin.elim0] ] ])).Realize v xs ↔
      RelMap R ![funMap f ![funMap g ![v x], funMap h ![funMap c Fin.elim0] ] ] := by
  rw [realize_relationalizeFormula, BoundedFormulaω.realize_rel]
  have h1 : (fun j : Fin 1 => Term.realize (M := M) (Sum.elim v xs)
      ((![Term.var (Sum.inl x)] : Fin 1 → L.Term (α ⊕ Fin 0)) j)) = ![v x] := by
    funext j
    simp only [Matrix.cons_val_fin_one, Term.realize_var, Sum.elim_inl]
  have hc : (fun j : Fin 0 => Term.realize (M := M) (Sum.elim v xs)
      ((Fin.elim0 : Fin 0 → L.Term (α ⊕ Fin 0)) j)) = Fin.elim0 :=
    funext fun j => j.elim0
  have hcc : (fun _ : Fin 1 => funMap (M := M) c Fin.elim0) = ![funMap c Fin.elim0] :=
    funext fun j => (Matrix.cons_val_fin_one _ _ _).symm
  have hT : (fun i : Fin 1 => Term.realize (M := M) (Sum.elim v xs)
      ((![Term.func f ![Term.func g ![Term.var (Sum.inl x)],
          Term.func h ![Term.func c Fin.elim0] ] ] : Fin 1 → L.Term (α ⊕ Fin 0)) i)) =
      ![funMap f ![funMap g ![v x], funMap h ![funMap c Fin.elim0] ] ] := by
    funext i
    have hargs : (fun i : Fin 2 => Term.realize (M := M) (Sum.elim v xs)
        ((![Term.func g ![Term.var (Sum.inl x)], Term.func h ![Term.func c Fin.elim0] ] :
          Fin 2 → L.Term (α ⊕ Fin 0)) i)) =
        ![funMap g ![v x], funMap h ![funMap c Fin.elim0] ] := by
      funext i
      induction i using Fin.cases
      · simp only [Matrix.cons_val_zero, Term.realize_func, h1]
      · simp only [Matrix.cons_val_succ, Matrix.cons_val_fin_one, Term.realize_func, hc, hcc]
    simp only [Matrix.cons_val_fin_one, Term.realize_func, hargs]
  rw [hT]

end Semantics

/-! ## The exact occurrence identities -/

/-- The equality atom's relation symbols: exactly the graph relations of the function symbols
occurring in `t` or `u`. -/
theorem relationsIn_equalGraph (t u : L.Term (α ⊕ Fin n)) :
    (equalGraph t u).relationsIn = graphRelSym L '' (t.functionsIn ∪ u.functionsIn) := by
  rw [equalGraph, BoundedFormulaω.relationsIn_existsBlock, BoundedFormulaω.relationsIn_and,
    relationsIn_termGraphAux, relationsIn_termGraphAux]
  exact (Set.image_union _ _ _).symm

/-- The relation atom's relation symbols: exactly the relationalization of its own symbols —
the base relation `R` plus the graph relations of the arguments' function symbols. -/
theorem relationsIn_relGraph {k : ℕ} (R : L.Relations k) (ts : Fin k → L.Term (α ⊕ Fin n)) :
    (relGraph R ts).relationsIn = relSym L (⋃ i, (ts i).functionsIn) {⟨k, R⟩} := by
  rw [relGraph, BoundedFormulaω.relationsIn_existsBlock, BoundedFormulaω.relationsIn_and,
    BoundedFormulaω.relationsIn_einf,
    Set.iUnion_congr fun i => relationsIn_termGraphAux (ts i) _ _]
  show (⋃ i, graphRelSym L '' (ts i).functionsIn) ∪ {⟨k, GraphRelation.base R⟩} = _
  rw [relSym, Set.image_singleton, Set.union_comm, ← Set.image_iUnion]
  rfl

/-- **The exact occurrence identity**: the relationalized formula's relation symbols are exactly
the relationalization `relSym` of the original formula's symbols. Composes immediately with
`relSym_inter` for the sharp shared-vocabulary bound. -/
theorem relationsIn_relationalizeFormula :
    ∀ {n : ℕ} (φ : L.BoundedFormulaω α n),
      (relationalizeFormula φ).relationsIn = relSym L φ.functionsIn φ.relationsIn
  | _, .falsum => (relSym_empty (L := L)).symm
  | _, .equal t u => by
    rw [relationalizeFormula_equal, relationsIn_equalGraph]
    show _ = relSym L (t.functionsIn ∪ u.functionsIn) ∅
    rw [relSym, Set.image_empty, Set.empty_union]
  | _, .rel R ts => relationsIn_relGraph R ts
  | _, .imp φ ψ => by
    rw [relationalizeFormula_imp]
    show (relationalizeFormula φ).relationsIn ∪ (relationalizeFormula ψ).relationsIn = _
    rw [relationsIn_relationalizeFormula φ, relationsIn_relationalizeFormula ψ]
    exact (relSym_union _ _ _ _).symm
  | _, .all φ => relationsIn_relationalizeFormula φ
  | _, .iSup φs => by
    rw [relationalizeFormula_iSup]
    show (⋃ i, (relationalizeFormula (φs i)).relationsIn) = _
    rw [Set.iUnion_congr fun i => relationsIn_relationalizeFormula (φs i)]
    exact (relSym_iUnion _ _).symm
  | _, .iInf φs => by
    rw [relationalizeFormula_iInf]
    show (⋃ i, (relationalizeFormula (φs i)).relationsIn) = _
    rw [Set.iUnion_congr fun i => relationsIn_relationalizeFormula (φs i)]
    exact (relSym_iUnion _ _).symm

/-- No function symbol occurs in a relationalized formula (the graph language is relational). -/
theorem functionsIn_relationalizeFormula (φ : L.BoundedFormulaω α n) :
    (relationalizeFormula φ).functionsIn = ∅ :=
  BoundedFormulaω.functionsIn_of_isRelational _

end FirstOrder.Language

end

end _Consolidated_014

-- Source: InfinitaryLogic.Methods.Interpolation.GraphReconstruction
section _Consolidated_015

/-!
# Reconstructing functions from a model of the graph axioms (Craig Layer 3, Unit 5b)

From any nonempty `graphLanguage L`-structure satisfying `graphAxioms F`, a full (noncomputable)
`L.Structure`: for `f ∈ F` the function value is the totality witness (unique by
functionality), outside `F` an arbitrary element; every base relation is copied directly.

The results are deliberately **localized to `F`** — global round-trip structure identities are
false outside `F`, and nothing downstream needs them. The choice outside `F` is completely
irrelevant to every consumer:

* reconstructing a graph expansion preserves all base relations (definitionally) and `funMap`
  on every symbol of `F` (`reconstruct_graphExpansion_funMap`);
* graph-expanding a reconstruction preserves base relations (definitionally) and the graph
  relations of `F` (`graphExpansion_reconstruct_relMap_graph`);
* therefore formulas whose function support lies in `F` have identical semantics — the
  consumer-shaped capstone `realize_relationalize_reconstruct`, proved from the
  occurrence-aware congruence `realize_congr_symbolsIn`, the exact occurrence identity
  `relationsIn_relationalizeFormula`, and Unit 4's `realize_relationalizeFormula`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable {L : Language.{0, 0}}

section Reconstruct

variable {M : Type} [Nonempty M] [(graphLanguage L).Structure M]
variable {F : Set (Σ n, L.Functions n)} [Countable ↥F]

/-- The function value extracted from a model of the graph axioms: the totality witness for
`f ∈ F` (unique by functionality), an arbitrary element outside `F`. -/
noncomputable def graphValue (hAx : Sentenceω.Realize (graphAxioms F) M) {n : ℕ}
    (f : L.Functions n) (xs : Fin n → M) : M :=
  letI := Classical.dec ((⟨n, f⟩ : Σ n, L.Functions n) ∈ F)
  if h : (⟨n, f⟩ : Σ n, L.Functions n) ∈ F then
    Classical.choose
      ((realize_graphTotality f).mp ((realize_graphAxioms_iff F).mp hAx ⟨⟨n, f⟩, h⟩).1 xs)
  else Classical.arbitrary M

/-- The extracted value satisfies the graph relation. -/
theorem graphValue_spec (hAx : Sentenceω.Realize (graphAxioms F) M) {n : ℕ}
    (f : L.Functions n) (h : (⟨n, f⟩ : Σ n, L.Functions n) ∈ F) (xs : Fin n → M) :
    RelMap (L := graphLanguage L) (GraphRelation.graph f)
      (Fin.snoc xs (graphValue hAx f xs)) := by
  rw [graphValue, dite_eq_left h]
  exact Classical.choose_spec
    ((realize_graphTotality f).mp ((realize_graphAxioms_iff F).mp hAx ⟨⟨n, f⟩, h⟩).1 xs)

/-- Uniqueness from functionality: anything the graph relation relates to `xs` is the
extracted value. -/
theorem graphValue_unique (hAx : Sentenceω.Realize (graphAxioms F) M) {n : ℕ}
    (f : L.Functions n) (h : (⟨n, f⟩ : Σ n, L.Functions n) ∈ F) (xs : Fin n → M) (y : M)
    (hy : RelMap (L := graphLanguage L) (GraphRelation.graph f) (Fin.snoc xs y)) :
    y = graphValue hAx f xs :=
  (realize_graphFunctionality f).mp ((realize_graphAxioms_iff F).mp hAx ⟨⟨n, f⟩, h⟩).2
    xs y (graphValue hAx f xs) hy (graphValue_spec hAx f h xs)

/-- **The reconstructed `L`-structure**: functions from `graphValue`, base relations copied. -/
@[reducible] noncomputable def reconstructStructure (F : Set (Σ n, L.Functions n)) [Countable ↥F]
    (hAx : Sentenceω.Realize (graphAxioms F) M) : L.Structure M where
  funMap f xs := graphValue hAx f xs
  RelMap R xs := RelMap (L := graphLanguage L) (GraphRelation.base R) xs

/-- Base relations are copied directly — definitionally. -/
theorem reconstruct_relMap_base (hAx : Sentenceω.Realize (graphAxioms F) M) {n : ℕ}
    (R : L.Relations n) (v : Fin n → M) :
    (reconstructStructure F hAx).RelMap R v ↔
      RelMap (L := graphLanguage L) (GraphRelation.base R) v :=
  Iff.rfl

/-- For `f ∈ F`, the reconstructed `funMap` is characterized by the graph relation. -/
theorem reconstruct_funMap_graph_iff (hAx : Sentenceω.Realize (graphAxioms F) M) {n : ℕ}
    (f : L.Functions n) (h : (⟨n, f⟩ : Σ n, L.Functions n) ∈ F) (xs : Fin n → M) (y : M) :
    (reconstructStructure F hAx).funMap f xs = y ↔
      RelMap (L := graphLanguage L) (GraphRelation.graph f) (Fin.snoc xs y) := by
  constructor
  · rintro rfl
    exact graphValue_spec hAx f h xs
  · intro hy
    exact (graphValue_unique hAx f h xs y hy).symm

/-- Graph-expanding a reconstruction preserves the graph relations of `F`. -/
theorem graphExpansion_reconstruct_relMap_graph (hAx : Sentenceω.Realize (graphAxioms F) M)
    {n : ℕ} (f : L.Functions n) (h : (⟨n, f⟩ : Σ n, L.Functions n) ∈ F)
    (v : Fin (n + 1) → M) :
    (@graphExpansion L M (reconstructStructure F hAx)).RelMap (GraphRelation.graph f) v ↔
      RelMap (L := graphLanguage L) (GraphRelation.graph f) v := by
  rw [graphExpansion_relMap_graph]
  constructor
  · intro h'
    have hspec := graphValue_spec hAx f h (Fin.init v)
    rw [show graphValue hAx f (Fin.init v) = v (Fin.last n) from h'] at hspec
    rwa [Fin.snoc_init_self] at hspec
  · intro hR
    exact (graphValue_unique hAx f h (Fin.init v) (v (Fin.last n))
      (by rwa [Fin.snoc_init_self])).symm

/-- **The capstone** (consumer-shaped): for formulas whose function support lies in `F`, the
relationalized formula in the ambient graph structure realizes exactly as the original formula
in the reconstruction. The choice outside `F` never enters. -/
theorem realize_relationalize_reconstruct {α : Type}
    (hAx : Sentenceω.Realize (graphAxioms F) M) {n : ℕ} (φ : L.BoundedFormulaω α n)
    (hφ : φ.functionsIn ⊆ F) (v : α → M) (xs : Fin n → M) :
    (relationalizeFormula φ).Realize v xs ↔
      @BoundedFormulaω.Realize L M (reconstructStructure F hAx) α n φ v xs := by
  have hf : ∀ p ∈ (relationalizeFormula φ).functionsIn, ∀ x : Fin p.1 → M,
      @Structure.funMap (graphLanguage L) M ‹_› p.1 p.2 x =
        @Structure.funMap (graphLanguage L) M
          (@graphExpansion L M (reconstructStructure F hAx)) p.1 p.2 x := by
    intro p hp
    rw [functionsIn_relationalizeFormula] at hp
    exact absurd hp (Set.notMem_empty p)
  have hr : ∀ p ∈ (relationalizeFormula φ).relationsIn, ∀ x : Fin p.1 → M,
      (@Structure.RelMap (graphLanguage L) M ‹_› p.1 p.2 x ↔
        @Structure.RelMap (graphLanguage L) M
          (@graphExpansion L M (reconstructStructure F hAx)) p.1 p.2 x) := by
    intro p hp x
    rw [relationsIn_relationalizeFormula] at hp
    rcases hp with ⟨q, _, rfl⟩ | ⟨q, hq, rfl⟩
    · exact Iff.rfl
    · exact (graphExpansion_reconstruct_relMap_graph hAx q.2 (hφ hq) x).symm
  exact (BoundedFormulaω.realize_congr_symbolsIn _ _ (relationalizeFormula φ) hf hr v xs).trans
    (@realize_relationalizeFormula L α M (reconstructStructure F hAx) n φ v xs)

end Reconstruct

/-! ## Localized round-trip: reconstructing a graph expansion -/

section RoundTrip

variable {M : Type} [Nonempty M] [L.Structure M]
variable (F : Set (Σ n, L.Functions n)) [Countable ↥F]

/-- Reconstructing the graph expansion preserves all base relations — definitionally. -/
theorem reconstruct_graphExpansion_relMap {n : ℕ} (R : L.Relations n) (v : Fin n → M) :
    letI := graphExpansion L M
    ((reconstructStructure F (graphExpansion_realizes_graphAxioms F M)).RelMap R v ↔
      RelMap R v) :=
  Iff.rfl

/-- Reconstructing the graph expansion recovers `funMap` on every symbol of `F`. -/
theorem reconstruct_graphExpansion_funMap {n : ℕ} (f : L.Functions n)
    (h : (⟨n, f⟩ : Σ n, L.Functions n) ∈ F) (v : Fin n → M) :
    letI := graphExpansion L M
    ((reconstructStructure F (graphExpansion_realizes_graphAxioms F M)).funMap f v =
      funMap f v) := by
  let := graphExpansion L M
  refine (graphValue_unique (graphExpansion_realizes_graphAxioms F M) f h v (funMap f v)
    ?_).symm
  rw [graphExpansion_relMap_graph, Fin.init_snoc, Fin.snoc_last]

end RoundTrip

end FirstOrder.Language

end

end _Consolidated_015

-- Source: InfinitaryLogic.Methods.LocalEMSupport
section _Consolidated_016

/-!
# Shared generic support for the EM term-model constructions

Language-independent lemmas consumed by BOTH the original `skolemColim`-based EM term model
(`EMTermModel.lean`) and the countable local stack (`LocalEMFamily.lean` /
`LocalEMContext.lean`) — extracted here (2026-07-02) so the local stack does not have to import
`EMTermModel.lean`:

* two Mathlib-gap `Term` lemmas: `Term.varFinset_relabel` and
  `Term.realize_eq_of_eq_on_varFinset`;
* the **ordered-support rank** machinery `deepRank` (the 0-indexed position of an element in a
  finite `J`-support, in increasing order) with its inverse/monotonicity lemmas against
  `Finset.orderEmbOfFin`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

/-- The variables of a relabeled term are the image of the original variables (a Mathlib gap). -/
theorem Term.varFinset_relabel {L' : Language} {α β : Type} [DecidableEq α] [DecidableEq β]
    (g : α → β) (t : L'.Term α) : (t.relabel g).varFinset = t.varFinset.image g := by
  induction t with
  | var i => simp only [relabel, varFinset, Finset.image_singleton]
  | func f ts ih =>
    ext x
    simp only [Term.relabel, Term.varFinset, ih, Finset.mem_biUnion, Finset.mem_univ, true_and,
      Finset.mem_image]
    tauto

/-- A term's realization depends only on the assignment of the variables that actually appear (a
Mathlib gap). -/
theorem Term.realize_eq_of_eq_on_varFinset {L' : Language} {M' : Type} [L'.Structure M']
    {α : Type} [DecidableEq α] {v w : α → M'} :
    ∀ t : L'.Term α, (∀ x ∈ t.varFinset, v x = w x) → t.realize v = t.realize w := by
  intro t
  induction t with
  | var i => intro h; exact h i (by simp only [varFinset, Finset.mem_singleton])
  | func f ts ih =>
    intro h
    simp only [Term.realize]
    congr 1
    funext i
    exact ih i (fun x hx => h x (by
      simp only [Term.varFinset, Finset.mem_biUnion]
      exact ⟨i, Finset.mem_univ i, hx⟩))

/-! ### Ordered support (ranks) -/

variable (J : Type) [LinearOrder J]

/-- The **rank** of `j` in a finite support `S`: the number of support elements below it, i.e. its
0-indexed position in the increasing `J`-order. So a support `{j₀ < j₁ < …}` has ranks `0, 1, …`
and the deep interpretation sends it to `a_d, a_{d+1}, …` (a strictly-increasing deep tuple). -/
def deepRank (S : Finset J) (j : J) : ℕ := (S.filter (· < j)).card

/-- On the support, ranks strictly increase with `J`-order: the deep tuple is strictly increasing,
hence injective on the support. -/
theorem deepRank_lt_of_lt {S : Finset J} {j j' : J} (hj : j ∈ S) (hjj' : j < j') :
    deepRank J S j < deepRank J S j' := by
  apply Finset.card_lt_card
  refine ⟨fun x hx => ?_, fun hsub => ?_⟩
  · rw [Finset.mem_filter] at hx ⊢
    exact ⟨hx.1, lt_trans hx.2 hjj'⟩
  · exact absurd (Finset.mem_filter.mp (hsub (Finset.mem_filter.mpr ⟨hj, hjj'⟩))).2 (lt_irrefl j)

/-- The rank of the `i`-th support element (in increasing order) is `i`: the enumeration
`orderEmbOfFin` and the rank are mutually inverse. The elements of `S` strictly below the `i`-th
are exactly the first `i`. -/
theorem deepRank_orderEmbOfFin (S : Finset J) {k : ℕ} (h : S.card = k) (i : Fin k) :
    deepRank J S (S.orderEmbOfFin h i) = (i : ℕ) := by
  have step : S.filter (· < S.orderEmbOfFin h i)
      = (Finset.univ.filter (fun j : Fin k => j < i)).image (S.orderEmbOfFin h) := by
    conv_lhs => arg 2; rw [← Finset.image_orderEmbOfFin_univ S h]
    rw [Finset.filter_image]
    congr 1
    ext j
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, OrderEmbedding.lt_iff_lt]
  unfold deepRank
  rw [step, Finset.card_image_of_injective _ (S.orderEmbOfFin h).injective,
    Finset.filter_gt_eq_Iio, Fin.card_Iio]

/-- The rank of a support element is below the cardinality: a valid `Fin S.card` position. -/
theorem deepRank_lt_card {S : Finset J} {j : J} (hj : j ∈ S) : deepRank J S j < S.card := by
  have hmem : (j : J) ∈ Set.range (S.orderEmbOfFin rfl) := by
    rw [Finset.range_orderEmbOfFin S rfl]; exact hj
  obtain ⟨i, rfl⟩ := hmem
  rw [deepRank_orderEmbOfFin]; exact i.2

/-- The enumeration recovers a support element from its rank: `orderEmbOfFin` at position
`deepRank S j` is `j`, for `j ∈ S`. -/
theorem orderEmbOfFin_deepRank (S : Finset J) {k : ℕ} (h : S.card = k) {j : J} (hj : j ∈ S)
    (hlt : deepRank J S j < k) : S.orderEmbOfFin h ⟨deepRank J S j, hlt⟩ = j := by
  have hmem : (j : J) ∈ Set.range (S.orderEmbOfFin h) := by
    rw [Finset.range_orderEmbOfFin S h]; exact hj
  obtain ⟨i, rfl⟩ := hmem
  congr 1
  exact Fin.ext (deepRank_orderEmbOfFin J S h i)

end FirstOrder.Language

end

end _Consolidated_016

-- Source: InfinitaryLogic.Methods.LopezEscobar.WitnessLang
section _Consolidated_017

/-!
# The functional witness language (issue #10, Unit 1 part 1)

Marker's `τ*` (Lemma 4.23), as a functional language per audit v2 (D4, graph-translation
route): a constant `c`, unary functions `s, f, g`, and a `2n`-ary tree relation at every
`n` — **including `tree 0`** (the nullary `S₀`; Marker starts at positive lengths, but
admitting level `0` lets the path sentence assert it while the pinning sentence of a
branchless tree refutes it, so the empty analytic set yields an inconsistent PC sentence
with no special case).

Contents: the language with explicit countability instances for both symbol sigma-types;
**actual numeral terms** `numTerm n` (`c`, `s c`, `s (s c)`, …) with their map-language,
occurrence, and realization lemmas; the common tagged language
`KLang L = L.sum (WitnessLang.sum WitnessLang)` with named embeddings for the base, left
witness, and right witness symbols; the tagged symbol-image sets; and their pairwise
disjointness (the combinatorial half of the Unit-1 occurrence gate).

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder

/-- Function symbols of the witness language: the zero `c` and the unary `s, f, g`. -/
inductive WitnessFun : ℕ → Type
  | c : WitnessFun 0
  | s : WitnessFun 1
  | f : WitnessFun 1
  | g : WitnessFun 1

/-- Relation symbols of the witness language: one `2n`-ary tree relation at every level,
including the nullary `tree 0`. -/
inductive WitnessRel : ℕ → Type
  | tree (n : ℕ) : WitnessRel (2 * n)

/-- **The functional witness language** (Marker's `τ*`, audit v2 D4). -/
def WitnessLang : Language.{0, 0} where
  Functions := WitnessFun
  Relations := WitnessRel

instance : Countable (Σ n, WitnessLang.Functions n) := by
  refine Function.Injective.countable (f := fun p : Σ n, WitnessLang.Functions n =>
    (match p with
      | ⟨_, .c⟩ => 0
      | ⟨_, .s⟩ => 1
      | ⟨_, .f⟩ => 2
      | ⟨_, .g⟩ => 3 : ℕ)) ?_
  rintro ⟨_, x⟩ ⟨_, y⟩ h
  cases x <;> cases y <;> simp_all

instance : Countable (Σ n, WitnessLang.Relations n) := by
  refine Function.Injective.countable (f := fun p : Σ n, WitnessLang.Relations n =>
    (match p with | ⟨_, .tree n⟩ => n : ℕ)) ?_
  rintro ⟨_, ⟨m⟩⟩ ⟨_, ⟨n⟩⟩ h
  simp only at h
  subst h
  rfl

/-! ## Numeral terms -/

variable {α : Type}

/-- **The numeral terms**: `numTerm 0 = c`, `numTerm (n+1) = s (numTerm n)`. -/
def numTerm (α : Type) : ℕ → WitnessLang.Term α
  | 0 => Term.func WitnessFun.c Fin.elim0
  | n + 1 => Term.func WitnessFun.s ![numTerm α n]

/-- The numeral terms mention only `c` and `s`. -/
theorem functionsIn_numTerm (n : ℕ) :
    (numTerm α n).functionsIn ⊆
      {(⟨0, WitnessFun.c⟩ : Σ k, WitnessLang.Functions k), ⟨1, WitnessFun.s⟩} := by
  induction n with
  | zero =>
    intro p hp
    rcases hp with rfl | hp
    · exact Set.mem_insert _ _
    · exact absurd hp (by simp)
  | succ n ih =>
    intro p hp
    rcases hp with rfl | hp
    · exact Set.mem_insert_of_mem _ rfl
    · obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hp
      rw [Fin.eq_zero i] at hi
      exact ih hi

/-- Map-language commutation, zero case. -/
theorem onTerm_numTerm_zero {L' : Language.{0, 0}} (φ : WitnessLang →ᴸ L') :
    φ.onTerm (numTerm α 0) = Term.func (φ.onFunction WitnessFun.c) Fin.elim0 := by
  simp only [numTerm, LHom.onTerm]
  congr 1
  funext i
  exact i.elim0

/-- Map-language commutation, successor case. -/
theorem onTerm_numTerm_succ {L' : Language.{0, 0}} (φ : WitnessLang →ᴸ L') (n : ℕ) :
    φ.onTerm (numTerm α (n + 1)) =
      Term.func (φ.onFunction WitnessFun.s) ![φ.onTerm (numTerm α n)] := by
  simp only [numTerm, LHom.onTerm]
  congr 1
  funext i
  rw [Fin.eq_zero i]
  simp only [Matrix.cons_val_zero]

/-- Realization of the numeral terms: the `n`-fold `s`-iterate of `c`. -/
theorem realize_numTerm {M : Type*} [inst : WitnessLang.Structure M] (v : α → M) (n : ℕ) :
    (numTerm α n).realize v =
      (fun x => @Structure.funMap WitnessLang M inst 1 WitnessFun.s ![x])^[n]
        (@Structure.funMap WitnessLang M inst 0 WitnessFun.c (Fin.elim0 : Fin 0 → M)) := by
  induction n with
  | zero =>
    simp only [numTerm, Term.realize, Function.iterate_zero, id_eq]
    congr 1
    funext i
    exact i.elim0
  | succ n ih =>
    simp only [numTerm, Term.realize, Function.iterate_succ_apply', ← ih]
    congr 1
    funext i
    rw [Fin.eq_zero i]
    simp only [Matrix.cons_val_zero]

/-! ## The common tagged language and its named embeddings -/

/-- **The common tagged language**: the base plus two tagged witness copies. -/
abbrev KLang (L : Language.{0, 0}) : Language.{0, 0} :=
  L.sum (WitnessLang.sum WitnessLang)

variable (L : Language.{0, 0})

/-- The base-symbol embedding. -/
def baseEmb : L →ᴸ KLang L := LHom.sumInl

/-- The left-witness embedding. -/
def leftWitnessEmb : WitnessLang →ᴸ KLang L := LHom.sumInr.comp LHom.sumInl

/-- The right-witness embedding. -/
def rightWitnessEmb : WitnessLang →ᴸ KLang L := LHom.sumInr.comp LHom.sumInr

/-! ## Tagged symbol-image sets and their disjointness -/

/-- Base function symbols inside `KLang L`. -/
def baseFuns : Set (Σ n, (KLang L).Functions n) :=
  Set.range fun p : Σ n, L.Functions n => ⟨p.1, (baseEmb L).onFunction p.2⟩

/-- Base relation symbols inside `KLang L`. -/
def baseRels : Set (Σ n, (KLang L).Relations n) :=
  Set.range fun p : Σ n, L.Relations n => ⟨p.1, (baseEmb L).onRelation p.2⟩

/-- Left-witness function symbols inside `KLang L`. -/
def leftFuns : Set (Σ n, (KLang L).Functions n) :=
  Set.range fun p : Σ n, WitnessLang.Functions n => ⟨p.1, (leftWitnessEmb L).onFunction p.2⟩

/-- Left-witness relation symbols inside `KLang L`. -/
def leftRels : Set (Σ n, (KLang L).Relations n) :=
  Set.range fun p : Σ n, WitnessLang.Relations n => ⟨p.1, (leftWitnessEmb L).onRelation p.2⟩

/-- Right-witness function symbols inside `KLang L`. -/
def rightFuns : Set (Σ n, (KLang L).Functions n) :=
  Set.range fun p : Σ n, WitnessLang.Functions n => ⟨p.1, (rightWitnessEmb L).onFunction p.2⟩

/-- Right-witness relation symbols inside `KLang L`. -/
def rightRels : Set (Σ n, (KLang L).Relations n) :=
  Set.range fun p : Σ n, WitnessLang.Relations n => ⟨p.1, (rightWitnessEmb L).onRelation p.2⟩

/-- Two tagged sigma-image ranges with pointwise-clashing tags are disjoint. -/
private theorem range_tag_disjoint {γ δ₁ δ₂ : ℕ → Type}
    {j₁ : ∀ n, δ₁ n → γ n} {j₂ : ∀ n, δ₂ n → γ n}
    (hne : ∀ n (a : δ₁ n) (b : δ₂ n), j₁ n a ≠ j₂ n b) :
    (Set.range fun p : Σ n, δ₁ n => (⟨p.1, j₁ p.1 p.2⟩ : Σ n, γ n)) ∩
      (Set.range fun p : Σ n, δ₂ n => ⟨p.1, j₂ p.1 p.2⟩) = ∅ := by
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨⟨⟨np, ap⟩, hp⟩, ⟨⟨nq, aq⟩, hq⟩⟩
  rw [← hq] at hp
  obtain ⟨rfl, h2⟩ := Sigma.mk.inj_iff.mp hp
  rw [heq_eq_eq] at h2
  exact hne _ _ _ h2

/-- **Left/right witness function symbols are disjoint.** -/
theorem leftFuns_inter_rightFuns : leftFuns L ∩ rightFuns L = ∅ :=
  range_tag_disjoint fun _ _ _ h => Sum.inl_ne_inr (Sum.inr_injective h)

/-- **Left/right witness relation symbols are disjoint.** -/
theorem leftRels_inter_rightRels : leftRels L ∩ rightRels L = ∅ :=
  range_tag_disjoint fun _ _ _ h => Sum.inl_ne_inr (Sum.inr_injective h)

/-- Base and left-witness function symbols are disjoint (likewise below for the right copy,
by the same `Sum.inl`/`Sum.inr` clash). -/
theorem baseFuns_inter_leftFuns : baseFuns L ∩ leftFuns L = ∅ :=
  range_tag_disjoint fun _ _ _ h => Sum.inl_ne_inr h

theorem baseRels_inter_leftRels : baseRels L ∩ leftRels L = ∅ :=
  range_tag_disjoint fun _ _ _ h => Sum.inl_ne_inr h

theorem baseFuns_inter_rightFuns : baseFuns L ∩ rightFuns L = ∅ :=
  range_tag_disjoint fun _ _ _ h => Sum.inl_ne_inr h

theorem baseRels_inter_rightRels : baseRels L ∩ rightRels L = ∅ :=
  range_tag_disjoint fun _ _ _ h => Sum.inl_ne_inr h

end FirstOrder.Language

end

end _Consolidated_017

-- Source: InfinitaryLogic.Methods.LopezEscobar.FunctionalTheta
section _Consolidated_018

/-!
# The functional Θ: syntax and semantics (issue #10, Unit 2a)

Marker's Lemma-4.23 sentence over the two-sorted mid-language `MidLang L = L.sum WitnessLang`
(one witness copy; Unit 2b maps it into the tagged `KLang` per side), with the audit's
Unit-2 revision: a **default-coordinate clause** absent from Marker's bijective-pairing
presentation.  Without it the `f`-sequence could carry arbitrary bits at coordinates
outside `range queryEmbedding` while Unit 0's `queryCode` fixes those coordinates to
`false`, and a path through `T` would not correspond to the base reduct's query code.

The six clauses:

1. `omegaAxioms` — `(c, s)` enumerate the carrier as `(ℕ, 0, succ)`: `s` injective, `c` not
   a successor, and every element is a numeral (countable disjunction);
2. `bitAxiom` — every `f(x)` equals `c` or `s(c)`;
3. `codeAxiom` — for every query `q`, `R(numerals of q) ↔ f(numeral (queryEmbedding q)) = s(c)`;
4. `defaultAxiom` — `f(numeral n) = c` for every `n ∉ range queryEmbedding`;
5. `treeDiagram T` — every `tree n` pinned at all numeral tuples according to `T n`
   (classically: atom if the node is in `T`, its negation otherwise), including `n = 0`;
6. `pathAxiom` — every prefix formed from `f` and `g` satisfies `tree n`, including `tree 0`.

Exports: per-clause realization lemmas; `numMap_bijective` (clause 1 gives a bijective
numeral map); `fBit_eq_queryCode` (clauses 1–4 identify the `f`-bit sequence **exactly**
with `queryCode` of the base-reduct code `pulledCode`); the tree pinning as an **iff**
(`realize_treeDiagram`); and the bundled `functionalTheta T`.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure Set

/-- The two-sorted mid-language: the base plus one witness copy. -/
abbrev MidLang (L : Language.{0, 0}) : Language.{0, 0} := L.sum WitnessLang

variable {L : Language.{0, 0}}

/-! ## Terms -/

variable (L) in
/-- Numeral terms in the mid-language: `c`, `s c`, `s (s c)`, …. -/
def mNum (α : Type) : ℕ → (MidLang L).Term α
  | 0 => Term.func (Sum.inr WitnessFun.c) Fin.elim0
  | n + 1 => Term.func (Sum.inr WitnessFun.s) ![mNum α n]

variable (L) in
/-- `f` applied to a term. -/
def mF {α : Type} (t : (MidLang L).Term α) : (MidLang L).Term α :=
  Term.func (Sum.inr WitnessFun.f) ![t]

variable (L) in
/-- `g` applied to a term. -/
def mG {α : Type} (t : (MidLang L).Term α) : (MidLang L).Term α :=
  Term.func (Sum.inr WitnessFun.g) ![t]

/-! ## Semantic shorthands (the language argument is explicit throughout — it is not
inferable from the carrier) -/

section Maps

variable (L) (M : Type) [inst : (MidLang L).Structure M]

/-- The interpreted successor. -/
def sMap (x : M) : M := @Structure.funMap (MidLang L) M inst 1 (Sum.inr WitnessFun.s) ![x]

/-- The interpreted `f`. -/
def fMap (x : M) : M := @Structure.funMap (MidLang L) M inst 1 (Sum.inr WitnessFun.f) ![x]

/-- The interpreted `g`. -/
def gMap (x : M) : M := @Structure.funMap (MidLang L) M inst 1 (Sum.inr WitnessFun.g) ![x]

/-- The numeral map `ℕ → M`. -/
def numMap : ℕ → M
  | 0 => @Structure.funMap (MidLang L) M inst 0 (Sum.inr WitnessFun.c) Fin.elim0
  | n + 1 => sMap L M (numMap n)

end Maps

section Semantics

variable {M : Type} [inst : (MidLang L).Structure M]

/-- One-argument application terms realize through `![·]`. -/
private theorem realize_app1 {α : Type} (f : (MidLang L).Functions 1)
    (t : (MidLang L).Term α) (v : α → M) :
    (Term.func f ![t]).realize v = Structure.funMap f ![t.realize v] := by
  show Structure.funMap f _ = _
  congr 1
  funext i
  rw [Fin.eq_zero i]
  simp only [Matrix.cons_val_zero]

/-- Successor applications realize to `sMap`.

Stated with the symbol `Sum.inr WitnessFun.s` baked in rather than via the generic
`realize_app1`: the goal's copy of that symbol carries the type `L.Functions 1 ⊕
WitnessLang.Functions 1`, which `rw`/`simp` cannot assign to `realize_app1`'s
`?f : (MidLang L).Functions 1` at `implicit` transparency. Spelling it the same way here makes
the match syntactic. -/
private theorem realize_s_app {α : Type} (t : (MidLang L).Term α) (v : α → M) :
    (Term.func (Sum.inr WitnessFun.s) ![t]).realize v = sMap L M (t.realize v) :=
  realize_app1 _ t v

/-- Numeral terms realize to the numeral map, under any assignment. -/
@[simp] theorem realize_mNum {α : Type} (v : α → M) (n : ℕ) :
    (mNum L α n).realize v = numMap L M n := by
  induction n with
  | zero =>
    show Structure.funMap _ _ = _
    congr 1
    funext i
    exact i.elim0
  | succ n ih =>
    exact (realize_app1 _ _ _).trans (congrArg (fun x => sMap L M x) ih)

@[simp] theorem realize_mF {α : Type} (t : (MidLang L).Term α) (v : α → M) :
    (mF L t).realize v = fMap L M (t.realize v) :=
  realize_app1 _ t v

@[simp] theorem realize_mG {α : Type} (t : (MidLang L).Term α) (v : α → M) :
    (mG L t).realize v = gMap L M (t.realize v) :=
  realize_app1 _ t v

private theorem realize_var_block {k : ℕ} (ws : Fin k → M) (j : Fin k) :
    Term.realize (Sum.elim (Empty.elim : Empty → M) (Fin.append Fin.elim0 ws))
      (Term.var (Sum.inr (Fin.natAdd 0 j)) : (MidLang L).Term (Empty ⊕ Fin (0 + k))) =
      ws j := by
  show Fin.append Fin.elim0 ws (Fin.natAdd 0 j) = ws j
  exact Fin.append_right _ _ j

end Semantics

/-! ## Clause 1: the ω-axioms -/

variable (L) in
/-- **Clause 1** (`omegaAxioms`): `s` is injective, `c` is not a successor, and every
element is a numeral.  Together: the numeral map is a bijection `ℕ ≃ carrier`. -/
noncomputable def omegaAxioms : (MidLang L).Sentenceω :=
  (BoundedFormulaω.forallBlock (k := 2)
    ((BoundedFormulaω.equal
        (Term.func (Sum.inr WitnessFun.s) ![Term.var (Sum.inr (Fin.natAdd 0 0))])
        (Term.func (Sum.inr WitnessFun.s) ![Term.var (Sum.inr (Fin.natAdd 0 1))])).imp
      (BoundedFormulaω.equal (Term.var (Sum.inr (Fin.natAdd 0 0)))
        (Term.var (Sum.inr (Fin.natAdd 0 1)))))).and
  ((BoundedFormulaω.forallBlock (k := 1)
    ((BoundedFormulaω.equal
        (Term.func (Sum.inr WitnessFun.s) ![Term.var (Sum.inr (Fin.natAdd 0 0))])
        (mNum L _ 0)).not)).and
  (BoundedFormulaω.forallBlock (k := 1)
    (BoundedFormulaω.iSup fun i =>
      BoundedFormulaω.equal (mNum L _ i) (Term.var (Sum.inr (Fin.natAdd 0 0))))))

section Semantics

variable {M : Type} [inst : (MidLang L).Structure M]

/-- Clause-1 realization: injectivity, non-successorhood of `c`, numeral surjectivity. -/
theorem realize_omegaAxioms :
    Sentenceω.Realize (omegaAxioms L) M ↔
      (Function.Injective (sMap L M) ∧
        (∀ x : M, sMap L M x ≠ numMap L M 0) ∧
        Function.Surjective (numMap L M)) := by
  show BoundedFormulaω.Realize _ _ _ ↔ _
  rw [omegaAxioms, BoundedFormulaω.realize_and, BoundedFormulaω.realize_and,
    BoundedFormulaω.realize_forallBlock, BoundedFormulaω.realize_forallBlock,
    BoundedFormulaω.realize_forallBlock]
  constructor
  · rintro ⟨hinj, hne, hsurj⟩
    refine ⟨fun x y hxy => ?_, fun x hx => ?_, fun x => ?_⟩
    · have h := hinj ![x, y]
      rw [BoundedFormulaω.realize_imp, BoundedFormulaω.realize_equal,
        BoundedFormulaω.realize_equal] at h
      simp only [realize_s_app,
        ] at h
      exact h hxy
    · have h := hne ![x]
      rw [BoundedFormulaω.realize_not, BoundedFormulaω.realize_equal] at h
      simp only [realize_s_app, realize_mNum] at h
      exact h hx
    · have h := hsurj ![x]
      rw [BoundedFormulaω.realize_iSup] at h
      obtain ⟨i, hi⟩ := h
      rw [BoundedFormulaω.realize_equal] at hi
      simp only [realize_mNum] at hi
      exact ⟨i, hi⟩
  · rintro ⟨hinj, hne, hsurj⟩
    refine ⟨fun ws => ?_, fun ws => ?_, fun ws => ?_⟩
    · rw [BoundedFormulaω.realize_imp, BoundedFormulaω.realize_equal,
        BoundedFormulaω.realize_equal]
      simp only [realize_s_app]
      exact fun h => hinj h
    · rw [BoundedFormulaω.realize_not, BoundedFormulaω.realize_equal]
      simp only [realize_s_app, realize_mNum]
      exact hne (ws 0)
    · rw [BoundedFormulaω.realize_iSup]
      obtain ⟨i, hi⟩ := hsurj (ws 0)
      refine ⟨i, ?_⟩
      rw [BoundedFormulaω.realize_equal]
      simp only [realize_mNum]
      exact hi

/-- **Clause 1 export**: the numeral map of a model of `omegaAxioms` is bijective. -/
theorem numMap_bijective (h : Sentenceω.Realize (omegaAxioms L) M) :
    Function.Bijective (numMap L M) := by
  rw [realize_omegaAxioms] at h
  obtain ⟨hinj, hne, hsurj⟩ := h
  refine ⟨?_, hsurj⟩
  have key : ∀ i j : ℕ, numMap L M i = numMap L M j → i = j := by
    intro i
    induction i with
    | zero =>
      intro j hj
      cases j with
      | zero => rfl
      | succ j => exact absurd hj.symm (hne _)
    | succ i ih =>
      intro j hj
      cases j with
      | zero => exact absurd hj (hne _)
      | succ j => exact congrArg Nat.succ (ih j (hinj hj))
  exact fun i j => key i j

end Semantics

/-! ## Clause 2: the bit axiom -/

variable (L) in
/-- **Clause 2** (`bitAxiom`): every `f`-value is `c` or `s(c)`. -/
noncomputable def bitAxiom : (MidLang L).Sentenceω :=
  BoundedFormulaω.forallBlock (k := 1)
    ((BoundedFormulaω.equal (mF L (Term.var (Sum.inr (Fin.natAdd 0 0)))) (mNum L _ 0)) ⊔
      (BoundedFormulaω.equal (mF L (Term.var (Sum.inr (Fin.natAdd 0 0)))) (mNum L _ 1)))

theorem realize_bitAxiom {M : Type} [inst : (MidLang L).Structure M] :
    Sentenceω.Realize (bitAxiom L) M ↔
      ∀ x : M, fMap L M x = numMap L M 0 ∨ fMap L M x = numMap L M 1 := by
  show BoundedFormulaω.Realize _ _ _ ↔ _
  rw [bitAxiom, BoundedFormulaω.realize_forallBlock]
  -- the sentence semantics supplies the empty tuple as `default` rather than `Fin.elim0`; the two
  -- are definitionally equal, so `realize_var_block` still proves the evaluation, but only after
  -- the equality is stated in the shape the goal actually has
  have hvar : ∀ ws : Fin 1 → M,
      Term.realize (Sum.elim (Empty.elim : Empty → M) (Fin.append default ws))
        (Term.var (Sum.inr (Fin.natAdd 0 0)) : (MidLang L).Term (Empty ⊕ Fin (0 + 1))) = ws 0 :=
    fun ws => realize_var_block ws 0
  constructor
  · intro h x
    have hx := h ![x]
    rw [BoundedFormulaω.realize_sup, BoundedFormulaω.realize_equal,
      BoundedFormulaω.realize_equal] at hx
    simpa only [realize_mF, hvar, realize_mNum, Matrix.cons_val_zero] using hx
  · intro h ws
    rw [BoundedFormulaω.realize_sup, BoundedFormulaω.realize_equal,
      BoundedFormulaω.realize_equal]
    simpa only [realize_mF, hvar, realize_mNum] using h (ws 0)

/-! ## Clauses 3 and 4: code and default -/

variable (L) in
/-- **Clause 3** (`codeAxiom`): for every query `q = (R, v)`,
`R(numerals of v) ↔ f(numeral (queryEmbedding q)) = s(c)`. -/
noncomputable def codeAxiom [Countable (Σ l, L.Relations l)] : (MidLang L).Sentenceω :=
  letI : Encodable (RelQuery L) := queryEncodable
  BoundedFormulaω.einf fun q : RelQuery L =>
    (BoundedFormulaω.rel (Sum.inl q.1.2 : (MidLang L).Relations q.1.1)
        (fun i => mNum L _ (q.2 i))).iff
      (BoundedFormulaω.equal (mF L (mNum L _ (queryEmbedding (L := L) q))) (mNum L _ 1))

theorem realize_codeAxiom [Countable (Σ l, L.Relations l)]
    {M : Type} [inst : (MidLang L).Structure M] :
    Sentenceω.Realize (codeAxiom L) M ↔
      ∀ q : RelQuery L,
        (@Structure.RelMap (MidLang L) M inst q.1.1 (Sum.inl q.1.2)
            (fun i => numMap L M (q.2 i)) ↔
          fMap L M (numMap L M (queryEmbedding (L := L) q)) = numMap L M 1) := by
  let : Encodable (RelQuery L) := queryEncodable
  show BoundedFormulaω.Realize _ _ _ ↔ _
  rw [codeAxiom, BoundedFormulaω.realize_einf]
  refine forall_congr' fun q => ?_
  rw [BoundedFormulaω.realize_iff]
  refine iff_congr (Iff.of_eq (congrArg
    (@Structure.RelMap (MidLang L) M inst q.1.1 (Sum.inl q.1.2)) ?_)) ?_
  · funext i
    exact realize_mNum _ _
  · rw [BoundedFormulaω.realize_equal]
    simp only [realize_mNum, realize_mF]

variable (L) in
/-- **Clause 4** (`defaultAxiom`, the audit's Unit-2 addition): `f(numeral n) = c` at every
coordinate outside the query embedding's range — matching Unit 0's `queryCode` default. -/
noncomputable def defaultAxiom [Countable (Σ l, L.Relations l)] : (MidLang L).Sentenceω :=
  letI : Encodable {n : ℕ // n ∉ Set.range (queryEmbedding (L := L))} :=
    Encodable.ofCountable _
  BoundedFormulaω.einf fun p : {n : ℕ // n ∉ Set.range (queryEmbedding (L := L))} =>
    BoundedFormulaω.equal (mF L (mNum L _ p.1)) (mNum L _ 0)

theorem realize_defaultAxiom [Countable (Σ l, L.Relations l)]
    {M : Type} [inst : (MidLang L).Structure M] :
    Sentenceω.Realize (defaultAxiom L) M ↔
      ∀ n ∉ Set.range (queryEmbedding (L := L)),
        fMap L M (numMap L M n) = numMap L M 0 := by
  let : Encodable {n : ℕ // n ∉ Set.range (queryEmbedding (L := L))} :=
    Encodable.ofCountable _
  show BoundedFormulaω.Realize _ _ _ ↔ _
  rw [defaultAxiom, BoundedFormulaω.realize_einf]
  constructor
  · intro h n hn
    have hp := h ⟨n, hn⟩
    rw [BoundedFormulaω.realize_equal] at hp
    simpa only [realize_mF, realize_mNum] using hp
  · intro h p
    rw [BoundedFormulaω.realize_equal]
    simpa only [realize_mF, realize_mNum] using h p.1 p.2

/-! ## Clause 5: the tree diagram -/

variable (L) in
/-- The tree atom at level `n`: `tree n` applied to the bit-numerals of `σ` followed by the
numerals of `τ`. -/
def treeAtom (n : ℕ) (σ : Fin n → Bool) (τ : Fin n → ℕ) : (MidLang L).Sentenceω :=
  BoundedFormulaω.rel (Sum.inr (WitnessRel.tree n) : (MidLang L).Relations (2 * n))
    (fun i : Fin (2 * n) =>
      if h : (i : ℕ) < n then mNum L _ (cond (σ ⟨i, h⟩) 1 0)
      else mNum L _ (τ ⟨(i : ℕ) - n, by omega⟩))

variable (L) in
/-- The semantic tuple of a tree atom. -/
def treeTuple (M : Type) [inst : (MidLang L).Structure M] (n : ℕ)
    (σ : Fin n → Bool) (τ : Fin n → ℕ) : Fin (2 * n) → M :=
  fun i =>
    if h : (i : ℕ) < n then numMap L M (cond (σ ⟨i, h⟩) 1 0)
    else numMap L M (τ ⟨(i : ℕ) - n, by omega⟩)

theorem realize_treeAtom {M : Type} [inst : (MidLang L).Structure M] (n : ℕ)
    (σ : Fin n → Bool) (τ : Fin n → ℕ) :
    Sentenceω.Realize (treeAtom L n σ τ) M ↔
      @Structure.RelMap (MidLang L) M inst (2 * n) (Sum.inr (WitnessRel.tree n))
        (treeTuple L M n σ τ) := by
  show BoundedFormulaω.Realize _ _ _ ↔ _
  rw [treeAtom]
  refine Iff.of_eq (congrArg
    (@Structure.RelMap (MidLang L) M inst (2 * n) (Sum.inr (WitnessRel.tree n))) ?_)
  funext i
  by_cases h : (i : ℕ) < n
  · simp only [treeTuple, dite_eq_left h, realize_mNum]
  · simp only [treeTuple, dite_eq_right h, realize_mNum]

variable (L) in
open Classical in
/-- **Clause 5** (`treeDiagram`): every `tree n` pinned at all numeral tuples according to
`T n` — the atom when the node is in `T n`, its negation otherwise — including `n = 0`. -/
noncomputable def treeDiagram (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) :
    (MidLang L).Sentenceω :=
  letI : Encodable (Σ n, (Fin n → Bool) × (Fin n → ℕ)) := Encodable.ofCountable _
  BoundedFormulaω.einf fun p : Σ n, (Fin n → Bool) × (Fin n → ℕ) =>
    if (p.2.1, p.2.2) ∈ T p.1 then treeAtom L p.1 p.2.1 p.2.2
    else (treeAtom L p.1 p.2.1 p.2.2).not

/-- Clause-5 realization — **an iff, not merely preservation**: the interpreted `tree n`
holds at a numeral tuple exactly when the node is in `T n`. -/
theorem realize_treeDiagram {M : Type} [inst : (MidLang L).Structure M]
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) :
    Sentenceω.Realize (treeDiagram L T) M ↔
      ∀ (n : ℕ) (σ : Fin n → Bool) (τ : Fin n → ℕ),
        (@Structure.RelMap (MidLang L) M inst (2 * n) (Sum.inr (WitnessRel.tree n))
            (treeTuple L M n σ τ) ↔ (σ, τ) ∈ T n) := by
  classical
  let : Encodable (Σ n, (Fin n → Bool) × (Fin n → ℕ)) := Encodable.ofCountable _
  show BoundedFormulaω.Realize _ _ _ ↔ _
  rw [treeDiagram, BoundedFormulaω.realize_einf]
  constructor
  · intro h n σ τ
    have hp := h ⟨n, σ, τ⟩
    by_cases hmem : (σ, τ) ∈ T n
    · rw [ite_eq_left hmem] at hp
      exact ⟨fun _ => hmem, fun _ => (realize_treeAtom (L := L) n σ τ).mp hp⟩
    · rw [ite_eq_right hmem, BoundedFormulaω.realize_not] at hp
      exact ⟨fun hR => absurd ((realize_treeAtom (L := L) n σ τ).mpr hR) hp,
        fun hmem' => absurd hmem' hmem⟩
  · intro h p
    by_cases hmem : (p.2.1, p.2.2) ∈ T p.1
    · rw [ite_eq_left hmem]
      exact (realize_treeAtom (L := L) p.1 p.2.1 p.2.2).mpr ((h p.1 p.2.1 p.2.2).mpr hmem)
    · rw [ite_eq_right hmem, BoundedFormulaω.realize_not]
      exact fun hreal =>
        hmem ((h p.1 p.2.1 p.2.2).mp ((realize_treeAtom (L := L) p.1 p.2.1 p.2.2).mp hreal))

/-! ## Clause 6: the path axiom -/

variable (L) in
/-- **Clause 6** (`pathAxiom`): for every `n` — including `0` — the length-`n` prefixes of
`f` and `g` along the numerals satisfy `tree n`. -/
def pathAxiom : (MidLang L).Sentenceω :=
  BoundedFormulaω.iInf fun n =>
    BoundedFormulaω.rel (Sum.inr (WitnessRel.tree n) : (MidLang L).Relations (2 * n))
      (fun i : Fin (2 * n) =>
        if (i : ℕ) < n then mF L (mNum L _ (i : ℕ))
        else mG L (mNum L _ ((i : ℕ) - n)))

variable (L) in
/-- The semantic path tuple at level `n`. -/
def pathTuple (M : Type) [inst : (MidLang L).Structure M] (n : ℕ) : Fin (2 * n) → M :=
  fun i =>
    if (i : ℕ) < n then fMap L M (numMap L M (i : ℕ))
    else gMap L M (numMap L M ((i : ℕ) - n))

theorem realize_pathAxiom {M : Type} [inst : (MidLang L).Structure M] :
    Sentenceω.Realize (pathAxiom L) M ↔
      ∀ n : ℕ, @Structure.RelMap (MidLang L) M inst (2 * n) (Sum.inr (WitnessRel.tree n))
        (pathTuple L M n) := by
  show BoundedFormulaω.Realize _ _ _ ↔ _
  rw [pathAxiom, BoundedFormulaω.realize_iInf]
  refine forall_congr' fun n => ?_
  refine Iff.of_eq (congrArg
    (@Structure.RelMap (MidLang L) M inst (2 * n) (Sum.inr (WitnessRel.tree n))) ?_)
  funext i
  by_cases h : (i : ℕ) < n
  · simp only [pathTuple, ite_eq_left h, realize_mF, realize_mNum]
  · simp only [pathTuple, ite_eq_right h, realize_mG, realize_mNum]

/-! ## The pulled-back code and the bit-sequence identification -/

variable (L) in
open Classical in
/-- The base-reduct code of a mid-language structure, pulled back along the numeral map:
the query `q` holds iff the base relation holds at the corresponding numerals. -/
noncomputable def pulledCode (M : Type) [inst : (MidLang L).Structure M] :
    StructureSpace L :=
  fun q =>
    if @Structure.RelMap (MidLang L) M inst q.1.1 (Sum.inl q.1.2)
        (fun i => numMap L M (q.2 i)) then true else false

theorem pulledCode_eq_true (M : Type) [inst : (MidLang L).Structure M] (q : RelQuery L) :
    pulledCode L M q = true ↔
      @Structure.RelMap (MidLang L) M inst q.1.1 (Sum.inl q.1.2)
        (fun i => numMap L M (q.2 i)) := by
  classical
  simp only [pulledCode]
  by_cases h : @Structure.RelMap (MidLang L) M inst q.1.1 (Sum.inl q.1.2)
      (fun i => numMap L M (q.2 i)) <;> simp [h]

/-- **The bit-sequence identification** (clauses 1, 3, 4): the `f`-bit at numeral `n` is
`1` exactly when `queryCode` of the pulled-back base code is `true` at `n`. -/
theorem fBit_eq_queryCode [Countable (Σ l, L.Relations l)]
    {M : Type} [inst : (MidLang L).Structure M]
    (homega : Sentenceω.Realize (omegaAxioms L) M)
    (hcode : Sentenceω.Realize (codeAxiom L) M)
    (hdefault : Sentenceω.Realize (defaultAxiom L) M) (n : ℕ) :
    fMap L M (numMap L M n) = numMap L M 1 ↔
      queryCode (pulledCode L M) n = true := by
  classical
  by_cases hn : ∃ q, queryEmbedding (L := L) q = n
  · obtain ⟨q, rfl⟩ := hn
    rw [queryCode_embedding]
    have hq := (realize_codeAxiom.mp hcode) q
    rw [← hq]
    simp only [pulledCode]
    by_cases hR : @Structure.RelMap (MidLang L) M inst q.1.1 (Sum.inl q.1.2)
        (fun i => numMap L M (q.2 i))
    · simp only [hR, ↓reduceIte]
    · simp only [hR, ↓reduceIte, Bool.false_eq_true]
  · have hout : n ∉ Set.range (queryEmbedding (L := L)) := hn
    rw [queryCode_of_notMem_range _ hout]
    rw [(realize_defaultAxiom.mp hdefault) n hout]
    have hinj := (numMap_bijective homega).1
    simp only [Bool.false_eq_true, iff_false]
    intro h01
    exact absurd (hinj h01) (by omega)

/-! ## The bundle -/

variable (L) in
/-- **The functional Θ** over the mid-language: all six clauses. -/
noncomputable def functionalTheta [Countable (Σ l, L.Relations l)]
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) : (MidLang L).Sentenceω :=
  (omegaAxioms L).and ((bitAxiom L).and ((codeAxiom L).and ((defaultAxiom L).and
    ((treeDiagram L T).and (pathAxiom L)))))

/-- Realization of the bundle: all six clause-level semantics. -/
theorem realize_functionalTheta [Countable (Σ l, L.Relations l)]
    {M : Type} [inst : (MidLang L).Structure M]
    (T : (n : ℕ) → Set ((Fin n → Bool) × (Fin n → ℕ))) :
    Sentenceω.Realize (functionalTheta L T) M ↔
      (Sentenceω.Realize (omegaAxioms L) M ∧ Sentenceω.Realize (bitAxiom L) M ∧
        Sentenceω.Realize (codeAxiom L) M ∧ Sentenceω.Realize (defaultAxiom L) M ∧
        Sentenceω.Realize (treeDiagram L T) M ∧ Sentenceω.Realize (pathAxiom L) M) := by
  show BoundedFormulaω.Realize _ _ _ ↔ _
  rw [functionalTheta]
  simp only [BoundedFormulaω.realize_and]
  rfl

end FirstOrder.Language

end

end _Consolidated_018

-- Source: InfinitaryLogic.Methods.LopezEscobar.RelationalizeSpike
section _Consolidated_019

/-!
# The graph-relationalization spike (issue #10, Unit 1 part 2)

The two remaining Unit-1 acceptance gates of audit v2 (D4, graph-translation route):

* **the relationalization micro-pilot** — a nested numeral formula (`f(s(c)) = s(c)`,
  Marker's bullet-2 shape) mapped into the tagged `KLang L` along the left-witness
  embedding, relationalized through the Craig Layer-3 files, with its realization verified
  through `graphExpansion` all the way back to the witness-language semantics
  (`pilot_realize`), plus the side-specific graph axioms realized by the expansion
  (`pilot_graphAxioms`);
* **the decisive occurrence theorem** (`occurrence_intersection_base`) — the intersection
  of the two sides' complete relationalized symbol sets, *graph axioms included*, contains
  only graph-language images of base-`L` symbols.  No witness symbol survives: left/right
  witness symbols are disjoint (`WitnessLang.lean`), equality introduces no relation
  symbols (`relationsIn_relationalizeFormula`, `.equal` case), and the sharp calculation is
  Craig's `relSym_inter`.

With this compiled, the graph-language route is **frozen** and the hand-rolled relational
vocabulary of the audit's D4 is retired to its historical fallback note.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace FirstOrder.Language

open FirstOrder Structure

variable (L : Language.{0, 0})

/-- Countability of a formula's function-symbol occurrence set, as an instance (feeds
`graphAxioms`). -/
instance {L' : Language.{0, 0}} {α : Type} {n : ℕ} (ψ : L'.BoundedFormulaω α n) :
    Countable ↥ψ.functionsIn :=
  ψ.functionsIn_countable.to_subtype

instance : Countable ↥(leftFuns L) := (Set.countable_range _).to_subtype

instance : Countable ↥(rightFuns L) := (Set.countable_range _).to_subtype

/-! ## The micro-pilot -/

/-- The pilot formula `f(s(c)) = s(c)` — Marker's bullet-2 shape, with a nested numeral. -/
def pilotFormula : WitnessLang.Sentenceω :=
  BoundedFormulaω.equal
    (Term.func WitnessFun.f ![numTerm (Empty ⊕ Fin 0) 1])
    (numTerm (Empty ⊕ Fin 0) 1)

/-- **Micro-pilot, realization**: the relationalized image of the mapped pilot formula
realizes through the graph expansion exactly as the pilot formula realizes through the
left-witness reduct. -/
theorem pilot_realize {M : Type} [instM : (KLang L).Structure M] :
    (@BoundedFormulaω.Realize (graphLanguage (KLang L)) M (graphExpansion (KLang L) M)
        Empty 0 (relationalizeFormula ((pilotFormula).mapLanguage (leftWitnessEmb L)))
        Empty.elim Fin.elim0) ↔
      (@Sentenceω.Realize WitnessLang pilotFormula M ((leftWitnessEmb L).reduct M)) := by
  let : WitnessLang.Structure M := (leftWitnessEmb L).reduct M
  have : (leftWitnessEmb L).IsExpansionOn M := LHom.isExpansionOn_reduct _ _
  exact (realize_relationalizeFormula _ _ _).trans
    (BoundedFormulaω.realize_mapLanguage (leftWitnessEmb L) pilotFormula
      (Empty.elim : Empty → M) Fin.elim0)

/-- **Micro-pilot, side-specific graph axioms**: the graph expansion of any tagged
structure realizes the left-witness graph axioms. -/
theorem pilot_graphAxioms {M : Type} [Nonempty M] [(KLang L).Structure M] :
    letI := graphExpansion (KLang L) M
    Sentenceω.Realize (graphAxioms (leftFuns L)) M :=
  graphExpansion_realizes_graphAxioms (leftFuns L) M

/-! ## The decisive occurrence theorem -/

/-- `relSym` is monotone in both symbol sets. -/
private theorem relSym_mono {L' : Language.{0, 0}}
    {F F' : Set (Σ n, L'.Functions n)} {R R' : Set (Σ n, L'.Relations n)}
    (hF : F ⊆ F') (hR : R ⊆ R') : relSym L' F R ⊆ relSym L' F' R' :=
  Set.union_subset_union (Set.image_mono hR) (Set.image_mono hF)

/-- **The decisive occurrence theorem** (Unit-1 acceptance gate): for two `KLang`-sentences
whose symbols lie in base-plus-left and base-plus-right respectively, the intersection of
their complete relationalized symbol sets — graph axioms included — contains only
graph-language images of base-`L` symbols.  No witness symbol survives. -/
theorem occurrence_intersection_base (ψ₀ ψ₁ : (KLang L).Sentenceω)
    (hF₀ : ψ₀.functionsIn ⊆ baseFuns L ∪ leftFuns L)
    (hR₀ : ψ₀.relationsIn ⊆ baseRels L ∪ leftRels L)
    (hF₁ : ψ₁.functionsIn ⊆ baseFuns L ∪ rightFuns L)
    (hR₁ : ψ₁.relationsIn ⊆ baseRels L ∪ rightRels L) :
    ((graphAxioms ψ₀.functionsIn).and (relationalizeFormula ψ₀)).relationsIn ∩
      ((graphAxioms ψ₁.functionsIn).and (relationalizeFormula ψ₁)).relationsIn ⊆
      relSym (KLang L) (baseFuns L) (baseRels L) := by
  have hFinter : ψ₀.functionsIn ∩ ψ₁.functionsIn ⊆ baseFuns L := by
    rintro p ⟨h0, h1⟩
    rcases hF₀ h0 with hb | hl
    · exact hb
    · rcases hF₁ h1 with hb | hr
      · exact hb
      · have hdisj := leftFuns_inter_rightFuns L
        rw [Set.eq_empty_iff_forall_notMem] at hdisj
        exact absurd ⟨hl, hr⟩ (hdisj p)
  have hRinter : ψ₀.relationsIn ∩ ψ₁.relationsIn ⊆ baseRels L := by
    rintro p ⟨h0, h1⟩
    rcases hR₀ h0 with hb | hl
    · exact hb
    · rcases hR₁ h1 with hb | hr
      · exact hb
      · have hdisj := leftRels_inter_rightRels L
        rw [Set.eq_empty_iff_forall_notMem] at hdisj
        exact absurd ⟨hl, hr⟩ (hdisj p)
  rintro p ⟨hp0, hp1⟩
  rw [BoundedFormulaω.relationsIn_and, relationsIn_graphAxioms,
    relationsIn_relationalizeFormula] at hp0 hp1
  have hp0' : p ∈ relSym (KLang L) ψ₀.functionsIn ψ₀.relationsIn := by
    rcases hp0 with h | h
    · exact Set.mem_union_right _ h
    · exact h
  have hp1' : p ∈ relSym (KLang L) ψ₁.functionsIn ψ₁.relationsIn := by
    rcases hp1 with h | h
    · exact Set.mem_union_right _ h
    · exact h
  have hmem : p ∈ relSym (KLang L) (ψ₀.functionsIn ∩ ψ₁.functionsIn)
      (ψ₀.relationsIn ∩ ψ₁.relationsIn) := by
    rw [← relSym_inter]
    exact ⟨hp0', hp1'⟩
  exact relSym_mono hFinter hRinter hmem

end FirstOrder.Language

end

end _Consolidated_019
