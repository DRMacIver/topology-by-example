/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.Topology.Algebra.Module.Cardinality
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A sequentially discrete space with the fixed-point property and no countable dispersion set

The space `TopologyByExample.PlaneApex`.

Refine the euclidean topology of the plane `ℂ` by allowing countable deletions from open sets, and
adjoin an apex whose neighbourhoods have countable complement. Countable sets are closed, so the
space is sequentially discrete. Nonempty open sets of the refined plane are uncountable, so every
neighbourhood of the apex meets every nonempty open set; hence the space is connected. If a
continuous self-map sends the apex to a plane point `x`, then (separating two plane points by
disjoint euclidean discs) no point can map to a plane point other than `x`, so the fibre of `x` is
clopen and the map is constant with value `x`, which is then fixed. Finally, removing any countable
set leaves the plane minus a countable set, which is euclidean connected; two refined open sets
splitting it would yield two euclidean open sets splitting it, so it stays connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The plane with countable deletions, together with an apex. -/
def PlaneApex : Type := Option ℂ

namespace PlaneApex

/-- The plane points. -/
def e : ℂ → PlaneApex := Option.some

/-- The apex. -/
def p : PlaneApex := Option.none

theorem e_injective : Function.Injective e := Option.some_injective ℂ

theorem e_ne_p (z : ℂ) : e z ≠ p := Option.some_ne_none z

theorem eq_p_or_exists (w : PlaneApex) : w = p ∨ ∃ z, w = e z := by
  cases w with
  | none => exact .inl rfl
  | some z => exact .inr ⟨z, rfl⟩

