/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DowkerFilter.Cross
public import TopologyByExample.OpenProblems.Opit1SetTheoretic

/-!
# Obtaining the Dowker filter from a family of directed graphs

At the label coding a given subset, admit all pairs agreeing on membership
in that subset, along with the directed edges of the graph. These sets
generate a filter which codes each bipartition. The block argument gives
a mutual pair for every assignment of filter members.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.DowkerFilter

open Set Function Cardinal

variable {I S : Type} {R : I × S → S → Prop}

/-- A basic filter member imposes finitely many tests. -/
def generated (R : I × S → S → Prop) (c : I → Set S) : Filter S := by
  classical
  exact {
    sets := {U | ∃ L : Finset (I × S), ∀ x : S, (∀ l ∈ L, Accept R c l x) → x ∈ U}
    univ_sets := ⟨∅, fun _ _ ↦ mem_univ _⟩
    sets_of_superset := by
      rintro _ _ ⟨L, hl⟩ h
      exact ⟨L, fun _ hx ↦ h (hl _ hx)⟩
    inter_sets := by
      rintro _ _ ⟨L, hl⟩ ⟨K, hk⟩
      exact ⟨L ∪ K, fun x h ↦ ⟨hl x (fun l h' ↦ h l (Finset.mem_union_left _ h')),
        hk x (fun l h' ↦ h l (Finset.mem_union_right _ h'))⟩⟩ }

theorem Rich.filter (hr : Rich R) (hi : 2 ^ #S ≤ #I) :
    OpenProblems.Opit1SetTheoretic.RudinDowkerFilterConjecture := by
  classical
  obtain ⟨e⟩ : Nonempty (Set S ↪ I) := (show #(Set S) ≤ #I by rwa [mk_set])
  let c := invFun e
  have hc : LeftInverse c e := leftInverse_invFun e.injective
  refine ⟨S, generated R c, ?_, ?_, ?_⟩
  · intro hb
    have h : (∅ : Set S) ∈ generated R c := hb.symm ▸ Filter.mem_bot
    obtain ⟨L, hl⟩ := h
    obtain ⟨x, -, -, hx⟩ := hr.positive _ L.countable_toSet _ (small_countable countable_empty)
    exact hl x fun l h ↦ .inl (hx l h)
  · intro f hf
    change ∀ x, ∃ L : Finset (I × S), ∀ y : S, (∀ l ∈ L, Accept R c l y) → y ∈ f x at hf
    choose L hl using hf
    obtain ⟨x, y, hxy, h, h'⟩ := hr.pair c L
    exact ⟨x, y, hxy, hl x y h, hl y x h'⟩
  · intro X
    refine ⟨fun x ↦ {y | Accept R c (e X, x) y},
      fun x ↦ ⟨{(e X, x)}, fun y h ↦ h _ (Finset.mem_singleton_self _)⟩, ?_⟩
    intro x hx y hy
    have hcx : x ∈ c (e X) := by rwa [hc X]
    have hcy : y ∉ c (e X) := by rwa [hc X]
    exact or_iff_not_imp_left.mpr fun h h' ↦
      hr.asymmetric (e X) x y ((not_not.mp h).resolve_right fun h ↦ hcy (h.mp hcx))
        (h'.resolve_right fun h ↦ hcy (h.mpr hcx))

end TopologyByExample.Forcing.DowkerFilter
