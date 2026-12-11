/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.VaughanCharges.Basic

/-!
# The closed copy of Vaughan's space in its space of charges

A charge has full mass on a compact open initial segment. The neighbourhood defined
by positive mass on that segment meets the point masses only at points of that
segment. Compactness then makes the point-mass embedding a closed map.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.VaughanCharges

private def value (x : VaughanSpace) (A : Clopens VaughanSpace) : ℝ := by
  classical
  exact if x ∈ A then 1 else 0

private theorem value_mem (x : VaughanSpace) (A : Clopens VaughanSpace) (h : x ∈ A) :
    value x A = 1 := by classical simp [value, h]

private theorem value_notMem (x : VaughanSpace) (A : Clopens VaughanSpace) (h : x ∉ A) :
    value x A = 0 := by classical simp [value, h]

private theorem isProbability_value (x : VaughanSpace) : IsProbability (value x) := by
  classical
  refine ⟨fun A ↦ ?_, ?_, fun {A B} hAB ↦ ?_⟩
  · by_cases h : x ∈ A <;> simp [value, h]
  · exact value_mem _ _ (mem_univ _)
  · have h : ¬(x ∈ A ∧ x ∈ B) := by
      rintro ⟨ha, hb⟩
      have hi : x ∈ A ⊓ B := ⟨ha, hb⟩
      rw [hAB.eq_bot] at hi
      exact hi
    have hu : x ∈ A ⊔ B ↔ x ∈ A ∨ x ∈ B := Iff.rfl
    by_cases ha : x ∈ A <;> by_cases hb : x ∈ B <;> simp_all [value]

/-- The point mass records the clopen neighbourhoods of a Vaughan-space point. -/
def dirac (x : VaughanSpace) : Space :=
  ⟨value x, mem_iUnion.mpr ⟨VaughanSpace.rank x, isProbability_value x,
    value_mem _ _ (by simp [mem_cut])⟩⟩

private theorem continuous_dirac : Continuous dirac := by
  classical
  apply Continuous.subtype_mk
  apply continuous_pi
  intro A
  change Continuous (fun x : VaughanSpace ↦ if x ∈ A then (1 : ℝ) else 0)
  exact A.isClopen.continuous_indicator (continuous_const (y := (1 : ℝ)))

private theorem dirac_injective : Function.Injective dirac := by
  classical
  intro x y h
  by_contra hn
  obtain ⟨U, hU, hx, hsub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
    (show x ∈ ({y} : Set VaughanSpace)ᶜ from hn) isClosed_singleton.isOpen_compl
  let A : Clopens VaughanSpace := ⟨U, hU⟩
  have hy : y ∉ A := fun hy ↦ (hsub hy) rfl
  have he := congrArg (fun f : Space ↦ f.val A) h
  change value x A = value y A at he
  rw [value_mem _ _ hx, value_notMem _ _ hy] at he
  norm_num at he

private theorem isClosedMap_dirac : IsClosedMap dirac := by
  intro S hS
  apply closure_subset_iff_isClosed.mp
  intro f hf
  obtain ⟨a, ha⟩ := mem_iUnion.mp f.property
  have hmass : f.val (cut a) = 1 := ha.2
  let U : Set Space := {g | 0 < g.val (cut a)}
  have hU : IsOpen U := isOpen_lt continuous_const ((continuous_apply _).comp continuous_subtypeVal)
  have hfu : f ∈ U := by change 0 < f.val (cut a); rw [hmass]; norm_num
  let K : Set VaughanSpace := S ∩ cut a
  have hK : IsCompact K :=
    (VaughanSpace.isCompact_setOf_rank_le a).inter_left hS
  have hi : (dirac '' S) ∩ U ⊆ dirac '' K := by
    rintro g ⟨⟨x, hx, rfl⟩, hg⟩
    refine ⟨x, ⟨hx, ?_⟩, rfl⟩
    by_contra hn
    change 0 < value x (cut a) at hg
    rw [value_notMem _ _ hn] at hg
    exact lt_irrefl _ hg
  obtain ⟨x, hx, rfl⟩ := (closure_minimal hi (hK.image continuous_dirac).isClosed)
    (hU.closure_inter ⟨hf, hfu⟩)
  exact ⟨x, hx.1, rfl⟩

/-- The point masses form a closed copy of Vaughan's nonnormal space. -/
theorem isClosedEmbedding_dirac : IsClosedEmbedding dirac :=
  .of_continuous_injective_isClosedMap continuous_dirac dirac_injective isClosedMap_dirac

/-- The space of bounded-support charges on Vaughan's space is nonnormal. -/
theorem not_normal : ¬NormalSpace Space :=
  fun _ ↦ VaughanSpace.not_normalSpace isClosedEmbedding_dirac.normalSpace

end TopologyByExample.VaughanCharges
