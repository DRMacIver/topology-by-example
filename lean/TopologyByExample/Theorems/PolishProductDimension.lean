/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PeanoRecognition
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Topology.UrysohnsLemma

/-!
# A lower bound on the dimension of a product of connected spaces

Map three sides of a rectangle in the product to the identity in the circle.
On the fourth side exponentiate a real function whose endpoint values differ by
a full turn. If this map extended, the vertical sections would either all or
none admit a continuous argument vanishing at both endpoints. Indeed, compactness
of the vertical factor lets us compare nearby sections using the principal argument
of their ratio. But the two vertical sides have different lifting behaviour.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Real

namespace TopologyByExample.PolishSpaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def HasBasedLift (a b : Y) (f : Y → Circle) : Prop :=
  ∃ g : Y → ℝ, Continuous g ∧ g a = 0 ∧ g b = 0 ∧ ∀ y, Circle.exp (g y) = f y

private theorem hasBasedLift_iff_of_ratio {a b : Y} {f g : Y → Circle}
    (d : Y → ℝ) (hd : Continuous d) (ha : d a = 0) (hb : d b = 0)
    (he : ∀ y, Circle.exp (d y) = g y / f y) :
    HasBasedLift a b f ↔ HasBasedLift a b g := by
  constructor
  · rintro ⟨u, hu, hua, hub, h⟩
    refine ⟨fun y ↦ d y + u y, hd.add hu, by simp only [ha, hua, zero_add],
      by simp only [hb, hub, zero_add], fun y ↦ ?_⟩
    rw [Circle.exp_add, he, h, div_mul_cancel]
  · rintro ⟨u, hu, hua, hub, h⟩
    refine ⟨fun y ↦ u y - d y, hu.sub hd, by simp only [ha, hua, sub_zero],
      by simp only [hb, hub, sub_zero], fun y ↦ ?_⟩
    rw [Circle.exp_sub, he, h, div_div_cancel]

