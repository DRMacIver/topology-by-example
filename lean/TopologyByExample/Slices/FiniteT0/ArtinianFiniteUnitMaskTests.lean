/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMaskActions
public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPunctures
public import TopologyByExample.Theorems.Collectionwise
import all TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPunctures
import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitFrameSites
import TopologyByExample.Theorems.ArtinianInflationSeparation

/-!
# Point tests on the finite quotient

A bit mask records which points retain singleton fibres. A cut in the
quotient gives a cut in the total space precisely at a singleton fibre.
A second mask can exhibit a clopen partition after deletion of such a
point. Conversely, bounded paths can certify that all required punctures
are connected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Masks

open Set SmallModels FrameOrder FiniteT0

variable {c : Code} {p s : ℕ}

/-- A test for a separation after puncturing at a marked point. -/
def partition (c : Code) (p s : ℕ) : Bool :=
  decide (∃ z : c.Space, marked p z ∧ (∃ x, x ≠ z ∧ marked s x) ∧
    (∃ y, y ≠ z ∧ ¬ marked s y) ∧
    ∀ x y, x ≠ z → y ≠ z → x ≤ y → (marked s x ↔ marked s y))

/-- Every marked puncture is connected by paths of at most three steps
from a chosen point. -/
def paths (c : Code) (p : ℕ) : Bool :=
  (points c).all fun z ↦ !marked p z || (points c).any fun a ↦
    decide (a ≠ z) && (points c).all fun x ↦ decide (x = z) || (spread z a 3).testBit x.val

theorem puncture (h : paths c p = true) (z : c.Space) (hz : marked p z) :
    IsPreconnected ({z}ᶜ : Set c.Space) := by
  have k := List.all_eq_true.mp h z (mem_points _)
  simp only [hz, Bool.not_true, Bool.false_or, List.any_eq_true, Bool.and_eq_true,
    decide_eq_true_eq, List.all_eq_true] at k
  obtain ⟨a, _, ha, ht⟩ := k
  have reached (x : ({z}ᶜ : Set c.Space)) :
      Relation.EqvGen (· ≤ ·) (⟨a, ha⟩ : ({z}ᶜ : Set c.Space)) x := by
    have hx := ht x (mem_points _)
    rw [Bool.or_eq_true, decide_eq_true_eq] at hx
    exact spread_sound z a ha 3 x x.property (hx.resolve_left x.property)
  apply isPreconnected_iff_preconnectedSpace.mpr
  exact preconnectedSpace_iff_comparability.mpr fun x y ↦
    .trans _ _ _ (.symm _ _ (reached x)) (reached y)

/-- Combine the two sufficient tests for the desired cut-point sign. -/
def cut (c : Code) (p s : ℕ) (b : Bool) : Bool :=
  if b then c.checkConnected && partition c p s else !c.checkConnected || paths c p

variable {a b : Bool} {Y : Type} [TopologicalSpace Y] {q : Y → c.Space}
  (h : IndiscreteFibres (size p a) q)

include h

theorem cut_iff (hc : cut c p s b = true) : HasCutPoint Y ↔ b = true := by
  rw [h.cut_iff]
  cases b with
  | true =>
    simp only [cut, ↓reduceIte, Bool.and_eq_true, Code.checkConnected_eq_true_iff] at hc
    obtain ⟨z, hz, lo, hi, hp⟩ := of_decide_eq_true hc.2
    have ht : Separates z := ⟨fun x ↦ marked s x, lo, hi, hp⟩
    exact iff_of_true ⟨hc.1, z, ht.disconnected, (one _).mpr hz⟩ rfl
  | false =>
    simp only [cut, Bool.false_eq_true, ↓reduceIte, Bool.or_eq_true, Bool.not_eq_true'] at hc
    refine iff_of_false ?_ Bool.false_ne_true
    rintro ⟨hd, z, hz, hm⟩
    exact hz (puncture (hc.resolve_left fun k ↦ Bool.false_ne_true
      (k.symm.trans (c.checkConnected_eq_true_iff.mpr hd))) z ((one _).mp hm))

/-- Test for marked maximal and minimal points. -/
def endpoints (c : Code) (p : ℕ) (u v : Bool) : Bool :=
  decide (((∃ x : c.Space, (∀ y, x ≤ y → y ≤ x) ∧ marked p x) ↔ u = true) ∧
    ((∃ x : c.Space, (∀ y, y ≤ x → x ≤ y) ∧ marked p x) ↔ v = true))

theorem endpoints_iff {u v : Bool} (ht : endpoints c p u v = true) :
    (HasIsolatedPoint Y ↔ u = true) ∧ (HasClosedPoint Y ↔ v = true) := by
  rw [h.endpoints.1, h.endpoints.2]
  simpa only [isOpen_singleton_iff_isMax, isClosed_singleton_iff_isMin, one,
    IsMax, IsMin] using of_decide_eq_true ht

/-- Two marked minima sharing a common upper bound must be equal. -/
def separation (c : Code) (p : ℕ) : Bool :=
  decide (∀ x y z : c.Space, y ≤ x → z ≤ x → (∀ t, t ≤ y → y ≤ t) → marked p y →
    (∀ t, t ≤ z → z ≤ t) → marked p z → y = z)

/-- Every principal ideal contains a marked minimum. -/
def kernel (c : Code) (p : ℕ) : Bool :=
  decide (∀ x : c.Space, ∃ z, z ≤ x ∧ (∀ t, t ≤ z → z ≤ t) ∧ marked p z)

theorem separation_iff : CollectionwiseHausdorffSpace Y ↔ separation c p = true := by
  have : ArtinianSpace c.Space := FiniteOpens.artinian FiniteOpens.of_finite
  simp only [h.collectionwiseHausdorff_iff, Topology.IsUpperSet.specializes_iff_le,
    isClosed_singleton_iff_isMin, one, separation, decide_eq_true_eq, IsMin]

theorem kernel_iff : VanDouwenDSpace Y ↔ kernel c p = true := by
  have : ArtinianSpace c.Space := FiniteOpens.artinian FiniteOpens.of_finite
  simp only [h.dSpace_iff, Topology.IsUpperSet.specializes_iff_le, isClosed_singleton_iff_isMin,
    one, kernel, decide_eq_true_eq, IsMin]

end TopologyByExample.FinitePoset.Extended.Masks
