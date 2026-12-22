/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianIntervals
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.ArtinianActions
import Mathlib.Tactic.TypeStar

/-!
# The only symmetry of the two sheets

The two minimal points recover their spines, each of which is a well-order.
The two traces of the principal lower set of an interval on these spines
determine its sheet and its endpoints. Thus the action on the minimal
points is faithful, and simultaneous exchange gives a free involution.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.PairedInterval

variable {A : Type*} [LinearOrder A]

/-- Interchange the two sheets of intervals. -/
@[expose] def flip (x : PairedInterval A) : PairedInterval A := ⟨!x.sheet, x.lo, x.hi, x.valid⟩

/-- The sheet exchange is continuous. -/
theorem continuous_flip : Continuous (flip : PairedInterval A → PairedInterval A) :=
  Topology.IsLowerSet.monotone_iff_continuous.mp fun _ _ h ↦
    let h := le_iff.mp h
    le_iff.mpr ⟨h.1, h.2.1, h.2.2.imp (congrArg Bool.not) id⟩

/-- The sheet exchange as a homeomorphism. -/
@[expose] def swap : PairedInterval A ≃ₜ PairedInterval A where
  toFun := flip
  invFun := flip
  left_inv := fun _ ↦ ext (Bool.not_not _) rfl rfl
  right_inv := fun _ ↦ ext (Bool.not_not _) rfl rfl
  continuous_toFun := continuous_flip
  continuous_invFun := continuous_flip

/-- The exchange has order dividing two. -/
@[simp] theorem swap_swap (x : PairedInterval A) : swap (swap x) = x := swap.symm_apply_apply x

/-- The exchange has no fixed point. -/
theorem swap_ne (x : PairedInterval A) : swap x ≠ x := by
  intro h
  have he : (!x.sheet) = x.sheet := congrArg sheet h
  cases h' : x.sheet <;> simp [h'] at he

private theorem map_le (e : PairedInterval A ≃ₜ PairedInterval A)
    {x y : PairedInterval A} : e x ≤ e y ↔ x ≤ y := by
  rw [← spec, ← spec, e.isInducing.specializes_iff]

variable [OrderBot A]

/-- The minimal point on one sheet. -/
@[expose] def origin (b : Bool) : PairedInterval A := spine b ⊥

/-- Every interval lies above the origin of its own sheet. -/
theorem origin_le (x : PairedInterval A) : origin x.sheet ≤ x :=
  ⟨bot_le, bot_le, Or.inl rfl⟩

/-- Each origin is minimal. -/
theorem origin_min {b : Bool} {x : PairedInterval A} (h : x ≤ origin b) :
    x = origin b :=
  ext (h.2.2.resolve_right (not_lt.mpr bot_le))
    (h.1.antisymm bot_le) (h.2.1.antisymm bot_le)

/-- Every homeomorphism maps each origin to an origin. -/
theorem maps_origin (e : PairedInterval A ≃ₜ PairedInterval A) (b : Bool) :
    ∃ c, e (origin b) = origin c := by
  let x := e (origin b)
  have h : e.symm (origin x.sheet) ≤ origin b := by
    rw [← map_le e, e.apply_symm_apply]
    exact origin_le x
  exact ⟨x.sheet, (e.symm_apply_eq.mp (origin_min h)).symm⟩

private theorem spine_char (x : PairedInterval A) (b : Bool) :
    ¬origin (!b) ≤ x ↔ x = spine b x.hi := by
  constructor
  · intro h
    have hs : x.sheet = b := by
      by_contra hn
      apply h
      have he : (!b) = x.sheet := by
        cases b <;> cases h' : x.sheet <;> simp_all
      rw [he]
      exact origin_le _
    have hl : x.lo = ⊥ := by
      by_contra hn
      exact h (le_of_gap (bot_lt_iff_ne_bot.mpr hn))
    exact ext hs hl rfl
  intro he h
  rw [he] at h
  have hh : (!b) = b := h.2.2.resolve_right (not_lt.mpr bot_le)
  cases b <;> contradiction

/-- The traces of principal lower sets on the two spines detect order. -/
theorem le_of_spines {x y : PairedInterval A}
    (h : ∀ b t, spine b t ≤ x → spine b t ≤ y) : x ≤ y := by
  have hu := h x.sheet x.hi ⟨bot_le, le_rfl, Or.inl rfl⟩
  rcases hu.2.2 with he | hh
  · refine ⟨?_, hu.2.1, Or.inl he⟩
    by_contra! hn
    have hv := h (!y.sheet) y.lo (le_of_gap hn)
    have he' : (!y.sheet) = y.sheet := hv.2.2.resolve_right (lt_irrefl _)
    cases hv' : y.sheet <;> simp_all
  exact le_of_gap hh

variable [WellFoundedLT A]

