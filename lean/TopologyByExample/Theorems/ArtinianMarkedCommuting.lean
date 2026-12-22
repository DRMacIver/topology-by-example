/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSparseSize
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Tactic.NormNum

/-!
# Commuting actions on singleton and doubleton fibres

An abelian quotient group acts on the singleton fibres through a
commuting family. If size-preserving symmetries fix the indices of
all larger fibres, doubletons also carry commuting actions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

/-- Size-preserving symmetries of the quotient need only fix the
doubletons for the total group to be abelian. -/
theorem abelian_restricted [T0Space X] [AbelianHomeomorphismGroup X]
    (h : IndiscreteFibres m p) (hm : ∀ x, m x ≤ 2)
    (hfix : ∀ d : X ≃ₜ X, (∀ x, m x = m (d x)) → ∀ x, m x ≠ 1 → d x = x) :
    AbelianHomeomorphismGroup Y := by
  constructor
  intro f g
  apply Homeomorph.ext
  intro y
  by_cases hy : m (p y) = 1
  · obtain ⟨d, hd, hd'⟩ := h.descend f
    obtain ⟨e, he, he'⟩ := h.descend g
    have hc : e (d (p y)) = d (e (p y)) :=
      congrArg (fun a : X ≃ₜ X ↦ a (p y)) (AbelianHomeomorphismGroup.out d e)
    have h₁ : m (e (d (p y))) = 1 := (he' _).symm.trans ((hd' _).symm.trans hy)
    have := (h.singleton_iff _).mp h₁
    have ha : p (g (f y)) = e (d (p y)) := by rw [he, hd]
    have hb : p (f (g y)) = e (d (p y)) := by rw [hd, he, hc]
    exact congrArg Subtype.val (Subsingleton.elim
      (⟨g (f y), ha⟩ : {z // p z = e (d (p y))}) ⟨f (g y), hb⟩)
  let F := {z // p z = p y}
  have hsize : #F ≤ 2 := (h.size _).trans_le (hm _)
  have : Finite F := mk_lt_aleph0_iff.mp (hsize.trans_lt ofNat_lt_aleph0)
  have hc : IsMulCommutative (Equiv.Perm F) := by
    rw [Equiv.Perm.isMulCommutative_iff_card_le_two]
    rw [← Nat.cast_card] at hsize
    exact_mod_cast hsize
  have hi (e : Y ≃ₜ Y) (z : Y) : p z = p y ↔ p (e z) = p y := by
    obtain ⟨d, hd, hd'⟩ := h.descend e
    rw [hd, ← d.injective.eq_iff (a := p z) (b := p y), hfix d hd' _ hy]
  let act (e : Y ≃ₜ Y) : Equiv.Perm F := e.toEquiv.subtypeEquiv (hi e)
  let z : F := ⟨y, rfl⟩
  exact congrArg Subtype.val (DFunLike.congr_fun (isMulCommutative_iff.mp hc (act g) (act f)) z)

end TopologyByExample.MarkedFibres.InfiniteBase
