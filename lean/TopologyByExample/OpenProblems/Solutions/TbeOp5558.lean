/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedABC

/-!
# TBE-OP-5558: the closed-ray topology on the first uncountable ordinal is rigid

We prove `FrontierMined.PartialMatchClosedRayOmegaOneHasRigid`: `ω₁` with the upper-set topology
(whose nonempty open sets are the closed rays `[a, ω₁)`) has no homeomorphism other than the
identity. In this topology a point `a` specializes to `b` exactly when `b ≤ a`, and homeomorphisms
preserve specialization, so every homeomorphism is an order automorphism of `ω₁`. A well-order has
no order automorphism other than the identity. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5558

open TopologyByExample TopologyByExample.OpenProblems Topology

/-- TBE-OP-5558 holds: every homeomorphism of `ω₁` with the upper-set topology is the identity,
since it is an order automorphism of the well-order `ω₁`. -/
theorem proved : FrontierMined.PartialMatchClosedRayOmegaOneHasRigid := by
  refine ⟨fun h ↦ ?_⟩
  let e : OmegaOne ≃o OmegaOne :=
    { toFun := fun a ↦ WithUpperSet.ofUpperSet (h (WithUpperSet.toUpperSet a))
      invFun := fun a ↦ WithUpperSet.ofUpperSet (h.symm (WithUpperSet.toUpperSet a))
      left_inv := fun a ↦ by simp
      right_inv := fun a ↦ by simp
      map_rel_iff' := fun {a b} ↦ by
        simp only [Equiv.coe_fn_mk, WithUpperSet.ofUpperSet_le_ofUpperSet,
          h.isInducing.specializes_iff, WithUpperSet.toUpperSet_specializes_toUpperSet] }
  have he : e = OrderIso.refl OmegaOne := Subsingleton.elim _ _
  ext x
  exact congrArg WithUpperSet.toUpperSet (DFunLike.congr_fun he (WithUpperSet.ofUpperSet x))

end TopologyByExample.OpenProblems.Solutions.TbeOp5558