/-- Plane points have euclidean neighbourhoods with countable deletions; neighbourhoods of the
apex have countable complement in the plane. -/
instance : TopologicalSpace PlaneApex where
  IsOpen O := (p ∈ O → (e ⁻¹' O)ᶜ.Countable) ∧
    ∀ z, e z ∈ O → ∃ U C : Set ℂ, IsOpen U ∧ C.Countable ∧ z ∈ U ∧ U \ C ⊆ e ⁻¹' O
  isOpen_univ := ⟨fun _ ↦ by simp, fun z _ ↦ ⟨univ, ∅, isOpen_univ, countable_empty,
    mem_univ z, fun _ _ ↦ mem_univ _⟩⟩
  isOpen_inter O W hO hW := by
    refine ⟨fun hp ↦ ?_, fun z hz ↦ ?_⟩
    · rw [preimage_inter, compl_inter]
      exact (hO.1 hp.1).union (hW.1 hp.2)
    · obtain ⟨U, C, hU, hC, hzU, hUC⟩ := hO.2 z hz.1
      obtain ⟨V, D, hV, hD, hzV, hVD⟩ := hW.2 z hz.2
      exact ⟨U ∩ V, C ∪ D, hU.inter hV, hC.union hD, ⟨hzU, hzV⟩, fun y hy ↦
        ⟨hUC ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩, hVD ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun ⟨O, hO, hp⟩ ↦ ((hS O hO).1 hp).mono
      (compl_subset_compl.2 (preimage_mono (subset_sUnion_of_mem hO))), ?_⟩
    rintro z ⟨O, hO, hz⟩
    obtain ⟨U, C, hU, hC, hzU, hUC⟩ := (hS O hO).2 z hz
    exact ⟨U, C, hU, hC, hzU, fun y hy ↦ ⟨O, hO, hUC hy⟩⟩

theorem isClosed_of_countable {K : Set PlaneApex} (hK : K.Countable) : IsClosed K := by
  refine ⟨fun _ ↦ ?_, fun z hz ↦ ⟨univ, e ⁻¹' K, isOpen_univ, hK.preimage e_injective,
    mem_univ z, fun y hy ↦ hy.2⟩⟩
  simpa [preimage_compl] using hK.preimage e_injective

theorem isOpen_image {U : Set ℂ} (hU : IsOpen U) : IsOpen (e '' U) := by
  refine ⟨fun ⟨z, _, hz⟩ ↦ (e_ne_p z hz).elim, fun z hz ↦ ⟨U, ∅, hU, countable_empty, ?_, ?_⟩⟩
  · obtain ⟨y, hy, hyz⟩ := hz
    exact e_injective hyz ▸ hy
  · exact fun y hy ↦ ⟨y, hy.1, rfl⟩

/-- An open set containing a plane point has uncountable plane part. -/
theorem not_countable_of_mem {O : Set PlaneApex} (hO : IsOpen O) {z : ℂ} (hz : e z ∈ O) :
    ¬ (e ⁻¹' O).Countable := by
  intro h
  obtain ⟨U, C, hU, hC, hzU, hUC⟩ := hO.2 z hz
  obtain ⟨y, hyU, hy⟩ := ((hC.union h).dense_compl ℝ).inter_open_nonempty U hU ⟨z, hzU⟩
  exact hy (Or.inr (hUC ⟨hyU, fun h ↦ hy (Or.inl h)⟩))

/-- A neighbourhood of the apex meets every open set containing a plane point. -/
theorem inter_nonempty {O W : Set PlaneApex} (hO : IsOpen O) (hp : p ∈ O) (hW : IsOpen W)
    {z : ℂ} (hz : e z ∈ W) : ∃ y, e y ∈ O ∧ e y ∈ W := by
  by_contra h
  push Not at h
  exact not_countable_of_mem hW hz ((hO.1 hp).mono
    (show e ⁻¹' W ⊆ (e ⁻¹' O)ᶜ from fun y hy hyO ↦ h y hyO hy))

theorem preconnectedSpace : PreconnectedSpace PlaneApex := by
  have key : ∀ C : Set PlaneApex, IsClopen C → p ∈ C → C = univ := by
    intro C hC hpC
    rw [eq_univ_iff_forall]
    intro w
    rcases eq_p_or_exists w with rfl | ⟨z, rfl⟩
    · exact hpC
    · by_contra hz
      obtain ⟨y, hy, hy'⟩ := inter_nonempty hC.isOpen hpC hC.compl.isOpen
        (show e z ∈ Cᶜ from hz)
      exact hy' hy
  rw [preconnectedSpace_iff_clopen]
  intro C hC
  by_cases hpC : p ∈ C
  · exact Or.inr (key C hC hpC)
  · left
    simpa using key Cᶜ hC.compl hpC

theorem fixedPointProperty : FixedPointProperty PlaneApex := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases eq_p_or_exists (f p) with hfp | ⟨x, hx⟩
  · exact ⟨p, hfp⟩
  have himage : ∀ w, f w = p ∨ f w = e x := by
    intro w
    rcases eq_p_or_exists (f w) with h | ⟨y, hy⟩
    · exact Or.inl h
    by_cases hyx : y = x
    · exact Or.inr (hyx ▸ hy)
    exfalso
    obtain ⟨U, V, hU, hV, hyU, hxV, hUV⟩ := t2_separation hyx
    rcases eq_p_or_exists w with rfl | ⟨z, rfl⟩
    · exact hyx (e_injective (hy.symm.trans hx))
    obtain ⟨v, hv, hv'⟩ := inter_nonempty ((isOpen_image hV).preimage hf)
      (show f p ∈ e '' V from hx ▸ ⟨x, hxV, rfl⟩) ((isOpen_image hU).preimage hf)
      (show f (e z) ∈ e '' U from hy ▸ ⟨y, hyU, rfl⟩)
    obtain ⟨a, ha, ha'⟩ := hv
    obtain ⟨b, hb, hb'⟩ := hv'
    exact disjoint_left.1 hUV hb (e_injective (hb'.trans ha'.symm) ▸ ha)
  have hclopen : IsClopen (f ⁻¹' {e x}) := by
    refine ⟨(isClosed_of_countable (countable_singleton _)).preimage hf, ?_⟩
    have : f ⁻¹' {e x} = (f ⁻¹' {p})ᶜ := by
      ext w
      simp only [mem_preimage, mem_singleton_iff, mem_compl_iff]
      rcases himage w with h | h
      · rw [h]
        exact ⟨fun h' ↦ (e_ne_p x h'.symm).elim, fun h' ↦ (h' rfl).elim⟩
      · rw [h]
        exact ⟨fun _ ↦ e_ne_p x, fun _ ↦ rfl⟩
    rw [this]
    exact ((isClosed_of_countable (countable_singleton _)).preimage hf).isOpen_compl
  have := preconnectedSpace
  have huniv := hclopen.eq_univ ⟨p, hx⟩
  have : e x ∈ f ⁻¹' {e x} := huniv ▸ mem_univ _
  exact ⟨e x, this⟩

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace PlaneApex := by
  refine ⟨fun u x hu ↦ ?_⟩
  have hH : IsClosed {y | y ∈ range u ∧ y ≠ x} :=
    isClosed_of_countable ((countable_range u).mono fun _ h ↦ h.1)
  filter_upwards [hu (hH.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)] with n hn
  by_contra h
  exact hn ⟨⟨n, rfl⟩, h⟩

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet PlaneApex := by
  rintro ⟨D, hD, hDt⟩
  let T : Set ℂ := (e ⁻¹' D)ᶜ
  have hDe : (e ⁻¹' D).Countable := hD.preimage e_injective
  have hT : IsPreconnected T := (hDe.isConnected_compl_of_one_lt_rank (by
    rw [Complex.rank_real_complex]; norm_num)).isPreconnected
  have hS : IsPreconnected (e '' T) := by
    intro P Q hP hQ hcov ⟨_, ⟨z₁, hz₁, rfl⟩, hz₁P⟩ ⟨_, ⟨z₂, hz₂, rfl⟩, hz₂Q⟩
    choose! U C hU hC hzU hUC using hP.2
    choose! U' C' hU' hC' hzU' hUC' using hQ.2
    obtain ⟨w, hwT, hwA, hwB⟩ := hT (⋃ z ∈ e ⁻¹' P, U z) (⋃ z ∈ e ⁻¹' Q, U' z)
      (isOpen_biUnion fun z hz ↦ hU z hz) (isOpen_biUnion fun z hz ↦ hU' z hz)
      (fun z hz ↦ by
        rcases hcov ⟨z, hz, rfl⟩ with h | h
        · exact Or.inl (mem_biUnion h (hzU z h))
        · exact Or.inr (mem_biUnion h (hzU' z h)))
      ⟨z₁, hz₁, mem_biUnion hz₁P (hzU z₁ hz₁P)⟩ ⟨z₂, hz₂, mem_biUnion hz₂Q (hzU' z₂ hz₂Q)⟩
    obtain ⟨a, ha, hwa⟩ := mem_iUnion₂.1 hwA
    obtain ⟨b, hb, hwb⟩ := mem_iUnion₂.1 hwB
    obtain ⟨v, ⟨hva, hvb⟩, hv⟩ := (((hC a ha).union ((hC' b hb).union hDe)).dense_compl
      ℝ).inter_open_nonempty _ ((hU a ha).inter (hU' b hb)) ⟨w, hwa, hwb⟩
    rw [mem_compl_iff, mem_union, mem_union, not_or, not_or] at hv
    exact ⟨e v, ⟨v, hv.2.2, rfl⟩, hUC a ha ⟨hva, hv.1⟩, hUC' b hb ⟨hvb, hv.2.1⟩⟩
  have hsub : e '' T ⊆ Dᶜ := by
    rintro _ ⟨z, hz, rfl⟩
    exact hz
  have hss := hDt _ hsub hS
  have hTc : T.Countable :=
    (hss.countable.preimage e_injective).mono (subset_preimage_image e T)
  have hdense := (hDe.union hTc).dense_compl ℝ
  rw [union_compl_self, compl_univ] at hdense
  have h0 := hdense (0 : ℂ)
  rw [closure_empty] at h0
  exact h0

end PlaneApex

end TopologyByExample
