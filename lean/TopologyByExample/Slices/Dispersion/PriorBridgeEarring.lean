/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle003
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import Mathlib.RingTheory.Noetherian.Basic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# First homology of the Hawaiian earring

Inversion exhibits the earring as the one-point compactification of
countably many disjoint real lines. Projections onto the individual
compactified lines separate their first homology classes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter CategoryTheory
open scoped OnePoint

namespace TopologyByExample.PilotEarring

/-- The earring in straightened coordinates. -/
abbrev Lines := OnePoint (ℕ × ℝ)

/-- The inclusion of one of the lines is a closed embedding. -/
theorem closed_line (n : ℕ) : IsClosedEmbedding (Prod.mk n : ℝ → ℕ × ℝ) := by
  refine ⟨isEmbedding_prodMkRight n, ?_⟩
  have he : range (Prod.mk n : ℝ → ℕ × ℝ) = Prod.fst ⁻¹' {n} := by
    ext ⟨k, t⟩
    simp [eq_comm]
  rw [he]
  exact isClosed_singleton.preimage continuous_fst

/-- Include a compactified line, identifying its point at infinity with the common point. -/
def incl (n : ℕ) : C(OnePoint ℝ, Lines) :=
  ⟨OnePoint.map (Prod.mk n), OnePoint.continuous_map (closed_line n).continuous
    (by rw [coclosedCompact_eq_cocompact, coclosedCompact_eq_cocompact]
        exact (closed_line n).tendsto_cocompact)⟩

/-- Collapse all other lines to the common point. -/
def collapse (n : ℕ) (x : Lines) : OnePoint ℝ :=
  x.elim ∞ fun p ↦ if p.1 = n then (p.2 : OnePoint ℝ) else ∞

/-- The exceptional line is clopen before compactification. -/
private theorem continuous_finite (n : ℕ) :
    Continuous (fun p : ℕ × ℝ ↦ collapse n p) := by
  rw [continuous_iff_continuousAt]
  intro p
  have h : ∀ᶠ q : ℕ × ℝ in 𝓝 p, q.1 = p.1 :=
    (isOpen_discrete {p.1} |>.preimage continuous_fst).mem_nhds rfl
  by_cases e : p.1 = n
  · refine (OnePoint.continuous_coe.comp continuous_snd).continuousAt.congr ?_
    filter_upwards [h] with q hq
    exact (ite_eq_left (hq.trans e)).symm
  · refine (continuousAt_const (y := (∞ : OnePoint ℝ))).congr ?_
    filter_upwards [h] with q hq
    exact (ite_eq_right (hq.trans_ne e)).symm

