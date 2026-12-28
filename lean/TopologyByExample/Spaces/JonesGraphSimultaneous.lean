/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphInterpolation

/-!
# Simultaneous finite interpolation near a draft

Each new interpolation uses a pulse away from the old input
positions. Joint continuity allows the preceding interpolations
to take place inside a sufficiently small neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

namespace Draft

variable {I Z : Type} [TopologicalSpace Z] {d : Draft} {z : Z} {U : Set Draft}

private theorem joint_correction {x y : Z → ℝ} (hx : Continuous x) (hy : Continuous y)
    (he : d.axis (x z) = y z) (hu : U ∈ 𝓝 d) (b : Pulse) :
    ∀ᶠ w : Draft × Z in 𝓝 (d, z), ∃ e ∈ U, Perturbed w.1 e b
      (y w.2 - w.1.axis (x w.2)) 0 0 := by
  let f (w : Draft × Z) := (w.1, y w.2 - w.1.axis (x w.2), (0 : ℝ), (0 : ℝ))
  have hf : Continuous f := continuous_fst.prodMk
    (((hy.comp continuous_snd).sub (varies.apply continuous_fst (hx.comp continuous_snd))).prodMk
      continuous_const)
  have ht := hf.tendsto (d, z)
  have he' : f (d, z) = (d, 0, 0, 0) := by simp [f, he]
  rw [he'] at ht
  exact ht.eventually (perturb hu b)

theorem fit_many {x y : I → Z → ℝ} (hx : ∀ i, Continuous (x i))
    (hy : ∀ i, Continuous (y i)) (he : ∀ i, d.axis (x i z) = y i z)
    (hi : Injective fun i ↦ x i z) {P : Set ℝ} (hp : P.Finite)
    (hn : ∀ i, x i z ∉ P) {A : Set I} (ha : A.Finite) :
    ∀ U ∈ 𝓝 d, ∀ᶠ w in 𝓝 z, ∃ e ∈ U, Frozen P d e ∧ ∀ i ∈ A, e.axis (x i w) = y i w := by
  induction A, ha using Set.Finite.induction_on with
  | empty =>
    intro U hu
    exact Eventually.of_forall fun _ ↦ ⟨d, mem_of_mem_nhds hu, .refl _ _, by simp⟩
  | @insert i A hia ha ih =>
    intro U hu
    let Q := P ∪ (fun j ↦ x j z) '' A
    have hq : Q.Finite := hp.union (ha.image _)
    have hz : x i z ∉ Q := by
      rintro (h | ⟨j, hj, hj'⟩)
      · exact hn _ h
      exact hia (hi hj' ▸ hj)
    obtain ⟨b, hb, hc⟩ := Pulse.away hq hz
    obtain ⟨V, hv, W, hw, ht⟩ := mem_nhds_prod_iff.mp
      (joint_correction (hx i) (hy i) (he i) hu b)
    have hs : ∀ᶠ w in 𝓝 z, ∀ j ∈ A, b.f (x j w) = 0 := by
      apply (eventually_all_finite ha).mpr
      intro j hj
      have hf := (isClosed_tsupport b.f).isOpen_compl.mem_nhds
        (show x j z ∉ tsupport b.f from hb _ (Or.inr ⟨j, hj, rfl⟩))
      exact (((hx j).tendsto z).eventually hf).mono fun _ hh ↦ Pulse.zero hh
    filter_upwards [ih _ hv, hw, ((hx i).tendsto z).eventually hc, hs] with w hw' hm hr hs'
    obtain ⟨f, hf, hl, hk⟩ := hw'
    obtain ⟨e, he', ha'⟩ := @ht (f, w) ⟨hf, hm⟩
    refine ⟨e, he', hl.trans (ha'.frozen (fun t h ↦ Pulse.zero (hb t (Or.inl h)))), ?_⟩
    rintro j (rfl | hj)
    · rw [ha'.axis, hr, mul_one]
      exact add_sub_cancel _ _
    rw [ha'.axis, hs' j hj, mul_zero, add_zero]
    exact hk _ hj

end Draft

end TopologyByExample.JonesGraph
