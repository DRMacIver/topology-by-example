/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Components
public import TopologyByExample.Theorems.MeanChainable.Fold
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith

/-!
# Parallel excursions between two neighbourhoods

Compactness gives distinct limit points between which arbitrarily many
disjoint subcontinua run. Each excursion then crosses both threshold
levels of any continuous reading separating these points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

open Filter

variable {X : Type*} [MetricSpace X] {a b : X}

/-- Arbitrarily many disjoint compact connected sets run between
neighbourhoods of the two points. -/
def Parallel (a b : X) : Prop :=
  ∀ U ∈ 𝓝 a, ∀ V ∈ 𝓝 b, ∀ n : ℕ, ∃ K : Fin n → Set X,
    (∀ i, IsCompact (K i)) ∧ (∀ i, IsConnected (K i)) ∧
    (∀ i j, i ≠ j → Disjoint (K i) (K j)) ∧
    (∀ i, (K i ∩ U).Nonempty) ∧ (∀ i, (K i ∩ V).Nonempty)

theorem Parallel.symm (h : Parallel a b) : Parallel b a := by
  intro V hv U hu n
  obtain ⟨K, hc, hn, hd, hl, hr⟩ := h U hu V hv n
  exact ⟨K, hc, hn, hd, hr, hl⟩

theorem exists_parallel [CompactSpace X] [ConnectedSpace X] (h : ¬ LocallyConnectedSpace X) :
    ∃ a b : X, a ≠ b ∧ Parallel a b := by
  obtain ⟨K, z, δ, hp, hk, hd⟩ := separated_components h
  obtain ⟨⟨a, b⟩, f, hf, ht⟩ := CompactSpace.tendsto_subseq z
  have he : δ ≤ dist a b :=
    ge_of_tendsto (ht.fst_nhds.dist ht.snd_nhds) (Eventually.of_forall fun n ↦ (hk (f n)).2.2.2.2)
  refine ⟨a, b, dist_pos.mp (hp.trans_le he), fun U hu V hv n ↦ ?_⟩
  obtain ⟨N, hN⟩ :=
    eventually_atTop.mp ((ht.fst_nhds.eventually hu).and (ht.snd_nhds.eventually hv))
  let g (i : Fin n) := f (N + i.val)
  have hg : Injective g := fun i j hij ↦ Fin.ext (Nat.add_left_cancel (hf.injective hij))
  refine ⟨K ∘ g, fun i ↦ (hk (g i)).1, fun i ↦ (hk (g i)).2.1,
    fun i j hij ↦ hd _ _ (hg.ne hij), ?_, ?_⟩
  · exact fun i ↦ ⟨_, (hk (g i)).2.2.1, (hN (N + i.val) (Nat.le_add_right _ _)).1⟩
  · exact fun i ↦ ⟨_, (hk (g i)).2.2.2.1, (hN (N + i.val) (Nat.le_add_right _ _)).2⟩

theorem Parallel.excursions {Q : Levels X} (h : Parallel Q.a Q.b)
    (hq : Continuous Q.q) (n : ℕ) :
    ∃ K : Fin n → Set X, (∀ i, IsCompact (K i)) ∧ (∀ i, IsConnected (K i)) ∧
      (∀ i j, i ≠ j → Disjoint (K i) (K j)) ∧
      (∀ i, ∃ x ∈ K i, Q.q x ≤ Q.lo) ∧ (∀ i, ∃ x ∈ K i, Q.hi ≤ Q.q x) := by
  have ha : Q.q ⁻¹' Iio Q.lo ∈ 𝓝 Q.a :=
    (isOpen_Iio.preimage hq).mem_nhds (show Q.q Q.a < Q.lo by unfold Levels.lo; linarith)
  have hb : Q.q ⁻¹' Ioi Q.hi ∈ 𝓝 Q.b :=
    (isOpen_Ioi.preimage hq).mem_nhds (show Q.hi < Q.q Q.b by unfold Levels.hi; linarith)
  obtain ⟨K, hc, hn, hd, hl, hr⟩ := h _ ha _ hb n
  refine ⟨K, hc, hn, hd, fun i ↦ ?_, fun i ↦ ?_⟩
  · obtain ⟨x, hx, h'⟩ := hl i
    exact ⟨x, hx, (show Q.q x < Q.lo from h').le⟩
  · obtain ⟨x, hx, h'⟩ := hr i
    exact ⟨x, hx, (show Q.hi < Q.q x from h').le⟩

end TopologyByExample.MeanChainable
