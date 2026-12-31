/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BaireSpread.Ultrafilters

/-!
# Choosing a class of samples

In the absence of countably many nonempty open sets refining the closures
of all nonempty open sets, one of the two selection properties works.
Use escape sequences if possible. Otherwise the finite tests suffice,
since a countable cover by failures would yield the missing refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.BaireSpread

universe u

variable {X : Type u} [TopologicalSpace X]

open Filter

namespace Classes

variable (C : Classes X) [CountableSpread X] [Nonempty X]

/-- Once countably many ultrafilters hit every nonempty open set, any
family failing one of the open tests is countably bounded. -/
theorem bounded (hp : SetTheory.PFA) {P : Set (Probe X)} (hc : P.Countable)
    (hp' : ∀ a : Label X, ∃ p ∈ P, a.val ∈ p.val) {F : Set (Label X)} {w : List ℕ}
    (h : ¬ Dense (C.test F w)) : Bounded F := by
  induction w generalizing F with
  | nil =>
    obtain ⟨W, hw⟩ := missed h
    refine ⟨{W}, countable_singleton _, fun a ha ↦ ⟨W, rfl, ?_⟩⟩
    intro x hx
    by_contra h'
    exact hw ⟨x, hx, mem_iUnion₂.mpr ⟨a, ha, h'⟩⟩
  | cons n w ih =>
    obtain ⟨W, hw⟩ := missed h
    let T := {p ∈ P | W.val ∈ p.val}
    have : Countable T := (hc.mono (show T ⊆ P from fun _ h ↦ h.1)).to_subtype
    choose D hd he using fun p : T ↦ ih (C.descend hp hw p.val p.property.2)
    refine ⟨insert W (⋃ p, D p), (countable_iUnion hd).insert _, ?_⟩
    intro a ha
    by_cases hv : W.val ⊆ closure a.val
    · exact ⟨W, mem_insert _ _, hv⟩
    obtain ⟨x, hx, hy⟩ := not_subset.mp hv
    let V : Label X := ⟨W.val ∩ ext a, W.property.1.inter (open_ext a), x, hx, hy⟩
    obtain ⟨p, hP, hV⟩ := hp' V
    let q : T := ⟨p, hP, mem_of_superset hV inter_subset_left⟩
    obtain ⟨U, hu, hs⟩ := he q a ⟨ha, mem_of_superset hV inter_subset_right⟩
    exact ⟨U, mem_insert_of_mem _ (mem_iUnion.mpr ⟨q, hu⟩), hs⟩

/-- A cover by failures implies countable refinement. -/
theorem small [BaireSpace X] (hp : SetTheory.PFA) (h : Covered fun F ↦ ¬ C.Good F) :
    ChoquetSpread.Small (univ : Set X) := by
  obtain ⟨P, hc, hp'⟩ := C.many_probes hp h
  obtain ⟨S, hs, he, ha⟩ := h
  refine bounded_of_cover ⟨S, hs, ?_, ha⟩
  intro F hf
  obtain ⟨w, hw⟩ := not_forall.mp (he F hf)
  exact C.bounded hp hc hp' hw

/-- Use the open tests as the required selection property. -/
theorem selection (C : Classes X) [BaireSpace X] (hp : SetTheory.PFA)
    (h : ¬ ChoquetSpread.Small (univ : Set X)) : Nonempty (Selection X) := by
  refine ⟨C.Good, ?_, mt (C.small hp) h, ?_, C.sample hp, C.restrict⟩
  · intro a hg
    obtain ⟨x, hx, hy⟩ := dense_iff_inter_open.mp (hg []) a.val a.property.1 a.property.2
    obtain ⟨b, hb, he⟩ := mem_iUnion₂.mp hy
    rw [show b = a from hb] at he
    exact he (subset_closure hx)
  · intro F hg
    obtain ⟨x, hx⟩ := (hg []).nonempty
    obtain ⟨u, hu, _⟩ := mem_iUnion₂.mp hx
    exact ⟨u, hu⟩

end Classes

/-- In the absence of countable refinement, one of the selection
properties applies. -/
theorem exists_selection [BaireSpace X] [CountableSpread X] (hp : SetTheory.PFA)
    (h : ¬ ChoquetSpread.Small (univ : Set X)) : Nonempty (Selection X) := by
  cases isEmpty_or_nonempty X with
  | inl =>
    exact (h ⟨∅, countable_empty, by simp, fun U _ ⟨x, _⟩ ↦ isEmptyElim x⟩).elim
  | inr =>
    by_cases he : Covered (fun F : Set (Label X) ↦ ¬ Escapes F)
    · obtain ⟨C⟩ := exists_classes he
      exact C.selection hp h
    exact escaping_selection he

end TopologyByExample.BaireSpread
