/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteTracks.Loops
import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Making an isotopy stationary on a finite set

When each track of a marked point stays in a three-dimensional chart,
a loop of ambient homeomorphisms realizes all those tracks together.
Its pointwise inverse removes the motions of the marked points without
changing the final homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Isotopy

variable {X : Type} [MetricSpace X]

local notation "V" => Fin 3 → ℝ

private theorem chart_path (J : Isotopy X) (x : X) {e : V → X}
    (he : IsOpenEmbedding e) (h : ∀ t, J.map t x ∈ range e) :
    ∃ u : C(I, V), ∀ t, e (u t) = J.map t x := by
  let a := he.toOpenPartialHomeomorph e
  have hc : Continuous fun t ↦ J.map t x :=
    J.continuous.comp (continuous_id.prodMk continuous_const)
  have hm (t : I) : J.map t x ∈ a.target := by
    obtain ⟨y, hy⟩ := h t
    rw [← hy]
    exact a.map_source (mem_univ _)
  exact ⟨⟨fun t ↦ a.symm (J.map t x),
    a.symm.continuousOn.comp_continuous hc hm⟩, fun t ↦ a.right_inv (hm t)⟩

/-- If a finite family of fixed points of the last homeomorphism each has
its track in some three-dimensional chart, the same homeomorphism can be
reached by an isotopy fixing the whole finite set throughout. -/
theorem stationary_finite (J : Isotopy X) {S : Set X} (hs : S.Finite)
    (hf : ∀ x ∈ S, J.map 1 x = x)
    (hc : ∀ x ∈ S, ∃ e : (Fin 3 → ℝ) → X, IsOpenEmbedding e ∧
      ∀ t, J.map t x ∈ range e) :
    ∃ K : Isotopy X, K.map 1 = J.map 1 ∧ ∀ t x, x ∈ S → K.map t x = x := by
  let : Finite S := hs
  choose e he ht using fun x : S ↦ hc x x.property
  choose u hu using fun x : S ↦ chart_path J x (he x) (ht x)
  have h₀ (x : S) : e x (u x 0) = x := (hu x 0).trans (J.start _)
  have h₁ (x : S) : u x 1 = u x 0 :=
    (he x).injective ((hu x 1).trans ((hf x x.property).trans (h₀ x).symm))
  have hi (t : I) : Injective (fun i ↦ e i (u i t)) := by
    intro i j h
    exact Subtype.ext ((J.map t).injective ((hu i t).symm.trans (h.trans (hu j t))))
  obtain ⟨L, hL, hl⟩ := Tracks.match_loops he u h₁ hi
  refine ⟨J.trans L.inverse, ?_, ?_⟩
  · ext x : 1
    exact (L.map 1).symm_apply_eq.mpr (hL _).symm
  intro t x hx
  apply (L.map t).symm_apply_eq.mpr
  let y : S := ⟨x, hx⟩
  exact (hu y t).symm.trans ((hl y t).symm.trans (congrArg (L.map t) (h₀ y)))

assert_standard_axioms stationary_finite

end TopologyByExample.FixedPointIndex.Isotopy
