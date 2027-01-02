/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationBounds

/-!
# Topology after a change of membership

A relabeling acts on the points, then on sets of points and finally on
families of sets. These transfer rules work for arbitrary carriers
and arbitrary candidate families of open sets.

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

theorem family : Family s.model ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
    Family M X τ :=
  (p.lift s).all_mem fun _ _ => p.included

theorem inter : Intersection s.model ((p.lift s).send U) ((p.lift s).send V)
    ((p.lift s).send D) ↔ Intersection M U V D :=
  p.all fun _ => iff_congr p.member (and_congr p.member p.member)

theorem difference : Difference s.model ((p.lift s).send U) ((p.lift s).send V)
    ((p.lift s).send D) ↔ Difference M U V D :=
  p.all fun _ => iff_congr p.member (and_congr p.member (not_congr p.member))

theorem union : s.model.UnionOf (((p.lift s).lift s).send A) ((p.lift s).send U) ↔
    M.UnionOf A U :=
  p.all fun _ => iff_congr p.member ((p.lift s).ex_mem fun _ _ => p.member)

theorem topology : IsTopology s.model ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
    IsTopology M X τ :=
  and_congr p.family (and_congr (p.lift s).member (and_congr
    ((p.lift s).all_mem fun _ _ => (p.lift s).all_mem fun _ _ =>
      (p.lift s).ex_mem fun _ _ => p.inter)
    ((p.lift s).all_sub fun _ _ => (p.lift s).ex_mem fun _ _ => p.union)))

theorem spaces {P Q : M.Domain → M.Domain → Prop} (h : ∀ X τ,
    P ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔ Q X τ) :
    ForSpaces s.model P ↔ ForSpaces M Q :=
  (p.lift s).all fun X => ((p.lift s).lift s).all fun τ => imp_congr p.topology (h X τ)

theorem covers : Covers s.model ((p.lift s).send X) (((p.lift s).lift s).send D) ↔
    Covers M X D :=
  p.all_mem fun _ _ => (p.lift s).ex_mem fun _ _ => p.member

theorem subcover (h : s.Arithmetic w) :
    Subcover s.model w ((p.lift s).send X) (((p.lift s).lift s).send D) ↔ Subcover M w X D :=
  (p.lift s).ex_sub fun _ _ => and_congr ((p.lift s).finite h) p.covers

theorem compact (h : s.Arithmetic w) :
    Compact s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔ Compact M w X τ :=
  (p.lift s).all_sub fun _ _ => imp_congr p.covers (p.subcover h)

theorem countablyCompact (h : s.Arithmetic w) :
    CountablyCompact s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      CountablyCompact M w X τ :=
  (p.lift s).all_sub fun _ _ => imp_congr ((p.lift s).countable h)
    (imp_congr p.covers (p.subcover h))

theorem hausdorff :
    Hausdorff s.model ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔ Hausdorff M X τ :=
  p.all_mem fun _ _ => p.all_mem fun _ _ => imp_congr (not_congr p.eq)
    ((p.lift s).ex_mem fun _ _ => and_congr p.member ((p.lift s).ex_mem fun _ _ =>
      and_congr p.member (p.all_mem fun _ _ => not_congr p.member)))

theorem adherent :
    Adherent s.model (((p.lift s).lift s).send τ) ((p.lift s).send A) (p.send x) ↔
      Adherent M τ A x :=
  (p.lift s).all_mem fun _ _ => imp_congr p.member (p.ex_mem fun _ _ => p.member)

theorem closed : Closed s.model ((p.lift s).send X) (((p.lift s).lift s).send τ)
    ((p.lift s).send A) ↔ Closed M X τ A :=
  (p.lift s).ex_mem fun _ _ => p.difference

theorem countablyTight (h : s.Arithmetic w) :
    CountablyTight s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      CountablyTight M w X τ :=
  p.all_sub fun _ _ => p.all_mem fun _ _ => imp_congr p.adherent
    (p.ex_sub fun _ _ => and_congr (p.countable h) p.adherent)

theorem separable (h : s.Arithmetic w) :
    Separable s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔ Separable M w X τ :=
  p.ex_sub fun _ _ => and_congr (p.countable h) (p.all_mem fun _ _ => p.adherent)

theorem hereditarilySeparable (h : s.Arithmetic w) :
    HereditarilySeparable s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      HereditarilySeparable M w X τ :=
  p.all_sub fun _ _ => p.separable h

end Perm

end TopologyByExample.Forcing.MembershipModel
