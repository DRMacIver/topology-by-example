/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.LocallyFinite.Slide
public import TopologyByExample.Theorems.PL.Weak.Pasting
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Motions from a matching on an infinite order

A simplex meets an active region only if it contains an endpoint
of the matched edge. It sees at most one region per vertex, and
different regions are disjoint by the mass bound. Thus all local
slides can be applied simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL

open scoped unitInterval

/-- The total mass on a finite set is at most one. -/
theorem WeakRealization.sum_le_one {V : Type*} {K : PreAbstractSimplicialComplex V}
    (x : WeakRealization K) (s : Finset V) : ∑ i ∈ s, x.weight i ≤ 1 := by
  classical
  rw [← x.sum_of_subset (s := s ∪ x.support) Finset.subset_union_right]
  exact Finset.sum_le_sum_of_subset_of_nonneg Finset.subset_union_left fun i _ _ ↦ x.nonneg i

namespace Edge

variable {P : Type*} [PartialOrder P] {m : P → P}

theorem disjoint_active (hm : Involutive m) {p q : P} (hp : p ⋖ m p) (hq : q ⋖ m q)
    (hne : p ≠ q) : Disjoint (active p (m p)) (active q (m q)) := by
  classical
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  have hpm : p ≠ m q := fun he ↦ by
    rw [he, hm] at hp
    exact hq.lt.asymm hp.lt
  have hmq : m p ≠ q := fun he ↦ hpm ((hm p).symm.trans (congrArg m he))
  have h := x.sum_le_one {p, m p, q, m q}
  simp [hp.ne, hq.ne, hne, hpm, hmq, hm.injective.ne hne] at h
  change 3 / 4 < x.weight p + x.weight (m p) at hx
  change 3 / 4 < x.weight q + x.weight (m q) at hy
  linarith only [hx, hy, h]

/-- Active regions are finite in number on each simplex. -/
theorem finite_active (hm : Involutive m) (s : Finset P) :
    ∃ a : Finset {i // i ⋖ m i}, ∀ x ∈ WeakRealization.simplex (orderComplex P) s,
      ∀ i : {i // i ⋖ m i}, x ∈ active i.val (m i.val) → i ∈ a := by
  classical
  refine ⟨(s ∪ s.image m).subtype _, fun x hx i hi ↦ Finset.mem_subtype.mpr ?_⟩
  rcases pos_of_active hi with h | h
  · exact Finset.mem_union_left _ (hx (WeakRealization.mem_support_iff_pos.mpr h))
  · exact Finset.mem_union_right _ (Finset.mem_image.mpr
      ⟨_, hx (WeakRealization.mem_support_iff_pos.mpr h), hm i.val⟩)

theorem covers_motion_fixed (hm : Involutive m) (hc : ∀ i, i ⋖ m i ∨ m i ⋖ i)
    {x : OrderSpace P} {t : I} (ht : 0 < t) (hx : (OrderSpace.motion P).map t x = x) :
    ∃ i, i ⋖ m i ∧ x ∈ active i (m i) := by
  obtain ⟨i, hi⟩ := OrderSpace.motion_fixed ht hx
  rcases hc i with h | h
  · refine ⟨i, h, ?_⟩
    change 3 / 4 < x.weight i + x.weight (m i)
    linarith only [hi, x.nonneg (m i)]
  · refine ⟨m i, by rw [hm]; exact h, ?_⟩
    change 3 / 4 < x.weight (m i) + x.weight (m (m i))
    rw [hm]
    linarith only [hi, x.nonneg (m i)]

end Edge

open Edge

/-- A perfect matching with a finite neighborhood chart around each
matched pair gives a fixed-point-free motion of the weak order complex. -/
theorem motion_of_local_matching {P : Type*} [PartialOrder P] (m : P → P)
    (hm : Involutive m) (hc : ∀ i, i ⋖ m i ∨ m i ⋖ i)
    (he : ∀ i, i ⋖ m i → Nonempty (FiniteChart i (m i))) :
    ∃ H : Isotopy (OrderSpace P), ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  let S := {i | i ⋖ m i}
  let W (i : S) := active i.val (m i.val)
  have hd (i j : S) (h : i ≠ j) : Disjoint (W i) (W j) :=
    disjoint_active hm i.property j.property (fun e ↦ h (Subtype.ext e))
  choose F hs hf using fun i : S ↦ (he _ i.property).some.avoid
  obtain ⟨G, ho, hi⟩ := WeakRealization.paste hd (fun s _ ↦ finite_active hm s) hs
  refine Isotopy.of_no_coincidences (OrderSpace.motion P) G fun t ht x hx ↦ ?_
  by_cases h : ∃ i, x ∈ W i
  · obtain ⟨i, hw⟩ := h
    exact hf i t ht x hw (hx.trans (hi i t x hw))
  · have hfix := hx.trans (ho t x (not_exists.mp h))
    obtain ⟨i, hcov, hreg⟩ := covers_motion_fixed hm hc ht hfix
    exact h ⟨⟨i, hcov⟩, hreg⟩

assert_standard_axioms motion_of_local_matching

end TopologyByExample.PL
