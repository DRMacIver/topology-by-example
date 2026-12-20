/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CdhQuasicomponents
public import TopologyByExample.Theorems.CdhSeparation

/-!
# Orbits of finite stabilizers in separable CDH spaces with isolated points

We use the finite-tuple argument in `CdhPairsStabilizers`, following van Mill,
and allow arbitrary isolated points in the fixed set. The dense set need
only remain dense off this set. We also extract component homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomogeneousCut

variable {X : Type*} [TopologicalSpace X]

variable [SeparableSpace X] [CountableDenseHomogeneousSpace X]

open CdhStabilizer OpenProblems.Solutions.CdhSeparation

omit [SeparableSpace X] in
private theorem closure_off (F : Finset X) {D B : Set X}
    (hd : Dense D) (hc : D.Countable)
    (hinv : ∀ g : X ≃ₜ X, (∀ z ∈ F, g z = z) → ∀ z, g z ∈ B ↔ z ∈ B) :
    closure (D ∩ (B ∩ (F : Set X)ᶜ)) ∩ (F : Set X)ᶜ ⊆ B := by
  let E := D ∩ (B ∩ (F : Set X)ᶜ)
  let A := E ∪ (D \ closure E)
  have hAD : A ⊆ D := union_subset inter_subset_left sdiff_subset
  have hAd : Dense A := by
    apply dense_closure.mp
    apply hd.mono
    intro z hz
    by_cases h : z ∈ closure E
    · exact closure_mono subset_union_left h
    exact subset_closure (Or.inr ⟨hz, h⟩)
  rintro p ⟨hp, hpF⟩
  obtain ⟨g, hg, hga⟩ := exists_homeomorph_fixing_finset_subset F
    ((hc.mono (show E ⊆ D from inter_subset_left)).insert p)
    (insert_subset hpF (fun _ h ↦ h.2.2)) (hc.mono hAD) hAd
  have he : g '' E ⊆ E := by
    rintro _ ⟨z, hz, rfl⟩
    refine ⟨hAD (hga ⟨z, mem_insert_of_mem _ hz, rfl⟩), (hinv g hg z).mpr hz.2.1, ?_⟩
    intro hm
    exact hz.2.2 (show z ∈ F from (g.injective (hg _ hm)) ▸ hm)
  have hm : g p ∈ closure E := by
    apply closure_mono he
    rw [← g.image_closure]
    exact mem_image_of_mem _ hp
  exact (hinv g hg p).mp ((hga ⟨p, mem_insert _ _, rfl⟩).resolve_right fun h ↦ h.2 hm).2.1

/-- In a separable CDH space the pointwise stabilizer of any finite set
has open orbits off that set, even when some fixed points are isolated.
More generally every invariant set is relatively open there. -/
theorem isOpen_off (F : Finset X) {B : Set X}
    (hinv : ∀ g : X ≃ₜ X, (∀ z ∈ F, g z = z) → ∀ z, g z ∈ B ↔ z ∈ B) :
    IsOpen (B ∩ (F : Set X)ᶜ) := by
  have : T1Space X := t1_of_separable_cdh
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  have ho := F.finite_toSet.isClosed.isOpen_compl
  have heq : B ∩ (F : Set X)ᶜ =
      (closure (D ∩ (Bᶜ ∩ (F : Set X)ᶜ)))ᶜ ∩ (F : Set X)ᶜ := by
    apply Subset.antisymm
    · have hh := closure_off F hd hc (B := Bᶜ) fun g hg z ↦ not_congr (hinv g hg z)
      exact fun _ hx ↦ ⟨fun hu ↦ hh ⟨hu, hx.2⟩ hx.1, hx.2⟩
    rintro x ⟨hx, hxF⟩
    have hm : x ∈ closure (D ∩ (B ∩ (F : Set X)ᶜ)) ∪
        closure (D ∩ (Bᶜ ∩ (F : Set X)ᶜ)) := by
      rw [← closure_union, ← inter_union_distrib_left, ← union_inter_distrib_right,
        union_compl_self, univ_inter]
      rw [inter_comm D]
      exact hd.open_subset_closure_inter ho hxF
    exact ⟨closure_off F hd hc hinv ⟨hm.resolve_right hx, hxF⟩, hxF⟩
  rw [heq]
  exact isClosed_closure.isOpen_compl.inter ho

