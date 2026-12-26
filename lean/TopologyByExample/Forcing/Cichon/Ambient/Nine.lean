/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Ambient.Maximum
import Mathlib.Tactic.FinCases

/-!
# Nine prescribed cardinals in their stated order

An interface to Theorem 3.1 of Goldstern, Kellner, Mejía and Shelah
using one weakly increasing sequence of nine cardinals. Reversing the
four upper endpoints is confined to the conversion into paired targets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open Cardinal Thinning

variable (μ : Fin 9 → Cardinal.{u}) (hu : ℵ₁ ≤ μ 0) (hm : Monotone μ)
    (hr : ∀ i : Fin 8, (μ i.castSucc).IsRegular) (hc : μ 8 ^ ℵ₀ = μ 8)

/-- Express nine weakly increasing targets as four nested intervals and
the continuum. No regularity of the continuum is required. -/
def Thinning.Targets.ofNine : Targets.{u} 4 where
  b i := μ ⟨i.val, by omega⟩
  d i := μ ⟨7 - i.val, by omega⟩
  c := μ 8
  uncountable i := (aleph_one_le_iff.mp hu).trans_le (hm (Fin.zero_le _))
  le i := hm (by simp only [Fin.mk_le_mk]; omega)
  le_c i := hm (by omega)
  b_mono _ _ h := hm h
  d_anti _ _ h := hm (by simp only [Fin.mk_le_mk]; omega)
  b_regular i := hr ⟨i.val, by omega⟩
  d_regular i := hr ⟨7 - i.val, by omega⟩
  c_power := hc
  c_uncountable := (aleph_one_le_iff.mp hu).trans_le (hm (Fin.zero_le _))

include hu hm hr hc

/-- Conversion preserves exactly the displayed entries, in order. -/
theorem Cichon.groundEntries_ofNine :
    Cichon.groundEntries (Targets.ofNine μ hu hm hr hc) =
      Fin.cons (α := fun _ => ZFSet.{u}) (ℵ₁ : Cardinal.{u}).ord.toZFSet
        (fun i => (μ i).ord.toZFSet) := by
  funext i
  fin_cases i <;> rfl

/-- A ccc forcing of the exact nine values at the supplied uncollapsed
initial ordinals. In order these are add N, cov N, b, non M, cov M, d,
non N, cof N and the continuum, with ℵ₁ at slot zero. -/
theorem Reflection.maximum_nine :
    ∃ P : ForcingPoset (Set.univ : Set ZFSet.{u}), HasCCC Set.univ P ∧
      Forces P Reflection.valuesFormula.{u} P.one
        (check P.one ∘ Fin.cons (α := fun _ => ZFSet.{u}) (ℵ₁ : Cardinal.{u}).ord.toZFSet
          (fun i => (μ i).ord.toZFSet) ∘ Reflection.slot) := by
  rw [← Cichon.groundEntries_ofNine μ hu hm hr hc]
  exact Reflection.maximum_ambient (Targets.ofNine μ hu hm hr hc)

alias Cichon.maximum_nine := Reflection.maximum_nine

alias Cichon.maximum_ambient := Reflection.maximum_ambient

alias Cichon.diagram_independent := Reflection.diagram_independent

end TopologyByExample.Forcing
