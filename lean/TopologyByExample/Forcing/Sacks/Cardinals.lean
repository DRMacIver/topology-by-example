/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import TopologyByExample.Forcing.Sacks.Spec
import TopologyByExample.Forcing.Combinatorics.TowerOfCH
import TopologyByExample.Forcing.Iteration.PowerBounds
import TopologyByExample.Forcing.PartitionForcing.Iterate
import TopologyByExample.Forcing.PartitionForcing.NullSets
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.ProperModels.Reals
import TopologyByExample.Forcing.Sacks.ThinTrees

/-!
# Cardinals in the iterated Sacks model

Let `M` be a countable transitive model of the generalised continuum hypothesis and `M[G]` its
extension by the countable support iteration of Sacks forcing of length `ω₂`. Then `𝔠 = 2^ℵ₁ = ℵ₂`
and `2^𝔠 < ℵ_ω` in `M[G]`, since each iterand adds a real.

The iteration has the slalom property: every function from `ω` to a set of `M` in `M[G]` is captured
by a slalom of `M` of any given width which tends to infinity. So over a model of the continuum
hypothesis `𝔡 = 𝔟 = 𝔰 = 𝔱 = cov(ℳ) = non(ℳ) = ℵ₁` in `M[G]`, and every Luzin set and every
Sierpiński set of `M` stays one in `M[G]`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration PartitionForcing

/-! ### Cardinal arithmetic -/

