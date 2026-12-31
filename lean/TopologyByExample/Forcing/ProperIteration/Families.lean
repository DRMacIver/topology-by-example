/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ProperIteration.Stages
import TopologyByExample.Forcing.Iteration.CaptureFamilies
import TopologyByExample.Forcing.Iteration.Succ

/-!
# A countable support step over a captured family

After fixing the final generic, read a small family in a prefix, then wait for
a prescribed kind of iterand. Its generic extension is exactly the next model
of this run. This allows the iterand argument to use the family itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperIteration

open TransitiveModel

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

private theorem inter_upTo (S : CSIterSpec M (aleph2In M.carrier)) (G : Set ZFSet.{u})
    {α β : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (h : α ⊆ β) :
    {p | p ∈ (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)).P ∧ p ∈ upTo (S := S) β G} =
      upTo (S := S) α G :=
  Set.ext fun _ ↦ ⟨fun hp ↦ ⟨hp.1, hp.2.2⟩, fun hp ↦ ⟨hp.1,
    csIterP_mono S (trans aleph2In_mem hα) (trans aleph2In_mem hβ) h hp.1, hp.2⟩⟩

variable (hAll : CHStages S) (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
  {a F : ZFSet.{u}}

include hAll

/-- A small family of subsets of a small ground set belongs to all sufficiently late models
of this run. Both size bounds are at most ℵ₁ in their respective models. -/
theorem CHStages.exists_stage_family (ha : a ∈ M.carrier)
    (ha1 : HasInjectionIn M.carrier a (aleph1In M.carrier))
    (hF : F ∈ (M.extend _ hG).carrier) (hs : ∀ X ∈ F, X ⊆ a)
    (hi : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ α ∈ aleph2In M.carrier, ∀ β (hβ : β ∈ aleph2In M.carrier), α ⊆ β →
      F ∈ (M.extend _ (generic_upTo hG hβ)).carrier := by
  obtain ⟨α, hα, hFα⟩ := StageCapture.countableSupport_family S hG
    (hAll.alephNatIn_eq hG 1) (hAll.alephNatIn_eq hG 2) ha ha1 hF hs hi
  refine ⟨α, hα, fun β hβ h ↦ ?_⟩
  have hsub := (csIterInclEmbedding M S (ZFSet.mem_insert_of_mem _ hα)
    (ZFSet.mem_insert_of_mem _ hβ) h).genericExtension_subset (upTo (S := S) β G)
  rw [csIterInclEmbedding_preimage, inter_upTo S G hα hβ h] at hsub
  exact hsub hFα

/-- If steps with property `Φ` occur cofinally along this run, one of them acts over a
model containing the whole family. The split identifies the successor, so that one can
apply a preservation theorem to the remaining tail. -/
theorem CHStages.exists_family_step {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (hΦ : ∀ α ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, α ⊆ β ∧
      Φ (M.extend _ (generic_upTo hG hβ)) ((csIterStageQ M S hβ).eval (generic_upTo hG hβ)))
    (ha : a ∈ M.carrier) (ha1 : HasInjectionIn M.carrier a (aleph1In M.carrier))
    (hF : F ∈ (M.extend _ hG).carrier) (hs : ∀ X ∈ F, X ⊆ a)
    (hi : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier,
      F ∈ (M.extend _ (generic_upTo hG hβ)).carrier ∧
      Φ (M.extend _ (generic_upTo hG hβ)) ((csIterStageQ M S hβ).eval (generic_upTo hG hβ)) ∧
      ∃ H, ∃ hH : IsGeneric ((csIterStageQ M S hβ).eval (generic_upTo hG hβ)) H,
        (M.extend _ (generic_upTo hG (isLimitOrdinal_aleph2In.2.2 _ hβ))).carrier =
          ((M.extend _ (generic_upTo hG hβ)).extend _ hH).carrier := by
  obtain ⟨α, hα, hFα⟩ := hAll.exists_stage_family hG ha ha1 hF hs hi
  obtain ⟨β, hβ, hαβ, hstep⟩ := hΦ α hα
  have hβ' := isLimitOrdinal_aleph2In.2.2 _ hβ
  let s : CSIterSucc.Stage :=
    ⟨M, _, S, β, hβ, ZFSet.mem_insert_of_mem _ hβ', _, generic_upTo hG hβ'⟩
  have hk : s.K = upTo (S := S) β G :=
    inter_upTo S G hβ hβ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
  obtain ⟨H, hH, he, -⟩ := s.split (generic_upTo hG hβ) hk rfl
  exact ⟨β, hβ, hFα β hβ hαβ, hstep, H, hH, he⟩

end TopologyByExample.Forcing.ProperIteration
