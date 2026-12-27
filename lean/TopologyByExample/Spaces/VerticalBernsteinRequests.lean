/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinChain
public import TopologyByExample.Spaces.VerticalBernsteinPairs
public import TopologyByExample.Spaces.CDHBernsteinGraph

/-!
# Persistent requirements on the two colours

Each requirement can be enforced by enlarging any small position
and persists in all extensions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein

/-- Enforceable requirements. -/
structure Demand (R : Position → Prop) : Prop where
  mono : Monotone R
  step : ∀ p : Position, p.Small → ∃ q, p ≤ q ∧ q.Small ∧ R q

theorem Demand.and {R S : Position → Prop} (hr : Demand R) (hs : Demand S) :
    Demand (fun p ↦ R p ∧ S p) where
  mono := fun _ _ h ht ↦ ⟨hr.mono h ht.1, hs.mono h ht.2⟩
  step p hp := by
    obtain ⟨q, hq, hc, he⟩ := hr.step p hp
    obtain ⟨r, ht, hd, hv⟩ := hs.step q hc
    exact ⟨r, hq.trans ht, hd, hr.mono ht he, hv⟩

/-- Both colours meet a given closed uncountable set. -/
def Hit (F : Set V) (p : Position) : Prop :=
  ¬F.Countable → (F ∩ p.P).Nonempty ∧ (F ∩ p.Q).Nonempty

theorem hit_request (F : Set V) : Demand (Hit F) where
  mono := fun _ _ h hm hf ↦
    ⟨(hm hf).1.mono (inter_subset_inter_right _ h.1),
      (hm hf).2.mono (inter_subset_inter_right _ h.2.1)⟩
  step p hp := by
    by_cases h : F.Countable
    · exact ⟨p, le_rfl, hp, fun hf ↦ (hf h).elim⟩
    obtain ⟨q, hq, hs, he⟩ := Position.hit hp h
    exact ⟨q, hq, hs, fun _ ↦ he⟩

/-- Either block a potential self-map of the open part or trap it
pointwise in countably many orbits apart from a countable image. -/
def Trap (R : Set (V × V)) (p : Position) : Prop :=
  (∃ x ∈ H, ∃ y ∈ H, (x, y) ∈ pins R ∧ x ∈ p.P ∧ y ∈ p.Q) ∨
    ∃ G ≤ p.G, Countable G ∧ ∃ A : Set V, A.Countable ∧
      ∀ x ∈ H, ∀ y ∈ H, (x, y) ∈ pins R → x ∈ p.Q ∨ y ∈ A ∨ y ∈ orbit G x

theorem trap_request (R : Set (V × V)) : Demand (Trap R) where
  mono := by
    rintro p q h (⟨x, hx, y, hy, he, ha, hb⟩ | ⟨G, hg, hc, A, hd, ht⟩)
    · exact .inl ⟨x, hx, y, hy, he, h.1 ha, h.2.1 hb⟩
    · exact .inr ⟨G, hg.trans h.2.2, hc, A, hd, fun x hx y hy he ↦
        (ht x hx y hy he).imp_left (fun hu ↦ h.2.1 hu)⟩
  step p hp := by
    by_cases h : ∃ x ∈ H, ∃ y ∈ H, (x, y) ∈ pins R ∧
        ¬ (x ∈ p.Q ∨ y ∈ p.P ∨ y ∈ orbit p.G x)
    · obtain ⟨x, hx, y, hy, he, hh⟩ := h
      obtain ⟨hu, hv⟩ := not_or.mp hh
      obtain ⟨q, hq, hc, ha, hb⟩ := Position.assign hp hu (not_or.mp hv).1 (not_or.mp hv).2
      exact ⟨q, hq, hc, .inl ⟨x, hx, y, hy, he, ha, hb⟩⟩
    · exact ⟨p, le_rfl, hp, .inr ⟨p.G, le_rfl, hp.2.2, p.P, hp.1, fun x hx y hy he ↦
        not_not.mp fun hh ↦ h ⟨x, hx, y, hy, he, hh⟩⟩⟩

end TopologyByExample.VerticalBernstein
