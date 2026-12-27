/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin005
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.UniformSpace.Uniformizable

/-!
# Countable translates from real factorization

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NarrowP

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Every open identity neighbourhood has countably many left translates covering the group. -/
def IsNarrow (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∀ U : Set G, IsOpen U → (1 : G) ∈ U →
    ∃ C : Set G, C.Countable ∧ ∀ x : G, ∃ c ∈ C, c⁻¹ * x ∈ U

/-- A real factorization at the identity suffices for a countable cover by translates. -/
theorem narrow_of_factor [IsTopologicalGroup G]
    (h : RFactorizableGroup G) : IsNarrow G := by
  intro U ho h1
  let := IsTopologicalGroup.rightUniformSpace G
  obtain ⟨f, hf, he, hout⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen (1 : G) U ho h1
  obtain ⟨H, _, _, p, g, _, _, _, _, hp, hg, heq⟩ :=
    h (fun x ↦ (f x : ℝ)) (continuous_subtypeVal.comp hf)
  let V (a : H) := {y | g (a⁻¹ * y) ≠ 1}
  have hv (a : H) : IsOpen (V a) :=
    isOpen_ne_fun (hg.comp (continuous_const.mul continuous_id)) continuous_const
  have h0 : g 1 = 0 := by
    rw [← map_one p, ← heq, he]
    rfl
  have hc : (univ : Set H) ⊆ ⋃ a, V a := by
    intro y _
    exact mem_iUnion.mpr ⟨y, by simp [V, h0]⟩
  obtain ⟨B, hb, hc⟩ := isLindelof_univ.elim_countable_subcover V hv hc
  choose l hl using hp
  refine ⟨l '' B, hb.image _, fun x ↦ ?_⟩
  obtain ⟨b, hB, hx⟩ := mem_iUnion₂.mp (hc (mem_univ (p x)))
  refine ⟨l b, mem_image_of_mem _ hB, ?_⟩
  by_contra hn
  apply hx
  rw [← hl b, ← map_inv, ← map_mul, ← heq]
  exact congrArg Subtype.val (hout (show (l b)⁻¹ * x ∈ Uᶜ from hn))

end TopologyByExample.NarrowP
