/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Tactic.Lemma
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.Examples.GchRegularBounds
public import TopologyByExample.Forcing.HigherSouslin.Cardinals
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.HigherSouslin.Souslin
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals

/-!
# A model of GCH with three Souslin trees

Three steps of forcing over the constructible universe give a countable transitive model of GCH
with normal binary `κ⁺`-Souslin trees for `κ = ℵ₁, ℵ₂, ℵ₃`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-!
## Part 4: Three-Step Iteration over `L` for Simultaneous `ℵ₂`, `ℵ₃`, `ℵ₄`-Souslin Trees + `GCH`

Starting from a countable transitive model `M₀` of `V = L` (which satisfies `GCH`), we perform
three successive forcing extensions:

1. `M₁ = M₀[G₃]` with `higherSouslinPoset M₀ ℵ₃^{M₀}` (adds `T₃`, preserves cardinals and `GCH`),
2. `M₂ = M₁[G₂]` with `higherSouslinPoset M₁ ℵ₂^{M₁}` (adds `T₂`, preserves cardinals, `GCH`, and
   preserves `T₃` since `|ℙ_{ℵ₂}| ≤ ℵ₃`),
3. `M₃ = M₂[G₁]` with `higherSouslinPoset M₂ ℵ₁^{M₂}` (adds `T₁`, preserves cardinals, `GCH`, and
   preserves both `T₃` and `T₂` since `|ℙ_{ℵ₁}| ≤ ℵ₂ ≤ ℵ₃`).
-/

section ThreeStepIteration

