/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaRothbergerFan
public import TopologyByExample.Spaces.AlphaRothbergerGuess
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Spaces.TraceFanGame
import all TopologyByExample.Spaces.TraceFanSpace
import all TopologyByExample.Theorems.CoverGames

/-!
# Single choices from compact covers of the matrix fan

A correct guess handles every earlier finite union and continues to
do so at all later stages. For the three weaker amalgamation properties
an enumeration suffices. In that case we use the disjoint intervals
argument for the trace fan.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha.Rothberger

open TraceFan CoverGames

variable {p : Matrix.Plan} {G : I → Family} {A : I → Set Y}

private theorem permanent {E : Family} {a : I} (he : Ready A a E)
    (hp : ∀ i ≥ a, Ready A i E → ∀ s ∈ past i, Avoids E (pieces A s ∪ A i)) :
    ∀ s, Avoids E (pieces A s) := by
  classical
  have all (i : I) : Ready A i E := by
    induction i using (wellFounded_lt (α := I)).induction with
    | h i ih =>
      intro s hs
      by_cases hne : s.Nonempty
      swap
      · rw [Finset.not_nonempty_iff_eq_empty.mp hne]
        exact he ∅ fun _ h ↦ (Finset.notMem_empty _ h).elim
      let l := s.max' hne
      rcases lt_or_ge l a with hl | hl
      · exact he s fun j hj ↦ (s.le_max' j hj).trans_lt hl
      have ht : s.erase l ∈ past l := by
        intro j hj
        obtain ⟨hne', hj'⟩ := Finset.mem_erase.mp hj
        exact lt_of_le_of_ne (s.le_max' j hj') hne'
      have hstep := hp l hl (ih l (hs _ (s.max'_mem hne))) _ ht
      have hpieces : pieces A s = pieces A (s.erase l) ∪ A l := by
        conv => lhs; rw [← Finset.insert_erase (s.max'_mem hne)]
        change (⋃ j ∈ ((insert l (s.erase l) : Finset I) : Set I), A j) = _
        rw [Finset.coe_insert, biUnion_insert, union_comm]
        rfl
      rwa [hpieces]
  intro s
  obtain ⟨i, hi⟩ := OrdinalCombinatorics.exists_bound_of_countable s.finite_toSet.countable
  exact all i s fun _ hj ↦ hi hj

private theorem select_omissions (h : System p G A)
    (hg : (¬Whole p.yes ∧ Function.Surjective G) ∨ Predicts G) (T : Table)
    (ht : ∀ n u F, Orth A (T n u F) ∧ Disjoint (T n u F) (pieces A u ∪ (F : Set Y)))
    (a : I) :
    ∃ (b : I) (E : Family), a ≤ b ∧ (∀ n, ∃ u F, E n = T n u F) ∧
      ∀ s : Finset I, (∀ i ∈ s, i < a ∨ b ≤ i) → Avoids E (pieces A s) := by
  have prep {E : Family} {j : I} (he : Handles E T j) :
      (∀ n, Orth A (E n)) ∧ Ready A j E := by
    constructor
    · intro n
      obtain ⟨u, F, hn⟩ := he.1 n
      rw [hn]
      exact (ht n u F).1
    intro u hu F
    obtain ⟨n, hn⟩ := he.2 u hu F
    exact ⟨n, by rw [hn]; exact (ht n u F).2⟩
  obtain ⟨c, hc⟩ := h.preserve
  rcases hg with ⟨hw, hs⟩ | hp
  · obtain ⟨E, he⟩ := exists_handles T a
    obtain ⟨j, rfl⟩ := hs E
    obtain ⟨ho, hr⟩ := prep he
    refine ⟨max a (max c j), G j, le_max_left _ _, he.1,
      TraceFan.extend_avoidance (a := a) hr ?_⟩
    intro i hi
    have hij := (le_max_right _ _).trans hi
    exact hc i ((le_max_left _ _).trans hij) j ((le_max_right _ _).trans hij) ho
      (fun w ↦ (hw w).elim)
  obtain ⟨j, hj, he⟩ := hp T c
  obtain ⟨ho, hr⟩ := prep he
  refine ⟨a, G j, le_rfl, he.1, fun s _ ↦ permanent hr ?_ s⟩
  intro i hi hready u hu
  exact hc i (hj.le.trans hi) j hi ho (fun _ ↦ hready) u hu (hready u hu)

private theorem block (h : System p G A)
    (hg : (¬Whole p.yes ∧ Function.Surjective G) ∨ Predicts G)
    (U : ℕ → Set (Set (Point A))) (hu : ∀ n, Legal .compact (U n)) (a : I) :
    ∃ (b : I) (W : ℕ → Set (Point A)), a ≤ b ∧
      (∀ n, W n ∈ U n ∧ tip A ∈ W n) ∧
      ∀ s : Finset I, (∀ i ∈ s, i < a ∨ b ≤ i) →
        Avoids (fun n ↦ {y | pt A y ∉ W n}) (pieces A s) := by
  classical
  have compact (u : Finset I) (F : Finset Y) : IsCompact (cap A (pieces A u ∪ F)) :=
    TraceFan.compact_of_small ⟨u, F.finite_toSet.subset fun _ hy ↦ hy.1.resolve_left hy.2⟩
  choose W hw hsub using fun n u F ↦ (hu n).2.2.2 _ (compact u F)
  let T : Table := fun n u F ↦ {y | pt A y ∉ W n u F}
  have htip (n u F) : tip A ∈ W n u F := hsub n u F (mem_insert _ _)
  have ht (n u F) : Orth A (T n u F) ∧ Disjoint (T n u F) (pieces A u ∪ (F : Set Y)) :=
    ⟨missing ((hu n).2.1 _ (hw n u F)) (htip n u F),
      disjoint_left.mpr fun y hy hy' ↦ hy (hsub n u F (Or.inr ⟨y, hy', rfl⟩))⟩
  obtain ⟨b, E, hb, he, hall⟩ := select_omissions h hg T ht a
  choose u F huF using he
  refine ⟨b, fun n ↦ W n (u n) (F n), hb, fun n ↦ ⟨hw _ _ _, htip _ _ _⟩, ?_⟩
  rw [funext huF] at hall
  exact hall

private theorem select (h : System p G A)
    (hg : (¬Whole p.yes ∧ Function.Surjective G) ∨ Predicts G)
    (U : ℕ → Set (Set (Point A))) (hu : ∀ n, Legal .compact (U n)) :
    ∃ W : ℕ → Set (Point A), (∀ n, W n ∈ U n) ∧ ∀ K, IsCompact K → ∃ n, K ⊆ W n := by
  classical
  choose step V hle hv he using fun i : ℕ ↦
    block h hg (fun n ↦ U (Nat.pair i n)) (fun _ ↦ hu _)
  let a : ℕ → I := Nat.rec (Classical.arbitrary I) step
  have ha : Monotone a := monotone_nat_of_le_succ fun i ↦ hle i (a i)
  let W (n : ℕ) := V n.unpair.1 (a n.unpair.1) n.unpair.2
  refine ⟨W, fun n ↦ ?_, fun K hk ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using (hv n.unpair.1 (a n.unpair.1) n.unpair.2).1
  obtain ⟨B, ⟨s, hs⟩, hK⟩ := h.compact_bound hk
  obtain ⟨i, hi⟩ := TraceFan.gap ha s
  obtain ⟨n, hn⟩ := he i (a i) s hi hs.toFinset
  refine ⟨Nat.pair i n, hK.trans ?_⟩
  simp only [W, Nat.unpair_pair]
  rintro x (rfl | ⟨y, hy, rfl⟩)
  · exact (hv i (a i) n).2
  by_contra hmiss
  apply disjoint_left.mp hn hmiss
  by_cases hp : y ∈ pieces A s
  · exact Or.inl hp
  exact Or.inr (hs.mem_toFinset.mpr ⟨hy, hp⟩)

/-- The fan has single selections from compact covers, under either
an enumeration with pointwise thinning or a predicting sequence. -/
theorem System.kRothberger (h : System p G A)
    (hg : (¬Whole p.yes ∧ Function.Surjective G) ∨ Predicts G) :
    Wins .compact .one .sequence (Point A) := by
  classical
  choose! V hv hc using select h hg
  refine ⟨fun U n ↦ {V U n}, ?_, ?_⟩
  · intro U W n he
    rw [show U = W from funext fun i ↦ he i trivial]
  intro U hu
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hv U hu n), _, rfl⟩, fun K hk ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc U hu K hk
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

end TopologyByExample.Alpha.Rothberger
