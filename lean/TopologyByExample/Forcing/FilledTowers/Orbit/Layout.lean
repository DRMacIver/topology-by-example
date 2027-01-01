/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Cuts
public import TopologyByExample.Forcing.Sequence.BinaryAll
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
public import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Model.PairingNaturals

/-!
# Reading the initial blocks in Cantor space

The point with index `i` records a tag identifying `i`, then all the generic bits
in the blocks up to `i`. The locations of the bits are chosen in the ground model.
Different changes on a block up to `i` give different points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

/-- Data for reading the bits, fixed in the ground model. -/
structure Layout where
  /-- The stage of each bit. -/
  stage : ZFSet.{u}
  /-- The identifying real for each index. -/
  tag : ZFSet.{u}
  /-- A pairing of natural numbers. -/
  pack : ZFSet.{u}
  /-- For each row, a numbering of the bit positions it records. -/
  place : ZFSet.{u}
  /-- A numbering of the finite sequences. -/
  number : ZFSet.{u}

namespace Layout

/-- All five sets belong to the model. -/
structure Inside (D : Layout.{u}) (V : Set ZFSet.{u}) : Prop where
  stage : D.stage ∈ V
  tag : D.tag ∈ V
  pack : D.pack ∈ V
  place : D.place ∈ V
  number : D.number ∈ V

/-- The injections needed for the encoding. -/
structure Valid (D : Layout.{u}) (O : ZFSet.{u}) : Prop where
  stage : IsInjection (ZFSet.prod O ZFSet.omega) O D.stage
  tag : ∀ i ∈ O, apply D.tag i ⊆ ZFSet.omega
  distinct : ∀ i ∈ O, ∀ j ∈ O, apply D.tag i = apply D.tag j → i = j
  pack : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega D.pack
  place : ∀ i ∈ O,
    IsInjection (ZFSet.prod (insert i i) ZFSet.omega) ZFSet.omega (apply D.place i)
  number : IsInjection rndBinSeqs ZFSet.omega D.number

variable {V W : Set ZFSet.{u}} {D : Layout.{u}} {O f G H g h i j n k : ZFSet.{u}}

theorem Inside.up (hd : D.Inside V) (s : V ⊆ W) : D.Inside W :=
  ⟨s hd.stage, s hd.tag, s hd.pack, s hd.place, s hd.number⟩

