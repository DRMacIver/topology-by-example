/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HittingPrinciples
public import TopologyByExample.Theorems.TinyBundle001

/-!
# Small ω-hitting subfamilies and the splitting number

If every ω-hitting family has an ω-hitting subfamily of size at most `ℵ₁`, then `𝔰 = ℵ₁`. The
graphs of the characteristic functions of all sets of naturals form an ω-hitting family. If the
graphs belonging to a family of sets meet both `Y × {0}` and `Y × {1}` in infinite sets, for each
infinite set `Y`, then the family is splitting.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set

namespace TopologyByExample.Alpha

open CardinalCharacteristics

/-- The graph of the characteristic function of a set, with `2 n + 1` for the pair of `n` and one,
and `2 n` for the pair of `n` and zero. -/
private def graph (S : Set ℕ) : Set ℕ := {x | x / 2 ∈ S ↔ x % 2 = 1}

private theorem odd_mem_graph {S : Set ℕ} {n : ℕ} : 2 * n + 1 ∈ graph S ↔ n ∈ S := by
  have h1 : (2 * n + 1) / 2 = n := by lia
  have h2 : (2 * n + 1) % 2 = 1 := by lia
  simp [graph, h1, h2]

private theorem even_mem_graph {S : Set ℕ} {n : ℕ} : 2 * n ∈ graph S ↔ n ∉ S := by
  simp [graph]

private theorem infinite_graph (S : Set ℕ) : (graph S).Infinite := by
  classical
  let f (n : ℕ) : ℕ := if n ∈ S then 2 * n + 1 else 2 * n
  have hf : Function.Injective f := fun m n h ↦ by
    dsimp only [f] at h
    split_ifs at h <;> lia
  refine (infinite_range_of_injective hf).mono ?_
  rintro _ ⟨n, rfl⟩
  dsimp only [f]
  split_ifs with h
  · exact odd_mem_graph.mpr h
  · exact even_mem_graph.mpr h

/-- Countably many infinite sets are met by one graph in infinite sets. -/
private theorem omegaHitting_range_graph : OmegaHitting (range graph) := by
  intro A hA
  -- Choose points of all the sets, each infinitely often, with increasing halves.
  have hex (i m : ℕ) : ∃ x ∈ A i, m < x / 2 := by
    obtain ⟨x, hx, h⟩ := (hA i).exists_gt (2 * m + 2)
    exact ⟨x, hx, by lia⟩
  choose g hgA hg using hex
  let x : ℕ → ℕ := fun n ↦ Nat.rec (g 0 0) (fun n y ↦ g (n + 1).unpair.1 (y / 2)) n
  have hxA (n : ℕ) : x n ∈ A n.unpair.1 := by
    cases n with
    | zero => exact hgA 0 0
    | succ n => exact hgA _ _
  have hmono : StrictMono fun n ↦ x n / 2 := strictMono_nat_of_lt_succ fun n ↦ hg _ _
  refine ⟨_, ⟨{m | ∃ n, x n / 2 = m ∧ x n % 2 = 1}, rfl⟩, fun i ↦ ?_⟩
  have hx (n : ℕ) : x n ∈ graph {m | ∃ n, x n / 2 = m ∧ x n % 2 = 1} := by
    refine ⟨fun ⟨k, hk, h⟩ ↦ hmono.injective hk ▸ h, fun h ↦ ⟨n, rfl, h⟩⟩
  have hinj : Function.Injective fun k ↦ x (Nat.pair i k) := fun k l h ↦ by
    have := hmono.injective (congrArg (· / 2) h)
    exact (Nat.pair_eq_pair.mp this).2
  refine (infinite_range_of_injective hinj).mono ?_
  rintro _ ⟨k, rfl⟩
  exact ⟨by simpa using hxA (Nat.pair i k), hx _⟩

/-- The small hitting principle implies `𝔰 = ℵ₁`. -/
theorem SmallHitting.splittingNumber_eq (h : SmallHitting) : splittingNumber = ℵ₁ := by
  obtain ⟨G, hG, hc, hhit⟩ := h (range graph) (by rintro _ ⟨S, rfl⟩; exact infinite_graph S)
    omegaHitting_range_graph
  refine le_antisymm ?_ aleph_one_le_splittingNumber
  have hG' : ∀ B ∈ G, ∃ S, graph S = B := fun B hB ↦ hG hB
  choose! S hS using hG'
  suffices hs : IsSplitting (S '' G) from hs.splittingNumber_le.trans (mk_image_le.trans hc)
  intro Y hY
  let A (i : ℕ) : Set ℕ := if i = 0 then (2 * · + 1) '' Y else (2 * ·) '' Y
  obtain ⟨B, hB, hBA⟩ := hhit A fun i ↦ by
    dsimp only [A]
    split_ifs
    · exact hY.image fun m _ n _ h ↦ by simpa using h
    · exact hY.image fun m _ n _ h ↦ by simpa using h
  refine ⟨S B, mem_image_of_mem S hB, ?_, ?_⟩
  · refine Infinite.of_image (2 * · + 1) ((hBA 0).mono ?_)
    rintro _ ⟨⟨n, hn, rfl⟩, h⟩
    rw [← hS B hB] at h
    exact ⟨n, ⟨hn, odd_mem_graph.mp h⟩, rfl⟩
  · refine Infinite.of_image (2 * ·) ((hBA 1).mono ?_)
    rintro _ ⟨⟨n, hn, rfl⟩, h⟩
    rw [← hS B hB] at h
    exact ⟨n, ⟨hn, even_mem_graph.mp h⟩, rfl⟩

end TopologyByExample.Alpha
