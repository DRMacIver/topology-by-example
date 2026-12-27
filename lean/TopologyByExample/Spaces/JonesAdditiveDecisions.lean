/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveSystems
public import TopologyByExample.Spaces.JonesAdditiveExtension
public import TopologyByExample.Spaces.CDHBernsteinAmbient

/-!
# Deciding a pair of ambient dense sets

Either pin one height that prevents the pair from surviving, or
record all its points and a motion taking the first set onto the
second. In either case the decision persists.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open JonesGraph CDHBernstein

namespace System

variable {A : System} {f : ℝ → ℝ}

/-- Every solution containing both sets admits a specified match. -/
def Decided (D E : Set Plane) (A : System) : Prop :=
  ∀ f, Models A.val f → D ∪ E ⊆ graph f →
    ∃ m : Motion, Law.move m ∈ A.val ∧ m.skew '' D = E

theorem decided_mono (D E : Set Plane) : Monotone (Decided D E) := by
  intro A B h ha f hf hd
  obtain ⟨m, hm, he⟩ := ha f (hf.mono h) hd
  exact ⟨m, h hm, he⟩

theorem decide_dense (ha : A.val.Countable) (D E : Test Plane) :
    ∃ B : System, A ≤ B ∧ B.val.Countable ∧ Decided D.val E.val B := by
  obtain ⟨g, hg⟩ := A.property.1
  by_cases hs : D.val ∪ E.val ⊆ graph g
  · have h : Pair g D.val E.val :=
      ⟨D.property.2, E.property.2, fun _ hp ↦ hs (Or.inl hp), fun _ hp ↦ hs (Or.inr hp)⟩
    have hc := ha.union ((D.property.1.union E.property.1).image Law.pin)
    have ht := hg.record (D := D.val ∪ E.val) (fun _ hp ↦ hs hp)
    obtain ⟨m, hm, he⟩ := extend ht h hc D.property.1 E.property.1
    exact ⟨⟨_, hm, mem_insert_of_mem _ (Or.inl A.property.2)⟩,
      subset_union_left.trans (subset_insert _ _), hc.insert _,
      fun _ _ _ ↦ ⟨m, mem_insert _ _, he⟩⟩
  obtain ⟨p, hp, hn⟩ := not_subset.mp hs
  refine ⟨⟨_, ⟨_, hg.insert_pin p.1⟩, mem_insert_of_mem _ A.property.2⟩,
    subset_insert _ _, ha.insert _, fun u hu hs' ↦ ?_⟩
  have he : u p.1 = g p.1 := hu.pinned (mem_insert _ _)
  exact (hn (he.symm.trans (hs' hp))).elim

theorem invariant (hf : Models A.val f) {m : Motion} (hm : Law.move m ∈ A.val) (x : Plane) :
    m.skew x ∈ graph f ↔ x ∈ graph f := by
  change f (m.h x.1) = m.h.slope x.1 * x.2 + m.b x.1 ↔ f x.1 = x.2
  rw [hf.moved hm, add_left_inj, mul_right_inj' (m.h.positive _).ne']

theorem matched (hf : Models A.val f) (h : ∀ D E : Test Plane, Decided D.val E.val A) :
    Matched (graph f) := by
  intro D E hd hu he hv hx hy
  obtain ⟨m, hm, hm'⟩ := h ⟨D, hd, hu⟩ ⟨E, he, hv⟩ f hf (union_subset hx hy)
  exact ⟨m.skew.homeo, hm', invariant hf hm⟩

end System

end TopologyByExample.JonesAdditive
