/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Family
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Open sets using specified coordinates

We work with full tuples, using the topology on a finite set of coordinates.
Basic neighbourhoods prescribe finitely many open conditions on those coordinates.
An open set, considered as a set of tuples, is unchanged when the other coordinates vary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel FarRelationRows

/-- Finite sets of pairs of indices and sets of natural numbers. -/
def boxes (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) :=
  finSubsetsIn V (ZFSet.prod I (realsIn V))

/-- Every coordinate of the box belongs to `v`. -/
def On (v b : ZFSet.{u}) : Prop := ∀ z ∈ b, fst z ∈ v

/-- The tuple satisfies all entries of the box. -/
def Meets (V : Set ZFSet.{u}) [TransitiveModel V] (b x : ZFSet.{u}) : Prop :=
  ∀ z ∈ b, Within V (fst z) x (snd z)

/-- Basic neighbourhood. -/
def patch (V : Set ZFSet.{u}) [TransitiveModel V] (I b : ZFSet.{u}) :=
  ZFSet.sep (Meets V b) (tuples V I)

/-- Open sets determined by the coordinates in `v`. -/
def opens (V : Set ZFSet.{u}) [TransitiveModel V] (I v : ZFSet.{u}) :=
  ZFSet.sep (fun U ↦ ∀ x ∈ U, ∃ b ∈ boxes V I, On v b ∧ Meets V b x ∧
    ∀ y ∈ tuples V I, Meets V b y → y ∈ U) (powersetIn V (tuples V I))

/-- Agreement of tuples on specified coordinates. -/
def Agree (v x y : ZFSet.{u}) : Prop := ∀ i ∈ v, apply x i = apply y i

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I i U W x y z A v w b c : ZFSet.{u}}

theorem definable_on : Definable2 V On := .ball' (.var 1) (.mem' (defTerm_fst (.var 0)) (.var 1))

theorem definable_meets : Definable2 V (Meets V) :=
  .ball' (.var 0) (definable_within.app (defTerm_fst (.var 0)) (.var 2) (defTerm_snd (.var 0)))

theorem definable_agree : Definable3 V Agree :=
  .ball' (.var 0) (.eq' (.apply (.var 2) (.var 0)) (.apply (.var 3) (.var 0)))

theorem boxes_mem (hI : I ∈ V) : boxes V I ∈ V :=
  finSubsetsIn_mem (prod_mem hI realsIn_mem)

theorem patch_mem (hI : I ∈ V) (hb : b ∈ boxes V I) : patch V I b ∈ V :=
  sep_mem_of_definable (definable_meets.app (.const (trans (boxes_mem hI) hb)) (.var 0))
    (tuples_mem hI)

theorem mem_patch : x ∈ patch V I b ↔ x ∈ tuples V I ∧ Meets V b x := ZFSet.mem_sep

theorem definable_opens (hI : I ∈ V) : Definable2 V fun v U ↦ U ∈ opens V I v := by
  have hT := tuples_mem hI
  have hP := powersetIn_mem hT
  have hB := boxes_mem hI
  have hO := definable_on (V := V)
  have hM := definable_meets (V := V)
  simp only [opens, ZFSet.mem_sep]
  zfdef [hO, hM]

theorem opens_mem (hI : I ∈ V) (hv : v ∈ V) : opens V I v ∈ V := by
  have hT := tuples_mem hI
  have hB := boxes_mem hI
  have hO := definable_on (V := V)
  have hM := definable_meets (V := V)
  exact sep_mem_of_definable (by zfdef [hO, hM]) (powersetIn_mem hT)

theorem mem_opens (hI : I ∈ V) : U ∈ opens V I v ↔ U ∈ V ∧ U ⊆ tuples V I ∧
    ∀ x ∈ U, ∃ b ∈ boxes V I, On v b ∧ Meets V b x ∧ ∀ y ∈ tuples V I, Meets V b y → y ∈ U := by
  rw [opens, ZFSet.mem_sep, mem_powersetIn (tuples_mem hI), and_assoc]

