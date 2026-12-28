/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredTrees.Guard
public import TopologyByExample.Forcing.TestSystems.Tables
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Reading tables of names of small lists

A single sequence gives a constant family of rows. A double sequence gives
a family indexed by the first coordinate. In both cases the relation and
the decisions it records have parameters in the submodel.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.MeasuredTrees

open Forcing Forcing.TransitiveModel Forcing.PartitionTight Forcing.RandomGuess
open Forcing.CreatureQSet Forcing.PPointLimit

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {y : ℕ → Bool}
  {d D N θ J : ZFSet.{u}} {S : Set Str} {Q : ForcingPoset W}

/-- The analogue of `ar_of_definable` for ternary relations. -/
theorem ar_three {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 W R) :
    Ar (reals W) fun p : ℕ × ℕ × ℕ ↦ R (zfNat p.1) (zfNat p.2.1) (zfNat p.2.2) := by
  have hω := omega_mem (M := W)
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := W) (f := Nat.pair) Primrec₂.natPair
  have h := arithClosed_reals (V := W)
  refine ((ar_of_definable (V := W) (R := fun i z ↦ ∃ a ∈ ZFSet.omega.{u},
    ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair a b) z ∈ φ ∧ R i a b)
    (by zfdef [hR])).comp h (f := fun p : ℕ × ℕ × ℕ ↦ (p.1, Nat.pair p.2.1 p.2.2))
      (by arith h [Primrec₂.natPair])).of_iff fun p ↦ ?_
  simp only [exists_mem_omega, hp, Nat.pair_eq_pair, and_assoc]
  exact ⟨fun ⟨_, _, rfl, rfl, h⟩ ↦ h, fun h ↦ ⟨_, _, rfl, rfl, h⟩⟩

/-- Enumerate all tables for one system in the elementary submodel. -/
theorem number_tables {A R : ZFSet.{u}} (h : Model W θ N) (ha : A ∈ W) (hr : R ∈ W)
    (hd : D ∈ N)
    (ht : Table Q ZFSet.omega A R D) :
    Nonempty (Numbering W (ZFSet.sep (Table Q ZFSet.omega A R) N)) := by
  have hp := Q.P_mem
  have hl := Q.le_mem
  have ho := omega_mem (M := W)
  have hj := prod_mem hp (prod_mem ho ha)
  refine Numbering.exists_of_model h (sep_mem_of_definable ?_ h.elem.1)
    ZFSet.sep_subset (ZFSet.mem_sep.mpr ⟨hd, ht⟩)
  rw [show Table Q ZFSet.omega A R = TableB Q.P Q.le
    (ZFSet.prod Q.P (ZFSet.prod ZFSet.omega A)) ZFSet.omega A R from
      funext fun _ ↦ propext tableB_iff.symm]
  unfold TableB
  zfdef

/-- The constant empty relation supplies a table in every submodel. -/
theorem number_hits (h : ArithModel W θ N) (hp : Q.P ∈ N) (hi : (tests V y S d).IsIn W) :
    Nonempty (Numbering W (ZFSet.sep
      (Table Q ZFSet.omega (tests V y S d).B (tests V y S d).U) N)) := by
  have hm := h.model
  have he : (∅ : ZFSet.{u}) ∈ N := h.nat 0
  have hs : ({∅} : ZFSet.{u}) ∈ N := by
    simpa using elemSubmodel_upair_mem hm.mem hm.regular hm.omega hm.elem.2.2 he he
  have ha : (∅ : ZFSet.{u}) ∈ (tests V y S d).B :=
    (mem_powersetIn omega_mem).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  refine number_tables hm hi.B hi.U (hm.prod_mem hp (hm.prod_mem h.omega hs))
    ⟨fun z hz ↦ ?_, fun {p q x} hq hx ↦ ?_, fun h h' ↦ ?_, fun {p i a} h ↦ ?_,
      fun p hp i hi ↦ ?_⟩
  · obtain ⟨p, hp, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨i, hi, a, ha', rfl⟩ := ZFSet.mem_prod.mp hx
    obtain rfl := ZFSet.mem_singleton.mp ha'
    exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩⟩
  · exact ZFSet.pair_mem_prod.mpr ⟨hq.mem_left, (ZFSet.pair_mem_prod.mp hx).2⟩
  · simp only [ZFSet.pair_mem_prod, ZFSet.mem_singleton] at h h'
    exact h.2.2.trans h'.2.2.symm
  · obtain ⟨hi, ha⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp h).2
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    obtain rfl := ZFSet.mem_singleton.mp ha
    have h0 : natSet.{u} ∅ = ∅ := by ext; simp [natSet]
    rw [← h0, mem_testsU]
    exact ⟨show natSet.{u} ∅ ∈ V by rw [h0]; exact empty_mem V,
      fun c ↦ by simp [valueAt, weight]⟩
  exact ⟨_, _, Q.le_refl p hp, ZFSet.pair_mem_prod.mpr
    ⟨hp, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mpr rfl⟩⟩⟩

