/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.Values
public import TopologyByExample.Forcing.Miller.Spec
public import TopologyByExample.Forcing.PartitionForcing.Avoid
public import TopologyByExample.Forcing.PartitionPromise.Iterand
public import TopologyByExample.Forcing.ProperModels.Cohen
public import TopologyByExample.Forcing.RandomTrees.Frame
public import TopologyByExample.Forcing.Sacks.Spec
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.BorelConjecture.SmallBounding
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.PartitionTight.Sacks
import TopologyByExample.Forcing.PartitionTight.SacksRows
import TopologyByExample.Forcing.ProperModels.HechlerPoset
import TopologyByExample.Forcing.ProperModels.TreeReals
import TopologyByExample.Forcing.ProperPreservation.Model
import TopologyByExample.Forcing.RandomTrees.OddStages
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep
import TopologyByExample.Forcing.Universe.Splitting

/-!
# Ground models with the principle for directed ideals

We alternate the poset for all good ideals with five different forcings. The resulting
models satisfy `𝔠 = ℵ₂ < 2^ℵ₁` and the principle for directed ideals. Hechler forcing
gives `𝔟 = cov(ℳ) = ℵ₂`. The other four yield `non(ℳ) = ℵ₁` with the following values.

* Miller forcing: `cov(ℳ) = ℵ₁ < 𝔡`;
* Cohen forcing: `cov(ℳ) = ℵ₂`;
* Sacks forcing: `𝔡 = ℵ₁`, and the Cantor space has a partition into `ℵ₁` closed sets, also after
  adding random reals;
* the forcing with promises: `𝔡 = ℵ₁`, and there is no such partition.

The first theorem for each forcing concerns the last model of the iteration over any ground model,
and the second one says that there is such a model.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel ProperIteration ProperPreservation PartitionPromise RowHitting
  PartitionForcing

variable {M : CTM.{u}} {G : Set ZFSet.{u}}

/-- There is a ground model with a generic filter for the iteration. -/
private theorem exists_iteration (B : ∀ M : CTM.{u}, CSIterSpec M (aleph2In M.carrier)) :
    ∃ (M : CTM.{u}) (G : Set ZFSet.{u}), IsGround M.carrier true ∧
      IsGeneric (csIterPoset M (withIdeals (B M)) (ZFSet.mem_insert _ _)) G := by
  obtain ⟨M, hM⟩ := exists_isGround.{u} true
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (withIdeals (B M)) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  exact ⟨M, G, hM, hG⟩

/-! ### Hechler forcing -/

/-- Alternating with Hechler forcing gives a model of the principle for directed ideals
with `𝔟 = cov(ℳ) = 𝔠 = ℵ₂ < 2^ℵ₁`. -/
theorem exists_hechler_idealGround : ∃ W : CTM.{u}, IsIdealGround W.carrier ∧
    ¬ BoundingNumberEqAleph1In W.carrier ∧ ¬ MeagreCoveringEqAleph1In W.carrier := by
  obtain ⟨M, G, hM, hG⟩ := exists_iteration.{u} fun M ↦
    hechlerSpec M aleph2In_mem isOrdinal_aleph2In
  have hB := supplies_hechler_isPicIn M aleph2In_mem isOrdinal_aleph2In
  have h := allPic_withIdeals hB
  exact ⟨_, isIdealGround_withIdeals hM hB (supplies_hechler_addsReal M _ _) hG,
    h.not_bounding hM.ch hG (supplies_hechler_addsDominating M _ _).cofinally_right,
    h.not_meagreCovering hM.ch hG (supplies_hechler_addsCohen M _ _).cofinally_right⟩

assert_standard_axioms exists_hechler_idealGround

/-! ### Miller forcing -/

