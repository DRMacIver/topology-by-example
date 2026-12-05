/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10
import Halbeisen.Ch09.S_ten_cardinals_uncountable_le_c
import Halbeisen.Ch10.I10_8

/-!
# Halbeisen 10.S.analytic_sets_completely_ramsey: analytic families are completely Ramsey

This item is a remark in the Notes of Chapter 10. It says that every analytic subset of `[ω]^ω` is completely
Ramsey, a fact that the book also derives from its Theorem 10.8. The statement is the glossary's
`IsCompletelyRamsey` applied to a family `A` that is analytic in the sense of `IsAnalyticSet`. The family is
required to lie in `[ω]^ω` (`infSubsets univ`), which is the chapter's standing restriction on families of this
kind; the glossary's `IsCompletelyRamsey` does not carry that restriction, so it is restored here as a
hypothesis (a restoration of a dropped condition, not an added degenerate-case hypothesis).

Not formalized: the remark that Ellentuck's paper aimed at a simpler proof of this fact, and the remarks on the
origin of the Ellentuck topology and of the proof of Theorem 10.8. These are historical notes with no formal
content (class `NO_FORMAL_CONTENT`).

The proof follows the book's pointer to Theorem 10.8. If the image of `A` in Cantor space is the range of a
continuous map `f` on Baire space, then `A` is the result of the Suslin operation applied to the families
`Q t` of infinite sets whose characteristic function agrees, below the length of `t`, with `f g` for some
`g` extending `t`. Membership in `Q t` depends only on a finite initial part of a set, so each `Q t` is
completely Ramsey, and Theorem 10.8 applies because the shattering number is uncountable.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- A family of infinite sets whose membership depends only on the part of a set below `n` is completely
Ramsey: remove the numbers below `n` from `x`, and then all members of `[s, y]^ω` agree below `n`. -/
private theorem isCompletelyRamsey_of_determined_below {C : Set (Set ℕ)} (n : ℕ)
    (hdet : ∀ z w : Set ℕ, w ∈ infSubsets (univ : Set ℕ) → (∀ i < n, i ∈ z ↔ i ∈ w) → z ∈ C → w ∈ C) :
    IsCompletelyRamsey C := by
  intro s x hx
  have hxinf : x.Infinite := ((mem_infSubsets_nat _ _).1 hx.1).2
  refine ⟨x \ Iio n, (mem_infSubsets_nat _ _).2 ⟨sdiff_subset, hxinf.sdiff (finite_Iio n)⟩, ?_⟩
  have hagree : ∀ z ∈ basicOpen s (x \ Iio n), ∀ i < n, i ∈ z ↔ i ∈ (s : Set ℕ) := by
    rintro z ⟨-, hsz, hzs⟩ i hi
    refine ⟨fun hiz => ?_, fun his => hsz his⟩
    rcases hzs hiz with h | h
    · exact h
    · exact absurd hi h.2
  by_cases h : ∃ z ∈ basicOpen s (x \ Iio n), z ∈ C
  · obtain ⟨z, hz, hzC⟩ := h
    left
    intro w hw
    refine hdet z w hw.1 (fun i hi => ?_) hzC
    rw [hagree z hz i hi, hagree w hw i hi]
  · right
    rw [eq_empty_iff_forall_notMem]
    rintro z ⟨hz, hzC⟩
    exact h ⟨z, hz, hzC⟩

/-- Two sequences with the same first `n` terms agree below `n`. -/
private theorem eq_of_seqPrefix_eq {g h : ℕ → ℕ} {n : ℕ} (hgh : seqPrefix g n = seqPrefix h n) :
    ∀ i < n, g i = h i := by
  intro i hi
  have := congrFun (List.ofFn_injective hgh) ⟨i, hi⟩
  exact this

/-- The characteristic function of a subset of `ℕ` determines the subset. -/
private theorem cantorPointOfSet_injective : Function.Injective cantorPointOfSet := by
  intro a b hab
  ext i
  have := congrFun hab i
  classical
  unfold cantorPointOfSet at this
  by_cases ha : i ∈ a <;> by_cases hb : i ∈ b <;> simp_all

/-- The families of the representation: the infinite sets whose characteristic function agrees, below the
length of `t`, with the value of `f` at some sequence extending `t`. -/
private def suslinPiece (f : (ℕ → ℕ) → ℕ → Fin 2) (t : List ℕ) : Set (Set ℕ) :=
  {x | x ∈ infSubsets (univ : Set ℕ) ∧ ∃ g : ℕ → ℕ, seqPrefix g t.length = t ∧
    ∀ i < t.length, cantorPointOfSet x i = f g i}

