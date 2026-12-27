/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DeletedSquareBounds
public import TopologyByExample.Theorems.SeparationVariants
import Mathlib.Tactic.TypeStar

/-!
# The i-weight of a functionally Hausdorff space

Each continuous real function separates an open set of pairs in the
deleted square. Thus a small subcover gives a small separating family.
Size bounds are hereditary along continuous injections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{u}}

/-- A family of continuous real functions separating the points of the domain. -/
def SeparatesPoints (F : Set C(X, ℝ)) : Prop :=
  ∀ x y : X, x ≠ y → ∃ f ∈ F, f x ≠ f y

/-- The least infinite cardinal bounding the size of a separating family.
We use this invariant on functionally Hausdorff spaces. -/
def iWeight (X : Type u) [TopologicalSpace X] : Cardinal.{u} :=
  max ℵ₀ (sInf {κ | ∃ F : Set C(X, ℝ), #F ≤ κ ∧ SeparatesPoints F})

/-- Infinite floor for i-weight. -/
theorem aleph0_le_iWeight (X : Type u) [TopologicalSpace X] : ℵ₀ ≤ iWeight X :=
  le_max_left _ _

/-- Pulling back the continuous functions along an injection preserves separation. -/
theorem SeparatesPoints.precomp {F : Set C(Y, ℝ)} (h : SeparatesPoints F)
    {f : X → Y} (hf : Continuous f) (hi : Function.Injective f) :
    SeparatesPoints ((fun g : C(Y, ℝ) ↦ g.comp ⟨f, hf⟩) '' F) := by
  intro x y hn
  obtain ⟨g, hg, he⟩ := h (f x) (f y) (hi.ne hn)
  exact ⟨_, mem_image_of_mem _ hg, he⟩

/-- i-weight is realized by a separating family. -/
theorem iWeight_le_iff [FunctionallyHausdorffSpace X] (hk : ℵ₀ ≤ κ) :
    iWeight X ≤ κ ↔ ∃ F : Set C(X, ℝ), #F ≤ κ ∧ SeparatesPoints F := by
  let S := {k : Cardinal.{u} | ∃ F : Set C(X, ℝ), #F ≤ k ∧ SeparatesPoints F}
  constructor
  · intro h
    have hS : S.Nonempty := by
      refine ⟨#(C(X, ℝ)), univ, mk_set_le _, fun x y hn ↦ ?_⟩
      obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp inferInstance x y hn
      exact ⟨f, mem_univ _, hf⟩
    obtain ⟨F, hc, he⟩ := csInf_mem hS
    exact ⟨F, hc.trans ((le_max_right _ _).trans h), he⟩
  exact fun h ↦ max_le hk (csInf_le (OrderBot.bddBelow _) h)

/-- A separating family witnesses functional Hausdorffness. -/
theorem SeparatesPoints.functionallyHausdorff {F : Set C(X, ℝ)} (h : SeparatesPoints F) :
    FunctionallyHausdorffSpace X := by
  apply functionallyHausdorffSpace_iff_real.mpr
  intro x y hn
  obtain ⟨f, _, hne⟩ := h x y hn
  exact ⟨f, hne⟩

/-- A continuously injected space needs at most as many separators as its target. -/
theorem iWeight_le_of_injective [FunctionallyHausdorffSpace Y] {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) : iWeight X ≤ iWeight Y := by
  have hk := aleph0_le_iWeight Y
  obtain ⟨F, hc, he⟩ := (iWeight_le_iff hk).mp le_rfl
  have hg := he.precomp hf hi
  have := hg.functionallyHausdorff
  exact (iWeight_le_iff hk).mpr ⟨_, mk_image_le.trans hc, hg⟩

/-- Open sets of pairs separated by a single function cover the deleted square. -/
theorem iWeight_le_deletedSquare (X : Type u) [TopologicalSpace X] [FunctionallyHausdorffSpace X] :
    iWeight X ≤ lindelofDegree (↥((diagonal X)ᶜ)) := by
  let V (f : C(X, ℝ)) := {p : X × X | f p.1 ≠ f p.2}
  have ho (f) : IsOpen (V f) :=
    isOpen_ne_fun (f.continuous.comp continuous_fst) (f.continuous.comp continuous_snd)
  obtain ⟨S, hs, he⟩ := deletedSquare_select V ho fun p hp ↦
    functionallyHausdorffSpace_iff_real.mp inferInstance p.1 p.2 hp
  exact (iWeight_le_iff (aleph0_le_lindelofDegree _)).mpr
    ⟨S, hs, fun x y hn ↦ he (x, y) hn⟩

/-- Network weight bounds i-weight. -/
theorem iWeight_le_networkWeight (X : Type u) [TopologicalSpace X] [FunctionallyHausdorffSpace X] :
    iWeight X ≤ networkWeight X :=
  (iWeight_le_deletedSquare X).trans (deletedSquare_le_networkWeight X)

end TopologyByExample.Cardinals
