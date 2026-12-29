/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Basic
public import Mathlib.Topology.MetricSpace.ProperSpace.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Isotopies starting at the identity

A bounded continuous family of displacements on a proper metric space defines
an isotopy as soon as each map is bijective. Apply properness to the map
on the product with the time interval to obtain continuity of the inverses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

/-- An isotopy starting at the identity, with both evaluation maps continuous. -/
structure Isotopy (X : Type*) [TopologicalSpace X] where
  /-- The homeomorphism at each time. -/
  map : I → X ≃ₜ X
  /-- The initial homeomorphism is the identity. -/
  start : ∀ x, map 0 x = x
  /-- Joint continuity in time and space. -/
  continuous : Continuous fun p : I × X ↦ map p.1 p.2
  /-- Joint continuity of the inverses. -/
  continuous_symm : Continuous fun p : I × X ↦ (map p.1).symm p.2

namespace Isotopy

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The stationary isotopy. -/
@[expose] def refl (X : Type*) [TopologicalSpace X] : Isotopy X where
  map _ := .refl X
  start _ := rfl
  continuous := continuous_snd
  continuous_symm := continuous_snd

/-- Apply two isotopies at the same time, first `f`, then `g`. -/
@[expose] def trans (f g : Isotopy X) : Isotopy X where
  map t := (f.map t).trans (g.map t)
  start x := (congrArg (g.map 0) (f.start x)).trans (g.start x)
  continuous := g.continuous.comp (continuous_fst.prodMk f.continuous)
  continuous_symm := f.continuous_symm.comp (continuous_fst.prodMk g.continuous_symm)

/-- Transport an isotopy by a homeomorphism. -/
@[expose] def conjugate (f : Isotopy X) (e : X ≃ₜ Y) : Isotopy Y where
  map t := (e.symm.trans (f.map t)).trans e
  start x := (congrArg e (f.start (e.symm x))).trans (e.apply_symm_apply x)
  continuous := e.continuous.comp
    (f.continuous.comp (continuous_fst.prodMk (e.symm.continuous.comp continuous_snd)))
  continuous_symm := e.continuous.comp
    (f.continuous_symm.comp (continuous_fst.prodMk (e.symm.continuous.comp continuous_snd)))

/-- The last map of an isotopy is homotopic to the identity. -/
theorem homotopic (f : Isotopy X) :
    (⟨f.map 1, (f.map 1).continuous⟩ : C(X, X)).Homotopic (.id X) :=
  ContinuousMap.Homotopic.symm
    ⟨⟨⟨_, f.continuous⟩, f.start, fun _ ↦ rfl⟩⟩

private theorem homeomorph_of_dist {E : Type*} [MetricSpace E] [ProperSpace E] [Nonempty E]
    {g : E → E} (hg : Continuous g) (hb : Function.Bijective g)
    {D : ℝ} (hD : ∀ x, dist (g x) x ≤ D) : IsHomeomorph g := by
  obtain ⟨o⟩ := ‹Nonempty E›
  refine isHomeomorph_iff_continuous_isClosedMap_bijective.mpr ⟨hg, ?_, hb⟩
  suffices IsProperMap g from this.isClosedMap
  refine isProperMap_iff_tendsto_cocompact.mpr
    ⟨hg, tendsto_cocompact_of_tendsto_dist_comp_atTop o (tendsto_atTop.2 fun b ↦ ?_)⟩
  filter_upwards [(tendsto_dist_right_cocompact_atTop o).eventually (eventually_ge_atTop (b + D))]
    with x hx
  change b + D ≤ dist x o at hx
  have hd := hD x
  rw [dist_comm] at hd
  change b ≤ dist (g x) o
  linarith only [hx, hd, dist_triangle x (g x) o]

/-- A continuous family of bijections with uniformly bounded displacement
on a proper space gives an isotopy if it starts at the identity. -/
theorem exists_of_bounded {E : Type*} [MetricSpace E] [ProperSpace E] [Nonempty E]
    (f : I → E → E) (hf : Continuous fun p : I × E ↦ f p.1 p.2)
    (h₀ : ∀ x, f 0 x = x) (hb : ∀ t, Function.Bijective (f t))
    {D : ℝ} (hD : ∀ t x, dist (f t x) x ≤ D) :
    ∃ H : Isotopy E, ∀ t x, H.map t x = f t x := by
  have he (t : I) : IsHomeomorph (f t) :=
    homeomorph_of_dist (hf.comp (continuous_const.prodMk continuous_id)) (hb t) (hD t)
  let g : I × E → I × E := fun p ↦ (p.1, f p.1 p.2)
  have hg : Function.Bijective g := by
    constructor
    · rintro ⟨t, x⟩ ⟨u, y⟩ h
      obtain rfl : t = u := congrArg Prod.fst h
      exact Prod.ext rfl ((hb t).injective (congrArg Prod.snd h))
    · rintro ⟨t, x⟩
      obtain ⟨y, hy⟩ := (hb t).surjective x
      exact ⟨(t, y), Prod.ext rfl hy⟩
  have hg' : IsHomeomorph g := by
    apply homeomorph_of_dist (continuous_fst.prodMk hf) hg (D := D)
    rintro ⟨t, x⟩
    rw [Prod.dist_eq]
    exact max_le ((dist_self t).trans_le (dist_nonneg.trans (hD t x))) (hD t x)
  let e := hg'.homeomorph
  let k := fun t ↦ (he t).homeomorph
  have hi : Continuous fun p : I × E ↦ (k p.1).symm p.2 := by
    have h (p : I × E) : e.symm p = (p.1, (k p.1).symm p.2) :=
      e.symm_apply_eq.mpr (Prod.ext rfl ((k p.1).apply_symm_apply p.2).symm)
    refine (continuous_snd.comp e.symm.continuous).congr fun p ↦ ?_
    exact congrArg Prod.snd (h p)
  exact ⟨⟨k, h₀, hf, hi⟩, fun _ _ ↦ rfl⟩

end Isotopy

end TopologyByExample.FixedPointIndex
