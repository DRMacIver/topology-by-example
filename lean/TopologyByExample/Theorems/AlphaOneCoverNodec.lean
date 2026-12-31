/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeOneMaximal
public import TopologyByExample.Theorems.AlphaTypeOneRelative
public import TopologyByExample.Theorems.AlphaOnePointFilters
import all TopologyByExample.Theorems.SubmetaUltrafilter
import TopologyByExample.Theorems.NodecCoverings

/-!
# Countable covers outside ultrafilters on nodec spaces

Shrink the cover outside a nonconvergent ultrafilter to a disjoint
family with dense union. Its boundary is closed discrete. A maximal
obstruction to a countable cover must therefore concentrate on a
closed set inside the union, where the disjoint family is discrete.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] {p : Ultrafilter X}

namespace SubmetaCover

/-- Enumerate a countable cover, allowing empty sets. -/
theorem Avoids.enumerate (h : Avoids p univ) :
    ∃ U : ℕ → Set X, (∀ n, IsOpen (U n) ∧ U n ∉ p) ∧ (⋃ n, U n) = univ := by
  obtain ⟨A, hc, ho, hs⟩ := h
  obtain ⟨U, hu⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  refine ⟨U, fun n ↦ ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · have hU : U n ∈ insert ∅ A := hu.symm ▸ mem_range_self n
    rcases hU with hn | hn
    · rw [hn]
      exact ⟨isOpen_empty, empty_notMem _⟩
    exact ho _ hn
  obtain ⟨V, hv, hx⟩ := mem_sUnion.mp (hs (mem_univ x))
  obtain ⟨n, rfl⟩ := (hu ▸ (mem_insert_of_mem ∅ hv) : V ∈ range U)
  exact mem_iUnion.mpr ⟨n, hx⟩

variable [CountablyParacompactSpace X]

/-- Cover the union of a discrete family of nonempty closed sets. -/
private theorem avoid_family
    (h : (∃ B ∈ p, BelowMeasurable B) ∨
      (T1Space X ∧ ∀ B : Set X, IsClosed B → IsDiscrete B → BelowMeasurable B))
    {I : Type u} {C : I → Set X} (hc : ∀ i, IsClosed (C i)) (he : ∀ i, (C i).Nonempty)
    (hd : DiamondMetaLindelof.IsDiscreteFamily C)
    (ho : ∀ i, ∃ U, IsOpen U ∧ U ∉ p ∧ C i ⊆ U) :
    Avoids p (⋃ i, C i) := by
  rw [← biUnion_univ]
  refine of_trace hc hd (Or.symm (h.imp_right fun ht ↦ ?_)) univ fun i _ ↦ ho i
  have := ht.1
  obtain ⟨f, hi, hfc, hfd⟩ := representatives he hd
  exact BelowMeasurable.of_injective
    (f := Set.rangeFactorization f) (fun _ _ h ↦ hi (congrArg Subtype.val h))
    (ht.2 _ hfc hfd)

/-- Disjoint open sets cut out a discrete family of closed sets on a
closed subset of their union. -/
private theorem avoid_pieces
    (h : (∃ B ∈ p, BelowMeasurable B) ∨
      (T1Space X ∧ ∀ B : Set X, IsClosed B → IsDiscrete B → BelowMeasurable B))
    {V : X → Set X} (ho : ∀ i, IsOpen (V i)) (hn : ∀ i, V i ∉ p)
    (hd : Pairwise (fun i j ↦ Disjoint (V i) (V j)))
    {F : Set X} (hc : IsClosed F) (hs : F ⊆ ⋃ i, V i) : Avoids p F := by
  let I := {i | (F ∩ V i).Nonempty}
  let C (i : I) := F ∩ V i.val
  have unique {i j x} (hi : x ∈ V i) (hj : x ∈ V j) : i = j :=
    by_contra fun h ↦ disjoint_left.mp (hd h) hi hj
  have closed (i : I) : IsClosed (C i) := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    have he := closure_minimal (show C i ⊆ F from inter_subset_left) hc hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hs he)
    obtain ⟨_, hy, _, hi⟩ := mem_closure_iff.mp hx _ (ho j) hj
    exact ⟨he, (unique hy hi) ▸ hj⟩
  have discrete : DiamondMetaLindelof.IsDiscreteFamily C := by
    intro x
    by_cases hx : x ∈ F
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hx)
      refine ⟨V i, ho i, hi, ?_⟩
      rintro j ⟨_, ⟨_, hj⟩, hji⟩ k ⟨_, ⟨_, hk⟩, hki⟩
      exact Subtype.ext ((unique hj hji).trans (unique hki hk))
    refine ⟨Fᶜ, hc.isOpen_compl, hx, ?_⟩
    rintro i ⟨_, ⟨hy, _⟩, hm⟩
    exact (hm hy).elim
  refine (avoid_family h closed (fun i ↦ i.property) discrete fun i ↦
    ⟨_, ho _, hn _, inter_subset_right⟩).mono ?_
  intro x hx
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hs hx)
  exact mem_iUnion.mpr ⟨⟨i, x, hx, hi⟩, hx, hi⟩

