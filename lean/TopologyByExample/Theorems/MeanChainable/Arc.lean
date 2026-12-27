/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Charts
public import Mathlib.Topology.Connected.LocallyConnected
import TopologyByExample.Theorems.HahnMazurkiewicz
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Positivity

/-!
# A locally connected arc-like continuum is an arc

Pass to limits of the two endpoints of finer and finer charts. Adjoining
small connected neighbourhoods of the limits to any subcontinuum joining
them forces all sufficiently fine charts of the enlarged set to be onto.
Thus the original subcontinuum is the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

open unitInterval Metric Filter

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyConnectedSpace X]

theorem IntervalCharts.irreducible (h : IntervalCharts X) :
    ∃ a b : X, ∀ C : Set X, IsCompact C → IsPreconnected C → a ∈ C → b ∈ C → C = univ := by
  choose f hf hs hm using fun n : ℕ ↦ h (1 / ((n : ℝ) + 1)) (by positivity)
  choose p hp using fun n ↦ hs n 0
  choose q hq using fun n ↦ hs n 1
  obtain ⟨⟨a, b⟩, g, hg, ht⟩ := CompactSpace.tendsto_subseq (fun n ↦ (p n, q n))
  refine ⟨a, b, fun C hc hn ha hb ↦ eq_univ_of_forall fun x ↦ ?_⟩
  by_contra hx
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hc.isClosed.isOpen_compl x hx
  let U := (closedBall x (r / 2))ᶜ
  have ho : IsOpen U := isClosed_closedBall.isOpen_compl
  have hC : C ⊆ U := fun y hy h' ↦ hball
    (closedBall_subset_ball (half_lt_self hr) h') hy
  obtain ⟨A, hA, hAc, hAs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace X) a U (ho.mem_nhds (hC ha))
  obtain ⟨B, hB, hBc, hBs⟩ := locallyConnectedSpace_iff_connected_subsets.mp
    (inferInstance : LocallyConnectedSpace X) b U (ho.mem_nhds (hC hb))
  have hconn : IsPreconnected (A ∪ C ∪ B) :=
    (hAc.union a (mem_of_mem_nhds hA) ha hn).union b (.inr hb) (mem_of_mem_nhds hB) hBc
  have hsmall := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp hg.tendsto_atTop
  obtain ⟨n, hpn, hqn, hgn⟩ := ((ht.fst_nhds.eventually hA).and
    ((ht.snd_nhds.eventually hB).and (hsmall.eventually_lt_const (half_pos hr)))).exists
  have hi := hconn.intermediate_value
    (show p (g n) ∈ A ∪ C ∪ B from .inl (.inl hpn))
    (show q (g n) ∈ A ∪ C ∪ B from .inr hqn) (hf (g n)).continuousOn
  rw [hp, hq] at hi
  obtain ⟨y, hy, he⟩ := hi (show f (g n) x ∈ Icc (0 : I) 1 from ⟨bot_le, le_top⟩)
  have hu := union_subset (union_subset hAs hC) hBs hy
  exact hu (mem_closedBall.mpr ((hm (g n) y x he).trans hgn).le)

/-- A compact connected locally connected metric space admitting arbitrarily
fine surjections onto an interval is homeomorphic to the interval. -/
theorem IntervalCharts.arc [PreconnectedSpace X] (h : IntervalCharts X) :
    Nonempty (X ≃ₜ I) := by
  obtain ⟨f, _, hs, _⟩ := h 1 zero_lt_one
  have : Nontrivial X := hs.nontrivial
  obtain ⟨a, b, hab⟩ := h.irreducible
  have hne : a ≠ b := by
    intro he
    subst b
    exact Set.singleton_ne_univ a
      (hab {a} isCompact_singleton isPreconnected_singleton rfl rfl)
  obtain ⟨p, hp⟩ := Peano.injectivelyPathConnectedSpace.exists_injective_path a b hne
  have he : range p = univ :=
    hab _ (isCompact_range p.continuous) (isPreconnected_range p.continuous)
      ⟨0, p.source⟩ ⟨1, p.target⟩
  exact ⟨(Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective p ⟨hp, range_eq_univ.mp he⟩) p.continuous).symm⟩

end TopologyByExample.MeanChainable