/-- The finite pointwise stabilizer is transitive along every preconnected
subset of its complement. No separation or perfection assumption is needed. -/
theorem move_off (F : Finset X) {S : Set X} (hs : IsPreconnected S)
    (hF : S ⊆ (F : Set X)ᶜ) {x y : X} (hx : x ∈ S) (hy : y ∈ S) :
    ∃ g : X ≃ₜ X, (∀ z ∈ F, g z = z) ∧ g x = y := by
  let B : Set X := {w | ∃ g : X ≃ₜ X, (∀ z ∈ F, g z = z) ∧ g x = w}
  have hb (g : X ≃ₜ X) (hg : ∀ z ∈ F, g z = z) (w : X) : g w ∈ B ↔ w ∈ B := by
    constructor
    · rintro ⟨k, hk, he⟩
      refine ⟨k.trans g.symm, fun z hz ↦ ?_, ?_⟩
      · rw [Homeomorph.trans_apply, hk z hz, g.symm_apply_eq, hg z hz]
      rw [Homeomorph.trans_apply, he, g.symm_apply_apply]
    rintro ⟨k, hk, rfl⟩
    exact ⟨k.trans g, fun z hz ↦ by rw [Homeomorph.trans_apply, hk z hz, hg z hz], rfl⟩
  have hcover : S ⊆ B ∩ (F : Set X)ᶜ ∪ Bᶜ ∩ (F : Set X)ᶜ := by
    rw [← union_inter_distrib_right, union_compl_self, univ_inter]
    exact hF
  by_contra h
  obtain ⟨_, _, ⟨hz, _⟩, hn, _⟩ := hs _ _ (isOpen_off F hb)
    (isOpen_off F (B := Bᶜ) fun g hg w ↦ not_congr (hb g hg w)) hcover
    ⟨x, hx, ⟨Homeomorph.refl X, fun _ _ ↦ rfl, rfl⟩, hF hx⟩ ⟨y, hy, h, hF hy⟩
  exact hn hz

/-- A nontrivial connected component of a separable CDH space is clopen. -/
theorem isClopen_component {p : X} (ht : (connectedComponent p).Nontrivial) :
    IsClopen (connectedComponent p) := by
  have he : connectedComponent p = {y | ∀ U : Set X, IsClopen U → p ∈ U → y ∈ U} := by
    apply Subset.antisymm
    · exact fun _ hy _ hu hp ↦ hu.connectedComponent_subset hp hy
    intro y hy
    by_contra hn
    obtain ⟨U, hu, hp, hn'⟩ := exists_isClopen_of_notMem_connectedComponent hn
    exact hn' (hy U hu hp)
  rw [he] at ht ⊢
  exact isClopen_quasicomponent_of_nontrivial ht

/-- Every connected component of a separable CDH space is homogeneous. -/
theorem homogeneous_component (p : X) : HomogeneousSpace (connectedComponent p) := by
  constructor
  rintro ⟨x, hx⟩ ⟨y, hy⟩
  obtain ⟨g, _, hxy⟩ := move_off ∅ isPreconnected_connectedComponent (by simp) hx hy
  have h (z : X) : z ∈ connectedComponent p ↔ g z ∈ connectedComponent p := by
    constructor
    · intro hz
      rw [connectedComponent_eq hy, ← hxy]
      rw [connectedComponent_eq hx] at hz
      exact g.continuous.mapsTo_connectedComponent x hz
    intro hz
    rw [connectedComponent_eq hx]
    rw [connectedComponent_eq hy, ← hxy] at hz
    simpa using g.symm.continuous.mapsTo_connectedComponent _ hz
  exact ⟨g.subtype h, Subtype.ext hxy⟩

end TopologyByExample.HomogeneousCut
