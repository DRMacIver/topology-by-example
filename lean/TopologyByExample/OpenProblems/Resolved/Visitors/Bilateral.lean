/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.UniformSpace.Completion
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Multiplication of two-sided Cauchy filters

For the right uniformity, to control products from two right Cauchy
filters first approximate elements of the left factor by translation of
a fixed element. That single element gives one conjugation to control in
the right factor. Applying the argument to inverses gives the other half.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Visitors


@[expose] public noncomputable section

open scoped Uniformity
open UniformSpace

variable {G I : Type} [Group G] [UniformSpace G] [IsTopologicalGroup G]

/-- Both differences are controlled by the uniformity. -/
def TwoSided (G : Type) [Group G] [UniformSpace G] : Prop :=
  𝓤 G = Filter.comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 1) ⊓
    Filter.comap (fun p : G × G ↦ p.1⁻¹ * p.2) (𝓝 1)

private def RightSmall (F : Filter I) (f : I → G) : Prop :=
  Tendsto (fun p ↦ f p.2 * (f p.1)⁻¹) (F ×ˢ F) (𝓝 1)

private theorem both (h : TwoSided G) {F : Filter I} [NeBot F] {f : I → G} :
    Cauchy (map f F) ↔ RightSmall F f ∧ RightSmall F (fun i ↦ (f i)⁻¹) := by
  rw [cauchy_map_iff, and_iff_right (by assumption), h, tendsto_inf,
    tendsto_comap_iff, tendsto_comap_iff]
  apply and_congr_right
  intro _
  simp only [RightSmall, comp_def, inv_inv]
  constructor <;> intro h' <;> simpa using h'.inv

private theorem right_mul {F : Filter I} [NeBot F] {f g : I → G}
    (hf : RightSmall F f) (hg : RightSmall F g) :
    RightSmall F (fun i ↦ f i * g i) := by
  intro U hU
  obtain ⟨V, hV, hv⟩ := exists_nhds_one_split4 hU
  have hn : {x : G | x ∈ V ∧ x⁻¹ ∈ V} ∈ 𝓝 1 := inter_mem hV
    (continuous_inv.continuousAt.preimage_mem_nhds (by simpa using hV))
  obtain ⟨i, hi⟩ := (hf.eventually_mem hn).curry.exists
  have hc : Continuous fun x : G ↦ f i * x * (f i)⁻¹ := by fun_prop
  have hc' : Tendsto (fun p ↦ f i * (g p.2 * (g p.1)⁻¹) * (f i)⁻¹) (F ×ˢ F) (𝓝 1) := by
    simpa only [comp_def, mul_one, mul_inv_cancel] using (hc.tendsto 1).comp hg
  change ∀ᶠ p in F ×ˢ F, (f p.2 * g p.2) * (f p.1 * g p.1)⁻¹ ∈ U
  filter_upwards [tendsto_fst.eventually hi, tendsto_snd.eventually hi, hc'.eventually_mem hV]
    with p h₁ h₂ h₃
  convert hv h₂.1 h₃ h₁.2 (mem_of_mem_nhds hV) using 1
  group

theorem cauchy_mul (h : TwoSided G) {F : Filter I} [NeBot F] {f g : I → G}
    (hf : Cauchy (map f F)) (hg : Cauchy (map g F)) :
    Cauchy (map (fun i ↦ f i * g i) F) := by
  obtain ⟨hf₁, hf₂⟩ := (both h).mp hf
  obtain ⟨hg₁, hg₂⟩ := (both h).mp hg
  exact (both h).mpr ⟨right_mul hf₁ hg₁, by simpa only [mul_inv_rev] using right_mul hg₂ hf₂⟩

theorem cauchy_inv (h : TwoSided G) {F : Filter I} [NeBot F] {f : I → G}
    (hf : Cauchy (map f F)) : Cauchy (map (fun i ↦ (f i)⁻¹) F) := by
  obtain ⟨hf₁, hf₂⟩ := (both h).mp hf
  exact (both h).mpr ⟨hf₂, by simpa using hf₁⟩

end

end TopologyByExample.OpenProblems.Resolved.Visitors
