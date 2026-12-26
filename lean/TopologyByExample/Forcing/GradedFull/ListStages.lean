/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.WideRow
public import TopologyByExample.Forcing.GradedFull.LateFull
public import TopologyByExample.Forcing.GradedFull.SmallSpec
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.HitSystems.Generic
import all TopologyByExample.Forcing.GradedFull.Keep

/-!
# Iterations with posets which destroy Souslin trees

In the iteration theorem for systems which guess graded families, the submodels contain hits for
all neighbourhoods of all late points. So the system is full in the model of each stage. Hence the
poset of codes, which destroys all Souslin trees and keeps full systems, has guarded generic
conditions at all stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel ProperIteration PPointLimit BoundedQSet SubOstaszewski
open LaverHitting.Successor (stage)
open PartitionForcing hiding stagePoset
open PartitionForcing.SmallTrees

/-- **Hits give fullness.** If a submodel has hits for all late points, then the system is full. -/
theorem isFullIn_of_hits {V : Set ZFSet.{u}} [TransitiveModel V] {T B θ N L : ZFSet.{u}}
    (hm : Model V θ N) (hT : T ∈ N) (hl : ListFor V T B N L)
    (hh : Hits (graded V) (rows V) (rel V T) (hitSet V T B N (Model.height V N) L) N) :
    IsFullIn V T := by
  by_contra hno
  unfold IsFullIn at hno
  push Not at hno
  obtain ⟨Y, hY, hYs, -, hYu, hYl⟩ := hno
  have h1 := hm.aleph1 hT
  have hω := hm.omega_mem hT
  have hE : finSets V ∈ N := TreePoset.model_finSubsets_mem hm h1
  have hC : codes V ∈ N :=
    TreePoset.model_finSubsets_mem hm (ProperIteration.prod_mem_submodel hm h1 hω)
  have hH : IsTransitiveClass {z | z ∈ heredCardLtIn V θ} :=
    fun _ _ hu hv ↦ heredCardLtIn_isTransitive hm.mem hm.regular.1 _ hu hv
  obtain ⟨φ, hφ⟩ := def_bad.{u}
  let ρ := envOfList [T, aleph1In V, ZFSet.omega, codes V, finSets V]
  have hρ : ∀ i, ρ i ∈ N := envOfList_mem hm (by simp [hT, h1, hω, hE, hC]) hT
  have hr {Y : ZFSet.{u}} (hY : Y ∈ heredCardLtIn V θ) := hφ _ hH (envCons Y ρ) fun i ↦ by
    cases i with
    | zero => exact hY
    | succ i => exact hm.hered (hρ i)
  have hYH : Y ∈ heredCardLtIn V θ :=
    subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 hY (hm.hered hE) hYs
  obtain ⟨Y, hYN, h⟩ := elemSubmodel_witness hm.elem.2.2 hρ (φ := φ)
    ⟨Y, hYH, (hr hYH).mpr ⟨hYs, hYu, hYl⟩⟩
  obtain ⟨hYs, hYu, hYl⟩ := (hr (hm.hered hYN)).mp h
  obtain ⟨β, hβ, hl⟩ := hl
  refine hYl ⟨β, hβ, fun a ha hβa n hn ↦ ?_⟩
  obtain ⟨n', hn', hnear⟩ := hl a ha hβa n hn
  have hWm := ofFamily_meets (T := T) hYs hYu
  obtain ⟨u, hu, hnu⟩ := hh _ (ofFamily_mem hm hYN) hWm n' hn'
  obtain ⟨x, -, i, -, z, -, E, -, rfl⟩ := exists_tup (hWm.1 hu)
  exact ⟨E, mem_ofFamily hu, hnear x i z E hnu⟩

section Stages

variable {M : CTM.{u}} (D : Ground M.carrier) {b w : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- **The poset of codes has guarded generic conditions.** -/
theorem supplies_smallTree_keepsLists : Supplies (smallTreeSpec M) (KeepsLists D w) := by
  refine (supplies_smallTree M).mono fun W Q h h1 hsub T hT hTd θ N L _ _ _ _ _ hTN hl ↦ ?_
  rw [← h1, codedAt_aleph1] at h
  subst h
  intro hctx hP hle hpow hh
  have hf := isFullIn_of_hits hctx.model hTN hl hh
  exact oneStep_of_isFullIn totallyProper_codedPoset (hsub hT) (hTd.mono_full hsub h1 hf)
    (fun K hK ↦ isFullIn_codedPoset (hsub hT) (hTd.mono_full hsub h1 hf) hf hK) hctx hP hle hpow hh

/-- The iterands destroy the Souslin trees of extensions with the same `ω₁`. -/
theorem supplies_smallTree_destroys : Supplies (smallTreeSpec M) fun N Q ↦
    aleph1In N.carrier = aleph1In M.carrier → DestroysSouslinTrees N Q :=
  (supplies_smallTree M).mono fun N Q h h1 ↦ by
    rw [← h1, codedAt_aleph1] at h
    exact h ▸ destroysSouslinTrees_codedPoset

end Stages

end TopologyByExample.Forcing.GradedFull
