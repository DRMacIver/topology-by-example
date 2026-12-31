/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetSpread.Table
public import TopologyByExample.Axioms.SetTheoryFoundation
import Mathlib.Tactic.TypeStar

/-!
# Finite simultaneous plays

Conditions carry finitely many plays. Every play must stay in the alternatives
corresponding to earlier labels in the condition. Two conditions with a common
initial part are compatible if the later replies can enter the alternatives
corresponding to the earlier condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ChoquetSpread

variable {X : Type*} [TopologicalSpace X]

variable {O : Set X}

/-- A finite position. The values outside the support are irrelevant. -/
structure Cond (P : Plan O) where
  /-- Active labels. -/
  s : Finset OmegaOne
  /-- History at each active label. -/
  l : OmegaOne → List ℕ
  /-- A later label avoids the initial regions of earlier labels. -/
  safe : ∀ i ∈ s, ∀ j ∈ s, j < i → (P.c i).tree.box (l i) ⊆ (P.c j).avoid

namespace Cond

variable {P : Plan O}

/-- The condition with no labels. -/
instance : Nonempty (Cond P) := ⟨⟨∅, fun _ ↦ [], by simp⟩⟩

/-- Conditions are ordered by adding labels and continuing plays. -/
instance : Preorder (Cond P) where
  le p q := p.s ⊆ q.s ∧ ∀ i ∈ p.s, p.l i <+: q.l i
  le_refl _ := ⟨Finset.Subset.refl _, fun _ _ ↦ List.prefix_rfl⟩
  le_trans _ _ _ h g := ⟨h.1.trans g.1, fun i hi ↦
    (h.2 i hi).trans (g.2 i (h.1 hi))⟩

/-- The current reply at a label. -/
def reply (p : Cond P) (i : OmegaOne) : Set X := (P.c i).tree.box (p.l i)

/-- Add an active label above a prescribed bound. -/
theorem add (p : Cond P) (a : OmegaOne) :
    ∃ q : Cond P, p ≤ q ∧ ∃ i ∈ q.s, a < i := by
  classical
  obtain ⟨b, hb⟩ := p.s.finite_toSet.bddAbove
  obtain ⟨i, hi⟩ := exists_gt (max a b)
  have hs : ∀ j ∈ p.s, j < i := fun _ hj ↦
    (le_max_of_le_right (hb hj)).trans_lt hi
  obtain ⟨n, hn⟩ := P.extend i [] _ hs (P.earlier i _ hs)
  let l := fun j ↦ if j = i then [n] else p.l j
  have hl (j) (hj : j ∈ p.s) : l j = p.l j := ite_eq_right (hs j hj).ne
  refine ⟨⟨insert i p.s, l, ?_⟩, ⟨Finset.subset_insert _ _, ?_⟩, i, Finset.mem_insert_self _ _,
    (le_max_left _ _).trans_lt hi⟩
  · intro j hj k hk hkj
    rcases Finset.mem_insert.mp hj with rfl | hj
    · have hks := (Finset.mem_insert.mp hk).resolve_left hkj.ne
      change (P.c j).tree.box (l j) ⊆ _
      rw [show l j = [n] from ite_eq_left rfl]
      exact hn.trans (iInter₂_subset k hks)
    · have hks := (Finset.mem_insert.mp hk).resolve_left (hkj.trans (hs j hj)).ne
      rw [hl _ hj]
      exact p.safe j hj k hks hkj
  · intro j hj
    change p.l j <+: l j
    rw [hl _ hj]

/-- Increase every active length. -/
theorem grow (p : Cond P) (n : ℕ) :
    ∃ q : Cond P, p ≤ q ∧ ∀ i ∈ q.s, n ≤ (q.l i).length := by
  let l (i) := p.l i ++ List.replicate n 0
  have h (i) : p.l i <+: l i := ⟨_, rfl⟩
  refine ⟨⟨p.s, l, fun i hi j hj hji ↦
    ((P.c i).tree.shrink (h i)).trans (p.safe i hi j hj hji)⟩,
    ⟨Finset.Subset.refl _, fun i _ ↦ h i⟩, ?_⟩
  intro i _
  change n ≤ (l i).length
  simp [l]

/-- Amalgamation of conditions on ordered blocks. -/
theorem compatible {p q : Cond P} {R : Finset OmegaOne}
    (hp : R ⊆ p.s) (hq : R ⊆ q.s) (he : ∀ j ∈ R, p.l j = q.l j)
    (hlt : ∀ i ∈ p.s, ∀ j ∈ q.s \ R, i < j)
    (hm : ∀ j ∈ q.s \ R, (q.reply j ∩ guards P.c (p.s \ R)).Nonempty) :
    SetTheory.Compatible p q := by
  classical
  have hw (j) (hj : j ∈ q.s \ R) : ∃ n,
      (P.c j).tree.box (q.l j ++ [n]) ⊆ guards P.c (p.s \ R) :=
    P.extend j _ _ (fun i hi ↦ hlt i (Finset.mem_sdiff.mp hi).1 j hj) (hm j hj)
  choose! a ha using hw
  let l := fun j ↦ if j ∈ R then p.l j
    else if j ∈ q.s then q.l j ++ [a j] else p.l j
  have hp' (i) (hi : i ∈ p.s) : l i = p.l i := by
    by_cases hr : i ∈ R
    · exact ite_eq_left hr
    have hn : i ∉ q.s := fun h ↦ (hlt i hi i (Finset.mem_sdiff.mpr ⟨h, hr⟩)).false
    simp [l, hr, hn]
  have hq' (i) (hi : i ∈ q.s \ R) : l i = q.l i ++ [a i] := by
    obtain ⟨h, h'⟩ := Finset.mem_sdiff.mp hi
    simp [l, h, h']
  have hq'' (i) (hi : i ∈ q.s) : q.l i <+: l i := by
    by_cases h : i ∈ R
    · rw [hp' i (hp h), he i h]
    · rw [hq' i (Finset.mem_sdiff.mpr ⟨hi, h⟩)]
      exact ⟨_, rfl⟩
  refine ⟨⟨p.s ∪ q.s, l, ?_⟩, ⟨Finset.subset_union_left, ?_⟩,
    ⟨Finset.subset_union_right, hq''⟩⟩
  · intro i hi j hj hji
    by_cases hip : i ∈ p.s
    · rw [hp' i hip]
      refine p.safe i hip j ?_ hji
      rcases Finset.mem_union.mp hj with h | h
      · exact h
      by_contra hn
      exact (hlt i hip j (Finset.mem_sdiff.mpr ⟨h, fun hr ↦ hn (hp hr)⟩)).not_ge hji.le
    have hiq := (Finset.mem_union.mp hi).resolve_left hip
    by_cases hjq : j ∈ q.s
    · exact ((P.c i).tree.shrink (hq'' i hiq)).trans (q.safe i hiq j hjq hji)
    have hjs : j ∈ p.s \ R :=
      Finset.mem_sdiff.mpr ⟨(Finset.mem_union.mp hj).resolve_right hjq, fun hr ↦ hjq (hq hr)⟩
    have his : i ∈ q.s \ R := Finset.mem_sdiff.mpr ⟨hiq, fun hr ↦ hip (hp hr)⟩
    rw [hq' i his]
    exact (ha i his).trans (iInter₂_subset j hjs)
  · intro i hi
    change p.l i <+: l i
    rw [hp' i hi]

end Cond

end TopologyByExample.ChoquetSpread