/-- A compact set in a line stays compact in the disjoint union. -/
theorem continuous_collapse (n : ℕ) : Continuous (collapse n) := by
  apply continuous_def.mpr
  intro U hu
  apply OnePoint.isOpen_def.mpr
  refine ⟨fun h ↦ ?_, hu.preimage (continuous_finite n)⟩
  have he : ((↑) ⁻¹' (collapse n ⁻¹' U) : Set (ℕ × ℝ))ᶜ =
      Prod.mk n '' ((↑) ⁻¹' U : Set ℝ)ᶜ := by
    change ∞ ∈ U at h
    ext ⟨m, x⟩
    by_cases hm : m = n
    · subst m
      simp [collapse]
    · simp [collapse, hm, Ne.symm hm, h]
  rw [he]
  exact ((OnePoint.isOpen_def.mp hu).1 h).image (closed_line n).continuous

/-- The coordinate retraction onto one circle. -/
def proj (n : ℕ) : C(Lines, OnePoint ℝ) := ⟨collapse n, continuous_collapse n⟩

/-- Each projection retracts its own circle. -/
theorem same (n : ℕ) : (proj n).comp (incl n) = ContinuousMap.id (OnePoint ℝ) := by
  ext x
  induction x using OnePoint.rec
  · rfl
  · exact ite_eq_left rfl

/-- Each projection kills the other circles. -/
theorem other {n m : ℕ} (h : m ≠ n) :
    (proj n).comp (incl m) = ContinuousMap.const _ ∞ := by
  ext x
  induction x using OnePoint.rec
  · rfl
  · exact ite_eq_right h


/-- A constant map induces zero in degree one. -/
private theorem const_zero (x : SingularHomology ℤ (OnePoint ℝ) 1) :
    (singularHomologyMap ℤ (ContinuousMap.const (OnePoint ℝ) (∞ : OnePoint ℝ)) 1).hom x = 0 := by
  let f := ContinuousMap.const (OnePoint ℝ) ()
  let g := ContinuousMap.const Unit (∞ : OnePoint ℝ)
  have := CWComplexes.contractible_singularHomology_subsingleton (X := Unit) ℤ
    (show 1 ≤ (1 : ℕ) from le_rfl)
  have he : ContinuousMap.const (OnePoint ℝ) (∞ : OnePoint ℝ) = g.comp f := rfl
  rw [he, singularHomologyMap_comp]
  change (singularHomologyMap ℤ g 1).hom ((singularHomologyMap ℤ f 1).hom x) = 0
  rw [Subsingleton.elim ((singularHomologyMap ℤ f 1).hom x) 0, map_zero]

/-- Projection onto a new compactified line kills all classes on the preceding lines. -/
theorem infinite_homology : ¬Module.Finite ℤ (SingularHomology ℤ Lines 1) := by
  intro h
  obtain ⟨e⟩ := Circle.nonempty_onePoint_real_homeomorph
  let E := (Homeomorph.singularHomologyEquiv ℤ e 1).trans (singularHomologyCircleEquiv ℤ).2.1
  let x := E.symm 1
  let v : ℕ → SingularHomology ℤ Lines 1 := fun m ↦ singularHomologyMap ℤ (incl m) 1 x
  let S : ℕ →o Submodule ℤ (SingularHomology ℤ Lines 1) :=
    ⟨fun n ↦ Submodule.span ℤ (v '' Iio n),
      fun _ _ hle ↦ Submodule.span_mono (image_mono (Iio_subset_Iio hle))⟩
  obtain ⟨n, hn⟩ := monotone_stabilizes_iff_noetherian.mpr inferInstance S
  have hv : v n ∈ S n := by
    rw [hn (n + 1) (Nat.le_succ n)]
    exact Submodule.subset_span ⟨n, Nat.lt_succ_self n, rfl⟩
  have hle : S n ≤ LinearMap.ker (singularHomologyMap ℤ (proj n) 1).hom := by
    apply Submodule.span_le.mpr
    rintro _ ⟨m, hm, rfl⟩
    change (singularHomologyMap ℤ (incl m) 1 ≫ singularHomologyMap ℤ (proj n) 1) x = 0
    rw [← singularHomologyMap_comp, other (ne_of_lt hm)]
    exact const_zero x
  have hz := hle hv
  change (singularHomologyMap ℤ (incl n) 1 ≫ singularHomologyMap ℤ (proj n) 1) x = 0 at hz
  rw [← singularHomologyMap_comp, same, singularHomologyMap_id] at hz
  have he := congrArg E (show E.symm 1 = 0 from hz)
  rw [E.apply_symm_apply, map_zero] at he
  exact one_ne_zero he

/-- Inversion identifies the disjoint lines plus their common point with the earring. -/
theorem not_finite_first : ¬Module.Finite ℤ (SingularHomology ℤ HawaiianEarring 1) := by
  intro h
  exact infinite_homology
    (Module.Finite.equiv (Homeomorph.singularHomologyEquiv ℤ HomeoGroups.earringHomeomorph.symm 1))

/-- Failure of finite generation in degree one suffices for total homology. -/
theorem not_fg : ¬FinitelyGeneratedHomologySpace HawaiianEarring :=
  fun h ↦ not_finite_first (h.fg 1)

/-- In particular degree one cannot vanish. -/
theorem not_first : ¬TrivialFirstHomologySpace HawaiianEarring := by
  intro h
  have := h.out
  exact not_finite_first inferInstance

assert_standard_axioms not_fg
assert_standard_axioms not_first

end TopologyByExample.PilotEarring
