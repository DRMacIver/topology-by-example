/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SharpBouquetSeparation
public import TopologyByExample.Theorems.SharpBouquetCovering
public import TopologyByExample.Theorems.ConeBlowUpCovering

/-!
# Separation and connectedness laws for product-collar bouquets

Let `Z` be the product-collar bouquet of copies of a model `Y` over a base `B`, attached along a
set `P ⊆ Y` of ports all of whose subsets are closed.

## Main results

* `TopologyByExample.SharpBouquet.functionallyHausdorffSpace_iff`: over a completely regular
  Hausdorff model, `Z` is functionally Hausdorff exactly when `B` is.
* `TopologyByExample.SharpBouquet.semiregularSpace`: over a regular model in which the attaching
  port is not isolated, `Z` is semiregular, for every base `B`.
* `TopologyByExample.SharpBouquet.not_stronglyConnectedSpace`,
  `TopologyByExample.SharpBouquet.not_pseudocompactSpace`,
  `TopologyByExample.SharpBouquet.not_countableChainCondition`: failures inherited from the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample

namespace SharpBouquet

open PortBouquet (Other)

variable {Y : Type} {P : Set Y} (B : Type*) (p₀ : P) (p₁ : Other p₀)
variable [TopologicalSpace Y] [TopologicalSpace B]

/-! ### Images of the model -/

omit [TopologicalSpace Y] [TopologicalSpace B] in
/-- The projection onto the model is surjective. -/
theorem surjective_project [Nonempty B] (loose : Bool) :
    Function.Surjective (project B p₀ p₁ loose) := fun y ↦
  ⟨_, project_copy B p₀ p₁ loose (Classical.arbitrary B) y⟩

/-- A nonconstant real function on the model gives one on the bouquet. -/
theorem not_stronglyConnectedSpace [Nonempty B] (loose : Bool) (h : ¬StronglyConnectedSpace Y) :
    ¬StronglyConnectedSpace (Space B p₀ p₁ loose) := fun hs ↦ h ⟨fun f y z ↦ by
  have := hs.apply_eq_apply (f.comp ⟨_, continuous_project B p₀ p₁ loose⟩)
    (copy B p₀ p₁ loose (Classical.arbitrary B) y) (copy B p₀ p₁ loose (Classical.arbitrary B) z)
  simpa using this⟩

/-- If the model is not pseudocompact, no bouquet over a nonempty base is. -/
theorem not_pseudocompactSpace [Nonempty B] (loose : Bool) (h : ¬PseudocompactSpace Y) :
    ¬PseudocompactSpace (Space B p₀ p₁ loose) := fun _ ↦
  h (.of_surjective (continuous_project B p₀ p₁ loose) (surjective_project B p₀ p₁ loose))

