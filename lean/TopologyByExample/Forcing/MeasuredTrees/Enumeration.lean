/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.ArithFusion
public import TopologyByExample.Forcing.MeasuredTrees.Poset
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Numbering the conditions in the submodel

A countable elementary submodel is an internal countable set. Numbering its
members reduces the choice of conditions from dense sets to arithmetic choice,
including when the dense sets are given by a relation outside the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.CreatureQSet Forcing.PPointLimit
open Forcing.PartitionTight Forcing.RandomGuess

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N E p D : ZFSet.{u}} {M : CTM.{u}}

/-- The converse of `RandomGuess.exists_rel`, with a definable relation. -/
theorem ar_of_definable {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R) :
    Ar (reals V) fun p : ℕ × ℕ ↦ R (zfNat p.1) (zfNat p.2) := by
  have hω := omega_mem (M := V)
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  have hS : {n | R (zfNat n.unpair.1) (zfNat n.unpair.2)} ∈ reals V := by
    refine mem_reals (P := fun z ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair a b) z ∈ φ ∧ R a b) (by zfdef [hR]) fun n ↦ ?_
    simp only [exists_mem_omega, hp]
    exact ⟨fun ⟨a, b, e, h⟩ ↦ by simp [e, h], fun h ↦ ⟨_, _, (Nat.pair_unpair n).symm, h⟩⟩
  have h := arithClosed_reals (V := V)
  exact ((ar_mem hS).comp h (f := fun p : ℕ × ℕ ↦ Nat.pair p.1 p.2)
    (by arith h [Primrec₂.natPair])).of_iff fun p ↦ by simp

/-- An enumeration of a countable set in the model. -/
structure Numbering (V : Set ZFSet.{u}) (E : ZFSet.{u}) where
  /-- The graph of the surjection from `ω` onto `E`. -/
  graph : ZFSet.{u}
  carrier : E ∈ V
  mem : graph ∈ V
  onto : IsSurjection ZFSet.omega E graph

namespace Numbering

theorem exists_of_model (hm : Model V θ N) (hE : E ∈ V) (hs : E ⊆ N) (hp : p ∈ E) :
    Nonempty (Numbering V E) := by
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hE omega_mem hp
    (isCountableIn_of_subset hE hm.elem.1 hs hm.elem.2.1)
  exact ⟨e, hE, he, hen⟩

variable (e : Numbering V E)

/-- The `i`-th member. -/
noncomputable def x (i : ℕ) := apply e.graph (zfNat i)

section
omit [TransitiveModel V]

theorem hit (i) : e.x i ∈ E := apply_mem_codomain e.onto.1 (zfNat_mem_omega i)

theorem pair (i) : ZFSet.pair (zfNat i) (e.x i) ∈ e.graph :=
  pair_apply_mem (isFunction_of_isFunc e.onto.1) ((dom_eq_of_isFunc e.onto.1).symm ▸
    zfNat_mem_omega i)

theorem eq {i} (h : ZFSet.pair (zfNat i) p ∈ e.graph) : e.x i = p :=
  (isFunction_of_isFunc e.onto.1).2 _ _ _ (e.pair i) h

theorem surj (hp : p ∈ E) : ∃ i, e.x i = p := by
  obtain ⟨n, hn, hn'⟩ := e.onto.2 _ hp
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨i, e.eq hn'⟩

end

theorem ar {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R) :
    Ar (reals V) fun p : ℕ × ℕ ↦ R (zfNat p.1) (e.x p.2) := by
  have he := e.mem
  have hE := e.carrier
  refine (ar_of_definable (V := V) (R := fun n i ↦ ∃ a ∈ E,
    ZFSet.pair i a ∈ e.graph ∧ R n a) (by zfdef [hR])).of_iff fun p ↦ ?_
  exact ⟨fun ⟨a, _, h, hr⟩ ↦ by rwa [e.eq h], fun h ↦ ⟨_, e.hit _, e.pair _, h⟩⟩

/-- The dense relation on indices. -/
def task (D : ZFSet.{u}) (n i : ℕ) := ZFSet.pair (zfNat n) (e.x i) ∈ D

theorem ar_task (hD : D ∈ V) : Ar (reals V) fun p : ℕ × ℕ ↦ e.task D p.1 p.2 :=
  e.ar (R := fun n a ↦ ZFSet.pair n a ∈ D) (by zfdef)

/-- The mass of the `i`-th condition. -/
noncomputable def A (i : ℕ) := mass (e.x i)

variable {hV : M.carrier ⊆ V} (e : Numbering V (N ∩ (measured hV).P))

theorem inN (i) : e.x i ∈ N := (ZFSet.mem_inter.mp (e.hit i)).1

theorem inP (i) : e.x i ∈ (measured hV).P := (ZFSet.mem_inter.mp (e.hit i)).2

theorem valid (i) : IsCond (e.x i) := ((mem_measured hV).mp (e.inP i)).2

theorem ar_mass : ArR (reals V) fun p : ℕ × Str ↦ e.A p.1 p.2 := by
  have h := arithClosed_reals (V := V)
  have h1 := e.ar (R := fun n a ↦ n ∈ a) (by zfdef)
  exact ArR.sequence h (C := fun i ↦ nums (e.x i)) (h1.comp h
    (f := fun p : ℕ × ℕ ↦ (p.2, p.1)) (by arith h)) fun i ↦ (e.valid i).2

theorem mass_in (hm : ArithModel V θ N) (i) : e.A i ∈ masses (reals N) :=
  mass_mem_submodel hm (e.inN i) (e.valid i)

theorem represents (hm : ArithModel V θ N) {m} (hm' : m ∈ masses (reals N)) (h : 0 < m []) :
    ∃ i, e.A i = m := by
  obtain ⟨i, hi⟩ := e.surj (ZFSet.mem_inter.mpr ⟨cond_mem_submodel hm hm',
    cond_mem_measured hV (masses_submodel hm hm') h⟩)
  exact ⟨i, by rw [A, hi, mass_cond hm'.1 h]⟩

end Numbering

end TopologyByExample.MeasuredTrees
