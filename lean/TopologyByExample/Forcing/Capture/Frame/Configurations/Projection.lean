/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Variables
public import TopologyByExample.Forcing.Capture.Frame.Traces.Sections
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Projecting Borel predicates between powers

The section property supplies countably many witnesses in addition to
the coordinates of the parameter. Substituting each possibility yields
a countable union of Borel sets. Iteration projects to any shorter prefix.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X m A t u y : ZFSet.{u}} {P : ZFSet.{u} → Prop}

/-- A tuple is determined by its prefix and its last entry. -/
theorem append_eq (ht : ZFSet.IsFunc m X t) (hu : ZFSet.IsFunc (more m) X u)
    (hs : Same m t u) (he : apply u m = y) : append m t y = u := by
  subst y
  have hy := apply_mem_codomain hu (ZFSet.mem_insert _ _)
  refine eq_of_apply_eq (append_func ht hy) hu fun i hi ↦ ?_
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  · exact last_append ht hy
  exact (old_append ht hy hi).trans (hs _ hi)

/-- Appending a Borel variable gives a readable map of powers. -/
theorem Variable.extend (v : Variable V X m) (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    ∃ f ∈ V, ZFSet.IsFunc (tuples V X m) (tuples V X (more m)) f ∧
      Readable V X (more m) m f ∧ ∀ t ∈ tuples V X m, apply f t = append m t (v.get t) := by
  have hv := trans (omega_mem (M := V)) hm
  have hg := v.mem
  have hd : Definable2 V fun t u ↦ Same m t u ∧ apply u m = v.get t := by
    unfold get
    zfdef [def_same]
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable (tuples_mem _ hx _ hv)
    (tuples_mem _ hx _ (insert_mem hv hv)) hd fun t ht ↦ by
      have htf := (mem_tuples hx hm).mp ht
      have hy := v.vertex ht
      exact ⟨_, (mem_tuples hx (ZFSet.omega_succ hm)).mpr (append_func htf hy),
        fun _ hi ↦ (old_append htf hy hi).symm, last_append htf hy⟩
  refine ⟨_, hf, hff, ?_, fun t ht ↦ (append_eq ((mem_tuples hx hm).mp ht)
    ((mem_tuples hx (ZFSet.omega_succ hm)).mp (apply_mem_codomain hff ht))
    (he _ ht).1 (he _ ht).2).symm⟩
  intro i hi j hj k hk
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
  · exact (v.coord _ hj _ hk).of_iff fun _ ht ↦ by rw [(he _ ht).2]; rfl
  exact (coordinate hx hv hi hj hk).of_iff fun _ ht ↦ by rw [(he _ ht).1 _ hi]

/-- The given last entry supplies a witness in a section. -/
def Via (m A t y : ZFSet.{u}) : Prop := ∃ u ∈ A, Same m t u ∧ apply u m = y

/-- Section membership is Borel along each Borel choice of a last entry. -/
theorem via_test (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (ha : A ∈ borel V X (more m)) (v : Variable V X m) :
    Test V X m fun t ↦ Via m A t (v.get t) := by
  have hv := trans (omega_mem (M := V)) hm
  have hw := insert_mem hv hv
  obtain ⟨f, hf, hff, hr, he⟩ := v.extend hx hm
  refine ((Test.of_borel hx hw ha).pull hx hw hv hf hff hr).of_iff fun t ht ↦ ?_
  have htf := (mem_tuples hx hm).mp ht
  rw [he _ ht]
  refine ⟨fun h ↦ ⟨_, h, fun _ hi ↦ (old_append htf (v.vertex ht) hi).symm,
    last_append htf (v.vertex ht)⟩, ?_⟩
  rintro ⟨u, hu, hs, h⟩
  have huf := (mem_tuples hx (ZFSet.omega_succ hm)).mp (borel_sub hx hw ha hu)
  rwa [append_eq htf huf hs h]

/-- One projection using the section property. -/
theorem project_one (hx : X ∈ V) (hsec : Sections V X) (hm : m ∈ ZFSet.omega)
    (ha : A ∈ borel V X (more m)) : Test V X m fun t ↦ ∃ u ∈ A, Same m t u := by
  obtain ⟨D, hd, hs, hc, hh⟩ := hsec _ hm A ha
  have hv := trans (omega_mem (M := V)) hm
  have hav := trans (borel_mem _ hx _ (insert_mem hv hv)) ha
  have h₁ : Definable2 V fun y t ↦ Via m A t y := by
    unfold Via
    zfdef [def_same]
  have h₂ : Definable2 V fun i t ↦ Via m A t (apply t i) := by
    unfold Via
    zfdef [def_same]
  have ht₁ := Test.ex hx hv hd hc h₁ fun y hy ↦ by
    obtain ⟨v, he⟩ := Variable.const hx hv (hs hy)
    exact (via_test hx hm ha v).of_iff fun _ ht ↦ by rw [he _ ht]
  have ht₂ := Test.ex hx hv hv (countable_index hm) h₂ fun i hi ↦ by
    obtain ⟨v, he⟩ := Variable.projection hx hm ⟨i, hi⟩
    exact (via_test hx hm ha v).of_iff fun _ ht ↦ by rw [he _ ht]; rfl
  refine (ht₁.or ht₂ hx hv).of_iff fun t _ ↦ ?_
  constructor
  · rintro (⟨_, -, u, hu, he, -⟩ | ⟨_, -, u, hu, he, -⟩) <;> exact ⟨u, hu, he⟩
  rintro ⟨u, hu, htu⟩
  obtain ⟨w, hw, huw, hy⟩ := hh u hu
  have he : Same m t w := fun _ hi ↦ (htu _ hi).trans (huw _ hi)
  rcases hy with hy | ⟨i, hi, e⟩
  · exact .inl ⟨_, hy, _, hw, he, rfl⟩
  exact .inr ⟨_, hi, _, hw, he, e.trans (htu _ hi).symm⟩

/-- Project a Borel predicate to a shorter prefix. -/
theorem project {k l : ℕ} (hx : X ∈ V) (hsec : Sections V X) (hle : k ≤ l)
    (hp : Test V X (zfNat l) P) :
    Test V X (zfNat k) fun t ↦ ∃ u ∈ tuples V X (zfNat l), Same (zfNat k) t u ∧ P u := by
  induction hle generalizing P with
  | refl =>
    refine hp.of_iff fun t ht ↦ ⟨fun h ↦ ⟨_, ht, fun _ _ ↦ rfl, h⟩, ?_⟩
    rintro ⟨u, hu, he, hp⟩
    have h := eq_of_apply_eq ((mem_tuples hx (zfNat_mem_omega k)).mp ht)
      ((mem_tuples hx (zfNat_mem_omega k)).mp hu) he
    exact h.symm ▸ hp
  | @step l hkl ih =>
    have hm := zfNat_mem_omega.{u} l
    have hi : zfNat.{u} k ⊆ zfNat l := zfNat_subset_iff.mpr hkl
    refine (ih (project_one hx hsec hm hp)).of_iff fun t _ ↦ ?_
    constructor
    · rintro ⟨v, -, htv, u, hu, hvu⟩
      obtain ⟨hu, hp⟩ := ZFSet.mem_sep.mp hu
      exact ⟨_, hu, fun _ h ↦ (htv _ h).trans (hvu _ (hi h)), hp⟩
    rintro ⟨u, hu, htu, hp⟩
    have huf := (mem_tuples hx (ZFSet.omega_succ hm)).mp hu
    have hv {i} (h : i ∈ zfNat.{u} l) := read_restrict huf (old_index _) h
    exact ⟨_, (mem_tuples hx hm).mpr (isFunc_restrict_of_subset huf (old_index _)),
      fun _ h ↦ (htu _ h).trans (hv (hi h)).symm, _, ZFSet.mem_sep.mpr ⟨hu, hp⟩, fun _ h ↦ hv h⟩

end TopologyByExample.Forcing.CaptureFrame
