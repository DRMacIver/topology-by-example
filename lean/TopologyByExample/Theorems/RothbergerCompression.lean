/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AdaptiveSelections
import all TopologyByExample.Theorems.CoverGames

/-!
# Compressing finite selections to single selections

With adaptive selection, one can force the collection of a complete response
of a given finite-selection strategy in finitely many turns. Repeating this
operation simulates a full play of the finite-selection game.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames

universe u

/-- Adaptive single selections from countable covers. A choice determines
the next state and hence the next cover. -/
def Adaptive (k : Kind) (X : Type u) [TopologicalSpace X] : Prop :=
  ∀ {S : Type u} (A : S → ℕ → Set X), (∀ s, Legal k (range (A s))) →
    ∀ (s₀ : S) (T : S → ℕ → S), ∃ (s : ℕ → S) (j : ℕ → ℕ), s 0 = s₀ ∧
      (∀ n, s (n + 1) = T (s n) (j n)) ∧ Covers k (range fun n ↦ A (s n) (j n))

namespace Compression

variable {C Y : Type*}

private def Before (f : ℕ → Y) (n : ℕ) := f '' Iio n

private theorem before_eq {f g : ℕ → Y} {n : ℕ}
    (h : ∀ i < n, f i = g i) : Before f n = Before g n :=
  image_congr fun i hi ↦ h i hi

private theorem finite_before {S : Set Y} {f : ℕ → Y}
    (hf : S.Finite) (hs : S ⊆ range f) : ∃ n, S ⊆ Before f n := by
  classical
  choose! i hi using fun y (hy : y ∈ S) ↦ hs hy
  obtain ⟨b, hb⟩ := (hf.image i).bddAbove
  exact ⟨b + 1, fun y hy ↦ ⟨i y, Nat.lt_succ_of_le (hb (mem_image_of_mem i hy)), hi y hy⟩⟩

private def Finishes (D H : C → Set Y) (P : Set Y) : Prop :=
  ∃ F : (ℕ → C) → ℕ → Y,
    (∀ A B n, (∀ i ≤ n, A i = B i) → F A n = F B n) ∧
    (∀ A n, F A n ∈ D (A n)) ∧ ∀ A, ∃ n c, H c ⊆ P ∪ Before (F A) n

private theorem finishes_of_hit {D H : C → Set Y} (hd : ∀ c, (D c).Nonempty)
    {P : Set Y} (c : C) (h : H c ⊆ P) : Finishes D H P := by
  choose f hf using hd
  exact ⟨fun A n ↦ f (A n), fun _ _ n he ↦ congrArg f (he n le_rfl),
    fun A n ↦ hf _, fun A ↦ ⟨0, c, h.trans subset_union_left⟩⟩

private theorem finishes_of_step {D H : C → Set Y} {P : Set Y}
    (h : ∀ c, ∃ y ∈ D c, Finishes D H (insert y P)) : Finishes D H P := by
  choose y hy hw using h
  choose F hF hf hhit using hw
  let tail (A : ℕ → C) (i : ℕ) := A (i + 1)
  let R (A : ℕ → C) : ℕ → Y := fun i ↦ Nat.casesOn i (y (A 0)) (F (A 0) (tail A))
  refine ⟨R, fun A B n he ↦ ?_, fun A n ↦ ?_, fun A ↦ ?_⟩
  · cases n with
    | zero => exact congrArg y (he 0 le_rfl)
    | succ n =>
      change F (A 0) (tail A) n = F (B 0) (tail B) n
      rw [← he 0 (Nat.zero_le _)]
      exact hF _ _ _ _ fun i hi ↦ he _ (Nat.succ_le_succ hi)
  · cases n with
    | zero => exact hy _
    | succ n => exact hf _ (tail A) n
  obtain ⟨n, c, hc⟩ := hhit (A 0) (tail A)
  refine ⟨n + 1, c, fun u hu ↦ ?_⟩
  rcases hc hu with (rfl | h) | ⟨i, hi, rfl⟩
  · exact Or.inr ⟨0, Nat.zero_lt_succ _, rfl⟩
  · exact Or.inl h
  exact Or.inr ⟨i + 1, Nat.succ_lt_succ hi, rfl⟩

variable {X : Type u} [TopologicalSpace X] {k : Kind}

