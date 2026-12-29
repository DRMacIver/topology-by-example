/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSupportedSpace
import Mathlib.Analysis.Normed.Group.Uniform
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith

/-!
# Two open sets allowing only short motions near an arc

Extend the parameter of the arc continuously to the ambient space.
Cut a thin neighbourhood into open bands by removing the points where
the rescaled parameter is integral. Do the same after a half-integer
offset. Between them the two open sets cover the arc. A point moving
continuously in one of the sets cannot cross any removed level.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [MetricSpace X]

private theorem offset_not_int {a : ℝ} (ha : a ∈ range ((↑) : ℤ → ℝ)) :
    a + 1 / 2 ∉ range ((↑) : ℤ → ℝ) := by
  obtain ⟨n, rfl⟩ := ha
  rintro ⟨m, hm⟩
  have h : (n : ℝ) < m := by linarith
  have hn : n < m := by exact_mod_cast h
  have hn' : n + 1 ≤ m := by omega
  have hm' : (n : ℝ) + 1 ≤ m := by exact_mod_cast hn'
  linarith

private theorem band_dist {f : I → ℝ} (hf : Continuous f)
    (hn : ∀ t, f t ∉ range ((↑) : ℤ → ℝ)) (s t : I) : f s - f t < 1 := by
  by_contra! h
  have h₁ := Int.floor_le (f s)
  have h₂ : f t ≤ ⌊f s⌋ := by linarith [Int.lt_floor_add_one (f s)]
  obtain ⟨u, he⟩ := (isPreconnected_range hf).Icc_subset
    (mem_range_self t) (mem_range_self s) ⟨h₂, h₁⟩
  exact hn u ⟨⌊f s⌋, he.symm⟩

/-- Every isotopy fixed off the given set obeys a common displacement bound. -/
@[expose] def BoundsMotion (W : Set X) (ε : ℝ) : Prop :=
  ∀ H ∈ Isotopy.supportedIn W, ∀ t x, dist (H.map t x) x < ε

private theorem arc_bands {b : I → X} {p : X → I} (hp : Continuous p)
    {ε δ : ℝ} (hε : 0 < ε) (hδ : 0 < δ)
    (hu : ∀ s t : I, dist s t < δ → dist (b s) (b t) < ε / 3)
    (a : ℝ) :
    BoundsMotion {x | dist x (b (p x)) < ε / 3 ∧
      (p x : ℝ) / δ + a ∉ range ((↑) : ℤ → ℝ)} ε := by
  let W := {x | dist x (b (p x)) < ε / 3 ∧
    (p x : ℝ) / δ + a ∉ range ((↑) : ℤ → ℝ)}
  intro H hh t x
  by_cases hx : x ∈ W
  · have h (u) : H.map u x ∈ W := Isotopy.mapsTo_supportedIn hh _ hx
    let f (u : I) := (p (H.map u x) : ℝ) / δ + a
    have hf : Continuous f := by
      have h' : Continuous fun u ↦ H.map u x :=
        H.continuous.comp (continuous_id.prodMk continuous_const)
      unfold f
      fun_prop
    have hn (u) : f u ∉ range ((↑) : ℤ → ℝ) := (h u).2
    have h₁ := band_dist hf hn t 0
    have h₂ := band_dist hf hn 0 t
    simp only [f, H.start, add_sub_add_right_eq_sub, ← sub_div, div_lt_iff₀ hδ] at h₁ h₂
    have hd : dist (p (H.map t x)) (p x) < δ := by
      change dist (p (H.map t x) : ℝ) (p x : ℝ) < δ
      rw [Real.dist_eq, abs_lt]
      constructor <;> linarith
    have h₃ := hu _ _ hd
    linarith only [dist_triangle (H.map t x) (b (p (H.map t x))) x,
      dist_triangle (b (p (H.map t x))) (b (p x)) x,
      dist_comm (b (p x)) x, h₃, (h t).1, hx.1]
  rw [hh _ _ hx, dist_self]
  exact hε

/-- Cover a compact arc by two open sets. A motion supported in
either one has uniformly small displacement. -/
theorem arc_motion_cover {b : I → X} (hb : IsEmbedding b) {ε : ℝ} (hε : 0 < ε) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ range b ⊆ U ∪ V ∧
      BoundsMotion U ε ∧ BoundsMotion V ε := by
  let q : C(I, ℝ) := ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨g, hg, hq⟩ := q.exists_extension_forall_mem_of_isClosedEmbedding
    (t := I) (fun x ↦ x.property) ⟨0, (0 : I).property⟩
    (hb.continuous.isClosedEmbedding hb.injective)
  let p (x) : I := ⟨g x, hg x⟩
  have hp : Continuous p := g.continuous.subtype_mk _
  have hpb (s) : p (b s) = s := Subtype.ext (congrFun hq s)
  obtain ⟨δ, hδ, hu⟩ := uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hb.continuous) (ε / 3) (by linarith)
  let W (a : ℝ) := {x | dist x (b (p x)) < ε / 3 ∧
    (p x : ℝ) / δ + a ∉ range ((↑) : ℤ → ℝ)}
  have ho (a) : IsOpen (W a) := by
    have hc : Continuous fun x ↦ (p x : ℝ) / δ + a := by fun_prop
    exact (isOpen_lt (continuous_id.dist (hb.continuous.comp hp)) continuous_const).inter
      (Real.isClosedEmbedding_intCast.isClosed_range.isOpen_compl.preimage hc)
  have h (a) : BoundsMotion (W a) ε := arc_bands hp hε hδ (fun _ _ h ↦ hu h) a
  refine ⟨W 0, W (1 / 2), ho _, ho _, ?_, h _, h _⟩
  rintro _ ⟨s, rfl⟩
  have hs : dist (b s) (b (p (b s))) < ε / 3 := by rw [hpb, dist_self]; linarith
  by_cases hn : (p (b s) : ℝ) / δ ∈ range ((↑) : ℤ → ℝ)
  · exact Or.inr ⟨hs, offset_not_int hn⟩
  exact Or.inl ⟨hs, by rw [add_zero]; exact hn⟩

end TopologyByExample.FixedPointIndex
