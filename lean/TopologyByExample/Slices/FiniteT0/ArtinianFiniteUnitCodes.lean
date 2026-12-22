/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitPunctures
import TopologyByExample.Slices.FiniteT0.FiniteT0FullUpperBoundEasy
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Finite orders with contractible components

A normal or extremally disconnected finite order has a least or a
greatest point in each component. This determines all nine homotopy
coordinates and both the fixed point and H-space properties once we know
connectedness. We combine these facts with the tests for small orders.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.SmallModels

open TopologicalSpace

variable {c : Code}

/-- The homotopy values when every component contracts. -/
def values (c : Code) : HomotopyValues :=
  ⟨c.checkConnected, true, true, true, true, c.checkConnected, c.checkConnected, true, true⟩

private theorem signatures [Nonempty c.Space]
    (h : (c.checkNormal || c.checkExtremallyDisconnected) = true) :
    AdmitsHSpaceStructure c.Space ∧ ¬ EulerCharacteristicZeroSpace c.Space ∧
      (∀ x : c.Space, ContractibleSpace (pathComponent x)) := by
  rw [Bool.or_eq_true, Code.checkNormal_eq_true_iff,
    Code.checkExtremallyDisconnected_eq_true_iff] at h
  rcases h with h | h
  · exact ⟨UpperBound.admitsHSpaceStructure_of_normalSpace,
      UpperBound.not_eulerCharacteristicZeroSpace_of_normalSpace,
      FullUpperBoundEasy.contractibleSpace_pathComponent_of_normalSpace⟩
  exact ⟨UpperBound.admitsHSpaceStructure_of_extremallyDisconnected,
    UpperBound.not_eulerCharacteristicZeroSpace_of_extremallyDisconnected,
    FullUpperBoundEasy.contractibleSpace_pathComponent_of_extremallyDisconnected⟩

private theorem values_agree (hu : AdmitsHSpaceStructure c.Space)
    (h : ∀ x : c.Space, ContractibleSpace (pathComponent x)) :
    (values c).Agrees c.Space := by
  cases hq : c.checkConnected with
  | true =>
    have : PreconnectedSpace c.Space := c.checkConnected_eq_true_iff.mp hq
    have : ContractibleSpace c.Space :=
      UpperBound.contractibleSpace_of_admitsHSpaceStructure' hu
    rw [values, hq]
    exact HomotopyValues.agrees_contractible _
  | false =>
    have hn : ¬ PreconnectedSpace c.Space :=
      fun hc ↦ Bool.false_ne_true (hq.symm.trans (c.checkConnected_eq_true_iff.mpr hc))
    obtain ⟨ha, hb, hf, ht, hg, hi⟩ :=
      FullUpperBoundEasy.homotopyProperties_of_contractible_pathComponent h
    rw [values, hq]
    exact ⟨iff_of_false (fun _ ↦ hn inferInstance) Bool.false_ne_true,
      iff_of_true ha rfl, iff_of_true hb rfl, iff_of_true hf rfl, iff_of_true ht rfl,
      iff_of_false (fun _ ↦ hn CWComplexes.acyclic_connected) Bool.false_ne_true,
      iff_of_false (fun _ ↦ hn CWComplexes.rationallyAcyclic_connected) Bool.false_ne_true,
      iff_of_true hg rfl, iff_of_true hi rfl⟩

private theorem fpp_iff (hu : AdmitsHSpaceStructure c.Space) :
    FixedPointProperty c.Space ↔ c.checkConnected = true := by
  rw [Code.checkConnected_eq_true_iff]
  refine ⟨fun _ ↦ PolishSpaces.fixedPointProperty_preconnected, fun _ ↦ ?_⟩
  have : ContractibleSpace c.Space := UpperBound.contractibleSpace_of_admitsHSpaceStructure' hu
  exact UpperBound.fixedPointProperty_of_contractibleSpace

/-- The cut test needs a witness on a connected space. -/
def cutCheck (c : Code) (cut : Bool) : Bool :=
  if cut then c.checkConnected && pendant c else !c.checkConnected || punctures c

