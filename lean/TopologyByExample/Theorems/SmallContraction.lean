/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UpperLabels
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Data.Set.Countable
import all TopologyByExample.Theorems.UpperContraction
import TopologyByExample.Theorems.SplitSupports
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Data.Finset.Powerset

/-!
# Retaining contractions of compact subsets in countable restrictions

A finite family of orbits determines a choice of positions on which to
retain labels. This works for every word extending any representative of
one of the orbits. For countable groups we can close a set of orbits under
the resulting maps by a countable operation on finite families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.UpperLabels

open SpecializationContractions

variable {G : Type} [Group G]

private def cones (T : Finset (Space G)) : Set (Total G) :=
  {x | ∃ p ∈ T, project x ⤳ p}

private theorem moves (T : Finset (Space G)) :
    ∃ (f g : C(cones T, Total G)) (z : Total G),
      ∀ x : cones T, x.val ⤳ f x ∧ g x ⤳ f x ∧ g x ⤳ z := by
  classical
  choose r hr using fun p : Space G ↦ quotient_covering.surjective p
  obtain ⟨A, B, D, ha, hb, hd, hab, had, hbd⟩ :=
    split_supports (fun p : T ↦ (r p.val).support) (fun p ↦ (r p.val).labels)
  have keep (x : cones T) : (A ∩ x.val.support).Infinite := by
    obtain ⟨p, hp, hx⟩ := x.property
    rw [← hr p] at hx
    obtain ⟨g, hg⟩ := project_specializes_iff.mp hx
    have he : (g • x.val).support = x.val.support := by
      ext n
      simp [Total.support, smul_val]
    rw [← he]
    exact (ha ⟨p, hp⟩).mono (inter_subset_inter_right _ hg.support_subset)
  let f := patch A ∅ D keep hd had (by simp)
  let g := patch A B D keep hd had hbd
  let z : Total G := {
    val n := if n ∈ B then some 1 else none
    blanks := hd.mono fun n hn ↦ by simp [disjoint_right.mp hbd hn]
    labels := hb.mono fun n hn ↦ by simp [hn] }
  refine ⟨f, g, z, fun x ↦ ⟨?_, ?_, ?_⟩⟩
  · refine specializes_iff.mpr fun n a h ↦ ?_
    by_cases hn : n ∈ A
    · simpa [f, patch, hn] using h
    · simp [f, patch, hn] at h
  · refine specializes_iff.mpr fun n a h ↦ ?_
    by_cases hn : n ∈ A
    · simpa [f, g, patch, hn] using h
    · simp [f, patch, hn] at h
  · refine specializes_iff.mpr fun n a h ↦ ?_
    by_cases hn : n ∈ B
    · simpa [z, g, patch, hn, disjoint_right.mp hab hn] using h
    · simp [z, hn] at h

