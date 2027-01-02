/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Thinning

/-!
# The Scott counterexample from an arbitrary failure of covering

First realize membership in the limit on a sequence, in both directions.
Now any further thinning keeps every token of the limit in each tail union.
The thinning bound of the preceding file makes all these tail unions wide.
This verifies the last hypothesis of the abstract grid construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ScottGame.CoverFamilies

open SequentialScott.Tokens He

variable {ι : Type}

/-- Select a sequence deciding membership in both directions and meeting
each externally prescribed requirement from its own stage onwards. -/
theorem both {A : Type} [Nonempty A] (f : Ultrafilter ι) (E : ι → Set A)
    (hc : ∀ i, (E i).Countable) (hl : (limSet f E).Countable)
    (T : ℕ → ι → Prop) (ht : ∀ n, ∀ᶠ i in (f : Filter ι), T n i) :
    ∃ e : ℕ → ι, (∀ n m, n ≤ m → T n (e m)) ∧
      ∀ z, ∀ᶠ n in atTop, z ∈ E (e n) ↔ z ∈ limSet f E := by
  obtain ⟨z, hz⟩ := countable_iff_exists_subset_range.mp hl
  let P (n : ℕ) (i : ι) := T n i ∧ (z n ∈ limSet f E → z n ∈ E i)
  have hp (n) : ∀ᶠ i in (f : Filter ι), P n i := by
    apply (ht n).and
    by_cases h : z n ∈ limSet f E
    · exact (show ∀ᶠ i in (f : Filter ι), z n ∈ E i from h).mono fun _ hi _ ↦ hi
    exact Eventually.of_forall fun _ h' ↦ (h h').elim
  obtain ⟨e, he, hm⟩ := Rows.diag f E hc (fun m i ↦ ∀ n ∈ Iic m, P n i)
    (fun m ↦ (eventually_all_finite (finite_Iic m)).mpr fun n _ ↦ hp n)
  refine ⟨e, fun n m h ↦ (he m n h).1, ?_⟩
  intro a
  by_cases h : a ∈ limSet f E
  · obtain ⟨n, rfl⟩ := hz h
    exact (eventually_ge_atTop n).mono fun m hmn ↦ ⟨fun _ ↦ h, (he m n hmn).2⟩
  exact (hm a h).mono fun _ he ↦ iff_of_false he h

variable {H : CoverFamilies} {s : ℚ}

theorem select (f : Ultrafilter ι) (E : ι → Board OmegaOne)
    (hh : ∀ i, Above (E i) s) (h : ∀ i c, H.fits (high s) (p s) c (row (E i) c))
    (T : ℕ → ι → Prop) (ht : ∀ n, ∀ᶠ i in (f : Filter ι), T n i) :
    ∃ (e : ℕ → ι) (B : ℕ → Board OmegaOne), (∀ n, T n (e n)) ∧
      (∀ n, Above (B n) s) ∧ (∀ n c, H.fits (low s) (u s) c (row (B n) c)) ∧
      Antitone B ∧ (∀ n, E (e n) ⊆ B n) ∧ (∀ z, (∀ n, z ∈ B n) ↔ z ∈ limSet f E) := by
  have hl : (limSet f E).Countable :=
    small_board (A := limSet f E) (fun c ↦
      limit_fits f (fun i ↦ row (E i) c) (fun i ↦ h i c))
  obtain ⟨a, ha, he⟩ := both f E (fun i ↦ small_board (h i)) hl T ht
  obtain ⟨r, hr, hw⟩ := widen_sequence (fun n ↦ E (a n)) fun n c ↦ h _ c
  let e n := a (r n)
  let B n := ⋃ i ≥ n, E (e i)
  refine ⟨e, B, fun n ↦ ha n _ (hr n), ?_, ?_, ?_,
    fun n _ hz ↦ mem_iUnion₂.mpr ⟨n, le_rfl, hz⟩, ?_⟩
  · intro n z hz
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hz
    exact hh (e i) _ hi
  · intro n c
    refine (hw c).weaken le_rfl le_rfl fun b hb ↦ ?_
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp (show (c, b) ∈ B n from hb)
    exact mem_iUnion.mpr ⟨i, hi⟩
  · intro n m hnm z hz
    obtain ⟨i, hi, he'⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨i, hnm.trans hi, he'⟩
  intro z
  obtain ⟨k, hk⟩ := eventually_atTop.mp (he z)
  constructor
  · intro h
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (h k)
    exact (hk _ (hi.trans (hr i))).mp hi'
  intro h n
  exact mem_iUnion₂.mpr ⟨max k n, le_max_right _ _,
    (hk _ ((le_max_left k n).trans (hr _))).mpr h⟩

/-- No additional set-theoretic hypothesis is needed to build this grid
from the closed families. -/
def grid (H : CoverFamilies) : Grid OmegaOne where
  wf := wellFounded_lt
  later f := by
    obtain ⟨b, hb⟩ := Luzin.later _ (countable_range f)
    exact ⟨b, fun n ↦ hb _ (mem_range_self n)⟩
  wide s := H.fits (low s) (u s)
  narrow s := H.fits (high s) (p s)
  few := H.few
  bound h := Luzin.later _ h.small
  one s c a := H.singleton _ _ c a
  zero s c := H.empty _ _ c
  widen := fun {s _ _} h ↦ h.weaken (lt_high s).le (p_lt s).le Subset.rfl
  lower h ha := ha.weaken (lt_low h).le (gap h).le Subset.rfl
  limit f E h := limit_fits f E h
  select := select

/-- Every failure of the countable cover principle yields a locally compact
Scott dcpo in which the neighbourhood player wins at every point. -/
abbrev Space (H : CoverFamilies) := X H.grid

theorem countable (x : H.Space) : x.E.Countable := small_board x.bounds.1

theorem win (H : CoverFamilies) : WSpace H.Space := by
  refine (tests (X := H.Space) X.ht X.E open_height open_miss countable ?_).wSpace
  intro V ho x hx
  obtain ⟨s, F, hw, hs⟩ := basis ho hx
  exact ⟨s, F, hw.1, hw.2, fun _ hy he ↦ hs ⟨hy, he⟩⟩

end TopologyByExample.ScottGame.CoverFamilies
