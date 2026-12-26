/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Transvections.SmallPowers
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Small powers in the group of increasing homeomorphisms of the interval

An increasing homeomorphism supported in a short initial segment has all
its powers uniformly close to the identity. In particular, this group
admits no continuous injective homomorphism into the group of units of a
real normed algebra with its usual topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function
open scoped unitInterval

namespace TopologyByExample.Banach

/-- A nontrivial increasing homeomorphism supported on an arbitrarily
short initial interval. -/
theorem exists_interval_compression {r : ℝ} (hr : 0 < r) (hr' : r ≤ 1) :
    ∃ f : C(I, I), Bijective f ∧ Monotone f ∧ (∀ x, f x ≤ x) ∧
      (∀ x : I, r ≤ x.val → f x = x) ∧ ∃ x, f x ≠ x := by
  let F (x : ℝ) := max (x / 2) (min x (2 * x - r))
  have hc : Continuous F := by unfold F; fun_prop
  have hm : StrictMono F := by
    intro x y h
    refine max_lt (lt_max_of_lt_left (by linarith)) (lt_max_of_lt_right ?_)
    exact lt_min ((min_le_left _ _).trans_lt h)
      ((min_le_right _ _).trans_lt (by linarith))
  have h0 : F 0 = 0 := by simp [F, hr.le]
  have hfix (x : ℝ) (hx : r ≤ x) : F x = x := by
    unfold F
    rw [min_eq_left (by linarith), max_eq_right (by linarith)]
  have h1 : F 1 = 1 := hfix _ hr'
  let f : C(I, I) :=
    ⟨fun x ↦ ⟨F x.val, h0 ▸ hm.monotone x.property.1, h1 ▸ hm.monotone x.property.2⟩,
      (hc.comp continuous_subtypeVal).subtype_mk _⟩
  have hf : StrictMono f := fun _ _ h ↦ hm h
  refine ⟨f, ⟨hf.injective, ?_⟩, hf.monotone, ?_,
    fun x hx ↦ Subtype.ext (hfix _ hx), ?_⟩
  · intro y
    obtain ⟨x, hx, he⟩ := intermediate_value_Icc zero_le_one hc.continuousOn
      (show y.val ∈ Icc (F 0) (F 1) by rw [h0, h1]; exact y.property)
    exact ⟨⟨x, hx⟩, Subtype.ext he⟩
  · intro x
    change F x.val ≤ x.val
    exact max_le (half_le_self x.property.1) (min_le_left _ _)
  · refine ⟨⟨r / 2, (half_pos hr).le, by linarith⟩, ne_of_lt ?_⟩
    change F (r / 2) < r / 2
    exact max_lt (by linarith) ((min_le_right _ _).trans_lt (by linarith))

/-- In any presentation of the compact-open group of increasing self-homeomorphisms,
each identity neighbourhood contains a nontrivial element with all its powers. -/
theorem not_hasNoSmallPowers_interval {H : Type*} [Group H] [TopologicalSpace H]
    (e : H ≃ₜ {f : C(I, I) // Bijective f ∧ Monotone f})
    (h₁ : ∀ x, (e 1).val x = x)
    (hm : ∀ g h x, (e (g * h)).val x = (e g).val ((e h).val x)) :
    ¬ HasNoSmallPowers H := by
  rintro ⟨U, hu, he, hp⟩
  obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp (e.isOpenMap U hu) (e 1) (mem_image_of_mem e he)
  let r := min (ε / 2) 1
  have hr : 0 < r := lt_min (half_pos hε) zero_lt_one
  have hr' : r < ε := (min_le_left _ _).trans_lt (half_lt_self hε)
  obtain ⟨f, hf, hmono, hle, hfix, x, hx⟩ := exists_interval_compression hr (min_le_right _ _)
  obtain ⟨g, hg⟩ := e.surjective ⟨f, hf, hmono⟩
  have hpow (n : ℕ) (y : I) :
      (e (g ^ n)).val y ≤ y ∧ (r ≤ y.val → (e (g ^ n)).val y = y) := by
    induction n with
    | zero => simp [h₁]
    | succ n ih =>
      rw [pow_succ', hm, hg]
      exact ⟨(hle _).trans ih.1, fun hy ↦ by rw [ih.2 hy]; exact hfix _ hy⟩
  have heq : g = 1 := by
    apply hp
    intro n
    apply (e.injective.mem_set_image).mp
    apply hsub
    refine Metric.mem_ball.mpr (lt_of_le_of_lt ?_ hr')
    change dist (e (g ^ n)).val (e 1).val ≤ r
    refine (ContinuousMap.dist_le hr.le).mpr fun y ↦ ?_
    rw [h₁]
    rcases le_total r y.val with hy | hy
    · rw [(hpow n y).2 hy, dist_self]
      exact hr.le
    · change dist ((e (g ^ n)).val y).val y.val ≤ r
      rw [Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr (show ((e (g ^ n)).val y).val ≤ y.val from
        (hpow n y).1))]
      linarith [((e (g ^ n)).val y).property.1]
  exact hx (by simpa [heq, h₁] using (congrArg (fun z ↦ z.val x) hg.symm))

end TopologyByExample.Banach
