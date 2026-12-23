/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Step
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Meeting a set of numbers outside the submodel

Let `N` be a countable elementary submodel, `δ = N ∩ ω₁`, and let `D` be a table in `N`: below each
coding condition and for each row of a relation `E` with finite rows it contains a pair of a
condition and an element of the row. Let `H` be a set of numbers, not necessarily in `N`, which
meets every set in `N` meeting all rows. We show that a condition of `N` can be extended inside `N`
to a condition below a condition `a` in `N` with `(a, i) ∈ D` for some `i ∈ H`, such that the new
values on the row `B δ` of the tower are those of a given set `t ∈ N`.

The proof reads the table in `N` for all conditions which fill `p` below a number `m` with the
values of `t`. The set of the numbers which occur in their row for infinitely many `m` belongs to
`N` and meets all rows. So it has an element in `H`. The gaps of the row `B δ` exceed the bounds
given in `N`, and this number occurs for some `m` in such a gap.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BranchingTower

open TransitiveModel PartitionForcing PPointLimit BoundedQSet

/-- Below every condition the table `D` contains a pair of a condition and an element of each row
of `E`. -/
def Table (C E D : ZFSet.{u}) : Prop :=
  ∀ r ∈ C, ∀ j ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair j i ∈ E ∧
    ∃ a ∈ C, a ⊆ r ∧ ZFSet.pair a i ∈ D

/-- The condition `r` lies below a condition paired in `D` with a number in `H`. -/
def Hit (C D H s : ZFSet.{u}) : Prop := ∃ i ∈ H, ∃ a ∈ C, ZFSet.pair a i ∈ D ∧ s ⊆ a

/-- The condition `r` fills `p` below `m` with the values of `t`, is defined almost everywhere on
the row `l` of `A`, lies below a condition paired in `D` with the element `i` of the row `j` of `E`,
and has no values on the row `b` of `B` from `z` on. -/
def Reads (C A B e E b p t l D m j i z r : ZFSet.{u}) : Prop :=
  (r ⊆ p ∧ (∀ k ∈ m, Free e p k → Follows e r t k) ∧
    (Ev fun k ↦ ZFSet.pair l k ∈ A → ¬Free e r k) ∧ ZFSet.pair j i ∈ E ∧
      ∃ a ∈ C, r ⊆ a ∧ ZFSet.pair a i ∈ D) ∧
  ∀ k ∈ ZFSet.omega.{u}, z ⊆ k → ZFSet.pair b k ∈ B → Free e r k

/-- Some condition reads the element `i` of the row `j`. -/
def Good (C A B e E b p t l D m j i z : ZFSet.{u}) : Prop :=
  ∃ r ∈ C, Reads C A B e E b p t l D m j i z r

