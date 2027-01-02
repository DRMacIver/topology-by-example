/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationTopology
public import TopologyByExample.Forcing.Logic.Menger

/-!
# Transport of Menger covers and products

Relabel the two factors independently. The labels on the product are
determined by the two coordinates. Both open covers and finite
selections are sequences of families in the structure.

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

theorem mengerOpen (h : s.Arithmetic w) :
    MengerOpen s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ) ↔
      MengerOpen M w X τ := by
  let q := (p.lift s).lift s
  refine (q.sequence s).all fun _ => imp_congr ((p.lift s).families h)
    (imp_congr (h.all fun _ _ => q.value fun _ => p.covers)
      ((q.sequence s).ex fun _ => and_congr ((p.lift s).families h) (and_congr ?_ ?_)))
  · exact h.all fun _ _ => q.value fun _ => q.value fun _ => (p.lift s).finitePart h
  exact p.all_mem fun _ _ => h.ex fun _ _ => q.value fun _ =>
    (p.lift s).ex_mem fun _ _ => p.member

variable (q : Perm M) {P R : M.Domain}

theorem rectangular : Rectangular s.model (((p.lift s).lift s).send τ)
    (((q.lift s).lift s).send σ) ((p.graph q s).send U) ↔ Rectangular M τ σ U :=
  (p.recode q s).all_mem fun _ _ => (p.lift s).ex_mem fun _ _ => (q.lift s).ex_mem fun _ _ =>
    (p.graph q s).ex fun _ => and_congr (p.product q)
      (and_congr (p.recode q s).member (p.recode q s).included)

theorem productOpens : ProductOpens s.model ((p.graph q s).send P)
    (((p.lift s).lift s).send τ) (((q.lift s).lift s).send σ)
    (((p.graph q s).lift s).send R) ↔ ProductOpens M P τ σ R :=
  (p.graph q s).all fun _ => iff_congr (p.graph q s).member
    (and_congr (p.recode q s).included (p.rectangular q))

theorem mengerProduct (h : s.Arithmetic w) :
    MengerProduct s.model w ((p.lift s).send X) (((p.lift s).lift s).send τ)
      ((q.lift s).send Y) (((q.lift s).lift s).send σ) ↔ MengerProduct M w X τ Y σ :=
  (p.graph q s).ex fun _ => and_congr (p.product q) (((p.graph q s).lift s).ex fun _ =>
    and_congr (p.productOpens q) ((p.recode q s).mengerOpen h))

theorem functions : s.model.FunctionSpace ((p.lift s).send X) ((q.lift s).send Y)
    (((p.graph q s).lift s).send R) ↔ M.FunctionSpace X Y R :=
  (p.graph q s).all fun _ => iff_congr (p.graph q s).member (p.maps q)

theorem strings (h : s.Arithmetic w) :
    s.model.FiniteString w ((p.lift s).send b) ((p.sequence s).send f) ↔ M.FiniteString w b f :=
  h.ex fun _ hn => p.maps_fixed (h.numbers _ hn)

theorem prefixOpen (h : s.Arithmetic w) :
    PrefixOpen s.model w ((p.lift s).send b) (((p.sequence s).lift s).send X)
      (((p.sequence s).lift s).send U) ↔ PrefixOpen M w b X U :=
  let d := (ident M).recode p s
  (p.sequence s).all_mem fun _ _ => (p.sequence s).ex fun _ => and_congr (p.strings h)
    (and_congr d.included ((p.sequence s).all_mem fun _ _ =>
      imp_congr d.included (p.sequence s).member))

theorem cantorOpens (h : s.Arithmetic w) :
    CantorOpens s.model w ((p.lift s).send b) (((p.sequence s).lift s).send X)
      ((((p.sequence s).lift s).lift s).send τ) ↔ CantorOpens M w b X τ :=
  ((p.sequence s).lift s).all fun _ => iff_congr ((p.sequence s).lift s).member
    (and_congr (p.sequence s).included (p.prefixOpen h))

end Perm

end TopologyByExample.Forcing.MembershipModel
