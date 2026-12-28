/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.CompleteProperties
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Spaces.OmegaOne
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Clopen separation in small zero-set F-spaces

Starting with two disjoint cozero sets, enlarge them in two ways at each
stage below the first uncountable ordinal. The unions at countable limits
are still cozero sets. Each point can be missed by at most one branch, so
on a space smaller than the power set of aleph one, some branch yields
complementary open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.ZeroSetFSpace

open ZeroSets

universe u

variable {X : Type u} [TopologicalSpace X] {A B : Set X}

/-- Disjoint cozero neighbourhoods of two fixed sets, ordered by inclusion
in both coordinates. -/
private abbrev Pair (A B : Set X) :=
  {p : Set X × Set X // IsCozero p.1 ∧ IsCozero p.2 ∧ Disjoint p.1 p.2 ∧
    A ⊆ p.1 ∧ B ⊆ p.2}

private theorem disjoint_unions {ι : Type*} [LinearOrder ι] {p : ι → Pair A B}
    (hp : Monotone p) : Disjoint (⋃ i, (p i).val.1) (⋃ i, (p i).val.2) := by
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy
  rcases le_total i j with h | h
  · exact disjoint_left.mp (p j).property.2.2.1 ((hp h).1 hi) hj
  exact disjoint_left.mp (p i).property.2.2.1 hi ((hp h).2 hj)

private theorem upper_bound {ι : Type*} [LinearOrder ι] [Countable ι] (start : Pair A B)
    {p : ι → Pair A B} (hp : Monotone p) : ∃ z : Pair A B, ∀ i, p i ≤ z := by
  cases isEmpty_or_nonempty ι with
  | inl he => exact ⟨start, isEmptyElim⟩
  | inr hn =>
    have hcoz (f : ι → Set X) (h : ∀ i, IsCozero (f i)) : IsCozero (⋃ i, f i) := by
      rw [← sUnion_range]
      exact isCozero_sUnion (countable_range f) (forall_mem_range.mpr h)
    let i := Classical.arbitrary ι
    refine ⟨⟨(⋃ i, (p i).val.1, ⋃ i, (p i).val.2), hcoz _ (fun j ↦ (p j).property.1),
      hcoz _ (fun j ↦ (p j).property.2.1), disjoint_unions hp,
      (p i).property.2.2.2.1.trans (subset_iUnion (fun j ↦ (p j).val.1) i),
      (p i).property.2.2.2.2.trans (subset_iUnion (fun j ↦ (p j).val.2) i)⟩, ?_⟩
    exact fun j ↦ ⟨subset_iUnion (fun k ↦ (p k).val.1) j, subset_iUnion (fun k ↦ (p k).val.2) j⟩

variable [ZeroSetFSpace X]

private def Split (q : Bool → Pair A B) : Prop :=
  ∀ x i j, x ∉ (q i).val.1 ∪ (q i).val.2 → x ∉ (q j).val.1 ∪ (q j).val.2 → i = j

private theorem split_pair (p : Pair A B) :
    ∃ q : Bool → Pair A B, (∀ i, p ≤ q i) ∧ Split q := by
  obtain ⟨S, T, hs, ht, hu, hv, hd⟩ :=
    ZeroSetFSpace.out _ _ p.property.1 p.property.2.1 p.property.2.2.1
  have hu' : p.val.1 ⊆ Tᶜ := fun _ hx ↦ disjoint_left.mp hd (hu hx)
  have hv' : p.val.2 ⊆ Sᶜ := fun _ hx ↦ disjoint_left.mp hd.symm (hv hx)
  have hs' : IsCozero Sᶜ := by rw [IsCozero, compl_compl]; exact hs
  have ht' : IsCozero Tᶜ := by rw [IsCozero, compl_compl]; exact ht
  let r : Pair A B := ⟨(Tᶜ, p.val.2), ht', p.property.2.1, disjoint_compl_left.mono_right hv,
    p.property.2.2.2.1.trans hu', p.property.2.2.2.2⟩
  let s : Pair A B := ⟨(p.val.1, Sᶜ), p.property.1, hs', disjoint_compl_right.mono_left hu,
    p.property.2.2.2.1, p.property.2.2.2.2.trans hv'⟩
  have h (x : X) (hr : x ∉ r.val.1 ∪ r.val.2) (hs : x ∉ s.val.1 ∪ s.val.2) : False := by
    by_cases hx : x ∈ S
    · exact hr (Or.inl (disjoint_left.mp hd hx))
    exact hs (Or.inr hx)
  refine ⟨(fun b ↦ if b then r else s), ?_, ?_⟩
  · rintro (_ | _)
    · exact ⟨le_rfl, hv'⟩
    exact ⟨hu', le_rfl⟩
  rintro x (_ | _) (_ | _) hi hj
  · rfl
  · exact (h x hj hi).elim
  · exact (h x hi hj).elim
  rfl

