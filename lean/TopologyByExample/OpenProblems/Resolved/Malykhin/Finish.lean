/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Stage
public import TopologyByExample.OpenProblems.Resolved.Malykhin.Applications

/-!
# Forcing the dichotomy

A single predicted stage rules out the putative obstruction, since
both tests on the generic set survive the rest of the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {M : CTM.{u}} {B : Book M} {raw α D C f : ZFSet.{u}} {G : Set ZFSet.{u}}

open Book IndependentSplitting

theorem at_top (h : Follows B raw) (hα : α ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset B.index_top) G)
    (hr : Ready (St hG (B.index_lt hα)) (aleph1In M.carrier) (B.rel hα (B.res G α)) D C f) :
    ∃ A, Defeats (St hG B.index_top) (aleph1In M.carrier) D C f A := by
  let F := fsFrame M.carrier
  have hs := B.index_succ hα
  have ht := B.index_top
  have hK := res_gen hG hs
  have hJ := res_gen hG ht
  obtain ⟨A, ha⟩ := at_stage h hα hG hr
  refine ⟨A, ha.preserve (ground_subset hG hs aleph1In_mem)
    (st_mono hG ht hs (B.index_subset hs)) ?_ ?_⟩
  · intro L hl hn
    have hh := F.narrow_tail ht (fun _ hi ↦ B.hasCCC hi) hG hα hs hK h.good hl hn
      (fun _ hβ ↦ h.robust _ hβ)
    change Tower.Narrow (M.extend _ hJ).carrier L (aleph1In M.carrier)
    revert hJ
    rw [Book.res_self ht hG]
    exact fun _ ↦ hh
  · intro E he T hT he' h0
    have hh := F.pairs_tail ht (fun _ hi ↦ B.hasCCC hi) hG hα hs hK h.good omega_mem
      isCountableIn_omega he hT he' h0 h.centred
    change EventuallyHits (M.extend _ hJ).carrier ZFSet.omega E T (aleph1In M.carrier)
    revert hJ
    rw [Book.res_self ht hG]
    exact fun _ ↦ hh

/-- The finite support extension satisfies the ideal dichotomy. -/
theorem exists_dichotomy (M : CTM.{u}) (hGCH : GCHIn M.carrier) (hD : DiamondStatIn M.carrier) :
    ∃ B : Book M, ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
      DichotomyIn (St hG B.index_top) := by
  obtain ⟨B, raw, h, hr⟩ := exists_prepared M hGCH hD
  refine ⟨B, fun G hG I hi D hd C hc f hf ho ↦ ?_⟩
  obtain ⟨α, hα, ha⟩ := hr G hG I hi D hd C hc f hf ho
  obtain ⟨A, hA⟩ := at_top h hα hG ha
  exact hA.impossible (fun ξ hξ ↦ ⟨_, succ_mem_aleph1 hξ, ZFSet.mem_insert _ _⟩) ho

end TopologyByExample.Forcing.Malykhin
