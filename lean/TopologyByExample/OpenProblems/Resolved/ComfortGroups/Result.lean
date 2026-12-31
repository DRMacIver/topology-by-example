/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ComfortGroups.Group
public import TopologyByExample.OpenProblems.Resolved.ManySelective
import Mathlib.Order.Interval.Finset.Nat

/-!
# Selective ultrafilters with no common lower bound for groups

Given two selective ultrafilters above a third in the Comfort group
preorder, thin the set of change points twice. Binary colourings constant
between the resulting cuts then give equal projections of all three
ultrafilters. The projection is finite-to-one and so preserves the type
of each selective ultrafilter. Under CH there are inequivalent selective
ultrafilters, giving the affirmative side of TBE-OP-3264.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.ComfortGroups

open Set Filter Topology

open Opit1GeneralContinuaAlgCp UltrafilterProperties FinitePowerDrop
open scoped Cardinal

variable {D : Set ℕ}

open Classical in
/-- Project each integer to the next cut. -/
def project (h : D.Infinite) (n : ℕ) : ℕ := Nat.find (h.exists_gt n)

private theorem spec (h : D.Infinite) (n : ℕ) :
    project h n ∈ D ∧ n < project h n := by
  classical
  exact Nat.find_spec (h.exists_gt n)

private theorem constant (h : D.Infinite) {n : ℕ} (hn : n + 1 ∉ D) :
    project h (n + 1) = project h n := by
  classical
  have hgt := (spec h n).2
  have hne : project h n ≠ n + 1 := fun he ↦ hn (he ▸ (spec h n).1)
  exact le_antisymm (Nat.find_min' (h.exists_gt (n + 1)) ⟨(spec h n).1, by omega⟩)
    (Nat.find_min' (h.exists_gt n) ⟨(spec h _).1, (Nat.lt_succ_self n).trans (spec h _).2⟩)

/-- Construct the change code of a colouring constant between cuts. -/
private theorem encode (h : D.Infinite) (a : ℕ → Bit) (ha : a (project h 0) = 0) :
    ∃ f, On D f ∧ ∀ n, read n f = a (project h n) := by
  let f : Code
    | 0 => 0
    | n + 1 => a (project h (n + 1)) - a (project h n)
  refine ⟨f, ?_, ?_⟩
  · rintro (_ | n) hn
    · exact (hn rfl).elim
    by_contra he
    exact hn (by simp [f, constant h he])
  · intro n
    induction n with
    | zero => simp [read, f, ha]
    | succ n ih =>
      unfold read at ih ⊢
      rw [Finset.sum_range_succ, ih]
      rw [add_comm]
      exact sub_add_cancel _ _

variable {p q r : BetaNatRemainder}

private theorem equal_projection (h : D.Infinite)
    (hu : ∀ f, On D f → (∀ᶠ n in (p.val : Filter ℕ), read n f = 0) →
      ∀ᶠ n in (r.val : Filter ℕ), read n f = 0) :
    r.val.map (project h) = p.val.map (project h) := by
  classical
  apply Ultrafilter.eq_of_le
  intro A hA
  let a (m : ℕ) : Bit := if m ∈ A ∨ m = project h 0 then 0 else 1
  obtain ⟨f, hf, he⟩ := encode h a (by simp [a])
  have ht : ∀ᶠ n in (p.val : Filter ℕ), read n f = 0 := by
    filter_upwards [show ∀ᶠ n in (p.val : Filter ℕ), project h n ∈ A from hA] with n hn
    simp [he, a, hn]
  have hl : Ici (project h 0) ∈ r.val := r.property (mem_cofinite.mpr (by
    rw [compl_Ici]
    exact finite_Iio _))
  change ∀ᶠ n in (r.val : Filter ℕ), project h n ∈ A
  filter_upwards [hu f hf ht, hl] with n hn hn'
  have hne : project h n ≠ project h 0 := (lt_of_le_of_lt hn' (spec h n).2).ne'
  by_contra hx
  simp [he, a, hx, hne] at hn

private theorem equivalent_projection (hp : IsSelective p.val) (h : D.Infinite) :
    Equivalent p.val (p.val.map (project h)) := by
  have hf (k : ℕ) : (project h ⁻¹' {k}).Finite := by
    refine (finite_Iio k).subset fun n hn ↦ ?_
    have he : project h n = k := hn
    exact (spec h n).2.trans_eq he
  obtain ⟨B, hb, hi⟩ := hp.injOn_of_finite_fibres p.property _ hf
  exact ⟨_, B, hb, hi, rfl⟩

/-- A common lower bound for the group preorder forces two selective
ultrafilters to be equivalent. -/
theorem equivalent (hp : IsSelective p.val) (hq : IsSelective q.val)
    (hrp : ComfortGroupLe r p) (hrq : ComfortGroupLe r q) :
    Equivalent p.val q.val := by
  obtain ⟨C, _, hc, hh⟩ := agree hp hrp univ infinite_univ
  obtain ⟨D, hd, hi, hu⟩ := agree hq hrq C hc
  have he : r.val.map (project hi) = p.val.map (project hi) :=
    equal_projection hi fun f hf ↦ hh f (fun i he ↦ hd (hf i he))
  have he' := equal_projection hi hu
  have ht := equivalent_projection hp hi
  rw [← he, he'] at ht
  exact ht.trans (equivalent_projection hq hi).symm

/-- Under CH the Comfort group preorder is not downward directed. -/
theorem op3264 (hc : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    GarciaFerreiraMaNotDownwardDirectedGroupOrder := by
  obtain ⟨A, ha, hs, he⟩ := SelectiveLimits.exists_many hc
  have hbig : ¬ A.Subsingleton := by
    intro h
    have H := h.cardinalMk_le_one
    rw [ha] at H
    exact (Cardinal.one_lt_aleph0.trans (Cardinal.aleph0_lt_continuum.trans
      (Cardinal.cantor _))).not_ge H
  obtain ⟨U, hu, V, hv, hne⟩ := not_subsingleton_iff.mp hbig
  intro h
  obtain ⟨r, hrp, hrq⟩ := h ⟨U, (hs U hu).1⟩ ⟨V, (hs V hv).1⟩
  exact hne (he U hu V hv (equivalent (hs U hu).2 (hs V hv).2 hrp hrq))

end TopologyByExample.OpenProblems.Resolved.ComfortGroups
