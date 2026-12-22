/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedModels
import Mathlib.Tactic.NormNum

/-!
# Isolated and closed markers over a disconnected finite space

Finite non-discrete T₀ spaces admit an isolated point specialising
strictly to a closed point. If collectionwise Hausdorffness fails we
can require two distinct closed specialisations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable [T0Space X] [Finite X]

/-- A finite T₀ space admits an isolated generisation at every point. -/
theorem isolated_below (x : X) : ∃ a : X, IsOpen ({a} : Set X) ∧ a ⤳ x := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨V, hsub, hv, ⟨a, ha⟩, ht⟩ := ArtinianSpace.exists_open_indiscrete
    (isOpen_nhdsKer (s := {x})) ⟨x, subset_nhdsKer (mem_singleton x)⟩
  have he : V = {a} := by
    refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr ha)
    exact ((indiscrete_iff_forall_inseparable.mp ht ⟨z, hz⟩ ⟨a, ha⟩).map
      continuous_subtypeVal).eq
  exact ⟨a, he ▸ hv, mem_nhdsKer_singleton.mp (hsub ha)⟩

/-- There are distinct isolated and closed points related by specialisation
whenever the finite T₀ space is not discrete. -/
theorem strict_endpoints (hd : ¬DiscreteTopology X) :
    ∃ a b : X, IsOpen ({a} : Set X) ∧ IsClosed ({b} : Set X) ∧ a ⤳ b ∧ a ≠ b := by
  have hn : ¬ T1Space X := fun _ ↦ hd inferInstance
  rw [t1Space_iff_specializes_imp_eq] at hn
  push Not at hn
  obtain ⟨x, y, hxy, hne⟩ := hn
  obtain ⟨a, ha, hax⟩ := isolated_below x
  obtain ⟨b, hyb, hb⟩ := closed_above y
  refine ⟨a, b, ha, hb, (hax.trans hxy).trans hyb, ?_⟩
  rintro rfl
  exact hne (hxy.antisymm (hyb.trans hax)).eq

/-- A failure of collectionwise Hausdorffness yields a pair of different
closed points with a common isolated generisation. -/
theorem fork (hh : ¬ CollectionwiseHausdorffSpace X) :
    ∃ a b c : X, IsOpen ({a} : Set X) ∧ IsClosed ({b} : Set X) ∧
      IsClosed ({c} : Set X) ∧ a ⤳ b ∧ a ⤳ c ∧ c ≠ b := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  have h : IndiscreteFibres (fun _ ↦ 1) (id : X → X) :=
    ⟨IsInducing.id, surjective_id, fun x ↦ mk_singleton x⟩
  rw [h.collectionwiseHausdorff_iff] at hh
  push Not at hh
  obtain ⟨x, b, c, hxb, hxc, hb, _, hc, _, hbc⟩ := hh
  obtain ⟨a, ha, hax⟩ := isolated_below x
  exact ⟨a, b, c, ha, hb, hc, hax.trans hxb, hax.trans hxc, hbc.symm⟩

/-- Select a strictly comparable isolated and closed pair, and retain a
second distinct closed point. The latter can be chosen to share the
generisation when collectionwise Hausdorffness fails. -/
theorem choose_strict (hd : ¬DiscreteTopology X) (hn : ¬HasFocalPoint X) :
    ∃ a b c : X, IsOpen ({a} : Set X) ∧ IsClosed ({b} : Set X) ∧
      IsClosed ({c} : Set X) ∧ a ⤳ b ∧ a ≠ b ∧ c ≠ b ∧
      (¬ CollectionwiseHausdorffSpace X → a ⤳ c) := by
  by_cases hh : CollectionwiseHausdorffSpace X
  · obtain ⟨a, b, ha, hb, hab, hne⟩ := strict_endpoints hd
    obtain ⟨x, hx⟩ := not_forall.mp (show ¬ ∀ x, x ⤳ b from fun h ↦ hn ⟨b, h⟩)
    obtain ⟨c, hc, hcl⟩ := closed_above x
    exact ⟨a, b, c, ha, hb, hcl, hab, hne, fun e ↦ hx (e ▸ hc),
      fun h ↦ False.elim (h hh)⟩
  obtain ⟨a, b, c, ha, hb, hc, hab, hac, hcb⟩ := fork hh
  exact ⟨a, b, c, ha, hb, hc, hab, fun e ↦ hcb
    (hac.mem_closed (e.symm ▸ hb) (mem_singleton a) |>.trans e), hcb, fun _ ↦ hac⟩

omit [Finite X] [T0Space X] in
/-- Retain the specified points and use equally large fibres elsewhere. -/
theorem with_marks (S : X → Prop) {κ : Cardinal.{u}} (hk : 1 < κ) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (p : Y → X) (m : X → Cardinal.{u}),
      IndiscreteFibres m p ∧ (∀ x, m x = 1 ↔ S x) ∧
      (∀ x, m x ≠ 1 → m x = κ) ∧ ∀ x, m x ≤ κ := by
  classical
  let m (x : X) := if S x then (1 : Cardinal.{u}) else κ
  have hp (x) : 0 < m x := by
    dsimp [m]
    split
    · exact zero_lt_one
    · exact zero_lt_one.trans hk
  have hs (x) : m x = 1 ↔ S x := by
    unfold m
    split
    · exact iff_of_true rfl ‹_›
    · exact iff_of_false hk.ne' ‹_›
  obtain ⟨Y, t, p, h⟩ := IndiscreteFibres.exists_with_sizes m hp
  refine ⟨Y, t, p, m, h, hs, fun x hx ↦ ite_eq_right (mt (hs x).mpr hx), ?_⟩
  intro x
  dsimp [m]
  split
  · exact hk.le
  · exact le_rfl

