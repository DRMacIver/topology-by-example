/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedInfiniteThree
import TopologyByExample.Theorems.InseparableActions
import Mathlib.Data.Finite.Perm
import Mathlib.Dynamics.PeriodicPts.Lemmas
import Mathlib.GroupTheory.Perm.Fin

/-!
# Homeomorphisms of spaces with bounded finite fibres

Bounded finite fibres over a quotient with torsion homeomorphism
group preserve torsion. If the quotient is rigid and the fibres
have size at most two, all homeomorphisms commute.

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

variable [T0Space X]

/-- A finite bound on the fibre sizes suffices to preserve periodicity
of all homeomorphisms. -/
theorem bounded_torsion (h : IndiscreteFibres m p) {n : ℕ} (hm : ∀ x, m x ≤ n)
    [TorsionHomeomorphismGroup X] : TorsionHomeomorphismGroup Y := by
  classical
  constructor
  intro e
  obtain ⟨d, hd, -⟩ := h.descend e
  obtain ⟨k, hk, hpow⟩ := TorsionHomeomorphismGroup.out d
  have hsem : Semiconj p (e : Y → Y) (d : X → X) := hd
  let f := (e : Y → Y)^[k]
  have hf (y : Y) : p (f y) = p y := (hsem.iterate_right k y).trans (congrFun hpow _)
  refine ⟨k * n.factorial, Nat.mul_pos hk (Nat.factorial_pos n), ?_⟩
  rw [iterate_mul]
  funext y
  let F := {z // p z = p y}
  have hcard : #F ≤ n := (h.size _).trans_le (hm _)
  have : Finite F := mk_lt_aleph0_iff.mp (hcard.trans_lt natCast_lt_aleph0)
  let _ := Fintype.ofFinite F
  let g (z : F) : F := ⟨f z, (hf _).trans z.property⟩
  have hgi : Injective g := fun a b hab ↦
    Subtype.ext ((e.injective.iterate k) (congrArg Subtype.val hab))
  have hs : Semiconj Subtype.val g f := fun _ ↦ rfl
  have hn : Fintype.card F ≤ n := by
    rw [← Nat.cast_le (α := Cardinal.{u}), ← Nat.card_eq_fintype_card, Nat.cast_card]
    exact hcard
  obtain ⟨q, hq⟩ := Nat.factorial_dvd_factorial hn
  let z : F := ⟨y, rfl⟩
  change f^[n.factorial] z.val = z.val
  rw [← hs.iterate_right, hq, iterate_mul,
    injective_iff_iterate_factorial_card_eq_id.mp hgi, iterate_id]
  rfl

/-- Commutativity for fibres of at most two points over a rigid base. -/
theorem small_abelian (h : IndiscreteFibres m p) (hm : ∀ x, m x ≤ 2)
    [RigidSpace X] : AbelianHomeomorphismGroup Y := by
  have hp (e : Y ≃ₜ Y) (y : Y) : p (e y) = p y := by
    obtain ⟨d, hd, -⟩ := h.descend e
    rw [hd, RigidSpace.out d]
    rfl
  constructor
  intro f g
  apply Homeomorph.ext
  intro y
  let F := {z // p z = p y}
  have hsize : #F ≤ 2 := (h.size _).trans_le (hm _)
  have : Finite F := mk_lt_aleph0_iff.mp (hsize.trans_lt ofNat_lt_aleph0)
  have hc : IsMulCommutative (Equiv.Perm F) := by
    rw [Equiv.Perm.isMulCommutative_iff_card_le_two]
    rw [← Nat.cast_card] at hsize
    exact_mod_cast hsize
  let act (e : Y ≃ₜ Y) : Equiv.Perm F := e.toEquiv.subtypeEquiv fun z ↦
    show p z = p y ↔ p (e z) = p y by rw [hp]
  let z : F := ⟨y, rfl⟩
  exact congrArg Subtype.val (DFunLike.congr_fun (isMulCommutative_iff.mp hc (act g) (act f)) z)

/-- Countability of the group permits only finitely many nontrivial
fibres. -/
theorem finite_exceptions (h : IndiscreteFibres m p) [CountableHomeomorphismGroup Y] :
    {x | m x ≠ 1}.Finite := by
  have hf := HomeoGroups.finite_inseparable_points (X := Y)
  apply (hf.image p).subset
  intro x hx
  have : Nontrivial {y // p y = x} :=
    not_subsingleton_iff_nontrivial.mp (mt (h.singleton_iff _).mpr hx)
  obtain ⟨y, z, hyz⟩ := exists_pair_ne {y // p y = x}
  exact ⟨y, ⟨z, fun he ↦ hyz (Subtype.ext he.symm),
    h.inseparable_iff.mpr (y.property.trans z.property.symm)⟩, y.property⟩

/-- With only finitely many nontrivial finite fibres over a base with
finite homeomorphism group, the total group is finite. -/
theorem group_finite (h : IndiscreteFibres m p) [FiniteHomeomorphismGroup X]
    (hf : {x | m x ≠ 1}.Finite) (hm : ∀ x, m x < ℵ₀) : FiniteHomeomorphismGroup Y := by
  classical
  let D := {y | m (p y) ≠ 1}
  have hD : D.Finite := by
    refine (hf.biUnion (fun x _ ↦ (h.finite_fibre x).mpr (hm x))).subset ?_
    intro y hy
    exact mem_iUnion₂.mpr ⟨p y, hy, rfl⟩
  have := hD.to_subtype
  have := FiniteHomeomorphismGroup.out (X := X)
  choose d hd he using h.descend
  let r (e : Y ≃ₜ Y) (y : D) : D := ⟨e y, by
    change m (p (e y)) ≠ 1
    rw [hd, ← he]
    exact y.property⟩
  constructor
  apply Finite.of_injective (fun e ↦ (d e, r e))
  intro e f h₁
  have h₂ : d e = d f := congrArg Prod.fst h₁
  have h₃ : r e = r f := congrArg Prod.snd h₁
  apply Homeomorph.ext
  intro y
  by_cases hy : m (p y) = 1
  · have hme : m (d f (p y)) = 1 := (he f _).symm.trans hy
    have := (h.singleton_iff _).mp hme
    have hx := Subsingleton.elim
      (⟨e y, by rw [hd, h₂]⟩ : {z // p z = d f (p y)}) ⟨f y, hd f y⟩
    exact congrArg Subtype.val hx
  exact congrArg Subtype.val (congrFun h₃ ⟨y, hy⟩)

end TopologyByExample.MarkedFibres.InfiniteBase
