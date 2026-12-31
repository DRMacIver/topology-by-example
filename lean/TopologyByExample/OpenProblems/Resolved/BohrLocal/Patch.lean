/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Persist

/-!
# A finite colouring of decompositions of parameters

For each parameter sum choose a row covering the intersection of
the tests on its summands. Every character of that row splits across
the two tests. A colour specifies the row and all the splitting slots.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {r : D → E} {N : ℕ} [NeZero N]

/-- All the data needed to choose a row and split its entries. -/
abbrev Slot (N m k l : ℕ) := Fin k × (Fin l → Code N m × Code N m)

/-- A local choice of matrices and finite decompositions. -/
structure Patch (r : D → E) (N m k l : ℕ) where
  /-- The open set of characters where the same finite bounds work. -/
  U : Set (Dual E)
  ho : IsOpen U
  hn : U.Nonempty
  /-- Candidate rows of characters on the domain for each character on the target. -/
  W : Dual E → Fin k → Fin l → Dual D
  /-- The finite list of characters annihilating the chosen kernel for each parameter. -/
  a : Dual E → Code N m → Dual D
  good : ∀ b ∈ U, ∀ i, Good r b (W b i)
  split : ∀ c d : Dual E, c + d ∈ U → Persistent r m d →
    ∃ t : Slot N m k l, (K (W (c + d) t.1)).index ≤ bound N m ∧
      ∀ j, a c (t.2 j).1 + a d (t.2 j).2 = W (c + d) t.1 j

theorem patches (hD : ∀ x : D, N • x = 0) (hr : Matches r) (h0 : r 0 = 0) :
    ∃ m k l, Nonempty (Patch r N m k l) := by
  classical
  obtain ⟨m, h⟩ := uniform hD hr h0
  choose y hy using h
  choose a ha using fun b ↦ annihilator hD (y b)
  obtain ⟨k, l, U, ho, hn, hw⟩ := list_bound hD hr m
  have hW (b : Dual E) : ∃ W, b ∈ U → (b, W) ∈ closure (Lists r m k l) := by
    by_cases hb : b ∈ U
    · exact (hw b hb).imp fun _ h _ ↦ h
    exact ⟨0, fun h ↦ (hb h).elim⟩
  choose W hW using hW
  refine ⟨m, k, l, ⟨U, ho, hn, W, a, fun b hb ↦ still_good hD (hW _ hb),
    fun c d hcd hd ↦ ?_⟩⟩
  obtain ⟨i, hi⟩ := still_covers (hW _ hcd) hd (hy c) (hy d)
  have hs (j : Fin l) : ∃ p : Code N m × Code N m,
      a c p.1 + a d p.2 = W (c + d) i j := by
    have hle : K (y c) ⊓ K (y d) ≤ (W (c + d) i j).ker :=
      fun _ hx ↦ mem_K.mp (hi hx) j
    obtain ⟨u, v, hu, hv, he⟩ := split_character hle
    obtain ⟨p, rfl⟩ := ha c u hu
    obtain ⟨q, rfl⟩ := ha d v hv
    exact ⟨(p, q), he⟩
  choose p hp using hs
  obtain ⟨_, hb⟩ := index_pair hD (y c) (y d)
  exact ⟨(i, p), (Nat.le_of_dvd AddSubgroup.index_pos (AddSubgroup.index_dvd_of_le hi)).trans hb,
    hp⟩

end TopologyByExample.OpenProblems.Resolved.BohrLocal
