/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Dense families of infinite sets and sequential compactness

A family dense in the infinite subsets of ℕ determines a dense open set of free
ultrafilters. Meeting a family for each possible limit suffices to produce a convergent
subsequence in a compact space. This is the lower bound by the Novák number of ω*.
The tower number gives a sufficient condition for meeting the families.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Cardinal Filter Set Topology

namespace TopologyByExample

open CardinalCharacteristics

/-- A free ultrafilter can meet any collection of at most κ families dense under
inclusion in the infinite subsets of ℕ. -/
def MeetsDenseFamilies (κ : Cardinal.{0}) : Prop :=
  ∀ (ι : Type) (_ : #ι ≤ κ) (D : ι → Set (Set ℕ)),
    (∀ i A, A.Infinite → ∃ B ⊆ A, B.Infinite ∧ B ∈ D i) →
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ cofinite ∧ ∀ i, ∃ B ∈ p, B ∈ D i

/-- An almost decreasing family of infinite sets is contained in a free ultrafilter. -/
private theorem exists_ultrafilter_of_almostDecreasing {ι : Type} [LinearOrder ι]
    {T : ι → Set ℕ} (hi : ∀ i, (T i).Infinite) (ha : ∀ i j, i < j → T j ⊆* T i) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ cofinite ∧ ∀ i, T i ∈ p := by
  cases isEmpty_or_nonempty ι with
  | inl h => exact ⟨hyperfilter ℕ, hyperfilter_le_cofinite, isEmptyElim⟩
  | inr h =>
    obtain ⟨i₀⟩ := h
    let l : Filter ℕ :=
      { sets := {A | ∃ i, T i ⊆* A}
        univ_sets := ⟨i₀, almostSubset_of_subset (subset_univ _)⟩
        sets_of_superset := by
          rintro A B ⟨i, hi⟩ hab
          exact ⟨i, hi.trans_subset hab⟩
        inter_sets := by
          rintro A B ⟨i, hA⟩ ⟨j, hB⟩
          have h (a b : ι) (hle : a ≤ b) : T b ⊆* T a := by
            rcases hle.eq_or_lt with rfl | ht
            · exact .rfl
            exact ha a b ht
          refine ⟨max i j, almostSubset_iff.mpr ?_⟩
          rw [sdiff_inter]
          exact (almostSubset_iff.mp ((h _ _ (le_max_left i j)).trans hA)).union
            (almostSubset_iff.mp ((h _ _ (le_max_right i j)).trans hB)) }
    have : l.NeBot := by
      refine Filter.neBot_iff.mpr fun heq ↦ ?_
      obtain ⟨i, he⟩ := (show ∅ ∈ l by rw [heq]; exact mem_bot)
      exact (he.infinite (hi i)) finite_empty
    refine ⟨Ultrafilter.of l, (Ultrafilter.of_le l).trans ?_,
      fun i ↦ Ultrafilter.of_le l (show T i ∈ l from ⟨i, .rfl⟩)⟩
    intro s hs
    exact ⟨i₀, almostSubset_iff.mpr ((mem_cofinite.mp hs).subset fun _ ht ↦ ht.2)⟩

/-- The proper initial segments of a list of 𝔱 requirements are short enough for
pseudo-intersections. The full list needs only an ultrafilter. -/
theorem meetsDenseFamilies_towerNumber : MeetsDenseFamilies towerNumber := by
  classical
  intro ι hc D hd
  let I := (#ι).ord.ToType
  have he : #I = #ι := mk_ord_toType _
  obtain ⟨e⟩ := Cardinal.eq.mp he
  have hsmall (i : I) : #(Iio i) < towerNumber :=
    (mk_Iio_lt i (by simp [I])).trans_le (he.le.trans hc)
  have hstep (i : I) (A : Set ℕ) (ha : A.Infinite) :
      ∃ B ⊆ A, B.Infinite ∧ (A \ B).Infinite ∧ B ∈ D (e i) := by
    obtain ⟨C, hca, hc, hdiff⟩ := exists_infinite_subset_infinite_sdiff ha
    obtain ⟨B, hbc, hb, hm⟩ := hd (e i) C hc
    exact ⟨B, hbc.trans hca, hb, hdiff.mono (sdiff_subset_sdiff_right hbc), hm⟩
  obtain ⟨T, ht⟩ := exists_almostDecreasing_of_step hsmall (fun i B ↦ B ∈ D (e i)) hstep
  obtain ⟨p, hp, hm⟩ := exists_ultrafilter_of_almostDecreasing
    (T := T) (fun i ↦ (ht i).1) (fun i j hij ↦ ((ht j).2.2 i hij).1)
  refine ⟨p, hp, fun i ↦ ?_⟩
  obtain ⟨j, rfl⟩ := e.surjective i
  exact ⟨T j, hm j, (ht j).2.1⟩

/-- A compact space of size at most κ is sequentially compact if a free ultrafilter
can meet any κ dense families. No separation hypothesis is needed. -/
theorem MeetsDenseFamilies.seqCompactSpace {κ : Cardinal.{0}} (h : MeetsDenseFamilies κ)
    {X : Type} [TopologicalSpace X] [CompactSpace X] (hc : #X ≤ κ) : SeqCompactSpace X := by
  classical
  refine ⟨fun u _ ↦ ?_⟩
  by_contra hn
  let D (x : X) : Set (Set ℕ) := {B | ∃ U ∈ 𝓝 x, ∀ n ∈ B, u n ∉ U}
  have hd (x : X) (A : Set ℕ) (hA : A.Infinite) :
      ∃ B ⊆ A, B.Infinite ∧ B ∈ D x := by
    let φ := Nat.nth (· ∈ A)
    have hm : StrictMono φ := Nat.nth_strictMono hA
    have hnt : ¬ Tendsto (u ∘ φ) atTop (𝓝 x) :=
      fun ht ↦ hn ⟨x, mem_univ x, φ, hm, ht⟩
    obtain ⟨U, hu, hf⟩ := not_tendsto_iff_exists_frequently_notMem.mp hnt
    refine ⟨φ '' {i | (u ∘ φ) i ∉ U}, ?_,
      (Nat.frequently_atTop_iff_infinite.mp hf).image hm.injective.injOn, U, hu, ?_⟩
    · rintro _ ⟨i, _, rfl⟩
      exact Nat.nth_mem_of_infinite hA i
    · rintro _ ⟨i, hi, rfl⟩
      exact hi
  obtain ⟨p, -, hp⟩ := h X hc D hd
  obtain ⟨B, hb, U, hu, hout⟩ := hp (p.map u).lim
  have hmem : u ⁻¹' U ∈ p := (p.map u).le_nhds_lim hu
  obtain ⟨n, hnB, hnU⟩ := Ultrafilter.nonempty_of_mem (inter_mem hb hmem)
  exact hout n hnB hnU

end TopologyByExample
