/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Attach
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.OpenProblems.Resolved.AttachDim
import TopologyByExample.Theorems.CoveringDimCountableSum

/-!
# Attaching products along convergent sequences

For compact Hausdorff spaces `B` and `S`, attach to `B` uncountably many copies of the product of a
convergent sequence and `S` over each convergent sequence of `B`. If open sets of the resulting
space contain the points of a convergent sequence of `B`, then for some copy they contain all the
corresponding fibres `S`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Attach

variable (B S : Type) [TopologicalSpace B] [TopologicalSpace S]

/-- The index set: convergent sequences, each repeated uncountably often. -/
abbrev Seqs : Type := {a : (ℕ → B) × B // Tendsto a.1 atTop (𝓝 a.2)} × ℝ

variable {B} in
/-- The map of a convergent sequence. -/
def seqMap (a : (ℕ → B) × B) (z : OnePoint ℕ) : B := z.elim a.2 a.1

variable {B} in
theorem continuous_seqMap {a : (ℕ → B) × B} (ha : Tendsto a.1 atTop (𝓝 a.2)) :
    Continuous (seqMap a) := by
  rw [OnePoint.continuous_iff_from_nat]
  exact ha

/-- The attaching maps. -/
def plankMap (i : Seqs B) (z : OnePoint ℕ × S) : B := seqMap i.1.val z.1

theorem continuous_plankMap (i : Seqs B) : Continuous (plankMap B S i) :=
  (continuous_seqMap i.1.property).comp continuous_fst

/-- The space `B` with the products `OnePoint ℕ × S` attached along convergent sequences. -/
abbrev Plank : Type := Space (plankMap B S)

variable {B S}

/-- If open sets `W n` contain the points `a n`, then some copy of the block over the sequence has
its `n`-th fibre in `W n` for every `n`. -/
theorem exists_copy {a : ℕ → B} {c : B} (ha : Tendsto a atTop (𝓝 c)) {W : ℕ → Set (Plank B S)}
    (hW : ∀ n, IsOpen (W n)) (haW : ∀ n, base (plankMap B S) (a n) ∈ W n) :
    ∃ ξ : ℝ, ∀ (n : ℕ) (y : S),
      block (plankMap B S) (⟨(a, c), ha⟩, ξ) ((n : OnePoint ℕ), y) ∈ W n := by
  choose O E _ haO _ hE using fun n ↦ exists_nhds (hW n) (haW n)
  have h : (⋃ n, (fun i : Seqs B ↦ i.2) '' (E n : Set (Seqs B))).Countable :=
    countable_iUnion fun n ↦ (E n).countable_toSet.image _
  obtain ⟨ξ, hξ⟩ := (ne_univ_iff_exists_notMem _).1 fun h' ↦ not_countable_univ (α := ℝ) (h' ▸ h)
  refine ⟨ξ, fun n y ↦ hE n _ (fun h ↦ hξ (mem_iUnion.2 ⟨n, _, h, rfl⟩)) _ ?_⟩
  exact haO n

section

variable [CompactSpace B] [T2Space B] [CompactSpace S] [T2Space S]

omit [CompactSpace B] in
/-- The limit fibre of a block. -/
theorem isClosedEmbedding_limit (i : Seqs B) :
    IsClosedEmbedding fun y : S ↦ block (plankMap B S) i (OnePoint.infty, y) :=
  (isClosedEmbedding_block (continuous_plankMap B S) i).comp
    (Continuous.isClosedEmbedding (by fun_prop) fun _ _ h ↦ congrArg Prod.snd h)

theorem coveringDimLe_plank {n : ℕ} (hB : TopologyByExample.CoveringDimLe B n)
    (hS : TopologyByExample.CoveringDimLe S n) :
    TopologyByExample.CoveringDimLe (Plank B S) n := by
  refine coveringDimLe (continuous_plankMap B S) hB fun _ ↦ ?_
  have : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  obtain ⟨e, he⟩ := exists_surjective_nat (OnePoint ℕ)
  refine PolishSpaces.coveringDimLe_of_iUnion_isClosed
    (fun k ↦ range fun y : S ↦ (e k, y)) (fun k ↦ ?_) ?_ fun k ↦ ?_
  · exact (isCompact_range (by fun_prop)).isClosed
  · refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨k, hk⟩ := he z.1
    exact mem_iUnion.2 ⟨k, z.2, Prod.ext hk rfl⟩
  · exact PolishSpaces.coveringDimLe_range (Continuous.isClosedEmbedding (by fun_prop)
      fun _ _ h ↦ congrArg Prod.snd h).isEmbedding hS

end

end TopologyByExample.OpenProblems.Resolved.Attach
