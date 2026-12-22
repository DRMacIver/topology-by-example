/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFiniteUnitFrameModels
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions

/-!
# Marked points moved by one homeomorphism

Give all unmarked points a common nonsingleton fibre. A homeomorphism
preserving the marking and fixing none of the marked points induces a
fixed-point-free homeomorphism of the total space. The other separation
and action properties can be tested before choosing the cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres

universe u

/-- An invariant marking with a permutation moving every marked point,
and evidence for the prescribed endpoint, separation and cut properties. -/
structure Motion {X : Type u} [TopologicalSpace X] (P : X → Prop)
    (A B H D C : Prop) : Prop where
  /-- A lower bound on the size of the base. -/
  four : 4 ≤ #X
  /-- The points without marks will receive nonsingleton fibres. -/
  omitted : ∃ x, ¬ P x
  /-- A nonidentity motion preserving marks and moving every marked point. -/
  move : ∃ e : X ≃ₜ X, e ≠ Homeomorph.refl X ∧
    (∀ x, P (e x) ↔ P x) ∧ ∀ x, P x → e x ≠ x
  /-- An isolated point, marked if any isolated point is marked. -/
  high : ∃ x : X, IsOpen ({x} : Set X) ∧ ¬ IsClosed ({x} : Set X) ∧ (A → P x)
  /-- A closed point, marked if any closed point is marked, and a different
  closed point with which it shares a generisation. -/
  low : ∃ x b c : X, x ⤳ b ∧ x ⤳ c ∧ IsClosed ({b} : Set X) ∧
    IsClosed ({c} : Set X) ∧ c ≠ b ∧ (B → P b)
  /-- Only allow marked isolated points when requested. -/
  opens : ∀ x : X, IsOpen ({x} : Set X) → P x → A
  /-- Only allow marked closed points when requested. -/
  closed : ∀ x : X, IsClosed ({x} : Set X) → P x → B
  /-- The marked closed points have disjoint least open neighbourhoods. -/
  cwh : (∀ x y z : X, x ⤳ y → x ⤳ z → IsClosed ({y} : Set X) → P y →
    IsClosed ({z} : Set X) → P z → y = z) ↔ H
  /-- Every closed point is marked. -/
  kernel : (∀ x : X, IsClosed ({x} : Set X) → P x) ↔ D
  /-- Some cut point is marked. -/
  cuts : (PreconnectedSpace X ∧ ∃ x : X, ¬ IsPreconnected ({x}ᶜ : Set X) ∧ P x) ↔ C

/-- The symmetries preserving the marked subset commute with one another
and fix every point outside it. -/
def Controlled {X : Type*} [TopologicalSpace X] (P : X → Prop) : Prop :=
  (∀ e d : X ≃ₜ X, (∀ x, P (e x) ↔ P x) → (∀ x, P (d x) ↔ P x) →
    e.trans d = d.trans e) ∧
  ∀ e : X ≃ₜ X, (∀ x, P (e x) ↔ P x) → ∀ x, ¬ P x → e x = x

namespace Motion

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X} {κ : Cardinal.{u}} {A B H D C : Prop}
  [T0Space X] {P : X → Prop} (f : Motion P A B H D C)

include f

private theorem symmetry (hc : κ = 2 → Controlled P) (q : IndiscreteFibres m p)
    (hs : ∀ x, m x = 1 ↔ P x) (hr : ∀ x, m x ≠ 1 → m x = κ) :
    AbelianHomeomorphismGroup Y ↔ κ = 2 := by
  rw [q.abelian_iff]
  constructor
  · rintro ⟨-, ht⟩
    obtain ⟨x, hx⟩ := f.omitted
    have hn := mt (hs x).mp hx
    exact (hr _ hn).symm.trans (ht x hn).1
  intro hk
  have keep (e : X ≃ₜ X) (he : ∀ x, m x = m (e x)) (x : X) : P (e x) ↔ P x := by
    rw [← hs, ← hs, ← he]
  exact ⟨fun e d he hd ↦ (hc hk).1 e d (keep e he) (keep d hd),
    fun x hx ↦ ⟨(hr x hx).trans hk, fun e he ↦
      (hc hk).2 e (keep e he) x (mt (hs x).mpr hx)⟩⟩

