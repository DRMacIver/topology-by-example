/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Solutions.TsabanDSpace.Construction
public import TopologyByExample.Theorems.Paracompactness

/-!
# Tsaban (2026): consistent negative resolution of the D-space problem under CH

This file formalizes Theorem 1.1 and its main covering-property consequences from
Boaz Tsaban, *A consistent solution of the D-space Problem* (arXiv:2609.08039, September 2026):

Assuming the Continuum Hypothesis (`𝔠 = ℵ₁`), there exists a zero-dimensional (hence regular,
`T₁`, `T₂`, `T₃.₅`), hereditarily Lindelöf (hence Lindelöf, paracompact, subparacompact)
topological space `X` that is not a D-space.

Combined with the library's certified consistency of CH (`Forcing.chIndependentOfZFC`), this
gives consistent negative answers under CH to:

* `TBE-OP-0012` (`VanDouwenLindelofDSpace`): van Douwen's Lindelöf D-space problem.
* `TBE-OP-0152` (`EisworthHereditarilyLindelofIsDSpace`): hereditarily Lindelöf D-space problem.
* `TBE-OP-0269` (`GruenhageParacompactDSpace`): paracompact Hausdorff D-space problem.
* `TBE-OP-0297` (`GruenhageSubparacompactDSpace`): regular subparacompact D-space problem.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TsabanDSpace

open SetTheoreticFlagship Opit2Ch01To17 Forcing

/-- Every regular Lindelöf space is subparacompact: every open cover has a countable closed
refinement, and each singleton closed family is discrete. -/
theorem isSubparacompact_of_regular_lindelof (X : Type) [TopologicalSpace X]
    [RegularSpace X] [LindelofSpace X] : IsSubparacompact X := by
  classical
  intro 𝒰 h𝒰o h𝒰cov
  -- For each `x ∈ X`, pick `U x ∈ 𝒰` containing `x` and a closed neighborhood `F x ⊆ U x`.
  have hex : ∀ x : X, ∃ (V : Set X) (U : Set X), U ∈ 𝒰 ∧ IsOpen V ∧ x ∈ V ∧ closure V ⊆ U := by
    intro x
    have hx : x ∈ ⋃₀ 𝒰 := h𝒰cov.symm ▸ mem_univ x
    obtain ⟨U, hU𝒰, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨F, ⟨hFx, hFcl⟩, hFU⟩ := (closed_nhds_basis x).mem_iff.mp ((h𝒰o U hU𝒰).mem_nhds hxU)
    obtain ⟨V, hVF, hVo, hxV⟩ := mem_nhds_iff.mp hFx
    exact ⟨V, U, hU𝒰, hVo, hxV, (closure_minimal hVF hFcl).trans hFU⟩
  choose V U hU𝒰 hVo hxV hVcl using hex
  -- By Lindelöfness, extract a countable subcover `{V x | x ∈ S}`.
  obtain ⟨S, hScnt, hScov⟩ :=
    isLindelof_univ.elim_countable_subcover V hVo (fun x _ ↦ mem_iUnion.mpr ⟨x, hxV x⟩)
  by_cases hSne : S.Nonempty
  · have : Countable S := hScnt.to_subtype
    have : Nonempty S := hSne.to_subtype
    obtain ⟨enum, henum⟩ := exists_surjective_nat S
    refine ⟨fun _ ↦ Unit, fun n _ ↦ closure (V (enum n).val), fun n ↦ ?_, ?_⟩
    · refine ⟨fun x ↦ ⟨univ, isOpen_univ, mem_univ x, fun _ _ _ _ ↦ rfl⟩,
        fun _ ↦ ⟨isClosed_closure, U (enum n).val, hU𝒰 (enum n).val, hVcl (enum n).val⟩⟩
    · ext x
      simp only [mem_iUnion, mem_univ, iff_true]
      obtain ⟨s, hsS, hxs⟩ := mem_iUnion₂.mp (hScov (mem_univ x))
      obtain ⟨n, hn⟩ := henum ⟨s, hsS⟩
      exact ⟨n, (), subset_closure (by simpa [congrArg Subtype.val hn] using hxs)⟩
  · rw [not_nonempty_iff_eq_empty] at hSne
    refine ⟨fun _ ↦ Empty, fun _ e ↦ e.elim, fun _ ↦
      ⟨fun x ↦ ⟨univ, isOpen_univ, mem_univ x, fun i ↦ i.elim⟩, fun e ↦ e.elim⟩, ?_⟩
    ext x
    have hx := hScov (mem_univ x)
    simp [hSne] at hx

/-- Under CH, `VanDouwenLindelofDSpace` (`TBE-OP-0012`) fails. -/
theorem not_vanDouwen_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ VanDouwenLindelofDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := exists_hereditarilyLindelof_not_isDSpace_of_ch hCH
  intro h
  exact hnotD (h X inferInstance inferInstance inferInstance)

/-- Under CH, `EisworthHereditarilyLindelofIsDSpace` (`TBE-OP-0152`) fails. -/
theorem not_eisworth_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ EisworthHereditarilyLindelofIsDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := exists_hereditarilyLindelof_not_isDSpace_of_ch hCH
  intro h
  exact hnotD (h X inferInstance inferInstance hHL)

/-- Under CH, `GruenhageParacompactDSpace` (`TBE-OP-0269`) fails. -/
theorem not_gruenhageParacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ GruenhageParacompactDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := exists_hereditarilyLindelof_not_isDSpace_of_ch hCH
  have : ParacompactSpace X := ParacompactSpace.of_regularSpace_of_lindelofSpace
  intro h
  exact hnotD (h X inferInstance this)

/-- Under CH, `GruenhageSubparacompactDSpace` (`TBE-OP-0297`) fails. -/
theorem not_gruenhageSubparacompact_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    ¬ GruenhageSubparacompactDSpace := by
  obtain ⟨X, hHL, hnotD⟩ := exists_hereditarilyLindelof_not_isDSpace_of_ch hCH
  have hSub : IsSubparacompact X := isSubparacompact_of_regular_lindelof X
  intro h
  exact hnotD (h X inferInstance inferInstance hSub)

/-- Certified consistency of CH (`𝔠 = ℵ₁`), witnessing that each of the four D-space statements
above is refutable under a hypothesis consistent with ZFC. -/
def chConsistent : ConsistentWithZFC (Cardinal.continuum.{0} = ℵ₁) :=
  chIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Solutions.TsabanDSpace
