/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMotionBase
public import TopologyByExample.Spaces.SingleBeat
public import TopologyByExample.Operators.TwoPoleTransfers
import Mathlib.Tactic.TypeStar

/-!
# Contractibility and beat points in finite suspensions

Dismantling the equator gives a homotopy equivalence of suspensions.
The suspension of a noncontractible core has no beat point, since
neither pole has a least strict successor. The same observation
transfers a single exceptional beat point to a suspension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace ContinuousMap

namespace TopologyByExample.FinitePoset.Suspension

open FastCap Extended

variable {V W : Type*} [PartialOrder V] [PartialOrder W]

/-- Apply an equatorial map and fix both poles. -/
def along (f : V → W) : Suspension V → Suspension W
  | bot b => bot b
  | of x => of (f x)

theorem monotone_along {f : V → W} (h : Monotone f) : Monotone (along f) := by
  rintro (b | x) (d | y) hxy
  · exact hxy
  · exact bot_le_of _ _
  · exact (not_of_le_bot _ _ hxy).elim
  exact h (show x ≤ y from hxy)

/-- Comparable retractions lift across suspension. -/
def retract (d : ComparableRetraction V W) :
    ComparableRetraction (Suspension V) (Suspension W) where
  r := along d.r
  i := along d.i
  mr := monotone_along d.mr
  mi := monotone_along d.mi
  fix := by
    rintro (b | x)
    · rfl
    exact congrArg of (d.fix x)
  comparable := by
    rcases d.comparable with h | h
    · left
      rintro (b | x)
      · exact le_rfl
      exact of_le_of.mpr (h _)
    right
    rintro (b | x)
    · exact le_rfl
    exact of_le_of.mpr (h _)

private theorem dismantles [DecidableEq V] {s t : Finset V} (hs : Dismantles s t) :
    Nonempty (Suspension s ≃ₕ Suspension t) := by
  induction hs with
  | refl => exact ⟨ContinuousMap.HomotopyEquiv.refl _⟩
  | @erase s t x hx _ ih =>
    obtain ⟨r, hm, hf, hmono, he⟩ := exists_retract_of_isBeatPointIn hx
    let d : ComparableRetraction s (s.erase x) :=
      { r := fun a ↦ ⟨r a.val, hm a.val a.property⟩
        i := fun a ↦ ⟨a.val, Finset.erase_subset _ _ a.property⟩
        mr := fun a b h ↦ hmono _ a.property _ b.property h
        mi := fun _ _ h ↦ h
        fix := fun a ↦ Subtype.ext (hf _ a.property)
        comparable := he.imp (fun h a ↦ h _ a.property) (fun h a ↦ h _ a.property) }
    exact ⟨(retract d).equiv.trans ih.some⟩

/-- The order model of the suspension is the usual two-pole extension. -/
def homeomorph (V : Type*) [PartialOrder V] [TopologicalSpace V] [Topology.IsUpperSet V] :
    Suspension V ≃ₜ TwoPoleExtension V where
  toFun
    | bot b => .pole b
    | of x => .base x
  invFun
    | .pole b => bot b
    | .base x => of x
  left_inv := by rintro (_ | _) <;> rfl
  right_inv := by rintro (_ | _) <;> rfl
  continuous_toFun := by
    refine continuous_def.mpr fun U hU ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_
    rintro (b | x) (d | y) h k
    · obtain rfl := bot_le_bot.mp h
      exact k
    · exact hU.2 _ k _
    · exact (not_of_le_bot _ _ h).elim
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU.1 (of_le_of.mp h) k
  continuous_invFun := by
    refine continuous_def.mpr fun U hU ↦ ?_
    have hu := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU
    exact ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun _ _ h k ↦ hu (of_le_of.mpr h) k,
      fun b hb x ↦ hu (bot_le_of b x) hb⟩

private theorem reduction [Fintype V] [DecidableEq V] {c : Finset V}
    (h : Dismantles Finset.univ c) : Nonempty (Suspension V ≃ₕ Suspension c) := by
  let d : ComparableRetraction V (Finset.univ : Finset V) :=
    ⟨fun x ↦ ⟨x, Finset.mem_univ _⟩, Subtype.val, fun _ _ k ↦ k, fun _ _ k ↦ k,
      fun _ ↦ rfl, Or.inl fun _ ↦ le_rfl⟩
  exact ⟨(retract d).equiv.trans (dismantles h).some⟩


