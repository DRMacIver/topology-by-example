/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameNatural
public import TopologyByExample.Theorems.HomologyIso
public import TopologyByExample.Spaces.CWFrameFixed
import all TopologyByExample.Spaces.CWFrameNumbers
import all TopologyByExample.Theorems.Consolidated.ComplexPlane

/-!
# The four-square fixed-point argument under a homology equivalence

The lattice in degree two and the four quadratic evaluations transport
along a homology equivalence. They force nonvanishing of the Lefschetz
number for self-maps of the source even if the source has no essential
maps from a sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWFrame

open ComplexPlane SquareTrace CategoryTheory

variable {X : Type} [TopologicalSpace X] {p : C(X, Positive)} (h : HomologyIso ℚ p)

private def coordinates {R : Type} [CommRing R] (a : HomologyIso R p) :
    SingularHomology R X 2 ≃ₗ[R] SingularHomology R P 2 :=
  (a.equiv 2).trans (homologyP R 2)

private theorem coordinates_apply {R : Type} [CommRing R] (a : HomologyIso R p)
    (x : SingularHomology R X 2) :
    coordinates a x = singularHomologyMap R (toModel.comp p) 2 x := by
  rw [coordinates, LinearEquiv.trans_apply, homologyP_apply, singularHomologyMap_comp]
  rfl

private def transport {R : Type} [CommRing R] (a : HomologyIso R p) (f : C(X, X)) :
    SingularHomology R P 2 →ₗ[R] SingularHomology R P 2 :=
  (coordinates a).toLinearMap.comp
    ((singularHomologyMap R f 2).hom.comp (coordinates a).symm.toLinearMap)

include h

private theorem preserve_transport (b : HomologyIso ℤ p) (f : C(X, X))
    (x : SingularHomology ℤ P 2) :
    toRat P (transport b f x) = transport h f (toRat P x) := by
  obtain ⟨y, rfl⟩ := (coordinates b).surjective x
  have he (t : SingularHomology ℤ X 2) : toRat P (coordinates b t) = coordinates h (toRat X t) := by
    rw [coordinates_apply, coordinates_apply, toRat_map]
  simp only [transport, LinearMap.comp_apply, LinearEquiv.coe_toLinearMap,
    LinearEquiv.symm_apply_apply, he]
  rw [toRat_map]

/-- The only possible positive-degree contributions are the two even ones. -/
theorem number_of_positive [PathConnectedSpace X] (f : C(X, X)) :
    Lefschetz.number f = 1 + tr f 2 + tr f 4 := by
  have hv (n : ℕ) (hn : 0 < n) (h₂ : n ≠ 2) (h₄ : n ≠ 4) :
      Subsingleton (SingularHomology ℚ X n) := by
    have := vanish ℚ n hn h₂ h₄
    exact (h.equiv n).toEquiv.subsingleton
  rw [Lefschetz.number_eq_sum f 4 (fun n hn ↦ hv n (by omega) (by omega) (by omega))]
  change (∑ n ∈ Finset.range (4 + 1), (-1 : ℚ) ^ n * tr f n) = _
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_succ, Finset.sum_range_one, trace_zero_degree,
    trace_vanish f 1 (hv 1 (by decide) (by decide) (by decide)),
    trace_vanish f 3 (hv 3 (by decide) (by decide) (by decide))]
  ring

/-- An integral and rational homology equivalence to the four-square complex
forces every self-map to have nonzero Lefschetz number. -/
theorem trace_of_positive (b : HomologyIso ℤ p) (f : C(X, X)) : Lefschetz.number f ≠ 0 := by
  have := positive_simple
  have := b.pathConnected_iff.mpr inferInstance
  obtain ⟨w, hw⟩ := pullback_eval p (h.equiv 2) (fun _ ↦ rfl) (h 4).2 z f
  rw [number_of_positive h]
  refine algebra ((coordinates h).trans e) ((h.equiv 4).finrank_eq.trans rank_fourth)
    (singularHomologyMap ℚ f 2).hom (singularHomologyMap ℚ f 4).hom
    (fun i ↦ (h.equiv 2).symm (liftV z i)) w ?_ ?_ hw
  · intro i
    change e (coordinates h ((coordinates h).symm (vP i))) = _
    rw [LinearEquiv.apply_symm_apply, ev]
  · exact integral (transport h f) (transport b f) (preserve_transport h b f)

/-- Fixed points transfer to a compact CW complex mapping to the four-square
complex by an integral and rational homology equivalence. -/
theorem fixed_of_positive [CompactSpace X] [CWComplexSpace X] (b : HomologyIso ℤ p) :
    FixedPointProperty X :=
  ⟨fun f hf ↦ Lefschetz.lefschetz ⟨f, hf⟩ (trace_of_positive h b _)⟩

end TopologyByExample.CWFrame
