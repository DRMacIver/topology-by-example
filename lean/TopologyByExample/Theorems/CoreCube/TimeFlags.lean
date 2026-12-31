/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.RowPattern
public import TopologyByExample.Theorems.CoreCube.SiteRetraction
public import TopologyByExample.Theorems.CoreCube.SitePaths
import TopologyByExample.Theorems.CoreBase.RealTests
import TopologyByExample.Theorems.CoreBase.TimePaths
import Mathlib.Tactic.NormNum

/-!
# The two end conditions for injective paths

No change to the early time fibres removes the obstruction on the final interval.
When the fibre at zero is unchanged, cozero complementation still rules out the extra
layer. In the absence of both end obstructions a Hausdorff time extension suffices
for injective paths.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CoreCube.TimeMarks

open CoreBase CoreBase.Space CoreCube.Space

variable {F Z X : Type} [TopologicalSpace F] [TopologicalSpace Z] [TopologicalSpace X]
  {v : F × Grid} {P C Q u : Bool}
  {E : TimeExtension Z} {M : GridMarks v P C Q} {N : TimeMarks E M}

variable (L : SiteExtension (N.design u) X)

include L

/-- A marked point at time four suffices to obstruct either form of injective
path connectedness when only one vertex is retained beyond time three. -/
theorem q_of_injective_paths
    (h : InjectivelyPathConnectedSpace X ∨ LocallyInjectivelyPathConnectedSpace X) :
    Q = false := by
  apply Bool.eq_false_iff.mpr
  intro hq
  let d := M.site 4 ⟨by norm_num, fun _ ↦ le_rfl⟩ ⟨4, by norm_num⟩
  let e : N.D := ⟨E.incl d.val, N.main d.property⟩
  have ht : 3 < e.val.val.1.time := show (3 : ℝ) < 4 by norm_num
  exact (not_or.mpr (L.no_injective_paths_of_whisker
    (fun b ↦ b.val.1.time) (continuous_time.comp E.continuous_proj) e ht
    (fun _ hx _ _ he ↦ E.whisker_unique hq hx he))) h

/-- At time zero it suffices to have retained just the original points whenever
the extra layer is present. -/
theorem c_of_cozero (h₀ : C = false → ∀ z ∈ E.fibre 0, z = E.root)
    (h : CozeroComplementedSpace X) : C = true := by
  refine no_extra_of_retract (v := v) (P := P) (Q := Q) E.continuous_proj E.continuous_incl
    (fun _ ↦ rfl) ?_ (L.cozero_iff.mp h)
  intro x hx
  have ht := x.val.1.extra hx
  have hm : x.val.2 ∈ E.fibre 0 := ht.2 ▸ x.property
  exact Subtype.ext (Prod.ext rfl (h₀ ht.1 _ hm).symm)

/-- The two ordinary path conditions lift through the site map. -/
theorem injective_paths [T2Space Z] [PathConnectedSpace X] (hc : C = true) (hq : Q = false) :
    InjectivelyPathConnectedSpace X ∧
      (LocallyPathConnectedSpace X → LocallyInjectivelyPathConnectedSpace X) := by
  subst C Q
  exact E.injective_paths_over_product (v := v) (P := P) L.proj L.sectionMap
    L.continuous_proj L.continuous_sectionMap L.left_proj L.specializes_proj

end TopologyByExample.CoreCube.TimeMarks