theorem opens_mono (hvw : v ⊆ w) : opens V I v ⊆ opens V I w := by
  intro U hU
  obtain ⟨h, ho⟩ := ZFSet.mem_sep.mp hU
  refine ZFSet.mem_sep.mpr ⟨h, fun x hx ↦ ?_⟩
  obtain ⟨b, hb, hv, h⟩ := ho x hx
  exact ⟨b, hb, fun z hz ↦ hvw (hv z hz), h⟩

theorem patch_open (hI : I ∈ V) (hb : b ∈ boxes V I) (hv : On v b) :
    patch V I b ∈ opens V I v :=
  (mem_opens hI).mpr ⟨patch_mem hI hb, ZFSet.sep_subset, fun _ hx ↦
    ⟨b, hb, hv, (mem_patch.mp hx).2, fun _ hy h ↦ mem_patch.mpr ⟨hy, h⟩⟩⟩

theorem agree_mem (hU : U ∈ opens V I v) (ha : Agree v x y)
    (hx : x ∈ U) (hy : y ∈ tuples V I) : y ∈ U := by
  obtain ⟨b, -, hv, h, hs⟩ := (ZFSet.mem_sep.mp hU).2 x hx
  refine hs _ hy fun z hz ↦ ?_
  have he := ha _ (hv z hz)
  exact (show Within V (fst z) y (snd z) from by unfold Within; rw [← he]; exact h z hz)

theorem opens_empty (hI : I ∈ V) : ∅ ∈ opens V I v :=
  (mem_opens hI).mpr ⟨empty_mem _, fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim,
    fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim⟩

theorem opens_all (hI : I ∈ V) : tuples V I ∈ opens V I v :=
  (mem_opens hI).mpr ⟨tuples_mem hI, fun _ hx ↦ hx, fun _ _ ↦
    ⟨∅, empty_mem_finSubsetsIn (prod_mem hI realsIn_mem),
      fun _ hz ↦ (ZFSet.notMem_empty _ hz).elim, fun _ hz ↦ (ZFSet.notMem_empty _ hz).elim,
      fun _ hy _ ↦ hy⟩⟩

theorem opens_inter (hI : I ∈ V) (hU : U ∈ opens V I v) (hW : W ∈ opens V I v) :
    U ∩ W ∈ opens V I v := by
  obtain ⟨hU, hs, hu⟩ := (mem_opens hI).mp hU
  obtain ⟨hW, -, hw⟩ := (mem_opens hI).mp hW
  refine (mem_opens hI).mpr ⟨inter_mem hU hW, fun _ h ↦ hs (ZFSet.mem_inter.mp h).1,
    fun x hx ↦ ?_⟩
  obtain ⟨b, hb, hvb, hxb, hbu⟩ := hu x (ZFSet.mem_inter.mp hx).1
  obtain ⟨c, hc, hvc, hxc, hcw⟩ := hw x (ZFSet.mem_inter.mp hx).2
  exact ⟨b ∪ c, union_mem_finSubsetsIn (prod_mem hI realsIn_mem) hb hc,
    fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hvb z) (hvc z),
    fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hxb z) (hxc z), fun y hy h ↦
      ZFSet.mem_inter.mpr ⟨hbu _ hy fun z hz ↦ h _ (ZFSet.mem_union.mpr (.inl hz)),
        hcw _ hy fun z hz ↦ h _ (ZFSet.mem_union.mpr (.inr hz))⟩⟩

theorem opens_sUnion (hI : I ∈ V) (hb : b ∈ V) (h : b ⊆ opens V I v) :
    ZFSet.sUnion b ∈ opens V I v := by
  refine (mem_opens hI).mpr ⟨sUnion_mem hb, ?_, fun x hx ↦ ?_⟩
  · intro x hx
    obtain ⟨U, hU, hx⟩ := ZFSet.mem_sUnion.mp hx
    exact ((mem_opens hI).mp (h hU)).2.1 hx
  · obtain ⟨U, hU, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨a, ha, ho, hxa, hs⟩ := ((mem_opens hI).mp (h hU)).2.2 x hx
    exact ⟨a, ha, ho, hxa, fun y hy hy' ↦ ZFSet.mem_sUnion.mpr ⟨U, hU, hs y hy hy'⟩⟩

end TopologyByExample.Forcing.CompactPoints.Joint
