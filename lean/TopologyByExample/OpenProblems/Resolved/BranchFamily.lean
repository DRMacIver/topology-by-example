/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Data.Set.Countable
import Mathlib.Order.Interval.Finset.Nat

/-!
# A family of `ℵ₁` branches with uncountable branching

There are `ℵ₁` sequences of points of the Cantor set such that for each partition of the family
into countably many parts some finite sequence of length `l` has uncountably many immediate
successors on the members of the first `l` parts. For a well-order of length `ω₁` the member with
index `d` enumerates the points with index less than `d`, and the proof is a closing-off argument.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.BranchFamily

variable {I : Type} [LinearOrder I]

/-- Countable sets have strict upper bounds. -/
private theorem exists_bound (hI : ∀ x : I, (Iio x).Countable) (hu : ¬ (univ : Set I).Countable)
    {T : Set I} (hT : T.Countable) : ∃ u, ∀ x ∈ T, x < u := by
  by_contra! h
  refine hu ((hT.biUnion fun x _ ↦ (hI x).insert x).mono fun u _ ↦ ?_)
  obtain ⟨x, hx, hux⟩ := h u
  exact mem_iUnion₂.mpr ⟨x, hx, hux.eq_or_lt⟩

/-- Some initial segment above a given point is closed under a function. -/
private theorem exists_closed [WellFoundedLT I] (hI : ∀ x : I, (Iio x).Countable)
    (hu : ¬ (univ : Set I).Countable) (f : I → I) (x₀ : I) : ∃ d, x₀ < d ∧ ∀ x < d, f x < d := by
  choose s hs using fun x ↦ exists_bound hI hu (((hI x).insert x).union
    (((hI x).insert x).image f))
  let u (n : ℕ) : I := s^[n] x₀
  obtain ⟨d, hd, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := I)) {d | ∀ n, u n < d} (by
    obtain ⟨d, hd⟩ := exists_bound hI hu (countable_range u)
    exact ⟨d, fun n ↦ hd _ (mem_range_self n)⟩)
  refine ⟨d, hd 0, fun x hx ↦ ?_⟩
  obtain ⟨n, hn⟩ : ∃ n, x ≤ u n := by
    by_contra! h
    exact hmin x h hx
  refine (hs (u n) (f x) (.inr ⟨x, hn.eq_or_lt, rfl⟩)).trans ?_
  have h1 := hd (n + 1)
  rwa [show u (n + 1) = s (u n) from Function.iterate_succ_apply' s n x₀] at h1

/-- Uncountable branching for the enumerations of the initial segments. -/
private theorem exists_branching [WellFoundedLT I] (hI : ∀ x : I, (Iio x).Countable)
    (hu : ¬ (univ : Set I).Countable) {β : I → ℕ → I}
    (hβ : ∀ d, (Iio d).Nonempty → range (β d) = Iio d) (ν : I → ℕ) :
    ∃ l d₀, ¬ {x | ∃ d, ν d ≤ l ∧ (∀ j < l, β d j = β d₀ j) ∧ β d l = x}.Countable := by
  classical
  by_contra! hc
  -- strict bounds for the successors
  let Ξ (σ : Σ l, Fin l → I) : Set I :=
    {x | ∃ d, ν d ≤ σ.1 ∧ (∀ j : Fin σ.1, β d j = σ.2 j) ∧ β d σ.1 = x}
  have hΞ (σ : Σ l, Fin l → I) : (Ξ σ).Countable := by
    rcases (Ξ σ).eq_empty_or_nonempty with h | ⟨_, d₀, -, h2, -⟩
    · rw [h]
      exact countable_empty
    · refine (hc σ.1 d₀).mono ?_
      rintro x ⟨d, h3, h4, h5⟩
      exact ⟨d, h3, fun j hj ↦ (h4 ⟨j, hj⟩).trans (h2 ⟨j, hj⟩).symm, h5⟩
  choose u hu' using fun σ ↦ exists_bound hI hu (hΞ σ)
  have hH (y : I) : ∃ h, ∀ l, ∀ σ : Fin l → I, (∀ j, σ j ≤ y) → u ⟨l, σ⟩ < h := by
    have : Countable (Iic y) := by
      rw [← insert_Iio]
      exact ((hI y).insert y).to_subtype
    obtain ⟨h, hh⟩ := exists_bound hI hu
      (countable_range fun σ : Σ l, Fin l → Iic y ↦ u ⟨σ.1, fun j ↦ (σ.2 j).val⟩)
    exact ⟨h, fun l σ hσ ↦ hh _ ⟨⟨l, fun j ↦ ⟨σ j, hσ j⟩⟩, rfl⟩⟩
  choose H hH using hH
  choose Γ hΓ hΓH using exists_closed hI hu H
  obtain ⟨x₀⟩ : Nonempty I := by
    by_contra h
    exact hu (by rw [univ_eq_empty_iff.mpr (not_nonempty_iff.mp h)]; exact countable_empty)
  obtain ⟨d, hd, hdΓ⟩ := exists_closed hI hu Γ x₀
  have hβd := hβ d ⟨x₀, hd⟩
  have hlt (n : ℕ) : β d n < d := hβd.le (mem_range_self n)
  -- a bound for the first terms
  have hmax (n : ℕ) {γ : I} (h0 : x₀ < γ) (h : ∀ j < n, β d j < γ) :
      ∃ y < γ, ∀ j < n, β d j ≤ y := by
    obtain ⟨y, hy, hmax⟩ := (((finite_Iio n).image (β d)).insert x₀).exists_maximal
      (insert_nonempty _ _)
    refine ⟨y, ?_, fun j hj ↦ le_of_not_gt fun hlt ↦
      (hmax (.inr ⟨j, hj, rfl⟩) hlt.le).not_gt hlt⟩
    rcases hy with rfl | ⟨j, hj, rfl⟩
    exacts [h0, h j hj]
  obtain ⟨x, hxd, hx⟩ := hmax (ν d) hd fun j _ ↦ hlt j
  obtain ⟨x', hx'd, hx₀, hxx⟩ : ∃ x' < d, x₀ ≤ x' ∧ x ≤ x' :=
    ⟨max x₀ x, max_lt hd hxd, le_max_left _ _, le_max_right _ _⟩
  have hall (n : ℕ) : β d n < Γ x' := by
    induction n using Nat.strong_induction_on with | ind n ih =>
    rcases Nat.lt_or_ge n (ν d) with hn | hn
    · exact ((hx n hn).trans hxx).trans_lt (hΓ x')
    · obtain ⟨y, hy, hyn⟩ := hmax n (hx₀.trans_lt (hΓ x')) ih
      have h1 : β d n ∈ Ξ ⟨n, fun j ↦ β d j⟩ := ⟨d, hn, fun _ ↦ rfl, rfl⟩
      exact (hu' _ _ h1).trans ((hH y n (fun j ↦ β d j) fun j ↦ hyn j j.isLt).trans (hΓH x' y hy))
  obtain ⟨n, hn⟩ := hβd.ge (hdΓ x' hx'd)
  exact (hall n).ne hn

/-- There are `ℵ₁` sequences of points of the Cantor set with uncountable branching for each
countable partition. -/
public theorem exists_family : ∃ (I : Type) (t : I → ℕ → ℕ → Bool), #I = ℵ₁ ∧ ∀ ν : I → ℕ,
    ∃ l d₀, ¬ {a | ∃ d, ν d ≤ l ∧ (∀ j < l, t d j = t d₀ j) ∧ t d l = a}.Countable := by
  classical
  let I : Type := (ℵ₁ : Cardinal.{0}).out
  have hcard : #I = ℵ₁ := mk_out _
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt I
  have hI (x : I) : (Iio x).Countable := by
    have h1 := mk_Iio_lt x hord
    rw [hcard] at h1
    exact le_aleph0_iff_set_countable.mp (lt_aleph_one_iff.mp h1)
  have hu : ¬ (univ : Set I).Countable := fun h ↦ by
    have h1 := le_aleph0_iff_set_countable.mpr h
    rw [mk_univ, hcard] at h1
    exact aleph0_lt_aleph_one.not_ge h1
  obtain ⟨a⟩ : Nonempty (I ↪ (ℕ → Bool)) := by
    rw [← Cardinal.le_def, hcard]
    refine aleph_one_le_continuum.trans_eq ?_
    simp
  have hβ (d : I) : ∃ β : ℕ → I, (Iio d).Nonempty → range β = Iio d := by
    by_cases h : (Iio d).Nonempty
    · obtain ⟨β, hβ⟩ := (hI d).exists_eq_range h
      exact ⟨β, fun _ ↦ hβ.symm⟩
    · exact ⟨fun _ ↦ d, fun h1 ↦ (h h1).elim⟩
  choose β hβ using hβ
  refine ⟨I, fun d n ↦ a (β d n), hcard, fun ν ↦ ?_⟩
  obtain ⟨l, d₀, h⟩ := exists_branching hI hu hβ ν
  refine ⟨l, d₀, fun hc ↦ h ((hc.preimage a.injective).mono ?_)⟩
  rintro _ ⟨d, h1, h2, rfl⟩
  exact ⟨d, h1, fun j hj ↦ congrArg a (h2 j hj), rfl⟩

end TopologyByExample.BranchFamily
