/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Placement
public import TopologyByExample.Theorems.LuzinResolution.Ordinary
import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.Convex.Topology

/-!
# Partitions of a real interval that return on both sides

If each point of either piece is approached from both available
directions within its own piece, a genuine partition has a nonempty
perfect common boundary. That boundary cannot be confined to a
Luzin set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

open Metric

variable {P Q J E : Set ℝ}

/-- Every closed subset of a thin set is countable. -/
theorem closed_countable (h : Thin E) (hp : IsClosed P) (hs : P ⊆ E) :
    P.Countable := by
  have hi : interior P = ∅ := by
    simpa only [compl_compl] using (h.ordinary.mono (compl_subset_compl.mpr hs)).interior_compl
  exact (thin_iff.mp h P hp hi).mono (subset_inter hs Subset.rfl)

/-- A nonempty perfect set cannot consist of thin sites. -/
theorem not_perfect (h : Thin E) (hp : Perfect P) (hn : P.Nonempty)
    (hs : P ⊆ E) : False := by
  obtain ⟨f, hf, -, hi⟩ := hp.exists_nat_bool_injection hn
  have hc := closed_countable h hp.isClosed hs
  have : Countable (ℕ → Bool) :=
    countable_univ_iff.mp (countable_of_injective_of_countable_image hi.injOn
      (hc.mono (image_subset_range _ _ |>.trans hf)))
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨i, hi⟩ := hg (fun j ↦ !(g j j))
  exact (by decide : ∀ b : Bool, b ≠ !b) (g i i) (congrFun hi i)

/-- A point of the first piece is approached by that piece in
the direction of any distinct point of the interval. -/
def Returns (P J : Set ℝ) : Prop :=
  ∀ x ∈ P, ∀ y ∈ J, x ≠ y → (P ∩ uIoo x y).Nonempty

private theorem crossing (hj : IsPreconnected J) (h : J = P ∪ Q)
    (hp : Returns P J) (hd : Disjoint P Q)
    {x : ℝ} (hx : x ∈ P) (hx' : x ∈ closure Q) {V : Set ℝ} (hv : V ∈ 𝓝 x) :
    ∃ z ∈ V ∩ (closure P ∩ closure Q), z ≠ x := by
  obtain ⟨ε, he, hb⟩ := Metric.mem_nhds_iff.mp hv
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff_nhds.mp hx' _ (ball_mem_nhds x he)
  have hyj : y ∈ J := h.symm ▸ Or.inr hy'
  obtain ⟨w, hw, hw'⟩ := hp x hx y hyj (fun e ↦ disjoint_left.mp hd (e ▸ hx) hy')
  have hwj : w ∈ J := h.symm ▸ Or.inl hw
  have hs : uIcc w y ⊆ closure P ∪ closure Q := by
    refine (hj.ordConnected.uIcc_subset hwj hyj).trans ?_
    rw [h]
    exact union_subset_union subset_closure subset_closure
  obtain ⟨z, hz, hz'⟩ := isPreconnected_closed_iff.mp isPreconnected_uIcc _ _
    isClosed_closure isClosed_closure hs ⟨w, left_mem_uIcc, subset_closure hw⟩
      ⟨y, right_mem_uIcc, subset_closure hy'⟩
  have hi := uIoo_subset_uIcc_self hw'
  have hb' : uIcc x y ⊆ ball x ε :=
    (convex_ball x ε).isPreconnected.ordConnected.uIcc_subset (mem_ball_self he) hy
  refine ⟨z, ⟨hb (hb' (uIcc_subset_uIcc hi right_mem_uIcc hz)), hz'⟩, ?_⟩
  rintro rfl
  have heq := eq_of_mem_uIcc_of_mem_uIcc hi hz
  subst w
  simp at hw'

/-- If both pieces of a partition return on both sides, their common
boundary is nonempty and perfect, so it is not contained in a thin set. -/
theorem perfect_boundary (hj : IsPreconnected J) (hc : IsClosed J)
    (hp : P.Nonempty) (hq : Q.Nonempty) (he : J = P ∪ Q) (hd : Disjoint P Q)
    (hp' : Returns P J) (hq' : Returns Q J) :
    (closure P ∩ closure Q).Nonempty ∧ Perfect (closure P ∩ closure Q) ∧
      ∀ E : Set ℝ, Thin E → ¬(closure P ∩ closure Q ⊆ E) := by
  have hP : P ⊆ J := he.symm ▸ subset_union_left
  have hQ : Q ⊆ J := he.symm ▸ subset_union_right
  have hn : (closure P ∩ closure Q).Nonempty := by
    obtain ⟨x, hx⟩ := hp
    obtain ⟨y, hy⟩ := hq
    exact (isPreconnected_closed_iff.mp hj _ _ isClosed_closure isClosed_closure
      (he.symm ▸ union_subset_union subset_closure subset_closure)
      ⟨x, hP hx, subset_closure hx⟩ ⟨y, hQ hy, subset_closure hy⟩).mono inter_subset_right
  have hperf : Perfect (closure P ∩ closure Q) := by
    refine ⟨isClosed_closure.inter isClosed_closure, preperfect_iff_nhds.mpr ?_⟩
    rintro x ⟨hx, hx'⟩ V hv
    have hmem := closure_minimal hP hc hx
    rw [he] at hmem
    rcases hmem with ha | hb
    · exact crossing hj he hp' hd ha hx' hv
    rw [inter_comm (closure P)]
    exact crossing hj (he.trans (union_comm _ _)) hq' hd.symm hb hx hv
  exact ⟨hn, hperf, fun _ h hs ↦ not_perfect h hperf hn hs⟩

/-- A partition with returns in both pieces would have to cross
outside the thin set. -/
theorem no_split (h : Thin E) (hj : IsPreconnected J) (hc : IsClosed J)
    (hp : P.Nonempty) (hq : Q.Nonempty) (he : J = P ∪ Q) (hd : Disjoint P Q)
    (hp' : Returns P J) (hq' : Returns Q J) (hs : closure P ∩ closure Q ⊆ E) : False :=
  (perfect_boundary hj hc hp hq he hd hp' hq').2.2 E h hs

end Midpoint

end TopologyByExample.LuzinResolution