private theorem moving (q : IndiscreteFibres m p)
    (hs : ∀ x, m x = 1 ↔ P x) (hr : ∀ x, m x ≠ 1 → m x = κ) (ht : ¬ T0Space Y) :
    (∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) ∧
      ¬ HomeomorphismFixedPointProperty Y := by
  obtain ⟨e, he, hk, hm⟩ := f.move
  have h (x : X) : m x = m (e x) := by
    have k := ((hs _).trans (hk x)).trans (hs x).symm
    by_cases hx : m x = 1
    · exact hx.trans (k.mpr hx).symm
    exact (hr _ hx).trans (hr _ (mt k.mp hx)).symm
  constructor
  · by_contra hn
    exact he (((q.trivial_stabilizer_iff ht).mp hn).1 e h)
  intro hf
  obtain ⟨x, hx, hx'⟩ := q.hfpp_iff.mp hf e h
  exact hm x ((hs x).mp hx') hx

variable [Finite X]

private theorem pseudo_iff (q : IndiscreteFibres m p) (hs : ∀ x, m x = 1 ↔ P x)
    (hr : ∀ x, m x ≠ 1 → m x = κ) (hm : ∀ x, m x ≤ κ) :
    PseudonormalSpace Y ↔ ℵ₀ < κ ∧ ¬B := by
  obtain ⟨_, b, _, h₁, h₂, hb, hc, ne, h⟩ := f.low
  constructor
  · intro hp
    have hl : ℵ₀ < m b :=
      lt_of_not_ge fun hk ↦ not_pseudo q h₁ h₂ hb hc ne hk hp
    exact ⟨hl.trans_le (hm _), fun ht ↦ hl.not_ge
      (((hs b).mpr (h ht)).trans_le one_le_aleph0)⟩
  rintro ⟨hk, hn⟩
  exact pseudo q fun x hx ↦ hk.trans_eq
    (hr x (fun l ↦ hn (f.closed x hx ((hs x).mp l)))).symm

/-- Prescribe uniform nonsingleton fibres while retaining a motion
that acts without fixed points. -/
theorem realize (hk : 1 < κ) (hc : κ = 2 → Controlled P) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), Outcome X Y κ A B H D True C (κ = 2) False := by
  obtain ⟨Y, t, p, m, q, hs, hr, hm⟩ := with_marks P hk
  obtain ⟨x, hx⟩ := f.omitted
  have hn := mt (hs x).mp hx
  have ht : ¬ T0Space Y := fun hh ↦ hn (q.t0_iff.mp hh x)
  obtain ⟨-, hf, he⟩ := size q hm ⟨x, hr x hn⟩
  obtain ⟨hstab, hfix⟩ := f.moving q hs hr ht
  obtain ⟨a, ha, hna, hA⟩ := f.high
  obtain ⟨-, b, -, -, -, hb, -, -, hB⟩ := f.low
  refine ⟨Y, t, ⟨q.quotientHomeomorph⟩, ht, f.four.trans (mk_le_of_surjective q.surjective),
    hf, he, ?_, ?_, ?_, ?_, iff_true_intro hstab, ?_, f.symmetry hc q hs hr,
    iff_false_intro hfix, f.pseudo_iff q hs hr hm,
    paths q ha hna (fun h ↦ (hs _).mpr (hA h))
      (fun z h k ↦ f.opens z h ((hs _).mp k)) (hm _) hr⟩
  · rw [q.endpoints.1]
    exact ⟨fun ⟨z, h, k⟩ ↦ f.opens z h ((hs _).mp k),
      fun h ↦ ⟨a, ha, (hs _).mpr (hA h)⟩⟩
  · rw [q.endpoints.2]
    exact ⟨fun ⟨z, h, k⟩ ↦ f.closed z h ((hs _).mp k),
      fun h ↦ ⟨b, hb, (hs _).mpr (hB h)⟩⟩
  · have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
    simpa only [q.collectionwiseHausdorff_iff, hs] using f.cwh
  · rw [← f.kernel]
    exact ⟨fun h z hz ↦ (hs _).mp (by_contra fun k ↦ not_dSpace q hz k h),
      fun h ↦ dSpace q (fun z hz ↦ (hs _).mpr (h z hz))⟩
  simpa only [q.cut_iff, hs] using f.cuts

end Motion

end TopologyByExample.MarkedFibres
