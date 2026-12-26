/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.C0Map

/-!
# Transporting homeomorphisms along c₀ sums

The coordinates can be changed independently by homeomorphisms, provided
they and their inverses send small inputs to small outputs uniformly outside
finite sets. In particular any single pointed homeomorphism acts on c₀ sums.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

open BanachCK

variable {ι V W : Type*} [TopologicalSpace ι] [DiscreteTopology ι]
  [NormedAddCommGroup V] [NormedAddCommGroup W]

/-- Apply a family of functions coordinatewise in a c₀ sum. -/
def c0Map (f : ι → V → W)
    (h : Tendsto (fun z : ι × V ↦ f z.1 z.2) (cofinite ×ˢ 𝓝 0) (𝓝 0))
    (x : C₀(ι, V)) : C₀(ι, W) :=
  C0.ofCofinite (fun i ↦ f i (x i)) (h.comp (tendsto_id.prodMk (C0.tendsto_cofinite x)))

/-- Continuity of the induced map for the supremum norms. -/
theorem continuous_c0Map {f : ι → V → W} (hf : ∀ i, Continuous (f i))
    (h : Tendsto (fun z : ι × V ↦ f z.1 z.2) (cofinite ×ˢ 𝓝 0) (𝓝 0)) :
    Continuous (c0Map f h) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ tendsto_c0_iff.mpr ?_
  obtain ⟨hc, ht⟩ := tendsto_c0_iff.mp (tendsto_id (x := 𝓝 x))
  exact ⟨fun i ↦ ((hf i).tendsto _).comp (hc i), h.comp (tendsto_snd.prodMk ht)⟩

/-- Coordinate changes in a c₀ sum, possibly different at every index. -/
def c0Congr (e : ι → V ≃ₜ W)
    (h : Tendsto (fun z : ι × V ↦ e z.1 z.2) (cofinite ×ˢ 𝓝 0) (𝓝 0))
    (h' : Tendsto (fun z : ι × W ↦ (e z.1).symm z.2) (cofinite ×ˢ 𝓝 0) (𝓝 0)) :
    C₀(ι, V) ≃ₜ C₀(ι, W) where
  toFun := c0Map (fun i ↦ e i) h
  invFun := c0Map (fun i ↦ (e i).symm) h'
  left_inv x := ZeroAtInftyContinuousMap.ext fun i ↦ (e i).symm_apply_apply (x i)
  right_inv y := ZeroAtInftyContinuousMap.ext fun i ↦ (e i).apply_symm_apply (y i)
  continuous_toFun := continuous_c0Map (fun i ↦ (e i).continuous) h
  continuous_invFun := continuous_c0Map (fun i ↦ (e i).symm.continuous) h'

/-- A pointed homeomorphism induces a homeomorphism on every c₀ sum. -/
def c0MapHomeomorph (e : V ≃ₜ W) (h : e 0 = 0) : C₀(ι, V) ≃ₜ C₀(ι, W) :=
  c0Congr (fun _ ↦ e) ((e.continuous.tendsto' 0 0 h).comp tendsto_snd)
    ((e.symm.continuous.tendsto' 0 0 (e.symm_apply_eq.mpr h.symm)).comp tendsto_snd)

/-- Coordinate formula for the induced map. -/
@[simp]
theorem c0MapHomeomorph_apply (e : V ≃ₜ W) (h : e 0 = 0) (x : C₀(ι, V)) (i : ι) :
    c0MapHomeomorph e h x i = e (x i) := rfl

/-- Taking c₀ sums preserves norm-preserving homeomorphisms. -/
theorem norm_c0MapHomeomorph (e : V ≃ₜ W) (h : e 0 = 0) (hn : ∀ v, ‖e v‖ = ‖v‖)
    (x : C₀(ι, V)) : ‖c0MapHomeomorph e h x‖ = ‖x‖ := by
  apply le_antisymm
  · refine (C0.norm_le (norm_nonneg _)).mpr fun i ↦ ?_
    rw [c0MapHomeomorph_apply, hn]
    exact C0.norm_apply_le _ _
  refine (C0.norm_le (norm_nonneg _)).mpr fun i ↦ ?_
  rw [← hn, ← c0MapHomeomorph_apply e h]
  exact C0.norm_apply_le _ _

/-- Translate an arbitrary homeomorphism to make it fix zero. -/
def fixZero (e : V ≃ₜ W) : V ≃ₜ W := e.trans (Homeomorph.addRight (-e 0))

@[simp]
theorem fixZero_zero (e : V ≃ₜ W) : fixZero e 0 = 0 := add_neg_cancel _

/-- Homeomorphic normed groups have homeomorphic c₀ sums. -/
def c0OfHomeomorph (e : V ≃ₜ W) : C₀(ι, V) ≃ₜ C₀(ι, W) :=
  c0MapHomeomorph (fixZero e) (fixZero_zero e)

/-- A c₀ sum over a finite set has the ordinary product topology. -/
def c0Finite [Finite ι] : C₀(ι, V) ≃ₜ (ι → V) where
  toFun x := x
  invFun y := C0.ofCofinite y (by rw [cofinite_eq_bot]; exact tendsto_bot)
  left_inv x := ZeroAtInftyContinuousMap.ext fun _ ↦ rfl
  right_inv _ := rfl
  continuous_toFun := by
    refine continuous_iff_continuousAt.mpr fun x ↦ tendsto_pi_nhds.mpr ?_
    exact (tendsto_c0_iff.mp (tendsto_id (x := 𝓝 x))).1
  continuous_invFun := by
    refine continuous_iff_continuousAt.mpr fun x ↦ tendsto_c0_iff.mpr ⟨fun i ↦ ?_, ?_⟩
    · exact (continuous_apply i).tendsto _
    rw [cofinite_eq_bot, prod_bot]
    exact tendsto_bot

end TopologyByExample.Banach
