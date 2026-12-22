/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Connected.LocallyConnected
import Mathlib.Topology.Algebra.Group.Basic

/-!
# Spaces with compact frontiers

In a locally connected regular space with a basis of open sets with compact
frontiers, the compact-open topology on homeomorphisms makes inverse evaluation
continuous. A topological group with such a basis and a nondegenerate compact
connected set has a compact neighbourhood of the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.HomeoGroups

/-- Every neighbourhood contains an open neighbourhood with compact frontier. -/
@[expose] def CompactFrontierBasis (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ IsCompact (frontier V)

namespace CompactFrontierBasis

variable {X : Type*} [TopologicalSpace X]

private theorem meets {V D : Set X} (hv : IsOpen V) (hd : IsPreconnected D)
    (h₁ : (D ∩ V).Nonempty) (h₂ : (D ∩ Vᶜ).Nonempty) : (D ∩ frontier V).Nonempty := by
  by_contra h
  have hm : ∀ z ∈ D, z ∈ closure V → z ∈ V := by
    intro z hz hc
    by_contra hn
    exact h ⟨z, hz, hc, by rwa [hv.interior_eq]⟩
  have hsub : D ⊆ V ∪ (closure V)ᶜ := by
    intro z hz
    exact or_iff_not_imp_left.mpr fun hn hc ↦ hn (hm z hz hc)
  obtain ⟨z, hz, hn⟩ := h₂
  obtain ⟨w, _, hw, hw'⟩ := hd V _ hv isClosed_closure.isOpen_compl hsub h₁
    ⟨z, hz, fun hc ↦ hn (hm z hz hc)⟩
  exact hw' (subset_closure hw)

/-- A compact frontier keeps preimages of a connected neighbourhood on the right side. -/
theorem compactOpen [RegularSpace X] [LocallyConnectedSpace X] (b : CompactFrontierBasis X) :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hinv : Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2) := by
    rw [continuous_def]
    intro W hw
    apply isOpen_iff_forall_mem_open.mpr
    rintro ⟨h, x⟩ hx
    obtain ⟨V, hv, hq, hvw, hcomp⟩ := b (h.symm x) W hw hx
    obtain ⟨N, hn, hnc, hsub⟩ := exists_mem_nhds_isClosed_subset
      ((h.isOpenMap V hv).mem_nhds (show x ∈ h '' V from ⟨_, hq, h.apply_symm_apply x⟩))
    let C := connectedComponentIn (interior N) x
    have hxC : x ∈ C := mem_connectedComponentIn (mem_interior_iff_mem_nhds.mpr hn)
    have hCo : IsOpen C := isOpen_interior.connectedComponentIn
    have hCN : C ⊆ N := (connectedComponentIn_subset _ _).trans interior_subset
    let W₀ : Set (X ≃ₜ X) :=
      Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f (frontier V) Nᶜ}
    let W₁ : Set (X ≃ₜ X) :=
      Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {h.symm x} C}
    refine ⟨(W₀ ∩ W₁) ×ˢ C, ?_, ?_, ?_⟩
    · rintro ⟨k, z⟩ ⟨⟨hk, hk'⟩, hz⟩
      apply hvw
      by_contra hnot
      have hd : IsPreconnected (k.symm '' C) :=
        isPreconnected_connectedComponentIn.image _ k.symm.continuous.continuousOn
      obtain ⟨_, ⟨u, hu, rfl⟩, hfr⟩ := meets hv hd
        ⟨h.symm x, ⟨_, hk' rfl, k.symm_apply_apply _⟩, hq⟩
        ⟨k.symm z, ⟨z, hz, rfl⟩, hnot⟩
      exact hk hfr (show k (k.symm u) ∈ N by simpa using hCN hu)
    · refine IsOpen.prod (IsOpen.inter ?_ ?_) hCo
      · exact (ContinuousMap.isOpen_setOfPred_mapsTo hcomp hnc.isOpen_compl).preimage
          continuous_induced_dom
      · exact (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hCo).preimage
          continuous_induced_dom
    · refine ⟨⟨?_, ?_⟩, hxC⟩
      · intro z hz hmem
        obtain ⟨w, hw', he⟩ := hsub hmem
        have : w = z := h.injective he
        exact hz.2 (by rwa [hv.interior_eq, ← this])
      · rintro z (rfl : z = h.symm x)
        exact show h (h.symm x) ∈ C by simpa using hxC
  have hi : Continuous (fun h : X ≃ₜ X ↦ h.symm) := by
    apply continuous_induced_rng.mpr
    exact ContinuousMap.continuous_of_continuous_uncurry _ hinv
  have heval : Continuous (fun p : (X ≃ₜ X) × X ↦ p.1 p.2) := hinv.comp (hi.prodMap continuous_id)
  refine ⟨?_, hi⟩
  apply continuous_induced_rng.mpr
  apply ContinuousMap.continuous_of_continuous_uncurry
  exact heval.comp ((continuous_snd.comp continuous_fst).prodMk
    (heval.comp ((continuous_fst.comp continuous_fst).prodMk continuous_snd)))

/-- All small translates of a connected set that crosses a frontier still meet the frontier. -/
theorem not_group [T2Space X] [NowhereLocallyCompactSpace X] (b : CompactFrontierBasis X)
    {K : Set X} (hc : IsCompact K) (hconn : IsPreconnected K)
    {p q : X} (hp : p ∈ K) (hq : q ∈ K) (hne : p ≠ q) :
    ¬ AdmitsTopologicalGroupStructure X := by
  rintro ⟨⟨mul, cont⟩⟩
  let := mul
  let := cont
  obtain ⟨A, B, ho, ho', hpa, hqb, hd⟩ := t2_separation hne
  obtain ⟨V, hv, hV, hva, hcomp⟩ := b p A ho hpa
  let S := (fun z : X × X ↦ z.1 / z.2) '' ((frontier V) ×ˢ K)
  have hS : IsCompact S := (hcomp.prod hc).image (continuous_fst.div' continuous_snd)
  apply nowhereLocallyCompactSpace_iff_no_compact_nhds.mp inferInstance (1 : X)
  refine ⟨S, ?_, hS⟩
  have h₁ : ∀ᶠ t : X in 𝓝 1, t * p ∈ V :=
    (hv.preimage (continuous_id.mul continuous_const)).mem_nhds (by simpa using hV)
  have h₂ : ∀ᶠ t : X in 𝓝 1, t * q ∈ B :=
    (ho'.preimage (continuous_id.mul continuous_const)).mem_nhds (by simpa using hqb)
  filter_upwards [h₁, h₂] with t htp htq
  have hm : IsPreconnected ((fun z ↦ t * z) '' K) :=
    hconn.image _ (continuous_const.mul continuous_id).continuousOn
  obtain ⟨_, ⟨z, hz, rfl⟩, hfr⟩ := meets hv hm ⟨t * p, ⟨p, hp, rfl⟩, htp⟩
    ⟨t * q, ⟨q, hq, rfl⟩, fun ht ↦ disjoint_left.mp hd (hva ht) htq⟩
  exact ⟨(t * z, z), ⟨hfr, hz⟩, mul_div_cancel_right _ _⟩

end CompactFrontierBasis
end TopologyByExample.HomeoGroups
