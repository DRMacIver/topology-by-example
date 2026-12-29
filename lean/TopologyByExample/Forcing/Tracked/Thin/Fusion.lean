/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Thin.Tasks
public import TopologyByExample.Forcing.ThinSets.Proper
import TopologyByExample.Forcing.TreePoset.Iso

/-!
# Meeting the neighbourhood requirements in a P-ideal fusion

Use the identity isomorphism in the paired fusion. The extra requirements
are indexed by the basic sets selected at the height of the submodel. The
terminal points decided for them all belong to that submodel.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Thin

open TransitiveModel ThinSets PPointLimit ProperIteration
open FarRelationRows (fst)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T : Space.{u}} {X I : ZFSet.{u}}
  {D q K θ A : ZFSet.{u}}

theorem exists_fused (S : IsPIdeal V X I) (hT : T.Internal V) (hD : D ∈ V)
    (hq : q ∈ S.poset.P) (hK : Model V θ K) (hqK : q ∈ K) (hl : S.poset.le ∈ K)
    (hA : A ∈ V) (hc : IsCountableIn V A) (hh : ∀ U ∈ A, CanMeet S T D K U) :
    ∃ r, S.poset.Le r q ∧ ∀ U ∈ A, ∃ s, S.poset.Le r s ∧
      ∃ x ∈ T.X, x ∈ K ∧ x ∈ U ∧ ZFSet.pair s x ∈ D := by
  have hKV := hK.elem.1
  have hX := hT.x_mem
  let G (z t _ : ZFSet.{u}) := z ∈ A → ∃ x ∈ T.X, x ∈ K ∧ x ∈ z ∧ ZFSet.pair t x ∈ D
  have hg : Definable3 V G := by unfold G; zfdef
  obtain ⟨h, H, hid⟩ := IsoPair.refl hK.mem hK.regular hK.large hK.elem
  have hj (s) (hs : s ∈ S.poset.P) (hsK : s ∈ K) : joined h s = fst s := by
    rw [joined, hid _ (components hK hs hsK).1]
    exact ZFSet.ext fun _ ↦ ZFSet.mem_union.trans ⟨fun h ↦ h.elim id id, .inl⟩
  have hW := union_mem hKV hA
  have hcnt := isCountableIn_union hKV hA hK.elem.2.1 hc
  have hw : K ⊆ K ∪ A := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  obtain ⟨a, ha, P, hP, h0, hle, -, hs, hk, ht⟩ :=
    S.pairedFusionWith H (hid _ (components hK hq hqK).2.2.1) hl hq hqK hW hw hw hcnt hg
      fun z _ s hsp hsK c hc hb ↦ by
        by_cases hz : z ∈ A
        · obtain ⟨t, htK, hts, hn, hy⟩ :=
            hh z hz s hsp hsK c hc (fun a ha haK ↦ hb a ha (hw haK))
          refine ⟨t, htK, c, hc, hts, hb, fun _ h ↦ h, ?_, fun _ ↦ hy⟩
          rwa [hj t hts.mem_left htK, hj s hsp hsK]
        exact ⟨s, hsK, c, hc, .refl hsp, hb, fun _ h ↦ h, fun _ h hn ↦ (hn h).elim,
          fun h ↦ (hz h).elim⟩
  obtain ⟨r, -, hr⟩ := S.exists_limit ha hW hcnt
  have hb (n) : S.poset.Le r (P n) := by
    have hy := S.promises_subset hK (hP n).1 (hP n).2
    refine hr _ (hP n).1 (fun _ h ↦ hs n (ZFSet.mem_union.mpr (.inl h)))
      (fun _ h ↦ hw (hy h)) fun z hz ↦ hk z (hw (hy hz)) ⟨n, fun m hm ↦ ?_⟩
    rw [hj _ (hP m).1 (hP m).2]
    exact (mem_conds (hP m).1).2.2 z ((S.le_iff.mp (hle n m hm)).2.2.2 hz)
  refine ⟨r, h0 ▸ hb 0, fun U hU ↦ ?_⟩
  obtain ⟨n, s, -, _, -, hns, -, hg⟩ := ht U (ZFSet.mem_union.mpr (.inr hU))
  exact ⟨s, (hb n).trans hns, hg hU⟩

end TopologyByExample.Forcing.Tracked.Thin
