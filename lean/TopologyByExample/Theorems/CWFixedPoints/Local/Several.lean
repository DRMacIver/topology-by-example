/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Select
public import TopologyByExample.Theorems.CWFixedPoints.Local.Placement
import Mathlib.Analysis.Convex.Topology

/-!
# Simultaneous placements in one chart

Given a finite list of nonconstant paths, shorten them by reparametrization
until they fit into disjoint boxes. Each path can be required to lie in a
prescribed neighbourhood of some point of its image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X ι : Type} [TopologicalSpace X] [T2Space X] [NormalSpace X]
  [Finite ι]

local notation "V" => Fin m → ℝ

theorem place_many {e : V → X} (he : IsOpenEmbedding e)
    (b : ι → C(I, V)) (hb : ∀ i, b i 0 ≠ b i 1)
    (U : ι → V → Set V) (hU : ∀ i x, U i x ∈ 𝓝 x)
    (w : ι → ℤ) (hw : ∀ i, w i = 1 ∨ w i = -1) :
    ∃ (M : ι → IntervalModel X) (P : ∀ i, (M i).Placement m),
      (∀ i, (M i).weight = w i) ∧
      (∀ i, ∃ (d : C(I, I)) (x : V), (∀ t, (M i).path t = e (b i (d t))) ∧
        ∀ t, b i (d t) ∈ U i x) ∧
      (∀ i, (P i).outer ⊆ range e) ∧
      Pairwise fun i j ↦ Disjoint (P i).outer (P j).outer := by
  have hn (i : ι) : (range (b i)).Nontrivial :=
    ⟨_, mem_range_self 0, _, mem_range_self 1, hb i⟩
  obtain ⟨x, W, hx, hd⟩ := separate_choices (U := fun i ↦ range (b i))
    fun i ↦ (isPreconnected_range (b i).continuous).infinite_of_nontrivial (hn i)
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hex (i : ι) : ∃ (M : IntervalModel X) (P : M.Placement m) (d : C(I, I)),
      M.weight = w i ∧ (∀ t, M.path t = e (b i (d t))) ∧
      (∀ t, b i (d t) ∈ U i (x i)) ∧ P.outer ⊆ e '' W i := by
    obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (inter_mem (hx i).2 (hU i (x i)))
    have hr' : 0 < r / 4 := by positivity
    obtain ⟨d, h₁, h₂⟩ := varying_path (hn i) (hx i).1 (ball_mem_nhds _ hr')
    obtain ⟨M, P, hw, hM, hP⟩ := place_path (a := x i) he hr' ((b i).comp d)
      (show range ((b i).comp d) ⊆ ball (x i) (r / 4) from by
        rintro _ ⟨t, rfl⟩; exact h₂ t) h₁ (hw i)
    rw [show 4 * (r / 4) = r by ring] at hP
    exact ⟨M, P, d, hw, hM, fun t ↦ (hs
      (ball_subset_ball (show r / 4 ≤ r by linarith) (h₂ t))).2,
      hP.trans (image_mono (hs.trans inter_subset_left))⟩
  choose M P d h₁ h₂ h₃ h₄ using hex
  exact ⟨M, P, h₁, fun i ↦ ⟨d i, x i, h₂ i, h₃ i⟩,
    fun i ↦ (h₄ i).trans (image_subset_range _ _),
    fun i j hij ↦ (disjoint_image_of_injective he.injective (hd hij)).mono (h₄ i) (h₄ j)⟩

end TopologyByExample.FixedPointIndex
