/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.PartitionForcing.Different.Avoid
public import TopologyByExample.Forcing.PartitionForcing.Model
import TopologyByExample.Forcing.Examples.CohenAndRandomTheory
import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
import TopologyByExample.Forcing.Iteration.Continuum
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.ProperIteration.Continuum
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.SouslinExtension.Models
import TopologyByExample.Forcing.Universe.Borel
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Splitting
import TopologyByExample.Forcing.Boolean.Inclusion
import TopologyByExample.Forcing.ProperModels.Bounded
import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Boolean.Equality

/-!
# A model with `𝔡 = ℵ₁ < non(ℳ)` in which Cantor space has no partition into `ℵ₁` closed sets

Start with a model of GCH with a Souslin tree which codes a pair. Iterate with countable support
in `ω₂` steps the forcings which add a point outside a given family of closed sets, and at the
stages where the bookkeeping gives no family the forcing with wide trees. All iterands are proper
and bounding, and they preserve Souslin trees, so `𝔡 = ℵ₁` in the result. The wide trees make the
reals of cofinally many intermediate models meagre, so `non(ℳ) = ℵ₂`. A further extension by a
Souslin tree removes the uncountable `Q`-sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing ProperIteration TreePoset

namespace PartitionForcing.Different

variable {M : CTM.{u}} {b : ZFSet.{u}} (hb : b ∈ M.carrier)

