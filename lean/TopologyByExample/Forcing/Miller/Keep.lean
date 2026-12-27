/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Le
public import TopologyByExample.Forcing.Sequence.Finite

/-!
# Bounded formulas for the Miller fusion order

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The protected split predicate with the natural numbers as a parameter. -/
def MillerProtectedOn (w n T u : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, MillerBounded n t ∧ t ⊆ u ∧ u ∈ T ∧
    (∀ N ∈ w, ∃ k ∈ w, N ∈ k ∧ snoc u k ∈ T) ∧
      ∀ v ∈ T, t ⊆ v → v ⊆ u ∨ u ⊆ v

/-- The protection requirement with the natural numbers as a parameter. -/
def MillerKeepOn (w n R T : ZFSet.{u}) : Prop :=
  ∀ u ∈ T, MillerProtectedOn w n T u →
    (∀ N ∈ w, ∃ k ∈ w, N ∈ k ∧ snoc u k ∈ R) ∧
      ∀ k ∈ w, MillerReserved n T u k → snoc u k ∈ R

namespace PureDelta0

theorem millerBounded (n t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerBounded (ρ n) (ρ t)) :=
  ball t (bex (n + 1) (bex (n + 2) (isPair 1 0 2)))

theorem millerProtected (w n T v : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerProtectedOn (ρ w) (ρ n) (ρ T) (ρ v)) :=
  bex T ((millerBounded (n + 1) 0).and ((subset 0 (v + 1)).and
    ((mem (v + 1) (T + 1)).and ((millerSplit (w + 1) (T + 1) (v + 1)).and
      (ball (T + 1) ((subset 1 0).imp ((subset 0 (v + 2)).or (subset (v + 2) 0))))))))

theorem millerReserved (n T v k : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerReserved (ρ n) (ρ T) (ρ v) (ρ k)) :=
  bex n ((subset 0 (k + 1)).and ((snoc_mem (T + 1) (v + 1) (k + 1)).and
    (ball (k + 1) ((subset 1 0).imp (snoc_mem (T + 2) (v + 2) 0).not))))

theorem millerKeep (w n R T : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    MillerKeepOn (ρ w) (ρ n) (ρ R) (ρ T)) :=
  ball T ((millerProtected (w + 1) (n + 1) (T + 1) 0).imp
    ((millerSplit (w + 1) (R + 1) 0).and (ball (w + 1)
      ((millerReserved (n + 2) (T + 2) 1 0).imp (snoc_mem (R + 2) 1 0)))))

end PureDelta0

/-- The bounded formula for preservation specializes to the actual order
when the two tree and inclusion hypotheses are known. -/
theorem millerLeAt_iff_keep {n R T : ZFSet.{u}} (h : (millerPoset M).Le R T) :
    MillerLeAt M n R T ↔ MillerKeepOn ZFSet.omega n R T :=
  ⟨And.right, fun hk ↦ ⟨h, hk⟩⟩

theorem DefinablePred.millerProtected (n T v : ℕ) : DefinablePred M (fun ρ ↦
    MillerProtected (ρ n) (ρ T) (ρ v)) :=
  ((PureDelta0.millerProtected 0 (n + 1) (T + 1) (v + 1)).toDefinablePred (M := M)).spec omega_mem

theorem DefinablePred.millerKeep (n R T : ℕ) : DefinablePred M (fun ρ ↦
    MillerKeep (ρ n) (ρ R) (ρ T)) :=
  ((PureDelta0.millerKeep 0 (n + 1) (R + 1) (T + 1)).toDefinablePred (M := M)).spec omega_mem

theorem DefinablePred.millerLeAt (n R T : ℕ) : DefinablePred M (fun ρ ↦
    MillerLeAt M (ρ n) (ρ R) (ρ T)) :=
  ((millerPoset M).delta0_le R T).toDefinable.and (millerKeep n R T)

end TopologyByExample.Forcing
