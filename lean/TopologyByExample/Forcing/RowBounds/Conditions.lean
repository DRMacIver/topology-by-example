/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Lists
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# A forcing for comparisons with delays

A single finite table carries test values, upper bounds and delays.
Use the tags zero, one and two respectively. Other tags are immaterial.
An inequality in the wrong direction must have an explicit witness
in the delay table.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

noncomputable section

universe u

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- The two labels and the tag are the arguments, the last entry is the value. -/
def cell (x y r w : ZFSet.{u}) := ZFSet.pair (ZFSet.pair x y) (ZFSet.pair r w)

theorem cell_inj {x y r w a b c d : ZFSet.{u}} :
    cell x y r w = cell a b c d ↔ x = a ∧ y = b ∧ r = c ∧ w = d := by
  simp only [cell, ZFSet.pair_inj, and_assoc]

/-- A set containing every possible entry. -/
def entries (κ : ZFSet.{u}) := ZFSet.prod (ZFSet.prod κ κ) (ZFSet.prod ZFSet.omega ZFSet.omega)

theorem mem_entries {κ p : ZFSet.{u}} :
    p ∈ entries κ ↔ ∃ x ∈ κ, ∃ y ∈ κ, ∃ r ∈ ZFSet.omega, ∃ w ∈ ZFSet.omega,
      p = cell x y r w := by
  constructor
  · intro hp
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ha
    obtain ⟨r, hr, w, hw, rfl⟩ := ZFSet.mem_prod.mp hb
    exact ⟨x, hx, y, hy, r, hr, w, hw, rfl⟩
  rintro ⟨x, hx, y, hy, r, hr, w, hw, rfl⟩
  exact ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, ZFSet.pair_mem_prod.mpr ⟨hr, hw⟩⟩

theorem cell_mem {κ x y r w : ZFSet.{u}} :
    cell x y r w ∈ entries κ ↔ x ∈ κ ∧ y ∈ κ ∧ r ∈ ZFSet.omega ∧ w ∈ ZFSet.omega := by
  simp only [cell, entries, ZFSet.pair_mem_prod, and_assoc]

/-- The label s does not occur in the enumeration at i. -/
def Outside (e i s : ZFSet.{u}) :=
  ∀ j ∈ ZFSet.omega, apply e (ZFSet.pair i j) ≠ s

/-- The delay in column s must exceed an occurrence if s is listed. -/
def Late (e i s w : ZFSet.{u}) :=
  Outside e i s ∨ ∃ j ∈ ZFSet.omega, j ∈ w ∧ apply e (ZFSet.pair i j) = s

/-- A reason for allowing the test value at i,n to be strictly greater
than the bound at s,k. Either n precedes the delay at s or it has
passed the delay at the k-th child, and k differs from n. -/
def Excused (e p i n s k : ZFSet.{u}) :=
  (∃ w ∈ ZFSet.omega, cell i s (zfNat 2) w ∈ p ∧ n ∈ w) ∨
  (n ≠ k ∧ ∃ w ∈ ZFSet.omega, cell i (apply e (ZFSet.pair s k)) (zfNat 2) w ∈ p ∧ n ∉ w)

theorem Excused.mono {e p q i n s k : ZFSet.{u}} (h : Excused e p i n s k)
    (hp : p ⊆ q) : Excused e q i n s k := by
  rcases h with ⟨w, hw, hm, hn⟩ | ⟨hne, w, hw, hm, hn⟩
  · exact .inl ⟨w, hw, hp hm, hn⟩
  exact .inr ⟨hne, w, hw, hp hm, hn⟩

/-- Values at a fixed coordinate and tag must agree. -/
def Single (κ p : ZFSet.{u}) : Prop :=
  ∀ x ∈ κ, ∀ y ∈ κ, ∀ r ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, ∀ b ∈ ZFSet.omega,
    cell x y r a ∈ p → cell x y r b ∈ p → a = b

