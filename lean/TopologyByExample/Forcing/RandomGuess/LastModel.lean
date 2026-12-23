/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Assembly
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.CreatureModel.Iteration
import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
import TopologyByExample.Forcing.RandomGuess.CodeBranch
import TopologyByExample.Forcing.RandomGuess.CodeQSet
import TopologyByExample.Forcing.RandomGuess.Uniformity
import TopologyByExample.Forcing.Universe.Splitting
import all TopologyByExample.Forcing.BoundedQSet.Tasks

/-!
# The last model of the iteration of coding posets

If the bookkeeping takes all small values arbitrarily late, then all sets of countable ordinals in
the last model are coded at some stage. So the points of the stages of the ground model give an
uncountable `Q`-set. The good submodels show that `non(ℳ) = cov(ℳ) = ℵ₁`, and so `𝔟 = 𝔰 = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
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
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hs0 : ({∅} : ZFSet.{u}) ∈ M.carrier := singleton_mem (empty_mem M.carrier)
  have hp0 := prod_mem h1 hs0
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hsm {i} (hi : i ∈ aleph1In M.carrier) : i ∈ PartitionForcing.Small M.carrier :=
    ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hi)
  have hX : ZFSet.prod (ZFSet.sep (· ∈ Y) (aleph1In M.carrier)) {∅} ∈ (M.extend _ hG).carrier :=
    prod_mem (sep_mem_of_definable (by zfdef) (hsub h1)) (hsub hs0)
  have hinj : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) {∅})
      (aleph1In M.carrier) := by
    refine hasInjectionIn_trans hp0 (prod_mem h1 h1) h1 (hasInjectionIn_of_subset hp0 ?_)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
    intro z hz
    obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mp hx ▸
      omega_subset_alephNatIn 1 ZFSet.omega_zero⟩
  obtain ⟨E, hE, ⟨-, hE1⟩, α, hα, hEY⟩ := exists_taskName (hAll.aleph2CC hCH)
    (hT.small_conditions D.ground hb hCH) hG hp0 (fun z hz ↦ by
      obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
      exact PartitionForcing.small_pair (hsm hi)
        (ZFSet.mem_singleton.mp hx ▸ PartitionForcing.small_empty)) hinj hX
  have hEs : insert ∅ E ∈ PartitionForcing.Small M.carrier :=
    BoundedQSet.small_insert PartitionForcing.small_empty hE
  obtain ⟨β, hβ, hαβ, hbβ⟩ := hbs _ hEs α hα
  have hK := PartitionForcing.generic_upTo hG hβ
  let P := csIterPoset M (D.spec hb T) (ZFSet.mem_insert_of_mem _ hβ)
  let K := PartitionForcing.upTo (S := D.spec hb T) β G
  have hen : entry b β = insert ∅ E := entry_eq (isFunction_of_isFunc hbf) hbβ
  have hgK {p} : p ∈ genericSet P K ↔ p ∈ K := mem_genericSet hK.subset
  have hpair {p i : ZFSet.{u}} : ZFSet.pair p (ZFSet.pair i ∅) ≠ ∅ := fun h ↦ by
    have : ({p} : ZFSet.{u}) ∈ ZFSet.pair p (ZFSet.pair i ∅) := ZFSet.mem_pair.mpr (.inl rfl)
    exact ZFSet.notMem_empty _ (h ▸ this)
  have ht {i} (hi : i ∈ aleph1In M.carrier) :
      i ∈ target (aleph1In M.carrier) (entry b β) (genericSet P K) ↔ i ∈ Y := by
    refine (ZFSet.mem_sep.trans (and_iff_right hi)).trans ?_
    have := hEY β hβ hαβ (ZFSet.pair i ∅)
      (ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_singleton.mpr rfl⟩)
    rw [ZFSet.pair_mem_prod, ZFSet.mem_sep] at this
    simp only [ZFSet.mem_singleton, and_true, hi, true_and] at this
    rw [this, hen]
    exact exists_congr fun p ↦ and_congr hgK (ZFSet.mem_insert_iff.trans (or_iff_right hpair))
  obtain ⟨H, hH, hsubW⟩ := PartitionForcing.exists_step hG hβ
  have hev := eval_task D.ground hb (T := T) (isFunction_of_isFunc hbf) hβ hbβ
    (fun h ↦ ZFSet.notMem_empty _ (h ▸ ZFSet.mem_insert ∅ E))
    (fun h ↦ (ZFSet.mem_insert_iff.mp h).elim tag_ne_empty hE1) hK
  revert hH
  rw [hev]
  intro hH hsubW
  obtain ⟨B, hB, hs⟩ := exists_code_described D.ground _ _ _ (catching hb hT _ hK) hH
  exact ⟨B, hsubW hB, fun i hi ↦ (ht hi).symm.trans (hs i hi)⟩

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
  have h1 := PartitionForcing.iter_aleph1 hprop (ZFSet.mem_insert _ _) hG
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
