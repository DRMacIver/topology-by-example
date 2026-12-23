/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.DirectLimitClosure
public import TopologyByExample.Forcing.CaptureSchedule.Outcome
public import TopologyByExample.Forcing.CaptureSchedule.Realised
public import TopologyByExample.Forcing.CaptureSchedule.Early
public import TopologyByExample.Forcing.CaptureWideModels.Requests
public import TopologyByExample.Forcing.Capture.QStep
import TopologyByExample.Forcing.Universe.Partition
import TopologyByExample.Forcing.CreatureTower.Covering

/-!
# Cardinal-characteristic endpoints for wide `DirectSystem` iterations

We lift the endpoint proofs of `CaptureSchedule/{Early,Numbers,Outcome,Realised}.lean`
from `CaptureIteration.Plan` (`wide := false`) to any `ω₂`-length
`CaptureTheta.DirectSystem` of ccc forcing posets:

1. `appears_family_omega2`: every `ℵ₁`-sized family of subsets of a ground
   set `T` of size `≤ ℵ₁` in `M[G]` already lies inside a single earlier
   stage `M[G_γ]` (`γ ∈ ω₂`).
2. `not_bounding_omega2`: if every stage `γ ∈ ω₂` is followed by a dominating
   real over `M[G_γ]`, then `¬ BoundingNumberEqAleph1In M[G]`.
3. `not_splitting_omega2`: if every stage `γ ∈ ω₂` is followed by an infinite
   set `Y ⊆ ω` unsplit by `M[G_γ]`, then `¬ SplittingNumberEqAleph1In M[G]`.
4. `not_borel_omega2`: if every real `y : ω → ω` in `M[G]` is predicted and
   captured at some stage (via `Capture.Trace.capture`), then `¬ BorelIn M[G]`.
5. `qset_omega2`: if every `Y ⊆ aleph1In M` in `M[G]` is coded at some stage
   (via `CreatureQSet.Coding.qset`), then `ExistsQSetIn M[G]`.
6. `realised_qset_noTree_of_directSystem`: assembles all 13 properties of
   `2 Q S` (`withQSet false true true false true false false true`) directly
   via `UniverseProfile.realised_withQSet`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureTheta CaptureIteration CaptureIteration.Plan
open CapturePatterns CaptureEvents CaptureFormula CreatureQSet Capture

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {δ T A : ZFSet.{u}}

/-- Every `ℵ₁`-sized family of subsets of a ground set `T` of size `≤ ℵ₁` in
the `ω₂`-length `DirectSystem` extension `M[G]` lies in a single earlier
stage `M[G_γ]`. -/
theorem appears_family_omega2 (S : DirectSystem M δ)
    (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hT : T ∈ M.carrier) (hTsmall : HasInjectionIn M.carrier T (aleph1In M.carrier))
    (hA : A ∈ (M.extend S.poset hG).carrier) (hs : ∀ x ∈ A, x ⊆ T)
    (ha : HasInjectionIn (M.extend S.poset hG).carrier A (aleph1In (M.extend S.poset hG).carrier)) :
    ∃ γ, ∃ hγ : γ ∈ δ,
      ∀ x ∈ A, x ∈ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier := by
  rw [S.aleph1_of_omega2 hδ hccc hG] at ha
  have hg : M.carrier ⊆ (M.extend S.poset hG).carrier :=
    subset_genericExtension S.poset hG.one_mem
  obtain ⟨E, hE, hEsub, hh⟩ := sections (hg hT) (hg aleph1In_mem) hA hs ha
  have hp := size_product 1 aleph1In_mem hT
    (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h) hTsmall
  obtain ⟨γ, hγ, hEγ⟩ := S.subset_at_stage hδ hccc hG (prod_mem aleph1In_mem hT) hp hE hEsub
  have hsubγ : M.carrier ⊆ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier :=
    subset_genericExtension (S.stage γ hγ) (S.stage_generic γ hγ hG).one_mem
  refine ⟨γ, hγ, fun x hx ↦ ?_⟩
  obtain ⟨j, hj, h⟩ := hh x hx
  have hj' := hsubγ (TransitiveModel.trans aleph1In_mem hj)
  rw [h]
  exact sep_mem_of_definable (by zfdef) (hsubγ hT)