/-- Delays must respect the enumeration. -/
def Delayed (κ e p : ZFSet.{u}) : Prop :=
  ∀ i ∈ κ, ∀ s ∈ κ, ∀ w ∈ ZFSet.omega, cell i s (zfNat 2) w ∈ p → Late e i s w

/-- Every reversed comparison outside the enumeration must be justified by delays. -/
def Protected (κ e p : ZFSet.{u}) : Prop :=
  ∀ i ∈ κ, ∀ n ∈ ZFSet.omega, ∀ s ∈ κ, ∀ k ∈ ZFSet.omega,
    ∀ a ∈ ZFSet.omega, ∀ c ∈ ZFSet.omega,
      cell i n (zfNat 0) a ∈ p → cell s k (zfNat 1) c ∈ p →
        c ∈ a → Outside e i s → Excused e p i n s k

/-- The requirements on a finite table. -/
structure Body (κ e p : ZFSet.{u}) : Prop where
  sub : p ⊆ entries κ
  finite : {x | x ∈ p}.Finite
  single : Single κ p
  delayed : Delayed κ e p
  compare : Protected κ e p

theorem Body.data {κ e p x y r a : ZFSet.{u}} (h : Body κ e p)
    (ha : cell x y r a ∈ p) : x ∈ κ ∧ y ∈ κ ∧ r ∈ ZFSet.omega ∧ a ∈ ZFSet.omega :=
  cell_mem.mp (h.sub ha)

theorem Body.agree {κ e p x y r a b : ZFSet.{u}} (h : Body κ e p)
    (ha : cell x y r a ∈ p) (hb : cell x y r b ∈ p) : a = b := by
  obtain ⟨hx, hy, hr, ha'⟩ := h.data ha
  exact h.single x hx y hy r hr a ha' b (h.data hb).2.2.2 ha hb

/-- Fixed ground-model data for the forcing. -/
structure System (V : Set ZFSet.{u}) [TransitiveModel V] where
  /-- The fixed function from `ω₂ × ω` to `ω₂`. -/
  e : ZFSet.{u}
  indexed : e ∈ funsIn V (ZFSet.prod (aleph2In V) ZFSet.omega) (aleph2In V)

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem omega_sub : ZFSet.omega.{u} ⊆ aleph2In V := fun _ hx ↦
  isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In (omega_subset_aleph1In hx)

theorem entries_mem {κ : ZFSet.{u}} (h : κ ∈ V) : entries κ ∈ V :=
  prod_mem (prod_mem h h) (prod_mem omega_mem omega_mem)

namespace System

variable (S : System V)

theorem e_mem : S.e ∈ V :=
  ((mem_funsIn (prod_mem aleph2In_mem omega_mem) aleph2In_mem).mp S.indexed).1

theorem at_mem {i n : ZFSet.{u}} (hi : i ∈ aleph2In V) (hn : n ∈ ZFSet.omega) :
    apply S.e (ZFSet.pair i n) ∈ aleph2In V :=
  apply_mem_codomain
    ((mem_funsIn (prod_mem aleph2In_mem omega_mem) aleph2In_mem).mp S.indexed).2
    (ZFSet.pair_mem_prod.mpr ⟨hi, hn⟩)

/-- The ground-model set of all conditions. -/
def conditions : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ Single (aleph2In V) p ∧ Delayed (aleph2In V) S.e p ∧
    Protected (aleph2In V) S.e p) (finSubsetsIn V (entries (aleph2In V)))

theorem mem_conditions {p : ZFSet.{u}} :
    p ∈ S.conditions ↔ Body (aleph2In V) S.e p := by
  rw [conditions, ZFSet.mem_sep, mem_finSubsetsIn_iff (entries_mem aleph2In_mem)]
  exact ⟨fun ⟨⟨a, b⟩, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩,
    fun h ↦ ⟨⟨h.sub, h.finite⟩, h.single, h.delayed, h.compare⟩⟩

end System

end TopologyByExample.Forcing.RowBounds

end
