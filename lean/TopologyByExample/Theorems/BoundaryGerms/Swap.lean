/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Charts
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Swapping the copies of a unique fixed point

A self-map of the base with just one fixed point loses that
fixed point after duplication if its other values avoid the
duplication locus. The lift exchanges the two copies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Attachment

variable {P M : Type*} [TopologicalSpace P] [TopologicalSpace M] (D : Attachment P M)

theorem no_fixed_point_property (x : P) {f : M → M} (hc : Continuous f)
    (hx : f (D.place x) = D.place x)
    (hu : ∀ m, f m = m → m = D.place x)
    (ha : ∀ m, m ≠ D.place x → f m ∉ range D.place) :
    ¬ FixedPointProperty D.Space := by
  classical
  let a := D.place x
  let g (z : D.Space) := if z = D.old a then D.extra x else D.old (f (D.project z))
  have away (K : Patch P) (m : M) (hm : m ≠ a) :
      g (D.chart K m) = D.old (f m) := by
    have hn : D.chart K m ≠ D.old a :=
      fun e ↦ hm ((D.section_chart K m).symm.trans (congrArg D.project e))
    simp only [g, ite_eq_right hn, D.section_chart K m]
  have cg : Continuous g := by
    refine continuous_def.mpr fun U ho ↦ D.is_open.mpr fun K ↦ ?_
    rw [← preimage_comp]
    by_cases hk : x ∈ K.val
    · have he : g ∘ D.chart K = D.old ∘ f := by
        ext m
        by_cases hm : m = a
        · subst m
          simp only [g, comp_apply, a, D.inside K hk, ite_eq_right (D.different _ _).symm]
          rfl
        exact away K m hm
      rw [he, ← D.ordinary]
      exact ho.preimage ((D.continuous_chart _).comp hc)
    obtain ⟨L, hl, ht, hm⟩ := D.cover x
    let J : Patch P := ⟨L, hl, ht⟩
    have he : g ∘ D.chart K = D.chart J ∘ f := by
      ext m
      by_cases hn : m = a
      · subst m
        simp only [g, comp_apply, a, D.outside K hk, ite_true, hx, D.inside J hm]
      exact (away K m hn).trans (D.off J (ha _ hn)).symm
    rw [he]
    exact ho.preimage ((D.continuous_chart _).comp hc)
  intro h
  obtain ⟨z, hz⟩ := h.out g cg
  by_cases he : z = D.old a
  · rw [he] at hz
    exact D.different a x (hz.symm.trans (ite_eq_left rfl))
  have hf : D.old (f (D.project z)) = z := (ite_eq_right he).symm.trans hz
  have hm := hu (D.project z) (congrArg D.project hf)
  exact he (hf.symm.trans (congrArg _ ((congrArg f hm).trans hx)))

end Attachment

end TopologyByExample.BoundaryGerms
