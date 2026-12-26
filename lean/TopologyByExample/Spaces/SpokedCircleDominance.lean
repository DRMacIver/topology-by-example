/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpokedCircleRadial
public import Mathlib.Topology.Homotopy.Equiv
import TopologyByExample.Spaces.SpokedCircleLiftArc
import Mathlib.Topology.Homotopy.Lifting
import Mathlib.Analysis.Real.Cardinality

/-!
# No locally connected space dominates the spoked circle up to homotopy

A deformation into the core would move every marked tip down its arc.
The lifts of the resulting angular paths would have a closed set of
excursion heights containing an interval. But there are only countably
many distinct tips and each lift has only countably many local extremal
values. Every map from a locally connected space does deform into the core,
so domination by such a space is impossible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.SpokedCircle

/-- The set of all marked tips together with the common starting point. -/
def tips : Set Space := range fun d : Index ↦ spoke (d, 1)

/-- The map taking a spoke index to the corresponding tip. -/
def tip (d : Index) : tips := ⟨spoke (d, 1), mem_range_self d⟩

/-- The tips vary continuously with the index. -/
theorem continuous_tip : Continuous tip :=
  (continuous_spoke.comp (continuous_id.prodMk continuous_const)).subtype_mk _

/-- Every unmarked path ends at the root. -/
theorem tip_unmarked (r : heights) : spoke (unmarked r, 1) = base := by
  rw [← core_zero]
  apply Subtype.ext
  change point (unmarked r, 1) = ((0 : A), fun _ ↦ (0 : I))
  simp [point, unmarked, angle_one]

/-- The space of tips is countable. -/
theorem countable_tips : tips.Countable := by
  apply ((countable_range fun q : Label ↦ spoke (marked q, 1)).insert base).mono
  rintro _ ⟨d, rfl⟩
  rcases index_cases d with ⟨r, rfl⟩ | ⟨q, rfl⟩
  · exact Or.inl (tip_unmarked r)
  exact Or.inr (mem_range_self q)

private theorem countable_tip_offsets (L : tips → I → ℝ) :
    (offsets (fun p ↦ L (tip p.1) p.2) ∩ Ioo 0 1).Countable := by
  let M := ⋃ p, L p '' {t | IsLocalExtr (L p) t}
  let _ := countable_tips.to_subtype
  have hM : M.Countable := countable_iUnion fun p ↦ countable_localExtremalValues _
  have hm : MapsTo ((↑) : ℝ → A)
      (offsets (fun p ↦ L (tip p.1) p.2) ∩ Ioo 0 1) (((↑) : ℝ → A) '' M) := by
    rintro r ⟨⟨d, a, b, u, v, hu, -, hz, hb, hup, -, hbd⟩, hr⟩
    let p := tip d
    change (L p a : A) = 0 at hz
    change L p b = L p a at hb
    change L p u = L p a + r at hup
    have hi : u ∈ Ioo a b := by
      refine ⟨lt_of_le_of_ne hu.1 ?_, lt_of_le_of_ne hu.2 ?_⟩
      · rintro rfl
        linarith [hr.1]
      rintro rfl
      linarith [hr.1]
    have he : IsLocalMax (L p) u := by
      filter_upwards [Ioo_mem_nhds hi.1 hi.2] with t ht
      exact ((hbd t).resolve_left ht.1.not_ge |>.resolve_left ht.2.not_ge).2
    refine ⟨L p u, mem_iUnion.mpr ⟨p, u, Or.inr he, rfl⟩, ?_⟩
    rw [hup, AddCircle.coe_add, hz, zero_add]
  apply hm.countable_of_injOn _ (hM.image _)
  refine (AddCircle.injOn_coe_Ico (1 : ℝ) 0).mono ?_
  exact fun _ hx ↦ ⟨hx.2.1.le, by rw [zero_add]; exact hx.2.2⟩

private theorem tip_offset_interval {F : Index × I → ℝ} (hf : Continuous F)
    (ho : ∀ q : Label, (q.val : ℝ) ∈ offsets F) :
    Ioo (1 / 4 : ℝ) (3 / 4) ⊆ offsets F := by
  intro r hr
  rw [← (isClosed_offsets hf).closure_eq]
  apply mem_closure_iff.mpr
  intro U hu hru
  obtain ⟨a, b, hab, hub⟩ := mem_nhds_iff_exists_Ioo_subset.mp
    (Filter.inter_mem (hu.mem_nhds hru) (Ioo_mem_nhds hr.1 hr.2))
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (hab.1.trans hab.2)
  obtain ⟨huq, hrq⟩ := hub ⟨hq, hq'⟩
  exact ⟨q, huq, ho ⟨q, Ioo_subset_Icc_self hrq⟩⟩

