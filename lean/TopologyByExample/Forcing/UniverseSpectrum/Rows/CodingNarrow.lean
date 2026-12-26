/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.UniverseSpectrum.Rows.CohenGround
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.RandomTreeIteration.Labels
import all TopologyByExample.Forcing.RandomTreeIteration.Model
import all TopologyByExample.Forcing.RandomTreeIteration.Runs
import all TopologyByExample.Forcing.RandomTreeIteration.QSet

/-!
# Narrow forcing among the coding stages

The sequence of Cohen reals retains long constant runs. This gives small
bounding and splitting, while the narrow stages raise uniformity.

This file adapts proofs by Claude (Anthropic's AI model) in
`Forcing.RandomTreeIteration.QSet`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile.Pattern

open TransitiveModel

/-- Coding over Cohen with small splitting but large uniformity. -/
theorem codes_narrow (sh : Bool) : (splitBD true true true).AfterCohen.{u} sh := by
  intro M₀ M d h
  obtain ⟨j, hj, hJ⟩ := h.join
  have hd := h.data
  have hW := h.index
  have hω := omega_mem (M := M₀.carrier)
  have hωω := prod_mem hω hω
  have hFc := h.countable hωω
    (hasInjectionIn_card_prod_self hω (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  have hI := prod_mem (h.sub hωω) hd.F
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨B, hRet, hB, hm⟩ := exists_nice_or_narrow M h.gch hd hW hI sh
  have hr := h.ready hI hRet
  have hTemp : B.TemperedAt d (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) d.F) := by
    intro β hβ _ K hK
    rcases hB β hβ K hK with ⟨c, hc, e, he, -, h⟩ | ⟨-, c, hc, h, -⟩
    · exact .inr (h.imp (fun h ↦ ⟨c, hc, e, he, h.1⟩) fun h ↦ hW ▸ h.2)
    · exact .inl ⟨c, hc, h⟩
  refine CodeAt.step (P := B.poset B.index_top) (h.codeAt hr hFc ?_)
  intro G hG
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ B.index_top) hG
  have hruns : HasRuns (M.extend _ hG).carrier d.l := hasRuns_of_catches (N₀ := M.carrier)
    fun k hk b hb ↦ by
      have hbM : b ∈ M.carrier :=
        TransitiveModel.trans (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)) hb
      have hc := Book.catchesLabelled_extend hd hW hj hJ (fun O hO ↦ ?_)
        (fun y hy k hk ↦ ?_) (h.sub hωω) hFc hTemp (runs_mem hd.W hd.l hbM) (starts_mem hk)
        (fun e he ↦ subset_of_mem_starts he) (hW ▸ spined_runs (N := M.carrier) (W := d.W))
        (hW ▸ h.escapes.catchesLabelled_runs hd hk hb) _ B.index_top G hG
      · rw [h1N, ← hW] at *
        exact hc.catches hr.zero_label hr.zero_finite
      · rw [h.finite, mem_finSubsetsIn_iff hω] at hO
        obtain ⟨hOω, hOf⟩ := hO
        obtain ⟨m, hm⟩ := (hOf.preimage (f := zfNat.{u})
          (fun _ _ _ _ h ↦ zfNat_injective h)).bddAbove
        refine ⟨zfNat (m + 1), zfNat_mem_omega _, fun i hi ↦ ?_⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hOω hi)
        exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le (hm hi))
      · rw [h.labels] at hy
        rw [h.finite, mem_finSubsetsIn_iff hω]
        refine ⟨fun i hi ↦ isOrdinal_omega.isTransitive _ hk (ZFSet.mem_sdiff.mp hi).1, ?_⟩
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
        refine ((Finset.range m).finite_toSet.image zfNat.{u}).subset fun i hi ↦ ?_
        have hi := (ZFSet.mem_sdiff.mp hi).1
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi)
        exact ⟨i, by simpa using zfNat_mem_iff.mp hi, rfl⟩
  have hlf : ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier)
      (cantorRealsIn (M.extend _ hG).carrier) d.l := by
    rw [h1N, ← hW]
    refine ⟨fun z hz ↦ ?_, hd.func.2⟩
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hd.func.1 hz)
    rw [h.points] at hy
    obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hMN hy, hyf⟩⟩
  refine ⟨iff_of_true rfl (hruns.splittingNumberEqAleph1In (hMN hd.l) hlf),
    hruns.boundingNumberEqAleph1In (hMN hd.l) hlf, iff_of_true rfl (hm G hG).1,
    fun hs T hT hST ↦ ?_⟩
  refine fsIter_sigmaCentred_preserves_binarySouslinTree M B.mem B.func
    (fun β hβ hg K hK ↦ ?_) B.index_top hG hT hST
  rcases hB β hβ K hK with ⟨c, hc, e, he, -, h⟩ | ⟨-, c, hc, h, hC⟩
  · obtain ⟨hL, hC⟩ := h.resolve_right fun h ↦ hs h.1
    have hcf := hL.colour
    rw [hW] at hcf hC
    exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc hcf hC
  · exact isSigmaCentredIn_of_colours (M := M.carrier) _ h1 hc h.func fun n _ A hA hAn ↦
      hC {ξ | ξ ∈ A} ((mem_finSubsetsIn_iff h1).mp hA).2 n hAn

end TopologyByExample.Forcing.UniverseProfile.Pattern
