/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Transgressive

/-!
# Leading boundary of a word of transgressive factors

At the smallest weight, differentiate exactly one factor of minimal
degree. Move each new base factor to the left using the fibre chart
calculation. The remaining factors retain their order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I K : Type*} {V : Family X I} [LinearOrder K]

namespace Transgressive

variable (T : Transgressive C K) (L : Lifts C V) {q : ℕ} {k j : K} {s : Finset K}

omit [LinearOrder K] in
theorem move_left (k j : K) {u : Co E} {n : ℕ} (hu : Pure n u) (hd : W f 2 (d u)) :
    EqF f (T.base.deg j) (T.base.deg j) (cup (T.b k) (cup (pull f (T.a j)) u))
      (cup (pull f (T.a j)) (cup (T.b k) u)) := by
  have hp := (T.norm_a j).pure
  have hb := (T.norm_b k).pure
  have he := (T.trace k).commute hp (T.norm_a j).nrm hb (T.pure_v k) (T.cycle_v k)
  have h := he.cup_right (W.base f u) hd (by omega)
  rw [hb.cup_assoc (hp.pull f) hu, (hp.pull f).cup_assoc hb hu] at h
  exact h

theorem move_insert (i : I) (h : ∀ j ∈ s, k < j) (hj : j ∈ s) :
    EqF f (T.base.deg j) (T.base.deg j)
      (cup (T.b k) (cup (pull f (T.a j)) (word T.b (L.b i) (s.erase j))))
      (cup (pull f (T.a j)) (word T.b (L.b i) ((insert k s).erase j))) := by
  rw [erase_insert_of_ne (h _ hj).ne, word_insert _ _ (s := s.erase j)
    (fun l hl ↦ h l (mem_of_mem_erase hl))]
  exact T.move_left k j ((T.lifts L).normal (s.erase j, i)).pure
    ((T.lifts L).weight (s.erase j, i))

omit [LinearOrder K] in
theorem prepend (k : K) {a b : Co E} (h : EqF f q q a b) :
    EqF f q q (cup (T.b k) a) (cup (T.b k) b) := by
  have he := h.cup_left (W.base f (T.b k)) ((T.weight k).mono (T.two_le k)) (by omega)
  simpa only [zero_add] using he

theorem word_boundary (hL : L.Closed) (i : I) (hs : ∀ k ∈ s, q ≤ T.base.deg k) :
    EqF f q q (d (word T.b (L.b i) s))
      (∑ j ∈ s with T.base.deg j = q, cup (pull f (T.a j))
        (word T.b (L.b i) (s.erase j))) := by
  induction s using Finset.induction_on_min with
  | empty =>
    rw [word_empty, hL, filter_empty, sum_empty]
    exact EqF.refl _
  | insert k s h ih =>
    have hk : k ∉ s := fun e ↦ (h k e).false
    have he := T.prepend k (ih fun j hj ↦ hs _ (mem_insert_of_mem hj))
    rw [map_sum] at he
    have ht : EqF f q q (cup (T.b k) (d (word T.b (L.b i) s)))
        (∑ j ∈ s with T.base.deg j = q, cup (pull f (T.a j))
          (word T.b (L.b i) ((insert k s).erase j))) := by
      refine he.trans (EqF.sum fun j hj ↦ ?_)
      obtain ⟨hj', hjq⟩ := mem_filter.mp hj
      rw [← hjq]
      exact T.move_insert L i h hj'
    rw [word_insert _ _ h, d_cup, filter_insert]
    split
    · rw [sum_insert (fun e ↦ hk (mem_filter.mp e).1), erase_insert hk, T.differential]
      exact (EqF.refl _).add ht
    · rename_i hne
      have hw := (T.weight k).mono (show q + 1 ≤ T.base.deg k by
        have := hs k (mem_insert_self _ _)
        omega)
      have hz : W f (q + 1) (cup (d (T.b k)) (word T.b (L.b i) s)) :=
        hw.rel.cup_right _
      simpa only [zero_add] using (EqF.of_higher hz).add ht

end Transgressive

end TopologyByExample.CellLike
