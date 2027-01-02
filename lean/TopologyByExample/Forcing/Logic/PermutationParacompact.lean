/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationSeparation
public import TopologyByExample.Forcing.Logic.Paracompact

/-!
# Transport of indexed covers and Corson families

The two permutations used for points and for indices are independent.
Thus repeated open sets are counted with their original multiplicities.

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

variable {I J : M.Domain} (q : Perm M)

/-- Action on indexed families with values that are subsets of the space. -/
abbrev familyMap (s : Switch M) : Perm M := q.graph (p.lift s) s

theorem indexedCover :
    IndexedCover s.model ((p.lift s).send X) (((p.lift s).lift s).send τ)
      ((q.lift s).send I) ((p.familyMap q s).send f) ↔ IndexedCover M X τ I f :=
  and_congr
    (q.all_mem fun _ _ => q.at_iff (p.lift s) fun _ => (p.lift s).member)
    (p.all_mem fun _ _ => q.ex_mem fun _ _ => q.at_iff (p.lift s) fun _ => p.member)

theorem locallyFiniteFamily (h : s.Arithmetic w) :
    LocallyFiniteFamily s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ)
      ((q.lift s).send I) ((p.familyMap q s).send f) ↔ LocallyFiniteFamily M w X τ I f :=
  p.all_mem fun _ _ => (p.lift s).ex_mem fun _ _ => and_congr p.member
    ((q.lift s).ex fun _ => and_congr (q.finitePart h) (q.all_mem fun _ _ =>
      q.at_iff (p.lift s) fun _ => imp_congr (p.ex_mem fun _ _ => p.member) q.member))

theorem refines :
    Refines s.model ((q.lift s).send J) ((p.familyMap q s).send g)
      ((q.lift s).send I) ((p.familyMap q s).send f) ↔ Refines M J g I f :=
  q.all_mem fun _ _ => q.ex_mem fun _ _ =>
    q.at_iff (p.lift s) fun _ => q.at_iff (p.lift s) fun _ => p.included

theorem paracompact (h : s.Arithmetic w) :
    Paracompact s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      Paracompact M w X τ :=
  let q := ident M
  (q.lift s).all fun _ => (p.familyMap q s).all fun _ => imp_congr (q.subsets p)
    (imp_congr (p.indexedCover q) ((q.lift s).ex fun _ => (p.familyMap q s).ex fun _ =>
      and_congr (q.subsets p) (and_congr (p.indexedCover q)
        (and_congr (p.locallyFiniteFamily q h) (p.refines q)))))

theorem subspace : Subspace s.model (((p.lift s).lift s).send τ) ((p.lift s).send Y)
    (((p.lift s).lift s).send σ) ↔ Subspace M τ Y σ :=
  (p.lift s).all fun _ => iff_congr (p.lift s).member ((p.lift s).ex_mem fun _ _ => p.inter)

theorem hereditarilyParacompact (h : s.Arithmetic w) :
    HereditarilyParacompact s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      HereditarilyParacompact M w X τ :=
  p.all_sub fun _ _ => ((p.lift s).lift s).ex fun _ => and_congr p.subspace (p.paracompact h)

theorem corsonFamily (h : s.Arithmetic w) :
    CorsonFamily s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ)
      ((q.lift s).send I) ((p.familyMap q s).send f) ((p.familyMap q s).send g) ↔
      CorsonFamily M w X τ I f g := by
  refine and_congr ?_ (and_congr ?_ ?_)
  · exact q.all_mem fun _ _ => q.at_iff (p.lift s) fun _ => q.at_iff (p.lift s) fun _ =>
      and_congr p.closed (and_congr (p.lift s).member p.included)
  · exact p.all_mem fun _ _ => q.ex_sub fun _ _ => and_congr (q.countable h)
      (q.all_mem fun _ _ => q.at_iff (p.lift s) fun _ => imp_congr p.member q.member)
  exact p.all_mem fun _ _ => p.all_mem fun _ _ => imp_congr (not_congr p.eq)
    (q.ex_mem fun _ _ => q.at_iff (p.lift s) fun _ => q.at_iff (p.lift s) fun _ =>
      or_congr (and_congr p.member (not_congr p.member))
        (and_congr p.member (not_congr p.member)))

theorem hasCorsonFamily (h : s.Arithmetic w) :
    HasCorsonFamily s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      HasCorsonFamily M w X τ :=
  let q := ident M
  (q.lift s).ex fun _ => (p.familyMap q s).ex fun _ => and_congr (q.subsets p)
    ((p.familyMap q s).ex fun _ => and_congr (q.subsets p) (p.corsonFamily q h))

theorem _root_.TopologyByExample.Forcing.MembershipModel.Switch.Arithmetic.hp_iff
    (h : s.Arithmetic w) : Hp s.model ↔ Hp M :=
  let p := Perm.ident M
  h.exists_naturals (p.spaces fun _ _ => imp_congr (p.compact h) (imp_congr p.hausdorff
    (imp_congr p.completelyNormal (imp_congr (p.hasCorsonFamily h)
      (p.hereditarilyParacompact h)))))

end Perm

end TopologyByExample.Forcing.MembershipModel
