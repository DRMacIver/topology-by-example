/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CoherentChoices.Selection
public import TopologyByExample.Theorems.SparseTwin012

/-!
# Choosing simultaneously for all coherent sequences

Enumerate all sequences in order type `ω₂`. At each stage the finite intersections
of earlier choices form a family of size at most `ℵ₁`. Select one more set
deciding the current sequence while keeping all these intersections uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function PaperOmegaStar

namespace TopologyByExample.OpenProblems.Resolved.CoherentChoices

open TopologyByExample.SetTheory TopologyByExample.DowkerAlephTwo

/-- The condition a member of the desired ultrafilter must satisfy for a given sequence.
Nothing is required of a sequence failing coherence. -/
def Decides (E : W → Set W) (X : Set W) : Prop :=
  (∀ α β : W, α < β → (symmDiff (E β ∩ Iio α) (E α)).Finite) →
    Thin E X ∨ ∀ α, (X ∩ E α).Finite

/-- Adjoin a deciding set while preserving uncountable intersections. -/
theorem adjoin (h : PFA) (E : W → Set W) (U : Set (Set W)) :
    ∃ X : Set W, (#U ≤ ℵ₁ → (∀ B ∈ U, ∀ C ∈ U, ¬ (B ∩ C).Countable) →
      Decides E X ∧ ∀ B ∈ U, ¬ (B ∩ X).Countable) := by
  by_cases hu : #U ≤ ℵ₁ ∧ ∀ B ∈ U, ∀ C ∈ U, ¬ (B ∩ C).Countable
  swap
  · exact ⟨∅, fun hc ht ↦ (hu ⟨hc, ht⟩).elim⟩
  by_cases he : ∀ α β : W, α < β → (symmDiff (E β ∩ Iio α) (E α)).Finite
  swap
  · refine ⟨univ, fun _ _ ↦ ⟨fun ht ↦ (he ht).elim, fun B hB ↦ ?_⟩⟩
    simpa using hu.2 B hB B hB
  have hE : Coheres E := by
    intro α β hab
    let d := (he α β hab).toFinset
    refine ⟨d, fun x hx hn ↦ ?_⟩
    have hd : x ∉ symmDiff (E β ∩ Iio α) (E α) :=
      fun h ↦ hn ((he α β hab).mem_toFinset.mpr h)
    simp only [mem_symmDiff, mem_inter_iff, mem_Iio, hx, and_true] at hd
    tauto
  rcases choose_colour E hu.2 with hs | hs
  · obtain ⟨X, hX, hf⟩ := select h hE hu.1 hs
    refine ⟨X, fun _ _ ↦ ⟨fun _ ↦ .inr (fun α ↦ ?_), hX⟩⟩
    obtain ⟨β, hβ⟩ := omegaOne_countable_bdd _ (countable_singleton α)
    apply ((hf α).union (he α β (hβ (mem_singleton _)))).subset
    rintro x ⟨hx, hα⟩
    by_cases hlt : x < α
    · exact .inl ⟨hx, hlt, hα⟩
    · exact .inr (mem_symmDiff.mpr (.inr ⟨hα, fun h ↦ hlt h.2⟩))
  · have hEc : Coheres (fun α ↦ (E α)ᶜ) := by
      intro α β hab
      obtain ⟨d, hd⟩ := hE α β hab
      exact ⟨d, fun x hx hn ↦ not_congr (hd x hx hn)⟩
    obtain ⟨X, hX, hf⟩ := select h hEc hu.1 hs
    refine ⟨X, fun _ _ ↦ ⟨fun _ ↦ .inl (fun α ↦ ?_), hX⟩⟩
    exact (hf α).subset fun _ hx ↦ ⟨hx.1.1, hx.1.2, hx.2⟩

/-- A finite intersection of the chosen sets. -/
def meet {ι : Type} (X : ι → Set W) (F : Finset ι) := {x | ∀ i ∈ F, x ∈ X i}

/-- All the finite intersections before a given stage. -/
def base (a : Omega2) (X : Iio a → Set W) := range (meet X)

theorem card_base (a : Omega2) (X : Iio a → Set W) : #(base a X) ≤ ℵ₁ := by
  apply mk_range_le.trans
  cases finite_or_infinite (Iio a) with
  | inl h => exact mk_le_aleph0.trans (aleph0_le_aleph 1)
  | inr h => rw [mk_finset_of_infinite]; exact mk_Iio_le _

