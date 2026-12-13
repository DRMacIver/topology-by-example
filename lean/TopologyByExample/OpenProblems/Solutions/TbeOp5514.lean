/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.Solutions.TbeOp5690
import TopologyByExample.OpenProblems.Solutions.TbeOp5694
public import TopologyByExample.Spaces.OscillatoryGraph
import TopologyByExample.Theorems.PolishSpacesOperators2

/-!
# Rational translations of the oscillatory graph and Polish frontier witnesses

Rational horizontal translations lift to self-homeomorphisms of the graph. At a rational pole
the translated singular term is a scalar multiple of the original one. Removing the two
singular terms leaves remainders that are continuous at the corresponding poles. In particular,
translation by one has no fixed point.

Now take the square of the graph. Its compact connected subsets project to
singletons in both coordinates. Every countable subset misses some entire horizontal
copy of the graph, which stays connected and nontrivial in the complement. The square
also inherits countable-dimensionality from the graph.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions

open OscillatoryGraph PolishSpaces FrontierMined

namespace OscillatoryTranslations

private theorem continuous_translated_height (a : ℚ) :
    Continuous (fun z : Space ↦ oscillation (projection z + a)) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  have hshift : Continuous (fun z : Space ↦ projection z + a) :=
    continuous_projection.add continuous_const
  by_cases hx : ∃ i, projection p = rational i
  · obtain ⟨i, hi⟩ := hx
    obtain ⟨j, hj⟩ := rational_surjective ((Denumerable.eqv ℚ).symm i + a)
    have hij : rational j = rational i + a := by simpa [rational] using hj
    have hi' : ContinuousAt (remainder i) (projection p) := hi ▸ continuousAt_remainder i
    have hj' : ContinuousAt (remainder j) (projection p + a) := by
      rw [hi, ← hij]
      exact continuousAt_remainder j
    have he (z : Space) : oscillation (projection z + a) =
        (weight j / weight i) * (z.val.2 - remainder i (projection z)) +
          remainder j (projection z + a) := by
      have hy : oscillation (projection z) = z.val.2 := (Set.mem_graphOn.mp z.property).2
      rw [← hy, oscillation_eq_term_add_remainder i (projection z),
        oscillation_eq_term_add_remainder j (projection z + a), add_sub_cancel_right]
      rw [term, term, hij, add_sub_add_right_eq_sub]
      field_simp [(weight_pos i).ne']
    have hrem : ContinuousAt (fun z : Space ↦ remainder i (projection z)) p :=
      hi'.comp continuous_projection.continuousAt
    have hlast : ContinuousAt (fun z : Space ↦ remainder j (projection z + a)) p :=
      hj'.comp (f := fun z : Space ↦ projection z + a) hshift.continuousAt
    have hy : ContinuousAt (fun z : Space ↦ z.val.2) p :=
      (continuous_snd.comp continuous_subtypeVal).continuousAt
    simp_rw [he]
    fun_prop
  · have havoids (j : ℕ) : projection p + a ≠ rational j := by
      intro hj
      obtain ⟨i, hi⟩ := rational_surjective ((Denumerable.eqv ℚ).symm j - a)
      apply hx
      refine ⟨i, ?_⟩
      rw [hi, Rat.cast_sub]
      change projection p = rational j - a
      linarith
    exact (continuousAt_oscillation havoids).comp (f := fun z : Space ↦ projection z + a)
      hshift.continuousAt

private theorem continuous_translate (a : ℚ) :
    Continuous (fun z : Space ↦ point (projection z + a)) := by
  exact ((continuous_projection.add continuous_const).prodMk
    (continuous_translated_height a)).subtype_mk _

/-- Translating the horizontal coordinate by a rational lifts to a homeomorphism of the graph. -/
public noncomputable def translate (a : ℚ) : Space ≃ₜ Space where
  toFun z := point (projection z + a)
  invFun z := point (projection z + (-a : ℚ))
  left_inv z := by simp [point_projection]
  right_inv z := by simp [point_projection]
  continuous_toFun := continuous_translate a
  continuous_invFun := continuous_translate (-a)

/-- Any two rational poles belong to the same homeomorphism orbit. -/
public theorem poles_same_orbit (i j : ℕ) :
    ∃ e : Space ≃ₜ Space, e (point (rational i)) = point (rational j) := by
  refine ⟨translate ((Denumerable.eqv ℚ).symm j - (Denumerable.eqv ℚ).symm i), ?_⟩
  apply projection_injective
  change rational i + ((_ : ℚ) : ℝ) = rational j
  simp [rational]

/-- Translation by one is fixed-point free. -/
public theorem not_fixedPointProperty : ¬FixedPointProperty Space := by
  intro h
  obtain ⟨p, hp⟩ := h.out (translate 1) (translate 1).continuous
  have he := congrArg projection hp
  change projection p + ((1 : ℚ) : ℝ) = projection p at he
  norm_num at he

end OscillatoryTranslations

/-- The graph is a connected, totally path-disconnected Polish space admitting a
fixed-point-free self-homeomorphism. -/
public theorem TbeOp5398.proved :
    PolishSpacesRowMUA4x046ConnectedAndNotPathConnectedAndTotallyPathDisconneH35F2D0 := by
  have hnp : ¬PathPreconnectedSpace Space := fun h ↦ OscillatoryGraph.not_subsingleton
    ⟨fun a b ↦ TotallyPathDisconnectedSpace.eq_of_joined a b (h.joined a b)⟩
  exact ⟨Space, inferInstance, inferInstance, inferInstance,
    OscillatoryTranslations.not_fixedPointProperty, hnp, inferInstance, inferInstance⟩

private theorem square_punctiform : PunctiformSpace (Space × Space) := by
  let : PunctiformSpace Space := TbeOp5694.proved
  exact prod_punctiform

private theorem square_no_dispersion : ¬HasCountableDispersionSet (Space × Space) := by
  have hnoiso : ¬HasIsolatedPoint Space :=
    fun _ ↦ OscillatoryGraph.not_subsingleton connected_t1_hasIsolatedPoint_subsingleton
  have hntd : ¬TotallyDisconnectedSpace Space :=
    fun _ ↦ OscillatoryGraph.not_subsingleton subsingleton_of_preconnected_totallyDisconnected
  exact prod_not_hasCountableDispersionSet_of_baire_noIsolatedPoint_not_td hnoiso hntd

private theorem square_countable_dimensional : CountableDimensionalSpace (Space × Space) := by
  let : CountableDimensionalSpace Space := TbeOp5690.proved
  exact prod_countableDimensional

/-- Each compact connected subset of the square lies in one point, while the complement of
any countable set contains a whole nontrivial connected slice. -/
public theorem TbeOp5514.proved :
    PolishSpacesRowMUA3x163ConnectedAndPunctiformAndNotHasCountableDispersionSet :=
  ⟨Space × Space, inferInstance, inferInstance, inferInstance, square_no_dispersion,
    square_punctiform, inferInstance⟩

/-- The countable-dimensional square realizes the corresponding Polish-space row. -/
public theorem TbeOp5478.proved :
    PolishSpacesRowMUA3x127PunctiformAndNotHasCountableDispersionSetAndCountaH580848 :=
  ⟨Space × Space, inferInstance, inferInstance, square_countable_dimensional,
    square_no_dispersion, square_punctiform, inferInstance⟩

/-- Countable-dimensionality of a separable metric space gives weak infinite-dimensionality. -/
public theorem TbeOp5435.proved :
    PolishSpacesRowMUA3x083PunctiformAndNotHasCountableDispersionSetAndWeaklyH2686FE := by
  let := square_countable_dimensional
  exact ⟨Space × Space, inferInstance, inferInstance, square_no_dispersion, square_punctiform,
    inferInstance, countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional⟩

/-- The original graph is connected and punctiform and contains two disjoint nondegenerate
connected subspaces above disjoint open intervals. -/
public theorem TbeOp5459.proved :
    PolishSpacesRowMUA3x108ConnectedAndNotBiconnectedAndPunctiform :=
  ⟨Space, inferInstance, not_biconnectedSpace, inferInstance, inferInstance, TbeOp5694.proved,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions
