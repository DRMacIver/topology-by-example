/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredStage

/-!
# Adding a support above a countable family

We require the new support to avoid one member of each of countably many
families. At each step we choose a set missing all supports considered so
far and a fresh point missing all chosen sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.TowerFan

open Coloured

/-- A sequence of omissions meets a support only finitely at each position.
Some position avoids both the support and any prescribed finite set. -/
def Fits (s : ℕ → Set I) (A : Set I) : Prop :=
  (∀ n, (A ∩ s n).Finite) ∧
    ∀ E : Set I, E.Finite → ∃ n, Disjoint (s n) (A ∪ E)

/-- One support and one sequence of omissions, all countable. -/
structure Row where
  /-- The new support. -/
  a : Set I
  /-- The sequence of omissions to preserve. -/
  s : ℕ → Set I
  /-- The support is countable. -/
  small : a.Countable
  /-- The omissions are countable. -/
  count : ∀ n, (s n).Countable

private theorem fuse {ι κ : Type} [Countable ι] [Countable κ] [Nonempty κ]
    (A : ι → Set I) (ha : ∀ i, (A i).Countable)
    (U : κ → Set (Set I)) (B : Set I)
    (hb : ∀ F : Finset ι, ∀ E : Set I, E.Finite → ∀ k, ∃ s ∈ U k,
      Disjoint s (parts A F ∪ E) ∧ (B ∩ s).Finite ∧ ∀ i, (A i ∩ s).Finite)
    (hi : B.Infinite) :
    ∃ D : Set I, D.Countable ∧ (D ∩ B).Infinite ∧
      (∀ i, (A i \ D).Finite) ∧ ∀ k, ∃ s ∈ U k, Disjoint s D := by
  classical
  obtain ⟨f, hf⟩ := exists_surjective_nat (Finset ι)
  obtain ⟨g, hg⟩ := exists_surjective_nat κ
  let F (n : ℕ) := (Finset.range (n+1)).biUnion f
  let H (n : ℕ) := parts A (F n)
  have hmon : Monotone H := by
    intro n m h x hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    obtain ⟨j, hj, hji⟩ := Finset.mem_biUnion.mp hi
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_biUnion.mpr
      ⟨j, Finset.range_mono (Nat.succ_le_succ h) hj, hji⟩, hxi⟩
  let State := {p : Finset I × Set I // (B ∩ p.2).Finite ∧ ∀ i, (A i ∩ p.2).Finite}
  have step (n : ℕ) (p : State) : ∃ q : State, p.val.1 ⊆ q.val.1 ∧
      p.val.1.card < q.val.1.card ∧ p.val.2 ⊆ q.val.2 ∧
      (↑q.val.1 : Set I) ⊆ (↑p.val.1 : Set I) ∪ (B \ q.val.2) ∧
      ∃ s ∈ U (g n), s ⊆ q.val.2 ∧ Disjoint s (H n ∪ ↑p.val.1) := by
    obtain ⟨s, hs, hd, hb', ha'⟩ := hb (F n) _ p.val.1.finite_toSet (g n)
    have hbs : (B ∩ (p.val.2 ∪ s)).Finite := by
      rw [inter_union_distrib_left]
      exact p.property.1.union hb'
    obtain ⟨x, ⟨hx, hx'⟩, hn⟩ := ((hi.sdiff hbs).sdiff p.val.1.finite_toSet).nonempty
    refine ⟨⟨(insert x p.val.1, p.val.2 ∪ s), hbs, fun i ↦ ?_⟩,
      Finset.subset_insert _ _, ?_, subset_union_left, ?_, s, hs, subset_union_right, hd⟩
    · change (A i ∩ (p.val.2 ∪ s)).Finite
      rw [inter_union_distrib_left]
      exact (p.property.2 i).union (ha' i)
    · change p.val.1.card < (insert x p.val.1).card
      rw [Finset.card_insert_of_notMem hn]
      exact Nat.lt_succ_self _
    · intro y hy
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact Or.inr ⟨hx, fun h ↦ hx' ⟨hx, h⟩⟩
      exact Or.inl hy
  choose next hnext using step
  let p (n : ℕ) := Nat.rec (motive := fun _ ↦ State) ⟨(∅, ∅), by simp⟩ next n
  let X (n : ℕ) := (p n).val.1
  let Y (n : ℕ) := (p n).val.2
  have monoX : Monotone X := monotone_nat_of_le_succ fun n ↦ (hnext n (p n)).1
  have monoY : Monotone Y := monotone_nat_of_le_succ fun n ↦ (hnext n (p n)).2.2.1
  have card : StrictMono fun n ↦ (X n).card :=
    strictMono_nat_of_lt_succ fun n ↦ (hnext n (p n)).2.1
  have add (n : ℕ) : (↑(X (n+1)) : Set I) ⊆ ↑(X n) ∪ (B \ Y (n+1)) :=
    (hnext n (p n)).2.2.2.1
  have hX (n : ℕ) : (↑(X n) : Set I) ⊆ B := by
    induction n with
    | zero => simp [X, p]
    | succ n ih => exact (add n).trans (union_subset ih sdiff_subset)
  let D := ⋃ n, (↑(X n) : Set I) ∪ (H n \ Y (n+1))
  have sub (n : ℕ) : (↑(X n) : Set I) ⊆ D := fun _ h ↦ mem_iUnion.mpr ⟨n, Or.inl h⟩
  refine ⟨D, countable_iUnion fun n ↦ (X n).countable_toSet.union
    (((F n).countable_toSet.biUnion fun i _ ↦ ha i).mono sdiff_subset), ?_, ?_, ?_⟩
  · intro hfin
    let n := hfin.toFinset.card + 1
    have hle : X n ⊆ hfin.toFinset := fun _ hx ↦ hfin.mem_toFinset.mpr ⟨sub n hx, hX n hx⟩
    exact (Nat.lt_succ_self _).not_ge ((card.id_le n).trans (Finset.card_le_card hle))
  · intro i
    obtain ⟨n, hn⟩ := hf {i}
    have hmem : i ∈ F n := Finset.mem_biUnion.mpr ⟨n, Finset.mem_range.mpr
      (Nat.lt_succ_self _), by simp [hn]⟩
    refine ((p (n+1)).property.2 i).subset fun x hx ↦ ⟨hx.1, ?_⟩
    exact by_contra fun hy ↦ hx.2 (mem_iUnion.mpr ⟨n, Or.inr
      ⟨mem_iUnion₂.mpr ⟨i, hmem, hx.1⟩, hy⟩⟩)
  · intro k
    obtain ⟨n, rfl⟩ := hg k
    obtain ⟨s, hs, hsy, hd⟩ := (hnext n (p n)).2.2.2.2
    change s ⊆ Y (n+1) at hsy
    refine ⟨s, hs, disjoint_left.mpr fun x hx hxd ↦ ?_⟩
    have miss : x ∉ H n ∪ (↑(X n) : Set I) := disjoint_left.mp hd hx
    obtain ⟨m, hm | hm⟩ := mem_iUnion.mp hxd
    · induction m with
      | zero => exact Finset.notMem_empty _ hm
      | succ m ih =>
        rcases le_or_gt (m+1) n with h | h
        · exact miss (Or.inr (monoX h hm))
        rcases add m hm with he | he
        · exact ih he
        exact he.2 (monoY h (hsy hx))
    rcases le_total m n with h | h
    · exact miss (Or.inl (hmon h hm.1))
    exact hm.2 (monoY (Nat.succ_le_succ h) (hsy hx))

/-- Enlarging a support by finitely many points preserves the choice condition,
as does passing to a smaller support. -/
theorem Fits.mono {s : ℕ → Set I} {A H : Set I} (h : Fits s A)
    (hf : (H \ A).Finite) : Fits s H := by
  constructor
  · intro n
    refine (hf.union (h.1 n)).subset fun x hx ↦ ?_
    by_cases ha : x ∈ A
    · exact Or.inr ⟨ha, hx.2⟩
    exact Or.inl ⟨hx.1, ha⟩
  intro E he
  obtain ⟨n, hn⟩ := h.2 _ (hf.union he)
  refine ⟨n, hn.mono_right (union_subset ?_ (subset_union_right.trans subset_union_right))⟩
  intro x hx
  by_cases ha : x ∈ A
  · exact Or.inl ha
  exact Or.inr (Or.inl ⟨hx, ha⟩)

/-- A common upper bound modulo finite sets, preserving the given choices and
meeting an infinite reservoir infinitely often. -/
theorem extend {ι κ : Type} [Countable ι] [Countable κ] [Nonempty κ]
    (A : ι → Set I) (ha : ∀ i, (A i).Countable)
    (S : κ → ℕ → Set I) (hs : ∀ k n, (S k n).Countable)
    (h : ∀ k F, Fits (S k) (parts A F)) {B : Set I} (hi : B.Infinite)
    (hb : ∀ k n, (B ∩ S k n).Finite) :
    ∃ D : Set I, D.Countable ∧ (D ∩ B).Infinite ∧
      (∀ i, (A i \ D).Finite) ∧ ∀ k, Fits (S k) D := by
  classical
  let T (k : κ) := ⋃ n, S k n
  let C (k : κ) := {E : Set I | E.Finite ∧ E ⊆ T k}
  have hc (k : κ) : Countable (C k) :=
    (countable_ofPred_finite_subset (countable_iUnion (hs k))).to_subtype
  let Task := (κ × ℕ) ⊕ (Σ k, ↥(C k))
  have : Nonempty Task := ⟨.inl (Classical.arbitrary κ, 0)⟩
  let U : Task → Set (Set I)
    | .inl (k, n) => {s | s ⊆ S k n ∧ (S k n \ s).Finite}
    | .inr ⟨k, e⟩ => {s | ∃ n, S k n = s ∧ Disjoint s e.val}
  have aux (i : ι) (k : κ) (n : ℕ) : (A i ∩ S k n).Finite :=
    ((h k {i}).1 n).subset fun _ hx ↦
      ⟨mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, hx.1⟩, hx.2⟩
  have step (F : Finset ι) (E : Set I) (he : E.Finite) (q : Task) :
      ∃ s ∈ U q, Disjoint s (parts A F ∪ E) ∧ (B ∩ s).Finite ∧
        ∀ i, (A i ∩ s).Finite := by
    rcases q with ⟨k, n⟩ | ⟨k, e⟩
    · let s := S k n \ (parts A F ∪ E)
      have sub : s ⊆ S k n := sdiff_subset
      refine ⟨s, ⟨sub, ?_⟩, disjoint_sdiff_left, (hb k n).subset
        (inter_subset_inter Subset.rfl sub), fun i ↦ (aux i k n).subset
        (inter_subset_inter Subset.rfl sub)⟩
      refine (((h k F).1 n).union he).subset fun x hx ↦ ?_
      by_cases hp : x ∈ parts A F
      · exact Or.inl ⟨hp, hx.1⟩
      exact Or.inr (by_contra fun hn ↦ hx.2 ⟨hx.1, fun hh ↦ hn (hh.resolve_left hp)⟩)
    obtain ⟨n, hn⟩ := (h k F).2 _ (he.union e.property.1)
    exact ⟨_, ⟨n, rfl, hn.mono_right (subset_union_right.trans subset_union_right)⟩,
      hn.mono_right (union_subset_union_right _ subset_union_left), hb k n, fun i ↦ aux i k n⟩
  obtain ⟨D, hd, hm, hi, hu⟩ := fuse A ha U B step hi
  refine ⟨D, hd, hm, hi, fun k ↦ ⟨fun n ↦ ?_, fun E he ↦ ?_⟩⟩
  · obtain ⟨s, ⟨_, hf⟩, hsd⟩ := hu (.inl (k, n))
    exact hf.subset fun _ hx ↦ ⟨hx.2, disjoint_left.mp hsd.symm hx.1⟩
  · let e : C k := ⟨E ∩ T k, he.subset inter_subset_left, inter_subset_right⟩
    obtain ⟨_, ⟨n, rfl, hse⟩, hsd⟩ := hu (.inr ⟨k, e⟩)
    refine ⟨n, disjoint_union_right.mpr ⟨hsd, disjoint_left.mpr fun x hx hxe ↦ ?_⟩⟩
    exact disjoint_left.mp hse hx ⟨hxe, mem_iUnion.mpr ⟨n, hx⟩⟩

end TopologyByExample.TowerFan