/-- Over every poset, the iterand of the iteration `spec` is the forcing for the family given by
the bookkeeping. -/
theorem eval_eq_stagePoset {β : ZFSet.{u}} (hβ : β ∈ M.carrier) (P : ForcingPoset M.carrier)
    (ho : P.one = ∅) (Q : ForcedPosetData M P) (h₁ : Q.qP = (spec M hb).stageQP β P.P P.le)
    (h₂ : Q.qLe = (spec M hb).stageQle β P.P P.le)
    (h₃ : Q.qOne = (spec M hb).stageQone β P.P P.le) {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    Q.eval hK = stagePoset M P hK hb hβ := by
  refine ForcingPoset.ext_fields ?_ ?_ ?_
  · exact (Q.eval_P hK).trans (h₁ ▸ val_stageQP M P ho hK hb hβ)
  · exact (Q.eval_le hK).trans (h₂ ▸ val_stageQle M P ho hK hb hβ)
  · exact (Q.eval_one hK).trans (h₃ ▸ val_check (ho ▸ hK.one_mem) _)

/-- The iterands with thin trees are finitely decisive. -/
theorem supplies_thin_finitelyDecisive :
    Supplies (spec M hb) fun N Q ↦ FinitelyDecisive N.carrier Q := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  rw [eval_eq_stagePoset hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK]
  exact thinPoset_finitelyDecisive _ _

/-- The iterands with thin trees satisfy the isomorphism condition. -/
theorem supplies_thin_isPicIn : Supplies (spec M hb) fun N Q ↦ IsPicIn N.carrier Q := by
  intro β hβ P ho Q h₁ h₂ h₃ K hK
  rw [eval_eq_stagePoset hb (trans aleph2In_mem hβ) P ho Q h₁ h₂ h₃ hK]
  exact isPicIn_of_finSeqs (thinPoset_finitelyDecisive _ _).isProper
    fun T hT _ hx ↦ rndBinSeqs_subset_finSeqs ((thinPoset_mem.mp hT).subset hx)

/-- The stages at which the bookkeeping gives a nonempty set. -/
noncomputable def busy (M : CTM.{u}) (b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun β ↦ ∃ y ∈ ran b, ZFSet.pair β y ∈ b ∧ ∃ z ∈ y, z = z) (aleph2In M.carrier)

include hb in
/-- The set of busy stages belongs to the model. -/
theorem busy_mem : busy M b ∈ M.carrier := by
  have hr := ran_mem hb
  exact sep_mem_of_definable (by zfdef) aleph2In_mem

/-- A stage is busy if the bookkeeping gives a nonempty set. -/
theorem mem_busy {β : ZFSet.{u}} : β ∈ busy M b ↔ β ∈ aleph2In M.carrier ∧ entry b β ≠ ∅ := by
  rw [busy, ZFSet.mem_sep, ne_eq, ZFSet.eq_empty]
  push Not
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨y, -, hy, z, hz, -⟩
    exact ⟨z, mem_entry.mpr ⟨y, hy, hz⟩⟩
  · rintro ⟨z, hz⟩
    obtain ⟨y, hy, hz⟩ := mem_entry.mp hz
    exact ⟨y, mem_ran.mpr ⟨β, hy⟩, hy, z, hz, rfl⟩

/-- **The mixed iteration.** It uses thin trees at the busy stages and wide trees at the others. -/
noncomputable def mixed : CSIterSpec M (aleph2In M.carrier) :=
  mix (spec M hb) (wideSpec M aleph2In_mem isOrdinal_aleph2In) (busy_mem hb)

/-- All iterands of the mixed iteration satisfy the isomorphism condition. -/
theorem allPic_mixed : AllPic (mixed hb) :=
  allPic_mix _ (supplies_thin_isPicIn hb) (supplies_wide_isPicIn M _ _)

/-- A property of both iterands holds at all stages of the mixed iteration. -/
theorem mixed_stage {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : Supplies (spec M hb) Φ) (h' : Supplies (wideSpec M aleph2In_mem isOrdinal_aleph2In) Φ)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (mixed hb) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (mixed hb) hγ).eval hK) := by
  by_cases hs : γ ∈ busy M b
  exacts [mix_of_mem _ h hγ hs hK, mix_of_notMem _ h' hγ hs hK]

/-- The conditions of the mixed iteration are small. -/
theorem small_mixed (hCH : CHIn M.carrier) :
    (csIterPoset M (mixed hb) (ZFSet.mem_insert _ _)).P ⊆ Small M.carrier := by
  refine small_conditions_of_stage _ ((allPic_mixed hb).aleph2CC hCH) (fun γ P hcc hs ↦ ?_) _ _
  by_cases h : γ ∈ busy M b
  · simp only [mixed, mix, ite_eq_left h]
    exact fun _ ↦ small_niceName hcc hs
  · simp only [mixed, mix, ite_eq_right h]
    exact niceN_small hcc hs (checkN_mem base_mem) checkN_base_small.1 checkN_base_small.2

/-- **The mixed iteration.** Over a model of GCH, the last model has the same `ω₁` and satisfies
`𝔡 = ℵ₁ < non(ℳ)` and `2^ℵ₁ = 𝔠 = ℵ₂`, point-countable families of closed sets omit points, and all
Souslin trees of the ground model remain Souslin. -/
theorem mixed_spec (hGCH : GCHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (Small M.carrier) b)
    (hbs : ∀ x ∈ Small M.carrier, ∀ α ∈ aleph2In M.carrier, ∃ β ∈ aleph2In M.carrier,
      α ⊆ β ∧ ZFSet.pair β x ∈ b) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (mixed hb) (ZFSet.mem_insert _ _)) G) :
    aleph1In (M.extend _ hG).carrier = aleph1In M.carrier ∧
      (∀ T ∈ M.carrier, IsBinarySouslinTreeIn M.carrier T →
        IsBinarySouslinTreeIn (M.extend _ hG).carrier T) ∧
      Avoiding (M.extend _ hG).carrier ∧ ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      DominatingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hAll := allPic_mixed hb
  have hprop := hAll.proper
  have hcc := hAll.aleph2CC hCH
  have hPs := small_mixed hb hCH
  have hsub := subset_genericExtension _ hG.one_mem
  have h1 := proper_preserves_aleph1 M _ (hAll.isProper_stage (ZFSet.mem_insert _ _)) hG
  have hfd := supplies_thin_finitelyDecisive hb
  have hbd := bounding_iteration hprop (fun γ hγ K hK H hH ↦ mixed_stage hb
    (hfd.mono fun _ _ ↦ givesBounding_of_finitelyDecisive)
    (supplies_wide_givesBounding M _ _) hγ hK H hH) _ (ZFSet.mem_insert _ _) G hG
  have ha : Avoiding (M.extend _ hG).carrier := by
    refine avoiding_of_stages hb hprop hcc hPs (fun β hβ he K hK ↦ ?_) hbf hbs hG
    have hs : β ∈ busy M b := mem_busy.mpr ⟨hβ, he⟩
    refine eval_eq_stagePoset hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
    · exact (csIterStageQ_QP _ hβ).trans (by simp only [mixed, mix, ite_eq_left hs]; rfl)
    · exact (csIterStageQ_Qle _ hβ).trans (by simp only [mixed, mix, ite_eq_left hs]; rfl)
    · exact (csIterStageQ_Qone _ hβ).trans (by simp only [mixed, mix, ite_eq_left hs]; rfl)
  have h2 := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem ha.not_ch
  refine ⟨h1, fun T hT hTS ↦ ?_, ha, ⟨h2, hAll.continuum_le hCH hG⟩,
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      (powerset_aleph1_le hGCH hprop hcc hPs hG) h2,
    hbd.dominatingNumberEqAleph1In hsub hCH h1, hAll.not_meagreUniformity hCH hG fun α hα ↦ ?_⟩
  · refine souslin_iteration_of_step hprop (fun γ hγ K hK H hH hTK ↦ ?_) hT hTS _
      (ZFSet.mem_insert _ _) G hG
    exact mixed_stage hb (hfd.mono fun _ _ ↦ preservesSouslin_of_finitelyDecisive)
      (supplies_wide_preservesSouslin M _ _) hγ hK H hH T
      (subset_genericExtension _ hK.one_mem hT) hTK
  · obtain ⟨β, hβ, hαβ, hβb⟩ := hbs ∅ small_empty α hα
    refine ⟨β, hβ, hαβ, fun hβ K hK ↦
      mix_of_notMem _ (supplies_wide_makesMeagre M _ _) hβ (fun hs ↦ ?_) hK⟩
    exact (mem_busy.mp hs).2 (entry_eq (isFunction_of_isFunc hbf) hβb)

/-- A model with a pair of Souslin trees in which point-countable families of closed sets omit
points, with `𝔡 = ℵ₁ < non(ℳ)` and `𝔠 = 2^ℵ₁ = ℵ₂`. -/
theorem exists_ctm_avoiding_large_uniformity :
    ∃ N : CTM.{u}, SouslinPairIn N.carrier ∧ Avoiding N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ DominatingNumberEqAleph1In N.carrier ∧
      ¬ MeagreUniformityEqAleph1In N.carrier := by
  obtain ⟨M, hGCH, W, hW, hWT, hN⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨b, hb, hbf, hbs⟩ := exists_book hGCH
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (mixed hb) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨h1, hs, h⟩ := mixed_spec hb hGCH hbf hbs hG
  exact ⟨M.extend _ hG, hN _ (subset_genericExtension _ hG.one_mem) h1 (hs W hW hWT), h⟩

end PartitionForcing.Different

namespace UniverseProfile

/-- `𝔰 = 𝔟 = 𝔡 = cov(ℳ) = ℵ₁ < non(ℳ)` with `2^ℵ₁ = 𝔠`, there is a Souslin tree and no uncountable
`Q`-set, and Cantor space is not a union of `ℵ₁` disjoint nonempty closed sets. -/
theorem realised_noPartition_uniformity :
    (withTree false true false false false true false false).Realised.{u} := by
  obtain ⟨M, hT, ha, hc, hp, hd, hn⟩ := Different.exists_ctm_avoiding_large_uniformity.{u}
  have h0 := continuumEqAleph2In_implies_not_chIn hc
  have hb := dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hd
  have hs := dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In hd
  have hcov := dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hd
  have hB := not_borelIn_of_boundingNumberEqAleph1In hb
  obtain ⟨N, hN, hP⟩ := hT.exists_extension_noPartition M ha
  have hsN := hN.splitting.mpr hs
  have hbN := hN.bounding.mpr hb
  have hdN := hN.dominating.mpr hd
  have hcN := hN.covering.mpr hcov
  have hnN := mt hN.uniformity.mp hn
  have h0N := mt hN.ch.mp h0
  have hpN := hN.power.mpr hp
  have hBN := hN.not_borel hB
  refine ⟨N, Cell.holds ?_ hN.souslin hN.noQSet (tower hN.noQSet) rfl rfl rfl rfl⟩
  constructor <;> simp [withTree, *]

end UniverseProfile

end TopologyByExample.Forcing
