/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Proper.Basic
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bounded forcing `D0F.Forces` and `H(θ)` absoluteness without `𝒫(P) ∈ H(θ)`

Provides ground-model-independent bounded (`Δ₀`) forcing infrastructure usable
across every forcing construction (zero `Capture*` or `Wip*` imports):

1. `forcingPoset_ofSub`, `forcesEq_ofSub`, `forcesMem_ofSub`,
   `definable3_forcesMem_ofSub`, `definable3_forcesEq_ofSub`: invariance of
   atomic forcing across transitive models containing `P.P`, `P.le`, `P.one`.
2. `D0F`, `D0F.eval`, `D0F.Forces`: bounded set-theory syntax whose weak
   forcing quantifies only over `P.P` and `dom (ρ k)`, with exact truth lemma
   (`D0F.truth_lemma`), invariance (`D0F.forces_ofSub`), and definability
   (`D0F.definable_forces`, `D0F.definable1_forces`).
3. Bridges between `D0F` and `PureDelta0` (`D0F.ofZFFormula`, `D0F.toZFFormula`,
   `D0F.toPureDelta0`, and `PureDelta0.toD0F`), plus standard `D0F` combinators.
4. `H(θ)^M` reflection without `powersetIn M poset.P ∈ H(θ)^M`:
   `dom_mem_heredCardLtIn_h`, `exists_forcesEqApprox_mem_H`,
   `exists_formula_forcesEq_H`, `exists_formula_forcesMem_H`, and
   `exists_formula_d0f_forces_H` (requiring only `poset.P, poset.le ∈ H(θ)^M`).
5. `exists_formula_check_H` and `check_mem_N` for canonical check names inside
   elementary submodels `N ≺ H(θ)^M`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tools

open TransitiveModel ZFFormula

/-! ### 1. Lifting forcing posets across transitive models -/

/-- Lift a forcing poset `P` on `M` to any transitive model `W` containing
`P.P`, `P.le`, and `P.one`. -/
@[nolint defsWithUnderscore]
def forcingPoset_ofSub {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (P : ForcingPoset M) (hPm : P.P ∈ W) (hLm : P.le ∈ W) (h1m : P.one ∈ W) :
    ForcingPoset W :=
  { P := P.P
    le := P.le
    one := P.one
    P_mem := hPm
    le_mem := hLm
    one_mem := h1m
    one_mem_P := P.one_mem_P
    le_subset := P.le_subset
    le_refl := P.le_refl
    le_trans := P.le_trans
    le_one := P.le_one }

/-- `ForcesEq` is invariant under `forcingPoset_ofSub`. -/
theorem forcesEq_ofSub {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (P : ForcingPoset M) (hPm : P.P ∈ W) (hLm : P.le ∈ W) (h1m : P.one ∈ W)
    {p a b : ZFSet.{u}} :
    ForcesEq (forcingPoset_ofSub P hPm hLm h1m) p a b ↔ ForcesEq P p a b := by
  let PW := forcingPoset_ofSub P hPm hLm h1m
  induction hr : a.rank using WellFoundedLT.induction generalizing p a b with
  | ind _ ih =>
    rw [forcesEq_iff PW, forcesEq_iff P]
    refine and_congr_right fun _ ↦ and_congr ?_ ?_
    · refine forall₂_congr fun π s ↦ imp_congr_right fun hπs ↦
        imp_congr_right fun _ ↦ forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦
        imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ exists_congr fun ρ ↦ exists_congr fun t ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      exact ih π.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨s, hπs⟩)) rfl
    · refine forall₂_congr fun ρ t ↦ imp_congr_right fun _ ↦
        imp_congr_right fun _ ↦ forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦
        imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ exists_congr fun π ↦ exists_congr fun s ↦
        and_congr_right fun hπs ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      exact ih π.rank (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨s, hπs⟩)) rfl

