/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.MeagreOrder.Lower
public import TopologyByExample.Forcing.Cichon.MeagreOrder.Hull
public import TopologyByExample.Forcing.Cichon.Category.Category

/-!
# Additivity and cofinality of the meagre ideal

For arbitrary complete Boolean algebras we prove the formulas
`add M = min(cov M, b)` and `cof M = max(non M, d)` in the Boolean
cardinal semantics. In particular the forced values follow from the four
relational systems, including patterns with equalities.

See D. H. Fremlin, *Measure Theory* 5, §§522H and 522J.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open Cardinal BooleanRelation Preparation

variable {B : Type u} [CompleteBooleanAlgebra B] {κ μ : Cardinal.{u}}

namespace BooleanCategory

open BooleanCategory.Order

/-- The additivity is the smaller of the covering and unbounding numbers. -/
theorem additivity (hcov : Minimum (@membership B _) κ) (hb : Minimum (dual (@rel B _ 2)) μ) :
    Minimum (dual (inclusion (E := @realEq B _) (F := @sectionValue B _))) (min κ μ) := by
  have h : Minimum (dual (dual (@sectionValue B _))) κ := by
    rw [dual_dual]
    exact hcov.transfer sets_to_codes codes_to_sets
  exact meagreBasis.add (twoStage_min h hb inclusion_from_twoStage nonmembership_from_inclusion
    domination_from_inclusion)

/-- The cofinality is the larger of the uniformity and dominating numbers. -/
theorem cofinality (hnon : Minimum (dual (@membership B _)) κ) (hd : Minimum (@rel B _ 2) μ)
    (hi : ℵ₀ ≤ max κ μ) :
    Minimum (inclusion (E := @realEq B _) (F := @sectionValue B _)) (max κ μ) :=
  meagreBasis.cof (twoStage_max (hnon.transfer codes_to_sets.dual sets_to_codes.dual) hd hi
    inclusion_from_twoStage nonmembership_from_inclusion domination_from_inclusion)

end BooleanCategory

namespace Cichon.Forces

open BooleanCategory

variable {p : Thinning.Targets.{u} 4}

/-- The forced additivity of the meagre ideal of Baire space. -/
theorem addMeagre (h : Forces B p) :
    Minimum (dual (inclusion (E := @realEq B _) (F := @sectionValue B _))) (p.b 2) := by
  have hle : p.b 2 ≤ p.d 3 := (p.b_mono (by decide : (2 : Fin 4) ≤ 3)).trans (p.le 3)
  simpa only [min_eq_right hle] using additivity h.covMeagre (h.left 2)

/-- The forced cofinality of the meagre ideal of Baire space. -/
theorem cofMeagre (h : Forces B p) :
    Minimum (inclusion (E := @realEq B _) (F := @sectionValue B _)) (p.d 2) := by
  have hle : p.b 3 ≤ p.d 2 := (p.le 3).trans (p.d_anti (by decide : (2 : Fin 4) ≤ 3))
  simpa only [max_eq_right hle] using cofinality h.nonMeagre (h.right 2)
    ((p.uncountable 3).le.trans (le_max_left _ _))

end Cichon.Forces

end TopologyByExample.Forcing
