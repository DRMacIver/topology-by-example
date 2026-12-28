/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.Spaces.CompactHausdorffConvergenceFSpace

/-!
# Quasi-F-spaces and arbitrary continuous maps

A Tychonoff space is a quasi-F-space if its dense cozero sets are `C*`-embedded. The remainder of
the Čech–Stone compactification of the half-line is a connected compact F-space, and its dense
cozero sets are `C*`-embedded. It has a continuous map `g` onto the unit interval. The interval is
also the image of the disjoint union of its two halves, under a perfect map that maps no proper
closed subset onto the interval. As the remainder is connected, `g` does not lift to this
disjoint union. So quasi-F-spaces are not projective with respect to arbitrary continuous maps.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.TwoArcs

variable {X : Type} [TopologicalSpace X]

/-- The set on which a continuous function on a cozero set is positive is a cozero set. -/
theorem exists_cozero (φ : C(X, ℝ)) (f : C({x | φ x ≠ 0}, ℝ)) :
    ∃ h : C(X, ℝ), ∀ x, h x ≠ 0 ↔ ∃ hx : φ x ≠ 0, 0 < f ⟨x, hx⟩ := by
  classical
  let h (x : X) : ℝ := if hx : φ x ≠ 0 then min |φ x| (max (f ⟨x, hx⟩) 0) else 0
  have hle (x : X) : 0 ≤ h x ∧ h x ≤ |φ x| := by
    by_cases hx : φ x ≠ 0
    · rw [show h x = min |φ x| (max (f ⟨x, hx⟩) 0) from dite_eq_left hx]
      exact ⟨le_min (abs_nonneg _) (le_max_right _ _), min_le_left _ _⟩
    · rw [show h x = 0 from dite_eq_right hx]
      exact ⟨le_rfl, abs_nonneg _⟩
  have ho : IsOpen {x | φ x ≠ 0} := isOpen_ne_fun φ.continuous continuous_const
  have hc : Continuous h := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases hx : φ x ≠ 0
    · refine (ho.isOpenEmbedding_subtypeVal.continuousAt_iff (x := ⟨x, hx⟩)).mp ?_
      have : h ∘ Subtype.val = fun y : {x | φ x ≠ 0} ↦ min |φ y| (max (f y) 0) :=
        funext fun y ↦ dite_eq_left y.prop
      rw [this]
      fun_prop
    · have hx' : φ x = 0 := not_not.mp hx
      have h₀ : h x = 0 := dite_eq_right hx
      rw [ContinuousAt, h₀]
      refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        (h := fun y ↦ |φ y|) ?_ (fun y ↦ (hle y).1) fun y ↦ (hle y).2
      have : Tendsto (fun y ↦ |φ y|) (𝓝 x) (𝓝 |φ x|) := φ.continuous.abs.tendsto x
      rwa [hx', abs_zero] at this
  refine ⟨⟨h, hc⟩, fun x ↦ ?_⟩
  change h x ≠ 0 ↔ _
  by_cases hx : φ x ≠ 0
  · rw [show h x = min |φ x| (max (f ⟨x, hx⟩) 0) from dite_eq_left hx]
    refine ⟨fun h ↦ ⟨hx, by_contra fun hn ↦ h ?_⟩, fun ⟨_, h⟩ ↦ ?_⟩
    · rw [max_eq_right (not_lt.mp hn)]
      exact min_eq_right (abs_nonneg _)
    · exact (lt_min (abs_pos.mpr hx) (h.trans_le (le_max_left _ _))).ne'
  · rw [show h x = 0 from dite_eq_right hx]
    exact ⟨fun h ↦ absurd rfl h, fun ⟨h, _⟩ ↦ absurd h hx⟩

/-- Dense cozero sets of F-spaces are `C*`-embedded. -/
theorem isCStarEmbedded [FSpace X] {U : Set X} (hU : IsCozeroSet U) (hd : Dense U) :
    IsCStarEmbedded U := by
  obtain ⟨φ, rfl⟩ := hU
  rintro f ⟨M, hM⟩
  have key (x : X) : ∃ c, Tendsto f (comap Subtype.val (𝓝 x)) (𝓝 c) := by
    have hne : NeBot (comap (Subtype.val : {x | φ x ≠ 0} → X) (𝓝 x)) :=
      hd.isDenseInducing_val.comap_nhds_neBot x
    have hK : ∀ᶠ y in map f (comap Subtype.val (𝓝 x)), y ∈ Icc (-M) M :=
      Eventually.of_forall (f := comap Subtype.val (𝓝 x)) fun y ↦ abs_le.mp (hM y)
    have hK' : map f (comap Subtype.val (𝓝 x)) ≤ 𝓟 (Icc (-M) M) := le_principal_iff.mpr hK
    obtain ⟨c, hc, hcl⟩ := isCompact_Icc (a := -M) (b := M) hK'
    refine ⟨c, isCompact_Icc.le_nhds_of_unique_clusterPt hK fun d _ hdl ↦ ?_⟩
    by_contra hdc
    -- Two values near the point give disjoint cozero sets with a common point of closure.
    have main {a b : ℝ} (hab : a < b) (ha : ClusterPt a (map f (comap Subtype.val (𝓝 x))))
        (hb : ClusterPt b (map f (comap Subtype.val (𝓝 x)))) : False := by
      obtain ⟨m, ham, hmb⟩ := exists_between hab
      obtain ⟨h₁, h₁'⟩ := exists_cozero φ ⟨fun y ↦ m - f y, by fun_prop⟩
      obtain ⟨h₂, h₂'⟩ := exists_cozero φ ⟨fun y ↦ f y - m, by fun_prop⟩
      have hdis : Disjoint {x | h₁ x ≠ 0} {x | h₂ x ≠ 0} := by
        refine disjoint_left.mpr fun y hy hy' ↦ ?_
        obtain ⟨_, h⟩ := (h₁' y).mp hy
        obtain ⟨_, h'⟩ := (h₂' y).mp hy'
        exact absurd (sub_pos.mp h) (sub_pos.mp h').not_gt
      refine disjoint_left.mp (FSpace.out h₁ h₂ hdis)
        (show x ∈ closure {x | h₁ x ≠ 0} from mem_closure_iff_nhds.mpr fun V hV ↦ ?_)
        (mem_closure_iff_nhds.mpr fun V hV ↦ ?_)
      · have := clusterPt_iff_frequently.mp ha _ (Iio_mem_nhds ham)
        obtain ⟨y, hy, hyV⟩ := ((frequently_map.mp this).and_eventually
          (preimage_mem_comap hV)).exists
        exact ⟨y, hyV, (h₁' y).mpr ⟨y.prop, sub_pos.mpr hy⟩⟩
      · have := clusterPt_iff_frequently.mp hb _ (Ioi_mem_nhds hmb)
        obtain ⟨y, hy, hyV⟩ := ((frequently_map.mp this).and_eventually
          (preimage_mem_comap hV)).exists
        exact ⟨y, hyV, (h₂' y).mpr ⟨y.prop, sub_pos.mpr hy⟩⟩
    rcases lt_or_gt_of_ne hdc with h | h
    · exact main h hdl hcl
    · exact main h hcl hdl
  have hi := hd.isDenseInducing_val
  exact ⟨⟨hi.extend f, hi.continuous_extend key⟩, fun a ↦ hi.extend_eq f.continuous a⟩

/-- The disjoint union of the two halves of the interval. -/
abbrev Halves : Type := Icc (0 : ℝ) (1 / 2) ⊕ Icc (1 / 2 : ℝ) 1

/-- The map from the two halves onto the interval. -/
def glue : Halves → Icc (0 : ℝ) 1 :=
  Sum.elim (fun t ↦ ⟨t.val, t.prop.1, t.prop.2.trans (by norm_num)⟩)
    fun t ↦ ⟨t.val, (by norm_num : (0 : ℝ) ≤ 1 / 2).trans t.prop.1, t.prop.2⟩

theorem continuous_glue : Continuous glue := by
  unfold glue
  fun_prop

theorem surjective_glue : Surjective glue := fun t ↦ by
  rcases le_total t.val (1 / 2) with h | h
  · exact ⟨.inl ⟨t.val, t.prop.1, h⟩, rfl⟩
  · exact ⟨.inr ⟨t.val, h, t.prop.2⟩, rfl⟩

theorem isPerfectMap_glue : IsPerfectMap glue :=
  ⟨continuous_glue, continuous_glue.isClosedMap, surjective_glue,
    fun _ ↦ (isClosed_singleton.preimage continuous_glue).isCompact⟩

theorem glue_irreducible {A : Set Halves} (hA : IsClosed A) (h : glue '' A = Set.univ) :
    A = Set.univ := by
  have key {y : Halves} (hy : (glue y).val ≠ 1 / 2) : y ∈ A := by
    obtain ⟨z, hz, he⟩ := h.ge (mem_univ (glue y))
    have he' := congrArg Subtype.val he
    rcases y with y | y <;> rcases z with z | z
    · have : z = y := Subtype.ext he'
      exact this ▸ hz
    · exact absurd (le_antisymm y.prop.2 (z.prop.1.trans_eq he')) hy
    · exact absurd (le_antisymm (he'.symm.trans_le z.prop.2) y.prop.1) hy
    · have : z = y := Subtype.ext he'
      exact this ▸ hz
  have dense {a b : ℝ} (hab : a < b) (c : Icc a b) : Dense ({c}ᶜ : Set (Icc a b)) := by
    have : PreconnectedSpace (Icc a b) := Subtype.preconnectedSpace isPreconnected_Icc
    have : Nontrivial (Icc a b) := ⟨⟨a, le_rfl, hab.le⟩, ⟨b, hab.le, le_rfl⟩,
      fun h ↦ hab.ne (congrArg Subtype.val h)⟩
    have : ConnectedSpace (Icc a b) := { toNonempty := inferInstance }
    exact dense_compl_singleton c
  refine eq_univ_of_forall fun y ↦ ?_
  rcases y with y | y
  · let c : Icc (0 : ℝ) (1 / 2) := ⟨1 / 2, by norm_num, le_rfl⟩
    have := (dense (by norm_num) c).closure_eq
    have h' : closure ({c}ᶜ) ⊆ Sum.inl ⁻¹' A := (hA.preimage continuous_inl).closure_subset_iff.mpr
      fun t ht ↦ key fun h ↦ ht (Subtype.ext h)
    exact h' (this.ge (mem_univ y))
  · let c : Icc (1 / 2 : ℝ) 1 := ⟨1 / 2, le_rfl, by norm_num⟩
    have := (dense (by norm_num) c).closure_eq
    have h' : closure ({c}ᶜ) ⊆ Sum.inr ⁻¹' A := (hA.preimage continuous_inr).closure_subset_iff.mpr
      fun t ht ↦ key fun h ↦ ht (Subtype.ext h)
    exact h' (this.ge (mem_univ y))

/-- Quasi-F-spaces are not projective with respect to irreducible perfect maps and arbitrary
continuous maps. -/
public theorem op3415 :
    ¬PorterWoodsMonkSetTheory.QuasiFSpaceProjectiveForZIrreduciblePerfectMaps := by
  intro H
  have := BetaHalfLineRemainder.fSpace
  have := BetaHalfLineRemainder.preconnectedSpace
  obtain ⟨a, b, hab⟩ := BetaHalfLineRemainder.nontrivial
  obtain ⟨g₀, ha, hb, hg⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := a)) (isClosed_singleton (x := b)) (disjoint_singleton.mpr hab)
  let g (x : BetaHalfLineRemainder.Space) : Icc (0 : ℝ) 1 := ⟨g₀ x, hg x⟩
  obtain ⟨h, hc, he⟩ := H BetaHalfLineRemainder.Space inferInstance
    (fun U hU hd ↦ isCStarEmbedded hU hd) Halves (Icc (0 : ℝ) 1) inferInstance inferInstance glue g
    isPerfectMap_glue surjective_glue (fun A ⟨f, hf⟩ hne h ↦ hne (glue_irreducible
      (hf ▸ isClosed_singleton.preimage f.continuous) h)) (g₀.continuous.subtype_mk _)
  have hl : Continuous (Sum.isLeft : Halves → Bool) := continuous_sum_dom.mpr
    ⟨continuous_const, continuous_const⟩
  have hab' : (h a).isLeft = (h b).isLeft :=
    (hl.comp hc).isConst_of_preconnectedSpace a b
  have ha' : (glue (h a)).val = 0 := (congrArg Subtype.val (congrFun he a)).trans (ha rfl)
  have hb' : (glue (h b)).val = 1 := (congrArg Subtype.val (congrFun he b)).trans (hb rfl)
  rcases h₁ : h a with u | u <;> rcases h₂ : h b with v | v <;>
    rw [h₁] at ha' hab' <;> rw [h₂] at hb' hab'
  · have h₃ : v.val = 1 := hb'
    have := v.prop.2
    norm_num [h₃] at this
  · exact Bool.noConfusion hab'
  · exact Bool.noConfusion hab'
  · have h₃ : u.val = 0 := ha'
    have := u.prop.1
    norm_num [h₃] at this

end TopologyByExample.OpenProblems.Resolved.TwoArcs
