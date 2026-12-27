/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Monomials

/-!
# Reindexing and transporting cohomology bases

A family indexed by a different type inherits a basis by any bijection
preserving degrees and entries. Separate spanning and independence
statements allow surplus indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {X : SSet.{0}} {I J K : Type*}

namespace Family

variable {U : Family X I} {V : Family X J} {n : ℕ}

theorem map_total (e : I ↪ J) (h : ∀ i, V.val (e i) = U.val i) (s : Finset I) :
    V.total (s.map e) = U.total s := by simp only [total, sum_map, h]

theorem map_at (e : I ↪ J) (h : ∀ i, V.deg (e i) = U.deg i)
    {s : Finset I} (hs : U.At n s) : V.At n (s.map e) := by
  intro j hj
  obtain ⟨i, hi, rfl⟩ := mem_map.mp hj
  exact (h i).trans (hs i hi)

theorem map_spans (e : I ↪ J) (hd : ∀ i, V.deg (e i) = U.deg i)
    (hv : ∀ i, V.val (e i) = U.val i) (hs : U.Spans n) : V.Spans n := by
  intro x hx
  obtain ⟨s, hs, he⟩ := hs x hx
  exact ⟨_, map_at e hd hs, (map_total e hv s).trans he⟩

theorem map_independent (e : I ↪ J) (hd : ∀ i, V.deg (e i) = U.deg i)
    (hv : ∀ i, V.val (e i) = U.val i) (hs : V.Independent n) : U.Independent n := by
  intro s h he
  have ht := hs (map_at e hd h) ((map_total e hv s).trans he)
  simpa using ht

theorem Basis.transport (h : V.Basis) (e : I ≃ J) (hd : ∀ i, V.deg (e i) = U.deg i)
    (hv : ∀ i, V.val (e i) = U.val i) : U.Basis := by
  refine ⟨fun n ↦ map_spans e.symm.toEmbedding ?_ ?_ (h.spans n),
    fun n ↦ map_independent e.toEmbedding hd hv (h.independent n)⟩
  · intro j
    simpa using (hd (e.symm j)).symm
  · intro j
    simpa using (hv (e.symm j)).symm

theorem Basis.reindex (h : V.Basis) (e : I ≃ J) : (V.reindex e).Basis :=
  h.transport e (fun _ ↦ rfl) (fun _ ↦ rfl)

theorem times_unit (h : (U.times (unit X)).Basis) : U.Basis := by
  refine h.transport (Equiv.prodPUnit I).symm ?_ ?_
  · intro i
    exact Nat.add_zero _
  · intro i
    exact mul_one _

theorem unit_times (h : ((unit X).times U).Basis) : U.Basis := by
  refine h.transport ((Equiv.prodPUnit I).symm.trans (Equiv.prodComm _ _)) ?_ ?_
  · intro i
    exact Nat.zero_add _
  · intro i
    exact one_mul _

theorem Basis.times_unit (h : U.Basis) : (U.times (unit X)).Basis := by
  refine h.transport (Equiv.prodPUnit I) ?_ ?_
  · intro i
    exact (Nat.add_zero _).symm
  · intro i
    exact (mul_one _).symm

theorem Basis.unit_times (h : U.Basis) : ((unit X).times U).Basis := by
  refine h.transport ((Equiv.prodComm _ _).trans (Equiv.prodPUnit I)) ?_ ?_
  · intro i
    exact (Nat.zero_add _).symm
  · intro i
    exact (one_mul _).symm

end Family

end TopologyByExample.CellLike
