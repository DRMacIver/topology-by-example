/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrivateExtension

/-!
# Counting points in the extension by two leaves

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.Cardinals.Unfloored

open PrivateExtension

/-- The original point has no leaf label and the other two points retain theirs. -/
@[expose] public def privateAddresses (X : Type) : PrivateExtension X ≃ X × Option Bool where
  toFun
    | base x => (x, none)
    | leaf x i => (x, some i)
  invFun
    | (x, none) => base x
    | (x, some i) => leaf x i
  left_inv := by rintro (_ | _) <;> rfl
  right_inv := by rintro ⟨x, _ | _⟩ <;> rfl

end TopologyByExample.Cardinals.Unfloored