private abbrev Move (k : Kind) (X : Type u) [TopologicalSpace X] :=
  {U : Set (Set X) // Legal k U}

private theorem finishes_of_adaptive (ha : Adaptive k X) (hc : CountableSubcover k X)
    (H : Move k X → Set (Set X)) (hs : ∀ c, H c ⊆ c.val) (hf : ∀ c, (H c).Finite) :
    Finishes Subtype.val H ∅ := by
  classical
  by_contra hno
  let S := {P : Set (Set X) // ¬ Finishes Subtype.val H P}
  have step (P : S) : ∃ U : Move k X, ∀ u ∈ U.val, ¬ Finishes Subtype.val H (insert u P.val) := by
    by_contra! hn
    exact P.property (finishes_of_step hn)
  have thin (P : S) : ∃ A : ℕ → Set X, Legal k (range A) ∧
      ∀ j, ¬ Finishes Subtype.val H (insert (A j) P.val) := by
    obtain ⟨U, hu⟩ := step P
    obtain ⟨V, hv, ht, hcov⟩ := hc.out _ U.property
    obtain ⟨v, hvm⟩ := U.property.1
    obtain ⟨a, ha⟩ := (ht.insert v).exists_eq_range (insert_nonempty _ _)
    have hs : range a ⊆ U.val := ha ▸ insert_subset hvm hv
    refine ⟨a, ⟨range_nonempty _, fun u h ↦ U.property.2.1 u (hs h),
      fun h hu ↦ U.property.2.2.1 h (hs hu), ?_⟩, fun i ↦ hu _ (hs (mem_range_self i))⟩
    intro s h
    obtain ⟨u, hum, hsu⟩ := hcov s h
    exact ⟨u, ha ▸ mem_insert_of_mem _ hum, hsu⟩
  choose A hl hbad using thin
  let T (P : S) (j : ℕ) : S := ⟨insert (A P j) P.val, hbad P j⟩
  obtain ⟨p, j, -, hnext, hcov⟩ := ha A hl ⟨∅, hno⟩ T
  let f (n) := A (p n) (j n)
  have hlegal : Legal k (range f) := by
    refine ⟨range_nonempty _, ?_, ?_, hcov⟩
    · rintro _ ⟨n, rfl⟩
      exact (hl (p n)).2.1 _ (mem_range_self _)
    rintro h ⟨n, he⟩
    exact (hl (p n)).2.2.1 h ⟨j n, he⟩
  let c : Move k X := ⟨range f, hlegal⟩
  obtain ⟨n, hn⟩ := finite_before (f := f) (hf c) (hs c)
  have hmem (i n : ℕ) (hi : i < n) : f i ∈ (p n).val := by
    induction n, hi using Nat.le_induction with
    | base => rw [hnext]; exact mem_insert _ _
    | succ m _ ih => rw [hnext]; exact mem_insert_of_mem _ ih
  refine (p n).property (finishes_of_hit (fun u ↦ u.property.1) c (hn.trans ?_))
  rintro _ ⟨i, hi, rfl⟩
  exact hmem _ _ hi

private structure Block (D H : C → Set Y) where
  pick : (ℕ → C) → ℕ → Y
  agree : ∀ A B n, (∀ i ≤ n, A i = B i) → pick A n = pick B n
  legal : ∀ A n, pick A n ∈ D (A n)
  len : (ℕ → C) → ℕ
  pos : ∀ A, 0 < len A
  witness : (ℕ → C) → C
  hit : ∀ A, H (witness A) ⊆ Before (pick A) (len A)
  stop : ∀ A B, (∀ i < len A, A i = B i) → len A = len B ∧ witness A = witness B

private theorem block_of_finishes {D H : C → Set Y} [Nonempty C]
    (h : Finishes D H ∅) : Nonempty (Block D H) := by
  classical
  obtain ⟨F, hF, hf, hhit⟩ := h
  let Hit (P : Set Y) := ∃ c, H c ⊆ P
  choose! t ht using fun P (hp : Hit P) ↦ hp
  let P (A : ℕ → C) (n : ℕ) := Before (F A) n
  have hex (A : ℕ → C) : ∃ n, 0 < n ∧ Hit (P A n) := by
    obtain ⟨n, c, hc⟩ := hhit A
    rw [empty_union] at hc
    exact ⟨n + 1, Nat.zero_lt_succ _, c, hc.trans (image_mono (Iio_subset_Iio (Nat.le_succ n)))⟩
  let l (A : ℕ → C) := Nat.find (hex A)
  have spec (A) : 0 < l A ∧ Hit (P A (l A)) := Nat.find_spec (hex A)
  have same (A B n) (he : ∀ i < n, A i = B i) : P A n = P B n :=
    before_eq fun i hi ↦ hF _ _ _ fun j hj ↦ he _ (hj.trans_lt hi)
  have le (A B) (he : ∀ i < l A, A i = B i) : l B ≤ l A :=
    Nat.find_min' (hex B) ⟨(spec A).1, (same _ _ _ he) ▸ (spec A).2⟩
  refine ⟨F, hF, hf, l, fun A ↦ (spec A).1, fun A ↦ t (P A (l A)),
    fun A ↦ ht _ (spec A).2, fun A B he ↦ ?_⟩
  have hle := le A B he
  have heq := hle.antisymm (le B A fun i hi ↦ (he i (hi.trans_le hle)).symm)
  exact ⟨heq.symm, congrArg t ((same A B (l A) he).trans (congrArg (P B) heq.symm))⟩

private theorem combine [Nonempty C] (D : C → Set Y) (M : (ℕ → C) → ℕ → Set Y)
    (hm : ∀ A B n, (∀ i ≤ n, A i = B i) → M A n = M B n)
    (h : ∀ p i, Nonempty (Block D (fun c ↦ M (Function.update p i c) i))) :
    ∃ R : (ℕ → C) → ℕ → Y, (∀ A B n, (∀ i ≤ n, A i = B i) → R A n = R B n) ∧
      (∀ A n, R A n ∈ D (A n)) ∧ ∀ A, ∃ V, ⋃ i, M V i ⊆ range (R A) := by
  classical
  let B := fun p i ↦ Classical.choice (h p i)
  let tail (A : ℕ → C) (a i : ℕ) := A (a + i)
  let step (A : ℕ → C) (i : ℕ) (s : ℕ × (ℕ → C)) :=
    (s.1 + (B s.2 i).len (tail A s.1),
      Function.update s.2 i ((B s.2 i).witness (tail A s.1)))
  let state (A : ℕ → C) : ℕ → ℕ × (ℕ → C) :=
    Nat.rec (0, fun _ ↦ Classical.arbitrary C) (step A)
  let t (A : ℕ → C) (i : ℕ) := (state A i).1
  let p (A : ℕ → C) (i : ℕ) := (state A i).2
  let V (A : ℕ → C) (i : ℕ) := (B (p A i) i).witness (tail A (t A i))
  let f (A : ℕ → C) (i : ℕ) := (B (p A i) i).pick (tail A (t A i))
  have ht (A i) : t A (i + 1) = t A i + (B (p A i) i).len (tail A (t A i)) := rfl
  have hp (A i) : p A (i + 1) = Function.update (p A i) i (V A i) := rfl
  have hmono (A) : StrictMono (t A) :=
    strictMono_nat_of_lt_succ fun i ↦ by rw [ht]; exact Nat.lt_add_of_pos_right (Block.pos _ _)
  have hsame (A A' : ℕ → C) (i : ℕ) (he : ∀ j < t A i, A j = A' j) :
      t A i = t A' i ∧ p A i = p A' i := by
    induction i with
    | zero => exact ⟨rfl, rfl⟩
    | succ i ih =>
      obtain ⟨ha, hb⟩ := ih fun j hj ↦ he _ (hj.trans (hmono A (Nat.lt_succ_self i)))
      have hs := (B (p A i) i).stop (tail A (t A i)) (tail A' (t A i)) fun j hj ↦
        he _ (by rw [ht]; exact Nat.add_lt_add_left hj _)
      rw [ht, ht, hp, hp]
      unfold V
      rw [← ha, ← hb, hs.1, hs.2]
      exact ⟨rfl, rfl⟩
  have pick (A : ℕ → C) (n : ℕ) : ∃ i, t A i ≤ n ∧ n < t A (i + 1) := by
    have hex : ∃ i, n < t A (i + 1) :=
      ⟨n, (Nat.lt_succ_self n).trans_le ((hmono A).id_le (n + 1))⟩
    refine ⟨Nat.find hex, ?_, Nat.find_spec hex⟩
    cases e : Nat.find hex with
    | zero => exact Nat.zero_le _
    | succ i => exact le_of_not_gt (Nat.find_min hex (show i < Nat.find hex by omega))
  choose k hk hlt using pick
  have hk_eq (A n i) (h₁ : t A i ≤ n) (h₂ : n < t A (i + 1)) : k A n = i := by
    rcases lt_trichotomy (k A n) i with hlt' | heq | hgt
    · exact (not_lt_of_ge (((hmono A).monotone (Nat.succ_le_of_lt hlt')).trans h₁)
        (hlt A n)).elim
    · exact heq
    exact (h₂.not_ge (((hmono A).monotone (Nat.succ_le_of_lt hgt)).trans (hk A n))).elim
  let R (A : ℕ → C) (n : ℕ) := f A (k A n) (n - t A (k A n))
  refine ⟨R, fun A A' n he ↦ ?_, fun A n ↦ ?_, fun A ↦ ⟨V A, ?_⟩⟩
  · let i := k A n
    have hlo : t A i ≤ n := hk A n
    have hhi : n < t A (i + 1) := hlt A n
    obtain ⟨ht', hp'⟩ := hsame A A' i fun j hj ↦ he _ (hj.le.trans hlo)
    have hhi' : n < t A' (i + 1) := by
      by_contra! hle
      have eq := (hsame A' A (i + 1) fun j hj ↦ (he _ (hj.le.trans hle)).symm).1
      exact hhi.not_ge (eq ▸ hle)
    have heq := hk_eq A' n i (ht' ▸ hlo) hhi'
    change f A i (n - t A i) = f A' _ _
    unfold f
    rw [heq, ← ht', ← hp']
    exact Block.agree _ _ _ _ fun j hj ↦ he _ (show t A i + j ≤ n by omega)
  · have hu := (B (p A (k A n)) (k A n)).legal
      (tail A (t A (k A n))) (n - t A (k A n))
    simpa only [tail, Nat.add_sub_of_le (hk A n)] using hu
  intro y hy
  obtain ⟨i, hi⟩ := mem_iUnion.mp hy
  have he (j i : ℕ) (hj : j ≤ i) : V A j = p A (i + 1) j := by
    induction i, hj using Nat.le_induction with
    | base => rw [hp, Function.update_self]
    | succ i hji ih =>
      rw [hp A (i + 1), Function.update_of_ne (Nat.ne_of_lt (Nat.lt_succ_of_le hji))]
      exact ih
  rw [hm _ _ i (fun j hj ↦ he j i hj)] at hi
  obtain ⟨j, hj, hyj⟩ := (B (p A i) i).hit (tail A (t A i)) hi
  have hnext : t A i + j < t A (i + 1) := by
    rw [ht]
    exact Nat.add_lt_add_left hj _
  refine ⟨t A i + j, ?_⟩
  unfold R
  rw [hk_eq _ _ _ (Nat.le_add_right _ _) hnext, Nat.add_sub_cancel_left]
  exact hyj

end Compression

open Compression

variable {X : Type u} [TopologicalSpace X] {k : Kind}

/-- A winning finite-selection strategy together with adaptive single selections
gives a winning strategy making a single selection at each turn. -/
theorem strategic_one_of_adaptive (hw : Wins k .fin .history X) (ha : Adaptive k X) :
    Wins k .one .history X := by
  classical
  rcases isEmpty_or_nonempty (Move k X) with he | he
  · exact ⟨fun _ _ ↦ ∅, fun _ _ _ _ ↦ rfl, fun U hu ↦
      isEmptyElim (α := Move k X) ⟨U 0, hu 0⟩⟩
  obtain ⟨F, hF, hf⟩ := hw.out
  let M (p : ℕ → Move k X) := F (fun n ↦ (p n).val)
  have hm (p q i) (h : ∀ j ≤ i, p j = q j) : M p i = M q i :=
    hF _ _ _ fun j hj ↦ congrArg Subtype.val (h j hj)
  have blocks (p : ℕ → Move k X) (i : ℕ) :
      Nonempty (Block Subtype.val (fun c ↦ M (Function.update p i c) i)) := by
    refine block_of_finishes (finishes_of_adaptive ha hw.selection.countable _ ?_ ?_)
    · intro c
      have h := ((hf (fun n ↦ (Function.update p i c n).val)
        (fun n ↦ (Function.update p i c n).property)).1 i).1
      rwa [Function.update_self] at h
    intro c
    exact ((hf (fun n ↦ (Function.update p i c n).val)
      (fun n ↦ (Function.update p i c n).property)).1 i).2
  obtain ⟨R, hr, hrleg, hplay⟩ := combine Subtype.val M hm blocks
  let normalize (U : Set (Set X)) : Move k X :=
    if h : Legal k U then ⟨U, h⟩ else Classical.arbitrary _
  refine ⟨fun A n ↦ {R (normalize ∘ A) n}, fun A B n heq ↦
    congrArg singleton (hr _ _ n fun i hi ↦ congrArg normalize (heq i hi)),
    fun A hA ↦ ⟨fun n ↦ ?_, ?_⟩⟩
  · refine ⟨singleton_subset_iff.mpr ?_, _, rfl⟩
    have h := hrleg (normalize ∘ A) n
    simpa only [Function.comp_apply, normalize, dite_eq_left (hA n)] using h
  obtain ⟨p, hp⟩ := hplay (normalize ∘ A)
  intro s hs
  obtain ⟨u, hu, hsu⟩ := (hf (fun n ↦ (p n).val) (fun n ↦ (p n).property)).2 s hs
  obtain ⟨i, rfl⟩ := hp hu
  exact ⟨_, mem_iUnion.mpr ⟨i, rfl⟩, hsu⟩

end TopologyByExample.CoverGames
