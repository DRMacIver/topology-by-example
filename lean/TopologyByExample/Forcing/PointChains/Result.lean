/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Iteration
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.NoNewReals.GCH
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PointChains.Late

/-!
# Free sets of points under CH and Souslin's hypothesis

A point family in the extension consists of two sets of ground-model
reals. Both occur at some stage. Choose a later limit stage at which
the list gives the right name for the set of points. Either there is
already an uncountable free set or the chosen iterand adds one. It
remains free and uncountable in the final model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel ProperIteration NoNewReals
open PartitionForcing (small_mem not_isCountableIn_of_aleph1_eq)

variable {M : CTM.{u}} {b T F : ZFSet.{u}} (hb : b ∈ M.carrier)
  (hCH : CHIn M.carrier) (hbook : ListsNames M.carrier b) {G : Set ZFSet.{u}}
  (hG : IsGeneric (csIterPoset M (iteration hb) (ZFSet.mem_insert _ _)) G)

include hbook hCH hG

/-- A point family and its cover occur together at a stage listing the
correct name for its set of points. -/
theorem occurs (hT : T ∈ (M.extend _ hG).carrier) (hF : F ∈ (M.extend _ hG).carrier)
    (hf : IsPointFamilyIn (M.extend _ hG).carrier T F) :
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, IsLimitOrdinal β ∧
      val (upTo (S := iteration hb) β G) (aux b β (csIterP M (iteration hb) β)) = T ∧
      T ∈ (M.extend _ (generic_upTo hG hβ)).carrier ∧
      F ∈ (M.extend _ (generic_upTo hG hβ)).carrier := by
  have hn : NoNew (csIterPoset M (iteration hb) (ZFSet.mem_insert _ _)) := noNew_iteration hb _
  have ht : T ⊆ rlsq M.carrier := fun t h ↦ (mem_powersetIn natPairs_mem).mpr
    ⟨old_subset hn hG natPairs_mem hasInjectionIn_omega_prod_omega (trans hT h) (hf.subset t h),
      hf.subset t h⟩
  have hc : F ⊆ realsIn M.carrier := fun x h ↦ (mem_powersetIn omega_mem).mpr
    ⟨old_subset hn hG omega_mem isCountableIn_omega (trans hF h) (hf.subset_omega x h),
      hf.subset_omega x h⟩
  have hcc := (pic hb).aleph2CC hCH
  obtain ⟨τ, hτ, α, hα, hτv⟩ := exists_late_name hcc (small_conditions hb hCH _ _) hG
    (FreeCopy.small_rlsq hCH) hT ht
  obtain ⟨γ, hγ, hγf⟩ := exists_stage_of_subset hcc hG realsIn_mem hCH hF hc
  obtain ⟨μ, hμ, hαμ, hγμ⟩ : ∃ μ ∈ aleph2In M.carrier, α ⊆ μ ∧ γ ⊆ μ := by
    rcases (isOrdinal_aleph2In.mem hα).mem_or_subset (isOrdinal_aleph2In.mem hγ) with h | h
    · exact ⟨γ, hγ, (isOrdinal_aleph2In.mem hγ).isTransitive _ h, fun _ h ↦ h⟩
    exact ⟨α, hα, fun _ h ↦ h, h⟩
  obtain ⟨β, hβ, hμβ, hl, he⟩ := hbook τ hτ μ hμ
  obtain ⟨hτn, hv⟩ := hτv β hβ (hαμ.trans hμβ)
  refine ⟨β, hβ, hl, ?_, ⟨τ, trans small_mem hτ, hτn, hv⟩, hγf β hβ (hγμ.trans hμβ)⟩
  rw [aux_eq (he.symm ▸ hτn), he, hv]

