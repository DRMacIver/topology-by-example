/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FlagAcyclic

/-!
# Acyclicity from a common lower map

If a monotone map lies below the identity and below a
constant map, the identity on cohomology factors through
a point.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

namespace Flags

variable {P : Type} [PartialOrder P]

theorem acyclic_of_lower (p : P) (w : P →o P)
    (hi : w ≤ OrderHom.id) (hp : w ≤ OrderHom.const _ p) : Acyclic (Flags P) := by
  have he (x : H (Flags P)) : x = act (toPoint _ ≫ pt p) x := by
    have e := (compare_act hi x).symm.trans (compare_act hp x)
    rwa [map_id, act_id, map_const] at e
  refine ⟨⟨pt p⟩, ⟨H.one_ne_zero (OrderHom.const _ p), ?_⟩, ?_⟩
  · intro x hx
    rw [he x, act_comp]
    rcases (Simplex.acyclic 0).scalar.scalar (pure_act (pt p) hx) with h | h
    · exact Or.inl (by rw [h, map_zero])
    · exact Or.inr (by rw [h, act_one])
  · rw [positiveAcyclic_iff]
    intro n a ha _
    rw [he (cl a), act_comp, (Simplex.acyclic 0).zero (pure_act (pt p) ha.on_cl)
      (Nat.succ_pos _), map_zero]

end Flags

end TopologyByExample.CellLike
