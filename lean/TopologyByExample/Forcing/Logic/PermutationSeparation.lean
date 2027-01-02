/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationTopology
public import TopologyByExample.Forcing.Logic.Expansions

/-!
# Transporting separation and covering properties

Point labels determine the labels of closed sets, neighbourhoods,
local bases and disjoint expansions.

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

theorem separates :
    Topology.Separates s.model (((p.lift s).lift s).send τ) ((p.lift s).send A)
      ((p.lift s).send B) ↔ Topology.Separates M τ A B :=
  (p.lift s).ex_mem fun _ _ => (p.lift s).ex_mem fun _ _ => and_congr p.included
    (and_congr p.included (p.all_mem fun _ _ => not_congr p.member))

theorem normal :
    Normal s.model ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔ Normal M X τ :=
  p.all_sub fun _ _ => p.all_sub fun _ _ => imp_congr p.closed (imp_congr p.closed
    (imp_congr (p.all_mem fun _ _ => not_congr p.member) p.separates))

theorem gDelta (h : s.Arithmetic w) :
    GDelta s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ((p.lift s).send A) ↔
      GDelta M w X τ A :=
  (p.lift s).ex_sub fun _ _ => and_congr ((p.lift s).countable h)
    (p.all_mem fun _ _ => iff_congr p.member ((p.lift s).all_mem fun _ _ => p.member))

theorem perfectlyNormal (h : s.Arithmetic w) :
    PerfectlyNormal s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      PerfectlyNormal M w X τ :=
  and_congr p.normal (p.all_sub fun _ _ => imp_congr p.closed (p.gDelta h))

theorem completelyNormal :
    CompletelyNormal s.model ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      CompletelyNormal M X τ :=
  p.all_sub fun _ _ => p.all_sub fun _ _ =>
    imp_congr (p.all_mem fun _ _ => not_congr p.adherent)
      (imp_congr (p.all_mem fun _ _ => not_congr p.adherent) p.separates)

theorem t1 : T1 s.model ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔ T1 M X τ :=
  p.all_mem fun _ _ => p.all_mem fun _ _ => imp_congr (not_congr p.eq)
    ((p.lift s).ex_mem fun _ _ => and_congr p.member (not_congr p.member))

theorem firstCountable (h : s.Arithmetic w) :
    FirstCountable s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      FirstCountable M w X τ :=
  p.all_mem fun _ _ => (p.lift s).ex_sub fun _ _ => and_congr ((p.lift s).countable h)
    (and_congr ((p.lift s).all_mem fun _ _ => p.member)
      ((p.lift s).all_mem fun _ _ => imp_congr p.member
        ((p.lift s).ex_mem fun _ _ => p.included)))

theorem discreteIn : DiscreteIn s.model (((p.lift s).lift s).send τ) ((p.lift s).send D) ↔
    DiscreteIn M τ D :=
  p.all_mem fun _ _ => (p.lift s).ex_mem fun _ _ => and_congr p.member
    (p.all_mem fun _ _ => imp_congr p.member p.eq)

theorem disjointExpansion :
    DisjointExpansion s.model ((p.lift s).send X) (((p.lift s).lift s).send τ)
      ((p.lift s).send D) ↔ DisjointExpansion M X τ D :=
  (p.graph (p.lift s) s).ex fun _ => and_congr (p.subsets p) (and_congr
    (p.all_mem fun _ _ => p.at_iff (p.lift s) fun _ => and_congr (p.lift s).member p.member)
    (p.all_mem fun _ _ => p.all_mem fun _ _ => imp_congr (not_congr p.eq)
      (p.at_iff (p.lift s) fun _ => p.at_iff (p.lift s) fun _ =>
        p.all_mem fun _ _ => not_congr p.member)))

end Perm

end TopologyByExample.Forcing.MembershipModel
