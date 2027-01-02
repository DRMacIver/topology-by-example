/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.AtomicDefinable
public import TopologyByExample.Forcing.FormulaMeta.Substitution

/-!
# The forcing relation

The forcing relation for all formulas. It passes to stronger conditions, holds at `p` if it holds
densely below `p`, and is definable in the ground model for each formula. The parameter `H` of
`ForcesOver` specifies which names can witness existential statements.
Ordinary forcing uses all names.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
The generalization to a class of names was written by Codex (OpenAI's AI model)
working under his direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveZF M]

/-- Kunen's weak forcing relation `ForcesOver poset H φ p ρ` (`p ⊩* φ(ρ)`), defined by structural
recursion on `φ : ZFFormula`. -/
def ForcesOver (poset : ForcingPoset M) (H : ZFSet.{u} → Prop) :
    ZFFormula → ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop
  | .mem i j, p, ρ => ForcesMem poset p (ρ i) (ρ j)
  | .eq i j, p, ρ => ForcesEq poset p (ρ i) (ρ j)
  | .not φ, p, ρ => p ∈ poset.P ∧ ∀ q ∈ poset.P, poset.Le q p → ¬ ForcesOver poset H φ q ρ
  | .and φ ψ, p, ρ => ForcesOver poset H φ p ρ ∧ ForcesOver poset H ψ p ρ
  | .ex φ, p, ρ =>
      p ∈ poset.P ∧ ∀ q ∈ poset.P, poset.Le q p →
        ∃ r ∈ poset.P, poset.Le r q ∧ ∃ τ ∈ M, H τ ∧
          ForcesOver poset H φ r (envCons τ ρ)

variable {H : ZFSet.{u} → Prop}

theorem ForcesOver.mem_P {poset : ForcingPoset M} {φ : ZFFormula} {p : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (h : ForcesOver poset H φ p ρ) : p ∈ poset.P := by
  induction φ generalizing p ρ with
  | mem _ _ => exact ForcesMem.mem_P h
  | eq _ _ => exact ForcesEq.mem_P h
  | not _ _ => exact h.1
  | and _ _ ih₁ _ => exact ih₁ h.1
  | ex _ _ => exact h.1

/-- Only the finitely many relevant parameters matter, even when the
assignment of names itself has no finite support. -/
theorem ForcesOver.congr {poset : ForcingPoset M} {φ : ZFFormula} {p : ZFSet.{u}}
    {ρ σ : ℕ → ZFSet.{u}} (h : ForcesOver poset H φ p ρ)
    (e : ∀ i < φ.freeBound, ρ i = σ i) : ForcesOver poset H φ p σ := by
  induction φ generalizing p ρ σ with
  | mem i j | eq i j =>
    simp only [ZFFormula.freeBound] at e
    simp only [ForcesOver, e i (by omega), e j (by omega)] at h ⊢
    exact h
  | not _ ih =>
    exact ⟨h.1, fun q hq hqp h' => h.2 q hq hqp (ih h' fun i hi => (e i hi).symm)⟩
  | and _ _ ih ik =>
    simp only [ZFFormula.freeBound] at e
    exact ⟨ih h.1 fun i hi => e i (by omega), ik h.2 fun i hi => e i (by omega)⟩
  | ex _ ih =>
    simp only [ZFFormula.freeBound] at e
    refine ⟨h.1, fun q hq hqp => ?_⟩
    obtain ⟨r, hr, hrq, τ, hτ, hn, hf⟩ := h.2 q hq hqp
    refine ⟨r, hr, hrq, τ, hτ, hn, ih hf fun i hi => ?_⟩
    cases i with
    | zero => rfl
    | succ i => exact e i (by omega)

