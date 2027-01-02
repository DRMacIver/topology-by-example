/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Cofinite
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The last two ideals are Fréchet

Given a sequence of proposed rows, either infinitely many have
finite sections or infinitely many have an infinite section each.
In the second case a single successful support containing infinitely
many of the chosen labels suffices, with repetitions counted.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.RowSpectrum

open Triple

variable {X : Type*} [TopologicalSpace X] {x : X} {s t : ℕ → Set X}
  {k : Kind} {L : Set ℕ}

omit [TopologicalSpace X] in
/-- Success on an injectively reindexed sequence of subrows is enough
for the last two levels. -/
theorem restore (hk : k = .three ∨ k = .four) {r : ℕ → ℕ} (hr : Injective r)
    (ht : ∀ i, t i ⊆ s (r i)) {A : Set X} (hc : Captures t A k) : Captures s A k := by
  have h i : t i ∩ A ⊆ s (r i) ∩ A := inter_subset_inter (ht i) Subset.rfl
  rcases hk with rfl | rfl <;> simp only [Captures] at hc ⊢
  · apply (hc.image hr.injOn).mono
    rintro _ ⟨i, hi, rfl⟩
    exact Set.Infinite.mono (h i) hi
  apply (hc.image hr.injOn).mono
  rintro _ ⟨i, hi, rfl⟩
  exact Set.Nonempty.mono (h i) hi

/-- Inside the double orthogonal, every list visits some member
infinitely often. -/
theorem frequent {I : Set (Set ℕ)} (hi : WeakLaw I)
    (h : ¬∃ S ⊆ L, S.Infinite ∧ Triple.Orthogonal I S) {g : ℕ → ℕ}
    (hg : ∀ i, g i ∈ L) :
    ∃ M ∈ I, ∃ᶠ n in atTop, g n ∈ M := by
  by_cases hf : (range g).Finite
  · exact ⟨_, hi.finite hf, (Eventually.of_forall fun _ ↦ mem_range_self _).frequently⟩
  by_contra hn
  apply h
  refine ⟨range g, range_subset_iff.mpr hg, hf, fun M hm ↦ ?_⟩
  have he : ¬∃ᶠ n in atTop, g n ∈ M := fun e ↦ hn ⟨_, hm, e⟩
  rw [Nat.frequently_atTop_iff_infinite, not_infinite] at he
  apply (he.image g).subset
  rintro _ ⟨ha, i, rfl⟩
  exact ⟨i, ha, rfl⟩

/-- A failed support for either of the last two levels has an infinite
subset all of whose infinite subsets still fail. -/
theorem frechet (hs : Rows x s) (hd : Pairwise (Disjoint on s)) (hb : BaseOne x s)
    (hk : k = .three ∨ k = .four) :
    Frechet (success x s k) := by
  intro L hl
  by_contra hn
  apply hl
  intro t ht hu _
  by_cases hf : ∃ᶠ n in atTop, ∀ i, (s i ∩ t n).Finite
  · obtain ⟨r, hr, he⟩ := extraction_of_frequently_atTop hf
    obtain ⟨A, ha, hc⟩ := hb _ (ht.reindex r) he
    have hm (i) : (t (r i) ∩ A).Infinite := by
      simpa only [comp_apply, _root_.sdiff_sdiff_right_self] using (ht (r i)).2.1.sdiff (hc i)
    apply ht.solution ha
    apply restore hk hr.injective (t := t ∘ r) (fun _ ↦ Subset.rfl)
    rcases hk with rfl | rfl
    · exact infinite_univ.mono fun i _ ↦ hm i
    exact infinite_univ.mono fun i _ ↦ (hm i).nonempty
  obtain ⟨r, hr, he⟩ := extraction_of_frequently_atTop (not_frequently.mp hf).frequently
  have he' (n) : ∃ i ∈ L, (s i ∩ t (r n)).Infinite := by
    by_contra! hh
    apply he n
    intro i
    by_cases hi : i ∈ L
    · exact hh i hi
    apply finite_empty.subset
    rintro a ⟨ha, hm⟩
    obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp (hu _ hm)
    exact (disjoint_left.mp (hd (show i ≠ j from fun e ↦ hi (e.symm ▸ hj))) ha h).elim
  choose g hg hi using he'
  obtain ⟨M, hm, hM⟩ := frequent (law hs k) hn hg
  obtain ⟨v, hv, hw⟩ := extraction_of_frequently_atTop hM
  let a n := s (g (v n)) ∩ t (r (v n))
  have ha : Rows x a := fun n ↦ ⟨(hs _).1.mono inter_subset_left, hi _,
    (hs _).2.2.subset inter_subset_left⟩
  obtain ⟨A, -, -, -, hA, hc⟩ := hm a ha
    (fun n ↦ inter_subset_left.trans (row_subset (hw n))) (by rintro rfl; simp at hk)
  exact ht.solution hA (restore hk (hr.injective.comp hv.injective)
    (fun _ ↦ inter_subset_right) hc)

/-- The necessary conditions for simultaneous realization. -/
theorem laws (hs : Rows x s) (hd : Pairwise (Disjoint on s)) (hb : BaseOne x s) :
    Laws (success x s) :=
  ⟨law hs, nested x s, fun _ h ↦ subunions hs hd hb h,
    frechet hs hd hb (.inl rfl), frechet hs hd hb (.inr rfl)⟩

end TopologyByExample.Alpha.RowSpectrum
