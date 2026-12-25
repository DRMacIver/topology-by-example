/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeExt

/-!
# Bounded forcing `ForcesD0` and `H(θ)`-absolute `From` bounds for Case 1 `S`

Because `ZFFormula.Forces` quantifies over all names in the ground model `M`
at `.ex`, it is not directly invariant between `M` and `H(θ)^M`. For bounded
(`D0F`) formulas, however, weak forcing `D0F.Forces` quantifies only over
conditions in `P.P` and elements of `dom (ρ k)`, so it is:

1. Exact for forcing truth (`D0F.truth_lemma`).
2. Invariant across every transitive model containing `P.P`, `P.le`, `P.one`
   (`D0F.forces_ofSub`).
3. Definable inside every such transitive model (`D0F.definable_forces`),
   hence reflects into every countable `N ≺ H(θ)^M`!

We use this to prove `fromD0` (the exact `D0F` formula for
`CaptureBranch.From Ω π R α`) and `exists_elem_from_bound` (finding a single
level `γ ∈ N ∩ Ω` bounding `From` across any countable family of region names
in `N`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureGuides CaptureBranch ZFFormula

/-! ### 1. Bounded formulas `D0F` and their `M`-independent forcing relation -/

/-- Syntax of bounded (Δ₀) set-theory formulas. -/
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
over `P.P` and `dom (ρ k)`, with **zero** `IsName` / `∈ M` quantifiers. -/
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
  | not φ ih =>
    exact and_congr_right fun _ ↦ forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦ not_congr (ih)
  | and _ _ ih₁ ih₂ => exact and_congr ih₁ ih₂
  | bex k φ ih =>
    exact and_congr_right fun _ ↦ forall₂_congr fun q _ ↦ imp_congr_right fun _ ↦
      exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun σ ↦ and_congr_right fun _ ↦ exists_congr fun t ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ih

/-- `DefinablePred W` for `D0F.Forces P` in any transitive model `W` containing
`P.P`, `P.le`, and `P.one` (zero assumption on `M`!). -/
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
  | and φ ψ ih₁ ih₂ => exact ih₁.and ih₂
  | bex k φ ih =>
    -- Inner env under `∃ r ∈ P, r ≤ q ∧ ∃ σ ∈ d, ∃ t ∈ P, (σ, t) ∈ ρ_k ∧ r ≤ t ∧ φ r (σ, ρ)`:
    -- `0=t, 1=σ, 2=r, 3=q, 4=d, 5=p, n+6=ρ n`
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
    -- `0=r, 1=q, 2=d, 3=p, n+4=ρ n`
    have hR : DefinablePred W (fun ρ ↦
        PW.Le (ρ 0) (ρ 1) ∧ ∃ σ ∈ ρ 2, ∃ t ∈ PW.P,
          ZFSet.pair σ t ∈ ρ (k + 4) ∧ PW.Le (ρ 0) t ∧
            φ.Forces PW (ρ 0) (envCons σ (fun i ↦ ρ (i + 4)))) :=
      (PW.delta0_le 0 1).toDefinable.and
        (DefinablePred.bex hT 2 (DefinablePred.bex_const hT PW.P_mem hCore))
    -- `0=q, 1=d, 2=p, n+3=ρ n`
    have hQ : DefinablePred W (fun ρ ↦
        PW.Le (ρ 0) (ρ 2) → ∃ r ∈ PW.P,
          PW.Le r (ρ 0) ∧ ∃ σ ∈ ρ 1, ∃ t ∈ PW.P,
            ZFSet.pair σ t ∈ ρ (k + 3) ∧ PW.Le r t ∧
              φ.Forces PW r (envCons σ (fun i ↦ ρ (i + 3)))) :=
      (PW.delta0_le 0 2).toDefinable.imp (DefinablePred.bex_const hT PW.P_mem hR)
    -- `0=d, 1=p, n+2=ρ n`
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
with fixed parameters `ρ_p : ℕ → ZFSet.{u}` in `M`. -/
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

/-! ### 2. `D0F` combinators and `fromD0` for `CaptureBranch.From` -/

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

/-- Disjunction `φ ∨ ψ`. -/
def D0F.or (φ ψ : D0F) : D0F := (φ.not.and ψ.not).not

/-- Implication `φ → ψ`. -/
def D0F.imp (φ ψ : D0F) : D0F := (φ.and ψ.not).not

/-- Biconditional `φ ↔ ψ`. -/
def D0F.iff (φ ψ : D0F) : D0F := (D0F.imp φ ψ).and (D0F.imp ψ φ)

/-- Bounded universal quantifier `∀ x ∈ ρ k, φ(x, ρ)`. -/
def D0F.ball (k : ℕ) (φ : D0F) : D0F := (D0F.bex k φ.not).not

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
    refine ZFSet.ext fun z ↦ (iff_of_eq (by rfl)).trans ?_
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

/-- `D0F` formula for `∃ f, ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) f ∈ ρ 0 ∧
ZFSet.pair (ρ 3) (ρ 4) ∈ f` (free: `0=π, 1=β, 2=α, 3=l, 4=k`). -/
def D0F.downRel : D0F :=
  D0F.bex 0 (D0F.bex 0 (D0F.bex 0 (D0F.bex 1
    ((D0F.isPair 1 5 6).and ((D0F.isPair 3 1 0).and (D0F.pairMem 0 7 8))))))

theorem D0F.eval_downRel (ρ : ℕ → ZFSet.{u}) :
    D0F.downRel.eval ρ ↔
      ∃ f, ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) f ∈ ρ 0 ∧ ZFSet.pair (ρ 3) (ρ 4) ∈ f := by
  simp only [D0F.downRel, D0F.eval, D0F.eval_isPair, D0F.eval_pairMem, envCons_zero, envCons_succ]
  constructor
  · rintro ⟨p, hp, u, _, ba, _, f, _, hba, hpbf, hlk⟩
    exact ⟨f, hba ▸ hpbf ▸ hp, hlk⟩
  · rintro ⟨f, hp, hlk⟩
    let ba := ZFSet.pair (ρ 1) (ρ 2)
    let p := ZFSet.pair ba f
    let u := ({ba, f} : ZFSet.{u})
    have hup : u ∈ p := by simp [p, u, ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
    have hbau : ba ∈ u := by simp [u, ZFSet.mem_insert_iff]
    have hfu : f ∈ u := by simp [u, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
    exact ⟨p, hp, u, hup, ba, hbau, f, hfu, rfl, rfl, hlk⟩

/-- `D0F` formula for `CaptureBranch.From (ρ 0) (ρ 1) (ρ 2) (ρ 3)`
(with `ρ 4 = ω`). -/
def D0F.fromD0 : D0F :=
  -- ∀ β ∈ Ω (0=β, 1=Ω, 2=π, 3=R, 4=α, 5=ω)
  -- ∀ l ∈ ω (0=l, 1=β, 2=Ω, 3=π, 4=R, 5=α, 6=ω)
  D0F.ball 0 (D0F.ball 5
    (D0F.iff (D0F.pairMem 4 1 0)
      ((D0F.ball 5 (D0F.mem 0 2)).and
        (D0F.bex 6
          ((D0F.downRel.reindex fun | 0 => 4 | 1 => 2 | 2 => 6 | 3 => 1 | _ => 0).and
            (D0F.pairMem 5 6 0))))))

/-- Exact semantic equivalence between `D0F.fromD0` and `CaptureBranch.From`. -/
theorem D0F.eval_fromD0 {W : Set ZFSet.{u}} [TransitiveModel W]
    {Ω π R α : ZFSet.{u}} (hL : Levels W Ω π) (hα : α ∈ Ω) :
    D0F.fromD0.eval
      (envCons Ω (envCons π (envCons R (envCons α (fun _ ↦ ZFSet.omega.{u}))))) ↔
      CaptureBranch.From Ω π R α := by
  simp only [D0F.fromD0, D0F.eval_ball, D0F.eval_iff, D0F.eval_pairMem, D0F.eval,
    D0F.eval_reindex, D0F.eval_downRel, envCons_zero, envCons_succ]
  refine forall₂_congr fun β hβ ↦ forall₂_congr fun l hl ↦ ?_
  refine iff_congr Iff.rfl (and_congr_right fun hαβ ↦ ?_)
  have hf := hL.func β hβ α hα hαβ
  have hfn := isFunction_of_isFunc hf
  have hdown_mem : ∀ k, (∃ g, ZFSet.pair (ZFSet.pair β α) g ∈ π ∧ ZFSet.pair l k ∈ g) ↔
      ZFSet.pair l k ∈ apply π (ZFSet.pair β α) := fun k ↦ by
    rw [apply, ZFSet.mem_sUnion]
    exact ⟨fun ⟨g, hp, hlk⟩ ↦ ⟨g, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hp⟩, hp⟩, hlk⟩,
      fun ⟨g, hg, hlk⟩ ↦ ⟨g, (ZFSet.mem_sep.mp hg).2, hlk⟩⟩
  have hren : ∀ k,
      (envCons k (envCons l (envCons β (envCons Ω (envCons π (envCons R (envCons α
        (fun _ ↦ ZFSet.omega.{u})))))))) ∘
        (fun | 0 => 4 | 1 => 2 | 2 => 6 | 3 => 1 | _ => 0) =
      envCons π (envCons β (envCons α (envCons l (fun _ ↦ k)))) := fun _ ↦ by
    funext i; rcases i with _ | _ | _ | _ | _ <;> rfl
  constructor
  · rintro ⟨k, -, hrel, hkR⟩
    rw [hren k] at hrel
    have hkeq : down π β α l = k :=
      apply_eq_of_mem hfn ((hdown_mem k).mp hrel)
    rwa [hkeq]
  · intro hR
    have hdk : down π β α l ∈ ZFSet.omega.{u} := apply_mem_codomain hf hl
    refine ⟨down π β α l, hdk, ?_, hR⟩
    rw [hren (down π β α l)]
    have hpair := pair_apply_mem hfn (by
      obtain ⟨y, hy, _⟩ := hf.2 l hl
      exact mem_dom.mpr ⟨y, hy⟩)
    exact (hdown_mem (down π β α l)).mpr hpair

end TopologyByExample.Forcing.CaptureWideModels
