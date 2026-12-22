/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitFrameModels
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions

/-!
# One closed point away from the conflicting pairs

A closed point whose least neighbourhood is a whole component may
remain a singleton even if all nontrivial intersections of least
neighbourhoods require large fibres for pseudonormality. If it is
also isolated, it creates no obstruction to local injective paths.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres

universe u

/-- A protected closed endpoint and the points used to vary the other
tests, all in the complement of its least open neighbourhood. -/
structure UnitSites (X : Type u) [TopologicalSpace X] (A : Prop) where
  /-- The protected point. -/
  z : X
  /-- The first closed point of a conflicting pair. -/
  b : X
  /-- The second member of the pair. -/
  c : X
  /-- A spare closed point. -/
  t : X
  /-- An isolated point for the path test. -/
  a : X
  /-- A second isolated point to carry a large fibre. -/
  u : X
  /-- The protected point is closed. -/
  root : IsClosed ({z} : Set X)
  /-- The protected point is isolated on request. -/
  isolated : IsOpen ({z} : Set X) ↔ A
  /-- The least neighbourhood of the protected point is closed. -/
  component : ∀ x y, x ⤳ z → x ⤳ y → y ⤳ z
  /-- Only the protected point can be clopen. -/
  single : ∀ x : X, IsClosed ({x} : Set X) → IsOpen ({x} : Set X) → x = z
  /-- Three other closed points. -/
  low : IsClosed ({b} : Set X) ∧ IsClosed ({c} : Set X) ∧ IsClosed ({t} : Set X)
  /-- The pair is distinct and has a common generisation. -/
  conflict : c ≠ b ∧ ∃ x, x ⤳ b ∧ x ⤳ c
  /-- A spare closed point is distinct from all three others. -/
  spare : t ≠ b ∧ t ≠ c ∧ t ≠ z
  /-- The isolated points are not closed. -/
  high : IsOpen ({a} : Set X) ∧ ¬IsClosed ({a} : Set X) ∧
    IsOpen ({u} : Set X) ∧ ¬IsClosed ({u} : Set X) ∧ u ≠ a

/-- The endpoint, action and cardinal tests for a protected component. -/
structure Protected (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (κ : Cardinal.{u}) (A H D J L : Prop) : Prop where
  /-- The quotient is prescribed. -/
  quotient : Nonempty (SeparationQuotient Y ≃ₜ X)
  /-- The cardinal is prescribed. -/
  size : #Y = κ
  /-- Separation fails. -/
  nonsep : ¬T0Space Y
  /-- The protected point survives. -/
  closed : HasClosedPoint Y
  /-- It is the only possible isolated point. -/
  isolated : HasIsolatedPoint Y ↔ A
  /-- Collectionwise Hausdorffness. -/
  cwh : CollectionwiseHausdorffSpace Y ↔ H
  /-- Existence of closed discrete kernels. -/
  kernel : VanDouwenDSpace Y ↔ D
  /-- Every homeomorphism has a fixed point. -/
  fixed : HomeomorphismFixedPointProperty Y
  /-- Pseudonormality. -/
  pseudo : PseudonormalSpace Y ↔ J
  /-- Local injective path connectedness. -/
  paths : LocallyInjectivelyPathConnectedSpace Y ↔ L

namespace UnitSites

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X} {κ : Cardinal.{u}}
  {A H D J L : Prop} (f : UnitSites X A)

/-- The protected point, the conflicting pair on demand and possibly
all remaining closed points. -/
def mark (H D : Prop) (x : X) : Prop :=
  x = f.z ∨ ¬H ∧ (x = f.b ∨ x = f.c) ∨ D ∧ IsClosed ({x} : Set X)

theorem closed {x : X} (h : f.mark H D x) : IsClosed ({x} : Set X) := by
  rcases h with rfl | ⟨-, rfl | rfl⟩ | h
  · exact f.root
  · exact f.low.1
  · exact f.low.2.1
  exact h.2

theorem only (hd : D → ¬H) (hh : H) {x : X} : f.mark H D x ↔ x = f.z := by
  have : ¬D := fun h ↦ hd h hh
  simp [mark, this, hh]

