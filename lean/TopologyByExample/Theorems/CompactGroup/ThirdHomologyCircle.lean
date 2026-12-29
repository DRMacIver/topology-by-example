/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactGroup.ThirdHomology
public import Mathlib.Geometry.Manifold.Instances.Sphere
import TopologyByExample.Theorems.CompactGroup.Dimensions
import TopologyByExample.Theorems.CompactGroup.Faithful
import TopologyByExample.Theorems.CompactGroup.KernelCharacter
import TopologyByExample.Theorems.CompactGroup.Split

/-!
# A circle factor and a simply connected 42-manifold

If a circle times a compact simply connected manifold were a topological
group, the complementary kernel in the circle splitting would be a retract.
Consequently cyclicity of the third homology passes to that kernel.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Topology Module
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample

open CWGMV MaltsevCompact.Lie

/-- A retract has cyclic homology in each degree where the full space does. -/
theorem CWGMV.cyclic_of_retract {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (i : C(X, Y)) (r : C(Y, X)) (he : r.comp i = ContinuousMap.id _) {n : ℕ}
    (h : IsAddCyclic (H Y n)) : IsAddCyclic (H X n) := by
  apply isAddCyclic_of_surjective (push r n)
  intro x
  exact ⟨push i n x, by rw [push_comp, he, push_id]⟩

namespace CompactGroup

local notation "L" => EuclideanSpace ℝ (Fin 1)

variable {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
  {X : Type} [TopologicalSpace X] [ChartedSpace F X]

theorem model_rank_after_circle {K : Type} [TopologicalSpace K] [Group K] [CompactSpace K]
    {ι : Type} [Fintype ι] [DecidableEq ι] (R : Model K ι) (e : Circle × K ≃ₜ Circle × X)
    (hd : finrank ℝ F = 42) : finrank ℝ R.group.alg = 42 := by
  let x := e (1, 1)
  let c := e.toOpenPartialHomeomorph.trans ((chartAt L x.1).prod (chartAt F x.2))
  have hc : (1, 1) ∈ c.source := ⟨Set.mem_univ _, mem_chart_source L x.1,
    mem_chart_source F x.2⟩
  have h := R.finrank_eq_of_prod_chart _ (mem_chart_source L (1 : Circle)) c hc
  rw [finrank_prod, hd] at h
  exact Nat.add_left_cancel h

/-- The circle product obstruction in dimension 42. -/
theorem not_group_circle_of_forty_two_chart [T2Space X] [CompactSpace X] [SimplyConnectedSpace X]
    [FiniteDimensionalSpace (Circle × X)]
    (hd : finrank ℝ F = 42) (h : IsAddCyclic (H (Circle × X) 3)) :
    ¬AdmitsTopologicalGroupStructure (Circle × X) := by
  have : LocallyPathConnectedSpace X := ChartedSpace.locallyPathConnectedSpace F X
  have : LocallyConnectedSpace Circle := ChartedSpace.locallyConnectedSpace L Circle
  rintro ⟨_, _⟩
  let e := Homeomorph.refl (Circle × X)
  obtain ⟨χ, b, E, hχ, -, hE⟩ := circle_split_of_prod e
  let r : C(Circle × X, χ.ker) := ⟨fun g ↦ (E g).2, E.continuous.snd⟩
  let i : C(χ.ker, Circle × X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hr : r.comp i = ContinuousMap.id _ :=
    ContinuousMap.ext fun k ↦ congrArg Prod.snd (hE k)
  have hs : Surjective r := fun k ↦ ⟨i k, congrArg Prod.snd (hE k)⟩
  have : CompactSpace χ.ker := hs.compactSpace r.continuous
  have : ConnectedSpace χ.ker := hs.connectedSpace r.continuous
  obtain ⟨ι, _, _, ⟨R⟩⟩ := faithful_model (G := Circle × X)
  let S : Model χ.ker ι :=
    ⟨R.ρ.comp χ.ker.subtype, R.cont.comp continuous_subtypeVal,
      R.inj.comp Subtype.val_injective, fun k ↦ R.unitary k.val⟩
  let q := Homeomorph.refl X
  have hq := isLocalHomeomorph_iff_isCoveringMap.mp q.isLocalHomeomorph
  exact S.finrank_ne_forty_two (kernel_character_trivial hq q.surjective e b hχ E hE)
    (cyclic_of_retract i r hr h) (model_rank_after_circle S E.symm hd)

end CompactGroup

end TopologyByExample
