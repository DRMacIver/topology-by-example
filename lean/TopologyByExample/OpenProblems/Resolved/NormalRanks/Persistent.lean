/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Bounded
import Mathlib.Tactic

/-!
# Persistent prefixes

A prefix persists for a set if each of its neighborhoods meets the
projection of that set above every prescribed tail threshold. By the size
of the prefix space we can enforce persistence with a single threshold.
By the P-space property we can fix how far out all the witnesses have
to stay strictly below the endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

namespace Scale

variable (s : Scale)

/-- The strict thresholds allowed at the coordinates. -/
abbrev Cut := {g : ℕ → Ordinal.{0} // ∀ n, g n < (s.κ n).ord}

theorem cuts_bound {I : Type 1} {m : ℕ} (hi : #I < Cardinal.lift.{1} (s.κ m))
    (f : I → ℕ → Ordinal.{0}) (hf : ∀ i n, m ≤ n → f i n < (s.κ n).ord) :
    ∃ b : s.Cut, ∀ i n, m ≤ n → f i n ≤ b.val n := by
  have h (n : ℕ) : ∃ c < (s.κ n).ord, ∀ i, m ≤ n → f i n ≤ c := by
    by_cases hn : m ≤ n
    · obtain ⟨b, hb, hh⟩ := small_bound (s.κ_isRegular n)
        (hi.trans_le (Cardinal.lift_le.mpr (s.κ_strictMono.monotone hn)))
        (fun i ↦ f i n) (fun i ↦ hf i n hn)
      exact ⟨b, hb, fun i _ ↦ hh i⟩
    exact ⟨0, (s.highLast n).1, fun _ ht ↦ (hn ht).elim⟩
  choose b hb he using h
  exact ⟨⟨b, hb⟩, fun i n ↦ he n i⟩

/-- The prefixes approximated from above every tail threshold. -/
def core (A : Set s.Pt) (m : ℕ) : Set (s.Front m) :=
  ⋂ g : s.Cut, closure (s.pre m '' (A ∩ s.tail m g.val))

theorem closed_core (A : Set s.Pt) (m : ℕ) : IsClosed (s.core A m) :=
  isClosed_iInter fun _ ↦ isClosed_closure

theorem capture (A : Set s.Pt) (m : ℕ) :
    ∃ b : s.Cut, ∀ x ∈ A, x ∈ s.tail m b.val → s.pre m x ∈ s.core A m := by
  classical
  have pick (p : s.Front m) : ∃ g : s.Cut,
      p ∈ closure (s.pre m '' (A ∩ s.tail m g.val)) → p ∈ s.core A m := by
    by_cases h : p ∈ s.core A m
    · exact ⟨⟨fun _ ↦ 0, fun n ↦ (s.highLast n).1⟩, fun _ ↦ h⟩
    unfold core at h
    simp only [mem_iInter, not_forall] at h
    exact h.imp fun g hg hp ↦ (hg hp).elim
  choose g hg using pick
  obtain ⟨b, hb⟩ := s.cuts_bound (s.mk_front m) (fun p ↦ (g p).val)
    (fun p n _ ↦ (g p).property n)
  refine ⟨b, fun x hx ht ↦ hg (s.pre m x) (subset_closure ?_)⟩
  exact ⟨x, ⟨hx, fun n hn ↦ (hb _ n hn).trans_lt (ht n hn)⟩, rfl⟩

/-- Witnesses may be required to avoid all endpoints from this position on. -/
def Avoid (A : Set s.Pt) {m : ℕ} (p : s.Front m) (l : ℕ) : Prop :=
  ∀ V ∈ 𝓝 p, ∀ g : s.Cut, ∃ x ∈ A, s.pre m x ∈ V ∧ x ∈ s.tail m g.val ∧
    ∀ n ≥ l, (x.seq n).val < (s.κ n).ord

theorem avoid_of_core {A m} {p : s.Front m} (hp : p ∈ s.core A m) :
    ∃ l, s.Avoid A p l := by
  classical
  by_contra! hn
  unfold Avoid at hn
  push Not at hn
  choose V hv g hg using hn
  have hv' : (⋂ l, interior (V l)) ∈ 𝓝 p :=
    (PSpace.isOpen_iInter _ (fun _ ↦ isOpen_interior)).mem_nhds
      (mem_iInter.mpr fun l ↦ mem_interior_iff_mem_nhds.mpr (hv l))
  choose b hb he using fun n ↦
    (s.highLast n).2 (fun l ↦ (g l).val n) (fun l ↦ (g l).property n)
  let c : s.Cut := ⟨b, hb⟩
  have h : p ∈ closure (s.pre m '' (A ∩ s.tail m b)) := mem_iInter.mp hp c
  obtain ⟨_, hvx, x, ⟨hx, ht⟩, rfl⟩ := mem_closure_iff_nhds.mp h _ hv'
  obtain ⟨l, hl⟩ := eventually_atTop.mp (Pt.below s x)
  obtain ⟨n, hn', he'⟩ := hg l x hx (interior_subset (mem_iInter.mp hvx l))
    (fun n hnm ↦ (he n l).trans (ht n hnm))
  exact (hl n hn').not_ge he'

theorem Avoid.mono {s : Scale} {A m p l k} (h : s.Avoid A (m := m) p l) (hl : l ≤ k) :
    s.Avoid A p k := by
  intro V hv g
  obtain ⟨x, hx, hu, ht, hd⟩ := h V hv g
  exact ⟨x, hx, hu, ht, fun n hn ↦ hd n (hl.trans hn)⟩

end Scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
