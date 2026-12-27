/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchEnumeration

/-!
# Placing two targets and two spare codes

A small forbidden set rules out fewer than continuum many parameters
in each projection. The spare codes have different uses, one for
countable dense traces and one for isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Cardinal Function TopologicalSpace BernsteinRecursion
open TwinPatches (code_size)

/-- The two target positions and two auxiliary positions. -/
abbrev Place := Bool ⊕ Bool

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y]

/-- A simultaneous pair of target codes, an auxiliary fibre and an untouched fibre. -/
structure Placement (r : Job Y) (p : Place → Code) : Prop where
  target : Target r.row (fun b ↦ p (.inl b))
  distinct : (p (.inl false), r.label false) ≠ (p (.inl true), r.label true)
  apart : ∀ i j, p (.inl i) ≠ p (.inr j)
  extra : p (.inr false) ≠ p (.inr true)

theorem fresh_code {S : Set Code} (hs : #S < 𝔠) : ∃ x, x ∉ S := by
  obtain ⟨x, _, hx⟩ := exists_outside (mk_univ.trans code_size) hs
  exact ⟨x, hx⟩

theorem small_insert {S : Set Code} (hs : #S < 𝔠) (x : Code) :
    #(insert x S : Set Code) < 𝔠 :=
  mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_lt_continuum.le hs)

theorem placement (r : Job Y) {S : Set Code} (hs : #S < 𝔠) :
    ∃ p : Place → Code, Placement r p ∧ ∀ j, p j ∉ S := by
  obtain ⟨g, hi, h⟩ := r.eligible
  let A (b : Bool) := (fun t ↦ g t b) ⁻¹' S
  have ha (b : Bool) : #(A b) < 𝔠 :=
    (mk_preimage_of_injective _ _ (hi b)).trans_lt hs
  obtain ⟨t, ht⟩ := fresh_code ((mk_union_le (A false) (A true)).trans_lt
    (add_lt_of_lt aleph0_lt_continuum.le (ha false) (ha true)))
  have hh := small_insert (small_insert hs (g t true)) (g t false)
  obtain ⟨u, hu⟩ := fresh_code hh
  obtain ⟨v, hv⟩ := fresh_code (small_insert hh u)
  let p : Place → Code := Sum.elim (g t) (fun i ↦ if i then v else u)
  refine ⟨p, ⟨(h t).2, (h t).1, ?_, fun e ↦ hv (Or.inl e.symm)⟩, ?_⟩
  · intro i j e
    cases i <;> cases j
    · exact hu (Or.inl e.symm)
    · exact hv (Or.inr (Or.inl e.symm))
    · exact hu (Or.inr (Or.inl e.symm))
    · exact hv (Or.inr (Or.inr (Or.inl e.symm)))
  rintro (b | b) he
  · cases b
    · exact ht (Or.inl he)
    · exact ht (Or.inr he)
  cases b
  · exact hu (Or.inr (Or.inr he))
  · exact hv (Or.inr (Or.inr (Or.inr he)))

end TopologyByExample.FibrePatches
