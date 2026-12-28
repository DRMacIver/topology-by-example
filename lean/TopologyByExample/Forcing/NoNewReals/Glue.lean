/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.LocalOps

/-!
# Lower bounds of descending sequences with stabilising initial segments

A descending sequence `q n` in which the restriction of `q n` to `b n` no longer changes has a
lower bound, if the domains are covered by the stages `b n`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {R : ZFSet.{u}}

/-- The union of the stable initial segments is a lower bound of the sequence. -/
theorem exists_glue {q b : ℕ → ZFSet.{u}} (hR : R ∈ M.carrier) (hRc : IsCountableIn M.carrier R)
    (hRm : ∀ x, x ∈ R ↔ ∃ n, x = restrict (q n) (b n)) (hb : ∀ n, b n ∈ insert κ κ)
    (hbb : ∀ n, b n ⊆ b (n + 1)) (hq : ∀ n, (full S).Le (q (n + 1)) (q n))
    (hr : ∀ n, restrict (q (n + 1)) (b n) = restrict (q n) (b n))
    (hd : ∀ n, ∀ x ∈ dom (q n), ∃ m, x ∈ b m) :
    ∃ r ∈ (full S).P, (∀ n, (full S).Le r (q n)) ∧
      (∀ n, restrict r (b n) = restrict (q n) (b n)) ∧ ∀ x ∈ dom r, ∃ n, x ∈ dom (q n) := by
  have hbm {m n : ℕ} (h : m ≤ n) : b m ⊆ b n := by
    induction n, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ n _ ih => exact fun _ h ↦ hbb n (ih h)
  have hqP (n) : q n ∈ (full S).P := (hq n).mem_right
  have hqm {m n : ℕ} (h : m ≤ n) : (full S).Le (q n) (q m) := by
    induction n, h using Nat.le_induction with
    | base => exact .refl (hqP m)
    | succ n _ ih => exact (hq n).trans ih
  have hrm {m n : ℕ} (h : m ≤ n) : restrict (q n) (b m) = restrict (q m) (b m) := by
    induction n, h using Nat.le_induction with
    | base => rfl
    | succ n hmn ih => rw [← ih, ← restrict_restrict_of_subset (hbm hmn), hr n,
    restrict_restrict_of_subset (hbm hmn)]
  have hrP (n) : restrict (q n) (b n) ∈ (full S).P := restrict_mem_P (hb n) (hqP n)
  -- pairs of the sequence below a stage are pairs of the condition of that stage
  have hpair {m n x y} (h : ZFSet.pair x y ∈ q m) (hxm : x ∈ b m) (hxn : x ∈ b n) :
      ZFSet.pair x y ∈ restrict (q n) (b n) := by
    rcases le_total m n with hmn | hmn
    · have : ZFSet.pair x y ∈ restrict (q n) (b m) := by
        rw [hrm hmn]
        exact pair_mem_restrict.mpr ⟨h, hxm⟩
      exact pair_mem_restrict.mpr ⟨(pair_mem_restrict.mp this).1, hxn⟩
    · rw [← hrm hmn]
      exact pair_mem_restrict.mpr ⟨h, hxn⟩
  have hU {x y} : ZFSet.pair x y ∈ ZFSet.sUnion R ↔
      ∃ n, ZFSet.pair x y ∈ restrict (q n) (b n) := by
    rw [ZFSet.mem_sUnion]
    constructor
    · rintro ⟨z, hz, h⟩
      obtain ⟨n, rfl⟩ := (hRm z).mp hz
      exact ⟨n, h⟩
    · exact fun ⟨n, h⟩ ↦ ⟨_, (hRm _).mpr ⟨n, rfl⟩, h⟩
  have hsub {x n} (hx : x ∈ b n) : ∀ z, z ∈ restrict (ZFSet.sUnion R) x ↔
      z ∈ restrict (restrict (q n) (b n)) x := fun z ↦ by
    rw [mem_restrict, mem_restrict]
    refine ⟨?_, fun ⟨h, y, hy, v, he⟩ ↦ ⟨?_, y, hy, v, he⟩⟩
    · rintro ⟨h, y, hy, v, rfl⟩
      obtain ⟨m, h⟩ := hU.mp h
      obtain ⟨h, hm⟩ := pair_mem_restrict.mp h
      exact ⟨hpair h hm ((csIter_isOrdinal S (hb n)).isTransitive _ hx hy), y, hy, v, rfl⟩
    · subst he
      exact hU.mpr ⟨n, h⟩
  obtain ⟨hP, hle⟩ := csIter_limit_union S (ZFSet.mem_insert κ κ) hR hRc
    (fun r hr ↦ by obtain ⟨n, rfl⟩ := (hRm r).mp hr; exact hrP n)
    (fun r₁ h₁ r₂ h₂ x v₁ v₂ hv₁ hv₂ ↦ by
      obtain ⟨m, rfl⟩ := (hRm r₁).mp h₁
      obtain ⟨n, rfl⟩ := (hRm r₂).mp h₂
      obtain ⟨hv₁, hm⟩ := pair_mem_restrict.mp hv₁
      exact (spec_of (hrP n)).2.1.2 _ _ _
        (hpair hv₁ hm (pair_mem_restrict.mp hv₂).2) hv₂)
    fun r hr x hx ↦ by
      obtain ⟨n, rfl⟩ := (hRm r).mp hr
      exact ZFSet.ext (hsub (dom_restrict_subset hx))
  have hle' (n) := hle _ ((hRm _).mpr ⟨n, rfl⟩)
  have hrn (n) : restrict (ZFSet.sUnion R) (b n) = restrict (q n) (b n) := by
    ext z
    constructor
    · intro hz
      obtain ⟨h, x, hx, y, rfl⟩ := mem_restrict.mp hz
      obtain ⟨m, h⟩ := hU.mp h
      exact hpair (pair_mem_restrict.mp h).1 (pair_mem_restrict.mp h).2 hx
    · intro hz
      obtain ⟨h, x, hx, y, rfl⟩ := mem_restrict.mp hz
      exact pair_mem_restrict.mpr ⟨hU.mpr ⟨n, hz⟩, hx⟩
  refine ⟨_, hP, fun m ↦ ?_, hrn, fun x hx ↦ ?_⟩
  · -- every coordinate of `q m` is covered by a later stage
    have hcov (x) (hx : x ∈ dom (q m)) : ∃ n ≥ m, x ∈ b n := by
      obtain ⟨n, hn⟩ := hd m x hx
      exact ⟨max m n, le_max_left _ _, hbm (le_max_right _ _) hn⟩
    have hlem {n} (hn : m ≤ n) :
        (full S).Le (ZFSet.sUnion R) (restrict (q m) (b n)) :=
      (hle' n).trans (restrict_le (hb n) (hqm hn))
    refine le_of_entries hP (hqP m) (fun x hx ↦ ?_) fun ξ hξ hx _ ↦ ?_
    · obtain ⟨n, hn, hxn⟩ := hcov x hx
      refine dom_subset_of_le (hlem hn) ?_
      rw [dom_restrict]
      exact ZFSet.mem_inter.mpr ⟨hx, hxn⟩
    · obtain ⟨n, hn, hxn⟩ := hcov ξ hx
      have := entry_le (hlem hn) hξ (by
        rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hx, hxn⟩)
      rwa [apply_restrict (spec_of (hqP m)).2.1 hx hxn] at this
  · obtain ⟨y, hy⟩ := mem_dom.mp hx
    obtain ⟨n, h⟩ := hU.mp hy
    exact ⟨n, mem_dom.mpr ⟨y, (pair_mem_restrict.mp h).1⟩⟩

end TopologyByExample.Forcing.NoNewReals
