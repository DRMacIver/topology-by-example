/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UpperSigns
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.MoreCoherentProducts
import Mathlib.Algebra.Group.TypeTags.Finite
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Principal open sets of partial labellings modulo translation

Two principal opens intersect in a union of principal opens indexed by the
possible relative translations. Changing one label tests regular openness
because the other labels still determine the translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.UpperLabels

variable {G : Type*}

private theorem compact_inter (x y : Total G) : IsCompact (principal x ∩ principal y) := by
  classical
  rcases eq_empty_or_nonempty (principal x ∩ principal y) with he | ⟨z, hx, hy⟩
  · rw [he]
    exact isCompact_empty
  have hxz : Restricts x z := hx
  have hyz : Restricts y z := hy
  let w : Total G := {
    val := fun n ↦ if x.val n = none then y.val n else x.val n
    blanks := by
      refine z.blanks.mono fun n hn ↦ ?_
      have hxn : x.val n = none := by_contra fun h ↦ hxz.support_subset h hn
      have hyn : y.val n = none := by_contra fun h ↦ hyz.support_subset h hn
      exact (ite_eq_left hxn).trans hyn
    labels := x.labels.mono fun n hn ↦ by
      change (if x.val n = none then y.val n else x.val n) ≠ none
      rwa [ite_eq_right hn] }
  have hw : principal x ∩ principal y = saturation {w} := by
    rw [saturation_singleton_eq]
    ext t
    change Restricts x t ∧ Restricts y t ↔ SpecLE w t
    rw [specLE_iff_specializes, specializes_iff]
    constructor
    · rintro ⟨h, k⟩ n a hn
      change (if x.val n = none then y.val n else x.val n) = some a at hn
      split at hn
      · exact k n a hn
      · exact h n a hn
    · intro h
      constructor
      · exact fun n a hn ↦ h n a (by simp [w, hn])
      · intro n a hn
        apply h n a
        cases he : x.val n with
        | none => simp [w, he, hn]
        | some b => simpa [w, he] using (hxz n b he).symm.trans (hyz n a hn)
  rw [hw]
  exact isCompact_saturation_singleton _

variable [Group G]

private theorem saturation_project (x : Total G) :
    saturation {project x} = project '' principal x := by
  rw [saturation_singleton_eq]
  ext p
  obtain ⟨y, rfl⟩ := quotient_covering.surjective p
  rw [mem_ofPred_eq, specLE_iff_specializes, project_specializes_iff]
  constructor
  · rintro ⟨g, h⟩
    exact ⟨g • y, h, project_smul g y⟩
  · rintro ⟨z, hz, he⟩
    obtain ⟨g, rfl⟩ := quotient_covering.apply_eq_iff_mem_orbit.mp he
    exact ⟨g, hz⟩

private theorem intersection (x y : Total G) :
    saturation {project x} ∩ saturation {project y} =
      ⋃ g : G, project '' (principal (g • x) ∩ principal y) := by
  rw [saturation_project, saturation_project]
  ext p
  constructor
  · rintro ⟨⟨u, hu, rfl⟩, v, hv, he⟩
    obtain ⟨g, rfl⟩ := quotient_covering.apply_eq_iff_mem_orbit.mp he
    exact mem_iUnion.mpr ⟨g, g • u, ⟨Restricts.smul hu g, hv⟩, project_smul g u⟩
  · intro h
    obtain ⟨g, z, ⟨hz, hzy⟩, rfl⟩ := mem_iUnion.mp h
    have hx : project z ∈ project '' principal (g • x) := ⟨z, hz, rfl⟩
    rw [← saturation_project, project_smul, saturation_project] at hx
    exact ⟨hx, z, hzy, rfl⟩

/-- Finitely many relative translations suffice to intersect two least neighbourhoods. -/
theorem coherent [Finite G] : CoherentSpace (Space G) where
  isCompact_inter K L hk sk hl sl := by
    obtain ⟨F, hf, rfl⟩ := finite_saturations hk sk
    obtain ⟨E, he, rfl⟩ := finite_saturations hl sl
    rw [iUnion₂_inter]
    refine hf.isCompact_biUnion fun p _ ↦ ?_
    rw [inter_iUnion₂]
    refine he.isCompact_biUnion fun q _ ↦ ?_
    obtain ⟨x, rfl⟩ := quotient_covering.surjective p
    obtain ⟨y, rfl⟩ := quotient_covering.surjective q
    rw [intersection]
    exact isCompact_iUnion fun g ↦ (compact_inter (g • x) y).image quotient_covering.continuous

