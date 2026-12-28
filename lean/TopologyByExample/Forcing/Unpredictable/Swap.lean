/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Unpredictable.GenericSwap

/-!
# Automorphisms of order two of the iterands

Let a poset have a uniformly definable automorphism of order two which moves some condition of the
ground model to an incompatible one. It gives an involution of the generic filters. So if the
iterands at the limit stages of a countable support iteration have such automorphisms, the
iteration has a system of conditions which are moved off themselves.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit LaverHitting.Successor

/-- The relation `T`, with the parameter `c`, is the graph of an automorphism of order two of the
poset `Q` which moves the condition `e` to an incompatible one. -/
@[expose] def HasInvolution (T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (c e : ZFSet.{u}) (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∃ f : ZFSet.{u} → ZFSet.{u}, (∀ p ∈ Q.P, f p ∈ Q.P ∧ f (f p) = p) ∧
    (∀ p ∈ Q.P, ∀ q ∈ Q.P, T N.carrier p q c ↔ q = f p) ∧
    (∀ p q, Q.Le p q → Q.Le (f p) (f q)) ∧ e ∈ Q.P ∧ Q.Incompat e (f e)

/-- The image of a generic filter under an involution is generic. -/
private theorem generic_image {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    {T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) {c : ZFSet.{u}} (hc : c ∈ N.carrier)
    {f : ZFSet.{u} → ZFSet.{u}} (hf : ∀ p ∈ Q.P, f p ∈ Q.P ∧ f (f p) = p)
    (hTf : ∀ p ∈ Q.P, ∀ q ∈ Q.P, T N.carrier p q c ↔ q = f p)
    (hfl : ∀ p q, Q.Le p q → Q.Le (f p) (f q)) {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    IsGeneric Q {p | p ∈ Q.P ∧ f p ∈ H} := by
  have := N.model
  have h1 := hf _ Q.one_mem_P
  refine ⟨⟨fun p hp ↦ hp.1, ⟨Q.one_mem_P, ?_⟩, fun p q hp hq h ↦ ⟨hq, ?_⟩, fun p q hp hq ↦ ?_⟩,
    fun D hD hd ↦ ?_⟩
  · refine hH.upward hH.one_mem h1.1 ?_
    have h := hfl _ _ (Q.le_one _ h1.1)
    rwa [h1.2] at h
  · exact hH.upward hp.2 (hf q hq).1 (hfl _ _ h)
  · obtain ⟨r, hr, hr1, hr2⟩ := hH.directed hp.2 hq.2
    have hrP := hH.subset hr
    refine ⟨f r, ⟨(hf r hrP).1, (hf r hrP).2.symm ▸ hr⟩, ?_, ?_⟩
    · have h := hfl _ _ hr1
      rwa [(hf p hp.1).2] at h
    · have h := hfl _ _ hr2
      rwa [(hf q hq.1).2] at h
  · have hR : Definable2 N.carrier fun q p ↦ T N.carrier q p c :=
      ((hT.toDefinablePred (M := N.carrier)).reindex
        (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hc
    have hQM := Q.P_mem
    have hD' : ZFSet.sep (fun q ↦ ∃ p ∈ D, p ∈ Q.P ∧ T N.carrier q p c) Q.P ∈ N.carrier :=
      sep_mem_of_definable (by zfdef [hR]) hQM
    obtain ⟨q, hq, hqD⟩ := hH.meets_dense _ hD' fun p hp ↦ by
      obtain ⟨d, hd, hdp⟩ := hd _ (hf p hp).1
      have hdP := hdp.mem_left
      have h := hfl _ _ hdp
      rw [(hf p hp).2] at h
      exact ⟨f d, ZFSet.mem_sep.mpr ⟨(hf d hdP).1, d, hd, hdP,
        (hTf _ (hf d hdP).1 _ hdP).mpr (hf d hdP).2.symm⟩, h⟩
    obtain ⟨hqP, p, hp, hpP, h⟩ := ZFSet.mem_sep.mp hqD
    rw [hTf q hqP p hpP] at h
    subst h
    exact ⟨f q, ⟨hpP, (hf q hqP).2.symm ▸ hq⟩, hp⟩

/-- An involution of a poset gives an involution of the generic filters. -/
theorem HasInvolution.hasSwap {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    {T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) {c e : ZFSet.{u}} (hc : c ∈ N.carrier)
    (h : HasInvolution T c e N Q) : HasSwap T c e N Q := by
  obtain ⟨f, hf, hTf, hfl, he, hi⟩ := h
  have hm {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
      moved T c N Q H = {p | p ∈ Q.P ∧ f p ∈ H} := by
    ext p
    refine and_congr_right fun hp ↦ ⟨fun ⟨q, hq, hpq⟩ ↦ ?_, fun h ↦ ?_⟩
    · exact (hTf p hp q (hH.subset hq)).mp hpq ▸ hq
    · exact ⟨f p, h, (hTf p hp _ (hf p hp).1).mpr rfl⟩
  have hg {H : Set ZFSet.{u}} (hH : IsGeneric Q H) : IsGeneric Q (moved T c N Q H) :=
    hm hH ▸ generic_image hT hc hf hTf hfl hH
  refine ⟨he, fun H hH ↦ ⟨hg hH, fun p hp ↦ ?_, fun h1 h2 ↦ ?_⟩⟩
  · rw [hm (hg hH), hm hH] at hp
    exact (hf p hp.1).2 ▸ hp.2.2
  · rw [hm hH] at h2
    exact hi (hH.toIsFilter.compat h1 h2.2)

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {c e : ZFSet.{u}}
  {T : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- **A system of swapped conditions.** If the iterands at limit stages have a uniformly definable
involution which moves a condition of the ground model off itself, then the iteration has a system
of conditions which are moved off themselves. -/
theorem exists_swapSystem (hT : PureFormula fun V ρ ↦ T V (ρ 0) (ρ 1) (ρ 2)) (hc : c ∈ M.carrier)
    (he : e ∈ M.carrier) (hκl : ∀ d ∈ κ, insert d d ∈ κ)
    (h : ∀ d (hd : d ∈ κ), d ≠ ∅ → (∀ b ∈ d, insert b b ∈ d) →
      ∀ K (hK : IsGeneric (stage S hd) K),
        HasInvolution T c e (M.extend _ hK) ((csIterStageQ M S hd).eval hK)) :
    ∃ Z, SwapSystem S Z :=
  exists_swapSystem_of_hasSwap hT hc he hκl fun d hd hd0 hdl K hK ↦
    (h d hd hd0 hdl K hK).hasSwap hT (subset_genericExtension _ hK.one_mem hc)

end TopologyByExample.Forcing.Unpredictable
