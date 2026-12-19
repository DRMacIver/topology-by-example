/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.WeaklyLindelof
public import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Counting somewhere dense network members

Weak Lindelöfness restricts the number of somewhere dense members of
each locally finite network layer. The remaining members cover only a
meagre set, so in a Baire space the retained members suffice to find
a countable dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem nowhereDense_layer {ι : Type*} (f : ι → Set X) (hf : LocallyFinite f)
    (hc : ∀ i, IsClosed (f i)) (hn : ∀ i, interior (f i) = ∅) :
    IsNowhereDense (⋃ i, f i) := by
  classical
  apply (hf.isClosed_iUnion hc).isNowhereDense_iff.mpr
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨U, hu, hfin⟩ := hf x
  let F := hfin.toFinset
  have he : IsNowhereDense (⋃ i ∈ F, f i) :=
    IsNowhereDense.biUnion fun i _ ↦ (hc i).isNowhereDense_iff.mpr (hn i)
  have hsub : interior U ∩ interior (⋃ i, f i) ⊆ closure (⋃ i ∈ F, f i) := by
    intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (interior_subset hy.2)
    exact subset_closure (mem_iUnion₂.mpr
      ⟨i, hfin.mem_toFinset.mpr ⟨y, hi, interior_subset hy.1⟩, hi⟩)
  have h := interior_maximal hsub (isOpen_interior.inter isOpen_interior)
    ⟨mem_interior_iff_mem_nhds.mpr hu, hx⟩
  exact (show x ∉ interior (closure (⋃ i ∈ F, f i)) from he ▸ notMem_empty x) h

/-- A weakly Lindelöf Baire space with a σ-locally finite network is separable. -/
theorem separable_of_weaklyLindelof_baire_network [WeaklyLindelofSpace X]
    [BaireSpace X] [SigmaLocallyFiniteNetwork X] : SeparableSpace X := by
  obtain ⟨B, hn, hl⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  let G (n : ℕ) := {b : B n | (interior (closure (b : Set X))).Nonempty}
  have hg (n) : (G n).Countable :=
    WeaklyLindelofSpace.countable_nonempty
      ((hl n).closure.subset (fun _ ↦ interior_subset)) (fun _ ↦ isOpen_interior)
  let D (n : ℕ) (b : B n) := frontier (closure (b : Set X))
  have hd (n) : IsNowhereDense (⋃ b, D n b) :=
    nowhereDense_layer (D n) ((hl n).closure.subset (fun _ ↦
      frontier_subset_closure.trans (closure_minimal subset_rfl isClosed_closure)))
      (fun _ ↦ isClosed_frontier) (fun _ ↦ interior_frontier isClosed_closure)
  have hm : IsMeagre (⋃ n, ⋃ b, D n b) := isMeagre_iUnion fun n ↦ (hd n).isMeagre
  have he (n) (b : G n) : (b.val.val : Set X).Nonempty := by
    obtain ⟨x, hx⟩ := b.property
    exact (show (closure b.val.val).Nonempty from ⟨x, interior_subset hx⟩).of_closure
  choose p hp using he
  have hc (n) : (range (p n)).Countable := by
    have := (hg n).to_subtype
    exact countable_range _
  refine ⟨_, countable_iUnion hc, dense_iff_inter_open.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨x, hx, hx'⟩ := not_subset.mp
    (show ¬ U ⊆ ⋃ n, ⋃ b, D n b from fun h ↦ not_isMeagre_of_isOpen ho hu (hm.mono h))
  obtain ⟨P, hP, hxp, hpu⟩ := hn x U ho hx
  obtain ⟨n, hn⟩ := mem_iUnion.mp hP
  have hi : x ∈ interior (closure P) := by
    by_contra h
    exact hx' (mem_iUnion₂.mpr
      ⟨n, ⟨P, hn⟩, subset_closure (subset_closure hxp), h⟩)
  let b : G n := ⟨⟨P, hn⟩, x, hi⟩
  exact ⟨p n b, hpu (hp n b), mem_iUnion.mpr ⟨n, mem_range_self b⟩⟩

end TopologyByExample
