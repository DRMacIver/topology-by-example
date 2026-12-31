/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Iteration
import TopologyByExample.Forcing.PartitionForcing.Cardinals
import TopologyByExample.Forcing.PointChains.Late

/-!
# Free sets for point families in a mixed iteration

A point family in the extension consists of two sets of ground-model
reals. Both occur at some stage. Choose a later designated stage at which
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

variable {M : CTM.{u}} {b T F : ZFSet.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {site : ZFSet.{u} → Prop} (hCH : CHIn M.carrier) (hbook : ListsNamesOn M.carrier b site)
  (hAll : CHStages S) (hnn : NoNew (full S))
  (hSm : ∀ α (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
    (csIterPoset M S hα).P ⊆ PartitionForcing.Small M.carrier)
  {G : Set ZFSet.{u}} (hG : IsGeneric (full S) G)

include hbook hCH hG hAll hnn hSm

/-- A point family and its cover occur together at a stage listing the
correct name for its set of points. -/
theorem occurs_of_sites (hT : T ∈ (M.extend _ hG).carrier) (hF : F ∈ (M.extend _ hG).carrier)
    (hf : IsPointFamilyIn (M.extend _ hG).carrier T F) :
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, site β ∧
      val (upTo (S := S) β G) (aux b β (csIterP M S β)) = T ∧
      T ∈ (M.extend _ (generic_upTo hG hβ)).carrier ∧
      F ∈ (M.extend _ (generic_upTo hG hβ)).carrier := by
  have ht : T ⊆ rlsq M.carrier := fun t h ↦ (mem_powersetIn natPairs_mem).mpr
    ⟨old_subset hnn hG natPairs_mem hasInjectionIn_omega_prod_omega (trans hT h) (hf.subset t h),
      hf.subset t h⟩
  have hc : F ⊆ realsIn M.carrier := fun x h ↦ (mem_powersetIn omega_mem).mpr
    ⟨old_subset hnn hG omega_mem isCountableIn_omega (trans hF h) (hf.subset_omega x h),
      hf.subset_omega x h⟩
  have hcc := hAll.aleph2CC
  obtain ⟨τ, hτ, α, hα, hτv⟩ := exists_late_name hcc (hSm _ _) hG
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
theorem free_of_sites (hb : b ∈ M.carrier)
    (hstage : ∀ β ∈ aleph2In M.carrier, site β → SameStage S (pointChoice M hb).orders.spec β) :
    PointFamiliesFreeIn (M.extend _ hG).carrier := by
  intro T hT F hF hf
  obtain ⟨β, hβ, hl, hv, hT', hF'⟩ := occurs_of_sites hCH hbook hAll hnn hSm hG hT hF hf
  have hK := generic_upTo hG hβ
  have hs := upTo_subset hG hβ
  have hf' : IsPointFamilyIn (M.extend _ hK).carrier T F :=
    { hf with
      cluster := fun s h ↦ hf.cluster s (hs h)
      not_covered := fun a h ↦ hf.not_covered a (hs h) }
  have h₁ := iter_aleph1 hAll.proper _ hK
  have h₁' := (iter_aleph1 hAll.proper _ hG).trans h₁.symm
  by_contra hno
  have hn (D) (hD : D ∈ (M.extend _ hK).carrier) (hsD : D ⊆ T) (hfD : IsFreeIn D) :
      IsCountableIn (M.extend _ hK).carrier D := by
    by_contra hc
    exact hno ⟨D, hs hD, hsD, not_isCountableIn_of_aleph1_eq hs h₁' hD hc, hfD⟩
  obtain ⟨A, hA⟩ : ∃ A : Diagram ((csIterStageQ M S hβ).eval hK), A.points = T := by
    rw [(pointChoice M hb).orders.eval_of_sameStage (hstage β hβ hl) hβ hK]
    exact chosen_diagram hb (trans aleph2In_mem hβ) _ rfl
      (csIter_stage_hasAleph2CC _ hAll.aleph2CC _) (hSm _ _) hK
      h₁ (hAll.ch hβ hK) hv hT' hF' hf' hn
  obtain ⟨H, hH, hsub⟩ := exists_step hG hβ
  obtain ⟨D, hD, hDT, hc, hfree⟩ := A.exists_free hH
  have he := proper_preserves_aleph1 _ _ (hAll.proper β hβ _ hK) hH
  exact hno ⟨D, hsub hD, hA ▸ hDT, not_isCountableIn_of_aleph1_eq hsub
    (h₁'.trans he.symm) hD hc, hfree⟩

end TopologyByExample.Forcing.PointProduct.Single
