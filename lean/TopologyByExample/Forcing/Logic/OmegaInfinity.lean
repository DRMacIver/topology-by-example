/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.NaturalGrowth

/-!
# Two presentations of Infinity

Existence of a set passing the bounded ordinal test for ω is
equivalent to existence of an inductive set over Extensionality
and Separation. Only the least inductive set is used for arithmetic.
The implication does not assert uniqueness of the bounded test
in the absence of Foundation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

theorem Naturals.isOmega [M.Has .separation] {w : M.Domain} (hw : M.Naturals w)
    (ρ : Nat → M.Domain) : M.eval (ZFFormula.isOmega 0) (cons w ρ) := by
  simp only [ZFFormula.isOmega, isOrdinal, isTransitive, ZFFormula.subset, eval_and,
    eval_ball, eval_bex, eval_isEmpty, eval_isSucc, eval_or, eval_mem, cons_zero, cons_succ]
  exact ⟨⟨fun _ hn => hw.down hn, fun _ hn _ hi => hw.transitive hn hi⟩,
    hw.zero, hw.step, fun _ => hw.zero_or_next⟩

theorem omega_of_infinity [M.Has .extensionality] [M.Has .separation]
    (h : M.profile .infinity) : M.profile .omegaInfinity := by
  letI : M.Has .infinity := ⟨h⟩
  obtain ⟨w, hw⟩ := exists_naturals (M := M)
  rintro _ rfl ρ
  exact ⟨w, hw.isOmega ρ⟩

/-- Inductive Infinity follows directly from the ordinal presentation. -/
theorem infinity_of_omega (h : M.profile .omegaInfinity) : M.profile .infinity := by
  obtain ⟨d⟩ := M.nonempty
  obtain ⟨w, _, he, hs, _⟩ := h _ rfl (fun _ => d)
  rintro _ rfl ρ
  obtain ⟨t, ht⟩ : ∃ t, M.eval (isInductiveSet 0) (cons t (fun _ => d)) :=
    ⟨w, he, hs⟩
  have hi := (M.eval_isInductiveSet 0 _).mp ht
  exact ⟨t, (M.eval_isInductiveSet 0 (cons t ρ)).mpr hi⟩

theorem omega_iff_infinity [M.Has .extensionality] [M.Has .separation] :
    M.profile .omegaInfinity ↔ M.profile .infinity :=
  ⟨infinity_of_omega, omega_of_infinity⟩


end TopologyByExample.Forcing.MembershipModel
