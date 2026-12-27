/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Arrays
public import TopologyByExample.Forcing.Capture.Frame.Base.Stored
public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.PartitionForcing.Slalom

/-!
# Numbering finite alphabets in a transitive model

At each column number the values by an initial segment bounded by the
prescribed function. Lists of numbers then pull back to lists of values
with the same width.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y : ZFSet.{u}}

open PartitionForcing CreatureQSet
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X H U L I W Y J Z : ZFSet.{u}} {b c r : ℕ → ℕ}
  {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
variable {g e d z i l u₀ j t s : ZFSet.{u}} {P : (ZFSet.{u} → Prop) → Prop}
  {Γ Δ : ZFSet.{u} → ZFSet.{u} → Prop} {v : ZFSet.{u} → Prop}

/-- A uniform numbering of all the relevant sections of a relation. -/
structure Numbering (V : Set ZFSet.{u}) (Y H : ZFSet.{u}) (b : ℕ → ℕ)
    (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The graph is definable in the model. -/
  defn : Definable3 V G
  /-- Every relevant value is numbered. -/
  total : ∀ i ∈ ZFSet.omega, ∀ x ∈ Y, row H i x → ∃ a ∈ ZFSet.omega, G i x a
  /-- Every number is in the allowed range. -/
  bound : ∀ n : ℕ, ∀ x a, G (zfNat n) x a → a ∈ zfNat (b n)
  /-- Every value has a unique number at its index. -/
  unique : ∀ i ∈ ZFSet.omega, ∀ x a b, G i x a → G i x b → a = b
  /-- The numbering is injective in each section. -/
  inj : ∀ i ∈ ZFSet.omega, ∀ x y a, G i x a → G i y a → x = y

/-- Number all the alphabets by a single definable relation. -/
theorem numbering (hy : Y ∈ V) (hh : H ∈ V) (hs : H ⊆ ZFSet.prod ZFSet.omega Y)
    {β : ZFSet.{u}} (hb : Width V b β) (hsize : ∀ n, (slice H n).encard ≤ b n) :
    ∃ G, Numbering V Y H b G := by
  have hω := omega_mem (M := V)
  have hβ := hb.mem
  let D := powersetIn V (ZFSet.prod Y ZFSet.omega)
  have hd : D ∈ V := powersetIn_mem (prod_mem hy hω)
  let R (i p : ZFSet.{u}) := ∃ A ∈ V, A ⊆ Y ∧ (∀ x ∈ Y, x ∈ A ↔ row H i x) ∧
    ∃ k ∈ ZFSet.omega, row β i k ∧ IsInjection A k p
  have hinj : Definable3 V IsInjection :=
    (Delta0Pred.isInjection trans nonempty 0 1 2).toDefinable
  have hr : Definable2 V R := by unfold R row; zfdef [hinj]
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable hω hd hr (by
    intro i hi
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
    have hm := slice_sep_mem hh hy (trans hω hi)
    have hk := zfNat_mem_omega.{u} (b n)
    have hin : HasInjectionIn V (ZFSet.sep (fun x ↦ row H (zfNat n) x) Y) (zfNat (b n)) := by
      unfold row
      rw [hasInjectionIn_iff_size hm (trans hω hk) (size_zfNat _ ▸ ENat.natCast_ne_top _),
        size_zfNat, size]
      rw [← slice_eq_sep hs]
      exact hsize n
    obtain ⟨p, hp, hp'⟩ := hin
    refine ⟨p, (mem_powersetIn (prod_mem hy hω)).mpr ⟨hp, ?_⟩, _, hm, ZFSet.sep_subset,
      fun _ hx ↦ ZFSet.mem_sep.trans (and_iff_right hx), _, hk, hb.val n, hp'⟩
    intro z hz
    obtain ⟨x, hx, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hp'.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hx).1, isOrdinal_omega.isTransitive _ hk ha⟩)
  let R' (i x a : ZFSet.{u}) := ∃ p ∈ D, row f i p ∧ row p x a
  have hg {i x a} (hi : i ∈ ZFSet.omega) : R' i x a ↔ row (apply f i) x a := by
    constructor
    · rintro ⟨_, _, he, hh⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hff) he]
    exact fun h ↦ ⟨_, apply_mem_codomain hff hi, pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hi), h⟩
  refine ⟨R', ⟨by unfold R' row; zfdef, ?_, ?_, ?_, ?_⟩⟩
  · intro i hi x hx hx'
    obtain ⟨_, _, _, ha, _, hk, _, hin⟩ := he i hi
    obtain ⟨a, hxa, _⟩ := hin.1.2 _ ((ha x hx).mpr hx')
    exact ⟨a, isOrdinal_omega.isTransitive _ hk (ZFSet.pair_mem_prod.mp (hin.1.1 hxa)).2,
      (hg hi).mpr hxa⟩
  · intro n x a h
    obtain ⟨_, _, _, _, _, _, hk, hin⟩ := he _ (zfNat_mem_omega n)
    obtain rfl := hb.eq hk
    exact (ZFSet.pair_mem_prod.mp (hin.1.1 ((hg (zfNat_mem_omega n)).mp h))).2
  · intro i hi x a b ha hb
    obtain ⟨_, _, _, _, _, _, _, hin⟩ := he i hi
    exact (isFunction_of_isFunc hin.1).2 _ _ _ ((hg hi).mp ha) ((hg hi).mp hb)
  · intro i hi x y a hx hy
    obtain ⟨_, _, _, _, _, _, _, hin⟩ := he i hi
    have hx := (hg hi).mp hx
    have hy := (hg hi).mp hy
    obtain ⟨hx', ha⟩ := ZFSet.pair_mem_prod.mp (hin.1.1 hx)
    exact hin.2 x hx' y (ZFSet.pair_mem_prod.mp (hin.1.1 hy)).1 a ha hx hy

/-- Decode the values listed at each coordinate, without increasing the width. -/
theorem Numbering.pull (hn : Numbering V Y H b G) (hy : Y ∈ V)
    (hl : Slim V ZFSet.omega c L) :
    ∃ D, Slim V Y c D ∧ ∀ j ∈ ZFSet.omega, ∀ x ∈ Y, ∀ a ∈ ZFSet.omega,
      G j x a → row L j a → row D j x := by
  have hω := omega_mem (M := V)
  have hL := hl.mem
  let R (j x : ZFSet.{u}) := ∃ a ∈ ZFSet.omega, G j x a ∧ row L j a
  have hd : Definable2 V R := by unfold R row; zfdef [hn.defn]
  let D := ZFSet.pairSep R ZFSet.omega Y
  refine ⟨D, ⟨pairSep_mem hd hω hy, Filling.pairSep_subset, fun n ↦ ?_⟩, fun j hj x hx a ha h h' ↦
    pair_mem_pairSep.mpr ⟨hj, hx, a, ha, h, h'⟩⟩
  have he (x) (hx : x ∈ slice D n) := (pair_mem_pairSep.mp hx).2.2
  unfold R at he
  choose! a _ ha using he
  refine (Set.encard_le_encard_of_injOn (t := slice L n) (f := a)
    (fun _ hx ↦ (ha _ hx).2) ?_).trans (hl.bound n)
  intro x hx y hy heq
  exact hn.inj _ (zfNat_mem_omega n) x y _ (ha x hx).1 (heq.symm ▸ (ha y hy).1)

end Trace

end TopologyByExample.Forcing.Capture
