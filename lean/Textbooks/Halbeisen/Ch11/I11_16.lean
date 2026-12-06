/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11
import Halbeisen.Ch11.I11_5
import Halbeisen.Ch11.I11_6
import Halbeisen.Ch11.I11_11

/-!
# Halbeisen 11.16: free ultrafilters that are P-points or Ramsey ultrafilters, and the matching families

The item takes a free ultrafilter `U` on `ω`, regarded as the family of its members, and states two
equivalences: `U` is a P-point exactly when this family is a P-family (part (a)); and `U` is a Ramsey
ultrafilter exactly when this family is a Ramsey family (part (b)). The two conditions are the glossary
predicates `IsPPointUltrafilter`, `IsPFamily`, `IsRamseyUltrafilter` and `IsRamseyFamily`. The family of an
ultrafilter is `(U : Filter ℕ).sets`. The hypothesis that `U` is free is `IsFreeUltrafilter U`; it also
supplies the book's standing inclusion of `U` in `[ω]^ω`.

Both statements are formalized exactly as the book states them. The glossary definitions of the P-family and
Ramsey family include the freeness of the family, which the book takes for granted, so no condition is added.

Each direction is played out in the games of the glossary. For part (b) the Ramsey ultrafilters are the happy
families (Halbeisen 11.6), and the selection form of happiness (Halbeisen 11.5) is what a Maiden's strategy
exploits when no selection exists; conversely, a happy family lets Death play through a diagonal set. For part
(a) the P-point form of Halbeisen 11.11 supplies the Maiden's strategy, and the P-point property supplies Death's
moves in the game with finite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Classical

/-! ### Plays of the games -/

/-- The history of the first `n` rounds of a run. -/
private lemma runHistory_zero' {α β : Type} (r : Run α β) : runHistory r 0 = [] := by
  simp [runHistory]

/-- The history after one more round appends that round. -/
private lemma runHistory_succ' {α β : Type} (r : Run α β) (n : ℕ) :
    runHistory r (n + 1) = runHistory r n ++ [r n] := by
  simp [runHistory, List.range_succ]

/-- The Maiden's strategy that answers with the set `y k`, where `k` is Death's last number (`0` at the start). -/
private def selectionStrategy (y : ℕ → Set ℕ) : MaidenStrategy (Set ℕ) ℕ :=
  fun h => y (h.getLast?.elim 0 Prod.snd)

