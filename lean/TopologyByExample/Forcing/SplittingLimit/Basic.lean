/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.FarRelationRows.Components

/-!
# Finite coordinates in a binary cube

The points of the cube on a set `a` are subsets of `a`. A basic clopen set is coded by its
finite support and the subset of positive coordinates. These codes can be used in any larger
cube and are unchanged on passing to an extension of the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit

open TransitiveModel FarRelationRows

/-- The finite assignments on the coordinates in `a`. -/
def basic (V : Set ZFSet.{u}) [TransitiveModel V] (a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun b s ↦ s ⊆ b) (finSubsetsIn V a) (finSubsetsIn V a)

/-- Membership in a basic clopen set. -/
def Hits (x U : ZFSet.{u}) : Prop := x ∩ fst U = snd U

/-- The neighbourhood of `x` given by the coordinates in `b`. -/
def hood (x b : ZFSet.{u}) := ZFSet.pair b (x ∩ b)

/-- Adherence to a set of points. -/
def Adh (V : Set ZFSet.{u}) [TransitiveModel V] (a D x : ZFSet.{u}) : Prop :=
  ∀ U ∈ basic V a, Hits x U → ∃ y ∈ D, Hits y U

/-- Adherence to the set with the point itself removed. -/
def Derived (V : Set ZFSet.{u}) [TransitiveModel V] (a D x : ZFSet.{u}) : Prop :=
  ∀ U ∈ basic V a, Hits x U → ∃ y ∈ D, y ≠ x ∧ Hits y U

/-- Closedness in the binary cube of the model. -/
def Closed (V : Set ZFSet.{u}) [TransitiveModel V] (a D : ZFSet.{u}) : Prop :=
  D ⊆ powersetIn V a ∧ ∀ x ∈ powersetIn V a, Adh V a D x → x ∈ D

/-- A nonempty closed set without isolated points. -/
def Perfect (V : Set ZFSet.{u}) [TransitiveModel V] (a D : ZFSet.{u}) : Prop :=
  Closed V a D ∧ (∃ x, x ∈ D) ∧ ∀ x ∈ D, Derived V a D x

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b c D U W s t x y z : ZFSet.{u}}

theorem basic_mem (ha : a ∈ V) : basic V a ∈ V :=
  pairSep_mem (by zfdef) (finSubsetsIn_mem ha) (finSubsetsIn_mem ha)

theorem pair_mem_basic :
    ZFSet.pair b s ∈ basic V a ↔ b ∈ finSubsetsIn V a ∧ s ∈ finSubsetsIn V a ∧ s ⊆ b :=
  pair_mem_pairSep

theorem mem_basic (h : U ∈ basic V a) :
    U = ZFSet.pair (fst U) (snd U) ∧ fst U ∈ finSubsetsIn V a ∧ snd U ⊆ fst U := by
  obtain ⟨b, hb, s, _, rfl, hs⟩ := ZFSet.mem_pairSep.mp h
  rw [fst_pair, snd_pair]
  exact ⟨rfl, hb, hs⟩

theorem basic_support (ha : a ∈ V) (h : U ∈ basic V a) : fst U ⊆ a :=
  subset_of_mem_finSubsetsIn ha (mem_basic h).2.1

theorem basic_mono (ha : a ∈ V) (hb : b ∈ V) (hab : a ⊆ b) : basic V a ⊆ basic V b := by
  intro U hU
  obtain ⟨he, h, hs⟩ := mem_basic hU
  have h' := mem_finSubsetsIn_of_finite hb (finite_of_mem_finSubsetsIn ha h)
    fun _ h₁ ↦ hab (subset_of_mem_finSubsetsIn ha h h₁)
  exact he ▸ pair_mem_basic.mpr ⟨h', mem_finSubsetsIn_of_subset hb h' hs, hs⟩