/-- Main Bucket B Consistency Theorem (CTM level): There exists a countable transitive model `M`
of `ZFC + GCH` containing normal binary `ℵ₂`-, `ℵ₃`-, and `ℵ₄`-Souslin trees simultaneously. -/
theorem exists_ctm_gch_higherSouslinTrees123 :
    ∃ M : CTM.{u}, GCHIn M.carrier ∧ ExistsHigherSouslinTrees123In M.carrier := by
  obtain ⟨M₀, _, hGCH₀, _, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  -- Step 1: Force `T₃` over `M₀` at `κ₃ = ℵ₃^{M₀}`.
  let κ₃ := alephNatIn M₀.carrier 3
  have hκ₃M : κ₃ ∈ M₀.carrier := alephNatIn_mem 3
  have hκ₂M : alephNatIn M₀.carrier 2 ∈ M₀.carrier := alephNatIn_mem 2
  have hκ₂Card : IsCardinalIn M₀.carrier (alephNatIn M₀.carrier 2) := isCardinalIn_alephNatIn 2
  have hWκ₂ : ZFSet.omega.{u} ⊆ alephNatIn M₀.carrier 2 := by
    have h01 : ZFSet.omega.{u} ∈ alephNatIn M₀.carrier 1 :=
      mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega
    have h12 : alephNatIn M₀.carrier 1 ∈ alephNatIn M₀.carrier 2 :=
      mem_cardSuccIn_of_isOrdinal (alephNatIn_mem 1) (isOrdinal_alephNatIn 1)
    exact (isOrdinal_alephNatIn 2).isTransitive _ ((isOrdinal_alephNatIn 2).isTransitive _ h12 h01)
  have ⟨hκ₃Reg, hWκ₃Lt⟩ := isRegularCardinalIn_cardSuccIn hκ₂M hκ₂Card hWκ₂
  let P₃ := higherSouslinPoset M₀.carrier hκ₃M hκ₃Reg.1 (hκ₃Reg.1.1.isTransitive _ hWκ₃Lt)
  obtain ⟨G₃, hG₃, _⟩ := exists_generic M₀ P₃ P₃.one_mem_P
  let M₁ := M₀.extend P₃ hG₃
  have : TransitiveModel M₁.carrier := M₁.model
  have hGCH₁ : GCHIn M₁.carrier :=
    higherSouslinPoset_preserves_gchIn M₀ hGCH₀ hκ₃M hκ₃Reg hWκ₃Lt hG₃
  have hAleph₁ : ∀ n, alephNatIn M₁.carrier n = alephNatIn M₀.carrier n :=
    higherSouslinPoset_preserves_alephNatIn M₀ hGCH₀ hκ₃M hκ₃Reg hWκ₃Lt hG₃
  let T₃ := genericHigherTree hκ₃M hκ₃Reg.1 (hκ₃Reg.1.1.isTransitive _ hWκ₃Lt) G₃
  have hT₃M₁ : T₃ ∈ M₁.carrier :=
    genericHigherTree_mem M₀ hκ₃M hκ₃Reg.1 (hκ₃Reg.1.1.isTransitive _ hWκ₃Lt) hG₃
  have hT₃_1 : IsHigherBinarySouslinTreeIn M₁.carrier (alephNatIn M₁.carrier 3) T₃ := by
    rw [hAleph₁ 3]
    exact higherSouslinPoset_generic_isSouslin M₀ hGCH₀ hκ₃M hκ₃Reg hWκ₃Lt hG₃
  -- Step 2: Force `T₂` over `M₁` at `κ₂ = ℵ₂^{M₁}`.
  let κ₂ := alephNatIn M₁.carrier 2
  have hκ₂M₁ : κ₂ ∈ M₁.carrier := alephNatIn_mem 2
  have hκ₁M₁ : alephNatIn M₁.carrier 1 ∈ M₁.carrier := alephNatIn_mem 1
  have hκ₁Card₁ : IsCardinalIn M₁.carrier (alephNatIn M₁.carrier 1) := isCardinalIn_alephNatIn 1
  have hWκ₁ : ZFSet.omega.{u} ⊆ alephNatIn M₁.carrier 1 :=
    (isOrdinal_alephNatIn 1).isTransitive _
      (mem_cardSuccIn_of_isOrdinal TransitiveModel.omega_mem isOrdinal_omega)
  have ⟨hκ₂Reg, hWκ₂Lt⟩ := isRegularCardinalIn_cardSuccIn hκ₁M₁ hκ₁Card₁ hWκ₁
  let P₂ := higherSouslinPoset M₁.carrier hκ₂M₁ hκ₂Reg.1 (hκ₂Reg.1.1.isTransitive _ hWκ₂Lt)
  obtain ⟨G₂, hG₂, _⟩ := exists_generic M₁ P₂ P₂.one_mem_P
  let M₂ := M₁.extend P₂ hG₂
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub₁₂ : M₁.carrier ⊆ M₂.carrier := subset_genericExtension P₂ hG₂.one_mem
  have hGCH₂ : GCHIn M₂.carrier :=
    higherSouslinPoset_preserves_gchIn M₁ hGCH₁ hκ₂M₁ hκ₂Reg hWκ₂Lt hG₂
  have hAleph₂ : ∀ n, alephNatIn M₂.carrier n = alephNatIn M₁.carrier n :=
    higherSouslinPoset_preserves_alephNatIn M₁ hGCH₁ hκ₂M₁ hκ₂Reg hWκ₂Lt hG₂
  let T₂ := genericHigherTree hκ₂M₁ hκ₂Reg.1 (hκ₂Reg.1.1.isTransitive _ hWκ₂Lt) G₂
  have hT₂M₂ : T₂ ∈ M₂.carrier :=
    genericHigherTree_mem M₁ hκ₂M₁ hκ₂Reg.1 (hκ₂Reg.1.1.isTransitive _ hWκ₂Lt) hG₂
  have hT₂_2 : IsHigherBinarySouslinTreeIn M₂.carrier (alephNatIn M₂.carrier 2) T₂ := by
    rw [hAleph₂ 2]
    exact higherSouslinPoset_generic_isSouslin M₁ hGCH₁ hκ₂M₁ hκ₂Reg hWκ₂Lt hG₂
  have hT₃_2 : IsHigherBinarySouslinTreeIn M₂.carrier (alephNatIn M₂.carrier 3) T₃ := by
    rw [hAleph₂ 3]
    have hP₂Size : HasInjectionIn M₁.carrier P₂.P (alephNatIn M₁.carrier 3) :=
      hasInjectionIn_higherSouslinPoset hGCH₁ hκ₂M₁ hκ₂Reg.1 (hκ₂Reg.1.1.isTransitive _ hWκ₂Lt)
    have hW₃ : ZFSet.omega.{u} ⊆ alephNatIn M₁.carrier 3 := by
      rw [hAleph₁ 3]; exact hκ₃Reg.1.1.isTransitive _ hWκ₃Lt
    exact small_poset_preserves_higherSouslinTree M₁ P₂ (alephNatIn_mem 3)
      (isCardinalIn_alephNatIn 3) hW₃ hP₂Size hG₂
      (higherSouslinPoset_preserves_cardSuccIn M₁ hGCH₁ hκ₂M₁ hκ₂Reg hWκ₂Lt hG₂
        (alephNatIn_mem 3) (isOrdinal_alephNatIn 3))
      hT₃M₁ hT₃_1
  -- Step 3: Force `T₁` over `M₂` at `κ₁ = ℵ₁^{M₂}`.
  let κ₁ := alephNatIn M₂.carrier 1
  have hκ₁M₂ : κ₁ ∈ M₂.carrier := alephNatIn_mem 1
  have ⟨hκ₁Reg, hWκ₁Lt⟩ := isRegularCardinalIn_cardSuccIn (M := M₂.carrier)
    TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0) (fun _ h => h)
  let P₁ := higherSouslinPoset M₂.carrier hκ₁M₂ hκ₁Reg.1 (hκ₁Reg.1.1.isTransitive _ hWκ₁Lt)
  obtain ⟨G₁, hG₁, _⟩ := exists_generic M₂ P₁ P₁.one_mem_P
  let M₃ := M₂.extend P₁ hG₁
  have : TransitiveModel M₃.carrier := M₃.model
  have hSub₂₃ : M₂.carrier ⊆ M₃.carrier := subset_genericExtension P₁ hG₁.one_mem
  have hGCH₃ : GCHIn M₃.carrier :=
    higherSouslinPoset_preserves_gchIn M₂ hGCH₂ hκ₁M₂ hκ₁Reg hWκ₁Lt hG₁
  have hAleph₃ : ∀ n, alephNatIn M₃.carrier n = alephNatIn M₂.carrier n :=
    higherSouslinPoset_preserves_alephNatIn M₂ hGCH₂ hκ₁M₂ hκ₁Reg hWκ₁Lt hG₁
  let T₁ := genericHigherTree hκ₁M₂ hκ₁Reg.1 (hκ₁Reg.1.1.isTransitive _ hWκ₁Lt) G₁
  have hT₁M₃ : T₁ ∈ M₃.carrier :=
    genericHigherTree_mem M₂ hκ₁M₂ hκ₁Reg.1 (hκ₁Reg.1.1.isTransitive _ hWκ₁Lt) hG₁
  have hT₁_3 : IsHigherBinarySouslinTreeIn M₃.carrier (alephNatIn M₃.carrier 1) T₁ := by
    rw [hAleph₃ 1]
    exact higherSouslinPoset_generic_isSouslin M₂ hGCH₂ hκ₁M₂ hκ₁Reg hWκ₁Lt hG₁
  have hP₁Size2 : HasInjectionIn M₂.carrier P₁.P (alephNatIn M₂.carrier 2) :=
    hasInjectionIn_higherSouslinPoset hGCH₂ hκ₁M₂ hκ₁Reg.1 (hκ₁Reg.1.1.isTransitive _ hWκ₁Lt)
  have hP₁Size3 : HasInjectionIn M₂.carrier P₁.P (alephNatIn M₂.carrier 3) :=
    hasInjectionIn_trans P₁.P_mem (alephNatIn_mem 2) (alephNatIn_mem 3) hP₁Size2
      (hasInjectionIn_of_subset (alephNatIn_mem 2)
        ((isOrdinal_alephNatIn 3).isTransitive _
          (mem_cardSuccIn_of_isOrdinal (alephNatIn_mem 2) (isOrdinal_alephNatIn 2))))
  have hW₂_2 : ZFSet.omega.{u} ⊆ alephNatIn M₂.carrier 2 := by
    rw [hAleph₂ 2]; exact hκ₂Reg.1.1.isTransitive _ hWκ₂Lt
  have hW₃_2 : ZFSet.omega.{u} ⊆ alephNatIn M₂.carrier 3 := by
    rw [hAleph₂ 3, hAleph₁ 3]; exact hκ₃Reg.1.1.isTransitive _ hWκ₃Lt
  have hT₂_3 : IsHigherBinarySouslinTreeIn M₃.carrier (alephNatIn M₃.carrier 2) T₂ := by
    rw [hAleph₃ 2]
    exact small_poset_preserves_higherSouslinTree M₂ P₁ (alephNatIn_mem 2)
      (isCardinalIn_alephNatIn 2) hW₂_2 hP₁Size2 hG₁
      (higherSouslinPoset_preserves_cardSuccIn M₂ hGCH₂ hκ₁M₂ hκ₁Reg hWκ₁Lt hG₁
        (alephNatIn_mem 2) (isOrdinal_alephNatIn 2))
      hT₂M₂ hT₂_2
  have hT₃_3 : IsHigherBinarySouslinTreeIn M₃.carrier (alephNatIn M₃.carrier 3) T₃ := by
    rw [hAleph₃ 3]
    exact small_poset_preserves_higherSouslinTree M₂ P₁ (alephNatIn_mem 3)
      (isCardinalIn_alephNatIn 3) hW₃_2 hP₁Size3 hG₁
      (higherSouslinPoset_preserves_cardSuccIn M₂ hGCH₂ hκ₁M₂ hκ₁Reg hWκ₁Lt hG₁
        (alephNatIn_mem 3) (isOrdinal_alephNatIn 3))
      (hSub₁₂ hT₃M₁) hT₃_2
  exact ⟨M₃, hGCH₃, ⟨T₁, hT₁M₃, hT₁_3⟩, ⟨T₂, hSub₂₃ hT₂M₂, hT₂_3⟩,
    ⟨T₃, hSub₂₃ (hSub₁₂ hT₃M₁), hT₃_3⟩⟩

/-- Main Bucket B Consistency Theorem (Closed Sentence Form): There exists a CTM satisfying both
`gchSentence` and `existsHigherSouslinTrees123Sentence`. -/
theorem exists_ctm_satisfies_gch_and_higherSouslinTrees123 :
    ∃ M : CTM.{u}, Satisfies M.carrier gchSentence ∧
      Satisfies M.carrier existsHigherSouslinTrees123Sentence := by
  obtain ⟨M, hGCH, hTrees⟩ := exists_ctm_gch_higherSouslinTrees123.{u}
  have : TransitiveModel M.carrier := M.model
  exact ⟨M, (satisfies_gchSentence_iff (M := M.carrier)).mpr hGCH,
    (satisfies_existsHigherSouslinTrees123Sentence_iff (M := M.carrier)).mpr hTrees⟩

end ThreeStepIteration

end TopologyByExample.Forcing
