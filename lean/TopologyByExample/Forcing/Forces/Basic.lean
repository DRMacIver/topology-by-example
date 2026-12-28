/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.AtomicDefinable

/-!
# The forcing relation

The forcing relation for all formulas. It passes to stronger conditions, holds at `p` if it holds
densely below `p`, and is definable in the ground model for each formula.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Kunen's weak forcing relation `Forces poset φ p ρ` (`p ⊩* φ(ρ)`), defined by structural
recursion on `φ : ZFFormula`. -/
def Forces (poset : ForcingPoset M) : ZFFormula → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop
  | .mem i j, p, ρ => ForcesMem poset p (ρ i) (ρ j)
  | .eq i j, p, ρ => ForcesEq poset p (ρ i) (ρ j)
  | .not φ, p, ρ => p ∈ poset.P ∧ ∀ q ∈ poset.P, poset.Le q p → ¬ Forces poset φ q ρ
  | .and φ ψ, p, ρ => Forces poset φ p ρ ∧ Forces poset ψ p ρ
  | .ex φ, p, ρ =>
      p ∈ poset.P ∧ ∀ q ∈ poset.P, poset.Le q p →
        ∃ r ∈ poset.P, poset.Le r q ∧ ∃ τ ∈ M, IsName poset.P τ ∧
          Forces poset φ r (envCons τ ρ)

theorem Forces.mem_P {poset : ForcingPoset M} {φ : ZFFormula} {p : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (h : Forces poset φ p ρ) : p ∈ poset.P := by
  induction φ generalizing p ρ with
  | mem _ _ => exact ForcesMem.mem_P h
  | eq _ _ => exact ForcesEq.mem_P h
  | not _ _ => exact h.1
  | and _ _ ih₁ _ => exact ih₁ h.1
  | ex _ _ => exact h.1

/-- **Extension (Monotonicity) Lemma:** stronger conditions force everything weaker conditions
force. -/
theorem Forces.mono {poset : ForcingPoset M} {φ : ZFFormula} {p q : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (h : Forces poset φ p ρ) (hqp : poset.Le q p) :
    Forces poset φ q ρ := by
  induction φ generalizing p q ρ with
  | mem i j => exact ForcesMem.mono h hqp
  | eq i j => exact ForcesEq.mono h hqp
  | not φ _ =>
    exact ⟨hqp.mem_left, fun r hr hrq => h.2 r hr (hrq.trans hqp)⟩
  | and φ ψ ih₁ ih₂ =>
    exact ⟨ih₁ h.1 hqp, ih₂ h.2 hqp⟩
  | ex φ _ =>
    exact ⟨hqp.mem_left, fun r hr hrq => h.2 r hr (hrq.trans hqp)⟩

/-- **Density Lemma:** if the conditions forcing `φ` are dense below `p`, then `p` already
forces `φ`. -/
theorem Forces.of_dense {poset : ForcingPoset M} {φ : ZFFormula} {p : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (hp : p ∈ poset.P)
    (hdense : ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ poset.P, poset.Le r q ∧ Forces poset φ r ρ) :
    Forces poset φ p ρ := by
  induction φ generalizing p ρ with
  | mem i j => exact ForcesMem.of_dense hp hdense
  | eq i j => exact ForcesEq.of_dense hp hdense
  | not φ _ =>
    refine ⟨hp, fun q hq hqp hqφ => ?_⟩
    obtain ⟨r, hr, hrq, hrn⟩ := hdense q hq hqp
    exact hrn.2 r hr (poset.le_refl r hr) (hqφ.mono hrq)
  | and φ ψ ih₁ ih₂ =>
    refine ⟨ih₁ hp fun q hq hqp => ?_, ih₂ hp fun q hq hqp => ?_⟩
    · obtain ⟨r, hr, hrq, hrφ, _⟩ := hdense q hq hqp
      exact ⟨r, hr, hrq, hrφ⟩
    · obtain ⟨r, hr, hrq, _, hrψ⟩ := hdense q hq hqp
      exact ⟨r, hr, hrq, hrψ⟩
  | ex φ _ =>
    refine ⟨hp, fun q hq hqp => ?_⟩
    obtain ⟨u, hu, huq, huEx⟩ := hdense q hq hqp
    obtain ⟨r, hr, hru, rest⟩ := huEx.2 u hu (poset.le_refl u hu)
    exact ⟨r, hr, hru.trans huq, rest⟩

/-- **Definability Lemma:** for every formula `φ : ZFFormula`, the forcing relation
`Forces poset φ (ρ 0) (fun i => ρ (i + 1))` is definable in `M`. -/
theorem definable_forces (poset : ForcingPoset M) (φ : ZFFormula) :
    DefinablePred M (fun ρ => Forces poset φ (ρ 0) (fun i => ρ (i + 1))) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNameDef := definable1_isName poset.P_mem
  induction φ with
  | mem i j =>
    exact (definable3_forcesMem poset).reindex (fun | 0 => 0 | 1 => i + 1 | 2 => j + 1 | n => n)
  | eq i j =>
    exact (definable3_forcesEq poset).reindex (fun | 0 => 0 | 1 => i + 1 | 2 => j + 1 | n => n)
  | not φ ih =>
    have h1 : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) → ¬ Forces poset φ (ρ 0) (fun i => ρ (i + 2))) :=
      (poset.delta0_le 0 1).toDefinable.imp
        (ih.reindex (fun | 0 => 0 | n + 1 => n + 2)).not
    exact (DefinablePred.mem_const poset.P_mem 0).and
      (DefinablePred.ball_const hTrans poset.P_mem h1)
  | and φ ψ ih₁ ih₂ =>
    exact ih₁.and ih₂
  | ex φ ih =>
    -- At level `∃ τ ∈ M` (0=τ, 1=r, 2=q, 3=p, n+4=ρ_n):
    -- `ih` expects `(0=r, 1=τ, n+2=ρ_n)` → reindex `0 ↦ 1, 1 ↦ 0, n+2 ↦ n+4`!
    have hTau : DefinablePred M (fun ρ =>
        IsName poset.P (ρ 0) ∧
          Forces poset φ (ρ 1) (envCons (ρ 0) (fun i => ρ (i + 4)))) := by
      have h2 := ih.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4)
      refine hNameDef.and (h2.of_iff fun ρ _ => ?_)
      have heq : (fun i => (ρ ∘ fun | 0 => 1 | 1 => 0 | n + 2 => n + 4) (i + 1)) =
          envCons (ρ 0) (fun i => ρ (i + 4)) := by
        funext i; cases i <;> rfl
      change Forces poset φ (ρ 1) (fun i => (ρ ∘ fun | 0 => 1 | 1 => 0 | n + 2 => n + 4) (i + 1)) ↔
        Forces poset φ (ρ 1) (envCons (ρ 0) (fun i => ρ (i + 4)))
      rw [heq]
    have hR : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) ∧
          ∃ τ ∈ M, IsName poset.P τ ∧
            Forces poset φ (ρ 0) (envCons τ (fun i => ρ (i + 3)))) :=
      (poset.delta0_le 0 1).toDefinable.and (DefinablePred.ex hTau)
    have hQ : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) →
          ∃ r ∈ poset.P, poset.Le r (ρ 0) ∧
            ∃ τ ∈ M, IsName poset.P τ ∧
              Forces poset φ r (envCons τ (fun i => ρ (i + 2)))) :=
      (poset.delta0_le 0 1).toDefinable.imp (DefinablePred.bex_const hTrans poset.P_mem hR)
    exact (DefinablePred.mem_const poset.P_mem 0).and
      (DefinablePred.ball_const hTrans poset.P_mem hQ)

