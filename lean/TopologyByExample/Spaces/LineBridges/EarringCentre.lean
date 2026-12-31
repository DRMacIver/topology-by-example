/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Hub
public import TopologyByExample.Theorems.LineBridges.Returns
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Spaces.LineBridges.EarringRegular
import all TopologyByExample.Spaces.LineBridges.EarringStars

/-!
# A common fixed point for all nonconstant selfmaps of the bridged earring

Every fourth vertex lies on a circle of increasing index.
Only the common point has every neighbourhood visited in all
sufficiently late blocks of four vertices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

private theorem ordinary_bound {n : ℕ} {p : ℕ × ℝ} (hp : p.1 ≤ n) :
    {y | level (row.base y) ≤ n} ∈ 𝓝 (coord p) := by
  apply mem_of_superset ((coord_open.comp (line_open p.1)).isOpen_range.mem_nhds
    (show coord p ∈ range _ from ⟨p.2, rfl⟩))
  rintro _ ⟨t, rfl⟩
  change (invFun coord (coord (p.1, t))).1 ≤ n
  rw [leftInverse_invFun coord_open.injective]
  exact hp

/-- Each point other than the hub has a neighbourhood whose ordinary
points and bridges have bounded indices. -/
private theorem bounded {x : Space} (h : x ≠ hub) :
    ∃ n, {y | level y ≤ n} ∈ 𝓝 x := by
  rcases x with y | ⟨⟨⟩, k⟩
  · rcases old_cases y with hy | ⟨m, t, hy⟩
    · exact (h hy).elim
    change ∃ n, {z | level z ≤ n} ∈ 𝓝 (row.base y)
    rw [hy]
    exact ⟨m, mem_of_superset (row.open_base.isOpenMap.image_mem_nhds
      (ordinary_bound (p := (m, t)) le_rfl)) (image_subset_iff.mpr (fun _ hy ↦ hy))⟩
  let n := k + circle k + circle (k + 1)
  have a (j : ℕ) (hj : circle j ≤ n) :
      {y | level (row.base y) ≤ n} ∈ 𝓝 (row.mark ((), j)) := by
    change _ ∈ 𝓝 (chart j 0)
    rw [chart_zero]
    exact ordinary_bound hj
  refine ⟨n, mem_of_superset (row.both ((), k) (a k (by dsimp [n]; omega))
    (a (k + 1) (by dsimp [n]; omega))) ?_⟩
  exact insert_subset (show k ≤ n by dsimp [n]; omega) (image_subset_iff.mpr (fun _ hy ↦ hy))

private theorem low_bound {m k : ℕ} (h : 4 * k ≤ m) (h' : m ≤ 4 * k + 3) :
    request k ≤ level (row.vertex () m) := by
  have hl := request_le k
  have e : ∀ n, row.vertex () (2 * n) = row.base (coord (visit n)) := by
    intro n
    rw [row.mark_vertex]
    exact congrArg row.base (chart_zero n)
  rcases (show m = 2 * (2 * k) ∨ m = 2 * (2 * k) + 1 ∨
      m = 2 * (2 * k + 1) ∨ m = 2 * (2 * k + 1) + 1 by omega) with rfl | rfl | rfl | rfl
  · rw [e, even]
    change request k ≤ (invFun coord (coord (rational (index k)))).1
    rw [leftInverse_invFun coord_open.injective]
    exact le_rfl
  · rw [row.joint_vertex]
    change request k ≤ 2 * k
    omega
  · rw [e, odd]
    change request k ≤ (invFun coord (coord (k + 2, √2))).1
    rw [leftInverse_invFun coord_open.injective]
    exact hl.trans (Nat.le_add_right _ _)
  rw [row.joint_vertex]
  change request k ≤ 2 * k + 1
  omega

theorem returns_iff (x : Space) : row.Returns () x 3 ↔ x = hub := by
  constructor
  · intro hr
    by_contra h
    obtain ⟨n, hn⟩ := bounded h
    obtain ⟨N, hN⟩ := hr _ hn
    obtain ⟨k, hk⟩ := scan.surjective (N + n + 1, 0)
    have he : request k = N + n + 1 := by rw [request, hk]
    have := request_le k
    obtain ⟨m, hm, hm', hx⟩ := hN (4 * k) (by omega)
    have := (low_bound hm hm').trans hx
    omega
  rintro rfl U hu
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := high_points ho hm
  refine ⟨4 * (n + 1), fun m h ↦ ?_⟩
  let k := (m + 1) / 4
  refine ⟨2 * (2 * k + 1), by omega, by omega, hv ?_⟩
  rw [row.mark_vertex]
  change row.base (chart (2 * k + 1) 0) ∈ V
  rw [chart_zero, odd]
  exact hn _ (show n < k + 2 by omega)

/-- Every nonconstant continuous selfmap fixes the common point. -/
theorem fixes_hub {f : Space → Space} (hf : Continuous f) (hn : ¬ ∀ x y, f x = f y) :
    f hub = hub := by
  obtain ⟨⟨⟩, h⟩ := row.returns_image row dense hf hn
  exact (returns_iff _).mp (h hub 3 ((returns_iff _).mpr rfl))

theorem fixed_point : FixedPointProperty Space := by
  constructor
  intro f hf
  by_cases h : ∀ x y, f x = f y
  · exact ⟨f hub, h _ _⟩
  exact ⟨hub, fixes_hub hf h⟩

end BridgedEarring

end TopologyByExample.LineBridges
