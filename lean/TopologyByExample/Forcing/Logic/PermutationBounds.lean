/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FixedArithmetic

/-!
# Transporting internal bounds and sequences

The permutation of points is arbitrary. Numbers are kept fixed, so
that indices are read identically in the two models.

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

theorem bounded_fixed (hb : s.turn b = b) :
    s.model.BoundedBy ((p.lift s).send a) b ↔ M.BoundedBy a b := by
  have he := p.bounded (ident M) (s := s) (X := a) (Y := b)
  rwa [lift_ident, hb] at he

theorem countable (h : s.Arithmetic w) :
    s.model.BoundedBy ((p.lift s).send a) w ↔ M.BoundedBy a w := p.bounded_fixed h.fixed

theorem finite (h : s.Arithmetic w) :
    Finite s.model w ((p.lift s).send a) ↔ Finite M w a :=
  h.ex fun _ hn => p.bounded_fixed (h.numbers _ hn)

theorem finitePart (h : s.Arithmetic w) :
    FinitePart s.model w ((p.lift s).send X) ((p.lift s).send A) ↔ FinitePart M w X A :=
  and_congr p.included (p.finite h)

theorem small (h : s.Arithmetic w) :
    Small s.model w ((p.lift s).send X) ↔ Small M w X := by
  refine (((ident M).lift s).lift s).ex fun R => and_congr ?_ (p.bounded ((ident M).lift s))
  have he := (ident M).power (s := s) (a := w) (b := R)
  rwa [lift_ident s w, h.fixed] at he

/-- Change the values of a sequence and retain the original indices. -/
abbrev sequence (s : Switch M) : Perm M := (ident M).graph p s

theorem maps_fixed (ha : s.turn a = a) :
    s.model.Maps a ((p.lift s).send b) ((p.sequence s).send f) ↔ M.Maps a b f := by
  have he := (ident M).maps p (s := s) (X := a) (Y := b) (f := f)
  rwa [lift_ident, ha] at he

theorem sequences (h : s.Arithmetic w) :
    s.model.Maps w ((p.lift s).send X) ((p.sequence s).send f) ↔ M.Maps w X f :=
  p.maps_fixed h.fixed

theorem families (h : s.Arithmetic w) :
    Subsets s.model w ((p.lift s).send X) (((p.lift s).sequence s).send f) ↔
      Subsets M w X f := by
  have he := (ident M).subsets p (s := s) (X := w) (Y := X) (f := f)
  rwa [lift_ident, h.fixed] at he

theorem value {P Q : M.Domain → Prop} (h : ∀ y, P (p.send y) ↔ Q y) :
    At s.model ((p.sequence s).send f) x P ↔ At M f x Q :=
  (ident M).at_iff p h

theorem valueIn :
    ValueIn s.model ((p.sequence s).send f) x ((p.lift s).send U) ↔ ValueIn M f x U :=
  p.ex_mem fun _ _ => (ident M).graph_edge p

end Perm

end TopologyByExample.Forcing.MembershipModel