/-- If every stage `γ ∈ ω₂` is dominated by a real in `M[G]`, then `𝔟 > ℵ₁` in `M[G]`. -/
theorem not_bounding_omega2 (S : DirectSystem M δ)
    (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hdom : ∀ γ (hγ : γ ∈ δ),
      ∃ g ∈ omegaFunsIn (M.extend S.poset hG).carrier,
        ∀ x ∈ omegaFunsIn (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier,
          EventuallyLe x g) :
    ¬ BoundingNumberEqAleph1In (M.extend S.poset hG).carrier := by
  rintro ⟨A, hA, ha, hsub, hu⟩
  have hs : ∀ x ∈ A, x ⊆ speeds := fun _ h ↦ (mem_omegaFunsIn.mp (hsub h)).2.1
  obtain ⟨γ, hγ, hh⟩ := appears_family_omega2 S hδ hccc hG speeds_mem
    (small_countable speeds_mem speeds_countable) hA hs ha
  obtain ⟨g, hg, hd⟩ := hdom γ hγ
  obtain ⟨x, hx, hn⟩ := hu _ hg
  exact hn (hd x (mem_omegaFunsIn.mpr ⟨hh x hx, (mem_omegaFunsIn.mp (hsub hx)).2⟩))

/-- If every stage `γ ∈ ω₂` has an infinite `Y ⊆ ω` in `M[G]` left unsplit by
every element of `M[G_γ]`, then `𝔰 > ℵ₁` in `M[G]`. -/
theorem not_splitting_omega2 (S : DirectSystem M δ)
    (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hunsplit : ∀ γ (hγ : γ ∈ δ),
      ∃ Y ∈ (M.extend S.poset hG).carrier, IsInfiniteSubOmega Y ∧
        ∀ B ∈ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier,
          ¬ (IsInfiniteSubOmega (Y ∩ B) ∧ IsInfiniteSubOmega (Y \ B))) :
    ¬ SplittingNumberEqAleph1In (M.extend S.poset hG).carrier := by
  rintro ⟨A, hA, hs, ha, hu⟩
  obtain ⟨γ, hγ, hh⟩ := appears_family_omega2 S hδ hccc hG omega_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In) hA (fun _ h ↦ (hs _ h).1) ha
  obtain ⟨Y, hY, hinf, hn⟩ := hunsplit γ hγ
  obtain ⟨x, hx, h⟩ := hu Y ((mem_powersetIn omega_mem).mpr ⟨hY, hinf.1⟩) hinf
  exact hn x (hh _ hx) h

/-- If every real `y : ω → ω` in `M[G]` is predicted and captured by a fan
branch embedded in `M[G]`, then Borel's conjecture fails in `M[G]`. -/
theorem not_borel_omega2 {N : Set ZFSet.{u}} [TransitiveModel N]
    {S_cfg X_cfg A_cfg : ZFSet.{u}} (D : Data N S_cfg X_cfg A_cfg)
    (S : DirectSystem M δ)
    (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hNM : N ⊆ M.carrier) (h₁ : aleph1In M.carrier = aleph1In N)
    (hcap : ∀ y ∈ omegaFunsIn (M.extend S.poset hG).carrier,
      ∃ b ∈ omegaFunsIn (M.extend S.poset hG).carrier,
        Captures D.e y (ran D.R) b) :
    ¬ BorelIn (M.extend S.poset hG).carrier := by
  have hm : N ⊆ (M.extend S.poset hG).carrier :=
    hNM.trans (subset_genericExtension S.poset hG.one_mem)
  have he := (S.aleph1_of_omega2 hδ hccc hG).trans h₁
  apply (D.recode.mono hm he).candidate.not_borelIn_of_captures
  intro y hy
  obtain ⟨b, hb, hc⟩ := hcap y hy
  exact ⟨_, hm D.num, D.inj, b, hb, hc⟩

