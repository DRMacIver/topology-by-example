/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.Fine
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.IntermediateValue

/-!
# Consequences of fine interval charts

A compact metric space with fine maps onto the interval must be connected.
The images of a proper closed set under all sufficiently late charts are
proper as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open unitInterval

variable {X : Type*} [MetricSpace X] {p : ℕ → C(X, I)}

theorem Fine.eventually_proper (h : Fine p) {s : Set X} (hc : IsClosed s)
    (hs : s ≠ univ) : ∃ N, ∀ n ≥ N, p n '' s ≠ univ := by
  obtain ⟨x, hx⟩ := Set.nonempty_compl.mpr hs
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp hc.isOpen_compl x hx
  obtain ⟨N, hN⟩ := h ε hε
  refine ⟨N, fun n hn he ↦ ?_⟩
  obtain ⟨y, hy, hey⟩ := show p n x ∈ p n '' s by rw [he]; trivial
  exact hb (Metric.mem_ball.mpr (hN n hn y x hey)) hy

theorem Fine.connected [CompactSpace X] (h : Fine p) (ho : ∀ n, Surjective (p n)) :
    ConnectedSpace X := by
  have : Nontrivial X := (ho 0).nontrivial
  apply connectedSpace_iff_univ.mpr
  refine ⟨univ_nonempty, isPreconnected_closed_iff.mpr ?_⟩
  rintro A B hA hB hab ⟨a, _, ha⟩ ⟨b, _, hb⟩
  obtain ⟨⟨x, y⟩, ⟨hx, hy⟩, hm⟩ := (hA.isCompact.prod hB.isCompact).exists_isMinOn
    ⟨(a, b), ha, hb⟩ (continuous_fst.dist continuous_snd).continuousOn
  by_cases he : x = y
  · exact ⟨x, trivial, hx, he.symm ▸ hy⟩
  obtain ⟨n, hn⟩ := h _ (dist_pos.mpr he)
  have hcov : (univ : Set I) ⊆ p n '' A ∪ p n '' B := by
    rw [← image_union, univ_subset_iff.mp hab, image_univ, (ho n).range_eq]
  have hc := isPreconnected_closed_iff.mp (isPreconnected_univ (α := I))
    (p n '' A) (p n '' B) (hA.isCompact.image (p n).continuous).isClosed
    (hB.isCompact.image (p n).continuous).isClosed hcov
    ⟨p n a, trivial, a, ha, rfl⟩ ⟨p n b, trivial, b, hb, rfl⟩
  obtain ⟨_, _, ⟨u, hu, rfl⟩, v, hv, huv⟩ := hc
  exact False.elim ((hn n le_rfl u v huv.symm).not_ge
    (hm (show (u, v) ∈ A ×ˢ B from ⟨hu, hv⟩)))

end TopologyByExample.Krzempek
