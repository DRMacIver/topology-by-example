/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Language.Operations
public import TopologyByExample.Forcing.Logic.Products

/-!
# Products in a transitive model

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

theorem ordered : (view M).Ordered x y D ↔ D.val = ZFSet.pair x.val y.val := by
  let ρ := MembershipModel.cons x (MembershipModel.cons y fun _ ↦ D)
  exact (MembershipModel.eval_ofClass _ (isPair 0 1 2) ρ).trans (realize_isPair trans D.property)

/-- The product of two sets, packaged as an object of the model. -/
abbrev product (X Y : Obj M) : Obj M := ⟨ZFSet.prod X.val Y.val, prod_mem X.property Y.property⟩

theorem inProduct : (view M).InProduct X Y D ↔ D.val ∈ ZFSet.prod X.val Y.val :=
  (ex_mem fun _ _ ↦ ex_mem fun _ _ ↦ ordered).trans ZFSet.mem_prod.symm

theorem product_iff : (view M).Product X Y D ↔ D = product X Y :=
  ⟨fun h ↦ ext fun x ↦ (h x).trans inProduct, by
    rintro rfl
    exact fun _ ↦ inProduct.symm⟩

theorem relationOn :
    (view M).RelationOn X Y D ↔ D.val ⊆ ZFSet.prod X.val Y.val :=
  all_mem fun _ _ ↦ inProduct

end TopologyByExample.Forcing.Language
