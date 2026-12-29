/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.IdealGroups.Ranks
import Mathlib.SetTheory.Ordinal.Family

/-!
# A single closed set capturing all null sequences

Combine countably many scattered sets catching sequences infinitely often.
Passing to subsequences turns this into eventual containment. Of the
resulting closed capturing sets, choose one of least possible rank at
the identity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.IdealGroups

open AnalyticGroups

/-- A closed ranked set capturing all null sequences. The ordinal bounds all
ranks off the identity strictly. -/
structure Trap (G : Type) [Group G] [TopologicalSpace G] (α : Ordinal.{0}) where
  /-- The capturing set. -/
  carrier : Set G
  /-- The chosen rank function. -/
  rank : G → Ordinal.{0}
  /-- The set is closed. -/
  closed : IsClosed carrier
  /-- Local strict decrease. -/
  ranked : Ranked carrier rank
  /-- Rank bound off the identity. -/
  low : ∀ x ∈ carrier, x ≠ 1 → rank x < α
  /-- Capture of null sequences. -/
  catches : ∀ s : ℕ → G, Tendsto s atTop (𝓝 1) → ∀ᶠ n in atTop, s n ∈ carrier

variable {G : Type} [Group G] [TopologicalSpace G] [Countable G] [T2Space G]

/-- Countably many closed ranked sets catching null sequences infinitely
often suffice for a single capturing set with the same strict bound. -/
theorem trap_of_list (P : ℕ → Set G) (hc : ∀ n, IsClosed (P n))
    (r : ℕ → G → Ordinal.{0}) (hr : ∀ n, Ranked (P n) (r n))
    (α : Ordinal.{0}) (hb : ∀ n, ∀ x ∈ P n, x ≠ 1 → r n x < α)
    (ht : ∀ s : ℕ → G, Tendsto s atTop (𝓝 1) → ∃ i, ∃ᶠ n in atTop, s n ∈ P i) :
    Nonempty (Trap G α) := by
  obtain ⟨U, hU⟩ := shrinking (1 : G)
  let Q (i : ℕ) := P i ∩ closure (U i)
  have hq (i : ℕ) : IsClosed (Q i) := (hc i).inter isClosed_closure
  have hl (x : G) (hx : x ≠ 1) : ∃ k : ℕ, ∀ᶠ y in 𝓝 x, ∀ n, y ∈ Q n → n < k := by
    obtain ⟨k, hk⟩ := not_forall.mp (mt (hU.unique x) hx)
    refine ⟨k, ?_⟩
    filter_upwards [isClosed_closure.isOpen_compl.mem_nhds hk] with y hy n hn
    exact lt_of_not_ge fun h ↦ hy (closure_mono (hU.anti h) hn.2)
  obtain ⟨hs, q, hqr, hqb⟩ := combine hq
    (fun n ↦ (hr n).mono inter_subset_left) α (fun n x h ↦ hb n x h.1) hl
  refine ⟨⟨_, _, hs, hqr, hqb, fun s h ↦ ?_⟩⟩
  by_contra hn
  have h' : ∃ᶠ n in atTop, s n ∉ insert 1 (⋃ n, Q n) := not_eventually.mp hn
  obtain ⟨p, hp, he⟩ := extraction_of_frequently_atTop h'
  have hl' := h.comp hp.tendsto_atTop
  obtain ⟨i, hi⟩ := ht _ hl'
  obtain ⟨n, hn', hu⟩ := (hi.and_eventually
    (hl'.eventually (eventually_mem_set.mpr (hU.nhds i)))).exists
  exact he n (.inr (mem_iUnion.mpr ⟨i, hn', subset_closure hu⟩))

/-- A minimal bound on the ranks off the identity. -/
theorem minimal_trap (hc : Captures (1 : G) ScatteredClosure) :
    ∃ α : Ordinal.{0}, Nonempty (Trap G α) ∧ ∀ β < α, ¬ Nonempty (Trap G β) := by
  obtain ⟨P, hp, ht⟩ := hc
  choose r hr using hp
  let b (p : ℕ × G) := r p.1 p.2
  let S := {α : Ordinal.{0} | Nonempty (Trap G α)}
  have h : S.Nonempty := by
    refine ⟨⨆ p, b p + 1, trap_of_list (fun n ↦ closure (P n))
      (fun _ ↦ isClosed_closure) r hr _ (fun n x _ _ ↦ Ordinal.lt_iSup_add_one b (n, x)) ?_⟩
    intro s hs
    obtain ⟨i, hi⟩ := ht s hs
    exact ⟨i, (hi.mono fun _ hn ↦ subset_closure hn).frequently⟩
  exact ⟨wellFounded_lt.min S h, wellFounded_lt.min_mem S h,
    fun _ hβ h' ↦ wellFounded_lt.not_lt_min S h' hβ⟩

end TopologyByExample.OpenProblems.Resolved.IdealGroups