private theorem finite_cones {S : Set (Space G)} {K : Set ↥(project ⁻¹' S)} (hk : IsCompact K) :
    ∃ T : Finset (Space G), (T : Set (Space G)) ⊆ S ∧ ∀ x : K, x.val.val ∈ cones T := by
  classical
  let U (x : K) : Set ↥(project ⁻¹' S) := Subtype.val ⁻¹' principal x.val.val
  have ho (x : K) : IsOpen (U x) := (open_principal _).preimage continuous_subtypeVal
  obtain ⟨L, hL⟩ := hk.elim_finite_subcover U ho fun x hx ↦
    mem_iUnion.mpr ⟨⟨x, hx⟩, mem_principal x.val⟩
  refine ⟨L.image (fun x ↦ project x.val.val), ?_, fun x ↦ ?_⟩
  · intro p hp
    obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hp
    exact x.val.property
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hL x.property)
  exact ⟨project y.val.val, Finset.mem_image_of_mem _ hy,
    (specializes_iff.mpr hxy).map quotient_covering.continuous⟩

private theorem restrict_moves (S : Set (Space G)) (T : Finset (Space G))
    (f g : C(cones T, Total G)) (z : Total G)
    (h : ∀ x : cones T, x.val ⤳ f x ∧ g x ⤳ f x ∧ g x ⤳ z)
    (hz : project z ∈ S) (hfg : ∀ x : cones T, project x.val ∈ S →
      project (f x) ∈ S ∧ project (g x) ∈ S)
    {K : Set ↥(project ⁻¹' S)} (hk : ∀ x : K, x.val.val ∈ cones T) :
    (ContinuousMap.subtypeVal K).Nullhomotopic := by
  let i : C(K, cones T) := ⟨fun x ↦ ⟨x.val.val, hk x⟩,
    (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _⟩
  let F : C(K, ↥(project ⁻¹' S)) :=
    ⟨fun x ↦ ⟨f (i x), (hfg (i x) x.val.property).1⟩,
      (f.continuous.comp i.continuous).subtype_mk _⟩
  let H : C(K, ↥(project ⁻¹' S)) :=
    ⟨fun x ↦ ⟨g (i x), (hfg (i x) x.val.property).2⟩,
      (g.continuous.comp i.continuous).subtype_mk _⟩
  have h₁ : (ContinuousMap.subtypeVal K).Homotopic F :=
    homotopic_of_specializes fun x ↦ (subtype_specializes_iff _ _).mpr (h (i x)).1
  have h₂ : H.Homotopic F :=
    homotopic_of_specializes fun x ↦ (subtype_specializes_iff _ _).mpr (h (i x)).2.1
  have h₃ : H.Homotopic (ContinuousMap.const K ⟨z, hz⟩) :=
    homotopic_of_specializes fun x ↦ (subtype_specializes_iff _ _).mpr (h (i x)).2.2
  exact ⟨⟨z, hz⟩, (h₁.trans h₂.symm).trans h₃⟩

variable [Countable G]

private theorem countable_lifts (F : Finset (Space G)) :
    (project ⁻¹' (F : Set (Space G))).Countable := by
  choose r hr using fun p : Space G ↦ quotient_covering.surjective p
  have h : (⋃ p ∈ (F : Set (Space G)), range (fun g : G ↦ g • r p)).Countable :=
    F.finite_toSet.countable.biUnion fun _ _ ↦ countable_range _
  refine h.mono ?_
  intro x hx
  exact mem_iUnion₂.mpr ⟨project x, hx,
    quotient_covering.apply_eq_iff_mem_orbit.mp (hr (project x)).symm⟩

/-- A countable operation on finite sets of orbits ensures that every compact
subset of the corresponding part of the covering space contracts there. -/
theorem contraction_operation :
    ∃ R : Finset (Space G) → Set (Space G), (∀ F, (R F).Countable) ∧
      ∀ S : Set (Space G), (∀ F : Finset (Space G), (↑F : Set (Space G)) ⊆ S → R F ⊆ S) →
        ∀ K : Set ↥(project ⁻¹' S), IsCompact K → (ContinuousMap.subtypeVal K).Nullhomotopic := by
  classical
  choose f g z h using fun T : Finset (Space G) ↦ moves T
  let D (F T : Finset (Space G)) : Set ↥(cones T) :=
    Subtype.val ⁻¹' (project ⁻¹' (F : Set (Space G)))
  let R (F : Finset (Space G)) := ⋃ T ∈ (F.powerset : Set (Finset (Space G))),
    insert (project (z T)) (((project ∘ f T) '' D F T) ∪ ((project ∘ g T) '' D F T))
  refine ⟨R, fun F ↦ ?_, fun S hs K hk ↦ ?_⟩
  · refine F.powerset.finite_toSet.countable.biUnion fun T _ ↦ ?_
    have hc : (D F T).Countable := (countable_lifts F).preimage Subtype.val_injective
    exact Countable.insert _ ((hc.image _).union (hc.image _))
  obtain ⟨T, hT, hK⟩ := finite_cones hk
  refine restrict_moves S T (f T) (g T) (z T) (h T) ?_ ?_ hK
  · exact hs T hT (mem_biUnion (Finset.mem_powerset_self T) (mem_insert _ _))
  intro x hx
  let F := insert (project x.val) T
  have hF : (F : Set (Space G)) ⊆ S := by
    rw [show F = insert (project x.val) T from rfl, Finset.coe_insert]
    exact insert_subset hx hT
  have ht : T ∈ (F.powerset : Set (Finset (Space G))) :=
    Finset.mem_powerset.mpr (Finset.subset_insert _ _)
  have hd : x ∈ D F T := Finset.mem_insert_self _ _
  exact ⟨hs F hF (mem_biUnion ht (Or.inr (Or.inl ⟨x, hd, rfl⟩))),
    hs F hF (mem_biUnion ht (Or.inr (Or.inr ⟨x, hd, rfl⟩)))⟩

end TopologyByExample.UpperLabels
