/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Image

/-!
# Pair projections and cases in internal expressions

These operations are total set expressions. The projections return the
empty set on a non-pair. The conditional rule checks both branches in the
same model, with a definable test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- First component of a Kuratowski pair. -/
def pairLeft (p : ZFSet.{u}) := ZFSet.sUnion (dom {p})

/-- Second component of a Kuratowski pair. -/
def pairRight (p : ZFSet.{u}) := ZFSet.sUnion (ran {p})

@[simp] theorem pairLeft_pair (x y : ZFSet.{u}) : pairLeft (ZFSet.pair x y) = x := by
  have h : dom {ZFSet.pair x y} = {x} := by
    ext z
    simp [mem_dom, ZFSet.pair_inj]
  rw [pairLeft, h, ZFSet.sUnion_singleton]

@[simp] theorem pairRight_pair (x y : ZFSet.{u}) : pairRight (ZFSet.pair x y) = y := by
  have h : ran {ZFSet.pair x y} = {y} := by
    ext z
    simp [mem_ran, ZFSet.pair_inj]
  rw [pairRight, h, ZFSet.sUnion_singleton]

namespace DefTerm

variable {M : Set ZFSet.{u}} [TransitiveZF M] {s t : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem left (ht : DefTerm M t) : DefTerm M fun ρ ↦ pairLeft (t ρ) :=
  ht.singleton.dom.sUnion

theorem right (ht : DefTerm M t) : DefTerm M fun ρ ↦ pairRight (t ρ) :=
  ht.singleton.ran.sUnion

omit [TransitiveZF M] in
theorem branch {R : (ℕ → ZFSet.{u}) → Prop} {d : ∀ ρ, Decidable (R ρ)}
    (hr : DefinablePred M R) (hs : DefTerm M s) (ht : DefTerm M t) :
    DefTerm M fun ρ ↦ @ite _ (R ρ) (d ρ) (s ρ) (t ρ) := by
  have h := hr.reindex (fun i ↦ i + 1)
  refine ⟨fun ρ hρ ↦ ?_, ((h.and hs.graph).or (h.not.and ht.graph)).of_iff fun ρ _ ↦ ?_⟩
  · split
    · exact hs.mem _ hρ
    · exact ht.mem _ hρ
  · simp only [Function.comp_def]
    split <;> rename_i htst <;> simp [htst]

end DefTerm

macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine DefTerm.left ?_)

macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine DefTerm.right ?_)

macro_rules
| `(tactic| zfdef_const) => `(tactic| with_reducible refine DefTerm.branch ?_ ?_ ?_)

end TopologyByExample.Forcing
