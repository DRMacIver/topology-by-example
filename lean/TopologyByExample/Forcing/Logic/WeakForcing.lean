/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Conditions

/-!
# Weak forcing on a domain of names

An existential assertion only requires densely many witnesses.
A single name witnessing it at the original condition is a stronger
requirement which can fail in symmetric forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}

/-- The forcing relation under an assignment of names to free variables. -/
def force (S : NameModel P) (p : P.Condition) : ZFFormula → (Nat → S.Name) → Prop
  | .mem i j, ρ => S.mem p (ρ i) (ρ j)
  | .eq i j, ρ => S.eq p (ρ i) (ρ j)
  | .not φ, ρ => ∀ q, P.le q p → ¬ S.force q φ ρ
  | .and φ ψ, ρ => S.force p φ ρ ∧ S.force p ψ ρ
  | .ex φ, ρ => P.DenseBelow p (fun q => ∃ x, S.force q φ (cons x ρ))

/-- A condition forces the formula under every assignment. -/
def Forces (S : NameModel P) (p : P.Condition) (φ : ZFFormula) : Prop :=
  ∀ ρ, S.force p φ ρ

/-- A condition forces a theory, including all instances of its schemas. -/
def ForcesTheory (S : NameModel P) (p : P.Condition) (T : ZFFormula → Prop) : Prop :=
  ∀ φ, T φ → S.Forces p φ

theorem regular (S : NameModel P) (φ : ZFFormula) (ρ : Nat → S.Name) :
    P.Regular (fun p => S.force p φ ρ) := by
  induction φ with
  | mem i j => exact S.regular_mem (ρ i) (ρ j)
  | eq i j => exact S.regular_eq (ρ i) (ρ j)
  | and _ _ h k => exact h.and k
  | not _ h => exact h.neg
  | ex φ _ => exact P.regular_dense (fun q => ∃ x, S.force q φ (cons x ρ))

theorem force.mono (h : S.force p φ ρ) (hle : P.le q p) : S.force q φ ρ :=
  (S.regular φ ρ).mono h hle

theorem force.of_dense (h : P.DenseBelow p (fun q => S.force q φ ρ)) : S.force p φ ρ :=
  (S.regular φ ρ).of_dense h

theorem force.conflict (h : S.force p φ ρ) (k : S.force p (.not φ) ρ) : False :=
  k p (P.refl p) h

/-- A failure to force is witnessed by a strengthening forcing the opposite. -/
theorem below_not (h : ¬ S.force p φ ρ) : ∃ q, P.le q p ∧ S.force q (.not φ) ρ := by
  apply Classical.byContradiction
  intro hn
  apply h
  refine .of_dense fun q hq => Classical.byContradiction fun he => ?_
  exact hn ⟨q, hq, fun r hr h => he ⟨r, hr, h⟩⟩

theorem decides (S : NameModel P) (p : P.Condition) (φ : ZFFormula) (ρ : Nat → S.Name) :
    P.DenseBelow p (fun q => S.force q φ ρ ∨ S.force q (.not φ) ρ) := by
  intro q _
  by_cases h : S.force q φ ρ
  · exact ⟨q, P.refl q, .inl h⟩
  obtain ⟨r, hr, hn⟩ := below_not h
  exact ⟨r, hr, .inr hn⟩

theorem force_congr (h : ∀ i < φ.freeBound, ρ i = σ i) : S.force p φ ρ ↔ S.force p φ σ := by
  induction φ generalizing p ρ σ with
  | mem i j | eq i j =>
    simp only [freeBound] at h
    simp only [force, h i (by omega), h j (by omega)]
  | not φ ih =>
    exact forall_congr' fun _ => forall_congr' fun _ => not_congr (ih h)
  | and φ ψ ih ik =>
    simp only [freeBound] at h
    exact and_congr (ih fun i hi => h i (by omega)) (ik fun i hi => h i (by omega))
  | ex φ ih =>
    refine forall_congr' fun _ => forall_congr' fun _ =>
      exists_congr fun _ => and_congr_right fun _ => exists_congr fun x => ih ?_
    intro i hi
    simp only [freeBound] at h
    cases i with
    | zero => rfl
    | succ i => exact h i (by omega)

theorem force_reindex (f : Nat → Nat) : S.force p (φ.reindex f) ρ ↔ S.force p φ (ρ ∘ f) := by
  induction φ generalizing p ρ f with
  | mem _ _ | eq _ _ => rfl
  | not φ ih => exact forall_congr' fun _ => forall_congr' fun _ => not_congr (ih f)
  | and φ ψ ih ik => exact and_congr (ih f) (ik f)
  | ex φ ih =>
    refine forall_congr' fun _ => forall_congr' fun _ =>
      exists_congr fun r => and_congr_right fun _ => exists_congr fun x => ?_
    have h : cons x ρ ∘ liftMap f = cons x (ρ ∘ f) := by
      funext i
      cases i <;> rfl
    exact (ih (p := r) (ρ := cons x ρ) (liftMap f)).trans (by rw [h])

theorem force_subst0 (k : Nat) : S.force p (φ.subst0 k) ρ ↔ S.force p φ (cons (ρ k) ρ) := by
  rw [subst0, force_reindex]
  apply force_congr
  intro i _
  cases i <;> rfl

theorem force_shift_one (x : S.Name) :
    S.force p (φ.shift 1) (cons x ρ) ↔ S.force p φ ρ :=
  force_reindex (· + 1)

theorem forces_iff (h : φ.IsSentence) (ρ : Nat → S.Name) : S.Forces p φ ↔ S.force p φ ρ :=
  ⟨fun hf => hf ρ, fun hf _ =>
    (force_congr (fun _ hi => (Nat.not_lt_zero _ (h ▸ hi)).elim)).mp hf⟩

theorem Forces.mono (h : S.Forces p φ) (hle : P.le q p) : S.Forces q φ :=
  fun ρ => (h ρ).mono hle

theorem Forces.conflict (h : S.Forces p φ) (k : S.Forces p (.not φ)) : False := by
  obtain ⟨x⟩ := S.nonempty
  exact (h (fun _ => x)).conflict (k _)

end NameModel

end TopologyByExample.Forcing
