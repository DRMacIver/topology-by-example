/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CofiniteReal
public import TopologyByExample.Spaces.OmegaOne

/-!
# TBE-OP-5234: T1, not T2, not connected, locally connected, seq compact, not WLC

We prove the row using `SigmaProdI ⊕ CofiniteTopology ℝ`, where `SigmaProdI` is the `Σ`-product
`{f : OmegaOne → [0, 1] // {α | f α ≠ 0}.Countable}` inside `[0, 1]^{ω₁}`. Every basic cylinder
box in `SigmaProdI` is convex (hence path connected), every sequence has countable combined
support and thus a convergent subsequence, and no compact subset has nonempty interior (its
closure in `[0, 1]^{ω₁}` would contain a function of uncountable support). Taking the disjoint
sum with the sequentially compact, locally connected, `T₁` non-`T₂` space `CofiniteTopology ℝ`
yields all properties of the row. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5234

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private abbrev SigmaProdI : Type :=
  {f : OmegaOne → unitInterval // {α : OmegaOne | f α ≠ 0}.Countable}

private noncomputable def zeroSigma : SigmaProdI :=
  ⟨fun _ ↦ 0, by simp⟩

private theorem locallyConnectedSpace_sigmaProdI : LocallyConnectedSpace SigmaProdI := by
  refine ⟨fun x ↦ ?_⟩
  let B : Set (Set SigmaProdI) :=
    {U | ∃ (F : Finset OmegaOne) (a b : OmegaOne → ℝ),
      (∀ α ∈ F, a α < (x.val α : ℝ) ∧ (x.val α : ℝ) < b α) ∧
      U = {y : SigmaProdI | ∀ α ∈ F, a α < (y.val α : ℝ) ∧ (y.val α : ℝ) < b α}}
  have hmem : ∀ U ∈ B, x ∈ U := by
    rintro U ⟨F, a, b, hF, rfl⟩
    exact hF
  have hopen : ∀ U ∈ B, IsOpen U := by
    rintro U ⟨F, a, b, _, rfl⟩
    have heq : {y : SigmaProdI | ∀ α ∈ F, a α < (y.val α : ℝ) ∧ (y.val α : ℝ) < b α} =
        ⋂ α ∈ F, {y : SigmaProdI | a α < (y.val α : ℝ) ∧ (y.val α : ℝ) < b α} := by
      ext y; simp
    rw [heq]
    refine isOpen_biInter_finset fun α _ ↦ ?_
    have hc : Continuous (fun y : SigmaProdI ↦ (y.val α : ℝ)) :=
      continuous_subtypeVal.comp ((continuous_apply α).comp continuous_subtypeVal)
    exact (isOpen_lt continuous_const hc).inter (isOpen_lt hc continuous_const)
  have hconn : ∀ U ∈ B, IsConnected U := by
    rintro U ⟨F, a, b, hF, rfl⟩
    refine ⟨⟨x, hF⟩, isPreconnected_iff_subset_of_disjoint.2 ?_⟩
    -- Even better: show U is path-connected via straight lines to x!
    have hpc : IsPathConnected
        {y : SigmaProdI | ∀ α ∈ F, a α < (y.val α : ℝ) ∧ (y.val α : ℝ) < b α} := by
      refine ⟨x, hF, fun y hy ↦ ?_⟩
      let seg : unitInterval → OmegaOne → unitInterval := fun t α ↦
        ⟨(1 - (t : ℝ)) * (x.val α : ℝ) + (t : ℝ) * (y.val α : ℝ),
          add_nonneg (mul_nonneg (sub_nonneg.2 t.property.2) (x.val α).property.1)
            (mul_nonneg t.property.1 (y.val α).property.1),
          by nlinarith [t.property.1, t.property.2, (x.val α).property.1, (x.val α).property.2,
            (y.val α).property.1, (y.val α).property.2]⟩
      let γfun : unitInterval → SigmaProdI := fun t ↦
        ⟨seg t, by
          have hsub : {α : OmegaOne | seg t α ≠ 0} ⊆
              {α | x.val α ≠ 0} ∪ {α | y.val α ≠ 0} := by
            intro α hα
            by_contra h
            have hx0' : x.val α = 0 := by
              by_contra hne; exact h (Or.inl hne)
            have hy0' : y.val α = 0 := by
              by_contra hne; exact h (Or.inr hne)
            apply hα
            apply Subtype.ext
            have hx0 : (x.val α : ℝ) = 0 := congrArg Subtype.val hx0'
            have hy0 : (y.val α : ℝ) = 0 := congrArg Subtype.val hy0'
            simp [seg, hx0, hy0]
          exact (x.property.union y.property).mono hsub⟩
      have hcont : Continuous γfun := by
        refine Continuous.subtype_mk (continuous_pi fun α ↦ Continuous.subtype_mk ?_ _) _
        exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)
      refine ⟨{
        toFun := γfun
        continuous_toFun := hcont
        source' := Subtype.ext (funext fun α ↦ Subtype.ext (by simp [γfun, seg]))
        target' := Subtype.ext (funext fun α ↦ Subtype.ext (by simp [γfun, seg])) },
        fun t α hα ↦ ?_⟩
      have hxα := hF α hα
      have hyα := hy α hα
      change a α < (1 - (t : ℝ)) * (x.val α : ℝ) + (t : ℝ) * (y.val α : ℝ) ∧
        (1 - (t : ℝ)) * (x.val α : ℝ) + (t : ℝ) * (y.val α : ℝ) < b α
      rcases eq_or_lt_of_le t.property.1 with ht0 | ht0
      · rw [← ht0]; simp [hxα]
      · rcases eq_or_lt_of_le t.property.2 with ht1 | ht1
        · rw [ht1]; simp [hyα]
        · constructor <;> nlinarith
    exact isPreconnected_iff_subset_of_disjoint.1 hpc.isConnected.isPreconnected
  have hbasis : (nhds x).HasBasis (fun U ↦ U ∈ B) id := by
    refine ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨U, hUB, hUW⟩ ↦
      Filter.mem_of_superset ((hopen U hUB).mem_nhds (hmem U hUB)) hUW⟩⟩
    rw [nhds_induced, Filter.mem_comap] at hW
    obtain ⟨V, hV, hVW⟩ := hW
    rw [nhds_pi, Filter.mem_pi'] at hV
    obtain ⟨F, t, ht, hFt⟩ := hV
    have hstep : ∀ α : OmegaOne, ∃ a b : ℝ,
        a < (x.val α : ℝ) ∧ (x.val α : ℝ) < b ∧
        ∀ r : unitInterval, a < (r : ℝ) → (r : ℝ) < b → r ∈ t α := fun α ↦ by
      obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (ht α)
      refine ⟨(x.val α : ℝ) - ε, (x.val α : ℝ) + ε, by linarith, by linarith, fun r hr1 hr2 ↦ ?_⟩
      apply hball
      change |(r : ℝ) - (x.val α : ℝ)| < ε
      rw [abs_lt]
      constructor <;> linarith
    choose a b ha hb hab using hstep
    refine ⟨{y : SigmaProdI | ∀ α ∈ F, a α < (y.val α : ℝ) ∧ (y.val α : ℝ) < b α},
      ⟨F, a, b, fun α _ ↦ ⟨ha α, hb α⟩, rfl⟩, fun y hy ↦ hVW (hFt fun α hα ↦ ?_)⟩
    exact hab α (y.val α) (hy α hα).1 (hy α hα).2
  refine ⟨fun V ↦ ⟨fun hV ↦ ?_, fun ⟨U, ⟨hUo, hxU, _⟩, hUV⟩ ↦
    Filter.mem_of_superset (hUo.mem_nhds hxU) hUV⟩⟩
  obtain ⟨U, hUB, hUV⟩ := hbasis.mem_iff.1 hV
  exact ⟨U, ⟨hopen U hUB, hmem U hUB, hconn U hUB⟩, hUV⟩

private theorem seqCompactSpace_sigmaProdI : SeqCompactSpace SigmaProdI := by
  rw [seqCompactSpace_iff]
  intro u _
  let S : Set OmegaOne := ⋃ n : ℕ, {α : OmegaOne | (u n).val α ≠ 0}
  have hScnt : S.Countable := Set.countable_iUnion fun n ↦ (u n).property
  have : Countable S := hScnt.to_subtype
  let v : ℕ → (S → unitInterval) := fun n α ↦ (u n).val α.val
  have : FirstCountableTopology (S → unitInterval) := inferInstance
  have : SeqCompactSpace (S → unitInterval) := inferInstance
  obtain ⟨g₀, -, φ, hφ, hlim⟩ :=
    (SeqCompactSpace.isSeqCompact_univ (X := S → unitInterval)) (x := v) (fun _ ↦ Set.mem_univ _)
  classical
  let g : OmegaOne → unitInterval := fun α ↦ if h : α ∈ S then g₀ ⟨α, h⟩ else 0
  have hgcnt : {α : OmegaOne | g α ≠ 0}.Countable :=
    hScnt.mono fun α hα ↦ by
      by_contra h
      exact hα (by simp [g, h])
  refine ⟨⟨g, hgcnt⟩, Set.mem_univ _, φ, hφ, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro α
  by_cases hα : α ∈ S
  · have := (tendsto_pi_nhds.1 hlim) ⟨α, hα⟩
    simpa [v, g, hα] using this
  · have hzero : ∀ k : ℕ, (u (φ k)).val α = 0 := fun k ↦ by
      by_contra hne
      exact hα (Set.mem_iUnion.2 ⟨φ k, hne⟩)
    simp [g, hα, hzero]

private theorem not_weaklyLocallyCompactSpace_sigmaProdI :
    ¬WeaklyLocallyCompactSpace SigmaProdI := by
  intro h
  obtain ⟨K, hK, hKnhd⟩ := h.exists_compact_mem_nhds zeroSigma
  rw [nhds_induced, Filter.mem_comap] at hKnhd
  obtain ⟨V, hV, hVK⟩ := hKnhd
  rw [nhds_pi, Filter.mem_pi'] at hV
  obtain ⟨F, t, ht, hFt⟩ := hV
  classical
  let f₀ : OmegaOne → unitInterval := fun α ↦ if α ∈ F then 0 else 1
  have hf₀not : ¬{α : OmegaOne | f₀ α ≠ 0}.Countable := by
    intro hcnt
    have huniv : (Set.univ : Set OmegaOne) ⊆ (F : Set OmegaOne) ∪ {α | f₀ α ≠ 0} := fun α _ ↦ by
      by_cases hα : α ∈ F
      · exact Or.inl hα
      · exact Or.inr (by simp [f₀, hα])
    have hOcnt : (Set.univ : Set OmegaOne).Countable :=
      (F.countable_toSet.union hcnt).mono huniv
    exact not_countable (Set.countable_univ_iff.1 hOcnt)
  have hKcl : IsClosed (Subtype.val '' K : Set (OmegaOne → unitInterval)) :=
    (hK.image continuous_subtypeVal).isClosed
  have hf₀cl : f₀ ∈ closure (Subtype.val '' K : Set (OmegaOne → unitInterval)) := by
    rw [mem_closure_iff_nhds]
    intro W hW
    rw [nhds_pi, Filter.mem_pi'] at hW
    obtain ⟨G, s, hs, hGs⟩ := hW
    let g : OmegaOne → unitInterval := fun α ↦ if α ∈ G \ F then 1 else 0
    have hgcnt : {α : OmegaOne | g α ≠ 0}.Countable :=
      ((G \ F : Finset OmegaOne).countable_toSet).mono fun α hα ↦ by
        by_contra h
        have h' : α ∉ G \ F := h
        apply hα
        dsimp only [g]
        split_ifs
        rfl
    have hgK : (⟨g, hgcnt⟩ : SigmaProdI) ∈ K := by
      apply hVK
      apply hFt
      intro α hα
      have hα' : α ∉ G \ F := fun h ↦ (Finset.mem_sdiff.1 h).2 hα
      have hg0 : g α = 0 := by
        dsimp only [g]
        split_ifs
        rfl
      change g α ∈ t α
      rw [hg0]
      exact mem_of_mem_nhds (ht α)
    refine ⟨g, hGs fun α hα ↦ ?_, ⟨⟨g, hgcnt⟩, hgK, rfl⟩⟩
    have hgeq : g α = f₀ α := by
      dsimp only [g, f₀]
      by_cases hαF : α ∈ F
      · have hα' : α ∉ G \ F := fun h ↦ (Finset.mem_sdiff.1 h).2 hαF
        split_ifs
        rfl
      · have hα' : α ∈ G \ F := Finset.mem_sdiff.2 ⟨hα, hαF⟩
        split_ifs
        rfl
    rw [hgeq]
    exact mem_of_mem_nhds (hs α)
  rw [hKcl.closure_eq] at hf₀cl
  rcases hf₀cl with ⟨y, -, hy⟩
  exact hf₀not (hy ▸ y.property)

/-- TBE-OP-5234 holds: `SigmaProdI ⊕ CofiniteTopology ℝ` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x106T1AndNotT2AndNotConnectedAndLocallyConnectedAndH2977DF := by
  have : Nonempty SigmaProdI := ⟨zeroSigma⟩
  have : LocallyConnectedSpace SigmaProdI := locallyConnectedSpace_sigmaProdI
  have : SeqCompactSpace SigmaProdI := seqCompactSpace_sigmaProdI
  have : LocallyPathConnectedSpace (_root_.CofiniteTopology ℝ) :=
    CofiniteReal.locallyPathConnectedSpace
  have : LocallyConnectedSpace (_root_.CofiniteTopology ℝ) := inferInstance
  have : SeqCompactSpace (_root_.CofiniteTopology ℝ) := CofiniteReal.seqCompactSpace
  refine ⟨SigmaProdI ⊕ _root_.CofiniteTopology ℝ, inferInstance,
    not_preconnectedSpace_sum,
    locallyConnectedSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    seqCompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    t1Space_sum_iff.2 ⟨inferInstance, inferInstance⟩,
    fun h ↦ CofiniteReal.not_t2Space (t2Space_sum_iff.1 h).2,
    fun h ↦ not_weaklyLocallyCompactSpace_sigmaProdI (weaklyLocallyCompactSpace_sum_iff.1 h).1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5234
