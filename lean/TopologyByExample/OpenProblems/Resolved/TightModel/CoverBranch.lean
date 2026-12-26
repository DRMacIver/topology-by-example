/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.TraceLabels

/-!
# Countable coverage of the generic selection

In the two-step extension the ordinals read from the generic selection
are locally covered by a single bound modulo finitely many points.
This also gives an absolute coverage statement about each bounded
initial segment.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open CoherentTree SouslinPair PPointLimit PartitionTight

namespace BranchLadder

variable (B : BranchLadder V)
  {s t d r i j p q a b x y z w u v e f α β γ δ : ZFSet.{u}}

open TreeTrace

/-- The bound attached to t, as a set of ordinals. -/
def bound (t : ZFSet.{u}) := ZFSet.sep (fun i ↦ ZFSet.pair t i ∈ B.A) (aleph1In V)

/-- Bounds are ground sets. -/
theorem bound_mem (ht : t ∈ B.T) : B.bound t ∈ V := by
  have hv := trans B.tree ht
  have ha := B.graph
  exact sep_mem_of_definable (by zfdef) aleph1In_mem

/-- The witness of a bound can be read on a generic branch. -/
theorem branch_cover (hp : p ∈ B.poset.P) {H : Set ZFSet.{u}}
    (hh : IsGeneric (b3SouslinTreePoset B.T B.tree B.souslin) H) :
    ∃ d ∈ H, ∃ e ∈ b3FinSubsetsIn V (aleph1In V), B.Covered p d e := by
  have ht := B.tree
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hf := b3FinSubsetsIn_mem ho
  have ha := B.graph
  have hx := B.points
  have hv := trans B.poset.P_mem hp
  let P (d : ZFSet.{u}) := ∃ e ∈ b3FinSubsetsIn V (aleph1In V), B.Covered p d e
  have hd : Definable1 V P := by unfold P Covered Match; zfdef
  obtain ⟨d, hg, h, -⟩ := hh.meets_definable_denseBelow hh.one_mem hd (by
    intro s hs _
    obtain ⟨d, hd, hsd, h⟩ := B.small hp _ hs
    refine ⟨d, hd, ?_, h⟩
    change ZFSet.pair d s ∈ ZFSet.sep (fun pr ↦ ∃ x ∈ B.T, ∃ y ∈ B.T,
      pr = ZFSet.pair x y ∧ y ⊆ x) (ZFSet.prod B.T B.T)
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hs⟩, d, hd, s, hs, rfl, hsd⟩)
  exact ⟨d, hg, h⟩

variable {M : CTM.{u}} (C : BranchLadder M.carrier) {G : Set ZFSet.{u}}
  (hg : IsGeneric C.poset G)
  {H : Set ZFSet.{u}}
  (hh : IsGeneric (b3SouslinTreePoset C.T (C.tree_mem hg) (C.souslin_extension hg)) H)

include hh

/-- Every countable subset of the selection in the tree extension
is almost contained in a bound on the branch. -/
theorem cover (ha : a ∈ ((M.extend _ hg).extend _ hh).carrier)
    (hc : IsCountableIn ((M.extend _ hg).extend _ hh).carrier a)
    (hs : a ⊆ traceOf (aleph1In M.carrier) (C.recorded G) H) :
    ∃ t ∈ H, Set.Finite {i | i ∈ a ∧ i ∉ C.bound t} := by
  obtain ⟨Y, hy, hsub, hcy, hlabel⟩ := labels (C.tree_mem hg) (C.souslin_extension hg)
    hh (C.recorded_mem hg) ha hc hs
  obtain ⟨p, hp, hyp⟩ := C.capture hg hy hcy (fun x hx ↦ (C.mem_recorded.mp (hsub hx)).2)
  have hH := restrict_generic (W := (M.extend _ hg).carrier)
    (subset_genericExtension C.poset hg.one_mem)
    C.tree C.souslin hh
  obtain ⟨d, hd, e, he, h⟩ := C.branch_cover (hg.subset hp) hH
  refine ⟨d, hd, ((mem_finSubsetsIn_iff aleph1In_mem).mp he).2.subset ?_⟩
  rintro i ⟨hi, hn⟩
  have hi' := (mem_trace.mp (hs hi)).1
  obtain ⟨s, hs', hsi⟩ := hlabel i hi
  exact (h s (hH.subset hs') i hi' (C.mem_recorded.mp (hsub hsi)).1 (hyp hsi)
    (match_of_mem C.tree C.souslin hH hs' hd)).resolve_right fun hy ↦
      hn (ZFSet.mem_sep.mpr ⟨hi', hy⟩)

/-- Every bounded initial segment is almost contained in an old bound.
The conclusion refers only to membership, the filter and finiteness. -/
theorem initial (hδ : δ ∈ aleph1In M.carrier) :
    ∃ t ∈ H, Set.Finite {i | i ∈ traceOf (aleph1In M.carrier) (C.recorded G) H ∩ δ ∧
      i ∉ C.bound t} := by
  let N := (M.extend _ hg).extend _ hh
  have := N.model
  have := (M.extend _ hg).model
  have hle : M.carrier ⊆ N.carrier :=
    fun _ h ↦ subset_genericExtension _ hh.one_mem (subset_genericExtension C.poset hg.one_mem h)
  have hδ' : δ ∈ aleph1In N.carrier := by
    unfold N
    rw [ccc_aleph1In_eq _ _ (b3SouslinTreePoset_hasCCC _ _ _) hh,
      proper_preserves_aleph1 M C.poset C.proper hg]
    exact hδ
  have ht := trace_mem hh (hle aleph1In_mem)
    (subset_genericExtension _ hh.one_mem (C.recorded_mem hg))
    (W := N.carrier) (genericSet_mem_genericExtension _ hh.toIsFilter)
  have hv := trans aleph1In_mem hδ'
  have ha := inter_mem ht hv
  exact C.cover hg hh ha
    (isCountableIn_of_subset ha hv (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      (isCountableIn_of_mem_aleph1In hδ')) (fun _ h ↦ (ZFSet.mem_inter.mp h).1)

end BranchLadder

end TopologyByExample.Forcing.TreePromises
