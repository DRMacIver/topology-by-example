/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.FinalModel
public import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedPreorder
import TopologyByExample.Forcing.Iteration.CaptureFamilies
import TopologyByExample.Forcing.Iteration.FiniteSupport.ForcingAxiom

/-!
# Families at stages of the Solovay–Tennenbaum iteration

First fix the generic for the iteration of length ω₂. A small family of dense subsets of
a ccc preorder on ω₁ in the final model belongs to all sufficiently late stage models.
When the book uses every name cofinally often, we find arbitrarily late stages where the
iterand is this preorder and the coordinate filter in the successor meets the entire family.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.StageCapture

open TransitiveModel

variable {M : CTM.{u}} {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
  {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
    (ZFSet.mem_insert _ _)) G)

include hG in
/-- The prefix generic at a stage of the length ω₂ iteration. -/
theorem fsGeneric {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :
    IsGeneric ((fsFrame M.carrier).before hb hbf hβ) ((fsFrame M.carrier).res G β) :=
  fsIter_generic_restrict hb hbf (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ)
    (isOrdinal_aleph2In.isTransitive _ hβ) hG

/-- A family of at most ℵ₁ subsets of a ground set of size at most ℵ₁ lies in every
sufficiently late prefix model of this run. -/
theorem finiteSupport_family_tail {B F : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hB1 : HasInjectionIn M.carrier B (aleph1In M.carrier))
    (hF : F ∈ (M.extend _ hG).carrier) (hFB : ∀ X ∈ F, X ⊆ B)
    (hF1 : HasInjectionIn (M.extend _ hG).carrier F (aleph1In (M.extend _ hG).carrier)) :
    ∃ α ∈ aleph2In M.carrier, ∀ β (hβ : β ∈ aleph2In M.carrier), α ⊆ β →
      F ∈ (M.extend _ (fsGeneric hb hbf hG hβ)).carrier := by
  have hB' : B ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem hB
  obtain ⟨α, hα, hFα⟩ := finiteSupport_family hb hbf hG hB hB1 hF (fun X hX ↦
    (mem_powersetIn hB').mpr
      ⟨trans hF hX, hFB X hX⟩) hF1
  refine ⟨α, hα, fun β hβ h ↦ ?_⟩
  refine fsIter_extend_subset hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (ZFSet.mem_insert_of_mem _ hα) h (fsGeneric hb hbf hG hα) (fsGeneric hb hbf hG hβ)
    ?_ hFα
  exact Set.ext fun _ ↦ ⟨fun hp ↦ ⟨hp.1.1, hp.2⟩, fun hp ↦ ⟨⟨hp.1,
    fsDomain_mono (trans aleph2In_mem hα) (trans aleph2In_mem hβ) h hp.2⟩, hp.2⟩⟩

private theorem cofinal_good {R : ZFSet.{u}} (hR : R ∈ (M.extend _ hG).carrier)
    (hRs : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hpre : BoundedPreorder (M.extend _ hG).carrier (aleph1In M.carrier) R)
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, γ ⊆ β ∧
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      fsEvalRel M.carrier (apply book β) (genericSet ((fsFrame M.carrier).before hb hbf hβ)
        ((fsFrame M.carrier).res G β)) = R := by
  let I := fsFrame M.carrier
  have hw : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw2 := prod_mem hw hw
  have hwi := hasInjectionIn_card_prod_self hw isCardinalIn_aleph1In omega_subset_aleph1In
  have hc := fsIter_hasCCC M hb hbf _ (ZFSet.mem_insert _ _)
  obtain ⟨F, hF, α₀, hα₀, h⟩ := I.exists_late_name hb hbf (pureFormula_boundedPreorder' 1 2)
    (σ := fun _ ↦ aleph1In M.carrier) (fun _ ↦ hw) hw omega_subset_aleph1In long_fsFrame hw2 hwi
    (empty_mem _) (hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _)) hw2 subset_rfl
    (fun _ _ hsub _ _ _ _ hbnd ↦ BoundedPreorder.anti hsub hbnd)
    (fun _ _ _ hK ↦ ⟨∅, empty_mem (M.extend _ hK).carrier, boundedPreorder_prod I.zero⟩)
    hc hG hR hRs (empty_mem (M.extend _ hG).carrier) (ZFSet.empty_subset _) hpre
  obtain ⟨δ, hδ, hγδ, hαδ⟩ := I.exists_max hγ (isLimitOrdinal_aleph2In.2.2 _ hα₀)
  obtain ⟨β, hβ, hδβ, hbβ⟩ := hhit F hF δ hδ
  have hs := (isOrdinal_aleph2In.mem hβ).isTransitive _ hδβ
  obtain ⟨hall, he⟩ := h β hβ (hs (hαδ (ZFSet.mem_insert _ _)))
  refine ⟨β, hβ, fun _ h ↦ hs (hγδ h), ?_⟩
  rw [hbβ]
  refine ⟨FSFrame.cccPreorders_good hb aleph2In_mem isOrdinal_aleph2In hbf hβ hF ?_, he⟩
  intro K hK
  obtain ⟨_, _, hpre⟩ := hall K hK
  exact hpre

/-- A good coordinate is a generic for the actual iterand. As a set it belongs to
the immediate successor extension. -/
theorem fsGeneric_coord {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier)
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β)) :
    let Q := fsStagePoset M hb hbf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ)
      hgood.1 (fsGeneric hb hbf hG hβ)
    let H := (fsFrame M.carrier).coord (genericSet (fsIterPoset M.carrier book hb hbf
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G) β
    H ∈ (M.extend _ (fsGeneric hb hbf hG (isLimitOrdinal_aleph2In.2.2 _ hβ))).carrier ∧
      IsGeneric Q {p | p ∈ H} := by
  intro Q H
  let I := fsFrame M.carrier
  constructor
  · have hβ' := isLimitOrdinal_aleph2In.2.2 _ hβ
    have hJ := fsGeneric hb hbf hG hβ'
    have hs : M.carrier ⊆ (M.extend _ hJ).carrier := subset_genericExtension _ hJ.one_mem
    have he : I.coord (genericSet (I.before hb hbf hβ') (I.res G (insert β β))) β = H :=
      I.coord_res (hb := hb) (hbf := hbf) (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ')
        (isOrdinal_aleph2In.isTransitive _ hβ') (ZFSet.mem_insert _ _) hG
    rw [← he]
    exact I.coord_mem (hs I.W_mem) (genericSet_mem_genericExtension _ hJ.toIsFilter)
      (hs (trans aleph2In_mem hβ))
  · obtain ⟨-, hHW, h0, hup, hdir, hmeet⟩ := I.stage_filter (hb := hb) (hbf := hbf)
      hβ (ZFSet.mem_insert _ _) hβ hgood hG (fsGeneric hb hbf hG hβ)
    refine ⟨⟨fun _ hp ↦ hHW hp, h0, fun {_ _} hp hq h ↦ hup _ hp _ hq h,
      fun {_ _} hp hq ↦ hdir _ hp _ hq⟩, fun D hD hd ↦ hmeet D hD fun ξ hξ ↦ ?_⟩
    obtain ⟨η, hη, hle⟩ := hd ξ hξ
    exact ⟨η, hη, hle.mem_left, hle⟩

/-- At arbitrarily late stages a cofinal book uses the given preorder on ω₁, the whole
family of dense sets is available in the prefix, and the coordinate in the successor
meets every member of that family. The stage can depend on the final generic. -/
theorem finiteSupport_dense_family
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    {R 𝒟 : ZFSet.{u}} (hR : R ∈ (M.extend _ hG).carrier)
    (hRs : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (hpre : BoundedPreorder (M.extend _ hG).carrier (aleph1In M.carrier) R)
    (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier) (h𝒟s : ∀ D ∈ 𝒟, D ⊆ aleph1In M.carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In (M.extend _ hG).carrier))
    (hd : ∀ D ∈ 𝒟, ∀ ξ ∈ aleph1In M.carrier, ∃ η ∈ D, ZFSet.pair η ξ ∈ R)
    {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) :
    ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, γ ⊆ β ∧
      𝒟 ∈ (M.extend _ (fsGeneric hb hbf hG hβ)).carrier ∧
      ∃ hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β),
      let Q := fsStagePoset M hb hbf (ZFSet.mem_insert_of_mem _ hβ) (apply_mem_codomain hbf hβ)
        hgood.1 (fsGeneric hb hbf hG hβ)
      let H := (fsFrame M.carrier).coord (genericSet (fsIterPoset M.carrier book hb hbf
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) G) β
      Q.le = R ∧
        H ∈ (M.extend _ (fsGeneric hb hbf hG (isLimitOrdinal_aleph2In.2.2 _ hβ))).carrier ∧
        IsGeneric Q {p | p ∈ H} ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  obtain ⟨α, hα, htail⟩ := finiteSupport_family_tail hb hbf hG aleph1In_mem
    (hasInjectionIn_refl aleph1In_mem) h𝒟 h𝒟s h𝒟i
  obtain ⟨δ, hδ, hγδ, hαδ⟩ := (fsFrame M.carrier).exists_max hγ hα
  obtain ⟨β, hβ, hδβ, hg, he⟩ := cofinal_good hb hbf hG hR hRs hpre hhit hδ
  have h𝒟β := htail β hβ fun _ h ↦ hδβ (hαδ h)
  obtain ⟨hH, hgen⟩ := fsGeneric_coord hb hbf hG hβ hg
  refine ⟨β, hβ, fun _ h ↦ hδβ (hγδ h), h𝒟β, hg, he, hH, hgen, fun D hD ↦ ?_⟩
  have hd' := hd D hD
  rw [← he] at hd'
  exact hgen.meets_dense D (trans h𝒟β hD) hd'

end TopologyByExample.Forcing.StageCapture