/-- Cardinal upper bounds in `M[G]` for `G` generic for `sacksIterPoset M` under `GCH`:
`𝒫^{M[G]}(ω₁) ↪ ω₂`, `𝒫^{M[G]}(ω) ↪ ω₂`, and `𝒫^{M[G]}(ω₂) ↪ ω₃`. -/
theorem sacksIter_cardinal_upper_bounds (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    let MG := (M.extend (sacksIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
    HasInjectionIn MG (powersetIn MG (aleph1In MG)) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG ZFSet.omega.{u}) (aleph2In MG) ∧
    HasInjectionIn MG (powersetIn MG (aleph2In MG)) (aleph3In MG) :=
  csIter_cardinal_upper_bounds _ (sacksIterPoset_hasAleph2CC M (gchIn_implies_chIn hGCH))
    (fun _ _ _ => rfl) (sacksIterPoset_isProper M) hGCH hG

/-- The continuum is at least `ℵ₂` in the iterated Sacks model: there is an injection of `ω₂` into
the power set of `ω`. -/
theorem sacksIter_aleph2_injects_powerset_omega (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    let MG := (M.extend (sacksIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
    HasInjectionIn MG (aleph2In MG) (powersetIn MG ZFSet.omega.{u}) :=
  (allPic_sacks.continuumEqAleph2In hCH hG
    (supplies_sacks.mono fun N _ h ↦ h ▸ addsReal_sacks N).cofinally).1

/-- **Cardinal Arithmetic of Iterated Sacks Forcing**: over `M ⊨ ZFC + GCH`, `M[G]` satisfies
`¬ CH`, `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, and `¬ (ℵ_ω ≤ 2^𝔠)`. -/
theorem sacksIter_cardinals (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    let MG := (M.extend (sacksIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
    ¬ CHIn MG ∧ ContinuumEqAleph2In MG ∧ PowerAleph1EqContinuumIn MG ∧
      ¬ PowerContinuumGeAlephOmegaIn MG := by
  let MG := (M.extend (sacksIterPoset M) hG).carrier
  have : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  obtain ⟨hPow1, hPowW, hPow2⟩ := sacksIter_cardinal_upper_bounds M hGCH hG
  have h2ToPowW := sacksIter_aleph2_injects_powerset_omega M hCH hG
  have hC2 : ContinuumEqAleph2In MG := ⟨h2ToPowW, hPowW⟩
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (powersetIn_mem aleph1In_mem) aleph2In_mem (powersetIn_mem omega_mem)
      hPow1 h2ToPowW
  have hNotPow : ¬ PowerContinuumGeAlephOmegaIn MG := fun hGe =>
    (isCardinalIn_alephOmegaIn (M := MG)).2 (aleph3In MG) (alephNatIn_mem_alephOmegaIn 3)
      (hasInjectionIn_trans alephOmegaIn_mem (powersetIn_mem (powersetIn_mem omega_mem))
        aleph3In_mem hGe (hasInjectionIn_trans (powersetIn_mem (powersetIn_mem omega_mem))
          (powersetIn_mem aleph2In_mem) aleph3In_mem
          (hasInjectionIn_powersetIn_of_hasInjectionIn (powersetIn_mem omega_mem)
            aleph2In_mem hPowW) hPow2))
  exact ⟨continuumEqAleph2In_implies_not_chIn hC2, hC2, hP1, hNotPow⟩

/-! ### The slalom property -/

/-- **The slalom property.** In the iterated Sacks model every function from `ω` to a set of the
ground model is captured by a slalom of the ground model of any given width which tends to
infinity. -/
theorem sacksIter_slalom (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    Slalom M.carrier (M.extend (sacksIterPoset M) hG).carrier :=
  slalom_iteration (S := sacksIterSpec M)
    (supplies_sacks.mono (Ψ := fun N Q ↦ FinitelyDecisive N.carrier Q)
      fun _ _ h ↦ h ▸ finitelyDecisive_sacksPoset).stage _ (ZFSet.mem_insert _ _) G hG

/-- The iterated Sacks model has the same `ω₁` as the ground model. -/
theorem sacksIter_aleph1In (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) :
    aleph1In (M.extend (sacksIterPoset M) hG).carrier = aleph1In M.carrier :=
  proper_preserves_aleph1 M _ (sacksIterPoset_isProper M) hG

/-- In the iterated Sacks model over a model of CH, `𝔡 = ℵ₁`. -/
theorem sacksIter_dominatingNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    DominatingNumberEqAleph1In (M.extend (sacksIterPoset M) hG).carrier :=
  Slalom.dominatingNumberEqAleph1In (subset_genericExtension _ hG.one_mem) hCH
    (sacksIter_aleph1In M hG) (sacksIter_slalom M hG)

/-- **`𝔟 = ℵ₁` in Iterated Sacks Forcing**. -/
theorem sacksIter_boundingNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    BoundingNumberEqAleph1In (M.extend (sacksIterPoset M) hG).carrier :=
  dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In
    (sacksIter_dominatingNumberEqAleph1In M hCH hG)

/-- **`𝔰 = ℵ₁` in Iterated Sacks Forcing**. -/
theorem sacksIter_splittingNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    SplittingNumberEqAleph1In (M.extend (sacksIterPoset M) hG).carrier :=
  dominatingNumberEqAleph1In_implies_splittingNumberEqAleph1In
    (sacksIter_dominatingNumberEqAleph1In M hCH hG)

/-- **`𝔱 = ℵ₁` in Iterated Sacks Forcing**. -/
theorem sacksIter_towerNumberEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    TowerNumberEqAleph1In (M.extend (sacksIterPoset M) hG).carrier :=
  boundingNumberEqAleph1In_implies_towerNumberEqAleph1In
    (sacksIter_boundingNumberEqAleph1In M hCH hG)

/-- **`cov(ℳ) = ℵ₁` in Iterated Sacks Forcing**. -/
theorem sacksIter_meagreCoveringEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    MeagreCoveringEqAleph1In (M.extend (sacksIterPoset M) hG).carrier :=
  dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In
    (sacksIter_dominatingNumberEqAleph1In M hCH hG)

/-- Each Luzin set of the ground model stays a Luzin set in the iterated Sacks model. -/
theorem sacksIter_preserves_luzinSet (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {L : ZFSet.{u}}
    (hLM : L ∈ M.carrier) (hLUnc : ¬ IsCountableIn M.carrier L)
    (hLSub : L ⊆ cantorRealsIn M.carrier)
    (hLLuz : ∀ T ∈ M.carrier, IsNowhereDenseTree T →
      IsCountableIn M.carrier (ZFSet.sep (fun x => InTreeBody x T) L)) :
    let MG := (M.extend (sacksIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
    L ∈ MG ∧ ¬ IsCountableIn MG L ∧ L ⊆ cantorRealsIn MG ∧
      ∀ T ∈ MG, IsNowhereDenseTree T →
        IsCountableIn MG (ZFSet.sep (fun x => InTreeBody x T) L) :=
  Slalom.preserves_luzinSet (W := (M.extend (sacksIterPoset M) hG).carrier)
    (subset_genericExtension _ hG.one_mem)
    (sacksIter_aleph1In M hG) (sacksIter_slalom M hG) hLM hLUnc hLSub hLLuz

/-- There is a Luzin set in the iterated Sacks model over a model of CH. -/
theorem sacksIter_existsLuzinSetIn (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    ExistsLuzinSetIn (M.extend (sacksIterPoset M) hG).carrier :=
  (sacksIter_slalom M hG).existsLuzinSetIn (subset_genericExtension _ hG.one_mem) hCH
    (sacksIter_aleph1In M hG)

/-- In the iterated Sacks model over a model of CH, `non(ℳ) = ℵ₁`. -/
theorem sacksIter_meagreUniformityEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    MeagreUniformityEqAleph1In (M.extend (sacksIterPoset M) hG).carrier :=
  existsLuzinSetIn_implies_meagreUniformityEqAleph1In (sacksIter_existsLuzinSetIn M hCH hG)

/-- Each Sierpiński set of the ground model stays a Sierpiński set in the iterated Sacks model. -/
theorem sacksIter_preserves_sierpinskiSet (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sacksIterPoset M) G) {S : ZFSet.{u}}
    (hSM : S ∈ M.carrier) (hSUnc : ¬ IsCountableIn M.carrier S)
    (hSSub : S ⊆ cantorRealsIn M.carrier)
    (hSSier : ∀ c ∈ M.carrier, IsNullCodeIn M.carrier c →
      IsCountableIn M.carrier (ZFSet.sep (fun x => InNullCode x c) S)) :
    let MG := (M.extend (sacksIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (sacksIterPoset M) hG).model
    S ∈ MG ∧ ¬ IsCountableIn MG S ∧ S ⊆ cantorRealsIn MG ∧
      ∀ c ∈ MG, IsNullCodeIn MG c →
        IsCountableIn MG (ZFSet.sep (fun x => InNullCode x c) S) :=
  Slalom.preserves_sierpinskiSet (W := (M.extend (sacksIterPoset M) hG).carrier)
    (subset_genericExtension _ hG.one_mem)
    (sacksIter_aleph1In M hG) (sacksIter_slalom M hG) hSM hSUnc hSSub hSSier

/-- There is a Sierpiński set in the iterated Sacks model over a model of CH. -/
theorem sacksIter_existsSierpinskiSetIn (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (sacksIterPoset M) G) :
    ExistsSierpinskiSetIn (M.extend (sacksIterPoset M) hG).carrier :=
  (sacksIter_slalom M hG).existsSierpinskiSetIn (subset_genericExtension _ hG.one_mem) hCH
    (sacksIter_aleph1In M hG)

end TopologyByExample.Forcing
