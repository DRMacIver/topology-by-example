/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Basic
import Mathlib.Data.Nat.Init
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Tactic.Choose

/-!
# A grid of decreasing sequences

Each column has successively wider sets in which to choose entries. Suppose that for
every subset of a given set in a column we can choose finitely many representatives
such that each member shares a lower bound with a representative in the next wider set.
Then we can arrange decreasing columns with a crossing inequality. It ensures that
when their infima exist they form an increasing sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.CoherentScott

variable {X : Type*} (r : X → X → Prop) (V : ℕ → ℕ → Set X)

/-- Every subset of `S` has a finite set of representatives in that subset,
with each member sharing a lower bound in `U` with one of them. -/
@[expose] def FiniteLowerCovers (S U : Set X) : Prop :=
  ∀ T ⊆ S, ∃ F : Set X, F.Finite ∧ F ⊆ T ∧
    ∀ x ∈ T, ∃ y ∈ F, ∃ w ∈ U, r w x ∧ r w y

private structure Choices (p : ℕ → X) where
  entries : ℕ → ℕ → Set X
  finite : ∀ i k, (entries i k).Finite
  sub : ∀ i k, entries i k ⊆ V i k
  constant : ∀ i k, p i ∈ entries i k
  first : ∀ i, ∀ x ∈ V i 0, ∃ a ∈ entries i 0, ∃ w ∈ V i 1, r w x ∧ r w a
  next : ∀ i k, ∀ a ∈ entries i k, ∀ b ∈ entries (i + 1) k,
    ∀ x ∈ V i (k + 1), r x a → r x b →
      ∃ c ∈ entries i (k + 1), r c a ∧ r c b ∧ ∃ w ∈ V i (k + 2), r w x ∧ r w c

private theorem choices_nonempty (p : ℕ → X) (hp : ∀ i k, p i ∈ V i k)
    (hcov : ∀ i k, FiniteLowerCovers r (V i k) (V i (k + 1))) :
    Nonempty (Choices r V p) := by
  choose C hf hs hc using fun i k (S : Set X) ↦ hcov i k (V i k ∩ S) inter_subset_left
  let R : ℕ → ℕ → Set X := Nat.rec
    (fun i ↦ insert (p i) (C i 0 univ))
    (fun k T i ↦ insert (p i) (⋃ a ∈ T i, ⋃ b ∈ T (i + 1),
      C i (k + 1) {x | r x a ∧ r x b}))
  refine ⟨⟨fun i k ↦ R k i, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro i k
    induction k generalizing i with
    | zero => exact (hf i 0 univ).insert _
    | succ k ih =>
      exact ((ih i).biUnion fun a _ ↦ (ih (i + 1)).biUnion fun b _ ↦
        hf i (k + 1) {x | r x a ∧ r x b}).insert _
  · intro i k
    cases k with
    | zero => exact insert_subset (hp i 0) ((hs _ _ _).trans inter_subset_left)
    | succ k =>
      exact insert_subset (hp i _) (iUnion₂_subset fun a _ ↦ iUnion₂_subset fun b _ ↦
        (hs i (k + 1) {x | r x a ∧ r x b}).trans inter_subset_left)
  · intro i k
    cases k <;> exact mem_insert _ _
  · intro i x hx
    obtain ⟨a, ha, hw⟩ := hc i 0 univ x ⟨hx, trivial⟩
    exact ⟨a, mem_insert_of_mem _ ha, hw⟩
  · intro i k a ha b hb x hx hxa hxb
    let S := {y | r y a ∧ r y b}
    obtain ⟨c, hc', hw⟩ := hc i (k + 1) S x ⟨hx, hxa, hxb⟩
    exact ⟨c, mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨a, ha, mem_iUnion₂.mpr ⟨b, hb, hc'⟩⟩),
      (hs _ _ S hc').2.1, (hs _ _ S hc').2.2, hw⟩

variable {r V} {p : ℕ → X}

private theorem Choices.column (C : Choices r V p) (hrefl : ∀ x, r x x)
    (htrans : ∀ {x y z}, r x y → r y z → r x z)
    (hsub : ∀ i k, V (i + 1) k ⊆ V i 0) (i N : ℕ) (b : ℕ → X)
    (hb : ∀ k ≤ N, b k ∈ C.entries (i + 1) k)
    (hdec : ∀ k < N, r (b (k + 1)) (b k)) :
    ∃ a : ℕ → X, (∀ k ≤ N, a k ∈ C.entries i k) ∧
      ∀ k < N, r (a (k + 1)) (a k) ∧ r (a (k + 1)) (b k) := by
  have hlast (k : ℕ) (hk : k ≤ N) : r (b N) (b k) := by
    induction hk using Nat.decreasingInduction with
    | self => exact hrefl _
    | of_succ k hk ih => exact htrans ih (hdec _ hk)
  -- In addition to the entry, keep a witness below both it and the last entry of b.
  let S (k : ℕ) := {u : X × X // u.1 ∈ C.entries i k ∧
    (k ≤ N → u.2 ∈ V i (k + 1) ∧ r u.2 (b N) ∧ r u.2 u.1)}
  obtain ⟨a, ha, w, hw⟩ := C.first i (b N) (hsub i N (C.sub _ _ (hb N le_rfl)))
  let s : S 0 := ⟨(a, w), ha, fun _ ↦ hw⟩
  have step (k : ℕ) (u : S k) : ∃ v : S (k + 1), k < N →
      r v.val.1 u.val.1 ∧ r v.val.1 (b k) := by
    by_cases hk : k < N
    · obtain ⟨hw', hwb, hwa⟩ := u.property.2 hk.le
      obtain ⟨c, hc, hca, hcb, d, hd, hdw, hdc⟩ := C.next i k _ u.property.1 _ (hb k hk.le)
        _ hw' hwa (htrans hwb (hlast k hk.le))
      exact ⟨⟨(c, d), hc, fun _ ↦ ⟨hd, htrans hdw hwb, hdc⟩⟩, fun _ ↦ ⟨hca, hcb⟩⟩
    · exact ⟨⟨(p i, p i), C.constant i _, fun h ↦ (hk h).elim⟩, fun h ↦ (hk h).elim⟩
  choose succ hsucc using step
  let f : (k : ℕ) → S k := Nat.rec s succ
  exact ⟨fun k ↦ (f k).val.1, fun k _ ↦ (f k).property.1, fun k ↦ hsucc k (f k)⟩

