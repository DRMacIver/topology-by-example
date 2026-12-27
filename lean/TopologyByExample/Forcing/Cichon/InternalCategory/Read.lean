/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Codes
public import TopologyByExample.Forcing.Cichon.InternalCategory.Codes

/-!
# Reading real codes at Boolean points

We replace a failed density test by the constantly full sequence of word
families. It codes the empty meagre set. Both encoding and decoding real
codes use only countable operations at points of the algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open BooleanCategory Point Preparation Filter

/-- A dense code on every input, with all words selected when density fails. -/
def checkedCode (c : ℕ → ℕ) : Code :=
  fun n s => (wordCode c).Dense → wordCode c n s

theorem checked_eq {c : ℕ → ℕ} (h : (wordCode c).Dense) : checkedCode c = wordCode c :=
  funext fun _ => funext fun _ => propext ⟨fun hc => hc h, fun he _ => he⟩

theorem dense_checked (c : ℕ → ℕ) : (checkedCode c).Dense := by
  by_cases h : (wordCode c).Dense
  · rw [checked_eq h]
    exact h
  exact fun _ s => ⟨s, List.prefix_refl _, fun hd => (h hd).elim⟩

theorem checked_misses (c x : ℕ → ℕ) : (checkedCode c).Misses x ↔ MeagreRegion c x := by
  by_cases h : (wordCode c).Dense
  · rw [checked_eq h, MeagreRegion, and_iff_right h]
  refine iff_of_false ?_ fun hm => h hm.1
  rintro ⟨N, hN⟩
  exact hN N le_rfl ⟨_, fun hd => (h hd).elim, begins_initial x 0⟩

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem named_wordCode (c : RealName B) : Code.Named (fun w => wordCode (real w c)) :=
  fun n s => (readable_read (c (testIndex n s))).test fun k => k ≠ 0

theorem represented_dense (c : RealName B) :
    Represented (fun w => (wordCode (real w c)).Dense) :=
  Represented.all fun n => Represented.all fun s => Represented.some fun t =>
    (Represented.const (s <+: t)).conj (named_wordCode c n t)

theorem named_checked (c : RealName B) : Code.Named (fun w => checkedCode (real w c)) :=
  fun n s => (represented_dense c).imp (named_wordCode c n s)

theorem readable_write (C : MeagreCode B) (i : ℕ) :
    Readable (fun w => writeCode (C.atPoint w) i) := by
  have he : Represented (fun w => ∃ n s, testIndex n s = i ∧ C.atPoint w n s) :=
    Represented.some fun n => Represented.some fun s =>
      (Represented.const _).conj (C.represented n s)
  intro k
  refine ((he.conj (Represented.const (1 = k))).disj
    (he.neg.conj (Represented.const (0 = k)))).congr ?_
  intro w
  simp only [writeCode]
  split
  next h => simp [h]
  next h => simp [h]

end TopologyByExample.Forcing.Reflection
