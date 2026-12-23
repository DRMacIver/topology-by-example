/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.Reals
public import TopologyByExample.Forcing.ProperModels.TreeIterand
public import TopologyByExample.Forcing.SouslinFree.Countable.Meagre
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.LargePower.Ground
import TopologyByExample.Forcing.MixedIteration.Souslin
import TopologyByExample.Forcing.PowerCollapse.Realised
import TopologyByExample.Forcing.Universe.QSet

/-!
# Souslin's hypothesis with a large power of `ℵ₁`

Let the ground model satisfy the continuum hypothesis and `2^ℵ₁ > ℵ₂`. Take an iterand which adds
reals and satisfies the isomorphism condition, and alternate it with the poset of countable trees
which destroys Souslin trees. After a countable support iteration of length `ω₂` we have
`𝔠 = ℵ₂ < 2^ℵ₁`, there is no Souslin tree, and there is no uncountable `Q`-set. The cardinal
invariants of the last model depend on the first iterand. If it is row preserving, then
`non(ℳ) = ℵ₁`. By collapsing `2^ℵ₁` to `ℵ₂` afterwards we obtain the same values with `2^ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel RowHitting

variable {M : CTM.{u}}

/-- The countable support iteration of length `ω₂` which alternates the given iterand with the
poset destroying all Souslin trees. -/
noncomputable def souslinFree (A : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  alternate A (TreePoset.iterSpec M A.κ_mem A.κ_ord)

variable {A : CSIterSpec M (aleph2In M.carrier)}

/-- The iterands satisfy the isomorphism condition if the given one does. -/
theorem allPic_souslinFree (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) :
    AllPic (souslinFree A) :=
  allPic_alternate hA (supplies_treePoset_isPicIn _ _)

/-- **The common part of the models.** The last model satisfies `𝔠 = ℵ₂ < 2^ℵ₁`, it has no
Souslin tree and no uncountable `Q`-set. -/
theorem souslinFree_spec (hCH : CHIn M.carrier)
    (hp : ¬ HasInjectionIn M.carrier (powersetIn M.carrier (aleph1In M.carrier))
      (aleph2In M.carrier))
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hAr : Supplies A AddsReal)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    ContinuumEqAleph2In (M.extend _ hG).carrier ∧
      ¬ PowerAleph1EqContinuumIn (M.extend _ hG).carrier ∧
      ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier ∧
      ¬ ExistsQSetIn (M.extend _ hG).carrier := by
  obtain ⟨-, hc, hS, h⟩ := alternate_spec hCH hA hAr (supplies_treePoset_isPicIn _ _)
    (supplies_treePoset_destroys _ _) hG
  exact ⟨hc, h hp, hS, fun hQ ↦ h hp hQ.powerAleph1EqContinuumIn⟩

/-- If the given iterand is row preserving, then `non(ℳ) = ℵ₁` in the last model. -/
theorem souslinFree_meagreUniformityEqAleph1In (hCH : CHIn M.carrier)
    (hA : Supplies A fun N Q ↦ RowPreserving N.carrier Q) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G) :
    MeagreUniformityEqAleph1In (M.extend _ hG).carrier := by
  refine csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2 (fun γ hγ K hK ↦ ?_)
    (ZFSet.mem_insert _ _) hG
  by_cases he : γ ∈ evens (aleph2In M.carrier)
  · exact mix_of_mem (evens_mem A.κ_mem) hA hγ he hK
  · exact mix_of_notMem (evens_mem A.κ_mem) (supplies_treePoset_rowPreserving _ _) hγ he hK

/-- **Realising a profile without Souslin trees.** It suffices to find, over each ground model of
the continuum hypothesis, an iterand which adds reals, satisfies the isomorphism condition and gives
the invariants of the last model the required values. The first argument of the profile, which says
whether `2^ℵ₁ > 𝔠`, is arbitrary. -/
theorem realised_souslinFree {power s b d c n B P : Bool}
    (h : ∀ M : CTM.{u}, CHIn M.carrier → ∃ A : CSIterSpec M (aleph2In M.carrier),
      Supplies A (fun N Q ↦ IsPicIn N.carrier Q) ∧ Supplies A AddsReal ∧
      ∀ G (hG : IsGeneric (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _)) G),
        (s ↔ SplittingNumberEqAleph1In (M.extend _ hG).carrier) ∧
        (b ↔ ¬ BoundingNumberEqAleph1In (M.extend _ hG).carrier) ∧
        (d ↔ ¬ DominatingNumberEqAleph1In (M.extend _ hG).carrier) ∧
        (c ↔ ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier) ∧
        (n ↔ ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier) ∧
        (B ↔ BorelIn (M.extend _ hG).carrier) ∧
        (P ↔ ClosedPartitionIn (M.extend _ hG).carrier)) :
    (UniverseProfile.withoutTree power s b d c n B P).Realised.{u} := by
  obtain ⟨M, hCH, -, hp⟩ := exists_ctm_ch_large_power.{u}
  obtain ⟨A, hA, hAr, hv⟩ := h M hCH
  obtain ⟨G, hG, -⟩ := exists_generic M (csIterPoset M (souslinFree A) (ZFSet.mem_insert _ _))
    (ForcingPoset.one_mem_P _)
  obtain ⟨hc, hpc, hS, hQ⟩ := souslinFree_spec hCH hp hA hAr hG
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := hv G hG
  have hcell : (UniverseProfile.withoutTree true s b d c n B P).Cell (M.extend _ hG).carrier :=
    ⟨iff_of_false Bool.false_ne_true (continuumEqAleph2In_implies_not_chIn hc),
      iff_of_true rfl hpc, h1, h2, h3, h4, h5, h6, h7⟩
  cases power
  · exact UniverseProfile.realised_withoutTree_of_power (M.extend _ hG) hcell hS hc
  · exact UniverseProfile.realised_withoutTree (M.extend _ hG) hcell hS hQ

end TopologyByExample.Forcing.ProperIteration
