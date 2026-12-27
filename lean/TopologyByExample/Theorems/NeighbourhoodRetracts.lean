/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Inseparable
import Mathlib.Tactic.TypeStar

/-!
# Lifting a neighbourhood retract to a product

Suppose that in each neighbourhood of a point one can exhibit a retract
whose points, with at most one exception, specialise to that point.
Choose the height of the exceptional point to lift the whole retract to
a neighbourhood in a product.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- If every point of the second factor specialises to `b`, then a retract
with one exceptional point in the first projection lifts at a single height. -/
theorem retract_nhds_prod {X Y A : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace A] {p : X} {b : Y} {W : Set (X × Y)}
    (hw : W ∈ 𝓝 (p, b)) (hb : ∀ y, y ⤳ b)
    (h : ∀ U ∈ 𝓝 p, ∃ i : C(A, U), ∃ q : C(U, A), Function.LeftInverse q i ∧
      ∃ x : X, x ∈ U ∧ ∀ a, (i a).val = x ∨ (i a).val ⤳ p) :
    ∃ i : C(A, W), ∃ q : C(W, A), Function.LeftInverse q i := by
  obtain ⟨i, q, hqi, x, ⟨⟨z, y⟩, hy, rfl⟩, hi⟩ := h _ (isOpenMap_fst.image_mem_nhds hw)
  have hm (a : A) : ((i a).val, y) ∈ W := by
    rcases hi a with he | hs
    · rw [he]
      exact hy
    exact mem_of_mem_nhds ((hs.prod (hb y)) hw)
  let f : C(W, ↥(Prod.fst '' W)) :=
    ⟨fun w ↦ ⟨w.val.1, mem_image_of_mem _ w.property⟩,
      (continuous_fst.comp continuous_subtypeVal).subtype_mk _⟩
  exact ⟨⟨fun a ↦ ⟨_, hm a⟩, ((continuous_subtypeVal.comp i.continuous).prodMk
    continuous_const).subtype_mk hm⟩, q.comp f, hqi⟩

end TopologyByExample
