/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Complexity
public import TopologyByExample.Theorems.BorelGaps.Kernels
public import TopologyByExample.Theorems.AlphaSequenceCodes
public import TopologyByExample.Theorems.AlphaControl.Tail
import all TopologyByExample.Theorems.AlphaAnalyticTests
import all TopologyByExample.Theorems.AlphaControl.Tail
import all TopologyByExample.Theorems.AlphaSequenceCodes

/-!
# Fσδ codes from a generated convergence ideal

Membership of a point in the range of a sequence, or among the
values selected by a set of bits, is open. Finite repetition
conditions only cost a countable intersection of Fσ conditions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open Control MeasureTheory

variable {X : Type*} [TopologicalSpace X] {x : X}
  {Y : Type*} [TopologicalSpace Y]

/-- Testing avoidance has the same upper bound as testing convergence. -/
theorem Generated.avoidance_of_open [FrechetUrysohnSpace X] (h : Generated (limitIdeal x))
    {A : Y → Set X} (ha : ∀ z, IsOpen {u | z ∈ A u}) :
    FSigmaDelta {u | A u ∈ avoidance x} := by
  have he : {u | A u ∈ avoidance x} =
      {u | A u ∈ orth (limitIdeal x)} ∩ ⋂ z : (𝓝 x).ker, {u | z.val ∈ A u}ᶜ := by
    ext u
    rw [mem_inter_iff, mem_iInter]
    exact avoidance_iff_test.trans (and_congr_right fun _ ↦
      ⟨fun hd z hz ↦ disjoint_left.mp hd hz z.property,
       fun hs ↦ disjoint_left.mpr fun y hy hk ↦ hs ⟨y, hk⟩ hy⟩)
  rw [he]
  exact (h.bounds_of_open ha).2.inter (repeat_fSigma (FSigma.of_closed
    (isClosed_iInter fun z ↦ (ha z.val).isClosed_compl)))

omit [TopologicalSpace X] in
/-- The image of the selected indices has open membership for every enumeration. -/
theorem image_open_bits (f : ℕ → X) (z : X) :
    IsOpen {u : ℕ → Bool | z ∈ f '' TallIdeal.decode u} := by
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro u ⟨n, hn, rfl⟩
  exact ⟨_, (fun v hv ↦ ⟨n, hv, rfl⟩),
    (isOpen_discrete ({true} : Set Bool)).preimage
      (show Continuous fun v : ℕ → Bool ↦ v n from continuous_apply n), hn⟩

/-- The bound on positive codes permits any repetitions in the enumeration. -/
theorem Generated.positive (h : Generated (limitIdeal x)) (f : ℕ → X) :
    FSigmaDelta (TallIdeal.codes (convergingFamily x f)) :=
  (h.bounds_of_open (A := fun u ↦ f '' TallIdeal.decode u) (image_open_bits f)).1

/-- Checking convergence of sequences also has the Fσδ bound. -/
theorem Generated.sequences (h : Generated (limitIdeal x)) (f : ℕ → X) :
    FSigmaDelta (convergentSequences x f) := by
  have ho (z : X) : IsOpen {u : ℕ → ℕ | z ∈ range (f ∘ u)} := by
    refine isOpen_iff_forall_mem_open.mpr ?_
    rintro u ⟨n, rfl⟩
    exact ⟨{v | v n = u n}, (fun v hv ↦ ⟨n, congrArg f hv⟩),
      (isOpen_discrete {u n}).preimage
        (show Continuous fun v : ℕ → ℕ ↦ v n from continuous_apply n), rfl⟩
  rw [convergentSequences_eq]
  refine (h.bounds_of_open (A := fun u ↦ range (f ∘ u)) ho).1.inter ?_
  let V (i : ℕ) := {k | f k = f i → ∀ U ∈ 𝓝 x, f i ∈ U}
  refine ⟨fun i ↦ tails (V i), fun i ↦ tails_fSigma _, ?_⟩
  ext u
  rw [mem_iInter]
  rfl

end TopologyByExample.Alpha.Transversal.Separation
