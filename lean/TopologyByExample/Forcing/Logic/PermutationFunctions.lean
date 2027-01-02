/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationPairs
public import TopologyByExample.Forcing.Logic.PermutationQuantifiers
public import TopologyByExample.Forcing.Logic.FunctionRules

/-!
# Relabeling graphs and assignments

A graph is a set of ordered pairs. Use one permutation for its arguments
and another for its values. This keeps internal quantification over
functions, whether or not either set admits a well-order.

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

variable (q : Perm M)

/-- Relabel both coordinates and re-encode the resulting ordered pair. -/
def recode (s : Switch M) : Perm M :=
  (((ident M).lift s).lift s).comp (p.prod q)

/-- The associated action on binary relations. -/
def graph (s : Switch M) : Perm M := (p.recode q s).lift s

theorem send_pair (x y : M.Domain) :
    (p.recode q s).send (M.pair x y) = s.model.pair (p.send x) (q.send y) := by
  change (((ident M).lift s).lift s).send ((p.prod q).send (M.pair x y)) = _
  rw [prod_pair, pair]
  rfl

theorem ordered : s.model.Ordered (p.send x) (q.send y) ((p.recode q s).send a) ↔
    M.Ordered x y a := by
  rw [ordered_iff, ordered_iff, ← p.send_pair q, Perm.eq]

theorem inProduct :
    s.model.InProduct ((p.lift s).send X) ((q.lift s).send Y) ((p.recode q s).send a) ↔
      M.InProduct X Y a :=
  p.ex_mem fun _ _ => q.ex_mem fun _ _ => p.ordered q

theorem product : s.model.Product ((p.lift s).send X) ((q.lift s).send Y)
    ((p.graph q s).send D) ↔ M.Product X Y D :=
  (p.recode q s).all fun _ => iff_congr (p.recode q s).member (p.inProduct q)

theorem relationOn : s.model.RelationOn ((p.lift s).send X) ((q.lift s).send Y)
    ((p.graph q s).send f) ↔ M.RelationOn X Y f :=
  (p.recode q s).all_mem fun _ _ => p.inProduct q

theorem graph_edge :
    s.model.Edge ((p.graph q s).send f) (p.send x) (q.send y) ↔ M.Edge f x y := by
  rw [edge_iff, edge_iff, ← p.send_pair q]
  exact (p.recode q s).member

theorem maps : s.model.Maps ((p.lift s).send X) ((q.lift s).send Y)
    ((p.graph q s).send f) ↔ M.Maps X Y f := by
  rw [maps_rule, maps_rule]
  exact and_congr (p.relationOn q) (p.all_mem fun _ _ => q.ex_mem fun _ _ =>
    and_congr (p.graph_edge q) (q.all_mem fun _ _ => imp_congr (p.graph_edge q) q.eq))

theorem bounded : s.model.BoundedBy ((p.lift s).send X) ((q.lift s).send Y) ↔
    M.BoundedBy X Y := by
  rw [bounded_rule, bounded_rule]
  exact (p.graph q s).ex fun _ => and_congr (p.maps q)
    (p.all_mem fun _ _ => p.all_mem fun _ _ => q.all_mem fun _ _ =>
      imp_congr (p.graph_edge q) (imp_congr (p.graph_edge q) p.eq))

theorem at_iff {P Q : M.Domain → Prop} (h : ∀ y, P (q.send y) ↔ Q y) :
    Topology.At s.model ((p.graph q s).send f) (p.send x) P ↔ Topology.At M f x Q :=
  q.ex fun y => and_congr (p.graph_edge q) (h y)

theorem subsets : Topology.Subsets s.model ((p.lift s).send X) ((q.lift s).send Y)
    ((p.graph (q.lift s) s).send f) ↔ Topology.Subsets M X Y f :=
  ((q.lift s).lift s).ex fun _ => and_congr q.power (p.maps (q.lift s))

end Perm

end TopologyByExample.Forcing.MembershipModel
