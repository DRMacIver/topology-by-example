/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Katowice

/-!
# Finite transversals for coherent sequences

Call a family of finite subsets of `ω₁` tame if, on every initial segment, its members
are hit by the corresponding term of the sequence plus finitely many points.
For a tame family, the finite sets whose deletion destroys tameness form a tame family
themselves. This is the key to amalgamating conditions in the proper forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function PaperOmegaStar

namespace TopologyByExample.OpenProblems.Resolved.CoherentChoices

/-- The elements of a coherent sequence agree on common initial segments modulo finite sets. -/
def Coheres (E : OmegaOne → Set OmegaOne) : Prop :=
  ∀ α β : OmegaOne, α < β → ∃ d : Finset OmegaOne,
    ∀ x < α, x ∉ d → (x ∈ E α ↔ x ∈ E β)

/-- A set almost contained in the prescribed colour on every initial segment. -/
def Thin (E : OmegaOne → Set OmegaOne) (Y : Set OmegaOne) : Prop :=
  ∀ α, ((Y ∩ Iio α) \ E α).Finite

/-- A family of finite subsets of the first uncountable ordinal. -/
abbrev Family := Set (Finset OmegaOne)

/-- The tuple lies strictly below the given bound. -/
def Below (a : Finset OmegaOne) (β : OmegaOne) : Prop := ∀ x ∈ a, x < β

/-- The tuple meets the prescribed colour or an exception. -/
def Hits (E : OmegaOne → Set OmegaOne) (β : OmegaOne) (d a : Finset OmegaOne) : Prop :=
  ∃ x ∈ a, x ∈ E β ∨ x ∈ d

/-- On a given initial segment we can hit all tuples with finitely many exceptions. -/
def Covered (E : OmegaOne → Set OmegaOne) (A : Family) (β : OmegaOne) : Prop :=
  ∃ d : Finset OmegaOne, ∀ a ∈ A, Below a β → Hits E β d a

/-- There are finite transversals relative to the sequence on every initial segment. -/
def Tame (E : OmegaOne → Set OmegaOne) (A : Family) : Prop :=
  ∀ β, Covered E A β

/-- Delete a fixed finite set from every tuple. -/
def residual (A : Family) (s : Finset OmegaOne) : Family := (· \ s) '' A

/-- Tuples whose deletion destroys tameness. -/
def bad (E : OmegaOne → Set OmegaOne) (A : Family) : Family :=
  {s | ¬ Tame E (residual A s)}

/-- A requirement preventing further points of a chosen colour below `β`. -/
def forbid (E : OmegaOne → Set OmegaOne) (β : OmegaOne) : Family :=
  (fun x ↦ {x}) '' (Iio β ∩ E β)

theorem countable_finsets {X : Type} {S : Set X} (hS : S.Countable) :
    {s : Finset X | ∀ x ∈ s, x ∈ S}.Countable := by
  apply ((countable_ofPred_finite_subset hS).preimage Finset.coe_injective).mono
  exact fun s hs ↦ ⟨s.finite_toSet, fun x hx ↦ hs x hx⟩

variable {E : OmegaOne → Set OmegaOne} {A B : Family} {s t : Finset OmegaOne}

@[simp] theorem residual_empty (A : Family) : residual A ∅ = A := by simp [residual]

theorem residual_mono (h : A ⊆ B) (s : Finset OmegaOne) :
    residual A s ⊆ residual B s := image_mono h

theorem residual_residual (A : Family) (s t : Finset OmegaOne) :
    residual (residual A s) t = residual A (s ∪ t) := by
  rw [residual, residual, image_image]
  have he (a : Finset OmegaOne) : (a \ s) \ t = a \ (s ∪ t) := by
    ext x
    simp only [Finset.mem_sdiff, Finset.mem_union]
    tauto
  simp only [he, residual]

theorem Tame.mono (h : Tame E B) (hAB : A ⊆ B) : Tame E A := by
  intro β
  obtain ⟨d, hd⟩ := h β
  exact ⟨d, fun a ha ↦ hd a (hAB ha)⟩

theorem tame_empty (E : OmegaOne → Set OmegaOne) : Tame E ∅ :=
  fun _ ↦ ⟨∅, by simp⟩

theorem Tame.union (hA : Tame E A) (hB : Tame E B) : Tame E (A ∪ B) := by
  intro β
  obtain ⟨d, hd⟩ := hA β
  obtain ⟨e, he⟩ := hB β
  refine ⟨d ∪ e, ?_⟩
  rintro a (ha | ha) hb
  · obtain ⟨x, hx, hx'⟩ := hd a ha hb
    exact ⟨x, hx, hx'.imp_right (fun h ↦ Finset.mem_union.mpr (.inl h))⟩
  · obtain ⟨x, hx, hx'⟩ := he a ha hb
    exact ⟨x, hx, hx'.imp_right (fun h ↦ Finset.mem_union.mpr (.inr h))⟩

theorem Tame.empty_notMem (hA : Tame E A) : ∅ ∉ A := by
  intro h
  obtain ⟨β, -⟩ := omegaOne_countable_bdd ∅ countable_empty
  obtain ⟨d, hd⟩ := hA β
  obtain ⟨x, hx, -⟩ := hd ∅ h (by simp [Below])
  exact Finset.notMem_empty _ hx

