/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Motion.Compare
public import TopologyByExample.Theorems.IsotopyPasting
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# A fixed-point-free motion from a matching by covers

Advance mass along chains and compare this with the simultaneous slides
in disjoint tubes. Every possible fixed point of the first motion lies
inside a tube. There, the second motion prevents agreement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologyByExample TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL

open scoped unitInterval

variable {P : Type*} [PartialOrder P] [Fintype P]

local notation "R" => McCord.Realization P

namespace Edge

/-- The interior region in which the slide is performed. -/
def region (p q : P) : Set R := {x | threshold < x.weight p + x.weight q}

theorem disjoint_region {a b c d : P} (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) :
    Disjoint (region a b) (region c d) := by
  classical
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  have h : ∑ i ∈ ({a, b, c, d} : Finset P), x.weight i ≤ 1 := by
    rw [← x.sum_weight]
    exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _)
      fun i _ _ ↦ x.weight_nonneg i
  simp [hab, hac, had, hbc, hbd, hcd] at h
  change 3 / 4 < x.weight a + x.weight b at hx
  change 3 / 4 < x.weight c + x.weight d at hy
  linarith only [h, hx, hy]

variable {m : P → P}

omit [Fintype P] in
private theorem ne_partner (hm : Involutive m) {p q : P} (hp : p ⋖ m p) (hq : q ⋖ m q) :
    p ≠ m q := by
  rintro rfl
  rw [hm] at hp
  exact hq.lt.asymm hp.lt

theorem disjoint_matched (hm : Involutive m) {p q : P} (hp : p ⋖ m p) (hq : q ⋖ m q)
    (hne : p ≠ q) : Disjoint (region p (m p)) (region q (m q)) :=
  disjoint_region hp.ne hne (ne_partner hm hp hq) (ne_partner hm hq hp).symm
    (hm.injective.ne hne) hq.ne

theorem covers_fixed (hm : Involutive m) (hc : ∀ i, i ⋖ m i ∨ m i ⋖ i)
    {x : R} {t : I} (ht : 0 < t) (hx : (flow P).map t x = x) :
    ∃ i, i ⋖ m i ∧ x ∈ region i (m i) := by
  obtain ⟨i, hi⟩ := flow_fixed ht hx
  rcases hc i with h | h
  · refine ⟨i, h, ?_⟩
    change 3 / 4 < x.weight i + x.weight (m i)
    linarith only [hi, x.weight_nonneg (m i)]
  · refine ⟨m i, by rw [hm]; exact h, ?_⟩
    change 3 / 4 < x.weight (m i) + x.weight (m (m i))
    rw [hm]
    linarith only [hi, x.weight_nonneg (m i)]

end Edge

open Edge

/-- A perfect matching by covers equipped with transverse coordinates
gives an isotopy without fixed points at every positive time. -/
theorem motion_of_matching (m : P → P) (hm : Involutive m)
    (hc : ∀ i, i ⋖ m i ∨ m i ⋖ i) (he : ∀ i, i ⋖ m i → Nonempty (Chart i (m i))) :
    ∃ H : Isotopy R, ∀ t : I, 0 < t → ∀ x, H.map t x ≠ x := by
  classical
  let S := {i | i ⋖ m i}
  let W (i : S) := region i.val (m i.val)
  have hd (i j : S) (h : i ≠ j) : Disjoint (W i) (W j) :=
    disjoint_matched hm i.property j.property (fun e ↦ h (Subtype.ext e))
  choose F hs hf using fun i : S ↦ (he _ i.property).some.avoid
  have hs' (i : S) (t : I) (x : R) (hx : x ∉ W i) : (F i).map t x = x :=
    hs i t x (not_lt.mp hx)
  obtain ⟨G, ho, hi⟩ := Isotopy.combine_on hd hs' Finset.univ
  refine Isotopy.of_no_coincidences (flow P) G fun t ht x hx ↦ ?_
  by_cases h : ∃ i, x ∈ W i
  · obtain ⟨i, hw⟩ := h
    exact hf i t ht x hw (hx.trans (hi i (Finset.mem_univ _) t x hw))
  · have hfix := hx.trans (ho t x (fun i _ hw ↦ h ⟨i, hw⟩))
    obtain ⟨i, hcov, hreg⟩ := covers_fixed hm hc ht hfix
    exact h ⟨⟨i, hcov⟩, hreg⟩

assert_standard_axioms motion_of_matching

end TopologyByExample.PL
