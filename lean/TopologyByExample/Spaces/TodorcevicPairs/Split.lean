/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Scale

/-!
# Simultaneous splitting of finite tuples on a bounding scale

Inside a cofinal set of rows one can fix arbitrarily long initial segments, one for each
coordinate, leaving room for a simultaneous jump of any prescribed size. The lengths of
these segments need not agree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Order Filter
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.TodorcevicPairs.Scale

local notation "Γ" => BoundingIndex
attribute [local instance] regular nonempty noMax

variable {I : Type} {x : Array I} {s t : Set Γ}

/-- A row and a cut in each of its coordinates before a simultaneous unbounded jump. -/
structure Split (s : Set Γ) (x : Array I) where
  /-- A row with the required initial segments. -/
  row : Γ
  /-- The row belongs to the chosen family. -/
  mem : row ∈ s
  /-- The length of each prescribed initial segment. -/
  len : I → ℕ
  /-- Each segment has at least one entry. -/
  pos : ∀ i, 0 < len i
  /-- The initial segments can be followed by arbitrarily large entries cofinally often. -/
  many : ∀ M : ℕ, IsCofinal {a ∈ s | ∀ i,
    (∀ k < len i, f (x a i) k = f (x row i) k) ∧ M < f (x a i) (len i)}

/-- The row of functions representing a split. -/
def Split.val (p : Split s x) (i : I) : ℕ → ℕ := f (x p.row i)

/-- A split persists on enlarging the family. -/
def Split.mono (p : Split s x) (h : s ⊆ t) : Split t x where
  row := p.row
  mem := h p.mem
  len := p.len
  pos := p.pos
  many M := by
    apply (p.many M).mono
    exact fun _ ha ↦ ⟨h ha.1, ha.2⟩

variable [Finite I]

private theorem jump (hs : IsCofinal s) (hx : Escapes s x) :
    ∃ K : ℕ, ∀ M, ∃ a ∈ s, ∀ i, M < f (x a i) K := by
  by_contra! h
  choose g hg using h
  apply unbounded
  refine ⟨g, ?_⟩
  rintro _ ⟨γ, rfl⟩
  obtain ⟨a, ⟨ha, hγ⟩, _⟩ := hx.above hs γ γ
  have hall : ∀ᶠ k in atTop, ∀ i, f γ k < f (x a i) k :=
    eventually_all.mpr fun i ↦ eventually_lt (hγ i)
  filter_upwards [hall] with k hk
  obtain ⟨i, hi⟩ := hg k a ha
  exact (hk i).le.trans hi

private theorem jump_sequence (hs : IsCofinal s) (hx : Escapes s x) :
    ∃ (K : ℕ) (a : ℕ → Γ) (v : Set ℕ), (∀ r, a r ∈ s) ∧ IsCofinal v ∧
      ∀ i, ∃ m ≤ K, Grows v (fun r ↦ f (x (a r) i) m) ∧
        ∀ r ∈ v, ∀ w ∈ v, ∀ k < m, f (x (a r) i) k = f (x (a w) i) k := by
  classical
  obtain ⟨K, hK⟩ := jump hs hx
  choose a ha hg using hK
  obtain ⟨v, _, hv, hv'⟩ := thin IsCofinal.univ
    (fun (p : I × Fin (K + 1)) (r : ℕ) ↦ f (x (a r) p.1) p.2)
  refine ⟨K, a, v, ha, hv, fun i ↦ ?_⟩
  have h : ∃ k, k ≤ K ∧ Grows v (fun r ↦ f (x (a r) i) k) :=
    ⟨K, le_rfl, fun M ↦ ⟨M, fun r _ hr ↦ hr.trans_lt (hg r i)⟩⟩
  obtain ⟨hm, hm'⟩ := Nat.find_spec h
  refine ⟨_, hm, hm', fun r hr w hw k hk ↦ ?_⟩
  have hk' := (hk.trans_le hm).le
  rcases hv' (i, ⟨k, Nat.lt_succ_of_le hk'⟩) with ⟨c, hc⟩ | hd
  · exact (hc r hr).trans (hc w hw).symm
  · exact absurd ⟨hk', hd⟩ (Nat.find_min h hk)

/-- Simultaneously exceed prescribed bounds on a finite list of growing coordinates. -/
private theorem common_jump {v : Set ℕ} (hv : IsCofinal v) (g : I → ℕ → ℕ)
    (hg : ∀ i, Grows v (g i)) (M : ℕ) : ∃ r ∈ v, ∀ i, M < g i r := by
  choose c hc using fun i ↦ hg i M
  obtain ⟨b, hb⟩ := (finite_range c).bddAbove
  obtain ⟨r, hr, hbr⟩ := hv b
  exact ⟨r, hr, fun i ↦ hc i r hr ((hb (mem_range_self i)).trans hbr)⟩

/-- The simultaneous splitting lemma for finite tuples of scale functions. -/
theorem exists_split (hs : IsCofinal s) (hx : Escapes s x) (N : ℕ) :
    ∃ p : Split s x, ∀ i, N < p.len i := by
  classical
  obtain ⟨t, hts, ht, c, hc⟩ :=
    stabilize uncountable_cof (good_rows hs x) (fun a ↦ record x a (N + 1))
  have ht' : t ⊆ s := fun _ ha ↦ (hts ha).1
  obtain ⟨K, a, v, ha, hv, h⟩ := jump_sequence ht (hx.mono ht')
  choose m hm hg he using h
  obtain ⟨w, hw, _⟩ := hv 0
  have hN (i : I) : N < m i := by
    by_contra! hi
    obtain ⟨b, hb⟩ := hg i (f (x (a w) i) (m i))
    obtain ⟨r, hr, hbr⟩ := hv b
    exact (hb r hr hbr).ne
      (record_eq ((hc _ (ha w)).trans (hc _ (ha r)).symm) i (Nat.lt_succ_of_le hi))
  refine ⟨⟨a w, ht' (ha w), m, fun i ↦ (Nat.zero_le N).trans_lt (hN i), ?_⟩, hN⟩
  intro M
  obtain ⟨r, hr, hM⟩ := common_jump hv (fun i r ↦ f (x (a r) i) (m i)) hg M
  apply ((hts (ha r)).2 (K + 1)).mono
  intro b hb
  refine ⟨hb.1, fun i ↦ ⟨fun k hk ↦ ?_, ?_⟩⟩
  · exact (record_eq hb.2 i (Nat.lt_succ_of_le (hk.le.trans (hm i)))).trans
      (he i r hr w hw k hk)
  · exact (hM i).trans_eq (record_eq hb.2 i (Nat.lt_succ_of_le (hm i))).symm

/-- A split can be prolonged past any common length, with a large jump at every old cut. -/
theorem Split.extend (p : Split s x) (hx : Escapes s x) (N M : ℕ) :
    ∃ q : Split s x, (∀ i, N < q.len i) ∧
      ∀ i, (∀ k < p.len i, q.val i k = p.val i k) ∧ M < q.val i (p.len i) := by
  obtain ⟨q, hq⟩ := exists_split (p.many M) (hx.mono fun _ ha ↦ ha.1) N
  exact ⟨q.mono (fun _ ha ↦ ha.1), hq, q.mem.2⟩

end TopologyByExample.TodorcevicPairs.Scale
