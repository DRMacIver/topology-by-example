/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.AllArrays
public import TopologyByExample.Theorems.AlphaCategory
import TopologyByExample.Theorems.TinyBundle047

/-!
# Cofinite scales and positive restrictions of ideals

We use the cofinite scales of Szewczak and Tsaban (Products of Menger
spaces, Definition 4.1). If an ideal has sufficiently many meagre
restrictions, one can find a positive set on which a given function
is eventually bounded by all but a small part of the scale.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Filter

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation MeasureTheory TallIdeal

namespace RowGraphs

/-- A scale for the cofinite filter, identifying infinite sets with their
increasing enumerations. Strict excess infinitely often and weak excess
infinitely often give equivalent definitions by shifting the test up by one. -/
def CofiniteScale (X : Set (ℕ → ℕ)) : Prop :=
  boundingNumber ≤ #X ∧ (∀ x ∈ X, StrictMono x) ∧
    ∀ z : ℕ → ℕ, StrictMono z → ∃ t : ℕ → ℕ, StrictMono t ∧ {n | z n < t n}.Infinite ∧
      #{x ∈ X | ¬ t ≤ᶠ[atTop] x} < boundingNumber

/-- Inside every positive set some positive restriction of the ideal
is meagre. We allow the complementary coordinates as free bits. -/
def MeagreRestrictions (I : Set (Set ℕ)) : Prop :=
  ∀ D ∉ I, ∃ C ⊆ D, C ∉ I ∧ IsMeagre (codes {E | E ∩ C ∈ I})

variable {I : Set (Set ℕ)} {X : Set (ℕ → ℕ)}

/-- Every restriction to a positive set of an analytic or coanalytic
ideal is meagre. -/
theorem meagreRestrictions_of_analytic (hi : Triple.WeakLaw I)
    (h : AnalyticSet (codes I) ∨ AnalyticSet (codes I)ᶜ) : MeagreRestrictions I := by
  classical
  intro D hd
  refine ⟨D, Subset.rfl, hd, isMeagre_of_ideal ?_ ?_⟩
  · exact ⟨fun he ↦ hd (by simpa using (show Set.univ ∩ D ∈ I from he)),
      fun hs ht ↦ hi.lower (inter_subset_inter hs Subset.rfl) ht,
      fun {A B} ha hb ↦ show (A ∪ B) ∩ D ∈ I from
        (union_inter_distrib_right A B D).symm ▸ hi.union ha hb,
      fun hf ↦ hi.finite (hf.inter_of_left D)⟩
  let p (z : ℕ → Bool) (n : ℕ) := if n ∈ D then z n else false
  have hc : Continuous p := by
    apply continuous_pi
    intro i
    by_cases he : i ∈ D
    · simpa only [p, ite_eq_left he] using (continuous_apply (A := fun _ : ℕ ↦ Bool) i)
    simp only [p, ite_eq_right he, continuous_const]
  have he : codes {E | E ∩ D ∈ I} = p ⁻¹' codes I := by
    ext z
    have hz : decode (p z) = decode z ∩ D := by
      ext i
      by_cases hD : i ∈ D <;> simp [decode, p, hD]
    exact Iff.of_eq (congrArg (· ∈ I) hz.symm)
  have : PolishSpace (ℕ → Bool) := {}
  rw [he]
  rcases h with h | h
  · exact baireMeasurableSet_of_analytic (h.preimage hc)
  exact BaireMeasurableSet.of_compl (baireMeasurableSet_of_analytic (h.preimage hc))

/-- A strictly increasing upper bound. -/
def rising (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  n + (Finset.range (n + 1)).sup f

theorem rising_strict (f : ℕ → ℕ) : StrictMono (rising f) := by
  intro m n h
  apply Nat.add_lt_add_of_lt_of_le h
  exact Finset.sup_mono (Finset.range_mono (Nat.succ_le_succ h.le))

theorem le_rising (f : ℕ → ℕ) (n : ℕ) : f n ≤ rising f n :=
  (Finset.le_sup (f := f) (Finset.mem_range.mpr (Nat.lt_succ_self n))).trans
    (Nat.le_add_left _ _)

/-- On an infinite set of whole blocks some large subfamily of the scale
eventually dominates the test function. -/
theorem CofiniteScale.on_positive (hs : CofiniteScale X)
    (hi : Triple.WeakLaw I) (hm : MeagreRestrictions I)
    (f : ℕ → ℕ) {D : Set ℕ} (hd : D ∉ I) :
    ∃ W ⊆ D, W ∉ I ∧ ∃ L : Set (ℕ → ℕ), #L < boundingNumber ∧
      ∀ x ∈ X, x ∉ L → {n ∈ W | x n < f n}.Finite := by
  obtain ⟨C, hc, -, hj⟩ := hm _ hd
  obtain ⟨a, -, ha, he⟩ := intervals_of_isMeagre (J := {E | E ∩ C ∈ I})
    (fun {_ _} h ↦ hi.lower (inter_subset_inter h Subset.rfl)) hj
  let F (k : ℕ) := Ico (a k) (a (k + 1))
  choose z hz using fun k ↦ ((finite_Ico (a k) (a (k + 1))).image f).bddAbove
  obtain ⟨t, -, hu, hl⟩ := hs.2.2 (rising z) (rising_strict z)
  let U := {n | rising z n < t n}
  let V := ⋃ k ∈ U, F k
  refine ⟨V ∩ C, inter_subset_right.trans hc, fun h ↦ hu ((he V h).subset ?_), _, hl, ?_⟩
  · exact fun k hk ↦ fun j hj ↦ mem_iUnion₂.mpr ⟨k, hk, hj⟩
  intro x hx hxl
  obtain ⟨N, hN⟩ := eventually_atTop.mp (show t ≤ᶠ[atTop] x from
    Classical.byContradiction fun hn ↦ hxl ⟨hx, hn⟩)
  refine (finite_Iio (a N)).subset ?_
  rintro n ⟨⟨hn, -⟩, hlt⟩
  obtain ⟨k, hk, hnk⟩ := mem_iUnion₂.mp hn
  by_cases h : k < N
  · exact hnk.2.trans_le (ha.monotone h)
  exact (hlt.not_ge (((hz k (mem_image_of_mem f hnk)).trans (le_rising z k)).trans
    ((le_of_lt hk).trans ((hN k (not_lt.mp h)).trans
      ((hs.2.1 x hx).monotone ((ha.id_le k).trans hnk.1)))))).elim

end RowGraphs

end TopologyByExample.Alpha
