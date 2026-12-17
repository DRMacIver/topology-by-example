/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Algebra.Order.Ring.Star
import Mathlib.Order.CompletePartialOrder
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Spaces.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The character of Arens space

The column limits ultimately lie in every neighbourhood of the top
point. For each sufficiently late column we therefore have a threshold
beyond which its points lie in the neighbourhood. Refinement at the
top corresponds to eventual domination of these threshold functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

open CardinalCharacteristics Filter ArensSpace

private def tails (i : ℕ) (f : ℕ → ℕ) : Set ArensSpace :=
  {x | match x with
    | .top => True
    | .lim m => i ≤ m
    | .pt m n => i ≤ m ∧ f m ≤ n}

private theorem tails_open (i : ℕ) (f : ℕ → ℕ) : IsOpen (tails i f) := by
  rw [ArensSpace.isOpen_iff, Nat.cofinite_eq_atTop]
  exact ⟨fun m h ↦ (eventually_ge_atTop (f m)).mono fun _ hn ↦ ⟨h, hn⟩,
    fun _ ↦ eventually_ge_atTop i⟩

private theorem tails_subset {U : Set ArensSpace} (ho : IsOpen U) (hx : .top ∈ U) :
    ∃ (i : ℕ) (f : ℕ → ℕ), tails i f ⊆ U := by
  rw [ArensSpace.isOpen_iff, Nat.cofinite_eq_atTop] at ho
  obtain ⟨i, hi⟩ := eventually_atTop.mp (ho.2 hx)
  choose! f hf using fun m hm ↦ eventually_atTop.mp (ho.1 m (hi m hm))
  refine ⟨i, f, fun x h ↦ ?_⟩
  cases x with
  | top => exact hx
  | lim m => exact hi m h
  | pt m n => exact hf m h.1 n h.2

private theorem tails_mono {i j : ℕ} {f g : ℕ → ℕ} (hs : tails i f ⊆ tails j g) :
    g ≤ᶠ[atTop] f := by
  filter_upwards [eventually_ge_atTop i] with m hm
  exact (hs (show pt m (f m) ∈ tails i f from ⟨hm, le_rfl⟩)).2

private theorem arens_lower : dominatingNumber ≤ character ArensSpace := by
  obtain ⟨B, ho, hr, hb⟩ :=
    (character_le_iff (aleph0_le_character ArensSpace)).mp le_rfl .top
  choose i f hf using fun b : B ↦ tails_subset (ho _ b.property).1 (ho _ b.property).2
  refine le_trans (b := #(range f)) (IsDominating.dominatingNumber_le ?_) (mk_range_le.trans hb)
  intro g
  obtain ⟨b, hB, hs⟩ := hr _ (tails_open 0 g) trivial
  exact ⟨_, mem_range_self ⟨b, hB⟩, tails_mono ((hf ⟨b, hB⟩).trans hs)⟩

private def spokeTail (m i : ℕ) :=
  insert (ArensSpace.lim m) (ArensSpace.pt m '' Ici i)

private theorem spokeTail_open (m i : ℕ) : IsOpen (spokeTail m i) := by
  rw [ArensSpace.isOpen_iff, Nat.cofinite_eq_atTop]
  refine ⟨?_, by simp [spokeTail]⟩
  intro n hn
  have h : n = m := by simpa [spokeTail] using hn
  subst n
  exact (eventually_ge_atTop i).mono fun k hk ↦ Or.inr ⟨k, hk, rfl⟩

theorem arens_character : character ArensSpace = dominatingNumber := by
  have hk := aleph0_lt_boundingNumber.le.trans boundingNumber_le_dominatingNumber
  refine le_antisymm ((character_le_iff hk).mpr ?_) arens_lower
  intro x
  cases x with
  | pt m n =>
    exact ⟨{{pt m n}}, by simpa using isOpen_singleton_pt m n,
      fun _ _ hx ↦ ⟨_, mem_singleton _, singleton_subset_iff.mpr hx⟩,
      (le_aleph0_iff_set_countable.mpr (countable_singleton _)).trans hk⟩
  | lim m =>
    refine ⟨range (spokeTail m), ?_, ?_, mk_range_le.trans (mk_le_aleph0.trans hk)⟩
    · rintro _ ⟨i, rfl⟩
      exact ⟨spokeTail_open _ _, mem_insert _ _⟩
    intro U ho hx
    have h := (ArensSpace.isOpen_iff.mp ho).1 m hx
    rw [Nat.cofinite_eq_atTop] at h
    obtain ⟨i, hi⟩ := eventually_atTop.mp h
    exact ⟨_, mem_range_self i, insert_subset hx (image_subset_iff.mpr fun n hn ↦ hi n hn)⟩
  | top =>
    obtain ⟨F, hd, hm⟩ := exists_dominating_cardinal_eq
    let b (p : ℕ × F) := tails p.1 p.2.val
    refine ⟨range b, ?_, ?_, mk_range_le.trans ?_⟩
    · rintro _ ⟨p, rfl⟩
      exact ⟨tails_open _ _, trivial⟩
    · intro U ho hx
      obtain ⟨i, f, hs⟩ := tails_subset ho hx
      obtain ⟨g, hg, h⟩ := hd f
      obtain ⟨j, hj⟩ := eventually_atTop.mp h
      refine ⟨_, mem_range_self (max i j, ⟨g, hg⟩), fun y hy ↦ hs ?_⟩
      cases y with
      | top => trivial
      | lim m => exact (le_max_left i j).trans hy
      | pt m n => exact ⟨(le_max_left i j).trans hy.1,
          (hj _ ((le_max_right i j).trans hy.1)).trans hy.2⟩
    rw [mk_prod, lift_id, lift_id, mk_nat, hm, aleph0_mul_eq hk]

assert_standard_axioms arens_character

end TopologyByExample.Cardinals.Standard
