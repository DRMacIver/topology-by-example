/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Paint
public import TopologyByExample.Forcing.Tracked.Sparse.List
import TopologyByExample.Forcing.Tracked.Cluster
import TopologyByExample.Forcing.Tracked.Exception.Selection
import TopologyByExample.Forcing.CoherentTree.Branches

/-!
# A sparse set has a terminal accumulation point

At the height where the sparse set is scheduled, project one of its
accumulation points to a node. Neighbourhoods of the node see all finite
colours, so adjoining the mark ω gives an end in the closure of the set.
Consequently every closed set of branches is covered by one exception.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H G D a s w : ZFSet.{u}}

private theorem accumulation {T : Space.{u}} (h : T.Good V) (hD : D ∈ V) (hs : D ⊆ T.K)
    (hi : ¬ IsFiniteIn V D) : ∃ p ∈ T.K, ∀ s, T.Adh (D \ {s}) p := by
  obtain ⟨f, hf, hfi⟩ := CoherentTree.hasInjectionIn_omega_of_not_finite hD
    (fun h ↦ hi (isFiniteIn_of_finite hD h))
  obtain ⟨p, hp, ht⟩ := Space.cluster_of_compact h.k_mem h.b_mem h.compact hf
    (isFunc_mono hfi.1 hs)
  refine ⟨p, hp, fun s B hB hpB ↦ ?_⟩
  obtain ⟨n, hn, he⟩ : ∃ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, n ∈ m → apply f m ≠ s := by
    by_cases hex : ∃ n ∈ ZFSet.omega, apply f n = s
    · obtain ⟨n, hn, hs⟩ := hex
      exact ⟨n, hn, fun m hm hnm e ↦ ZFSet.mem_irrefl m
        ((hfi.apply_inj hn hm (hs.trans e.symm)) ▸ hnm)⟩
    exact ⟨_, ZFSet.omega_zero, fun m hm _ he ↦ hex ⟨m, hm, he⟩⟩
  obtain ⟨m, hm, hnm, hx⟩ := ht n hn B hB hpB
  exact ⟨_, ZFSet.mem_sdiff.mpr ⟨apply_mem_codomain hfi.1 hm,
    fun hy ↦ he m hm hnm (ZFSet.mem_singleton.mp hy)⟩, hx⟩

/-- A set meeting each finite colour arbitrarily near a node also
approaches the terminal option at that node. -/
theorem adheres_mark (h : Splits V H (aleph1In V)) (ha : a ∈ aleph1In V)
    (hs : s ∈ nodes V a)
    (hd : DistributesAt (base V H a) s D (apply (apply H a) s))
    (hn : Near V H a D s) : (space V H).Adh D (mark s a ZFSet.omega) := by
  have hm := trans aleph1In_mem ha
  have ho := isOrdinal_aleph1In (M := V)
  have hb := isLimitOrdinal_aleph1In.2.2 _ ha
  have hi := mark_end hs ha
  have he := mark_initial (i := ZFSet.omega) hs
  intro A hA hxA
  obtain ⟨B, hB, hxB, hBA⟩ := h.at_terminal hi hb
    (mark_dom_sub (mem_nodes.mp hs).2 (ZFSet.mem_insert _ _) (ho.mem hb)) hA hxA
  obtain ⟨U, hu, hxu, E, hf, hw, hdec⟩ :=
    (h.sub (ho.subset_of_mem hb)).one_step hm hB hxB
  have hsu := (h.sub (ho.subset_of_mem ha)).agree hm (ho.mem ha) (ZFSet.mem_sdiff.mp hi).1
    (mem_paths.mpr (nodes_path hs)) (he.trans (nodes_full hs).symm) hu hxu
  obtain ⟨i, hi, hbound⟩ := exists_omega_bound_finite hf hw
  obtain ⟨y, hy, hyu, hyi⟩ := hd hn U hu hsu i hi
  change read H a s y = i at hyi
  refine ⟨y, hy, hBA (hdec y hyu fun _ j hj ↦ ?_)⟩
  rw [he, hyi, mark_value hs]
  exact iff_of_false (fun e ↦ ZFSet.mem_irrefl i (e ▸ hbound j hj))
    (fun e ↦ ZFSet.mem_irrefl ZFSet.omega (e ▸ hw j hj))

/-- No compact set in the remainder escapes the family of exceptions. -/
theorem SparseList.covered (hw : SparseList V w) (h : Splits V H (aleph1In V))
    (hh : (space V H).Good V)
    (hd : ∀ a ∈ aleph1In V, ∀ s ∈ nodes V a,
      DistributesAt (base V H a) s (apply w a \ {s}) (apply (apply H a) s))
    (hG : G ∈ V) (hg : (space V H).Closed G) (hs : G ⊆ branches V) :
    ∃ J ∈ exceptions V, G ⊆ J := by
  by_contra! hu
  obtain ⟨D, hD, hsub, hc, hi, hsp, -⟩ := exists_sparse hG hs hu
  obtain ⟨a, ha, rfl⟩ := hw.lists D hD (hsub.trans hs) hc hsp
  obtain ⟨p, hp, hacc⟩ := accumulation hh hD (hsub.trans hg.1) hi
  have hpG : p ∈ G := hg.2 p hp fun U hU hpU ↦ by
    obtain ⟨x, hx, hxu⟩ := hacc p U hU hpU
    exact ⟨x, hsub (ZFSet.mem_sdiff.mp hx).1, hxu⟩
  have hm := trans aleph1In_mem ha
  have hs' := branch_node (hs hpG) hm
  have hle := isOrdinal_aleph1In.subset_of_mem ha
  have hn : Near V H a (apply w a \ {restrict p a}) (restrict p a) := by
    intro U hU hsu
    have hpu := (h.sub hle).agree hm (isOrdinal_aleph1In.mem ha)
      (mem_paths.mpr (nodes_path hs')) hp (nodes_full hs') hU hsu
    exact hacc _ U (base_mono h.mem hm aleph1In_mem hle hU) hpu
  have ht := adheres_mark h ha hs' (hd a ha _ hs') hn
  obtain ⟨hx, hx'⟩ := ZFSet.mem_sdiff.mp (mark_end hs' ha)
  exact hx' (hs (hg.2 _ hx fun A hA hxa ↦ by
    obtain ⟨x, hx, hxa⟩ := ht _ hA hxa
    exact ⟨x, hsub (ZFSet.mem_sdiff.mp hx).1, hxa⟩))

end TopologyByExample.Forcing.Tracked
