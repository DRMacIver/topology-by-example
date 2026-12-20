/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Coordinate
public import TopologyByExample.Forcing.Miller.Real
public import TopologyByExample.Forcing.Iteration.SuccPairs

/-!
# Active Miller coordinates and finite prefixes of the generic real

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

attribute [local instance] millerTreeIteration

/-- Every member of a Miller generic contains each finite prefix of the generic real. -/
theorem miller_prefix_mem {N : Set ZFSet.{u}} [TransitiveModel N] {H : Set ZFSet.{u}}
    (hH : IsGeneric (millerPoset N) H) {T u : ZFSet.{u}} (ht : T ∈ H)
    (hu : u ∈ finSeqs ZFSet.omega) (hsub : u ⊆ val H (millerRealName N)) : u ∈ T := by
  obtain ⟨R, hr, r, hrr, hstem, hd⟩ := miller_exists_stem_dom hH (finSeqs_dom_mem_omega hu)
  have hR := mem_millerP.mp (hH.subset hr)
  have hdr := (isOrdinal_omega.mem (finSeqs_dom_mem_omega (hR.2.1 hrr))).isTransitive _ hd
  have hur : u ⊆ r := by
    intro z hz
    obtain ⟨k, i, rfl⟩ := (finSeqs_isFunction hu).1 _ hz
    obtain ⟨j, hj⟩ := mem_dom.mp (hdr (mem_dom.mpr ⟨_, hz⟩))
    have he := (isFunction_of_isFunc (isFunc_millerReal hH)).2 k i j
      (hsub hz) (hstem.subset_real hH hr hj)
    rwa [he]
  obtain ⟨W, -, hwt, hwr⟩ := hH.directed ht hr
  obtain ⟨hW, hT, hs⟩ := millerPoset_le_iff.mp hwt
  obtain ⟨w, hw⟩ := hW.exists_stem
  have hrw := hw.subset_of_tree_subset hR.2.1 (millerPoset_le_iff.mp hwr).2.2 hstem
  exact hT.prefix_mem (hs hw.1) hu (fun _ hx ↦ hrw (hur hx))

namespace MillerApprox.Site

variable (a : Site.{u}) {G : Set ZFSet.{u}}

/-- A full generic contains an active condition at the chosen coordinate. -/
theorem exists_active (hG : IsGeneric a.R G) : ∃ p ∈ G, a.α ∈ dom p := by
  let J := {p | p ∈ a.Q.P ∧ p ∈ G}
  have hJ : IsGeneric a.Q J := csIter_generic_restrict a.S a.hi a.top a.upper hG
  let t : CSIterSucc.Stage.{u} := ⟨a.M, a.κ, a.S, a.α, a.hα, a.hi, J, hJ⟩
  have hd : Definable1 a.M.carrier (fun p ↦ a.α ∈ dom p) :=
    (PureDelta0.mem_dom 0 1).toDefinablePred.spec a.hm
  obtain ⟨p, hp, ha, -⟩ := hJ.meets_definable_denseBelow hJ.one_mem hd fun q hq _ ↦ by
    obtain ⟨p, hp, ha, hl⟩ := t.active hq
    exact ⟨p, hp, hl, ha⟩
  exact ⟨p, hp.2, ha⟩

end MillerApprox.Site

end TopologyByExample.Forcing
