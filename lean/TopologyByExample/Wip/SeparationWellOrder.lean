/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.SuccPred.Basic
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Theorems.WellOrder

/-!
# Well orders of uncountable cofinality are not perfectly normal

Let `α` be a nonempty well order without a greatest element, with the order topology, in which
every countable set is bounded above (for example `ω₁`, or any regular uncountable cardinal). Then
the set of non-isolated points of `α` is closed (in any space, the isolated points form an open
set) but not a Gδ set, so `α` is not perfectly normal.

The two ingredients are:

* an open set containing every non-isolated point contains a tail `Set.Ici c`: otherwise there is
  a strictly increasing sequence outside it, whose supremum is a non-isolated point all of whose
  neighbourhoods meet the sequence;
* no tail consists of non-isolated points, since every successor is isolated.

Countably many tails have a common tail, as the countable set of their starting points is bounded.

## Main statements

* `TopologyByExample.isClosed_setOf_not_isOpen_singleton`: the non-isolated points of any space
  form a closed set.
* `TopologyByExample.not_isGδ_setOf_not_isOpen_singleton`: in a well order as above they do not
  form a Gδ set.
* `TopologyByExample.not_perfectlyNormalSpace_of_bddAbove_of_countable`: such a well order is not
  perfectly normal.

## Tags

well order, ordinal, ω₁, uncountable cofinality, Gδ set, perfectly normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- In any topological space, the non-isolated points form a closed set. -/
theorem isClosed_setOf_not_isOpen_singleton {X : Type*} [TopologicalSpace X] :
    IsClosed {x : X | ¬IsOpen ({x} : Set X)} := by
  rw [← isOpen_compl_iff]
  convert isOpen_biUnion (s := {x : X | IsOpen ({x} : Set X)}) fun x hx ↦ hx using 1
  ext x
  simp

variable {α : Type*} [LinearOrder α] [WellFoundedLT α] [TopologicalSpace α] [OrderTopology α]

/-- In a well order with the order topology, every point other than a greatest element has an
isolated point above it, its successor. -/
theorem exists_le_isOpen_singleton_of_wellFoundedLT [NoMaxOrder α] (c : α) :
    ∃ x, c ≤ x ∧ IsOpen ({x} : Set α) := by
  let := SuccOrder.ofLinearWellFoundedLT α
  refine ⟨Order.succ c, Order.le_succ c, ?_⟩
  convert isOpen_Ioo (a := c) (b := Order.succ (Order.succ c)) using 1
  ext y
  simp only [mem_singleton_iff, mem_Ioo]
  constructor
  · rintro rfl
    exact ⟨Order.lt_succ c, Order.lt_succ _⟩
  · rintro ⟨h₁, h₂⟩
    exact le_antisymm (Order.lt_succ_iff.1 h₂) (Order.succ_le_of_lt h₁)

/-- In a well order with the order topology in which every countable set is bounded above, an
open set containing every non-isolated point contains a tail. -/
theorem exists_Ici_subset_of_setOf_not_isOpen_singleton_subset [NoMaxOrder α] [Nonempty α]
    (h : ∀ s : Set α, s.Countable → BddAbove s) {U : Set α} (hU : IsOpen U)
    (hLU : {x : α | ¬IsOpen ({x} : Set α)} ⊆ U) : ∃ c, Ici c ⊆ U := by
  by_contra! hc
  choose f hcf hfU using fun c ↦ not_subset.1 (hc c)
  choose g hg using fun c : α ↦ exists_gt c
  let a : ℕ → α := fun n ↦ Nat.rec (f (Classical.arbitrary α)) (fun _ x ↦ f (g x)) n
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ (hg (a n)).trans_le (hcf (g (a n)))
  have haU (n : ℕ) : a n ∉ U := by
    cases n with
    | zero => exact hfU _
    | succ n => exact hfU _
  obtain ⟨s, hs⟩ := exists_isLUB_and_exists_isGLB_of_wellFoundedLT.1 _ (range_nonempty a)
    (h _ (countable_range a))
  -- every neighbourhood of the supremum meets the sequence
  have hmeet {V : Set α} (hV : V ∈ 𝓝 s) : ∃ n, a n ∈ V := by
    obtain ⟨l, hl, hlV⟩ := exists_Ioc_subset_of_mem_nhds hV
      ⟨a 0, (ha (Nat.zero_lt_one)).trans_le (hs.1 (mem_range_self 1))⟩
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := (lt_isLUB_iff hs).1 hl
    exact ⟨n, hlV ⟨hn, hs.1 (mem_range_self n)⟩⟩
  have hsL : ¬IsOpen ({s} : Set α) := fun hs' ↦ by
    obtain ⟨n, hn⟩ := hmeet (hs'.mem_nhds rfl)
    exact (ha (Nat.lt_succ_self n)).not_ge (hn ▸ hs.1 (mem_range_self (n + 1)))
  obtain ⟨n, hn⟩ := hmeet (hU.mem_nhds (hLU hsL))
  exact haU n hn

/-- In a nonempty well order without a greatest element, with the order topology, in which every
countable set is bounded above, the non-isolated points do not form a Gδ set. -/
theorem not_isGδ_setOf_not_isOpen_singleton [NoMaxOrder α] [Nonempty α]
    (h : ∀ s : Set α, s.Countable → BddAbove s) :
    ¬IsGδ {x : α | ¬IsOpen ({x} : Set α)} := by
  intro hG
  obtain ⟨U, hUo, hU⟩ := isGδ_iff_eq_iInter_nat.1 hG
  choose c hc using fun n ↦ exists_Ici_subset_of_setOf_not_isOpen_singleton_subset h (hUo n)
    (hU ▸ iInter_subset _ n)
  obtain ⟨b, hb⟩ := h _ (countable_range c)
  obtain ⟨x, hbx, hx⟩ := exists_le_isOpen_singleton_of_wellFoundedLT b
  have : x ∈ ⋂ n, U n :=
    mem_iInter.2 fun n ↦ hc n ((hb (mem_range_self n)).trans hbx)
  rw [← hU] at this
  exact this hx

/-- A nonempty well order without a greatest element, with the order topology, in which every
countable set is bounded above (such as `ω₁`) is not perfectly normal. -/
theorem not_perfectlyNormalSpace_of_bddAbove_of_countable [NoMaxOrder α] [Nonempty α]
    (h : ∀ s : Set α, s.Countable → BddAbove s) : ¬PerfectlyNormalSpace α := fun _ ↦
  not_isGδ_setOf_not_isOpen_singleton h isClosed_setOf_not_isOpen_singleton.isGδ

end TopologyByExample
