/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.Data.Set.Countable
import Mathlib.SetTheory.Cardinal.Ordinal
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Set.List
import Mathlib.Data.Fintype.Basic

/-!
# A sequence and a countable set that avoid a point-countable family

Let `q₁` assign countable sets to pairs `(p, a)`, where `p` is a finite sequence of pairs from
`T × O` and `a ∈ W`, and let `q₂` assign sets to quadruples `(w, p, a, k)`. If `|O| = ℵ₁ < |W|` and
countable subsets of `O` are bounded, there are a sequence `a` in `W` and a sequence `β` in `O`
such that `q₁` at `(p, a j)` and `q₂` at `(δ, p', a j', k)`, where `j < j'`, the terms of `p` and
`p'` are over the values of a given sequence and of `β`, and `δ` is not a value of `β`, can have a
common element `α` only if `α` belongs to infinitely many sets `q₂ (w, p', a', k)`, in a strong
sense.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CfpSpace

variable {T O W : Type}

/-- The finite sequences whose terms have coordinates in the two sets. -/
private def lists (R : Set T) (E : Set O) : Set (List (T × O)) := {p | ∀ a ∈ p, a ∈ R ×ˢ E}

private theorem countable_lists {R : Set T} {E : Set O} (hR : R.Countable) (hE : E.Countable) :
    (lists R E).Countable := by
  have := (hR.prod hE).to_subtype
  have h := countable_range (List.map (Subtype.val : ↥(R ×ˢ E) → T × O))
  rwa [range_list_map_coe] at h

private theorem mk_iUnion_le_aleph_one {ι S : Type} (hι : #ι ≤ ℵ₁) {f : ι → Set S}
    (h : ∀ i, #(f i) ≤ ℵ₁) : #(⋃ i, f i : Set S) ≤ ℵ₁ :=
  (mk_iUnion_le _).trans ((mul_le_mul' hι (ciSup_le' h)).trans
    (mul_eq_self aleph0_lt_aleph_one.le).le)

private theorem mk_lists_le {R : Set T} (hR : R.Countable) (hO : #O ≤ ℵ₁) :
    #(lists R (univ : Set O)) ≤ ℵ₁ := by
  have h1 : #(lists R (univ : Set O)) ≤ #(List (R × O)) := by
    let f : R × O → T × O := fun a ↦ (a.1.val, a.2)
    refine (mk_le_mk_of_subset ?_).trans (mk_range_le (f := List.map f))
    rw [range_list_map]
    intro p hp a ha
    exact ⟨(⟨a.1, (hp a ha).1⟩, a.2), rfl⟩
  refine h1.trans ((mk_list_le_max _).trans (max_le aleph0_lt_aleph_one.le ?_))
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul' (hR.le_aleph0.trans aleph0_lt_aleph_one.le) hO).trans
    (mul_eq_self aleph0_lt_aleph_one.le).le

variable (q₁ : List (T × O) → W → Set T) (q₂ : O → List (T × O) → W → ℕ → Set T)

/-- The points `w` for which `α` belongs to infinitely many sets `q₂ w p a k`. -/
private def often (α : T) (p : List (T × O)) (k : ℕ) : Set O := {w | {a | α ∈ q₂ w p a k}.Infinite}

/-- The points of `W` that a sequence may not contain after `a`. -/
private def avoid (R : Set T) (a : W) : Set W :=
  ⋃ p : lists R (univ : Set O), ⋃ α : q₁ p a, ⋃ i : O × lists R (univ : Set O) × ℕ,
    {b | α.val ∈ q₂ i.1 i.2.1 b i.2.2 ∧ {a | α.val ∈ q₂ i.1 i.2.1 a i.2.2}.Finite}

private theorem mk_avoid_le (hq : ∀ p a, (q₁ p a).Countable) {R : Set T} (hR : R.Countable)
    (hO : #O ≤ ℵ₁) (a : W) : #(avoid q₁ q₂ R a) ≤ ℵ₁ := by
  have h0 := aleph0_lt_aleph_one.le
  refine mk_iUnion_le_aleph_one (mk_lists_le hR hO) fun p ↦ mk_iUnion_le_aleph_one
    ((hq _ _).le_aleph0.trans h0) fun α ↦ mk_iUnion_le_aleph_one ?_ fun i ↦ ?_
  · simp only [mk_prod, lift_id, mk_nat]
    exact (mul_le_mul' hO ((mul_le_mul' (mk_lists_le hR hO) h0).trans (mul_eq_self h0).le)).trans
      (mul_eq_self h0).le
  · by_cases h : {a | α.val ∈ q₂ i.1 i.2.1 a i.2.2}.Finite
    · refine (h.subset ?_).countable.le_aleph0.trans h0
      rintro b ⟨hb, -⟩
      exact hb
    · refine ((finite_empty (α := W)).subset ?_).countable.le_aleph0.trans h0
      rintro b ⟨-, hb⟩
      exact h hb

/-- The points of `O` that are added to `E`. -/
private def add (R : Set T) (a : ℕ → W) (E : Set O) : Set O :=
  ⋃ j, ⋃ p ∈ lists R E, ⋃ α ∈ q₁ p (a j), ⋃ p' ∈ lists R E, ⋃ k,
    {w | w ∈ often q₂ α p' k ∧ (often q₂ α p' k).Finite}

