/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Primitive
public import TopologyByExample.Theorems.CellLike.FiniteReduction

/-!
# Recognizing the primitive subspace

If a square-free basis consists of products of primitive generators,
its only primitive monomials are the individual generators. Comparing
the two expansions in a product basis proves the assertion even for
a linear combination of monomials.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {X : SSet.{0}} {I : Type*} {n : ℕ} {m : X ⊗ X ⟶ X} {a b : H X}

namespace Primitive

theorem zero (m : X ⊗ X ⟶ X) : Primitive m 0 := by
  unfold Primitive
  rw [map_zero, map_zero, map_zero, add_zero]

theorem add (ha : Primitive m a) (hb : Primitive m b) : Primitive m (a + b) := by
  unfold Primitive at *
  rw [map_add, ha, hb, add_add_add_comm, map_add, map_add]

theorem sum {x : I → H X} {s : Finset I} (h : ∀ i ∈ s, Primitive m (x i)) :
    Primitive m (∑ i ∈ s, x i) := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [sum_empty]; exact zero m
  | @insert i s hi ih =>
    rw [sum_insert hi]
    exact (h _ (mem_insert_self _ _)).add (ih fun j hj ↦ h _ (mem_insert_of_mem hj))

theorem iterated (ha : Primitive m a) (w : List ℕ) : Primitive m (Iterated.eval w a) := by
  unfold Primitive
  rw [← Iterated.eval_act, ← Iterated.eval_act w (fst X X), ← Iterated.eval_act w (snd X X),
    show act m a = _ from ha, map_add]

end Primitive

namespace Family

variable (U : Family X I)

/-- Singleton indices in a square-free family. -/
def singletonIndex (I : Type*) : I ↪ Finset I :=
  ⟨fun i ↦ {i}, fun _ _ e ↦ singleton_inj.mp e⟩

theorem simple_single_degree (i : I) : U.simple.deg (singletonIndex I i) = U.deg i :=
  sum_singleton _ _

theorem simple_single_value (i : I) : U.simple.val (singletonIndex I i) = U.val i :=
  prod_singleton _ _

theorem independent_of_simple (h : U.simple.Independent n) : U.Independent n :=
  map_independent (singletonIndex I) U.simple_single_degree U.simple_single_value h

theorem primitive_span (hf : U.LocallyFinite) (hb : U.simple.Basis)
    (hp : ∀ i, Primitive m (U.val i)) (ha : Pure n a.val) (h : Primitive m a) :
    ∃ s, U.At n s ∧ U.total s = a := by
  classical
  obtain ⟨u, hu, rfl⟩ := hb.spans n a ha
  have he : Distribution.expand u = Distribution.axes u := by
    apply U.mixed.injective ((U.mixed_basis hf hb).independent n)
      (U.expand_deg hu) (U.axes_deg hu)
    rw [U.expand_total m hp, U.axes_total]
    exact h
  obtain ⟨s, rfl⟩ := finite_preimage (singletonIndex I) (s := u) (by
    intro t ht
    obtain ⟨i, hi⟩ := Distribution.singleton_of_equal he ht
    exact ⟨i, hi.symm⟩)
  exact ⟨s, fun i hi ↦ (U.simple_single_degree i).symm.trans
    (hu _ (mem_map_of_mem _ hi)), (map_total _ U.simple_single_value s).symm⟩

end Family

end TopologyByExample.CellLike