theorem mem_base_iff {a : Omega2} {X : Omega2 → Set W} {B : Set W} :
    B ∈ base a (fun i ↦ X i.val) ↔
      ∃ F : Finset Omega2, (∀ i ∈ F, i < a) ∧ meet X F = B := by
  constructor
  · rintro ⟨F, rfl⟩
    refine ⟨F.image Subtype.val, ?_, ?_⟩
    · intro i hi
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      exact j.property
    · ext x
      simp [meet]
  · rintro ⟨F, hf, rfl⟩
    refine ⟨F.subtype (· < a), ?_⟩
    ext x
    simp only [meet, mem_ofPred_eq, Finset.mem_subtype]
    exact ⟨fun h i hi ↦ h ⟨i, hf i hi⟩ hi, fun h i hi ↦ h _ hi⟩

private theorem uncountable_meet {X : Omega2 → Set W} {a : Omega2}
    (h : ∀ b < a, ∀ F : Finset Omega2, (∀ i ∈ F, i ≤ b) → ¬ (meet X F).Countable)
    (F : Finset Omega2) (hf : ∀ i ∈ F, i < a) : ¬ (meet X F).Countable := by
  rcases F.eq_empty_or_nonempty with rfl | hn
  · simpa [meet, countable_univ_iff] using omegaOne_uncountable
  · exact h _ (hf _ (F.max'_mem hn)) F (fun _ hi ↦ F.le_max' _ hi)

theorem choose_sequence (h : PFA) (E : Omega2 → W → Set W) :
    ∃ X : Omega2 → Set W, (∀ a, Decides (E a) (X a)) ∧
      ∀ F : Finset Omega2, ¬ (meet X F).Countable := by
  let step (a : Omega2) (g : ∀ b, b < a → Set W) :=
    (adjoin h (E a) (base a (fun i ↦ g i.val i.property))).choose
  let X : Omega2 → Set W := wellFounded_lt.fix step
  have hall (a : Omega2) : Decides (E a) (X a) ∧
      ∀ F : Finset Omega2, (∀ i ∈ F, i ≤ a) → ¬ (meet X F).Countable := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      let U := base a (fun i ↦ X i.val)
      have hu : ∀ B ∈ U, ∀ C ∈ U, ¬ (B ∩ C).Countable := by
        intro B hB C hC
        obtain ⟨F, hf, rfl⟩ := (mem_base_iff (a := a) (X := X) (B := B)).mp hB
        obtain ⟨G, hg, rfl⟩ := (mem_base_iff (a := a) (X := X) (B := C)).mp hC
        have hb : ∀ i ∈ F ∪ G, i < a := by
          intro i hi
          exact (Finset.mem_union.mp hi).elim (hf i) (hg i)
        intro hc
        apply uncountable_meet (X := X) (a := a) (fun b h ↦ (ih b h).2) (F ∪ G) hb
        apply hc.mono
        intro x hx
        exact ⟨fun i hi ↦ hx i (Finset.mem_union.mpr (.inl hi)),
          fun i hi ↦ hx i (Finset.mem_union.mpr (.inr hi))⟩
      have he : X a = (adjoin h (E a) U).choose := wellFounded_lt.fix_eq step a
      have ha : Decides (E a) (X a) ∧ ∀ B ∈ U, ¬ (B ∩ X a).Countable := by
        rw [he]
        exact (adjoin h (E a) U).choose_spec (card_base _ _) hu
      refine ⟨ha.1, fun F hf hc ↦ ?_⟩
      have hb : meet X (F.erase a) ∈ U := by
        apply mem_base_iff.mpr
        refine ⟨F.erase a, fun i hi ↦ ?_, rfl⟩
        obtain ⟨hn, hi⟩ := Finset.mem_erase.mp hi
        exact lt_of_le_of_ne (hf _ hi) hn
      apply ha.2 _ hb
      apply hc.mono
      rintro x ⟨hx, hx'⟩ i hi
      by_cases he : i = a
      · exact he.symm ▸ hx'
      · exact hx _ (Finset.mem_erase.mpr ⟨he, hi⟩)
  refine ⟨X, fun a ↦ (hall a).1, fun F ↦ ?_⟩
  rcases F.eq_empty_or_nonempty with rfl | hn
  · simpa [meet, countable_univ_iff] using omegaOne_uncountable
  · exact (hall (F.max' hn)).2 F (fun _ hi ↦ F.le_max' _ hi)

end TopologyByExample.OpenProblems.Resolved.CoherentChoices
