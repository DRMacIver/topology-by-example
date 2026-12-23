/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Backdrop
public import TopologyByExample.Forcing.CoherentTree.Poset
public import TopologyByExample.Forcing.PartitionForcing.Different.Iterate
public import TopologyByExample.Forcing.SequentialModels.MartinIterand
import TopologyByExample.Forcing.ConvergenceModels.StageReflect
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Different.Avoid
import all TopologyByExample.Forcing.BoundedQSet.Separate
import all TopologyByExample.Forcing.BoundedQSet.Tasks
import all TopologyByExample.Forcing.CoherentTree.Martin
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# Martin's axiom for a Souslin tree after a countable support iteration

Let `T` be a poset of size at most `ℵ₁` in a model of CH, for example a Souslin tree. Consider a
countable support iteration of length `ω₂` whose iterands satisfy the isomorphism condition and
whose conditions are small. Suppose that a bookkeeping function gives every small set at
arbitrarily late stages, and that the iterand at a stage with a task is the described poset on `ω₁`
if its product with `T` is ccc. Then Martin's axiom at `ℵ₁` holds in the last model for the posets
whose product with `T` is ccc. The iterands at the other stages are arbitrary.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CodedMartin

open TransitiveModel ProperIteration CoherentTree BoundedQSet

/-- A relation without uncountable antichains in a model has none in smaller models with the same
`ω₁`. -/
theorem relThin_of_subset {V N : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel N]
    {W R : ZFSet.{u}} (hVN : V ⊆ N) (h1 : aleph1In N = aleph1In V) (h : RelThin N W R) :
    RelThin V W R := by
  intro A hA hAW ha
  by_contra hu
  obtain ⟨e, he, hi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hA omega_mem hu
  refine not_isCountableIn_aleph1In (M := N) (hasInjectionIn_trans aleph1In_mem (hVN hA) omega_mem
    ⟨e, hVN he, ?_⟩ (h A (hVN hA) hAW ha))
  rw [h1]
  exact hi

variable {M : CTM.{u}} {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier) {b : ZFSet.{u}} (hb : b ∈ M.carrier)
  {S : CSIterSpec M (aleph2In M.carrier)}

/-- The iteration uses the described posets on `ω₁` at all stages where the bookkeeping gives a set
with the element `∅` and without the element `{∅}`. -/
@[expose] def UsesMartin (S : CSIterSpec M (aleph2In M.carrier)) : Prop :=
  ∀ β (hβ : β ∈ aleph2In M.carrier), ∀ c, ZFSet.pair β c ∈ b → ∅ ∈ c → tag ∉ c → ∀ K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
      (csIterStageQ M S hβ).eval hK =
        (martinData M hΛ).stagePoset _ hK hb (trans aleph2In_mem hβ)

variable {T : ForcingPoset M.carrier} {θ : ZFSet.{u}} {f h : ZFSet.{u} → ZFSet.{u}}

