/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterWords.Patterns
public import TopologyByExample.OpenProblems.Resolved.FilterWords.WordTests

/-!
# The direct limit property over countable P-filter spaces

If the traces of a set on all word balls are closed, each group expression
pulls the set back to a closed set. Preserve all these closed conditions
on compact tests at once by a single diagonalization in the filter. The
tests define a group topology coarser than the Markov topology, giving
the required closedness. The sparse filter provides a countable example
whose space of letters fails to be a k-space.

Sipacheva proved that the direct limit property holds over the space of a filter on ω
exactly when the filter is a P-filter. The theorem `direct_limit` is one direction of
this result.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.FilterWords

open TopologicalSpace

open PointFilterSpace SparseBlocks ArhangelskiiTkachenkoGroups2 FreeTopGroup

/-- The word balls determine the Markov topology on the free group of a
countable one-point extension defined by a free P-filter. -/
theorem direct_limit {I : Type} [Countable I] {l : Filter I} (hl : l ≤ cofinite)
    (hd : Diagonal l) : HasDirectLimitProperty (ι : Pt l → FreeTopGroup (Pt l)) := by
  have : Countable (Pt l) := inferInstanceAs (Countable (Option I))
  intro S hs
  let U (w : Expression (Pt l)) := eval w ⁻¹' Sᶜ
  have ho (w) : IsOpen (U w) := by
    obtain ⟨n, hn⟩ := eval_bounded w
    exact ((hs n).preimage ((continuous_eval w).subtype_mk hn)).isOpen_compl
  obtain ⟨A, ha, ho'⟩ := preserve hd U ho
  apply isOpen_compl_iff.mp
  have ht : IsOpen[wordTop l A] Sᶜ := by
    simp only [isOpen_iSup_iff, isOpen_coinduced]
    exact ho'
  exact free_le_word ha hl _ ht

private theorem witness :
    ∃ (X G : Type) (_ : TopologicalSpace X) (_ : Group G) (_ : TopologicalSpace G)
      (ι : X → G), T35Space X ∧ SigmaCompactSpace X ∧ IsCosmicSpace X ∧
        ¬ IsKOmegaSpace X ∧ IsMarkovFreeTopGroup X G ι ∧ HasDirectLimitProperty ι := by
  let X := Pt sparse
  have : Countable X := inferInstanceAs (Countable (Option Idx))
  have ht : T35Space X := t35Space KOmega.sparse_le_cofinite
  obtain ⟨hg, ht', hi, hl⟩ := FreeTopGroup.markov.{0, 0} (X := X)
  refine ⟨X, FreeTopGroup X, inferInstance, inferInstance, inferInstance, ι, ht, ?_, ?_, not_ko,
    ⟨hg, ht', hi.isEmbedding, fun H _ _ hH _ ↦ @hl H _ _ hH⟩,
    direct_limit KOmega.sparse_le_cofinite diagonal_sparse⟩
  · have : Nonempty X := ⟨infty⟩
    obtain ⟨e, he⟩ := exists_surjective_nat X
    exact ⟨fun n ↦ {e n}, fun _ ↦ isCompact_singleton, eq_univ_of_forall fun x ↦ by
      obtain ⟨n,rfl⟩ := he x
      exact mem_iUnion.mpr ⟨n,rfl⟩⟩
  exact ⟨inferInstance, inferInstance, range (fun x : X ↦ {x}), countable_range _,
    fun _ _ x hx ↦ ⟨{x}, mem_range_self x, rfl, singleton_subset_iff.mpr hx⟩⟩

/-- TBE-OP-1528 has a countable witness in ZFC. -/
theorem op1528 : SigmaCompactNonKOmegaFreeGroupDirectLimitZFC := by
  obtain ⟨X,G,t,g,u,i,ht,hc,_,hn,hf,hd⟩ := witness
  exact ⟨X,G,t,g,u,i,ht,hc,hn,hf,hd⟩

/-- The same countable witness answers TBE-OP-1937 in ZFC. -/
theorem op1937 : CosmicNonKOmegaFreeGroupDirectLimitZFC := by
  obtain ⟨X,G,t,g,u,i,ht,_,hc,hn,hf,hd⟩ := witness
  exact ⟨X,G,t,g,u,i,ht,hc,hn,hf,hd⟩

end TopologyByExample.OpenProblems.Resolved.FilterWords
