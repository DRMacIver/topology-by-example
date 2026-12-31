/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.Selected
public import TopologyByExample.OpenProblems.Resolved.BorelSquare.GammaTests
public import TopologyByExample.OpenProblems.Resolved.BorelPowers.Gamma

/-!
# CH counterexamples to Borel ω-selection in finite powers

The difference map on the square, adjusted by a constant, contains
every parameter in its image. Pulling the increasing Borel covers back
along this map defeats finite selection as well as single selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

open SelectionPrinciples SelectionAndReals SpmAndArxivSurveys
open scoped MeasureTheory

private theorem obstruct {X : Type} [TopologicalSpace X] {R : Set ℝ}
    (hr : Rapid R) (g : X → ℝ) (hg : Continuous g) (hsub : R ⊆ range g) :
    ¬ SelectionSfin (Rows X) (Rows X) := by
  obtain ⟨B, hb, hm, hc, hn⟩ := hr
  let V n k := g ⁻¹' B n k
  have hmono (n : ℕ) : Monotone (V n) := fun _ _ h ↦ preimage_mono (hm n h)
  have hV (n : ℕ) : range (V n) ∈ Rows X := by
    have hp (k : ℕ) : V n k ≠ univ := by
      obtain ⟨r, hr, h⟩ := hn (fun _ ↦ k)
      obtain ⟨x, rfl⟩ := hsub hr
      exact fun e ↦ h n (show x ∈ V n k by rw [e]; exact mem_univ _)
    have he (x : X) : ∀ᶠ k in atTop, x ∈ V n k := by
      obtain ⟨k, hk⟩ := hc n (g x)
      exact eventually_atTop.mpr ⟨k, fun j hj ↦ hmono n hj hk⟩
    refine ⟨isOmegaCover_range_of_eventually (V n) hp he, countable_range _, ?_⟩
    rintro _ ⟨k, rfl⟩
    exact BorelPowers.borel_iff.mpr (hg.borel_measurable (hb n k))
  intro h
  obtain ⟨F, hf, hω⟩ := h _ hV
  choose f hbound using fun n ↦ exists_bound_finite_subfamily (hmono n) (hf n).1.toFinset
    (by rw [(hf n).1.coe_toFinset]; exact (hf n).2)
  obtain ⟨r, hr, hn⟩ := hn f
  obtain ⟨x, rfl⟩ := hsub hr
  obtain ⟨W, hw, hx⟩ := hω.1.covers x
  obtain ⟨n, hnW⟩ := mem_iUnion.mp hw
  exact hn n (hbound n ⟨W, (hf n).1.mem_toFinset.mpr hnW, hx⟩)

private theorem difference {R : Set ℝ} (A : Arrangement R) (r₀ : R) :
    R ⊆ range (fun z : Fin 2 → A.points ↦ (z 0).val - (z 1).val + r₀.val) := by
  classical
  intro r hr
  let d : R := ⟨r, hr⟩
  obtain ⟨b, -, hb, -⟩ := A.placement {d, r₀} univ isOpen_univ univ_nonempty ⊥
  have hm (y : R) (hy : y ∈ A.D b) : A.x b + y.val ∈ A.points :=
    A.block_subset b (mem_image_of_mem _ hy)
  let p : A.points := ⟨A.x b + r, hm d (by simp [hb])⟩
  let q : A.points := ⟨A.x b + r₀.val, hm r₀ (by simp [hb])⟩
  refine ⟨![p, q], ?_⟩
  change A.x b + r - (A.x b + r₀.val) + r₀.val = r
  rw [add_sub_add_left_eq_sub, sub_add_cancel]

/-- Under CH a single set has single Borel ω-selection and its square
fails even finite Borel ω-selection. -/
theorem square_failure (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ∃ L : Set ℝ, SelectionS1 (Rows L) (Rows L) ∧
      ¬ SelectionSfin (Rows (Fin 2 → L)) (Rows (Fin 2 → L)) := by
  obtain ⟨R, hg, hr⟩ := gamma_rapid hCH
  obtain ⟨A⟩ := arrangement hCH R
  obtain ⟨r, hr', -⟩ := hr.choose_spec.2.2.2 (fun _ ↦ 0)
  refine ⟨A.points, A.selected hg, obstruct hr _ ?_ (difference A ⟨r, hr'⟩)⟩
  exact ((continuous_subtypeVal.comp (continuous_apply 0)).sub
    (continuous_subtypeVal.comp (continuous_apply 1))).add continuous_const

/-- TBE-OP-2627 fails under CH. -/
theorem not_single_powers (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ S1BorelOmegaOmegaPreservedByFinitePowers := by
  obtain ⟨L, hL, hs⟩ := square_failure hCH
  exact fun h ↦ hs (finite_of_one (h L 1 hL))

/-- TBE-OP-3442 fails under CH by the equivalence with preservation of
finite selection for countable Borel ω-covers. -/
theorem not_gamma_powers (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    ¬ TsabanSfinBorelOmegaImpliesFinitePowersS1BorelGammaBorel := by
  obtain ⟨L, hL, hs⟩ := square_failure hCH
  exact fun h ↦ hs (BorelPowers.finite_omega_iff_gamma_powers.mpr h L 1 (finite_of_one hL))

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
