/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.LongFold
public import TopologyByExample.Theorems.MeanChainable.Charts
import Mathlib.Data.Finset.Sort
import Mathlib.Topology.Order.IntermediateValue

/-!
# Ordering excursions using a fine chart

Disjoint compact connected sets have disjoint interval images under a
sufficiently fine chart. From alternate sets choose high and low readings.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.MeanChainable

variable {X : Type*} [MetricSpace X] {n : ℕ} {Q : Levels X} {s : X → ℝ}

private theorem compare_intervals {A B : Set ℝ} (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hd : Disjoint A B) {a b : ℝ} (ha : a ∈ A) (hb : b ∈ B) (h : a < b)
    {x y : ℝ} (hx : x ∈ A) (hy : y ∈ B) : x < y := by
  have hxb : x < b := lt_of_not_ge fun he ↦
    Set.disjoint_left.mp hd (hA.Icc_subset ha hx ⟨h.le, he⟩) hb
  exact lt_of_not_ge fun he ↦ Set.disjoint_left.mp hd hx (hB.Icc_subset hy hb ⟨he, hxb.le⟩)

theorem ordered_intervals {K : Fin n → Set X} (hs : Continuous s)
    (hn : ∀ i, IsConnected (K i)) (hd : ∀ i j, i ≠ j → Disjoint (s '' K i) (s '' K j)) :
    ∃ g : Fin n → Fin n, ∀ i j, i < j → ∀ x ∈ K (g i), ∀ y ∈ K (g j), s x < s y := by
  classical
  choose a ha using fun i ↦ (hn i).nonempty
  let v (i : Fin n) := s (a i)
  have hv (i : Fin n) : v i ∈ s '' K i := mem_image_of_mem _ (ha i)
  have hi : Injective v := by
    intro i j hij
    by_contra h
    exact Set.disjoint_left.mp (hd i j h) (hv i) (hij.symm ▸ hv j)
  let F := Finset.univ.image v
  have hf : F.card = n := by
    rw [show F = _ from rfl, Finset.card_image_of_injective _ hi, Finset.card_univ,
      Fintype.card_fin]
  have hchoice (i : Fin n) : ∃ j, v j = F.orderEmbOfFin hf i := by
    obtain ⟨j, _, hj⟩ := Finset.mem_image.mp (F.orderEmbOfFin_mem hf i)
    exact ⟨j, hj⟩
  choose g hg using hchoice
  have hc (i) := (hn i).isPreconnected.image s hs.continuousOn
  refine ⟨g, fun i j hij x hx y hy ↦ ?_⟩
  have he : v (g i) < v (g j) := by
    rw [hg, hg]
    exact (F.orderEmbOfFin hf).strictMono hij
  have hne : g i ≠ g j := fun h ↦ he.ne (congrArg _ h)
  exact compare_intervals (hc _) (hc _) (hd _ _ hne) (hv _) (hv _) he
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

theorem IntervalCharts.alternating [CompactSpace X] (h : IntervalCharts X)
    (hq : Continuous Q.q) {K : Fin (2 * n) → Set X} (hc : ∀ i, IsCompact (K i))
    (hn : ∀ i, IsConnected (K i)) (hd : ∀ i j, i ≠ j → Disjoint (K i) (K j))
    (hl : ∀ i, ∃ x ∈ K i, Q.q x ≤ Q.lo) (hh : ∀ i, ∃ x ∈ K i, Q.hi ≤ Q.q x) :
    ∃ s : X → ℝ, Continuous s ∧ Q.Controls s ∧
      ∃ f : Fin n → X × X, Alternating Q s f := by
  obtain ⟨s, hs, hctrl, hsep⟩ := h.finer hc hd hq
  obtain ⟨g, hg⟩ := ordered_intervals hs hn hsep
  choose a ha ha' using hh
  choose b hb hb' using hl
  let even (i : Fin n) : Fin (2 * n) := ⟨2 * i.val, by omega⟩
  let odd (i : Fin n) : Fin (2 * n) := ⟨2 * i.val + 1, by omega⟩
  refine ⟨s, hs, hctrl, fun i ↦ (a (g (even i)), b (g (odd i))), fun i ↦ ?_⟩
  refine ⟨ha' _, hb' _, (hg (even i) (odd i) ?_ _ (ha _) _ (hb _)).le, fun j hij ↦
    (hg (odd i) (even j) ?_ _ (hb _) _ (ha _)).le⟩
  · exact Nat.lt_succ_self _
  · change 2 * i.val + 1 < 2 * j.val
    omega

end TopologyByExample.MeanChainable
