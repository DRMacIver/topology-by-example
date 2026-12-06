/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.S.p_points_are_remainder_p_points: the P-ultrafilters are the P-points of the space `βω ∖ ω`

The item says that the ultrafilters which the chapter calls P-points are exactly the P-points of the
topological space `βω ∖ ω` of Chapter 10. A point of that space is a free ultrafilter on `ω`, so the statement
compares the glossary predicate `IsPPointUltrafilter` on a free ultrafilter `U` with the glossary predicate
`IsPPointOfSpace` applied to the point `U` of `BetaOmegaRemainder`. The topology is the glossary instance on
`BetaOmegaRemainder`.

The hypothesis that `U` is free is not an addition: it is the book's standing convention for ultrafilters
(`IsFreeUltrafilter`, which `IsPPointUltrafilter` already contains), and it is needed to form the point of the
space. The statement is an equivalence, as the book's "are in fact" asserts.

The book omits the proof as obvious. Here it is spelled out in two directions.

* From the P-point property of `U` to a point being a P-point of the space: given countably many open
  neighbourhoods of `U`, each contains a basic set `A^*` around `U`; the countably many sets `A` lie in `U`,
  and a P-point gives a set `z` in `U` almost contained in each of them. The basic set `z^*` then lies inside
  every neighbourhood.
* From the topological property back to the P-ultrafilter property: given an indexed partition with no piece in
  `U`, the complements of the pieces form countably many neighbourhoods of `U`; a basic neighbourhood inside
  their intersection yields a member of `U` meeting each piece in a finite set.

