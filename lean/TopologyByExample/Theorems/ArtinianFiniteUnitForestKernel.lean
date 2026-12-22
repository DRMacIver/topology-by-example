/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitForest
public import TopologyByExample.Theorems.ArtinianInflationSeparation
import all TopologyByExample.Theorems.ArtinianFiniteUnitForest
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions
import TopologyByExample.Slices.FiniteT0.UpperBoundMaps
import TopologyByExample.Theorems.ArtinianMarked
import Mathlib.Tactic.TypeStar

/-!
# Closed discrete kernels from a trivial point stabilizer

A nontrivial finite semiregular forest admits an order automorphism
fixing every minimal point. If the quotient comes from a space with
a trivial point stabilizer, its unique possible nonsingleton fibre
cannot therefore lie over a minimum.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.IndiscreteFibres

open FinitePoset FiniteT0

private theorem move {α : Type*} [PartialOrder α] [Finite α]
    (hc : ∀ x a b : α, a ≤ x → b ≤ x → a ≤ b ∨ b ≤ a)
    (hs : ∀ x y : α, (∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) → x ≤ y)
    {a b : α} (ha : IsMin a) (hb : a < b) :
    ∃ e : Equiv.Perm α, PreservesOrder e ∧ (∀ x, IsMin x → e x = x) ∧ ∃ y, e y ≠ y := by
  classical
  let P := fun x ↦ a ≤ x
  have cl {x y : α} (h : x ≤ y) : P x ↔ P y := by
    refine ⟨fun hx ↦ le_trans hx h, fun hy ↦ ?_⟩
    exact (hc y a x hy h).elim id (fun k ↦ ha k)
  let o : Subtype P := ⟨a, le_rfl⟩
  have ho (x : Subtype P) : o ≤ x := x.property
  have reg (x y : Subtype P) (h : ∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) : x ≤ y := by
    refine hs _ _ fun z hz ↦ ?_
    obtain ⟨w, hw, hz⟩ := h ⟨z, le_trans y.property hz⟩ hz
    exact ⟨w.val, hw, hz⟩
  have l : o < (⟨b, hb.le⟩ : Subtype P) := hb
  obtain ⟨c, d, ne, hg⟩ := exists_swap (fun x y z ↦ hc x.val y.val z.val) reg l
  let g := Equiv.swap c d
  let e := g.subtypeCongr (Equiv.refl _)
  have pos (x : α) (hx : P x) : e x = g ⟨x, hx⟩ :=
    Equiv.Perm.subtypeCongr.left_apply _ _ hx
  have neg (x : α) (hx : ¬ P x) : e x = x :=
    Equiv.Perm.subtypeCongr.right_apply _ _ hx
  have same (x : α) : P (e x) ↔ P x := by
    by_cases h : P x
    · rw [pos x h]
      exact iff_of_true (g ⟨x, h⟩).property h
    rw [neg x h]
  refine ⟨e, fun x y ↦ ?_, fun x hx ↦ ?_, c.val, ?_⟩
  · by_cases h : P x
    · by_cases k : P y
      · rw [pos _ h, pos _ k]
        exact hg ⟨x, h⟩ ⟨y, k⟩
      exact iff_of_false (fun le ↦ k ((same y).mp ((cl le).mp ((same x).mpr h))))
        (fun le ↦ k ((cl le).mp h))
    by_cases k : P y
    · exact iff_of_false (fun le ↦ h ((same x).mp ((cl le).mpr ((same y).mpr k))))
        (fun le ↦ h ((cl le).mpr k))
    rw [neg _ h, neg _ k]
  · by_cases h : P x
    · obtain rfl := (show a = x from le_antisymm h (hx h))
      have go : g o = o := by
        have he : g o ≤ g (g.symm o) := (hg _ _).mpr (ho _)
        exact le_antisymm (by simpa using he) (ho _)
      rw [pos _ le_rfl]
      exact congrArg Subtype.val go
    exact neg _ h
  · rw [pos _ c.property]
    exact fun he ↦ ne ((Subtype.ext he : g c = c).symm.trans (Equiv.swap_apply_left c d))

universe u

private theorem kernel {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [Finite X]
    [T0Space X] [CompletelyNormalSpace X] [SemiregularSpace X] {m : X → Cardinal.{u}}
    {p : Y → X} (h : IndiscreteFibres m p) (hd : ¬ DiscreteTopology X)
    (ht : ¬ ∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) :
    VanDouwenDSpace Y := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  apply h.dSpace_iff.mpr
  intro y
  obtain ⟨z, hl, hz⟩ := MarkedFibres.closed_above y
  refine ⟨z, hl, hz, ?_⟩
  by_contra hn
  have h₀ := mt h.t0_iff.mp (fun k ↦ hn (k z))
  obtain ⟨hr, t, _, hm⟩ := (h.trivial_stabilizer_iff h₀).mp ht
  obtain rfl := (show z = t from by_contra fun k ↦ hn (hm z k))
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := isUpperSet_specializationOrder X
  rw [discreteTopology_iff_le_eq] at hd
  push Not at hd
  obtain ⟨x, b, hxb, ne⟩ := hd
  obtain ⟨a, hxa, ha⟩ := MarkedFibres.closed_above x
  have hab := lt_of_le_of_lt (show a ≤ x from hxa) (hxb.lt_of_ne ne)
  obtain ⟨e, he, hfix, c, hc⟩ := move
    (completelyNormalSpace_iff_comparable_below.mp inferInstance)
    (semiregularSpace_iff_common_upper_bounds.mp inferInstance)
    ((isClosed_singleton_iff_isMin _).mp ha) hab
  have ez := hfix z ((isClosed_singleton_iff_isMin _).mp hz)
  have id := hr (toHomeomorph _ he) (by
    intro w
    change m w = m (e w)
    by_cases hw : w = z
    · rw [hw, ez]
    rw [hm w hw, hm _ (fun k ↦ hw (e.injective (k.trans ez.symm)))])
  exact hc (DFunLike.congr_fun id c)

end TopologyByExample.IndiscreteFibres

namespace TopologyByExample.ArtinianSpace

/-- In a semiregular Artinian forest with a strict comparison, a point
with trivial stabilizer gives the D-space property. -/
theorem kernel_of_forest {X : Type*} [TopologicalSpace X] [ArtinianSpace X]
    [SemiregularSpace X] [CompletelyNormalSpace X] (hr : ¬ R0Space X)
    (ht : ¬ ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) :
    VanDouwenDSpace X := by
  obtain ⟨_, _, _, hd⟩ := forest hr
  exact (IndiscreteFibres.quotient X).kernel hd ht

end TopologyByExample.ArtinianSpace
