/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Descending
public import TopologyByExample.Forcing.Examples.NSVGammaNModel

/-!
# Intersections of directed families of opens

Consider an internal family of open sets in a perfectly normal compact space.
Suppose each internally countable subfamily has a strict lower bound in the
family under inclusion. Then the intersection is open. For a common point,
cover the largest open missing it by countably many opens whose closures
still miss it. The finite subfamilies suffice to find a neighbourhood
contained in the intersection.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]
variable {X T A : ZFSet.{0}}

private theorem avoid_point {p : ZFSet.{0}} (hx : X ∈ M) (ht : T ∈ M)
    (hb : BaseIn M X T) (hp : p ∈ X) :
    ∃ H ∈ M, H ⊆ T ∧ IsCountableIn M H ∧
      (∀ W ∈ H, ∃ V ∈ T, p ∈ V ∧ ∀ y ∈ V, y ∉ W) ∧
      ∀ U ∈ T, p ∈ U → X \ U ⊆ ZFSet.sUnion H := by
  let S := ZFSet.sep (fun W ↦ p ∉ W) T
  have hm : S ∈ M := by
    apply sep_mem_of_definable _ ht
    exact (DefinablePred.const_mem (trans hx hp) 0).not
  have ho := union_open hb.1 hm (show S ⊆ T from ZFSet.sep_subset)
  have hpo : p ∉ ZFSet.sUnion S := by
    intro h
    obtain ⟨W, hw, hpw⟩ := ZFSet.mem_sUnion.mp h
    exact (ZFSet.mem_sep.mp hw).2 hpw
  obtain ⟨H, hh, hc, he, hs⟩ := shrink_one hx ht hb ho
  obtain ⟨hmH, hsub⟩ := (mem_powersetIn ht).mp hh
  refine ⟨H, hmH, hsub, hc, fun W hw ↦ ?_, fun U hu hpu x hxu ↦ ?_⟩
  · obtain ⟨V, hv, hcov, hd⟩ := hs W hw
    exact ⟨V, hv, (hcov p hp).resolve_left hpo, fun y hy hyw ↦ hd y hyw hy⟩
  · obtain ⟨hxx, hn⟩ := ZFSet.mem_sdiff.mp hxu
    obtain ⟨G, _, hgo, _, hG⟩ := hb.2.2.1 U hu
    have hex : ∃ W ∈ G, p ∉ W := by
      by_contra h
      exact (hG p hp).mpr (fun W hw ↦ of_not_not fun hpw ↦ h ⟨W, hw, hpw⟩) hpu
    obtain ⟨W, hw, hpw⟩ := hex
    apply ZFSet.mem_sUnion.mpr
    exact he x (ZFSet.mem_sUnion.mpr ⟨W, ZFSet.mem_sep.mpr ⟨hgo hw, hpw⟩, (hG x hxx).mp hn W hw⟩)

