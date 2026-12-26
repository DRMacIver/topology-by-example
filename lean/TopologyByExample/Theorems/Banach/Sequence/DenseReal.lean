/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.OrderExtension
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Order.CountableDenseLinearOrder
public import Mathlib.Tactic.Linarith

/-!
# Small homeomorphisms between countable dense subsets of the line

Choose an evenly spaced grid disjoint from both sets, and use Cantor's
theorem to match their traces in each open interval of the grid. The
result extends to the line without increasing the displacement bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach

variable {D E : Set ℝ}

private theorem trace_order (hD : Dense D) {a b : ℝ} (hab : a < b) :
    let S := D ∩ Ioo a b
    Nonempty S ∧ NoMinOrder S ∧ NoMaxOrder S ∧ DenselyOrdered S := by
  let S := D ∩ Ioo a b
  have between (x y : ℝ) (hx : a ≤ x) (hy : y ≤ b) (hxy : x < y) :
      ∃ z : S, x < z.val ∧ z.val < y := by
    obtain ⟨z, hz, h1, h2⟩ := hD.exists_between hxy
    exact ⟨⟨z, hz, hx.trans_lt h1, h2.trans_le hy⟩, h1, h2⟩
  obtain ⟨z, _⟩ := between a b le_rfl le_rfl hab
  refine ⟨⟨z⟩, ⟨fun x ↦ ?_⟩, ⟨fun x ↦ ?_⟩, ⟨fun x y hxy ↦ ?_⟩⟩
  · obtain ⟨y, _, hy⟩ := between a x le_rfl x.property.2.2.le x.property.2.1
    exact ⟨y, hy⟩
  · obtain ⟨y, hy, _⟩ := between x b x.property.2.1.le le_rfl x.property.2.2
    exact ⟨y, hy⟩
  exact between x y x.property.2.1.le y.property.2.2.le hxy

