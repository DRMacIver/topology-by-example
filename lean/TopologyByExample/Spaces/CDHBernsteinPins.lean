/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CDHBernsteinOpen
public import TopologyByExample.Spaces.CDHBernsteinListing
public import TopologyByExample.Spaces.CDHBernsteinPairs

/-!
# Splitting the singleton fibers of closed relations

For a closed relation, give priority to the points with both fibers
singletons whenever these offer fresh choices. Ordinary rectangles
ensure that the partition is Bernstein.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TopologicalSpace

namespace TopologyByExample.CDHBernstein

open Cardinal BernsteinRecursion

variable {V : Type}

/-- Pairs whose vertical and horizontal fibers are singletons. -/
def pins (R : Set (V × V)) : Set (V × V) :=
  {p | p ∈ R ∧ (∀ y, (p.1, y) ∈ R → y = p.2) ∧ (∀ x, (x, p.2) ∈ R → x = p.1)}

private def targets (R : Set (V × V)) : Set (V × V) :=
  {p | (Ample R → p ∈ R) ∧ (Ample (pins R) → p ∈ pins R)}

private theorem ample_targets (hV : #V = 𝔠) (R : Set (V × V)) :
    Ample (targets R) := by
  intro A ha
  by_cases h : Ample (pins R)
  · obtain ⟨p, hp, he⟩ := h A ha
    exact ⟨p, ⟨fun _ ↦ hp.1, fun _ ↦ hp⟩, he⟩
  by_cases hr : Ample R
  · obtain ⟨p, hp, he⟩ := hr A ha
    exact ⟨p, ⟨fun _ ↦ hp, fun h' ↦ (h h').elim⟩, he⟩
  obtain ⟨p, _, he⟩ := ample_square (mk_univ.trans hV) A ha
  exact ⟨p, ⟨fun h' ↦ (hr h').elim, fun h' ↦ (h h').elim⟩, he⟩

variable [TopologicalSpace V] [PolishSpace V]

/-- In a Polish space an uncountable closed set has cardinality continuum. -/
theorem closed_card {F : Set V} (hf : IsClosed F) (hu : ¬F.Countable) : #F = 𝔠 := by
  obtain ⟨f, hr, _, hi⟩ := hf.exists_nat_bool_injection_of_not_countable hu
  exact cardinal_mk_le_continuum_of_secondCountable_t0.antisymm
    (card_bits.symm.le.trans ((mk_range_eq _ hi).symm.le.trans (mk_le_mk_of_subset hr)))

/-- Simultaneous splitting of closed relations and Bernstein requirements. -/
theorem splitting [PerfectSpace V] [Nonempty V] :
    ∃ X : Set V, Bernstein X ∧ ∀ R : Set (V × V), IsClosed R → Ample (pins R) →
      ∃ p ∈ pins R, p.1 ∈ X ∧ p.2 ∉ X := by
  obtain ⟨F, hf, hu, _⟩ := inside (V := V) isOpen_univ univ_nonempty
  have hv := closed_card isClosed_univ (fun h ↦ hu (h.mono (subset_univ F)))
  rw [mk_univ] at hv
  obtain ⟨f, hf'⟩ := list_closed (V := V × V)
  obtain ⟨X, hX⟩ := select (fun i ↦ targets (f i).val) fun i ↦ ample_targets hv _
  have hit (R : Set (V × V)) (hR : IsClosed R) :
      ∃ p ∈ targets R, p.1 ∈ X ∧ p.2 ∉ X := by
    obtain ⟨i, hi⟩ := hf' ⟨R, hR⟩
    simpa only [hi] using hX i
  refine ⟨X, ?_, ?_⟩
  · intro K hk hu
    obtain ⟨p, hp, hx, hy⟩ := hit _ (hk.prod hk)
    have hm := hp.1 (ample_square (closed_card hk hu))
    exact ⟨⟨p.1, hm.1, hx⟩, ⟨p.2, hm.2, hy⟩⟩
  · intro R hr h
    obtain ⟨p, hp, hx⟩ := hit _ hr
    exact ⟨p, hp.2 h, hx⟩

end TopologyByExample.CDHBernstein