theorem Tame.residual_of_subset (hA : Tame E (residual A t)) (hst : s ⊆ t) :
    Tame E (residual A s) := by
  intro β
  obtain ⟨d, hd⟩ := hA β
  refine ⟨d, ?_⟩
  rintro _ ⟨a, ha, rfl⟩ hb
  have hsub : a \ t ⊆ a \ s := Finset.sdiff_subset_sdiff (Finset.Subset.refl _) hst
  obtain ⟨x, hx, hx'⟩ := hd _ (mem_image_of_mem _ ha) (fun y hy ↦ hb y (hsub hy))
  exact ⟨x, hsub hx, hx'⟩

theorem Coheres.covered_of_lt (hE : Coheres E) {α β : OmegaOne} (h : α < β)
    (hc : Covered E A β) : Covered E A α := by
  obtain ⟨d, hd⟩ := hc
  obtain ⟨e, he⟩ := hE α β h
  refine ⟨d ∪ e, fun a ha hb ↦ ?_⟩
  obtain ⟨x, hx, hx'⟩ := hd a ha (fun y hy ↦ (hb y hy).trans h)
  refine ⟨x, hx, or_iff_not_imp_right.mpr fun hn ↦ ?_⟩
  rw [Finset.mem_union, not_or] at hn
  exact (he x (hb x hx) hn.2).mpr (hx'.resolve_right hn.1)

theorem Coheres.tame_forbid (hE : Coheres E) (β : OmegaOne) : Tame E (forbid E β) := by
  intro α
  rcases lt_trichotomy α β with h | h | h
  · apply hE.covered_of_lt h
    refine ⟨∅, ?_⟩
    rintro _ ⟨x, hx, rfl⟩ _
    exact ⟨x, Finset.mem_singleton_self _, .inl hx.2⟩
  · subst α
    refine ⟨∅, ?_⟩
    rintro _ ⟨x, hx, rfl⟩ _
    exact ⟨x, Finset.mem_singleton_self _, .inl hx.2⟩
  · obtain ⟨d, hd⟩ := hE β α h
    refine ⟨d, ?_⟩
    rintro _ ⟨x, hx, rfl⟩ _
    exact ⟨x, Finset.mem_singleton_self _,
      or_iff_not_imp_right.mpr fun hn ↦ (hd x hx.1 hn).mp hx.2⟩

/-- Failure on any one of countably many initial segments can be detected at a single
larger one. A transversal there must hit the deleted tuples themselves. -/
theorem Tame.bad (hA : Tame E A) (hE : Coheres E) :
    Tame E (CoherentChoices.bad E A) := by
  intro β
  let S := {s ∈ CoherentChoices.bad E A | Below s β}
  have hS : S.Countable := (countable_finsets (omegaOne_iio_countable β)).mono
    fun _ hs ↦ hs.2
  have hfail (s : S) : ∃ α, ¬ Covered E (residual A s.val) α :=
    not_forall.mp s.property.1
  choose f hf using hfail
  have : Countable S := hS
  obtain ⟨γ, hγ⟩ := omegaOne_countable_bdd _ ((countable_range f).insert β)
  have hβ : β < γ := hγ (mem_insert _ _)
  obtain ⟨d, hd⟩ := hA γ
  obtain ⟨e, he⟩ := hE β γ hβ
  refine ⟨d ∪ e, fun s hs hb ↦ ?_⟩
  by_contra hn
  let t : S := ⟨s, hs, hb⟩
  apply hf t
  apply hE.covered_of_lt (show f t < γ from hγ (mem_insert_of_mem _ (mem_range_self t)))
  refine ⟨d, ?_⟩
  rintro _ ⟨a, ha, rfl⟩ hlt
  have hlt' : Below a γ := by
    intro x hx
    by_cases hy : x ∈ s
    · exact (hb x hy).trans hβ
    · exact hlt x (Finset.mem_sdiff.mpr ⟨hx, hy⟩)
  obtain ⟨x, hx, hx'⟩ := hd a ha hlt'
  refine ⟨x, Finset.mem_sdiff.mpr ⟨hx, ?_⟩, hx'⟩
  intro hy
  apply hn
  refine ⟨x, hy, or_iff_not_imp_right.mpr fun hx'' ↦ ?_⟩
  rw [Finset.mem_union, not_or] at hx''
  exact (he x (hb x hy) hx''.2).mpr (hx'.resolve_right hx''.1)

theorem Tame.thin_singletons (hA : Tame E A) : Thin E {x | {x} ∈ A} := by
  intro β
  obtain ⟨d, hd⟩ := hA β
  apply d.finite_toSet.subset
  rintro x ⟨⟨hx, hβ⟩, hn⟩
  obtain ⟨y, hy, hy'⟩ := hd {x} hx (by simpa [Below] using hβ)
  obtain rfl := Finset.mem_singleton.mp hy
  exact hy'.resolve_left hn

end TopologyByExample.OpenProblems.Resolved.CoherentChoices
