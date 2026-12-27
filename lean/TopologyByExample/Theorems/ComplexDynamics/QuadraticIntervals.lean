/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticExamples
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticCantor
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.IntervalFolds
import TopologyByExample.Theorems.PolishSpacesExamples
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import TopologyByExample.Theorems.ComplexDynamics.QuadraticLifts

/-!
# The interval among the quadratic Julia sets

A nondegenerate compact connected set completely invariant under
a centred monic quadratic can embed in the real line only for the
parameter −2. Indeed the critical point must map to an endpoint and
then to the opposite endpoint. The negation symmetry turns this
itinerary into the equation c² + c = −c. Escaping parameters also give
real-line embeddings, through the Cantor set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample

variable {S : Set ℂ} {c : ℂ}

/-- An ordered completely invariant continuum forces the Chebyshev parameter. -/
theorem eq_neg_two_of_invariant_continuum (hk : IsCompact S) (hc : IsConnected S)
    (hn : S.Nontrivial) (h : ∀ z, quadraticMap c z ∈ S ↔ z ∈ S)
    (he : EmbeddableInRealLine S) : c = -2 ∧ (-2 : ℂ) ∈ S ∧ (2 : ℂ) ∈ S := by
  have := isCompact_iff_compactSpace.mp hk
  have := isConnected_iff_connectedSpace.mp hc
  have := hn.coe_sort
  have heven (z : ℂ) : quadraticMap c (-z) = quadraticMap c z :=
    congrArg (· + c) (neg_sq z)
  have hneg (x : S) : -(x : ℂ) ∈ S := by
    rw [← h, heven, h]
    exact x.property
  let s : C(S, S) := ⟨fun x ↦ ⟨-x.val, hneg x⟩, continuous_subtypeVal.neg.subtype_mk _⟩
  let f : C(S, S) := ⟨fun x ↦ ⟨quadraticMap c x, (h _).mpr x.property⟩,
    ((continuous_quadraticMap c).comp continuous_subtypeVal).subtype_mk _⟩
  have hf : Surjective f := by
    intro y
    obtain ⟨z, hz⟩ := surjective_quadraticMap c y
    exact ⟨⟨z, (h _).mp (hz.symm ▸ y.property)⟩, Subtype.ext hz⟩
  have hp (x y : S) (heq : f x = f y) : x = y ∨ x = s y := by
    have hxy : x.val ^ 2 + c = y.val ^ 2 + c := congrArg Subtype.val heq
    exact (sq_eq_sq_iff_eq_or_eq_neg.mp (add_right_cancel hxy)).imp
      (fun h ↦ Subtype.ext h) (fun h ↦ Subtype.ext h)
  have hfix (x : S) (hx : s x = x) : (x : ℂ) = 0 :=
    CharZero.neg_eq_self_iff.mp (congrArg Subtype.val hx)
  obtain ⟨g, hg⟩ := he.out
  obtain ⟨x, hx, hc0, heq, -, -⟩ := critical_orbit_of_involutive_fibres f s hf
    (fun z ↦ Subtype.ext (neg_neg z.val)) (fun z ↦ Subtype.ext (heven z)) hp
    (fun x y hx hy ↦ Subtype.ext ((hfix x hx).trans (hfix y hy).symm))
    ⟨g, hg.continuous⟩ hg.injective
  have hx0 := hfix x hx
  have hcx : (f x : ℂ) = c := by
    change (x : ℂ) ^ 2 + c = c
    rw [hx0, zero_pow two_ne_zero, zero_add]
  have hc' : c ≠ 0 := fun h ↦ hc0 (Subtype.ext (hcx.trans (h.trans hx0.symm)))
  have he' : (f x : ℂ) ^ 2 + c = -(f x : ℂ) := congrArg Subtype.val heq
  rw [hcx] at he'
  have hmul : c * (c + 2) = 0 := by linear_combination he'
  have hec : c = -2 := eq_neg_of_add_eq_zero_left ((mul_eq_zero.mp hmul).resolve_left hc')
  have h2 : (-2 : ℂ) ∈ S := (hcx.trans hec) ▸ (f x).property
  exact ⟨hec, h2, by simpa only [hcx, hec, neg_neg] using hneg (f x)⟩

/-- An interval in the real axis embeds by taking real parts. -/
theorem embeddableInRealLine_of_im_eq_zero (hk : IsCompact S) (h : ∀ z ∈ S, z.im = 0) :
    EmbeddableInRealLine S := by
  have := isCompact_iff_compactSpace.mp hk
  refine ⟨⟨fun z ↦ z.val.re, ?_⟩⟩
  exact ((Complex.continuous_re.comp continuous_subtypeVal).isClosedEmbedding
    (fun x y he ↦ Subtype.ext (Complex.ext he ((h _ x.property).trans
      (h _ y.property).symm)))).isEmbedding

/-- For connected Julia sets only the real interval embeds in a line. -/
theorem embeddableInRealLine_juliaSet_iff :
    EmbeddableInRealLine (juliaSet c) ↔ c ∉ mandelbrotSet ∨ c = -2 := by
  constructor
  · intro h
    exact or_iff_not_imp_left.mpr fun hc ↦ (eq_neg_two_of_invariant_continuum
      (isCompact_juliaSet c) (isConnected_juliaSet_of_mem (not_not.mp hc))
      (nontrivial_juliaSet c) (fun _ ↦ quadraticMap_mem_juliaSet_iff) h).1
  · rintro (h | rfl)
    · obtain ⟨e⟩ := homeomorph_cantor_of_notMem h
      exact (Homeomorph.embeddableInRealLine_iff e).mpr PolishSpaces.cantorSet_embeddableInRealLine
    · refine embeddableInRealLine_of_im_eq_zero (isCompact_juliaSet _) fun _ hz ↦ ?_
      rw [juliaSet_neg_two] at hz
      exact hz.1

/-- The same criterion holds for the filled Julia sets. -/
theorem embeddableInRealLine_filledJuliaSet_iff :
    EmbeddableInRealLine (filledJuliaSet c) ↔ c ∉ mandelbrotSet ∨ c = -2 := by
  by_cases hc : c ∈ mandelbrotSet
  · rw [or_iff_right (not_not.mpr hc)]
    constructor
    · exact fun h ↦ (eq_neg_two_of_invariant_continuum (isCompact_filledJuliaSet c)
        (isConnected_filledJuliaSet_of_mem hc) (nontrivial_filledJuliaSet c)
        (fun _ ↦ quadraticMap_mem_filledJuliaSet_iff) h).1
    · rintro rfl
      rw [← show juliaSet (-2) = filledJuliaSet (-2) from
        juliaSet_neg_two.trans filledJuliaSet_neg_two.symm]
      exact embeddableInRealLine_juliaSet_iff.mpr (Or.inr rfl)
  · rw [← juliaSet_eq_filledJuliaSet_of_notMem hc]
    exact embeddableInRealLine_juliaSet_iff

end TopologyByExample