/-- Every point family in the last model has an uncountable free set. -/
theorem free : PointFamiliesFreeIn (M.extend _ hG).carrier := by
  intro T hT F hF hf
  obtain ⟨β, hβ, hl, hv, hT', hF'⟩ := occurs hb hCH hbook hG hT hF hf
  have hK := generic_upTo hG hβ
  have hs := upTo_subset hG hβ
  have hf' : IsPointFamilyIn (M.extend _ hK).carrier T F :=
    { hf with
      cluster := fun s h ↦ hf.cluster s (hs h)
      not_covered := fun a h ↦ hf.not_covered a (hs h) }
  have hAll : AllPic (iteration hb) := pic hb
  have h₁ := iter_aleph1 hAll.proper _ hK
  have h₁' := (iter_aleph1 hAll.proper _ hG).trans h₁.symm
  by_contra hno
  have hn (D) (hD : D ∈ (M.extend _ hK).carrier) (hsD : D ⊆ T) (hfD : IsFreeIn D) :
      IsCountableIn (M.extend _ hK).carrier D := by
    by_contra hc
    exact hno ⟨D, hs hD, hsD, not_isCountableIn_of_aleph1_eq hs h₁' hD hc, hfD⟩
  have hm : SameStage (iteration hb) (pointChoice M hb).orders.spec β :=
    .mix_left (limits_mem aleph2In_mem) (ZFSet.mem_sep.mpr ⟨hβ, hl⟩)
  obtain ⟨A, hA⟩ : ∃ A : Diagram ((csIterStageQ M (iteration hb) hβ).eval hK), A.points = T := by
    rw [(pointChoice M hb).orders.eval_of_sameStage hm hβ hK]
    exact chosen_diagram hb (trans aleph2In_mem hβ) _ rfl
      (csIter_stage_hasAleph2CC _ (hAll.aleph2CC hCH) _) (small_conditions hb hCH _ _) hK
      h₁ ((hAll.chStages hCH).ch hβ hK) hv hT' hF' hf' hn
  obtain ⟨H, hH, hsub⟩ := exists_step hG hβ
  obtain ⟨D, hD, hDT, hc, hfree⟩ := A.exists_free hH
  have he := proper_preserves_aleph1 _ _ (hAll.proper β hβ _ hK) hH
  exact hno ⟨D, hsub hD, hA ▸ hDT, not_isCountableIn_of_aleph1_eq hsub
    (h₁'.trans he.symm) hD hc, hfree⟩

end TopologyByExample.Forcing.PointProduct.Single

namespace TopologyByExample.Forcing.UniverseProfile

open TransitiveModel PointProduct.Single

/-- GCH and Souslin's hypothesis are compatible with the principle that
every point family has an uncountable free set. -/
theorem exists_gch_pointFamiliesFreeIn :
    ∃ N : CTM.{u}, GCHIn N.carrier ∧ (continuumHypothesis true).Holds N.carrier ∧
      PointFamiliesFreeIn N.carrier := by
  obtain ⟨M, -, hg, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨b, hb, hl⟩ := exists_listsNames hg
  obtain ⟨G, hG, -⟩ := exists_generic M
    (csIterPoset M (iteration hb) (ZFSet.mem_insert _ _)) (ForcingPoset.one_mem_P _)
  have hch := gchIn_implies_chIn hg
  obtain ⟨hc, ht⟩ := last_model hb hch hG
  have hg' := (noNew_iteration hb _).gchIn_of_small hG hg
    ((pic hb).aleph2CC hch) (small_conditions hb hch _ _)
  exact ⟨_, hg', holds_continuumHypothesis hc true (iff_of_true rfl ht), free hb hch hl hG⟩

assert_standard_axioms exists_gch_pointFamiliesFreeIn

/-- CH and Souslin's hypothesis are compatible with the principle that
every point family has an uncountable free set. -/
theorem exists_ch_pointFamiliesFreeIn :
    ∃ N : CTM.{u}, (continuumHypothesis true).Holds N.carrier ∧
      PointFamiliesFreeIn N.carrier :=
  exists_gch_pointFamiliesFreeIn.imp fun _ h ↦ h.2

assert_standard_axioms exists_ch_pointFamiliesFreeIn

end TopologyByExample.Forcing.UniverseProfile
