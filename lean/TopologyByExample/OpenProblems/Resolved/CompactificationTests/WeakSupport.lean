/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompactificationTests.WeakTrace
public import TopologyByExample.OpenProblems.Resolved.CompactificationTests.SparseTests
public import Mathlib.Topology.UrysohnsLemma

/-!
# No compactification with perfect pointwise function space

Take a weak P-point of the Stone–Čech remainder of a countable discrete
space and adjoin it to that space. In every Hausdorff compactification,
the functions that vanish off the original sequence form a closed set
which is not a countable intersection of open sets. Indeed, inside any
such intersection containing them, one can support a function near the
weak P-point, avoiding the countably many tests in the remainder but
nonzero at another point of the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CompactificationTests

open QagtPartQ2

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {p : StoneCechRemainder} {e : ℕ → K} {a : K}

theorem Trace.other_point (h : Trace p e a) {V : Set K} (hv : V ∈ 𝓝 a) :
    ∃ x ∈ V, x ∉ range e ∧ x ≠ a := by
  obtain ⟨C, hn, hc, hs⟩ := exists_mem_nhds_isClosed_subset hv
  obtain ⟨q, hq, hne⟩ := StoneCechRemainder.exists_ne_mem_basic p
    (A := e ⁻¹' C) (h.tends hn)
  obtain ⟨x, hx, ht⟩ := hc.isCompact.ultrafilter_le_nhds' (q.val.map e) hq
  have ht' : Tendsto e q.val (𝓝 x) := ht
  refine ⟨x, hs hx, ?_, ?_⟩
  · rintro ⟨n, rfl⟩
    have hm : e ⁻¹' {e n} ∈ q.val := ht' ((h.isolated n).mem_nhds (mem_singleton _))
    exact StoneCechRemainder.notMem_of_finite q
      ((finite_singleton (e n)).preimage h.inj.injOn) hm
  · rintro rfl
    refine hne (Subtype.ext (Ultrafilter.eq_of_le ?_))
    intro A hA
    obtain ⟨W, ho, hw, hW⟩ := h.lift A hA
    exact mem_of_superset (ht' (ho.mem_nhds hw)) hW

theorem Trace.not_isGδ (h : Trace p e a) (hp : SpecialPoints.IsWeakPPoint p) :
    ¬ IsGδ (vanish e) := by
  intro hg
  obtain ⟨S, hs, Q, hq, ht⟩ := countable_tests p.val h.inj h.isolated hg
  obtain ⟨V, hv, ha, hS, hQ⟩ := h.avoid hp hq hs
  obtain ⟨x, hx, he, hne⟩ := h.other_point (hv.mem_nhds ha)
  obtain ⟨f, h0, h1, hf⟩ := exists_continuous_zero_one_of_isClosed
    (hv.sdiff (isClosed_singleton (x := a))).isClosed_compl
    (isClosed_singleton (x := x))
    (disjoint_singleton_right.mpr (notMem_compl_iff.mpr ⟨hx, hne⟩))
  have hmem : (⟨f, f.continuous⟩ : CpSpace K) ∈ vanish e := by
    refine ht _ hf (fun j hj ↦ h0 (fun h ↦ hj (hS h.1))) ?_
    intro q hq hne
    exact h0 (fun h ↦ hQ q hq hne h.2 h.1)
  exact one_ne_zero ((h1 (mem_singleton x)).symm.trans (hmem x he))

theorem no_perfect {ι : domain p → K} (hi : IsEmbedding ι) (hd : Dense (range ι))
    (hp : SpecialPoints.IsWeakPPoint p) : ¬ IsPerfectTopSpace (CpSpace K) := by
  obtain ⟨e, a, h⟩ := trace_of_embedding hi hd
  exact fun hperf ↦ h.not_isGδ hp (hperf _ (closed_vanish e))

end TopologyByExample.OpenProblems.Resolved.CompactificationTests
