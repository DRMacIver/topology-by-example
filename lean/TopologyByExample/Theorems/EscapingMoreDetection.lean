/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingMoreInversion
public import TopologyByExample.Theorems.CompactOpenShifts
public import Mathlib.Topology.Sequences

/-!
# Detecting nonclosed sets of isolated points

In the presence of a convergent sequence of isolated points, the
compact-open group property rules out infinite closed sets of
isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedSequences

open Set Topology Filter Function

variable {Y : Type*} [TopologicalSpace Y] {D : Set Y}

/-- Every nonclosed subset of the given set contains an injective
sequence converging in the ambient space. -/
def Detects (D : Set Y) : Prop :=
  ∀ S ⊆ D, ¬ IsClosed S → ∃ (a : ℕ → Y) (p : Y), Injective a ∧ (∀ n, a n ∈ S) ∧
    Tendsto a atTop (𝓝 p)

theorem Detects.for_dense (hd : Dense D) (ho : ∀ x ∈ D, IsOpen {x})
    (hn : ¬ DiscreteTopology Y) (h : Detects D) :
    ∃ (a : ℕ → Y) (p : Y), Injective a ∧ (∀ n, a n ∈ D) ∧ Tendsto a atTop (𝓝 p) := by
  apply h _ Subset.rfl
  intro hc
  exact hn (discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ho x
    (closure_minimal Subset.rfl hc (hd x)))

variable [T2Space Y]

theorem Detects.sequential [SequentialSpace Y] (D : Set Y) : Detects D := by
  intro S _ hn
  rw [← isSeqClosed_iff_isClosed] at hn
  unfold IsSeqClosed at hn
  push Not at hn
  obtain ⟨a, p, ha, ht, hp⟩ := hn
  have h : (range a).Infinite := fun h ↦
    hp ((range_subset_iff.mpr ha) (h.isClosed.mem_of_tendsto ht
      (Eventually.of_forall fun n ↦ mem_range_self n)))
  let j := h.natEmbedding
  choose k hk using fun n ↦ (j n).property
  have hi : Injective (a ∘ k) := fun i l he ↦ j.injective (Subtype.ext
    (((hk i).symm.trans he).trans (hk l)))
  have hk : Injective k := fun _ _ he ↦ hi (congrArg a he)
  exact ⟨a ∘ k, p, hi, fun _ ↦ ha _, ht.comp hk.nat_tendsto_atTop⟩

theorem compact_of_detection (hd : Dense D) (ho : ∀ x ∈ D, IsOpen {x})
    (hn : ¬ DiscreteTopology Y) (h : Detects D) [CompactOpenHomeoGroup Y] :
    CompactSpace Y := by
  obtain ⟨a, p, hi, ha, ht⟩ := h.for_dense hd ho hn
  refine (compact_open_iff hd ho ?_).mp inferInstance
  intro S hs hS
  apply h S hs
  intro hc
  let j := hS.natEmbedding
  have he := Subtype.val_injective.comp j.injective
  refine CompactOpenShifts.not_compactOpenHomeoGroup hi he (fun n ↦ ho _ (ha n))
    (fun n ↦ ho _ (hs (j n).property)) ht (fun x ↦ ?_) inferInstance
  by_cases hx : x ∈ S
  · exact ⟨{x}, (ho _ (hs hx)).mem_nhds rfl, (finite_singleton x).preimage he.injOn⟩
  exact ⟨Sᶜ, hc.isOpen_compl.mem_nhds hx, finite_empty.subset fun n hn ↦ hn (j n).property⟩

end TopologyByExample.IsolatedSequences
