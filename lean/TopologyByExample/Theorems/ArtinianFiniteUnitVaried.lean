/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitFrameModels
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions

/-!
# Three possible sizes for indiscrete fibres over a finite order

Keep the marked fibres singleton, reserve a separate site for the
desired infinite cardinal and use doubletons otherwise. Enlarging
closed and isolated fibres independently controls pseudonormality
and local injective path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres

universe u

/-- A singleton marking and a second set containing a site at which to
attain the full cardinality. The parameters record isolated and closed
points, collectionwise Hausdorffness, the D-space property, cuts and
the homeomorphism fixed-point property. -/
structure Sites {X : Type u} [TopologicalSpace X] (P Q : X → Prop) (A B H D C F : Prop) :
    Prop where
  /-- The large fibres must include a site outside the singleton set. -/
  room : ∃ x, Q x ∧ ¬P x
  /-- A site at which a small fibre obstructs local injective paths. -/
  high : ∃ a : X, IsOpen ({a} : Set X) ∧ ¬IsClosed ({a} : Set X) ∧ ¬Q a ∧ (A → P a)
  /-- A site at which a small fibre obstructs pseudonormality. -/
  low : ∃ x b c : X, x ⤳ b ∧ x ⤳ c ∧ IsClosed ({b} : Set X) ∧
    IsClosed ({c} : Set X) ∧ c ≠ b ∧ ¬Q b ∧ (B → P b)
  /-- Marked isolated points are allowed only on request. -/
  opens : ∀ x : X, IsOpen ({x} : Set X) → P x → A
  /-- Marked closed points are allowed only on request. -/
  closed : ∀ x : X, IsClosed ({x} : Set X) → P x → B
  /-- Distinct marked closed points have disjoint least neighbourhoods. -/
  cwh : (∀ x y z : X, x ⤳ y → x ⤳ z → IsClosed ({y} : Set X) → P y →
    IsClosed ({z} : Set X) → P z → y = z) ↔ H
  /-- The marking covers all closed points. -/
  kernel : (∀ x : X, IsClosed ({x} : Set X) → P x) ↔ D
  /-- A marked point is a cut point. -/
  cuts : (PreconnectedSpace X ∧ ∃ x : X, ¬ IsPreconnected ({x}ᶜ : Set X) ∧ P x) ↔ C
  /-- A rigid base with a singleton fibre forces a fixed point. -/
  fixed : F → RigidSpace X ∧ ∃ x, P x
  /-- A symmetry respecting both sets moves every marked point. -/
  move : ¬F → ∃ e : X ≃ₜ X, (∀ x, P (e x) ↔ P x) ∧ (∀ x, Q (e x) ↔ Q x) ∧
    ∀ x, P x → e x ≠ x

/-- Realisation at a prescribed infinite cardinal. -/
structure Varied (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (κ : Cardinal.{u})
    (A B H D C F J L : Prop) : Prop where
  /-- The prescribed quotient. -/
  quotient : Nonempty (SeparationQuotient Y ≃ₜ X)
  /-- The total cardinality. -/
  size : #Y = κ
  /-- The space fails the Kolmogorov separation axiom. -/
  nonsep : ¬T0Space Y
  /-- Existence of isolated points. -/
  isolated : HasIsolatedPoint Y ↔ A
  /-- Existence of closed points. -/
  closed : HasClosedPoint Y ↔ B
  /-- Separation of closed discrete sets. -/
  cwh : CollectionwiseHausdorffSpace Y ↔ H
  /-- Existence of closed discrete kernels. -/
  kernel : VanDouwenDSpace Y ↔ D
  /-- Existence of a cut point. -/
  cut : HasCutPoint Y ↔ C
  /-- Fixed points of all self-homeomorphisms. -/
  fixed : HomeomorphismFixedPointProperty Y ↔ F
  /-- Pseudonormality determined by closed fibres. -/
  pseudo : PseudonormalSpace Y ↔ J ∧ ℵ₀ < κ ∧ ¬B
  /-- Local injective paths determined by isolated fibres. -/
  paths : LocallyInjectivelyPathConnectedSpace Y ↔ L ∧ 𝔠 ≤ κ ∧ ¬A
  /-- An infinite fibre gives noncommuting permutations. -/
  nonabelian : ¬AbelianHomeomorphismGroup Y
  /-- Every point stabilizer is nontrivial. -/
  stabilizers : ∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y

namespace Sites

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X} {κ : Cardinal.{u}}
  {P Q : X → Prop} {A B H D C F J L : Prop}

