/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OstaszewskiFan
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Orbits of rays in a compact fan

An apex of uncountable character over a first countable base must
be fixed by every homeomorphism. For a totally disconnected base,
the rays without the apex are then permuted.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OstaszewskiFan

open _root_.OnePoint

variable {X : Type*} [TopologicalSpace X]

private theorem fix_apex [FirstCountableTopology X]
    (h : ¬ FirstCountableTopology (Fan X)) (e : Fan X ≃ₜ Fan X) :
    e ∞ = ∞ := by
  by_contra hn
  obtain ⟨p, hp⟩ := OnePoint.ne_infty_iff_exists.mp hn
  apply h
  constructor
  intro z
  change OnePoint (X × Height) at z
  cases z with
  | infty =>
    rw [← e.symm_apply_apply ∞, ← e.symm.map_nhds_eq, ← hp,
      ← OnePoint.isOpenEmbedding_coe.map_nhds_eq]
    infer_instance
  | coe p =>
    rw [← OnePoint.isOpenEmbedding_coe.map_nhds_eq]
    infer_instance

private def tip : Height := ⟨1, zero_lt_one, le_rfl⟩

/-- A homeomorphism fixing the apex sends a ray into a ray. -/
private theorem acts [TotallyDisconnectedSpace X] (e : Fan X ≃ₜ Fan X) (he : e ∞ = ∞) :
    ∃ g : X → X, Continuous g ∧
      ∀ x : X, ∀ t : Height, ∃ s : Height, e ↑(x, t) = ↑(g x, s) := by
  have lifts (p : X × Height) : ∃ w : X × Height, (↑w : Fan X) = e ↑p :=
    OnePoint.ne_infty_iff_exists.mp fun h ↦
      OnePoint.coe_ne_infty p (e.injective (h.trans he.symm))
  choose f hf using lifts
  have hc : Continuous f := by
    rw [OnePoint.isOpenEmbedding_coe.isInducing.continuous_iff]
    exact (e.continuous.comp OnePoint.continuous_coe).congr (fun p ↦ (hf p).symm)
  refine ⟨fun x ↦ (f (x, tip)).1,
    continuous_fst.comp (hc.comp (continuous_id.prodMk continuous_const)), ?_⟩
  intro x t
  have : PreconnectedSpace Height := isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioc
  have hp := (isPreconnected_univ (α := Height)).image (fun t ↦ (f (x, t)).1)
    (continuous_fst.comp (hc.comp (continuous_const.prodMk continuous_id))).continuousOn
  have heq : (f (x, t)).1 = (f (x, tip)).1 :=
    hp.subsingleton (mem_image_of_mem _ (mem_univ t)) (mem_image_of_mem _ (mem_univ tip))
  refine ⟨(f (x, t)).2, (hf _).symm.trans ?_⟩
  exact congrArg OnePoint.some (Prod.ext heq rfl)

private theorem reverse_acts {e : Fan X ≃ₜ Fan X} {f g : X → X}
    (hf : ∀ x : X, ∀ t : Height, ∃ s : Height, e ↑(x, t) = ↑(f x, s))
    (hg : ∀ x : X, ∀ t : Height, ∃ s : Height, e.symm ↑(x, t) = ↑(g x, s)) :
    Function.LeftInverse g f := by
  intro x
  obtain ⟨s, hs⟩ := hf x tip
  obtain ⟨r, hr⟩ := hg _ s
  rw [← hs, e.symm_apply_apply] at hr
  exact (Prod.mk.inj (Option.some.inj hr)).1.symm

/-- Finitely many orbits of a fan with an apex of uncountable character
force finitely many orbits of its first countable, totally disconnected base. -/
theorem finite_orbits [FirstCountableTopology X] [TotallyDisconnectedSpace X]
    (h : ¬ FirstCountableTopology (Fan X)) [hfin : FinitelyManyOrbitsSpace (Fan X)] :
    FinitelyManyOrbitsSpace X := by
  have : Finite (Quotient (homeoOrbitSetoid (Fan X))) := hfin.out
  let F (a : Quotient (homeoOrbitSetoid X)) :=
    Quotient.mk (homeoOrbitSetoid (Fan X)) (↑(a.out, tip) : Fan X)
  refine ⟨Finite.of_injective F ?_⟩
  intro a b hab
  obtain ⟨e, he⟩ := Quotient.exact hab
  obtain ⟨f, fc, hf⟩ := acts e (fix_apex h e)
  obtain ⟨g, gc, hg⟩ := acts e.symm (fix_apex h e.symm)
  let i : X ≃ₜ X := ⟨⟨f, g, reverse_acts hf hg, reverse_acts hg hf⟩, fc, gc⟩
  obtain ⟨r, hr⟩ := hf a.out tip
  have heq : i a.out = b.out := (Prod.mk.inj (Option.some.inj (hr.symm.trans he))).1
  have hn : Quotient.mk (homeoOrbitSetoid X) a.out = Quotient.mk (homeoOrbitSetoid X) b.out :=
    Quotient.sound ⟨i, heq⟩
  exact a.out_eq.symm.trans (hn.trans b.out_eq)

end TopologyByExample.OstaszewskiFan