private theorem Choices.square (C : Choices r V p) (hrefl : ∀ x, r x x)
    (htrans : ∀ {x y z}, r x y → r y z → r x z)
    (hsub : ∀ i k, V (i + 1) k ⊆ V i 0) (N j : ℕ) (hj : j ≤ N) :
    ∃ a : ℕ → ℕ → X, (∀ i ≥ j, ∀ k ≤ N, a i k ∈ C.entries i k) ∧
      (∀ i ≥ j, ∀ k < N, r (a i (k + 1)) (a i k)) ∧
      ∀ i ≥ j, i < N → ∀ k < N, r (a i (k + 1)) (a (i + 1) k) := by
  induction hj using Nat.decreasingInduction with
  | self =>
    exact ⟨fun i _ ↦ p i, fun i _ k _ ↦ C.constant i k, fun _ _ _ _ ↦ hrefl _,
      fun _ h h' ↦ (h'.not_ge h).elim⟩
  | of_succ j hj ih =>
    obtain ⟨a, ha, hd, hc⟩ := ih
    obtain ⟨b, hb, hbc⟩ := C.column hrefl htrans hsub j N (a (j + 1))
      (ha _ le_rfl) (hd _ le_rfl)
    refine ⟨fun i ↦ if i = j then b else a i, ?_, ?_, ?_⟩
    all_goals dsimp only
    · intro i hi
      split
      · subst i
        exact hb
      · exact ha _ (by omega)
    · intro i hi k hk
      split
      · exact (hbc k hk).1
      · exact hd i (by omega) k hk
    · intro i hi hin k hk
      rw [ite_eq_right (show i + 1 ≠ j by omega)]
      split
      · subst i
        exact (hbc k hk).2
      · exact hc i (by omega) hin k hk

/-- Finite lower covers yield decreasing columns with crossing inequalities.
The approximation at level `k + 1` in column `i` is also below the approximation
at level `k` in column `i + 1`. -/
theorem exists_grid (hrefl : ∀ x, r x x) (htrans : ∀ {x y z}, r x y → r y z → r x z)
    (hne : ∀ i, (V i 0).Nonempty) (hinc : ∀ i k, V i k ⊆ V i (k + 1))
    (hsub : ∀ i k, V (i + 1) k ⊆ V i 0)
    (hcov : ∀ i k, FiniteLowerCovers r (V i k) (V i (k + 1))) :
    ∃ a : ℕ → ℕ → X, (∀ i k, a i k ∈ V i k) ∧
      ∀ i k, r (a i (k + 1)) (a i k) ∧ r (a i (k + 1)) (a (i + 1) k) := by
  choose p hp using hne
  have hpk (i k : ℕ) : p i ∈ V i k :=
    monotone_nat_of_le_succ (hinc i) (Nat.zero_le k) (hp i)
  obtain ⟨C⟩ := choices_nonempty r V p hpk hcov
  choose f hf hd hc using fun N ↦ C.square hrefl htrans hsub N 0 (Nat.zero_le N)
  have select (i k : ℕ) : ∃ x ∈ C.entries i k, ∀ᶠ n in hyperfilter ℕ,
      f n i k = x := by
    apply (Ultrafilter.eventually_exists_mem_iff (C.finite i k)).mp
    exact ((eventually_ge_atTop k).filter_mono Nat.hyperfilter_le_atTop).mono fun n hn ↦
      ⟨_, hf n i (Nat.zero_le i) k hn, rfl⟩
  choose a ha he using select
  refine ⟨a, fun i k ↦ C.sub _ _ (ha i k), fun i k ↦ ?_⟩
  have h := (((he i (k + 1)).and (he i k)).and (he (i + 1) k)).and
    ((eventually_gt_atTop (max i k)).filter_mono Nat.hyperfilter_le_atTop)
  obtain ⟨n, ⟨⟨h₁, h₂⟩, h₃⟩, hn⟩ := h.exists
  rw [← h₁, ← h₂, ← h₃]
  exact ⟨hd n i (Nat.zero_le _) k (by omega), hc n i (Nat.zero_le _) (by omega) k (by omega)⟩

end TopologyByExample.CoherentScott
