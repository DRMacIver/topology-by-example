/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.SiteRetraction
public import TopologyByExample.Theorems.CoreCube.RowPattern
import TopologyByExample.Theorems.CoreBase.GridBaire
import TopologyByExample.Theorems.CoreBase.TimeCategory
import TopologyByExample.Theorems.CoreBase.TimeCuts
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.NormNum

/-!
# The final interval controls both cuts and category

If the sites are countable, some level of the final interval gives a cut.
This includes the case of a Lindelöf space. When the interval is absent
every puncture is connected. The same interval is the only possible source
of second category.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CoreCube

open CoreBase

/-- A real coordinate that separates the points above a threshold gives a
cut there if the marks and attachment sites are countable. -/
theorem SiteExtension.cut_of_interval {A : Design} {X : Type} [TopologicalSpace X]
    [PreconnectedSpace A.B] [PreconnectedSpace X] (L : SiteExtension A X)
    (hs : (L.sites univ).Countable) {τ : A.B → ℝ} (ht : Continuous τ)
    (a b : A.B) {c : ℝ} (ha : τ a ≤ c) (hb : c < τ b)
    (hi : InjOn τ (τ ⁻¹' Ioi c)) : HasCutPoint X := by
  have hn : ¬Ioo c (τ b) ⊆ τ '' L.sites univ := fun h ↦
    hb.not_ge (Cardinal.Real.Ioo_countable_iff.mp ((hs.image τ).mono h))
  obtain ⟨t, ⟨hct, htb⟩, hne⟩ := not_subset.mp hn
  have hat := ha.trans_lt hct
  obtain ⟨x, _, he⟩ := isPreconnected_univ.intermediate_value (mem_univ a) (mem_univ b)
    ht.continuousOn (show t ∈ Icc (τ a) (τ b) from ⟨hat.le, htb.le⟩)
  refine L.has_cut ⟨x, fun hx ↦ hne ⟨x, hx, he⟩, fun h ↦ ?_⟩
  have h₁ : a ∈ ({x}ᶜ : Set A.B) := fun e ↦ hat.ne ((congrArg τ e).trans he)
  have h₂ : b ∈ ({x}ᶜ : Set A.B) := fun e ↦ htb.ne' ((congrArg τ e).trans he)
  obtain ⟨y, hy, hey⟩ := h.intermediate_value h₁ h₂ ht.continuousOn
    (show t ∈ Icc (τ a) (τ b) from ⟨hat.le, htb.le⟩)
  exact hy (hi (show c < τ y from hct.trans_eq hey.symm)
    (show c < τ x from hct.trans_eq he.symm) (hey.trans he.symm))

variable {X F Z : Type} [TopologicalSpace X] [TopologicalSpace F] [TopologicalSpace Z]
  {v : F × Grid} {P C Q u : Bool} {M : GridMarks v P C Q}

namespace GridMarks

variable (L : SiteExtension (M.design u) X)

include L

theorem site_not_baire : ¬BaireSpace X :=
  fun h ↦ CoreBase.Space.not_baire (v := v) (P := P) (C := C) (Q := Q) (L.baire_iff.mp h)

theorem site_category : ¬IsMeagre (univ : Set X) ↔ Q = true := by
  rw [L.meagre_iff]
  exact CoreBase.Space.second_category_iff (v := v) (P := P) (C := C) (Q := Q)

theorem final_of_cut [ConnectedSpace (CoreBase.Space v P C Q)] (h : HasCutPoint X) :
    Q = true := by
  by_contra hn
  exact L.no_cut (CoreBase.Space.puncture (Bool.eq_false_iff.mpr hn)) h

open CoreBase.Space in
theorem site_cut [ConnectedSpace (CoreBase.Space v P C Q)] [PreconnectedSpace X]
    (hs : (L.sites univ).Countable) : HasCutPoint X ↔ Q = true := by
  refine ⟨final_of_cut L, fun hQ ↦ ?_⟩
  let a := CoreBase.Space.axis v C Q 0 (P := P) zero_allowed
  let b := CoreBase.Space.axis v C Q 4 (P := P) ⟨by norm_num, fun _ ↦ le_rfl⟩
  exact L.cut_of_interval hs continuous_time a b (c := 3)
    (show (0 : ℝ) ≤ 3 by norm_num) (show (3 : ℝ) < 4 by norm_num)
    (fun _ hx _ _ he ↦ whisker_unique hQ hx he)

end GridMarks

namespace TimeMarks

variable {E : TimeExtension Z} {N : TimeMarks E M} (L : SiteExtension (N.design u) X)

include L

theorem site_not_baire : ¬BaireSpace X :=
  fun h ↦ E.not_baire (v := v) (P := P) (C := C) (Q := Q) (L.baire_iff.mp h)

theorem site_category : ¬IsMeagre (univ : Set X) ↔ Q = true := by
  rw [L.meagre_iff]
  exact E.second_category_iff (v := v) (P := P) (C := C) (Q := Q)

theorem final_of_cut [ConnectedSpace (E.Space v P C Q)] (h : HasCutPoint X) :
    Q = true := by
  by_contra hn
  exact L.no_cut (E.puncture (Bool.eq_false_iff.mpr hn)) h

open CoreBase.Space in
theorem site_cut [ConnectedSpace (E.Space v P C Q)] [PreconnectedSpace X]
    (hs : (L.sites univ).Countable) : HasCutPoint X ↔ Q = true := by
  refine ⟨final_of_cut L, fun hQ ↦ ?_⟩
  let a := E.incl (axis v C Q 0 (P := P) zero_allowed)
  let b := E.incl (axis v C Q 4 (P := P) ⟨by norm_num, fun _ ↦ le_rfl⟩)
  exact L.cut_of_interval hs (continuous_time.comp E.continuous_proj) a b (c := 3)
    (show (0 : ℝ) ≤ 3 by norm_num) (show (3 : ℝ) < 4 by norm_num)
    (fun _ hx _ _ he ↦ E.whisker_unique hQ hx he)

end TimeMarks

end TopologyByExample.CoreCube