/-- **Miller forcing and the poset for all good ideals.** -/
theorem miller_withIdeals (hM : IsGround M.carrier true)
    (hG : IsGeneric (csIterPoset M (withIdeals (millerIterSpec M)) (ZFSet.mem_insert _ _)) G) :
    IsIdealGround (M.extend _ hG).carrier ∧
      InvariantValues (M.extend _ hG).carrier true false true false false false false := by
  have hB : Supplies (millerIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_miller.mono fun _ _ h ↦ h ▸ isPicIn_miller
  exact ⟨isIdealGround_withIdeals hM hB (supplies_miller.mono fun _ _ h ↦ h ▸ addsReal_miller _) hG,
    .of_miller (withIdeals_meagreUniformityEqAleph1In hM.ch
        (supplies_miller.mono fun _ _ h ↦ h ▸ rowPreserving_miller) hG)
      (withIdeals_meagreCoveringEqAleph1In hM.ch hB supplies_miller_hasLaverProperty hG)
      ((allPic_withIdeals hB).not_dominating hM.ch hG
        supplies_miller_addsUnbounded.cofinally_right)⟩

/-- There is a model of the principle for directed ideals with `𝔠 = ℵ₂ < 2^ℵ₁` and
`non(ℳ) = cov(ℳ) = ℵ₁ < 𝔡`. -/
theorem exists_miller_idealGround : ∃ W : CTM.{u}, IsIdealGround W.carrier ∧
    InvariantValues W.carrier true false true false false false false :=
  let ⟨M, _, hM, hG⟩ := exists_iteration fun M ↦ millerIterSpec M
  ⟨M.extend _ hG, miller_withIdeals hM hG⟩

/-! ### Cohen forcing -/

/-- **Cohen forcing and the poset for all good ideals.** -/
theorem cohen_withIdeals (hκ : aleph2In M.carrier ∈ M.carrier)
    (ho : ZFSet.IsOrdinal (aleph2In M.carrier)) (hM : IsGround M.carrier true)
    (hG : IsGeneric (csIterPoset M (withIdeals (cohenSpec M hκ ho)) (ZFSet.mem_insert _ _)) G) :
    IsIdealGround (M.extend _ hG).carrier ∧
      InvariantValues (M.extend _ hG).carrier true false true true false false false := by
  have hB := supplies_cohen_isPicIn M hκ ho
  have hn := withIdeals_meagreUniformityEqAleph1In hM.ch (supplies_cohen_rowPreserving M hκ ho) hG
  have hc := (allPic_withIdeals hB).not_meagreCovering hM.ch hG
    (supplies_cohen_addsCohen M hκ ho).cofinally_right
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hf := Bool.false_ne_true
  exact ⟨isIdealGround_withIdeals hM hB (supplies_cohen_addsReal M hκ ho) hG, .of_large
    (iff_of_true rfl (meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn))
    (iff_of_false hf (not_not_intro hb)) (iff_of_true rfl hc) (iff_of_false hf (not_not_intro hn))
    (mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hc)
    (not_borelIn_of_boundingNumberEqAleph1In hb)⟩

/-- There is a model of the principle for directed ideals with `𝔠 = ℵ₂ < 2^ℵ₁` and
`non(ℳ) = ℵ₁ < cov(ℳ)`. -/
theorem exists_cohen_idealGround : ∃ W : CTM.{u}, IsIdealGround W.carrier ∧
    InvariantValues W.carrier true false true true false false false :=
  let ⟨M, _, hM, hG⟩ := exists_iteration fun M ↦ cohenSpec M aleph2In_mem isOrdinal_aleph2In
  ⟨M.extend _ hG, cohen_withIdeals _ _ hM hG⟩

/-! ### Sacks forcing -/

/-- **Sacks forcing and the poset for all good ideals.** The partition of the Cantor space into `ℵ₁`
closed sets survives if we add random reals. -/
theorem sacks_withIdeals (hM : IsGround M.carrier true)
    (hG : IsGeneric (csIterPoset M (withIdeals (sacksIterSpec M)) (ZFSet.mem_insert _ _)) G) :
    IsIdealGround (M.extend _ hG).carrier ∧
      InvariantValues (M.extend _ hG).carrier true false false false false false true ∧
      ∀ (κ : ZFSet.{u}) (hκ : κ ∈ (M.extend _ hG).carrier) (hω : ZFSet.omega ⊆ κ)
        (H : Set ZFSet.{u}) (hH : IsGeneric (randomPoset (M.extend _ hG).carrier κ hκ hω) H),
          ClosedPartitionIn ((M.extend _ hG).extend _ hH).carrier := by
  have hB : Supplies (sacksIterSpec M) fun N Q ↦ IsPicIn N.carrier Q :=
    supplies_sacks.mono fun _ _ h ↦ h ▸ isPicIn_sacks
  obtain ⟨C, D, A, e, X, hL⟩ := PartitionQSet.exists_lines hM.ch
  have hBl : Supplies (sacksIterSpec M) fun N Q ↦
      PartitionTight.PreservesLines N.carrier Q C (PartitionTight.Index M.carrier) D X :=
    supplies_sacks.mono fun N _ hQ ↦ hQ ▸ PartitionTight.preservesLines_sacksPoset
      fun θ N' hN hX ↦ (hL.params N.carrier θ N' hN hX).2.2
  exact ⟨isIdealGround_withIdeals hM hB (supplies_sacks.mono fun _ _ h ↦ h ▸ addsReal_sacks _) hG,
    .of_sacks (withIdeals_meagreUniformityEqAleph1In hM.ch
        (supplies_sacks.mono fun _ _ h ↦ h ▸ PartitionTight.rowPreserving_sacks) hG)
      (withIdeals_closedPartitionIn hL hB hBl hG),
    fun _ hκ hω _ hH ↦ withIdeals_closedPartitionIn_random hL hB hBl hG hκ hω hH⟩

