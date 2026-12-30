/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.End
import TopologyByExample.Theorems.ConeSquare.Shrink
import TopologyByExample.Theorems.ConeSquare.Support
import TopologyByExample.Theorems.ConeSquare.Uniform

/-!
# Collapsing a Z-embedded cube to one point

Use a collar to put the collapsed cube at height zero. An embedding of
that face into a small copy of itself extends to a homeomorphism fixed
outside a thin collar. Bing's criterion then gives the result.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open Unknot

attribute [local instance] cubeMetric

private theorem small_embedding {ε : ℝ} (hε : 0 < ε) :
    ∃ f : Q → Q, Continuous f ∧ Injective f ∧ ∀ x y, dist (f x) (f y) < ε := by
  obtain ⟨n, hn⟩ := prefix_control hε
  let f := fun x : Q ↦ (split n).symm (0, x)
  have he (x) : split n (f x) = (0, x) := (split n).apply_symm_apply _
  refine ⟨f, (split n).symm.continuous.comp (continuous_const.prodMk continuous_id),
    fun x y h ↦ ?_, fun x y ↦ hn _ _ ?_⟩
  · exact congrArg Prod.snd ((split n).symm.injective h)
  · rw [he, he]

private theorem thin_collar {Y : Type*} [MetricSpace Y] {p : I × Q → Y}
    (hp : Continuous p) (he : ∀ x y, p (0, x) = p (0, y)) {ε : ℝ} (hε : 0 < ε) :
    ∃ a : I, 0 < a ∧ ∀ z w, z.1 < a → w.1 < a → dist (p z) (p w) < ε := by
  obtain ⟨δ, hδ, h⟩ := uniform_error hp (half_pos hε)
  let a : I := ⟨min δ 1, le_min hδ.le zero_le_one, min_le_right _ _⟩
  have hb (z : I × Q) (hz : z.1 < a) : dist (p z) (p (0, z.2)) < ε / 2 := by
    apply h
    rw [Prod.dist_eq, max_lt_iff, dist_self, Subtype.dist_eq, Real.dist_eq]
    change |(z.1 : ℝ) - 0| < δ ∧ 0 < δ
    rw [sub_zero, abs_of_nonneg z.1.property.1]
    exact ⟨lt_of_lt_of_le hz (min_le_left _ _), hδ⟩
  refine ⟨a, lt_min hδ zero_lt_one, fun z w hz hw ↦ ?_⟩
  have hw' := hb w hw
  rw [he w.2 z.2, dist_comm] at hw'
  exact (dist_triangle _ _ _).trans_lt ((add_lt_add (hb z hz) hw').trans_eq (add_halves ε))

private theorem collapse_end {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    {p : I × Q → Y} (hp : Continuous p) (hs : Surjective p)
    (he : ∀ z w, p z = p w ↔ z = w ∨ z.1 = 0 ∧ w.1 = 0) : IsCube Y := by
  suffices SmallFibres p by
    obtain ⟨e⟩ := this.homeomorphic hp hs
    exact ⟨e.symm.trans head.symm⟩
  intro ε hε
  obtain ⟨a, ha, ht⟩ := thin_collar hp
    (fun _ _ ↦ (he _ _).mpr (.inr ⟨rfl, rfl⟩)) hε
  obtain ⟨f, hf, hi, hsmall⟩ := small_embedding hε
  have hQ : IsCube Q := ⟨Homeomorph.refl Q⟩
  obtain ⟨d, hd, hd'⟩ := hQ.compress hf hi
  obtain ⟨e, hb, hfix⟩ := localize_cylinder d hd' ha
  refine ⟨e, fun z ↦ ?_, fun z w hzw ↦ ?_⟩
  · rcases le_or_gt a z.1 with hz | hz
    · rw [hfix z hz, dist_self]
      exact hε
    refine ht _ _ (lt_of_not_ge fun h ↦ ?_) hz
    have he' : e z = z := e.injective (hfix (e z) h)
    exact hz.not_ge (he' ▸ h)
  · rcases (he z w).mp hzw with rfl | ⟨hz, hw⟩
    · rwa [dist_self]
    have ez : e z = (0, f z.2) :=
      (congrArg e (Prod.ext hz rfl : z = (0, z.2))).trans (hb _ _ (hd _))
    have ew : e w = (0, f w.2) :=
      (congrArg e (Prod.ext hw rfl : w = (0, w.2))).trans (hb _ _ (hd _))
    rw [ez, ew, Prod.dist_eq, dist_self, max_lt_iff]
    exact ⟨hε, hsmall _ _⟩

/-- A compact metrizable quotient of a Hilbert cube obtained by collapsing
one Z-embedded Hilbert cube to a point is again a Hilbert cube. -/
theorem IsCube.collapse {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CompactSpace Y] [MetrizableSpace Y] (hX : IsCube X) {f : Q → X}
    (hf : Continuous f) (hi : Injective f) (hz : IsZSet (range f)) {p : X → Y}
    (hp : Continuous p) (hs : Surjective p)
    (he : ∀ z w, p z = p w ↔ z = w ∨ z ∈ range f ∧ w ∈ range f) : IsCube Y := by
  let := metrizableSpaceMetric Y
  have hQ : IsCube Q := ⟨Homeomorph.refl Q⟩
  obtain ⟨c, hc⟩ := hX.collar hQ hf hi hz
  have h (z : I × Q) : c z ∈ range f ↔ z.1 = 0 := by
    constructor
    · rintro ⟨x, hx⟩
      have hz' := c.injective (hx.symm.trans (hc x).symm)
      exact congrArg Prod.fst hz'
    · intro hz'
      exact ⟨z.2, (hc _).symm.trans (congrArg c (Prod.ext hz'.symm rfl))⟩
  refine collapse_end (hp.comp c.continuous) (hs.comp c.surjective) fun z w ↦ ?_
  rw [comp_apply, comp_apply, he, c.injective.eq_iff, h, h]

end TopologyByExample.ConeSquare
