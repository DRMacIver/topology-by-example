/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SparseTwin042

/-!
# `TopologyByExample.Theorems.SparseTwin037`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenComposition
section _Consolidated_001

/-!
# Discontinuity of composition in homogeneous zero-dimensional spaces

Given a compact-open neighbourhood of the identity, one homeomorphism in it can move a
point off all the compact sets tested by the neighbourhood. A second one fixes all those
compact sets while moving the new point out of a prescribed neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- A compact-open neighbourhood of the identity permits changes supported near a given
point and ignores changes outside a suitable compact set. -/
theorem compactOpenControl (x : X) {S : Set C(X, X)} (hs : IsOpen S)
    (he : (Homeomorph.refl X).toContinuousMap ∈ S) :
    ∃ K V : Set X, IsCompact K ∧ IsOpen V ∧ x ∈ V ∧
      ∀ h : X ≃ₜ X, (∀ y ∈ K, h y = y ∨ y ∈ V ∧ h y ∈ V) → h.toContinuousMap ∈ S := by
  rw [ContinuousMap.compactOpen_eq] at hs
  change GenerateOpen _ S at hs
  induction hs with
  | basic s hs =>
    obtain ⟨K, hK, U, hU, rfl⟩ := hs
    change IsCompact K at hK
    change IsOpen U at hU
    have sub : K ⊆ U := fun _ hy ↦ he hy
    by_cases hx : x ∈ K
    · refine ⟨K, U, hK, hU, sub hx, fun h H y hy ↦ ?_⟩
      change h y ∈ U
      rcases H y hy with eq | hmem
      · exact eq.symm ▸ sub hy
      · exact hmem.2
    · refine ⟨K, Kᶜ, hK, hK.isClosed.isOpen_compl, hx, fun h H y hy ↦ ?_⟩
      have eq := (H y hy).resolve_right fun hh ↦ hh.1 hy
      change h y ∈ U
      exact eq.symm ▸ sub hy
  | univ => exact ⟨∅, univ, isCompact_empty, isOpen_univ, trivial, fun _ _ ↦ trivial⟩
  | inter s t _ _ ih it =>
    obtain ⟨K, U, hK, hU, hx, h⟩ := ih he.1
    obtain ⟨L, V, hL, hV, hy, g⟩ := it he.2
    refine ⟨K ∪ L, U ∩ V, hK.union hL, hU.inter hV, ⟨hx, hy⟩, fun f hf ↦ ⟨?_, ?_⟩⟩
    · exact h f fun y hz ↦ (hf y (.inl hz)).imp_right fun hh ↦ ⟨hh.1.1, hh.2.1⟩
    · exact g f fun y hz ↦ (hf y (.inr hz)).imp_right fun hh ↦ ⟨hh.1.2, hh.2.2⟩
  | sUnion T _ ih =>
    obtain ⟨s, hs, he⟩ := mem_sUnion.mp he
    obtain ⟨K, V, hK, hV, hx, h⟩ := ih s hs he
    exact ⟨K, V, hK, hV, hx, fun f hf ↦ mem_sUnion.mpr ⟨s, hs, h f hf⟩⟩

variable [ZeroDimensionalSpace X]

open TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