/-- Definability of `fun p => Forces poset φ p ρ` as a unary predicate on `p` for fixed
parameters `ρ` in `M`. -/
theorem definable1_forces (poset : ForcingPoset M) (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) :
    Definable1 M (fun p => Forces poset φ p ρ) := by
  obtain ⟨ψ, σ, hσ, hψ⟩ := definable_forces poset φ
  -- Pull back `interleave (envCons p ρ) σ` using a single parameter sequence `interleave ρ σ`!
  -- Specifically, `ρ' := fun i => p` at 0 and `ρ (i - 1)` at `i ≥ 1` has parameters `ρ` and `σ`.
  refine ⟨ψ.reindex (fun n => if n = 0 then 0 else if n % 2 = 0 then 2 * (2 * (n / 2 - 1)) + 1
    else 2 * (2 * (n / 2) + 1) + 1), interleave ρ σ, interleave_mem hρ hσ, fun η hη => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave η (interleave ρ σ) ∘
      (fun n => if n = 0 then 0 else if n % 2 = 0 then 2 * (2 * (n / 2 - 1)) + 1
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
  have harg : ∀ i, envCons (η 0) ρ i ∈ M := fun i => by
    cases i with | zero => exact hη 0 | succ i => exact hρ i
  simpa using hψ (envCons (η 0) ρ) harg

end TopologyByExample.Forcing
