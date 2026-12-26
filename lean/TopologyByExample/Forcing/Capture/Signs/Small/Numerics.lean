/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Signals

/-!
# Uniform tests on a list of signs and a series

A single ground formula, with a token in the ground model, reads each
test needed during the construction of the guides. It applies without
any restriction on the coefficients supplied by a later model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Program

open Language Walsh

/-- The numerical part of a request about one letter. -/
abbrev Query := Series ℕ → (ℕ → Bool) → ℕ → Prop

/-- A single program and a ground token work on all inputs. -/
def Implements (V : Set ZFSet.{u}) (Q : Query) :=
  ∃ R, Routine.{u} R ∧ ∃ k ∈ V, ∀ e x v t Z n,
    R k (input e x v t Z) (zfNat n) ↔ Q (series e x) (signs Z v t) n

open Classical in
/-- The sign sequence read from the oracle. -/
def votes (m : Language.{u}) (f : Oracle.{u}) (i : ℕ) :=
  decide (f (m.write ((1 : ℕ), i)) = m.write (0 : ℕ))

theorem votes_iff (m : Language.{u}) (f : Oracle.{u}) (i : ℕ) :
    votes m f i = true ↔ f (m.write ((1 : ℕ), i)) = m.write (0 : ℕ) := by
  classical
  exact decide_eq_true_iff

theorem votes_input (m : Language.{u}) (e x v t Z : ZFSet.{u}) :
    votes m (oracle (input e x v t Z)) = signs Z v t := by
  funext i
  exact Bool.eq_iff_iff.mpr ((votes_iff m _ _).trans (vote m e x v t Z i))

/-- Convert an arithmetic specification into a uniform test. -/
theorem implements {m : Language.{u}} (hs : Stored V m.space m.tests) {Q : Query}
    (h : m.Arith (fun _ f n ↦ Q (m.realAt f 0) (votes m f) n)) :
    Implements V Q := by
  obtain ⟨R, hr, k, hk, he⟩ := uniform_arith hs lookup h
  refine ⟨R, hr, k, hk, fun e x v t Z n ↦ ?_⟩
  have h := he _ (total m (input e x v t Z)) n
  rw [votes_input, funext (coeff m e x v t Z)] at h
  exact h

variable {m : Language.{u}} [Numerical m]

theorem expansion : m.Expansion (fun _ f (_ : ℕ) ↦
    (m.realAt f 0 : Series ℕ)) :=
  (Scalar.realAt m 0).comp Simple.id.snd.fn

theorem evaluation : m.Scalar (fun _ f (_ : ℕ) ↦ value (m.realAt f 0) (votes m f)) := by
  apply Expansion.eval expansion
  apply Arith.of_iff _ (fun _ _ f _ p ↦ (votes_iff m f p.2).symm)
  aform

theorem scalar_threshold : m.Scalar fun _ _ n ↦ threshold n := by
  refine (Scalar.of_fraction ((Fn.const 1).pair ((Fn.const 0).pair Fn.id))).of_eq ?_
  intro _ _ _
  simp [fraction, threshold]

/-- Degree and total absolute mass are bounded by the same integer. -/
def Limited : Query := fun F _ n ↦ Weight F n n

/-- Every coefficient is below the given threshold in absolute value. -/
def Light : Query := fun F _ n ↦ ∀ s, |F s| ≤ threshold n

/-- The value is small at the displayed signs. -/
def Passes : Query := fun F z n ↦ |value F z| < threshold n

/-- The value is larger than a given negative lower bound. -/
def Exceeds : Query := fun F z n ↦ -threshold n < value F z

variable (m) (hs : Stored V m.space m.tests)

include hs

theorem limited : Implements V Limited :=
  implements hs (expansion.weight Fn.id (Scalar.of_nat Fn.id))

theorem light : Implements V Light := by
  apply implements hs
  unfold Light
  apply Arith.all
  exact Scalar.le ((Scalar.realAt m 0).comp Simple.id.snd.fn).abs
    (scalar_threshold.comp Simple.id.fst.fn)

theorem passes : Implements V Passes := implements hs (evaluation.abs.lt scalar_threshold)

theorem exceeds : Implements V Exceeds := implements hs (scalar_threshold.neg.lt evaluation)

end Program

end TopologyByExample.Forcing.CaptureSmall
