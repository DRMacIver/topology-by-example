/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedContinuum
import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.Baire.Lemmas

/-!
# A nowhere locally compact Polish subspace retaining every finite stage

Every nonempty open set in a marked tree contains a mark. A child piece meets the
open set at this mark, so the open set contains a mark of that child. Iterating gives
marks on pieces of arbitrarily large index. Thus all finite stages are nowhere dense.

The Baire theorem gives a dense set outside all finite stages. Delete a countable
dense subset of it. The remaining space is Polish and still dense, as it contains
all the finite stages. It has no compact neighbourhoods since any compact set in
the remainder is closed in the ambient tree and misses the deleted dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RigidPseudoArcTree.Marking

open Schedule (parent parent_lt)

variable {P : Type*} [TopologicalSpace P] (s : Marking P)

private theorem later_mark {U : Set s.Tree} (ho : IsOpen U) (hu : U.Nonempty) (N : ℕ) :
    ∃ i k, N ≤ i ∧ s.point i k ∈ U := by
  induction N with
  | zero =>
    obtain ⟨⟨i, k⟩, h⟩ := s.dense_points.exists_mem_open ho hu
    exact ⟨i, k, Nat.zero_le _, h⟩
  | succ N ih =>
    obtain ⟨i, k, hi, h⟩ := ih
    obtain ⟨j, hj, hji, hjk⟩ := Schedule.childEquiv i k 0
    have he : stagePiece parent_lt s.base s.label j s.base = s.point i k :=
      (s.attaches_iff hj).mpr ((Schedule.stagePieceBase_eq_mark_iff hj).mpr ⟨hji, hjk⟩)
    have hl : i < j := hji ▸ parent_lt j hj
    have hv := ho.preimage (continuous_stagePiece (o := s.base) (attachment := s.label)
      parent_lt j)
    obtain ⟨l, hmem⟩ := s.dense.exists_mem_open hv
      ⟨s.base, by rwa [mem_preimage, he]⟩
    exact ⟨j, l, Nat.succ_le_of_lt (hi.trans_lt hl), hmem⟩

/-- Every open set meets the complement of each finite stage. -/
theorem dense_compl_finiteStage (N : ℕ) : Dense (finiteStage N : Set s.Tree)ᶜ := by
  rw [dense_iff_inter_open]
  intro U ho hu
  obtain ⟨i, k, hi, h⟩ := s.later_mark ho hu N
  refine ⟨s.point i k, h, fun hstage ↦ s.ne k ?_⟩
  exact (stagePiece_self parent_lt i (s.marks k)).symm.trans (hstage i hi)

private theorem nowhere_of_dense_compl {X : Type*} [TopologicalSpace X] [T2Space X]
    {D : Set X} (hd : Dense D) (hc : Dense Dᶜ) : NowhereLocallyCompactSpace ↥Dᶜ := by
  refine ⟨fun K hK ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_⟩
  obtain ⟨U, ho, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
  have hsub : U ∩ Dᶜ ⊆ Subtype.val '' K := by
    rintro y ⟨hy, hy'⟩
    refine ⟨⟨y, hy'⟩, interior_subset ?_, rfl⟩
    rw [← he]
    exact hy
  have hu := (hc.open_subset_closure_inter ho).trans
    (closure_minimal hsub (hK.image continuous_subtypeVal).isClosed)
  rw [← he] at hx
  obtain ⟨y, hy, hyu⟩ := hd.exists_mem_open ho ⟨x.val, hx⟩
  obtain ⟨z, _, rfl⟩ := hu hyu
  exact z.property hy

/-- There is a nowhere locally compact Polish subspace containing every finite piece. -/
theorem exists_pruned [PolishSpace P] :
    ∃ S : Set s.Tree, (∀ n, finiteStage n ⊆ S) ∧ PolishSpace S ∧
      NowhereLocallyCompactSpace S ∧ Sᶜ.Countable ∧ Dense Sᶜ := by
  let : PolishSpace s.Tree := polishSpace_attached _ _ _
  have hd : Dense (⋂ n, (finiteStage n : Set s.Tree)ᶜ) :=
    dense_iInter_of_isOpen (fun n ↦ (isClosed_finiteStage n).isOpen_compl)
      s.dense_compl_finiteStage
  obtain ⟨D, hD, hc, hDense⟩ := hd.exists_countable_dense_subset
  have hst (n : ℕ) : finiteStage n ⊆ Dᶜ :=
    fun _ hx h ↦ mem_iInter.mp (hD h) n hx
  have hkeep : Dense Dᶜ := (dense_finiteStages parent_lt).mono (iUnion_subset hst)
  exact ⟨Dᶜ, hst, hc.isGδ_compl.polishSpace, nowhere_of_dense_compl hDense hkeep,
    by simpa using hc, by simpa using hDense⟩

end TopologyByExample.RigidPseudoArcTree.Marking
