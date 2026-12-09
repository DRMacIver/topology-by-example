/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.ConeSpec
public import TopologyByExample.OpenProblems.Solutions.Wallace.FreeTransport

/-!
# The Fraga–Rodrigues topology as an ordered limit topology

Fraga and Rodrigues (arXiv:2608.17317, preprint) build in ZFC a Hausdorff group topology on the
free abelian group `ContinuumIndex →₀ ℤ`, where `ContinuumIndex` is the initial ordinal of `𝔠`
viewed as a well-ordered type. In their Section 5 every injective sequence `s_α` receives a
coordinate `ι(α)` lying strictly above all coordinates occurring in `s_α`, and in Section 8 a
subsequence of `s_α` converges along a free ultrafilter to the basis vector `e_ι(α)`. The ported
interface `SeparationPackage` records the limits but not the support bound; here we recover the
support bound from the concrete construction (`TriangularPreprocess.codedSequence_supportedBelow`)
and package everything as an `OrderedLimitTopology`.

## Main results

* `continuumOrderedLimitTopology`: the ordered limit topology on `ContinuumIndex →₀ ℤ`.
* `exists_lt_iic_countable`: an order fact about the index type used by the catalogue wrappers.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Cardinal

namespace TopologyByExample.Wallace

open TriangularPreprocess

/-- The Fraga–Rodrigues topology on `ContinuumIndex →₀ ℤ`, with its ordered limits. -/
noncomputable def continuumOrderedLimitTopology : OrderedLimitTopology ContinuumIndex where
  topology := continuumFullSeparationPackage.initialTopology
  isTopologicalAddGroup := continuumFullSeparationPackage.initial_isTopologicalAddGroup
  t2Space := continuumFullSeparationPackage.initial_t2Space
  limit := by
    intro s hs
    let C := continuumFullSeparationPackage
    let c : C.Code := C.codeEquiv.symm ⟨s, hs⟩
    have hcoded : (C.codeEquiv c).val = s :=
      congrArg Subtype.val (C.codeEquiv.apply_symm_apply ⟨s, hs⟩)
    refine ⟨C.subsequence c, C.ultrafilter c, C.codeIndex c, C.subsequence_strictMono c,
      C.ultrafilter_free c, ?_, ?_⟩
    · rw [← hcoded]
      exact C.prepared_tendsto_basis c
    · intro n j hj
      rw [← hcoded] at hj
      exact codedSequence_supportedBelow c n j hj
  eventually_eq := continuumFullSeparationPackage.initial_onlyEventuallyConstantConvergentSequences

/-- The index type has two elements `j < i₀` with only countably many elements below `i₀`:
take the least element and the least element above it. -/
theorem exists_lt_iic_countable :
    ∃ j i₀ : ContinuumIndex, j < i₀ ∧ (Set.Iic i₀).Countable := by
  have := continuumIndex_infinite
  obtain ⟨j, hj⟩ : ∃ j : ContinuumIndex, ∀ x, j ≤ x :=
    ⟨wellFounded_lt.min Set.univ Set.univ_nonempty,
      fun x => not_lt.mp (wellFounded_lt.not_lt_min _ (Set.mem_univ x))⟩
  have hne : {x : ContinuumIndex | j < x}.Nonempty := by
    obtain ⟨x, hx⟩ := exists_ne j
    exact ⟨x, lt_of_le_of_ne (hj x) (Ne.symm hx)⟩
  obtain ⟨i₀, hi₀, hmin⟩ : ∃ i₀ : ContinuumIndex, j < i₀ ∧ ∀ x, j < x → ¬ x < i₀ :=
    ⟨wellFounded_lt.min _ hne, wellFounded_lt.min_mem _ hne,
      fun x hx => wellFounded_lt.not_lt_min _ hx⟩
  refine ⟨j, i₀, hi₀, (Set.toFinite ({j, i₀} : Set ContinuumIndex)).countable.mono ?_⟩
  intro x hx
  rcases (Set.mem_Iic.mp hx).lt_or_eq with hlt | heq
  · left
    by_contra hxj
    exact hmin x (lt_of_le_of_ne (hj x) (Ne.symm hxj)) hlt
  · right
    exact heq

end TopologyByExample.Wallace
