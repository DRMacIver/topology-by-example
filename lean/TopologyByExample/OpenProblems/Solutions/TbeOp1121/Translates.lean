/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# Ultrafilters in a precompact group

For a continuous real function and an ultrafilter of translations, the translated
values are bounded along the ultrafilter on a dense open set of starting points.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1121

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem capture (hG : IsPrecompactGroup G) (p : Ultrafilter G)
    {O : Set G} (ho : IsOpen O) (hne : O.Nonempty) :
    ∃ c : G, ∀ᶠ a in p, c⁻¹ * a ∈ O := by
  obtain ⟨x, hx⟩ := hne
  let V := (fun a : G => x * a) ⁻¹' O
  have hv : IsOpen V := ho.preimage (continuous_const.mul continuous_id)
  obtain ⟨F, hF⟩ := hG.2 V hv (by simpa [V] using hx)
  have hm : (⋃ g ∈ (F : Set G), (fun a : G => g * a) '' V) ∈ p := by
    change (⋃ g ∈ F, (fun a : G => g * a) '' V) ∈ p
    rw [hF]
    exact univ_mem
  obtain ⟨g, _, hg⟩ := (Ultrafilter.finite_biUnion_mem_iff F.finite_toSet).mp hm
  refine ⟨g * x⁻¹, ?_⟩
  filter_upwards [hg] with a ha
  obtain ⟨v, hv, rfl⟩ := ha
  simpa [mul_assoc] using (show x * v ∈ O from hv)

private theorem right_small (hG : IsPrecompactGroup G) (p : Ultrafilter G)
    {W : Set G} (hw : W ∈ 𝓝 (1 : G)) :
    ∃ A ∈ p, ∀ a ∈ A, ∀ b ∈ A, a * b⁻¹ ∈ W := by
  have ht : Continuous (fun z : G × G => z.1⁻¹ * z.2) := continuous_fst.inv.mul continuous_snd
  obtain ⟨U, V, hU, h1U, hV, h1V, hUV⟩ := mem_nhds_prod_iff'.mp
    (ht.continuousAt (x := (1, 1)) (by simpa using hw))
  obtain ⟨c, hh⟩ := capture hG (p.map (fun a => a⁻¹)) (hU.inter hV) ⟨1, h1U, h1V⟩
  let A := {a : G | c⁻¹ * a⁻¹ ∈ U ∩ V}
  refine ⟨A, hh, fun a ha b hb => ?_⟩
  have h := hUV (a := (c⁻¹ * a⁻¹, c⁻¹ * b⁻¹)) ⟨ha.1, hb.2⟩
  simpa [mul_assoc] using h

/-- At each point of this open set, the ultrafilter of translates of a given real
function is bounded on some neighborhood. -/
def boundedRegion (p : Ultrafilter G) (f : G → ℝ) : Set G :=
  interior {x | ∃ M : ℝ, ∀ᶠ a in p, |f (a * x)| ≤ M}

/-- Precompactness makes the region of locally bounded translates dense. -/
theorem dense_boundedRegion (hG : IsPrecompactGroup G) (p : Ultrafilter G)
    {f : G → ℝ} (hf : Continuous f) : Dense (boundedRegion p f) := by
  apply dense_iff_inter_open.mpr
  intro O ho hn
  obtain ⟨y, hy⟩ := capture hG p (ho.preimage continuous_inv) (by
    obtain ⟨x, hx⟩ := hn
    exact ⟨x⁻¹, by simpa using hx⟩)
  have hy' : ∀ᶠ a in p, a⁻¹ * y ∈ O := by
    filter_upwards [hy] with a ha
    simpa using ha
  let M := |f y| + 1
  have ht : Continuous (fun v : G × G => |f (v.1 * v.2)|) := (hf.comp continuous_mul).abs
  have hnhood : {v : G × G | |f (v.1 * v.2)| < M} ∈ 𝓝 (1, y) :=
    ht.continuousAt (Iio_mem_nhds (by simp [M]))
  obtain ⟨W, V, hW, h1, hV, hyv, hWV⟩ := mem_nhds_prod_iff'.mp hnhood
  obtain ⟨A, hA, hsmall⟩ := right_small hG p (hW.mem_nhds h1)
  have hA' : ∀ᶠ a in p, a ∈ A := hA
  obtain ⟨b, hb, hyb⟩ := (hA'.and hy').exists
  let B := (fun z : G => b * z) ⁻¹' V
  have hB : IsOpen B := hV.preimage (continuous_const.mul continuous_id)
  refine ⟨b⁻¹ * y, hyb, mem_interior_iff_mem_nhds.mpr ?_⟩
  apply mem_of_superset (hB.mem_nhds (by simpa [B] using hyv))
  intro z hz
  refine ⟨M, ?_⟩
  filter_upwards [hA] with a ha
  have h := hWV (a := (a * b⁻¹, b * z)) ⟨hsmall a ha b hb, hz⟩
  exact le_of_lt (by simpa [mul_assoc] using h)

end TopologyByExample.OpenProblems.Solutions.TbeOp1121
