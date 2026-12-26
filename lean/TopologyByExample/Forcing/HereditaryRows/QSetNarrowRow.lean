/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.Principle
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.RandomTreeIteration.Reals
import TopologyByExample.Forcing.RandomTreeIteration.Runs
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.HereditaryRows.CopyLabels
import TopologyByExample.Forcing.HereditaryRows.QSetStart
import TopologyByExample.Forcing.HereditaryRows.RuleFilters
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.QSetIteration.Model
import all TopologyByExample.Forcing.RandomTreeIteration.QSet

/-!
# A `Q`-set, a small bounding number and large covering numbers with free or bounded sets

Start from a model of the generalised continuum hypothesis, add `ℵ₁` Cohen reals, and iterate with
finite supports in `ω₂` steps. The stages use all posets of size `ℵ₁` with a linked colouring, all
Souslin trees, the posets of finite free sets of all thin relations on `ω₁`, and the poset of
sequences that avoid narrow sets. In the last model there are an uncountable `Q`-set and no Souslin
trees, `cov(ℳ)` and `non(ℳ)` are larger than `ℵ₁`, and for each relation on `ω₁` there is an
uncountable set which is free or all of whose finite subsets have upper bounds. All stages keep the
long constant runs of the Cohen reals, with labels, hence `𝔟 = 𝔰 = ℵ₁`.

