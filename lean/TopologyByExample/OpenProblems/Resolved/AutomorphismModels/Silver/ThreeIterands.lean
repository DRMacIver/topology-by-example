/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Assembly
public import TopologyByExample.Forcing.ProperModels.LimitStages
import TopologyByExample.Forcing.PartitionPromise.SouslinFree
public import TopologyByExample.OpenProblems.Resolved.AutomorphismModels.Reaching.SilverCohen
import TopologyByExample.Forcing.MillerModels.IterationGrouping
import all TopologyByExample.Forcing.ProperIteration.Alternate
import all TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# Silver forcing with three other iterands

Let `T` be a reaching set of ordinals below `ω₂` whose complement is reaching. Consider the
countable support iteration of length `ω₂` which uses at a limit stage an iterand which adds a real
catching the partial functions copying it, for example Cohen or random forcing for one real, if the
stage belongs to `T`, and Silver forcing if it does not. At the other even stages and at the odd
stages it uses two further iterands, which only have to satisfy the isomorphism condition and to
preserve the rows used for escaping pairs. In the last model each automorphism of the subsets of
`ω` modulo finite sets is induced by a relation with finite rows.

* `silverMix`: the iteration.
* `automorphismsInducedIn_silverMix`: the theorem.
* `cofinally_silverMix_left`, `cofinally_silverMix_right`: the iterands at the limit stages occur
  cofinally.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TrivialInPowerRows

open TransitiveModel ProperIteration PartitionPromise MillerReflect TrivialGluing Silver
open LaverHitting.Successor (stage)

