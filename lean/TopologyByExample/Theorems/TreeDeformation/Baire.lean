/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeDeformation.Motion
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# A Baire category bound on returning tracks

Each track can be split into a short prefix and a suffix missing a small ball
about the starting point. Baire category supplies an open patch on which the size
of the missed ball can be taken uniform on a dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

open scoped unitInterval

namespace Motion

variable {X : Type*} [MetricSpace X] (M : Motion X)

/-- Tracks with a short prefix and a suffix avoiding a ball of a given radius. -/
def controlled (n : ℕ) : Set X :=
  {x | ∃ t, (∀ y ∈ M.before x t, dist y x < M.δ) ∧
    ∀ y ∈ M.after x t, 1 / ((n : ℝ) + 1) ≤ dist y x}

lemma exists_control (x : X) : ∃ n, x ∈ M.controlled n := by
  obtain ⟨r, hr, hr'⟩ := Metric.continuousAt_iff.mp
    ((M.continuous x).continuousAt (x := 0)) M.δ M.pos
  let t : I := ⟨min (r / 2) 1, le_min (by positivity) zero_le_one, min_le_right _ _⟩
  have ht : (0 : I) < t := show (0 : ℝ) < min (r / 2) 1 by positivity
  have hs : (M.after x t)ᶜ ∈ 𝓝 x := by
    apply (M.after_compact x t).isClosed.isOpen_compl.mem_nhds
    rintro ⟨u, hu, he⟩
    have hu' : u = 0 := M.injective _ (he.trans (M.start _).symm)
    exact ht.not_ge (hu' ▸ (show t ≤ u from hu))
  obtain ⟨ε, hε, h⟩ := Metric.mem_nhds_iff.mp hs
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  refine ⟨n, t, ?_, ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    rw [M.start] at hr'
    have hu' : dist u (0 : I) < r := by
      change dist u.val (0 : ℝ) < r
      rw [Real.dist_eq, sub_zero, abs_of_nonneg u.property.1]
      have : u.val ≤ r / 2 := (show u.val ≤ t.val from hu).trans (min_le_left _ _)
      linarith
    exact (hr' hu')
  · intro y hy
    by_contra! he
    exact h (show y ∈ Metric.ball x ε from he.trans hn) hy

/-- An ambient open patch with a controlled dense trace. -/
structure Patch (S : Set X) where
  /-- The centre. -/
  p : X
  /-- The centre lies in the given set. -/
  mem : p ∈ S
  /-- Ambient neighbourhood. -/
  O : Set X
  /-- Openness of the neighbourhood. -/
  isOpen : IsOpen O
  /-- The neighbourhood contains the centre. -/
  centre : p ∈ O
  /-- All its points are close to the centre. -/
  near : ∀ x ∈ O, dist x p < M.δ
  /-- Control index. -/
  n : ℕ
  /-- The patch is smaller than the radius of control. -/
  small : ∀ x ∈ O, ∀ y ∈ O, dist x y < 1 / ((n : ℝ) + 1)
  /-- Every point of the trace is adherent to controlled starting points. -/
  adherent : ∀ x ∈ S, x ∈ O → x ∈ closure (M.controlled n)

lemma exists_patch [CompactSpace X] {S : Set X} (hs : IsClosed S) (hne : S.Nonempty) :
    Nonempty (M.Patch S) := by
  let C := fun n => {x : S | x.val ∈ closure (M.controlled n)}
  have hC : ∀ n, IsClosed (C n) := fun _ => isClosed_closure.preimage continuous_subtypeVal
  have hcov : ⋃ n, C n = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨n, hn⟩ := M.exists_control x
    exact mem_iUnion.mpr ⟨n, subset_closure hn⟩
  have : CompactSpace S := isCompact_iff_compactSpace.mp hs.isCompact
  have : Nonempty S := hne.to_subtype
  obtain ⟨n, p, hp⟩ := nonempty_interior_of_iUnion_of_closed hC hcov
  obtain ⟨V, hv, hv'⟩ := isOpen_induced_iff.mp (isOpen_interior (s := C n))
  let r := 1 / ((n : ℝ) + 1) / 3
  have hr : 0 < r := by positivity
  let O := V ∩ Metric.ball p.val M.δ ∩ Metric.ball p.val r
  have hpv : p.val ∈ V := show p ∈ (Subtype.val : S → X) ⁻¹' V from hv'.symm ▸ hp
  refine ⟨⟨p.val, p.property, O, (hv.inter Metric.isOpen_ball).inter Metric.isOpen_ball,
    ⟨⟨hpv, Metric.mem_ball_self M.pos⟩, Metric.mem_ball_self hr⟩,
    fun _ h => h.1.2, n, ?_, ?_⟩⟩
  · intro x hx y hy
    have h1 := Metric.mem_ball.mp hx.2
    have h2 := Metric.mem_ball.mp hy.2
    dsimp [r] at h1 h2 hr
    linarith [dist_triangle_right x y p.val]
  · intro x hx ho
    have h : (⟨x, hx⟩ : S) ∈ (Subtype.val : S → X) ⁻¹' V := ho.1.1
    rw [hv'] at h
    exact (show (⟨x, hx⟩ : S) ∈ C n from interior_subset h)

end Motion

end TopologyByExample.TreeDeformation
