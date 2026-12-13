/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0284.Core
public import TopologyByExample.OpenProblems.Solutions.TbeOp0284.Hall

/-!
# Compact sets avoiding disjoint forbidden words

We use the block idea of Rosłanowski and Shelah, *Norms on possibilities II*,
§§3–4, in a direct construction for permutations and translations. A finite
stem may be enlarged by settling all blocks that meet a prescribed finite set.
Two conditions with the same stem and no singleton blocks can be combined
by retaining disjoint halves of their respective blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0284

/-- Agreement on a finite stem, and avoidance of one word per disjoint finite block.
The index type allows sum types when merging and subtypes when strengthening. -/
structure Pattern where
  /-- The coordinates decided outright. -/
  stem : Finset ℕ
  /-- Prescribed bits on the stem. -/
  bits : X
  /-- Indices of the blocks. -/
  I : Type
  /-- The coordinates used by a block. -/
  block : I → Finset ℕ
  /-- The forbidden word, read only on its own block. -/
  word : I → X
  /-- Each block has at least one bit. -/
  pos : ∀ i, (block i).Nonempty
  /-- No coordinate is used twice. -/
  sep : Pairwise (fun i j ↦ Disjoint (block i) (block j))
  /-- Decided bits are outside the blocks. -/
  free : ∀ i, Disjoint stem (block i)
  /-- There are only finitely many blocks of any bounded size. -/
  grow : ∀ n, {i | (block i).card ≤ n}.Finite

namespace Pattern

/-- The closed set specified by a pattern. -/
def body (p : Pattern) : Set X :=
  {x | (∀ k ∈ p.stem, x k = p.bits k) ∧ ∀ i, ∃ k ∈ p.block i, x k ≠ p.word i k}

/-- The order only uses the sets represented. -/
instance : Preorder Pattern where
  le p q := q.body ⊆ p.body
  le_refl _ := subset_rfl
  le_trans _ _ _ h k := k.trans h

/-- The condition imposing no requirements. -/
instance : Nonempty Pattern :=
  ⟨⟨∅, fun _ ↦ false, Empty, Empty.elim, Empty.elim, nofun, fun i ↦ i.elim,
    nofun, fun _ ↦ toFinite _⟩⟩

variable (p : Pattern)

/-- A point of the condition simultaneously differing from every word in every bit. -/
private theorem opposite : ∃ x : X, (∀ k ∈ p.stem, x k = p.bits k) ∧
    ∀ i, ∀ k ∈ p.block i, x k ≠ p.word i k := by
  classical
  let x (k : ℕ) := if h : ∃ i, k ∈ p.block i then !(p.word h.choose k) else p.bits k
  refine ⟨x, ?_, ?_⟩
  · intro k hk
    have h : ¬∃ i, k ∈ p.block i :=
      fun ⟨i, hi⟩ ↦ Finset.disjoint_left.1 (p.free i) hk hi
    simp [x, h]
  · intro i k hk
    have h : ∃ j, k ∈ p.block j := ⟨i, hk⟩
    have he : h.choose = i := by
      by_contra hne
      exact Finset.disjoint_left.1 (p.sep hne) h.choose_spec hk
    simp [x, h, he]

/-- Every pattern represents a nonempty set. -/
theorem ne : p.body.Nonempty := by
  obtain ⟨x, hx, h⟩ := p.opposite
  refine ⟨x, hx, fun i ↦ ?_⟩
  obtain ⟨k, hk⟩ := p.pos i
  exact ⟨k, hk, h i k hk⟩

/-- Each individual requirement is clopen. -/
theorem closed : IsClosed p.body := by
  have he : p.body =
      (⋂ k ∈ p.stem, {x : X | x k = p.bits k}) ∩
        ⋂ i, ⋃ k ∈ p.block i, {x : X | x k ≠ p.word i k} := by
    ext x
    simp [body]
  rw [he]
  refine IsClosed.inter (isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦ ?_)
    (isClosed_iInter fun i ↦ isClosed_biUnion_finset fun k _ ↦ ?_)
  · exact (isClopen_discrete {p.bits k}).isClosed.preimage
      (continuous_apply (A := fun _ : ℕ ↦ Bool) k)
  · exact (isClopen_discrete {p.word i k}ᶜ).isClosed.preimage
      (continuous_apply (A := fun _ : ℕ ↦ Bool) k)

/-- Only finitely many blocks touch any prescribed finite set. -/
theorem touched (s : Finset ℕ) : {i | ¬Disjoint s (p.block i)}.Finite := by
  classical
  have one (k : ℕ) : {i | k ∈ p.block i}.Subsingleton := by
    intro i hi j hj
    by_contra hn
    exact Finset.disjoint_left.1 (p.sep hn) hi hj
  refine (s.finite_toSet.biUnion fun k _ ↦ (one k).finite).subset ?_
  intro i hi
  by_contra hn
  exact hi (Finset.disjoint_left.2 fun k hk h ↦ hn (mem_iUnion₂.2 ⟨k, hk, h⟩))

