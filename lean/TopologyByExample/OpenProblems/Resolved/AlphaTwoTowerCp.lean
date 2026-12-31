/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AlphaTwoTowerCoordinates
public import TopologyByExample.OpenProblems.Resolved.AlphaTwoTowerSeparation
import all TopologyByExample.OpenProblems.Resolved.AlphaTwoTowerCoordinates
import TopologyByExample.Theorems.SparseTwin021
import Mathlib.Topology.Algebra.Group.Subgroup

/-!
# TBE-OP-2379 and TBE-OP-2380 when the tower number exceeds ℵ₁

The compactification of a nonmetrizable group produces closed disjoint
families in the pointwise function space. Density in the real product and
separation on countably many coordinates rule out normality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LargeTower

open ArhangelskiiTkachenkoGroups2 CardinalCharacteristics


open Alpha.LargeTower

private theorem obstruct {X : Type} [TopologicalSpace X] [SeparableSpace X]
    [CountablyCompactSpace X] [CompletelyRegularSpace X] [T1Space X]
    (h : ℵ₁ < pseudoIntersectionNumber) {p : X → Target} (hp : Continuous p)
    (hb : range bits ⊆ range p) (hn : NormalSpace (CpSpace X)) : False := by
  obtain ⟨U, V, hu, hv, hi, hj, hd⟩ :=
    normal_separation (family_closed hp h hb Eq) (family_closed hp h hb Ne)
      (disjoint_families hp hb)
  let e (f : CpSpace X) := f.val
  have he : IsInducing e := IsEmbedding.subtypeVal.isInducing
  have he' : DenseRange e := by
    refine (PointwiseFunctionSpace.denseRange_toFun (X := X) (Y := ℝ)).mono ?_
    rintro _ ⟨g, rfl⟩
    exact ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, rfl⟩
  obtain ⟨W, hw, rfl⟩ := he.isOpen_iff.mp hu
  obtain ⟨Z, hz, rfl⟩ := he.isOpen_iff.mp hv
  have hd' : Disjoint W Z := by
    apply disjoint_left.mpr
    intro f hf hg
    obtain ⟨_, ⟨ha, hc⟩, g, rfl⟩ := he'.inter_open_nonempty _ (hw.inter hz) ⟨f, hf, hg⟩
    exact disjoint_left.mp hd (show g ∈ e ⁻¹' W from ha) hc
  refine maxima_obstruction (fun i x ↦ p x i) hw hz hd' ?_ ?_
  · intro i
    have hmem : e (pair hp i i) ∈ W := hi ⟨i, i, rfl, rfl⟩
    have heq : e (pair hp i i) = fun x ↦ p x i := funext fun x ↦ max_self _
    rwa [heq] at hmem
  intro i j hne
  exact hj (show pair hp i j ∈ family hp Ne from ⟨i, j, hne, rfl⟩)

/-- Normality of the pointwise function space forces metrizability. -/
theorem op2380 (h : towerNumber ≠ ℵ₁) : SeparableCountablyCompactGroupNormalCpMetrizable := by
  intro G g t hg ht hs hc hn
  have : AdmitsTopologicalGroupStructure G := ⟨g, hg⟩
  have : CompletelyRegularSpace G := completelyRegularSpace_of_admitsGroup
  obtain ⟨K, tk, hK, e, he, hd⟩ := completion G
  suffices MetrizableSpace K from he.metrizableSpace
  by_contra hm
  obtain ⟨p, hp, hb⟩ := cube_projection hm
  have ht' := hp.comp he.continuous
  refine obstruct (X := G) (large_p h) ht' ?_ hn
  intro y hy
  obtain ⟨z, rfl⟩ := hb hy
  have hl : p z ∈ closure ((p ∘ e) '' univ) := by
    rw [image_comp, image_univ]
    exact mem_closure_image hp.continuousAt (hd z)
  obtain ⟨x, -, hx⟩ := lift_open (small_tests (large_p h)) ht' isOpen_univ hl
  exact ⟨x, hx⟩

/-- The Lindelöf version follows by regularity of the function space. -/
theorem op2379 (h : towerNumber ≠ ℵ₁) : SeparableCountablyCompactGroupLindelofCpMetrizable := by
  intro G g t hg ht hs hc hl
  have : RegularSpace (CpSpace G) :=
    inferInstanceAs (RegularSpace {f : G → ℝ // Continuous f})
  exact op2380 h G hg ht hs hc inferInstance

end TopologyByExample.OpenProblems.Resolved.LargeTower