/-- The first isolated and first closed fibres are the only ones that
may need a countable nonsingleton. -/
private theorem sizes (H D J L : Prop) (hk : ℵ₀ ≤ κ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (p : Y → X) (m : X → Cardinal.{u}),
      IndiscreteFibres m p ∧ (∀ x, m x = 1 ↔ f.mark H D x) ∧
      (∀ x, m x ≤ κ) ∧ m f.u = κ ∧
      (∀ x, ¬f.mark H D x → (x = f.b → J) → (x = f.a → L) → m x = κ) ∧
      (¬J → m f.b ≤ ℵ₀) ∧ (¬L → m f.a ≤ ℵ₀) := by
  classical
  let small (x : X) := (x = f.b ∧ ¬J) ∨ (x = f.a ∧ ¬L)
  let m (x : X) := if f.mark H D x then (1 : Cardinal.{u}) else if small x then 2 else κ
  have h2 : (2 : Cardinal.{u}) < ℵ₀ := by simp
  have h1 : (1 : Cardinal.{u}) < 2 := one_lt_two
  have h3 := h1.trans (h2.trans_le hk)
  have hp (x : X) : 0 < m x := by
    dsimp [m]
    split_ifs
    · exact zero_lt_one
    · exact zero_lt_one.trans h1
    exact zero_lt_one.trans h3
  obtain ⟨Y, t, p, q⟩ := IndiscreteFibres.exists_with_sizes m hp
  have hi (x : X) (h : ¬f.mark H D x) (j : x = f.b → J) (l : x = f.a → L) :
      m x = κ := by
    have hx : ¬small x := fun h ↦ h.elim (fun k ↦ k.2 (j k.1)) (fun k ↦ k.2 (l k.1))
    simp only [m, ite_eq_right h, ite_eq_right hx]
  have hs (x : X) (h : small x) : m x ≤ ℵ₀ := by
    simp only [m, ite_eq_left h]
    split
    · exact one_le_aleph0
    exact h2.le
  refine ⟨Y, t, p, m, q, ?_, ?_, ?_, hi,
    fun h ↦ hs _ (Or.inl ⟨rfl, h⟩), fun h ↦ hs _ (Or.inr ⟨rfl, h⟩)⟩
  · intro x
    dsimp [m]
    split_ifs <;> simp_all only [h1.ne', h3.ne']
  · intro x
    dsimp [m]
    split_ifs
    · exact h3.le
    · exact h2.le.trans hk
    exact le_rfl
  obtain ⟨-, -, -, hu, ne⟩ := f.high
  exact hi _ (fun k ↦ hu (f.closed k)) (fun e ↦ (hu (e.symm ▸ f.low.1)).elim)
    (fun e ↦ (ne e).elim)

variable [Finite X] [T0Space X]

private theorem pseudo_iff (q : IndiscreteFibres m p)
    (hd : D → ¬H) (hj : J → H ∧ ℵ₀ < κ)
    (hi : ∀ x, ¬f.mark H D x → (x = f.b → J) → (x = f.a → L) → m x = κ)
    (hs : ¬J → m f.b ≤ ℵ₀) : PseudonormalSpace Y ↔ J := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  constructor
  · intro h
    by_contra hn
    obtain ⟨ne, x, l, k⟩ := f.conflict
    exact not_pseudo q l k f.low.1 f.low.2.1 ne (hs hn) h
  intro h
  apply q.pseudonormal_iff.mpr
  intro x y z l k _ hsmall
  obtain ⟨b, lb, hb⟩ := closed_above y
  have mt : f.mark H D b := by
    by_contra hn
    have h₁ := hi b hn (fun _ ↦ h) (fun e ↦ (f.high.2.1 (e ▸ hb)).elim)
    exact (hj h).2.not_ge (h₁ ▸ hsmall b lb)
  have e := (f.only hd (hj h).1).mp mt
  exact ⟨f.z, e ▸ lb, f.component _ _ (l.trans (e ▸ lb)) k⟩

private theorem paths_iff (q : IndiscreteFibres m p) (hl : L → 𝔠 ≤ κ)
    (hm : ∀ x, m x = 1 ↔ f.mark H D x)
    (hi : ∀ x, ¬f.mark H D x → (x = f.b → J) → (x = f.a → L) → m x = κ)
    (hs : ¬L → m f.a ≤ ℵ₀) : LocallyInjectivelyPathConnectedSpace Y ↔ L := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  rw [q.local_paths_iff]
  constructor
  · intro h
    by_contra hn
    exact f.high.2.1 (h f.a f.high.1 ((hs hn).trans_lt aleph0_lt_continuum)).1
  intro h x hx hsmall
  by_cases hp : f.mark H D x
  · exact ⟨f.closed hp, (hm x).mpr hp⟩
  have hn : ¬IsOpen ({f.b} : Set X) := by
    intro ho
    obtain ⟨ne, z, l, k⟩ := f.conflict
    exact ne (k.mem_closed f.low.1 (l.mem_open ho (mem_singleton _)))
  exact False.elim ((hl h).not_gt ((hi x hp (fun e ↦ (hn (e ▸ hx)).elim)
    (fun _ ↦ h)) ▸ hsmall))

include f in
/-- Prescribe endpoint and separation properties while retaining a point
fixed by every self-homeomorphism. -/
theorem realize (hk : ℵ₀ ≤ κ) (hd : D → ¬H) (ha : ¬H → A)
    (hj : J → H ∧ ℵ₀ < κ) (hl : L → 𝔠 ≤ κ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Protected X Y κ A H D J L := by
  obtain ⟨Y, t, p, m, q, hm, hu, hv, hi, hs, ht⟩ := f.sizes H D J L hk
  have h0 : m f.z = 1 := (hm _).mpr (.inl rfl)
  have ht0 : ¬T0Space Y := fun h ↦
    f.high.2.2.2.1 (f.closed ((hm _).mp (q.t0_iff.mp h f.u)))
  have ho (x : X) (hx : IsOpen ({x} : Set X)) : m x = 1 ↔ x = f.z :=
    ⟨fun h ↦ f.single x (f.closed ((hm x).mp h)) hx, fun e ↦ e.symm ▸ h0⟩
  refine ⟨Y, t, ⟨q.quotientHomeomorph⟩, (size q hu ⟨f.u, hv⟩).2.2 hk,
    ht0, q.endpoints.2.mpr ⟨f.z, f.root, h0⟩, ?_, ?_, ?_, ?_,
    f.pseudo_iff q hd hj hi hs, f.paths_iff q hl hm hi ht⟩
  · rw [q.endpoints.1]
    exact ⟨fun ⟨x, hx, h⟩ ↦ f.isolated.mp ((ho x hx).mp h ▸ hx),
      fun h ↦ ⟨_, f.isolated.mpr h, h0⟩⟩
  · have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
    rw [q.collectionwiseHausdorff_iff]
    constructor
    · intro h
      by_contra hn
      obtain ⟨ne, x, l, k⟩ := f.conflict
      exact ne (h x _ _ k l f.low.2.1 ((hm _).mpr (.inr (.inl ⟨hn, .inr rfl⟩)))
        f.low.1 ((hm _).mpr (.inr (.inl ⟨hn, .inl rfl⟩))))
    exact fun h _ y z _ _ _ my _ mz ↦
      ((f.only hd h).mp ((hm y).mp my)).trans ((f.only hd h).mp ((hm z).mp mz)).symm
  · constructor
    · intro h
      have hp := (hm f.t).mp
        (by_contra (fun hn ↦ not_dSpace q f.low.2.2 hn h))
      have hne := f.spare
      unfold mark at hp
      grind
    exact fun h ↦ dSpace q (fun x hx ↦ (hm x).mpr (.inr (.inr ⟨h, hx⟩)))
  by_cases hh : H
  · exact fixed_of_closed q f.root (fun x _ ↦ (hm x).trans (f.only hd hh))
  exact fixed_of_open q (f.isolated.mpr (ha hh)) ho

end UnitSites

end TopologyByExample.MarkedFibres