/-- The reserved fibres and the independently selected endpoint classes. -/
def large (Q : X → Prop) (J L : Prop) (x : X) : Prop :=
  Q x ∨ J ∧ IsClosed ({x} : Set X) ∨ L ∧ IsOpen ({x} : Set X)

private theorem sizes (P Q : X → Prop) (J L : Prop) (hk : ℵ₀ ≤ κ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (p : Y → X) (m : X → Cardinal.{u}),
      IndiscreteFibres m p ∧ (∀ x, m x = 1 ↔ P x) ∧
      (∀ x, ¬P x → large Q J L x → m x = κ) ∧
      (∀ x, ¬large Q J L x → m x ≤ ℵ₀) ∧
      (∀ x, m x ≤ κ) ∧
      ∀ e : X ≃ₜ X, (∀ x, P (e x) ↔ P x) → (∀ x, Q (e x) ↔ Q x) → ∀ x, m x = m (e x) := by
  classical
  have ht : (2 : Cardinal.{u}) < ℵ₀ := by simp
  have h2 : (1 : Cardinal.{u}) < 2 := one_lt_two
  have h1 := h2.trans (ht.trans_le hk)
  let m (x : X) := if P x then (1 : Cardinal.{u}) else if large Q J L x then κ else 2
  have hp (x : X) : 0 < m x := by
    dsimp [m]
    split_ifs
    · exact zero_lt_one
    · exact zero_lt_one.trans h1
    exact zero_lt_one.trans h2
  obtain ⟨Y, t, p, q⟩ := IndiscreteFibres.exists_with_sizes m hp
  refine ⟨Y, t, p, m, q, ?_, ?_, ?_, ?_, ?_⟩
  · intro x
    dsimp [m]
    split_ifs <;> simp_all only [h1.ne', h2.ne']
  · exact fun x h k ↦ by simp only [m, ite_eq_right h, ite_eq_left k]
  · intro x h
    simp only [m, ite_eq_right h]
    split
    · exact one_le_aleph0
    exact ht.le
  · intro x
    dsimp [m]
    split_ifs
    · exact h1.le
    · exact le_rfl
    exact ht.le.trans hk
  intro e h k x
  have ho : IsOpen ({e x} : Set X) ↔ IsOpen ({x} : Set X) := by
    simpa only [image_singleton] using e.isOpen_image (s := {x})
  have hc : IsClosed ({e x} : Set X) ↔ IsClosed ({x} : Set X) := by
    simpa only [image_singleton] using e.isClosed_image (s := {x})
  unfold m large
  split_ifs <;> first | rfl | grind

variable [Finite X] [T0Space X] (f : Sites P Q A B H D C F)

include f

private theorem pseudo_iff (q : IndiscreteFibres m p)
    (hs : ∀ x, m x = 1 ↔ P x)
    (hr : ∀ x, ¬P x → large Q J L x → m x = κ)
    (hh : ∀ x, ¬large Q J L x → m x ≤ ℵ₀)
    (hm : ∀ x, m x ≤ κ) : PseudonormalSpace Y ↔ J ∧ ℵ₀ < κ ∧ ¬B := by
  obtain ⟨_, b, _, h₁, h₂, hb, hc, ne, nb, h⟩ := f.low
  constructor
  · intro hp
    have hl : ℵ₀ < m b :=
      lt_of_not_ge fun hk ↦ not_pseudo q h₁ h₂ hb hc ne hk hp
    have hn : ¬IsOpen ({b} : Set X) := by
      intro ho
      have ex := h₁.mem_open ho (mem_singleton b)
      exact ne (h₂.mem_closed hb ex)
    have hj := of_not_not (mt (hh b) hl.not_ge)
    exact ⟨hj.elim (fun k ↦ (nb k).elim) (fun k ↦ k.elim And.left
      (fun k ↦ (hn k.2).elim)), hl.trans_le (hm b),
      fun ht ↦ hl.not_ge (((hs b).mpr (h ht)).trans_le one_le_aleph0)⟩
  rintro ⟨hj, hk, hB⟩
  exact pseudo q fun x hx ↦ hk.trans_eq
    (hr x (fun l ↦ hB (f.closed x hx l)) (Or.inr (Or.inl ⟨hj, hx⟩))).symm

private theorem paths_iff (q : IndiscreteFibres m p)
    (hs : ∀ x, m x = 1 ↔ P x)
    (hr : ∀ x, ¬P x → large Q J L x → m x = κ)
    (hh : ∀ x, ¬large Q J L x → m x ≤ ℵ₀)
    (hm : ∀ x, m x ≤ κ) :
    LocallyInjectivelyPathConnectedSpace Y ↔ L ∧ 𝔠 ≤ κ ∧ ¬A := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  obtain ⟨a, ha, hn, na, h⟩ := f.high
  rw [q.local_paths_iff]
  constructor
  · intro hl
    have hge : 𝔠 ≤ m a := le_of_not_gt fun hsmall ↦ hn (hl _ ha hsmall).1
    have hj := of_not_not (mt (hh a) (aleph0_lt_continuum.trans_le hge).not_ge)
    exact ⟨hj.elim (fun k ↦ (na k).elim) (fun k ↦ k.elim
      (fun k ↦ (hn k.2).elim) And.left), hge.trans (hm _),
      fun h' ↦ (one_le_aleph0.trans_lt aleph0_lt_continuum).not_ge
        (hge.trans_eq ((hs a).mpr (h h')))⟩
  rintro ⟨hl, hk, hA⟩ x hx hsmall
  exact False.elim (hk.not_gt ((hr x (fun h ↦ hA (f.opens _ hx h))
    (Or.inr (Or.inr ⟨hl, hx⟩))) ▸ hsmall))

/-- Enlarge the endpoint classes independently, keeping all marked
fibres singleton and all reserved unmarked fibres of size `κ`. -/
theorem realize (hk : ℵ₀ ≤ κ) (J L : Prop) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Varied X Y κ A B H D C F J L := by
  obtain ⟨Y, t, p, m, q, hs, hr, hh, hm, he⟩ := sizes P Q J L hk
  obtain ⟨w, hw, nw⟩ := f.room
  have hl := hr w nw (Or.inl hw)
  have ht : ¬T0Space Y := fun h ↦ nw ((hs w).mp (q.t0_iff.mp h w))
  have ht' : (3 : Cardinal.{u}) ≤ m w := (show (3 : Cardinal.{u}) ≤ ℵ₀ by simp).trans
    (hk.trans_eq hl.symm)
  obtain ⟨a, ho, -, -, ha⟩ := f.high
  obtain ⟨-, b, -, -, -, hc, -, -, -, hb⟩ := f.low
  refine ⟨Y, t, ⟨q.quotientHomeomorph⟩, (size q hm ⟨w, hl⟩).2.2 hk,
    ht, ?_, ?_, ?_, ?_, ?_, ?_, f.pseudo_iff q hs hr hh hm, f.paths_iff q hs hr hh hm,
    nonabelian q ht', ?_⟩
  · rw [q.endpoints.1]
    exact ⟨fun ⟨z, h, k⟩ ↦ f.opens z h ((hs _).mp k),
      fun h ↦ ⟨a, ho, (hs _).mpr (ha h)⟩⟩
  · rw [q.endpoints.2]
    exact ⟨fun ⟨z, h, k⟩ ↦ f.closed z h ((hs _).mp k),
      fun h ↦ ⟨b, hc, (hs _).mpr (hb h)⟩⟩
  · have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
    simpa only [q.collectionwiseHausdorff_iff, hs] using f.cwh
  · rw [← f.kernel]
    exact ⟨fun h z hz ↦ (hs _).mp (by_contra fun k ↦ not_dSpace q hz k h),
      fun h ↦ dSpace q (fun z hz ↦ (hs _).mpr (h z hz))⟩
  · simpa only [q.cut_iff, hs] using f.cuts
  · constructor
    · intro hf
      by_contra hn
      obtain ⟨e, hp, hq, h⟩ := f.move hn
      obtain ⟨x, hx, h'⟩ := q.hfpp_iff.mp hf e (he e hp hq)
      exact h x ((hs x).mp h') hx
    intro h
    obtain ⟨hg, z, hz⟩ := f.fixed h
    exact fixed_rigid q ((hs z).mpr hz) hg
  by_contra hn
  obtain ⟨-, z, hz, h⟩ := (q.trivial_stabilizer_iff ht).mp hn
  by_cases e : w = z
  · rw [e, hz] at ht'
    norm_num at ht'
  exact nw ((hs w).mp (h w e))

end Sites

end TopologyByExample.MarkedFibres
