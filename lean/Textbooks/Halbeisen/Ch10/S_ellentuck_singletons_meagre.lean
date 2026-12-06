/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.ellentuck_singletons_meagre: singletons and countable sets in the Ellentuck topology

The item states that, for the Ellentuck topology on `[ω]^ω`, every singleton is nowhere dense, every
countable set is meagre, and the meagre sets are closed under subsets and countable unions, so that they
form an ideal. The space is the glossary's type synonym `EllentuckSpace`, whose points are the infinite
subsets of `ω`; a subset of `[ω]^ω` is a `Set EllentuckSpace`. Each claim is a separate theorem about that
space, using the glossary's `IsNowhereDenseSet` and `IsMeagreSet`.

The word "ideal" has no glossary entry. The theorems below state the clauses that the sentence describes:
the empty set and the singletons are meagre, meagre sets are closed under subsets, and under finite and
countable unions. The sentence does not say that the ideal is proper (that `[ω]^ω` is not meagre), so that
clause is not stated. No degenerate-case hypothesis is added. Nothing in the item is deferred.

The proofs work from the basic open sets. A private lemma shows that every open set of the Ellentuck space
has a basic neighbourhood inside it around each of its points, by induction on the generated topology; the
converse holds because basic sets are open. From this, the complement of a point is open, and it is dense,
since every nonempty open set contains a basic set, which has two points. The remaining clauses are
transferred to Mathlib's meagre sets through the glossary's bridge lemma.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Helpers: basic neighbourhoods in the Ellentuck space -/

/-- The Ellentuck space has infinite points. -/
private lemma ell_infinite (z : EllentuckSpace) : (Subtype.val z).Infinite := z.2

/-- Membership in `infSubsets univ` for a subset of `ω` is infinitude. -/
private lemma mem_infSubsets_univ_iff (x : Set ℕ) : x ∈ infSubsets (univ : Set ℕ) ↔ x.Infinite := by
  rw [mem_infSubsets_nat]
  simp

