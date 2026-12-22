/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMasks
public import TopologyByExample.Theorems.ArtinianMarked
import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitFrameSites
import TopologyByExample.Theorems.ArtinianInflationSeparation

/-!
# Infinite spaces over finite orders with two marked subsets

Use two disjoint subsets of the order to specify the singleton fibres
and those of a prescribed infinite cardinality. All other fibres have
two points. This keeps the original cut and endpoint tests. To exhibit
a fixed-point-free motion, the permutation must preserve both subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Masks.Large

open Set SmallModels FrameOrder FiniteT0
open Cardinal hiding univ

variable {c : Code} {p q s : ℕ} {κ : Cardinal.{0}}

/-- The two subsets are disjoint and there is a large fibre. -/
def valid (c : Code) (p q : ℕ) : Bool :=
  decide ((∀ x : c.Space, marked q x → ¬marked p x) ∧ ∃ x : c.Space, marked q x)

/-- Fibre cardinalities. -/
def weight (p q : ℕ) (κ : Cardinal.{0}) (x : c.Space) : Cardinal.{0} :=
  if marked p x then 1 else if marked q x then κ else 2

theorem singleton_iff (hk : ℵ₀ ≤ κ) (x : c.Space) :
    weight p q κ x = 1 ↔ marked p x = true := by
  have h₁ := (show (1 : Cardinal.{0}) < ℵ₀ by simp).trans_le hk
  have h₂ : (1 : Cardinal.{0}) < 2 := one_lt_two
  simp only [weight]
  split_ifs <;> simp_all only [h₁.ne', h₂.ne', Bool.false_eq_true]

