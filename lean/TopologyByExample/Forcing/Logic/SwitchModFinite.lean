/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationBounds
public import TopologyByExample.Forcing.Logic.ModFinite

/-!
# Automorphisms under a change of membership

Send each representative and each pair in the graph of the relation
to its new code. The proof needs neither a selector for equivalence
classes nor an external enumeration of the reals.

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

open Topology

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] {s}
  {x y a b X Y A B D w U V τ σ f g : M.Domain}

/-- The induced permutation of sets with the action on elements fixed. -/
abbrev onSets (s : Switch M) : Perm M := (Perm.ident M).lift s

namespace Arithmetic

variable (h : s.Arithmetic w)

include h

omit [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] in
theorem eventually {P Q : M.Domain → Prop} (e : ∀ n, P n ↔ Q n) :
    Eventually s.model w P ↔ Eventually M w Q :=
  h.ex fun _ _ => h.all fun n hn => imp_congr (h.lt hn) (e n)

theorem below : Below s.model w (s.onSets.send x) (s.onSets.send y) ↔ Below M w x y :=
  h.eventually fun _ => imp_congr (Perm.ident M).member (Perm.ident M).member

theorem agree : Agree s.model w (s.onSets.send x) (s.onSets.send y) ↔ Agree M w x y :=
  h.eventually fun _ => iff_congr (Perm.ident M).member (Perm.ident M).member

theorem liftsOrderAut :
    LiftsOrderAut s.model w ((s.onSets.lift s).send A) ((s.onSets.graph s.onSets s).send f) ↔
      LiftsOrderAut M w A f :=
  and_congr (s.onSets.all_mem fun _ _ => s.onSets.all_mem fun _ _ =>
    s.onSets.all_mem fun _ _ => s.onSets.all_mem fun _ _ =>
      imp_congr (s.onSets.graph_edge s.onSets) (imp_congr (s.onSets.graph_edge s.onSets)
        (iff_congr h.below h.below)))
    (s.onSets.all_mem fun _ _ => s.onSets.ex_mem fun _ _ => s.onSets.ex_mem fun _ _ =>
      and_congr (s.onSets.graph_edge s.onSets) h.agree)

theorem givenByMap :
    GivenByMap s.model w ((s.onSets.lift s).send A) ((s.onSets.graph s.onSets s).send f)
      (((Perm.ident M).sequence s).send g) ↔ GivenByMap M w A f g :=
  s.onSets.all_mem fun _ _ => s.onSets.all_mem fun _ _ => imp_congr (s.onSets.graph_edge s.onSets)
    (h.eventually fun _ => iff_congr (Perm.ident M).member (Perm.ident M).valueIn)

theorem selfMap :
    s.model.Maps w w (((Perm.ident M).sequence s).send g) ↔ M.Maps w w g := by
  have he := (Perm.ident M).sequences (X := w) (f := g) h
  rwa [Perm.lift_ident, h.fixed] at he

theorem subsets : Power s.model w ((s.onSets.lift s).send A) ↔ Power M w A := by
  have he := (Perm.ident M).power (s := s) (a := w) (b := A)
  rwa [Perm.lift_ident s w, h.fixed] at he

theorem tr_iff : Tr s.model ↔ Tr M := by
  refine h.exists_naturals ((s.onSets.lift s).ex fun _ => and_congr h.subsets
    ((s.onSets.graph s.onSets s).all fun _ => imp_congr ?_ (imp_congr h.liftsOrderAut
      (((Perm.ident M).sequence s).ex fun _ => and_congr h.selfMap h.givenByMap))))
  exact and_congr (s.onSets.relationOn s.onSets)
    (s.onSets.all_mem fun _ _ => s.onSets.ex_mem fun _ _ => s.onSets.graph_edge s.onSets)

end Arithmetic

end Switch

end TopologyByExample.Forcing.MembershipModel