/-- If every subset `Y ⊆ aleph1In N` in `M[G]` is coded by an infinite subset
of `ω` in `M[G]` almost contained in the graphs selected by `P` (via
`CreatureQSet.Coding.qset`), then `M[G]` contains an uncountable Q-set. -/
theorem qset_omega2 {N : Set ZFSet.{u}} [TransitiveModel N]
    (P : CreatureQSet.Params N)
    (S : DirectSystem M δ)
    (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hNM : N ⊆ M.carrier) (h₁ : aleph1In M.carrier = aleph1In N)
    (hcode : ∀ Y ∈ (M.extend S.poset hG).carrier, Y ⊆ aleph1In N →
      ∃ U, Coding.Codes P Y U ∧
        ∃ L ∈ (M.extend S.poset hG).carrier,
          IsInfiniteSubOmega L ∧ ∀ A ∈ U, AlmostSubset L A) :
    ExistsQSetIn (M.extend S.poset hG).carrier := by
  have hm : N ⊆ (M.extend S.poset hG).carrier :=
    hNM.trans (subset_genericExtension S.poset hG.one_mem)
  have he := (S.aleph1_of_omega2 hδ hccc hG).trans h₁
  exact Coding.qset hm he P hcode

/-- Complete `2 Q S` cell assembly from a `DirectSystem` over `ω₂`:
combines `not_bounding_omega2`, `not_splitting_omega2`, `not_borel_omega2`,
`ExistsQSetIn`, `MeagreCoveringEqAleph1In`, and `no_tree_wide` into
`(withQSet false true true false true false false true).Realised.{u}`. -/
theorem realised_qset_noTree_of_directSystem
    (S : DirectSystem M δ)
    (hδ : δ = aleph2In M.carrier)
    (hccc : ∀ i (hi : i ∈ δ), HasCCC M.carrier (S.stage i hi))
    (hG : IsGeneric S.poset G)
    (hdom : ∀ γ (hγ : γ ∈ δ),
      ∃ g ∈ omegaFunsIn (M.extend S.poset hG).carrier,
        ∀ x ∈ omegaFunsIn (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier,
          EventuallyLe x g)
    (hunsplit : ∀ γ (hγ : γ ∈ δ),
      ∃ Y ∈ (M.extend S.poset hG).carrier, IsInfiniteSubOmega Y ∧
        ∀ B ∈ (M.extend (S.stage γ hγ) (S.stage_generic γ hγ hG)).carrier,
          ¬ (IsInfiniteSubOmega (Y ∩ B) ∧ IsInfiniteSubOmega (Y \ B)))
    (hBorel : ¬ BorelIn (M.extend S.poset hG).carrier)
    (hQ : ExistsQSetIn (M.extend S.poset hG).carrier)
    (hcov : MeagreCoveringEqAleph1In (M.extend S.poset hG).carrier)
    (hnoTree : ∀ X ∈ (M.extend S.poset hG).carrier,
      X ⊆ CaptureBranch.slots (aleph1In (M.extend S.poset hG).carrier) →
      ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V,
        V ⊆ (M.extend S.poset hG).carrier ∧
        aleph1In (M.extend S.poset hG).carrier = aleph1In V ∧
        X ∈ V ∧ TreeKilled V (M.extend S.poset hG).carrier X) :
    (UniverseProfile.withQSet false true true false true false false true).Realised.{u} := by
  let W := (M.extend S.poset hG).carrier
  have hb := not_bounding_omega2 S hδ hccc hG hdom
  have hc := mt chIn_implies_boundingNumberEqAleph1In hb
  have hd := mt dominatingNumberEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hn := mt meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hb
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  have hs := not_splitting_omega2 S hδ hccc hG hunsplit
  have hT := no_tree_wide hnoTree
  have hpow := hQ.powerAleph1EqContinuumIn
  have ht := CreatureTower.towerNumberEqAleph1In_of_meagreCoveringEqAleph1In hcov
  refine UniverseProfile.realised_withQSet (M.extend S.poset hG) ?_ (by simp [hT]) hQ ht
  constructor <;> simp [UniverseProfile.withQSet, UniverseProfile.withTree,
    hb, hc, hd, hn, hP, hs, hBorel, hcov, hpow]

end TopologyByExample.Forcing.CaptureWideModels
