/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaSupports
public import Mathlib.Topology.Sequences
import TopologyByExample.Theorems.SparseTwin009

/-!
# Compactness in countable sectors

Each countable subset lies in a copy of a countable power. This controls
both compactness of countable closures and sequential compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*} [TopologicalSpace X] {b : A → X}

omit [TopologicalSpace X] in
/-- The image of a countable power under extension by the base. -/
theorem range_fill {C : Set A} (hc : C.Countable) :
    range (fill b hc) = sector b C := by
  ext x
  exact ⟨fun ⟨y, he⟩ ↦ he ▸ fill_mem hc y, fun h ↦ ⟨_, fill_read hc h⟩⟩

theorem compact_sector [CompactSpace X] {C : Set A} (hc : C.Countable) :
    IsCompact (sector b C) := by
  rw [← range_fill hc]
  exact isCompact_range (continuous_fill _ _)

/-- Compact T₁ factors give ω-bounded Σ-products. -/
theorem omegaBounded [CompactSpace X] [T1Space X] (s : Set (sigmaSet b)) (hs : s.Countable) :
    IsCompact (closure s) := by
  obtain ⟨C, hc, he⟩ := countable_support hs
  exact (compact_sector hc).of_isClosed_subset isClosed_closure
    (closure_minimal he (closed_sector _ _))

/-- Sequential compactness lifts through a countable product. -/
theorem seqCompact [SeqCompactSpace X] : SeqCompactSpace (sigmaSet b) := by
  constructor
  intro x _
  obtain ⟨C, hc, hs⟩ := countable_support (countable_range x)
  have := hc.to_subtype
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ read C (x n)
  refine ⟨fill b hc y, mem_univ _, φ, hφ, ?_⟩
  exact (((continuous_fill b hc).tendsto _).comp hy).congr
    fun n ↦ fill_read hc (hs (mem_range_self (φ n)))

theorem seqCompact_iff [Nonempty A] : SeqCompactSpace (sigmaSet b) ↔ SeqCompactSpace X := by
  refine ⟨fun h ↦ ?_, fun _ ↦ seqCompact⟩
  obtain ⟨i⟩ := ‹Nonempty A›
  constructor
  intro x _
  obtain ⟨y, φ, hφ, hy⟩ := SeqCompactSpace.tendsto_subseq fun n ↦ line (base b) i (x n)
  exact ⟨project i y, mem_univ _, φ, hφ,
    (((continuous_project i).tendsto _).comp hy).congr fun _ ↦ project_line ..⟩

/-- The ω-boundedness criterion only needs the factor to be T₁. -/
theorem omegaBounded_iff [T1Space X] [Nonempty A] :
    (∀ s : Set (sigmaSet b), s.Countable → IsCompact (closure s)) ↔
    ∀ s : Set X, s.Countable → IsCompact (closure s) := by
  constructor
  · intro h s hs
    obtain ⟨i⟩ := ‹Nonempty A›
    let u := line (base b) i
    have hk := (h (u '' s) (hs.image u)).image (continuous_project i)
    apply hk.of_isClosed_subset isClosed_closure
    intro x hx
    exact ⟨u x, image_closure_subset_closure_image (continuous_line _ _)
      ⟨x, hx, rfl⟩, project_line ..⟩
  intro h s hs
  obtain ⟨C, hc, he⟩ := countable_support hs
  let K (i : C) := closure (project i.val '' s)
  have hk : IsCompact (univ.pi K) :=
    isCompact_univ_pi fun i ↦ h _ (hs.image (project i.val))
  apply (hk.image (continuous_fill b hc)).of_isClosed_subset isClosed_closure
  intro x hx
  refine ⟨read C x, fun i _ ↦ ?_, fill_read hc (closure_minimal he (closed_sector _ _) hx)⟩
  exact image_closure_subset_closure_image (continuous_project i.val) ⟨x, hx, rfl⟩

end TopologyByExample.HomogeneousSigma