The auxiliary constructions are the decreasing finite intersections of the given sets and a partition built
from them, together with a free ultrafilter containing any given infinite set.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- The finite intersections `f 0 ∩ ⋯ ∩ f n` of a sequence of sets, defined by recursion on `n`. -/
private def interUpTo (f : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => f 0
  | n + 1 => interUpTo f n ∩ f (n + 1)

/-- The pieces of an indexed partition built from a sequence `f`: the first piece is the complement of the
first finite intersection together with the intersection of all of them, and the piece with index `n + 1` is
the set of points lying in the `n`-th finite intersection but not in the next one. -/
private def pieceOf (f : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => (interUpTo f 0)ᶜ ∪ ⋂ n, interUpTo f n
  | n + 1 => interUpTo f n \ interUpTo f (n + 1)

private theorem interUpTo_subset (f : ℕ → Set ℕ) (n : ℕ) : interUpTo f n ⊆ f n := by
  cases n with
  | zero => exact subset_rfl
  | succ n => exact Set.inter_subset_right

private theorem interUpTo_anti (f : ℕ → Set ℕ) {m n : ℕ} (h : m ≤ n) :
    interUpTo f n ⊆ interUpTo f m := by
  induction n, h using Nat.le_induction with
  | base => exact subset_rfl
  | succ k _ ih => exact Set.inter_subset_left.trans ih

private theorem interUpTo_mem (f : ℕ → Set ℕ) (U : Ultrafilter ℕ) (hf : ∀ n, f n ∈ (U : Filter ℕ))
    (n : ℕ) : interUpTo f n ∈ (U : Filter ℕ) := by
  induction n with
  | zero => exact hf 0
  | succ n ih => exact Filter.inter_mem ih (hf (n + 1))

private theorem pieceOf_cover (f : ℕ → Set ℕ) (n y : ℕ) (hy : y ∉ interUpTo f n) :
    ∃ i ≤ n, y ∈ pieceOf f i := by
  induction n with
  | zero => exact ⟨0, le_rfl, Or.inl hy⟩
  | succ n ih =>
    by_cases hyn : y ∈ interUpTo f n
    · exact ⟨n + 1, le_rfl, ⟨hyn, hy⟩⟩
    · obtain ⟨i, hi, hmem⟩ := ih hyn
      exact ⟨i, hi.trans (Nat.le_succ n), hmem⟩

private theorem pieceOf_iUnion (f : ℕ → Set ℕ) : (⋃ n, pieceOf f n) = Set.univ := by
  apply Set.eq_univ_of_forall
  intro y
  by_cases hy : y ∈ ⋂ n, interUpTo f n
  · exact Set.mem_iUnion.2 ⟨0, Or.inr hy⟩
  · simp only [Set.mem_iInter, not_forall] at hy
    obtain ⟨n, hn⟩ := hy
    obtain ⟨i, _, hi⟩ := pieceOf_cover f n y hn
    exact Set.mem_iUnion.2 ⟨i, hi⟩

private theorem pieceOf_zero_disjoint (f : ℕ → Set ℕ) (j : ℕ) :
    pieceOf f 0 ∩ pieceOf f (j + 1) = ∅ := by
  apply Set.eq_empty_of_forall_notMem
  rintro y ⟨hy0 | hyL, hyj, hyj1⟩
  · exact hy0 (interUpTo_anti f (Nat.zero_le j) hyj)
  · exact hyj1 (Set.mem_iInter.1 hyL (j + 1))

private theorem pieceOf_succ_disjoint (f : ℕ → Set ℕ) {k j : ℕ} (hkj : k < j) :
    pieceOf f (k + 1) ∩ pieceOf f (j + 1) = ∅ := by
  apply Set.eq_empty_of_forall_notMem
  rintro y ⟨⟨hyk, hyk1⟩, hyj, _⟩
  exact hyk1 (interUpTo_anti f (Nat.succ_le_of_lt hkj) hyj)

private theorem pieceOf_disjoint (f : ℕ → Set ℕ) {m n : ℕ} (h : m ≠ n) :
    pieceOf f m ∩ pieceOf f n = ∅ := by
  rcases Nat.lt_trichotomy m n with hmn | rfl | hnm
  · cases m with
    | zero =>
      obtain ⟨j, rfl⟩ : ∃ j, n = j + 1 := ⟨n - 1, by omega⟩
      exact pieceOf_zero_disjoint f j
    | succ k =>
      obtain ⟨j, rfl⟩ : ∃ j, n = j + 1 := ⟨n - 1, by omega⟩
      exact pieceOf_succ_disjoint f (by omega)
  · exact absurd rfl h
  · rw [Set.inter_comm]
    cases n with
    | zero =>
      obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
      exact pieceOf_zero_disjoint f j
    | succ k =>
      obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
      exact pieceOf_succ_disjoint f (by omega)

private theorem pieceOf_isIndexedPartition (f : ℕ → Set ℕ) : IsIndexedPartition (pieceOf f) := by
  unfold IsIndexedPartition
  exact ⟨pieceOf_iUnion f, fun _ _ h => pieceOf_disjoint f h⟩

/-- A P-ultrafilter `U` almost contains each member of a sequence of members of `U` by a single member of
`U`: there is `z ∈ U` with `z ∖ f n` finite for every `n`. -/
private theorem exists_pseudo_subset (U : Ultrafilter ℕ) (hP : IsPPointUltrafilter U) (f : ℕ → Set ℕ)
    (hf : ∀ n, f n ∈ (U : Filter ℕ)) :
    ∃ z ∈ (U : Filter ℕ), ∀ n, (z \ f n).Finite := by
  have hmem : ∀ n, interUpTo f n ∈ (U : Filter ℕ) := interUpTo_mem f U hf
  rcases hP.2 (pieceOf f) (pieceOf_isIndexedPartition f) with ⟨n, hn, _⟩ | ⟨x, hx, hfin⟩
  · cases n with
    | zero =>
      have h2 : pieceOf f 0 ∩ interUpTo f 0 = ⋂ n, interUpTo f n := by
        ext y
        constructor
        · rintro ⟨hy0 | hyL, hyB⟩
          · exact absurd hyB hy0
          · exact hyL
        · intro hyL
          exact ⟨Or.inr hyL, Set.mem_iInter.1 hyL 0⟩
      refine ⟨⋂ n, interUpTo f n, ?_, fun k => ?_⟩
      · rw [← h2]
        exact Filter.inter_mem hn (hmem 0)
      · exact Set.Finite.subset Set.finite_empty
          (fun y hy => (hy.2 (interUpTo_subset f k (Set.mem_iInter.1 hy.1 k))).elim)
    | succ m =>
      exfalso
      have h : pieceOf f (m + 1) ∩ interUpTo f (m + 1) = ∅ := Set.sdiff_inter_self
      have h' := Filter.inter_mem hn (hmem (m + 1))
      rw [h] at h'
      exact (Ultrafilter.empty_notMem (f := U)) h'
  · refine ⟨x, hx, fun n => ?_⟩
    refine Set.Finite.subset ((Set.finite_Iic n).biUnion (fun i _ => hfin i)) ?_
    intro y hy
    have hyB : y ∉ interUpTo f n := fun h => hy.2 (interUpTo_subset f n h)
    obtain ⟨i, hi, hmem'⟩ := pieceOf_cover f n y hyB
    exact Set.mem_biUnion (Set.mem_Iic.2 hi) ⟨hy.1, hmem'⟩

/-- Every neighbourhood of a point of `βω ∖ ω` contains a basic set `A^*` around that point. -/
private theorem exists_basic_subset {v : Set BetaOmegaRemainder} (hv : IsOpen v) :
    ∀ W ∈ v, ∃ A : Set ℕ, A ∈ (W.1 : Filter ℕ) ∧ remainderBasicOpen A ⊆ v := by
  have hv' : TopologicalSpace.GenerateOpen (Set.range remainderBasicOpen) v := hv
  clear hv
  induction hv' with
  | basic s hs =>
    obtain ⟨A, rfl⟩ := hs
    intro W hW
    exact ⟨A, hW, subset_rfl⟩
  | univ =>
    intro W _
    exact ⟨Set.univ, Filter.univ_mem, fun _ _ => trivial⟩
  | inter s t _ _ ihs iht =>
    intro W hW
    obtain ⟨A, hA, hAs⟩ := ihs W hW.1
    obtain ⟨B, hB, hBt⟩ := iht W hW.2
    refine ⟨A ∩ B, Filter.inter_mem hA hB, ?_⟩
    intro X hX
    have hX' : A ∩ B ∈ (X.1 : Filter ℕ) := hX
    exact ⟨hAs (Filter.mem_of_superset hX' Set.inter_subset_left),
      hBt (Filter.mem_of_superset hX' Set.inter_subset_right)⟩
  | sUnion S _ ih =>
    intro W hW
    obtain ⟨s, hsS, hWs⟩ := Set.mem_sUnion.1 hW
    obtain ⟨A, hA, hAs⟩ := ih s hsS W hWs
    exact ⟨A, hA, hAs.trans (Set.subset_sUnion_of_mem hsS)⟩

/-- If a member `z` of a point's ultrafilter almost contains `A` in the sense that `z ∖ A` is finite, then
`A` lies in that ultrafilter too, because the ultrafilter is free. -/
private theorem mem_of_diff_finite {W : BetaOmegaRemainder} {z A : Set ℕ} (hzA : (z \ A).Finite)
    (hz : z ∈ (W.1 : Filter ℕ)) : A ∈ (W.1 : Filter ℕ) := by
  by_contra hA
  have hc : Aᶜ ∈ (W.1 : Filter ℕ) := Ultrafilter.compl_mem_iff_notMem.2 hA
  have hzc : z ∩ Aᶜ ∈ (W.1 : Filter ℕ) := Filter.inter_mem hz hc
  have hinf := (nonprincipal_iff_members_infinite W.1).1 W.2 _ hzc
  exact hinf (by rw [← Set.sdiff_eq]; exact hzA)

/-- Every infinite set lies in a free ultrafilter. -/
private theorem exists_free_ultrafilter_mem {B : Set ℕ} (hB : B.Infinite) :
    ∃ V : Ultrafilter ℕ, (V : Filter ℕ) ≤ Filter.cofinite ∧ B ∈ (V : Filter ℕ) := by
  have hne : (Filter.cofinite ⊓ Filter.principal B).NeBot := by
    rw [Filter.inf_principal_neBot_iff]
    intro s hs
    obtain ⟨x, hx⟩ := (hB.sdiff (Filter.mem_cofinite.1 hs)).nonempty
    exact ⟨x, not_not.1 hx.2, hx.1⟩
  obtain ⟨V, hV⟩ := Ultrafilter.exists_le (Filter.cofinite ⊓ Filter.principal B)
  exact ⟨V, hV.trans inf_le_left, hV (Filter.mem_inf_of_right (Filter.mem_principal_self B))⟩

/-- The topology of the statement's point space is the glossary topology of `βω ∖ ω`: the statement
elaborates the space with the subspace topology from Mathlib's `Ultrafilter ℕ`, which the bridge theorem
identifies with the glossary instance. -/
private theorem isOpen_eq (v : Set BetaOmegaRemainder) :
    @IsOpen BetaOmegaRemainder
        (TopologicalSpace.induced (Subtype.val : BetaOmegaRemainder → Ultrafilter ℕ) Ultrafilter.topologicalSpace)
        v ↔ IsOpen v :=
  (Iff.of_eq (congrArg (fun t : TopologicalSpace BetaOmegaRemainder => @IsOpen BetaOmegaRemainder t v)
    betaOmegaRemainder_topology_eq_induced)).symm

private theorem direction_mp (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) (hP : IsPPointUltrafilter U) :
    IsPPointOfSpace (⟨U, hU.2⟩ : BetaOmegaRemainder) := by
  unfold IsPPointOfSpace
  intro V hVc hVo
  have h1 : ∀ v ∈ V, ∃ A : Set ℕ, A ∈ (U : Filter ℕ) ∧ remainderBasicOpen A ⊆ v := by
    intro v hv
    exact exists_basic_subset ((isOpen_eq v).1 (hVo v hv).1) _ (hVo v hv).2
  choose! g hg using h1
  have hT : (insert Set.univ (g '' V)).Countable := (hVc.image g).insert _
  obtain ⟨f, hf⟩ := hT.exists_eq_range (Set.insert_nonempty _ _)
  have hfU : ∀ n, f n ∈ (U : Filter ℕ) := by
    intro n
    have hfn : f n ∈ insert Set.univ (g '' V) := by
      rw [hf]
      exact ⟨n, rfl⟩
    rcases hfn with h | ⟨v, hv, hgv⟩
    · rw [h]
      exact Filter.univ_mem
    · rw [← hgv]
      exact (hg v hv).1
  obtain ⟨z, hz, hzf⟩ := exists_pseudo_subset U hP f hfU
  refine ⟨remainderBasicOpen z,
    (isOpen_eq _).2 (TopologicalSpace.GenerateOpen.basic (remainderBasicOpen z) (Set.mem_range_self z) :
      TopologicalSpace.GenerateOpen (Set.range remainderBasicOpen) _), hz, ?_⟩
  apply Set.subset_sInter
  intro v hv
  have hgT : g v ∈ insert Set.univ (g '' V) := Set.mem_insert_of_mem _ ⟨v, hv, rfl⟩
  rw [hf] at hgT
  obtain ⟨n, hn⟩ := hgT
  refine Set.Subset.trans ?_ (hg v hv).2
  intro W hW
  rw [← hn]
  exact mem_of_diff_finite (hzf n) hW

private theorem direction_mpr (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U)
    (hS : IsPPointOfSpace (⟨U, hU.2⟩ : BetaOmegaRemainder)) : IsPPointUltrafilter U := by
  unfold IsPPointUltrafilter
  refine ⟨hU, fun u hu => ?_⟩
  by_cases hex : ∃ n, u n ∈ U
  · obtain ⟨n, hn⟩ := hex
    refine Or.inl ⟨n, hn, fun m hm => ?_⟩
    by_contra hne
    have h0 : u m ∩ u n ∈ (U : Filter ℕ) := Filter.inter_mem hm hn
    rw [hu.2 m n hne] at h0
    exact (Ultrafilter.empty_notMem (f := U)) h0
  · right
    simp only [not_exists] at hex
    have hcompl : ∀ n, (u n)ᶜ ∈ (U : Filter ℕ) := fun n => Ultrafilter.compl_mem_iff_notMem.2 (hex n)
    unfold IsPPointOfSpace at hS
    have hopen : ∀ v ∈ Set.range (fun n => remainderBasicOpen ((u n)ᶜ)), IsOpen v := by
      rintro v ⟨n, rfl⟩
      exact (TopologicalSpace.GenerateOpen.basic (remainderBasicOpen ((u n)ᶜ))
        (Set.mem_range_self ((u n)ᶜ)) : TopologicalSpace.GenerateOpen (Set.range remainderBasicOpen) _)
    have hmemv : ∀ v ∈ Set.range (fun n => remainderBasicOpen ((u n)ᶜ)),
        (⟨U, hU.2⟩ : BetaOmegaRemainder) ∈ v := by
      rintro v ⟨n, rfl⟩
      exact hcompl n
    obtain ⟨W, hWo, hpW, hWsub⟩ := hS (Set.range fun n => remainderBasicOpen ((u n)ᶜ))
      (Set.countable_range _) (fun v hv => ⟨(isOpen_eq v).2 (hopen v hv), hmemv v hv⟩)
    obtain ⟨A, hA, hAW⟩ := exists_basic_subset ((isOpen_eq W).1 hWo) _ hpW
    refine ⟨A, hA, fun n => ?_⟩
    by_contra hinf
    obtain ⟨V', hV'cof, hBV'⟩ := exists_free_ultrafilter_mem (B := A ∩ u n) hinf
    have hAV' : A ∈ (V' : Filter ℕ) := Filter.mem_of_superset hBV' Set.inter_subset_left
    have hunV' : u n ∈ (V' : Filter ℕ) := Filter.mem_of_superset hBV' Set.inter_subset_right
    have hq1 : (⟨V', hV'cof⟩ : BetaOmegaRemainder) ∈ remainderBasicOpen A := hAV'
    have hq2 := Set.mem_sInter.1 (hWsub (hAW hq1)) (remainderBasicOpen ((u n)ᶜ)) ⟨n, rfl⟩
    have hq2' : (u n)ᶜ ∈ (V' : Filter ℕ) := hq2
    have h3 : (u n)ᶜ ∩ u n ∈ (V' : Filter ℕ) := Filter.inter_mem hq2' hunV'
    rw [Set.compl_inter_self] at h3
    exact (Ultrafilter.empty_notMem (f := V')) h3

/-- Halbeisen 11.S.p_points_are_remainder_p_points. For a free ultrafilter `U` on `ω`, `U` is a P-point in the
sense of the chapter exactly when the corresponding point of `βω ∖ ω` is a P-point of that topological space. -/
theorem isPPointUltrafilter_iff_isPPointOfSpace (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsPPointUltrafilter U ↔ IsPPointOfSpace (⟨U, hU.2⟩ : BetaOmegaRemainder) :=
  ⟨fun hP => direction_mp U hU hP, fun hS => direction_mpr U hU hS⟩

end Halbeisen
