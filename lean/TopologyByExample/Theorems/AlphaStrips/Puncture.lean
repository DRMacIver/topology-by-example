/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaStrips.Upper
public import TopologyByExample.Theorems.AlphaQuotients.Change
public import TopologyByExample.Theorems.AlphaMoving.PsiProducts
import all TopologyByExample.Spaces.PsiPartitions

/-!
# Pseudonormality for arbitrary subfamilies of strips

Choose countably many strips. In the family consisting of the
remaining strips and all columns, those chosen strips are converging
sets for the orthogonal topology. The first property gives a
partitioner. This proves pseudonormality for the puncture with
only strips. Consequently its compactification preserves strong
Fréchet selection in products, and so do the compactifications
obtained by adding any set of columns.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Alpha.Strips.System

open CardinalCharacteristics PsiPartitions

variable (s : System) (J : Set BoundingIndex) (C : Set ℕ)

/-- The compactification for the specified strips and columns. -/
abbrev K := OnePoint (PsiSpace (s.family J C))

/-- Almost disjointness gives Hausdorff separation. -/
theorem hausdorff : T2Space (s.K J C) := by
  have := PsiSpace.t2Space (s.almostDisjoint J C).finite_inter
  infer_instance

/-- The pure strip space is pseudonormal, for every choice of the strips. -/
theorem pseudonormal : PseudonormalSpace (s.strips J).Space := by
  apply (s.strips J).pseudonormalSpace_iff.mpr
  intro S hc
  have ho := s.one_of_cofinite (Subtype.val '' Sᶜ)
    (C := univ) (by rw [compl_univ]; exact finite_empty)
  refine (s.strips J).partitions_of_one_tests hc ?_ ?_ ho
  · rintro _ ⟨i, hi, rfl⟩
    exact .inl ⟨i.val, mem_image_of_mem _ hi, rfl⟩
  rintro i hi _ (⟨_, ⟨j, hj, rfl⟩, rfl⟩ | ⟨n, -, rfl⟩)
  · exact s.finite_inter (fun e ↦ hj (Subtype.ext e ▸ hi))
  exact s.finite_column _ _

/-- Forgetting any collection of columns gives a proper map with
first-countable fibres. -/
theorem forget {D : Set ℕ} (h : D ⊆ C) :
    ∃ q : s.K J C → s.K J D, FirstFibres q := by
  apply Psi.firstFibres (s.almostDisjoint J C) (s.monotone J h)
  rw [difference]
  exact (to_countable _).image _

/-- The presentation with all the columns has the first property. -/
theorem full : Space .one (s.K J univ) :=
  (Psi.space_iff (s.almostDisjoint J univ)).mpr
    (s.one_of_cofinite J (by rw [compl_univ]; exact finite_empty))

/-- Each subfamily preserves strong Fréchet selection in products. -/
theorem prod_strong {Z : Type*} [TopologicalSpace Z] (hz : StronglyFrechetUrysohn Z) :
    StronglyFrechetUrysohn (s.K J C × Z) := by
  have := s.hausdorff J C
  obtain ⟨q, hq⟩ := s.forget J C (empty_subset _)
  apply hq.lift
  unfold K
  rw [pure]
  exact (s.strips J).prod_strong (s.pseudonormal J) hz

/-- Every subfamily yields a strongly Fréchet compactum. -/
theorem strong : StronglyFrechetUrysohn (s.K J C) :=
  (s.prod_strong J C (Z := Unit) StrictlyFrechetUrysohn.of_firstCountable.strong).inducing
    (Homeomorph.prodUnique _ Unit).symm.isInducing

end TopologyByExample.Alpha.Strips.System
