/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Amalgamation

/-!
# Properness of the support forcing

Close the supports under witnesses to each incoming move in the
properness game. At the end of the play, adding the union as a top
support supplies the condition for predensity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

universe u

open Set Filter Order
open SetTheory

open OrdinalCopies

namespace Setup

variable {X : Type u} [TopologicalSpace X] {D : Setup X}

variable (p : D.Chain)

/-- The hull after finitely many moves. -/
def play (L : List (Set D.Chain)) : Set (Code X) :=
  D.rules.hull p.atoms {E | E ∈ L}

theorem play_count (L : List (Set D.Chain)) : (play p L).Countable :=
  D.rules.count p.finite_atoms.countable L.finite_toSet.countable

variable (E : ℕ → Set D.Chain)

/-- The support including move n. -/
def level (n : ℕ) : Set (Code X) := play p ((List.range (n + 1)).map E)

theorem level_mono : Monotone (level p E) := by
  intro n m h
  apply D.rules.mono
  intro S hs
  obtain ⟨k, hk, rfl⟩ := List.mem_map.mp hs
  exact List.mem_map.mpr ⟨k, List.mem_range.mpr
    ((List.mem_range.mp hk).trans_le (Nat.succ_le_succ h)), rfl⟩

/-- All the codes recorded during the game. -/
def master : D.Support where
  val := ⋃ n, level p E n
  count := countable_iUnion fun _ ↦ play_count _ _
  closed := by
    intro s hs hf
    obtain ⟨n, hn⟩ := finite_stage (level_mono p E) hf hs
    exact fun _ h ↦ mem_iUnion.mpr ⟨n, D.rules.closed p.atoms hn hf (Or.inl h)⟩

theorem master_mem : p.atoms ⊆ (master p E).val :=
  (D.rules.seed _ _).trans (subset_iUnion (level p E) 0)

theorem master_records (n : ℕ) : Records (master p E) (E n) := by
  intro s hs hf
  obtain ⟨m, hm⟩ := finite_stage (level_mono p E) hf hs
  let k := max n m
  have hk : E n ∈ (List.range (k + 1)).map E :=
    List.mem_map.mpr ⟨n, List.mem_range.mpr (Nat.lt_succ_of_le (le_max_left _ _)), rfl⟩
  refine fun _ h ↦ mem_iUnion.mpr ⟨k, ?_⟩
  have hsub : s ⊆ level p E k := hm.trans (level_mono p E (le_max_right _ _))
  exact D.rules.closed p.atoms hsub hf (Or.inr (mem_iUnion₂.mpr ⟨E n, hk, h⟩))

/-- The finite support chains with escape constraints form a proper forcing. -/
theorem isProper (D : Setup X) : IsProper D.Chain := by
  intro p
  refine ⟨fun L ↦ {r | r.atoms ⊆ play p L},
    fun L ↦ Chain.count_chains (play_count p L), ?_⟩
  intro E he
  obtain ⟨q, hpq, haq, -⟩ := p.top (master p E) (master_mem p E) 0
  refine ⟨q, hpq, ?_⟩
  intro n r hr
  obtain ⟨b, hb, hrb⟩ := he n r
  have ha : master p E ∈ b.val := (le_trans hr hrb).1 haq
  obtain ⟨s, hs, hm, hc⟩ := compatible_record ha hb (master_records p E n)
  obtain ⟨m, hsm⟩ := finite_stage (level_mono p E) s.finite_atoms hm
  exact ⟨s, ⟨hs, mem_iUnion.mpr ⟨m, hsm⟩⟩, Compatible.of_le_left hrb hc⟩

end Setup

end TopologyByExample.Bisequential