/-- Two countable dense sets admit an increasing matching on every bounded
open interval of positive length. -/
theorem nonempty_orderIso_traces (hc : D.Countable) (hd : Dense D)
    (hc' : E.Countable) (hd' : Dense E) {a b : ℝ} (hab : a < b) :
    Nonempty (↥(D ∩ Ioo a b) ≃o ↥(E ∩ Ioo a b)) := by
  have := (hc.mono (inter_subset_left (t := Ioo a b))).to_subtype
  have := (hc'.mono (inter_subset_left (t := Ioo a b))).to_subtype
  obtain ⟨_, _, _, _⟩ := trace_order hd hab
  obtain ⟨_, _, _, _⟩ := trace_order hd' hab
  exact Order.iso_of_countable_dense _ _

private theorem exists_grid (hc : D.Countable) {δ : ℝ} (hδ : 0 < δ) :
    ∃ a : ℤ → ℝ, StrictMono a ∧ (∀ k, a (k + 1) = a k + δ) ∧
      ∀ x ∈ D, ∃ k, x ∈ Ioo (a k) (a (k + 1)) := by
  let B := ⋃ k : ℤ, (fun x : ℝ ↦ x - k * δ) '' D
  have hB : B.Countable := countable_iUnion fun _ ↦ hc.image _
  obtain ⟨t, ht⟩ : ∃ t, t ∉ B := by
    by_contra! hu
    exact not_countable_univ (hB.mono fun x _ ↦ hu x)
  let a : ℤ → ℝ := fun k ↦ t + k * δ
  refine ⟨a, fun k l hkl ↦ add_lt_add_right
    (mul_lt_mul_of_pos_right (Int.cast_lt.mpr hkl) hδ) _, fun k ↦ ?_, ?_⟩
  · simp only [a, Int.cast_add, Int.cast_one, add_mul, one_mul, add_assoc]
  intro x hx
  let k := ⌊(x - t) / δ⌋
  have hk : (k : ℝ) * δ ≤ x - t := (le_div_iff₀ hδ).mp (Int.floor_le _)
  have hk' : x - t < ((k : ℝ) + 1) * δ := (div_lt_iff₀ hδ).mp (Int.lt_floor_add_one _)
  refine ⟨k, lt_of_le_of_ne (show a k ≤ x by unfold a; linarith) ?_, ?_⟩
  · intro he
    exact ht (mem_iUnion.mpr ⟨k, x, hx, by unfold a at he; linarith⟩)
  simp only [a, Int.cast_add, Int.cast_one]
  linarith

/-- Cantor's matching of two countable dense subsets of the real line
can be chosen with arbitrarily small displacement. -/
theorem exists_small_orderIso (hc : D.Countable) (hd : Dense D)
    (hc' : E.Countable) (hd' : Dense E) {δ : ℝ} (hδ : 0 < δ) :
    ∃ e : D ≃o E, ∀ d : D, dist (e d).val d.val ≤ δ := by
  obtain ⟨a, ha, ha', hgrid⟩ := exists_grid (hc.union hc') hδ
  let I (k : ℤ) := Ioo (a k) (a (k + 1))
  have hlt {x y : ℝ} {k l : ℤ} (hx : x ∈ I k) (hy : y ∈ I l) (h : k < l) :
      x < y := hx.2.trans ((ha.monotone (Int.add_one_le_of_lt h)).trans_lt hy.1)
  have hsplit (x : D) : ∃ k, x.val ∈ I k := hgrid x.val (Or.inl x.property)
  choose k hk using hsplit
  let b (j : ℤ) : ↥(D ∩ I j) ≃o ↥(E ∩ I j) :=
    (nonempty_orderIso_traces hc hd hc' hd' (ha (show j < j + 1 by omega))).some
  let F (x : D) : E := ⟨(b (k x) ⟨x, x.property, hk x⟩).val,
    (b (k x) ⟨x, x.property, hk x⟩).property.1⟩
  have hF (x : D) : (F x).val ∈ I (k x) := (b _ ⟨x, x.property, hk x⟩).property.2
  have hb (x : D) {j : ℤ} (hx : x.val ∈ I j) :
      (F x).val = (b j ⟨x, x.property, hx⟩).val := by
    have he : k x = j := le_antisymm
      (le_of_not_gt fun h ↦ (hlt hx (hk x) h).false)
      (le_of_not_gt fun h ↦ (hlt (hk x) hx h).false)
    subst j
    rfl
  have hm : StrictMono F := by
    intro x y hxy
    rcases lt_trichotomy (k x) (k y) with h | h | h
    · exact hlt (hF x) (hF y) h
    · have hy : y.val ∈ I (k x) := h.symm ▸ hk y
      change (F x).val < (F y).val
      rw [hb x (hk x), hb y hy]
      exact (b _).strictMono (show (⟨x, x.property, hk x⟩ : ↥(D ∩ I (k x))) <
        ⟨y, y.property, hy⟩ from hxy)
    exact ((hlt (hk y) (hk x) h).not_ge hxy.le).elim
  have hs : Function.Surjective F := by
    intro y
    obtain ⟨j, hj⟩ := hgrid y.val (Or.inr y.property)
    obtain ⟨x, hx⟩ := (b j).surjective ⟨y, y.property, hj⟩
    refine ⟨⟨x, x.property.1⟩, Subtype.ext ?_⟩
    exact (hb _ x.property.2).trans (congrArg Subtype.val hx)
  refine ⟨hm.orderIsoOfSurjective F hs, fun x ↦ ?_⟩
  change dist (F x).val x.val ≤ δ
  have hx := hk x
  have hy := hF x
  unfold I at hx hy
  rw [ha'] at hx hy
  rw [Real.dist_eq, abs_le]
  constructor <;> linarith only [hx.1, hx.2, hy.1, hy.2]

/-- Every two countable dense real sets are matched by a homeomorphism
of the line with arbitrarily small displacement. -/
theorem exists_small_homeomorph (hc : D.Countable) (hd : Dense D)
    (hc' : E.Countable) (hd' : Dense E) {δ : ℝ} (hδ : 0 < δ) :
    ∃ f : ℝ ≃ₜ ℝ, (∀ x, dist (f x) x ≤ δ) ∧ ∀ x, x ∈ D ↔ f x ∈ E := by
  obtain ⟨e, he⟩ := exists_small_orderIso hc hd hc' hd' hδ
  exact exists_homeomorph_extension hd hd' e he

end TopologyByExample.Banach