* `exists_smallBounding_qset_freeOrBounded`: the profile together with the statement on free or
  bounded sets and `𝔠 = ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel Hechler FreePoset Narrow

/-- The copies of the poset of sequences that avoid narrow sets are preorders with countable
antichains. -/
private theorem isCountablePreorder_of_narrow {N : Set ZFSet.{u}} [TransitiveModel N]
    {L R e : ZFSet.{u}} (hCH : CHIn N) (hL : L ∈ N) (he : e ∈ N)
    (h : Narrow.IsCopy N ZFSet.omega FS L R (aleph1In N) e) :
    StageRule.IsCountablePreorder N R := by
  have hc : Companion N ∅ L R ∅ := .inr (.inr ⟨⟨fun hs ↦ ZFSet.notMem_empty _
    (hs.1.refl ∅ (omega_subset_aleph1In ZFSet.omega_zero)), fun h ↦ h.1 rfl⟩, e, he, h⟩)
  obtain ⟨h1, h2, h3⟩ := hc.preorder
  exact ⟨h1, h2, h3, fun _ hA hAW ↦ hc.countable_antichain hCH hL hA hAW⟩

/-- The iteration. Each stage keeps catching with labels, for the runs of the Cohen reals. -/
private theorem exists_iteration {M₀ M : CTM.{u}} {d : EscapeData.{u}} (h : CohenStart M₀ M d) :
    ∃ B : Book M, B.Ready d d.questions True ∧
      (∀ b ∈ M.carrier, ∀ k, B.KeptLabels d.Z d.F d.questions (runs d.W d.l b)
        (starts M.carrier k)) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G,
        ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
          ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
            FreeOrBoundedIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn h.gch
  have h1 := aleph1In_mem (M := M.carrier)
  have hd := h.data
  have hW := h.index
  obtain ⟨J, hJ, hJi⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
  have hL : levels J ∈ M.carrier := by
    refine pairSep_mem (((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and ((PureDelta0.ball 2
      (PureDelta0.mem_dom 0 1)).and (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3))))).toDefinable2
        (M := M.carrier) [rndBinSeqs, J] ?_).of_iff fun _ _ ↦ Iff.rfl) omega_mem omega_mem
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨rndBinSeqs_mem, hJ⟩
  obtain ⟨Φ, hΦ, hspec⟩ := Narrow.exists_property.{u}
  let r : StageRule.{u} := ⟨d, b3FinSubsetsIn M.carrier (aleph1In M.carrier), d.questions, True, Φ,
    ZFSet.pair ZFSet.omega (ZFSet.pair FS (levels J))⟩
  have hr : r.In M.carrier := ⟨hd, hW, b3FinSubsetsIn_mem h1, h.questions_mem,
    pair_mem omega_mem (pair_mem FS_mem hL)⟩
  obtain ⟨B, hB⟩ := StageRule.exists_book M h.gch hr hΦ fun B α hα K hK ↦ by
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    obtain ⟨R, hR, hRs, h⟩ := Narrow.exists_isCopy (B.chIn_stage hCH hα hK) (hMK hL)
    rw [B.aleph1_stage (B.index_lt hα) hK] at hRs h
    exact ⟨R, hR, hRs, (hspec _ _ _ _ (hMK hL)).mpr h⟩
  have hcopy {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K)
      (h : r.default (M.extend _ hK).carrier
        (FSBook.env (B.rel hα K) (aleph1In M.carrier) r.param)) :
      ∃ e ∈ (M.extend _ hK).carrier, Narrow.IsCopy (M.extend _ hK).carrier ZFSet.omega FS (levels J)
        (B.rel hα K) (aleph1In M.carrier) e :=
    (hspec (M.extend _ hK).carrier _ _ _ (subset_genericExtension _ hK.one_mem hL)).mp h
  have hgood := hB.good hr fun α hα K hK h ↦ by
    obtain ⟨e, he, h⟩ := hcopy hα hK h
    rw [← B.aleph1_stage (B.index_lt hα) hK] at h
    exact isCountablePreorder_of_narrow (B.chIn_stage hCH hα hK)
      (subset_genericExtension _ hK.one_mem hL) he h
  refine ⟨B, h.ready hB.returns, fun b hb k β hβ hgoodβ K hK ↦ ?_, fun G hG ↦ ?_⟩
  · have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have h1K := B.aleph1_stage (B.index_lt hβ) hK
    have hR : B.rel hβ K ∈ (M.extend _ hK).carrier :=
      fsEvalRel_mem_ext hMK (Book.name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
    obtain ⟨hrefl, -, htr⟩ :=
      (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) (Book.name_mem hβ)).mp hgoodβ.1 _ hK
    have hrun := hMK (runs_mem hd.W hd.l hb)
    have hsp : Spined (M.extend _ hK).carrier (aleph1In M.carrier)
        (ZFSet.prod ZFSet.omega ZFSet.omega) (runs d.W d.l b) (starts M.carrier k) := by
      rw [← hW]
      exact spined_runs.mono hMK
    rcases hB.cases hβ hK with ⟨c, hc, e, he, -, hL | hS⟩ | ⟨S, hS, e, he, hc⟩ | hN
    · obtain ⟨j, hj, hJ⟩ := h.join
      refine .inl fun hcat ↦ ?_
      rw [← hW] at hcat ⊢
      exact hL.1.keepsLabels (hd.mono hMK) (hW.trans h1K.symm) (hMK hj) hJ hR hc he
        (hW.symm ▸ hrefl) hcat
    · exact .inr (hW ▸ hS.2)
    · refine .inl fun hcat ↦ ?_
      rw [← h1K] at hcat hsp ⊢
      exact hc.keepsLabels hS hR he (hMK hd.Z) (hMK hd.F) (prod_mem omega_mem omega_mem)
        (h.isCountableIn_questions.in_larger_model hMK) (fun _ ↦ h.exists_bound)
        (fun y _ _ hk ↦ h.sdiff_mem hk y) (fun _ he ↦ subset_of_mem_starts he) hrun hsp hcat
    · obtain ⟨e, he, hN⟩ := hcopy hβ hK hN
      obtain ⟨c, hc, hcl, -⟩ := hN.exists_clustered (B.chIn_stage hCH hβ hK) (hMK hL) (hMK h1) he
      exact .inl fun hcat ↦ hcl.keepsLabels h1K.symm (hMK hd.Z) hrun hR hc (fun _ ↦ h.exists_bound)
        (fun y _ _ hk ↦ h.sdiff_mem hk y) hrefl htr hsp hcat
  · obtain ⟨h2, h3⟩ := Narrow.not_meagreUniformity_and_not_meagreCovering hCH hJ hJi hL
      (fun γ hγ ↦ by
        obtain ⟨α, hα, hγα, h⟩ := hB.late_default hr hγ
        exact ⟨α, hα, hγα, fun K hK ↦ hcopy hα hK (h K hK)⟩) hG
    exact ⟨h2, h3, hB.freeOrBoundedIn hr hgood hG⟩

/-- **An uncountable `Q`-set, small bounding and splitting numbers and a large covering number,
without Souslin trees and with free or bounded sets.** The numbers `𝔰` and `𝔟` are `ℵ₁`, the
numbers `𝔡`, `cov(ℳ)` and `non(ℳ)` are greater, `𝔠 = 2^ℵ₁ = ℵ₂`, and for each relation on `ω₁`
there is an uncountable set which is free or all of whose finite subsets have upper bounds. -/
theorem exists_smallBounding_qset_freeOrBounded :
    ∃ N : CTM.{u}, (withQSet true false true true true false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ FreeOrBoundedIn N.carrier := by
  obtain ⟨M₀, M, d, h⟩ := exists_cohenStart.{u}
  have hd := h.data
  have hW := h.index
  obtain ⟨B, hr, hkept, hlast⟩ := exists_iteration h
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1N := B.aleph1_stage B.index_top hG
  obtain ⟨hc, hp⟩ := hr.cardinals h.gch hG
  obtain ⟨hn, hcov, hF⟩ := hlast G hG
  have hT := hr.not_existsBinarySouslinTreeIn trivial h.isCountableIn_questions hG
  have hQ := h.existsQSetIn hr hG
  -- the Cohen reals still have long runs
  have hruns : HasRuns (M.extend _ hG).carrier d.l := hasRuns_of_catches (N₀ := M.carrier)
    fun k hk b hb ↦ by
      have hbM : b ∈ M.carrier :=
        TransitiveModel.trans (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)) hb
      have h2 := Book.catchesLabelled_extend_kept hd.Z hd.F (prod_mem omega_mem omega_mem)
        h.isCountableIn_questions (hkept b hbM k) (runs_mem hd.W hd.l hbM) (starts_mem hk)
        (fun e he ↦ subset_of_mem_starts he) (hW ▸ h.escapes.catchesLabelled_runs hd hk hb)
        _ B.index_top G hG
      rw [h1N, ← hW] at *
      exact h2.catches h.zero_label h.zero_finite
  have hlf : ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier)
      (cantorRealsIn (M.extend _ hG).carrier) d.l := by
    rw [h1N, ← hW]
    refine ⟨fun z hz ↦ ?_, hd.func.2⟩
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hd.func.1 hz)
    rw [h.points] at hy
    obtain ⟨hy, hyf⟩ := mem_cantorRealsIn.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hMN hy, hyf⟩⟩
  have hb := hruns.boundingNumberEqAleph1In (hMN hd.l) hlf
  have hs := hruns.splittingNumberEqAleph1In (hMN hd.l) hlf
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hdom := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hcov
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hdom
  refine ⟨_, holds_withQSet ?_ (iff_of_true rfl hT) hQ
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs), hc, hF⟩
  constructor <;> simp [withQSet, withTree, *]

end TopologyByExample.Forcing.UniverseProfile
