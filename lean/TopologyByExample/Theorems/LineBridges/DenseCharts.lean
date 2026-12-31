/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Tail
public import TopologyByExample.Theorems.LineBridges.Dimension
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Countable π-weight and the Baire property from a dense row

The charts of the marks of a single dense row already form a
countable family of open copies of the line with dense union.
This suffices for countable π-weight and the Baire property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace Rows

variable {Y I : Type} [TopologicalSpace Y] (D : Rows Y I)

variable {i : I}

private theorem marked_dense (hd : D.DenseRow i) :
    DenseRange (fun n ↦ D.point (i, n)) :=
  D.dense.comp hd D.open_base.continuous

theorem pi_weight (hd : D.DenseRow i) : CountablePiWeight D.Space := by
  have hw : CountablePiWeight ℝ := CountablePiWeight.of_second
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := hw.out
  have : Countable B := hc
  let e (n : ℕ) := D.base ∘ D.chart (i, n)
  have he (n : ℕ) : IsOpenEmbedding (e n) := D.open_base.comp (D.opened _)
  let U (p : ℕ × B) := e p.1 '' (p.2 : Set ℝ)
  refine ⟨_, ⟨?_, ?_⟩, countable_range U⟩
  · rintro _ ⟨p, rfl⟩
    exact ⟨(he p.1).isOpenMap _ (ho _ p.2.property).1, (ho _ p.2.property).2.image _⟩
  intro V hv hn
  obtain ⟨n, hm⟩ := (D.marked_dense hd).exists_mem_open hv hn
  obtain ⟨W, hw, hs⟩ := hr _ (hv.preimage (he n).continuous) ⟨0, hm⟩
  exact ⟨_, mem_range_self (f := U) (n, ⟨W, hw⟩), image_subset_iff.mpr hs⟩

theorem baire (hd : D.DenseRow i) : BaireSpace D.Space := by
  constructor
  intro V ho hv
  apply dense_iff_inter_open.mpr
  intro U hu hn
  obtain ⟨n, hm⟩ := (D.marked_dense hd).exists_mem_open hu hn
  let e := D.base ∘ D.chart (i, n)
  have he : IsOpenEmbedding e := D.open_base.comp (D.opened _)
  have hs : Dense (⋂ k, e ⁻¹' V k) :=
    dense_iInter_of_isOpen (fun k ↦ (ho k).preimage he.continuous)
      (fun k ↦ (hv k).preimage he.isOpenMap)
  obtain ⟨t, ht, ht'⟩ := hs.inter_open_nonempty _ (hu.preimage he.continuous) ⟨0, hm⟩
  exact ⟨e t, ht, mem_iInter.mpr fun k ↦ mem_iInter.mp ht' k⟩

variable [T2Space Y]

/-- Every nonempty open set has infinitely many bridges in its closure. -/
theorem hits (hd : D.DenseRow i) : ClosureTests.Hits (range D.joint) := by
  intro U hu hn hf
  obtain ⟨k, hk⟩ := ((hf.preimage D.joint_injective.injOn).image Prod.snd).bddAbove
  have h : DenseRange (fun n ↦ D.point (i, k + 1 + n)) :=
    D.dense.comp (D.tail_dense hd (k + 1)) D.open_base.continuous
  obtain ⟨n, hm⟩ := h.exists_mem_open hu hn
  let b := (i, k + 1 + n)
  have hc : D.joint b ∈ closure U := by
    apply mem_closure_iff_nhds.mpr
    intro V hv
    by_contra he
    exact (D.previous b).2 (Filter.disjoint_iff.mpr
      ⟨U, hu.mem_nhds hm, V, hv, disjoint_left.mpr fun x hx hy ↦ he ⟨x, hy, hx⟩⟩)
  have hh : b ∈ D.joint ⁻¹' (range D.joint ∩ closure U) := ⟨mem_range_self _, hc⟩
  exact (show k < b.2 by dsimp [b]; omega).not_ge (hk (mem_image_of_mem _ hh))

theorem infinite_dimension (hd : D.DenseRow i) : ¬ FiniteDimensionalSpace D.Space := by
  have := D.pi_weight hd
  have : Nonempty D.Space := ⟨D.joint (i, 0)⟩
  exact ClosureTests.dimension D.closed D.discrete (D.hits hd)

end Rows

end TopologyByExample.LineBridges