omit [Finite X] in
/-- One marked isolated point forces a fixed point, irrespective of
which other non-isolated points are marked. -/
theorem fixed_of_open (h : IndiscreteFibres m p) {a : X} (ha : IsOpen ({a} : Set X))
    (ho : ∀ x : X, IsOpen ({x} : Set X) → (m x = 1 ↔ x = a)) :
    HomeomorphismFixedPointProperty Y := by
  rw [h.hfpp_iff]
  intro d hd
  have h₁ := (ho a ha).mpr rfl
  have h₂ : IsOpen ({d a} : Set X) := by simpa using d.isOpenMap _ ha
  exact ⟨a, (ho _ h₂).mp ((hd a).symm.trans h₁), h₁⟩

omit [Finite X] in
/-- One marked closed point forces a fixed point, irrespective of
which other non-closed points are marked. -/
theorem fixed_of_closed (h : IndiscreteFibres m p) {b : X} (hb : IsClosed ({b} : Set X))
    (hc : ∀ x : X, IsClosed ({x} : Set X) → (m x = 1 ↔ x = b)) :
    HomeomorphismFixedPointProperty Y := by
  rw [h.hfpp_iff]
  intro d hd
  have h₁ := (hc b hb).mpr rfl
  have h₂ : IsClosed ({d b} : Set X) := by simpa using d.isClosedMap _ hb
  exact ⟨b, (hc _ h₂).mp ((hd b).symm.trans h₁), h₁⟩

omit [T0Space X] in
/-- Failing to mark a single closed point prevents the D-space condition. -/
theorem not_dSpace (h : IndiscreteFibres m p) {c : X}
    (hc : IsClosed ({c} : Set X)) (hm : m c ≠ 1) : ¬VanDouwenDSpace Y := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  intro hd
  obtain ⟨x, hcx, -, hx⟩ := h.dSpace_iff.mp hd c
  have he : x = c := hcx.mem_closed hc (mem_singleton c)
  exact hm (he ▸ hx)

omit [T0Space X] in
/-- Two closed points sharing a generisation obstruct pseudonormality
as soon as one of the two corresponding fibres is countable. -/
theorem not_pseudo (h : IndiscreteFibres m p) {a b c : X} (hab : a ⤳ b) (hac : a ⤳ c)
    (hb : IsClosed ({b} : Set X)) (hc : IsClosed ({c} : Set X)) (hne : c ≠ b)
    (hm : m b ≤ ℵ₀) : ¬PseudonormalSpace Y := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  intro hp
  have hs (x) (hx : b ⤳ x) : m x ≤ ℵ₀ := by
    obtain rfl : x = b := hx.mem_closed hb (mem_singleton b)
    exact hm
  obtain ⟨x, hbx, hcx⟩ := h.pseudonormal_iff.mp hp _ _ _ hab hac (toFinite _).countable hs
  have hxb : x = b := hbx.mem_closed hb (mem_singleton b)
  have hxc : x = c := hcx.mem_closed hc (mem_singleton c)
  exact hne (hxc.symm.trans hxb)

/-- Uncountable fibres above all closed points ensure pseudonormality. -/
theorem pseudo (h : IndiscreteFibres m p) (hm : ∀ x : X, IsClosed ({x} : Set X) → ℵ₀ < m x) :
    PseudonormalSpace Y := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  apply h.pseudonormal_iff.mpr
  intro x y z _ _ _ hsmall
  obtain ⟨w, hyw, hw⟩ := closed_above y
  exact False.elim ((hm w hw).not_ge (hsmall w hyw))

omit [T0Space X] [Finite X] in
/-- With no cut point in the base the total space has none either. -/
theorem no_cut (h : IndiscreteFibres m p) (hn : ¬HasCutPoint X) : ¬HasCutPoint Y := by
  rw [h.cut_iff]
  rintro ⟨_, x, hx, -⟩
  exact hn ⟨x, hx⟩

/-- One non-closed isolated point detects failure of local injective path
connectedness if it is marked or the fibres are small. -/
theorem paths (h : IndiscreteFibres m p) {a : X} (ha : IsOpen ({a} : Set X))
    (hn : ¬IsClosed ({a} : Set X)) {A : Prop} (hs : A → m a = 1)
    (hA : ∀ x : X, IsOpen ({x} : Set X) → m x = 1 → A)
    {κ : Cardinal.{u}} (hb : m a ≤ κ) (hr : ∀ x, m x ≠ 1 → m x = κ) :
    LocallyInjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ κ ∧ ¬A := by
  have : ArtinianSpace X := FiniteOpens.artinian FiniteOpens.of_finite
  rw [h.local_paths_iff]
  constructor
  · intro hl
    have hge : 𝔠 ≤ m a := le_of_not_gt fun hsmall ↦ hn (hl _ ha hsmall).1
    exact ⟨hge.trans hb, fun h' ↦ (one_le_aleph0.trans_lt aleph0_lt_continuum).not_ge
      (hge.trans_eq (hs h'))⟩
  rintro ⟨hl, hm⟩ x hx hsmall
  exact False.elim (hl.not_gt ((hr x fun he ↦ hm (hA _ hx he)) ▸ hsmall))

end TopologyByExample.MarkedFibres
