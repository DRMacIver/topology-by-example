/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10

/-!
# Halbeisen 10.S.meagre_in_basic_criterion: a sufficient condition for meagreness inside a basic open set

The item is a remark, stated without proof, that follows from parts (a) and (b) of Theorem 10.4. It gives a
sufficient condition for a family `A ⊆ [ω]^ω` to be meagre in a basic open set `[s, x]^ω`: whenever every basic
open subset `[t, y]^ω` of `[s, x]^ω` contains a basic open set `[t, y']^ω`, with `y'` an infinite subset of `y`,
that misses `A`, the family `A` is meagre in `[s, x]^ω`. The statement uses the glossary's `IsMeagreIn`,
`basicOpen` and `IsBasicPair`. The pair `(s, x)` is required to be admissible, since the book's `[s, x]^ω` is a
basic open set, and the quantified pairs `(t, y)` are required to be admissible, as the notation `[t, y]^ω`
requires. The standing hypothesis `A ⊆ [ω]^ω` of the surrounding section is restored; Theorem 10.4 is stated for
such `A`. No result of the book is assumed as a hypothesis: the statement is the criterion itself. The proof
below argues directly from the definitions and does not use Theorem 10.4. It shows that the part of `A` inside
`[s, x]^ω` is nowhere dense in the Ellentuck topology, using that every nonempty open set contains a basic
open set, and then takes the one-element family as the countable family of nowhere dense sets. Nothing is
deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Restricting the second coordinate of a basic open set to a smaller set only shrinks the set. This is the
monotonicity lemma used throughout the criterion: a basic open set `[t, y]^ω` lies in `[t', y']^ω` as soon as
`t'` is contained in `t`, `t` is covered by `t' ∪ y'`, and `y` is covered by `t' ∪ y'`. -/
private theorem basicOpen_subset_of {t t' : Finset ℕ} {y y' : Set ℕ}
    (hT : (t' : Set ℕ) ⊆ t) (hS : (t : Set ℕ) ⊆ t' ∪ y') (hY : y ⊆ t' ∪ y') :
    basicOpen t y ⊆ basicOpen t' y' := by
  rintro w ⟨hw, hts, hwt⟩
  refine ⟨hw, hT.trans hts, fun a ha => ?_⟩
  rcases hwt ha with h | h
  · exact hS h
  · exact hY h

/-- If two admissible pairs `(s, x)` and `(s', x')` have a common point `z`, then `(s ∪ s', x ∩ x')` is
admissible, `z` lies in `[s ∪ s', x ∩ x']^ω`, and this basic open set lies in both `[s, x]^ω` and `[s', x']^ω`. -/
private theorem basic_union_inter_facts {s s' : Finset ℕ} {x x' z : Set ℕ}
    (hsx : IsBasicPair s x) (hs'x' : IsBasicPair s' x') (hz : z ∈ basicOpen s x)
    (hz' : z ∈ basicOpen s' x') :
    IsBasicPair (s ∪ s') (x ∩ x') ∧ z ∈ basicOpen (s ∪ s') (x ∩ x') ∧
      basicOpen (s ∪ s') (x ∩ x') ⊆ basicOpen s x ∧ basicOpen (s ∪ s') (x ∩ x') ⊆ basicOpen s' x' := by
  obtain ⟨hzsub, hsz, hzs⟩ := hz
  obtain ⟨-, hs'z, hzs'⟩ := hz'
  have hzinf : z.Infinite := ((mem_infSubsets_nat _ _).1 hzsub).2
  have hsub : z \ ↑(s ∪ s') ⊆ x ∩ x' := by
    rintro w ⟨hwz, hwn⟩
    rw [Finset.coe_union, Set.mem_union, not_or] at hwn
    exact ⟨Or.resolve_left (hzs hwz) hwn.1, Or.resolve_left (hzs' hwz) hwn.2⟩
  have hxinf : (x ∩ x').Infinite := Set.Infinite.mono hsub (hzinf.sdiff (Finset.finite_toSet _))
  have hpair : IsBasicPair (s ∪ s') (x ∩ x') := by
    refine ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, hxinf⟩, fun a ha b hb => ?_⟩
    rcases Finset.mem_union.1 ha with ha | ha
    · exact hsx.2 a ha b hb.1
    · exact hs'x'.2 a ha b hb.2
  have hs'sub : (s' : Set ℕ) ⊆ s ∪ x := hs'z.trans hzs
  have hssub : (s : Set ℕ) ⊆ s' ∪ x' := hsz.trans hzs'
  have hmem : z ∈ basicOpen (s ∪ s') (x ∩ x') := by
    refine ⟨hzsub, ?_, ?_⟩
    · rw [Finset.coe_union]
      exact Set.union_subset hsz hs'z
    · intro w hw
      simp only [Finset.coe_union, Set.mem_union]
      by_cases hws : w ∈ (s : Set ℕ)
      · exact Or.inl (Or.inl hws)
      by_cases hws' : w ∈ (s' : Set ℕ)
      · exact Or.inl (Or.inr hws')
      exact Or.inr ⟨Or.resolve_left (hzs hw) hws, Or.resolve_left (hzs' hw) hws'⟩
  refine ⟨hpair, hmem, ?_, ?_⟩
  · refine basicOpen_subset_of ?_ ?_ ?_
    · intro a ha
      simp [ha]
    · rw [Finset.coe_union]
      exact Set.union_subset Set.subset_union_left hs'sub
    · exact fun a ha => Or.inr ha.1
  · refine basicOpen_subset_of ?_ ?_ ?_
    · intro a ha
      simp [ha]
    · rw [Finset.coe_union]
      exact Set.union_subset hssub Set.subset_union_left
    · exact fun a ha => Or.inr ha.2

/-- Every nonempty open set of the Ellentuck space contains a basic open set around each of its points.
The proof follows the generation of the Ellentuck topology by the basic family: basic sets are their own
witnesses, the whole space is witnessed by `[∅, z]^ω`, and finite intersections are witnessed by
`[s ∪ s', x ∩ x']^ω`. -/
private theorem exists_basic_mem_subset_of_generateOpen :
    ∀ U : Set EllentuckSpace, TopologicalSpace.GenerateOpen {U | ∃ B ∈ basicFamily, U = ellentuckSet B} U →
      ∀ z ∈ U, ∃ (s : Finset ℕ) (x : Set ℕ), IsBasicPair s x ∧ z ∈ ellentuckSet (basicOpen s x) ∧
        ellentuckSet (basicOpen s x) ⊆ U := by
  intro U hU
  induction hU with
  | basic V hV =>
    obtain ⟨B, ⟨s, x, hpair, rfl⟩, rfl⟩ := hV
    intro z hz
    exact ⟨s, x, hpair, hz, subset_rfl⟩
  | univ =>
    intro z _
    refine ⟨∅, Subtype.val z, ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, z.2⟩, fun a ha => by simp at ha⟩,
      ?_, subset_univ _⟩
    exact ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, z.2⟩, by simp, by simp⟩
  | inter V W _ _ ihV ihW =>
    intro z hz
    obtain ⟨s1, x1, p1, hz1, hsub1⟩ := ihV z hz.1
    obtain ⟨s2, x2, p2, hz2, hsub2⟩ := ihW z hz.2
    obtain ⟨hpair, hmem, hA, hB⟩ := basic_union_inter_facts p1 p2 hz1 hz2
    refine ⟨s1 ∪ s2, x1 ∩ x2, hpair, hmem, ?_⟩
    intro w hw
    exact ⟨hsub1 (hA hw), hsub2 (hB hw)⟩
  | sUnion S _ ih =>
    intro z hz
    obtain ⟨V, hVS, hzV⟩ := Set.mem_sUnion.1 hz
    obtain ⟨s, x, p, hzb, hsub⟩ := ih V hVS z hzV
    exact ⟨s, x, p, hzb, hsub.trans (Set.subset_sUnion_of_mem hVS)⟩

/-- Every point of a nonempty open set of the Ellentuck space lies in a basic open set contained in it. -/
private theorem exists_basic_mem_subset {U : Set EllentuckSpace} (hU : IsOpen U) {z : EllentuckSpace}
    (hz : z ∈ U) : ∃ (s : Finset ℕ) (x : Set ℕ), IsBasicPair s x ∧ z ∈ ellentuckSet (basicOpen s x) ∧
      ellentuckSet (basicOpen s x) ⊆ U :=
  exists_basic_mem_subset_of_generateOpen U hU z hz

/-- Halbeisen 10.S.meagre_in_basic_criterion. Let `A ⊆ [ω]^ω`, and let `(s, x)` be an admissible pair. If every
basic open set `[t, y]^ω` inside `[s, x]^ω` contains a basic open set `[t, y']^ω` (with `y'` an infinite subset of
`y`) that misses `A`, then `A` is meagre in `[s, x]^ω`. -/
theorem isMeagreIn_of_forall_exists_disjoint (A : Set (Set ℕ))
    (hA : A ⊆ infSubsets (Set.univ : Set ℕ)) (s : Finset ℕ) (x : Set ℕ) (hsx : IsBasicPair s x)
    (h : ∀ t : Finset ℕ, ∀ y : Set ℕ, IsBasicPair t y → basicOpen t y ⊆ basicOpen s x →
      ∃ y' ∈ infSubsets y, A ∩ basicOpen t y' = ∅) :
    IsMeagreIn A s x := by
  -- The standing hypothesis `A ⊆ [ω]^ω` is not needed by the argument below.
  have _hA_unused := hA
  -- Every basic open set `[s', x']^ω` contains a basic open set missing `A ∩ [s, x]^ω`.
  have hP : ∀ s' : Finset ℕ, ∀ x' : Set ℕ, IsBasicPair s' x' → ∃ t : Finset ℕ, ∃ y : Set ℕ,
      IsBasicPair t y ∧ basicOpen t y ⊆ basicOpen s' x' ∧ basicOpen t y ∩ (A ∩ basicOpen s x) = ∅ := by
    intro s' x' hs'x'
    by_cases hex : ∃ z, z ∈ basicOpen s' x' ∩ basicOpen s x
    · obtain ⟨z, hz', hz⟩ := hex
      obtain ⟨hpair, _, hsubS, hsubS'⟩ := basic_union_inter_facts hsx hs'x' hz hz'
      obtain ⟨y', hy'mem, hdisj⟩ := h (s ∪ s') (x ∩ x') hpair hsubS
      have hy'sub : y' ⊆ x ∩ x' := ((mem_infSubsets_nat _ _).1 hy'mem).1
      have hy'inf : y'.Infinite := ((mem_infSubsets_nat _ _).1 hy'mem).2
      have hpair' : IsBasicPair (s ∪ s') y' :=
        ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, hy'inf⟩, fun a ha b hb => hpair.2 a ha b (hy'sub hb)⟩
      have hsubY : basicOpen (s ∪ s') y' ⊆ basicOpen (s ∪ s') (x ∩ x') :=
        basicOpen_subset_of subset_rfl Set.subset_union_left (fun a ha => Or.inr (hy'sub ha))
      refine ⟨s ∪ s', y', hpair', hsubY.trans hsubS', ?_⟩
      refine Set.eq_empty_iff_forall_notMem.2 fun w hw => ?_
      exact (Set.eq_empty_iff_forall_notMem.1 hdisj) w ⟨hw.2.1, hw.1⟩
    · refine ⟨s', x', hs'x', subset_rfl, Set.eq_empty_iff_forall_notMem.2 fun w hw => ?_⟩
      exact hex ⟨w, hw.1, hw.2.2⟩
  -- The part of `A` inside `[s, x]^ω` is nowhere dense: the union `O` of the basic open sets missing it is
  -- open, disjoint from it, and dense.
  have hnd : IsNowhereDenseSet (ellentuckSet (A ∩ basicOpen s x)) := by
    unfold IsNowhereDenseSet
    refine ⟨⋃₀ {V | ∃ t : Finset ℕ, ∃ y : Set ℕ,
      (IsBasicPair t y ∧ basicOpen t y ∩ (A ∩ basicOpen s x) = ∅) ∧ V = ellentuckSet (basicOpen t y)},
      ?_, ?_, ?_⟩
    · apply isOpen_sUnion
      rintro V ⟨t, y, ⟨hpair, -⟩, rfl⟩
      exact isOpen_ellentuckSet_basicOpen hpair
    · unfold IsDenseSet
      intro U hU hne
      obtain ⟨z, hzU⟩ := hne
      obtain ⟨s', x', hpair', hz', hsubU⟩ := exists_basic_mem_subset hU hzU
      obtain ⟨t, y, hpair, hsub, hdisj⟩ := hP s' x' hpair'
      have hyinf : y.Infinite := ((mem_infSubsets_nat _ _).1 hpair.1).2
      have hinf : ((t : Set ℕ) ∪ y).Infinite := hyinf.mono subset_union_right
      have hwit : toEllentuck ((t : Set ℕ) ∪ y) hinf ∈ ellentuckSet (basicOpen t y) := by
        show ((t : Set ℕ) ∪ y) ∈ basicOpen t y
        exact ⟨(mem_infSubsets_nat _ _).2 ⟨subset_univ _, hinf⟩, Set.subset_union_left, subset_rfl⟩
      have hsub' : ellentuckSet (basicOpen t y) ⊆ ellentuckSet (basicOpen s' x') := fun w hw => hsub hw
      refine ⟨toEllentuck ((t : Set ℕ) ∪ y) hinf, ?_, hsubU (hsub' hwit)⟩
      exact Set.mem_sUnion.2 ⟨ellentuckSet (basicOpen t y), ⟨t, y, ⟨hpair, hdisj⟩, rfl⟩, hwit⟩
    · intro w hw hwE
      obtain ⟨V, ⟨t, y, ⟨-, hdisj⟩, rfl⟩, hwV⟩ := Set.mem_sUnion.1 hw
      exact (Set.eq_empty_iff_forall_notMem.1 hdisj) w.1 ⟨hwV, hwE⟩
  unfold IsMeagreIn
  refine ⟨{ellentuckSet (A ∩ basicOpen s x)}, ?_, Set.countable_singleton _, (Set.sUnion_singleton _).symm⟩
  intro N hN
  rw [Set.mem_singleton_iff] at hN
  rw [hN]
  exact hnd

end Halbeisen
