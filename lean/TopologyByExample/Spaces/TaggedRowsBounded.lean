/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsClosure
public import TopologyByExample.Spaces.TaggedRowsDense

/-!
# Deciding countably many bounds at once

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Matrix

namespace Condition

variable {T : Template}

variable (Z : Condition T → Label → Height → Prop)

/-- There can be no countable bound on one of the sections. -/
def Bad (p : Condition T) : Prop :=
  ∃ d, ∀ q ≤ p, ∀ S : Set Height, S.Countable → ∃ r ≤ q, ∃ i ∉ S, Z r d i

/-- All further entries on this label lie on columns already included. -/
def Decided (p : Condition T) (d : Label) : Prop :=
  ∀ r ≤ p, ∀ i, Z r d i → i ∈ p.cols

theorem stronger {p q : Condition T} {d} (h : q ≤ p) (hd : Decided Z p d) :
    Decided Z q d :=
  fun r hr i hi ↦ h.cols (hd r (hr.trans h) i hi)

variable {p : Condition T}

theorem one (hh : ¬ ∃ q ≤ p, Bad Z q) (q : Condition T) (hq : q ≤ p) (d : Label) :
    ∃ r ≤ q, Decided Z r d := by
  have h : ¬ ∀ r ≤ q, ∀ S : Set Height, S.Countable → ∃ t ≤ r, ∃ i ∉ S, Z t d i :=
    fun hn ↦ hh ⟨q, hq, d, hn⟩
  push Not at h
  obtain ⟨r, hr, S, hs, h⟩ := h
  obtain ⟨t, ht, hc⟩ := commit r hs
  exact ⟨t, ht.trans hr, fun s hs i hi ↦ hc (by_contra fun hn ↦ h s (hs.trans ht) i hn hi)⟩

theorem many (hh : ¬ ∃ q ≤ p, Bad Z q) (q : Condition T) (hq : q ≤ p) :
    ∃ r ≤ q, ∀ d ∈ q.rows, Decided Z r d := by
  obtain ⟨u, hu⟩ := q.hr.exists_eq_range ⟨anchor, q.ha⟩
  let P := {s : Condition T // s ≤ p}
  choose g hg using show ∀ n : ℕ, ∀ s : P, ∃ t : P, t.val ≤ s.val ∧ Decided Z t.val (u n) from by
    intro n s
    obtain ⟨t, ht, hd⟩ := one Z hh _ s.property (u n)
    exact ⟨⟨t, ht.trans s.property⟩, ht, hd⟩
  let f : ℕ → P := Nat.rec ⟨q, hq⟩ g
  obtain ⟨r, hr⟩ := closed (f := fun n ↦ (f n).val) fun n ↦ (hg n (f n)).1
  refine ⟨r, hr 0, fun d hd ↦ ?_⟩
  obtain ⟨n, rfl⟩ := (hu ▸ hd : d ∈ range u)
  exact stronger Z (hr (n + 1)) (hg n (f n)).2

theorem decide (p : Condition T) :
    ∃ q ≤ p, Bad Z q ∨ ∀ d ∈ q.rows, Decided Z q d := by
  by_cases hh : ∃ q ≤ p, Bad Z q
  · exact hh.imp fun _ h ↦ ⟨h.1, Or.inl h.2⟩
  let P := {s : Condition T // s ≤ p}
  choose g hg using show ∀ s : P, ∃ t : P, t.val ≤ s.val ∧
      ∀ d ∈ s.val.rows, Decided Z t.val d from by
    intro s
    obtain ⟨t, ht, hd⟩ := many Z hh _ s.property
    exact ⟨⟨t, ht.trans s.property⟩, ht, hd⟩
  let f : ℕ → P := Nat.rec ⟨p, le_rfl⟩ fun _ ↦ g
  obtain ⟨q, hq, he⟩ := lower (f := fun n ↦ (f n).val) fun n ↦ (hg (f n)).1
  refine ⟨q, hq 0, Or.inr fun d hd ↦ ?_⟩
  rw [he] at hd
  obtain ⟨n, hn⟩ := mem_iUnion.mp hd
  exact stronger Z (hq (n + 1)) ((hg (f n)).2 d hn)

end Condition

end Matrix

end TopologyByExample.TaggedRows
