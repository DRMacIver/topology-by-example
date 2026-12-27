/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.LinkedAverage
public import TopologyByExample.Forcing.Cichon.Bookkeeping.Random
public import TopologyByExample.Forcing.Cichon.Iterands.Bounds
public import TopologyByExample.Forcing.Cichon.Iterands.Limits
public import TopologyByExample.Forcing.Cichon.Iterands.Linked
public import TopologyByExample.Forcing.Cichon.Preparation.Coding

/-!
# Four tasks for the matrix iteration

Given a set of earlier names, add a single bound for it. Localization, eventual
domination and eventual difference use finite stems. The null-set avoidance
task uses a small random forcing. Only the eventual-difference task needs the
whole family of earlier names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation

variable {T B C : Type u} [CompleteBooleanAlgebra B] [CompleteBooleanAlgebra C]
variable {κ : Cardinal.{u}}

/-- The stage order for the specified bounding problem. -/
def task (T : Type u) (i : Fin 4) (s : Set (RealName B)) : Step (Letter T) B :=
  if i = 1 then Letter.encode T (Random.step s) else Letter.encode T (Stem.step i s)

theorem task_linked (T : Type u) (i : Fin 4) (s : Set (RealName B)) :
    (task T i s).Linked := by
  unfold task
  split
  · exact Letter.encode_linked T (Random.ccc s)
  · exact Letter.encode_linked T (Stem.ccc i s)

variable (hT : ℵ₀ ≤ #T) (hB : #(RealName B) ≤ #T)

include hT hB

private theorem sizes (s : Set (RealName B)) : max ℵ₀ #s ≤ #T :=
  max_le hT ((mk_set_le _).trans hB)

theorem task_few (i : Fin 4) (s : Set (RealName B)) (hu : ℵ₀ < κ) (hs : #s < κ) :
    (task T i s).Few κ := by
  unfold task
  split
  · rw [Letter.encode_eq ((Random.mk_label_le s).trans (sizes hT hB s))]
    exact Step.few_decoder _ _ ((Random.mk_label_le s).trans_lt (max_lt hu hs))
  · rw [Letter.encode_eq ((Stem.mk_label_le i s).trans (sizes hT hB s))]
    exact Step.few_decoder _ _ ((Stem.mk_label_le i s).trans_lt (max_lt hu hs))

theorem task_average (s : Set (RealName B)) : (task T 1 s).Average := by
  rw [task, ite_eq_left rfl, Letter.encode_eq ((Random.mk_label_le s).trans (sizes hT hB s))]
  exact Decoder.average _ (Random.average s)

theorem task_centered (i : Fin 4) (hi : 2 ≤ i) (s : Set (RealName B)) :
    (task T i s).Centered := by
  rw [task, ite_eq_right (show i ≠ 1 by omega),
    Letter.encode_eq ((Stem.mk_label_le i s).trans (sizes hT hB s))]
  exact Decoder.centered _ (Stem.centered i s hi)

theorem task_limits : (task T 3 (Set.univ : Set (RealName B))).Limits := by
  rw [task, ite_eq_right (show (3 : Fin 4) ≠ 1 by decide),
    Letter.encode_eq ((Stem.mk_label_le 3 Set.univ).trans (sizes hT hB _))]
  exact Decoder.limits _ (Stem.limits B)

theorem task_bounds (i : Fin 4) (s : Set (RealName B)) (e : CompleteLatticeHom B C)
    (f : Letter T → C) (hf : (task T i s).Generic e f) :
    ∃ y : RealName C, ∀ x ∈ s, bound i (mapReal e x) y := by
  by_cases hi : i = 1
  · subst i
    rw [task, ite_eq_left rfl] at hf
    obtain ⟨g, hg⟩ := Letter.encode_generic
      ((Random.mk_label_le s).trans (sizes hT hB s)) hf
    exact Random.bounds s e g hg
  · rw [task, ite_eq_right hi] at hf
    obtain ⟨g, hg⟩ := Letter.encode_generic
      ((Stem.mk_label_le i s).trans (sizes hT hB s)) hf
    exact Stem.bounds i s hi e g hg

end TopologyByExample.Forcing.Preparation