/-- Shrinking the finite part, or the infinite part, of a basic set gives a smaller basic set. -/
private lemma basicOpen_mono {s s' : Finset ℕ} {x x' : Set ℕ} (hs : (s : Set ℕ) ⊆ s')
    (hsx : (s' : Set ℕ) ⊆ s ∪ x) (hx : x' ⊆ x) : basicOpen s' x' ⊆ basicOpen s x := by
  rintro w ⟨hw, hs'w, hwsx⟩
  refine ⟨hw, hs.trans hs'w, fun n hn => ?_⟩
  rcases hwsx hn with h | h
  · exact hsx h
  · exact Or.inr (hx h)

/-- The neighbourhood property: every point of `U` lies in a basic set contained in `U`. -/
private abbrev NbhdProp (U : Set EllentuckSpace) : Prop :=
  ∀ z ∈ U, ∃ (s : Finset ℕ) (x : Set ℕ), IsBasicPair s x ∧ Subtype.val z ∈ basicOpen s x ∧
    ellentuckSet (basicOpen s x) ⊆ U

/-- A set with the neighbourhood property is open. -/
private lemma isOpen_of_nbhdProp {U : Set EllentuckSpace} (h : NbhdProp U) : IsOpen U := by
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  obtain ⟨s, x, hp, hzB, hsub⟩ := h z hz
  exact ⟨ellentuckSet (basicOpen s x), hsub, isOpen_ellentuckSet_basicOpen hp, hzB⟩

/-- Every open set has the neighbourhood property, by induction on the generated topology. -/
private lemma nbhdProp_of_generateOpen {U : Set EllentuckSpace}
    (hU : TopologicalSpace.GenerateOpen {U | ∃ B ∈ basicFamily, U = ellentuckSet B} U) :
    NbhdProp U := by
  induction hU with
  | basic V hV =>
    obtain ⟨B, hB, rfl⟩ := hV
    obtain ⟨s, x, hp, rfl⟩ := hB
    intro z hz
    exact ⟨s, x, hp, hz, subset_rfl⟩
  | univ =>
    intro z _
    have hz : Subtype.val z ∈ infSubsets (univ : Set ℕ) := (mem_infSubsets_univ_iff _).2 (ell_infinite z)
    exact ⟨∅, Subtype.val z, ⟨hz, by simp⟩, ⟨hz, by simp⟩, subset_univ _⟩
  | inter V W _ _ ihV ihW =>
    intro z hz
    obtain ⟨s, x, hp, hzB, hsub1⟩ := ihV z hz.1
    obtain ⟨t, y, hq, hzC, hsub2⟩ := ihW z hz.2
    obtain ⟨-, hsz, hzsx⟩ := hzB
    obtain ⟨-, htz, hzty⟩ := hzC
    have key : Subtype.val z ⊆ ((s ∪ t : Finset ℕ) : Set ℕ) ∪ (x ∩ y) := by
      rw [Finset.coe_union]
      intro n hn
      by_cases hnst : n ∈ (s : Set ℕ) ∪ (t : Set ℕ)
      · exact Or.inl hnst
      · right
        rcases hzsx hn with h1 | h1
        · exact absurd (Or.inl h1) hnst
        · rcases hzty hn with h2 | h2
          · exact absurd (Or.inr h2) hnst
          · exact ⟨h1, h2⟩
    have hXinf : (x ∩ y).Infinite := by
      intro hfin
      have hfinz : (Subtype.val z).Finite :=
        ((s ∪ t : Finset ℕ).finite_toSet.union hfin).subset key
      exact ell_infinite z hfinz
    have hpair : IsBasicPair (s ∪ t) (x ∩ y) := by
      refine ⟨(mem_infSubsets_univ_iff _).2 hXinf, fun a ha b hb => ?_⟩
      obtain ⟨-, hlt1⟩ := hp
      obtain ⟨-, hlt2⟩ := hq
      rcases Finset.mem_union.1 ha with ha' | ha'
      · exact hlt1 a ha' b hb.1
      · exact hlt2 a ha' b hb.2
    have hzmem : Subtype.val z ∈ basicOpen (s ∪ t) (x ∩ y) := by
      refine ⟨(mem_infSubsets_univ_iff _).2 (ell_infinite z), ?_, key⟩
      rw [Finset.coe_union]
      exact Set.union_subset hsz htz
    have hm1 : basicOpen (s ∪ t) (x ∩ y) ⊆ basicOpen s x :=
      basicOpen_mono (Finset.coe_subset.2 Finset.subset_union_left)
        (by
          rw [Finset.coe_union]
          exact Set.union_subset Set.subset_union_left ((htz.trans hzsx)))
        Set.inter_subset_left
    have hm2 : basicOpen (s ∪ t) (x ∩ y) ⊆ basicOpen t y :=
      basicOpen_mono (Finset.coe_subset.2 Finset.subset_union_right)
        (by
          rw [Finset.coe_union]
          exact Set.union_subset ((hsz.trans hzty)) Set.subset_union_left)
        Set.inter_subset_right
    refine ⟨s ∪ t, x ∩ y, hpair, hzmem, fun w hw => ⟨hsub1 (hm1 hw), hsub2 (hm2 hw)⟩⟩
  | sUnion S _ ih =>
    intro z hz
    obtain ⟨V, hVS, hzV⟩ := hz
    obtain ⟨s, x, hp, hzB, hsub⟩ := ih V hVS z hzV
    exact ⟨s, x, hp, hzB, hsub.trans (subset_sUnion_of_mem hVS)⟩

/-- Every open set of the Ellentuck space has the neighbourhood property. -/
private lemma nbhdProp_of_isOpen {U : Set EllentuckSpace} (h : IsOpen U) : NbhdProp U :=
  nbhdProp_of_generateOpen h

/-- Cutting the infinite set `z` at a natural number `a`: the finite part `s` is the part of `z` up to
`a` and the infinite part `w` is the part of `z` above `a`. -/
private lemma cut_basic (z : EllentuckSpace) (a : ℕ) :
    ∃ (s : Finset ℕ) (w : Set ℕ), IsBasicPair s w ∧ Subtype.val z ∈ basicOpen s w ∧
      (∀ n, n ∈ s ↔ n ∈ Subtype.val z ∧ n ≤ a) ∧ (∀ n, n ∈ w ↔ n ∈ Subtype.val z ∧ a < n) := by
  have hfin : (Set.Iic a ∩ Subtype.val z).Finite := (Set.finite_Iic a).subset Set.inter_subset_left
  have hmem : ∀ n, n ∈ hfin.toFinset ↔ n ∈ Subtype.val z ∧ n ≤ a := fun n => by
    rw [Set.Finite.mem_toFinset]
    exact ⟨fun h => ⟨h.2, h.1⟩, fun h => ⟨h.2, h.1⟩⟩
  have hw : ∀ n, n ∈ Subtype.val z \ Set.Iic a ↔ n ∈ Subtype.val z ∧ a < n := fun n =>
    ⟨fun h => ⟨h.1, not_le.1 h.2⟩, fun h => ⟨h.1, not_le.2 h.2⟩⟩
  have hwinf : (Subtype.val z \ Set.Iic a).Infinite := (ell_infinite z).sdiff (Set.finite_Iic a)
  have hsub : (hfin.toFinset : Set ℕ) ⊆ Subtype.val z := fun n hn => ((hmem n).1 (Finset.mem_coe.1 hn)).1
  refine ⟨hfin.toFinset, Subtype.val z \ Set.Iic a, ⟨(mem_infSubsets_univ_iff _).2 hwinf, ?_⟩, ⟨?_, hsub, ?_⟩,
    hmem, hw⟩
  · intro p hp b hb
    have hp' := (hmem p).1 hp
    have hb' : ¬ b ≤ a := hb.2
    exact lt_of_le_of_lt hp'.2 (not_le.1 hb')
  · exact (mem_infSubsets_univ_iff _).2 (ell_infinite z)
  · intro n hn
    by_cases h : n ≤ a
    · exact Or.inl (Finset.mem_coe.2 ((hmem n).2 ⟨hn, h⟩))
    · exact Or.inr ((hw n).2 ⟨hn, not_le.1 h⟩)

/-- Two distinct points of the Ellentuck space are separated: some basic set contains the first and
misses the second. -/
private lemma exists_basic_avoid {z x : EllentuckSpace} (hzx : z ≠ x) :
    ∃ (s : Finset ℕ) (w : Set ℕ), IsBasicPair s w ∧ Subtype.val z ∈ basicOpen s w ∧
      Subtype.val x ∉ basicOpen s w := by
  by_cases h : ∃ a ∈ Subtype.val z, a ∉ Subtype.val x
  · obtain ⟨a, haz, hax⟩ := h
    obtain ⟨s, w, hp, hzB, hs, -⟩ := cut_basic z a
    refine ⟨s, w, hp, hzB, fun hxB => hax ?_⟩
    obtain ⟨-, hsx, -⟩ := hxB
    exact hsx (Finset.mem_coe.2 ((hs a).2 ⟨haz, le_rfl⟩))
  · simp only [not_exists, not_and, not_not] at h
    have hb : ∃ b ∈ Subtype.val x, b ∉ Subtype.val z := by
      by_contra hc
      simp only [not_exists, not_and, not_not] at hc
      exact hzx (Subtype.ext (Set.Subset.antisymm h hc))
    obtain ⟨b, hbx, hbz⟩ := hb
    obtain ⟨s, w, hp, hzB, hs, hw⟩ := cut_basic z b
    refine ⟨s, w, hp, hzB, fun hxB => ?_⟩
    obtain ⟨-, -, hxsw⟩ := hxB
    rcases hxsw hbx with hbs | hbw
    · exact hbz ((hs b).1 (Finset.mem_coe.1 hbs)).1
    · exact hbz ((hw b).1 hbw).1

/-- The complement of a point of the Ellentuck space is open. -/
private lemma isOpen_compl_singleton_ell (x : EllentuckSpace) : IsOpen ({x} : Set EllentuckSpace)ᶜ := by
  apply isOpen_of_nbhdProp
  intro z hz
  have hzx : z ≠ x := hz
  obtain ⟨s, w, hp, hzB, hxB⟩ := exists_basic_avoid hzx
  refine ⟨s, w, hp, hzB, ?_⟩
  intro y hy
  rw [Set.mem_compl_singleton_iff]
  rintro rfl
  exact hxB hy

/-! ### The singleton clauses -/

/-- Halbeisen 10.S.ellentuck_singletons_meagre. Every singleton of the Ellentuck space `[ω]^ω` is
nowhere dense. The complement of the singleton is open, and it is dense: every nonempty open set contains a
basic set, which has at least two points, so it cannot lie inside the singleton. -/
theorem ellentuck_singleton_nowhereDense (x : EllentuckSpace) :
    IsNowhereDenseSet ({x} : Set EllentuckSpace) := by
  unfold IsNowhereDenseSet
  refine ⟨({x} : Set EllentuckSpace)ᶜ, isOpen_compl_singleton_ell x, ?_, subset_rfl⟩
  unfold IsDenseSet
  intro V hV hVne
  obtain ⟨z, hzV⟩ := hVne
  obtain ⟨s, w, hp, hzB, hsub⟩ := nbhdProp_of_isOpen hV z hzV
  obtain ⟨-, hsz, hzsw⟩ := hzB
  obtain ⟨n, hnz, hns⟩ := (ell_infinite z).exists_notMem_finset s
  have hy2inf : (Subtype.val z \ {n}).Infinite := (ell_infinite z).sdiff (Set.finite_singleton n)
  obtain ⟨y, hy⟩ : ∃ y : EllentuckSpace, Subtype.val y = Subtype.val z \ {n} :=
    ⟨toEllentuck _ hy2inf, rfl⟩
  have hyB : Subtype.val y ∈ basicOpen s w := by
    rw [hy]
    refine ⟨(mem_infSubsets_univ_iff _).2 hy2inf, fun m hm => ⟨hsz (Finset.mem_coe.1 hm), ?_⟩,
      fun m hm => hzsw hm.1⟩
    intro hmn
    have hmn' : m = n := hmn
    subst hmn'
    exact hns (Finset.mem_coe.1 hm)
  by_cases hyx : y = x
  · have hzy : z ≠ y := by
      intro h
      have h' : Subtype.val z = Subtype.val z \ {n} := by
        rw [← hy]
        exact congrArg Subtype.val h
      have hnz' : n ∈ Subtype.val z \ {n} := by
        rw [← h']
        exact hnz
      exact hnz'.2 (Set.mem_singleton n)
    have hzx : z ≠ x := by
      rw [← hyx]
      exact hzy
    exact ⟨z, Set.mem_compl_singleton_iff.2 hzx, hzV⟩
  · exact ⟨y, Set.mem_compl_singleton_iff.2 hyx, hsub hyB⟩

/-- Halbeisen 10.S.ellentuck_singletons_meagre. Every singleton of the Ellentuck space is meagre, since a
nowhere dense set is meagre. This is the singleton clause of the ideal described in the item. -/
theorem ellentuck_singleton_isMeagreSet (x : EllentuckSpace) :
    IsMeagreSet ({x} : Set EllentuckSpace) := by
  unfold IsMeagreSet
  refine ⟨{({x} : Set EllentuckSpace)}, ?_, Set.countable_singleton _, (Set.sUnion_singleton _).symm⟩
  intro N hN
  rw [Set.mem_singleton_iff.1 hN]
  exact ellentuck_singleton_nowhereDense x

/-- Halbeisen 10.S.ellentuck_singletons_meagre. Every countable subset of the Ellentuck space is meagre. -/
theorem ellentuck_countable_isMeagreSet (A : Set EllentuckSpace) (hA : A.Countable) :
    IsMeagreSet A := by
  unfold IsMeagreSet
  refine ⟨(fun a => ({a} : Set EllentuckSpace)) '' A, ?_, hA.image _, ?_⟩
  · rintro N ⟨a, -, rfl⟩
    exact ellentuck_singleton_nowhereDense a
  · ext b
    constructor
    · intro hb
      exact ⟨{b}, ⟨b, hb, rfl⟩, rfl⟩
    · rintro ⟨N, ⟨a, ha, rfl⟩, hbN⟩
      have hba : b = a := hbN
      rw [hba]
      exact ha

/-- Halbeisen 10.S.ellentuck_singletons_meagre. A subset of a meagre subset of the Ellentuck space is
meagre. -/
theorem ellentuck_isMeagreSet_of_subset {A B : Set EllentuckSpace} (hBA : B ⊆ A)
    (hA : IsMeagreSet A) : IsMeagreSet B :=
  (isMeagreSet_iff B).2 (IsMeagre.mono hBA ((isMeagreSet_iff A).1 hA))

/-- Halbeisen 10.S.ellentuck_singletons_meagre. A countable union of meagre subsets of the Ellentuck space
is meagre. -/
theorem ellentuck_isMeagreSet_sUnion_of_countable {𝓜 : Set (Set EllentuckSpace)} (h𝓜 : 𝓜.Countable)
    (hmeagre : ∀ M ∈ 𝓜, IsMeagreSet M) : IsMeagreSet (⋃₀ 𝓜) := by
  rw [isMeagreSet_iff, Set.sUnion_eq_biUnion]
  exact isMeagre_biUnion h𝓜 (fun M hM => (isMeagreSet_iff M).1 (hmeagre M hM))

/-- Halbeisen 10.S.ellentuck_singletons_meagre. The empty subset of the Ellentuck space is meagre. This is
the empty-set clause of the ideal described in the item. -/
theorem ellentuck_isMeagreSet_empty : IsMeagreSet (∅ : Set EllentuckSpace) :=
  (isMeagreSet_iff _).2 IsMeagre.empty

/-- Halbeisen 10.S.ellentuck_singletons_meagre. The union of two meagre subsets of the Ellentuck space is
meagre, so the meagre sets are closed under finite unions. -/
theorem ellentuck_isMeagreSet_union {A B : Set EllentuckSpace} (hA : IsMeagreSet A)
    (hB : IsMeagreSet B) : IsMeagreSet (A ∪ B) :=
  (isMeagreSet_iff _).2 (((isMeagreSet_iff _).1 hA).union ((isMeagreSet_iff _).1 hB))

end Halbeisen
