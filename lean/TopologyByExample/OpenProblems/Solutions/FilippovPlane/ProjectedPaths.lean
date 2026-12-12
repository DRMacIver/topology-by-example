/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Complex.Circle
public import Mathlib.Analysis.Complex.OperatorNorm
public import Mathlib.Topology.Bases

/-!
# Countable images of maps with continuous approach directions

Suppose the direction of approach to each point of a planar image extends continuously
across its preimage. Near each parameter, one of the four signed Cartesian coordinates
has a strict minimum at the projected point. A countable basis bounds the number of
such distinct minimizers.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FilippovPlane

private theorem countable_range_of_local_minima {T Y ι : Type*} [TopologicalSpace T]
    [SecondCountableTopology T] [Countable ι] (f : T → Y) (g : ι → Y → ℝ)
    (hm : ∀ t, ∃ i, ∀ᶠ u in 𝓝 t, f u ≠ f t → g i (f t) < g i (f u)) :
    (range f).Countable := by
  classical
  obtain ⟨B, hB⟩ := exists_seq_basis T
  have chooseMin (z : range f) : ∃ (i : ι) (n : ℕ),
      z.val ∈ f '' B n ∧ ∀ w ∈ f '' B n, w ≠ z.val → g i z.val < g i w := by
    obtain ⟨t, ht⟩ := z.property
    obtain ⟨i, hi⟩ := hm t
    obtain ⟨U, ⟨n, rfl⟩, htU, hU⟩ := hB.mem_nhds_iff.mp hi
    refine ⟨i, n, ⟨t, htU, ht⟩, ?_⟩
    rintro _ ⟨u, hu, rfl⟩
    simpa only [← ht, mem_ofPred_eq] using hU hu
  choose i n hmem hmin using chooseMin
  apply Set.countable_coe_iff.mp
  apply (show Function.Injective (fun z : range f ↦ (i z, n z)) from ?_).countable
  intro z w he
  have hi := congrArg Prod.fst he
  have hn := congrArg Prod.snd he
  change i z = i w at hi
  change n z = n w at hn
  apply Subtype.ext
  by_contra h
  have h₁ := hmin z w.val (hn.symm ▸ hmem w) (Ne.symm h)
  have h₂ := hmin w z.val (hn ▸ hmem z) h
  rw [hi] at h₁
  exact (lt_asymm h₁ h₂)

private noncomputable def axes : Fin 4 → ℂ →L[ℝ] ℝ :=
  ![Complex.reCLM, -Complex.reCLM, Complex.imCLM, -Complex.imCLM]

private theorem exists_positive_axis (d : Circle) : ∃ i, 0 < axes i d := by
  by_contra! h
  have h₀ := h 0
  have h₁ := h 1
  have h₂ := h 2
  have h₃ := h 3
  change (d : ℂ).re ≤ 0 at h₀
  change -(d : ℂ).re ≤ 0 at h₁
  change (d : ℂ).im ≤ 0 at h₂
  change -(d : ℂ).im ≤ 0 at h₃
  have hd : (d : ℂ) = 0 := Complex.ext (by simp; linarith) (by simp; linarith)
  exact d.coe_ne_zero hd

/-- A planar image of a second-countable space is countable if every direction map extends
continuously to parameters projecting onto its centre. -/
theorem countable_range_of_approach_directions {T : Type*} [TopologicalSpace T]
    [SecondCountableTopology T] (f : T → ℂ) (d : ℂ → T → Circle)
    (hc : ∀ a, Continuous (d a))
    (hd : ∀ a t, f t ≠ a → (d a t : ℂ) = (f t - a) / (‖f t - a‖ : ℂ)) :
    (range f).Countable := by
  apply countable_range_of_local_minima (g := fun i z ↦ axes i z)
  intro t
  obtain ⟨i, hi⟩ := exists_positive_axis (d (f t) t)
  refine ⟨i, ?_⟩
  have hc' := (axes i).continuous.comp (continuous_subtypeVal.comp (hc (f t)))
  filter_upwards [(hc'.tendsto t).eventually (Ioi_mem_nhds hi)] with u hu
  intro hn
  have hp := norm_pos_iff.mpr (sub_ne_zero.mpr hn)
  have he : f u - f t = ‖f u - f t‖ • (d (f t) u : ℂ) := by
    rw [hd _ _ hn, Complex.real_smul]
    field_simp [Complex.ofReal_ne_zero.mpr hp.ne']
  have hv := congrArg (axes i) he
  rw [map_sub, map_smul, smul_eq_mul] at hv
  exact sub_pos.mp (hv.symm ▸ mul_pos hp hu)

end TopologyByExample.FilippovPlane
