/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SwitchOrdinals
public import TopologyByExample.Forcing.Logic.PermutationBounds

/-!
# Preserving the Hartogs number

The first uncountable ordinal has the same label in both structures.
In fact this works with any fixed bound in place of the naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace Switch

variable (s : Switch M)

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] {s} {w a b : M.Domain}

theorem fixed_bound (ha : s.turn a = a) (hb : s.turn b = b) :
    s.model.BoundedBy a b ↔ M.BoundedBy a b := by
  have h := (Perm.ident M).bounded_fixed (a := a) hb
  rwa [Perm.lift_ident, ha] at h

namespace Nonregular

variable (h : s.Nonregular w)

include h

omit [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] in
theorem arithmetic : s.Arithmetic w := ⟨h.natural, h.numbers, h.reals⟩

theorem hartogs (ha : s.turn a = a) : s.model.Hartogs a b ↔ M.Hartogs a b := by
  unfold Hartogs
  rw [h.ordinal]
  refine and_congr_right fun ho => and_congr (not_congr (fixed_bound (h.old_fixed ho) ha)) ?_
  refine forall_congr' fun x => ?_
  change (s.model.mem x b → _) ↔ _
  rw [s.mem_fixed (h.old_fixed ho)]
  exact imp_congr_right fun hx => fixed_bound (h.old_fixed (ho.mem hx)) ha

theorem ex_hartogs {P Q : M.Domain → Prop} (e : ∀ κ, M.Hartogs w κ → (P κ ↔ Q κ)) :
    (∃ κ, s.model.Hartogs w κ ∧ P κ) ↔ ∃ κ, M.Hartogs w κ ∧ Q κ :=
  exists_congr fun κ => by rw [h.hartogs h.arithmetic.fixed]; exact and_congr_right (e κ)

end Nonregular

end Switch

end TopologyByExample.Forcing.MembershipModel