private theorem common {x y : Total G} (h : project y ∈ closure (saturation {project x})) :
    ∃ (g : G) (z : Total G), Restricts (g • x) z ∧ Restricts y z := by
  have ho : IsOpen (saturation {project y}) := isOpen_sInter fun _ hU ↦ hU.1
  obtain ⟨p, hy, hx⟩ := mem_closure_iff.mp h _ ho (mem_saturation_singleton _)
  have hp : p ∈ saturation {project x} ∩ saturation {project y} := ⟨hx, hy⟩
  rw [intersection] at hp
  obtain ⟨g, z, hz, _⟩ := mem_iUnion.mp hp
  exact ⟨g, z, hz⟩

variable [Nontrivial G]

private theorem restricts_of_common {x y z : Total G} (hx : Restricts x z) (hy : Restricts y z)
    (hi : project y ∈ interior (closure (saturation {project x}))) : Restricts x y := by
  intro n a ha
  cases he : y.val n with
  | some b => exact (hy n b he).symm.trans (hx n a ha)
  | none =>
    obtain ⟨c, hc⟩ := exists_ne a
    let w : Total G := {
      val := fun i ↦ if i = n then some c else z.val i
      blanks := by
        refine (z.blanks.sdiff (finite_singleton n)).mono ?_
        intro i hi
        change (if i = n then some c else z.val i) = none
        rw [ite_eq_right (show i ≠ n from hi.2)]
        exact hi.1
      labels := by
        refine (z.labels.sdiff (finite_singleton n)).mono ?_
        intro i hi
        change (if i = n then some c else z.val i) ≠ none
        rw [ite_eq_right (show i ≠ n from hi.2)]
        exact hi.1 }
    have hw : Restricts y w := by
      intro i b hb
      have hin : i ≠ n := by rintro rfl; simp [he] at hb
      exact (ite_eq_right hin).trans (hy i b hb)
    have hwy : project w ⤳ project y :=
      (specializes_iff.mpr hw).map quotient_covering.continuous
    obtain ⟨g, t, hgt, hwt⟩ := common (interior_subset (hwy.mem_open isOpen_interior hi))
    obtain ⟨m, hm, hmn⟩ := (x.labels.sdiff (finite_singleton n)).nonempty
    obtain ⟨b, hb⟩ := Option.ne_none_iff_exists'.mp hm
    have h₁ := hgt m (g * b) (by simp [smul_val, hb])
    have h₂ := hwt m b ((ite_eq_right (show m ≠ n from hmn)).trans (hx m b hb))
    have hg : g = 1 := mul_right_cancel ((Option.some.inj (h₁.symm.trans h₂)).trans
      (one_mul b).symm)
    rw [hg, one_smul] at hgt
    exact (hc (Option.some.inj ((hwt n c (by simp [w])).symm.trans (hgt n a ha)))).elim

/-- A fresh label can be chosen to obstruct every common extension. -/
theorem semiregular : SemiregularSpace (Space G) := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ hr ↦ hr.isOpen) ?_)
  intro p U hp hu
  have ho : IsOpen (saturation {p}) := isOpen_sInter fun _ hU ↦ hU.1
  refine ⟨saturation {p}, ?_, mem_saturation_singleton _,
    fun _ h ↦ h U ⟨hu, singleton_subset_iff.mpr hp⟩⟩
  refine Subset.antisymm ?_ (interior_maximal subset_closure ho)
  intro q hq
  obtain ⟨x, rfl⟩ := quotient_covering.surjective p
  obtain ⟨y, rfl⟩ := quotient_covering.surjective q
  obtain ⟨g, z, hx, hy⟩ := common (interior_subset hq)
  rw [← project_smul g x] at hq ⊢
  rw [saturation_project]
  exact ⟨y, restricts_of_common hx hy hq, rfl⟩

end TopologyByExample.UpperLabels

namespace TopologyByExample.UpperSigns

/-- Intersections of principal opens involve at most two relative signs. -/
theorem coherent : CoherentSpace Space := UpperLabels.coherent

/-- Principal opens of partial signs are regular open. -/
theorem semiregular : SemiregularSpace Space := UpperLabels.semiregular

open Cardinal UpperLabels in
/-- Partial signs are sequences on a finite alphabet, up to reversal. -/
theorem cardinalityAtMostC : Cardinal.mk Space ≤ Cardinal.continuum := by
  refine (mk_le_of_surjective quotient_covering.surjective).trans ?_
  refine (mk_le_of_injective (show Function.Injective (Total.val (G := Multiplicative (ZMod 2)))
    from fun _ _ h ↦ Total.ext h)).trans ?_
  rw [mk_arrow, lift_id, lift_id, mk_nat]
  exact (power_le_power_right mk_le_aleph0).trans_eq aleph0_power_aleph0

end TopologyByExample.UpperSigns