/-- The inclusion of just the tips cannot be deformed into the core. -/
theorem not_homotopic_tips (g : C(tips, Space)) (hg : ∀ x, g x ∈ range core) :
    ¬ g.Homotopic (subtypeVal tips) := by
  rintro ⟨H⟩
  let h : C(I × tips, A) := ⟨fun p ↦ projection (H.symm p),
    continuous_projection.comp H.symm.continuous⟩
  let k := ContinuousMap.const tips (0 : ℝ)
  have h₀ (x : tips) : h (0, x) = (k x : A) := by
    change projection (H.symm (0, x)) = 0
    rw [H.symm.apply_zero]
    obtain ⟨x, d, rfl⟩ := x
    change (angle _ 1 : A) = 0
    rw [angle_one]
    rfl
  let hp := AddCircle.isCoveringMap_coe (1 : ℝ)
  let G := hp.liftHomotopy h k h₀
  let L (x : tips) (t : I) := G (unitInterval.symm t, x)
  let F (p : Index × I) := L (tip p.1) p.2
  have hf : Continuous F := G.continuous.comp
    ((unitInterval.continuous_symm.comp continuous_snd).prodMk
      (continuous_tip.comp continuous_fst))
  have ho (q : Label) : (q.val : ℝ) ∈ offsets F := by
    let x := tip (marked q)
    let m (t : I) := marker q.val (H (t, x))
    have hm : Continuous m := (continuous_marker q.val).comp
      (H.continuous.comp (continuous_id.prodMk continuous_const))
    have hl : Continuous (L x) :=
      G.continuous.comp (unitInterval.continuous_symm.prodMk continuous_const)
    have hz : m 0 = 0 := by
      obtain ⟨y, hy⟩ := hg x
      unfold m
      rw [H.apply_zero, ← hy, marker_core]
    have ht : m 1 = 1 := by
      unfold m
      rw [H.apply_one]
      exact marker_tip q
    have he (t : I) (ht : m t ≠ 0) :
        (L x t : A) = angle ⟨q.val, q.property⟩ (m t) := by
      have hc : (L x t : A) = h (unitInterval.symm t, x) :=
        congrFun (hp.liftHomotopy_lifts h k h₀) (unitInterval.symm t, x)
      rw [hc]
      change projection (H (unitInterval.symm (unitInterval.symm t), x)) = _
      rw [unitInterval.symm_symm]
      exact projection_of_marker (q := q) ht
    obtain ⟨a, u, v, hw⟩ := reach_tip hm hl hz ht he
    exact ⟨marked q, a, 1, u, v, hw⟩
  have hc : (Ioo (1 / 4 : ℝ) (3 / 4)).Countable := by
    apply (countable_tip_offsets L).mono
    exact fun x hx ↦ ⟨tip_offset_interval hf ho hx,
      lt_trans (by norm_num) hx.1, lt_trans hx.2 (by norm_num)⟩
  exact (show ¬ (3 / 4 : ℝ) ≤ 1 / 4 by norm_num) (Cardinal.Real.Ioo_countable_iff.mp hc)

/-- A self-map with image in the core cannot be homotopic to the identity. -/
theorem not_homotopic_into_core (g : C(Space, Space)) (hg : ∀ x, g x ∈ range core) :
    ¬ g.Homotopic (ContinuousMap.id Space) := by
  intro h
  exact not_homotopic_tips (g.comp (subtypeVal tips)) (fun x ↦ hg x)
    (h.comp (Homotopic.refl _))

variable {D : Type*} [TopologicalSpace D] [LocallyConnectedSpace D]

/-- The spoked circle is not a homotopy retract of any locally connected space. -/
theorem not_dominated (f : C(Space, D)) (g : C(D, Space)) :
    ¬ (g.comp f).Homotopic (ContinuousMap.id Space) := by
  intro h
  have hg := (homotopicRel_core g (S := ∅) (mapsTo_empty _ _)).homotopic
  apply not_homotopic_into_core ((core.comp (project.comp g)).comp f)
    (fun x ↦ mem_range_self _)
  exact (hg.symm.comp (ContinuousMap.Homotopic.refl f)).trans h

/-- The spoked circle has no locally connected model up to homotopy. -/
theorem not_homotopyEquiv (D : Type*) [TopologicalSpace D] [LocallyConnectedSpace D] :
    ¬ Nonempty (Space ≃ₕ D) := by
  rintro ⟨e⟩
  exact not_dominated e.toFun e.invFun e.left_inv

/-- In particular, there is no homotopy equivalence with the core circle. -/
theorem not_homotopyEquiv_circle : ¬ Nonempty (Space ≃ₕ A) := by
  have : LocallyConnectedSpace A :=
    (QuotientAddGroup.isQuotientMap_mk (AddSubgroup.zmultiples (1 : ℝ))).isCoinducing
      |>.locallyConnectedSpace
  exact not_homotopyEquiv A

end TopologyByExample.SpokedCircle
