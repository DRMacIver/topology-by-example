/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.Solutions.DoubleMidset.Main

/-!
# Loveland's Double Midset Conjecture (TBE-OP-1185)

Problem `TBE-OP-1185` (Loveland–Wayment 1974; *Encyclopedia of General Topology*, Section e-5,
p. 239) asks whether every nondegenerate metric continuum in which every pair of distinct points
has a two-point midset is homeomorphic to the circle `S¹`.

Lucas Alves de Almeida (*The Double Midset Conjecture for Metric Continua*, unrefereed preprint,
Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1) answers this
affirmatively in ZFC and provides a complete Apache-2.0 Lean 4 formalization, ported in the
modules `TopologyByExample.OpenProblems.Solutions.DoubleMidset.*`.

This file bridges `TopologyByExample.DoubleMidset.theorem_A` to the catalogue statement
`OpenProblems.EncyclopediaAndHandbook.LovelandDoubleMidsetConjecture` by matching the
midset-cardinality hypotheses (`#` vs `Set.encard`, and `dist x z` vs `dist z x`) and constructing
the explicit homeomorphism `Circle ≃ₜ UnitSphere 1`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, following Lucas Wiman's (`lucaswiman`) identification of the upstream
formalization.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1185

open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
open scoped Cardinal

/-- Explicit homeomorphism between Mathlib's complex unit circle `Circle` and the catalogue's
`UnitSphere 1` in `Fin 2 → ℝ`. -/
noncomputable def circleHomeomorphUnitSphereOne : Circle ≃ₜ UnitSphere 1 where
  toFun z :=
    ⟨![(z : ℂ).re, (z : ℂ).im], by
      rw [Fin.sum_univ_two]
      simpa using TopologyByExample.DoubleMidset.circle_unit z⟩
  invFun x :=
    ⟨⟨x.val 0, x.val 1⟩, mem_sphere_zero_iff_norm.2 <| by
      have hsq : ‖(⟨x.val 0, x.val 1⟩ : ℂ)‖ ^ 2 = 1 ^ 2 := by
        rw [TopologyByExample.DoubleMidset.norm_sq_eq_re_im, one_pow]
        have hx := x.property
        rw [Fin.sum_univ_two] at hx
        exact hx
      exact (pow_left_inj₀ (norm_nonneg _) zero_le_one two_ne_zero).1 hsq⟩
  left_inv z := by
    apply Circle.ext
    apply Complex.ext <;> rfl
  right_inv x := by
    apply Subtype.ext
    funext i
    fin_cases i <;> rfl
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    refine continuous_pi fun i => ?_
    fin_cases i
    · exact Complex.continuous_re.comp continuous_subtypeVal
    · exact Complex.continuous_im.comp continuous_subtypeVal
  continuous_invFun := by
    refine continuous_induced_rng.2 ?_
    exact Complex.equivRealProdCLM.symm.continuous.comp
      (Continuous.prodMk ((continuous_apply 0).comp continuous_subtypeVal)
        ((continuous_apply 1).comp continuous_subtypeVal))

/-- Loveland's Double Midset Conjecture holds in ZFC (Alves de Almeida). -/
theorem proved : LovelandDoubleMidsetConjecture := by
  intro X _ hcont hmid
  obtain ⟨⟨hnt, hcomp, hconn, _⟩, _⟩ := hcont
  have hdmp : TopologyByExample.DoubleMidset.HasDMP X := by
    intro a b hab
    have hset : TopologyByExample.DoubleMidset.midset a b = midset a b := by
      ext z
      simp only [TopologyByExample.DoubleMidset.midset, midset, Set.mem_ofPred_eq, dist_comm]
    rw [hset]
    change Cardinal.toENat (#(midset a b)) = 2
    rw [hmid a b hab]
    simp
  obtain ⟨e⟩ := TopologyByExample.DoubleMidset.theorem_A hdmp
  exact ⟨e.trans circleHomeomorphUnitSphereOne⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1185