variable {M : CTM.{u}} {A A' B C : CSIterSpec M (aleph2In M.carrier)} {T : ZFSet.{u}}
  {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}

/-- The iterand at the stage `β` satisfies `Φ`, whatever forcing precedes it. -/
private def SuppliesAt (A : CSIterSpec M (aleph2In M.carrier)) (β : ZFSet.{u})
    (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) : Prop :=
  ∀ P : ForcingPoset M.carrier, P.one = ∅ → ∀ Q : ForcedPosetData M P,
    Q.qP = A.stageQP β P.P P.le → Q.qLe = A.stageQle β P.P P.le →
    Q.qOne = A.stageQone β P.P P.le → ∀ K (hK : IsGeneric P K), Φ (M.extend P hK) (Q.eval hK)

private theorem SuppliesAt.mix_left {β : ZFSet.{u}} (hT : T ∈ M.carrier) (h : SuppliesAt A β Φ)
    (hs : β ∈ T) : SuppliesAt (mix A B hT) β Φ := by
  intro P ho Q h₁ h₂ h₃
  simp only [mix, ite_eq_left hs] at h₁ h₂ h₃
  exact h P ho Q h₁ h₂ h₃

private theorem SuppliesAt.mix_right {β : ZFSet.{u}} (hT : T ∈ M.carrier) (h : SuppliesAt B β Φ)
    (hs : β ∉ T) : SuppliesAt (mix A B hT) β Φ := by
  intro P ho Q h₁ h₂ h₃
  simp only [mix, ite_eq_right hs] at h₁ h₂ h₃
  exact h P ho Q h₁ h₂ h₃

/-- What two iterands supply is supplied by their mixture. -/
theorem supplies_mix (hT : T ∈ M.carrier) (hA : Supplies A Φ) (hB : Supplies B Φ) :
    Supplies (mix A B hT) Φ := by
  intro β hβ
  by_cases hs : β ∈ T
  · exact SuppliesAt.mix_left hT (hA β hβ) hs
  · exact SuppliesAt.mix_right hT (hB β hβ) hs

/-- The iterand at a limit stage in `T`. -/
theorem limit_stage_of_mem (hT : T ∈ M.carrier) (h : Supplies A Φ) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (hβl : IsLimitOrdinal β) (hs : β ∈ T)
    {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M (alternate (limitMix (mix A A' hT) B) C)
      (ZFSet.mem_insert_of_mem _ hβ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (alternate (limitMix (mix A A' hT) B) C) hβ).eval hK) := by
  have hl : β ∈ limits (aleph2In M.carrier) := ZFSet.mem_sep.mpr ⟨hβ, hβl⟩
  have he := mem_evens_of_isLimitOrdinal hβ hβl
  have h1 := SuppliesAt.mix_left (A := A) (B := A') hT (h β hβ) hs
  have h2 : SuppliesAt (limitMix (mix A A' hT) B) β Φ := h1.mix_left (limits_mem A.κ_mem) hl
  have h3 : SuppliesAt (alternate (limitMix (mix A A' hT) B) C) β Φ :=
    h2.mix_left (evens_mem A.κ_mem) he
  exact h3 _ rfl _ (csIterStageQ_QP _ hβ) (csIterStageQ_Qle _ hβ) (csIterStageQ_Qone _ hβ) _ hK

/-- The iterand at a limit stage outside `T`. -/
theorem limit_stage_of_notMem (hT : T ∈ M.carrier) (h : Supplies A' Φ) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier) (hβl : IsLimitOrdinal β) (hs : β ∉ T)
    {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M (alternate (limitMix (mix A A' hT) B) C)
      (ZFSet.mem_insert_of_mem _ hβ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (alternate (limitMix (mix A A' hT) B) C) hβ).eval hK) := by
  have hl : β ∈ limits (aleph2In M.carrier) := ZFSet.mem_sep.mpr ⟨hβ, hβl⟩
  have he := mem_evens_of_isLimitOrdinal hβ hβl
  have h1 := SuppliesAt.mix_right (A := A) (B := A') hT (h β hβ) hs
  have h2 : SuppliesAt (limitMix (mix A A' hT) B) β Φ := h1.mix_left (limits_mem A.κ_mem) hl
  have h3 : SuppliesAt (alternate (limitMix (mix A A' hT) B) C) β Φ :=
    h2.mix_left (evens_mem A.κ_mem) he
  exact h3 _ rfl _ (csIterStageQ_QP _ hβ) (csIterStageQ_Qle _ hβ) (csIterStageQ_Qone _ hβ) _ hK

/-- Ordinals below `ω₂` of uncountable cofinality are limit ordinals. -/
theorem limit_of_countablyBounded {N : Set ZFSet.{u}} [TransitiveModel N] {ξ : ZFSet.{u}}
    (hN : M.carrier ⊆ N) (hξ : ξ ∈ aleph2In M.carrier) (hb : CountablyBounded N ξ) :
    IsLimitOrdinal ξ := by
  have := M.model
  exact isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hξ)
    (hN (TransitiveModel.trans aleph2In_mem hξ)) hb

/-- A reaching set contains arbitrarily large limit stages. -/
theorem exists_limit_of_reaching {U : ZFSet.{u}} (hU : letI := M.model
    Reaching M.carrier U) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) :
    ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ β ∈ U ∧ IsLimitOrdinal β := by
  have := M.model
  have hP : TrivialAutomorphisms.ClosureTest M.carrier (fun i y ↦ i ∈ y) :=
    ⟨by zfdef, fun x hx ↦ ⟨_, isLimitOrdinal_aleph2In.2.2 _ hx, ZFSet.mem_insert _ _,
      ZFSet.mem_insert _ _⟩, fun x _ y _ z hz hyz h ↦
        (isOrdinal_aleph2In.mem hz).isTransitive _ hyz h⟩
  obtain ⟨β, hβ, hβU, hαβ, hb, -⟩ := hU.exists_above hP hα
  exact ⟨β, hβ, (isOrdinal_aleph2In.mem hβ).isTransitive _ hαβ, hβU,
    limit_of_countablyBounded subset_rfl hβ hb⟩

/-- The iteration which uses at the limit stages the iterand of `A` in `T` and Silver forcing
outside `T`, at the other even stages the iterand of `B`, and at the odd stages the iterand of
`C`. -/
noncomputable abbrev silverMix (A B C : CSIterSpec M (aleph2In M.carrier)) (hT : T ∈ M.carrier) :
    CSIterSpec M (aleph2In M.carrier) :=
  alternate (limitMix (mix A (silverSpec M) hT) B) C

/-- A property which all four iterands have holds at each stage. -/
theorem silverMix_stage (hT : T ∈ M.carrier) (hA : Supplies A Φ) (hS : Supplies (silverSpec M) Φ)
    (hB : Supplies B Φ) (hC : Supplies C Φ) {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric (csIterPoset M (silverMix A B C hT)
      (ZFSet.mem_insert_of_mem _ hγ)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (silverMix A B C hT) hγ).eval hK) :=
  alternate_stage (supplies_limitMix (supplies_mix hT hA hS) hB) hC hγ hK

/-- The first iterand occurs cofinally. -/
theorem cofinally_silverMix_left (hT : T ∈ M.carrier) (hTr : letI := M.model
    Reaching M.carrier T) (h : Supplies A Φ) : Cofinally (silverMix A B C hT) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hs, he⟩ := exists_limit_of_reaching hTr hα
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦ limit_stage_of_mem hT h hβ he hs hK⟩

/-- Silver forcing occurs cofinally. -/
theorem cofinally_silverMix_right (hT : T ∈ M.carrier) (hTr : letI := M.model
    Reaching M.carrier (aleph2In M.carrier \ T)) (h : Supplies (silverSpec M) Φ) :
    Cofinally (silverMix A B C hT) Φ := by
  intro α hα
  obtain ⟨β, hβ, hαβ, hs, he⟩ := exists_limit_of_reaching hTr hα
  exact ⟨β, hβ, hαβ, fun hβ _ hK ↦
    limit_stage_of_notMem hT h hβ he (ZFSet.mem_sdiff.mp hs).2 hK⟩

/-- **Automorphisms in the last model of the iteration** which uses at the limit stages a catching
iterand in `T` and Silver forcing outside `T`, and at the other stages two further iterands. -/
theorem automorphismsInducedIn_silverMix (hCH : CHIn M.carrier) (hT : T ∈ M.carrier)
    (h1 : letI := M.model
      Reaching M.carrier T)
    (h2 : letI := M.model
      Reaching M.carrier (aleph2In M.carrier \ T))
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q)
    (hAk : Supplies A fun N Q ↦ KeepsEscape N.carrier Q) (hAs : Supplies A Catching)
    (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hBk : Supplies B fun N Q ↦ KeepsEscape N.carrier Q)
    (hC : Supplies C fun N Q ↦ IsPicIn N.carrier Q)
    (hCk : Supplies C fun N Q ↦ KeepsEscape N.carrier Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric (last (silverMix A B C hT)) G) :
    letI := (M.extend _ hG).model
    AutomorphismsInducedIn (M.extend _ hG).carrier := by
  have := M.model
  have := (M.extend _ hG).model
  have hMN : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hSk := (supplies_silver_rowPreserving (M := M)).mono fun _ _ h ↦ h.keepsEscape
  have hk := supplies_limitMix (Φ := fun N Q ↦ KeepsEscape N.carrier Q)
    (supplies_mix hT hAk hSk) hBk
  refine automorphismsInducedIn_of_silver
    (allPic_alternate (supplies_limitMix (Φ := fun N Q ↦ IsPicIn N.carrier Q)
      (supplies_mix hT hA supplies_silver_isPicIn) hB) hC) hCH
    (fun γ hγ K hK ↦ alternate_stage (Φ := fun N Q ↦ KeepsEscape N.carrier Q) hk hCk hγ hK)
    hG h2 h1
    (fun ξ hξ hξT hb ↦ limit_stage_of_notMem hT supplies_silver hξ
      (limit_of_countablyBounded hMN hξ hb) (ZFSet.mem_sdiff.mp hξT).2 _)
    fun ξ hξ hξT hb ↦ limit_stage_of_mem hT hAs hξ (limit_of_countablyBounded hMN hξ hb) hξT _

end TopologyByExample.Forcing.TrivialInPowerRows
