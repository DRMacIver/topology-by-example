/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Germ
import Mathlib.Topology.CompactOpen
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Localising the germ of a stationary isotopy

The small motion theorem realises the fixed germ for a sufficiently small
increment. Compactness of the ambient manifold makes short increments
small in both directions. Compose the local realisations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [MetricSpace X]

/-- Local realisations can be composed at a common fixed point. -/
theorem CanLocalize.comp {x : X} {f g : X → X}
    (hg : CanLocalize g x) (hf : CanLocalize f x) (h : ContinuousAt f x) :
    CanLocalize (g ∘ f) x := by
  intro U hu
  obtain ⟨F, hF, hf'⟩ := hf U hu
  obtain ⟨G, hG, hg'⟩ := hg U hu
  have ht : Tendsto f (𝓝 x) (𝓝 x) := by simpa only [hf.fixed] using h.tendsto
  refine ⟨F.trans G, fun y hy ↦ (congrArg G (hF _ hy)).trans (hG _ hy), ?_⟩
  filter_upwards [hf', hg'.comp_tendsto ht] with z h₁ h₂
  exact (congrArg G h₁).trans h₂

namespace Isotopy

private noncomputable def change (J : Isotopy X) (a b : I) : Isotopy X where
  map t := (J.map a).symm.trans (J.map (Icc.convexComb a b t))
  start x := by simp
  continuous := J.continuous.comp
    (((Icc.continuous_convexComb a b).comp continuous_fst).prodMk
      ((J.map a).symm.continuous.comp continuous_snd))
  continuous_symm := (J.map a).continuous.comp (J.continuous_symm.comp
    (((Icc.continuous_convexComb a b).comp continuous_fst).prodMk continuous_snd))

variable [CompactSpace X]

private theorem continuous_change (J : Isotopy X) :
    Continuous fun p : I × I ↦ change J p.1 p.2 := by
  apply isometry_evaluations.isEmbedding.continuous_iff.mpr
  apply Continuous.prodMk
  · apply ContinuousMap.continuous_of_continuous_uncurry
    change Continuous fun p : (I × I) × I × X ↦
      J.map (Icc.convexComb p.1.1 p.1.2 p.2.1) ((J.map p.1.1).symm p.2.2)
    exact J.continuous.comp ((Icc.continuous_convexComb_prod.comp
      (continuous_fst.fst.prodMk (continuous_fst.snd.prodMk continuous_snd.fst))).prodMk
        (J.continuous_symm.comp (continuous_fst.fst.prodMk continuous_snd.snd)))
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous fun p : (I × I) × I × X ↦
    J.map p.1.1 ((J.map (Icc.convexComb p.1.1 p.1.2 p.2.1)).symm p.2.2)
  exact J.continuous.comp (continuous_fst.fst.prodMk (J.continuous_symm.comp
    ((Icc.continuous_convexComb_prod.comp
      (continuous_fst.fst.prodMk (continuous_fst.snd.prodMk continuous_snd.fst))).prodMk
        continuous_snd.snd)))

omit [CompactSpace X] in
private theorem change_self (J : Isotopy X) (a : I) : change J a a = refl X := by
  apply evaluations_injective
  apply Prod.ext <;> ext p <;> simp [evaluations, change, refl]

local notation "E" => Fin 3 → ℝ

/-- On a compact three-manifold an isotopy fixing a point throughout
has final germ at that point realisable in any neighbourhood. -/
theorem localize_stationary (hc : ∀ x : X, ∃ e : E → X, IsOpenEmbedding e ∧ e 0 = x)
    (J : Isotopy X) {x : X} (hx : ∀ t, J.map t x = x) :
    CanLocalize (J.map 1) x := by
  let S := {a : I | CanLocalize (J.map a) x}
  have ht (a) : ∀ᶠ p in 𝓝 ((a, a) : I × I), p.1 ∈ S → p.2 ∈ S := by
    have hc' := (continuous_change J).tendsto (a, a)
    simp only [change_self] at hc'
    filter_upwards [hc'.eventually (Sweep.LocalIsolation.localizable hc)] with p hp
    intro h
    have hfix : (J.map p.1).symm x = x := (J.map p.1).symm_apply_eq.mpr (hx _).symm
    have hg := hp x (by simp [change, hfix, hx])
    refine (hg.comp h (J.map _).continuous.continuousAt).congr ?_
    exact Eventually.of_forall fun z ↦ by simp [change]
  have ho : IsOpen S := by
    apply isOpen_iff_mem_nhds.mpr
    intro a ha
    exact ((continuous_const.prodMk continuous_id).continuousAt.eventually (ht a)).mono
      (fun _ hb ↦ hb ha)
  have hh : IsOpen Sᶜ := by
    apply isOpen_iff_mem_nhds.mpr
    intro a ha
    exact ((continuous_id.prodMk continuous_const).continuousAt.eventually (ht a)).mono
      (fun _ hb ↦ mt hb ha)
  have h₀ : 0 ∈ S := fun _ _ ↦
    ⟨Homeomorph.refl X, fun _ _ ↦ rfl, Eventually.of_forall fun y ↦ (J.start y).symm⟩
  exact (IsClopen.eq_univ ⟨isOpen_compl_iff.mp hh, ho⟩ ⟨0, h₀⟩).ge (mem_univ 1)

assert_standard_axioms localize_stationary

end Isotopy
end TopologyByExample.FixedPointIndex
