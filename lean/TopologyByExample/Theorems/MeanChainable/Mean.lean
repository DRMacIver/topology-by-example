/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Boundary
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Positivity

/-!
# Using the product mean on a folded square

On a compact space uniform continuity makes the product mean preserve
closeness to the diagonal, up to increasing the tolerance.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

/-- A continuous, symmetric, idempotent operation. -/
structure Mean (X : Type*) [TopologicalSpace X] where
  /-- Binary operation. -/
  op : X × X → X
  /-- Continuity in the two variables jointly. -/
  continuous : Continuous op
  /-- Commutativity. -/
  symm : ∀ x y, op (x, y) = op (y, x)
  /-- Idempotence. -/
  idem : ∀ x, op (x, x) = x

namespace Mean

variable {X : Type*} [MetricSpace X] (m : Mean X)

/-- Apply the mean to the two coordinates separately. -/
def prod (u v : X × X) := (m.op (u.1, v.1), m.op (u.2, v.2))

theorem prod_symm (u v : X × X) : m.prod u v = m.prod v u := by
  exact Prod.ext (m.symm _ _) (m.symm _ _)

theorem prod_idem (u : X × X) : m.prod u u = u := Prod.ext (m.idem _) (m.idem _)

variable [CompactSpace X]

theorem near_diagonal {d : ℝ} (hd : 0 < d) :
    ∃ η : ℝ, 0 < η ∧ η ≤ d / 4 ∧ ∀ u v : X × X, dist u.1 u.2 < η → dist v.1 v.2 < η →
      dist (m.prod u v).1 (m.prod u v).2 < d / 2 := by
  obtain ⟨δ, hδ, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous m.continuous) (d / 2) (half_pos hd)
  refine ⟨min δ (d / 4), lt_min hδ (by positivity), min_le_right _ _, fun u v hx hy ↦ ?_⟩
  exact hu (show dist (u.1, v.1) (u.2, v.2) < δ from
    max_lt (lt_min_iff.mp hx).1 (lt_min_iff.mp hy).1)

omit [CompactSpace X] in
theorem image_small (D : Diamond X) {ρ : ℝ}
    (h : ∀ x y, dist x y < ρ → |D.p (m.op x) - D.p (m.op y)| ≤ 2)
    {U W : Set (X × X)} (hu : Mesh ρ U) (hw : Mesh ρ W) : D.small (image2 m.prod U W) := by
  rintro _ ⟨u, hu₁, w, hw₁, rfl⟩ _ ⟨v, hu₂, z, hw₂, rfl⟩
  have hx := max_lt_iff.mp (show max (dist u.1 v.1) (dist u.2 v.2) < ρ from hu u hu₁ v hu₂)
  have hy := max_lt_iff.mp (show max (dist w.1 z.1) (dist w.2 z.2) < ρ from hw w hw₁ z hw₂)
  exact ⟨h (u.1, w.1) (v.1, z.1) (max_lt hx.1 hy.1),
    h (u.2, w.2) (v.2, z.2) (max_lt hx.2 hy.2)⟩

/-- A folded square whose shell stays close to the diagonal and whose
marked box stays far enough away is incompatible with the mean. -/
theorem no_diamond [PreconnectedSpace X] (D : Diamond X) {a b : X} {δ : ℝ}
    (ha : D.p a ≤ -D.R + 1) (hb : 2 * D.R - 1 ≤ D.p b)
    (hδ : 0 < δ) (hc : ∀ x y, dist x y < δ → |D.p x - D.p y| ≤ 2)
    (hm : ∀ x ∈ D.shell, ∀ y ∈ D.shell, m.prod x y ∉ D.mark) : False := by
  obtain ⟨τ, hτ, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous m.continuous) δ hδ
  refine D.obstruction ha hb (lt_min hδ hτ) m.prod_symm m.prod_idem ?_ ?_ hm
  · intro U hU u hx v hy
    have h := (lt_min_iff.mp (hU u hx v hy)).1
    rw [Prod.dist_eq] at h
    exact ⟨hc _ _ (max_lt_iff.mp h).1, hc _ _ (max_lt_iff.mp h).2⟩
  · exact fun _ _ ↦ m.image_small D (fun _ _ h ↦ hc _ _ (hu (lt_min_iff.mp h).2))

end Mean

end TopologyByExample.MeanChainable