theorem exists_layout [TransitiveModel V] (hf : f ∈ V)
    (hi : IsInjection (ZFSet.prod (aleph1In V) ZFSet.omega) (aleph1In V) f) :
    ∃ D : Layout.{u}, D.Inside V ∧ D.Valid (aleph1In V) ∧ D.stage = f := by
  have ho := aleph1In_mem (M := V)
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨t, ht, ht'⟩ := hasInjectionIn_aleph1_of_not_isCountableIn
    (powersetIn_mem hw) not_isCountableIn_powersetIn_omega
  obtain ⟨π, hπ, hp⟩ := hasInjectionIn_omega_prod_omega (M := V)
  obtain ⟨c, hc, hci⟩ := isCountableIn_rndBinSeqs (M := V)
  have hy := prod_mem (prod_mem ho hw) hw
  obtain ⟨l, hl, _, e⟩ := exists_selector_of_definable ho (powersetIn_mem hy)
    (P := fun i d ↦ IsInjection (ZFSet.prod (insert i i) ZFSet.omega) ZFSet.omega d)
    (by unfold IsInjection; zfdef) fun i hi ↦ by
      have hl := succ_mem_aleph1 hi
      obtain ⟨d, hd, hd'⟩ := isCountableIn_prod (trans ho hl) hw
        (isCountableIn_of_mem_aleph1In hl) isCountableIn_omega
      refine ⟨d, (mem_powersetIn hy).mpr ⟨hd, fun z hz ↦ ?_⟩, hd'⟩
      obtain ⟨p, hp, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hd'.1.1 hz)
      obtain ⟨j, hj, m, hm, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨isOrdinal_aleph1In.isTransitive _ hl hj, hm⟩, hn⟩
  refine ⟨⟨f, t, π, l, c⟩, ⟨hf, ht, hπ, hl, hc⟩,
    ⟨hi, fun _ hv ↦ ((mem_powersetIn hw).mp (apply_mem_codomain ht'.1 hv)).2,
      fun _ hv _ hu ↦ ht'.apply_inj hv hu, hp, e, hci⟩, rfl⟩

/-- The bit at a stage, as read from the generic set. -/
def Bit (G β : ZFSet.{u}) := ∃ p ∈ G, ZFSet.pair β (zfNat 1) ∈ p

/-- The bit at position `(j,n)` after translation. -/
def Value (D : Layout.{u}) (G g j n : ZFSet.{u}) :=
  ¬ (Bit G (apply D.stage (ZFSet.pair j n)) ↔ Toggle g j n)

/-- The position of a tag bit. -/
def left (D : Layout.{u}) (n : ZFSet.{u}) := apply D.pack (ZFSet.pair ∅ n)

/-- The position of a bit of an early block. -/
def right (D : Layout.{u}) (i j n : ZFSet.{u}) :=
  apply D.pack (ZFSet.pair (zfNat 1) (apply (apply D.place i) (ZFSet.pair j n)))

/-- The positions holding a one in point `i`. -/
def Mark (D : Layout.{u}) (G g i k : ZFSet.{u}) :=
  (∃ n ∈ ZFSet.omega, k = D.left n ∧ n ∈ apply D.tag i) ∨
  ∃ j ∈ insert i i, ∃ n ∈ ZFSet.omega, k = D.right i j n ∧ D.Value G g j n

namespace Valid

variable (hd : D.Valid O)
include hd

theorem left_mem (hn : n ∈ ZFSet.omega.{u}) : D.left n ∈ ZFSet.omega :=
  apply_mem_codomain hd.pack.1 (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hn⟩)

private theorem column (hi : i ∈ O) (hj : j ∈ insert i i) (hn : n ∈ ZFSet.omega.{u}) :
    ZFSet.pair (zfNat 1) (apply (apply D.place i) (ZFSet.pair j n)) ∈
      ZFSet.prod ZFSet.omega ZFSet.omega :=
  ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1,
    apply_mem_codomain (hd.place _ hi).1 (ZFSet.pair_mem_prod.mpr ⟨hj, hn⟩)⟩

theorem right_mem (hi : i ∈ O) (hj : j ∈ insert i i) (hn : n ∈ ZFSet.omega.{u}) :
    D.right i j n ∈ ZFSet.omega := apply_mem_codomain hd.pack.1 (hd.column hi hj hn)

private theorem distinct_columns (hi : i ∈ O) (hj : j ∈ insert i i)
    (hn : n ∈ ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) : D.left k ≠ D.right i j n := by
  intro e
  have h := (ZFSet.pair_inj.mp (hd.pack.apply_inj
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hk⟩) (hd.column hi hj hn) e)).1
  exact Nat.zero_ne_one (zfNat_injective (show zfNat.{u} 0 = zfNat 1 from h))

theorem left_iff (hi : i ∈ O) (hn : n ∈ ZFSet.omega.{u}) :
    D.Mark G g i (D.left n) ↔ n ∈ apply D.tag i := by
  refine ⟨?_, fun h ↦ .inl ⟨_, hn, rfl, h⟩⟩
  rintro (⟨k, hk, e, h⟩ | ⟨j, hj, k, hk, e, -⟩)
  · have eq := (ZFSet.pair_inj.mp (hd.pack.apply_inj
      (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hn⟩)
      (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, hk⟩) e)).2
    exact eq.symm ▸ h
  exact (hd.distinct_columns hi hj hk hn e).elim

theorem right_iff (hi : i ∈ O) (hj : j ∈ insert i i) (hn : n ∈ ZFSet.omega.{u}) :
    D.Mark G g i (D.right i j n) ↔ D.Value G g j n := by
  refine ⟨?_, fun h ↦ .inr ⟨_, hj, _, hn, rfl, h⟩⟩
  rintro (⟨k, hk, e, -⟩ | ⟨l, hl, k, hk, e, h⟩)
  · exact (hd.distinct_columns hi hj hn hk e.symm).elim
  have e' := (ZFSet.pair_inj.mp (hd.pack.apply_inj
    (hd.column hi hj hn) (hd.column hi hl hk) e)).2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hd.place i hi).apply_inj
    (ZFSet.pair_mem_prod.mpr ⟨hj, hn⟩) (ZFSet.pair_mem_prod.mpr ⟨hl, hk⟩) e')
  exact h

end Valid

end Layout

end TopologyByExample.Forcing.MixedTower.Orbit
