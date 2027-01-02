/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Language.Products
public import TopologyByExample.Forcing.Logic.ModFinite
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle

/-!
# Relations modulo finite sets on a transitive model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Language

open TransitiveModel ZFFormula
open scoped MembershipModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

open MembershipModel.Topology

variable {w x y n X Y A B τ U V g f D : Obj M}

theorem eventually {P : Obj M → Prop} {Q : ZFSet.{u} → Prop}
    (h : ∀ n, P n ↔ Q n.val) :
    Eventually (view M) w P ↔ ∃ k ∈ w.val, ∀ n ∈ w.val, k ∈ n → Q n :=
  ex_mem fun _ _ ↦ all_mem fun n _ ↦ imp_congr mem (h n)

theorem below : Below (view M) w x y ↔
    ∃ k ∈ w.val, ∀ n ∈ w.val, k ∈ n → n ∈ x.val → n ∈ y.val :=
  eventually fun _ ↦ imp_congr mem mem

theorem agree : Agree (view M) w x y ↔
    ∃ k ∈ w.val, ∀ n ∈ w.val, k ∈ n → (n ∈ x.val ↔ n ∈ y.val) :=
  eventually fun _ ↦ iff_congr mem mem

theorem liftsOrderAut :
    MembershipModel.Topology.LiftsOrderAut (view M) w X f ↔ LiftsOrderAut w.val X.val f.val :=
  and_congr (all_mem fun _ _ ↦ all_mem fun _ _ ↦ all_mem fun _ _ ↦ all_mem fun _ _ ↦
    imp_congr edge_iff (imp_congr edge_iff (iff_congr below below)))
    (all_mem fun _ _ ↦ ex_mem fun _ _ ↦ ex_mem fun _ _ ↦ and_congr edge_iff agree)

theorem givenByMap :
    MembershipModel.Topology.GivenByMap (view M) w X f g ↔ GivenByMap w.val X.val f.val g.val :=
  all_mem fun _ _ ↦ all_mem fun _ _ ↦ imp_congr edge_iff (eventually fun _ ↦
    iff_congr mem (ex_mem fun _ _ ↦ edge_iff))

theorem total : Total (view M) X f ↔
    f.val ⊆ ZFSet.prod X.val X.val ∧ ∀ x ∈ X.val, ∃ y ∈ X.val, ZFSet.pair x y ∈ f.val :=
  and_congr relationOn (all_mem fun _ _ ↦ ex_mem fun _ _ ↦ edge_iff)

end TopologyByExample.Forcing.Language