theorem strict (b : Bool) (x : V) : bot b < of x :=
  lt_of_le_not_ge (bot_le_of _ _) (not_of_le_bot _ _)

theorem down {x : V} (h : IsDownBeatPoint (of x : Suspension V)) : IsDownBeatPoint x := by
  obtain ⟨b | y, hy, hm⟩ := h
  · have eq := bot_le_bot.mp (hm _ (strict (!b) x))
    cases b <;> contradiction
  exact ⟨y, lt_of_le_not_ge hy.le hy.not_ge, fun z hz ↦ of_le_of.mp (hm (of z)
    (lt_of_le_not_ge (of_le_of.mpr hz.le) (fun h ↦ hz.not_ge (of_le_of.mp h))))⟩

theorem beat (hn : ¬ ∃ p : V, ∀ x, p ≤ x) (x : Suspension V) (hx : IsBeatPoint x) :
    ∃ y, x = of y ∧ IsBeatPoint y := by
  cases x with
  | bot b =>
    have hb : IsMin (bot b : Suspension V) := isMin_iff.mpr ⟨_, rfl⟩
    rcases hx with ⟨y, hy, _⟩ | ⟨y, hy, hm⟩
    · exact (hy.not_ge (hb hy.le)).elim
    cases y with
    | bot d => exact (hy.ne (congrArg bot (bot_le_bot.mp hy.le))).elim
    | of p => exact (hn ⟨p, fun z ↦ of_le_of.mp (hm _ (strict b z))⟩).elim
  | of v =>
    refine ⟨v, rfl, hx.imp down ?_⟩
    rintro ⟨y, hy, hm⟩
    obtain ⟨p, rfl⟩ := exists_eq_of_of_le hy.le
    exact ⟨p, lt_of_le_not_ge hy.le hy.not_ge, fun z hz ↦ of_le_of.mp (hm (of z)
      (lt_of_le_not_ge (of_le_of.mpr hz.le) (fun h ↦ hz.not_ge (of_le_of.mp h))))⟩

