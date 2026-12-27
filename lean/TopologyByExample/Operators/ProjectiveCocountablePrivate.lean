/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ProjectiveCocountable
public import TopologyByExample.Theorems.ProjectiveImplications
import Mathlib.Topology.Piecewise

/-!
# Projective properties of the private co-countable extension

Separation on the base is unnecessary. The sum of the base and
one copy is a continuous image. Conversely a Lindelöf base lets
countably many copies of the sum account for each metrizable image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.PrivateCocountableExtension

open LadderTree (I)
open Projectively

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N] [Nonempty X]
  {P : ∀ Z : Type, [TopologicalSpace Z] → Prop}

/-- Continuous image onto the sum of the base and one copy. -/
theorem onto_sum : ∃ f : PrivateCocountableExtension X N → X ⊕ N,
    Continuous f ∧ Surjective f := by
  classical
  rcases isEmpty_or_nonempty N with he | hn
  · refine ⟨Sum.inl ∘ proj, continuous_inl.comp continuous_proj, ?_⟩
    rintro (x | n)
    · exact ⟨base x, rfl⟩
    exact isEmptyElim n
  obtain ⟨n₀⟩ := hn
  let j := (Classical.arbitrary X, Classical.arbitrary I)
  let D : Set (PrivateCocountableExtension X N) := copies {j}
  have hd : IsClopen D := ⟨isClosed_copies (countable_singleton _), isOpen_copies _⟩
  refine ⟨D.piecewise (Sum.inr ∘ toCopy j n₀) (Sum.inl ∘ proj), ?_, ?_⟩
  · refine Continuous.piecewise (fun _ h ↦ ?_)
      (continuous_inr.comp (continuous_toCopy _ _)) (continuous_inl.comp continuous_proj)
    rw [hd.frontier_eq] at h
    exact False.elim h
  rintro (x | n)
  · exact ⟨base x, piecewise_eq_of_notMem D _ _ base_notMem_copies⟩
  refine ⟨copy j n, ?_⟩
  rw [piecewise_eq_of_mem D _ _ (show copy j n ∈ D from copy_mem_copies.mpr rfl), comp_apply,
    toCopy_copy j n₀ n]

/-- All projective covering properties are reflected to the sum. -/
theorem projective_sum (h : Projectively P (PrivateCocountableExtension X N)) :
    Projectively P (X ⊕ N) := by
  obtain ⟨f, hf, hs⟩ := onto_sum (X := X) (N := N)
  exact h.image hf hs

/-- For a Lindelöf base, test on the sum of the base and one copy. -/
theorem projective_iff [LindelofSpace X] (hst : Stable P) :
    Projectively P (PrivateCocountableExtension X N) ↔ Projectively P (X ⊕ N) := by
  refine ⟨projective_sum, fun h Z _ _ _ f hf hs ↦ ?_⟩
  let := metrizableSpaceMetric Z
  let p (j : X × I) : X ⊕ N → Z := f ∘ Sum.elim base (copy j)
  have hp (j) : Continuous (p j) := hf.comp (continuous_base.sumElim (continuous_copy j))
  let j₀ := (Classical.arbitrary X, Classical.arbitrary I)
  refine hst.of_copies h (countable_disagreement hf) (hp j₀) hp ?_ Z id
    continuous_id surjective_id
  intro z
  obtain ⟨x | ⟨j, n⟩, rfl⟩ := hs z
  · exact Or.inl ⟨Sum.inl x, rfl⟩
  by_cases he : f (copy j n) = f (base j.1)
  · exact Or.inl ⟨Sum.inl j.1, he.symm⟩
  exact Or.inr ⟨j, ⟨n, he⟩, Sum.inr n, rfl⟩

/-- For the four countably additive properties the summands can be tested separately. -/
theorem projective_additive [LindelofSpace X] (hst : Stable P) (ha : CountablyAdditive P) :
    Projectively P (PrivateCocountableExtension X N) ↔ Projectively P X ∧ Projectively P N :=
  (projective_iff hst).trans (hst.sum_iff ha)

/-- Functional countability is equivalent to that of both constituents. -/
theorem functionallyCountable_iff [LindelofSpace X] :
    FunctionallyCountable (PrivateCocountableExtension X N) ↔
      FunctionallyCountable X ∧ FunctionallyCountable N := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨f, hf, hs⟩ := onto_sum (X := X) (N := N)
    exact FunctionallyCountable.sum_iff.mp (h.image hf hs)
  have hm := FunctionallyCountable.sum_iff.mpr h
  exact .of_projectivelySigmaCompact_rothberger
    ((projective_iff sigmaCompact_stable).mpr hm.projectivelySigmaCompact)
    ((projective_iff rothberger_stable).mpr hm.projectivelyGamma.rothberger)

end TopologyByExample.PrivateCocountableExtension
