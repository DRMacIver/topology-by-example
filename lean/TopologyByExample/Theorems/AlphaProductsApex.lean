/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsMatrices
public import TopologyByExample.Theorems.AlphaProductsClosed
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.ExtensionTransfers
import all TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# One nonisolated point suffices for failure of α₄ in a square

Identify the corners of the two matrices. The two closed subspaces retain
their incompatible selections, and the closed cover theorem gives α₄ on
their union.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology Set Function
open scoped Cardinal

namespace TopologyByExample.Alpha.Crossed

open WedgeAt CardinalCharacteristics

variable (p : Pair)

/-- The two matrices with their corners identified. -/
abbrev Joined := WedgeAt (Side p false) (Side p true) (cell p false 0 0) (cell p true 0 0)

/-- Two countable matrices cover the space. -/
theorem countable_joined : Countable (Joined p) := by
  rw [← countable_univ_iff, ← WedgeAt.range_inl_union_range_inr]
  exact (countable_range _).union (countable_range _)

/-- Every point is closed. -/
theorem t1_joined : T1Space (Joined p) := by
  have := t1 p false
  have := t1 p true
  exact (WedgeAt.t1Space_iff isClosed_singleton isClosed_singleton).mpr ⟨t1 p false, t1 p true⟩

/-- The common corner is the only nonisolated point. -/
theorem almostDiscrete_joined : AlmostDiscreteSpace (Joined p) := by
  refine ⟨glue, fun ho ↦ ?_, ?_⟩
  · have hv := (WedgeAt.isOpen_iff _).mp ho |>.1
    have hf := hv inl_base _ (p.rows false 1)
    apply TopologyByExample.Alpha.Matrix.row_infinite 1
    apply hf.subset
    intro z hz
    refine ⟨hz, fun he ↦ Nat.one_ne_zero ?_⟩
    have he' : z = (0, 0) := inl_injective ((mem_singleton_iff.mp he).trans inl_base.symm)
    exact (show z.1 = 1 from hz).symm.trans (congrArg Prod.fst he')
  rintro (_ | a | b) hn
  · exact (hn rfl).elim
  · have ho : IsOpen ({a.val} : Set (Side p false)) := fun h ↦ (a.property (Eq.symm h)).elim
    have he : (inl a.val : Joined p) = left a := inl_of_ne a.property
    rw [← he, ← image_singleton]
    exact isOpen_image_inl_of_notMem ho (fun h ↦ a.property (Eq.symm h))
  have ho : IsOpen ({b.val} : Set (Side p true)) := fun h ↦ (b.property (Eq.symm h)).elim
  have he : (inr b.val : Joined p) = right b := inr_of_ne b.property
  rw [← he, ← image_singleton]
  exact isOpen_image_inr_of_notMem ho (fun h ↦ b.property (Eq.symm h))

/-- Every closure point is witnessed inside one of the two matrices. -/
theorem frechet_joined : FrechetUrysohnSpace (Joined p) := by
  have := t1 p false
  have := t1 p true
  constructor
  intro A z hz
  rw [CompactHausdorff.wedgeAt_closure_eq isClosed_singleton isClosed_singleton] at hz
  rcases hz with ⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩
  · obtain ⟨u, hu, ht⟩ := (frechet p false).closure_subset_seqClosure _ hx
    exact ⟨inl ∘ u, hu, WedgeAt.continuous_inl.continuousAt.tendsto.comp ht⟩
  obtain ⟨u, hu, ht⟩ := (frechet p true).closure_subset_seqClosure _ hy
  exact ⟨inr ∘ u, hu, WedgeAt.continuous_inr.continuousAt.tendsto.comp ht⟩

/-- The union of the two matrices has α₄. -/
theorem four_joined : Space .four (Joined p) := by
  have := t1 p false
  have := t1 p true
  exact (wedgeAt_iff (.inr (.inr rfl)) isClosed_singleton isClosed_singleton).mpr
    ⟨four p false, four p true⟩

/-- A copy of the first matrix already witnesses failure of α₃. -/
theorem not_three_joined : ¬Space .three (Joined p) := by
  have := t1 p true
  intro h
  exact not_three p false (of_embedding
    (isClosedEmbedding_inl (x₀ := (cell p false 0 0))
      (isClosed_singleton (x := (cell p true 0 0)))).isEmbedding)

/-- The product of the two different matrices embeds in the square. -/
theorem not_four_joined_square : ¬Space .four (Joined p × Joined p) := by
  have := t1 p false
  have := t1 p true
  intro h
  have hl : IsEmbedding (inl : Side p false → Joined p) :=
    (isClosedEmbedding_inl isClosed_singleton).isEmbedding
  have hr : IsEmbedding (inr : Side p true → Joined p) :=
    (isClosedEmbedding_inr isClosed_singleton).isEmbedding
  exact not_four_product p (of_embedding (hl.prodMap hr))

/-- The square already obstructs α₄ in the countable power. -/
theorem not_four_joined_power : ¬Space .four (ℕ → Joined p) :=
  not_four_power_of_square (not_four_joined_square p)

/-- The square contains a closed product that fails sequentiality. -/
theorem not_sequential_joined_square : ¬SequentialSpace (Joined p × Joined p) := by
  have := t1 p false
  have := t1 p true
  intro h
  have hl : IsClosedEmbedding (inl : Side p false → Joined p) :=
    isClosedEmbedding_inl isClosed_singleton
  have hr : IsClosedEmbedding (inr : Side p true → Joined p) :=
    isClosedEmbedding_inr isClosed_singleton
  exact not_sequential_product p (PointExtension.sequential_closed (hl.prodMap hr))

/-- The projection onto the first two coordinates is a quotient map. -/
theorem not_sequential_joined_power : ¬SequentialSpace (ℕ → Joined p) := by
  intro h
  let f (z : Joined p × Joined p) (n : ℕ) := if n = 0 then z.1 else z.2
  have hc : Continuous f := continuous_pi fun n ↦ by
    by_cases hn : n = 0
    · simpa only [f, ite_eq_left hn] using
        (continuous_fst : Continuous (Prod.fst : Joined p × Joined p → Joined p))
    simpa only [f, ite_eq_right hn] using
      (continuous_snd : Continuous (Prod.snd : Joined p × Joined p → Joined p))
  exact not_sequential_joined_square p
    (IsQuotientMap.of_comp hc ((continuous_apply 0).prodMk (continuous_apply 1))
      IsQuotientMap.id).sequentialSpace

/-- Under 𝔟 = 𝔠 the square and countable power of a countable Fréchet–Urysohn
T₁ space with just one nonisolated point can both lose α₄ and sequentiality. -/
theorem one_corner (h : boundingNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ T1Space X ∧ AlmostDiscreteSpace X ∧
      FrechetUrysohnSpace X ∧ Space .four X ∧ ¬Space .four (X × X) ∧ ¬Space .four (ℕ → X) ∧
      ¬SequentialSpace (X × X) ∧ ¬SequentialSpace (ℕ → X) := by
  obtain ⟨q⟩ := exists_pair h
  exact ⟨Joined q, inferInstance, countable_joined q, t1_joined q, almostDiscrete_joined q,
    frechet_joined q, four_joined q, not_four_joined_square q, not_four_joined_power q,
    not_sequential_joined_square q, not_sequential_joined_power q⟩

end TopologyByExample.Alpha.Crossed
