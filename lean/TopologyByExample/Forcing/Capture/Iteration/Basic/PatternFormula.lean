/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Lib
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Compare
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Order
public import TopologyByExample.Forcing.Capture.Iteration.Basic.RowFormula

/-!
# The prefix order in a uniform formula

At a cut of the preparation the domain of the comparison table is
the ordinal of the cut. The union of the preparation filter supplies
the patterns. Together they determine the order, without parameters
depending on a larger preparation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel CapturePatterns

open TreePoset CaptureFormula FormulaMeta

variable {t s : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Forgetting the tags of a condition is a uniform operation. -/
theorem guide_term (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ guide (t V ρ) (s V ρ) := by
  have h : Term.{u} fun _ _ ρ ↦ guide (ρ 0) (ρ 1) := by
    refine Term.of_mem (fun _ _ _ h ↦ guideOn_mem (h 1) (h 0)) ?_
    have hp : Uniform.{u} fun V _ ρ ↦ ∃ i ∈ dom (ρ 1), ∃ n ∈ ρ 2,
        ρ 0 = ZFSet.pair i n ∧ ∃ ξ ∈ V, ZFSet.pair i (ZFSet.pair n ξ) ∈ ρ 1 := by
      uform_auto
    refine hp.of_iff fun V _ ρ hρ ↦ ?_
    rw [guide, ZFSet.mem_pairSep]
    constructor
    · rintro ⟨i, hi, n, hn, e, ξ, _, h⟩
      exact ⟨i, hi, n, hn, e, ξ, h⟩
    rintro ⟨i, hi, n, hn, e, ξ, h⟩
    exact ⟨i, hi, n, hn, e, ξ, trans (ran_mem (ran_mem (hρ 1)))
      (mem_ran.mpr ⟨_, mem_ran.mpr ⟨_, h⟩⟩), h⟩
  have hh := h.substitute (.cons ht (.last hs))
  exact hh

private theorem finites (ht : Term t) :
    Term fun V _ ρ ↦ b3FinSubsetsIn V (t V ρ) := by
  have h : Term.{u} fun V _ ρ ↦ b3FinSubsetsIn V (ρ 0) := by
    refine Term.of_mem (fun _ _ _ h ↦ b3FinSubsetsIn_mem (h 0)) ?_
    have hp : Uniform.{u} fun V _ ρ ↦ ρ 0 ⊆ ρ 1 ∧ IsFiniteIn V (ρ 0) := by uform_auto
    exact hp.of_iff fun _ _ _ h ↦ (and_iff_right (h 0)).symm.trans (mem_b3FinSubsetsIn (h 1)).symm
  exact h.substitute (.last ht)

/-- Coherence of two assignments is uniformly definable. -/
theorem uniform_coherentIn : Uniform.{u} fun V _ ρ ↦ CoherentIn V (ρ 0) (ρ 1) (ρ 2) := by
  unfold CoherentIn
  uform_auto [finites]

/-- The allowed patterns on a domain and its anchor family. -/
theorem uniform_patterns (wide : Bool) :
    Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ patterns V (ρ 1) (ρ 2) wide := by
  have hl : Term.{u} fun V _ _ ↦ letters V wide := by cases wide <;> [exact .omega; exact .aleph1]
  have h : Uniform.{u} fun V _ ρ ↦ ρ 0 ⊆ ZFSet.prod (ρ 1) (letters V wide) ∧
      IsFunction (ρ 0) ∧ IsCountableIn V (dom (ρ 0)) ∧
      ∀ t ∈ ρ 2, CoherentIn V (ρ 1) (ρ 0) t := by
    uform_auto [u_isFunction, uniform_coherentIn, hl]
  refine h.of_iff fun V _ ρ hρ ↦ ?_
  rw [patterns, ZFSet.mem_sep, mem_assignments (hρ 1), and_iff_right (hρ 0)]
  simp only [and_assoc]

/-- The carrier through the last coordinate of the current preparation. -/
def InPool (V : Set ZFSet.{u}) [TransitiveModel V] (D B p : ZFSet.{u}) : Prop :=
  p ⊆ ZFSet.prod D (entries V true) ∧ IsFunction p ∧ dom p ⊆ D ∧
    guide p (aleph1In V) ∈ patterns V D B true

theorem uniform_inPool : Uniform.{u} fun V _ ρ ↦ InPool V (ρ 0) (ρ 1) (ρ 2) := by
  unfold InPool
  refine Uniform.and ?_ (Uniform.and ?_ (Uniform.and ?_ ?_))
  · exact sub (.var 2) (term_prod (.var 0) (entries_term true))
  · exact u_isFunction.reindex (fun _ ↦ 2)
  · exact sub (term_dom (.var 2)) (.var 0)
  · have hh := (uniform_patterns.{u} true).substitute
      (.cons (guide_term (.var 2) .aleph1) (.cons (.var 0) (.last (.var 1))))
    exact hh

theorem uniform_extends : Uniform.{u} fun _ _ ρ ↦ Extends (ρ 0) (ρ 1) (ρ 2) := by
  unfold Extends Test
  uform_auto

end TopologyByExample.Forcing.CaptureIteration
