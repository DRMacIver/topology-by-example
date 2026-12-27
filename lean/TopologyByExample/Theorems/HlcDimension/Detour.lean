/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Contact
public import TopologyByExample.Theorems.HlcDimension.Boundary
import Mathlib.Data.Nat.Find
import Mathlib.Tactic.TypeStar

/-!
# Closed detours and their extremal contacts

Trim a component to connect its left contact to its last possible
right contact. The maximal right label distinguishes this component
from any previously used component in an increasing sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

open Metric

variable {X : Type*} [MetricSpace X]

namespace Domain

variable {d : Domain X}

namespace Chain

variable (c : Chain d) {i j : ℕ}

/-- At points of the set outside the chain no larger right contact
is possible within the same complementary component. -/
def BoundedAt (b : ℕ) (K : Set X) : Prop :=
  ∀ x ∈ K, x ∈ c.outside → ∀ j, c.Right (connectedComponentIn c.outside x) j → j ≤ b

/-- A closed detour with only the chosen two attachments on the chain. -/
structure Detour (a b : ℕ) (K : Set X) : Prop where
  /-- The detour is closed in the ambient space. -/
  closed : IsClosed K
  /-- The detour is connected. -/
  connected : IsConnected K
  /-- It stays in the prescribed domain. -/
  sub : K ⊆ d.area
  /-- It starts on the first end or on a link. -/
  first : (a = 0 ∧ (K ∩ d.start).Nonempty) ∨
    (c.Ordinary a ∧ (K ∩ c.piece a).Nonempty)
  /-- It finishes on the second end or on a link. -/
  last : (b = c.stop ∧ (K ∩ d.goal).Nonempty) ∨
    (c.Ordinary b ∧ (K ∩ c.piece b).Nonempty)
  /-- Each contact with the chain lies on one of the chosen links. -/
  on_chain : ∀ x ∈ K, x ∈ c.strip →
    (c.Ordinary a ∧ x ∈ c.piece a) ∨ (c.Ordinary b ∧ x ∈ c.piece b)
  /-- The last contact is maximal. -/
  bound : c.BoundedAt b K
  /-- All points outside the chain belong to a component reaching b. -/
  reaches : ∀ x ∈ K, x ∈ c.outside → c.Right (connectedComponentIn c.outside x) b

private theorem left_point {H : Set X} (h : c.Left H i) :
    ∃ x ∈ closure H, (i = 0 ∧ x ∈ H ∩ d.start) ∨ (c.Ordinary i ∧ x ∈ c.piece i) := by
  rcases h with ⟨rfl, x, hx, he⟩ | ⟨hi, x, hx, he⟩
  · exact ⟨x, subset_closure hx, Or.inl ⟨rfl, hx, he⟩⟩
  · exact ⟨x, hx, Or.inr ⟨hi, he⟩⟩

private theorem right_point {H : Set X} (h : c.Right H j) :
    ∃ x ∈ closure H, (j = c.stop ∧ x ∈ H ∩ d.goal) ∨ (c.Ordinary j ∧ x ∈ c.piece j) := by
  rcases h with ⟨rfl, x, hx, he⟩ | ⟨hj, x, hx, he⟩
  · exact ⟨x, subset_closure hx, Or.inl ⟨rfl, hx, he⟩⟩
  · exact ⟨x, hx, Or.inr ⟨hj, he⟩⟩

variable [LocallyConnectedSpace X]

private theorem trim (h : Hereditary X) {x : X} (hx : x ∈ c.outside)
    (hl : c.Left (connectedComponentIn c.outside x) i)
    (hr : c.Right (connectedComponentIn c.outside x) j)
    (hmax : ∀ k, c.Right (connectedComponentIn c.outside x) k → k ≤ j) :
    ∃ K, c.Detour i j K := by
  let H := connectedComponentIn c.outside x
  have hs : H ⊆ c.outside := connectedComponentIn_subset _ _
  obtain ⟨p, hp, hp'⟩ := c.left_point hl
  obtain ⟨q, hq, hq'⟩ := c.right_point hr
  obtain ⟨K, hk, hc, hkp, hkq, hsub⟩ := h.closed_bridge c.outside_open.connectedComponentIn
    (isConnected_connectedComponentIn_iff.mpr hx) hp hq
  have part (y : X) (hy : y ∈ K) :
      y ∈ H ∨ (c.Ordinary i ∧ y ∈ c.piece i) ∨ (c.Ordinary j ∧ y ∈ c.piece j) := by
    rcases hsub hy with rfl | rfl | e
    · exact hp'.elim (fun a ↦ Or.inl a.2.1) (fun a ↦ Or.inr (Or.inl a))
    · exact hq'.elim (fun a ↦ Or.inl a.2.1) (fun a ↦ Or.inr (Or.inr a))
    · exact Or.inl e
  have he (y : X) (hy : y ∈ K) (ho : y ∈ c.outside) :
      connectedComponentIn c.outside y = H := by
    refine (connectedComponentIn_eq ((part y hy).resolve_right ?_)).symm
    rintro (a | a)
    · exact ho.2 (c.piece_sub_strip a.1 a.2)
    · exact ho.2 (c.piece_sub_strip a.1 a.2)
  refine ⟨K, hk, hc, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro y hy
    rcases part y hy with e | e | e
    · exact (hs e).1
    · exact (c.atIndex i).sub e.2
    · exact (c.atIndex j).sub e.2
  · exact hp'.imp (fun e ↦ ⟨e.1, p, hkp, e.2.2⟩) (fun e ↦ ⟨e.1, p, hkp, e.2⟩)
  · exact hq'.imp (fun e ↦ ⟨e.1, q, hkq, e.2.2⟩) (fun e ↦ ⟨e.1, q, hkq, e.2⟩)
  · exact fun y hy ht ↦ (part y hy).resolve_left (fun e ↦ (hs e).2 ht)
  · intro y hy ho k hm
    rw [he y hy ho] at hm
    exact hmax k hm
  · intro y hy ho
    rw [he y hy ho]
    exact hr

/-- For every ordinary label there is a detour across it with a ten-link
margin on either side. -/
theorem detour (h : Hereditary X) {z : ℕ} (hz : c.Ordinary z) :
    ∃ i j K, i + 10 ≤ z ∧ z + 10 ≤ j ∧ c.Detour i j K := by
  classical
  obtain ⟨x, hx, i, j, hi, hj, hl, hr⟩ := c.contacts h hz
  let H := connectedComponentIn c.outside x
  let b := Nat.findGreatest (c.Right H) c.stop
  have hle : j ≤ b := Nat.le_findGreatest (Right.le_stop c hr) hr
  have hmax (k : ℕ) (hk : c.Right H k) : k ≤ b :=
    Nat.le_findGreatest (Right.le_stop c hk) hk
  have hb : c.Right H b := Nat.findGreatest_of_ne_zero rfl (by omega)
  obtain ⟨K, hk⟩ := c.trim h hx hl hb hmax
  exact ⟨i, b, K, hi, hj.trans hle, hk⟩

end Chain

end Domain

end TopologyByExample.HlcDimension