/-- There is a model of the principle for directed ideals with `𝔠 = ℵ₂ < 2^ℵ₁` and
`non(ℳ) = 𝔡 = ℵ₁` in which the Cantor space has a partition into `ℵ₁` closed sets, also after adding
random reals. -/
theorem exists_sacks_idealGround : ∃ W : CTM.{u}, IsIdealGround W.carrier ∧
    InvariantValues W.carrier true false false false false false true ∧
    ∀ (κ : ZFSet.{u}) (hκ : κ ∈ W.carrier) (hω : ZFSet.omega ⊆ κ) (H : Set ZFSet.{u})
      (hH : IsGeneric (randomPoset W.carrier κ hκ hω) H),
        ClosedPartitionIn (W.extend _ hH).carrier :=
  let ⟨M, _, hM, hG⟩ := exists_iteration fun M ↦ sacksIterSpec M
  ⟨M.extend _ hG, sacks_withIdeals hM hG⟩

/-! ### The forcing with promises -/

/-- **The forcing with promises and the poset for all good ideals.** -/
theorem promise_withIdeals (hκ : aleph2In M.carrier ∈ M.carrier)
    (ho : ZFSet.IsOrdinal (aleph2In M.carrier)) (hM : IsGround M.carrier true)
    (hG : IsGeneric (csIterPoset M (withIdeals (promiseSpec M hκ ho)) (ZFSet.mem_insert _ _)) G) :
    IsIdealGround (M.extend _ hG).carrier ∧
      InvariantValues (M.extend _ hG).carrier true false false false false false false ∧
      Avoiding (M.extend _ hG).carrier := by
  have hB := supplies_promise_isPicIn M hκ ho
  have hf := Bool.false_ne_true
  have hA := (promiseStages_alternate_odd hκ ho _).avoiding hM.ch (allPic_withIdeals hB) hG
  exact ⟨isIdealGround_withIdeals hM hB (supplies_promise_addsReal M hκ ho) hG, .of_dominating
    (withIdeals_dominatingNumberEqAleph1In hM.ch hB (supplies_promise_givesBounding M hκ ho) hG)
    (iff_of_false hf (not_not_intro (withIdeals_meagreUniformityEqAleph1In hM.ch
      (supplies_promise_rowPreserving M hκ ho) hG)))
    (iff_of_false hf (BoundedQSet.not_closedPartitionIn_of_avoiding hA)), hA⟩

/-- There is a model of the principle for directed ideals with `𝔠 = ℵ₂ < 2^ℵ₁` and
`non(ℳ) = 𝔡 = ℵ₁` in which the Cantor space has no partition into `ℵ₁` closed sets. The last
condition is the stronger property which is kept by random reals. -/
theorem exists_promise_idealGround : ∃ W : CTM.{u}, IsIdealGround W.carrier ∧
    InvariantValues W.carrier true false false false false false false ∧ Avoiding W.carrier :=
  let ⟨M, _, hM, hG⟩ := exists_iteration fun M ↦ promiseSpec M aleph2In_mem isOrdinal_aleph2In
  ⟨M.extend _ hG, promise_withIdeals _ _ hM hG⟩

assert_standard_axioms exists_miller_idealGround
assert_standard_axioms exists_cohen_idealGround
assert_standard_axioms exists_sacks_idealGround
assert_standard_axioms exists_promise_idealGround

end TopologyByExample.Forcing.RandomTrees
