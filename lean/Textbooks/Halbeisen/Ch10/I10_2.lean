/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.2: the Baire property is closed under closed sets, complements and countable unions and intersections

Item 10.2 has three parts, stated here as four theorems over an arbitrary topological space `X`. Closed
sets are covered by `HasBaireProperty` from the glossary, which asks for an open set that differs from the
given set by a meagre amount. The remaining two parts concern complements and countable combinations of
sets with that property. The book states the union and intersection case together; the intersection case
is split off as its own theorem. A countable
family is indexed by `ℕ`, as in the book's own proof: a finite or empty family is covered by repeating
members, so this loses nothing. The statements use Mathlib's `IsClosed` and complement and the
glossary's `HasBaireProperty`. The proofs take the interior of a closed set as the open witness, and for
complements the closure of the witness of the original set; the countable case uses a countable union of
witnesses. Each step is checked in Lean, with Mathlib's meagre and nowhere dense API and the glossary
bridge lemmas. Nothing is cited, assumed or deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

universe u

namespace Halbeisen

/-- The set difference of an arbitrary set from its interior has empty interior. -/
private lemma interior_diff_interior_eq_empty {X : Type u} [TopologicalSpace X] (A : Set X) :
    interior (A \ interior A) = ∅ := by
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  have hxA : x ∈ interior A := interior_mono Set.sdiff_subset hx
  exact (interior_subset hx).2 hxA

/-- The boundary piece `A \ interior A` of a closed set is nowhere dense in the book's sense. -/
private lemma isNowhereDenseSet_diff_interior {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsClosed A) : IsNowhereDenseSet (A \ interior A) := by
  rw [isNowhereDenseSet_iff]
  have hc : IsClosed (A \ interior A) := by
    rw [Set.sdiff_eq]
    exact hA.inter isOpen_interior.isClosed_compl
  exact hc.isNowhereDense_iff.2 (interior_diff_interior_eq_empty A)

/-- The set difference of an open set from its closure is closed and has empty interior. -/
private lemma isNowhereDense_closure_diff {X : Type u} [TopologicalSpace X] {O : Set X}
    (hO : IsOpen O) : IsNowhereDense (closure O \ O) := by
  have hc : IsClosed (closure O \ O) := by
    rw [Set.sdiff_eq]
    exact isClosed_closure.inter hO.isClosed_compl
  rw [hc.isNowhereDense_iff]
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  obtain ⟨hxc, _⟩ := interior_subset hx
  have hsub : interior (closure O \ O) ⊆ Oᶜ := fun y hy => (interior_subset hy).2
  obtain ⟨y, hy, hyO⟩ := mem_closure_iff.1 hxc _ isOpen_interior hx
  exact hsub hy hyO

/-- Halbeisen 10.2(a). Every closed subset of a topological space has the Baire property. -/
theorem closed_hasBaireProperty {X : Type u} [TopologicalSpace X] {A : Set X} (hA : IsClosed A) :
    HasBaireProperty A := by
  refine ⟨interior A, isOpen_interior, ?_⟩
  rw [symmDiff_of_le (interior_subset : interior A ⊆ A), isMeagreSet_iff]
  exact (isNowhereDenseSet_iff _).1 (isNowhereDenseSet_diff_interior hA) |>.isMeagre

/-- Halbeisen 10.2(b). If a subset of a topological space has the Baire property, so does its
complement. -/
theorem hasBaireProperty_compl {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : HasBaireProperty A) : HasBaireProperty Aᶜ := by
  obtain ⟨O, hO, hmeag⟩ := hA
  refine ⟨(closure O)ᶜ, isClosed_closure.isOpen_compl, ?_⟩
  rw [compl_symmDiff_compl, isMeagreSet_iff]
  have hcl : symmDiff (closure O) O = closure O \ O := by
    rw [symmDiff_comm]
    exact symmDiff_of_le (subset_closure : O ⊆ closure O)
  have htri : symmDiff (closure O) A ⊆ symmDiff (closure O) O ∪ symmDiff O A :=
    symmDiff_triangle (closure O) O A
  rw [isMeagreSet_iff] at hmeag
  refine IsMeagre.mono htri (IsMeagre.union ?_ hmeag)
  rw [hcl]
  exact (isNowhereDense_closure_diff hO).isMeagre

/-- Halbeisen 10.2(c), unions. A union of a countable family of sets with the Baire property has the
Baire property. -/
theorem hasBaireProperty_iUnion {X : Type u} [TopologicalSpace X] (A : ℕ → Set X)
    (hA : ∀ n, HasBaireProperty (A n)) : HasBaireProperty (⋃ n, A n) := by
  choose O hO hmeag using hA
  refine ⟨⋃ n, O n, isOpen_iUnion hO, ?_⟩
  rw [isMeagreSet_iff]
  refine IsMeagre.mono ?_ (isMeagre_iUnion fun n => (isMeagreSet_iff _).1 (hmeag n))
  intro x hx
  simp only [Set.mem_symmDiff, Set.mem_iUnion, not_exists] at hx ⊢
  rcases hx with ⟨⟨n, hn⟩, hnA⟩ | ⟨⟨n, hn⟩, hnO⟩
  · exact ⟨n, Or.inl ⟨hn, hnA n⟩⟩
  · exact ⟨n, Or.inr ⟨hn, hnO n⟩⟩

/-- Halbeisen 10.2(c), intersections. An intersection of a countable family of sets with the Baire
property has the Baire property. -/
theorem hasBaireProperty_iInter {X : Type u} [TopologicalSpace X] (A : ℕ → Set X)
    (hA : ∀ n, HasBaireProperty (A n)) : HasBaireProperty (⋂ n, A n) := by
  have h : (⋂ n, A n) = (⋃ n, (A n)ᶜ)ᶜ := by simp
  rw [h]
  exact hasBaireProperty_compl
    (hasBaireProperty_iUnion (fun n => (A n)ᶜ) fun n => hasBaireProperty_compl (hA n))

end Halbeisen