private theorem finite_outside {H V : ZFSet.{0}} (ht : T ∈ M)
    (hk : CompactIn M X T false) (hh : H ∈ M) (hho : H ⊆ T)
    (hv : V ∈ T) (hcov : X \ V ⊆ ZFSet.sUnion H) :
    ∃ F ∈ nsvFinSubsetsIn M H, X \ V ⊆ ZFSet.sUnion F := by
  have hsub : insert V H ⊆ T := fun _ hu ↦ (ZFSet.mem_insert_iff.mp hu).elim
    (fun h ↦ h ▸ hv) (fun h ↦ hho h)
  have hc : Covers X (insert V H) := by
    intro x hxx
    by_cases hxv : x ∈ V
    · exact ⟨V, ZFSet.mem_insert_iff.mpr (Or.inl rfl), hxv⟩
    obtain ⟨U, hu, hxu⟩ := ZFSet.mem_sUnion.mp (hcov (ZFSet.mem_sdiff.mpr ⟨hxx, hxv⟩))
    exact ⟨U, ZFSet.mem_insert_iff.mpr (Or.inr hu), hxu⟩
  obtain ⟨G, hg, hgs, hgc, hfin⟩ := hk _ (insert_mem (trans ht hv) hh) ⟨hsub, hc⟩
  have hfm := inter_mem hg hh
  refine ⟨G ∩ H, (mem_nsvFinSubsetsIn hh).mpr ⟨hfm, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
    isFiniteIn_of_subset hfm hg (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
      ((isFiniteIn_iff_exists_hasInjectionIn_omega hg).mpr hfin)⟩, ?_⟩
  intro x hxv
  obtain ⟨hxx, hnv⟩ := ZFSet.mem_sdiff.mp hxv
  obtain ⟨U, hu, hxu⟩ := hgc x hxx
  have hua := (ZFSet.mem_insert_iff.mp (hgs hu)).resolve_left (fun h ↦ hnv (h ▸ hxu))
  exact ZFSet.mem_sUnion.mpr ⟨U, ZFSet.mem_inter.mpr ⟨hu, hua⟩, hxu⟩

private theorem common_neighbourhood {p : ZFSet.{0}} (hx : X ∈ M) (ht : T ∈ M)
    (hb : BaseIn M X T) (hk : CompactIn M X T false)
    (ha : A ∈ M) (hao : A ⊆ T) (hd : DescendingIn M A)
    (hp : p ∈ X) (hpa : ∀ V ∈ A, p ∈ V) :
    ∃ W ∈ T, p ∈ W ∧ ∀ V ∈ A, W ⊆ V := by
  obtain ⟨H, hh, hho, hc, hdis, hcov⟩ := avoid_point hx ht hb hp
  let R (F V : ZFSet.{0}) : Prop := ∃ x ∈ X, x ∉ V ∧ ∀ U ∈ F, x ∉ U
  have hr : Definable2 M R :=
    DefinablePred.bex_const trans hx ((DefinablePred.mem nonempty 0 2).not.and
      (DefinablePred.ball trans 1 (DefinablePred.mem nonempty 1 0).not))
  let B := ZFSet.sep (fun F ↦ ∃ V ∈ A, R F V) (nsvFinSubsetsIn M H)
  have hbm : B ∈ M := by
    apply sep_mem_of_definable _ (nsvFinSubsetsIn_mem hh)
    exact DefinablePred.bex_const trans ha
      (DefinablePred.reindex hr (fun | 0 => 1 | _ => 0))
  have hbc := isCountableIn_of_subset hbm (nsvFinSubsetsIn_mem hh) ZFSet.sep_subset
    (isCountableIn_nsvFinSubsetsIn hh hc)
  obtain ⟨C, hm, hs, hcc, hhit, _⟩ :=
    selectCountable hbm ha hbc hr (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
  obtain ⟨V, hv, hlow⟩ := hd C hm hs hcc
  obtain ⟨F, hf, hfc⟩ := finite_outside ht hk hh hho (hao hv) (hcov V (hao hv) (hpa V hv))
  obtain ⟨_, hfs, hfin⟩ := (mem_nsvFinSubsetsIn hh).mp hf
  obtain ⟨W, hw, hpw, hwf⟩ := avoid_finite hb.1 hp hfin (fun U hu ↦ hdis U (hfs hu))
  refine ⟨W, hw, hpw, fun U hu x hxw ↦ ?_⟩
  by_contra hxu
  have hfb : F ∈ B := ZFSet.mem_sep.mpr ⟨hf, U, hu, x, hb.1.2.1 W hw hxw, hxu,
    fun Y hy ↦ hwf Y hy x hxw⟩
  obtain ⟨Y, hy, z, hz, hzy, hzF⟩ := hhit F hfb
  obtain ⟨Z, hZ, hzZ⟩ := ZFSet.mem_sUnion.mp
    (hfc (ZFSet.mem_sdiff.mpr ⟨hz, fun hzv ↦ hzy ((hlow Y hy).1 hzv)⟩))
  exact hzF Z hZ hzZ

/-- In this setting, the intersection of a descending family with lower bounds
for countable subfamilies is open. -/
theorem descending_intersection (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T)
    (hk : CompactIn M X T false) (ha : A ∈ M) (hao : A ⊆ T) (hd : DescendingIn M A) :
    ∃ W ∈ T, ∀ p ∈ X, p ∈ W ↔ ∀ U ∈ A, p ∈ U := by
  let S := ZFSet.sep (fun W ↦ ∀ U ∈ A, W ⊆ U) T
  have hm : S ∈ M := by
    apply sep_mem_of_definable _ ht
    exact DefinablePred.ball_const trans ha (Delta0Pred.subset trans nonempty 1 0).toDefinable
  refine ⟨_, union_open hb.1 hm (show S ⊆ T from ZFSet.sep_subset), fun p hp ↦ ⟨?_, ?_⟩⟩
  · intro h U hu
    obtain ⟨W, hw, hpw⟩ := ZFSet.mem_sUnion.mp h
    exact (ZFSet.mem_sep.mp hw).2 U hu hpw
  · intro h
    obtain ⟨W, hw, hpw, hs⟩ := common_neighbourhood hx ht hb hk ha hao hd hp h
    exact ZFSet.mem_sUnion.mpr ⟨W, ZFSet.mem_sep.mpr ⟨hw, hs⟩, hpw⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
