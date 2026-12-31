/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalCoin.Point
public import TopologyByExample.Forcing.HechlerSplitting.Shift
import TopologyByExample.Forcing.Iteration.CaptureFamilies
import TopologyByExample.Forcing.QSetIteration.Hit

/-!
# No small cover by meagre sets after cofinally many Cohen stages

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DiagonalQ.Coin

open TransitiveModel OrbitTree Book

variable {M : CTM.{u}} {c e : ZFSet.{u}}

local notation "κ" => aleph2In (CTM.carrier M)

/-- Every proposed cover by at most `ℵ₁` closed nowhere dense sets already
has its tree codes in a bounded stage. A later Cohen coordinate escapes them. -/
theorem covering (h : Labels M.carrier rndBinSeqs c e)
    (B : Book M) (good : ∀ β ∈ κ, B.Good β)
    (hc : ∀ α ∈ κ, ∃ β, ∃ hβ : β ∈ κ, α ∈ β ∧
      ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K →
        B.rel hβ K = order (aleph1In M.carrier) e)
    (G) (hg : IsGeneric (B.poset B.index_top) G) :
    ¬ MeagreCoveringEqAleph1In (M.extend _ hg).carrier := by
  rintro ⟨ℱ, hℱ, hi, hn, he⟩
  have hsub : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨α, hα, hA⟩ := fsIter_aleph1_subset_stage M B.mem B.func rndBinSeqs_mem
    (hasInjectionIn_trans rndBinSeqs_mem omega_mem aleph1In_mem isCountableIn_rndBinSeqs
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hg hℱ
    (fun T ht ↦ (mem_powersetIn (hsub rndBinSeqs_mem)).mpr ⟨trans hℱ ht, (hn T ht).1⟩) hi
  obtain ⟨β, hβ, hαβ, hR⟩ := hc α hα
  have hβ' := B.index_lt hβ
  have hβs := B.index_succ hβ
  have hK := res_generic B.index_top hβ' (B.index_subset hβ') hg
  have hL := res_generic B.index_top hβs (B.index_subset hβs) hg
  have hH := coord_isGenericSet hβ (good _ hβ) hL
  rw [res_res hβs hβ' (subset_insert_self _), hR _ hK] at hH
  have hN : M.carrier ⊆ (M.extend _ hK).carrier := subset_ext hβ' hK
  have hsub' : (M.extend _ hL).carrier ⊆ (M.extend _ hg).carrier :=
    extend_mono B.index_top hβs (B.index_subset hβs) hg hL
  have hHM := hsub' (coord_mem_ext hβs hL (ZFSet.mem_insert _ _))
  have hx := mem_cantorRealsIn.mpr
    ⟨point_mem (hsub h.decoding) hHM, point_func h hN hH⟩
  obtain ⟨T, ht, hT⟩ := he _ hx
  have hJ := res_generic B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα)) hg
  have ht' := stage_mono hβ' (B.index_lt hα) (B.subset_of_mem hβ' hαβ) hK hJ (hA T ht)
  exact escapes h hN hH ht' (hn T ht) hT

end TopologyByExample.Forcing.DiagonalQ.Coin
