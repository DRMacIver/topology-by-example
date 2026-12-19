/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottRows

/-!
# Reducing uncountable families to fixed roots

After passing to an unbounded subsequence, each support is a fixed
root together with a nonempty remainder above a prescribed ordinal.
The construction is stable under taking pairwise unions of supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.ScottLadder

open OrdinalCombinatorics

/-- A collection of supports. -/
abbrev Family := Set (Set I)

/-- Pairwise unions of supports. -/
def join (A B : Family) : Family := {s | ∃ x ∈ A, ∃ y ∈ B, s = x ∪ y}

/-- Families closed under unions of two supports. -/
def Additive (A : Family) : Prop := ∀ ⦃x⦄, x ∈ A → ∀ ⦃y⦄, y ∈ A → x ∪ y ∈ A

/-- An unbounded change of indices. -/
def Thin (p : I → I) : Prop := ∀ i, i ≤ p i

/-- A nonempty remainder above the index. -/
def Rest (T : Family) (r x : Set I) (i : I) : Prop :=
  ∃ t ∈ T, t.Nonempty ∧ t ⊆ Ioi i ∧ x = r ∪ t

/-- A thinning either gives a constant or a fixed root with high remainders. -/
def Reduces (A B T : Family) : Prop :=
  ∀ u : I → Set I, (∀ i, u i ∈ A) →
    (∃ r ∈ A, ∃ p : I → I, Thin p ∧ ∀ i, u (p i) = r) ∨
    ∃ r ∈ B, ∃ p : I → I, Thin p ∧ ∀ i, Rest T r (u (p i)) i

variable {A B C D T U : Family}

