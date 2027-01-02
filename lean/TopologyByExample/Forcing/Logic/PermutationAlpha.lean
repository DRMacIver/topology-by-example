/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationTopology
public import TopologyByExample.Forcing.Logic.Alpha

/-!
# Transport of the α-properties

Renaming the point set acts on each input set and on the amalgam.
In particular the witness is still a subset of the union of the inputs.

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

theorem finiteDifference (h : s.Arithmetic w) :
    FiniteDifference s.model w ((p.lift s).send X) ((p.lift s).send Y) ↔
      FiniteDifference M w X Y :=
  (p.lift s).ex fun _ => and_congr p.difference (p.finite h)

theorem finiteIntersection (h : s.Arithmetic w) :
    FiniteIntersection s.model w ((p.lift s).send X) ((p.lift s).send Y) ↔
      FiniteIntersection M w X Y :=
  (p.lift s).ex fun _ => and_congr p.inter (p.finite h)

theorem convergingSet (h : s.Arithmetic w) :
    ConvergingSet s.model w (((p.lift s).lift s).send τ) (p.send x) ((p.lift s).send D) ↔
      ConvergingSet M w τ x D :=
  and_congr (p.countable h) (and_congr (not_congr (p.finite h))
    ((p.lift s).all_mem fun _ _ => imp_congr p.member (p.finiteDifference h)))

theorem amalgamates (h : s.Arithmetic w) {R S : M.Domain → M.Domain → Prop}
    (hr : ∀ D A, R ((p.lift s).send D) ((p.lift s).send A) ↔ S D A) :
    Amalgamates s.model w R ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      Amalgamates M w S X τ :=
  p.all_mem fun _ _ => ((p.lift s).sequence s).all fun _ => imp_congr (p.families h)
    (imp_congr (h.all fun _ _ => (p.lift s).value fun _ => p.convergingSet h)
      (p.ex_sub fun _ _ => and_congr
        (p.all_mem fun _ _ => h.ex fun _ _ => (p.lift s).value fun _ => p.member)
        (and_congr (p.convergingSet h) (h.all fun _ _ => (p.lift s).value fun _ => hr _ _))))

theorem alphaOne (h : s.Arithmetic w) :
    AlphaOne s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔ AlphaOne M w X τ :=
  p.amalgamates h fun _ _ => p.finiteDifference h

theorem alphaTwo (h : s.Arithmetic w) :
    AlphaTwo s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔ AlphaTwo M w X τ :=
  p.amalgamates h fun _ _ => not_congr (p.finiteIntersection h)

theorem _root_.TopologyByExample.Forcing.MembershipModel.Switch.Arithmetic.al_iff
    (h : s.Arithmetic w) : Al s.model ↔ Al M :=
  let p := Perm.ident M
  h.exists_naturals (p.spaces fun _ _ => imp_congr (p.alphaTwo h) (p.alphaOne h))

end Perm

end TopologyByExample.Forcing.MembershipModel
