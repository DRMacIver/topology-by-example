/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationSets
public import TopologyByExample.Forcing.Logic.Operations

/-!
# Quantification after a change of membership

Relabel an object by p, sets of objects by its lift, and families by
the next lift. The old and new quantifiers then have the same range
up to these bijections, including the internal power sets.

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

theorem member : s.model.mem (p.send x) ((p.lift s).send a) ↔ x ∈ a := p.mem_lift s _ _

theorem included : s.model.Included ((p.lift s).send a) ((p.lift s).send b) ↔ a ⊆ b :=
  p.all fun _ => imp_congr p.member p.member

theorem power : Topology.Power s.model ((p.lift s).send a) (((p.lift s).lift s).send b) ↔
    Topology.Power M a b :=
  (p.lift s).all fun _ => iff_congr (p.lift s).member p.included

variable {P Q : M.Domain → Prop}

theorem all_mem (h : ∀ x, x ∈ a → (P (p.send x) ↔ Q x)) :
    (∀ y, s.model.mem y ((p.lift s).send a) → P y) ↔ ∀ x ∈ a, Q x := by
  refine p.all fun x => ?_
  rw [p.mem_lift]
  exact imp_congr_right (h x)

theorem ex_mem (h : ∀ x, x ∈ a → (P (p.send x) ↔ Q x)) :
    (∃ y, s.model.mem y ((p.lift s).send a) ∧ P y) ↔ ∃ x ∈ a, Q x := by
  refine p.ex fun x => ?_
  rw [p.mem_lift]
  exact and_congr_right (h x)

theorem all_sub (h : ∀ x, x ⊆ a → (P ((p.lift s).send x) ↔ Q x)) :
    (∀ y, s.model.Included y ((p.lift s).send a) → P y) ↔ ∀ x, x ⊆ a → Q x := by
  refine (p.lift s).all fun x => ?_
  rw [p.included]
  exact imp_congr_right (h x)

theorem ex_sub (h : ∀ x, x ⊆ a → (P ((p.lift s).send x) ↔ Q x)) :
    (∃ y, s.model.Included y ((p.lift s).send a) ∧ P y) ↔ ∃ x, x ⊆ a ∧ Q x := by
  refine (p.lift s).ex fun x => ?_
  rw [p.included]
  exact and_congr_right (h x)

theorem upair (x y : M.Domain) :
    (p.lift s).send (M.upair x y) = s.model.upair (p.send x) (p.send y) := by
  refine ext (M := s.model) fun z => ?_
  rw [← p.right z, p.mem_lift, mem_upair, p.eq, p.eq]
  exact mem_upair _ _ _

theorem pair (x y : M.Domain) :
    ((p.lift s).lift s).send (M.pair x y) = s.model.pair (p.send x) (p.send y) := by
  unfold MembershipModel.pair
  rw [(p.lift s).upair, p.upair, p.upair]

theorem edge :
    s.model.Edge ((((p.lift s).lift s).lift s).send f) (p.send x) (p.send y) ↔ M.Edge f x y := by
  rw [edge_iff, edge_iff, ← p.pair]
  exact ((p.lift s).lift s).member

end Perm

end TopologyByExample.Forcing.MembershipModel
