/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.Reference
public import TopologyByExample.Theorems.Banach.Shrinking.CompactMin
public import TopologyByExample.Theorems.Banach.Shrinking.Diagonal

/-!
# A step size adapted to an open neighbourhood of the diagonal

Take a continuous lower bound for the admissible error along each
compact radial segment. The directions need no compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

variable {X E : Type*} [NormedAddCommGroup X] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Two radial changes in the same pair of successive steps have
nearby outputs if the polar coordinates are in a common small set. -/
def Controlled (V : Set ((X × Disk E) × X × Disk E)) (α : X → ℝ) (d : Steps (Tip X E))
    (U : Set (Tip X E × I)) : Prop :=
  ∀ p ∈ U, ∀ q ∈ U, ∀ n s t, d.Between α p n s → d.Between α q n t →
    (ray p.1 s, ray q.1 t) ∈ V

/-- The steps may be chosen before the ramps. It is enough to control
the images of the radial segments at their reference heights. -/
theorem exists_controlled_steps {V : Set ((X × Disk E) × X × Disk E)}
    (ho : IsOpen V) (hd : ∀ p, (p, p) ∈ V) {α : X → ℝ}
    (hc : Continuous α) (ha : ∀ x, 0 < α x ∧ α x ≤ 1) :
    ∃ d : Steps (Tip X E), ∀ p : Tip X E × I, ∃ U ∈ 𝓝 p, Controlled V α d U := by
  obtain ⟨r, hr, hp, -, hm⟩ := Frechet.exists_tolerance ho hd
  obtain ⟨u, hu, hmin⟩ := exists_continuous_min (hr.comp continuous_ray)
  have hpos (w : Tip X E) : 0 < u w := by
    obtain ⟨t, he⟩ := (hmin w).1
    exact he ▸ hp _
  let d : Steps (Tip X E) :=
    ⟨fun w ↦ u w / 4, hu.div_const _, fun w ↦ by have := hpos w; positivity⟩
  have hle (w : Tip X E) (t : I) : 4 * d.β w ≤ r (ray w t) := by
    change 4 * (u w / 4) ≤ _
    have h : u w ≤ r (ray w t) := (hmin w).2 t
    linarith
  refine ⟨d, fun p ↦ ?_⟩
  let B (n) := ray p.1 (d.reference ha p n)
  let U := {q : Tip X E × I | ∀ n s, d.Between α q n s →
    dist (B n) (ray q.1 s) < 3 * r (B n)}
  refine ⟨U, ?_, fun a h₁ b h₂ n s t h₃ h₄ ↦
    hm (B n) _ _ (h₁ n s h₃) (h₂ n t h₄)⟩
  have hsmall : ∀ᶠ q : Tip X E × I in 𝓝 p, d.β q.1 < 2 * d.β p.1 :=
    (isOpen_lt (d.cont.comp continuous_fst) continuous_const).mem_nhds
      (show d.β p.1 < 2 * d.β p.1 by linarith [d.pos p.1])
  filter_upwards [hsmall, d.eventually_reference ha hc p] with q hq hq'
  intro n s h
  have h₁ : dist (B n) (ray q.1 (d.reference ha q n)) < d.β p.1 := hq' n
  have h₂ : 4 * d.β p.1 ≤ r (B n) := hle _ _
  exact (dist_triangle _ (ray q.1 (d.reference ha q n)) _).trans_lt
    (by linarith [d.dist_reference ha h, d.pos p.1])

end TopologyByExample.Banach.Shrinking