private theorem branches (start : Pair A B) :
    ∃ p : (OmegaOne → Bool) → OmegaOne → Pair A B, (∀ w, Monotone (p w)) ∧
      ∀ x w v, (∀ a, x ∉ (p w a).val.1 ∪ (p w a).val.2) →
        (∀ a, x ∉ (p v a).val.1 ∪ (p v a).val.2) → w = v := by
  classical
  have pick (a : OmegaOne) (f : ∀ b, b < a → Pair A B) :
      ∃ q : Bool → Pair A B, Monotone (fun b : Iio a ↦ f b b.property) →
        (∀ b h i, f b h ≤ q i) ∧ Split q := by
    by_cases hm : Monotone (fun b : Iio a ↦ f b b.property)
    · have := (OmegaOne.countable_Iio a).to_subtype
      obtain ⟨z, hz⟩ := upper_bound start hm
      obtain ⟨q, hq, h⟩ := split_pair z
      exact ⟨q, fun _ ↦ ⟨fun b hb i ↦ (hz ⟨b, hb⟩).trans (hq i), h⟩⟩
    exact ⟨fun _ ↦ start, fun h ↦ (hm h).elim⟩
  let step (w : OmegaOne → Bool) (a : OmegaOne) (f : ∀ b, b < a → Pair A B) :=
    (pick a f).choose (w a)
  let p (w : OmegaOne → Bool) : OmegaOne → Pair A B := wellFounded_lt.fix (step w)
  have he (w : OmegaOne → Bool) (a : OmegaOne) :
      p w a = (pick a (fun b _ ↦ p w b)).choose (w a) := wellFounded_lt.fix_eq (step w) a
  have hp (w : OmegaOne → Bool) : Monotone (p w) := by
    have valid (a : OmegaOne) : ∀ b < a, p w b ≤ p w a := by
      refine wellFounded_lt.induction (C := fun a ↦ ∀ b < a, p w b ≤ p w a) a fun a ih ↦ ?_
      have hm : Monotone (fun b : Iio a ↦ p w b) := by
        intro b c hbc
        rcases hbc.eq_or_lt with rfl | h
        · exact le_rfl
        exact ih c (mem_Iio.mp c.property) b h
      intro b hb
      rw [he w a]
      exact ((pick a (fun b _ ↦ p w b)).choose_spec hm).1 b hb (w a)
    intro i j hij
    rcases hij.eq_or_lt with rfl | h
    · exact le_rfl
    exact valid j i h
  refine ⟨p, hp, fun x w v hw hv ↦ ?_⟩
  have same (a : OmegaOne) : w a = v a ∧ p w a = p v a := by
    refine wellFounded_lt.induction (C := fun a ↦ w a = v a ∧ p w a = p v a) a fun a ih ↦ ?_
    have hf : (fun b (_ : b < a) ↦ p w b) = (fun b (_ : b < a) ↦ p v b) :=
      funext fun b ↦ funext fun h ↦ (ih b h).2
    have hq := congrArg (fun f ↦ (pick a f).choose) hf
    have hm : Monotone (fun b : Iio a ↦ p v b) := fun _ _ h ↦ hp v h
    have h := hw a
    have h' := hv a
    rw [he, hq] at h
    rw [he] at h'
    have hbit := ((pick a (fun b _ ↦ p v b)).choose_spec hm).2 x (w a) (v a) h h'
    exact ⟨hbit, by rw [he w, he v, hq, hbit]⟩
  exact funext fun a ↦ (same a).1

