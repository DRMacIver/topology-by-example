/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Invariance
public import TopologyByExample.Forcing.Logic.PermutationCube

/-!
# Changing Foundation with Cantor space fixed

The switch preserves the internal description of the cube
and its topology, not just the answer to the splitting question.
Each of the following statements can be used on its own or in
a conjunction with other invariant sentences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula


open MembershipModel MembershipModel.Topology

namespace SwitchInvariant

/-- Any property of spaces which commutes with relabeling can
be transferred on the canonical binary cube on ω. -/
theorem cantor {φ : ZFFormula} (hc : φ.IsSentence)
    (F : (M : MembershipModel.{u}) → M.Domain → M.Domain → M.Domain → Prop)
    (e : ∀ M, M.Holds φ ↔ OnCantor M (F M))
    (hi : ∀ {M : MembershipModel.{u}} [M.Has .extensionality] [M.Has .pairing]
      [M.Has .union] [M.Has .powerset] [M.Has .separation] {s : Switch M} {w X τ : M.Domain}
      (p : Perm M), s.Arithmetic w →
      (F s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔ F M w X τ)) :
    SwitchInvariant.{u} φ := by
  refine ⟨hc, ?_⟩
  intro M _ _ _ _ _ _ s w hs
  have h := hs.arithmetic
  let p := Perm.ident M
  have he : (p.lift s).send w = w := (Perm.lift_ident s w).trans h.fixed
  rw [e, e]
  exact p.onCantor h he fun _ _ => hi (p.lift s) h

theorem cantorSequential : SwitchInvariant.{u} CantorSequential.formula :=
  cantor CantorSequential.closed Sequential CantorSequential.holds fun p h => p.sequential h

theorem cantorSeqCompact : SwitchInvariant.{u} CantorSeqCompact.formula :=
  cantor CantorSeqCompact.closed SeqCompact CantorSeqCompact.holds fun p h => p.seqCompact h

theorem cantorFrechet : SwitchInvariant.{u} CantorFrechet.formula :=
  cantor CantorFrechet.closed FrechetUrysohn CantorFrechet.holds fun p h => p.frechet h

theorem cantorTight : SwitchInvariant.{u} CantorTight.formula :=
  cantor CantorTight.closed CountablyTight CantorTight.holds fun p h => p.countablyTight h

theorem cantorCompact : SwitchInvariant.{u} CantorCompact.formula :=
  cantor CantorCompact.closed Compact CantorCompact.holds fun p h => p.compact h

end SwitchInvariant

end TopologyByExample.Forcing
