/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.MonotoneConvergence
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Bases

/-!
# Uniform stabilization along a long ordered space

Every open neighbourhood of the diagonal contains a final square.
This gives eventual constancy for maps into spaces with a Gδ diagonal,
uniformly over an additional separable parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open TopologicalSpace

variable {L X Y : Type*} [ConditionallyCompleteLinearOrder L] [TopologicalSpace L]
  [OrderTopology L] [Nonempty L] [TopologicalSpace X] [TopologicalSpace Y]
  (bound : ∀ S : Set L, S.Countable → BddAbove S)

include bound

/-- Every open neighbourhood of the diagonal contains a final square
when all countable subsets of the order are bounded above. -/
theorem final_square {U : Set (L × L)} (ho : IsOpen U) (hd : diagonal L ⊆ U) :
    ∃ b : L, Ici b ×ˢ Ici b ⊆ U := by
  by_contra hn
  have bad (b : L) : ∃ p : L × L, b ≤ p.1 ∧ b ≤ p.2 ∧ p ∉ U := by
    obtain ⟨p, hp, h⟩ := not_subset.mp (fun h ↦ hn ⟨b, h⟩)
    exact ⟨p, hp.1, hp.2, h⟩
  choose p hp hq hbad using bad
  let u : ℕ → L := Nat.rec (Classical.arbitrary L) fun _ z ↦ max (p z).1 (p z).2
  have hu : Monotone u := monotone_nat_of_le_succ fun n ↦
    (hp (u n)).trans (le_max_left _ _)
  have ht := tendsto_atTop_ciSup hu (bound _ (countable_range u))
  have hs : Tendsto (fun n ↦ u (n + 1)) atTop (𝓝 (⨆ i, u i)) :=
    ht.comp (tendsto_add_atTop_nat 1)
  have ha : Tendsto (fun n ↦ (p (u n)).1) atTop (𝓝 (⨆ i, u i)) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le ht hs
      (fun n ↦ hp (u n)) (fun _ ↦ le_max_left _ _)
  have hb : Tendsto (fun n ↦ (p (u n)).2) atTop (𝓝 (⨆ i, u i)) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le ht hs
      (fun n ↦ hq (u n)) (fun _ ↦ le_max_right _ _)
  obtain ⟨n, hn⟩ := ((ha.prodMk_nhds hb).eventually (ho.mem_nhds (hd rfl))).exists
  exact hbad (u n) hn

/-- Maps to a space with a Gδ diagonal are constant on a final segment. -/
theorem stable {f : L → Y} (hf : Continuous f) (hd : IsGδ (diagonal Y)) :
    ∃ b : L, ∀ x y, b ≤ x → b ≤ y → f x = f y := by
  obtain ⟨U, ho, he⟩ := hd.eq_iInter_nat
  let g (p : L × L) := (f p.1, f p.2)
  have hg : Continuous g := (hf.comp continuous_fst).prodMk (hf.comp continuous_snd)
  have ha (n : ℕ) : diagonal L ⊆ g ⁻¹' U n :=
    fun p hp ↦ iInter_subset U n (he.subset (show f p.1 = f p.2 from congrArg f hp))
  choose a ha using fun n ↦ final_square bound ((ho n).preimage hg) (ha n)
  obtain ⟨b, hb⟩ := bound _ (countable_range a)
  refine ⟨b, fun x y hx hy ↦ ?_⟩
  exact he.symm.subset (mem_iInter.mpr fun n ↦ ha n
    (show (x,y) ∈ Ici (a n) ×ˢ Ici (a n) from
      ⟨(hb (mem_range_self n)).trans hx, (hb (mem_range_self n)).trans hy⟩))

/-- A single final segment works for all values of a separable parameter. -/
theorem stable_prod [SeparableSpace X] [T2Space Y] {f : L × X → Y}
    (hf : Continuous f) (hd : IsGδ (diagonal Y)) :
    ∃ b : L, ∀ x y, b ≤ x → b ≤ y → ∀ t : X, f (x, t) = f (y, t) := by
  obtain ⟨D, hc, hd'⟩ := exists_countable_dense X
  choose a ha using fun t : D ↦ stable bound
    (hf.comp (continuous_id.prodMk (continuous_const (y := t.val)))) hd
  have := hc.to_subtype
  obtain ⟨b, hb⟩ := bound _ (countable_range a)
  refine ⟨b, fun x y hx hy t ↦ ?_⟩
  have he : IsClosed {t | f (x, t) = f (y, t)} :=
    isClosed_eq (hf.comp (continuous_const.prodMk continuous_id))
      (hf.comp (continuous_const.prodMk continuous_id))
  exact closure_minimal (fun s hs ↦ ha ⟨s, hs⟩ x y
    ((hb (mem_range_self _)).trans hx) ((hb (mem_range_self _)).trans hy)) he (hd' t)

end TopologyByExample.ChartGood