/-- `ForcesMem` is invariant under `forcingPoset_ofSub`. -/
theorem forcesMem_ofSub {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (P : ForcingPoset M) (hPm : P.P ∈ W) (hLm : P.le ∈ W) (h1m : P.one ∈ W)
    {p σ τ : ZFSet.{u}} :
    ForcesMem (forcingPoset_ofSub P hPm hLm h1m) p σ τ ↔ ForcesMem P p σ τ := by
  unfold ForcesMem
  refine and_congr_right fun _ ↦ forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦
    exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    exists_congr fun ρ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦
    forcesEq_ofSub P hPm hLm h1m

/-- `ForcesEq P` is `Definable3 W` in any transitive model `W` containing `P.P`, `P.le`,
and `P.one`. -/
theorem definable3_forcesEq_ofSub {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (P : ForcingPoset M) (hPm : P.P ∈ W) (hLm : P.le ∈ W) (h1m : P.one ∈ W) :
    Definable3 W (fun p a b ↦ ForcesEq P p a b) :=
  (definable3_forcesEq (forcingPoset_ofSub P hPm hLm h1m)).of_iff fun _ _ ↦
    forcesEq_ofSub P hPm hLm h1m

/-- `ForcesMem P` is `Definable3 W` in any transitive model `W` containing `P.P`, `P.le`,
and `P.one`. -/
theorem definable3_forcesMem_ofSub {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (P : ForcingPoset M) (hPm : P.P ∈ W) (hLm : P.le ∈ W) (h1m : P.one ∈ W) :
    Definable3 W (fun p σ τ ↦ ForcesMem P p σ τ) :=
  (definable3_forcesMem (forcingPoset_ofSub P hPm hLm h1m)).of_iff fun _ _ ↦
    forcesMem_ofSub P hPm hLm h1m

/-! ### 2. Bounded formulas `D0F` and their `M`-independent forcing relation -/

/-- Syntax of bounded (`Δ₀`) set-theory formulas. -/
inductive D0F : Type
  /-- Atomic membership `ρ i ∈ ρ j`. -/
  | mem (i j : ℕ)
  /-- Atomic equality `ρ i = ρ j`. -/
  | eq (i j : ℕ)
  /-- Negation `¬ φ`. -/
  | not (φ : D0F)
  /-- Conjunction `φ ∧ ψ`. -/
  | and (φ ψ : D0F)
  /-- Bounded existential `∃ x ∈ ρ k, φ(x, ρ)`. -/
  | bex (k : ℕ) (φ : D0F)

/-- Semantics of `D0F` (absolute across all transitive models). -/
def D0F.eval : D0F → (ℕ → ZFSet.{u}) → Prop
  | .mem i j, ρ => ρ i ∈ ρ j
  | .eq i j, ρ => ρ i = ρ j
  | .not φ, ρ => ¬ φ.eval ρ
  | .and φ ψ, ρ => φ.eval ρ ∧ ψ.eval ρ
  | .bex k φ, ρ => ∃ x ∈ ρ k, φ.eval (envCons x ρ)

/-- Weak forcing of a `D0F` formula over `P : ForcingPoset M` — quantifies only
over `P.P` and `dom (ρ k)`, with no `IsName` or `∈ M` quantifiers. -/
def D0F.Forces {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M) :
    D0F → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop
  | .mem i j, p, ρ => ForcesMem P p (ρ i) (ρ j)
  | .eq i j, p, ρ => ForcesEq P p (ρ i) (ρ j)
  | .not φ, p, ρ => p ∈ P.P ∧ ∀ q ∈ P.P, P.Le q p → ¬ φ.Forces P q ρ
  | .and φ ψ, p, ρ => φ.Forces P p ρ ∧ ψ.Forces P p ρ
  | .bex k φ, p, ρ => p ∈ P.P ∧ ∀ q ∈ P.P, P.Le q p →
      ∃ r ∈ P.P, P.Le r q ∧ ∃ σ ∈ dom (ρ k), ∃ t ∈ P.P,
        ZFSet.pair σ t ∈ ρ k ∧ P.Le r t ∧ φ.Forces P r (envCons σ ρ)

/-- Membership in `P.P` from `D0F.Forces`. -/
theorem D0F.Forces.mem_P {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
    {φ : D0F} {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} (h : φ.Forces P p ρ) : p ∈ P.P := by
  cases φ with
  | mem => exact ForcesMem.mem_P h
  | eq => exact ForcesEq.mem_P h
  | not => exact h.1
  | and _ _ => exact h.1.mem_P
  | bex => exact h.1

/-- Downward monotonicity of `D0F.Forces`. -/
theorem D0F.Forces.mono {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
    {φ : D0F} {p q : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (h : φ.Forces P p ρ) (hqp : P.Le q p) : φ.Forces P q ρ := by
  induction φ generalizing p q ρ with
  | mem => exact ForcesMem.mono h hqp
  | eq => exact ForcesEq.mono h hqp
  | not _ _ => exact ⟨hqp.mem_left, fun r hr hrq ↦ h.2 r hr (hrq.trans hqp)⟩
  | and _ _ ih₁ ih₂ => exact ⟨ih₁ h.1 hqp, ih₂ h.2 hqp⟩
  | bex _ _ _ => exact ⟨hqp.mem_left, fun r hr hrq ↦ h.2 r hr (hrq.trans hqp)⟩

/-- Density lemma for `D0F.Forces`. -/
theorem D0F.Forces.of_dense {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
    {φ : D0F} {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} (hp : p ∈ P.P)
    (hd : ∀ q ∈ P.P, P.Le q p → ∃ r ∈ P.P, P.Le r q ∧ φ.Forces P r ρ) :
    φ.Forces P p ρ := by
  induction φ generalizing p ρ with
  | mem => exact ForcesMem.of_dense hp hd
  | eq => exact ForcesEq.of_dense hp hd
  | not _ _ =>
    refine ⟨hp, fun q hq hqp hf ↦ ?_⟩
    obtain ⟨r, hr, hrq, hnr⟩ := hd q hq hqp
    exact hnr.2 r hr (P.le_refl r hr) (hf.mono hrq)
  | and _ _ ih₁ ih₂ =>
    exact ⟨ih₁ hp fun q hq hqp ↦ (hd q hq hqp).imp fun r ⟨hr, hrq, h⟩ ↦ ⟨hr, hrq, h.1⟩,
      ih₂ hp fun q hq hqp ↦ (hd q hq hqp).imp fun r ⟨hr, hrq, h⟩ ↦ ⟨hr, hrq, h.2⟩⟩
  | bex _ _ _ =>
    refine ⟨hp, fun q hq hqp ↦ ?_⟩
    obtain ⟨u, hu, huq, hbu⟩ := hd q hq hqp
    obtain ⟨r, hr, hru, rest⟩ := hbu.2 u hu (P.le_refl u hu)
    exact ⟨r, hr, hru.trans huq, rest⟩

/-- Invariance of `D0F.Forces` under `forcingPoset_ofSub`. -/
theorem D0F.forces_ofSub {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (P : ForcingPoset M) (hPm : P.P ∈ W) (hLm : P.le ∈ W) (h1m : P.one ∈ W)
    (φ : D0F) {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}} :
    φ.Forces (forcingPoset_ofSub P hPm hLm h1m) p ρ ↔ φ.Forces P p ρ := by
  induction φ generalizing p ρ with
  | mem => exact forcesMem_ofSub P hPm hLm h1m
  | eq => exact forcesEq_ofSub P hPm hLm h1m
  | not _ ih =>
    exact and_congr_right fun _ ↦ forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦ not_congr ih
  | and _ _ ih₁ ih₂ => exact and_congr ih₁ ih₂
  | bex _ _ ih =>
    exact and_congr_right fun _ ↦ forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦
      exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun σ ↦ and_congr_right fun _ ↦ exists_congr fun t ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ih

/-- `DefinablePred W` for `D0F.Forces P` in any transitive model `W` containing
`P.P`, `P.le`, and `P.one` (no assumption on `M`). -/
theorem D0F.definable_forces {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (P : ForcingPoset M) (hPm : P.P ∈ W) (hLm : P.le ∈ W) (h1m : P.one ∈ W)
    (φ : D0F) :
    DefinablePred W (fun ρ ↦ φ.Forces P (ρ 0) (fun i ↦ ρ (i + 1))) := by
  let PW := forcingPoset_ofSub P hPm hLm h1m
  have hT := TransitiveModel.trans (M := W)
  have hNe := TransitiveModel.nonempty (M := W)
  suffices h : DefinablePred W (fun ρ ↦ φ.Forces PW (ρ 0) (fun i ↦ ρ (i + 1))) by
    exact h.of_iff fun _ _ ↦ D0F.forces_ofSub P hPm hLm h1m φ
  induction φ with
  | mem i j =>
    exact (definable3_forcesMem PW).reindex (fun | 0 => 0 | 1 => i + 1 | 2 => j + 1 | n => n)
  | eq i j =>
    exact (definable3_forcesEq PW).reindex (fun | 0 => 0 | 1 => i + 1 | 2 => j + 1 | n => n)
  | not φ ih =>
    have h1 : DefinablePred W (fun ρ ↦
        PW.Le (ρ 0) (ρ 1) → ¬ φ.Forces PW (ρ 0) (fun i ↦ ρ (i + 2))) :=
      (PW.delta0_le 0 1).toDefinable.imp
        (ih.reindex (fun | 0 => 0 | n + 1 => n + 2)).not
    exact (DefinablePred.mem_const PW.P_mem 0).and
      (DefinablePred.ball_const hT PW.P_mem h1)
  | and _ _ ih₁ ih₂ => exact ih₁.and ih₂
  | bex k φ ih =>
    have hCore : DefinablePred W (fun ρ ↦
        ZFSet.pair (ρ 1) (ρ 0) ∈ ρ (k + 6) ∧ PW.Le (ρ 2) (ρ 0) ∧
          φ.Forces PW (ρ 2) (envCons (ρ 1) (fun i ↦ ρ (i + 6)))) := by
      have h2 := ih.reindex (fun | 0 => 2 | 1 => 1 | n + 2 => n + 6)
      refine (Delta0Pred.pair_mem hT hNe 1 0 (k + 6)).toDefinable.and
        ((PW.delta0_le 2 0).toDefinable.and (h2.of_iff fun ρ _ ↦ ?_))
      have heq : (fun i ↦ (ρ ∘ fun | 0 => 2 | 1 => 1 | n + 2 => n + 6) (i + 1)) =
          envCons (ρ 1) (fun i ↦ ρ (i + 6)) := by funext i; cases i <;> rfl
      change φ.Forces PW (ρ 2) _ ↔ _
      rw [heq]
    have hR : DefinablePred W (fun ρ ↦
        PW.Le (ρ 0) (ρ 1) ∧ ∃ σ ∈ ρ 2, ∃ t ∈ PW.P,
          ZFSet.pair σ t ∈ ρ (k + 4) ∧ PW.Le (ρ 0) t ∧
            φ.Forces PW (ρ 0) (envCons σ (fun i ↦ ρ (i + 4)))) :=
      (PW.delta0_le 0 1).toDefinable.and
        (DefinablePred.bex hT 2 (DefinablePred.bex_const hT PW.P_mem hCore))
    have hQ : DefinablePred W (fun ρ ↦
        PW.Le (ρ 0) (ρ 2) → ∃ r ∈ PW.P,
          PW.Le r (ρ 0) ∧ ∃ σ ∈ ρ 1, ∃ t ∈ PW.P,
            ZFSet.pair σ t ∈ ρ (k + 3) ∧ PW.Le r t ∧
              φ.Forces PW r (envCons σ (fun i ↦ ρ (i + 3)))) :=
      (PW.delta0_le 0 2).toDefinable.imp (DefinablePred.bex_const hT PW.P_mem hR)
    have hdom_def : Definable2 W fun d x ↦ d = dom x := by
      have hd : Definable2 W fun d x ↦ ∀ z ∈ W, z ∈ d ↔ ∃ y ∈ W, ZFSet.pair z y ∈ x := by zfdef
      exact hd.of_iff fun ρ hρ ↦ by
        dsimp only
        constructor
        · intro h; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ W
          · rw [h z hz, mem_dom]
            exact exists_congr fun y ↦ ⟨fun ⟨_, hy⟩ ↦ hy,
              fun hy ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨z, hy⟩), hy⟩⟩
          · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 0) h1)).elim,
              fun h1 ↦ (hz (TransitiveModel.trans (dom_mem (hρ 1)) h1)).elim⟩
        · intro he z _; rw [he, mem_dom]
          exact exists_congr fun y ↦ ⟨fun hy ↦
            ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨z, hy⟩), hy⟩,
            fun ⟨_, hy⟩ ↦ hy⟩
    have hD : DefinablePred W (fun ρ ↦
        ρ 0 = dom (ρ (k + 2)) ∧ ∀ q ∈ PW.P,
          PW.Le q (ρ 1) → ∃ r ∈ PW.P,
            PW.Le r q ∧ ∃ σ ∈ ρ 0, ∃ t ∈ PW.P,
              ZFSet.pair σ t ∈ ρ (k + 2) ∧ PW.Le r t ∧
                φ.Forces PW r (envCons σ (fun i ↦ ρ (i + 2)))) :=
      (hdom_def.reindex (fun | 0 => 0 | 1 => k + 2 | n => n)).and
        (DefinablePred.ball_const hT PW.P_mem hQ)
    refine (DefinablePred.mem_const PW.P_mem 0).and ((DefinablePred.ex hD).of_iff fun ρ hρ ↦ ?_)
    constructor
    · rintro ⟨d, _, hd, hall⟩; rw [hd] at hall; exact hall
    · intro hall; exact ⟨dom (ρ (k + 1)), dom_mem (hρ (k + 1)), rfl, hall⟩

/-- Specialize a `DefinablePred M` on `ρ` to a `Definable1 M` in coordinate `0`
with fixed parameters `ρ : ℕ → ZFSet.{u}` in `M`. -/
@[nolint unusedArguments]
theorem definable1_of_pred_params {M : Set ZFSet.{u}} [TransitiveModel M]
    {Q : (ℕ → ZFSet.{u}) → Prop} (hQ : DefinablePred M Q)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    Definable1 M (fun p ↦ Q (envCons p ρ)) := by
  obtain ⟨ψ, σ, hσ, hψ⟩ := hQ
  refine ⟨ψ.reindex (fun n ↦ if n = 0 then 0 else if n % 2 = 0 then 2 * (2 * (n / 2 - 1)) + 1
    else 2 * (2 * (n / 2) + 1) + 1), interleave ρ σ, interleave_mem hρ hσ, fun η hη ↦ ?_⟩
  rw [realize_reindex]
  have hcomp : interleave η (interleave ρ σ) ∘
      (fun n ↦ if n = 0 then 0 else if n % 2 = 0 then 2 * (2 * (n / 2 - 1)) + 1
        else 2 * (2 * (n / 2) + 1) + 1) =
      interleave (envCons (η 0) ρ) σ := by
    funext n
    cases n with
    | zero => simp [interleave]
    | succ m =>
      simp only [Function.comp_apply, Nat.add_eq_zero_iff, one_ne_zero, and_false, ↓reduceIte]
      by_cases hpar : (m + 1) % 2 = 0
      · have hk : (m + 1) / 2 = ((m + 1) / 2 - 1) + 1 := by omega
        simp only [hpar, ↓reduceIte, interleave_odd, interleave_even]
        unfold interleave
        simp only [hpar, ↓reduceIte]
        conv_rhs => rw [hk]
        rfl
      · simp only [hpar, ↓reduceIte, interleave_odd]
        unfold interleave
        simp [hpar]
  rw [hcomp]
  exact hψ (envCons (η 0) ρ) fun i ↦ by cases i with | zero => exact hη 0 | succ j => exact hρ j

/-- Definability of `fun p ↦ φ.Forces P p ρ` as a unary predicate on `p`. -/
theorem D0F.definable1_forces {M W : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel W]
    (P : ForcingPoset M) (hPm : P.P ∈ W) (hLm : P.le ∈ W) (h1m : P.one ∈ W)
    (φ : D0F) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ W) :
    Definable1 W (fun p ↦ φ.Forces P p ρ) :=
  definable1_of_pred_params (D0F.definable_forces P hPm hLm h1m φ) hρ

/-- Truth Lemma for `D0F.Forces` (exact match with `D0F.eval (val G ∘ ρ)`). -/
theorem D0F.truth_lemma {M : Set ZFSet.{u}} [TransitiveModel M]
    {P : ForcingPoset M} {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (φ : D0F) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M) (hρName : ∀ i, IsName P.P (ρ i)) :
    φ.eval (val G ∘ ρ) ↔ ∃ p ∈ G, φ.Forces P p ρ := by
  induction φ generalizing ρ with
  | mem i j => exact truth_mem hG (hρM i) (hρM j) (hρName i) (hρName j)
  | eq i j => exact truth_eq hG (hρM i) (hρM j) (hρName i) (hρName j)
  | and φ ψ ih₁ ih₂ =>
    rw [D0F.eval, ih₁ hρM hρName, ih₂ hρM hρName]
    constructor
    · rintro ⟨⟨p₁, hp₁G, hp₁⟩, ⟨p₂, hp₂G, hp₂⟩⟩
      obtain ⟨r, hrG, hr₁, hr₂⟩ := hG.directed hp₁G hp₂G
      exact ⟨r, hrG, hp₁.mono hr₁, hp₂.mono hr₂⟩
    · rintro ⟨p, hpG, hp₁, hp₂⟩; exact ⟨⟨p, hpG, hp₁⟩, ⟨p, hpG, hp₂⟩⟩
  | not φ ih =>
    rw [D0F.eval, ih hρM hρName]
    constructor
    · intro hno
      let D := ZFSet.sep (fun p ↦ φ.Forces P p ρ ∨ φ.not.Forces P p ρ) P.P
      have hDM : D ∈ M := by
        have h1 := D0F.definable1_forces P P.P_mem P.le_mem P.one_mem φ hρM
        have h2 := D0F.definable1_forces P P.P_mem P.le_mem P.one_mem φ.not hρM
        exact sep_mem_of_definable (show Definable1 M _ from by zfdef [h1, h2]) P.P_mem
      have hDD : P.IsDense D := fun q hq ↦ by
        by_cases h : ∃ r ∈ P.P, P.Le r q ∧ φ.Forces P r ρ
        · obtain ⟨r, hr, hrq, hfr⟩ := h
          exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl hfr⟩, hrq⟩
        · push Not at h
          exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr ⟨hq, h⟩⟩, P.le_refl q hq⟩
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D hDM hDD
      rcases (ZFSet.mem_sep.mp hpD).2 with hf | hnf
      · exact (hno ⟨p, hpG, hf⟩).elim
      · exact ⟨p, hpG, hnf⟩
    · rintro ⟨p, hpG, _, hnp⟩ ⟨q, hqG, hfq⟩
      obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
      exact hnp r (hG.subset hrG) hrp (hfq.mono hrq)
  | bex k φ ih =>
    have hcons_m : ∀ {σ}, σ ∈ dom (ρ k) → ∀ i, envCons σ ρ i ∈ M := fun hσ i ↦ by
      cases i with
      | zero => exact TransitiveModel.trans (dom_mem (hρM k)) hσ
      | succ j => exact hρM j
    have hcons_n : ∀ {σ t}, ZFSet.pair σ t ∈ ρ k → ∀ i, IsName P.P (envCons σ ρ i) :=
      fun hst i ↦ by
        cases i with
        | zero => exact (IsName.of_pair_mem (hρName k) hst).1
        | succ j => exact hρName j
    have hcons_v : ∀ σ, val G ∘ envCons σ ρ = envCons (val G σ) (val G ∘ ρ) := fun σ ↦ by
      funext i; cases i <;> rfl
    constructor
    · rintro ⟨x, hx, hev⟩
      obtain ⟨σ, t, hst, htG, rfl⟩ := mem_val.mp hx
      have htP : t ∈ P.P := hG.subset htG
      have hih := (ih (hcons_m (mem_dom.mpr ⟨t, hst⟩)) (hcons_n hst)).mp (by rwa [hcons_v])
      obtain ⟨p₀, hp₀G, hp₀⟩ := hih
      obtain ⟨p, hpG, hp₀', hpt⟩ := hG.directed hp₀G htG
      refine ⟨p, hpG, hG.subset hpG, fun q hq hqp ↦ ?_⟩
      exact ⟨q, hq, P.le_refl q hq, σ, mem_dom.mpr ⟨t, hst⟩, t, htP, hst,
        hqp.trans hpt, hp₀.mono (hqp.trans hp₀')⟩
    · rintro ⟨p, hpG, hfp⟩
      let D := ZFSet.sep (fun r ↦
        ∃ σ ∈ dom (ρ k), ∃ t ∈ P.P, ZFSet.pair σ t ∈ ρ k ∧
          P.Le r t ∧ φ.Forces P r (envCons σ ρ)) P.P
      have hDM : D ∈ M := by
        have hdom_m := dom_mem (hρM k)
        have hf := D0F.definable_forces P P.P_mem P.le_mem P.one_mem φ
        have hCore : DefinablePred M (fun env ↦
            ZFSet.pair (env 1) (env 0) ∈ env (k + 3) ∧ P.Le (env 2) (env 0) ∧
              φ.Forces P (env 2) (envCons (env 1) (fun i ↦ env (i + 3)))) := by
          have h2 := hf.reindex (fun | 0 => 2 | 1 => 1 | n + 2 => n + 3)
          refine (Delta0Pred.pair_mem TransitiveModel.trans TransitiveModel.nonempty
            1 0 (k + 3)).toDefinable.and
            ((P.delta0_le 2 0).toDefinable.and (h2.of_iff fun env _ ↦ ?_))
          have heq : (fun i ↦ (env ∘ fun | 0 => 2 | 1 => 1 | n + 2 => n + 3) (i + 1)) =
              envCons (env 1) (fun i ↦ env (i + 3)) := by funext i; cases i <;> rfl
          change φ.Forces P (env 2) _ ↔ _
          rw [heq]
        have hdef : Definable1 M (fun r ↦
            ∃ σ ∈ dom (ρ k), ∃ t ∈ P.P, ZFSet.pair σ t ∈ ρ k ∧
              P.Le r t ∧ φ.Forces P r (envCons σ ρ)) :=
          definable1_of_pred_params
            (DefinablePred.bex_const TransitiveModel.trans hdom_m
              (DefinablePred.bex_const TransitiveModel.trans P.P_mem hCore)) hρM
        exact sep_mem_of_definable hdef P.P_mem
      have hDD : P.IsDenseBelow p D := fun q hq hqp ↦ by
        obtain ⟨r, hr, hrq, σ, hσd, t, htP, hst, hrt, hfr⟩ := hfp.2 q hq hqp
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, σ, hσd, t, htP, hst, hrt, hfr⟩, hrq⟩
      obtain ⟨r, hrG, hrD⟩ := hG.meets_denseBelow hpG hDM hDD
      obtain ⟨_, σ, hσd, t, _, hst, hrt, hfr⟩ := ZFSet.mem_sep.mp hrD.1
      have htG : t ∈ G := hG.upward hrG hrt.mem_right hrt
      have hval_mem : val G σ ∈ val G (ρ k) := mem_val.mpr ⟨σ, t, hst, htG, rfl⟩
      have hev := (ih (hcons_m hσd) (hcons_n hst)).mpr ⟨r, hrG, hfr⟩
      exact ⟨val G σ, hval_mem, by rwa [hcons_v] at hev⟩

/-! ### 3. `D0F` combinators and equivalence with `PureDelta0` -/

/-- Variable reindexing on `D0F`. -/
def D0F.reindex (f : ℕ → ℕ) : D0F → D0F
  | .mem i j => .mem (f i) (f j)
  | .eq i j => .eq (f i) (f j)
  | .not φ => .not (φ.reindex f)
  | .and φ ψ => .and (φ.reindex f) (ψ.reindex f)
  | .bex k φ => .bex (f k) (φ.reindex fun | 0 => 0 | n + 1 => f n + 1)

/-- Semantics of `D0F.reindex`. -/
theorem D0F.eval_reindex (f : ℕ → ℕ) (φ : D0F) (ρ : ℕ → ZFSet.{u}) :
    (φ.reindex f).eval ρ ↔ φ.eval (ρ ∘ f) := by
  induction φ generalizing f ρ with
  | mem | eq => rfl
  | not φ ih => exact not_congr (ih f ρ)
  | and _ _ ih₁ ih₂ => exact and_congr (ih₁ f ρ) (ih₂ f ρ)
  | bex k φ ih =>
    refine exists_congr fun x ↦ and_congr_right fun _ ↦ ?_
    refine (ih (fun | 0 => 0 | n + 1 => f n + 1) (envCons x ρ)).trans ?_
    have he : envCons x ρ ∘ (fun | 0 => 0 | n + 1 => f n + 1) = envCons x (ρ ∘ f) := by
      funext i; cases i <;> rfl
    rw [he]

/-- Logical truth `ρ 0 = ρ 0`. -/
def D0F.top : D0F := .eq 0 0

/-- Logical falsehood `¬ (ρ 0 = ρ 0)`. -/
def D0F.bot : D0F := D0F.top.not

/-- Disjunction `φ ∨ ψ`. -/
def D0F.or (φ ψ : D0F) : D0F := (φ.not.and ψ.not).not

/-- Implication `φ → ψ`. -/
def D0F.imp (φ ψ : D0F) : D0F := (φ.and ψ.not).not

/-- Biconditional `φ ↔ ψ`. -/
def D0F.iff (φ ψ : D0F) : D0F := (D0F.imp φ ψ).and (D0F.imp ψ φ)

/-- Bounded universal quantifier `∀ x ∈ ρ k, φ(x, ρ)`. -/
def D0F.ball (k : ℕ) (φ : D0F) : D0F := (D0F.bex k φ.not).not

@[simp] theorem D0F.eval_top (ρ : ℕ → ZFSet.{u}) : D0F.top.eval ρ ↔ True := by
  simp [D0F.top, D0F.eval]

@[simp] theorem D0F.eval_bot (ρ : ℕ → ZFSet.{u}) : D0F.bot.eval ρ ↔ False := by
  simp [D0F.bot, D0F.top, D0F.eval]

@[simp] theorem D0F.eval_or (φ ψ : D0F) (ρ : ℕ → ZFSet.{u}) :
    (D0F.or φ ψ).eval ρ ↔ φ.eval ρ ∨ ψ.eval ρ := by
  unfold D0F.or; simp only [D0F.eval]; tauto

@[simp] theorem D0F.eval_imp (φ ψ : D0F) (ρ : ℕ → ZFSet.{u}) :
    (D0F.imp φ ψ).eval ρ ↔ (φ.eval ρ → ψ.eval ρ) := by
  unfold D0F.imp; simp only [D0F.eval]; tauto

@[simp] theorem D0F.eval_iff (φ ψ : D0F) (ρ : ℕ → ZFSet.{u}) :
    (D0F.iff φ ψ).eval ρ ↔ (φ.eval ρ ↔ ψ.eval ρ) := by
  unfold D0F.iff; simp only [D0F.eval, D0F.eval_imp]; tauto

@[simp] theorem D0F.eval_ball (k : ℕ) (φ : D0F) (ρ : ℕ → ZFSet.{u}) :
    (D0F.ball k φ).eval ρ ↔ ∀ x ∈ ρ k, φ.eval (envCons x ρ) := by
  unfold D0F.ball; simp only [D0F.eval]; push Not; rfl

/-- `D0F` formula for `ρ a = {ρ x}`. -/
def D0F.isSing (a x : ℕ) : D0F :=
  (D0F.ball a (D0F.eq 0 (x + 1))).and (D0F.mem x a)

theorem D0F.eval_isSing (a x : ℕ) (ρ : ℕ → ZFSet.{u}) :
    (D0F.isSing a x).eval ρ ↔ ρ a = {ρ x} := by
  simp only [D0F.isSing, D0F.eval, D0F.eval_ball, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hall, hmem⟩
    exact ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_singleton.mpr (hall z hz),
      fun hz ↦ (ZFSet.mem_singleton.mp hz) ▸ hmem⟩
  · intro he; rw [he]; exact ⟨fun z hz ↦ ZFSet.mem_singleton.mp hz, ZFSet.mem_singleton.mpr rfl⟩

/-- `D0F` formula for `ρ a = {ρ x, ρ y}`. -/
def D0F.isUpair (a x y : ℕ) : D0F :=
  (D0F.ball a (D0F.or (D0F.eq 0 (x + 1)) (D0F.eq 0 (y + 1)))).and
    ((D0F.mem x a).and (D0F.mem y a))

theorem D0F.eval_isUpair (a x y : ℕ) (ρ : ℕ → ZFSet.{u}) :
    (D0F.isUpair a x y).eval ρ ↔ ρ a = {ρ x, ρ y} := by
  simp only [D0F.isUpair, D0F.eval, D0F.eval_ball, D0F.eval_or, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨hall, hx, hy⟩
    refine ZFSet.ext fun z ↦ ?_
    simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton]
    exact ⟨fun hz ↦ hall z hz, fun h ↦ h.elim (· ▸ hx) (· ▸ hy)⟩
  · intro he; rw [he]
    exact ⟨fun z hz ↦ by simpa [ZFSet.mem_insert_iff, ZFSet.mem_singleton] using hz,
      by simp [ZFSet.mem_insert_iff], by simp [ZFSet.mem_insert_iff, ZFSet.mem_singleton]⟩

/-- `D0F` formula for `ρ p = ZFSet.pair (ρ x) (ρ y)`. -/
def D0F.isPair (p x y : ℕ) : D0F :=
  (D0F.ball p (D0F.or (D0F.isSing 0 (x + 1)) (D0F.isUpair 0 (x + 1) (y + 1)))).and
    ((D0F.bex p (D0F.isSing 0 (x + 1))).and (D0F.bex p (D0F.isUpair 0 (x + 1) (y + 1))))

theorem D0F.eval_isPair (p x y : ℕ) (ρ : ℕ → ZFSet.{u}) :
    (D0F.isPair p x y).eval ρ ↔ ρ p = ZFSet.pair (ρ x) (ρ y) := by
  simp only [D0F.isPair, D0F.eval, D0F.eval_ball, D0F.eval_or, D0F.eval_isSing, D0F.eval_isUpair,
    envCons_zero, envCons_succ]
  have hdef : ∀ z, z ∈ ZFSet.pair (ρ x) (ρ y) ↔ z = {ρ x} ∨ z = {ρ x, ρ y} := fun z ↦ by
    simp [ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
  constructor
  · rintro ⟨hall, ⟨a, ha, hae⟩, ⟨b, hb, hbe⟩⟩
    refine ZFSet.ext fun z ↦ ?_
    rw [hdef]; exact ⟨fun hz ↦ hall z hz, fun h ↦ h.elim (fun he ↦ he ▸ hae ▸ ha)
      (fun he ↦ he ▸ hbe ▸ hb)⟩
  · intro he; rw [he]
    exact ⟨fun z hz ↦ (hdef z).mp hz,
      ⟨{ρ x}, (hdef _).mpr (.inl rfl), rfl⟩,
      ⟨{ρ x, ρ y}, (hdef _).mpr (.inr rfl), rfl⟩⟩

/-- `D0F` formula for `ZFSet.pair (ρ x) (ρ y) ∈ ρ F`. -/
def D0F.pairMem (F x y : ℕ) : D0F := D0F.bex F (D0F.isPair 0 (x + 1) (y + 1))

theorem D0F.eval_pairMem (F x y : ℕ) (ρ : ℕ → ZFSet.{u}) :
    (D0F.pairMem F x y).eval ρ ↔ ZFSet.pair (ρ x) (ρ y) ∈ ρ F := by
  simp only [D0F.pairMem, D0F.eval, D0F.eval_isPair, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, hp, he⟩ ↦ he ▸ hp, fun h ↦ ⟨_, h, rfl⟩⟩

/-- Convert a bounded `ZFFormula` into an equivalent `D0F`. -/
def D0F.ofZFFormula : ZFFormula → D0F
  | .mem i j => .mem i j
  | .eq i j => .eq i j
  | .not φ => .not (ofZFFormula φ)
  | .and φ ψ => .and (ofZFFormula φ) (ofZFFormula ψ)
  | .ex (.and (.mem 0 k) φ) => .bex (k - 1) (ofZFFormula φ)
  | .ex _ => D0F.bot

/-- Convert a `D0F` into its corresponding `ZFFormula`. -/
def D0F.toZFFormula : D0F → ZFFormula
  | .mem i j => .mem i j
  | .eq i j => .eq i j
  | .not φ => .not φ.toZFFormula
  | .and φ ψ => .and φ.toZFFormula ψ.toZFFormula
  | .bex k φ => ZFFormula.bex k φ.toZFFormula

/-- Every `D0F.toZFFormula` is syntactically `Δ₀`. -/
theorem D0F.isDelta0Formula_toZFFormula (φ : D0F) : IsDelta0Formula φ.toZFFormula := by
  induction φ with
  | mem i j => exact .mem i j
  | eq i j => exact .eq i j
  | not _ ih => exact .not ih
  | and _ _ ih₁ ih₂ => exact .and ih₁ ih₂
  | bex k _ ih => exact .bex k ih

/-- Exact semantic agreement between `D0F.toZFFormula` and `D0F.eval` in every
transitive class `T`. -/
theorem D0F.realize_toZFFormula {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    (φ : D0F) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ T) :
    Realize T φ.toZFFormula ρ ↔ φ.eval ρ := by
  induction φ generalizing ρ with
  | mem | eq => rfl
  | not _ ih => exact not_congr (ih hρ)
  | and _ _ ih₁ ih₂ => exact and_congr (ih₁ hρ) (ih₂ hρ)
  | bex k φ ih =>
    simp only [toZFFormula, eval]
    rw [realize_bex_of_transitive hT (hρ k)]
    exact exists_congr fun x ↦ and_congr_right fun hx ↦
      ih fun i ↦ by cases i with | zero => exact hT (hρ k) hx | succ j => exact hρ j

/-- Every `D0F` defines a `PureDelta0` predicate. -/
theorem D0F.toPureDelta0 (φ : D0F) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ φ.eval ρ) :=
  ⟨φ.toZFFormula, φ.isDelta0Formula_toZFFormula, fun _ hT _ hρ ↦ φ.realize_toZFFormula hT hρ⟩

/-- On any `IsDelta0Formula φ`, `D0F.ofZFFormula φ` matches `Realize Set.univ φ`. -/
theorem D0F.eval_ofZFFormula {φ : ZFFormula} (hφ : IsDelta0Formula φ) (ρ : ℕ → ZFSet.{u}) :
    (D0F.ofZFFormula φ).eval ρ ↔ Realize Set.univ φ ρ := by
  induction hφ generalizing ρ with
  | mem | eq => rfl
  | not _ ih => exact not_congr (ih ρ)
  | and _ _ ih₁ ih₂ => exact and_congr (ih₁ ρ) (ih₂ ρ)
  | bex k _ ih =>
    have hT : IsTransitiveClass (Set.univ : Set ZFSet.{u}) := fun _ _ _ _ ↦ trivial
    rw [realize_bex_of_transitive hT (Set.mem_univ (ρ k))]
    simp only [ZFFormula.bex, ofZFFormula, Nat.add_sub_cancel, eval]
    exact exists_congr fun x ↦ and_congr_right fun _ ↦ ih (envCons x ρ)

/-- Every `PureDelta0` predicate is represented by a `D0F` formula. -/
theorem PureDelta0.toD0F {P : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 P) :
    ∃ φ : D0F, ∀ ρ : ℕ → ZFSet.{u}, φ.eval ρ ↔ P ρ := by
  obtain ⟨ψ, hd, hψ⟩ := h
  have hT : IsTransitiveClass (Set.univ : Set ZFSet.{u}) := fun _ _ _ _ ↦ trivial
  exact ⟨D0F.ofZFFormula ψ, fun ρ ↦
    (D0F.eval_ofZFFormula hd ρ).trans (hψ Set.univ hT ρ fun _ ↦ trivial)⟩

/-! ### 4. `H(θ)` absoluteness of `ForcesEq`, `ForcesMem`, and `D0F.Forces` -/

/-- `dom x ∈ H(θ)^M` whenever `x ∈ H(θ)^M` (since `dom x ⊆ tc x`). -/
theorem dom_mem_heredCardLtIn_h {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ x : ZFSet.{u}} (hθM : θ ∈ M) (hθCard : IsCardinalIn M θ)
    (hx : x ∈ heredCardLtIn M θ) : dom x ∈ heredCardLtIn M θ := by
  have hxM := ((mem_heredCardLtIn hθM hθCard).mp hx).1
  refine subset_mem_heredCardLtIn_of_mem hθM hθCard (dom_mem hxM)
    (tc_mem_heredCardLtIn hθM hθCard hx) fun a ha ↦ ?_
  obtain ⟨b, hab⟩ := mem_dom.mp ha
  exact isTransitive_tc x _ (isTransitive_tc x _ (subset_tc x hab)
    (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)

/-- Every `ForcesEq`-approximation table on `tc({a}) × tc({b})` belongs to
`H(θ)^M` using only `poset.P ∈ H(θ)^M` (no `powersetIn M poset.P ∈ H(θ)^M`). -/
theorem exists_forcesEqApprox_mem_H {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (poset : ForcingPoset M)
    (hPH : poset.P ∈ heredCardLtIn M θ)
    {a b : ZFSet.{u}} (ha : a ∈ heredCardLtIn M θ) (hb : b ∈ heredCardLtIn M θ) :
    ∃ F ∈ heredCardLtIn M θ, IsForcesEqApprox poset F ∧ ZFSet.pair a b ∈ dom F := by
  have hTrans := TransitiveModel.trans (M := M)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have haM := ((mem_heredCardLtIn hθM hθReg.1).mp ha).1
  have hbM := ((mem_heredCardLtIn hθM hθReg.1).mp hb).1
  obtain ⟨F₀, hF₀M, hF₀Approx, habF₀⟩ := exists_forcesEqApprox_mem poset haM hbM
  let D := ZFSet.prod (insert a (tc a)) (insert b (tc b))
  have hDM : D ∈ M := prod_mem (insert_mem haM (tc_mem haM)) (insert_mem hbM (tc_mem hbM))
  have hDH : D ∈ heredCardLtIn M θ :=
    prod_mem_heredCardLtIn hθM hθReg hWθ
      (insert_mem_heredCardLtIn hθM hθReg hWθ ha (tc_mem_heredCardLtIn hθM hθReg.1 ha))
      (insert_mem_heredCardLtIn hθM hθReg hWθ hb (tc_mem_heredCardLtIn hθM hθReg.1 hb))
  let F := restrict F₀ D
  have hFM : F ∈ M := restrict_mem hF₀M hDM
  have hFn : IsFunction F :=
    ⟨fun pr hpr ↦ hF₀Approx.1.1 pr (mem_restrict.mp hpr).1,
     fun z w₁ w₂ h1 h2 ↦ hF₀Approx.1.2 z w₁ w₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
  have hDomF : ∀ z, z ∈ dom F ↔ z ∈ D ∧ z ∈ dom F₀ := fun z ↦ by
    simp only [mem_dom, F, mem_restrict]
    constructor
    · rintro ⟨w, hzw, z', hz'D, w', hp⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hz'D, w, hzw⟩
    · rintro ⟨hzD, w, hzw⟩
      exact ⟨w, hzw, z, hzD, w, rfl⟩
  have hFSubH : F ⊆ heredCardLtIn M θ := by
    intro pr hpr
    obtain ⟨hprF₀, z, hzD, w, rfl⟩ := mem_restrict.mp hpr
    have hzDom : z ∈ dom F₀ := mem_dom.mpr ⟨w, hprF₀⟩
    obtain ⟨x, y, rfl⟩ := hF₀Approx.2.1 z hzDom
    have hweq : w = apply F₀ (ZFSet.pair x y) := (apply_eq_of_mem hF₀Approx.1 hprF₀).symm
    have hwM : w ∈ M := hTrans (ran_mem hF₀M) (mem_ran.mpr ⟨_, hprF₀⟩)
    have hwSub : w ⊆ poset.P := fun p hp ↦
      ((hF₀Approx.2.2 x y hzDom).2 p |>.mp (hweq ▸ hp)).1
    have hwH : w ∈ heredCardLtIn M θ :=
      subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hwM hPH hwSub
    exact pair_mem_heredCardLtIn hθM hθReg hWθ (hHTrans _ hDH hzD) hwH
  have hFcard : ∃ κ ∈ θ, HasInjectionIn M F κ := by
    obtain ⟨_, hκD⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hDH
    obtain ⟨κ, hκθ, inj, hinjM, hinj⟩ := hκD
    have hκM := hTrans hθM hκθ
    let proj := ZFSet.pairSep (fun pr y ↦ ∃ z ∈ D, ∃ w ∈ ran F,
      pr = ZFSet.pair z w ∧ ZFSet.pair z y ∈ inj) F κ
    have hprojM : proj ∈ M := by
      have _ := hFM; have _ := hDM; have _ := ran_mem hFM; have _ := hinjM
      exact pairSep_mem (by zfdef) hFM hκM
    refine ⟨κ, hκθ, proj, hprojM, ⟨fun _ h ↦ by
        obtain ⟨a, ha, b, hb, he, _⟩ := ZFSet.mem_pairSep.mp h
        exact he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
      fun pr hpr ↦ ?_⟩, ?_⟩
    · obtain ⟨_, z, hzD, w, rfl⟩ := mem_restrict.mp hpr
      obtain ⟨y, hy, huy⟩ := hinj.1.2 z (subset_tc D hzD)
      have hyκ := (ZFSet.pair_mem_prod.mp (hinj.1.1 hy)).2
      exact ⟨y, ZFSet.mem_pairSep.mpr
        ⟨_, hpr, y, hyκ, rfl, z, hzD, w, mem_ran.mpr ⟨z, hpr⟩, rfl, hy⟩,
        fun y' hy' ↦ by
          obtain ⟨_, _, _, _, he, z', -, w', -, hp, hzy⟩ := ZFSet.mem_pairSep.mp hy'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
          exact huy y' hzy⟩
    · intro pr₁ hpr₁ pr₂ hpr₂ y hy h1 h2
      obtain ⟨_, _, _, _, he₁, z₁, hz₁, w₁, -, hp₁, hz₁y⟩ := ZFSet.mem_pairSep.mp h1
      obtain ⟨_, _, _, _, he₂, z₂, hz₂, w₂, -, hp₂, hz₂y⟩ := ZFSet.mem_pairSep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
      subst hp₁; subst hp₂
      obtain rfl := hinj.2 z₁ (subset_tc D hz₁) z₂ (subset_tc D hz₂) y hy hz₁y hz₂y
      exact congrArg (ZFSet.pair z₁) (hFn.2 z₁ w₁ w₂ hpr₁ hpr₂)
  have hFH : F ∈ heredCardLtIn M θ :=
    mem_heredCardLtIn_of_subset hθM hθReg hWθ hFM hFSubH hFcard
  have hAppEq : ∀ z ∈ dom F, apply F z = apply F₀ z := fun z hz ↦ by
    have hzw : ZFSet.pair z (apply F z) ∈ F := pair_apply_mem hFn hz
    exact (apply_eq_of_mem hF₀Approx.1 (mem_restrict.mp hzw).1).symm
  have hFApprox : IsForcesEqApprox poset F := by
    refine ⟨hFn, fun z hz ↦ hF₀Approx.2.1 z ((hDomF z).mp hz).2, fun x y hxy ↦ ?_⟩
    obtain ⟨hxyD, hxyF₀⟩ := (hDomF _).mp hxy
    obtain ⟨hxIns, hyIns⟩ := ZFSet.pair_mem_prod.mp hxyD
    obtain ⟨hcl₀, hstep₀⟩ := hF₀Approx.2.2 x y hxyF₀
    have hcl : ∀ π ∈ dom x, ∀ η ∈ dom y, ZFSet.pair π η ∈ dom F := fun π hπ η hη ↦ by
      refine (hDomF _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨?_, ?_⟩, hcl₀ π hπ η hη⟩
      · obtain ⟨s, hπs⟩ := mem_dom.mp hπ
        have hπtc : π ∈ tc x :=
          isTransitive_tc x _ (isTransitive_tc x _ (subset_tc x hπs)
            (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
        exact ZFSet.mem_insert_of_mem _ (by
          rcases ZFSet.mem_insert_iff.mp hxIns with rfl | hxtc
          · exact hπtc
          · exact tc_subset_of_isTransitive
              (isTransitive_tc a x hxtc) (isTransitive_tc a) hπtc)
      · obtain ⟨t, hηt⟩ := mem_dom.mp hη
        have hηtc : η ∈ tc y :=
          isTransitive_tc y _ (isTransitive_tc y _ (subset_tc y hηt)
            (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
        exact ZFSet.mem_insert_of_mem _ (by
          rcases ZFSet.mem_insert_iff.mp hyIns with rfl | hytc
          · exact hηtc
          · exact tc_subset_of_isTransitive
              (isTransitive_tc b y hytc) (isTransitive_tc b) hηtc)
    refine ⟨hcl, fun p ↦ ?_⟩
    rw [hAppEq _ hxy, hstep₀ p]
    unfold ForcesEqStep
    exact and_congr_right fun _ ↦ and_congr
      (forall₂_congr fun π hπ ↦ forall₂_congr fun s _ ↦ imp_congr_right fun _ ↦
        forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
        exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun η ↦ and_congr_right fun hη ↦ exists_congr fun t ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        by rw [hAppEq _ (hcl π hπ η hη)])
      (forall₂_congr fun η hη ↦ forall₂_congr fun t _ ↦ imp_congr_right fun _ ↦
        forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
        exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun π ↦ and_congr_right fun hπ ↦ exists_congr fun s ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        by rw [hAppEq _ (hcl π hπ η hη)])
  exact ⟨F, hFH, hFApprox, (hDomF _).mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert a _, ZFSet.mem_insert b _⟩, habF₀⟩⟩

/-- `ZFFormula` realizing `ForcesEq poset p a b` in `H(θ)^M` using only
`poset.P ∈ H(θ)^M` (indices: `0=P, 1=le, 2=p, 3=a, 4=b`). -/
theorem exists_formula_forcesEq_H {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      poset.P ∈ heredCardLtIn M θ → poset.le ∈ heredCardLtIn M θ →
      ∀ {p a b : ZFSet.{u}}, p ∈ heredCardLtIn M θ → a ∈ heredCardLtIn M θ →
      b ∈ heredCardLtIn M θ → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = a → ρ 4 = b →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ ForcesEq poset p a b) := by
  have hPairInF : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair (ρ 4) (ρ 5)) w ∈ ρ 0 ∧ ρ 3 ∈ w) :=
    PureDelta0.bex_ran 0
      (((PureDelta0.bex_pair_mem 1
          ((PureDelta0.isPair 7 8 1).and (PureDelta0.eq 0 2))).of_iff fun ρ ↦
          ⟨fun ⟨u, v, huv, hu, hv⟩ ↦ by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h ↦ ⟨ZFSet.pair (ρ 5) (ρ 6), ρ 0, h, rfl, rfl⟩⟩).and
        (PureDelta0.mem 4 0))
  have hPF := ((pureDelta0_isForcesEqApprox.reindex
    (fun | 0 => 0 | 1 => 1 | _ => 2)).and hPairInF).toPureFormula.ex
  obtain ⟨φ, hφ⟩ := hPF
  refine ⟨φ, fun {θ} hθM hθReg hWθ poset hPH _ {p a b} _ ha hb ρ h0 h1 h2 h3 h4 hρH ↦ ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv ↦ hHTrans _ hu hv) ρ hρH]
  change (∃ F ∈ heredCardLtIn M θ, _ ∧ _) ↔ _
  simp only [h0, h1, h2, h3, h4, envCons_zero, envCons_succ, Function.comp_apply]
  constructor
  · rintro ⟨F, _, hApproxRaw, w, _, habw, hpw⟩
    have hApprox : IsForcesEqApprox poset F :=
      (isForcesEqApprox_iff_pureDelta0 poset F).mpr hApproxRaw
    have hdom : ZFSet.pair a b ∈ dom F := mem_dom.mpr ⟨w, habw⟩
    exact (hApprox.mem_apply_iff hdom).mp ((apply_eq_of_mem hApprox.1 habw).symm ▸ hpw)
  · intro hFEq
    obtain ⟨F, hFH, hApprox, habF⟩ :=
      exists_forcesEqApprox_mem_H hθM hθReg hWθ poset hPH ha hb
    refine ⟨F, hFH, (isForcesEqApprox_iff_pureDelta0 poset F).mp hApprox,
      apply F (ZFSet.pair a b), mem_ran.mpr ⟨_, pair_apply_mem hApprox.1 habF⟩,
      pair_apply_mem hApprox.1 habF, (hApprox.mem_apply_iff habF).mpr hFEq⟩

/-- `ZFFormula` realizing `ForcesMem poset p σ τ` in `H(θ)^M` using only
`poset.P ∈ H(θ)^M` (indices: `0=P, 1=le, 2=p, 3=σ, 4=τ`). -/
theorem exists_formula_forcesMem_H {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      poset.P ∈ heredCardLtIn M θ → poset.le ∈ heredCardLtIn M θ →
      ∀ {p σ τ : ZFSet.{u}}, p ∈ heredCardLtIn M θ → σ ∈ heredCardLtIn M θ →
      τ ∈ heredCardLtIn M θ → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = σ → ρ 4 = τ →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ ForcesMem poset p σ τ) := by
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq_H (M := M)
  have hPF_eq : PureFormula (fun T ρ ↦ Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ ↦ Iff.rfl⟩
  let sh : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 7 | _ => 1
  have hPF : PureFormula (fun T ρ ↦
      ρ 2 ∈ ρ 0 ∧
      ∀ q ∈ ρ 0, ZFSet.pair q (ρ 2) ∈ ρ 1 →
        ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
          ∃ η t, ZFSet.pair η t ∈ ρ 4 ∧ t ∈ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1 ∧
            Realize T φEq (envCons t (envCons η (envCons r (envCons q ρ))) ∘ sh)) :=
    (PureDelta0.mem 2 0).toPureFormula.and
      (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
        (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
          (PureFormula.bex_pair_mem 6 ((PureDelta0.mem 0 4).toPureFormula.and
            ((PureDelta0.pair_mem 2 0 5).toPureFormula.and (hPF_eq.reindex sh))))))))
  obtain ⟨φ, hφ⟩ := hPF
  refine ⟨φ, fun {θ} hθM hθReg hWθ poset hPH hLeH {p σ τ} _ _ hτ ρ h0 h1 h2 h3 h4 hρH ↦ ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv ↦ hHTrans _ hu hv) ρ hρH]
  simp only [h0, h1, h2, h4]
  unfold ForcesMem
  refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun _ ↦
    imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hr ↦
    and_congr_right fun _ ↦ exists_congr fun η ↦ exists_congr fun t ↦
    and_congr_right fun hηt ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  have hηH : η ∈ heredCardLtIn M θ :=
    hHTrans _ (hHTrans _ (hHTrans _ hτ hηt) (ZFSet.mem_pair.mpr (.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
  have hrH : r ∈ heredCardLtIn M θ := hHTrans _ hPH hr
  exact hφEq hθM hθReg hWθ poset hPH hLeH hrH (h3 ▸ hρH 3) hηH
    (envCons t (envCons η (envCons r (envCons q ρ))) ∘ sh) h0 h1 rfl h3 rfl fun i ↦ by
    rcases i with _ | _ | _ | _ | _
    · exact hρH 0
    · exact hρH 1
    · exact hrH
    · exact hρH 3
    · exact hηH

/-- `ZFFormula` encoding `ZFSet.pair (ρ x) (ρ y) ∈ ρ F`. -/
private def pairMemF (x y F : ℕ) : ZFFormula :=
  .ex (.and (isPair (x + 1) (y + 1) 0) (.mem 0 (F + 1)))

private theorem realize_pairMemF {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    {x y F : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hx : ρ x ∈ T) (hy : ρ y ∈ T) (hF : ρ F ∈ T)
    (hp : ZFSet.pair (ρ x) (ρ y) ∈ T) :
    Realize T (pairMemF x y F) ρ ↔ ZFSet.pair (ρ x) (ρ y) ∈ ρ F := by
  have _ := hx; have _ := hy; have _ := hF
  simp only [pairMemF, realize_ex, realize_and, realize_mem, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨p, hpT, he, hm⟩
    exact (realize_isPair hT hpT).mp he ▸ hm
  · intro hm
    exact ⟨ZFSet.pair (ρ x) (ρ y), hp, (realize_isPair hT hp).mpr rfl, hm⟩

/-- For every bounded formula `ψ : D0F`, there is a `ZFFormula` realizing
`ψ.Forces poset p ρ` in `H(θ)^M` using only `poset.P, poset.le ∈ H(θ)^M`
(environment: `0 = poset.P, 1 = poset.le, 2 = p, i + 3 = ρ i`). -/
theorem exists_formula_d0f_forces_H {M : Set ZFSet.{u}} [TransitiveModel M] (ψ : D0F) :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      poset.P ∈ heredCardLtIn M θ → poset.le ∈ heredCardLtIn M θ →
      ∀ (env : ℕ → ZFSet.{u}), env 0 = poset.P → env 1 = poset.le →
      (∀ i, env i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ env ↔
        ψ.Forces poset (env 2) (fun i ↦ env (i + 3))) := by
  induction ψ with
  | mem i j =>
    obtain ⟨φM, hφM⟩ := exists_formula_forcesMem_H (M := M)
    let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨φM.reindex sh, fun {θ} hθM hθReg hWθ poset hPH hLeH env h0 h1 henv ↦ ?_⟩
    rw [realize_reindex]
    exact hφM hθM hθReg hWθ poset hPH hLeH (henv 2) (henv (i + 3)) (henv (j + 3))
      (env ∘ sh) h0 h1 rfl rfl rfl (fun k ↦ henv (sh k))
  | eq i j =>
    obtain ⟨φE, hφE⟩ := exists_formula_forcesEq_H (M := M)
    let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨φE.reindex sh, fun {θ} hθM hθReg hWθ poset hPH hLeH env h0 h1 henv ↦ ?_⟩
    rw [realize_reindex]
    exact hφE hθM hθReg hWθ poset hPH hLeH (henv 2) (henv (i + 3)) (henv (j + 3))
      (env ∘ sh) h0 h1 rfl rfl rfl (fun k ↦ henv (sh k))
  | not ψ ih =>
    obtain ⟨φ, hφ⟩ := ih
    let sh : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | n + 3 => n + 4
    refine ⟨.and (.mem 2 0) (.all (.imp (.mem 0 1)
      (.imp (pairMemF 0 3 2) (.not (φ.reindex sh))))),
      fun {θ} hθM hθReg hWθ poset hPH hLeH env h0 h1 henv ↦ ?_⟩
    have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
    have hT : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } :=
      fun _ _ hu hv ↦ hHTrans _ hu hv
    simp only [realize_and, realize_mem, realize_all, realize_imp, realize_not,
      Set.mem_ofPred_eq, envCons_zero, envCons_succ, D0F.Forces]
    refine and_congr (by rw [h0]) (forall_congr' fun q ↦ ?_)
    constructor
    · intro h hqP hqp
      have hqH : q ∈ heredCardLtIn M θ := hHTrans _ hPH hqP
      have hpair : Realize { z | z ∈ heredCardLtIn M θ } (pairMemF 0 3 2) (envCons q env) :=
        (realize_pairMemF hT (x := 0) (y := 3) (F := 2) (ρ := envCons q env)
          hqH (henv 2) (henv 1) (pair_mem_heredCardLtIn hθM hθReg hWθ hqH (henv 2))).mpr
          (by simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hqp)
      have h1' := h hqH (h0.symm ▸ hqP) hpair
      rw [realize_reindex] at h1'
      exact fun hf ↦ h1' ((hφ hθM hθReg hWθ poset hPH hLeH (envCons q env ∘ sh) h0 h1
        (fun i ↦ by cases i with | zero => exact henv 0 | succ j =>
          cases j with | zero => exact henv 1 | succ k =>
          cases k with | zero => exact hqH | succ m => exact henv (m + 3))).mpr hf)
    · intro h hqH hqP hpair
      have hqp : poset.Le q (env 2) := by
        have hp := (realize_pairMemF hT (x := 0) (y := 3) (F := 2) (ρ := envCons q env)
          hqH (henv 2) (henv 1) (pair_mem_heredCardLtIn hθM hθReg hWθ hqH (henv 2))).mp hpair
        simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hp
      rw [realize_reindex]
      exact fun hf ↦ h (h0 ▸ hqP) hqp
        ((hφ hθM hθReg hWθ poset hPH hLeH (envCons q env ∘ sh) h0 h1
          (fun i ↦ by cases i with | zero => exact henv 0 | succ j =>
            cases j with | zero => exact henv 1 | succ k =>
            cases k with | zero => exact hqH | succ m => exact henv (m + 3))).mp hf)
  | and ψ₁ ψ₂ ih₁ ih₂ =>
    obtain ⟨φ₁, hφ₁⟩ := ih₁
    obtain ⟨φ₂, hφ₂⟩ := ih₂
    exact ⟨.and φ₁ φ₂, fun {θ} hθM hθReg hWθ poset hPH hLeH env h0 h1 henv ↦
      and_congr (hφ₁ hθM hθReg hWθ poset hPH hLeH env h0 h1 henv)
        (hφ₂ hθM hθReg hWθ poset hPH hLeH env h0 h1 henv)⟩
  | bex k ψ ih =>
    obtain ⟨φ, hφ⟩ := ih
    let sh : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 1 | n + 4 => n + 7
    refine ⟨.and (.mem 2 0) (.all (.imp (.mem 0 1)
      (.imp (pairMemF 0 3 2)
        (.ex (.and (.mem 0 2) (.and (pairMemF 0 1 3)
          (.ex (.ex (.and (.mem 0 4)
            (.and (pairMemF 1 0 (k + 7))
              (.and (pairMemF 2 0 5) (φ.reindex sh)))))))))))),
      fun {θ} hθM hθReg hWθ poset hPH hLeH env h0 h1 henv ↦ ?_⟩
    have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
    have hT : IsTransitiveClass { z | z ∈ heredCardLtIn M θ } :=
      fun _ _ hu hv ↦ hHTrans _ hu hv
    simp only [realize_and, realize_mem, realize_all, realize_imp, realize_ex,
      Set.mem_ofPred_eq, envCons_zero, envCons_succ, D0F.Forces]
    refine and_congr (by rw [h0]) (forall_congr' fun q ↦ ?_)
    constructor
    · intro h hqP hqp
      have hqH : q ∈ heredCardLtIn M θ := hHTrans _ hPH hqP
      have hpqp : Realize { z | z ∈ heredCardLtIn M θ } (pairMemF 0 3 2) (envCons q env) :=
        (realize_pairMemF hT (x := 0) (y := 3) (F := 2) (ρ := envCons q env)
          hqH (henv 2) (henv 1) (pair_mem_heredCardLtIn hθM hθReg hWθ hqH (henv 2))).mpr
          (by simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hqp)
      obtain ⟨r, hrH, hrP, hrq_p, σ, hσH, t, htH, htP, hst_p, hrt_p, hψ⟩ :=
        h hqH (h0.symm ▸ hqP) hpqp
      have hrP' : r ∈ poset.P := h0 ▸ hrP
      have htP' : t ∈ poset.P := h0 ▸ htP
      have hrq : poset.Le r q := by
        have hp := (realize_pairMemF hT (x := 0) (y := 1) (F := 3)
          (ρ := envCons r (envCons q env)) hrH hqH (henv 1)
          (pair_mem_heredCardLtIn hθM hθReg hWθ hrH hqH)).mp hrq_p
        simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hp
      have hst : ZFSet.pair σ t ∈ env (k + 3) := by
        have hp := (realize_pairMemF hT (x := 1) (y := 0) (F := k + 7)
          (ρ := envCons t (envCons σ (envCons r (envCons q env)))) hσH htH (henv (k + 3))
          (pair_mem_heredCardLtIn hθM hθReg hWθ hσH htH)).mp hst_p
        simpa [envCons_zero, envCons_succ] using hp
      have hrt : poset.Le r t := by
        have hp := (realize_pairMemF hT (x := 2) (y := 0) (F := 5)
          (ρ := envCons t (envCons σ (envCons r (envCons q env)))) hrH htH (henv 1)
          (pair_mem_heredCardLtIn hθM hθReg hWθ hrH htH)).mp hrt_p
        simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hp
      rw [realize_reindex] at hψ
      have hψ' := (hφ hθM hθReg hWθ poset hPH hLeH
        (envCons t (envCons σ (envCons r (envCons q env))) ∘ sh) h0 h1
        (fun i ↦ by rcases i with _ | _ | _ | _ | m <;>
          first | exact henv 0 | exact henv 1 | exact hrH | exact hσH | exact henv (m + 3))).mp hψ
      have heq_e : (fun i ↦ (envCons t (envCons σ (envCons r (envCons q env))) ∘ sh) (i + 3)) =
          envCons σ (fun i ↦ env (i + 3)) := by funext i; cases i <;> rfl
      rw [heq_e] at hψ'
      exact ⟨r, hrP', hrq, σ, mem_dom.mpr ⟨t, hst⟩, t, htP', hst, hrt, hψ'⟩
    · intro h hqH hqP hpqp
      have hqp : poset.Le q (env 2) := by
        have hp := (realize_pairMemF hT (x := 0) (y := 3) (F := 2) (ρ := envCons q env)
          hqH (henv 2) (henv 1) (pair_mem_heredCardLtIn hθM hθReg hWθ hqH (henv 2))).mp hpqp
        simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hp
      obtain ⟨r, hrP, hrq, σ, _, t, htP, hst, hrt, hψ'⟩ := h (h0 ▸ hqP) hqp
      have hrH : r ∈ heredCardLtIn M θ := hHTrans _ hPH hrP
      have htH : t ∈ heredCardLtIn M θ := hHTrans _ hPH htP
      have hσH : σ ∈ heredCardLtIn M θ :=
        hHTrans _ (hHTrans _ (hHTrans _ (henv (k + 3)) hst) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl)
      have heq_e : (fun i ↦ (envCons t (envCons σ (envCons r (envCons q env))) ∘ sh) (i + 3)) =
          envCons σ (fun i ↦ env (i + 3)) := by funext i; cases i <;> rfl
      refine ⟨r, hrH, h0.symm ▸ hrP,
        (realize_pairMemF hT (x := 0) (y := 1) (F := 3)
          (ρ := envCons r (envCons q env)) hrH hqH (henv 1)
          (pair_mem_heredCardLtIn hθM hθReg hWθ hrH hqH)).mpr
          (by simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hrq),
        σ, hσH, t, htH, h0.symm ▸ htP,
        (realize_pairMemF hT (x := 1) (y := 0) (F := k + 7)
          (ρ := envCons t (envCons σ (envCons r (envCons q env)))) hσH htH (henv (k + 3))
          (pair_mem_heredCardLtIn hθM hθReg hWθ hσH htH)).mpr
          (by simpa [envCons_zero, envCons_succ] using hst),
        (realize_pairMemF hT (x := 2) (y := 0) (F := 5)
          (ρ := envCons t (envCons σ (envCons r (envCons q env)))) hrH htH (henv 1)
          (pair_mem_heredCardLtIn hθM hθReg hWθ hrH htH)).mpr
          (by simpa [ForcingPoset.Le, envCons_zero, envCons_succ, h1] using hrt), ?_⟩
      rw [realize_reindex]
      exact (hφ hθM hθReg hWθ poset hPH hLeH
        (envCons t (envCons σ (envCons r (envCons q env))) ∘ sh) h0 h1
        (fun i ↦ by rcases i with _ | _ | _ | _ | m <;>
          first | exact henv 0 | exact henv 1 | exact hrH | exact hσH | exact henv (m + 3))).mpr
        (heq_e.symm ▸ hψ')

/-! ### 5. `check` inside `H(θ)^M` and `N ≺ H(θ)^M` -/

/-- `ZFFormula` realizing `y = check one x` inside `H(θ)^M`
(environment: `0 = one, 1 = x, 2 = y`). -/
theorem exists_formula_check_H {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ {one x y : ZFSet.{u}},
      one ∈ heredCardLtIn M θ → x ∈ heredCardLtIn M θ → y ∈ heredCardLtIn M θ →
      ∀ (ρ : ℕ → ZFSet.{u}), ρ 0 = one → ρ 1 = x → ρ 2 = y →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ y = check one x) := by
  have hPD := pureDelta0_isCheckApprox 1 0
  have hGoal : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      IsCheckApprox (ρ 1) (ρ 0) ∧ ZFSet.pair (ρ 2) (ρ 3) ∈ ρ 0) :=
    hPD.and (PureDelta0.pair_mem 2 3 0)
  obtain ⟨φ, hφ⟩ := hGoal.toPureFormula.ex
  refine ⟨φ, fun {θ} hθM hθReg hWθ {one x y} hone hx _ ρ h0 h1 h2 hρH ↦ ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv ↦ hHTrans _ hu hv) ρ hρH]
  change (∃ F ∈ heredCardLtIn M θ, _ ∧ _) ↔ _
  simp only [h0, h1, h2, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨F, _, hA, hxyF⟩
    have hxd : x ∈ dom F := mem_dom.mpr ⟨y, hxyF⟩
    exact (apply_eq_of_mem hA.1 hxyF).symm.trans (hA.apply_eq hxd)
  · intro heq
    obtain ⟨F, hFH, hA, hxd⟩ := exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ hone hx
    exact ⟨F, hFH, hA, heq ▸ hA.apply_eq hxd.1 ▸ pair_apply_mem hA.1 hxd.1⟩

/-- `check one x ∈ N` whenever `N ≺ H(θ)^M` contains `one` and `x`. -/
theorem check_mem_N {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N one x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (h1N : one ∈ N) (hxN : x ∈ N) :
    check one x ∈ N := by
  obtain ⟨φ, hφ⟩ := exists_formula_check_H (M := M)
  have h1H := hEl.1 h1N
  have hxH := hEl.1 hxN
  have hckH := check_mem_heredCardLtIn hθM hθReg hωθ h1H hxH
  obtain ⟨y, hyN, hyR⟩ := elemSubmodel_witness hEl (φ := φ.reindex fun | 0 => 1 | 1 => 2 | _ => 0)
    (ρ := envCons one (fun _ ↦ x))
    (fun i ↦ by cases i with | zero => exact h1N | succ _ => exact hxN)
    ⟨check one x, hckH, by
      rw [realize_reindex]
      exact (hφ hθM hθReg hωθ h1H hxH hckH
        (envCons (check one x) (envCons one (fun _ ↦ x)) ∘ fun | 0 => 1 | 1 => 2 | _ => 0)
        rfl rfl rfl
        (fun i ↦ by rcases i with _ | _ | _ <;> first | exact hckH | exact h1H | exact hxH)).mpr
        rfl⟩
  rw [realize_reindex] at hyR
  have hye := (hφ hθM hθReg hωθ h1H hxH (hEl.1 hyN)
    (envCons y (envCons one (fun _ ↦ x)) ∘ fun | 0 => 1 | 1 => 2 | _ => 0) rfl rfl rfl
    (fun i ↦ by rcases i with _ | _ | _ <;> first | exact hEl.1 hyN | exact h1H | exact hxH)).mp hyR
  exact hye ▸ hyN

end TopologyByExample.Forcing.Tools
