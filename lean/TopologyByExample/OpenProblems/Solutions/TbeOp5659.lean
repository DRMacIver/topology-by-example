/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.Spaces.MichaelLine

/-!
# TBE-OP-5659: Michael line times the irrationals has finitely many homeomorphism orbits

In `MichaelLine`, every rational translation `x ↦ x + q` (`q : ℚ`) preserves both Euclidean open
sets and the set of irrationals, so all rationals lie in one orbit. Every irrational point is
clopen (isolated in a Hausdorff space), so swapping any two irrationals while fixing all other
points is an autohomeomorphism, placing all irrationals in a second orbit. Since `ℕ → ℕ` is
homogeneous (coordinatewise transpositions send `fun _ ↦ 0` to any `f : ℕ → ℕ`), the product
`MichaelLine × (ℕ → ℕ)` has at most two homeomorphism orbits. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5659

open TopologyByExample TopologyByExample.OpenProblems Set Filter Topology
open MichaelLine

private theorem continuous_ratAdd (q : ℚ) :
    Continuous (fun x : MichaelLine ↦ toReal.symm (toReal x + (q : ℝ))) := by
  rw [continuous_iff_continuousAt]
  intro x
  by_cases hx : Irrational (toReal x)
  · rw [ContinuousAt, nhds_of_irrational hx, tendsto_pure_left]
    exact fun _ hs ↦ mem_of_mem_nhds hs
  · have hx' : ¬Irrational (toReal (toReal.symm (toReal x + (q : ℝ)))) := by
      simp only [Equiv.apply_symm_apply]
      intro hirr
      exact hx (by simpa using hirr.sub_ratCast q)
    rw [ContinuousAt, nhds_of_not_irrational hx, nhds_of_not_irrational hx', tendsto_comap_iff]
    have hcont : Continuous (fun r : ℝ ↦ r + (q : ℝ)) := continuous_id.add continuous_const
    have h1 : Tendsto (fun r : ℝ ↦ r + (q : ℝ)) (𝓝 (toReal x)) (𝓝 (toReal x + (q : ℝ))) :=
      hcont.continuousAt
    exact h1.comp tendsto_comap

private noncomputable def ratAddHomeo (q : ℚ) : MichaelLine ≃ₜ MichaelLine where
  toEquiv :=
    { toFun := fun x ↦ toReal.symm (toReal x + (q : ℝ))
      invFun := fun x ↦ toReal.symm (toReal x + ((-q : ℚ) : ℝ))
      left_inv := fun x ↦ by
        apply toReal.injective
        simp only [Equiv.apply_symm_apply, Rat.cast_neg]
        ring
      right_inv := fun x ↦ by
        apply toReal.injective
        simp only [Equiv.apply_symm_apply, Rat.cast_neg]
        ring }
  continuous_toFun := continuous_ratAdd q
  continuous_invFun := continuous_ratAdd (-q)

private noncomputable def swapIrratHomeo {a b : MichaelLine}
    (ha : Irrational (toReal a)) (hb : Irrational (toReal b)) : MichaelLine ≃ₜ MichaelLine := by
  classical
  have hcont : Continuous (Equiv.swap a b : MichaelLine → MichaelLine) := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hxa : x = a
    · subst hxa
      rw [ContinuousAt, nhds_of_irrational ha, tendsto_pure_left]
      exact fun _ hs ↦ mem_of_mem_nhds hs
    · by_cases hxb : x = b
      · subst hxb
        rw [ContinuousAt, nhds_of_irrational hb, tendsto_pure_left]
        exact fun _ hs ↦ mem_of_mem_nhds hs
      · have hU : IsOpen ({a, b}ᶜ : Set MichaelLine) :=
          (isClosed_singleton.union isClosed_singleton).isOpen_compl
        have hxU : x ∈ ({a, b}ᶜ : Set MichaelLine) := by simp [hxa, hxb]
        have hEq : (Equiv.swap a b : MichaelLine → MichaelLine) =ᶠ[𝓝 x] id :=
          Filter.mem_of_superset (hU.mem_nhds hxU) fun y hy ↦ by
            simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hy
            exact Equiv.swap_apply_of_ne_of_ne hy.1 hy.2
        exact continuousAt_id.congr hEq.symm
  exact
    { toEquiv := Equiv.swap a b
      continuous_toFun := hcont
      continuous_invFun := by
        change Continuous (Equiv.swap a b).symm
        rw [Equiv.symm_swap]
        exact hcont }

private def baireHomeo (f : ℕ → ℕ) : (ℕ → ℕ) ≃ₜ (ℕ → ℕ) where
  toEquiv :=
    { toFun := fun g n ↦ Equiv.swap 0 (f n) (g n)
      invFun := fun g n ↦ Equiv.swap 0 (f n) (g n)
      left_inv := fun g ↦ by funext n; simp
      right_inv := fun g ↦ by funext n; simp }
  continuous_toFun := continuous_pi fun n ↦
    continuous_of_discreteTopology.comp (continuous_apply n)
  continuous_invFun := continuous_pi fun n ↦
    continuous_of_discreteTopology.comp (continuous_apply n)

/-- TBE-OP-5659: `MichaelLine × (ℕ → ℕ)` has finitely many homeomorphism orbits. -/
theorem proved : FrontierMined.PartialMatchMichaelLineTimesIrrationalsHasFinitelyManyOrbits := by
  unfold FrontierMined.PartialMatchMichaelLineTimesIrrationalsHasFinitelyManyOrbits
  rw [finitelyManyOrbitsSpace_iff_exists_finite_set]
  let p₀ : MichaelLine × (ℕ → ℕ) := (toReal.symm 0, fun _ ↦ 0)
  let p₁ : MichaelLine × (ℕ → ℕ) := (toReal.symm √2, fun _ ↦ 0)
  refine ⟨{p₀, p₁}, (finite_singleton p₁).insert p₀, fun ⟨x, f⟩ ↦ ?_⟩
  by_cases hx : Irrational (toReal x)
  · have hrt2 : Irrational (toReal (toReal.symm √2)) := by
      rw [Equiv.apply_symm_apply]
      exact irrational_sqrt_two
    refine ⟨p₁, mem_insert_of_mem _ rfl,
      (swapIrratHomeo hrt2 hx).prodCongr (baireHomeo f), ?_⟩
    apply Prod.ext
    · classical
      exact Equiv.swap_apply_left (toReal.symm √2) x
    · funext n
      exact Equiv.swap_apply_left 0 (f n)
  · rw [Irrational, not_not] at hx
    obtain ⟨q, hq⟩ := hx
    refine ⟨p₀, mem_insert _ _, (ratAddHomeo q).prodCongr (baireHomeo f), ?_⟩
    apply Prod.ext
    · apply toReal.injective
      change toReal (toReal.symm (toReal (toReal.symm 0) + (q : ℝ))) = toReal x
      simp [hq]
    · funext n
      exact Equiv.swap_apply_left 0 (f n)

end TopologyByExample.OpenProblems.Solutions.TbeOp5659