private theorem move {W : Set X} (hW : IsOpen W) {a b : X} (ha : a ∈ W) (hb : b ∈ W)
    (h : ∃ τ : X ≃ₜ X, τ a = b) :
    ∃ h : X ≃ₜ X, h a = b ∧ ∀ x ∉ W, h x = x := by
  by_cases hab : a = b
  · exact ⟨Homeomorph.refl X, hab, fun _ _ ↦ rfl⟩
  obtain ⟨τ, hτ⟩ := h
  obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := t2_separation hab
  obtain ⟨A, hA, haA, sub⟩ := exists_isClopen_mem_of_isOpen
    ((hU.inter hW).inter ((hV.inter hW).preimage τ.continuous))
    (show a ∈ U ∩ W ∩ τ ⁻¹' (V ∩ W) from ⟨⟨hu, ha⟩, by simpa [hτ] using And.intro hv hb⟩)
  have dis : ∀ z ∈ A, τ z ∉ A := fun z hz ht ↦
    hd.ne_of_mem (sub ht).1.1 (sub hz).2.1 rfl
  refine ⟨clopenSwap τ A hA dis, (clopenSwap_apply_of_mem _ _ _ _ haA).trans hτ, ?_⟩
  intro x hx
  apply clopenSwap_apply_of_not_mem
  · exact fun h ↦ hx (sub h).1.2
  · exact fun h ↦ hx (by simpa using (show τ (τ.symm x) ∈ W from (sub h).2.2))


omit [T2Space X] [ZeroDimensionalSpace X] in
private theorem escape [NowhereLocallyCompactSpace X] {K V : Set X} (hK : IsCompact K)
    (hV : IsOpen V) {x : X} (hx : x ∈ V) : ∃ y ∈ V, y ∉ K := by
  by_contra! hs
  have h : x ∈ interior K := interior_maximal hs hV hx
  rw [NowhereLocallyCompactSpace.out K hK] at h
  exact h

/-- Composition fails if every neighbourhood of each point of a nonempty orbit
meets that orbit outside every compact set. -/
theorem not_compactOpenHomeoGroup_of_escaping_orbit (x : X)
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
  have hc := ho.preimage h.continuous_comp
  rw [isOpen_prod_iff] at hc
  obtain ⟨A, D, hA, hD, ha, hd', sub⟩ :=
    hc (Homeomorph.refl X) (Homeomorph.refl X) (by simp [B, MapsTo, hx])
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp (hA.inter hD)
  have hi : Homeomorph.refl X ∈ A ∩ D := ⟨ha, hd'⟩
  rw [← he] at hi
  obtain ⟨K, V, hK, hV, hxV, test⟩ := compactOpenControl x hs hi
  obtain ⟨y, hy, hyK, τ, hτ⟩ := esc x hx' K V hK hV hxV
  obtain ⟨w, hw, hwK, σ, hσ⟩ := esc z hz' K W hK hW hzw
  obtain ⟨f, hf, fixf⟩ := move hV hxV hy ⟨τ, hτ⟩
  obtain ⟨g, hg, fixg⟩ := move hK.isClosed.isOpen_compl hyK hwK
    ⟨τ.symm.trans σ, by simp [← hτ, hσ]⟩
  have hfA : f ∈ A ∩ D := by
    rw [← he]
    apply test
    intro a _
    by_cases hmem : a ∈ V
    · exact .inr ⟨hmem, by
        by_contra hn
        exact hn ((f.injective (fixf _ hn)).symm ▸ hmem)⟩
    · exact .inl (fixf _ hmem)
  have hgD : g ∈ A ∩ D := by
    rw [← he]
    exact test g fun a ha ↦ .inl (fixg a (fun hn ↦ hn ha))
  have hfg : (f.trans g).toContinuousMap ∈ {u : C(X, X) | MapsTo u {x} U} :=
    sub (show (f, g) ∈ A ×ˢ D from ⟨hfA.1, hgD.2⟩)
  have hmem : g (f x) ∈ U := hfg (mem_singleton x)
  rw [hf, hg] at hmem
  exact disjoint_left.mp hd hmem hw

/-- Composition fails to be continuous for the compact-open topology on a nonempty
homogeneous zero-dimensional Hausdorff space in which compact sets have empty interior. -/
theorem not_compactOpenHomeoGroup_of_homogeneous_zeroDimensional
    [HomogeneousSpace X] [Nonempty X]
    [NowhereLocallyCompactSpace X] : ¬ CompactOpenHomeoGroup X := by
  apply not_compactOpenHomeoGroup_of_escaping_orbit (Classical.arbitrary X)
  intro z _ K V hK hV hz
  obtain ⟨y, hy, hyK⟩ := escape hK hV hz
  exact ⟨y, hy, hyK, HomogeneousSpace.out _ _⟩

end TopologyByExample.HomeoGroups

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SharpOrbits
section _Consolidated_002

/-!
# Sharp transitivity and clopen sets

On a uniquely homogeneous space no nonidentity homeomorphism fixes a point.
This restricts how a clopen piece can meet its translates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X] [UniquelyHomogeneousSpace X]

