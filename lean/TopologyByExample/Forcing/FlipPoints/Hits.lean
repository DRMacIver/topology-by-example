/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FlipPoints.Project
import TopologyByExample.Forcing.Iteration.NamedPoset

/-!
# The name of the free subset

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {Y R W : ZFSet.{u}}

/-- Name the set of ordinals where a condition in the filter has last
value related to the ordinal by the bit relation. -/
theorem exists_hits (hw : W ∈ M.carrier) (hy : Y ∈ M.carrier) (hn : IsName P.P Y)
    (hr : R ∈ M.carrier) (hrn : IsName P.P R) :
    ∃ A ∈ M.carrier, IsName P.P A ∧ ∀ J, IsGeneric P J →
      val J A ⊆ W ∧ ∀ δ ∈ W, δ ∈ val J A ↔ Hit (val J Y) (val J R) J δ := by
  have hφ := ((PureDelta0.subset.{u} 0 1).and (.ball 1 ((PureDelta0.mem 0 1).iff
    (.bex_pair_mem 3 ((PureDelta0.mem 0 7).and (PureDelta0.pair_mem 1 2 6)))))).toPureFormula
  let c : ℕ → ZFSet.{u} := envCons (check P.one W) (envCons Y (envCons R
    fun _ ↦ gDot P.P P.one))
  have hv {J} (hJ : IsGeneric P J) : val J ∘ c =
      envCons W (envCons (val J Y) (envCons (val J R) fun _ ↦ genericSet P J)) := by
    funext i
    match i with
    | 0 => exact val_check hJ.one_mem _
    | 1 | 2 => rfl
    | _ + 3 => exact val_gDot hJ.toIsFilter
  obtain ⟨A, hA, hAn, h⟩ := hφ.exists_name_of_forall P (c := c)
    (fun | 0 => check_mem P.one_mem hw | 1 => hy | 2 => hr | _ + 3 => gDot_mem P)
    (fun | 0 => isName_check P.one_mem_P _ | 1 => hn | 2 => hrn
         | _ + 3 => isName_gDot P.one_mem_P) fun J hJ ↦ by
      let T := fun δ ↦ ∃ y t, ZFSet.pair y t ∈ val J Y ∧ t ∈ genericSet P J ∧
        ZFSet.pair y δ ∈ val J R
      have hw' : W ∈ (M.extend _ hJ).carrier := subset_genericExtension _ hJ.one_mem hw
      have ht : Definable1 (M.extend _ hJ).carrier T := by
        have hY : val J Y ∈ (M.extend _ hJ).carrier := ⟨_, hy, hn, rfl⟩
        have hR : val J R ∈ (M.extend _ hJ).carrier := ⟨_, hr, hrn, rfl⟩
        have hF : genericSet P J ∈ (M.extend _ hJ).carrier :=
          genericSet_mem_genericExtension P hJ.toIsFilter
        exact (PureDelta0.bex_pair_mem 1 ((PureDelta0.mem 0 4).and
          (PureDelta0.pair_mem 1 2 5))).toDefinable1 [val J Y, genericSet P J, val J R]
            (by simp [hY, hF, hR])
      rw [hv hJ]
      refine ⟨_, sep_mem_of_definable ht hw', ZFSet.sep_subset, fun δ hδ ↦ ?_⟩
      exact ZFSet.mem_sep.trans (and_iff_right hδ)
  refine ⟨A, hA, hAn, fun J hJ ↦ ?_⟩
  have ha := h J hJ
  rw [hv hJ] at ha
  refine ⟨ha.1, fun δ hδ ↦ (ha.2 δ hδ).trans ?_⟩
  constructor
  · rintro ⟨y, t, hy, ht, h⟩
    exact ⟨y, t, hy, (mem_genericSet hJ.subset).mp ht, h⟩
  · rintro ⟨y, t, hy, ht, h⟩
    exact ⟨y, t, hy, (mem_genericSet hJ.subset).mpr ht, h⟩

end TopologyByExample.Forcing.FlipPoints
