/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteSubsetOrder.LeafPairs.Order
public import Mathlib.Data.Set.Finite.Basic

/-!
# Recognizing the four levels and the paired leaves by order alone

An ordinary point lies below a point with a finite nonempty strict upper set.
The ordinary points below a leaf then identify its pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.FiniteSubsetOrder.LeafPairs

open Set Function Node

variable {I : Type} [LinearOrder I]

private def Ordinary (x : Node I) : Prop :=
  ∃ y, x ≤ y ∧ (Ioi y).Nonempty ∧ (Ioi y).Finite

private theorem ordinary_map (e : Node I ≃o Node I) {x : Node I} (h : Ordinary x) :
    Ordinary (e x) := by
  obtain ⟨y, hy, ⟨z, hz⟩, hf⟩ := h
  refine ⟨e y, e.monotone hy, ⟨e z, e.strictMono hz⟩, (hf.image e).subset ?_⟩
  intro w hw
  obtain ⟨v, rfl⟩ := e.surjective w
  exact ⟨v, e.lt_iff_lt.mp hw, rfl⟩

private theorem ordinary_core (p : Point I) : Ordinary (core p) := by
  let q := upper p.set
  refine ⟨core q, core_le_core.mpr (Point.same_le p.set (by change p.level ≤ 3; omega)),
    ⟨leaf q false, lt_of_le_of_ne (core_le_leaf.mpr le_rfl) (by simp)⟩, ?_⟩
  refine (finite_range (leaf q)).subset ?_
  have hq {a : Point I} (ha : q ≤ a) : q = a := by
    by_contra hne
    have := Point.level_lt (lt_of_le_of_ne ha hne)
    change 3 < a.level at this
    omega
  rintro (a | ⟨a, b⟩ | f) h
  · have ha : core q < core a := h
    exact (ha.ne (congrArg core (hq (core_le_core.mp ha.le)))).elim
  · have ha : core q < leaf a b := h
    exact ⟨b, by rw [hq (core_le_leaf.mp ha.le)]⟩
  · have ha : core q < pick f := h
    exact False.elim ha.le

private theorem not_ordinary_leaf (p : Point I) (b : Bool) : ¬ Ordinary (leaf p b) := by
  rintro ⟨y, hy, ⟨z, hz⟩, -⟩
  have h := hy.trans_lt (show y < z from hz)
  exact h.ne (leaf_le.mp h.le)

variable [Uncountable I]

private theorem not_ordinary_pick (f : Subsets I → Bool) : ¬ Ordinary (pick f) := by
  rintro ⟨y, hy, hn, hf⟩
  cases y with
  | core _ => exact hy
  | leaf p b => exact not_ordinary_leaf p b ⟨_, le_rfl, hn, hf⟩
  | pick g =>
    let v (i : I) := leaf (upper {Sum.inl i}) (g {Sum.inl i})
    have hinj : Injective v := by
      intro i j h
      simpa [v, Point.ext_iff, upper] using (Node.leaf.inj h).1
    exact infinite_range_of_injective hinj (hf.subset (by
      rintro _ ⟨i, rfl⟩
      exact lt_of_le_of_ne (pick_le_leaf.mpr ⟨rfl, rfl⟩) (by simp)))

/-- Every order automorphism preserves the four-level suborder. -/
theorem map_core (e : Node I ≃o Node I) (p : Point I) : ∃ q, e (core p) = core q := by
  have h := ordinary_map e (ordinary_core p)
  generalize e (core p) = z at *
  cases z with
  | core q => exact ⟨q, rfl⟩
  | leaf q b => exact (not_ordinary_leaf q b h).elim
  | pick f => exact (not_ordinary_pick f h).elim

/-- Restriction of an order automorphism to the ordinary points. -/
noncomputable def restrict (e : Node I ≃o Node I) : Point I ≃o Point I where
  toFun p := (map_core e p).choose
  invFun p := (map_core e.symm p).choose
  left_inv p := Node.core.inj (by rw [← (map_core _ _).choose_spec,
    ← (map_core _ _).choose_spec, e.symm_apply_apply])
  right_inv p := Node.core.inj (by rw [← (map_core _ _).choose_spec,
    ← (map_core _ _).choose_spec, e.apply_symm_apply])
  map_rel_iff' {p q} := by
    change (map_core e p).choose ≤ (map_core e q).choose ↔ p ≤ q
    rw [← core_le_core, ← (map_core e p).choose_spec, ← (map_core e q).choose_spec,
      e.le_iff_le, core_le_core]

theorem restrict_apply (e : Node I ≃o Node I) (p : Point I) :
    e (core p) = core (restrict e p) := (map_core e p).choose_spec

/-- The pair of leaves over a point maps to the pair over its image. -/
theorem map_leaf (e : Node I ≃o Node I) (p : Point I) (b : Bool) :
    ∃ c, e (leaf p b) = leaf (restrict e p) c := by
  have h : ∀ y, e (leaf p b) ≤ y → e (leaf p b) = y := by
    intro y
    obtain ⟨z, rfl⟩ := e.surjective y
    exact fun h ↦ congrArg e (leaf_le.mp (e.le_iff_le.mp h))
  obtain ⟨q, c, he⟩ := maximal_iff.mp h
  have heq : restrict e p = q := by
    apply le_antisymm
    · rw [← core_le_leaf (b := c), ← he, ← restrict_apply, e.le_iff_le]
      exact core_le_leaf.mpr le_rfl
    · obtain ⟨r, rfl⟩ := (restrict e).surjective q
      apply (restrict e).monotone
      rw [← core_le_leaf (b := b), ← e.le_iff_le, he, restrict_apply]
      exact core_le_leaf.mpr le_rfl
  exact ⟨c, by rw [he, heq]⟩

end TopologyByExample.FiniteSubsetOrder.LeafPairs