theorem basic_countable (ha : a ∈ V) (hc : IsCountableIn V a) : IsCountableIn V (basic V a) := by
  have h := finSubsetsIn_mem ha
  have ht := isCountableIn_finSubsetsIn ha hc
  refine isCountableIn_of_subset (basic_mem ha) (prod_mem h h) ?_ (isCountableIn_prod h h ht ht)
  intro U hU
  obtain ⟨b, hb, s, hs, rfl, _⟩ := ZFSet.mem_pairSep.mp hU
  exact ZFSet.pair_mem_prod.mpr ⟨hb, hs⟩

theorem hood_mem (ha : a ∈ V) (hb : b ∈ finSubsetsIn V a) : hood x b ∈ basic V a :=
  pair_mem_basic.mpr ⟨hb, mem_finSubsetsIn_of_subset ha hb zfInter_subset_right,
    zfInter_subset_right⟩

theorem hits_hood : Hits y (hood x b) ↔ ∀ i ∈ b, i ∈ y ↔ i ∈ x := by
  rw [Hits, hood, fst_pair, snd_pair]
  constructor
  · intro he i hi
    have h : i ∈ y ∩ b ↔ i ∈ x ∩ b := he ▸ Iff.rfl
    simpa only [ZFSet.mem_inter, hi, and_true] using h
  · intro h
    ext i
    exact ZFSet.mem_inter.trans ((and_congr_left (h i)).trans ZFSet.mem_inter.symm)

theorem hits_self : Hits x (hood x b) := hits_hood.mpr fun _ _ ↦ Iff.rfl

theorem Hits.congr (h : Hits x U) (he : ∀ i ∈ fst U, i ∈ y ↔ i ∈ x) : Hits y U := by
  refine Eq.trans ?_ h
  ext i
  exact ZFSet.mem_inter.trans ((and_congr_left (he i)).trans ZFSet.mem_inter.symm)

theorem Hits.of_hood (h : Hits x U) (hs : fst U ⊆ b) (hy : Hits y (hood x b)) : Hits y U :=
  h.congr fun i hi ↦ hits_hood.mp hy i (hs hi)

theorem inter_hits (hs : fst U ⊆ a) : Hits (x ∩ a) U ↔ Hits x U :=
  ⟨fun h ↦ h.congr fun _ hi ↦ (ZFSet.mem_inter.trans (and_iff_left (hs hi))).symm,
    fun h ↦ h.congr fun _ hi ↦ ZFSet.mem_inter.trans (and_iff_left (hs hi))⟩

theorem cut_cut (h : a ⊆ b) : x ∩ b ∩ a = x ∩ a := by
  ext i
  rw [ZFSet.mem_inter, ZFSet.mem_inter, ZFSet.mem_inter]
  exact and_congr_left fun hi ↦ and_iff_left (h hi)

theorem cut_self (h : x ⊆ a) : x ∩ a = x :=
  ZFSet.ext fun _ ↦ ZFSet.mem_inter.trans (and_iff_left_of_imp fun hi ↦ h hi)

theorem cut_eq (h : x ∩ b = y) (hs : a ⊆ b) : x ∩ a = y ∩ a := by
  rw [← h, cut_cut hs]

theorem definable_hits : Definable2 V Hits := by
  unfold Hits
  zfdef [definable_fst, definable_snd]
  exact fun _ ↦ fst_mem

theorem definable_adh (ha : a ∈ V) : Definable2 V (Adh V a) := by
  have h := basic_mem ha
  unfold Adh
  zfdef [definable_hits]

theorem definable_derived (ha : a ∈ V) : Definable2 V (Derived V a) := by
  have h := basic_mem ha
  unfold Derived
  zfdef [definable_hits]

theorem definable_closed (ha : a ∈ V) : Definable1 V (Closed V a) := by
  have h := powersetIn_mem ha
  unfold Closed
  zfdef [definable_adh ha]

theorem definable_perfect (ha : a ∈ V) : Definable1 V (Perfect V a) := by
  have hd := definable_derived ha
  refine (show Definable1 V fun D ↦ Closed V a D ∧ (∃ x ∈ D, x = x) ∧
    ∀ x ∈ D, Derived V a D x from by zfdef [definable_closed ha, hd]).of_iff fun _ _ ↦ ?_
  simp [Perfect]

end TopologyByExample.Forcing.SplittingLimit
