/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableDeletion
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Rothberger selections after countable deletions

Choose original neighbourhoods on the even turns and cover the countably many
exceptions on the odd turns. Working with neighbourhoods instead of whole open
sets allows an arbitrary original topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

open CoverGames

private theorem select_nhds {X : Type*} [TopologicalSpace X] [Nonempty X]
    (h : Wins .point .one .sequence X) (V : ℕ → X → Set X)
    (ho : ∀ n x, IsOpen (V n x)) (hc : ∀ n x, x ∈ V n x) :
    ∃ f : ℕ → X, ∀ x, ∃ n, x ∈ V n (f n) := by
  obtain ⟨F, _, hw⟩ := h.out
  have hl (n : ℕ) : Legal .point (range (V n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr (ho n), fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact ⟨_, mem_range_self x, singleton_subset_iff.mpr (hc n x)⟩
  obtain ⟨hs, hcov⟩ := hw (fun n ↦ range (V n)) hl
  choose u hu using fun n ↦ (hs n).2
  have hmem (n : ℕ) : u n ∈ range (V n) := (hs n).1 (hu n ▸ mem_singleton _)
  choose f hf using hmem
  refine ⟨f, fun x ↦ ?_⟩
  obtain ⟨w, hw, hx⟩ := hcov {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  rw [hu n, mem_singleton_iff] at hn
  exact ⟨n, by rw [hf n, ← hn]; exact singleton_subset_iff.mp hx⟩

/-- Continuous surjections preserve the Rothberger property. -/
theorem CoverGames.Wins.rothberger_image {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {g : X → Y} (h : Wins .point .one .sequence X)
    (hg : Continuous g) (hs : Function.Surjective g) : Wins .point .one .sequence Y := by
  refine of_choices fun U hu ↦ ?_
  rcases isEmpty_or_nonempty X with he | he
  · choose u hmem using fun n ↦ (hu n).1
    exact ⟨u, hmem, fun y ↦ (he.false (hs y).choose).elim⟩
  choose V hv hx using fun n x ↦ pick (g x) _ (hu n)
  obtain ⟨f, hf⟩ := select_nhds h (fun n x ↦ g ⁻¹' V n x)
    (fun n x ↦ ((hu n).2.1 _ (hv n x)).preimage hg) hx
  refine ⟨fun n ↦ V n (f n), fun n ↦ hv n _, fun y ↦ ?_⟩
  obtain ⟨x, rfl⟩ := hs y
  exact hf x

namespace CountableDeletion

/-- The countable-deletion refinement of any Rothberger space is Rothberger. -/
theorem rothberger_of_rothberger {X : Type} [TopologicalSpace X]
    (h : Wins .point .one .sequence X) : Wins .point .one .sequence (CountableDeletion X) := by
  classical
  refine of_choices fun U hu ↦ ?_
  rcases isEmpty_or_nonempty X with he | he
  · choose u hmem using fun n ↦ (hu n).1
    exact ⟨u, hmem, fun x ↦ (he.false (out x)).elim⟩
  choose W hw hx using fun n x ↦ pick (mk x) _ (hu (2 * n))
  choose V hv hm C hc hs using fun n x ↦
    isOpenIff.mp ((hu (2 * n)).2.1 _ (hw n x)) _ (hx n x)
  obtain ⟨f, hf⟩ := select_nhds h V hv hm
  obtain ⟨g, hg⟩ := countable_iff_exists_subset_range.mp
    (countable_iUnion fun n ↦ hc n (f n))
  choose T ht htg using fun n ↦ pick (mk (g n)) _ (hu (2 * n + 1))
  refine ⟨fun k ↦ if k % 2 = 0 then W (k / 2) (f (k / 2)) else T (k / 2),
    fun k ↦ ?_, fun y ↦ ?_⟩
  · dsimp only
    split_ifs with hk
    · convert hw (k / 2) (f (k / 2)) using 2; omega
    · convert ht (k / 2) using 2; omega
  obtain ⟨n, hn⟩ := hf (out y)
  by_cases hy : out y ∈ C n (f n)
  · obtain ⟨m, hm⟩ := hg (mem_iUnion.mpr ⟨n, hy⟩)
    refine ⟨2 * m + 1, ?_⟩
    dsimp only
    rw [ite_eq_right (by omega), show (2 * m + 1) / 2 = m by omega]
    exact (show mk (g m) = y from hm) ▸ htg m
  exact ⟨2 * n, by simpa using hs n (f n) y hn hy⟩

end CountableDeletion

end TopologyByExample