private theorem countable_add (hq : ∀ p a, (q₁ p a).Countable) {R : Set T} (hR : R.Countable)
    (a : ℕ → W) {E : Set O} (hE : E.Countable) : (add q₁ q₂ R a E).Countable := by
  refine countable_iUnion fun j ↦ (countable_lists hR hE).biUnion fun p _ ↦
    (hq _ _).biUnion fun α _ ↦ (countable_lists hR hE).biUnion fun p' _ ↦
      countable_iUnion fun k ↦ ?_
  by_cases h : (often q₂ α p' k).Finite
  · exact h.countable.mono fun w hw ↦ hw.1
  · exact countable_empty.mono fun w hw ↦ h hw.2

private theorem exists_closed [Nonempty O] (hq : ∀ p a, (q₁ p a).Countable) {R : Set T}
    (hR : R.Countable) (a : ℕ → W) :
    ∃ E : Set O, E.Countable ∧ E.Nonempty ∧ add q₁ q₂ R a E ⊆ E := by
  let step (E : Set O) : Set O := E ∪ add q₁ q₂ R a E
  let G (n : ℕ) : Set O := Nat.rec {Classical.arbitrary O} (fun _ ↦ step) n
  have hG (n : ℕ) : G (n + 1) = step (G n) := rfl
  have hmono : Monotone G := monotone_nat_of_le_succ fun n ↦ by
    rw [hG]
    exact subset_union_left
  have hlists {p : List (T × O)} (hp : p ∈ lists R (⋃ n, G n)) : ∃ n, p ∈ lists R (G n) := by
    induction p with
    | nil => exact ⟨0, fun a ha ↦ by simp at ha⟩
    | cons b p ih =>
      obtain ⟨m, hm⟩ := ih fun a ha ↦ hp a (List.mem_cons_of_mem b ha)
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hp b List.mem_cons_self).2
      refine ⟨max m n, fun a ha ↦ ?_⟩
      rcases List.mem_cons.mp ha with rfl | ha
      · exact ⟨(hp a List.mem_cons_self).1, hmono (le_max_right m n) hn⟩
      · exact ⟨(hm a ha).1, hmono (le_max_left m n) (hm a ha).2⟩
  refine ⟨⋃ n, G n, countable_iUnion fun n ↦ ?_, ⟨_, mem_iUnion.mpr ⟨0, rfl⟩⟩, fun w hw ↦ ?_⟩
  · induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact hG n ▸ ih.union (countable_add q₁ q₂ hq hR a ih)
  · obtain ⟨j, hw⟩ := mem_iUnion.mp hw
    obtain ⟨p, hp, hw⟩ := mem_iUnion₂.mp hw
    obtain ⟨α, hα, hw⟩ := mem_iUnion₂.mp hw
    obtain ⟨p', hp', hw⟩ := mem_iUnion₂.mp hw
    obtain ⟨m, hm⟩ := hlists hp
    obtain ⟨n, hn⟩ := hlists hp'
    refine mem_iUnion.mpr ⟨max m n + 1, ?_⟩
    rw [hG]
    exact .inr (mem_iUnion.mpr ⟨j, mem_iUnion₂.mpr
      ⟨p, fun a ha ↦ ⟨(hm a ha).1, hmono (le_max_left m n) (hm a ha).2⟩, mem_iUnion₂.mpr
        ⟨α, hα, mem_iUnion₂.mpr ⟨p', fun a ha ↦ ⟨(hn a ha).1, hmono (le_max_right m n) (hn a ha).2⟩,
          hw⟩⟩⟩⟩)

