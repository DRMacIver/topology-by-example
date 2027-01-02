/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Profile.Rule
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Counting the compatible seven-property assignments

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Alpha.Transversal.Profile

/-- The bits in decreasing order of strength, followed by the two
transversal dichotomies. -/
abbrev Bits := Bool × Bool × Bool × Bool × Bool × Bool × Bool

/-- The bit recording each α property. -/
def alpha (s : Bits) : Kind → Prop
  | .one => s.1
  | .half => s.2.1
  | .two => s.2.2.1
  | .three => s.2.2.2.1
  | .four => s.2.2.2.2.1

/-- The bit recording the full dichotomy. -/
def full (s : Bits) : Prop := s.2.2.2.2.2.1

/-- The bit recording the partial dichotomy. -/
def partialDichotomy (s : Bits) : Prop := s.2.2.2.2.2.2

/-- Check all assignments using only adjacent implications and the
two factorisations. -/
def allowed : Finset Bits :=
  Finset.univ.filter fun ⟨a, b, c, d, e, f, g⟩ ↦
    (a → b) ∧ (b → c) ∧ (c → d) ∧ (d → e) ∧ (b ↔ c ∧ f) ∧ (d ↔ e ∧ g)

theorem mem_allowed (s : Bits) :
    s ∈ allowed ↔ Compatible (alpha s) (full s) (partialDichotomy s) := by
  rcases s with ⟨a, b, c, d, e, f, g⟩
  simp only [allowed, Finset.mem_filter, Finset.mem_univ, true_and, Compatible,
    finalSegment_iff, alpha, full, partialDichotomy, and_assoc]

/-- The rules leave eleven possibilities. -/
theorem card_allowed : allowed.card = 11 := by decide

end TopologyByExample.Alpha.Transversal.Profile
