/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureHull.Atomic

/-!
# Uniform forcing in the cardinal bounds

Forcing over a fixed structure can be computed by a formula in
that structure. Here the formula is independent of the transitive
model in which the computation is carried out.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureHull

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J J' I₀ I₁ : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CaptureSymmetry ZFFormula

variable {M' : CTM.{u}} {Λ : Layout M} {κ : ZFSet.{u}}

/-- The argument list for a forcing formula. -/
abbrev args (P : ForcingPoset V) (p : ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) :=
  envCons P.P (envCons P.le (envCons p ρ))

/-- Arguments of an internal test. -/
theorem Fits.args_mem (h : Fits P θ) (hp : p ∈ space V θ) {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ space V θ) (i : ℕ) : args P p ρ i ∈ space V θ := by
  rcases i with _ | _ | _ | i
  exacts [h.points, h.order, hp, hρ i]

/-- A formula defines the indicated forcing test in all sufficiently large structures. -/
def Represents (φ ψ : ZFFormula) :=
  ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V) {θ}, Fits P θ →
    ∀ {p : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}, p ∈ space V θ → (∀ i, ρ i ∈ space V θ) →
    (Realize (space V θ) ψ (args P p ρ) ↔ ForcesInHTheta P θ φ p ρ)

private theorem known (ψ : ZFFormula) :
    PureFormula fun U : Set ZFSet.{u} ↦ Realize U ψ := ⟨ψ, fun _ _ _ _ ↦ Iff.rfl⟩

private theorem negation {φ ψ : ZFFormula} (h : Represents.{u} φ ψ) :
    ∃ χ, Represents.{u} (.not φ) χ := by
  let swap : ℕ → ℕ := fun | 0 => 1 | 1 => 2 | 2 => 0 | i+3 => i+4
  obtain ⟨χ, hχ⟩ := (PureDelta0.mem 2 0).toPureFormula.and (PureFormula.ball 0
    ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp ((known.{u} ψ).reindex swap).not))
  refine ⟨χ, fun P θ hP p ρ hp hρ ↦ ?_⟩
  rw [hχ _ (fun _ _ ha hb ↦ hP.down ha hb) _ (hP.args_mem hp hρ), ForcesInHTheta]
  refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun hq ↦
    imp_congr_right fun _ ↦ not_congr ?_
  have he : envCons q (args P p ρ) ∘ swap = args P q ρ := by
    funext i
    rcases i with _ | _ | _ | _ <;> rfl
  rw [he]
  exact h P hP (hP.down hP.points hq) hρ

private theorem witness {φ ψ : ZFFormula} (h : Represents.{u} φ ψ) :
    ∃ χ, Represents.{u} (.ex φ) χ := by
  let shift : ℕ → ℕ := fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 0 | i+4 => i+6
  obtain ⟨χ, hχ⟩ := (PureDelta0.mem 2 0).toPureFormula.and (PureFormula.ball 0
    ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp (PureFormula.bex 1
      ((PureDelta0.pair_mem 0 1 3).toPureFormula.and (PureFormula.ex
        ((name_test.{u}.reindex (fun | 0 => 3 | _ => 0)).and ((known ψ).reindex shift)))))))
  refine ⟨χ, fun P θ hP p ρ hp hρ ↦ ?_⟩
  rw [hχ _ (fun _ _ ha hb ↦ hP.down ha hb) _ (hP.args_mem hp hρ), ForcesInHTheta]
  refine and_congr_right fun _ ↦ forall_congr' fun q ↦ imp_congr_right fun _ ↦
    imp_congr_right fun _ ↦ exists_congr fun r ↦ and_congr_right fun hr ↦
      and_congr_right fun _ ↦ exists_congr fun σ ↦ and_congr_right fun hs ↦
        and_congr (named_iff hP.toSize hP.points hs) ?_
  have he : envCons σ (envCons r (envCons q (args P p ρ))) ∘ shift =
      args P r (envCons σ ρ) := by
    funext i
    rcases i with _ | _ | _ | _ | _ <;> rfl
  rw [he]
  exact h P hP (hP.down hP.points hr) (fun i ↦ by cases i <;> [exact hs; exact hρ _])

/-- Uniform representation of the forcing relation. -/
theorem formula (φ : ZFFormula) : ∃ ψ, Represents.{u} φ ψ := by
  induction φ with
  | eq i j =>
    obtain ⟨ψ, hψ⟩ := equality.{u}
    let f : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨ψ.reindex f, fun P θ hP p ρ hp hρ ↦ ?_⟩
    rw [realize_reindex, ForcesInHTheta]
    exact hψ P hP _ (fun i ↦ hP.args_mem hp hρ (f i)) rfl rfl
  | mem i j =>
    obtain ⟨ψ, hψ⟩ := membership.{u}
    let f : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => i + 3 | _ => j + 3
    refine ⟨ψ.reindex f, fun P θ hP p ρ hp hρ ↦ ?_⟩
    rw [realize_reindex, ForcesInHTheta]
    exact hψ P hP _ (fun i ↦ hP.args_mem hp hρ (f i)) rfl rfl
  | and φ ψ hl hr =>
    obtain ⟨a, ha⟩ := hl
    obtain ⟨b, hb⟩ := hr
    refine ⟨a.and b, fun P θ hP p ρ hp hρ ↦ ?_⟩
    rw [realize_and, ForcesInHTheta, ha P hP hp hρ, hb P hP hp hρ]
  | not φ ih =>
    obtain ⟨_, h⟩ := ih
    exact negation h
  | ex φ ih =>
    obtain ⟨_, h⟩ := ih
    exact witness h

end TopologyByExample.Forcing.CaptureHull
