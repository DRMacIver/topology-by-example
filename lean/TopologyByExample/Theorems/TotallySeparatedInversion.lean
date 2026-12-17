/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.TinyBundle021
public import TopologyByExample.Theorems.SparseTwin041
import Mathlib.Tactic.TypeStar

/-!
# Compact-open inversion on totally separated spaces

The compact-open topology only tests a homeomorphism on compact sets. In a totally
separated space, a clopen neighbourhood can avoid any compact set missing its centre.
This permits small changes on a prescribed compact set even without a clopen basis.

Suppose an orbit escapes every compact set in every neighbourhood of each of its points.
A first swap moves x out of the compact test set K, while respecting the tests at x.
A second swap sends a distant point to x and fixes the image of K under the first swap.
Their composite passes the forward tests but its inverse moves x far away.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups

open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] [TotallySeparatedSpace X]

private theorem avoid_compact {x : X} {K : Set X} (hK : IsCompact K) (hx : x ∉ K) :
    ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ ∀ z ∈ K, z ∉ U := by
  choose V hV hzV hxV using fun z : K ↦
    exists_isClopen_of_totally_separated (show z.val ≠ x by
      intro h
      exact hx (h ▸ z.property))
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover V (fun z ↦ (hV z).isOpen)
    (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, hzV _⟩)
  refine ⟨(⋃ z ∈ F, V z)ᶜ, (isClopen_biUnion_finset fun z _ ↦ hV z).compl, ?_,
    fun z hz hn ↦ hn (hF hz)⟩
  intro hm
  obtain ⟨z, _, hz⟩ := mem_iUnion₂.mp hm
  exact hxV z hz

/-- A swap from a to b outside K can be controlled on K, even if the whole
support cannot be made small. The image of K misses a. -/
private theorem controlled_swap {K V : Set X} (hK : IsCompact K) (hV : IsOpen V)
    {a b : X} (ha : a ∈ V) (hb : b ∈ V) (hab : a ≠ b) (hbK : b ∉ K)
    (e : X ≃ₜ X) (he : e a = b) :
    ∃ f : X ≃ₜ X, f a = b ∧ a ∉ f '' K ∧ ∀ z ∈ K, f z = z ∨ z ∈ V ∧ f z ∈ V := by
  obtain ⟨P, hP, haP, hbP⟩ := exists_isClopen_of_totally_separated hab
  obtain ⟨Q, hQ, haQ, avoid⟩ := avoid_compact
    ((hK.inter_right (hV.inter (hV.preimage e.continuous)).isClosed_compl).union
      (hK.image e.symm.continuous)) (x := a) (by
        rintro (⟨_, hn⟩ | ⟨z, hz, hez⟩)
        · exact hn ⟨ha, show e a ∈ V by rwa [he]⟩
        · exact hbK ((e.symm_apply_eq.mp hez).trans he ▸ hz))
  let A := (P ∩ e ⁻¹' Pᶜ) ∩ Q
  have hA : IsClopen A := (hP.inter (hP.compl.preimage e.continuous)).inter hQ
  have haA : a ∈ A := ⟨⟨haP, show e a ∈ Pᶜ by rwa [he]⟩, haQ⟩
  have dis : ∀ z ∈ A, e z ∉ A := fun _ hz ht ↦ hz.1.2 ht.1.1
  let f := clopenSwap e A hA dis
  have fix (z : X) (hz : z ∈ K) (hn : z ∉ A) : f z = z :=
    clopenSwap_apply_of_not_mem _ _ _ _ hn
      (fun h ↦ avoid _ (Or.inr ⟨z, hz, rfl⟩) h.2)
  refine ⟨f, (clopenSwap_apply_of_mem _ _ _ _ haA).trans he, ?_, ?_⟩
  · rintro ⟨z, hz, h⟩
    by_cases hA' : z ∈ A
    · have heq : e z = a := (clopenSwap_apply_of_mem e A hA dis hA').symm.trans h
      exact dis z hA' (heq.symm ▸ haA)
    · exact hA' ((h.symm.trans (fix z hz hA')) ▸ haA)
  · intro z hz
    by_cases hA' : z ∈ A
    · right
      rw [show f z = e z from clopenSwap_apply_of_mem _ _ _ _ hA']
      by_contra hn
      exact avoid _ (Or.inl ⟨hz, hn⟩) hA'.2
    · exact Or.inl (fix z hz hA')

/-- An orbit that escapes all local compact tests prevents compact-open inversion
from being continuous on a totally separated space. -/
theorem not_compactOpenHomeoGroup_of_totallySeparated_escaping_orbit (x : X)
    (esc : ∀ z : X, (∃ e : X ≃ₜ X, e x = z) → ∀ K V : Set X, IsCompact K → IsOpen V →
      z ∈ V → ∃ y ∈ V, y ∉ K ∧ ∃ e : X ≃ₜ X, e x = y) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hx' : ∃ e : X ≃ₜ X, e x = x := ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨z, _, hz, hz'⟩ := esc x hx' {x} univ isCompact_singleton isOpen_univ (mem_univ x)
  obtain ⟨U, W, hU, hW, hx, hzw, hd⟩ := t2_separation (Ne.symm (show z ≠ x from hz))
  let B := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {x} U}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hU).preimage continuous_induced_dom
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (ho.preimage h.continuous_symm)
  have hi : Homeomorph.refl X ∈ Homeomorph.symm ⁻¹' B := by simp [B, MapsTo, hx]
  rw [← he] at hi
  obtain ⟨K, V, hK, hV, hxV, test⟩ := compactOpenControl x hs hi
  obtain ⟨y, hy, hyK, τ, hτ⟩ := esc x hx' (insert x K) V (hK.insert x) hV hxV
  obtain ⟨f, _, hxK, hf⟩ := controlled_swap hK hV hxV hy
    (fun hxy ↦ hyK (Or.inl hxy.symm)) (fun h' ↦ hyK (Or.inr h')) τ hτ
  have hc := hK.image f.continuous
  obtain ⟨w, hw, hwK, σ, hσ⟩ := esc z hz' (insert (f.symm x) K) W
    (hK.insert _) hW hzw
  have hw' : f w ∉ f '' K := by
    rintro ⟨w', hw', heq⟩
    exact hwK (Or.inr (f.injective heq ▸ hw'))
  have hfx : f w ≠ x := fun h' ↦ hwK (Or.inl (f.symm_apply_eq.mpr h'.symm).symm)
  obtain ⟨g, hgx, _, hg⟩ := controlled_swap hc hc.isClosed.isOpen_compl hw' hxK hfx
    hxK (σ.trans f).symm ((σ.trans f).symm_apply_eq.mpr (by simp [hσ]))
  have hp : f.trans g ∈ Homeomorph.symm ⁻¹' B := by
    rw [← he]
    apply test
    intro a ha
    have hfa : f a ∈ f '' K := ⟨a, ha, rfl⟩
    have hfix := (hg _ hfa).resolve_right (fun hn ↦ hn.1 hfa)
    rw [Homeomorph.trans_apply, hfix]
    exact hf a ha
  have hm : f.symm (g.symm x) ∈ U := (show MapsTo (f.trans g).symm {x} U from hp)
    (mem_singleton x)
  rw [g.symm_apply_eq.mpr hgx.symm, f.symm_apply_apply] at hm
  exact disjoint_left.mp hd hm hw

