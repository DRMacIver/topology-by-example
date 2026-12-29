/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Stages
public import TopologyByExample.Forcing.RandomGuess.Assembly
import TopologyByExample.Forcing.RandomGuess.CodeQSet
import TopologyByExample.Forcing.RandomGuess.Uniformity
import TopologyByExample.Forcing.Universe.Splitting

/-!
# The last model of the iteration of coding posets

If the bookkeeping takes all small values arbitrarily late, then all sets of countable ordinals in
the last model are coded at some stage. So the points of the stages of the ground model give an
uncountable `Q`-set. The good submodels show that `non(ℳ) = cov(ℳ) = ℵ₁`, and so `𝔟 = 𝔰 = ℵ₁`.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open PartitionTight Encodable IsGround

/-- The coding theorem for the posets given by a bookkeeping function. -/
private theorem exists_code_described {V : Set ZFSet.{u}} [TransitiveModel V] {ι r : ZFSet.{u}}
    {U : ZFSet.{u} → Set ℕ} (h : IsGround V ι r U) {N : CTM.{u}} (hN : V ⊆ N.carrier)
    {c g : ZFSet.{u}} (hc : c ∈ N.carrier) (hg : g ∈ N.carrier) (hC : Catching V N.carrier U)
    {H : Set ZFSet.{u}} (hH : IsGeneric ((codeDescribed h).poset N.carrier hN hc hg) H) :
    ∃ B ∈ reals (N.extend _ hH).carrier, ∀ l ∈ aleph1In V, l ∈ target (aleph1In V) c g ↔
      ∀ n : ℕ, ∃ j ≥ n, encode (j, lab (ptX (U l)) j) ∈ B :=
  exists_code h hN (target_mem (hN aleph1In_mem) hc hg) hC hH

/-- The stages of a ground model, sets which merge the tests, and a parameter for the one-step
property of the coding posets. -/
structure CodingGround (M : CTM.{u}) where
  /-- The numbering of the sets of natural numbers. -/
  ι : ZFSet.{u}
  /-- The sequence of the codes of the stages. -/
  r : ZFSet.{u}
  /-- The codes of the stages. -/
  U : ZFSet.{u} → Set ℕ
  /-- The set which gives unions of tests. -/
  O : ZFSet.{u}
  /-- The set of indices which is used for merging. -/
  J : ZFSet.{u}
  /-- The parameter of the coding posets. -/
  p₀ : ZFSet.{u}
  ground : IsGround M.carrier ι r U
  O_mem : O ∈ M.carrier
  J_mem : J ∈ M.carrier
  p₀_mem : p₀ ∈ M.carrier
  merges : ∀ T ∈ systems M.carrier U, T.Merges O J
  step : CodeStep ground p₀

namespace CodingGround

