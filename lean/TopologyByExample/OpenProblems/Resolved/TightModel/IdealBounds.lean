/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.CoverBranch
public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealSyntax
public import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Lifting homogeneous selections across later forcing

If every bounded initial segment of the recorded selection is
almost covered by a member of the final ideal, every countable
subset belongs to that ideal. The countable set itself can be new.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel StationaryIdeal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A B J S E : ZFSet.{u}}

/-- Every internally countable set of countable ordinals is bounded. -/
theorem countable_cut (ha : A ∈ V) (hc : IsCountableIn V A) (hs : A ⊆ aleph1In V) :
    ∃ δ ∈ aleph1In V, A ⊆ δ := by
  obtain ⟨δ, hδ, h⟩ := exists_countable_bound ha hc (R := fun x y ↦ x = y)
    (by zfdef) fun _ hx ↦ ⟨_, hs hx, rfl⟩
  refine ⟨δ, hδ, fun x hx ↦ ?_⟩
  obtain ⟨_, hy, rfl⟩ := h x hx
  exact hy

/-- A set from the domain almost contained in an ideal member belongs to the ideal. -/
theorem of_almost (hj : J ∈ V) (h : IdealAt V ZFSet.omega S J) (ha : A ∈ V)
    (hs : A ⊆ S) (hb : B ∈ J) (hf : Set.Finite {i | i ∈ A ∧ i ∉ B}) : A ∈ J := by
  have hv := trans hj hb
  let F := ZFSet.sep (fun i ↦ i ∉ B) A
  have hm : F ∈ V := sep_mem_of_definable (by zfdef) ha
  have hF := h.2.1 F hm (fun _ hi ↦ hs (ZFSet.mem_sep.mp hi).1)
    ((finite_iff V F).mpr (CohenSymmetry.finite_in hm
      (hf.subset fun _ hi ↦ ZFSet.mem_sep.mp hi)))
  obtain ⟨C, hC, hbc, hfc⟩ := h.2.2.2.1 _ hb _ hF
  apply h.2.2.1 _ hC _ ha
  intro i hi
  by_cases hib : i ∈ B
  · exact hbc hib
  exact hfc (ZFSet.mem_sep.mpr ⟨hi, hib⟩)

/-- A stationary subset whose initial segments are almost covered
witnesses the positive alternative of the stationary ideal dichotomy. -/
theorem positive_outcome (hj : J ∈ V) (h : IdealAt V ZFSet.omega S J)
    (he : E ∈ V) (hs : E ⊆ S) (hst : IsStationaryIn V E)
    (hc : ∀ δ ∈ aleph1In V, ∃ B ∈ J, Set.Finite {i | i ∈ E ∩ δ ∧ i ∉ B}) :
    Outcome V ZFSet.omega (aleph1In V) S J := by
  refine .inl ⟨E, he, hs, hst, fun A ha hae hcount ↦ ?_⟩
  obtain ⟨δ, hδ, had⟩ := countable_cut ha hcount (fun _ hi ↦ hst.1 (hae hi))
  obtain ⟨B, hb, hf⟩ := hc δ hδ
  apply of_almost hj h ha (fun _ hi ↦ hs (hae hi)) hb
  exact hf.subset fun _ hi ↦ ⟨ZFSet.mem_inter.mpr ⟨hae hi.1, had hi.1⟩, hi.2⟩

open TreeTrace

namespace BranchLadder

variable {M : CTM.{u}} (C : BranchLadder M.carrier) {G : Set ZFSet.{u}}
  (hg : IsGeneric C.poset G)
  {N : CTM.{u}} (hsub : (M.extend _ hg).carrier ⊆ N.carrier)
  (he : aleph1In N.carrier = aleph1In M.carrier)
  (hT : IsBinarySouslinTreeIn N.carrier C.T) {H : Set ZFSet.{u}}
  (hh : IsGeneric (b3SouslinTreePoset C.T (hsub (C.tree_mem hg)) hT) H)

include hh he

/-- The selected relation solves any final ideal on the branch domain
containing the assigned bounds, provided the possibilities stay stationary. -/
theorem solves (hf : Frequent N.carrier C.T (C.recorded G) ∅)
    (hj : J ∈ (N.extend _ hh).carrier) (h : IdealAt (N.extend _ hh).carrier ZFSet.omega S J)
    (hx : traceOf (aleph1In M.carrier) C.X H ⊆ S) (hb : ∀ t ∈ H, C.bound t ∈ J) :
    Outcome (N.extend _ hh).carrier ZFSet.omega (aleph1In (N.extend _ hh).carrier) S J := by
  have := (N.extend _ hh).model
  have h1 := (ccc_aleph1In_eq N _ (b3SouslinTreePoset_hasCCC _ _ _) hh).trans he
  have hr := hsub (C.recorded_mem hg)
  have hst := TreeTrace.stationary (hsub (C.tree_mem hg)) hT hh hr hh.one_mem hf
  rw [he] at hst
  have hv := trace_mem hh (W := (N.extend _ hh).carrier)
    (show aleph1In M.carrier ∈ (N.extend _ hh).carrier by rw [← h1]; exact aleph1In_mem)
    (subset_genericExtension _ hh.one_mem hr) (genericSet_mem_genericExtension _ hh.toIsFilter)
  refine positive_outcome hj h hv ?_ hst ?_
  · intro i hi
    obtain ⟨hi, s, hs, hsi⟩ := mem_trace.mp hi
    exact hx (mem_trace.mpr ⟨hi, s, hs, (C.mem_recorded.mp hsi).1⟩)
  intro δ hδ
  rw [h1] at hδ
  obtain ⟨t, ht, hcov⟩ := C.initial hg
    (restrict_generic hsub (C.tree_mem hg) (C.souslin_extension hg) hh) hδ
  exact ⟨_, hb t ht, hcov⟩

end BranchLadder

end TopologyByExample.Forcing.TreePromises
