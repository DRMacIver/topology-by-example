/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderHeights
public import TopologyByExample.Theorems.WeakProductSchedule
import all TopologyByExample.Theorems.PointGames

/-!
# A winning neighbourhood strategy in the ladder height space

Each point lies on just one row and violates only countably many tail
conditions. Schedule these tests after seeing that point in the play.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LadderHeights

private def rowOpen (x : Point) (r : OmegaOne) : Set Point :=
  {y | y.row = r → y.row = x.row ∧ y.ht ≤ x.ht}

private theorem rowOpen_mem (x : Point) (r : OmegaOne) : rowOpen x r ∈ 𝓝 x := by
  refine IsOpen.mem_nhds ?_ (fun _ ↦ ⟨rfl, le_rfl⟩)
  refine ⟨fun y z hy he hl hz ↦ ?_, fun _ _ ↦
    ⟨{r}, ∅, finite_singleton _, finite_empty, by simp, fun y hy ↦ ?_⟩⟩
  · obtain ⟨hr, hm⟩ := hy (he.symm.trans hz)
    exact ⟨he.trans hr, hl.trans hm⟩
  exact .inl (by_contra fun hn ↦ hy (fun h ↦ (hn h).elim))

private def tests (x : Point) :=
  range (rowOpen x) ∪ ((fun δ ↦ (tail δ)ᶜ) '' {δ | x ∉ tail δ})

private theorem countable_failures (x y : Point) :
    {U ∈ tests x | y ∉ U}.Countable := by
  refine ((countable_singleton (rowOpen x y.row)).union
    ((OmegaOne.countable_Iic y.ht).image fun δ ↦ (tail δ)ᶜ)).mono ?_
  rintro _ ⟨(⟨r, rfl⟩ | ⟨δ, _, rfl⟩), hy⟩
  · have h : y.row = r := by_contra fun hn ↦ hy (fun h ↦ (hn h).elim)
    exact .inl (congrArg (rowOpen x) h.symm)
  exact .inr ⟨δ, (not_not.mp hy).2, rfl⟩

/-- Schedule every test violated by any reply, imposing it from some round on. -/
theorem wSpace : WSpace Point := by
  constructor
  intro x
  have hm : ∀ U ∈ tests x, U ∈ 𝓝 x := by
    rintro _ (⟨r, rfl⟩ | ⟨δ, hx, rfl⟩)
    · exact rowOpen_mem _ _
    exact (isClosed_tail δ).isOpen_compl.mem_nhds hx
  obtain ⟨T, ht, he⟩ := WeakProduct.Games.schedule (countable_failures x)
  let V (n : ℕ) (t : Fin n → Point) := ⋂ i : Fin n, ⋂ U ∈ T (t i) n ∩ tests x, U
  refine ⟨V, fun n t ↦ iInter_mem.mpr fun i ↦
    (biInter_mem ((ht (t i) n).subset inter_subset_left)).mpr fun _ h ↦ hm _ h.2, ?_⟩
  intro s hs
  have hit (U) (hu : U ∈ tests x) : ∀ᶠ n in atTop, s n ∈ U := by
    by_cases h : ∀ i, s i ∈ U
    · exact Eventually.of_forall h
    obtain ⟨i, hi⟩ := not_forall.mp h
    filter_upwards [he (s i) U ⟨hu, hi⟩, eventually_gt_atTop i] with n hn hl
    exact mem_iInter₂.mp (mem_iInter.mp (hs n) ⟨i, hl⟩) U ⟨hn, hu⟩
  refine tendsto_nhds.mpr fun U ho hu ↦ ?_
  obtain ⟨R, B, hr, hb, hn, hv⟩ := ho.2 x hu
  have r : ∀ᶠ n in atTop, ∀ t ∈ R, s n ∈ rowOpen x t :=
    (eventually_all_finite hr).mpr fun t _ ↦ hit _ (.inl (mem_range_self t))
  have b : ∀ᶠ n in atTop, ∀ δ ∈ B, s n ∉ tail δ :=
    (eventually_all_finite hb).mpr fun δ h ↦ hit _ (.inr ⟨δ, hn δ h, rfl⟩)
  filter_upwards [r, b] with n h₁ h₂
  by_contra h
  rcases hv (s n) h with h' | ⟨c, hc, ht⟩
  · obtain ⟨he', hl⟩ := h₁ _ h' rfl
    exact h (ho.1 _ _ hu he' hl)
  exact h₂ c hc ht

end TopologyByExample.LadderHeights