/-- If the model has an uncountable disjoint family of nonempty open sets, so has every bouquet
over a nonempty base. -/
theorem not_countableChainCondition [Nonempty B] (loose : Bool)
    (h : ¬∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ¬∀ S : Set (Set (Space B p₀ p₁ loose)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_of_surjective (continuous_project B p₀ p₁ loose)
    (surjective_project B p₀ p₁ loose) h

/-! ### Functional separation -/

/-- The bouquet over a functionally Hausdorff base is functionally Hausdorff. -/
theorem functionallyHausdorffSpace [T35Space Y] [FunctionallyHausdorffSpace B]
    (hP : ∀ s ⊆ P, IsClosed s) : FunctionallyHausdorffSpace (Space B p₀ p₁ false) := by
  classical
  refine functionallyHausdorffSpace_iff_real.mpr fun x y hxy ↦ ?_
  by_cases hproj : project B p₀ p₁ false x = project B p₀ p₁ false y
  swap
  · obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp
      (inferInstance : FunctionallyHausdorffSpace Y) _ _ hproj
    exact ⟨f.comp ⟨_, continuous_project B p₀ p₁ false⟩, hf⟩
  have bump (z : Y) (G : Set Y) (hG : IsOpen G) (hz : z ∈ G) :
      ∃ (χ : Y → ℝ) (K : Set Y), Continuous χ ∧ IsClosed K ∧ K ⊆ G ∧ χ z = 1 ∧
        ∀ w ∉ K, χ w = 0 := by
    obtain ⟨K, hK, hKc, hKG⟩ := exists_mem_nhds_isClosed_subset (hG.mem_nhds hz)
    obtain ⟨ψ, hψ, hψz, hψ1⟩ := CompletelyRegularSpace.completely_regular z (interior K)ᶜ
      isOpen_interior.isClosed_compl (not_not.mpr (mem_interior_iff_mem_nhds.mpr hK))
    refine ⟨fun w ↦ 1 - (ψ w : ℝ), K, continuous_const.sub (continuous_subtypeVal.comp hψ), hKc,
      hKG, by simp [hψz], fun w hw ↦ ?_⟩
    have : ψ w = 1 := hψ1 fun h ↦ hw (interior_subset h)
    simp [this]
  rcases cases_point B p₀ p₁ false x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, z, hz, rfl⟩
  · rcases cases_point B p₀ p₁ false y with ⟨d, rfl⟩ | ⟨q, rfl⟩ | ⟨d, w, hw, rfl⟩
    · obtain ⟨g, hg⟩ := functionallyHausdorffSpace_iff_real.mp ‹FunctionallyHausdorffSpace B› b d
        fun h ↦ hxy (h ▸ rfl)
      obtain ⟨χ, K, hχ, hKc, hKG, hχp, hχK⟩ := bump p₀.val (P \ {p₀.val})ᶜ
        (hP _ sdiff_subset).isOpen_compl fun h ↦ h.2 rfl
      have hqK (q : Other p₀) : q.point.val ∉ K := fun h ↦
        hKG h ⟨q.point.property, fun h' ↦ q.ne (Subtype.ext h')⟩
      have hp (e : B) : g e * χ p₀.val = g e := by rw [hχp, mul_one]
      have hq (e : B) (q : Other p₀) : g e * χ q.point.val = 0 := by
        rw [hχK _ (hqK q), mul_zero]
      refine ⟨⟨labelFun B p₀ p₁ false g (fun _ ↦ 0) (fun e w ↦ g e * χ w),
        continuous_labelFun B p₀ p₁ hp hq (fun e ↦ continuous_const.mul hχ)
          (fun _ ↦ ((g.continuous.comp continuous_fst).mul
            (hχ.comp continuous_snd)).continuousAt)
          (fun q ↦ ⟨Kᶜ, hKc.isOpen_compl, hqK q, fun e w hw ↦ by rw [hχK w hw, mul_zero]⟩) hP⟩, ?_⟩
      exact hg
    · rw [project_base, project_shared] at hproj
      exact (q.ne (Subtype.ext hproj.symm)).elim
    · rw [project_base, project_copy] at hproj
      exact (hw (hproj ▸ p₀.property)).elim
  · exact (hxy (eq_shared_of_project_eq B p₀ p₁ false q
      (hproj.symm.trans (project_shared B p₀ p₁ false q))).symm).elim
  · rcases cases_point B p₀ p₁ false y with ⟨d, rfl⟩ | ⟨q, rfl⟩ | ⟨d, w, hw, rfl⟩
    · rw [project_base, project_copy] at hproj
      exact (hz (hproj ▸ p₀.property)).elim
    · rw [project_copy, project_shared] at hproj
      exact (hz (hproj ▸ q.point.property)).elim
    · rw [project_copy, project_copy] at hproj
      subst hproj
      have hbd : d ≠ b := fun h ↦ hxy (h ▸ rfl)
      obtain ⟨χ, K, hχ, hKc, hKG, hχz, hχK⟩ := bump z Pᶜ (hP P Subset.rfl).isOpen_compl hz
      have h0 (e : B) (w : Y) (hw : w ∉ K) : (if e = b then χ w else 0) = 0 := by
        split_ifs
        exacts [hχK w hw, rfl]
      have hpK (p : P) : p.val ∉ K := fun h ↦ hKG h p.property
      refine ⟨⟨labelFun B p₀ p₁ false (fun _ ↦ (0 : ℝ)) (fun _ ↦ 0)
        (fun e w ↦ if e = b then χ w else 0),
        continuous_labelFun B p₀ p₁ (fun e ↦ h0 e _ (hpK p₀)) (fun e q ↦ h0 e _ (hpK q.point))
          (fun e ↦ by
            split_ifs
            exacts [hχ, continuous_const])
          (fun d ↦ (continuousAt_const : ContinuousAt (fun _ : B × Y ↦ (0 : ℝ)) _).congr ?_)
          (fun q ↦ ⟨Kᶜ, hKc.isOpen_compl, hpK q.point, fun e w hw ↦ h0 e w hw⟩) hP⟩, ?_⟩
      · filter_upwards [prod_mem_nhds univ_mem (hKc.isOpen_compl.mem_nhds (hpK p₀))] with w hw
        exact (h0 w.1 w.2 hw.2).symm
      · rw [ContinuousMap.coe_mk, labelFun_copy B p₀ p₁ false (fun e ↦ h0 e _ (hpK p₀))
            (fun e q ↦ h0 e _ (hpK q.point)),
          labelFun_copy B p₀ p₁ false (fun e ↦ h0 e _ (hpK p₀))
            (fun e q ↦ h0 e _ (hpK q.point)),
          ite_eq_left rfl, ite_eq_right hbd, hχz]
        exact one_ne_zero

/-- The bouquet is functionally Hausdorff exactly when its base is. -/
theorem functionallyHausdorffSpace_iff [T35Space Y] (hP : ∀ s ⊆ P, IsClosed s) :
    FunctionallyHausdorffSpace (Space B p₀ p₁ false) ↔ FunctionallyHausdorffSpace B :=
  ⟨fun _ ↦ .of_injective_continuous (injective_base B p₀ p₁ false)
    (continuous_base B p₀ p₁ false), fun _ ↦ functionallyHausdorffSpace B p₀ p₁ hP⟩

/-- If the base is not a Urysohn space, neither is the bouquet. -/
theorem not_t25Space (hP : ∀ s ⊆ P, IsClosed s) (loose : Bool) (h : ¬T25Space B) :
    ¬T25Space (Space B p₀ p₁ loose) := fun _ ↦
  h (isClosedEmbedding_base B p₀ p₁ loose hP).isEmbedding.t25Space

/-! ### Semiregularity -/

/-- Over a regular model in which the attaching port is not isolated, the bouquet is semiregular,
whatever its base. -/
theorem semiregularSpace [RegularSpace Y] (hP : ∀ s ⊆ P, IsClosed s)
    (hp₀ : (𝓝[≠] p₀.val).NeBot) : SemiregularSpace (Space B p₀ p₁ false) := by
  refine semiregularSpace_of_interior_closure fun x W hW hx ↦ ?_
  have hPo : IsOpen Pᶜ := (hP P Subset.rfl).isOpen_compl
  rcases cases_point B p₀ p₁ false x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
  · obtain ⟨U₀, V, hU₀, hV, hpU₀, hbV, hsub⟩ := hW.2.1 b hx
    obtain ⟨U, hU, hpU, hUG⟩ := regular_shrink
      (hU₀.inter (hP (P \ {p₀.val}) sdiff_subset).isOpen_compl) ⟨hpU₀, fun h ↦ h.2 rfl⟩
    have hcl : closure U ∩ P ⊆ {p₀.val} := fun z hz ↦
      by_contra fun h ↦ (hUG hz.1).2 ⟨hz.2, h⟩
    have hUP : U ∩ P ⊆ {p₀.val} := (inter_subset_inter_left _ subset_closure).trans hcl
    have key {d : B} {y : Y} (hy : y ∉ P)
        (h : copy B p₀ p₁ false d y ∈ closure (collar B p₀ p₁ false U V)) : d ∈ V := by
      obtain ⟨_, ⟨z, hz, rfl⟩, e, he, w, _, hw⟩ := mem_closure_iff.mp h _
        (open_copy B p₀ p₁ false d hPo fun _ h ↦ h) ⟨y, hy, rfl⟩
      exact (sameCopy B p₀ p₁ false hw hz).1 ▸ he
    refine ⟨collar B p₀ p₁ false U V, isOpen_collar B p₀ p₁ false hU hV hUP,
      ⟨b, hbV, p₀.val, hpU, (copy_base B p₀ p₁ false b).symm⟩, fun z hz ↦ ?_⟩
    obtain ⟨d, _, y, hy, rfl⟩ := closure_collar_subset B p₀ p₁ false hcl hP (interior_subset hz)
    refine hsub d ?_ y (hUG hy).1
    by_cases hyP : y ∈ P
    · obtain rfl : y = p₀.val := hcl ⟨hy, hyP⟩
      have hO : IsOpen (copy B p₀ p₁ false d ⁻¹' interior (closure (collar B p₀ p₁ false U V)) ∩
          (P \ {p₀.val})ᶜ) := (isOpen_interior.preimage (continuous_copy B p₀ p₁ false d)).inter
        (hP _ sdiff_subset).isOpen_compl
      obtain ⟨w, hwne, hw⟩ := (hp₀.nonempty_of_mem (inter_mem self_mem_nhdsWithin
        (mem_nhdsWithin_of_mem_nhds (hO.mem_nhds ⟨hz, fun h ↦ h.2 rfl⟩))))
      exact key (fun h ↦ hw.2 ⟨h, hwne⟩) (interior_subset hw.1)
    · exact key hyP (interior_subset hz)
  · rcases hW.2.2 q hx with ⟨h, -⟩ | ⟨U₀, hU₀, hqU₀, hsub⟩
    · exact absurd h Bool.false_ne_true
    obtain ⟨U, hU, hqU, hUG⟩ := regular_shrink
      (hU₀.inter (hP (P \ {q.point.val}) sdiff_subset).isOpen_compl) ⟨hqU₀, fun h ↦ h.2 rfl⟩
    have hcl : closure U ∩ P ⊆ {q.point.val} := fun z hz ↦
      by_contra fun h ↦ (hUG hz.1).2 ⟨hz.2, h⟩
    refine ⟨tube B p₀ p₁ false q U, isOpen_tube B p₀ p₁ false q hU hqU
      ((inter_subset_inter_left _ subset_closure).trans hcl), mem_insert _ _, fun z hz ↦ ?_⟩
    have hz' : project B p₀ p₁ false z ∈ closure U :=
      closure_minimal ((tube_subset_preimage_project B p₀ p₁ false q hqU).trans
        (preimage_mono subset_closure))
        (isClosed_closure.preimage (continuous_project B p₀ p₁ false)) (interior_subset hz)
    by_cases hzP : project B p₀ p₁ false z ∈ P
    · rw [eq_shared_of_project_eq B p₀ p₁ false q (hcl ⟨hz', hzP⟩)]
      exact hx
    · rcases cases_point B p₀ p₁ false z with ⟨d, rfl⟩ | ⟨r, rfl⟩ | ⟨d, y, hy, rfl⟩
      · exact (hzP (by rw [project_base]; exact p₀.property)).elim
      · exact (hzP (by rw [project_shared]; exact r.point.property)).elim
      · rw [project_copy] at hz'
        exact hsub d y (hUG hz').1
  · obtain ⟨U, hU, hyU, hUG⟩ := regular_shrink
      ((hW.preimage (continuous_copy B p₀ p₁ false b)).inter hPo) ⟨hx, hyP⟩
    have hc : IsClosed (copy B p₀ p₁ false b '' closure U) := by
      refine isClosed_of_subset_preimage_project B p₀ p₁ isClosed_closure ?_
        (fun h ↦ (hUG h).2 p₀.property) (fun r _ h ↦ (hUG h).2 r.point.property) fun d ↦ ?_
      · rintro _ ⟨z, hz, rfl⟩
        simpa using hz
      · have : copy B p₀ p₁ false d ⁻¹' (copy B p₀ p₁ false b '' closure U) =
            {z | d = b ∧ z ∈ closure U} := by
          ext z
          constructor
          · rintro ⟨k, hk, he⟩
            obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ false he (hUG hk).2
            exact ⟨rfl, hk⟩
          · rintro ⟨rfl, hz⟩
            exact ⟨z, hz, rfl⟩
        rw [this]
        by_cases hd : d = b <;> simp [hd]
    refine ⟨copy B p₀ p₁ false b '' U, open_copy B p₀ p₁ false b hU
      fun z hz ↦ (hUG (subset_closure hz)).2, ⟨y, hyU, rfl⟩, fun z hz ↦ ?_⟩
    obtain ⟨w, hw, rfl⟩ := closure_minimal (image_mono subset_closure) hc (interior_subset hz)
    exact (hUG hw).1

end SharpBouquet

end TopologyByExample