/-- Some value of a countable-valued map on $\omega_1$ occurs cofinally. -/
theorem repeats {α : Type} (u : I → α) (hu : (range u).Countable) :
    ∃ r ∈ range u, ∃ p : I → I, Thin p ∧ ∀ i, u (p i) = r := by
  have h : ∃ r ∈ range u, ¬(u ⁻¹' {r}).Countable := by
    by_contra! h
    have hc : (univ : Set I).Countable :=
      (hu.biUnion h).mono fun i _ ↦ mem_iUnion₂.mpr ⟨u i, mem_range_self i, rfl⟩
    obtain ⟨b, hb⟩ := exists_bound_of_countable hc
    exact lt_irrefl b (hb (mem_univ b))
  obtain ⟨r, hr, h⟩ := h
  choose p hp hl using isCofinal_of_uncountable h
  exact ⟨r, hr, p, hl, hp⟩

/-- Reduction of a countable family uses only the constant case. -/
theorem reduces_countable (ha : A.Countable) : Reduces A B T := by
  intro u hu
  obtain ⟨r, ⟨j, rfl⟩, p, hp⟩ := repeats u (ha.mono (range_subset_iff.mpr hu))
  exact Or.inl ⟨_, hu j, p, hp⟩

/-- The remainder family can always be enlarged. -/
theorem Reduces.mono (h : Reduces A B T) (ht : T ⊆ U) : Reduces A B U := by
  intro u hu
  rcases h u hu with he | ⟨r, hr, p, hp, hh⟩
  · exact Or.inl he
  refine Or.inr ⟨r, hr, p, hp, fun i ↦ ?_⟩
  obtain ⟨t, h, hn⟩ := hh i
  exact ⟨_, ht h, hn⟩

private theorem join_mem {x y : Set I} (hx : x ∈ A) (hy : y ∈ B) :
    x ∪ y ∈ join A B := ⟨_, hx, _, hy, rfl⟩

/-- Thin the first coordinate and then the second. Unless both are constant,
at least one of the two roots has been reduced. -/
theorem Reduces.join (h : Reduces A B T) (k : Reduces C D T) (ht : Additive T) :
    Reduces (join A C) (join A D ∪ join B C ∪ join B D) T := by
  intro u hu
  choose f hf g hg he using hu
  rcases h f hf with ⟨r, hr, p, hp, hfp⟩ | ⟨r, hr, p, hp, hfp⟩
  · rcases k (g ∘ p) (fun i ↦ hg _) with ⟨s, hs, q, hq, hgq⟩ | ⟨s, hs, q, hq, hgq⟩
    · refine Or.inl ⟨_, join_mem hr hs, p ∘ q, fun i ↦ (hq i).trans (hp _), fun i ↦ ?_⟩
      exact (he _).trans (congrArg₂ (· ∪ ·) (hfp _) (hgq i))
    refine Or.inr ⟨_, Or.inl (Or.inl (join_mem hr hs)), p ∘ q,
      fun i ↦ (hq i).trans (hp _), fun i ↦ ?_⟩
    obtain ⟨t, ht, hn, hl, hh⟩ := hgq i
    refine ⟨t, ht, hn, hl, (he _).trans ?_⟩
    exact (congrArg₂ (· ∪ ·) (hfp _) hh).trans (union_assoc _ _ _).symm
  rcases k (g ∘ p) (fun i ↦ hg _) with ⟨s, hs, q, hq, hgq⟩ | ⟨s, hs, q, hq, hgq⟩
  · refine Or.inr ⟨_, Or.inl (Or.inr (join_mem hr hs)), p ∘ q,
      fun i ↦ (hq i).trans (hp _), fun i ↦ ?_⟩
    obtain ⟨t, ht, hn, hl, hh⟩ := hfp (q i)
    refine ⟨t, ht, hn, hl.trans (Ioi_subset_Ioi (hq i)), (he _).trans ?_⟩
    exact (congrArg₂ (· ∪ ·) hh (hgq i)).trans (union_right_comm _ _ _)
  refine Or.inr ⟨_, Or.inr (join_mem hr hs), p ∘ q,
    fun i ↦ (hq i).trans (hp _), fun i ↦ ?_⟩
  obtain ⟨t, ht', hn, hl, hh⟩ := hfp (q i)
  obtain ⟨v, hv, -, hl', hh'⟩ := hgq i
  refine ⟨_, ht ht' hv, hn.mono subset_union_left,
    union_subset (hl.trans (Ioi_subset_Ioi (hq i))) hl', (he _).trans ?_⟩
  exact (congrArg₂ (· ∪ ·) hh hh').trans (union_union_union_comm _ _ _ _)

variable (K : ℕ → Family)

/-- Families obtained by countable unions and reductions whose remainders
belong to one fixed stage of the hierarchy. -/
inductive Built : Family → Prop
  /-- The empty family. -/
  | empty : Built ∅
  /-- Countable unions. -/
  | many {ι : Type} [Countable ι] (F : ι → Family) (hf : ∀ i, Built (F i)) : Built (⋃ i, F i)
  /-- Reduce the nonconstant part of an uncountable family. -/
  | step {A B : Family} {n : ℕ} (hp : A ⊆ ⋃ n, K n)
      (hb : Built B) (hr : Reduces A B (K n)) : Built A

variable {K}

/-- Every support in a generated family belongs to the hierarchy. -/
theorem Built.subset (h : Built K A) : A ⊆ ⋃ n, K n := by
  induction h with
  | empty => exact empty_subset _
  | step hp => exact hp
  | many F _ ih => exact iUnion_subset ih

/-- Two generated families can be united. -/
theorem Built.union (h : Built K A) (k : Built K B) : Built K (A ∪ B) := by
  let F : Bool → Family := fun i ↦ if i then B else A
  have he : A ∪ B = ⋃ i, F i := by
    ext x
    simp [F]
  rw [he]
  apply Built.many
  rintro (_ | _)
  · exact h
  exact k

/-- A countable family inside the hierarchy is generated. -/
theorem Built.small (ha : A.Countable) (hp : A ⊆ ⋃ n, K n) : Built K A :=
  .step (n := 0) hp .empty (reduces_countable ha)

private theorem join_left {ι : Type} (F : ι → Family) :
    join (⋃ i, F i) B = ⋃ i, join (F i) B := by
  ext x
  constructor
  · rintro ⟨y, hy, z, hz, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨i, join_mem hi hz⟩
  intro h
  obtain ⟨i, y, hy, z, hz, rfl⟩ := mem_iUnion.mp h
  exact join_mem (mem_iUnion.mpr ⟨i, hy⟩) hz

private theorem join_right {ι : Type} (F : ι → Family) :
    join A (⋃ i, F i) = ⋃ i, join A (F i) := by
  ext x
  constructor
  · rintro ⟨y, hy, z, hz, rfl⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz
    exact mem_iUnion.mpr ⟨i, join_mem hy hi⟩
  intro h
  obtain ⟨i, y, hy, z, hz, rfl⟩ := mem_iUnion.mp h
  exact join_mem hy (mem_iUnion.mpr ⟨i, hz⟩)

private theorem join_empty : join A ∅ = ∅ := by
  ext x
  simp [join]

private theorem empty_join : join ∅ A = ∅ := by
  ext x
  simp [join]

/-- Pairwise union preserves generation when each stage is additive. -/
theorem Built.pair (hm : Monotone K) (ha : ∀ n, Additive (K n)) (h : Built K A)
    (k : Built K B) : Built K (join A B) := by
  induction h generalizing B with
  | empty => rw [empty_join]; exact .empty
  | many F _ ih =>
    rw [join_left]
    exact .many _ (fun i ↦ ih i k)
  | @step A A' n hp ha' hr ih =>
    induction k with
    | empty => rw [join_empty]; exact .empty
    | many F _ ih' =>
      rw [join_right]
      exact .many _ ih'
    | @step B B' m hq hb' hs ih' =>
      refine .step ?_ ((ih'.union (ih (.step hq hb' hs))).union (ih hb'))
        ((hr.mono (hm (le_max_left n m))).join
          (hs.mono (hm (le_max_right n m))) (ha _))
      rintro _ ⟨x, hx, y, hy, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hp hx)
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hq hy)
      exact mem_iUnion.mpr ⟨max i j, ha _ (hm (le_max_left i j) hi) (hm (le_max_right i j) hj)⟩

