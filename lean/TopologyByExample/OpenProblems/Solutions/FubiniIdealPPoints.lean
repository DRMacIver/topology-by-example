/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# P-points are exactly the `Fin × Fin`-ultrafilters

For a family `ℐ` of subsets of `ℕ`, a free ultrafilter `u` on `ℕ` is an `ℐ`-ultrafilter when
for every map `f : ℕ → ℕ` some member of `u` has its image under `f` in `ℐ`. Take for `ℐ` the
Fubini ideal `Fin × Fin`, transported to `ℕ` by the pairing `Nat.pair`: a set belongs to it when
all but finitely many of its columns are finite. Then a free ultrafilter is an `ℐ`-ultrafilter
if and only if it is a P-point. Given a partition `(v n)` of `ℕ`, the map sending `k` to the pair
`(c k, k)`, where `c k` is the index of the piece containing `k`, sends each piece into a single
column; conversely, given `f`, the first coordinates of `f` define a partition.

This is a known fact (Filipów, Kowitz and Kwela record it, with a reference, as Theorem 2.4(1) of
the paper cited below). It answers positively the question of SPM Bulletin 22, Section 2,
catalogued as `TBE-OP-3427`,
`TopologyByExample.OpenProblems.SpmAndArxivSurveys.SpmIdealCharacterizingPPoints`.

## Main results

* `TopologyByExample.OpenProblems.Solutions.fubiniIdeal`: the ideal `Fin × Fin` on `ℕ`; it
  contains every singleton and is closed under subsets, as the question requires.
* `TopologyByExample.OpenProblems.Solutions.isFamilyUltrafilter_fubiniIdeal_iff`: a free
  ultrafilter is a `Fin × Fin`-ultrafilter if and only if it is a P-point.
* `TopologyByExample.OpenProblems.Solutions.spmIdealCharacterizingPPoints`: the catalogued
  statement holds.

## References

* R. Filipów, K. Kowitz and A. Kwela, *Characterizing existence of certain ultrafilters*,
  arXiv:2308.12594.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set

namespace TopologyByExample.OpenProblems.Solutions

open SpmAndArxivSurveys TopologyByExample.SetTheory TopologyByExample.CardinalCharacteristics

/-- The Fubini ideal `Fin × Fin` transported to `ℕ` by `Nat.pair`: a set `B` belongs to it when
all but finitely many of its columns `{m | Nat.pair n m ∈ B}` are finite. -/
def fubiniIdeal : Set (Set ℕ) :=
  {B | ∀ᶠ n in atTop, {m : ℕ | Nat.pair n m ∈ B}.Finite}

/-- A `Fin × Fin`-ultrafilter is a P-point. -/
theorem isPPointUltrafilter_of_isFamilyUltrafilter {u : Ultrafilter ℕ}
    (hfam : IsFamilyUltrafilter fubiniIdeal u) : IsPPointUltrafilter u := by
  refine ⟨hfam.1, fun v hv ↦ ?_⟩
  have hcov (k : ℕ) : ∃ n, k ∈ v n := mem_iUnion.1 (hv.1 ▸ mem_univ k)
  choose c hc using hcov
  obtain ⟨A, hA, hfin⟩ := hfam.2 (fun k ↦ Nat.pair (c k) k)
  have hev : ∀ᶠ n in atTop, (A ∩ v n).Finite := by
    refine hfin.mono fun n hn ↦ hn.subset fun m hm ↦ ?_
    have hcm : c m = n := by
      by_contra h
      have hmem : m ∈ v (c m) ∩ v n := ⟨hc m, hm.2⟩
      rw [hv.2 _ _ h] at hmem
      exact hmem
    exact ⟨m, hm.1, by simp only [hcm]⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 hev
  by_cases hex : ∃ n, v n ∈ u
  · obtain ⟨n₀, hn₀⟩ := hex
    refine Or.inl ⟨n₀, hn₀, fun m hm ↦ ?_⟩
    by_contra hne
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (Filter.inter_mem hm hn₀)
    rw [hv.2 m n₀ hne] at hx
    exact hx
  · push Not at hex
    have hx : A ∩ ⋂ n ∈ Finset.range N, (v n)ᶜ ∈ (u : Filter ℕ) :=
      Filter.inter_mem hA ((biInter_finset_mem _).2 fun n _ ↦
        Ultrafilter.compl_mem_iff_notMem.2 (hex n))
    refine Or.inr ⟨_, hx, fun n ↦ ?_⟩
    by_cases hn : n < N
    · refine Set.finite_empty.subset ?_
      rintro y ⟨hy, hyn⟩
      exact mem_iInter₂.1 hy.2 n (Finset.mem_range.2 hn) hyn
    · exact (hN n (not_lt.1 hn)).subset fun y hy ↦ ⟨hy.1.1, hy.2⟩

