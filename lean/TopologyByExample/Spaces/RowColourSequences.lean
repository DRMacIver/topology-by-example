/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottCliqueOrder
public import Mathlib.Data.Set.Card
public import Mathlib.Order.OrderIsoNat

/-!
# Selecting labels with compatible colour requirements

Each label is presented with a finite set of tests at each stage. We choose
one distinct label per stage so that whenever a test is requested twice it
takes the same value at both labels. An infinite subsequence then orders
the labels monotonically for both a well-order and lexicographic order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.RowColour

open ScottClique

/-- A colour assigns a natural number to each binary sequence. -/
abbrev Colour := Branch → ℕ

private theorem large_fibre {s : Set Branch} (h : ¬s.Countable) (c : Colour) :
    ∃ k, ¬{i ∈ s | c i = k}.Countable := by
  by_contra! hf
  apply h
  apply (countable_iUnion (t := fun k ↦ {i ∈ s | c i = k}) hf).mono
  intro i hi
  exact mem_iUnion.mpr ⟨c i, hi, rfl⟩

private abbrev Large := {s : Set Branch // ¬s.Countable}

private def Thin (f : Branch → Set Colour) (s : Set Branch) (r : Set Colour) : Prop :=
  (∀ c ∈ r, ∀ i ∈ s, ∀ j ∈ s, c i = c j) ∧
  ∀ c ∉ r, {i ∈ s | c ∈ f i}.Countable

private theorem thin_bounded (d : ℕ) (s : Large) (f : Branch → Set Colour)
    (hf : ∀ i, (f i).Finite) (hd : ∀ i ∈ s.val, (f i).ncard ≤ d) :
    ∃ t : Large, t.val ⊆ s.val ∧ ∃ r : Set Colour, r.Finite ∧ Thin f t.val r := by
  induction d generalizing s f with
  | zero =>
    refine ⟨s, subset_rfl, ∅, finite_empty, fun _ hc ↦ False.elim hc, fun c _ ↦ ?_⟩
    apply countable_empty.mono
    exact fun i hi ↦ (Nat.not_lt_zero _ <|
      (ncard_sdiff_singleton_lt_of_mem hi.2 (hf i)).trans_le (hd i hi.1)).elim
  | succ d ih =>
    by_cases h : ∀ c, {i ∈ s.val | c ∈ f i}.Countable
    · exact ⟨s, subset_rfl, ∅, finite_empty, fun _ hc ↦ False.elim hc, fun c _ ↦ h c⟩
    push Not at h
    obtain ⟨c, hc⟩ := h
    obtain ⟨k, hk⟩ := large_fibre hc c
    let u : Large := ⟨_, hk⟩
    obtain ⟨t, ht, r, hr, he, hrest⟩ := ih u (fun i ↦ f i \ {c})
      (fun i ↦ (hf i).sdiff) (fun i hi ↦ Nat.le_of_lt_succ <|
        (ncard_sdiff_singleton_lt_of_mem hi.1.2 (hf i)).trans_le (hd i hi.1.1))
    refine ⟨t, fun i hi ↦ (ht hi).1.1, insert c r, hr.insert c, ?_, ?_⟩
    · rintro b (rfl | hb) i hi j hj
      · exact (ht hi).2.trans (ht hj).2.symm
      · exact he b hb i hi j hj
    · intro b hb
      apply (hrest b fun h ↦ hb (mem_insert_of_mem _ h)).mono
      intro i hi
      exact ⟨hi.1, hi.2, fun h ↦ hb (Or.inl h)⟩

private theorem thin (s : Large) (f : Branch → Set Colour) (hf : ∀ i, (f i).Finite) :
    ∃ t : Large, t.val ⊆ s.val ∧ ∃ r : Set Colour, r.Finite ∧ Thin f t.val r := by
  obtain ⟨d, hd⟩ := large_fibre s.property (fun i ↦ (f i).ncard)
  obtain ⟨t, ht, hr⟩ := thin_bounded d ⟨_, hd⟩ f hf (fun _ hi ↦ hi.2.le)
  exact ⟨t, fun _ hi ↦ (ht hi).1, hr⟩

private theorem thin_all (f : ℕ → Branch → Set Colour) (hf : ∀ n i, (f n i).Finite) :
    ∃ (A : ℕ → Large) (R : ℕ → Set Colour), Antitone (fun n ↦ (A n).val) ∧
      (∀ n, (R n).Finite) ∧ ∀ n, Thin (f n) (A n).val (R n) := by
  have hu : ¬(univ : Set Branch).Countable := by
    rw [not_countable_univ_iff, uncountable_iff_forall_not_surjective]
    intro g hg
    obtain ⟨n, hn⟩ := hg (fun n ↦ !(g n n))
    have he : g n n = !(g n n) := congrFun hn n
    cases h : g n n <;> simp [h] at he
  choose t ht r hr he using fun (n : ℕ) (s : Large) ↦ thin s (f n) (hf n)
  let A : ℕ → Large := Nat.rec ⟨univ, hu⟩ t
  refine ⟨fun n ↦ A (n+1), fun n ↦ r n (A n), ?_, fun n ↦ hr n (A n), fun n ↦ he n (A n)⟩
  exact antitone_nat_of_succ_le fun n ↦ ht (n+1) (A (n+1))

private abbrev Small := {s : Set Branch // s.Countable}

private theorem compatible (f : ℕ → Branch → Set Colour) (hf : ∀ n i, (f n i).Finite) :
    ∃ b : ℕ → Branch, Function.Injective b ∧
      ∀ m n c, c ∈ f m (b m) → c ∈ f n (b n) → c (b m) = c (b n) := by
  obtain ⟨A, R, hA, hR, h⟩ := thin_all f hf
  let root := ⋃ n, R n
  have hr : root.Countable := countable_iUnion fun n ↦ (hR n).countable
  let bad (c : Colour) := ⋃ n, {i ∈ (A n).val | c ∈ f n i ∧ c ∉ R n}
  have hb (c) : (bad c).Countable := by
    apply countable_iUnion
    intro n
    by_cases hc : c ∈ R n
    · exact countable_empty.mono fun _ hi ↦ (hi.2.2 hc).elim
    · apply ((h n).2 c hc).mono
      exact fun _ hi ↦ ⟨hi.1, hi.2.1⟩
  have step (n : ℕ) (s : Small) :
      ∃ i ∈ (A n).val, i ∉ s.val ∧ ∃ t : Small, s.val ⊆ t.val ∧
        ∀ m ≥ n, ∀ j ∈ (A m).val, j ∉ t.val →
          i ≠ j ∧ ∀ c ∈ f n i, c ∈ f m j → c i = c j := by
    have hc := s.property.union (hr.biUnion fun c _ ↦ hb c)
    obtain ⟨i, hi, hi'⟩ := sdiff_nonempty.mpr fun e ↦ (A n).property (hc.mono e)
    have ht := (s.property.insert i).union ((hf n i).countable.biUnion fun c _ ↦ hb c)
    refine ⟨i, hi, fun e ↦ hi' (Or.inl e), ⟨_, ht⟩, ?_, ?_⟩
    · exact fun j hj ↦ Or.inl (mem_insert_of_mem _ hj)
    · intro m hm j hj hj'
      refine ⟨fun he ↦ hj' (Or.inl (Or.inl he.symm)), fun c hci hcj ↦ ?_⟩
      have hcm : c ∈ R m := by
        by_contra hn
        exact hj' (Or.inr (mem_iUnion₂.mpr ⟨c, hci, mem_iUnion.mpr ⟨m, hj, hcj, hn⟩⟩))
      have hcn : c ∈ R n := by
        by_contra hn
        exact hi' (Or.inr (mem_iUnion₂.mpr ⟨c, mem_iUnion.mpr ⟨m, hcm⟩,
          mem_iUnion.mpr ⟨n, hi, hci, hn⟩⟩))
      exact (h n).1 c hcn i hi j (hA hm hj)
  choose i hi hi' t ht hstep using step
  let s : ℕ → Small := Nat.rec ⟨∅, countable_empty⟩ t
  have hs : Monotone fun n ↦ (s n).val := monotone_nat_of_le_succ fun n ↦ ht n (s n)
  let b (n : ℕ) := i n (s n)
  have hlt {m n : ℕ} (hmn : m < n) :
      b m ≠ b n ∧ ∀ c ∈ f m (b m), c ∈ f n (b n) → c (b m) = c (b n) :=
    hstep m (s m) n hmn.le _ (hi n (s n)) fun e ↦ hi' n (s n) (hs hmn e)
  refine ⟨b, ?_, ?_⟩
  · intro m n he
    exact le_antisymm (le_of_not_gt fun h ↦ (hlt h).1 he.symm) (le_of_not_gt fun h ↦ (hlt h).1 he)
  · intro m n c hm hn
    rcases lt_trichotomy m n with h | rfl | h
    · exact (hlt h).2 c hm hn
    · rfl
    · exact ((hlt h).2 c hn hm).symm

