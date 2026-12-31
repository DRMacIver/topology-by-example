/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.Cardinals.PartialFunctions
public import TopologyByExample.Forcing.Cardinals.Unions
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Poset.Inclusion

/-!
# Lists of tests in a binary cube

A list codes a sequence of countable unions of cylinders. It qualifies for
a density requirement if each cylinder meets all but finitely many of the
unions. A finite assignment specifies one list at each of finitely many
distinct rows. All rows must pass their assigned tests at a common time.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FinalRows

open TransitiveModel FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I Y C L s t r n q a b F B p : ZFSet.{u}}

/-- The finite bit patterns on the coordinates of one row. -/
def patterns (V : Set ZFSet.{u}) [TransitiveModel V] (Y : ZFSet.{u}) :=
  finPartialFunsIn V Y (zfNat 2)

theorem two_mem : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega 2)

theorem patterns_mem (hy : Y ∈ V) : patterns V Y ∈ V :=
  finPartialFunsIn_mem hy two_mem

theorem mem_patterns (hy : Y ∈ V) : s ∈ patterns V Y ↔
    s ∈ V ∧ s ⊆ ZFSet.prod Y (zfNat 2) ∧ IsFunction s ∧ IsFiniteIn V (dom s) :=
  mem_finPartialFunsIn hy two_mem

/-- Every finite pattern is compatible with a test from the list
at every sufficiently large time. -/
def Accessible (C L : ZFSet.{u}) : Prop :=
  ∀ q ∈ C, ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n →
    ∃ a ∈ L, fst a = n ∧ ∃ t ∈ C, q ⊆ t ∧ snd a ⊆ t

/-- All accessible lists for the set of finite patterns `C`. -/
def lists (V : Set ZFSet.{u}) [TransitiveModel V] (C : ZFSet.{u}) :=
  ZFSet.sep (Accessible C) (cntSubsetsIn V (ZFSet.prod ZFSet.omega C))

theorem lists_mem (hc : C ∈ V) : lists V C ∈ V := by
  refine sep_mem_of_definable ?_ (cntSubsetsIn_mem (prod_mem omega_mem hc))
  have hw := omega_mem (M := V)
  unfold Accessible
  zfdef [definable_fst (V := V), definable_snd (V := V)] <;>
    first | exact fun _ h ↦ fst_mem h | exact fun _ h ↦ snd_mem h

theorem mem_lists (hc : C ∈ V) : L ∈ lists V C ↔ L ∈ V ∧
    L ⊆ ZFSet.prod ZFSet.omega C ∧ IsCountableIn V L ∧ Accessible C L := by
  rw [lists, ZFSet.mem_sep, mem_cntSubsetsIn (prod_mem omega_mem hc), and_assoc, and_assoc]

/-- A row is active once one of its entries has been specified. -/
def Active (F r : ZFSet.{u}) : Prop := ∃ a ∈ F, fst (fst a) = r

/-- The graph `F` already determines the whole pattern `s` at row `r`. -/
def Contains (F r s : ZFSet.{u}) : Prop :=
  ∀ u ∈ s, ZFSet.pair (ZFSet.pair r (fst u)) (snd u) ∈ F

/-- Every row in an assignment passes its test at time `n`. -/
def Hit (F a n : ZFSet.{u}) : Prop :=
  ∀ z ∈ a, ∃ v ∈ snd z, fst v = n ∧ Contains F (fst z) (snd v)

/-- An assignment to active rows outside the exception set uses
only lists in the specified family. -/
def Eligible (F b a : ZFSet.{u}) : Prop :=
  ∀ z ∈ a, Active F (fst z) ∧ fst z ∉ fst b ∧ snd z ∈ snd b

/-- All eligible assignments for all promises have unboundedly many hits. -/
def Valid (H F B : ZFSet.{u}) : Prop :=
  ∀ b ∈ B, ∀ a ∈ H, Eligible F b a →
    ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ Hit F a n

theorem Active.mono (h : Active F r) (hsub : F ⊆ p) : Active p r :=
  h.imp fun _ ha ↦ ⟨hsub ha.1, ha.2⟩

theorem Hit.mono (h : Hit F a n) (hsub : F ⊆ p) : Hit p a n := by
  intro z hz
  obtain ⟨v, hv, he, hh⟩ := h z hz
  exact ⟨v, hv, he, fun u hu ↦ hsub (hh u hu)⟩

theorem Eligible.mono (h : Eligible F b a) (sub : ∀ r, Active F r → Active p r) :
    Eligible p b a := fun z hz ↦ ⟨sub _ (h z hz).1, (h z hz).2⟩

end TopologyByExample.Forcing.FinalRows
