/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Profiles
public import TopologyByExample.Forcing.SubOstaszewski.Internal
import TopologyByExample.Forcing.JointProfiles.FiniteSupport
import TopologyByExample.Forcing.HechlerSouslin.Model
import TopologyByExample.Forcing.HechlerSouslin.Preserve
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.SubOstaszewski.Construct
import TopologyByExample.Forcing.TowerQSet.Splitting
import TopologyByExample.Forcing.TowerQSet.Step
import TopologyByExample.Forcing.OstaszewskiPreservation.SlimKeeps
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.HechlerSouslin.Model
import all TopologyByExample.Forcing.TowerQSet.Model

/-!
# A dense system with a `Q`-set and `𝔱 = ℵ₁ < 𝔰, 𝔟`, without Souslin trees

Over the constructible universe of a countable model with a dense system of neighbourhoods, iterate
Hechler forcing, the posets which avoid the ideals given by subsets of a fixed set of `ℵ₁` reals,
Laver-Prikry posets which keep a tower, and the ccc posets with countable traces which keep the
system. The first three kinds are `σ`-centred, so they also keep the system.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel Hechler

/-- **A dense system in the row with a `Q`-set, `𝔱 = ℵ₁ < 𝔰, 𝔟` and no Souslin tree.** The model
has the full profile of the row and `𝔠 = ℵ₂`. -/
theorem exists_ctm_denseSystem_tower_qSet :
    ∃ N : CTM.{u}, (UniverseProfile.withQSet false true true true true false false true).Holds
      N.carrier ∧ ContinuumEqAleph2In N.carrier ∧ ExistsDenseSystemIn N.carrier := by
  obtain ⟨M, -, hGCH, -, hD⟩ := exists_ctm_constructible.{u}
  obtain ⟨T, hT, hTd⟩ := existsDenseSystemIn_of_diamondIn hD
  have hCH := gchIn_implies_chIn hGCH
  obtain ⟨Ψ, hΨ, hΨi⟩ := exists_slimKeeps_formula.{u}
  obtain ⟨A₀, hA₀, hs₀⟩ := exists_eventuallySplits hCH
  obtain ⟨S, hS₀, hSt⟩ := chIn_implies_towerNumberEqAleph1In hCH
  obtain ⟨A, hA, hSA, hnar⟩ := Tower.exists_narrow hS₀ hSt
  obtain ⟨x, i, Y, hY⟩ := Avoid.exists_codes (N := M.carrier)
  obtain ⟨b, hb, hbf, hbook, hhit, hcof, hcofP, hsep⟩ := Tower.exists_tower_book M hGCH hCH hΨ
    (pair_mem hT omega_mem) (fun N R h ↦ ((hΨi N R _ T).mp h).1.refl) hA hY.B_mem
  obtain ⟨B, rfl⟩ : ∃ B : Book M, B.f = b := ⟨⟨b, hb, hbf⟩, rfl⟩
  have hκ := B.index_top
  let P := B.poset hκ
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M hb hbf _ hκ
  obtain ⟨G, hG, -⟩ := exists_generic M P P.one_mem_P
  let N := (M.extend P hG).carrier
  have hsN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hdense := isDenseIn_of_keeps (B := B) hT hTd.2.2.2 fun β hβ _ K hK hd ↦ by
    have hF := apply_mem_codomain hbf hβ
    rcases hbook β hβ with h | h | ⟨F₀, hF₀, h⟩ | h
    · exact (keeps_iff_noBad (B.index_lt hβ) hK).mpr ((hΨi _ _ _ _).mp (h K hK)).2
    · exact keeps_rel_of_isSigmaCentredIn hβ (h.stageGood M hb hbf hF) hK hd
    · exact keeps_rel_of_isSigmaCentredIn hβ (h.stageGood M hb hbf hY.B_mem hF₀ hF) hK hd
    · exact keeps_rel_of_isSigmaCentredIn hβ (h.stageGood M hb hbf hF) hK hd
  have hstage := Tower.narrow_iteration M hb hbf hA hnar fun β hβ ↦ by
    have hF := apply_mem_codomain hbf hβ
    rcases hbook β hβ with h | h
    · have h' K hK := ((hΨi _ _ _ _).mp (h K hK)).1
      exact ⟨Avoid.stageGood_of_always hb hbf (s := True) (p := ∅) hβ hF fun K hK ↦
        ⟨trivial, h' K hK⟩, fun K hK ↦ .inl (h' K hK).traces⟩
    refine ⟨?_, fun K hK ↦ .inr
      (Tower.robust_stage M hCH hb hbf hA hSA.increasing hY.B_mem hβ h hK)⟩
    rcases h with h | ⟨F₀, hF₀, h⟩ | h
    exacts [(h.stageGood M hb hbf hF).1, (h.stageGood M hb hbf hY.B_mem hF₀ hF).1,
      (h.stageGood M hb hbf hF).1]
  have ht := (hstage _ hκ G hG).towerNumberEqAleph1In hsN (ccc_aleph1In_eq M P hccc hG) hS₀ hSt hSA
  obtain ⟨hBn, hC⟩ :=
    HechlerSouslin.not_bounding_and_not_meagreCovering M hb hbf hA₀ hs₀ hcof hG
  have hS := Tower.not_splittingNumberEqAleph1In M hCH hb hbf hA (fun α hα K hK ↦ hstage α _ K hK)
    hcofP hG
  have hnCH : ¬ CHIn N := fun h ↦ hBn (chIn_implies_boundingNumberEqAleph1In h)
  have h2 : HasInjectionIn N (aleph2In N) (powersetIn N ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem) aleph1In_mem hnCH
  obtain ⟨h0, h1, -⟩ := ccc_aleph2_poset_cardinal_bounds M P hccc hasInjectionIn_fsDomain_aleph2
    hGCH hG
  have hc : ContinuumEqAleph2In N := ⟨h2, h0⟩
  have hQ := Avoid.existsQSetIn M B.mem B.func hY
    (fun N R h ↦ ((hΨi N R _ T).mp h).1.refl) hsep hG
  have hST := not_existsBinarySouslinTreeIn_of_slimKeeps hΨ hΨi hT hTd.2.2.1 hdense hhit hG
  exact ⟨M.extend P hG, (InvariantValues.of_large_bounding
    (iff_of_false Bool.false_ne_true hS) hBn hC).holds_withQSet hc hQ ht
      (iff_of_true rfl hST), hc, T, hsN hT,
    hTd.mono hsN (ccc_aleph1In_eq M P hccc hG) (hdense _ hκ G hG)⟩

end TopologyByExample.Forcing.SubOstaszewski