/-- **Martin's axiom for `T` in the last model.** -/
theorem UsesMartin.martinAxiomFor (hst : UsesMartin hΛ hb S) (hC : IsCode T θ Λ f h)
    (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hPs : (csIterPoset M S (ZFSet.mem_insert _ _)).P ⊆ PartitionForcing.Small M.carrier)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    MartinAxiomFor (M.extend _ hG).carrier
      (T.lift (subset_genericExtension _ hG.one_mem)) := by
  let N := (M.extend _ hG).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  have hcc := hAll.aleph2CC hCH
  have hω : aleph1In N = aleph1In M.carrier :=
    PartitionForcing.iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hκo : ZFSet.IsOrdinal (aleph2In M.carrier) := isOrdinal_aleph2In
  have h11 := prod_mem h1 h1
  have h11i : HasInjectionIn M.carrier (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (aleph1In M.carrier) :=
    hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
  intro Q hQ hQi 𝒟 h𝒟 h𝒟i h𝒟d
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := b3_transfer_sc_surj Q hQi
  obtain ⟨le, hle, hles, hlei⟩ := b3_transfer_sc_pullback_le Q hπ hπf
  obtain ⟨E, hE, hEs, hEd, hEc⟩ := exists_dense_code Q hπ hπf hπs h𝒟 h𝒟i h𝒟d
  rw [hω] at hπf hπs hles hlei hEs hEd hEc
  have hv {ξ} (hξ : ξ ∈ aleph1In M.carrier) := apply_mem_codomain hπf hξ
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  -- A stage at which the order is described and to which the family of dense sets belongs.
  obtain ⟨E', hE', ⟨-, hE1⟩, α, hα, hEα⟩ := exists_taskName hcc hPs hG h11 (fun z hz ↦ by
    obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp hz
    have hsm {i} (hi : i ∈ aleph1In M.carrier) : i ∈ PartitionForcing.Small M.carrier :=
      ordinal_mem_heredCardLtIn h2 isCardinalIn_aleph2In
        (hκo.isTransitive _ aleph1In_mem_aleph2In hi)
    exact PartitionForcing.small_pair (hsm hξ) (hsm hη)) h11i hle
  obtain ⟨α', hα', hstage⟩ := exists_stage_of_subset hcc hG h11 h11i hE hEs
  obtain ⟨γ, hγ, hαγ, hαγ'⟩ : ∃ c ∈ aleph2In M.carrier, α ⊆ c ∧ α' ⊆ c := by
    rcases (hκo.mem hα).mem_trichotomous (hκo.mem hα') with h | h | h
    · exact ⟨α', hα', (hκo.mem hα').isTransitive _ h, fun _ h ↦ h⟩
    · exact ⟨α', hα', h ▸ fun _ h ↦ h, fun _ h ↦ h⟩
    · exact ⟨α, hα, fun _ h ↦ h, (hκo.mem hα).isTransitive _ h⟩
  obtain ⟨β, hβ, hγβ, hbβ⟩ :=
    hbs _ (BoundedQSet.small_insert PartitionForcing.small_empty hE') γ hγ
  have hK := PartitionForcing.generic_upTo hG hβ
  let P := csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)
  let K := PartitionForcing.upTo (S := S) β G
  let V := (M.extend P hK).carrier
  have hVN : V ⊆ N := StageReflect.stage_subset hG hβ
  have hMV : M.carrier ⊆ V := subset_genericExtension _ hK.one_mem
  have hω' : aleph1In V = aleph1In M.carrier :=
    PartitionForcing.iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hβ) hK
  have hEV : E ∈ V := hstage β hβ (hαγ'.trans hγβ)
  have hen : PartitionForcing.entry b β = insert ∅ E' :=
    PartitionForcing.entry_eq (isFunction_of_isFunc hbf) hbβ
  have hr : relOf (aleph1In M.carrier) (PartitionForcing.entry b β) (genericSet P K) = le := by
    ext z
    rw [relOf, ZFSet.mem_sep]
    have hz' (hz : z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
        (∃ p ∈ genericSet P K, ZFSet.pair p z ∈ PartitionForcing.entry b β) ↔ z ∈ le := by
      refine Iff.trans (exists_congr fun p ↦ ?_) (hEα β hβ (hαγ.trans hγβ) z hz).symm
      rw [mem_genericSet hK.subset, hen, ZFSet.mem_insert_iff, or_iff_right fun he ↦ ?_]
      have : ({p} : ZFSet.{u}) ∈ ZFSet.pair p z := ZFSet.mem_pair.mpr (.inl rfl)
      exact ZFSet.notMem_empty _ (he ▸ this)
    exact ⟨fun ⟨hz, h⟩ ↦ (hz' hz).mp h, fun h ↦ ⟨hles h, (hz' (hles h)).mpr h⟩⟩
  have hcode : IsMartinCode V (aleph1In M.carrier) Λ
      (relOf (aleph1In M.carrier) (PartitionForcing.entry b β) (genericSet P K)) := by
    rw [hr]
    refine ⟨h0, fun ξ hξ ↦ (hlei ξ hξ ξ hξ).mpr (Q.le_refl _ (hv hξ)),
      fun ξ hξ ↦ (hlei ξ hξ ∅ h0).mpr (hπ0 ▸ Q.le_one _ (hv hξ)),
      fun ξ hξ η hη ζ hζ h h' ↦ (hlei ξ hξ ζ hζ).mpr
        (Q.le_trans ((hlei ξ hξ η hη).mp h) ((hlei η hη ζ hζ).mp h')),
      relThin_of_subset hVN (hω.trans hω'.symm)
        (hC.relThin_twistRel hMN hπ hπf hπs hlei hQ)⟩
  -- The generic filter of the next step.
  obtain ⟨H, hH, hsubN⟩ := PartitionForcing.exists_step hG hβ
  have hev := hst β hβ _ hbβ (ZFSet.mem_insert _ _)
    (fun h ↦ (ZFSet.mem_insert_iff.mp h).elim tag_ne_empty hE1) K hK
  replace hev := hev.trans (martinStage_code hcode)
  revert hH
  rw [hev]
  intro hH hsubN
  let R := codedPoset (hMV h1) (subset_genericExtension _ hK.one_mem (PartitionForcing.entry_mem hb
    (trans h2 hβ))) (genericSet_mem_genericExtension _ hK.toIsFilter) hcode
  have hgH {ξ} : ξ ∈ genericSet R H ↔ ξ ∈ H := mem_genericSet hH.subset
  have hle' {ξ η : ZFSet.{u}} (h : R.Le ξ η) : ZFSet.pair ξ η ∈ le := hr ▸ h
  refine b3_fsIter_ma_sc_push_filter Q hπ hπf hπ0 hlei hEc
    (hsubN (genericSet_mem_genericExtension _ hH.toIsFilter)) (fun ξ hξ ↦ hH.subset (hgH.mp hξ))
    (hgH.mpr hH.one_mem) (fun ξ hξ η hη ↦ ?_) fun γ hγ ↦ ?_
  · obtain ⟨ζ, hζ, hζξ, hζη⟩ := hH.directed (hgH.mp hξ) (hgH.mp hη)
    exact ⟨ζ, hgH.mpr hζ, hle' hζξ, hle' hζη⟩
  · have hγV := hMV (trans h1 hγ)
    have hEγ : ZFSet.sep (fun ξ ↦ ZFSet.pair γ ξ ∈ E) (aleph1In M.carrier) ∈ V :=
      sep_mem_of_definable (by zfdef) (hMV h1)
    obtain ⟨η, hη, hηE⟩ := hH.meets_dense _ hEγ fun ξ hξ ↦ by
      obtain ⟨η, hη, hγη, hηξ⟩ := hEd γ hγ ξ hξ
      refine ⟨η, ZFSet.mem_sep.mpr ⟨hη, hγη⟩, ?_⟩
      have := (hlei η hη ξ hξ).mpr hηξ
      rw [← hr] at this
      exact this
    exact ⟨η, hgH.mpr hη, (ZFSet.mem_sep.mp hηE).2⟩

/-! ### The mixed iteration -/

/-- The iteration which uses the described posets on `ω₁` at the stages with a task, and the
iterands of `R` at the others. -/
@[expose] noncomputable def withMartin (R : CSIterSpec M (aleph2In M.carrier)) :
    CSIterSpec M (aleph2In M.carrier) :=
  mix ((martinData M hΛ).spec hb) R (tasks_mem hb)

variable {R : CSIterSpec M (aleph2In M.carrier)}

/-- The mixed iteration uses the described posets. -/
theorem usesMartin_withMartin (hf : IsFunction b) : UsesMartin hΛ hb (withMartin hΛ hb R) := by
  intro β hβ c hc h0 h1 K hK
  have hs : β ∈ tasks M b :=
    (mem_tasks hf hβ hc).mpr ⟨fun he ↦ ZFSet.notMem_empty _ (he ▸ h0), h1⟩
  refine (martinData M hΛ).eval_eq hb (trans aleph2In_mem hβ) _ rfl _ ?_ ?_ ?_ hK
  · exact (csIterStageQ_QP _ hβ).trans (by simp only [withMartin, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qle _ hβ).trans (by simp only [withMartin, mix, ite_eq_left hs]; rfl)
  · exact (csIterStageQ_Qone _ hβ).trans (by simp only [withMartin, mix, ite_eq_left hs]; rfl)

/-- All iterands of the mixed iteration satisfy the isomorphism condition. -/
theorem allPic_withMartin (hC : IsCode T θ Λ f h)
    (hR : Supplies R fun N Q ↦ IsPicIn N.carrier Q) : AllPic (withMartin hΛ hb R) :=
  allPic_mix _ (supplies_martin_isPicIn hΛ hb hC) hR

/-- The conditions of the mixed iteration are small. -/
theorem small_withMartin (hAll : AllPic (withMartin hΛ hb R)) (hCH : CHIn M.carrier)
    (hR : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
      P.P ⊆ PartitionForcing.Small M.carrier →
        R.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier) :
    (csIterPoset M (withMartin hΛ hb R) (ZFSet.mem_insert _ _)).P ⊆
      PartitionForcing.Small M.carrier := by
  refine PartitionForcing.Different.small_conditions_of_stage _ (hAll.aleph2CC hCH)
    (fun γ P hcc hs ↦ ?_) _ _
  by_cases h' : γ ∈ tasks M b
  · simp only [withMartin, mix, ite_eq_left h']
    exact martin_names_small hΛ hcc hs
  · simp only [withMartin, mix, ite_eq_right h']
    exact hR γ P hcc hs

/-- The Souslin tree is a Souslin tree in the models of all stages of the mixed iteration, if the
other iterands preserve it. -/
theorem souslin_withMartin {X : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier X) (hC : IsCode (b3SouslinTreePoset X hX hT) θ Λ f h)
    (hAll : AllPic (withMartin hΛ hb R))
    (hR : Supplies R fun N Q ↦ IsBinarySouslinTreeIn N.carrier X →
      ∀ H (hH : IsGeneric Q H), IsBinarySouslinTreeIn (N.extend Q hH).carrier X)
    {β : ZFSet.{u}} (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M (withMartin hΛ hb R) hβ) G) :
    IsBinarySouslinTreeIn (M.extend _ hG).carrier X := by
  refine PartitionForcing.Different.souslin_iteration_of_step hAll.proper
    (fun γ hγ K hK H hH hTK ↦ ?_) hX hT β hβ G hG
  by_cases hs : γ ∈ tasks M b
  · exact mix_of_mem _ (supplies_martin_souslin hΛ hb hX hT hC) hγ hs hK hTK H hH
  · exact mix_of_notMem _ hR hγ hs hK hTK H hH

/-- **Martin's axiom for a Souslin tree and countable supports.** Let `X` be a Souslin tree in a
model of CH, and let `R` be a definable iterand which satisfies the isomorphism condition, has
small names, and preserves `X`. There is a countable support iteration of length `ω₂` which mixes
`R` with posets on `ω₁`, such that in the last model `X` is a Souslin tree and Martin's axiom at
`ℵ₁` holds for the posets whose product with `X` is ccc. -/
theorem martinAxiomFor_withMartin {X : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hT : IsBinarySouslinTreeIn M.carrier X) (hC : IsCode (b3SouslinTreePoset X hX hT) θ Λ f h)
    (hCH : CHIn M.carrier) (hRp : Supplies R fun N Q ↦ IsPicIn N.carrier Q)
    (hRs : ∀ γ, ∀ P : ForcingPoset M.carrier, HasAleph2CC M.carrier P →
      P.P ⊆ PartitionForcing.Small M.carrier →
        R.stageB γ P.P P.le ⊆ PartitionForcing.Small M.carrier)
    (hRt : Supplies R fun N Q ↦ IsBinarySouslinTreeIn N.carrier X →
      ∀ H (hH : IsGeneric Q H), IsBinarySouslinTreeIn (N.extend Q hH).carrier X)
    (hbf : ZFSet.IsFunc (aleph2In M.carrier) (PartitionForcing.Small M.carrier) b)
    (hbs : ∀ x ∈ PartitionForcing.Small M.carrier, ∀ α ∈ aleph2In M.carrier,
      ∃ β ∈ aleph2In M.carrier, α ⊆ β ∧ ZFSet.pair β x ∈ b)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (withMartin hΛ hb R) (ZFSet.mem_insert _ _)) G) :
    ∃ (hXN : X ∈ (M.extend _ hG).carrier) (hTN : IsBinarySouslinTreeIn (M.extend _ hG).carrier X),
      MartinAxiomFor (M.extend _ hG).carrier (b3SouslinTreePoset X hXN hTN) := by
  have hAll := allPic_withMartin hΛ hb hC hRp
  exact ⟨subset_genericExtension _ hG.one_mem hX,
    souslin_withMartin hΛ hb hX hT hC hAll hRt _ hG,
    (usesMartin_withMartin hΛ hb (isFunction_of_isFunc hbf)).martinAxiomFor hΛ hb hC hAll hCH
      (small_withMartin hΛ hb hAll hCH hRs) hbf hbs hG⟩

end TopologyByExample.Forcing.CodedMartin