/-- A countably paracompact nodec space has a countable open cover
outside any nonconvergent ultrafilter of small support. Small closed
discrete subspaces suffice for arbitrary ultrafilters in the T₁ case. -/
theorem of_nodec (hd : NodecSpace X) (hn : ∀ x, ¬(p : Filter X) ≤ 𝓝 x)
    (h : (∃ B ∈ p, BelowMeasurable B) ∨
      (T1Space X ∧ ∀ B : Set X, IsClosed B → IsDiscrete B → BelowMeasurable B)) :
    Avoids p univ := by
  by_contra hp
  obtain ⟨q, hq, hnear, hno⟩ := maximal_obstruction hp
  have small {F : Set X} (hc : IsClosed F) (ha : Avoids p F) : F ∉ q := by
    intro hf
    obtain ⟨A, ht, ho, hs⟩ := ha
    have hit : Avoids q F :=
      ⟨A, ht, fun V hv ↦ ⟨(ho V hv).1, fun h ↦ (ho V hv).2 (hq _ (ho V hv).1 h)⟩, hs⟩
    have hbad : Avoids q (F ∪ Fᶜ) := hit.union (Covered.single hc.isOpen_compl
      fun h ↦ Ultrafilter.compl_mem_iff_notMem.mp h hf)
    rw [union_compl_self] at hbad
    exact hno hbad.enumerate
  simp only [le_nhds_iff] at hn
  push Not at hn
  choose U hu ho hpu using hn
  obtain ⟨V, hv, hs, he, hden⟩ :=
    NodecSpace.dense_partial_shrinking U ho (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hu x⟩)
  let E := (⋃ i, V i)ᶜ
  obtain ⟨hc, hb⟩ :=
    isClosed_compl_and_isNowhereDense_compl.mpr ⟨isOpen_iUnion hv, hden⟩
  have avoid : Avoids p E := by
    let C (i : E) := ({i.val} : Set X)
    have cl (i : E) : IsClosed (C i) := hd _ (hb.mono (singleton_subset_iff.mpr i.property))
    have disc : DiamondMetaLindelof.IsDiscreteFamily C := by
      intro x
      refine ⟨(E \ {x})ᶜ, (hd _ (hb.mono sdiff_subset)).isOpen_compl,
        fun h ↦ h.2 rfl, ?_⟩
      have aux (i : E) (hi : (C i ∩ (E \ {x})ᶜ).Nonempty) : i.val = x := by
        obtain ⟨_, rfl, hm⟩ := hi
        exact by_contra fun h ↦ hm ⟨i.property, h⟩
      exact fun i hi j hj ↦ Subtype.ext ((aux i hi).trans (aux j hj).symm)
    refine (avoid_family h cl (fun _ ↦ singleton_nonempty _) disc fun i ↦
      ⟨_, ho i, hpu i, singleton_subset_iff.mpr (hu i)⟩).mono fun x hx ↦ ?_
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, rfl⟩
  have ex : ∃ W, IsOpen W ∧ E ⊆ W ∧ W ∉ q := by
    by_contra! he
    exact small hc avoid (hnear _ hc he)
  obtain ⟨W, hw, hsub, hnw⟩ := ex
  refine small hw.isClosed_compl (avoid_pieces h hv
    (fun i hi ↦ hpu i (mem_of_superset hi (hs i))) he hw.isClosed_compl ?_)
    (Ultrafilter.compl_mem_iff_notMem.mpr hnw)
  exact fun _ hx ↦ by_contra fun hy ↦ hx (hsub hy)

end SubmetaCover

/-- The one-point compactification of a weakly locally compact countably
paracompact nodec α₃ space is α₃. -/
theorem Alpha.three_onePoint_nodec [CountablyParacompactSpace X]
    [WeaklyLocallyCompactSpace X] (hd : NodecSpace X) [Alpha.Space .three X] :
    Alpha.Space .three (OnePoint X) := by
  have := (Alpha.relative_nodec hd).2 (inferInstance : WeaklyLocallyCompactSpace X)
  apply Alpha.three_onePoint_of_open_covers
  intro p hn C hc hct
  have := hct.to_subtype
  exact SubmetaCover.of_nodec hd hn (.inl ⟨C, hc, BelowMeasurable.of_countable⟩)

end TopologyByExample
