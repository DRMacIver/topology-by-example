/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Subsequence
public import TopologyByExample.Forcing.Internal.Compacta.Cluster

/-!
# Sequences in closed subspaces

An ambient subsequential limit of points of a closed subspace is a limit in that
subspace. For sequences escaping every point of the closure of a range, any closed
condition eventually satisfied on the original sequence is again eventually satisfied.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

namespace Space

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
    {A : S.Part} {d : S.Sequence} {f : A.subspace.Sequence} {a y : ZFSet.{u}}

/-- Keep the graph of a sequence in a subspace and enlarge its codomain. -/
def Part.lift (A : S.Part) (f : A.subspace.Sequence) : S.Sequence :=
  ⟨f.graph, f.mem, isFunc_mono f.func A.subset⟩

/-- Ambient convergence to a point of a subspace implies convergence there. -/
theorem Part.converges_in_subspace (A : S.Part) (f : A.subspace.Sequence)
    (ha : a ⊆ ZFSet.omega) (h : ConvergesAlong S.opens f.graph a y) :
    ConvergesAlong A.traces f.graph a y := by
  intro V hv hy
  obtain ⟨U, hu, rfl⟩ := A.mem_traces.mp hv
  obtain ⟨k, hk, hk'⟩ := h _ hu (ZFSet.mem_inter.mp hy).1
  exact ⟨k, hk, fun n hn hkn ↦ ZFSet.mem_inter.mpr
    ⟨hk' n hn hkn, apply_mem_codomain f.func (ha hn)⟩⟩

/-- Every limit of a subsequence of points of a closed set remains in that set. -/
theorem Part.IsClosed.mem_of_converges (hc : A.IsClosed) (f : A.subspace.Sequence)
    (ha : IsInfiniteSubOmega a) (hy : y ∈ S.carrier) (h : ConvergesAlong S.opens f.graph a y) :
    y ∈ A.val := by
  by_contra hn
  obtain ⟨k, hk, hk'⟩ := h _ hc (ZFSet.mem_sdiff.mpr ⟨hy, hn⟩)
  obtain ⟨n, hn, hkn⟩ := ha.2 k hk
  exact (ZFSet.mem_sdiff.mp (hk' n hn hkn)).2 (apply_mem_codomain f.func (ha.1 hn))

/-- Convergent subsequences may be sought in the ambient space of a closed subspace. -/
theorem Part.IsClosed.of_lift (hc : A.IsClosed)
    (h : (A.lift f).HasConvergentSubsequence) : f.HasConvergentSubsequence := by
  obtain ⟨a, ha, hi, y, hy, h⟩ := h
  exact ⟨a, ha, hi, y, hc.mem_of_converges f hi hy h, A.converges_in_subspace f hi.1 h⟩

/-- A local condition satisfied on a tail transfers to any sequence escaping each
point in the closure. The neighbourhood implication expresses closedness of the
condition, without requiring a code for the whole set on which it holds. -/
theorem Sequence.Escapes.onTail_of_closure {x : d.range.closure.subspace.Sequence}
    (he : x.Escapes) (hh : Hausdorff S.carrier S.opens) {P : ZFSet.{u} → Prop}
    (hp : OnTail ZFSet.omega fun n ↦ P (apply d.graph n))
    (hl : ∀ y ∈ S.carrier, ∃ U ∈ S.opens, y ∈ U ∧ ∀ z ∈ U, P z → P y) :
    OnTail ZFSet.omega fun n ↦ P (apply x.graph n) := by
  obtain ⟨k, hk, ht⟩ := hp
  have he' : ∀ n ∈ ZFSet.omega, OnTail ZFSet.omega fun i ↦ apply x.graph i ≠ apply d.graph n :=
    fun _ hn ↦ he _ (d.range.subset_closure (d.mem_range hn))
  refine (onTail_avoid (g := apply x.graph) (f := apply d.graph) subset_rfl he' hk).mono ?_
  intro i hi h
  by_cases hm : apply x.graph i ∈ d.range.val
  · obtain ⟨n, hn, e⟩ := d.mem_range_iff.mp hm
    exact e.symm ▸ ht n hn (h n hn e)
  obtain ⟨hy, hd⟩ := d.range.mem_closure_val.mp (apply_mem_codomain x.func hi)
  obtain ⟨U, hu, hyu, hp⟩ := hl _ hy
  obtain ⟨n, hn, hkn, hnu⟩ := cluster_of_adherent S.topology hh d.func hy hm hd U hu hyu k hk
  exact hp _ hnu (ht n hn hkn)

end Space

end TopologyByExample.Forcing.Internal
