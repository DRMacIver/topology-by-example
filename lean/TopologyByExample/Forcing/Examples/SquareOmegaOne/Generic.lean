/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SquareOmegaOne.Density
public import TopologyByExample.Forcing.Examples.SquareOmegaOne.Preservation
public import TopologyByExample.Forcing.Mostowski

/-!
# The generic closure-free square sequence

The union of a generic filter on `sqPoset M` is a closure-free square sequence on `ω₂^M`, and
`ω₂^M` is still `ω₂` in the extension. Hence the generic extension of a countable transitive model
satisfies `SquareOmegaOneIn`, and there is a countable transitive model of it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section Generic

theorem sqClause_mono {M M' : Set ZFSet.{u}} (hS : M ⊆ M') {C β : ZFSet.{u}}
    (h : SqClause M C β) : SqClause M' C β := by
  refine ⟨h.1, h.2.1, fun c hc => ?_, h.2.2.2⟩
  obtain ⟨f, hfM, hf⟩ := h.2.2.1 c hc
  exact ⟨f, hS hfM, hf⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of conditions whose top is at least `β` is in `M`. -/
theorem sqDense_set_mem {β : ZFSet.{u}} (hβ : β ∈ M) :
    ZFSet.sep (fun q => ∀ z ∈ M, TopRel M q z → β ⊆ z) (sqCondSet M) ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hD : Definable1 M (fun q => ∀ z ∈ M, TopRel M q z → β ⊆ z) :=
    (DefinablePred.all ((definablePred_topRel 1 0).imp
      ((Delta0Pred.subset hT hNe 0 1).spec hβ).toDefinable)).of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hD sqCondSet_mem

