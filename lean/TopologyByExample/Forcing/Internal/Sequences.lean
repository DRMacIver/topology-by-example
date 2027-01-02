/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Subspace
public import TopologyByExample.Forcing.Internal.Compacta.Tail
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Sequences in a space of the model

A sequence is a graph *in the model*. Its range and its restriction of
codomain are internal. A subsequence is witnessed by an internal infinite
set of indices. Passing to the closure of the range keeps the graph and
the indices unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M]

namespace Space

/-- An internal sequence of points. -/
structure Sequence (S : Space M) where
  /-- The graph, with domain ω. -/
  graph : ZFSet.{u}
  /-- The graph belongs to the model. -/
  mem : graph ∈ M
  /-- Each index has exactly one value, in the space. -/
  func : ZFSet.IsFunc ZFSet.omega S.carrier graph

namespace Sequence

variable {S : Space M} (f : S.Sequence)

/-- An internal sequence viewed as a sequence of ambient points. -/
def atNat (n : ℕ) : S.Point := ⟨apply f.graph (zfNat n), apply_mem_codomain f.func
  (zfNat_mem_omega n)⟩

/-- Pass to the function space used by the formulas. -/
theorem mem_funs : f.graph ∈ funsIn M ZFSet.omega S.carrier :=
  (mem_funsIn omega_mem S.carrier_mem).mpr ⟨f.mem, f.func⟩

/-- The range is a countable internal subset. -/
def range : S.Part := ⟨ran f.graph, ran_mem f.mem, ran_subset_of_isFunc f.func⟩

theorem countable_range : f.range.Countable :=
  isCountableIn_ran_of_isFunc_omega f.mem f.func

/-- Every term belongs to the range. -/
theorem mem_range {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    apply f.graph n ∈ f.range.val := apply_mem_ran_of_isFunc f.func hn

theorem mem_range_iff {x : ZFSet.{u}} :
    x ∈ f.range.val ↔ ∃ n ∈ ZFSet.omega, x = apply f.graph n := by
  rw [range, mem_ran_iff (isFunction_of_isFunc f.func), dom_eq_of_isFunc f.func]

/-- Regard the same sequence as a sequence in a smaller space. -/
def restrict (Y : S.Part) (h : f.range ⊆ Y) : Y.subspace.Sequence where
  graph := f.graph
  mem := f.mem
  func := by
    have hr := (isFunction_of_isFunc f.func).isFunc_dom_ran
    rw [dom_eq_of_isFunc f.func] at hr
    exact isFunc_mono hr h

/-- The subsequence and its limit are both witnessed in the model. -/
def HasConvergentSubsequence : Prop :=
  ∃ A ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega A ∧
    ∃ y ∈ S.carrier, ConvergesAlong S.opens f.graph A y

/-- A convergent subsequence in a subspace works in the entire space. -/
theorem of_restrict {Y : S.Part} {hs : f.range ⊆ Y}
    (h : (f.restrict Y hs).HasConvergentSubsequence) : f.HasConvergentSubsequence := by
  obtain ⟨A, ha, hi, y, hy, hc⟩ := h
  exact ⟨A, ha, hi, y, Y.subset hy, Y.converges_of_subspace hy hc⟩

end Sequence

/-- Work with bundled sequences instead of repeating the function-space side conditions. -/
theorem seqCompact_iff {S : Space M} :
    SeqCompact M S.carrier S.opens ↔ ∀ f : S.Sequence, f.HasConvergentSubsequence := by
  refine ⟨fun h f ↦ h _ f.mem_funs, fun h f hf ↦ ?_⟩
  obtain ⟨hm, hf⟩ := (mem_funsIn omega_mem S.carrier_mem).mp hf
  exact h ⟨f, hm, hf⟩

/-- Sequential compactness can be tested on closures of countable sets. -/
theorem seqCompact_of_closures {S : Space M}
    (h : ∀ D : S.Part, D.Countable → SeqCompact M D.closure.val D.closure.traces) :
    SeqCompact M S.carrier S.opens := by
  refine seqCompact_iff.mpr fun f ↦ ?_
  have hc : SeqCompact M f.range.closure.subspace.carrier f.range.closure.subspace.opens :=
    h f.range f.countable_range
  exact f.of_restrict (seqCompact_iff.mp hc (f.restrict _ f.range.subset_closure))

end Space

end TopologyByExample.Forcing.Internal