/-- If no selection exists in a decreasing sequence of members of a Ramsey family, the Maiden's selection
strategy would be winning, so a Ramsey family has a selection. -/
private lemma selection_of_ramsey_family {E : Set (Set ℕ)}
    (hR : ¬ ∃ σ : MaidenStrategy (Set ℕ) ℕ, IsStrategyInto E σ ∧
      IsWinningStrategy maidenDeathLegal (maidenLegal E) (maidenDeathWins E) σ)
    (y : ℕ → Set ℕ) (hyE : ∀ i, y i ∈ E) (hdec : ∀ i, y (i + 1) ⊆ y i) :
    ∃ f : ℕ → ℕ, Set.range f ∈ E ∧ f 0 ∈ y 0 ∧ ∀ n, f (n + 1) ∈ y (f n) := by
  by_contra hcon
  refine hR ⟨selectionStrategy y, fun h _ => ?_, ?_⟩
  · unfold selectionStrategy
    exact hyE _
  · have hAnti : Antitone y := antitone_nat_of_succ_le fun n => hdec n
    intro r hfol hDL
    unfold FollowsStrategy at hfol
    unfold maidenDeathLegal at hDL
    have h0 : (r 0).1 = y 0 := by
      rw [hfol 0, runHistory_zero']
      simp [selectionStrategy]
    have hS : ∀ n, (r (n + 1)).1 = y (r n).2 := by
      intro n
      rw [hfol (n + 1), runHistory_succ']
      simp [selectionStrategy]
    have hmem : ∀ i, (r i).1 ∈ E := by
      intro i
      cases i with
      | zero => rw [h0]; exact hyE 0
      | succ j => rw [hS j]; exact hyE _
    have hsub : ∀ i, (r (i + 1)).1 ⊆ (r i).1 := by
      intro i
      cases i with
      | zero => rw [hS 0, h0]; exact hAnti (Nat.zero_le _)
      | succ j => rw [hS (j + 1), hS j]; exact hAnti (le_of_lt (hDL j).2)
    unfold maidenLegal maidenDeathWins
    refine ⟨fun i => ⟨hmem i, (hDL i).1, hsub i, (hDL i).2⟩, ?_⟩
    intro hDW
    refine hcon ⟨fun i => (r i).2, hDW, ?_, fun n => ?_⟩
    · show (r 0).2 ∈ y 0
      rw [← h0]
      exact (hDL 0).1
    · show (r (n + 1)).2 ∈ y (r n).2
      rw [← hS n]
      exact (hDL (n + 1)).1

/-- A free ultrafilter's family is a free family, and its members are its sets. -/
private lemma isFreeFamily_ultrafilter_sets {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) :
    IsFreeFamily (U : Filter ℕ).sets := by
  refine ⟨(U : Filter ℕ), hU, ?_⟩
  ext x
  change x ∈ (U : Filter ℕ) ↔ xᶜ ∉ (U : Filter ℕ)
  constructor
  · intro hx hc
    have h := Filter.inter_mem hx hc
    rw [Set.inter_compl_self] at h
    exact Filter.empty_notMem (U : Filter ℕ) h
  · intro hx
    by_contra h
    exact hx (Ultrafilter.compl_mem_iff_notMem.mpr h)

/-- The plays of a Maiden strategy against a fixed sequence of Death's numbers: the history of the first `n`
rounds, where the Maiden's move in each round is the strategy applied to the history before it. -/
private def playPrefix {β : Type} (σ : MaidenStrategy (Set ℕ) β) (d : ℕ → β) : ℕ → List (Set ℕ × β)
  | 0 => []
  | n + 1 => playPrefix σ d n ++ [(σ (playPrefix σ d n), d n)]

/-- The run in which the Maiden follows `σ` and Death plays `d n` in round `n`. -/
private def playRun {β : Type} (σ : MaidenStrategy (Set ℕ) β) (d : ℕ → β) : Run (Set ℕ) β :=
  fun n => (σ (playPrefix σ d n), d n)

private lemma runHistory_playRun {β : Type} (σ : MaidenStrategy (Set ℕ) β) (d : ℕ → β) (n : ℕ) :
    runHistory (playRun σ d) n = playPrefix σ d n := by
  induction n with
  | zero => simp [runHistory, playPrefix]
  | succ n ih => rw [runHistory_succ', ih]; rfl

private lemma followsStrategy_playRun {β : Type} (σ : MaidenStrategy (Set ℕ) β) (d : ℕ → β) :
    FollowsStrategy σ (playRun σ d) := by
  intro n
  rw [runHistory_playRun]
  rfl

private lemma playPrefix_mem {β : Type} {E : Set (Set ℕ)} {σ : MaidenStrategy (Set ℕ) β}
    (hσ : IsStrategyInto E σ) (d : ℕ → β) (n : ℕ) : ∀ p ∈ playPrefix σ d n, p.1 ∈ E := by
  induction n with
  | zero => simp [playPrefix]
  | succ n ih =>
    intro p hp
    simp only [playPrefix, List.mem_append, List.mem_singleton] at hp
    rcases hp with hp | rfl
    · exact ih p hp
    · exact hσ _ ih

/-- The strictly increasing enumeration of the finite set `{d 0, …, d (n-1)}` is `d` below `n`. -/
private lemma sort_image_range {d : ℕ → ℕ} (hd : StrictMono d) (n : ℕ) :
    ((Finset.range n).image d).sort (· ≤ ·) = (List.range n).map d := by
  refine List.Perm.eq_of_pairwise' (r := fun a b : ℕ => a ≤ b) ?_ ?_ ?_
  · exact Finset.pairwise_sort _ _
  · exact List.Pairwise.map d (fun a b h => (hd h).le) List.pairwise_lt_range
  · rw [List.perm_ext_iff_of_nodup (Finset.sort_nodup _ _) ((List.nodup_range).map hd.injective)]
    intro a
    simp [Finset.mem_sort]

/-- The sorted list of the finite set `s`, read as a sequence of numbers (with junk beyond its length). -/
private def seqOf (s : Finset ℕ) : ℕ → ℕ := fun i => (s.sort (· ≤ ·)).getD i 0

private lemma seqOf_image {d : ℕ → ℕ} (hd : StrictMono d) {n i : ℕ} (hi : i < n) :
    seqOf ((Finset.range n).image d) i = d i := by
  simp [seqOf, sort_image_range hd n, List.getD_eq_getElem?_getD, hi]

/-- Two Death sequences that agree below `n` give the same history of length `n`. -/
private lemma playPrefix_congr {β : Type} (σ : MaidenStrategy (Set ℕ) β) {d d' : ℕ → β} (n : ℕ)
    (h : ∀ i < n, d i = d' i) : playPrefix σ d n = playPrefix σ d' n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [playPrefix]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

/-- The Maiden's move that a strategy makes after the finite set `s` of Death's numbers, Death having played
them in increasing order. -/
private def fSet (σ : MaidenStrategy (Set ℕ) ℕ) (s : Finset ℕ) : Set ℕ :=
  σ (playPrefix σ (seqOf s) s.card)

private lemma fSet_image {d : ℕ → ℕ} (hd : StrictMono d) (σ : MaidenStrategy (Set ℕ) ℕ) (n : ℕ) :
    fSet σ ((Finset.range n).image d) = σ (playPrefix σ d n) := by
  unfold fSet
  rw [Finset.card_image_of_injective _ hd.injective, Finset.card_range]
  exact congrArg σ (playPrefix_congr σ n (fun i hi => seqOf_image hd hi))

/-- Halbeisen 11.16(b), the Ramsey part, first half: a happy family has no winning Maiden strategy, because
Death can play the increasing enumeration of a diagonalising set. -/
private lemma no_winning_of_happy {F : Filter ℕ} (hF : IsFreeFilter F) (hH : IsHappyFamily F.sets) :
    ¬ ∃ σ : MaidenStrategy (Set ℕ) ℕ, IsStrategyInto F.sets σ ∧
      IsWinningStrategy maidenDeathLegal (maidenLegal F.sets) (maidenDeathWins F.sets) σ := by
  rintro ⟨σ, hσ, hwin⟩
  unfold IsWinningStrategy at hwin
  have hinf : ∀ x ∈ F, x.Infinite := ((isFreeFilter_iff F).1 hF).1
  have hfs : ∀ s : Finset ℕ, fSet σ s ∈ F.sets := fun s => hσ _ (playPrefix_mem hσ _ _)
  obtain ⟨x, hxE, hx0, hdiagStep⟩ := hH.2 (fSet σ) (fun s => hinf _ (hfs s)) (by
    intro y hy
    obtain ⟨t, ht, htfin, hsub⟩ := Filter.mem_generate_iff.1 hy
    refine Filter.mem_of_superset ((Filter.sInter_mem htfin).2 ?_) hsub
    intro u hu
    obtain ⟨s, rfl⟩ := ht hu
    exact hfs s)
  have hxinf : x.Infinite := hinf x hxE
  have hd : StrictMono (incEnum x) := strictMono_incEnum hxinf
  have hrange : Set.range (incEnum x) = x := range_incEnum hxinf
  have hmemx : ∀ n, incEnum x n ∈ x := fun n => by
    have h : incEnum x n ∈ Set.range (incEnum x) := Set.mem_range_self n
    rwa [hrange] at h
  have hmem : ∀ n, incEnum x n ∈ (playRun σ (incEnum x) n).1 := by
    intro n
    cases n with
    | zero =>
      have e0 : (playRun σ (incEnum x) 0).1 = fSet σ ∅ := by
        simp [playRun, fSet, playPrefix]
      rw [e0]
      exact hx0 (hmemx 0)
    | succ k =>
      have hbar : bar ((Finset.range (k + 1)).image (incEnum x)) = incEnum x k := by
        unfold bar
        apply le_antisymm
        · apply Finset.sup_le
          intro b hb
          obtain ⟨j, hj, rfl⟩ := Finset.mem_image.1 hb
          have hjk : j ≤ k := Nat.lt_succ_iff.1 (Finset.mem_range.1 hj)
          exact hd.monotone hjk
        · exact Finset.le_sup (f := id)
            (Finset.mem_image_of_mem _ (Finset.mem_range.2 (Nat.lt_succ_self k)))
      have hstep := hdiagStep ((Finset.range (k + 1)).image (incEnum x)) (by
        rw [hbar]
        exact hmemx k)
      have hlt := hd (Nat.lt_succ_self k)
      have hnext : incEnum x (k + 1) ∈ x \ Set.Iio (bar ((Finset.range (k + 1)).image (incEnum x)) + 1) := by
        rw [hbar]
        exact ⟨hmemx _, Nat.not_lt.2 (Nat.succ_le_of_lt hlt)⟩
      have hfin := hstep hnext
      rw [fSet_image hd σ (k + 1)] at hfin
      exact hfin
  have hDL : maidenDeathLegal (playRun σ (incEnum x)) := by
    unfold maidenDeathLegal
    intro n
    exact ⟨hmem n, hd (Nat.lt_succ_self n)⟩
  have hDW : maidenDeathWins F.sets (playRun σ (incEnum x)) := by
    unfold maidenDeathWins
    show Set.range (incEnum x) ∈ F.sets
    rw [hrange]
    exact hxE
  exact (hwin (playRun σ (incEnum x)) (followsStrategy_playRun σ _) hDL).2 hDW

/-! ### Part (a): the P-point games -/

/-- The Maiden's move in the game with finite sets: the intersection of the first `n + 1` sets of a sequence
`y`, where `n` is the number of rounds played, minus the numbers Death has played. -/
private def pSigma (y : ℕ → Set ℕ) (h : List (Set ℕ × Finset ℕ)) : Set ℕ :=
  (⋂ k ∈ Set.Iic h.length, y k) \ ⋃ p ∈ h, (p.2 : Set ℕ)

private lemma finite_biUnion_snd : ∀ h : List (Set ℕ × Finset ℕ), (⋃ p ∈ h, (p.2 : Set ℕ)).Finite
  | [] => by simp
  | a :: t => by
    have ih := finite_biUnion_snd t
    have e : (⋃ p ∈ a :: t, (p.2 : Set ℕ)) = (a.2 : Set ℕ) ∪ ⋃ p ∈ t, (p.2 : Set ℕ) := by
      simp
    rw [e]
    exact (Finset.finite_toSet _).union ih

private lemma pSigma_mem {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {y : ℕ → Set ℕ}
    (hy : ∀ n, y n ∈ U) (h : List (Set ℕ × Finset ℕ)) : pSigma y h ∈ (U : Filter ℕ) := by
  unfold pSigma
  rw [Set.sdiff_eq]
  refine Filter.inter_mem ?_ ?_
  · exact (Filter.biInter_mem (Set.finite_Iic _)).2 (fun n _ => hy n)
  · apply ((isFreeFilter_iff (U : Filter ℕ)).1 hU).2
    rw [compl_compl]
    exact finite_biUnion_snd h

private lemma mem_pSigma_iff (y : ℕ → Set ℕ) (h : List (Set ℕ × Finset ℕ)) (a : ℕ) :
    a ∈ pSigma y h ↔ (∀ k ≤ h.length, a ∈ y k) ∧ ∀ p ∈ h, a ∉ p.2 := by
  unfold pSigma
  simp

private lemma mem_run_iff {y : ℕ → Set ℕ} {r : Run (Set ℕ) (Finset ℕ)}
    (hfol : FollowsStrategy (pSigma y) r) (n a : ℕ) :
    a ∈ (r n).1 ↔ (∀ k ≤ n, a ∈ y k) ∧ ∀ j < n, a ∉ (r j).2 := by
  rw [hfol n, mem_pSigma_iff]
  simp [runHistory]

/-- Halbeisen 11.16(a), the easy half: when `U` is not a P-point, the Maiden wins the game with finite sets
by playing `pSigma` for a witnessing sequence. -/
private lemma exists_winning_of_not_ppoint {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hnP : ¬ IsPPointUltrafilter U) :
    ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ), IsStrategyInto (U : Filter ℕ).sets σ ∧
      IsWinningStrategy maidenStarDeathLegal (maidenStarLegal (U : Filter ℕ).sets)
        (maidenStarDeathWins (U : Filter ℕ).sets) σ := by
  have hT := (isPPointUltrafilter_tfae_family U hU).out 1 2
  have hnot : ¬ (∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ U) →
      ∃ x ∈ U, ∀ n, AlmostSubset x (x_fam n)) :=
    fun h => hnP (hT.2 h)
  obtain ⟨y, hy⟩ := not_forall.1 hnot
  obtain ⟨hyU, hy⟩ := not_imp.1 hy
  refine ⟨pSigma y, fun h _ => pSigma_mem hU hyU h, ?_⟩
  intro r hfol hDL
  unfold maidenStarDeathLegal at hDL
  have hmem : ∀ n, (r n).1 ∈ (U : Filter ℕ) := fun n => by
    rw [hfol n]
    exact pSigma_mem hU hyU _
  unfold maidenStarLegal maidenStarDeathWins
  refine ⟨fun i => ⟨hmem i, hDL i, ?_⟩, ?_⟩
  · intro a ha
    have ha' := (mem_run_iff hfol (i + 1) a).1 ha
    refine ⟨(mem_run_iff hfol i a).2 ⟨fun k hk => ha'.1 k (by omega), fun j hj => ha'.2 j (by omega)⟩, ?_⟩
    intro hmemU
    obtain ⟨j, hji, haj⟩ := Set.mem_iUnion₂.1 hmemU
    exact ha'.2 j (by omega) haj
  · intro hZ
    have hfin : ∀ n, AlmostSubset (⋃ i, (↑(r i).2 : Set ℕ)) (y n) := by
      intro n
      unfold AlmostSubset
      refine ((Set.finite_Iic n).biUnion fun j _ => (r j).2.finite_toSet).subset ?_
      rintro a ⟨haZ, hay⟩
      obtain ⟨j, haj⟩ := Set.mem_iUnion.1 haZ
      by_cases hjn : j ≤ n
      · exact Set.mem_iUnion₂.2 ⟨j, Set.mem_Iic.2 hjn, haj⟩
      · exfalso
        have haj' := hDL j haj
        exact hay (((mem_run_iff hfol j a).1 haj').1 n (by omega))
    exact hy ⟨_, hZ, hfin⟩

/-! ### Part (a): the sparse Death schedule -/

/-- The Maiden's possible moves after `n` rounds when Death's earlier moves are subsets of `n`. -/
private def reachSet (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) (n : ℕ) : Set (Set ℕ) :=
  (fun e : Fin n → Finset ℕ => σ (playPrefix σ (fun i => if h : i < n then e ⟨i, h⟩ else ∅) n)) ''
    Set.pi Set.univ (fun _ : Fin n => ((Finset.range n).powerset : Set (Finset ℕ)))

private lemma reachSet_finite (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) (n : ℕ) :
    (reachSet σ n).Finite :=
  (Set.Finite.pi (fun _ : Fin n => Finset.finite_toSet _)).image _

private lemma mem_reachSet {σ : MaidenStrategy (Set ℕ) (Finset ℕ)} {n : ℕ} {d : ℕ → Finset ℕ}
    (hd : ∀ i < n, d i ⊆ Finset.range n) : σ (playPrefix σ d n) ∈ reachSet σ n := by
  refine ⟨fun i : Fin n => d i, fun i _ => Finset.mem_coe.2 (Finset.mem_powerset.2 (hd i i.2)), ?_⟩
  dsimp only
  congr 1
  exact playPrefix_congr σ n (fun i hi => by simp [hi])

/-- The intersection of the reachable Maiden moves at stage `n`, a member of the ultrafilter. -/
private lemma sInter_reachSet_mem {U : Ultrafilter ℕ} (σ : MaidenStrategy (Set ℕ) (Finset ℕ))
    (hσ : IsStrategyInto (U : Filter ℕ).sets σ) (n : ℕ) :
    (⋂₀ reachSet σ n) ∈ (U : Filter ℕ) := by
  refine (Filter.sInter_mem (reachSet_finite σ n)).2 ?_
  rintro t ⟨e, -, rfl⟩
  exact hσ _ (playPrefix_mem hσ _ _)

/-- Death's move in the schedule: at an active time `k (2 j + c)` he plays the points of `ys` in
`[k (2 j + c + 1), k (2 j + c + 2))`; at other times he plays nothing. -/
private noncomputable def deathMove (k : ℕ → ℕ) (c : ℕ) (ys : Set ℕ) (n : ℕ) : Finset ℕ :=
  if h : ∃ j, k (2 * j + c) = n then
    (Finset.Ico (k (2 * h.choose + c + 1)) (k (2 * h.choose + c + 2))).filter (· ∈ ys)
  else ∅

private lemma deathMove_active {k : ℕ → ℕ} (hk : StrictMono k) (c : ℕ) (ys : Set ℕ) (j : ℕ) :
    deathMove k c ys (k (2 * j + c)) =
      (Finset.Ico (k (2 * j + c + 1)) (k (2 * j + c + 2))).filter (· ∈ ys) := by
  unfold deathMove
  split_ifs with h
  · have hch : h.choose = j := by
      have h1 := hk.injective h.choose_spec
      omega
    rw [hch]
  · exact absurd ⟨j, rfl⟩ h

private lemma deathMove_inactive {k : ℕ → ℕ} (c : ℕ) (ys : Set ℕ) {n : ℕ}
    (h : ∀ j, k (2 * j + c) ≠ n) : deathMove k c ys n = ∅ := by
  unfold deathMove
  split_ifs with hc
  · exact absurd hc (fun ⟨j, hj⟩ => h j hj)
  · rfl

/-- The intervals used by Death, for the parity `c`. -/
private def ivSet (k : ℕ → ℕ) (c : ℕ) : Set ℕ :=
  {x | ∃ j, x ∈ Set.Ico (k (2 * j + c + 1)) (k (2 * j + c + 2))}

/-- The two parity classes of the intervals `[k m, k (m + 1))` cover `ω` when `k 0 = 0`. -/
private lemma cover_ivSet (k : ℕ → ℕ) (hk : StrictMono k) (hk0 : k 0 = 0) (x : ℕ) :
    x ∈ ivSet k 0 ∨ x ∈ ivSet k 1 ∨ x < k 1 := by
  classical
  have hex : ∃ m, x < k m := ⟨x + 1, lt_of_lt_of_le (Nat.lt_succ_self x) (hk.id_le _)⟩
  have hspec := Nat.find_spec hex
  have hmin : ∀ m < Nat.find hex, ¬ x < k m := fun m hm => Nat.find_min hex hm
  generalize hq : Nat.find hex = q at hspec hmin
  cases q with
  | zero => rw [hk0] at hspec; exact absurd hspec (Nat.not_lt_zero x)
  | succ p =>
    have hp : k p ≤ x := not_lt.1 (hmin p (Nat.lt_succ_self p))
    obtain ⟨j, hj | hj⟩ := Nat.even_or_odd' p
    · subst hj
      cases j with
      | zero =>
        right; right
        simpa using hspec
      | succ j' =>
        right; left
        refine ⟨j', ⟨?_, ?_⟩⟩
        · have e : 2 * j' + 1 + 1 = 2 * (j' + 1) := by omega
          rw [e]; exact hp
        · have e : 2 * j' + 1 + 2 = 2 * (j' + 1) + 1 := by omega
          rw [e]; exact hspec
    · subst hj
      left
      exact ⟨j, ⟨hp, hspec⟩⟩

/-- The schedule of Death's numbers yields a Death-legal run in which Death's union is a member of `U`,
against any winning strategy: this is the heart of part (a). -/
private lemma death_case {U : Ultrafilter ℕ} (σ : MaidenStrategy (Set ℕ) (Finset ℕ))
    (hwin : IsWinningStrategy maidenStarDeathLegal (maidenStarLegal (U : Filter ℕ).sets)
      (maidenStarDeathWins (U : Filter ℕ).sets) σ)
    (Y : ℕ → Set ℕ)
    (hYreach : ∀ (d : ℕ → Finset ℕ) (n : ℕ), (∀ i < n, d i ⊆ Finset.range n) →
      Y n ⊆ σ (playPrefix σ d n))
    (ys : Set ℕ) (k : ℕ → ℕ) (hk : StrictMono k) (F : ℕ → ℕ) (hkF : ∀ m, k (m + 1) = F (k m))
    (hYsub : ∀ n, ys \ Set.Iio (F n) ⊆ Y n) (c : ℕ) (hA : ys ∩ ivSet k c ∈ (U : Filter ℕ)) :
    False := by
  -- Death's earlier moves lie below the current active time.
  have hE1 : ∀ j i, i < k (2 * j + c) → ∀ x ∈ deathMove k c ys i, x < k (2 * j + c) := by
    intro j i hi x hx
    by_cases hact : ∃ j', k (2 * j' + c) = i
    · obtain ⟨j', rfl⟩ := hact
      rw [deathMove_active hk c ys j'] at hx
      rw [Finset.mem_filter, Finset.mem_Ico] at hx
      have hjj : j' < j := by
        have := (hk.lt_iff_lt).1 hi
        omega
      have hmono : k (2 * j' + c + 2) ≤ k (2 * j + c) := hk.monotone (by omega)
      omega
    · rw [deathMove_inactive c ys (fun j' h => hact ⟨j', h⟩)] at hx
      simp at hx
  have hD1 : ∀ n, ↑(deathMove k c ys n) ⊆ σ (playPrefix σ (deathMove k c ys) n) := by
    intro n
    by_cases hact : ∃ j, k (2 * j + c) = n
    · obtain ⟨j, rfl⟩ := hact
      have hb : ∀ i < k (2 * j + c), deathMove k c ys i ⊆ Finset.range (k (2 * j + c)) :=
        fun i hi x hx => Finset.mem_range.2 (hE1 j i hi x hx)
      refine Set.Subset.trans ?_ (hYreach _ _ hb)
      intro x hx
      rw [Finset.mem_coe, deathMove_active hk c ys j, Finset.mem_filter, Finset.mem_Ico] at hx
      apply hYsub (k (2 * j + c))
      refine ⟨hx.2, ?_⟩
      rw [← hkF (2 * j + c)]
      exact not_lt.2 hx.1.1
    · rw [deathMove_inactive c ys (fun j h => hact ⟨j, h⟩)]
      simp
  have hDU : (⋃ i, (↑(deathMove k c ys i) : Set ℕ)) ∈ (U : Filter ℕ) := by
    refine Filter.mem_of_superset hA ?_
    rintro x ⟨hxys, j, hxj⟩
    refine Set.mem_iUnion.2 ⟨k (2 * j + c), ?_⟩
    rw [deathMove_active hk c ys j]
    exact Finset.mem_coe.2 (Finset.mem_filter.2 ⟨Finset.mem_Ico.2 hxj, hxys⟩)
  unfold IsWinningStrategy at hwin
  have hDL : maidenStarDeathLegal (playRun σ (deathMove k c ys)) := by
    unfold maidenStarDeathLegal
    exact hD1
  exact (hwin _ (followsStrategy_playRun σ _) hDL).2 hDU


/-- Helper: a sequence with `k 0 = 0` and `k (m + 1) = F (k m)`, strictly increasing when `n < F n`. -/
private lemma exists_iterate_seq (F : ℕ → ℕ) (hF : ∀ n, n < F n) :
    ∃ k : ℕ → ℕ, StrictMono k ∧ k 0 = 0 ∧ ∀ m, k (m + 1) = F (k m) :=
  ⟨fun m => F^[m] 0,
    strictMono_nat_of_lt_succ fun m => by
      show F^[m] 0 < F^[m + 1] 0
      rw [Function.iterate_succ_apply']
      exact hF _,
    rfl,
    fun m => by
      show F^[m + 1] 0 = F (F^[m] 0)
      rw [Function.iterate_succ_apply']⟩

/-- Halbeisen 11.16(a), the hard half: when `U` is a P-point, Death wins against every strategy for the Maiden
in the game with finite sets. -/
private lemma not_winning_of_ppoint {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hP : IsPPointUltrafilter U) :
    ¬ ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ), IsStrategyInto (U : Filter ℕ).sets σ ∧
      IsWinningStrategy maidenStarDeathLegal (maidenStarLegal (U : Filter ℕ).sets)
        (maidenStarDeathWins (U : Filter ℕ).sets) σ := by
  rintro ⟨σ, hσ, hwin⟩
  have hP3 := ((isPPointUltrafilter_tfae_family U hU).out 1 3).1 hP
  obtain ⟨f, ys, hysU, hsubf⟩ := hP3 (fun n => ⋂₀ reachSet σ n) (fun n => sInter_reachSet_mem σ hσ n)
  obtain ⟨F, hFdef⟩ : ∃ F : ℕ → ℕ, ∀ n, F n = f n + n + 1 := ⟨fun n => f n + n + 1, fun n => rfl⟩
  have hFgt : ∀ n, n < F n := fun n => by rw [hFdef]; omega
  have hFf : ∀ n, f n ≤ F n := fun n => by rw [hFdef]; omega
  obtain ⟨k, hk, hk0, hkF⟩ := exists_iterate_seq F hFgt
  have hYsub : ∀ n, ys \ Set.Iio (F n) ⊆ ⋂₀ reachSet σ n := fun n x hx =>
    hsubf n ⟨hx.1, fun h => hx.2 (lt_of_lt_of_le (Set.mem_Iio.1 h) (hFf n))⟩
  have hYreach : ∀ (d : ℕ → Finset ℕ) (n : ℕ), (∀ i < n, d i ⊆ Finset.range n) →
      (⋂₀ reachSet σ n) ⊆ σ (playPrefix σ d n) := fun d n hd => Set.sInter_subset_of_mem (mem_reachSet hd)
  have hcov := cover_ivSet k hk hk0
  by_cases hI0 : ivSet k 0 ∈ (U : Filter ℕ)
  · exact death_case σ hwin (fun n => ⋂₀ reachSet σ n) hYreach ys k hk F hkF hYsub 0
      (Filter.inter_mem hysU hI0)
  · have hI1 : ivSet k 1 ∈ (U : Filter ℕ) := by
      have hc : (ivSet k 0)ᶜ ∈ (U : Filter ℕ) := Ultrafilter.compl_mem_iff_notMem.2 hI0
      have hici : Set.Ici (k 1) ∈ (U : Filter ℕ) := by
        apply ((isFreeFilter_iff (U : Filter ℕ)).1 hU).2
        rw [Set.compl_Ici]
        exact Set.finite_Iio _
      refine Filter.mem_of_superset (Filter.inter_mem hc hici) ?_
      rintro x ⟨hx0, hx1⟩
      rcases hcov x with h | h | h
      · exact absurd h hx0
      · exact h
      · exact absurd (Set.mem_Ici.1 hx1) (not_le.2 h)
    exact death_case σ hwin (fun n => ⋂₀ reachSet σ n) hYreach ys k hk F hkF hYsub 1
      (Filter.inter_mem hysU hI1)

/-- Halbeisen 11.16(a). Fix a free ultrafilter `U` on `ω`. Its being a P-point is equivalent to its collection of
members being a P-family. -/
theorem isPPointUltrafilter_iff_isPFamily_sets (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsPPointUltrafilter U ↔ IsPFamily (U : Filter ℕ).sets := by
  constructor
  · intro hP
    exact ⟨isFreeFamily_ultrafilter_sets hU, fun h => not_winning_of_ppoint hU hP h⟩
  · intro hPF
    by_contra hnP
    exact hPF.2 (exists_winning_of_not_ppoint hU hnP)

/-- Halbeisen 11.16(b). Fix a free ultrafilter `U` on `ω`. Its being a Ramsey ultrafilter is equivalent to its
collection of members being a Ramsey family. -/
theorem isRamseyUltrafilter_iff_isRamseyFamily_sets (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsRamseyUltrafilter U ↔ IsRamseyFamily (U : Filter ℕ).sets := by
  have hT := (ramsey_iff_partition_iff_happy U hU).out 1 3
  rw [hT]
  have hfree := isFreeFamily_ultrafilter_sets hU
  constructor
  · intro hH
    exact ⟨hfree, no_winning_of_happy hU hH⟩
  · intro hR
    refine (isHappyFamily_iff_decreasing_sequence_selection hfree).2 fun y hyE hdec => ?_
    exact selection_of_ramsey_family hR.2 y hyE hdec

end Halbeisen