/-- A P-point is a `Fin × Fin`-ultrafilter. -/
theorem isFamilyUltrafilter_of_isPPointUltrafilter {u : Ultrafilter ℕ}
    (hp : IsPPointUltrafilter u) : IsFamilyUltrafilter fubiniIdeal u := by
  refine ⟨hp.1, fun f ↦ ?_⟩
  set w : ℕ → Set ℕ := fun n ↦ {k | (Nat.unpair (f k)).1 = n} with hw_def
  have hw : (⋃ n, w n) = univ ∧ ∀ m n, m ≠ n → w m ∩ w n = ∅ := by
    refine ⟨eq_univ_of_forall fun k ↦ mem_iUnion.2 ⟨(Nat.unpair (f k)).1, rfl⟩, ?_⟩
    intro m n hmn
    ext k
    simp only [hw_def, mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
    intro h1 h2
    exact hmn (h1.symm.trans h2)
  rcases hp.2 w hw with ⟨n₀, hn₀, -⟩ | ⟨x, hx, hxfin⟩
  · refine ⟨w n₀, hn₀, (eventually_ne_atTop n₀).mono fun n hn ↦ ?_⟩
    refine Set.finite_empty.subset ?_
    rintro m ⟨k, hk, hkeq⟩
    have h1 : (Nat.unpair (f k)).1 = n₀ := hk
    rw [hkeq, Nat.unpair_pair] at h1
    exact hn h1
  · refine ⟨x, hx, Eventually.of_forall fun n ↦ ?_⟩
    refine ((hxfin n).image fun k ↦ (Nat.unpair (f k)).2).subset ?_
    rintro m ⟨k, hkx, hkeq⟩
    have hkw : k ∈ w n := by
      change (Nat.unpair (f k)).1 = n
      simp [hkeq]
    exact ⟨k, ⟨hkx, hkw⟩, by simp [hkeq]⟩

/-- A free ultrafilter on `ℕ` is a `Fin × Fin`-ultrafilter if and only if it is a P-point. -/
theorem isFamilyUltrafilter_fubiniIdeal_iff {u : Ultrafilter ℕ} :
    IsFamilyUltrafilter fubiniIdeal u ↔ IsPPointUltrafilter u :=
  ⟨isPPointUltrafilter_of_isFamilyUltrafilter, isFamilyUltrafilter_of_isPPointUltrafilter⟩

/-- Every singleton belongs to `Fin × Fin`. -/
theorem singleton_mem_fubiniIdeal (k : ℕ) : {k} ∈ fubiniIdeal :=
  Eventually.of_forall fun n ↦ (Set.finite_singleton (Nat.unpair k).2).subset fun m hm ↦ by
    have hm : Nat.pair n m = k := hm
    simp [← hm]

/-- `Fin × Fin` is closed under subsets. -/
theorem mem_fubiniIdeal_of_subset {A B : Set ℕ} (hA : A ∈ fubiniIdeal) (hBA : B ⊆ A) :
    B ∈ fubiniIdeal :=
  Eventually.mono hA fun _ hn ↦ hn.subset fun _ hm ↦ hBA hm

/-- `TBE-OP-3427` holds: the ideal `Fin × Fin` contains all singletons, is closed under subsets,
and its ultrafilters are exactly the P-points. -/
theorem spmIdealCharacterizingPPoints : SpmIdealCharacterizingPPoints :=
  ⟨fubiniIdeal, singleton_mem_fubiniIdeal, fun _ hA _ hBA ↦ mem_fubiniIdeal_of_subset hA hBA,
    fun _ _ ↦ isFamilyUltrafilter_fubiniIdeal_iff⟩

end TopologyByExample.OpenProblems.Solutions