/-- Each family of the representation is completely Ramsey. -/
private theorem suslinPiece_isCompletelyRamsey (f : (ℕ → ℕ) → ℕ → Fin 2) (t : List ℕ) :
    IsCompletelyRamsey (suslinPiece f t) := by
  refine isCompletelyRamsey_of_determined_below t.length ?_
  rintro z w hw hzw ⟨-, g, hg, hgz⟩
  refine ⟨hw, g, hg, fun i hi => ?_⟩
  rw [← hgz i hi]
  classical
  unfold cantorPointOfSet
  simp only [hzw i hi]

/-- The representation of an analytic family by the Suslin operation. -/
private theorem generalisedSuslin_suslinPiece {A : Set (Set ℕ)} (hA : A ⊆ infSubsets (univ : Set ℕ))
    {f : (ℕ → ℕ) → ℕ → Fin 2} (hf : Continuous f) (hrange : range f = cantorPointOfSet '' A) :
    generalisedSuslin (suslinPiece f) = A := by
  ext x
  simp only [generalisedSuslin, mem_iUnion, mem_iInter]
  constructor
  · rintro ⟨g, hx⟩
    have hlen : ∀ n, (seqPrefix g n).length = n := fun n => by simp [seqPrefix]
    have hx' : ∀ n, ∃ h : ℕ → ℕ, (∀ i < n, h i = g i) ∧ ∀ i < n, cantorPointOfSet x i = f h i := by
      intro n
      obtain ⟨-, h, hh, hhx⟩ := hx n
      rw [hlen] at hh hhx
      exact ⟨h, eq_of_seqPrefix_eq hh, hhx⟩
    choose G hG hGx using hx'
    have hGg : Filter.Tendsto G Filter.atTop (nhds g) := by
      rw [tendsto_pi_nhds]
      intro i
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [Filter.eventually_gt_atTop i] with n hn
      exact (hG n i hn).symm
    have hGx' : Filter.Tendsto (fun n => f (G n)) Filter.atTop (nhds (cantorPointOfSet x)) := by
      rw [tendsto_pi_nhds]
      intro i
      refine tendsto_const_nhds.congr' ?_
      filter_upwards [Filter.eventually_gt_atTop i] with n hn
      exact hGx n i hn
    have heq : f g = cantorPointOfSet x :=
      tendsto_nhds_unique ((hf.tendsto g).comp hGg) hGx'
    have hmem : cantorPointOfSet x ∈ cantorPointOfSet '' A := hrange ▸ ⟨g, heq⟩
    obtain ⟨a, ha, hax⟩ := hmem
    rw [← cantorPointOfSet_injective hax]
    exact ha
  · intro hx
    have hmem : cantorPointOfSet x ∈ range f := hrange ▸ mem_image_of_mem _ hx
    obtain ⟨g, hg⟩ := hmem
    refine ⟨g, fun n => ⟨hA hx, g, by simp [seqPrefix], fun i hi => ?_⟩⟩
    rw [hg]

/-- Halbeisen 10.S.analytic_sets_completely_ramsey. Every analytic family of infinite subsets of `ω` is
completely Ramsey. -/
theorem analytic_isCompletelyRamsey {A : Set (Set ℕ)} (hA : A ⊆ infSubsets (univ : Set ℕ))
    (hanal : IsAnalyticSet A) : IsCompletelyRamsey A := by
  rcases hanal with hempty | ⟨f, hf, hrange⟩
  · rw [image_eq_empty] at hempty
    subst hempty
    intro s x hx
    exact ⟨x, (mem_infSubsets_nat _ _).2 ⟨subset_rfl, ((mem_infSubsets_nat _ _).1 hx.1).2⟩,
      Or.inr (inter_empty _)⟩
  · have h := (generalisedSuslin_isCompletelyRamsey_of_lt_shatteringNumber Cardinal.aleph0 le_rfl
      aleph0_lt_and_le_continuum_shatteringNumber.1 ℕ Cardinal.mk_nat (suslinPiece f)
      (fun t _ hx => hx.1) (suslinPiece_isCompletelyRamsey f)).2
    rwa [generalisedSuslin_suslinPiece hA hf hrange] at h

end Halbeisen