private theorem clopen_based_lifts [CompactSpace Y] (a b : Y) (f : C(X × Y, Circle))
    (ha : ∀ x, f (x, a) = 1) (hb : ∀ x, f (x, b) = 1) :
    IsClopen {x | HasBasedLift a b (fun y ↦ f (x, y))} := by
  have local_iff (x : X) : ∃ U ∈ 𝓝 x, ∀ z ∈ U,
      HasBasedLift a b (fun y ↦ f (x, y)) ↔ HasBasedLift a b (fun y ↦ f (z, y)) := by
    let r (p : X × Y) := f p / f (x, p.2)
    have hr : Continuous r := f.continuous.div'
      (f.continuous.comp (continuous_const.prodMk continuous_snd))
    let W := {p | 0 < (r p : ℂ).re}
    have ho : IsOpen W :=
      isOpen_lt continuous_const (Complex.continuous_re.comp (continuous_subtypeVal.comp hr))
    have hsub : ({x} : Set X) ×ˢ (univ : Set Y) ⊆ W := by
      rintro ⟨z, y⟩ ⟨(rfl : z = x), -⟩
      change 0 < ((f (z, y) / f (z, y) : Circle) : ℂ).re
      rw [div_self', Circle.coe_one, Complex.one_re]
      exact zero_lt_one
    obtain ⟨U, V, hu, -, hx, hv, hw⟩ :=
      generalized_tube_lemma isCompact_singleton isCompact_univ ho hsub
    refine ⟨U, hu.mem_nhds (hx rfl), fun z hz ↦ ?_⟩
    refine hasBasedLift_iff_of_ratio (fun y ↦ Complex.arg (r (z, y))) ?_
      (Circle.arg_eq_zero.mpr ?_) (Circle.arg_eq_zero.mpr ?_) (fun y ↦ Circle.exp_arg _)
    · have hc : Continuous fun y ↦ (r (z, y) : ℂ) :=
        continuous_subtypeVal.comp (hr.comp (continuous_const.prodMk continuous_id))
      refine continuous_iff_continuousAt.mpr fun y ↦ ?_
      have hs : (r (z, y) : ℂ) ∈ Complex.slitPlane :=
        Or.inl (hw (show (z, y) ∈ U ×ˢ V from ⟨hz, hv (mem_univ y)⟩))
      exact ContinuousAt.comp (f := fun y ↦ (r (z, y) : ℂ))
        (Complex.continuousAt_arg hs) hc.continuousAt
    · change f (z, a) / f (x, a) = 1
      rw [ha, ha, div_self']
    · change f (z, b) / f (x, b) = 1
      rw [hb, hb, div_self']
  constructor
  · apply isOpen_compl_iff.mp
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨U, hu, h⟩ := local_iff x
    exact Filter.mem_of_superset hu fun z hz h' ↦ hx ((h z hz).mpr h')
  · refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨U, hu, h⟩ := local_iff x
    exact Filter.mem_of_superset hu fun z hz ↦ (h z hz).mp hx

private theorem no_based_lift [PreconnectedSpace Y] {a b : Y} (g : Y → ℝ)
    (hg : Continuous g) (ha : g a = 0) (hb : g b = 2 * π) :
    ¬ HasBasedLift a b (fun y ↦ Circle.exp (g y)) := by
  rintro ⟨u, hu, hua, hub, he⟩
  have hp : π ∈ Icc (g a - u a) (g b - u b) := by
    rw [ha, hua, hb, hub, sub_zero, sub_zero]
    exact ⟨pi_pos.le, by linarith [pi_pos]⟩
  obtain ⟨y, hy⟩ := intermediate_value_univ a b (hg.sub hu) hp
  apply Circle.exp_pi_ne_one
  change g y - u y = π at hy
  rw [← hy, Circle.exp_sub, he, div_self']

/-- The product of two nondegenerate connected metrizable spaces has covering
dimension greater than one whenever the second factor is compact. -/
public theorem prod_not_dimAtMostOne_of_connected_compact
    [MetrizableSpace X] [MetrizableSpace Y] [PreconnectedSpace X] [PreconnectedSpace Y]
    [Nontrivial X] [Nontrivial Y] [CompactSpace Y] : ¬ DimAtMostOneSpace (X × Y) := by
  classical
  intro _
  obtain ⟨p, q, hpq⟩ := exists_pair_ne X
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  obtain ⟨u, hu₀, hu₁, -⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hab)
  let g (y : Y) := 2 * π * u y
  have hg : Continuous g := continuous_const.mul u.continuous
  have ha : g a = 0 := by simp only [g, show u a = 0 from hu₀ rfl, mul_zero]
  have hb : g b = 2 * π := by simp only [g, show u b = 1 from hu₁ rfl, mul_one]
  let A := {z : X × Y | z.1 = p ∨ z.2 = a ∨ z.2 = b}
  let B := {z : X × Y | z.1 = q}
  have hA : IsClosed A := (isClosed_eq continuous_fst continuous_const).union
    ((isClosed_eq continuous_snd continuous_const).union
      (isClosed_eq continuous_snd continuous_const))
  have hB : IsClosed B := isClosed_eq continuous_fst continuous_const
  let v (z : X × Y) := if z.1 = q then Circle.exp (g z.2) else 1
  have h₀ : EqOn v (fun _ ↦ 1) A := by
    intro z hz
    unfold v
    split
    · rename_i hq
      rcases hz with h | h | h
      · exact (hpq (h.symm.trans hq)).elim
      · rw [h, ha, Circle.exp_zero]
      · rw [h, hb, Circle.exp_two_pi]
    · rfl
  have hv : ContinuousOn v (A ∪ B) := by
    refine (continuousOn_union_iff_of_isClosed hA hB).mpr
      ⟨continuousOn_const.congr h₀, ?_⟩
    exact (Circle.exp.continuous.comp (hg.comp continuous_snd)).continuousOn.congr
      fun _ hz ↦ ite_eq_left hz
  obtain ⟨f, hf⟩ := circle_extension (hA.union hB).isClosedEmbedding_subtypeVal
    ⟨_, hv.domRestrict⟩
  have he (z : X × Y) (hz : z ∈ A) : f z = 1 := (hf ⟨z, Or.inl hz⟩).trans (h₀ hz)
  have hcl := clopen_based_lifts a b f (fun x ↦ he (x, a) (.inr (.inl rfl)))
    (fun x ↦ he (x, b) (.inr (.inr rfl)))
  have hstart : HasBasedLift a b (fun y ↦ f (p, y)) :=
    ⟨fun _ ↦ 0, continuous_const, rfl, rfl, fun y ↦
      Circle.exp_zero.trans (he (p, y) (.inl rfl)).symm⟩
  have hfinish : HasBasedLift a b (fun y ↦ f (q, y)) :=
    (hcl.eq_univ ⟨p, hstart⟩).symm.subset (mem_univ q)
  have hq : (fun y ↦ f (q, y)) = fun y ↦ Circle.exp (g y) :=
    funext fun y ↦ (hf ⟨(q, y), Or.inr rfl⟩).trans (ite_eq_left rfl)
  exact no_based_lift g hg ha hb (hq ▸ hfinish)

/-- In a product of metrizable spaces, a nondegenerate connected subset on the left
and a nondegenerate continuum on the right force covering dimension greater than one. -/
public theorem prod_not_dimAtMostOne_of_not_totallyDisconnected_not_punctiform
    [MetrizableSpace X] [MetrizableSpace Y] (hx : ¬ TotallyDisconnectedSpace X)
    (hy : ¬ PunctiformSpace Y) : ¬ DimAtMostOneSpace (X × Y) := by
  intro _
  apply hx
  refine ⟨fun S _ hs ↦ Set.not_nontrivial_iff.mp fun hS ↦ ?_⟩
  apply hy
  refine ⟨fun T ht hc ↦ Set.not_nontrivial_iff.mp fun hT ↦ ?_⟩
  have : PreconnectedSpace (closure S) := isPreconnected_iff_preconnectedSpace.mp hs.closure
  have : PreconnectedSpace T := isPreconnected_iff_preconnectedSpace.mp hc
  have : Nontrivial (closure S) := (hS.mono subset_closure).coe_sort
  have : Nontrivial T := hT.coe_sort
  have : CompactSpace T := isCompact_iff_compactSpace.mp ht
  have he := (isClosed_closure (s := S)).isClosedEmbedding_subtypeVal.prodMap
    ht.isClosed.isClosedEmbedding_subtypeVal
  exact prod_not_dimAtMostOne_of_connected_compact (dimAtMostOneSpace_of_isClosedEmbedding he)

/-- The same dimension bound holds with the two factors exchanged. -/
public theorem prod_not_dimAtMostOne_of_not_punctiform_not_totallyDisconnected
    [MetrizableSpace X] [MetrizableSpace Y] (hx : ¬ PunctiformSpace X)
    (hy : ¬ TotallyDisconnectedSpace Y) : ¬ DimAtMostOneSpace (X × Y) :=
  fun h ↦ prod_not_dimAtMostOne_of_not_totallyDisconnected_not_punctiform hy hx
    ((Homeomorph.dimAtMostOneSpace_iff (Homeomorph.prodComm X Y)).mp h)

end TopologyByExample.PolishSpaces
