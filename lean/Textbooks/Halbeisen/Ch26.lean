/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22
import Halbeisen.Glossary.Ch26
import Halbeisen.Ch09.Part1
import Halbeisen.Ch11.Part1
import Halbeisen.Ch11.Part2
import Halbeisen.Ch14
import Halbeisen.Ch22

/-!
# `Halbeisen.Ch26`

This module consolidates 7 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch26.S_ellentuck_base_agreement`: Halbeisen 26.S.ellentuck_base_agreement: the Mathias basic sets are Ellentuck base sets
* `Halbeisen.Ch26.I26_3`: Halbeisen 26.3: a bad Mathias condition has an ugly extension with the same stem
* `Halbeisen.Ch26.S_ugly_implies_bad`: Halbeisen 26.S.ugly_implies_bad: ugly conditions are bad
* `Halbeisen.Ch26.I26_4`: Halbeisen 26.4: ugly Mathias conditions can be extended to completely ugly ones
* `Halbeisen.Ch26.S_cov_m_sufficient_for_ramsey`: Halbeisen 26.S.cov_m_sufficient_for_ramsey: the meagre covering number as a sufficient condition
* `Halbeisen.Ch26.RR184`: Halbeisen, Related Result 184: the Ramsey property of projective sets
* `Halbeisen.Ch26.RR193`: Halbeisen, Related Result 193: Matet forcing

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_ellentuck_base_agreement

/-!
## Halbeisen 26.S.ellentuck_base_agreement: the Mathias basic sets are Ellentuck base sets

This item is a remark. For a Mathias condition `(s, x)` of the poset `M_E`, the set `[s, x]^ω` of Chapter 26 is
a basic set of the Ellentuck topology of Chapter 10. The Lean states three claims for each condition
`p : MathiasPoset E`: the pair `(p.stem, p.reservoir)` is an admissible pair (the side conditions of the
notation `[s, x]^ω`, which the glossary's `basicOpen` does not build in), the set `basicOpen p.stem p.reservoir`
is a member of the basic family `basicFamily` of Chapter 10, and that set is the set of infinite `z` with
`s ⊆ z ⊆ s ∪ x`. The standing hypothesis that `E` is a Ramsey family is restored as `IsRamseyFamily E`
in each claim, as the glossary's dropped-conditions record asks. Nothing in the item is deferred, and no
proposition is cited.
-/

namespace Halbeisen

open Set

/-- Halbeisen 26.S.ellentuck_base_agreement. For a Mathias condition `(s, x)` over a Ramsey family, the pair
`(s, x)` is admissible in the sense of Chapter 10. Restored side conditions: `IsBasicPair` is asserted of the
exhibited pair. -/
theorem mathiasPoset_isBasicPair_stem_reservoir {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    (p : MathiasPoset E) :
    IsBasicPair p.stem p.reservoir := by
  exact MathiasPoset.isBasicPair hE.1 p

/-- Halbeisen 26.S.ellentuck_base_agreement. For a Mathias condition `(s, x)` over a Ramsey family, the set
`[s, x]^ω` is a member of the basic family of the Ellentuck topology of Chapter 10. -/
theorem mathiasPoset_basicOpen_mem_basicFamily {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    (p : MathiasPoset E) :
    basicOpen p.stem p.reservoir ∈ basicFamily := by
  exact ⟨p.stem, p.reservoir, MathiasPoset.isBasicPair hE.1 p, rfl⟩

/-- Halbeisen 26.S.ellentuck_base_agreement. For a Mathias condition `(s, x)` over a Ramsey family, the set
`[s, x]^ω` is the set of infinite `z` with `s ⊆ z ⊆ s ∪ x`, which is the set of Chapter 26 itself. -/
theorem mathiasPoset_basicOpen_eq_infinite_between {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    (p : MathiasPoset E) :
    basicOpen p.stem p.reservoir =
      {z : Set ℕ | z ∈ infSubsets (univ : Set ℕ) ∧ (p.stem : Set ℕ) ⊆ z ∧
        z ⊆ (p.stem : Set ℕ) ∪ p.reservoir} := by
  -- The equality is a definitional unfolding of `basicOpen` and `mem_basicOpen_iff`, so the
  -- standing hypothesis is not used; it is kept in the statement and marked as used here.
  have _hE := hE
  ext z
  exact p.mem_basicOpen_iff z

end Halbeisen

end S_ellentuck_base_agreement

section I26_3

/-!
## Halbeisen 26.3: a bad Mathias condition has an ugly extension with the same stem

The item asserts that a bad Mathias condition `(s, x)` has an extension `(s, y)` with the same stem
that is ugly. Both notions are relative to a set `O` of conditions. The book takes `O` to be open, which
is the glossary's `IsUpperSet O`, and the family `E` is the Ramsey family fixed by the chapter, so
`IsRamseyFamily E` is assumed; the Ramsey property includes the freeness that the book's proof uses.
The statement is about a condition `p` of the Mathias poset `M_E`, and its extension `q` is a condition
with `p ≤ q` and the same stem, so the conclusion includes that `q` is a condition.

The proof runs the Maiden's game `G_E` with a memoryless strategy: she keeps the stem fixed and, at each
round, picks the first reservoir set she can find inside her current set that keeps the basic sets
inside the open set, falling back to removing an initial segment otherwise. Since the Maiden has no
winning strategy, some play has Death's numbers forming a member `z` of `E`. Splitting `z` by Lemma 11.1
into the numbers whose round was "good" and the rest, one of the two pieces lies in `E`. The good piece
cannot lie in `E` (it would make `(s, x)` good), so the other piece is the required extension.
-/

namespace Halbeisen

open Set

/-- A set `x'` is a legal next move for the Maiden after the round `(xn, an)` with respect to the set `O`
and the stem `s`: it lies in `E`, lies in `xn` above `an`, and its basic set over `s ∪ {an}` lies in `Ō`. -/
private abbrev IsNextMove (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ) (xn : Set ℕ)
    (an : ℕ) (x' : Set ℕ) : Prop :=
  x' ∈ E ∧ x' ⊆ xn \ Set.Iio (an + 1) ∧ basicOpen (insert an s) x' ⊆ MathiasPoset.bigUnion O

open scoped Classical in
/-- The Maiden's next move after the round `(xn, an)`: a chosen legal move if one exists, and otherwise
the set `xn` with its initial segment up to `an` removed. -/
private noncomputable def nextMove_I26_3 (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ)
    (xn : Set ℕ) (an : ℕ) : Set ℕ :=
  if h : ∃ x', IsNextMove E O s xn an x' then Classical.choose h else xn \ Set.Iio (an + 1)

/-- The chosen next move is legal whenever some legal move exists. -/
private theorem nextMove_spec (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ)
    (xn : Set ℕ) (an : ℕ) (h : ∃ x', IsNextMove E O s xn an x') :
    IsNextMove E O s xn an (nextMove_I26_3 E O s xn an) := by
  unfold nextMove_I26_3
  split_ifs
  exact Classical.choose_spec h

/-- The next move stays in `E` when the current set does, because `E` is free. -/
private theorem nextMove_mem (E : Set (Set ℕ)) (hE : IsFreeFamily E) (O : Set (MathiasPoset E))
    (s : Finset ℕ) (xn : Set ℕ) (an : ℕ) (hxn : xn ∈ E) :
    nextMove_I26_3 E O s xn an ∈ E := by
  unfold nextMove_I26_3
  split_ifs with h
  · exact (Classical.choose_spec h).1
  · exact isFreeFamily_sdiff_Iio hE hxn (an + 1)

/-- The next move is contained in the current set. -/
private theorem nextMove_subset (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ)
    (xn : Set ℕ) (an : ℕ) : nextMove_I26_3 E O s xn an ⊆ xn := by
  unfold nextMove_I26_3
  split_ifs with h
  · exact fun e he => ((Classical.choose_spec h).2.1 he).1
  · exact Set.sdiff_subset

/-- The Maiden's memoryless strategy: her first move is `x`, and after a completed round `(xn, an)` her
next move is `nextMove` applied to that round. -/
private noncomputable def maidenStrat (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ)
    (x : Set ℕ) : MaidenStrategy (Set ℕ) ℕ :=
  fun h => match h.getLast? with
    | none => x
    | some p => nextMove_I26_3 E O s p.1 p.2

/-- After `i + 1` completed rounds, the strategy answers with the next move after round `i`. -/
private theorem maidenStrat_runHistory (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ)
    (x : Set ℕ) (r : Run (Set ℕ) ℕ) (i : ℕ) :
    maidenStrat E O s x (runHistory r (i + 1)) = nextMove_I26_3 E O s (r i).1 (r i).2 := by
  unfold maidenStrat runHistory
  rw [List.range_succ, List.map_append]
  simp

/-- Key step: a bad pair `(s, x)` has a subset `y` of `x` such that `(s, y)` is a Mathias condition and is ugly.
The Maiden plays the strategy `maidenStrat`; Death's play gives `z ∈ E`, and Lemma 11.1 splits `z` into two
pieces of which one lies in `E`. -/
private theorem exists_ugly_subset_of_bad {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    {O : Set (MathiasPoset E)} (s : Finset ℕ) (x : Set ℕ) (hc : MathiasCond E s x)
    (hbad : MathiasBad E O s x) :
    ∃ y : Set ℕ, MathiasCond E s y ∧ y ⊆ x ∧ MathiasUgly E O s y := by
  -- The strategy lands in `E`: its first move is `x` and later moves are `nextMove` values.
  have hinto : IsStrategyInto E (maidenStrat E O s x) := by
    intro h hh
    unfold maidenStrat
    cases hl : h.getLast? with
    | none => exact hc.1
    | some p => exact nextMove_mem E hE.1 O s p.1 p.2 (hh p (List.mem_of_getLast? hl))
  -- The strategy is not winning, since the Maiden has no winning strategy in `G_E`.
  have hnot : ¬ IsWinningStrategy maidenDeathLegal (maidenLegal E) (maidenDeathWins E)
      (maidenStrat E O s x) := fun hw => hE.2 ⟨_, hinto, hw⟩
  unfold IsWinningStrategy at hnot
  push Not at hnot
  obtain ⟨r, hfol, hdl, hnl⟩ := hnot
  have hrun0 : runHistory r 0 = [] := rfl
  have hx0 : (r 0).1 = x := by
    rw [hfol 0, hrun0]
    rfl
  have hsucc : ∀ i, (r (i + 1)).1 = nextMove_I26_3 E O s (r i).1 (r i).2 := by
    intro i
    rw [hfol (i + 1), maidenStrat_runHistory]
  have hmemE : ∀ i, (r i).1 ∈ E := by
    intro i
    induction i with
    | zero => rw [hx0]; exact hc.1
    | succ n ih => rw [hsucc n]; exact nextMove_mem E hE.1 O s _ _ ih
  have hsub : ∀ i, (r (i + 1)).1 ⊆ (r i).1 := by
    intro i
    rw [hsucc i]
    exact nextMove_subset E O s _ _
  have hanti : Antitone (fun i => (r i).1) := antitone_nat_of_succ_le (fun i => hsub i)
  have hain : ∀ i, (r i).2 ∈ (r i).1 := fun i => (hdl i).1
  have hmono : StrictMono (fun i => (r i).2) := strictMono_nat_of_lt_succ (fun i => (hdl i).2)
  have hleg : maidenLegal E r := fun i => ⟨hmemE i, hain i, hsub i, (hdl i).2⟩
  -- Death's numbers form a member `z` of `E`, and `z ⊆ x`.
  have hz : Set.range (fun i => (r i).2) ∈ E := hnl hleg
  have hzx : Set.range (fun i => (r i).2) ⊆ x := by
    rintro b ⟨i, rfl⟩
    have h2 : (r i).1 ⊆ (r 0).1 := hanti (Nat.zero_le i)
    rw [hx0] at h2
    exact h2 (hain i)
  -- The set `y` of Death's numbers whose round was good.
  obtain ⟨y, hy⟩ : ∃ y : Set ℕ, ∀ b, b ∈ y ↔ ∃ i, (r i).2 = b ∧
      basicOpen (insert (r i).2 s) (r (i + 1)).1 ⊆ MathiasPoset.bigUnion O :=
    ⟨{b | ∃ i, (r i).2 = b ∧
      basicOpen (insert (r i).2 s) (r (i + 1)).1 ⊆ MathiasPoset.bigUnion O}, fun b => Iff.rfl⟩
  have hyz : y ⊆ Set.range (fun i => (r i).2) := by
    intro b hb
    obtain ⟨i, hi, -⟩ := (hy b).1 hb
    exact ⟨i, hi⟩
  have hyx : y ⊆ x := hyz.trans hzx
  -- Lemma 11.1 applied to `z = y ∪ (z \ y)`.
  obtain ⟨F, hF, hEF⟩ := hE.1
  have hsplit : y ∈ E ∨ (Set.range (fun i => (r i).2) \ y) ∈ E := by
    have hz' : Set.range (fun i => (r i).2) ∈ positiveSets F := by
      rw [← hEF]
      exact hz
    have hu : y ∪ (Set.range (fun i => (r i).2) \ y) = Set.range (fun i => (r i).2) :=
      Set.union_sdiff_cancel hyz
    have h11 := mem_positiveSets_of_union_mem_positiveSets F hF.1 y _
      (by rw [hu]; exact hz')
    rw [hEF]
    exact h11
  -- The case `y ∈ E` contradicts the badness of `(s, x)`.
  have hnotyE : y ∉ E := by
    intro hyE
    have hgood : MathiasGood E O s x := by
      refine ⟨y, ⟨hyE, fun a ha b hb => hc.2 a ha b (hyx hb)⟩, hyx, ?_⟩
      intro w hw
      obtain ⟨hwinf, hsw, hwsy⟩ := hw
      have hwI : w.Infinite := ((mem_infSubsets_nat _ _).1 hwinf).2
      have hdiff : (w \ (s : Set ℕ)).Infinite := hwI.sdiff (Finset.finite_toSet s)
      obtain ⟨b, hb_def⟩ : ∃ b, sInf (w \ (s : Set ℕ)) = b := ⟨_, rfl⟩
      have hb_mem : b ∈ w \ (s : Set ℕ) := by
        rw [← hb_def]
        exact Nat.sInf_mem hdiff.nonempty
      have hb_min : ∀ c ∈ w \ (s : Set ℕ), b ≤ c := fun c hcm => by
        rw [← hb_def]
        exact Nat.sInf_le hcm
      have hby : b ∈ y := by
        rcases hwsy hb_mem.1 with h | h
        · exact absurd h hb_mem.2
        · exact h
      obtain ⟨i, hi, hPi⟩ := (hy b).1 hby
      have hmemw : w ∈ basicOpen (insert (r i).2 s) (r (i + 1)).1 := by
        refine ⟨hwinf, ?_, ?_⟩
        · intro c hcin
          rw [Finset.mem_coe, Finset.mem_insert] at hcin
          rcases hcin with hcin | hcin
          · rw [hcin, hi]
            exact hb_mem.1
          · exact hsw (Finset.mem_coe.2 hcin)
        · intro c hcw
          by_cases hcs : c ∈ (s : Set ℕ)
          · exact Or.inl (Finset.mem_coe.2 (Finset.mem_insert_of_mem (Finset.mem_coe.1 hcs)))
          · have hcy : c ∈ y := (hwsy hcw).resolve_left hcs
            obtain ⟨j, hj, -⟩ := (hy c).1 hcy
            by_cases hcb : c = b
            · exact Or.inl (Finset.mem_coe.2 (Finset.mem_insert.2 (Or.inl (hcb.trans hi.symm))))
            · have hbc : b < c := lt_of_le_of_ne (hb_min c ⟨hcw, hcs⟩) (fun h => hcb h.symm)
              have hlt : (r i).2 < (r j).2 := by
                rw [hi, hj]
                exact hbc
              have hij : i < j := hmono.lt_iff_lt.1 hlt
              have hcj : c ∈ (r j).1 := by
                rw [← hj]
                exact hain j
              have hsubj : (r j).1 ⊆ (r (i + 1)).1 := hanti (Nat.succ_le_of_lt hij)
              exact Or.inr (hsubj hcj)
      exact hPi hmemw
    exact hbad hgood
  -- So `z \ y` lies in `E`, and it witnesses the conclusion.
  have hwE : (Set.range (fun i => (r i).2) \ y) ∈ E := hsplit.resolve_left hnotyE
  have hwcond : MathiasCond E s (Set.range (fun i => (r i).2) \ y) :=
    ⟨hwE, fun a ha b hb => hc.2 a ha b (hzx hb.1)⟩
  refine ⟨Set.range (fun i => (r i).2) \ y, hwcond, fun b hb => hzx hb.1, ?_⟩
  intro c hcw
  have hcnot : c ∉ y := hcw.2
  obtain ⟨i, hi⟩ := hcw.1
  have hi' : (r i).2 = c := hi
  have hnotP : ¬ (basicOpen (insert (r i).2 s) (r (i + 1)).1 ⊆ MathiasPoset.bigUnion O) :=
    fun hP => hcnot ((hy c).2 ⟨i, hi', hP⟩)
  unfold MathiasBad
  rintro ⟨y'', hy''c, hy''sub, hy''bo⟩
  have hyE'' : y'' ∈ E := hy''c.1
  -- A witness for the Maiden's move after round `i` lies inside her current set above `(r i).2`.
  have hyX : y'' ⊆ (r i).1 \ Set.Iio ((r i).2 + 1) := by
    intro e he
    have he1 := hy''sub he
    have hec : c < e := by
      have h2 : ¬ e < c + 1 := he1.2
      omega
    obtain ⟨j, hj⟩ := he1.1.1
    have hj' : (r j).2 = e := hj
    have hlt : (r i).2 < (r j).2 := by
      rw [hi', hj']
      exact hec
    have hij : i < j := hmono.lt_iff_lt.1 hlt
    have hejj : e ∈ (r j).1 := by
      rw [← hj']
      exact hain j
    have hsubi : (r j).1 ⊆ (r i).1 := hanti (Nat.le_of_lt hij)
    refine ⟨hsubi hejj, ?_⟩
    intro hlt'
    have h3 : e < (r i).2 + 1 := hlt'
    omega
  have hbo : basicOpen (insert (r i).2 s) y'' ⊆ MathiasPoset.bigUnion O := by
    rw [hi']
    exact hy''bo
  -- The chosen move satisfies the same condition, contradicting `¬ P i`.
  have hnext := (nextMove_spec E O s (r i).1 (r i).2 ⟨y'', hyE'', hyX, hbo⟩).2.2
  rw [← hsucc i] at hnext
  exact hnotP hnext

/-- Halbeisen 26.3. Let `E` be a Ramsey family and `O` an open set of Mathias conditions. If a Mathias
condition `p` is bad with respect to `O`, then some Mathias condition `q` extending `p` with the same stem
is ugly with respect to `O`. -/
theorem exists_ugly_extension_of_bad {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    {O : Set (MathiasPoset E)} (hO : IsUpperSet O) (p : MathiasPoset E)
    (hp : MathiasBad E O p.stem p.reservoir) :
    ∃ q : MathiasPoset E, p ≤ q ∧ q.stem = p.stem ∧
      MathiasUgly E O q.stem q.reservoir := by
  -- The openness of `O` is not used in the argument.
  have _ := hO
  obtain ⟨y, hyc, hyx, hugly⟩ := exists_ugly_subset_of_bad hE p.stem p.reservoir
    (MathiasPoset.mathiasCond_stem_reservoir p) hp
  refine ⟨MathiasPoset.mk p.stem y hyc, ?_, rfl, hugly⟩
  rw [MathiasPoset.le_iff]
  refine ⟨subset_rfl, hyx, ?_⟩
  intro n hn
  rw [Finset.mem_coe, Finset.mem_sdiff] at hn
  exact absurd hn.1 hn.2

end Halbeisen

end I26_3

section S_ugly_implies_bad

/-!
## Halbeisen 26.S.ugly_implies_bad: ugly conditions are bad

The item is a remark in the text after the definitions of good, bad, ugly and completely ugly
conditions: a Mathias condition that is ugly with respect to an open set `O` is also bad with respect
to `O`. The Lean statement takes the chapter's standing hypotheses explicitly: the Ramsey family `E`
(`IsRamseyFamily E`), the open set `O` (`IsUpperSet O`), and the fact that the pair is a Mathias
condition (`MathiasCond E s x`), since the book applies ugly and bad to conditions only. The
conclusion is `MathiasBad E O s x`, the negation of goodness of the pair. The argument uses only that
`E` is a free family.

Not formalized from this item: none.
-/

namespace Halbeisen

/-- Private support lemma: shrinking the reservoir and adding a point `a` of the reservoir to the stem
keeps the basic open set inside the one of the original condition. -/
private theorem basicOpen_insert_sdiff_subset (s : Finset ℕ) (y : Set ℕ) (a : ℕ) (ha : a ∈ y)
    (y' : Set ℕ) (hy' : y' ⊆ y) :
    basicOpen (insert a s) y' ⊆ basicOpen s y := by
  rintro z ⟨hz1, hz2, hz3⟩
  refine ⟨hz1, ?_, ?_⟩
  · intro n hn
    apply hz2
    rw [Finset.coe_insert]
    exact Set.mem_insert_of_mem _ hn
  · intro n hn
    have h := hz3 hn
    rw [Finset.coe_insert, Set.mem_union, Set.mem_insert_iff] at h
    rw [Set.mem_union]
    rcases h with (h | h) | h
    · exact Or.inr (by rw [h]; exact ha)
    · exact Or.inl h
    · exact Or.inr (hy' h)

/-- Halbeisen 26.S.ugly_implies_bad. For an open set `O` of Mathias conditions over a Ramsey family
`E`, if a Mathias condition `(s, x)` is ugly with respect to `O`, then it is bad with respect to `O`. -/
theorem mathiasUgly_implies_mathiasBad {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    {O : Set (MathiasPoset E)} (hO : IsUpperSet O) {s : Finset ℕ} {x : Set ℕ}
    (hcond : MathiasCond E s x) (hugly : MathiasUgly E O s x) :
    MathiasBad E O s x := by
  -- The argument needs neither the openness of `O` nor the condition `(s, x)` itself; the two
  -- hypotheses are kept in the statement and are only acknowledged here.
  have _ := hO
  have _ := hcond
  unfold MathiasBad
  rintro ⟨y, hy, hyx, hsub⟩
  -- `y` is a member of the free family `E`, hence infinite, hence it has an element `a`.
  obtain ⟨a, ha⟩ := (IsFreeFamily.infinite_of_mem hE.1 hy.1).nonempty
  have hbad : ¬ MathiasGood E O (insert a s) (x \ Set.Iio (a + 1)) := hugly a (hyx ha)
  refine hbad ⟨y \ Set.Iio (a + 1), mathiasCond_insert_sdiff_Iio hE.1 hy a ha, ?_, ?_⟩
  · intro n hn
    exact ⟨hyx hn.1, hn.2⟩
  · exact (basicOpen_insert_sdiff_subset s y a ha _ Set.sdiff_subset).trans hsub

end Halbeisen

end S_ugly_implies_bad

section I26_4

/-!
## Halbeisen 26.4: ugly Mathias conditions can be extended to completely ugly ones

The item asserts that an ugly Mathias condition `(s, x)` has an extension `(s, y)` with the same stem
that is completely ugly. Both notions are relative to a set `O` of conditions, which the book takes to
be open; here openness is the glossary's `IsUpperSet O`, and the family `E` is the Ramsey family of the
chapter, so `IsRamseyFamily E` is assumed. The statement is about a condition `p` of the Mathias poset
`M_E`, and its extension `q` is a condition with `p ≤ q` and the same stem. The stated conclusion
includes that `q` is a condition, which the glossary's `MathiasPoset` guarantees.

The proof follows the book. The Maiden's strategy is built move by move: at each stage the finitely
many conditions with stem `s ∪ t`, for `t` a subset of the numbers Death has already played, are each
either made ugly (by Lemma 26.3, applied to the bad ones) or have their basic set inside `Ō` (a good
condition is shrunk to its witness). Since the Maiden's moves are in `E` and decrease, and Death's
moves increase, Ramsey's hypothesis gives a run in which Death wins, so the set `y` of Death's moves
lies in `E`. A minimal-counterexample argument over the finite subsets of `y` then shows that every
extension `(s ∪ F, y ∖ (max F)⁺)` is bad, which is complete ugliness of `(s, y)`.
-/

namespace Halbeisen

open Set

section Helpers

variable {E : Set (Set ℕ)} {O : Set (MathiasPoset E)}

/-- Halbeisen 26.4 (support). Goodness is upward closed in the reservoir: a witness inside a smaller set is
a witness inside a larger one. new. -/
private lemma good_mono_I26_4 {u : Finset ℕ} {X X' : Set ℕ} (hXX : X' ⊆ X)
    (h : MathiasGood E O u X') : MathiasGood E O u X := by
  obtain ⟨w, hw, hwX, hsub⟩ := h
  exact ⟨w, hw, hwX.trans hXX, hsub⟩

/-- Halbeisen 26.4 (support). Badness is downward closed in the reservoir. new. -/
private lemma bad_anti {u : Finset ℕ} {X X' : Set ℕ} (hXX : X' ⊆ X)
    (h : MathiasBad E O u X) : MathiasBad E O u X' :=
  fun hg => h (good_mono_I26_4 hXX hg)

/-- Halbeisen 26.4 (support). The basic set `[u, X']^ω` is inside `[u, X]^ω` when `X' ⊆ X`. new. -/
private lemma basicOpen_mono_I26_4 {u : Finset ℕ} {X X' : Set ℕ} (hXX : X' ⊆ X) :
    basicOpen u X' ⊆ basicOpen u X := by
  rintro z ⟨h1, h2, h3⟩
  exact ⟨h1, h2, h3.trans (Set.union_subset_union_right _ hXX)⟩

/-- Halbeisen 26.4 (support). Ugliness passes to smaller reservoirs. new. -/
private lemma ugly_anti {u : Finset ℕ} {X X' : Set ℕ} (hXX : X' ⊆ X)
    (h : MathiasUgly E O u X) : MathiasUgly E O u X' := by
  intro a ha
  exact bad_anti (sdiff_subset_sdiff_left hXX) (h a (hXX ha))

/-- Halbeisen 26.4 (support). An ugly pair is bad, provided the pair is a condition over a free family. This
is the remark that ugly conditions are bad, proved directly: a good witness `w` contains some `a`, and the
pair `(u ∪ {a}, w ∖ a⁺)` is then a good witness for the reservoir `x ∖ a⁺`. new. -/
private lemma bad_of_ugly (hE : IsFreeFamily E) (u : Finset ℕ) (x : Set ℕ)
    (hu : MathiasUgly E O u x) : MathiasBad E O u x := by
  intro hg
  obtain ⟨w, hw, hwx', hsub⟩ := hg
  obtain ⟨a, ha⟩ := (hE.infinite_of_mem hw.1).nonempty
  refine hu a (hwx' ha) ⟨w \ Set.Iio (a + 1), ?_, sdiff_subset_sdiff_left hwx', ?_⟩
  · exact mathiasCond_insert_sdiff_Iio hE hw a ha
  · intro z hz
    apply hsub
    obtain ⟨h1, h2, h3⟩ := hz
    refine ⟨h1, ?_, ?_⟩
    · exact (Finset.coe_subset.2 (Finset.subset_insert a u)).trans h2
    · intro n hn
      rcases h3 hn with h | h
      · rw [Finset.mem_coe, Finset.mem_insert] at h
        rcases h with rfl | h
        · exact Or.inr ha
        · exact Or.inl (Finset.mem_coe.2 h)
      · exact Or.inr h.1

/-- Halbeisen 26.4 (support). The stems `s ∪ t` for `t` a subset of `T`. new. -/
private def stemFamily (s T : Finset ℕ) : Finset (Finset ℕ) :=
  T.powerset.image (fun t => s ∪ t)

/-- Halbeisen 26.4 (support). Every element of a stem of `stemFamily s T` is an element of `s ∪ T`. new. -/
private lemma stems_hyp {s T : Finset ℕ} {X : Set ℕ} (h : ∀ c ∈ s ∪ T, ∀ b ∈ X, c < b) :
    ∀ u ∈ stemFamily s T, ∀ c ∈ u, ∀ b ∈ X, c < b := by
  intro u hu c hc b hb
  obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 hu
  have hcs : c ∈ s ∪ T := by
    rcases Finset.mem_union.1 hc with h1 | h1
    · exact Finset.mem_union_left _ h1
    · exact Finset.mem_union_right _ (Finset.mem_powerset.1 ht h1)
  exact h c hcs b hb

/-- Halbeisen 26.4 (support). Shrinking every member of a finite family of stems to a common reservoir can be
done so that each stem is ugly or has its basic set inside `Ō`. Each stem is handled by Lemma 26.3 when it is
bad, and by passing to its witness when it is good; the properties survive later shrinking. new. -/
private lemma handle (hE : IsRamseyFamily E) (hO : IsUpperSet O) (U : Finset (Finset ℕ)) :
    ∀ X : Set ℕ, X ∈ E → (∀ u ∈ U, ∀ c ∈ u, ∀ b ∈ X, c < b) →
      ∃ X' : Set ℕ, X' ∈ E ∧ X' ⊆ X ∧
        ∀ u ∈ U, MathiasUgly E O u X' ∨ basicOpen u X' ⊆ MathiasPoset.bigUnion O := by
  induction U using Finset.induction_on with
  | empty =>
    intro X hX _
    exact ⟨X, hX, subset_rfl, by intro v hv; simp at hv⟩
  | insert u U hu ih =>
    intro X hX hyp
    obtain ⟨X1, hX1E, hX1X, hprop⟩ :=
      ih X hX (fun v hv => hyp v (Finset.mem_insert_of_mem hv))
    by_cases hg : MathiasGood E O u X1
    · obtain ⟨w, hw, hwX1, hsub⟩ := hg
      refine ⟨w, hw.1, hwX1.trans hX1X, ?_⟩
      intro v hv
      rcases Finset.mem_insert.1 hv with rfl | hv'
      · exact Or.inr hsub
      · rcases hprop v hv' with h | h
        · exact Or.inl (ugly_anti hwX1 h)
        · exact Or.inr ((basicOpen_mono_I26_4 hwX1).trans h)
    · have hcond : MathiasCond E u X1 :=
        ⟨hX1E, fun c hc b hb => hyp u (Finset.mem_insert_self _ _) c hc b (hX1X hb)⟩
      obtain ⟨q, hpq, hqs, hqU⟩ :=
        exists_ugly_extension_of_bad hE hO (MathiasPoset.mk u X1 hcond) hg
      have hqX : q.reservoir ⊆ X1 := ((MathiasPoset.le_iff _ _).1 hpq).2.1
      have hqE : q.reservoir ∈ E := q.2.1
      have hst : q.stem = u := hqs
      have hqU' : MathiasUgly E O u q.reservoir := by
        rw [hst] at hqU
        exact hqU
      refine ⟨q.reservoir, hqE, hqX.trans hX1X, ?_⟩
      intro v hv
      rcases Finset.mem_insert.1 hv with rfl | hv'
      · exact Or.inl hqU'
      · rcases hprop v hv' with h | h
        · exact Or.inl (ugly_anti hqX h)
        · exact Or.inr ((basicOpen_mono_I26_4 hqX).trans h)

open scoped Classical in
/-- Halbeisen 26.4 (support). The Maiden's next reservoir: given the set `X` (already cut above Death's last
number) and the finite set `T` of Death's numbers so far, a shrinking `X'` of `X` in `E` with every
`s ∪ t`, `t ⊆ T`, ugly or with basic set inside `Ō`, when the stems lie below `X`; otherwise `X` itself. new. -/
private noncomputable def stageMove (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s T : Finset ℕ)
    (X : Set ℕ) : Set ℕ :=
  if hyp : X ∈ E ∧ ∀ c ∈ s ∪ T, ∀ b ∈ X, c < b then
    Classical.choose (handle hE hO (stemFamily s T) X hyp.1 (stems_hyp hyp.2))
  else X

/-- Halbeisen 26.4 (support). The specification of `stageMove` when its hypothesis holds. new. -/
private lemma stageMove_spec (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s T : Finset ℕ) (X : Set ℕ)
    (hyp : X ∈ E ∧ ∀ c ∈ s ∪ T, ∀ b ∈ X, c < b) :
    stageMove hE hO s T X ∈ E ∧ stageMove hE hO s T X ⊆ X ∧
      ∀ t ⊆ T, MathiasUgly E O (s ∪ t) (stageMove hE hO s T X) ∨
        basicOpen (s ∪ t) (stageMove hE hO s T X) ⊆ MathiasPoset.bigUnion O := by
  have hc := Classical.choose_spec (handle hE hO (stemFamily s T) X hyp.1 (stems_hyp hyp.2))
  unfold stageMove
  split_ifs
  obtain ⟨h1, h2, h3⟩ := hc
  refine ⟨h1, h2, fun t ht => h3 (s ∪ t) ?_⟩
  exact (Finset.mem_image_of_mem (fun t => s ∪ t) (Finset.mem_powerset.2 ht) : s ∪ t ∈ stemFamily s T)

/-- Halbeisen 26.4 (support). The stage move is in `E` when its input is. new. -/
private lemma stageMove_mem (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s T : Finset ℕ) {X : Set ℕ}
    (hX : X ∈ E) : stageMove hE hO s T X ∈ E := by
  by_cases hyp : X ∈ E ∧ ∀ c ∈ s ∪ T, ∀ b ∈ X, c < b
  · exact (stageMove_spec hE hO s T X hyp).1
  · unfold stageMove
    split_ifs
    exact hX

/-- Halbeisen 26.4 (support). The stage move is contained in its input. new. -/
private lemma stageMove_sub (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s T : Finset ℕ) (X : Set ℕ) :
    stageMove hE hO s T X ⊆ X := by
  by_cases hyp : X ∈ E ∧ ∀ c ∈ s ∪ T, ∀ b ∈ X, c < b
  · exact (stageMove_spec hE hO s T X hyp).2.1
  · unfold stageMove
    split_ifs
    exact subset_rfl

/-- Halbeisen 26.4 (support). The Maiden's strategy: after a position whose last round is `(X, a)`, she plays
the stage move on `X ∖ a⁺` with Death's numbers so far; before any round she plays `x0`. new. -/
private noncomputable def maidenMove_I26_4 (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s : Finset ℕ)
    (x0 : Set ℕ) : MaidenStrategy (Set ℕ) ℕ := fun h =>
  match h.getLast? with
  | none => x0
  | some p => stageMove hE hO s (h.map Prod.snd).toFinset (p.1 \ Set.Iio (p.2 + 1))

/-- Halbeisen 26.4 (support). The strategy plays after a round by the stage move. new. -/
private lemma maidenMove_snoc (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s : Finset ℕ) (x0 : Set ℕ)
    (h : List (Set ℕ × ℕ)) (p : Set ℕ × ℕ) :
    maidenMove_I26_4 hE hO s x0 (h ++ [p]) =
      stageMove hE hO s ((h ++ [p]).map Prod.snd).toFinset (p.1 \ Set.Iio (p.2 + 1)) := by
  simp [maidenMove_I26_4]

/-- Halbeisen 26.4 (support). The strategy is into `E`. new. -/
private lemma maidenMove_into (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s : Finset ℕ) (x0 : Set ℕ)
    (hx0 : x0 ∈ E) : IsStrategyInto E (maidenMove_I26_4 hE hO s x0) := by
  intro h hh
  cases hl : h.getLast? with
  | none =>
    simp only [maidenMove_I26_4, hl]
    exact hx0
  | some p =>
    have hX : p.1 ∈ E := hh p (List.mem_of_getLast? hl)
    simp only [maidenMove_I26_4, hl]
    exact stageMove_mem hE hO _ _ (isFreeFamily_sdiff_Iio hE.1 hX _)

/-- Halbeisen 26.4 (support). Extending a run history by one round. new. -/
private lemma runHistory_succ_I26_4 {r : Run (Set ℕ) ℕ} (n : ℕ) :
    runHistory r (n + 1) = runHistory r n ++ [r n] := by
  unfold runHistory
  rw [List.range_succ, List.map_append]
  simp

/-- Halbeisen 26.4 (support). The numbers Death has played in the first `n + 1` rounds. new. -/
private lemma mem_snd_toFinset {r : Run (Set ℕ) ℕ} (n : ℕ) (c : ℕ) :
    c ∈ ((runHistory r (n + 1)).map Prod.snd).toFinset ↔ ∃ j < n + 1, (r j).2 = c := by
  unfold runHistory
  constructor
  · intro h
    obtain ⟨p, hp, hpc⟩ := List.mem_map.1 (List.mem_toFinset.1 h)
    obtain ⟨j, hj, hrj⟩ := List.mem_map.1 hp
    refine ⟨j, List.mem_range.1 hj, ?_⟩
    rw [← hrj] at hpc
    exact hpc
  · rintro ⟨j, hj, hc⟩
    exact List.mem_toFinset.2 (List.mem_map.2 ⟨r j, List.mem_map.2 ⟨j, List.mem_range.2 hj, rfl⟩, hc⟩)

/-- Halbeisen 26.4 (support). Along a run following the Maiden's strategy, each reservoir is in `E`, inside
`x0`, decreasing, contains Death's move of its round, and is stage-ugly for the numbers Death has played
before it. new. -/
private lemma run_invariants (hE : IsRamseyFamily E) (hO : IsUpperSet O) (s : Finset ℕ) (x0 : Set ℕ)
    (hx0 : x0 ∈ E) (hcond : ∀ c ∈ s, ∀ b ∈ x0, c < b) (hugly : MathiasUgly E O s x0)
    (r : Run (Set ℕ) ℕ) (hf : FollowsStrategy (maidenMove_I26_4 hE hO s x0) r) (hdl : maidenDeathLegal r) :
    (∀ n, (r n).1 ∈ E ∧ (r n).1 ⊆ x0) ∧ (∀ n, (r n).2 ∈ (r n).1) ∧
      StrictMono (fun n => (r n).2) ∧ Antitone (fun n => (r n).1) ∧
      (∀ n (t : Finset ℕ), (∀ c ∈ t, ∃ j < n, (r j).2 = c) →
        MathiasUgly E O (s ∪ t) (r n).1 ∨ basicOpen (s ∪ t) (r n).1 ⊆ MathiasPoset.bigUnion O) := by
  have hmem : ∀ n, (r n).2 ∈ (r n).1 := fun n => (hdl n).1
  have hmono : StrictMono (fun n => (r n).2) := strictMono_nat_of_lt_succ (fun n => (hdl n).2)
  have hnil : (r 0).1 = x0 := by
    rw [hf 0]
    have h0 : runHistory r 0 = [] := by simp [runHistory]
    rw [h0]
    rfl
  have hstep : ∀ n, (r (n + 1)).1 = stageMove hE hO s ((runHistory r (n + 1)).map Prod.snd).toFinset
      ((r n).1 \ Set.Iio ((r n).2 + 1)) := by
    intro n
    rw [hf (n + 1), runHistory_succ_I26_4 n]
    exact maidenMove_snoc hE hO s x0 (runHistory r n) (r n)
  have hP : ∀ n, (r n).1 ∈ E ∧ (r n).1 ⊆ x0 := by
    intro n
    induction n with
    | zero => rw [hnil]; exact ⟨hx0, subset_rfl⟩
    | succ n ih =>
      rw [hstep n]
      exact ⟨stageMove_mem hE hO _ _ (isFreeFamily_sdiff_Iio hE.1 ih.1 _),
        (stageMove_sub hE hO _ _ _).trans (sdiff_subset.trans ih.2)⟩
  have hsub : ∀ n, (r (n + 1)).1 ⊆ (r n).1 := by
    intro n
    rw [hstep n]
    exact (stageMove_sub hE hO _ _ _).trans sdiff_subset
  have hstage : ∀ n (t : Finset ℕ), (∀ c ∈ t, ∃ j < n, (r j).2 = c) →
      MathiasUgly E O (s ∪ t) (r n).1 ∨ basicOpen (s ∪ t) (r n).1 ⊆ MathiasPoset.bigUnion O := by
    intro n
    cases n with
    | zero =>
      intro t ht
      have ht0 : t = ∅ := by
        apply Finset.eq_empty_of_forall_notMem
        intro c hc
        obtain ⟨j, hj, _⟩ := ht c hc
        omega
      subst ht0
      rw [hnil, Finset.union_empty]
      exact Or.inl hugly
    | succ n =>
      intro t ht
      have hyp : (r n).1 \ Set.Iio ((r n).2 + 1) ∈ E ∧
          ∀ c ∈ s ∪ ((runHistory r (n + 1)).map Prod.snd).toFinset,
            ∀ b ∈ (r n).1 \ Set.Iio ((r n).2 + 1), c < b := by
        refine ⟨isFreeFamily_sdiff_Iio hE.1 (hP n).1 _, ?_⟩
        intro c hc b hb
        rcases Finset.mem_union.1 hc with hcs | hcT
        · exact hcond c hcs b ((hP n).2 hb.1)
        · obtain ⟨j, hj, hcj⟩ := (mem_snd_toFinset n c).1 hcT
          have h1 : (r j).2 ≤ (r n).2 := hmono.monotone (by omega : j ≤ n)
          have h2 : ¬ b < (r n).2 + 1 := hb.2
          rw [← hcj]
          omega
      have hspec := stageMove_spec hE hO s _ _ hyp
      rw [← hstep n] at hspec
      exact hspec.2.2 t (fun c hc => (mem_snd_toFinset n c).2 (ht c hc))
  exact ⟨hP, hmem, hmono, antitone_nat_of_succ_le hsub, hstage⟩

/-- Halbeisen 26.4 (support). Iterating: a completely ugly condition is obtained from a run in which Death's
numbers form a set `y ∈ E`. The argument is by induction on the size of a finite set `F ⊆ y`: the reservoir
`y ∖ c` is bad over `s ∪ F` for the largest element `c` of `F`, since otherwise either the stage property
makes `(s ∪ F ∖ {c}, y ∖ c)` good in a smaller case, or the ugliness at stage `m` (with `c = a m`) makes
`(s ∪ F, y ∖ c⁺)` bad. new. -/
private lemma completely_ugly_of_run (hE : IsRamseyFamily E) (s : Finset ℕ) (x0 : Set ℕ)
    (hbad : MathiasBad E O s x0) (hcond : ∀ c ∈ s, ∀ b ∈ x0, c < b)
    (y : Set ℕ) (hy : y ∈ E) (hyx : y ⊆ x0) (a : ℕ → ℕ) (ha : StrictMono a)
    (hrange : Set.range a = y) (X : ℕ → Set ℕ) (hX : Antitone X) (haX : ∀ m, a m ∈ X m)
    (hstage : ∀ m (t : Finset ℕ), (∀ c ∈ t, ∃ j < m, a j = c) →
      MathiasUgly E O (s ∪ t) (X m) ∨ basicOpen (s ∪ t) (X m) ⊆ MathiasPoset.bigUnion O) :
    MathiasCompletelyUgly E O s y := by
  have main : ∀ n (F : Finset ℕ) (c : ℕ), F.card ≤ n → (F : Set ℕ) ⊆ y → c ∈ F →
      (∀ b ∈ F, b ≤ c) → MathiasBad E O (s ∪ F) (y \ Set.Iio (c + 1)) := by
    intro n
    induction n with
    | zero =>
      intro F c hF _ hc _
      have := Finset.card_pos.2 ⟨c, hc⟩
      omega
    | succ n ih =>
      intro F c hF hFy hc hmax hG
      have hcy0 : c ∈ y := hFy hc
      have hcy : c ∈ Set.range a := by rw [hrange]; exact hcy0
      obtain ⟨m, hm⟩ := hcy
      have hFe : (F.erase c).card ≤ n := by
        rw [Finset.card_erase_of_mem hc]
        omega
      have hF'y : ((F.erase c : Finset ℕ) : Set ℕ) ⊆ y := fun d hd => hFy (Finset.mem_of_mem_erase hd)
      have hstg : ∀ d ∈ F.erase c, ∃ j < m, a j = d := by
        intro d hd
        have hdF := Finset.mem_of_mem_erase hd
        have hdlt : d < c := lt_of_le_of_ne (hmax d hdF) (Finset.ne_of_mem_erase hd)
        have hdy : d ∈ y := hFy hdF
        have hdr : d ∈ Set.range a := by rw [hrange]; exact hdy
        obtain ⟨j, hj⟩ := hdr
        refine ⟨j, ?_, hj⟩
        rw [← hm, ← hj] at hdlt
        exact ha.lt_iff_lt.1 hdlt
      have hZX : (y \ Set.Iio c) ⊆ X m := by
        intro b hb
        obtain ⟨hby, hbc⟩ := hb
        have hbr : b ∈ Set.range a := by rw [hrange]; exact hby
        obtain ⟨j, rfl⟩ := hbr
        have hbc' : ¬ a j < c := fun h => hbc (Set.mem_Iio.2 h)
        have h1 : a m ≤ a j := by
          rw [hm]
          exact not_lt.1 hbc'
        exact hX (ha.le_iff_le.1 h1) (haX j)
      have hZE : (y \ Set.Iio c) ∈ E := isFreeFamily_sdiff_Iio hE.1 hy c
      have hcond' : ∀ d ∈ s ∪ F.erase c, ∀ b ∈ y \ Set.Iio c, d < b := by
        intro d hd b hb
        have hbc : c ≤ b := by
          have : ¬ b < c := fun h => hb.2 (Set.mem_Iio.2 h)
          omega
        rcases Finset.mem_union.1 hd with hds | hdF
        · exact hcond d hds b (hyx hb.1)
        · obtain ⟨j, hjm, hj⟩ := hstg d hdF
          have h1 := ha hjm
          rw [← hj]
          omega
      rcases hstage m (F.erase c) hstg with hU | hB
      · have hcU : MathiasUgly E O (s ∪ F.erase c) (y \ Set.Iio c) := ugly_anti hZX hU
        have hcZ : c ∈ y \ Set.Iio c := ⟨hcy0, fun h => lt_irrefl c h⟩
        have hbad' := hcU c hcZ
        have hFeq : insert c (s ∪ F.erase c) = s ∪ F := by
          ext d
          by_cases hd : d = c
          · subst hd
            simp [hc]
          · simp [hd]
        have hZ2 : (y \ Set.Iio c) \ Set.Iio (c + 1) = y \ Set.Iio (c + 1) := by
          ext b
          simp only [Set.mem_sdiff, Set.mem_Iio]
          constructor
          · rintro ⟨⟨h1, _⟩, h3⟩
            exact ⟨h1, h3⟩
          · rintro ⟨h1, h3⟩
            exact ⟨⟨h1, by omega⟩, h3⟩
        rw [hFeq, hZ2] at hbad'
        exact hbad' hG
      · have hGood : MathiasGood E O (s ∪ F.erase c) (y \ Set.Iio c) :=
          ⟨y \ Set.Iio c, ⟨hZE, hcond'⟩, subset_rfl, (basicOpen_mono_I26_4 hZX).trans hB⟩
        by_cases hne : (F.erase c).Nonempty
        · obtain ⟨c', hc'mem, hc'max⟩ : ∃ c', c' ∈ F.erase c ∧ ∀ b ∈ F.erase c, b ≤ c' :=
            ⟨(F.erase c).max' hne, Finset.max'_mem _ _, fun b hb => Finset.le_max' _ _ hb⟩
          have hlt : c' < c := lt_of_le_of_ne (hmax c' (Finset.mem_of_mem_erase hc'mem))
            (Finset.ne_of_mem_erase hc'mem)
          have hsub' : y \ Set.Iio c ⊆ y \ Set.Iio (c' + 1) := by
            intro b hb
            refine ⟨hb.1, ?_⟩
            intro h
            have h' : b < c' + 1 := Set.mem_Iio.1 h
            exact hb.2 (Set.mem_Iio.2 (by omega))
          exact ih (F.erase c) c' hFe hF'y hc'mem hc'max (good_mono_I26_4 hsub' hGood)
        · have hempty : F.erase c = ∅ := Finset.not_nonempty_iff_eq_empty.1 hne
          rw [hempty, Finset.union_empty] at hGood
          have hsubZ : y \ Set.Iio c ⊆ x0 := fun b hb => hyx hb.1
          exact hbad (good_mono_I26_4 hsubZ hGood)
  unfold MathiasCompletelyUgly
  intro F c hFy hcF hmax
  exact main _ F c le_rfl hFy hcF hmax

end Helpers

/-- Halbeisen 26.4. Let `E` be a Ramsey family and `O` an open set of Mathias conditions. If a
Mathias condition `p` is ugly with respect to `O`, then some Mathias condition `q` extending `p` with
the same stem is completely ugly with respect to `O`. -/
theorem exists_completely_ugly_extension_of_ugly {E : Set (Set ℕ)} (hE : IsRamseyFamily E)
    {O : Set (MathiasPoset E)} (hO : IsUpperSet O) (p : MathiasPoset E)
    (hp : MathiasUgly E O p.stem p.reservoir) :
    ∃ q : MathiasPoset E, p ≤ q ∧ q.stem = p.stem ∧
      MathiasCompletelyUgly E O q.stem q.reservoir := by
  have hcs := p.mathiasCond_stem_reservoir
  have hbad : MathiasBad E O p.stem p.reservoir := bad_of_ugly hE.1 _ _ hp
  have hσ : IsStrategyInto E (maidenMove_I26_4 hE hO p.stem p.reservoir) :=
    maidenMove_into hE hO p.stem p.reservoir hcs.1
  have hnw : ¬ IsWinningStrategy maidenDeathLegal (maidenLegal E) (maidenDeathWins E)
      (maidenMove_I26_4 hE hO p.stem p.reservoir) := fun hw => hE.2 ⟨_, hσ, hw⟩
  obtain ⟨r, hf, hdl, hn⟩ : ∃ r, FollowsStrategy (maidenMove_I26_4 hE hO p.stem p.reservoir) r ∧
      maidenDeathLegal r ∧ ¬ (maidenLegal E r ∧ ¬ maidenDeathWins E r) := by
    by_contra hcon
    apply hnw
    intro r hf hdl
    by_contra hn
    exact hcon ⟨r, hf, hdl, hn⟩
  obtain ⟨hP, hmem, hmono, hanti, hstage⟩ :=
    run_invariants hE hO p.stem p.reservoir hcs.1 hcs.2 hp r hf hdl
  have hLegal : maidenLegal E r := by
    intro i
    exact ⟨(hP i).1, hmem i, hanti (Nat.le_succ i), (hdl i).2⟩
  have hdW : maidenDeathWins E r := by
    by_contra hdw
    exact hn ⟨hLegal, hdw⟩
  have hyx : Set.range (fun i => (r i).2) ⊆ p.reservoir := by
    rintro b ⟨i, rfl⟩
    exact (hP i).2 (hmem i)
  have hcondy : ∀ c ∈ p.stem, ∀ b ∈ Set.range (fun i => (r i).2), c < b := by
    rintro c hc b ⟨i, rfl⟩
    exact hcs.2 c hc _ (hyx ⟨i, rfl⟩)
  refine ⟨MathiasPoset.mk p.stem (Set.range fun i => (r i).2) ⟨hdW, hcondy⟩, ?_, rfl, ?_⟩
  · refine (MathiasPoset.le_iff _ _).2 ⟨subset_rfl, hyx, ?_⟩
    intro b hb
    obtain ⟨h1, h2⟩ := Finset.mem_sdiff.1 (Finset.mem_coe.1 hb)
    exact absurd h1 h2
  · exact completely_ugly_of_run hE p.stem p.reservoir hbad hcs.2 _ hdW hyx (fun i => (r i).2) hmono
      rfl (fun i => (r i).1) hanti hmem hstage

end Halbeisen

end I26_4

section S_cov_m_sufficient_for_ramsey

/-!
## Halbeisen 26.S.cov_m_sufficient_for_ramsey: the meagre covering number as a sufficient condition

This item recalls how several earlier facts combine. The pseudo-intersection number equal to the continuum,
the continuum hypothesis and MA(countable) each give a Ramsey ultrafilter; the pseudo-intersection number is
at most the covering number of the meagre ideal; and MA(countable) is equivalent to the equality of that
covering number with the continuum, which is Related Result 108. The conclusion is that this equality is a
sufficient condition for a Ramsey ultrafilter. Each recalled fact is a separate statement here. The
Ramsey-ultrafilter facts are obtained from the earlier chapters' proofs (Chapter 11 and Chapter 14), and the
Related Result is a hypothesis. The bound of the pseudo-intersection number by the covering number is Theorem 22.4,
imported from its own file rather than proved again here. Related Result 108 is an explicit hypothesis
of the statements that depend on it, since the book states it without proof. The book's question whether the
equality is also necessary is posed and not answered in this item, so it is not formalized.

Mathias forcing, with its model of ZFC in which `cov(M) < 𝔠` and a Ramsey ultrafilter exists, belongs to the
next item and is not formalized here.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey (recalled from Proposition 11.8). If the pseudo-intersection
number is the continuum, then there is a Ramsey ultrafilter on `ω`. -/
theorem ramsey_exists_of_pseudoIntersectionNumber_eq_continuum
    (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U :=
  exists_ramsey_ultrafilter_of_pseudoIntersectionNumber_eq_continuum hp

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey. Under the continuum hypothesis there is a Ramsey ultrafilter
on `ω`. -/
theorem ramsey_exists_of_ch (hCH : CH) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U :=
  exists_ramsey_ultrafilter_of_CH hCH

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey (recalled from Proposition 14.9). MA(countable) gives a family of
`2 ^ 𝔠` Ramsey ultrafilters on `ω` such that no two distinct members of the family are isomorphic. -/
theorem ramsey_family_of_ma_countable
    (hMA : MAProp (fun (P : Type) [Preorder P] => Countable P)) :
    ∃ U : Set (Ultrafilter ℕ), (∀ u ∈ U, IsRamseyUltrafilter u) ∧
      Cardinal.mk U = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} ∧
      ∀ u ∈ U, ∀ v ∈ U, u ≠ v → ¬ IsomorphicUltrafilters u v :=
  exists_continuum_pow_pairwise_nonisomorphic_ramsey_ultrafilters hMA

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey (recalled from Related Result 108, taken as a hypothesis). The
statement MA(countable) holds exactly when the covering number of the meagre ideal equals the continuum. -/
theorem ma_countable_iff_covMeagre_eq_continuum_of_related_result
    (hRR : RelatedResult.ma_countable_iff_covMeagre_eq_continuum) :
    MAProp (fun (P : Type) [Preorder P] => Countable P) ↔ covMeagre = Cardinal.continuum.{0} :=
  hRR

/-- Halbeisen 26.S.cov_m_sufficient_for_ramsey. If the covering number of the meagre ideal equals the continuum,
then there is a Ramsey ultrafilter on `ω`. This uses Related Result 108, taken as a hypothesis. -/
theorem ramsey_exists_of_covMeagre_eq_continuum
    (hRR : RelatedResult.ma_countable_iff_covMeagre_eq_continuum)
    (hcov : covMeagre = Cardinal.continuum.{0}) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  have hMA : MAProp (fun (P : Type) [Preorder P] => Countable P) :=
    (show MAProp (fun (P : Type) [Preorder P] => Countable P) ↔ covMeagre = Cardinal.continuum.{0} from hRR).2
      hcov
  obtain ⟨U, hU, hcard, -⟩ := exists_continuum_pow_pairwise_nonisomorphic_ramsey_ultrafilters hMA
  have hne : U.Nonempty := by
    rw [← Set.nonempty_coe_sort, ← Cardinal.mk_ne_zero_iff, hcard]
    exact Cardinal.power_ne_zero _ two_ne_zero
  obtain ⟨u, hu⟩ := hne
  exact ⟨u, hU u hu⟩

end Halbeisen

end S_cov_m_sufficient_for_ramsey

section RR184

/-!
## Halbeisen, Related Result 184: the Ramsey property of projective sets

The projective classes of subsets of `[ω]^ω` are rendered on a type synonym `CantorInfSpace` for the infinite
subsets of `ℕ`, carrying the topology induced from Cantor space (the usual topology on `[ω]^ω`). A `k`-dimensional
set is a set of `k`-tuples, and each class is built by projecting away the first factor. The Lean index `n` of a
class stands for the book's level `n + 1`, so `projSigma 0` is the book's `Σ¹₁`. The Ramsey property of a
one-dimensional set is the glossary's `HasRamseyProperty` applied to its infinite members. The claims are the
facts the related result lists; its independence and consistency statements, its statement about the model `L`
and its open question are not stated.

Two conventions are flagged. The book does not say which topology `[ω]^ω` carries; the usual one is used here
(the Ellentuck topology would give a different hierarchy). The inclusion diagram is read as the four inclusions
`Δₙ ⊆ Σₙ`, `Δₙ ⊆ Πₙ`, `Σₙ ⊆ Δₙ₊₁` and `Πₙ ⊆ Δₙ₊₁`.
-/

namespace Halbeisen

open Set

/-! ### Local definitions: the projective hierarchy -/

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The infinite subsets of `ℕ`, as a type synonym so that the
topology below can be an instance on this type rather than on `Set ℕ`. -/
def CantorInfSpace : Type := {x : Set ℕ // x.Infinite}

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The infinite set `x` as a point of `CantorInfSpace`. -/
def toCantorInf (x : Set ℕ) (hx : x.Infinite) : CantorInfSpace :=
  (⟨x, hx⟩ : {x : Set ℕ // x.Infinite})

-- LOCAL DEF
open scoped Classical in
/-- Halbeisen, Related Result 184 (local). The usual topology on `[ω]^ω`: the topology inherited from
Cantor space, where an infinite set is identified with its indicator function. -/
noncomputable instance cantorInfTopology : TopologicalSpace CantorInfSpace :=
  TopologicalSpace.induced (fun x : CantorInfSpace => fun n : ℕ => decide (n ∈ x.1)) inferInstance

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The projection away from the first factor of a set `C` of
`(k + 1)`-tuples of infinite sets: the `k`-tuples `a` for which some infinite `x` makes `(x, a)` lie in `C`. -/
def projAlong {k : ℕ} (C : Set (Fin (k + 1) → CantorInfSpace)) : Set (Fin k → CantorInfSpace) :=
  {a | ∃ x : CantorInfSpace, (Fin.cons x a : Fin (k + 1) → CantorInfSpace) ∈ C}

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The classes `Σ¹ₙ₊₁` of `k`-dimensional sets (Lean index `n`, book
level `n + 1`). The base case is the projection of a closed `(k + 1)`-dimensional set. The step is the projection
of a `(k + 1)`-dimensional `Π¹ₙ₊₁`-set, where a set is `Π¹` when its complement is `Σ¹` at the same level. -/
def projSigma : (n : ℕ) → (k : ℕ) → Set (Fin k → CantorInfSpace) → Prop
  | 0, k, A => ∃ C : Set (Fin (k + 1) → CantorInfSpace), IsClosed C ∧ A = projAlong C
  | n + 1, k, A => ∃ C : Set (Fin (k + 1) → CantorInfSpace), projSigma n (k + 1) Cᶜ ∧ A = projAlong C

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The classes `Π¹ₙ₊₁`: the complements of the `Σ¹ₙ₊₁` sets
(Lean index `n`, book level `n + 1`). -/
def projPi (n k : ℕ) (A : Set (Fin k → CantorInfSpace)) : Prop :=
  projSigma n k Aᶜ

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The classes `Δ¹ₙ₊₁`: the sets that are both `Σ¹ₙ₊₁` and
`Π¹ₙ₊₁` (Lean index `n`, book level `n + 1`). -/
def projDelta (n k : ℕ) (A : Set (Fin k → CantorInfSpace)) : Prop :=
  projSigma n k A ∧ projPi n k A

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). The family of infinite `x ⊆ ω` whose one-tuple `(x)` lies in `A`,
for a one-dimensional set `A`. -/
def oneDimFamily (A : Set (Fin 1 → CantorInfSpace)) : Set (Set ℕ) :=
  {x | ∃ hx : x.Infinite, (fun _ : Fin 1 => toCantorInf x hx) ∈ A}

-- LOCAL DEF
/-- Halbeisen, Related Result 184 (local). A one-dimensional set `A ⊆ [ω]^ω` has the Ramsey property when its
family of infinite members does (the glossary's `HasRamseyProperty`, Chapter 4 and Chapter 10). -/
def RamseyOneDim (A : Set (Fin 1 → CantorInfSpace)) : Prop :=
  HasRamseyProperty (oneDimFamily A)

/-! ### The facts of Related Result 184 -/

/-- Halbeisen, Related Result 184. For every level, the sets of the book's `Σ¹ₙ(ℛ)` class and of its `Π¹ₙ(ℛ)`
class have the Ramsey property together: a set has the Ramsey property exactly when its complement does, so
the two statements are equivalent. -/
def RelatedResult.sigma_ramsey_iff_pi_ramsey : Prop :=
  ∀ n : ℕ, (∀ A : Set (Fin 1 → CantorInfSpace), projSigma n 1 A → RamseyOneDim A) ↔
    ∀ A : Set (Fin 1 → CantorInfSpace), projPi n 1 A → RamseyOneDim A

/-- Halbeisen, Related Result 184 (cited by the book to Judah and Shelah). The statement `Δ¹₂(ℛ)`, that every
`Δ¹₂` set has the Ramsey property, is equivalent to the statement `Σ¹₂(ℛ)`. -/
def RelatedResult.delta_two_ramsey_iff_sigma_two_ramsey : Prop :=
  (∀ A : Set (Fin 1 → CantorInfSpace), projDelta 1 1 A → RamseyOneDim A) ↔
    ∀ A : Set (Fin 1 → CantorInfSpace), projSigma 1 1 A → RamseyOneDim A

/-- Halbeisen, Related Result 184 (cited by the book to Silver and Ellentuck). Every `Σ¹₁` set has the Ramsey
property. The book's sentence that this is a theorem of ZFC is the provability claim, which is not stated here;
this is its object-level content. -/
def RelatedResult.sigma_one_ramsey : Prop :=
  ∀ A : Set (Fin 1 → CantorInfSpace), projSigma 0 1 A → RamseyOneDim A

/-- Halbeisen, Related Result 184. The inclusion diagram of the projective classes of subsets of `[ω]^ω`
(one-dimensional sets), read as four inclusions for every level `n`: each `Δ¹ₙ₊₁` set is `Σ¹ₙ₊₁` and `Π¹ₙ₊₁`, and
each `Σ¹ₙ₊₁` or `Π¹ₙ₊₁` set lies in `Δ¹ₙ₊₂`. -/
def RelatedResult.projective_inclusion_diagram : Prop :=
  (∀ n : ℕ, ∀ A : Set (Fin 1 → CantorInfSpace), projDelta n 1 A → projSigma n 1 A) ∧
  (∀ n : ℕ, ∀ A : Set (Fin 1 → CantorInfSpace), projDelta n 1 A → projPi n 1 A) ∧
  (∀ n : ℕ, ∀ A : Set (Fin 1 → CantorInfSpace), projSigma n 1 A → projDelta (n + 1) 1 A) ∧
  (∀ n : ℕ, ∀ A : Set (Fin 1 → CantorInfSpace), projPi n 1 A → projDelta (n + 1) 1 A)

end Halbeisen

end RR184

section RR193

/-!
## Halbeisen, Related Result 193: Matet forcing

This file renders Matet's forcing notion, which the item introduces without proof. Its conditions are pairs
`(s, A)` with `s` a finite set of naturals and `A` an infinite family of finite sets, where every element of `s`
lies below every element of every member of `A`. The order is given by a finite-set condition on the stem and an
existential and universal clause on the families. The book's `max(s) < min(a)` is read as "every element of `s`
is below every element of `a`", which is vacuous when `s` or `a` is empty; the alternative reading, which requires
the members of `A` to be nonempty, is not chosen. The definitions are local because only this item uses them.
The order is a relation on pairs; the book's claim that the result is a forcing notion is recorded as a
related-result statement, with the Chapter 15 meaning of a forcing notion (a preorder with a weakest condition,
in which every condition has two incompatible extensions) written out through the order on pairs. The item's literature pointers to
Brendle and Eisworth are not stated.
-/

namespace Halbeisen

-- LOCAL DEF
/-- The conditions of Matet forcing: pairs `(s, A)` with `A` an infinite family of finite sets, such that every
element of `s` is below every element of every member of `A`. -/
def MatetCondition : Set (Finset ℕ × Set (Finset ℕ)) :=
  {p | p.2.Infinite ∧ ∀ a ∈ p.2, ∀ n ∈ p.1, ∀ m ∈ a, n < m}

-- LOCAL DEF
/-- Matet forcing, as the type of its conditions. -/
def MatetForcing : Type := {p : Finset ℕ × Set (Finset ℕ) // p ∈ MatetCondition}

-- LOCAL DEF
/-- The order on pairs in Matet forcing. Here `MatetLE p q` says that `q` is stronger than `p`: the stem of `p`
is contained in that of `q`, the difference of the stems is a union of members of `p`'s family, and every member
of `q`'s family is a union of members of `p`'s family. -/
def MatetLE (p q : Finset ℕ × Set (Finset ℕ)) : Prop :=
  p.1 ⊆ q.1 ∧
    (∃ A' ⊆ p.2, ((q.1 \ p.1 : Finset ℕ) : Set ℕ) = ⋃ a ∈ A', (a : Set ℕ)) ∧
    ∀ b ∈ q.2, ∃ A' ⊆ p.2, (b : Set ℕ) = ⋃ a ∈ A', (a : Set ℕ)

/-- Halbeisen, Related Result 193. Matet forcing is a forcing notion in the sense of Chapter 15: its order is
reflexive and transitive, there is a condition below every condition, and every condition has two
extensions with no common extension. The order is written out through `MatetLE`, since no preorder instance
is built on `MatetForcing`. The book asserts this by calling the notion a forcing notion, without proof. -/
def RelatedResult.matet_forcing_is_forcing_notion : Prop :=
  (∀ p : MatetForcing, MatetLE p.1 p.1) ∧
    (∀ p q r : MatetForcing, MatetLE p.1 q.1 → MatetLE q.1 r.1 → MatetLE p.1 r.1) ∧
    (∃ p₀ : MatetForcing, ∀ q : MatetForcing, MatetLE p₀.1 q.1) ∧
    ∀ p : MatetForcing, ∃ q₁ q₂ : MatetForcing, MatetLE p.1 q₁.1 ∧ MatetLE p.1 q₂.1 ∧
      ¬∃ r : MatetForcing, MatetLE q₁.1 r.1 ∧ MatetLE q₂.1 r.1

end Halbeisen

end RR193