/-- Disjoint cozero sets in a zero-set F-space with fewer than
`2 ^ ℵ₁` points admit a clopen separator. -/
theorem clopen_of_lt_power (hc : #X < 2 ^ aleph 1) (ha : IsCozero A) (hb : IsCozero B)
    (hd : Disjoint A B) : ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ B ⊆ Uᶜ := by
  let s : Pair A B := ⟨(A, B), ha, hb, hd, Subset.rfl, Subset.rfl⟩
  obtain ⟨p, hp, hs⟩ := branches s
  have hcov : ∃ w, ∀ x, ∃ a, x ∈ (p w a).val.1 ∪ (p w a).val.2 := by
    by_contra! h
    choose x hx using h
    have hi : Function.Injective x := by
      intro w v hv
      exact hs (x v) w v (hv ▸ hx w) (hx v)
    have hle := (lift_mk_le' (α := OmegaOne → Bool) (β := X)).mpr ⟨⟨x, hi⟩⟩
    have ho : #OmegaOne = aleph 1 := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
      rw [mk_toType, Ordinal.card_omega]
    apply hc.not_ge
    simpa only [mk_arrow, mk_bool, ho, lift_power, lift_ofNat, lift_aleph, Ordinal.lift_one,
      lift_id, lift_id'] using hle
  obtain ⟨w, hw⟩ := hcov
  let U := ⋃ i, (p w i).val.1
  let V := ⋃ i, (p w i).val.2
  have heq : Uᶜ = V := by
    have hd' := disjoint_unions (hp w)
    refine Subset.antisymm (fun x h ↦ ?_) (fun _ h ↦ disjoint_left.mp hd'.symm h)
    obtain ⟨i, hi⟩ := hw x
    exact mem_iUnion.mpr ⟨i, hi.resolve_left (fun h' ↦ h (mem_iUnion.mpr ⟨i, h'⟩))⟩
  refine ⟨U, ⟨isOpen_compl_iff.mp ?_, isOpen_iUnion fun i ↦ (p w i).property.1.isOpen⟩,
    (p w ⊥).property.2.2.2.1.trans (subset_iUnion (fun i ↦ (p w i).val.1) ⊥), ?_⟩
  · rw [heq]
    exact isOpen_iUnion fun i ↦ (p w i).property.2.1.isOpen
  rw [heq]
  exact (p w ⊥).property.2.2.2.2.trans (subset_iUnion (fun i ↦ (p w i).val.2) ⊥)

/-- Small zero-set F-spaces are strongly zero-dimensional. -/
theorem stronglyZeroDimensional_of_lt_power (hc : #X < 2 ^ aleph 1) :
    StronglyZeroDimensionalSpace X := by
  constructor
  rintro _ _ ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩ hd
  let U := {x | |f x| < |g x|}
  let V := {x | |g x| < |f x|}
  have cozero_lt {u v : X → ℝ} (hu : Continuous u) (hv : Continuous v) :
      IsCozero {x | u x < v x} := by
    let k : C(X, ℝ) := ⟨fun x ↦ max (v x - u x) 0, (hv.sub hu).max continuous_const⟩
    have he : {x | k x ≠ 0} = {x | u x < v x} := by
      ext x
      change max (v x - u x) 0 ≠ 0 ↔ u x < v x
      rw [Ne, max_eq_right_iff, sub_nonpos, not_le]
    exact he ▸ cozero_ne k
  have hdis : Disjoint U V := by
    apply disjoint_left.mpr
    intro x h h'
    exact lt_asymm (show |f x| < |g x| from h) h'
  obtain ⟨S, hs, hu, hv⟩ := clopen_of_lt_power hc (cozero_lt hf.abs hg.abs)
    (cozero_lt hg.abs hf.abs) hdis
  refine ⟨S, hs, fun x hx ↦ hu ?_, fun x hx ↦ hv ?_⟩
  · have hg' : g x ≠ 0 := disjoint_left.mp hd hx
    change |f x| < |g x|
    rw [show f x = 0 from hx, abs_zero]
    exact abs_pos.mpr hg'
  have hf' : f x ≠ 0 := disjoint_left.mp hd.symm hx
  change |g x| < |f x|
  rw [show g x = 0 from hx, abs_zero]
  exact abs_pos.mpr hf'

/-- The special case of cardinality at most aleph one. -/
theorem stronglyZeroDimensional_of_alephOne (hc : #X ≤ aleph 1) :
    StronglyZeroDimensionalSpace X :=
  stronglyZeroDimensional_of_lt_power (hc.trans_lt (Cardinal.cantor _))

/-- The special case of cardinality exactly aleph one. -/
theorem stronglyZeroDimensional_of_eq_alephOne (hc : #X = aleph 1) :
    StronglyZeroDimensionalSpace X :=
  stronglyZeroDimensional_of_alephOne hc.le

/-- Under the continuum hypothesis the bound includes all spaces of
cardinality at most the continuum. -/
theorem stronglyZeroDimensional_of_ch (hch : continuum.{0} = aleph 1) (hc : #X ≤ 𝔠) :
    StronglyZeroDimensionalSpace X := by
  apply stronglyZeroDimensional_of_alephOne
  apply hc.trans_eq
  simpa only [lift_continuum, lift_aleph, Ordinal.lift_one] using congrArg lift.{u} hch

/-- If the power of aleph one exceeds the continuum, every zero-set F-space
of cardinality at most the continuum is strongly zero-dimensional. -/
theorem stronglyZeroDimensional_of_power_ne (h : (2 : Cardinal.{0}) ^ aleph 1 ≠ continuum)
    (hc : #X ≤ 𝔠) : StronglyZeroDimensionalSpace X := by
  have hlt : continuum.{0} < 2 ^ aleph 1 := by
    refine lt_of_le_of_ne ?_ h.symm
    rw [← two_power_aleph0]
    exact power_le_power_left two_ne_zero aleph0_lt_aleph_one.le
  have hlt' := lift_lt.mpr hlt
  rw [lift_continuum, lift_power, lift_aleph, lift_ofNat, Ordinal.lift_one] at hlt'
  exact stronglyZeroDimensional_of_lt_power (hc.trans_lt hlt')

end TopologyByExample.ZeroSetFSpace