/-- The generic extension satisfies the closure-free square principle. -/
theorem squareOmegaOneIn_extend (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (sqPoset M.carrier) G) :
    SquareOmegaOneIn (M.extend (sqPoset M.carrier) hG).carrier := by
  let poset := sqPoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have h2eq := sqPoset_aleph2In_eq M hG
  have hGc : ∀ p ∈ G, IsSqCond M.carrier p := fun p hp =>
    (mem_sqCondSet_iff.mp (hG.subset hp)).2
  let C := ZFSet.sUnion (genericSet poset G)
  have hCMG : C ∈ MG := TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset
    hG.toIsFilter)
  have hmemC : ∀ z, z ∈ C ↔ ∃ p ∈ G, z ∈ p := fun z => by
    rw [ZFSet.mem_sUnion]
    exact ⟨fun ⟨p, hp, hz⟩ => ⟨p, (mem_genericSet hG.subset).mp hp, hz⟩,
      fun ⟨p, hp, hz⟩ => ⟨p, (mem_genericSet hG.subset).mpr hp, hz⟩⟩
  have hsubC : ∀ p ∈ G, p ⊆ C := fun p hp z hz => (hmemC z).mpr ⟨p, hp, hz⟩
  -- `C` is a function
  have hCfun : IsFunction C := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
    · obtain ⟨p, hp, hz⟩ := (hmemC z).mp hz
      exact (hGc p hp).1.1 z hz
    · obtain ⟨p, hp, h₁⟩ := (hmemC _).mp h₁
      obtain ⟨q, hq, h₂⟩ := (hmemC _).mp h₂
      obtain ⟨r, hrP, hrp, hrq⟩ := hG.toIsFilter.compat hp hq
      have hr : IsSqCond M.carrier r := (mem_sqCondSet_iff.mp hrP).2
      rcases (hGc p hp).subset_or_subset (hGc q hq)
        (subset_of_sqPoset_le hrp) (subset_of_sqPoset_le hrq) hr.1 with h | h
      · exact (hGc q hq).1.2 a b₁ b₂ (h h₁) h₂
      · exact (hGc p hp).1.2 a b₁ b₂ h₁ (h h₂)
  -- every `β ∈ ω₂` lies in the domain of some condition of `G`
  have hexq : ∀ β ∈ aleph2In M.carrier, ∃ q ∈ G, β ∈ dom q := by
    intro β hβ
    have hβM : β ∈ M.carrier := TransitiveModel.trans aleph2In_mem hβ
    have hDM := sqDense_set_mem hβM
    have hdense : poset.IsDense (ZFSet.sep (fun q => ∀ z ∈ M.carrier, TopRel M.carrier q z →
        β ⊆ z) (sqCondSet M.carrier)) := by
      intro s hs
      obtain ⟨q, hq, hsq, hβq⟩ := sqPoset_dense_top β hβ s hs
      have hqc := mem_sqCondSet_iff.mp hq
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hq, fun z _ hz => ?_⟩, sqPoset_le_of_subset hq hs hsq⟩
      rw [(topRel_iff hqc.2).mp hz]
      exact hβq
    obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hDM hdense
    obtain ⟨hqP, hqt⟩ := ZFSet.mem_sep.mp hqD
    have hqc := mem_sqCondSet_iff.mp hqP
    refine ⟨q, hqG, ?_⟩
    rw [hqc.2.dom_eq]
    exact ord_mem_zfSucc_of_subset ((isOrdinal_aleph2In (M := M.carrier)).mem hβ)
      hqc.2.isOrdinal_top (hqt _ (TransitiveModel.trans aleph2In_mem hqc.2.top_mem)
        ((topRel_iff hqc.2).mpr rfl))
  have hdomC : ∀ β ∈ aleph2In M.carrier, β ∈ dom C := by
    intro β hβ
    obtain ⟨q, hqG, hβq⟩ := hexq β hβ
    obtain ⟨b, hb⟩ := mem_dom.mp hβq
    exact mem_dom.mpr ⟨b, hsubC q hqG hb⟩
  have hCsub : ∀ z ∈ C, ∃ a b, z = ZFSet.pair a b ∧ a ∈ aleph2In M.carrier ∧
      b ∈ TransitiveModel.powersetIn M.carrier (aleph2In M.carrier) := by
    intro z hz
    obtain ⟨p, hp, hzp⟩ := (hmemC z).mp hz
    have hpP := hG.subset hp
    have := (mem_sqCondSet_iff.mp hpP).2.subset_prod (mem_sqCondSet_iff.mp hpP).1 hzp
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp this
    exact ⟨a, b, rfl, ha, hb⟩
  have hCfunc : ZFSet.IsFunc (aleph2In MG) (TransitiveModel.powersetIn MG (aleph2In MG)) C := by
    rw [h2eq]
    refine ⟨fun z hz => ?_, fun a ha => ?_⟩
    · obtain ⟨a, b, rfl, ha, hb⟩ := hCsub z hz
      refine ZFSet.pair_mem_prod.mpr ⟨ha, ?_⟩
      obtain ⟨hbM, hbsub⟩ := (TransitiveModel.mem_powersetIn aleph2In_mem).mp hb
      exact (TransitiveModel.mem_powersetIn (hSub aleph2In_mem)).mpr ⟨hSub hbM, hbsub⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp (hdomC a ha)
      exact ⟨b, hb, fun b' hb' => hCfun.2 a b' b hb' hb⟩
  -- the clauses
  refine ⟨C, hCMG, hCfunc, fun β hβ => ?_⟩
  rw [h2eq] at hβ
  obtain ⟨q, hqG, hβq⟩ := hexq β hβ
  have hqc := hGc q hqG
  have hqC : q ⊆ C := hsubC q hqG
  refine (sqClause_congr (fun μ hμ => ?_)).mp (sqClause_mono hSub (hqc.2.2 β hβq))
  exact (apply_eq_of_subset hqc.1 hCfun hqC (hqc.zfSucc_subset_dom hβq hμ)).symm

/-- There is a countable transitive model of the closure-free square principle. -/
theorem exists_ctm_squareOmegaOne : ∃ M : CTM.{0}, SquareOmegaOneIn M.carrier := by
  obtain ⟨M⟩ := exists_ctm.{0}
  have : TransitiveModel M.carrier := M.model
  obtain ⟨G, hG, _⟩ := exists_generic M (sqPoset M.carrier) (sqPoset M.carrier).one_mem_P
  exact ⟨M.extend (sqPoset M.carrier) hG, squareOmegaOneIn_extend M hG⟩

end Generic

end TopologyByExample.Forcing
