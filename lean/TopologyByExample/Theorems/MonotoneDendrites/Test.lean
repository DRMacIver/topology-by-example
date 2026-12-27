/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneDendrites.Matching

/-!
# The preorder detected by a chosen set of cuts

The chosen order can have gaps in its placement in a dendrite. Compare
two points when every strictly earlier cut than one below the first lies
below the second. The symmetric part describes the regions to collapse.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

namespace TopologyByExample.MonotoneDendrites

variable {I : Type*} [PartialOrder I] {X : Type*} [TopologicalSpace X]
  {r x y z : X} {e : I → X}

/-- Strict predecessors suffice to test comparison. -/
def SeparatedBelow (I : Type*) [PartialOrder I] : Prop :=
  ∀ ⦃i j : I⦄, ¬ i ≤ j → ∃ k < i, ¬ k ≤ j

/-- A comparison test which makes gaps in a placement invisible. -/
def Test (r : X) (e : I → X) (x y : X) : Prop :=
  ∀ i j, i < j → Under r (e j) x → Under r (e i) y

variable [DendriteC2.Tree X]

/-- Actual dense sets of cuts satisfy the predecessor condition. -/
theorem Cuts.separatedBelow (h : Cuts r e) : SeparatedBelow I := by
  intro i j hij
  obtain ⟨a, b, hab, hb, ha⟩ := h.separate (mt (h.placed _ _).mpr hij)
  exact ⟨a, hab.trans ((h.placed.lt _ _).mpr hb), mt (h.placed _ _).mp ha⟩

/-- A separated placement is densely ordered. -/
theorem Placed.denselyOrdered (h : Placed r e) (hs : SeparatedBelow I) : DenselyOrdered I := by
  constructor
  intro i j hij
  obtain ⟨k, hk, hn⟩ := hs hij.not_ge
  have he := (((h _ _).mp hij.le).chain ((h _ _).mp hk.le)).resolve_right
    (mt (h _ _).mpr hn)
  exact ⟨k, ((h _ _).mpr he).lt_of_not_ge hn, hk⟩

namespace Test

/-- Actual comparison always passes the tests. -/
theorem of_under (h : Placed r e) (hx : Under r x y) : Test r e x y :=
  fun i j hij hj ↦ ((h i j).mp hij.le).trans (hj.trans hx)

/-- The test relation is reflexive. -/
theorem refl (h : Placed r e) (x : X) : Test r e x x := of_under h (.refl _ _)

/-- The equivalence class of a point is convex on arcs. -/
theorem convex (hy : Test r e y x) (hz : Test r e z x)
    (hy' : Test r e x y) (hz' : Test r e x z) {u : X} (hu : u ∈ arcHull y z) :
    Test r e u x ∧ Test r e x u := by
  constructor
  · intro i j hij hj
    rcases arc_under r hu with h | h
    · exact hy i j hij (hj.trans h)
    · exact hz i j hij (hj.trans h)
  · exact fun i j hij hj ↦ (hy' i j hij hj).convex (hz' i j hij hj) hu

/-- The meet with the second point is equivalent to the first when the
test comparison holds. -/
theorem meet (h : Test r e x y) (he : Placed r e) : Test r e x (median r x y) :=
  fun i j hij hj ↦ under_median.mpr ⟨(refl he _ i j hij hj), h i j hij hj⟩

variable [DenselyOrdered I]

omit [DendriteC2.Tree X] in
/-- Interpolating one more cut proves transitivity. -/
theorem trans (h : Test r e x y) (g : Test r e y z) : Test r e x z := by
  intro i j hij hj
  obtain ⟨k, hik, hkj⟩ := _root_.exists_between hij
  exact g i k hik (h k j hkj hj)

/-- Strict tests suffice when the placed order is dense. -/
theorem iff_strict (he : Placed r e) :
    Test r e x y ↔ ∀ i j, i < j → Strict r (e j) x → Under r (e i) y := by
  refine ⟨fun h i j hij hj ↦ h i j hij hj.1, fun h i j hij hj ↦ ?_⟩
  obtain ⟨k, hik, hkj⟩ := _root_.exists_between hij
  exact h i k hik (((he.lt k j).mp hkj).trans_le hj)

/-- The preorder is closed in the product. -/
theorem closed (he : Placed r e) : IsClosed {p : X × X | Test r e p.1 p.2} := by
  simp only [iff_strict he, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_imp ((open_strict r (e j)).preimage continuous_fst)
      ((closed_upper r (e i)).preimage continuous_snd)

/-- Every strict comparison in the quotient contains a placed point. -/
theorem interpolate (he : Placed r e) (h : Test r e x y) (hn : ¬ Test r e y x) :
    ∃ k, (Test r e x (e k) ∧ ¬ Test r e (e k) x) ∧
      Test r e (e k) y ∧ ¬ Test r e y (e k) := by
  unfold Test at hn
  push Not at hn
  obtain ⟨i, j, hij, hj, hi⟩ := hn
  obtain ⟨k, hik, hkj⟩ := _root_.exists_between hij
  obtain ⟨l, hkl, hlj⟩ := _root_.exists_between hkj
  have hk := ((he _ _).mp hkj.le).trans hj
  obtain ⟨hx, hy, -⟩ := median_mem r x y
  have hm : Under r (median r x y) (e k) :=
    (Under.chain hy hk).resolve_right fun hn ↦
      hi (((he _ _).mp hik.le).trans (hn.trans hx))
  exact ⟨k, ⟨(h.meet he).trans (of_under he hm), fun ht ↦ hi (ht _ _ hik (.refl _ _))⟩,
    of_under he hk, fun ht ↦ hkl.not_ge ((he _ _).mpr (ht _ _ hlj hj))⟩

omit [DenselyOrdered I] in
/-- The preorder induces the original order on the chosen points. -/
theorem iff_le (he : Placed r e) (hs : SeparatedBelow I) (i j) :
    Test r e (e i) (e j) ↔ i ≤ j := by
  refine ⟨fun h ↦ by_contra fun hn ↦ ?_, fun hij ↦ of_under he ((he _ _).mp hij)⟩
  obtain ⟨k, hk, hn⟩ := hs hn
  exact hn ((he _ _).mpr (h k i hk (.refl _ _)))

end Test

end TopologyByExample.MonotoneDendrites
