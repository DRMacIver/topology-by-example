/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Envelope
public import TopologyByExample.Forcing.Capture.Signs.Tests.Grading
public import TopologyByExample.Forcing.Capture.Signs.Tests.Motive

/-!
# A common test for a finite set of requests

The earlier conditions and all numerical and variable requests have
one sufficient test on the signs. The table of probes and the upper
bound on the exceptional columns are independent of the parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Motive

open Language Germ Walsh Program

variable {W v t Z : ZFSet.{u}} {n p : ℕ} {P J : Size.{u}} {K : Columns.{u}}

variable (A : Motive S B W n p)

/-- Hypotheses on the earlier conditions at one parameter. -/
structure Ready (J : Size.{u}) (t : ZFSet.{u}) (d : ℕ) : Prop where
  /-- The variables are allowed. -/
  pool : A.Allowed t
  /-- The named variables are distinct at every retained letter. -/
  distinct : ∀ l, A.prior t l → Function.Injective fun i ↦ atLetter (A.names i) t l
  /-- The fields have one common bound. -/
  limited : ∀ l, A.prior t l → ∀ j, Weight (A.field t l j) d d
  /-- Moving labels escape past values and residuals have small coefficients. -/
  large : ∀ m : ℕ, J fun l ↦ A.prior t l ∧
    (∀ i j, ∀ a < m, atLetter (A.names i) t l ≠ seq (A.names j) t a) ∧
    ∀ j s, |A.field t l j s| ≤ threshold m

/-- The signs and tolerances hold, as well as the earlier conditions. -/
def Fits (t : ZFSet.{u}) (e : Fin n → Bool) (r : ℕ) (Z l : ZFSet.{u}) :=
  A.prior t l ∧ (∀ i, atLetter (A.names i) t l ∈ Z ↔ e i = true) ∧
    ∀ j, |value (A.field t l j) (signs Z (A.bases j) t)| < threshold r

variable {A} {d r : ℕ} {e : Fin n → Bool}

/-- A changed vocabulary preserves the coefficient bound. -/
theorem Ready.screen (ha : A.Ready J t d) (hr : Reserve V P J K)
    (hi : A.Includes v t) (m : ℕ) :
    J (Screen (A.prior t) (A.indexes v t) (A.fields v t) m) := by
  refine hr.mono (ha.large m) ?_
  rintro l hl ⟨hp, hx, hc⟩
  refine ⟨hp, fun i he ↦ ?_, fun j s ↦ ?_⟩
  · obtain ⟨a, ha, j, he⟩ := mem_past.mp he
    exact hx i j a ha ((hi.names l hl i).symm.trans
      ((congrArg (seq v t) he.symm).trans (hi.names _ (zfNat_mem_omega a) j)))
  by_cases h : s ∈ Set.range (Finset.map (move v t (A.bases j) t))
  · obtain ⟨s, rfl⟩ := h
    rw [fields, carry_map]
    exact hc j s
  rw [fields, carry_zero _ _ h, abs_zero]
  exact (threshold_pos m).le

theorem Ready.injective (ha : A.Ready J t d) (hi : A.Includes v t)
    (l) (hl : A.prior t l) : Function.Injective (A.indexes v t l) :=
  fun i j he ↦ ha.distinct l hl ((hi.names l (A.nat hl) i).symm.trans
    ((congrArg (seq v t) he).trans (hi.names l (A.nat hl) j)))

theorem Includes.fits (hi : A.Includes v t) (ht : t ∈ S) {l : ZFSet.{u}}
    (h : Pass (A.prior t) (A.indexes v t) e (A.fields v t) (threshold r) (signs Z v t) l) :
    A.Fits t e r Z l := by
  refine ⟨h.1, fun i ↦ ?_, fun j ↦ ?_⟩
  · rw [← hi.sign Z l (A.nat h.1), h.2.1]
  rw [← hi.value ht]
  exact h.2.2 j

/-- For this collection of requests it suffices to pass all valid rows in
one table of probes, on a basis restricted to the given pool. -/
theorem test_signs (D : Frame V S X B) (hs : Stored V S B)
    (hr : Reserve V P J K) (hq : Selects V (language D) J K)
    (hw : W ∈ B) (hω : ZFSet.omega ⊆ W)
    (A : Motive S B W n p) (e : Fin n → Bool) (r k : ℕ) :
    ∃ ξ ∈ aleph1In V, ∃ v, Basis S B W v ∧ ∃ g ∈ B, ∀ t ∈ S,
      ∀ d, A.Ready J t d → ∀ Z, Grade g t v Z → ∀ b, Beyond V ξ k b →
        J (fun l ↦ A.Fits t e r Z l ∧ K b l) := by
  let := numerical D hs
  obtain ⟨v, hv, hh⟩ := A.common D hs hw hω
  obtain ⟨ξ, hξ, E, hE, he⟩ := hq A.test (A.labels hv) (A.coefficients hv) r e k
  obtain ⟨g, hg, hg'⟩ := store_exam hE
  refine ⟨_, hξ, v, hv, _, hg, fun t ht d ha Z hz b hb ↦ ?_⟩
  have hi := hh t ht ha.pool
  have hl (l) (hl : A.prior t l) (j : Fin p) :
      Weight (A.fields v t l j) d d := (ha.limited l hl j).carry _
  rw [Grade, hg' t ht] at hz
  exact hr.mono (he _ ht (ha.screen hr hi) (ha.injective hi) d d hl _ hz b hb)
    fun _ _ h ↦ ⟨hi.fits ht h.1, h.2⟩

end Motive

end TopologyByExample.Forcing.CaptureSmall
