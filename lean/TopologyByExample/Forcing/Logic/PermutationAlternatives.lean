/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationSequences
public import TopologyByExample.Forcing.Logic.Alternatives

/-!
# Transport of the three alternatives

The partition in the first alternative need only be an internal
partition. The permutation of sequence values does not change its indices.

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

theorem adherentImage : AdherentImage s.model (((p.lift s).lift s).send τ)
    ((p.sequence s).send f) (((ident M).lift s).send A) (p.send x) ↔ AdherentImage M τ f A x :=
  (p.lift s).all_mem fun _ _ => imp_congr p.member
    ((ident M).ex_mem fun _ _ => p.valueIn)

theorem betaSequence (h : s.Arithmetic w) :
    BetaSequence s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ)
      ((p.sequence s).send f) ↔ BetaSequence M w X τ f := by
  have he : ((ident M).lift s).send w = w := (lift_ident s _).trans h.fixed
  unfold BetaSequence
  conv => lhs; rw [← he]
  exact (ident M).all_sub fun _ _ => p.all_mem fun _ _ => imp_congr p.adherentImage
    (((ident M).lift s).ex fun _ => and_congr (ident M).difference
      (not_congr p.adherentImage))

theorem countablePiCharacter (h : s.Arithmetic w) :
    CountablePiCharacter s.model w (((p.lift s).lift s).send τ) (p.send x) ↔
      CountablePiCharacter M w τ x :=
  (p.lift s).ex_sub fun _ _ => and_congr ((p.lift s).countable h)
    (and_congr ((p.lift s).all_mem fun _ _ => p.ex fun _ => p.member)
      ((p.lift s).all_mem fun _ _ => imp_congr p.member ((p.lift s).ex_mem fun _ _ => p.included)))

theorem injectiveOn (h : s.Arithmetic w) :
    InjectiveOn s.model w ((p.sequence s).send f) ↔ InjectiveOn M w f :=
  h.all fun _ _ => h.all fun _ _ => p.value fun _ => p.value fun _ => imp_congr p.eq Iff.rfl

theorem nontrivialSequence (h : s.Arithmetic w) :
    NontrivialSequence s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      NontrivialSequence M w X τ :=
  (p.sequence s).ex fun _ => and_congr (p.sequences h) (p.ex_mem fun _ _ =>
    and_congr (p.injectiveOn h) (p.along h fun _ => id))

theorem _root_.TopologyByExample.Forcing.MembershipModel.Switch.Arithmetic.i_iff
    (h : s.Arithmetic w) : I s.model ↔ I M :=
  let p := Perm.ident M
  h.exists_naturals (p.spaces fun _ _ => imp_congr (not_congr (p.finite h))
    (imp_congr (p.compact h) (imp_congr p.hausdorff
      (or_congr ((p.sequence s).ex fun _ => and_congr (p.sequences h) (p.betaSequence h))
        (or_congr (p.ex_mem fun _ _ => p.countablePiCharacter h) (p.nontrivialSequence h))))))

end Perm

end TopologyByExample.Forcing.MembershipModel