/-- The number `i` is read in the row `j` for arbitrarily large `m`. -/
def Recurs (C A B e E b p t l D j i : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∃ m' ∈ ZFSet.omega.{u}, m ⊆ m' ∧
    ∃ z ∈ ZFSet.omega.{u}, Good C A B e E b p t l D m' j i z

/-- Everything which is read for arbitrarily large `m` in the rows up to `x` is read, with bound
`z`, for some `m` greater than `x`. -/
def Gap (C A B e E b p t l D x z : ZFSet.{u}) : Prop :=
  ∀ j ∈ insert x x, ∀ i ∈ ZFSet.omega.{u}, ZFSet.pair j i ∈ E → Recurs C A B e E b p t l D j i →
    ∃ m ∈ ZFSet.omega.{u}, x ∈ m ∧ Good C A B e E b p t l D m j i z

/-- The condition `q` has the values of `v` on `F` and no other new values. -/
def Put (e r F v q : ZFSet.{u}) : Prop :=
  q ⊆ r ∧ (∀ k ∈ ZFSet.omega.{u}, k ∉ F → Free e r k → Free e q k) ∧
    ∀ k ∈ F, (k ∈ v → Has e q k (zfNat 1)) ∧ (k ∉ v → Has e q k ∅)

/-- The condition `q` arises from `r` by removing the values on `F`. -/
def Drop (e r F q : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2, Has e q k b ↔ Has e r k b ∧ k ∉ F

/-- The operations for finding conditions inside a submodel. -/
structure Closed (V : Set ZFSet.{u}) [TransitiveModel V] (N C A B e E : ZFSet.{u}) : Prop where
  first : ClosedSections N (aleph1In V) [C, powersetIn V ZFSet.omega, aleph1In V,
    powersetIn V (ZFSet.prod C ZFSet.omega)] fun ν ↦ ∀ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
      ∃ i ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u},
        Good C A B e E (ν 0) (ν 1) (ν 2) (ν 3) (ν 4) m j i z
  read : ClosedSections N ZFSet.omega [aleph1In V, C, powersetIn V ZFSet.omega, aleph1In V,
    powersetIn V (ZFSet.prod C ZFSet.omega)] fun ν ↦ ∃ j ∈ ZFSet.omega.{u},
      ZFSet.pair j (ν 0) ∈ E ∧ Recurs C A B e E (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) j (ν 0)
  gap : ClosedSections N (aleph1In V) [aleph1In V, C, powersetIn V ZFSet.omega, aleph1In V,
    powersetIn V (ZFSet.prod C ZFSet.omega)] fun ν ↦ Ev fun x ↦ ZFSet.pair (ν 0) x ∈ B →
      ∃ z ∈ ZFSet.omega.{u}, Gap C A B e E (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) x z ∧
        ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair (ν 0) y ∈ B → x ∈ y → z ⊆ y
  cond : ClosedSections N C [aleph1In V, C, powersetIn V ZFSet.omega, aleph1In V,
    powersetIn V (ZFSet.prod C ZFSet.omega), ZFSet.omega, ZFSet.omega, ZFSet.omega, ZFSet.omega]
      fun ν ↦ Reads C A B e E (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) (ν 6) (ν 7) (ν 8) (ν 9) (ν 0)
  put : ClosedSections N C [C, powersetIn V ZFSet.omega, powersetIn V ZFSet.omega] fun ν ↦
    Put e (ν 1) (ν 2) (ν 3) (ν 0)
  drop : ClosedSections N C [C, powersetIn V ZFSet.omega] fun ν ↦ Drop e (ν 1) (ν 2) (ν 0)
  index : ClosedSections N (aleph1In V) [C] fun ν ↦
    Ev fun k ↦ ZFSet.pair (ν 0) k ∈ B → Free e (ν 1) k
  above : ClosedSections N C [ZFSet.omega, C, powersetIn V (ZFSet.prod C ZFSet.omega)] fun ν ↦
    ZFSet.pair (ν 0) (ν 1) ∈ ν 3 ∧ ν 2 ⊆ ν 0

/-- A single parameter makes all operations available. -/
theorem exists_closedCode {V : Set ZFSet.{u}} [TransitiveModel V] {C A B e E : ZFSet.{u}}
    (hC : C ∈ V) (hA : A ∈ V) (hB : B ∈ V) (he : e ∈ V) (hE : E ∈ V) :
    ∃ c ∈ V, ∀ θ N, Model V θ N → c ∈ N → Closed V N C A B e E := by
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hn1 : zfNat.{u} 1 ∈ V := trans omega_mem (zfNat_mem_omega 1)
  have hn2 : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)
  have hPω := powersetIn_mem hω
  have hPC := powersetIn_mem (prod_mem hC hω)
  have hh := definable_has he
  have hf := definable_free he
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := V) (domains := [C, powersetIn V ZFSet.omega,
      aleph1In V, powersetIn V (ZFSet.prod C ZFSet.omega)]) h1 (by simp [hC, hPω, hPC, h1])
    (R := fun ν ↦ ∀ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
      ∃ i ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u},
        Good C A B e E (ν 0) (ν 1) (ν 2) (ν 3) (ν 4) m j i z)
    (by unfold Good Reads Follows Ev; zfdef [hh, hf])
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := V) (domains := [aleph1In V, C,
      powersetIn V ZFSet.omega, aleph1In V, powersetIn V (ZFSet.prod C ZFSet.omega)]) hω
    (by simp [hC, hPω, hPC, h1])
    (R := fun ν ↦ ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair j (ν 0) ∈ E ∧
      Recurs C A B e E (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) j (ν 0))
    (by unfold Recurs Good Reads Follows Ev; zfdef [hh, hf])
  obtain ⟨T₃, h₃, hT₃⟩ := code_sections (V := V) (domains := [aleph1In V, C,
      powersetIn V ZFSet.omega, aleph1In V, powersetIn V (ZFSet.prod C ZFSet.omega)]) h1
    (by simp [hC, hPω, hPC, h1])
    (R := fun ν ↦ Ev fun x ↦ ZFSet.pair (ν 0) x ∈ B →
      ∃ z ∈ ZFSet.omega.{u}, Gap C A B e E (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) x z ∧
        ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair (ν 0) y ∈ B → x ∈ y → z ⊆ y)
    (by unfold Gap Recurs Good Reads Follows Ev; zfdef [hh, hf])
  obtain ⟨T₄, h₄, hT₄⟩ := code_sections (V := V) (domains := [aleph1In V, C,
      powersetIn V ZFSet.omega, aleph1In V, powersetIn V (ZFSet.prod C ZFSet.omega), ZFSet.omega,
      ZFSet.omega, ZFSet.omega, ZFSet.omega]) hC (by simp [hC, hPω, hPC, h1, hω])
    (R := fun ν ↦
      Reads C A B e E (ν 1) (ν 2) (ν 3) (ν 4) (ν 5) (ν 6) (ν 7) (ν 8) (ν 9) (ν 0))
    (by unfold Reads Follows Ev; zfdef [hh, hf])
  obtain ⟨T₅, h₅, hT₅⟩ := code_sections (V := V) (domains := [C, powersetIn V ZFSet.omega,
      powersetIn V ZFSet.omega]) hC (by simp [hC, hPω])
    (R := fun ν ↦ Put e (ν 1) (ν 2) (ν 3) (ν 0)) (by unfold Put; zfdef [hh, hf])
  obtain ⟨T₆, h₆, hT₆⟩ := code_sections (V := V) (domains := [C, powersetIn V ZFSet.omega]) hC
    (by simp [hC, hPω]) (R := fun ν ↦ Drop e (ν 1) (ν 2) (ν 0)) (by unfold Drop; zfdef [hh, hf])
  obtain ⟨T₇, h₇, hT₇⟩ := code_sections (V := V) (domains := [C]) h1 (by simp [hC])
    (R := fun ν ↦ Ev fun k ↦ ZFSet.pair (ν 0) k ∈ B → Free e (ν 1) k)
    (by unfold Ev; zfdef [hh, hf])
  obtain ⟨T₈, h₈, hT₈⟩ := code_sections (V := V) (domains := [ZFSet.omega, C,
      powersetIn V (ZFSet.prod C ZFSet.omega)]) hC (by simp [hC, hω, hPC])
    (R := fun ν ↦ ZFSet.pair (ν 0) (ν 1) ∈ ν 3 ∧ ν 2 ⊆ ν 0) (by zfdef)
  refine ⟨_, pair_mem h₁ (pair_mem h₂ (pair_mem h₃ (pair_mem h₄ (pair_mem h₅ (pair_mem h₆
    (pair_mem h₇ h₈)))))),
    fun θ N hm hN ↦ ?_⟩
  obtain ⟨n₁, hN⟩ := hm.unpair hN
  obtain ⟨n₂, hN⟩ := hm.unpair hN
  obtain ⟨n₃, hN⟩ := hm.unpair hN
  obtain ⟨n₄, hN⟩ := hm.unpair hN
  obtain ⟨n₅, hN⟩ := hm.unpair hN
  obtain ⟨n₆, hN⟩ := hm.unpair hN
  obtain ⟨n₇, n₈⟩ := hm.unpair hN
  exact ⟨hT₁ θ N hm n₁, hT₂ θ N hm n₂, hT₃ θ N hm n₃, hT₄ θ N hm n₄, hT₅ θ N hm n₅,
    hT₆ θ N hm n₆, hT₇ θ N hm n₇, hT₈ θ N hm n₈⟩

end TopologyByExample.Forcing.BranchingTower
