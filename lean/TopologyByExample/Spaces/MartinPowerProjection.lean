/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MartinPowerPlan
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# A countable separating projection

Select one distinguishing coordinate per pair of distinct points
in the countable union of the two dense sets. This also works for
a singleton product and for the empty index set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MartinPower

variable {X I : Type} [TopologicalSpace X]

open Classical in
/-- Restrict a tuple to the two complementary sets of indices. -/
noncomputable def split (A : Set I) : (I → X) ≃ₜ Total (A → X) (↥(Aᶜ : Set I)) X :=
  (Homeomorph.piCongrLeft (Y := fun _ ↦ X) (Equiv.Set.sumCompl A)).symm.trans
    Homeomorph.sumArrowHomeomorphProdArrow

theorem distinguish (Z : Set (I → X)) (hz : Z.Countable) :
    ∃ A : Set I, A.Countable ∧ InjOn (fun x : I → X ↦ (split A x).1) Z := by
  have : Countable Z := hz.to_subtype
  let P := {p : Z × Z // p.1 ≠ p.2}
  have h (p : P) : ∃ i, p.val.1.val i ≠ p.val.2.val i :=
    Function.ne_iff.mp fun h ↦ p.property (Subtype.ext h)
  choose i hi using h
  refine ⟨range i, countable_range i, fun x hx y hy he ↦ ?_⟩
  by_contra hn
  let p : P := ⟨(⟨x, hx⟩, ⟨y, hy⟩), fun h ↦ hn (congrArg Subtype.val h)⟩
  exact hi p (congrFun he (⟨i p, mem_range_self p⟩ : range i))

theorem transport {Y : Type} [TopologicalSpace Y] (f : X ≃ₜ Y)
    (D E : Set X) (g : Y ≃ₜ Y)
    (h : g '' range (fun a : D ↦ f a) = range (fun b : E ↦ f b)) :
    ∃ u : X ≃ₜ X, u '' D = E := by
  refine ⟨(f.trans g).trans f.symm, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    have hm : g (f a) ∈ g '' range (fun x : D ↦ f x) :=
      ⟨f a, ⟨⟨a, ha⟩, rfl⟩, rfl⟩
    rw [h] at hm
    obtain ⟨b, hb⟩ := hm
    have he : f.symm (g (f a)) = b := f.symm_apply_eq.mpr hb.symm
    exact he.symm ▸ b.property
  intro b hb
  have hm : f b ∈ range (fun x : E ↦ f x) := ⟨⟨b, hb⟩, rfl⟩
  rw [← h] at hm
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hm
  exact ⟨a, a.property, f.symm_apply_eq.mpr ha⟩

end TopologyByExample.MartinPower
