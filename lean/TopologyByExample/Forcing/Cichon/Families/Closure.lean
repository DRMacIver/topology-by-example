/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Reverse

/-!
# Closure of internal reals under pointwise computations

For a fixed operation producing real names on every represented input,
all sufficiently closed countable hulls contain the chosen name for
each visible input. Every real of the generic extension then has its
output in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open Preparation Filter Point

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

/-- A unary operation readable one coordinate at a time acts on the entire internal
space of reals in all sufficiently closed frames. -/
theorem eventually_inside_map (hc : BooleanCCC B) (F : (ℕ → ℕ) → ℕ → ℕ)
    (hr : ∀ x : RealName B, ∀ n, Readable fun w => F (real w x) n) :
    ∀ᶠ t in frames B, ∀ a, Inside t.N a → Inside t.N (F a) := by
  choose f hf using fun x => real_name (f := fun w => F (real w x)) (hr x)
  filter_upwards [eventually_inside hc,
    eventually_frame (eventually_at (nameCode B) fun x => nameCode B (f x)),
    eventually_point (nameCode B) (fun x w => real w (f x) = F (real w x)) hf]
    with t hi hs he a ha
  obtain ⟨x, hx, rfl⟩ := (hi a).mp ha
  exact (hi _).mpr ⟨f x, hs x hx, he x hx⟩

end TopologyByExample.Forcing.Reflection