/-- Along the well-order, the labels increase or decrease lexicographically. -/
def Sorted (s : Set Branch) : Prop :=
  Clique s ∨ ∀ i ∈ s, ∀ j ∈ s, WellOrderingRel i j → ¬toLex i < toLex j

theorem Sorted.mono {s t : Set Branch} (h : Sorted s) (ht : t ⊆ s) : Sorted t :=
  h.imp (fun e ↦ e.mono ht) (fun e i hi j hj ↦ e i (ht hi) j (ht hj))

theorem Sorted.countable {s : Set Branch} (h : Sorted s) : s.Countable := by
  rcases h with h | h
  · exact h.countable
  by_contra hn
  obtain ⟨t, ht, hc, hi⟩ := infinite_clique hn
  apply hi
  suffices t.Subsingleton from this.finite
  intro i hi j hj
  rcases trichotomous_of WellOrderingRel i j with hij | he | hji
  · exact (h i (ht hi) j (ht hj) hij (hc i hi j hj hij)).elim
  · exact he
  · exact (h j (ht hj) i (ht hi) hji (hc j hj i hi hji)).elim

theorem sorted_of_finite {s : Set Branch} (h : ∀ t ⊆ s, t.Finite → Sorted t) :
    Sorted s := by
  apply or_iff_not_imp_left.mpr
  intro hn
  unfold Clique at hn
  push Not at hn
  obtain ⟨i, hi, j, hj, hij, he⟩ := hn
  intro k hk l hl hkl hlt
  have hs : {i, j, k, l} ⊆ s :=
    insert_subset hi (insert_subset hj (insert_subset hk (singleton_subset_iff.mpr hl)))
  rcases h _ hs (toFinite _) with hc | hc
  · exact he (hc i (by simp) j (by simp) hij)
  · exact hc k (by simp) l (by simp) hkl hlt