namespace Rows

/-- A table of names on the natural numbers, with the rate recorded as a constraint. -/
def of_table {A ρ X : ZFSet.{u}} {s : ℕ → ℕ → Prop} (ha : A ⊆ ZFSet.omega) (hx : X ∈ N)
    (ht : Table Q ZFSet.omega A ρ X) (hs : ∀ m a, ZFSet.pair (zfNat m) (zfNat a) ∈ ρ → s m a) :
    Rows N Q s where
  K p _ m a := ZFSet.pair p (ZFSet.pair m a) ∈ X
  form _ _ _ _ := by have hne : ∃ x, x ∈ N := ⟨_, hx⟩; bdef hne
  dense p hp _ m := by
    obtain ⟨q, a, hq, ha'⟩ := ht.dense p hp _ (zfNat_mem_omega m)
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (ha (ht.mem ha').2.2)
    exact ⟨q, a, hq, ha'⟩
  down := fun ⦃_ _ _ _ _⦄ hq ha ↦ ht.down hq ha
  uniq := by
    rintro p q e m a b ⟨w, -, h1, h2⟩ ha hb
    exact ht.unique (ht.down h1 ha) (ht.down h2 hb)
  small := fun ⦃_ _ _ _⦄ ha ↦ hs _ _ (ht.small ha)

/-- Read a single table repeatedly. -/
noncomputable def single (hd : D ∈ N)
    (ht : Table Q ZFSet.omega (tests V y S d).A (tests V y S d).W D) : Rows N Q :=
  of_table (natSet_subset _) hd ht fun _ _ ha ↦ (mem_testsW.mp ha).2

/-- Read a table indexed by pairs of natural numbers. -/
def multiple (h : ArithModel W θ N) (hd : D ∈ N)
    (ht : Table Q natPairs (tests V y S d).A (wide (tests V y S d).A (tests V y S d).W) D) :
    Rows N Q where
  K p e m a := ∃ x ∈ natPairs, x = ZFSet.pair e m ∧ ZFSet.pair p (ZFSet.pair x a) ∈ D
  form _ _ _ _ := by
    have hne := h.nonempty
    have hx : natPairs.{u} ∈ N := h.model.prod_mem h.omega h.omega
    bdef hne
  dense p hp e m := by
    have hx := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega.{u} e, zfNat_mem_omega m⟩
    obtain ⟨q, a, hq, ha⟩ := ht.dense p hp _ hx
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp (natSet_subset _ (ht.mem ha).2.2)
    exact ⟨q, a, hq, _, hx, rfl, ha⟩
  down := by
    rintro _ _ _ _ _ hq ⟨x, hx, rfl, ha⟩
    exact ⟨_, hx, rfl, ht.down hq ha⟩
  uniq := by
    rintro p q e m a b ⟨w, -, h1, h2⟩ ⟨x, _, rfl, ha⟩ ⟨x, _, rfl, hb⟩
    exact ht.unique (ht.down h1 ha) (ht.down h2 hb)
  small := by
    rintro _ _ _ _ ⟨_, _, rfl, ha⟩
    exact (mem_testsW.mp (mem_wide.mp (ht.small ha)).2.2.2).2

end Rows

end TopologyByExample.MeasuredTrees
