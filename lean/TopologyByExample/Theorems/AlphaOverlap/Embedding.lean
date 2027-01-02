/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Extension

/-!
# Embedding every family of a given rank

Add the labels in increasing order. For each face already placed,
keep the corresponding rank available on the link of its image.
At each step only finitely many faces need to be extended.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

variable {R S : Family} {r : Finset ℕ → Ordinal.{0}} {k : ℕ} {κ : Ordinal.{0}}

private structure Placement (R S : Family) (r : Finset ℕ → Ordinal.{0}) (k : ℕ) where
  f : ℕ → ℕ
  pool : Set ℕ
  infinite : pool.Infinite
  later : ∀ i < k, ∀ n ∈ pool, f i < n
  valid : ∀ F ⊆ Finset.range k, S F → R (F.image f) ∧ Lower (link R (F.image f)) pool (r F)

private theorem extend (hr : Antitone R) (hs : Antitone S)
    (hd : ∀ F G, F ⊂ G → S G → r G < r F) (p : Placement R S r k) :
    ∃ q : Placement R S r (k + 1), (∀ i < k, q.f i = p.f i) ∧
      q.f k ∈ p.pool ∧ q.pool ⊆ p.pool := by
  classical
  let C := (Finset.range k).powerset.filter fun F ↦ S (insert k F)
  have hc (i : C) : i.val ⊆ Finset.range k ∧ S (insert k i.val) :=
    ⟨Finset.mem_powerset.mp (Finset.mem_filter.mp i.property).1,
      (Finset.mem_filter.mp i.property).2⟩
  let T (i : C) := link R (i.val.image p.f)
  have ht (i : C) : Antitone (T i) := fun _ _ h ↦
    hr (Finset.union_subset_union (Finset.Subset.refl _) h)
  have hl (i : C) : Lower (T i) p.pool (r i.val) :=
    (p.valid _ (hc i).1 (hs (Finset.subset_insert _ _) (hc i).2)).2
  have hh (i : C) : r (insert k i.val) < r i.val :=
    hd _ _ ⟨Finset.subset_insert _ _, fun h ↦
      Finset.notMem_range_self ((hc i).1 (h (Finset.mem_insert_self _ _)))⟩ (hc i).2
  obtain ⟨n, hn, L, hL, hi, he⟩ := extend_lower p.infinite T ht
    (fun i ↦ r i.val) (fun i ↦ r (insert k i.val)) hl hh
  let g := update p.f k n
  have ha (i : ℕ) (h : i < k) : g i = p.f i := update_of_ne h.ne _ _
  have hg : g k = n := update_self _ _ _
  have hm (F : Finset ℕ) (hf : F ⊆ Finset.range k) : F.image g = F.image p.f :=
    Finset.image_congr fun i hi ↦ ha i (Finset.mem_range.mp (hf hi))
  have hu : L ⊆ p.pool := hL.trans inter_subset_left
  refine ⟨⟨g, L, hi, ?_, ?_⟩, ha, hg.symm ▸ hn, hu⟩
  · intro i h j hj
    rcases (Nat.le_of_lt_succ h).eq_or_lt with rfl | h'
    · rw [hg]
      exact (hL hj).2
    rw [ha _ h']
    exact p.later i h' j (hu hj)
  intro F hf hF
  have sub (i : ℕ) (hi : i ∈ F) (hne : i ≠ k) : i ∈ Finset.range k :=
    Finset.mem_range.mpr ((Nat.le_of_lt_succ (Finset.mem_range.mp (hf hi))).lt_of_ne hne)
  by_cases hk : k ∈ F
  · let G := F.erase k
    have heq : insert k G = F := Finset.insert_erase hk
    have hG : G ⊆ Finset.range k :=
      fun i h ↦ sub i (Finset.mem_erase.mp h).2 (Finset.mem_erase.mp h).1
    have hC : G ∈ C := Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr hG, heq.symm ▸ hF⟩
    have hx := he ⟨G, hC⟩
    change R (G.image p.f ∪ {n}) ∧
      Lower (link (link R (G.image p.f)) {n}) L (r (insert k G)) at hx
    have hl' : link (link R (G.image p.f)) {n} = link R (G.image p.f ∪ {n}) := by
      funext A
      simp only [link, Finset.union_assoc]
    rw [hl', Finset.union_comm _ {n}, Finset.singleton_union] at hx
    rw [← heq, Finset.image_insert, hg, hm G hG]
    exact hx
  have hs' : F ⊆ Finset.range k := fun i h ↦ sub i h fun e ↦ hk (e ▸ h)
  rw [hm F hs']
  obtain ⟨h₁, h₂⟩ := p.valid _ hs' hF
  exact ⟨h₁, h₂.subset hu⟩

/-- If every infinite restriction of R on M has rank at least κ,
then any hereditary family of rank at most κ maps increasingly
into R on M. Only preservation of faces is required. -/
theorem Lower.embeds {M : Set ℕ} (h : Lower R M κ) (hi : M.Infinite)
    (hr : Antitone R) (h0 : R ∅) (hs : Antitone S) (hb : NerveRank κ S) :
    ∃ b : ℕ → ℕ, StrictMono b ∧ range b ⊆ M ∧ ∀ F, S F → R (F.image b) := by
  obtain ⟨r, hb, hd⟩ := hb
  have h0' : link R ∅ = R := by ext F; simp [link]
  let start : Placement R S r 0 := ⟨id, M, hi, by simp, by
    intro F hf _
    have he : F = ∅ := Finset.eq_empty_of_forall_notMem fun i hi ↦
      Nat.not_lt_zero _ (Finset.mem_range.mp (hf hi))
    rw [he, Finset.image_empty, h0']
    exact ⟨h0, h.mono hb⟩⟩
  let U := Nat.rec (motive := fun k ↦ Placement R S r k) start
    fun _ p ↦ (extend hr hs hd p).choose
  let b (i : ℕ) := (U (i + 1)).f i
  have step (k : ℕ) : (∀ i < k, (U (k + 1)).f i = (U k).f i) ∧
      b k ∈ (U k).pool ∧ (U (k + 1)).pool ⊆ (U k).pool :=
    (extend hr hs hd (U k)).choose_spec
  have agree (k i : ℕ) (h : i < k) : (U k).f i = b i := by
    induction k with
    | zero => exact (Nat.not_lt_zero _ h).elim
    | succ k ih =>
      rcases (Nat.le_of_lt_succ h).eq_or_lt with rfl | he
      · rfl
      exact ((step k).1 _ he).trans (ih he)
  refine ⟨b, ?_, ?_, ?_⟩
  · intro i j hij
    rw [← agree j i hij]
    exact (U j).later _ hij _ (step j).2.1
  · have hu : Antitone fun k ↦ (U k).pool := antitone_nat_of_succ_le fun k ↦ (step k).2.2
    exact range_subset_iff.mpr fun i ↦ hu (Nat.zero_le i) (step i).2.1
  intro F hf
  let k := F.sup id + 1
  have hk : F ⊆ Finset.range k := fun i hi ↦
    Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))
  have he : F.image (U k).f = F.image b := Finset.image_congr fun i hi ↦
    agree k i (Finset.mem_range.mp (hk hi))
  rw [← he]
  exact ((U k).valid F hk hf).1

end TopologyByExample.Alpha.Overlap
