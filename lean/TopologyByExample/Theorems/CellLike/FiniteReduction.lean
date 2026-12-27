/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Split

/-!
# Reducing a fixed degree to a smaller simplicial space

A retraction inverse on simplices of dimension n is already inverse
on cohomology in that degree. It suffices to match precisely those
generators that can occur in products of degree n.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {X Y : SSet.{0}} {I J : Type*} {n : ℕ}

theorem act_of_identity_on (f : X ⟶ X) (h : ∀ x : X _⦋n⦌, f.app _ x = x)
    (a : H X) (ha : Pure n a.val) : act f a = a := by
  have he : pull f a.val = a.val := by
    funext z
    obtain ⟨m, x, rfl⟩ := z.mk_surjective
    by_cases hm : m = n
    · subst m
      rw [pull_mk, h]
    · exact ((ha.pull f) _ hm).trans (ha _ hm).symm
  rw [act_def, he, H.cl_val_eq]

theorem finite_preimage (e : I ↪ J) {s : Finset J}
    (h : ∀ j ∈ s, ∃ i, e i = j) : ∃ t : Finset I, t.map e = s := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨∅, map_empty _⟩
  | @insert j s hj ih =>
    obtain ⟨i, hi⟩ := h j (mem_insert_self _ _)
    obtain ⟨t, ht⟩ := ih fun k hk ↦ h k (mem_insert_of_mem hk)
    exact ⟨insert i t, by rw [map_insert, hi, ht]⟩

namespace Family

variable {U : Family X J} {V : Family Y I}

theorem reduce_degree (f : X ⟶ Y) (r : Y ⟶ X) (hr : r ≫ f = 𝟙 _)
    (hn : ∀ x : X _⦋n⦌, (f ≫ r).app _ x = x) (e : I ↪ J)
    (hd : ∀ i, U.deg (e i) = V.deg i) (hv : ∀ i, U.val (e i) = act f (V.val i))
    (he : ∀ j, U.deg j = n → ∃ i, e i = j) (hV : V.Basis) :
    U.Spans n ∧ U.Independent n := by
  constructor
  · apply map_spans (U := V.pull f) e hd hv
    intro x hx
    obtain ⟨s, hs, hs'⟩ := hV.spans n (act r x) (pure_act _ hx)
    exact ⟨s, hs, by rw [total_pull, hs', ← act_comp, act_of_identity_on _ hn x hx]⟩
  · intro s hs heq
    obtain ⟨t, rfl⟩ := finite_preimage e (fun j hj ↦ he j (hs j hj))
    have ht : V.At n t := fun i hi ↦ (hd i).symm.trans (hs _ (mem_map_of_mem e hi))
    rw [map_total (U := V.pull f) e hv, total_pull] at heq
    have h := congrArg (act r) heq
    rw [← act_comp, hr, act_id, map_zero] at h
    rw [hV.independent n ht h, map_empty]

theorem simple_map_degree (e : I ↪ J) (hd : ∀ i, U.deg (e i) = V.deg i)
    (s : Finset I) : U.simple.deg (s.map e) = V.simple.deg s := by
  simp only [simple, sum_map, hd]

theorem simple_map_value (f : X ⟶ Y) (e : I ↪ J)
    (hv : ∀ i, U.val (e i) = act f (V.val i))
    (s : Finset I) : U.simple.val (s.map e) = act f (V.simple.val s) := by
  simp only [simple, prod_map, hv]
  exact (map_prod (actAlg f) V.val s).symm

theorem reduce_simple (f : X ⟶ Y) (r : Y ⟶ X) (hr : r ≫ f = 𝟙 _)
    (hn : ∀ x : X _⦋n⦌, (f ≫ r).app _ x = x) (e : I ↪ J)
    (hd : ∀ i, U.deg (e i) = V.deg i) (hv : ∀ i, U.val (e i) = act f (V.val i))
    (he : ∀ j, U.deg j ≤ n → ∃ i, e i = j) (hV : V.simple.Basis) :
    U.simple.Spans n ∧ U.simple.Independent n := by
  classical
  refine reduce_degree f r hr hn (mapEmbedding e).toEmbedding
    (simple_map_degree e hd) (simple_map_value f e hv) ?_ hV
  intro s hs
  refine finite_preimage e fun j hj ↦ he j ?_
  rw [U.simple_deg_erase hj] at hs
  omega

end Family

end TopologyByExample.CellLike
