/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitFrame
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions
import Mathlib.Tactic.NormNum

/-!
# Indiscrete fibres over a rigid marked space

A rigid base allows independent permutations within each fibre.
The common size of the nonsingleton fibres may be finite or infinite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres

universe u

/-- Properties read from a uniformly thickened finite quotient.
The letters denote isolated points, closed points, collectionwise
Hausdorffness, D-space, stabilizers, cuts, commutation and fixed points. -/
structure Outcome (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (κ : Cardinal.{u})
    (A B H D S C G P : Prop) : Prop where
  /-- The Kolmogorov quotient is the given base. -/
  quotient : Nonempty (SeparationQuotient Y ≃ₜ X)
  /-- Some fibre is nonsingleton. -/
  nonsep : ¬ T0Space Y
  /-- The lower cardinal bound. -/
  four : 4 ≤ #Y
  /-- Finiteness for finite parameters. -/
  finite : Finite Y ↔ κ < ℵ₀
  /-- Infinite parameters give the exact size. -/
  size : ℵ₀ ≤ κ → #Y = κ
  /-- Existence of an isolated point. -/
  isolated : HasIsolatedPoint Y ↔ A
  /-- Existence of a closed point. -/
  closed : HasClosedPoint Y ↔ B
  /-- Separation of closed discrete sets. -/
  cwh : CollectionwiseHausdorffSpace Y ↔ H
  /-- Existence of closed discrete kernels. -/
  kernel : VanDouwenDSpace Y ↔ D
  /-- Every point stabilizer is nontrivial. -/
  stabilizers : (∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) ↔ S
  /-- Existence of a cut point. -/
  cut : HasCutPoint Y ↔ C
  /-- Commutation of all homeomorphisms. -/
  abelian : AbelianHomeomorphismGroup Y ↔ G
  /-- Fixed points of all homeomorphisms. -/
  fixed : HomeomorphismFixedPointProperty Y ↔ P
  /-- Pseudonormality requires all closed fibres to be uncountable. -/
  pseudo : PseudonormalSpace Y ↔ ℵ₀ < κ ∧ ¬B
  /-- Local injective path connectedness via the minimal opens. -/
  paths : LocallyInjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ κ ∧ ¬A

namespace Frame

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X} {κ : Cardinal.{u}} {A B H D S C : Prop}
  [T0Space X] [Finite X] (F : Frame X C)

omit [T0Space X] in
private theorem cwh (h : Choices A B H D S C) (q : IndiscreteFibres m p)
    (hs : ∀ x, m x = 1 ↔ F.keep A B H D S x) : CollectionwiseHausdorffSpace Y ↔ H := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  rw [q.collectionwiseHausdorff_iff]
  constructor
  · intro hh
    by_contra hn
    exact F.distinct_closed.1 (hh _ _ _ F.above.2 F.above.1 F.closed.2.1
      ((hs _).mpr ((F.closed_mark h F.closed.2.1).mpr (Or.inr (Or.inr (Or.inl ⟨hn, rfl⟩)))))
      F.closed.1 ((hs _).mpr ((F.mark_b h).mpr (h.few hn))))
  intro hh _ y z _ _ hy hmy hz hmz
  have aux (x : X) (hx : IsClosed ({x} : Set X)) (he : m x = 1) : x = F.b := by
    have h₁ := (F.closed_mark h hx).mp ((hs _).mp he)
    have h₂ := h.single
    have h₃ := h.all
    grind
  exact (aux y hy hmy).trans (aux z hz hmz).symm

private theorem kernel (h : Choices A B H D S C) (q : IndiscreteFibres m p)
    (hs : ∀ x, m x = 1 ↔ F.keep A B H D S x) : VanDouwenDSpace Y ↔ D := by
  constructor
  · intro hd
    by_contra hn
    exact not_dSpace q F.closed.2.2 (mt ((hs _).trans (F.mark_t h)).mp hn) hd
  intro hd
  exact dSpace q fun x hx ↦ (hs x).mpr ((F.closed_mark h hx).mpr (Or.inl hd))

omit [T0Space X] [Finite X] in
private theorem cut (h : Choices A B H D S C) (q : IndiscreteFibres m p)
    (hs : ∀ x, m x = 1 ↔ F.keep A B H D S x) : HasCutPoint Y ↔ C := by
  rw [q.cut_iff]
  constructor
  · rintro ⟨_, x, hx, -⟩
    exact F.cuts ⟨x, hx⟩
  intro hc
  obtain ⟨hcon, ha, hb⟩ := F.cut_at hc
  refine ⟨hcon, ?_⟩
  rcases h.cut hc with a | b
  · exact ⟨F.a, ha, (hs _).mpr ((F.mark_a h).mpr a)⟩
  exact ⟨F.b, hb, (hs _).mpr ((F.mark_b h).mpr b)⟩

