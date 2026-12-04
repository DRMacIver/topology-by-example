/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCantorCentersSequences
public import TopologyByExample.Theorems.CompleteBiconnectedThinSeedPolish

/-!
# Boundary traces and oriented Cantor parametrizations

Boundary traces are locally constant near nonport coordinates and constant
on a sufficiently small left neighborhood of each port. A common limit of
opposite target colors gives a Cantor parametrization incompatible with
these two trace properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Filter Metric

namespace TopologyByExample.Conj5ThinSeed

open Conj5CantorHomeomorph

/-- The two local restrictions on a boundary-port coloring. -/
structure TraceRegular (B : Set Horizontal) (f : Horizontal → Bool) : Prop where
  /-- Near a coordinate outside the ports, all nearby ports have one color. -/
  at_nonport : ∀ x ∉ B, ∃ v : Bool, ∀ᶠ y in 𝓝 x, y ∈ B → f y = v
  /-- Ports approaching a port from the left eventually have its color. -/
  at_port : ∀ x ∈ B, ∀ᶠ y in 𝓝[Iio x] x, y ∈ B → f y = f x

/-- A dense set has an injective left-approaching sequence at a left accumulation point. -/
theorem exists_left_sequence_of_mem_closure {B : Set Horizontal} (hB : Dense B)
    {x : Horizontal} (hx : x ∈ closure (Iio x)) :
    ∃ a : ℕ → Horizontal, Function.Injective a ∧
      (∀ n, a n ∈ B ∧ a n < x) ∧ Tendsto a atTop (𝓝 x) := by
  apply exists_injective_sequence_tendsto (A := B ∩ Iio x)
  · apply Metric.mem_closure_iff.mpr
    intro ε hε
    obtain ⟨z, hzx, hzε⟩ := Metric.mem_closure_iff.mp hx ε hε
    have hzlow : (x : ℝ) - ε < z := by
      have hh : |(x : ℝ) - z| < ε := hzε
      linarith [(abs_lt.mp hh).2]
    let U : Set Horizontal := (Subtype.val : Horizontal → ℝ) ⁻¹' Ioo ((x : ℝ) - ε) x
    have hU : IsOpen U := isOpen_Ioo.preimage continuous_subtypeVal
    obtain ⟨y, hyU, hyB⟩ := hB.inter_open_nonempty U hU ⟨z, hzlow, hzx⟩
    refine ⟨y, ⟨hyB, hyU.2⟩, ?_⟩
    change |(x : ℝ) - y| < ε
    rw [abs_of_pos (sub_pos.mpr hyU.2)]
    linarith [hyU.1]
  · exact fun h ↦ lt_irrefl x h.2

/-- A common limit of opposite colors admits a parametrization violating
boundary trace regularity. -/
theorem exists_obstructing_homeomorph {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    [ZeroDimensionalSpace Y] [PerfectSpace Y] [Nonempty Y]
    {B : Set Horizontal} (hB : Dense B) (hBc : B.Countable)
    {x₀ : Horizontal} (hxB : x₀ ∈ B) (hxleft : x₀ ∈ closure (Iio x₀))
    {E : Set Y} (hE : Dense E) (hEc : E.Countable) (color : Y → Bool)
    {r : Y} {a b : ℕ → Y}
    (haE : ∀ n, a n ∈ E) (hbE : ∀ n, b n ∈ E)
    (haC : ∀ n, color (a n) = false) (hbC : ∀ n, color (b n) = true)
    (ha : Tendsto a atTop (𝓝 r)) (hb : Tendsto b atTop (𝓝 r)) :
    ∃ e : Horizontal ≃ₜ Y, e '' B = E ∧
      ¬∃ f : Horizontal → Bool, TraceRegular B f ∧ ∀ x ∈ B, f x = color (e x) := by
  let : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  let : TotallyDisconnectedSpace Horizontal :=
    totallyDisconnectedSpace_subtype_iff.mpr
      BernsteinMeagreReservoir.totallyDisconnected_cantorSet
  let : PerfectSpace Horizontal := Conj5CantorCenters.cantor_perfectSpace
  let : Nonempty Horizontal := ⟨x₀⟩
  by_cases hrE : r ∈ E
  · let A : Set Y := {y | y ∈ E ∧ color y ≠ color r}
    have hrA : r ∉ A := fun h ↦ h.2 rfl
    have hrcl : r ∈ closure A := by
      cases hcr : color r with
      | false =>
        exact mem_closure_of_tendsto hb (Eventually.of_forall fun n ↦
          ⟨hbE n, by simp [hbC n, hcr]⟩)
      | true =>
        exact mem_closure_of_tendsto ha (Eventually.of_forall fun n ↦
          ⟨haE n, by simp [haC n, hcr]⟩)
    obtain ⟨s, hsi, hsB, hs⟩ := exists_left_sequence_of_mem_closure hB hxleft
    obtain ⟨t, hti, htA, ht⟩ := exists_injective_sequence_tendsto hrcl hrA
    obtain ⟨e, her, hest, heB⟩ := exists_homeomorph_sequences hB hBc hE hEc hs ht hsi hti
      (fun n he ↦ lt_irrefl x₀ (he ▸ (hsB n).2))
      (fun n he ↦ hrA (he ▸ htA n))
      ⟨fun _ ↦ hrE, fun _ ↦ hxB⟩
      (fun n ↦ ⟨fun _ ↦ (htA n).1, fun _ ↦ (hsB n).1⟩)
    refine ⟨e, heB, ?_⟩
    rintro ⟨f, hf, hfc⟩
    have hsleft : Tendsto s atTop (𝓝[Iio x₀] x₀) :=
      tendsto_nhdsWithin_iff.mpr ⟨hs, Eventually.of_forall fun n ↦ (hsB n).2⟩
    obtain ⟨n, hn⟩ := (hsleft.eventually (hf.at_port x₀ hxB)).exists
    have he := hn (hsB n).1
    rw [hfc _ (hsB n).1, hfc _ hxB, her, hest n] at he
    exact (htA n).2 he
  · obtain ⟨e, heB⟩ := exists_homeomorph_dense hB hBc hE hEc
    refine ⟨e, heB, ?_⟩
    rintro ⟨f, hf, hfc⟩
    have hrB : e.symm r ∉ B := by
      intro h
      exact hrE (heB ▸ ⟨e.symm r, h, e.apply_symm_apply r⟩)
    obtain ⟨v, hv⟩ := hf.at_nonport (e.symm r) hrB
    have hmem (y : Y) (hy : y ∈ E) : e.symm y ∈ B := by
      rw [← heB] at hy
      obtain ⟨x, hx, rfl⟩ := hy
      simpa using hx
    obtain ⟨n, hn⟩ := ((e.symm.continuous.tendsto r).comp ha |>.eventually hv).exists
    obtain ⟨m, hm⟩ := ((e.symm.continuous.tendsto r).comp hb |>.eventually hv).exists
    have hn' := hn (hmem _ (haE n))
    have hm' := hm (hmem _ (hbE m))
    change f (e.symm (a n)) = v at hn'
    change f (e.symm (b m)) = v at hm'
    rw [hfc _ (hmem _ (haE n)), e.apply_symm_apply, haC n] at hn'
    rw [hfc _ (hmem _ (hbE m)), e.apply_symm_apply, hbC m] at hm'
    exact Bool.false_ne_true (hn'.trans hm'.symm)

end TopologyByExample.Conj5ThinSeed
