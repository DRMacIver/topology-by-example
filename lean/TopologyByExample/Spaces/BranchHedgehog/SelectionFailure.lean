/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.TipTails
public import TopologyByExample.Theorems.BranchHedgehog.Outer
public import TopologyByExample.Theorems.CompactTraceChoices
import all TopologyByExample.Theorems.CompactTraceSelection

/-!
# A diagonal obstruction to the k-Menger property

Group the tips according to distinct constant branches and
leave out the empty word. No row lies in a compact set, but
every choice of one term per row converges to the root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open CoverGames

private theorem first_digit (h : Branch) (n : ℕ) :
    (cut h (n + 1)).head? = some (h 0) := by
  obtain ⟨s, hs⟩ := cut_prefix h (show 1 ≤ n + 1 from Nat.succ_pos n)
  rw [← hs]
  rfl

theorem diagonal (f : ℕ → ℕ) :
    Tendsto (fun i ↦ row (fun _ ↦ i) (f i + 1)) atTop (𝓝 root) := by
  apply tendsto_root
  · intro v
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop (v.head?.getD 0)] with i hi
    have he : v ≠ cut (fun _ ↦ i) (f i + 1) := by
      rintro rfl
      rw [first_digit] at hi
      exact (lt_irrefl i) hi
    simp [row, tip, he]
  intro h
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop (h 0)] with i hi
  have hm : cut (fun _ ↦ i) (f i + 1) ∉ range (cut h) := by
    rintro ⟨_ | n, he⟩
    · exact Nat.zero_ne_add_one _ (length_eq he)
    have hd := congrArg List.head? he
    rw [first_digit, first_digit] at hd
    exact hi.ne (Option.some.inj hd)
  exact (along_off h hm _).symm

theorem not_k_menger : ¬ Wins .compact .fin .sequence Space := by
  intro h
  let a (j : ℕ) := row (fun _ ↦ j.unpair.1) (j.unpair.2 + 1)
  have hp (i) : range (Nat.pair i) ∉ compactTraces a := by
    rintro ⟨K, hk, hs⟩
    obtain ⟨U, -, hu, ht⟩ := escape_compact (escape (fun _ ↦ i)) hk
    obtain ⟨n, hn⟩ := ((tendsto_add_atTop_nat 1).eventually ht).exists
    exact hn (hu (hs ⟨Nat.pair i n, mem_range_self n, by simp [a]⟩))
  obtain ⟨g, hg, hn⟩ := compactTraces.select_of_kMenger h _ hp
  choose f hf using hg
  refine hn ⟨_, (diagonal f).isCompact_insert_range, ?_⟩
  rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
  rw [← hf]
  exact mem_insert_of_mem _ ⟨i, by simp [a]⟩

end TopologyByExample.BranchHedgehog
