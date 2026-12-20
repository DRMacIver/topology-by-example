/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.PriorDirectOpen
public import TopologyByExample.Slices.Dispersion.PriorDirectSmall
public import TopologyByExample.Slices.Dispersion.PriorDirectCountable
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.FinCases

/-!
# The fourteen direct assignments

The finite index follows the order of the direct assignments in the
prior table. The constructors also give witnesses for assignments sharing
the same constrained coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.PilotPriorDirect

open Pilot

variable {r : Signs}

/-- Open extensions allow six unconstrained choices. -/
theorem open_rows
    (hg : r.g = true) (hl : r.l = false) (hm : r.m = true) (hs : r.s = true)
    (hc : r.c = true) (ht : r.t = true) (hh : r.h = true) (hA : r.A = false)
    (hF : r.F = true) (hC : r.C = false) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  have he : r = extension r.a r.b r.z r.p r.D true true r.w := by
    cases r
    simp_all [extension]
  rw [he]
  exact open_witness r.a r.b r.z r.p r.D r.w

/-- Closed extensions allow either strong paracompactness sign. -/
theorem closed_rows
    (ha : r.a = true) (hb : r.b = true) (hz : r.z = true) (hp : r.p = true)
    (hg : r.g = true) (hD : r.D = true) (hl : r.l = false) (hm : r.m = true)
    (hc : r.c = false) (ht : r.t = true) (hh : r.h = true) (hw : r.w = true)
    (hA : r.A = false) (hF : r.F = true) (hC : r.C = false) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  have he : r = extension true true true true true r.s false true := by
    cases r
    simp_all [extension]
  rw [he]
  exact closed_choice r.s

/-- Subsingletons allow either fixed-point sign. -/
theorem tiny_rows
    (ha : r.a = true) (hb : r.b = true) (hz : r.z = true) (hp : r.p = true)
    (hg : r.g = true) (hD : r.D = true) (hl : r.l = true) (hm : r.m = true)
    (hs : r.s = true) (hc : r.c = true) (ht : r.t = true) (hh : r.h = true)
    (hw : r.w = true) (hA : r.A = true) (hC : r.C = false) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  have he : r = tiny r.F := by
    cases r
    simp_all [tiny]
  rw [he]
  exact tiny_choice r.F

/-- The circle has nontrivial first homology. -/
theorem circle_row
    (ha : r.a = true) (hb : r.b = true) (hz : r.z = true) (hp : r.p = true)
    (hg : r.g = true) (hD : r.D = true) (hl : r.l = true) (hm : r.m = true)
    (hs : r.s = true) (hc : r.c = true) (ht : r.t = true) (hh : r.h = false)
    (hw : r.w = true) (hA : r.A = true) (hF : r.F = false) (hC : r.C = false) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  have he : r = circleRow := by
    cases r
    simp_all [circleRow]
  rw [he]
  exact ⟨_, _, circle⟩

/-- The countable pair realizes the two indicated combinations of signs. -/
theorem countable_rows
    (ha : r.a = !r.s) (hb : r.b = false) (hz : r.z = true) (hp : r.p = r.s)
    (hg : r.g = false) (hD : r.D = true) (hl : r.l = false) (hm : r.m = false)
    (hc : r.c = true) (ht : r.t = true) (hh : r.h = true) (hw : r.w = true)
    (hA : r.A = false) (hF : r.F = true) (hC : r.C = false) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  have he : r = countableRow r.s := by
    cases r
    simp_all [countableRow]
  rw [he]
  exact countable_choice r.s

/-- The direct assignments indexed in their original order. -/
def profile : Fin 14 → Signs
  | 0 => circleRow
  | 1 => tiny false
  | 2 => extension true true true true true true true true
  | 3 => countableRow false
  | 4 => tiny true
  | 5 => countableRow true
  | 6 => extension true false true true true true true true
  | 7 => extension false true true false true true true true
  | 8 => extension true true true true true true false true
  | 9 => extension true false true false true true true true
  | 10 => extension false false true false true true true true
  | 11 => extension false true true true true true true true
  | 12 => extension false false true true true true true true
  | 13 => extension true true true true true false false true

private def key (r : Signs) : ℕ :=
  r.a.toNat + r.b.toNat * 2 + r.p.toNat * 4 + r.g.toNat * 8 + r.s.toNat * 16 +
    r.c.toNat * 32 + r.h.toNat * 64 + r.A.toNat * 128 + r.F.toNat * 256

/-- These witnesses realize fourteen different assignments. -/
theorem profile_injective : Function.Injective profile := by
  have hd : ∀ i j, key (profile i) = key (profile j) → i = j := by decide
  exact fun i j h ↦ hd i j (congrArg key h)

/-- Each direct assignment is realized in full. -/
theorem witness (i : Fin 14) :
    ∃ (X : Type) (_ : TopologicalSpace X), (profile i).Matches X := by
  fin_cases i
  · exact ⟨_, _, circle⟩
  · exact tiny_choice false
  · exact open_witness true true true true true true
  · exact countable_choice false
  · exact tiny_choice true
  · exact countable_choice true
  · exact open_witness true false true true true true
  · exact open_witness false true true false true true
  · exact closed_choice true
  · exact open_witness true false true false true true
  · exact open_witness false false true false true true
  · exact open_witness false true true true true true
  · exact open_witness false false true true true true
  · exact closed_choice false

assert_standard_axioms witness

end TopologyByExample.PilotPriorDirect