/-- The choice of the two sequences. -/
public theorem exists_choice [Nonempty O] (hO : #O ≤ ℵ₁) (hW : ℵ₁ < #W)
    (hq : ∀ p a, (q₁ p a).Countable) (c : ℕ → T) :
    ∃ (a : ℕ → W) (β : ℕ → O), ∀ δ ∉ range β, ∀ j j', j < j' → ∀ p p' : List (T × O),
      (∀ b ∈ p, b ∈ range c ×ˢ range β) → (∀ b ∈ p', b ∈ range c ×ˢ range β) → ∀ k,
        ∀ α ∈ q₁ p (a j), α ∈ q₂ δ p' (a j') k →
          {w | {b | α ∈ q₂ w p' b k}.Infinite}.Infinite := by
  obtain ⟨a, -, ha⟩ := exists_seq_of_forall_finset_exists (fun _ : W ↦ True)
    (fun a b ↦ b ∉ avoid q₁ q₂ (range c) a) fun s _ ↦ by
      have h1 : #(⋃ a : s, avoid q₁ q₂ (range c) a : Set W) ≤ ℵ₁ := mk_iUnion_le_aleph_one
        ((s.countable_toSet.le_aleph0).trans aleph0_lt_aleph_one.le) fun a ↦
          mk_avoid_le q₁ q₂ hq (countable_range c) hO a
      obtain ⟨b, hb⟩ : ∃ b, b ∉ (⋃ a : s, avoid q₁ q₂ (range c) a : Set W) := by
        by_contra! h
        refine hW.not_ge (le_trans ?_ h1)
        rw [← mk_univ]
        exact mk_le_mk_of_subset fun b _ ↦ h b
      exact ⟨b, trivial, fun a ha h ↦ hb (mem_iUnion.mpr ⟨⟨a, ha⟩, h⟩)⟩
  obtain ⟨E, hE, hEne, hEc⟩ := exists_closed q₁ q₂ hq (countable_range c) a
  obtain ⟨β, rfl⟩ := hE.exists_eq_range hEne
  refine ⟨a, β, fun δ hδ j j' hj p p' hp hp' k α hα hαδ ↦ ?_⟩
  have h1 : {b | α ∈ q₂ δ p' b k}.Infinite := fun hfin ↦ ha j j' hj <|
    mem_iUnion.mpr ⟨⟨p, fun b hb ↦ ⟨(hp b hb).1, mem_univ _⟩⟩, mem_iUnion.mpr ⟨⟨α, hα⟩,
      mem_iUnion.mpr ⟨(δ, ⟨p', fun b hb ↦ ⟨(hp' b hb).1, mem_univ _⟩⟩, k), hαδ, hfin⟩⟩⟩
  refine fun hfin ↦ hδ (hEc (mem_iUnion.mpr ⟨j, mem_iUnion₂.mpr ⟨p, hp, mem_iUnion₂.mpr ⟨α, hα,
    mem_iUnion₂.mpr ⟨p', hp', mem_iUnion.mpr ⟨k, h1, hfin⟩⟩⟩⟩⟩))

/-- Different points in countably many infinite sets. -/
public theorem exists_injective_choice {ι : Type} [Countable ι] {S : ι → Set W}
    (hS : ∀ i, (S i).Infinite) : ∃ f : ι → W, Function.Injective f ∧ ∀ i, f i ∈ S i := by
  classical
  obtain ⟨e, he⟩ := exists_injective_nat ι
  have h1 (i : ι) (t : Finset W) : ∃ w ∈ S i, w ∉ t := (hS i).exists_notMem_finset t
  choose g hgS hgt using h1
  let G : ℕ → Finset W := fun n ↦ Nat.rec ∅
    (fun n t ↦ if h : ∃ i, e i = n then insert (g h.choose t) t else t) n
  have hG (n : ℕ) : G (n + 1) = if h : ∃ i, e i = n then insert (g h.choose (G n)) (G n)
    else G n := rfl
  have hmono : Monotone G := monotone_nat_of_le_succ fun n ↦ by
    rw [hG]
    split_ifs
    · exact Finset.subset_insert _ _
    · exact le_rfl
  have hmem (i : ι) : g i (G (e i)) ∈ G (e i + 1) := by
    have h : ∃ j, e j = e i := ⟨i, rfl⟩
    rw [hG, dite_eq_left h, he h.choose_spec]
    exact Finset.mem_insert_self _ _
  have hlt {i j : ι} (h : e i < e j) : g i (G (e i)) ≠ g j (G (e j)) := fun h' ↦
    hgt j (G (e j)) (h' ▸ hmono h (hmem i))
  refine ⟨fun i ↦ g i (G (e i)), fun i j h ↦ ?_, fun i ↦ hgS _ _⟩
  rcases lt_trichotomy (e i) (e j) with h' | h' | h'
  · exact absurd h (hlt h')
  · exact he h'
  · exact absurd h.symm (hlt h')

end TopologyByExample.OpenProblems.Resolved.CfpSpace