/-- **Extension (Monotonicity) Lemma:** stronger conditions force everything weaker conditions
force. -/
theorem ForcesOver.mono {poset : ForcingPoset M} {φ : ZFFormula} {p q : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (h : ForcesOver poset H φ p ρ) (hqp : poset.Le q p) :
    ForcesOver poset H φ q ρ := by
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
theorem ForcesOver.of_dense {poset : ForcingPoset M} {φ : ZFFormula} {p : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (hp : p ∈ poset.P)
    (hdense : ∀ q ∈ poset.P, poset.Le q p →
      ∃ r ∈ poset.P, poset.Le r q ∧ ForcesOver poset H φ r ρ) :
    ForcesOver poset H φ p ρ := by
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
`ForcesOver poset H φ (ρ 0) (fun i => ρ (i + 1))` is definable in `M`. -/
theorem definable_forcesOver (poset : ForcingPoset M) (hNameDef : Definable1 M H)
    (φ : ZFFormula) :
    DefinablePred M (fun ρ => ForcesOver poset H φ (ρ 0) (fun i => ρ (i + 1))) := by
  have hTrans := TransitiveModel.trans (M := M)
  induction φ with
  | mem i j =>
    exact (definable3_forcesMem poset).reindex (fun | 0 => 0 | 1 => i + 1 | 2 => j + 1 | n => n)
  | eq i j =>
    exact (definable3_forcesEq poset).reindex (fun | 0 => 0 | 1 => i + 1 | 2 => j + 1 | n => n)
  | not φ ih =>
    have h1 : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) → ¬ ForcesOver poset H φ (ρ 0) (fun i => ρ (i + 2))) :=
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
        H (ρ 0) ∧
          ForcesOver poset H φ (ρ 1) (envCons (ρ 0) (fun i => ρ (i + 4)))) := by
      have h2 := ih.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4)
      refine hNameDef.and (h2.of_iff fun ρ _ => ?_)
      have heq : (fun i => (ρ ∘ fun | 0 => 1 | 1 => 0 | n + 2 => n + 4) (i + 1)) =
          envCons (ρ 0) (fun i => ρ (i + 4)) := by
        funext i; cases i <;> rfl
      change ForcesOver poset H φ (ρ 1)
        (fun i => (ρ ∘ fun | 0 => 1 | 1 => 0 | n + 2 => n + 4) (i + 1)) ↔
        ForcesOver poset H φ (ρ 1) (envCons (ρ 0) (fun i => ρ (i + 4)))
      rw [heq]
    have hR : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) ∧
          ∃ τ ∈ M, H τ ∧
            ForcesOver poset H φ (ρ 0) (envCons τ (fun i => ρ (i + 3)))) :=
      (poset.delta0_le 0 1).toDefinable.and (DefinablePred.ex hTau)
    have hQ : DefinablePred M (fun ρ =>
        poset.Le (ρ 0) (ρ 1) →
          ∃ r ∈ poset.P, poset.Le r (ρ 0) ∧
            ∃ τ ∈ M, H τ ∧
              ForcesOver poset H φ r (envCons τ (fun i => ρ (i + 2)))) :=
      (poset.delta0_le 0 1).toDefinable.imp (DefinablePred.bex_const hTrans poset.P_mem hR)
    exact (DefinablePred.mem_const poset.P_mem 0).and
      (DefinablePred.ball_const hTrans poset.P_mem hQ)

/-- Specialise the forcing relation to a variable condition and any definable
assignment. This includes fixed parameters and any number of leading variables. -/
theorem definable_forcesOver_apply (poset : ForcingPoset M) (hH : Definable1 M H)
    (φ : ZFFormula) {p : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {f : (ℕ → ZFSet.{u}) → ℕ → ZFSet.{u}} (hp : DefTerm M p) (hf : DefTerms M f) :
    DefinablePred M fun ρ ↦ ForcesOver poset H φ (p ρ) (f ρ) :=
  (definable_forcesOver poset hH φ).substitute (.cons hp hf)

theorem definable1_forcesOver (poset : ForcingPoset M) (hH : Definable1 M H)
    (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    Definable1 M (fun p ↦ ForcesOver poset H φ p ρ) :=
  definable_forcesOver_apply poset hH φ (.var 0) (.params hρ)

theorem definable2_forcesOver (poset : ForcingPoset M) (hH : Definable1 M H)
    (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    Definable2 M (fun p x ↦ ForcesOver poset H φ p (envCons x ρ)) :=
  definable_forcesOver_apply poset hH φ (.var 0) (.cons (.var 1) (.params hρ))

theorem definable3_forcesOver (poset : ForcingPoset M) (hH : Definable1 M H)
    (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M) :
    Definable3 M (fun p x y ↦ ForcesOver poset H φ p (envCons x (envCons y ρ))) :=
  definable_forcesOver_apply poset hH φ (.var 0) (.cons (.var 1) (.cons (.var 2) (.params hρ)))

/-- Ordinary forcing quantifies over all names in the ground model. -/
abbrev Forces (poset : ForcingPoset M) := ForcesOver poset (IsName poset.P)

theorem Forces.mem_P {poset : ForcingPoset M} {φ : ZFFormula} {p : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (h : Forces poset φ p ρ) : p ∈ poset.P :=
  ForcesOver.mem_P h

theorem Forces.mono {poset : ForcingPoset M} {φ : ZFFormula} {p q : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (h : Forces poset φ p ρ) (hqp : poset.Le q p) :
    Forces poset φ q ρ :=
  ForcesOver.mono h hqp

theorem Forces.of_dense {poset : ForcingPoset M} {φ : ZFFormula} {p : ZFSet.{u}}
    {ρ : ℕ → ZFSet.{u}} (hp : p ∈ poset.P)
    (hdense : ∀ q ∈ poset.P, poset.Le q p → ∃ r ∈ poset.P, poset.Le r q ∧ Forces poset φ r ρ) :
    Forces poset φ p ρ :=
  ForcesOver.of_dense hp hdense

theorem definable_forces (poset : ForcingPoset M) (φ : ZFFormula) :
    DefinablePred M (fun ρ => Forces poset φ (ρ 0) (fun i => ρ (i + 1))) :=
  definable_forcesOver poset (definable1_isName poset.P_mem) φ

theorem definable1_forces (poset : ForcingPoset M) (φ : ZFFormula) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) :
    Definable1 M (fun p => Forces poset φ p ρ) :=
  definable1_forcesOver poset (definable1_isName poset.P_mem) φ hρ

end TopologyByExample.Forcing