private theorem pseudo (h : Choices A B H D S C) (q : IndiscreteFibres m p)
    (hs : ∀ x, m x = 1 ↔ F.keep A B H D S x) (hr : ∀ x, m x ≠ 1 → m x = κ)
    (hm : ∀ x, m x ≤ κ) : PseudonormalSpace Y ↔ ℵ₀ < κ ∧ ¬B := by
  constructor
  · intro hp
    have hb : ℵ₀ < m F.b := lt_of_not_ge fun hk ↦ not_pseudo q F.above.1 F.above.2
      F.closed.1 F.closed.2.1 F.distinct_closed.1 hk hp
    exact ⟨hb.trans_le (hm F.b), fun he ↦ hb.not_ge
      (((hs _).mpr ((F.mark_b h).mpr he)).trans_le one_le_aleph0)⟩
  rintro ⟨hk, hb⟩
  apply MarkedFibres.pseudo q
  intro x hx
  refine hk.trans_eq (hr x ?_).symm
  intro he
  have h₁ := (F.closed_mark h hx).mp ((hs x).mp he)
  have h₂ := h.single
  have h₃ := h.all
  have h₄ := h.few
  grind

variable [RigidSpace X]

omit [Finite X] in
private theorem symmetry (h : Choices A B H D S C) (q : IndiscreteFibres m p)
    (hs : ∀ x, m x = 1 ↔ F.keep A B H D S x) (hr : ∀ x, m x ≠ 1 → m x = κ) :
    AbelianHomeomorphismGroup Y ↔ κ = 2 := by
  rw [q.abelian_iff]
  constructor
  · rintro ⟨-, ht⟩
    obtain ⟨x, hx, -⟩ := F.omitted h
    have hn := mt (hs x).mp hx
    exact (hr x hn).symm.trans (ht x hn).1
  intro hk
  constructor
  · intro e d _ _
    rw [RigidSpace.out e, RigidSpace.out d]
  exact fun x hx ↦ ⟨(hr x hx).trans hk, fun d _ ↦ by rw [RigidSpace.out d]; rfl⟩

omit [Finite X] in
private theorem stabilizers (h : Choices A B H D S C) (q : IndiscreteFibres m p)
    (hs : ∀ x, m x = 1 ↔ F.keep A B H D S x) (hr : ∀ x, m x ≠ 1 → m x = κ)
    (hk : ¬S → κ = 2) (ht : ¬ T0Space Y) :
    (∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) ↔ S := by
  obtain ⟨x, hx, ho⟩ := F.omitted h
  rw [← not_iff_not, q.trivial_stabilizer_iff ht]
  constructor
  · rintro ⟨-, a, -, ha⟩ hS
    obtain ⟨z, hne, hz⟩ := ho.mp hS
    have he : x = a := by_contra fun hxa ↦ hx ((hs x).mp (ha x hxa))
    exact hz ((hs z).mp (ha z (he ▸ hne)))
  intro hn
  refine ⟨fun d _ ↦ RigidSpace.out d, x, (hr x (mt (hs x).mp hx)).trans (hk hn), ?_⟩
  intro z hzx
  exact (hs z).mpr (by_contra fun hz ↦ hn (ho.mpr ⟨z, hzx, hz⟩))

include F in
/-- Mark a finite rigid base with the stated endpoint data. Every
unmarked point acquires `κ` copies. -/
theorem realize (h : Choices A B H D S C) (hk : 1 < κ) (h₂ : ¬S → κ = 2) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Outcome X Y κ A B H D S C (κ = 2) True := by
  obtain ⟨Y, t, p, m, q, hs, hr, hm⟩ := with_marks (F.keep A B H D S) hk
  obtain ⟨x, hx, -⟩ := F.omitted h
  have hn := mt (hs x).mp hx
  have ht : ¬ T0Space Y := fun hh ↦ hn (q.t0_iff.mp hh x)
  obtain ⟨-, hf, he⟩ := MarkedFibres.size q hm ⟨x, hr x hn⟩
  have hA := (hs _).trans (F.mark_a h)
  have hB := (hs _).trans (F.mark_b h)
  have ha (z : X) (hz : IsOpen ({z} : Set X)) (h₁ : m z = 1) : A :=
    ((F.open_mark h hz).mp ((hs z).mp h₁)).1
  refine ⟨Y, t, ⟨q.quotientHomeomorph⟩, ht, F.four.trans (mk_le_of_surjective q.surjective), hf, he,
    ?_, ?_,
    F.cwh h q hs, F.kernel h q hs, F.stabilizers h q hs hr h₂ ht, F.cut h q hs,
    F.symmetry h q hs hr, ?_, F.pseudo h q hs hr hm,
    paths q F.opened.1 (F.separate _ F.opened.1) hA.mpr ha (hm _) hr⟩
  · rw [q.endpoints.1]
    exact ⟨fun ⟨z, hz, h₁⟩ ↦ ha z hz h₁, fun h' ↦ ⟨F.a, F.opened.1, hA.mpr h'⟩⟩
  · rw [q.endpoints.2]
    refine ⟨fun ⟨z, hz, h₁⟩ ↦ ?_, fun h' ↦ ⟨F.b, F.closed.1, hB.mpr h'⟩⟩
    have h₃ := (F.closed_mark h hz).mp ((hs z).mp h₁)
    have h₄ := h.single
    have h₅ := h.all
    have h₆ := h.few
    grind
  obtain ⟨z, hz⟩ := F.marked h
  exact iff_true_intro (fixed_rigid q ((hs z).mpr hz) inferInstance)

end Frame

end TopologyByExample.MarkedFibres
