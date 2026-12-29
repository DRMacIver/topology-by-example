/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.IterFormula
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.ProfileFormula
import TopologyByExample.Forcing.Model.Elements

/-!
# Books whose iterations force a specified statement

A book for a system of assignments determines an iteration. We can choose the book
by requiring that the top condition of its order force a given statement. For the
horizontal profile this requires no separate reflection argument or chain condition.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model)
and revised by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CaptureFormula FormulaMeta CapturePatterns
open CaptureIteration CaptureIteration.Plan

variable {Φ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], Prop}
  (h : Uniform fun V _ _ ↦ Φ V)

/-- A valid iteration of the full length whose order forces the specified statement. -/
def BookFor (V : Set ZFSet.{u}) [TransitiveModel V] (f B κ : ZFSet.{u}) : Prop :=
  ∃ (S : System V κ B false) (ho : κ.IsOrdinal)
    (I : (⟨κ, B, S, ho⟩ : Plan V false).Iter f κ),
      h.ForcesStatement V I.poset.P I.poset.le ∅

/-- Any proof of validity of the iteration gives the same poset. -/
theorem bookFor_iff {M : CTM.{u}} {f B κ : ZFSet.{u}} {S : System M.carrier κ B false}
    {ho : κ.IsOrdinal} (I : (⟨κ, B, S, ho⟩ : Plan M.carrier false).Iter f κ) :
    BookFor h M.carrier f B κ ↔
      ∀ H (hH : IsGeneric I.poset H), Φ (M.extend I.poset hH).carrier := by
  rw [← h.forcesStatement_iff I.poset]
  constructor
  · rintro ⟨_, _, I', hf⟩
    rwa [show I'.poset = I.poset from by congr 1] at hf
  exact fun hf ↦ ⟨S, ho, I, hf⟩

/-- A uniform formula for the desired books, using only the graphs of the carrier
and order of the iteration besides the forcing assertion. -/
theorem uniform_bookFor :
    Uniform.{u} fun V _ ρ ↦ BookFor h V (ρ 0) (ρ 1) (ρ 2) := by
  have hv : Uniform.{u} fun V _ ρ ↦ ∀ p ∈ V, p ∈ ρ 0 ↔ ValidAt V (ρ 3) (ρ 2) (ρ 3) p :=
    all ((mem (.var 0) (.var 1)).iff (uniform_valid.reindex
      fun | 0 => 4 | 1 => 3 | 2 => 4 | _ => 0))
  have hg : Uniform.{u} fun V _ ρ ↦ IterAt V (ρ 2) (ρ 1) (ρ 0) ∧
      ∃ P ∈ V, (∀ p ∈ V, p ∈ P ↔ ValidAt V (ρ 2) (ρ 1) (ρ 2) p) ∧
      ∃ L ∈ V, (∀ z ∈ V, z ∈ L ↔ ∃ p ∈ P, ∃ q ∈ P, z = ZFSet.pair p q ∧ Extends (ρ 0) p q) ∧
        h.ForcesStatement V P L ∅ := by
    refine .and (uniform_iter.reindex fun | 0 => 2 | 1 => 1 | _ => 0)
      (ex (hv.and (ex (.and ?_ (h.forcesStatement (.var 1) (.var 0) .empty)))))
    uform_auto [uniform_extends]
  refine hg.of_iff fun V _ ρ hρ ↦ ?_
  rw [BookFor, iterAt_iff (hρ 2) (hρ 1) (hρ 0)]
  constructor
  · rintro ⟨⟨S, ho, I⟩, P, hP, hPe, L, hL, hLe, hf⟩
    obtain rfl : P = I.poset.P := (eq_iff_forall_mem hP I.poset.P_mem).mpr fun p hp ↦
      (hPe p hp).trans (mem_iter_iff I hp).symm
    obtain rfl : L = I.poset.le := (eq_iff_forall_mem hL I.poset.le_mem).mpr fun z hz ↦
      (hLe z hz).trans (mem_iter_le_iff I).symm
    exact ⟨S, ho, I, hf⟩
  · rintro ⟨S, ho, I, hf⟩
    exact ⟨⟨S, ho, I⟩, _, I.poset.P_mem, fun p hp ↦ mem_iter_iff I hp, _, I.poset.le_mem,
      fun z _ ↦ mem_iter_le_iff I, hf⟩

/-- The books whose generic extensions have the horizontal profile. -/
abbrev GoodBookIn := BookFor uniform_horProfile.{u}

end TopologyByExample.Forcing.CaptureSymmetry
