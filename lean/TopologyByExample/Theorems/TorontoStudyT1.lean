/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Door
import Mathlib.Topology.DiscreteSubset
import Mathlib.Tactic.TypeStar

/-!
# The T₁ step of the Ginsburg–Sands theorem

Following Ginsburg and Sands (1979), if there is no infinite
cofinite subspace, recursively retain one point from an open set
and keep an infinite set of candidates outside that open set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology

namespace TopologyByExample

universe u

namespace TorontoStudy

variable {X : Type u} [TopologicalSpace X] [T1Space X]

private theorem cut_open {S : Set X} (h : ¬ HasCofiniteTopology S) :
    ∃ U : Set X, IsOpen U ∧ (S ∩ U).Nonempty ∧ (S \ U).Infinite := by
  by_contra! hn
  apply h
  constructor
  intro D
  constructor
  · rintro hd ⟨x, hx⟩
    obtain ⟨U, ho, rfl⟩ := isOpen_induced_iff.mp hd
    have hf := hn U ho ⟨x.val, x.property, hx⟩
    apply (hf.preimage (Subtype.val_injective.injOn)).subset
    intro y hy
    exact ⟨y.property, hy⟩
  · intro hD
    rcases D.eq_empty_or_nonempty with h | h
    · rw [h]
      exact isOpen_empty
    · exact isClosed_compl_iff.mp (hD h).isClosed

/-- Every infinite T₁ space has an infinite discrete or cofinite subspace. -/
public theorem discrete_or_cofinite (X : Type u) [TopologicalSpace X] [T1Space X] [Infinite X] :
    ∃ S : Set X, S.Infinite ∧ (DiscreteTopology S ∨ HasCofiniteTopology S) := by
  by_cases h : ∃ S : Set X, S.Infinite ∧ HasCofiniteTopology S
  · obtain ⟨S, hi, hs⟩ := h
    exact ⟨S, hi, Or.inr hs⟩
  let P := {S : Set X // S.Infinite}
  choose U hu hn hs using fun S : P ↦ cut_open (S := S.val) (fun hc ↦ h ⟨_, S.property, hc⟩)
  choose x hx using hn
  let step (S : P) : P := ⟨S.val \ U S, hs S⟩
  let A (n : ℕ) : P := step^[n] ⟨Set.univ, infinite_univ⟩
  have hA (n : ℕ) : (A (n + 1)).val = (A n).val \ U (A n) := by
    simp only [A, Function.iterate_succ_apply', step]
  have hdec : Antitone (fun n ↦ (A n).val) :=
    antitone_nat_of_succ_le fun n ↦ (hA n).subset.trans sdiff_subset
  let y (n : ℕ) := x (A n)
  have later {i j : ℕ} (hij : i < j) : y j ∉ U (A i) := by
    have hm := hdec (Nat.succ_le_of_lt hij) (hx (A j)).1
    change x (A j) ∈ (A (i + 1)).val at hm
    rw [hA] at hm
    exact hm.2
  have hy : Function.Injective y := by
    intro i j he
    rcases lt_trichotomy i j with hl | h | hl
    · exact (later hl (he ▸ (show y i ∈ U (A i) from (hx _).2))).elim
    · exact h
    · exact (later hl (he.symm ▸ (show y j ∈ U (A j) from (hx _).2))).elim
  refine ⟨range y, infinite_range_of_injective hy, Or.inl (discreteTopology_subtype_iff'.mpr ?_)⟩
  rintro _ ⟨i, rfl⟩
  have hf : (y '' Iio i).Finite := (finite_Iio i).image y
  refine ⟨U (A i) \ (y '' Iio i), (hu _).sdiff hf.isClosed, ?_⟩
  ext z
  constructor
  · rintro ⟨⟨hz, hn⟩, j, rfl⟩
    rcases lt_trichotomy j i with h | h | h
    · exact (hn (mem_image_of_mem y h)).elim
    · exact congrArg y h
    · exact (later h hz).elim
  · rintro rfl
    refine ⟨⟨(hx _).2, ?_⟩, mem_range_self _⟩
    rintro ⟨j, hj, hji⟩
    exact (ne_of_lt hj) (hy hji)

end TorontoStudy
end TopologyByExample