/-- The root family can be enlarged. -/
theorem Reduces.roots (h : Reduces A B T) (hb : B ⊆ C) : Reduces A C T := by
  intro u hu
  rcases h u hu with h | ⟨r, hr, hh⟩
  · exact Or.inl h
  exact Or.inr ⟨_, hb hr, hh⟩

/-- Countable unions preserve reduction to a given family. -/
theorem reduces_iUnion {ι : Type} [Countable ι] {F : ι → Family}
    (hf : ∀ i, Reduces (F i) B T) : Reduces (⋃ i, F i) B T := by
  intro u hu
  choose j hj using fun i ↦ mem_iUnion.mp (hu i)
  obtain ⟨l, _, p, hp, hpl⟩ := repeats j (to_countable _)
  have hh (i) : u (p i) ∈ F l := hpl i ▸ hj (p i)
  rcases hf l (u ∘ p) hh with ⟨r, hr, q, hq, he⟩ | ⟨r, hr, q, hq, he⟩
  · exact Or.inl ⟨_, mem_iUnion.mpr ⟨_, hr⟩, p ∘ q, fun i ↦ (hq i).trans (hp _), he⟩
  exact Or.inr ⟨_, hr, p ∘ q, fun i ↦ (hq i).trans (hp _), he⟩

/-- Binary unions preserve reduction to a given family. -/
theorem Reduces.union (h : Reduces A B T) (k : Reduces C B T) : Reduces (A ∪ C) B T := by
  let F : Bool → Family := fun i ↦ if i then C else A
  have he : A ∪ C = ⋃ i, F i := by ext x; simp [F]
  rw [he]
  apply reduces_iUnion
  rintro (_ | _)
  · exact h
  exact k

/-- Unions of exactly a given number of supports. -/
def sums (A : Family) : ℕ → Family
  | 0 => {∅}
  | n+1 => join (sums A n) A

/-- Closure under finite unions, including the empty union. -/
def hull (A : Family) : Family := ⋃ n, sums A n

theorem empty_hull (A : Family) : ∅ ∈ hull A := mem_iUnion.mpr ⟨0, rfl⟩

theorem subset_hull (A : Family) : A ⊆ hull A := fun s hs ↦
  mem_iUnion.mpr ⟨1, ∅, rfl, s, hs, (empty_union _).symm⟩

theorem additive_hull (A : Family) : Additive (hull A) := by
  intro x hx y hy
  obtain ⟨i, h⟩ := mem_iUnion.mp hy
  clear hy
  induction i generalizing y with
  | zero =>
    have : y = ∅ := h
    simpa [this] using hx
  | succ i ih =>
    obtain ⟨z, hz, t, ht, rfl⟩ := h
    obtain ⟨k, hk⟩ := mem_iUnion.mp (ih hz)
    exact mem_iUnion.mpr ⟨k+1, x ∪ z, hk, t, ht, (union_assoc _ _ _).symm⟩

/-- To reduce finite unions, thin once for each factor. -/
theorem reduces_hull (h : Reduces A (hull A) (hull A)) :
    Reduces (hull A) (hull A) (hull A) := by
  apply reduces_iUnion
  intro n
  have aux {B C : Family} (hb : B ⊆ hull A) (hc : C ⊆ hull A) :
      join B C ⊆ hull A := by
    rintro _ ⟨_, hx, _, hy, rfl⟩
    exact additive_hull _ (hb hx) (hc hy)
  induction n with
  | zero => exact reduces_countable (countable_singleton _)
  | succ n ih =>
    have hn : sums A n ⊆ hull A := subset_iUnion _ _
    exact (ih.join h (additive_hull _)).roots (union_subset
      (union_subset (aux hn Subset.rfl) (aux Subset.rfl (subset_hull A)))
      (aux Subset.rfl Subset.rfl))

/-- Closure under finite unions preserves generation. -/
theorem Built.hull (hm : Monotone K) (ha : ∀ n, Additive (K n)) (h : Built K A)
    (he : ∅ ∈ K 0) : Built K (hull A) := by
  apply Built.many
  intro n
  induction n with
  | zero => exact .small (countable_singleton _) (singleton_subset_iff.mpr
      (mem_iUnion.mpr ⟨_, he⟩))
  | succ n ih => exact ih.pair hm ha h

end TopologyByExample.ScottLadder
