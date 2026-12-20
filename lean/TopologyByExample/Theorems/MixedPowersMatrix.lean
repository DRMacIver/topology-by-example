/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.TbeOp0838
import Mathlib.Analysis.Real.Cardinality

/-!
# Matching observations with a prescribed alphabet

The alphabet need not contain every nonzero letter of a group. The crucial condition
is that each observation on a column can be preserved while moving all entries
outside a specified root into the alphabet. We allow arbitrary observations and
separate this matching lemma from its group applications.

The proof adapts the matching argument in PatternGroups, developed with Codex
(OpenAI's AI model) under the direction of Deklan Webster and David R. MacIver.
This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.MixedPowers
open OpenProblems.Solutions.TbeOp0838

variable {V W : Type} [Zero V] (q : unitInterval → V) (c : Index → Index → unitInterval)

/-- A column has prescribed letters from the range of `q` above the diagonal. -/
def column (β α : Index) : V := if α < β then q (c α β) else 0

private theorem table_bound {A B : Type} [Countable A] [Countable B] :
    #(A → B) ≤ 𝔠 := by
  rw [mk_arrow, lift_id, lift_id]
  exact (power_le_power_right (mk_le_aleph0.trans aleph0_lt_continuum.le)).trans
    ((power_le_power_left continuum_ne_zero mk_le_aleph0).trans continuum_power_aleph0.le)

/-- Two members of a long family of countably supported observations agree on all
tests of the later one, provided that each observation allows replacements. -/
theorem match_points [Countable V] [Countable W] (hc : Patterns c)
    (f : Index → (Index → V) → W)
    (replace : ∀ i β R, ∃ y, EqOn y (column q c β) R ∧
      (∀ α ∉ R, y α ∈ range q) ∧ f i y = f i (column q c β))
    (H : Index → Set Index) (hH : ∀ i, (H i).Countable)
    (hf : ∀ i u v, EqOn u v (H i) → f i u = f i v)
    (F : Index → Set Index) (hF : ∀ i, (F i).Countable) :
    ∃ i j, i < j ∧ ∀ β ∈ F j, f i (column q c β) = f j (column q c β) := by
  classical
  let U (i : Index) := insert i (H i ∪ F i)
  obtain ⟨T, R, P, hp, a, ht, hr, hR, ha, hcross⟩ :=
    hc U (fun i ↦ ((hH i).union (hF i)).insert i) (fun _ ↦ mem_insert _ _)
  have := hr.to_subtype
  let J := ↥R ⊕ P
  let b (i : Index) : J → Index := Sum.elim Subtype.val (a i)
  choose y hy hn he using fun i β ↦ replace i β R
  let values (i : Index) (s : J) := f i (column q c (b i s))
  let matrix (i : Index) (p : J × J) := y i (b i p.1) (b i p.2)
  let test (i : Index) := (values i, matrix i)
  have hcard : #((J → W) × (J × J → V)) < L := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_of_le aleph0_lt_continuum.le table_bound table_bound).trans_lt
      ((Order.lt_succ 𝔠).trans ((Order.lt_succ K).trans (Order.lt_succ M)))
  obtain ⟨⟨v, z⟩, hs⟩ := thin ht test hcard
  let m (u p : P) := Function.invFun q (z (.inr p, .inr u))
  obtain ⟨i, hi, j, hj, hij, hm⟩ := hcross _ inter_subset_left hs m
  have hvi : values i = v := congrArg Prod.fst (show test i = (v, z) from hi.2)
  have hvj : values j = v := congrArg Prod.fst (show test j = (v, z) from hj.2)
  have hzi : matrix i = z := congrArg Prod.snd (show test i = (v, z) from hi.2)
  have hzj : matrix j = z := congrArg Prod.snd (show test j = (v, z) from hj.2)
  have hv := congrFun (hvi.trans hvj.symm)
  refine ⟨i, j, hij, ?_⟩
  intro β hβ
  have hb : β ∈ U j := mem_insert_of_mem _ (Or.inr hβ)
  rw [(ha j hj.1).1] at hb
  rcases hb with h | ⟨p, rfl⟩
  · exact hv (.inl ⟨β, h⟩)
  refine Eq.trans ?_ (hv (.inr p))
  change f i (column q c (a j p)) = f i (column q c (a i p))
  rw [← he i (a i p)]
  apply hf
  intro α hα
  have hu : α ∈ U i := mem_insert_of_mem _ (Or.inl hα)
  rw [(ha i hi.1).1] at hu
  rcases hu with hr' | ⟨u, rfl⟩
  · exact ((hy j (a j p) hr').symm).trans
      (congrFun (hzj.trans hzi.symm) (.inr p, .inl ⟨α, hr'⟩))
  have hne : a i u ∉ R := fun h ↦ ((ha i hi.1).2.2 u).not_gt (hR i hi.1 _ h)
  rw [column, ite_eq_left (hm u p).1, (hm u p).2]
  unfold m
  rw [← hzi]
  exact Function.invFun_eq (hn i (a i p) (a i u) hne)

end TopologyByExample.MixedPowers