private theorem cut_iff {cut : Bool} (h : cutCheck c cut = true) :
    HasCutPoint c.Space ↔ cut = true := by
  cases cut with
  | true =>
    change (c.checkConnected && pendant c) = true at h
    rw [Bool.and_eq_true, Code.checkConnected_eq_true_iff] at h
    have := h.1
    exact iff_of_true (cut_of_pendant h.2) rfl
  | false =>
    change (!c.checkConnected || punctures c) = true at h
    rw [Bool.or_eq_true, Bool.not_eq_true', ← Bool.not_eq_true,
      Code.checkConnected_eq_true_iff] at h
    exact iff_of_false (h.elim (fun hn hp ↦ hn hp.toPreconnectedSpace) no_cut)
      Bool.false_ne_true

/-- The finite order has the prescribed values for the 32 coordinates
together with cut points, stabilizers, door and the cardinal bound. -/
def Agrees (c : Code) (w : ℕ) (cut stab door four : Bool) : Prop :=
  c.RealisesWord32 w ∧ (HasCutPoint c.Space ↔ cut = true) ∧
    (Stabilizers c.Space ↔ stab = true) ∧ (DoorSpace c.Space ↔ door = true) ∧
    (4 ≤ Cardinal.mk c.Space ↔ four = true)

/-- Boolean test for an order, one 32-bit word and four further signs. -/
def check (c : Code) (w : ℕ) (cut stab door four : Bool) : Bool :=
  (decide (0 < c.n) && (c.checkNormal || c.checkExtremallyDisconnected) && c.cheapAgrees w) &&
    (valid c && (rigid c == w.testBit 6) && (abelian c == w.testBit 7) &&
      (hfpp c == w.testBit 20) && (stabilizers c == stab)) &&
    ((c.checkConnected == w.testBit 19) && w.testBit 21 && (values c).matchesWord w &&
      !w.testBit 31) &&
    (cutCheck c cut && (c.checkStar == door) && (decide (4 ≤ c.n) == four))

/-- All 36 signs follow from success of the test. -/
theorem check_sound {w : ℕ} {cut stab door four : Bool}
    (h : check c w cut stab door four = true) : Agrees c w cut stab door four := by
  simp only [check, Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq, Bool.not_eq_true'] at h
  obtain ⟨⟨⟨⟨⟨hn, he⟩, hcheap⟩, ⟨⟨⟨⟨hv, hr⟩, ha⟩, hf⟩, hs⟩⟩,
    ⟨⟨⟨hcon, hunit⟩, hw⟩, hz⟩⟩, ⟨⟨hcut, hd⟩, hfour⟩⟩ := h
  have : Nonempty c.Space := ⟨⟨0, hn⟩⟩
  obtain ⟨hu, hne, hcomponent⟩ := signatures he
  refine ⟨?_, cut_iff hcut, (stabilizers_iff hv).trans (by rw [hs]),
    door_iff.trans (by rw [hd]), ?_⟩
  · refine c.realisesWord32_of w hcheap ((rigid_iff hv).trans (by rw [hr]))
      ((abelian_iff hv).trans (by rw [ha])) ((fpp_iff hu).trans (by rw [hcon]))
      ((hfpp_iff hv).trans (by rw [hf])) (iff_of_true hu hunit) ?_
      (values_agree hu hcomponent) hw
    rw [bit_eq_testBit, hz, ← Bool.not_eq_true, beq_iff_eq]
    exact mt c.eulerCharacteristicZeroSpace_iff.mpr hne
  rw [← Nat.cast_card, Code.natCard_space, ← hfour, decide_eq_true_eq]
  norm_cast

/-- Unpack the principal ideals from consecutive blocks of `n` bits. -/
def rows (n packed : ℕ) : List ℕ :=
  (List.range n).map fun i ↦ packed >>> (n * i) &&& (2 ^ n - 1)

/-- An explicit finite order with given masks and prescribed signs. -/
def realises (n packed w : ℕ) (cut stab door four : Bool) : Prop :=
  ∃ h : rowsWF (rows n packed) = true, Agrees ⟨rows n packed, h⟩ w cut stab door four

/-- Check the order relation and then the properties of its upper topology. -/
theorem from_bits {n packed w : ℕ} {cut stab door four : Bool}
    (hc : (if h : rowsWF (rows n packed) = true
      then check ⟨rows n packed, h⟩ w cut stab door four else false) = true) :
    realises n packed w cut stab door four := by
  split_ifs at hc with h
  exact ⟨h, check_sound hc⟩

end TopologyByExample.FinitePoset.Extended.SmallModels