omit [OrderBot A] in
private theorem fixed_of_le (e : PairedInterval A ≃ₜ PairedInterval A)
    (x : PairedInterval A) (h : e x ≤ x) : e x = x :=
  le_antisymm h (spec.mp (ArtinianSpace.reverse_specializes e x (spec.mpr h)))

private theorem fixed_spine (e : PairedInterval A ≃ₜ PairedInterval A)
    (he : ∀ b, e (origin b) = origin b) (b : Bool) (t : A) :
    e (spine b t) = spine b t := by
  have h : ¬origin (!b) ≤ e (spine b t) := by
    rw [← he, map_le]
    exact (spine_char _ b).mpr rfl
  have ht := (spine_char _ b).mp h
  rcases le_total (e (spine b t)).hi t with hl | hl
  · apply fixed_of_le
    rw [ht]
    exact ⟨le_rfl, hl, Or.inl rfl⟩
  have hs : spine b t ≤ e (spine b t) := by
    rw [ht]
    exact ⟨le_rfl, hl, Or.inl rfl⟩
  have hm := fixed_of_le e.symm (e (spine b t)) (by rw [e.symm_apply_apply]; exact hs)
  rw [e.symm_apply_apply] at hm
  exact hm.symm

private theorem fixed_origin (e : PairedInterval A ≃ₜ PairedInterval A)
    (he : e (origin false) = origin false) : e = Homeomorph.refl _ := by
  have h (b : Bool) : e (origin b) = origin b := by
    cases b with
    | false => exact he
    | true =>
      obtain ⟨c, hc⟩ := maps_origin e true
      cases c with
      | false => cases congrArg sheet (e.injective (hc.trans he.symm))
      | true => exact hc
  apply Homeomorph.ext
  intro x
  change e x = x
  have hs (b t) : spine b t ≤ e x ↔ spine b t ≤ x := by
    rw [← fixed_spine e h b t, map_le, fixed_spine e h b t]
  exact le_antisymm (le_of_spines fun b t ↦ (hs b t).mp)
    (le_of_spines fun b t ↦ (hs b t).mpr)

/-- The only homeomorphisms are the identity and the free involution
interchanging the sheets. -/
theorem dichotomy (e : PairedInterval A ≃ₜ PairedInterval A) :
    e = Homeomorph.refl _ ∨ e = swap := by
  obtain ⟨b, hb⟩ := maps_origin e false
  cases b with
  | false => exact Or.inl (fixed_origin e hb)
  | true =>
    have hs : (e.trans swap) (origin false) = origin false := by
      rw [Homeomorph.trans_apply, hb]
      rfl
    have hh := fixed_origin _ hs
    right
    apply Homeomorph.ext
    intro x
    have hx : swap (e x) = x := DFunLike.congr_fun hh x
    exact (swap_swap (e x)).symm.trans (congrArg swap hx)

/-- An automorphism fixing any one point is the identity. -/
theorem free (e : PairedInterval A ≃ₜ PairedInterval A)
    (x : PairedInterval A) (h : e x = x) : e = Homeomorph.refl _ := by
  rcases dichotomy e with he | rfl
  · exact he
  exact (swap_ne _ h).elim

/-- The homeomorphisms are indexed bijectively by the two possible images
of a minimal point. -/
theorem two : Nonempty (Bool ≃ (PairedInterval A ≃ₜ PairedInterval A)) := by
  let f : Bool → (PairedInterval A ≃ₜ PairedInterval A)
    | false => Homeomorph.refl _
    | true => swap
  have hn : f true ≠ f false :=
    fun h ↦ swap_ne (origin false) (DFunLike.congr_fun h _)
  refine ⟨Equiv.ofBijective f ⟨?_, ?_⟩⟩
  · rintro (_ | _) (_ | _) h
    · rfl
    · exact (hn h.symm).elim
    · exact (hn h).elim
    rfl
  intro e
  rcases dichotomy e with he | he
  · exact ⟨false, he.symm⟩
  exact ⟨true, he.symm⟩

/-- The homeomorphism group is finite and abelian, with a fixed-point-free action. -/
theorem actions :
    FiniteHomeomorphismGroup (PairedInterval A) ∧
      AbelianHomeomorphismGroup (PairedInterval A) ∧
      ¬HomeomorphismFixedPointProperty (PairedInterval A) := by
  obtain ⟨e⟩ := two (A := A)
  refine ⟨⟨Finite.of_equiv _ e⟩, ⟨fun f g ↦ ?_⟩, fun h ↦ ?_⟩
  · rcases dichotomy f with rfl | rfl <;> rcases dichotomy g with rfl | rfl <;> rfl
  obtain ⟨x, hx⟩ := h.out swap
  exact swap_ne _ hx

end TopologyByExample.PairedInterval
