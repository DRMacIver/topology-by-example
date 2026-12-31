/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPlanarAvoidance
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.TietzeExtension

/-!
# Avoiding a line with a map of the parameter square

Embed the product of two intervals into the plane. Extend a map on the
square to that plane before applying planar approximation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ}
local notation "V" => (Fin m → ℝ)
local notation "D" => (Fin 2 → ℝ)

/-- Uniform approximation off a line for maps of the product of two
unit intervals in dimension at least four. -/
theorem approximate_square_off_line (hm : 4 ≤ m) {v : V} {i : Fin m} (hv : v i = 0)
    {f : I × I → V} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ q : I × I → V, Continuous q ∧ (∀ x, dist (q x) (f x) < ε) ∧
      ∀ x (t : ℝ), q x ≠ t • v := by
  let a (p : I × I) : D := fun j ↦ if j = 0 then p.1 else p.2
  have ha : Continuous a := by
    refine continuous_pi fun j ↦ ?_
    unfold a
    split_ifs <;> fun_prop
  have hi : Function.Injective a := by
    intro p q h
    exact Prod.ext (Subtype.ext (by simpa [a] using congrFun h 0))
      (Subtype.ext (by simpa [a] using congrFun h 1))
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension' (ha.isClosedEmbedding hi)
    (⟨f, hf⟩ : C(I × I, V))
  obtain ⟨q, hq, hd, h⟩ := approximate_plane_off_line hm hv (isCompact_range ha)
    g.continuous hε
  refine ⟨q ∘ a, hq.comp ha, fun x ↦ ?_, fun x ↦ h (a x)⟩
  rw [← show g (a x) = f x from congrFun hg x]
  exact hd _ (mem_range_self x)

end TopologyByExample.FixedPointIndex