theorem inflate (hk : ℵ₀ ≤ κ) (hv : valid c p q = true) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (π : Y → c.Space),
      IndiscreteFibres (weight p q κ) π ∧ #Y = κ ∧ ¬T0Space Y := by
  obtain ⟨hd, w, hw⟩ := of_decide_eq_true hv
  have h₁ := (show (1 : Cardinal.{0}) < ℵ₀ by simp).trans_le hk
  have h₂ := (show (2 : Cardinal.{0}) < ℵ₀ by simp).trans_le hk
  have h₀ : (0 : Cardinal.{0}) < κ := zero_lt_one.trans h₁
  have hp (x : c.Space) : 0 < weight p q κ x := by
    unfold weight
    split_ifs
    · exact zero_lt_one
    · exact h₀
    exact zero_lt_one.trans one_lt_two
  have hm (x : c.Space) : weight p q κ x ≤ κ := by
    unfold weight
    split_ifs
    · exact h₁.le
    · exact le_rfl
    exact h₂.le
  have hw' : weight p q κ w = κ := by simp only [weight, ite_eq_right (hd _ hw), ite_eq_left hw]
  obtain ⟨Y, t, π, h⟩ := IndiscreteFibres.exists_with_sizes _ hp
  exact ⟨Y, t, π, h, (MarkedFibres.size h hm ⟨w, hw'⟩).2.2 hk,
    fun ht ↦ h₁.ne ((h.t0_iff.mp ht w).symm.trans hw')⟩

/-- The negative case requires that the permutation preserve large fibres. -/
def action (c : Code) (p q : ℕ) (g : List ℕ) (f : Bool) : Bool :=
  motion c p g f && (f || decide (∀ x : c.Space, q.testBit (g.getD x.val 0) = marked q x))

variable {Y : Type} [TopologicalSpace Y] {π : Y → c.Space} {g : List ℕ}
  {a b f : Bool} (h : IndiscreteFibres (weight p q κ) π) (hk : ℵ₀ ≤ κ)

include h hk

theorem fixed_iff (ht : action c p q g f = true) :
    HomeomorphismFixedPointProperty Y ↔ f = true := by
  rw [h.hfpp_iff]
  cases f with
  | true =>
    simp only [action, motion, ↓reduceIte, Bool.and_eq_true, decide_eq_true_eq] at ht
    obtain ⟨x, hx, hu⟩ := ht.1
    refine iff_of_true ?_ rfl
    intro e he
    have hs (z : c.Space) : size p true z = size p true (e z) := by
      have h' : marked p z = marked p (e z) := by
        apply Bool.eq_iff_iff.mpr
        rw [← singleton_iff (q := q) hk, ← singleton_iff (q := q) hk, he]
      simp only [size, multiplicity, h']
    exact ⟨x, (of_decide_eq_true hu) _ (preserve hs x), (singleton_iff hk x).mpr hx⟩
  | false =>
    simp only [action, motion, Bool.false_eq_true, ↓reduceIte, moves, Bool.and_eq_true,
      Bool.false_or, decide_eq_true_eq] at ht
    obtain ⟨⟨⟨⟨hm, hn⟩, hr⟩, hp⟩, hq⟩ := ht
    obtain ⟨e, he, hv⟩ := Code.exists_perm_of_lists hm hn hr
    have hs (x : c.Space) : weight p q κ x = weight p q κ (e x) := by
      unfold weight marked
      rw [hv, (hp x).1, hq x]
      rfl
    refine iff_of_false ?_ Bool.false_ne_true
    intro k
    obtain ⟨x, hx, hd⟩ := k (toHomeomorph e he) hs
    exact (hp x).2 ((singleton_iff hk x).mp hd) ((hv x).symm.trans (congrArg Code.Space.val hx))

theorem cut_iff (hc : cut c p s b = true) : HasCutPoint Y ↔ b = true := by
  rw [h.cut_iff]
  cases b with
  | true =>
    simp only [cut, ↓reduceIte, Bool.and_eq_true, Code.checkConnected_eq_true_iff] at hc
    obtain ⟨z, hz, lo, hi, hp⟩ := of_decide_eq_true hc.2
    have ht : Separates z := ⟨fun x ↦ marked s x, lo, hi, hp⟩
    exact iff_of_true ⟨hc.1, z, ht.disconnected, (singleton_iff hk z).mpr hz⟩ rfl
  | false =>
    simp only [cut, Bool.false_eq_true, ↓reduceIte, Bool.or_eq_true, Bool.not_eq_true'] at hc
    refine iff_of_false ?_ Bool.false_ne_true
    rintro ⟨hd, z, hz, hm⟩
    exact hz (puncture (hc.resolve_left fun k ↦ Bool.false_ne_true
      (k.symm.trans (c.checkConnected_eq_true_iff.mpr hd))) z ((singleton_iff hk z).mp hm))

theorem endpoints_iff (ht : endpoints c p a b = true) :
    (HasIsolatedPoint Y ↔ a = true) ∧ (HasClosedPoint Y ↔ b = true) := by
  rw [h.endpoints.1, h.endpoints.2]
  simpa only [isOpen_singleton_iff_isMax, isClosed_singleton_iff_isMin, singleton_iff hk,
    IsMax, IsMin] using of_decide_eq_true ht

theorem separation_iff : CollectionwiseHausdorffSpace Y ↔ separation c p = true := by
  have : ArtinianSpace c.Space := FiniteOpens.artinian FiniteOpens.of_finite
  simp only [h.collectionwiseHausdorff_iff, Topology.IsUpperSet.specializes_iff_le,
    isClosed_singleton_iff_isMin, singleton_iff hk, separation, decide_eq_true_eq, IsMin]

theorem kernel_iff : VanDouwenDSpace Y ↔ kernel c p = true := by
  have : ArtinianSpace c.Space := FiniteOpens.artinian FiniteOpens.of_finite
  simp only [h.dSpace_iff, Topology.IsUpperSet.specializes_iff_le, isClosed_singleton_iff_isMin,
    singleton_iff hk, kernel, decide_eq_true_eq, IsMin]

end TopologyByExample.FinitePoset.Extended.Masks.Large
