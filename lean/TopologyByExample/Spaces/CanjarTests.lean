/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarThreshold
public import TopologyByExample.Theorems.SparseTwin009

/-!
# Testing a new compact piece by finite tuples

The relevant tests are indexed by finite lists of old pieces and two
integers. If there are fewer old pieces than the dominating number, there
are still fewer tests than the dominating number.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open Cardinal CardinalCharacteristics

/-- The old pieces (with repetitions), the number of new elements, and a lower bound. -/
abbrev Requests (C : Set (Set Bits)) := (Σ n : ℕ, Fin n → C) × ℕ × ℕ

/-- Fewer than the dominating number of compact pieces give fewer than the
dominating number of requirements on the new piece. -/
theorem mk_requests_lt {C : Set (Set Bits)} (hC : #C < dominatingNumber) :
    #(Requests C) < dominatingNumber := by
  have hs : #(Σ n : ℕ, Fin n → C) = #(List C) := by rw [mk_list_eq_sum_pow]; simp
  have hn : ℵ₀ < dominatingNumber :=
    aleph0_lt_boundingNumber.trans_le boundingNumber_le_dominatingNumber
  simp only [Requests, mk_prod, hs, mk_nat, lift_id, aleph0_mul_aleph0]
  rw [mul_eq_max_of_aleph0_le_right (mk_ne_zero _) le_rfl]
  exact max_lt ((mk_list_le_max _).trans_lt (max_lt hn hC)) hn

/-- Satisfying all finite tests suffices for centeredness. -/
theorem centered_of_tests {C : Set (Set Bits)} {V : Set Bits}
    (h : ∀ q : Requests C, Test (fun i ↦ (q.1.2 i).val) (Fin q.2.1) q.2.2 V) :
    Centered (⋃₀ C ∪ V) := by
  classical
  apply centered_of_common
  intro s hs hs' m
  let a := s ∩ ⋃₀ C
  let b := s ∩ V
  let _ : Fintype a := (hs.inter_of_left _).fintype
  let _ : Fintype b := (hs.inter_of_left _).fintype
  let e := Fintype.equivFin a
  let f := Fintype.equivFin b
  have hx (x : a) : ∃ K : C, x.val ∈ K.val := by
    obtain ⟨K, hK, hx⟩ := x.property.2
    exact ⟨⟨K, hK⟩, hx⟩
  choose L hL using hx
  let q : Requests C := (⟨_, L ∘ e.symm⟩, Fintype.card b, m)
  obtain ⟨k, hk, hku⟩ := h q (fun i ↦ (e.symm i).val, fun j ↦ (f.symm j).val)
    ⟨fun i ↦ hL _, fun j ↦ (f.symm j).property.2⟩
  refine ⟨k, hk, fun x hxs ↦ ?_⟩
  rcases hs' hxs with hx | hx
  · have h₁ : ∀ i, (e.symm i).val k = true := hku.1
    simpa using h₁ (e ⟨x, hxs, hx⟩)
  · have h₂ : ∀ j, (f.symm j).val k = true := hku.2
    simpa using h₂ (f ⟨x, hxs, hx⟩)

end TopologyByExample.Canjar
