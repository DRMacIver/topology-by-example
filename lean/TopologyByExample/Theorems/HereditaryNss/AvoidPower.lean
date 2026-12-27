/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Power
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Algebra.Group.ZPow
import Mathlib.Algebra.Order.Group.Unbundled.Int

/-!
# Avoiding countably many power equations

If a connected abelian group has a nontrivial image without small
subgroups then every nonzero power has dense complement to each fibre.
Baire's theorem gives simultaneous avoidance in any identity neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {A B : Type} [CommGroup A] [TopologicalSpace A] [IsTopologicalGroup A]
  [ConnectedSpace A] [Group B] [TopologicalSpace B] [IsTopologicalGroup B]

/-- Avoid any given value of a nonzero power on a dense set. -/
theorem dense_power (h : Small B) {f : A →* B} (hf : Continuous f) {b : A}
    (hb : f b ≠ 1) {k : ℤ} (hk : k ≠ 0) (y : B) : Dense {x | f x ^ k ≠ y} := by
  let p := f.comp (zpowGroupHom k)
  have hne : ∃ x, p x ≠ 1 := by
    by_contra! hp
    apply hb
    apply trivial_of_bounded h hf (Int.natAbs_pos.mpr hk)
    intro x
    have hx : f x ^ k = 1 := by rw [← map_zpow]; exact hp x
    rw [← zpow_natCast, Int.natCast_natAbs]
    rcases abs_choice k with ha | ha
    · rwa [ha]
    · rw [ha, zpow_neg, hx, inv_one]
  obtain ⟨c, hc⟩ := hne
  have hd := dense_outside p.ker (x := c) hc
  refine dense_iff_inter_open.mpr fun U hu ⟨a, ha⟩ ↦ ?_
  by_cases he : f a ^ k = y
  · obtain ⟨x, hx, h'⟩ := dense_iff_inter_open.mp hd _
      (hu.preimage (continuous_const_mul a)) ⟨1, by simpa using ha⟩
    refine ⟨a * x, hx, fun e ↦ h' ?_⟩
    have hp (t : A) : p t = f t ^ k := map_zpow f t k
    have H : p (a * x) = p a := by rw [hp, hp, e, he]
    rw [map_mul] at H
    exact mul_left_cancel (H.trans (mul_one _).symm)
  exact ⟨a, ha, he⟩

/-- In any identity neighbourhood we can avoid all powers hitting a countable set. -/
theorem avoid_powers [T2Space A] [LocallyCompactSpace A] [T2Space B] (h : Small B)
    {f : A →* B} (hf : Continuous f) {b : A} (hb : f b ≠ 1)
    {S : Set B} (hs : S.Countable) {W : Set A} (hw : W ∈ 𝓝 1) :
    ∃ x ∈ W, ∀ k : ℤ, k ≠ 0 → f x ^ k ∉ S := by
  have : Countable S := hs.to_subtype
  let I := {k : ℤ // k ≠ 0} × S
  let O (i : I) := {x | f x ^ i.1.val ≠ i.2.val}
  have ho (i : I) : IsOpen (O i) :=
    (isClosed_eq (hf.zpow i.1.val) continuous_const).isOpen_compl
  have hd := dense_iInter_of_isOpen ho fun i ↦ dense_power h hf hb i.1.property i.2.val
  obtain ⟨U, hu, hu', h₁⟩ := mem_nhds_iff.mp hw
  obtain ⟨x, hx, he⟩ := dense_iff_inter_open.mp hd U hu' ⟨1, h₁⟩
  exact ⟨x, hu hx, fun k hk hS ↦
    mem_iInter.mp he (⟨k, hk⟩, ⟨f x ^ k, hS⟩) rfl⟩

end TopologyByExample.HereditaryNss