/-- On a homogeneous totally separated space, the compact-open group property
implies local compactness. -/
theorem locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
    [HomogeneousSpace X] [CompactOpenHomeoGroup X] : LocallyCompactSpace X := by
  by_cases hne : Nonempty X
  · by_contra hn
    have := PolishSpaces.homogeneous_t2_not_locallyCompact_nowhereLocallyCompact hn
    refine not_compactOpenHomeoGroup_of_totallySeparated_escaping_orbit hne.some ?_ inferInstance
    intro z _ K V hK hV hz
    have hns : ¬ V ⊆ K := by
      intro hs
      have hm := interior_maximal hs hV hz
      rw [NowhereLocallyCompactSpace.out K hK] at hm
      exact hm
    obtain ⟨y, hy, hyK⟩ := not_subset.mp hns
    exact ⟨y, hy, hyK, HomogeneousSpace.out _ _⟩
  · have : IsEmpty X := not_nonempty_iff.mp hne
    infer_instance

end TopologyByExample.HomeoGroups

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- A disconnected strongly 2-homogeneous space whose homeomorphism group is a topological
group in the compact-open topology is strongly locally homogeneous. -/
theorem slh_of_stronglyTwoHomogeneous_compactOpenHomeoGroup_not_connected
    [StronglyTwoHomogeneousSpace X] [CompactOpenHomeoGroup X] (hd : ¬ PreconnectedSpace X) :
    StronglyLocallyHomogeneousSpace X := by
  have : TotallySeparatedSpace X := stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : BihomogeneousSpace X := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace X := PolishSpaces.bihomogeneous_homogeneous
  have : LocallyCompactSpace X :=
    locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
  exact stronglyTwoHomogeneous_weaklyLocallyCompact_not_connected_slh hd

end TopologyByExample.HomeoGroups
