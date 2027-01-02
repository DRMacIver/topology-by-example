/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationTopology

/-!
# Transporting sequences without an external enumeration

Subsequences are tested on internal cofinal subsets of the model's
natural numbers. A relabeling of the values leaves these sets alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace Perm

open scoped Switch

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] {s : Switch M} (p : Perm M)
  {x y a b X Y A B D w U V τ σ f g : M.Domain}

open Topology

theorem along (h : s.Arithmetic w) (ha : A ⊆ w) :
    Along s.model w (((p.lift s).lift s).send τ) ((p.sequence s).send f) A (p.send y) ↔
      Along M w τ f A y :=
  (p.lift s).all_mem fun _ _ => imp_congr p.member (h.ex fun _ _ =>
    h.all_real ha fun _ hn => imp_congr (h.lt (ha _ hn)) p.valueIn)

theorem seqCompact (h : s.Arithmetic w) :
    SeqCompact s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      SeqCompact M w X τ :=
  (p.sequence s).all fun _ => imp_congr (p.sequences h) (h.ex_sub fun _ ha =>
    and_congr (h.cofinal ha) (p.ex_mem fun _ _ => p.along h ha))

theorem sequential (h : s.Arithmetic w) :
    Sequential s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      Sequential M w X τ :=
  p.all_sub fun _ _ => imp_congr ((p.sequence s).all fun _ =>
    imp_congr (p.sequences h) (p.all_mem fun _ _ =>
      imp_congr (p.along h (fun _ => id)) p.member)) p.closed

end Perm

end TopologyByExample.Forcing.MembershipModel
