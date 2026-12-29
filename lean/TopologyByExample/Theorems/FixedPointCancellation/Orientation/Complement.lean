/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Regular

/-!
# Complementary paths of linear maps

Subtracting a linear map from the identity interchanges the conditions
of having trivial kernel and having no nonzero fixed vectors. It also
preserves every affine interpolation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {E : Type} [AddCommGroup E] [Module ℝ E] {A B : E →ₗ[ℝ] E}

theorem Regular.id_sub (h : Regular A) : Regular (LinearMap.id - A) where
  ker x hx := h.fixed x (sub_eq_zero.mp hx).symm
  fixed x hx := h.ker x (sub_eq_self.mp hx)

theorem Connects.id_sub (h : Connects A B) :
    Connects (LinearMap.id - A) (LinearMap.id - B) := by
  refine h.map (fun P ↦ LinearMap.id - P) fun P Q hPQ t ht ↦ ?_
  have he : blend (LinearMap.id - P) (LinearMap.id - Q) t = LinearMap.id - blend P Q t := by
    rw [blend, blend, smul_sub, smul_sub, sub_add_sub_comm, ← add_smul, sub_add_cancel, one_smul]
  rw [he]
  exact (hPQ t ht).id_sub

end TopologyByExample.FixedPointIndex.Cancellation
