/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.LocallyUniformLimit

/-!
# Holomorphy on a dense set of sections

Joint continuity gives locally uniform convergence as the section
varies. It is therefore enough to check holomorphy on a dense set
of sections. The space indexing them need not be metrisable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Function Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {U : Set ℂ} {S : Set X} {f : ℂ → X → ℂ}

/-- For a jointly continuous family, a limit of holomorphic sections
is holomorphic. No countability or compactness of the index space
is needed. -/
theorem differentiableOn_of_mem_closure_sections (hu : IsOpen U)
    (hf : ∀ b ∈ U, ∀ x, ContinuousAt (uncurry f) (b, x))
    (hs : ∀ x ∈ S, DifferentiableOn ℂ (fun b ↦ f b x) U)
    {x : X} (hx : x ∈ closure S) : DifferentiableOn ℂ (fun b ↦ f b x) U := by
  have := mem_closure_iff_nhdsWithin_neBot.mp hx
  have ht : TendstoLocallyUniformlyOn (fun y b ↦ f b y) (fun b ↦ f b x) (𝓝[S] x) U := by
    rw [hu.tendstoLocallyUniformlyOn_iff_forall_tendsto]
    intro b hb
    have h₁ : Tendsto (fun p : X × ℂ ↦ f p.2 x) (𝓝[S] x ×ˢ 𝓝 b) (𝓝 (f b x)) :=
      (hf b hb x).tendsto.comp (tendsto_snd.prodMk_nhds tendsto_const_nhds)
    have h₂ : Tendsto (fun p : X × ℂ ↦ f p.2 p.1) (𝓝[S] x ×ˢ 𝓝 b) (𝓝 (f b x)) :=
      (hf b hb x).tendsto.comp
        (tendsto_snd.prodMk_nhds (tendsto_fst.mono_right nhdsWithin_le_nhds))
    exact (h₁.prodMk_nhds h₂).mono_right (nhds_le_uniformity _)
  exact ht.differentiableOn (eventually_mem_nhdsWithin.mono hs) hu

/-- Joint continuity and a dense set of holomorphic sections give
holomorphy on every section. -/
theorem differentiableOn_of_dense_sections (hu : IsOpen U)
    (hf : ∀ b ∈ U, ∀ x, ContinuousAt (uncurry f) (b, x))
    (hd : Dense S) (hs : ∀ x ∈ S, DifferentiableOn ℂ (fun b ↦ f b x) U)
    (x : X) : DifferentiableOn ℂ (fun b ↦ f b x) U :=
  differentiableOn_of_mem_closure_sections hu hf hs (hd x)

end TopologyByExample
