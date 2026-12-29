/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Total

/-!
# Assigning fixed sets to later cells

A plan is a finite family of disjoint interval models on one stage of a
filtration. Each model has a designated recipient that accepts its path
in the ambient space. Its charge at a recipient is the sum of the signed
indices assigned there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

open Lefschetz

theorem integral_number_id (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [CWComplexSpace Y] :
    ∃ z : ℤ, (z : ℚ) = number (ContinuousMap.id Y) := by
  obtain ⟨d, hd⟩ := cw_finite_homology Y
  have ht (n : ℕ) : LinearMap.trace ℚ _ (singularHomologyMap ℚ (ContinuousMap.id Y) n).hom =
      (Module.finrank ℚ (SingularHomology ℚ Y n) : ℚ) := by
    have := (hd n).1
    rw [singularHomologyMap_id]
    exact LinearMap.trace_id ℚ (SingularHomology ℚ Y n)
  refine ⟨∑ n ∈ Finset.range (d + 1),
    (-1 : ℤ) ^ n * (Module.finrank ℚ (SingularHomology ℚ Y n) : ℤ), ?_⟩
  unfold number
  simp_rw [ht]
  rw [finsum_eq_sum_of_support_subset _ (s := Finset.range (d + 1)) ?_]
  · push_cast
    rfl
  intro n hn
  apply Finset.mem_range.mpr
  by_contra! hle
  have := (hd n).2 hle
  exact hn (by simp only [Module.finrank_zero_of_subsingleton, Nat.cast_zero, mul_zero])

variable {ι X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Disjoint interval models, each assigned to a later cell. -/
structure Plan (j : C(Y, X)) (A : ι → C(I, X) → Prop) where
  /-- Labels of the individual models. -/
  Key : Type
  /-- A finite family, possibly empty. -/
  [finite : Fintype Key]
  /-- The interval models. -/
  model : Key → IntervalModel Y
  /-- The assigned cell. -/
  target : Key → ι
  /-- Different models have disjoint fixed sets. -/
  separate : Pairwise fun a b ↦ Disjoint (model a).locus (model b).locus
  /-- Each path is accepted by its assigned cell. -/
  accept : ∀ a, A (target a) (j.comp (model a).path)

attribute [instance] Plan.finite

namespace Plan

variable {j : C(Y, X)} {A : ι → C(I, X) → Prop} (P : Plan j A)

/-- A deformation stationary on its terminal fixed set and realizing
exactly the prescribed models. -/
def Realized : Prop :=
  ∃ f : C(Y, Y), (ContinuousMap.id Y).HomotopicRel f {y | f y = y} ∧
    (∀ a, (P.model a).Realized f) ∧ ∀ y, f y = y → ∃ a, y ∈ (P.model a).locus

variable [DecidableEq ι]

/-- Total contribution to the specified cell. -/
def charge (i : ι) : ℤ := ∑ a, if P.target a = i then (P.model a).weight else 0

variable [Fintype ι]

theorem sum_charge : ∑ i, P.charge i = ∑ a, (P.model a).weight := by
  unfold charge
  rw [Finset.sum_comm]
  simp

theorem number [CompactSpace Y] [CWComplexSpace Y] [Nonempty Y] (h : P.Realized) :
    ((∑ i, P.charge i : ℤ) : ℚ) = Lefschetz.number (ContinuousMap.id Y) := by
  obtain ⟨f, H, hf, hcov⟩ := h
  obtain ⟨J⟩ := exists_index Y
  rw [P.sum_charge, Int.cast_sum, number_homotopic H.homotopic, ← J.total]
  exact (index_sum J Finset.univ P.separate hf (fun _ _ ↦ subset_univ _) (fun y _ hy ↦ by
    obtain ⟨a, ha⟩ := hcov y hy
    exact ⟨a, Finset.mem_univ _, ha⟩)).symm

end Plan

end TopologyByExample.FixedPointIndex
