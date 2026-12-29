/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitSelection.Basic
import TopologyByExample.Forcing.HereditaryRows.FreeReduction
import TopologyByExample.Forcing.Poset.Inclusion

/-!
# Old factors in a larger model

The two models have the same first uncountable ordinal. The free parts are
absolute. The old promises may form a proper subfamily, but each is still
bounded and they are closed under finite unions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitProduct

open TransitiveModel

variable {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N] {R S e : ZFSet.{u}}

local notation "W" => aleph1In V
open FreePoset

theorem centred_up (h : V ⊆ N) (hw : aleph1In N = W)
    (hr : R ∈ V) (hp : Hechler.IsPre W R)
    (hc : ∀ P : ForcingPoset V, P.P = W → P.le = R → IsSigmaCentredIn V P) :
    Test N R := by
  let P : ForcingPoset V := ⟨W, R, ∅, aleph1In_mem, hr, empty_mem V, hp.zero, hp.sub, hp.refl,
    fun _ _ _ ↦ hp.trans _ _ _, hp.top⟩
  have hc' : IsSigmaCentredIn N (P.lift h) := by
    obtain ⟨C, hC, hcnt, hcent, hcov⟩ := hc P rfl rfl
    refine ⟨C, h hC, hcnt.in_larger_model h, fun A ha ↦ ?_, hcov⟩
    refine ⟨(hcent _ ha).1, fun F hf hs hfin ↦ ?_⟩
    obtain ⟨hf', -, hf''⟩ := (mem_finSubsetsIn (trans hC ha)).mp
      (finSubset_mem_ground (trans hC ha) hf hs hfin)
    exact (hcent _ ha).2 _ hf' hs hf''
  intro J Z hj hs hu hz hf
  exact centred (show (P.lift h).P = aleph1In N from hw.symm) rfl hc' hj hs hu hz hf

private theorem promises_up (h : V ⊆ N) (hw : aleph1In N = W)
    (hs : S ∈ V) : promises V S ⊆ promises N S := by
  intro F hf
  obtain ⟨hf', hsub, hfin⟩ := (mem_promises (boundedSets_mem hs)).mp hf
  refine (mem_promises (boundedSets_mem (h hs))).mpr ⟨h hf', fun A ha ↦ ?_, hfin⟩
  obtain ⟨hm, hs', hb⟩ := mem_boundedSets.mp (hsub ha)
  rw [mem_boundedSets, hw]
  refine ⟨h hm, hs', fun c hc hsc hf ↦ hb c ?_ hsc hf⟩
  exact (mem_finSubsetsIn hm).mp (finSubset_mem_ground hm hc hsc
    (isFiniteIn_of_finite hc hf)) |>.1

/-- The compatibility argument for an old presentation works whenever
its parameter is still thin. -/
theorem free_up (h : V ⊆ N) (hw : aleph1In N = W)
    (hs : S ∈ V) (ht : Thin N S) (he : e ∈ V)
    (hc : IsCopy (freeParts V S) (promises V S) R W e) : Test N R := by
  have ha : freeParts N S = freeParts V S := by
    unfold freeParts
    rw [hw, finSubsetsIn_eq_of_subset h aleph1In_mem]
  have hc' : IsCopy (freeParts N S) (promises V S) R (aleph1In N) e := by
    rwa [ha, hw]
  intro J Z hj hsub hu hz hf
  exact free ht (h he) hc' (h (promises_mem hs)) (promises_up h hw hs)
    (fun _ hp _ hq ↦ union_mem_finSubsetsIn (boundedSets_mem hs) hp hq) hj hsub hu hz hf

theorem select_up (h : V ⊆ N) (hw : aleph1In N = W) (L k x H : ZFSet.{u})
    (ha : k = zfNat 3 → Thin N x) : Test N (OrbitSelection.select V L k x H) := by
  rcases OrbitSelection.alternative V L k x H with hc | eq
  · rcases hc.classify with hs | ⟨hk, ht, _, he, hp⟩
    · exact centred_up h hw hc.1 hc.pre hs
    exact free_up h hw ht.mem (ha hk) he hp
  rw [eq, ← hw]
  intro J Z hj hs hu _ hf
  refine ⟨J, hj, fun _ a ↦ a, hu, fun _ _ hk _ ha ↦ ?_⟩
  refine (ha _ hk).mono fun i hi ↦ (ha _ hk).mono fun j hj' ↦ ?_
  exact ⟨_, apply_mem_codomain hf hi, ZFSet.pair_mem_prod.mpr
    ⟨apply_mem_codomain hf hi, apply_mem_codomain hf hi⟩,
    ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain hf hi, apply_mem_codomain hf hj'⟩⟩

end TopologyByExample.Forcing.OrbitProduct
