/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Theorems.Refinements

/-!
# The Niemytzki plane is not meta-Lindelöf

Cover the Niemytzki plane by the open upper half-plane and, for each point `p` of the axis, the
tangent disc of radius `1` at `p` together with `p`.  A point-countable open refinement picks a
member `V p` for each `p`, and these are pairwise distinct; each contains a tangent disc of some
radius.  Uncountably many axis points have radius at least `1 / m` for one `m`, and uncountably
many of those lie within `1 / m` of one point `k / m`.  The point `(k / m, 1 / m)` lies in all the
corresponding discs, hence in uncountably many members, a contradiction.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatV2

open Niemytzki

/-- A point of the axis in a tangent disc together with its point of tangency lies at its centre. -/
theorem eq_of_axisPt_mem {x y : ℝ} {r : ℝ} (h : axisPt x ∈ insert (axisPt y) (disc y r)) :
    x = y := by
  rcases h with h | h
  · have := congrArg (fun p : Niemytzki ↦ p.toPlane.1) h
    simpa [toPlane_axisPt] using this
  · exact absurd h (notMem_disc_of_mem_axis (by simp [axis, toPlane_axisPt]))

/-- The point `(c, t)` lies in the tangent disc of radius `r` at `x` when
`(c - x)² + t² < 2 r t`. -/
theorem ofPlane_mem_disc' {x r c t : ℝ} (ht : 0 < t) (h : (c - x) ^ 2 + t ^ 2 < 2 * r * t) :
    ofPlane (c, t) ∈ disc x r := by
  simp only [disc, mem_ofPred_eq, toPlane_ofPlane (show 0 ≤ (c, t).2 from ht.le)]
  exact h

/-- **The Niemytzki plane is not meta-Lindelöf.** -/
theorem not_metaLindelofSpace : ¬ MetaLindelofSpace Niemytzki := by
  intro h
  let 𝒰 : Set (Set Niemytzki) := insert axisᶜ (range fun x : ℝ ↦ insert (axisPt x) (disc x 1))
  have hopen : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨x, rfl⟩)
    · exact isOpen_compl_axis
    · exact isOpen_insert_disc x one_pos
  have hcov : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    by_cases hp : p ∈ axis
    · refine mem_sUnion.mpr ⟨insert (axisPt p.toPlane.1) (disc p.toPlane.1 1),
        Or.inr ⟨_, rfl⟩, Or.inl ?_⟩
      exact eq_axisPt hp
    · exact mem_sUnion.mpr ⟨axisᶜ, Or.inl rfl, hp⟩
  obtain ⟨V, hV, hcount⟩ := h.refineCover 𝒰 hopen hcov
  have hmem : ∀ x : ℝ, ∃ v ∈ V 0, axisPt x ∈ v := fun x ↦
    mem_sUnion.mp (show axisPt x ∈ ⋃₀ V 0 by rw [(hV 0).cover]; trivial)
  choose v hvV hxv using hmem
  have hsub : ∀ x, v x ⊆ insert (axisPt x) (disc x 1) := by
    intro x
    obtain ⟨u, hu, hvu⟩ := (hV 0).refines (v x) (hvV x)
    rcases hu with rfl | ⟨y, rfl⟩
    · exact absurd (hvu (hxv x)) (by simp [axis, toPlane_axisPt])
    · have hxy := eq_of_axisPt_mem (hvu (hxv x))
      subst hxy
      exact hvu
  have hinj : Function.Injective v := by
    intro x x' hxx'
    have := hsub x' (hxx' ▸ hxv x)
    exact eq_of_axisPt_mem this
  have hrad : ∀ x : ℝ, ∃ r : ℝ, 0 < r ∧ insert (axisPt x) (disc x r) ⊆ v x := fun x ↦
    (hasBasis_nhds_axisPt x).mem_iff.mp (((hV 0).isOpen _ (hvV x)).mem_nhds (hxv x))
  choose r hr hrsub using hrad
  -- every real lies in one of the countable pieces
  have hpiece : ∀ (m : ℕ) (k : ℤ), {x : ℝ | 1 / ((m : ℝ) + 1) ≤ r x ∧
      |x - k / ((m : ℝ) + 1)| < 1 / ((m : ℝ) + 1)}.Countable := by
    intro m k
    have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    set z : Niemytzki := ofPlane (k / ((m : ℝ) + 1), 1 / ((m : ℝ) + 1)) with hz
    refine Set.MapsTo.countable_of_injOn (f := v) (t := {w ∈ V 0 | z ∈ w}) ?_ hinj.injOn
      ((hcount z))
    rintro x ⟨hrx, hxk⟩
    refine ⟨hvV x, hrsub x (Or.inr ?_)⟩
    refine disc_mono hrx ?_
    refine ofPlane_mem_disc' (by positivity) ?_
    have hsq : (k / ((m : ℝ) + 1) - x) ^ 2 < (1 / ((m : ℝ) + 1)) ^ 2 := by
      refine sq_lt_sq.mpr ?_
      rw [abs_sub_comm, abs_of_pos (by positivity : (0 : ℝ) < 1 / ((m : ℝ) + 1))]
      exact hxk
    nlinarith
  have hcover : (univ : Set ℝ) ⊆ ⋃ (m : ℕ) (k : ℤ), {x : ℝ | 1 / ((m : ℝ) + 1) ≤ r x ∧
      |x - k / ((m : ℝ) + 1)| < 1 / ((m : ℝ) + 1)} := by
    intro x _
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (hr x)
    refine mem_iUnion₂.mpr ⟨m, ⌊x * ((m : ℝ) + 1)⌋, hm.le, ?_⟩
    have hm0 : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    have h1 := Int.floor_le (x * ((m : ℝ) + 1))
    have h2 := Int.lt_floor_add_one (x * ((m : ℝ) + 1))
    have h3 : (⌊x * ((m : ℝ) + 1)⌋ : ℝ) / ((m : ℝ) + 1) ≤ x := by
      rw [div_le_iff₀ hm0]; exact h1
    have h4 : x < ((⌊x * ((m : ℝ) + 1)⌋ : ℝ) + 1) / ((m : ℝ) + 1) := by
      rw [lt_div_iff₀ hm0]; exact h2
    rw [abs_lt]
    constructor
    · have : (0 : ℝ) ≤ x - (⌊x * ((m : ℝ) + 1)⌋ : ℝ) / ((m : ℝ) + 1) := by linarith
      have : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      linarith
    · have : ((⌊x * ((m : ℝ) + 1)⌋ : ℝ) + 1) / ((m : ℝ) + 1) =
          (⌊x * ((m : ℝ) + 1)⌋ : ℝ) / ((m : ℝ) + 1) + 1 / ((m : ℝ) + 1) := by ring
      linarith
  have hcnt : (univ : Set ℝ).Countable :=
    (Set.countable_iUnion fun m ↦ Set.countable_iUnion fun k ↦ hpiece m k).mono hcover
  exact Cardinal.not_countable_real hcnt

end TopologyByExample.SatV2
