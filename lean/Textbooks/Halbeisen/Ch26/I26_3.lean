/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch26
import Halbeisen.Ch11.I11_1

/-!
# Halbeisen 26.3: a bad Mathias condition has an ugly extension with the same stem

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
private noncomputable def nextMove (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ)
    (xn : Set ℕ) (an : ℕ) : Set ℕ :=
  if h : ∃ x', IsNextMove E O s xn an x' then Classical.choose h else xn \ Set.Iio (an + 1)

/-- The chosen next move is legal whenever some legal move exists. -/
private theorem nextMove_spec (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ)
    (xn : Set ℕ) (an : ℕ) (h : ∃ x', IsNextMove E O s xn an x') :
    IsNextMove E O s xn an (nextMove E O s xn an) := by
  unfold nextMove
  split_ifs
  exact Classical.choose_spec h

/-- The next move stays in `E` when the current set does, because `E` is free. -/
private theorem nextMove_mem (E : Set (Set ℕ)) (hE : IsFreeFamily E) (O : Set (MathiasPoset E))
    (s : Finset ℕ) (xn : Set ℕ) (an : ℕ) (hxn : xn ∈ E) :
    nextMove E O s xn an ∈ E := by
  unfold nextMove
  split_ifs with h
  · exact (Classical.choose_spec h).1
  · exact isFreeFamily_sdiff_Iio hE hxn (an + 1)

/-- The next move is contained in the current set. -/
private theorem nextMove_subset (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ)
    (xn : Set ℕ) (an : ℕ) : nextMove E O s xn an ⊆ xn := by
  unfold nextMove
  split_ifs with h
  · exact fun e he => ((Classical.choose_spec h).2.1 he).1
  · exact Set.sdiff_subset

/-- The Maiden's memoryless strategy: her first move is `x`, and after a completed round `(xn, an)` her
next move is `nextMove` applied to that round. -/
private noncomputable def maidenStrat (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ)
    (x : Set ℕ) : MaidenStrategy (Set ℕ) ℕ :=
  fun h => match h.getLast? with
    | none => x
    | some p => nextMove E O s p.1 p.2

/-- After `i + 1` completed rounds, the strategy answers with the next move after round `i`. -/
private theorem maidenStrat_runHistory (E : Set (Set ℕ)) (O : Set (MathiasPoset E)) (s : Finset ℕ)
    (x : Set ℕ) (r : Run (Set ℕ) ℕ) (i : ℕ) :
    maidenStrat E O s x (runHistory r (i + 1)) = nextMove E O s (r i).1 (r i).2 := by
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
  have hsucc : ∀ i, (r (i + 1)).1 = nextMove E O s (r i).1 (r i).2 := by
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