/-- A finite restriction can be imposed by deciding entire touched blocks. -/
theorem restrict {x : X} (hx : x ∈ p.body) (s : Finset ℕ) :
    ∃ q, p ≤ q ∧ s ⊆ q.stem ∧ (∀ k ∈ s, q.bits k = x k) ∧
      ∀ j, ∃ i, q.block j = p.block i := by
  classical
  let t := (p.touched s).toFinset
  let stem := p.stem ∪ s ∪ t.biUnion p.block
  let J := {i // Disjoint s (p.block i)}
  have free (j : J) : Disjoint stem (p.block j.val) := by
    apply Finset.disjoint_left.2
    intro k hk hk'
    rcases Finset.mem_union.1 hk with h | h
    · rcases Finset.mem_union.1 h with h | h
      · exact Finset.disjoint_left.1 (p.free _) h hk'
      · exact Finset.disjoint_left.1 j.property h hk'
    · obtain ⟨i, hi, hki⟩ := Finset.mem_biUnion.1 h
      have hn : i ≠ j.val := by
        intro he
        exact ((p.touched s).mem_toFinset.1 hi) (he.symm ▸ j.property)
      exact Finset.disjoint_left.1 (p.sep hn) hki hk'
  let q : Pattern :=
    { stem := stem
      bits := x
      I := J
      block := fun j ↦ p.block j.val
      word := fun j ↦ p.word j.val
      pos := fun j ↦ p.pos j.val
      sep := fun _ _ h ↦ p.sep (mt Subtype.ext h)
      free := free
      grow := fun n ↦ (p.grow n).preimage Subtype.val_injective.injOn }
  refine ⟨q, ?_, fun k hk ↦ Finset.mem_union.2 (Or.inl (Finset.mem_union.2 (Or.inr hk))),
    fun _ _ ↦ rfl, fun j ↦ ⟨j.val, rfl⟩⟩
  intro y hy
  refine ⟨fun k hk ↦ (hy.1 k ?_).trans (hx.1 k hk), ?_⟩
  · exact Finset.mem_union.2 (Or.inl (Finset.mem_union.2 (Or.inl hk)))
  · intro i
    by_cases hi : Disjoint s (p.block i)
    · exact hy.2 ⟨i, hi⟩
    · obtain ⟨k, hk, hn⟩ := hx.2 i
      have h : k ∈ q.stem := Finset.mem_union.2 (Or.inr
        (Finset.mem_biUnion.2 ⟨i, (p.touched s).mem_toFinset.2 hi, hk⟩))
      exact ⟨k, hk, (hy.1 k h).trans_ne hn⟩

/-- Every condition can be strengthened so all its blocks have size at least two. -/
theorem clean : ∃ q, p ≤ q ∧ ∀ i, 1 < (q.block i).card := by
  classical
  let a := (p.grow 1).toFinset
  let s := a.biUnion p.block
  obtain ⟨x, hx⟩ := p.ne
  obtain ⟨q, hpq, hs, -, hq⟩ := p.restrict hx s
  refine ⟨q, hpq, fun i ↦ ?_⟩
  obtain ⟨j, he⟩ := hq i
  rw [he]
  by_contra! hj
  obtain ⟨k, hk⟩ := p.pos j
  have hk' : k ∈ s := Finset.mem_biUnion.2 ⟨j, (p.grow 1).mem_toFinset.2 hj, hk⟩
  exact Finset.disjoint_left.1 (q.free i) (hs hk') (he.symm ▸ hk)

/-- Every point can be excluded by a refinement. -/
theorem escape (x : X) : ∃ q, p ≤ q ∧ x ∉ q.body := by
  classical
  obtain ⟨q, hpq, hq⟩ := p.clean
  obtain ⟨y, hy, h⟩ := q.opposite
  obtain ⟨k, hk⟩ := q.stem.finite_toSet.exists_notMem
  let z : X := fun a ↦ if a = k then !(x k) else y a
  have hz : z ∈ q.body := by
    constructor
    · intro a ha
      have hne : a ≠ k := fun he ↦ hk (he ▸ ha)
      simpa [z, hne] using hy a ha
    · intro i
      obtain ⟨a, ha, hne⟩ := Finset.exists_mem_ne (hq i) k
      exact ⟨a, ha, by simpa [z, hne] using h i a ha⟩
  obtain ⟨r, hqr, hs, hr, -⟩ := q.restrict hz {k}
  refine ⟨r, hpq.trans hqr, fun hx ↦ ?_⟩
  have he := (hx.1 k (hs (Finset.mem_singleton_self _))).trans (hr k (by simp))
  exact (Bool.not_eq_self (x k)).1 (by simpa [z] using he.symm)

/-- A basic cylinder refining a relatively open set can be imposed. -/
theorem refine_open (U : Set X) (hu : IsOpen U) (h : (p.body ∩ U).Nonempty) :
    ∃ q, p ≤ q ∧ q.body ⊆ U := by
  obtain ⟨x, hx, hxU⟩ := h
  have hh := hu.mem_nhds hxU
  rw [nhds_pi, Filter.mem_pi'] at hh
  obtain ⟨s, t, ht, hsub⟩ := hh
  obtain ⟨q, hpq, hs, hq, -⟩ := p.restrict hx s
  refine ⟨q, hpq, fun y hy ↦ hsub ?_⟩
  intro k hk
  rw [(hy.1 k (hs hk)).trans (hq k hk)]
  exact mem_of_mem_nhds (ht k)

/-- The decided bits, encoded by two finite sets. -/
def label : Finset ℕ × Finset ℕ :=
  (p.stem, p.stem.filter fun i ↦ p.bits i)

/-- Simultaneously restrict all forbidden words on disjoint half-size subblocks. -/
private theorem merge (q : Pattern) (hl : p.label = q.label)
    (hp : ∀ i, 1 < (p.block i).card) (hq : ∀ j, 1 < (q.block j).card) :
    ∃ r, p ≤ r ∧ q ≤ r := by
  have he : p.stem = q.stem := congrArg Prod.fst hl
  have hb (k) (hk : k ∈ p.stem) : p.bits k = q.bits k := by
    have h : k ∈ p.label.2 ↔ k ∈ q.label.2 := by rw [hl]
    simpa [label, hk, show k ∈ q.stem from he ▸ hk] using h
  obtain ⟨B, hd, hs, hc⟩ := disjoint_halves p.block q.block p.sep q.sep
  have pos (i) : (B i).Nonempty := by
    rw [← Finset.card_pos, hc]
    cases i with
    | inl i =>
      change 0 < (p.block i).card / 2
      have := hp i
      omega
    | inr j =>
      change 0 < (q.block j).card / 2
      have := hq j
      omega
  have free (i) : Disjoint p.stem (B i) := by
    apply Disjoint.mono_right (hs i)
    cases i with
    | inl i => exact p.free i
    | inr j => rw [he]; exact q.free j
  have grow (n : ℕ) : {i | (B i).card ≤ n}.Finite := by
    let m := 2 * n + 1
    refine (((p.grow m).image (Sum.inl (β := q.I))).union
      ((q.grow m).image (Sum.inr (α := p.I)))).subset ?_
    intro i hi
    have h : (Sum.elim p.block q.block i).card ≤ m := by
      change (B i).card ≤ n at hi
      rw [hc] at hi
      unfold m
      omega
    cases i with
    | inl i => exact Or.inl ⟨i, h, rfl⟩
    | inr j => exact Or.inr ⟨j, h, rfl⟩
  let r : Pattern := ⟨p.stem, p.bits, _, B, Sum.elim p.word q.word, pos, hd, free, grow⟩
  refine ⟨r, ?_, ?_⟩
  · intro x hx
    refine ⟨hx.1, fun i ↦ ?_⟩
    obtain ⟨k, hk, hn⟩ := hx.2 (Sum.inl i)
    exact ⟨k, hs _ hk, hn⟩
  · intro x hx
    refine ⟨fun k hk ↦ ?_, fun j ↦ ?_⟩
    · have h : k ∈ p.stem := he.symm ▸ hk
      exact (hx.1 k h).trans (hb k h)
    · obtain ⟨k, hk, hn⟩ := hx.2 (Sum.inr j)
      exact ⟨k, hs _ hk, hn⟩

/-- Countably many links suffice after removing singleton blocks. -/
noncomputable def system : System Pattern where
  body := body
  ne := ne
  closed := closed
  anti := fun _ _ h ↦ h
  color p := Encodable.encode p.clean.choose.label
  link p q h := by
    obtain ⟨r, hr, hr'⟩ := merge p.clean.choose q.clean.choose (Encodable.encode_injective h)
      p.clean.choose_spec.2 q.clean.choose_spec.2
    exact ⟨r, p.clean.choose_spec.1.trans hr, q.clean.choose_spec.1.trans hr'⟩
  refine_open := refine_open
  escape := escape

end Pattern

end TopologyByExample.OpenProblems.Solutions.TbeOp0284
