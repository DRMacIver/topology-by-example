/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionBasic

/-!
# Clopen cuts and finite interpolation

The ordinal cuts separate pairs of points. They therefore suffice
to interpolate arbitrary finite data, including data with values
in a discrete group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal _root_.OnePoint

variable {α : Ordinal.{0}}

/-- The clopen initial segment ending at an index. -/
def cut (a : Index α) : Set (Domain α) := (↑) '' Iic a

@[simp] theorem mem_cut {a b : Index α} : (b : Domain α) ∈ cut a ↔ b ≤ a :=
  ⟨fun ⟨_, hi, he⟩ ↦ OnePoint.coe_injective he ▸ hi, fun h ↦ ⟨_, h, rfl⟩⟩

@[simp] theorem top_not_mem_cut (a : Index α) : ∞ ∉ cut a :=
  OnePoint.infty_notMem_image_coe

/-- A cut separates any two distinct points. -/
theorem separate {x y : Domain α} (h : x ≠ y) :
    ∃ a, ¬(x ∈ cut a ↔ y ∈ cut a) := by
  induction x using OnePoint.rec <;> induction y using OnePoint.rec
  · exact (h rfl).elim
  · rename_i b
    exact ⟨b, by simp⟩
  · rename_i a
    exact ⟨a, by simp⟩
  rename_i a b
  rcases lt_or_gt_of_ne (OnePoint.coe_injective.ne_iff.mp h) with h | h
  · exact ⟨a, by simp [h.not_ge]⟩
  exact ⟨b, by simp [h.not_ge]⟩

/-- Separate a point from a finite set by a clopen set. -/
theorem avoid {D : Set (Domain α)} (hd : D.Finite) {x : Domain α} (hx : x ∉ D) :
    ∃ U, IsClopen U ∧ x ∈ U ∧ Disjoint U D := by
  have one (y : D) : ∃ V, IsClopen V ∧ x ∈ V ∧ y.val ∉ V := by
    obtain ⟨a, ha⟩ := separate (show x ≠ y.val from fun h ↦ hx (h.symm ▸ y.property))
    by_cases ht : x ∈ cut a
    · exact ⟨cut a, clopen_initial a, ht, fun he ↦ ha (iff_of_true ht he)⟩
    exact ⟨(cut a)ᶜ, (clopen_initial a).compl, ht, fun he ↦ ha (iff_of_false ht he)⟩
  choose V hv hm hn using one
  have : Finite D := hd
  exact ⟨⋂ y, V y, isClopen_iInter_of_finite hv, mem_iInter.mpr hm, disjoint_left.mpr fun x hu hd ↦
    hn ⟨x, hd⟩ (mem_iInter.mp hu _)⟩

/-- Interpolate a finite set in the closed ordinal with arbitrary target. -/
theorem interpolate {G : Type} [TopologicalSpace G] {D : Set (Domain α)} (hd : D.Finite)
    (v : Domain α → G) : ∃ f : Space α G, EqOn f.toFun v D := by
  classical
  induction D, hd using Set.Finite.induction_on with
  | empty => exact ⟨⟨ContinuousMap.const _ (v ∞)⟩, fun _ hx ↦ hx.elim⟩
  | @insert x D hx hd ih =>
    obtain ⟨f, hf⟩ := ih
    obtain ⟨U, hu, hx, hs⟩ := avoid hd hx
    let h := U.piecewise (fun _ ↦ v x) f.toFun
    have hc : Continuous h := continuous_const.piecewise (by simp [hu.frontier_eq])
      f.toContinuousMap.continuous
    refine ⟨⟨⟨h, hc⟩⟩, ?_⟩
    intro y hy
    change h y = v y
    rcases hy with rfl | hy
    · exact piecewise_eq_of_mem _ _ _ hx
    exact (piecewise_eq_of_notMem _ _ _ (fun hm ↦ disjoint_left.mp hs hm hy)).trans (hf hy)

end TopologyByExample.OrdinalFunction
