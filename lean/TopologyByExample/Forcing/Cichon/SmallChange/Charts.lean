/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.TreeValues
public import TopologyByExample.Forcing.Cichon.InternalNull.TreeValues
public import TopologyByExample.Forcing.Cichon.Reflection.SameReals

/-!
# The tree codings after a further extension with the same reals

A sequence of trees in either model has a real recording its membership
tests. Expanding that real in the other model gives the same tree at
each coordinate. Thus both null ideals are unchanged even as predicates
on external subsets of the common Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open Filter ZFSet

/-- Data for identifying both presentations of the ideals. -/
structure CodeCharts (N : Set ZFSet.{u}) [TransitiveModel N] : Prop where
  /-- The tables changing Baire and Cantor codes. -/
  meagre : Cantor.Charts N
  /-- The real coding table for sequences of trees. -/
  trees : NullTrees.chart ∈ N
  /-- The ideal of clopen limsups is exactly the one given by the original null codes. -/
  null : NullIn N = TreeNullIn N

theorem eventually_codeCharts {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]
    (hc : BooleanCCC B) : ∀ᶠ t in frames B, CodeCharts t.N := by
  filter_upwards [Cantor.eventually_charts B, NullTrees.chart_fixed.in_extension B,
    eventually_null_eq hc] with _ hm ht he using ⟨hm, ht, he⟩

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

namespace NullTrees

theorem Reads.tree_eq {c d : ZFSet.{u}} {z : ℕ → ℕ} (h : Reads c z) (k : Reads d z)
    (hc : Family M c) (hd : Family N d) (i : ℕ) :
    apply c (zfNat i) = apply d (zfNat i) := by
  ext s
  by_cases hs : s ∈ rndBinSeqs
  · obtain ⟨n, v, rfl⟩ := node_onto hs
    exact (h i n v).trans (k i n v).symm
  exact iff_of_false (fun h => hs (hc.subset i h)) (fun h => hs (hd.subset i h))

theorem transfer (hm : chart ∈ M) (hn : chart ∈ N)
    (he : ∀ z, Inside M z → Inside N z) (hs : cantorRealsIn M ⊆ cantorRealsIn N)
    {A : ZFSet.{u}} (h : TreeNullIn M A) : TreeNullIn N A := by
  obtain ⟨ha, c, _, hc, hv⟩ := h
  obtain ⟨z, hz, hr⟩ := read_real hm hc.1
  obtain ⟨d, hd, hr'⟩ := read_sequence hn (he z hz)
  have ht := hr.tree_eq hr' hc.1 hd
  refine ⟨fun _ h => hs (ha h), d, (Family.iff.mp hd).1, ⟨hd, fun i => ?_⟩,
    fun a h i => ?_⟩
  · rw [← ht i]
    exact hc.2 i
  · rw [← ht i]
    exact hv a h i

end NullTrees

namespace SameReals

theorem cantor (h : SameReals M N) : cantorRealsIn M = cantorRealsIn N := by
  ext x
  constructor
  · intro hx
    obtain ⟨hm, hf⟩ := mem_cantorRealsIn.mp hx
    exact mem_cantorRealsIn.mpr ⟨h.subset hm, hf⟩
  · intro hx
    exact mem_cantorRealsIn.mpr ⟨h.old _ (cantor_to_baire hx), (mem_cantorRealsIn.mp hx).2⟩

theorem null (h : SameReals M N) : NullIn M = NullIn N := by
  funext A
  apply propext
  rw [NullIn, NullIn, h.cantor]
  exact and_congr_right fun _ => exists_congr fun _ => and_congr h.inside Iff.rfl

theorem treeNull (h : SameReals M N) (hc : NullTrees.chart ∈ M) :
    TreeNullIn M = TreeNullIn N := by
  funext A
  have he := h.cantor
  exact propext ⟨NullTrees.transfer hc (h.subset hc) (fun _ => h.inside.mp) he.le,
    NullTrees.transfer (h.subset hc) hc (fun _ => h.inside.mpr) he.ge⟩

theorem codeCharts (h : SameReals M N) (hc : CodeCharts M) : CodeCharts N :=
  ⟨⟨h.subset hc.meagre.forward, h.subset hc.meagre.inverse,
    h.subset hc.meagre.holes, h.subset hc.meagre.stages⟩, h.subset hc.trees,
    h.null.symm.trans (hc.null.trans (h.treeNull hc.trees))⟩

end SameReals

end TopologyByExample.Forcing.Reflection