variable {M : CTM.{u}} (D : CodingGround M) {b : ZFSet.{u}} (hb : b ∈ M.carrier)
  {T : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- The iterands of `T` can be used at the stages without a task. -/
abbrev Companion (T : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  IsCompanion M D.U D.O D.J D.p₀ T

/-- The iteration of the coding posets with another iterand. -/
noncomputable abbrev spec (T : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  withCodes D.ground hb T

/-- Verify a uniform requirement separately on coding tasks and on the companion iterand. -/
theorem supplies {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hT : Supplies T Φ)
    (hc : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) (Y : ZFSet.{u}) (hY : Y ∈ N.carrier),
      Φ N (codePoset D.ground hN hY)) : Supplies (D.spec hb T) Φ :=
  supplies_mix (tasks_mem hb) ((supplies_code D.ground hb).mono fun N _ ⟨hN, Y, hY, he⟩ ↦
    (congrArg (Φ N) he).mpr (hc N hN Y hY)) hT

variable {D} (hT : D.Companion T)

include hT

/-- There are good submodels at all stages. -/
theorem supplied {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hG : IsGeneric (csIterPoset M (D.spec hb T) hβ) G) :
    Supplied (M.extend _ hG).carrier (systems M.carrier D.U) :=
  IsCompanion.supplied D.ground hb hT D.O_mem D.J_mem D.p₀_mem D.merges D.step hβ hG

/-- All stages have the catching property. -/
theorem catching {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hG : IsGeneric (csIterPoset M (D.spec hb T) hβ) G) :
    Catching M.carrier (M.extend _ hG).carrier D.U :=
  catching_of_supplied (subset_genericExtension _ hG.one_mem) (supplied hb hT hβ hG)

/-- Check a property using catching only at coding tasks. -/
theorem atStages {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hΦ : Supplies T Φ)
    (hc : ∀ (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier) (Y : ZFSet.{u}) (hY : Y ∈ N.carrier),
      Catching M.carrier N.carrier D.U → Φ N (codePoset D.ground hN hY)) :
    AtStages (D.spec hb T) Φ := by
  have h : AtStages (D.spec hb T) fun N _ ↦ Catching M.carrier N.carrier D.U :=
    fun _ hγ _ hK ↦ catching hb hT (ZFSet.mem_insert_of_mem _ hγ) hK
  exact h.apply (D.supplies hb (hΦ.mono fun _ _ h _ ↦ h) hc)

/-- Souslin preservation for the mixed iteration. -/
theorem preservesSouslin (hS : Supplies T PreservesSouslin) :
    AtStages (D.spec hb T) PreservesSouslin :=
  atStages hb hT hS fun _ hN _ hY ↦ preservesSouslin_codePoset D.ground hN hY

/-- **Coding.** If the bookkeeping takes all small values arbitrarily late, then each set of
countable ordinals in the last model is coded by a set of natural numbers. -/
theorem codes (hCH : CHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G)
    {Y : ZFSet.{u}} (hY : Y ∈ (M.extend _ hG).carrier) :
    ∃ B ∈ reals (M.extend _ hG).carrier, ∀ l ∈ aleph1In M.carrier,
      l ∈ Y ↔ ∀ n : ℕ, ∃ j ≥ n, encode (j, lab (ptX (D.U l)) j) ∈ B := by
  have hAll := hT.allPic D.ground hb
  obtain ⟨c, hc, h0, hc1, α, hα, hcY⟩ := exists_targetCode (hAll.aleph2CC hCH)
    (hT.small_conditions D.ground hb hCH) hG hY
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs c hc α hα
  obtain rfl := entry_eq (isFunction_of_isFunc hbf) hbβ
  have hK := ProperIteration.generic_upTo hG hβ
  obtain ⟨H, hH, hsubW⟩ := ProperIteration.exists_step hG hβ
  have hev := eval_task D.ground hb (T := T) (isFunction_of_isFunc hbf) hβ hbβ
    (fun h ↦ ZFSet.notMem_empty _ (h ▸ h0)) hc1 hK
  revert hH
  rw [hev]
  intro hH hsubW
  obtain ⟨B, hB, hs⟩ := exists_code_described D.ground _ _ _ (catching hb hT _ hK) hH
  exact ⟨B, hsubW hB, fun i hi ↦ (hcY β hβ hαβ i hi).symm.trans (hs i hi)⟩

/-- If CH fails in the last model of the mixed iteration over a model of GCH, then this model has an
uncountable `Q`-set, `𝔰 = 𝔟 = cov(ℳ) = non(ℳ) = ℵ₁` and `2^ℵ₁ = 𝔠 = ℵ₂`. -/
theorem last_model (hGCH : GCHIn M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    (hG : IsGeneric (csIterPoset M (D.spec hb T) (ZFSet.mem_insert _ _)) G)
    (h : ¬CHIn (M.extend _ hG).carrier) :
    ExistsQSetIn (M.extend _ hG).carrier ∧ MeagreCoveringEqAleph1In (M.extend _ hG).carrier ∧
      MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier ∧
      ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      PowerAleph1EqContinuumIn (M.extend _ hG).carrier := by
  have hCH := gchIn_implies_chIn hGCH
  have hAll := hT.allPic D.ground hb
  have hprop := hAll.proper
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 := ProperIteration.iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
  have hs := supplied hb hT _ hG
  have hc := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (powersetIn_mem omega_mem)
    aleph1In_mem h
  have hn := meagreUniformityEqAleph1In D.ground hsub hs h1.symm
  exact ⟨D.ground.existsQSetIn hsub h1 fun Y hY ↦ codes hb hT hCH hbf hbs hG hY,
    meagreCoveringEqAleph1In D.ground hsub hs h1.symm, hn,
    meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn,
    meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn,
    ⟨hc, hAll.continuum_le hCH hG⟩, hasInjectionIn_trans (powersetIn_mem aleph1In_mem)
      aleph2In_mem (powersetIn_mem omega_mem) (powerset_aleph1_le hGCH hprop (hAll.aleph2CC hCH)
        (hT.small_conditions D.ground hb hCH) hG) hc⟩

end CodingGround

end TopologyByExample.Forcing.RandomGuess
