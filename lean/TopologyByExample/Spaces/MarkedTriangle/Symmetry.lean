/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Group

/-!
# Label-preserving automorphisms of the marked subgroup

Such an automorphism restricts to an automorphism of the kernel of
the labels. Its inverse also preserves the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

/-- The inclusion of the first kernel in the marked subgroup. -/
def inc : K →* H := fst.comp (product.comp (MonoidHom.inl K J))

theorem inc_val (x : K) : (inc x).val = x.val := rfl

theorem inc_labels (x : K) : markedLabels (inc x) = 1 := x.property.2

theorem inc_injective : Function.Injective inc :=
  fun _ _ h ↦ Subtype.ext (congrArg (fun y : H ↦ y.val) h)

/-- An automorphism preserving the label of every element. -/
structure Symmetry where
  /-- The underlying automorphism. -/
  aut : H ≃* H
  /-- The labels are unchanged. -/
  preserves : ∀ x, markedLabels (aut x) = markedLabels x

namespace Symmetry

variable (A : Symmetry)

/-- Inverse symmetry. -/
def inv : Symmetry where
  aut := A.aut.symm
  preserves x := by simpa only [MulEquiv.apply_symm_apply] using (A.preserves (A.aut.symm x)).symm

@[simp] theorem inv_aut (x) : A.inv.aut (A.aut x) = x := A.aut.symm_apply_apply x

@[simp] theorem aut_inv (x) : A.aut (A.inv.aut x) = x := A.aut.apply_symm_apply x

/-- Restriction to the subgroup with trivial labels. -/
def onKernel : K ≃* K where
  toFun x := ⟨(A.aut (inc x)).val, (A.aut (inc x)).property,
    (A.preserves _).trans (inc_labels x)⟩
  invFun x := ⟨(A.inv.aut (inc x)).val, (A.inv.aut (inc x)).property,
    (A.inv.preserves _).trans (inc_labels x)⟩
  left_inv x := inc_injective (A.inv_aut (inc x))
  right_inv x := inc_injective (A.aut_inv (inc x))
  map_mul' x y := inc_injective ((A.aut.toMonoidHom.comp inc).map_mul x y)

theorem inc_kernel (x) : inc (A.onKernel x) = A.aut (inc x) := rfl

end Symmetry

end TopologyByExample.TriangleGroups.Marked