private theorem eq_id_at (h : X ≃ₜ X) {x : X} (hx : h x = x) (y : X) : h y = y := by
  have e : h = Homeomorph.refl X := (UniquelyHomogeneousSpace.out x x).unique hx rfl
  rw [e]
  rfl

/-- Sharp transitivity and pair interchange force the homeomorphism group to be abelian. -/
theorem uniquelyHomogeneous_bihomogeneous_abelian [BihomogeneousSpace X] :
    AbelianHomeomorphismGroup X := by
  have inv (h : X ≃ₜ X) (x : X) : h (h x) = x := by
    obtain ⟨g, hg, hg'⟩ := BihomogeneousSpace.out x (h x)
    have e : h = g := (UniquelyHomogeneousSpace.out x (h x)).unique rfl hg
    rw [e, hg]
    exact hg'
  refine ⟨fun f g ↦ ?_⟩
  apply Homeomorph.ext
  intro x
  change g (f x) = f (g x)
  have h : g (f (g (f x))) = x := inv (f.trans g) x
  apply f.injective
  apply g.injective
  rw [h, inv f, inv g]

private theorem stays_inside {U : Set X} (hu : IsClopen U) (f : X ≃ₜ X)
    {x : X} (hx : x ∈ U) (hfx : f x ∈ U) {y : X} (hy : y ∈ U) : f y ∈ U := by
  by_contra hfy
  let A := U ∩ (f ⁻¹' Uᶜ)
  have ha : IsClopen A := hu.inter (hu.compl.preimage f.continuous)
  have hd : ∀ z ∈ A, f z ∉ A := fun _ hz h ↦ hz.2 h.1
  have h1 : x ∉ A := fun h ↦ h.2 hfx
  have h2 : f.symm x ∉ A := fun h ↦ h.2 (by simpa using hx)
  have e := eq_id_at _ (clopenSwap_apply_of_not_mem f A ha hd h1 h2) y
  rw [clopenSwap_apply_of_mem f A ha hd ⟨hy, hfy⟩] at e
  exact hfy (e.symm ▸ hy)

private theorem singleton_side {U : Set X} (hu : IsClopen U) {z : X} (hz : z ∉ U) :
    U.Subsingleton := by
  classical
  intro x hx y hy
  obtain ⟨f, hf, _⟩ := UniquelyHomogeneousSpace.out x y
  have fwd := fun w hw ↦ stays_inside hu f hx (hf.symm ▸ hy) (y := w) hw
  have bwd := fun w hw ↦ stays_inside hu f.symm hy (f.symm_apply_eq.mpr hf.symm ▸ hx) (y := w) hw
  let h : X ≃ₜ X :=
    { toFun := fun w ↦ if w ∈ U then f w else w
      invFun := fun w ↦ if w ∈ U then f.symm w else w
      left_inv := by intro w; by_cases hw : w ∈ U <;> simp [hw, fwd w]
      right_inv := by intro w; by_cases hw : w ∈ U <;> simp [hw, bwd w]
      continuous_toFun := Continuous.if (by simp [hu.frontier_eq]) f.continuous continuous_id
      continuous_invFun :=
        Continuous.if (by simp [hu.frontier_eq]) f.symm.continuous continuous_id }
  have e := eq_id_at h (x := z) (by simp [h, hz]) x
  simpa [h, hx, hf] using e.symm

/-- A disconnected uniquely homogeneous space is discrete. -/
theorem uniquelyHomogeneous_disconnected_discrete (hd : ¬PreconnectedSpace X) :
    DiscreteTopology X := by
  rw [preconnectedSpace_iff_clopen] at hd
  push Not at hd
  obtain ⟨U, hu, hne, hn⟩ := hd
  obtain ⟨x, hx⟩ := hne
  obtain ⟨y, hy⟩ := nonempty_compl.mpr hn
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro a
  by_cases ha : a ∈ U
  · rw [← (singleton_side hu hy).eq_singleton_of_mem ha]
    exact hu.isOpen
  · rw [← (singleton_side hu.compl (z := x) (by simpa)).eq_singleton_of_mem ha]
    exact hu.compl.isOpen

end TopologyByExample.HomeoGroups

end
end _Consolidated_002
