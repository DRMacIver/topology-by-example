/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Covers

/-!
# Recognising the first uncountable value

For an uncountable internal minimum, a witness of size at most ℵ₁
is equivalent to equality with ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

variable {N : Set ZFSet.{u}} [TransitiveModel N] {K : ZFSet.{u}} {P : ZFSet.{u} → Prop}

theorem LeastSizeIn.aleph1_iff (h : LeastSizeIn N P K) (hw : ZFSet.omega ∈ K) :
    K = aleph1In N ↔ ∃ d ∈ N, HasInjectionIn N d (aleph1In N) ∧ P d := by
  refine ⟨fun he => he ▸ h.2.2.1, fun hd => ?_⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous h.2.1.1 (isOrdinal_aleph1In (M := N)) with hlt | he | hgt
  · exact (h.2.1.2 _ hw (isCountableIn_of_mem_aleph1In hlt)).elim
  · exact he
  · exact (h.2.2.2 _ hgt hd).elim

end TopologyByExample.Forcing.Reflection