private theorem sorted_subsequence (b : ℕ → Branch) (hb : Function.Injective b) :
    ∃ g : ℕ ↪o ℕ, Sorted (range (b ∘ g)) := by
  obtain ⟨u, hu⟩ := exists_increasing_or_nonincreasing_subseq WellOrderingRel b
  have hlu : ∀ m n, m < n → WellOrderingRel (b (u m)) (b (u n)) := by
    rcases hu with h | h
    · exact h
    obtain ⟨i, ⟨m, rfl⟩, hm⟩ := WellFounded.isWellOrder_iff_exists_not_lt_and_eq_or_gt.mp
      (WellOrderingRel.isWellOrder (α := Branch)) (range (b ∘ u)) (range_nonempty _)
    exact (h m (m+1) (Nat.lt_succ_self m) <| (hm _ (mem_range_self (m+1))).2.resolve_left
      fun e ↦ (Nat.lt_succ_self m).ne ((hb.comp u.injective) e)).elim
  obtain ⟨v, hv⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) (toLex ∘ b ∘ u)
  have hlt (m n : ℕ) (h : WellOrderingRel (b (u (v m))) (b (u (v n)))) : m < n := by
    rcases lt_trichotomy m n with he | rfl | he
    · exact he
    · exact (irrefl _ h).elim
    · exact (asymm h (hlu _ _ (v.strictMono he))).elim
  refine ⟨v.trans u, ?_⟩
  rcases hv with h | h
  · left
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ he
    exact h m n (hlt m n he)
  · right
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ he
    exact h m n (hlt m n he)

/-- Along a subsequence of stages choose distinct labels, ordered in either
direction, at which all shared colour requirements agree. -/
theorem select (f : ℕ → Branch → Set Colour) (hf : ∀ n i, (f n i).Finite) :
    ∃ (b : ℕ → Branch) (g : ℕ ↪o ℕ), Function.Injective b ∧ Sorted (range b) ∧
      ∀ m n c, c ∈ f (g m) (b m) → c ∈ f (g n) (b n) → c (b m) = c (b n) := by
  obtain ⟨b, hb, he⟩ := compatible f hf
  obtain ⟨g, hg⟩ := sorted_subsequence b hb
  exact ⟨b ∘ g, g, hb.comp g.injective, hg, fun m n ↦ he (g m) (g n)⟩

end TopologyByExample.RowColour
