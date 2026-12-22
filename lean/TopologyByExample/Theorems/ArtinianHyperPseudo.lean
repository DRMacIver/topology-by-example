/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.GridProperties

/-!
# Pseudonormality of hyperconnected spaces

In the presence of a nonempty countable closed set, pseudonormality
forces every two nonempty closed sets to intersect.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A hyperconnected space is pseudonormal exactly when it is ultraconnected or
every nonempty closed set is uncountable. -/
theorem hyperconnected_pseudo_iff [PreirreducibleSpace X] :
    PseudonormalSpace X ↔ UltraconnectedSpace X ∨
      ∀ C : Set X, IsClosed C → C.Nonempty → ¬C.Countable := by
  constructor
  · intro h
    refine or_iff_not_imp_left.mpr fun hu C hc hn hk ↦ ?_
    have meets (S : Set X) (hs : IsClosed S) (hn : S.Nonempty) (hk : S.Countable) (x : X) :
        (S ∩ closure {x}).Nonempty := by
      obtain ⟨s, hsn⟩ := hn
      by_contra he
      have hd : Disjoint S (closure {x}) :=
        disjoint_left.mpr fun z hz hz' ↦ he ⟨z, hz, hz'⟩
      obtain ⟨U, V, ho, hp, ha, hb, huv⟩ := h.out hk hs isClosed_closure hd
      obtain ⟨_, _, hu', hv'⟩ := PreirreducibleSpace.isPreirreducible_univ U V ho hp
        ⟨s, trivial, ha hsn⟩ ⟨x, trivial, hb (subset_closure (mem_singleton _))⟩
      exact disjoint_left.mp huv hu' hv'
    apply hu
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨z, ⟨_, hx⟩, hy⟩ := meets _ (hc.inter isClosed_closure) (meets C hc hn hk x)
      (hk.mono inter_subset_left) y
    exact ⟨z, hx, hy⟩
  rintro h
  refine ⟨fun C D hk hc hd he ↦ ?_⟩
  by_cases hn : C.Nonempty
  · have hu : UltraconnectedSpace X := h.resolve_right fun hl ↦ hl C hc hn hk
    have he' : D = ∅ := by
      by_contra hd'
      obtain ⟨x, hx⟩ := hn
      obtain ⟨y, hy⟩ := ne_empty_iff_nonempty.mp hd'
      obtain ⟨z, hz, hw⟩ := hu.closure_inter_closure_nonempty x y
      exact disjoint_left.mp he (closure_minimal (singleton_subset_iff.mpr hx) hc hz)
        (closure_minimal (singleton_subset_iff.mpr hy) hd hw)
    subst D
    exact ⟨univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, subset_rfl, disjoint_empty _⟩
  have : C = ∅ := not_nonempty_iff_eq_empty.mp hn
  subst C
  exact ⟨∅, univ, isOpen_empty, isOpen_univ, subset_rfl, subset_univ _, empty_disjoint _⟩

end TopologyByExample