/-- Every suspension of a rooted equator contracts at each point. -/
theorem pointed [OrderBot V] : Contracts (Suspension V) := by
  classical
  rintro (b | x)
  · let f : C(Suspension V, Suspension V) :=
      ⟨along (fun _ ↦ (⊥ : V)), Topology.IsUpperSet.monotone_iff_continuous.mp
        (monotone_along monotone_const)⟩
    let g : C(Suspension V, Suspension V) := ⟨fun z ↦ if z = bot b then bot b else of ⊥,
      Topology.IsUpperSet.monotone_iff_continuous.mp (by
        intro y z hy
        by_cases hz : z = bot b
        · subst z
          have hb : IsMin (bot b : Suspension V) := isMin_iff.mpr ⟨_, rfl⟩
          rw [hb.eq_of_ge hy]
        simp only [ite_eq_right hz]
        split
        · exact bot_le_of _ _
        exact le_rfl)⟩
    have h₁ (z : Suspension V) : f z ≤ z := by
      cases z with
      | bot => exact le_rfl
      | of => exact of_le_of.mpr bot_le
    have h₂ (z : Suspension V) : f z ≤ g z := by
      change f z ≤ if z = bot b then bot b else of ⊥
      split
      · subst z
        exact le_rfl
      cases z with
      | bot => exact bot_le_of _ _
      | of => exact le_rfl
    have h₃ (z : Suspension V) : bot b ≤ g z := by
      change bot b ≤ if z = bot b then bot b else of (⊥ : V)
      split
      · exact le_rfl
      exact bot_le_of _ _
    have hg : g (bot b) = bot b := ite_eq_left rfl
    exact ((homotopicRel_of_le (g := ContinuousMap.id _) h₁).mono'
      (singleton_subset_iff.mpr rfl)).trans
      (((homotopicRel_of_le h₂).mono' (singleton_subset_iff.mpr hg.symm)).symm.trans
        ((homotopicRel_of_le (f := ContinuousMap.const _ _) h₃).mono'
          (singleton_subset_iff.mpr hg.symm)))
  let f : V → V := fun y ↦ if x ≤ y then x else ⊥
  have hf : Monotone f := by
    intro y z h
    by_cases k : x ≤ y
    · simp [f, k, k.trans h]
    simp [f, k]
  let h : C(Suspension V, Suspension V) :=
    ⟨along f, Topology.IsUpperSet.monotone_iff_continuous.mp (monotone_along hf)⟩
  have hx : h (of x) = of x := congrArg of (show f x = x from ite_eq_left le_rfl)
  have h₁ (z : Suspension V) : h z ≤ z := by
    cases z with
    | bot => exact le_rfl
    | of y =>
      change of (f y) ≤ of y
      simp only [of_le_of, f]
      split
      · assumption
      exact bot_le
  have h₂ (z : Suspension V) : h z ≤ of x := by
    cases z with
    | bot => exact bot_le_of _ _
    | of y =>
      change of (f y) ≤ of x
      simp only [of_le_of, f]
      split
      · exact le_rfl
      exact bot_le
  exact ((homotopicRel_of_le (g := ContinuousMap.id _) h₁).mono'
    (singleton_subset_iff.mpr hx)).trans
    ((homotopicRel_of_le (g := ContinuousMap.const _ _) h₂).mono'
      (singleton_subset_iff.mpr hx)).symm

variable [TopologicalSpace V] [Topology.IsUpperSet V] [Finite V]

/-- A finite suspension is contractible precisely when the original order is. -/
theorem contractible_iff : ContractibleSpace (Suspension V) ↔ ContractibleSpace V := by
  classical
  let := Fintype.ofFinite V
  rw [contractibleSpace_iff_exists_dismantles (α := V)]
  constructor
  · intro h
    obtain ⟨c, hc, hb⟩ := exists_dismantles_core (Finset.univ : Finset V)
    have hs : ContractibleSpace (Suspension c) := (reduction hc).some.symm.contractibleSpace
    by_cases he : ∃ x : c, ∀ y, x ≤ y
    · obtain ⟨x, hx⟩ := he
      have : ContractibleSpace c := (contractible_iff_id_nullhomotopic _).mpr
        ⟨x, (homotopicRel_of_le (f := ContinuousMap.const _ x) (g := ContinuousMap.id _)
          hx).homotopic⟩
      obtain ⟨e, rfl⟩ := hb.eq_singleton_of_contractibleSpace
      exact ⟨e, hc⟩
    have no (x : Suspension c) : ¬ IsBeatPoint x := by
      intro h
      obtain ⟨y, _, hy⟩ := beat he x h
      exact hasNoBeatPointIn_iff.mp hb y hy
    have hsub := subsingleton_of_contractibleSpace no
    exact (Bool.false_ne_true (bot.inj
      (hsub.elim (bot false : Suspension c) (bot true)))).elim
  rintro ⟨e, he⟩
  let : OrderBot (↥({e} : Finset V)) :=
    { bot := ⟨e, Finset.mem_singleton_self _⟩
      bot_le := fun y ↦
        (show (⟨e, Finset.mem_singleton_self _⟩ : ↥({e} : Finset V)) = y from
          Subtype.ext (Finset.mem_singleton.mp y.property).symm).le }
  have : ContractibleSpace (Suspension (↥({e} : Finset V))) :=
    (contractible_iff_id_nullhomotopic _).mpr ⟨bot false, (pointed _).homotopic⟩
  exact (reduction he).some.contractibleSpace

/-- The single beat point of the eight-point example is still the only
possible first move of a dismantling after suspension. -/
theorem exception : ¬ Contracts (Suspension SingleBeat.Space) := by
  intro h
  have hn : ¬ ∃ p : SingleBeat.Space, ∀ x, p ≤ x := by decide +kernel
  have hs := subsingleton_of_pointed_contraction (of SingleBeat.e)
    (fun x hx ↦ by
      obtain ⟨y, rfl, hy⟩ := beat hn x hx
      exact congrArg of ((SingleBeat.unique_beat y).mp hy)) (h _)
  exact Bool.false_ne_true (bot.inj (hs.elim (bot false) (bot true)))

end TopologyByExample.FinitePoset.Suspension

namespace TopologyByExample.TwoPoleExtension

/-- For finite T₀ spaces even the converse implication for contractibility holds. -/
theorem contractible_finite_iff {X : Type*} [TopologicalSpace X] [Finite X] [T0Space X] :
    ContractibleSpace (TwoPoleExtension X) ↔ ContractibleSpace X := by
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  exact (FinitePoset.Suspension.homeomorph X).contractibleSpace_iff.symm.trans
    FinitePoset.Suspension.contractible_iff

end TopologyByExample.TwoPoleExtension
