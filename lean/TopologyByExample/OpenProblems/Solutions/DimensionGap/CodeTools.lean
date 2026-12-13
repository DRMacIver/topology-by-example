/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.Code
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Recognizing and using sequence embeddings

Countably many discrete observations that detect convergence give an embedding
into a sequence space. Every open set in such a space is the union over prefix
lengths of clopen sets, even if the individual levels are uncountable.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.DimensionGap

/-- A countable family of observations with open fibers gives a code when
eventual agreement on each observation suffices for convergence. -/
theorem hasCode_of_detects {X I D : Type} [TopologicalSpace X] [T1Space X]
    [Countable I] [Nonempty I] (z : I → X → D) (hop : ∀ i d, IsOpen {x | z i x = d})
    (h : ∀ (l : Filter X) (x : X), (∀ i, ∀ᶠ y in l, z i y = z i x) → l ≤ 𝓝 x) :
    HasCode X := by
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  obtain ⟨e, he⟩ := exists_surjective_nat I
  let f (x : X) (n : ℕ) := z (e n) x
  refine ⟨D, inferInstance, inferInstance, f, IsInducing.isEmbedding ?_⟩
  apply isInducing_iff_nhds.mpr
  intro x
  apply le_antisymm
  · apply tendsto_iff_comap.mp
    apply tendsto_pi_nhds.mpr
    intro n
    rw [nhds_discrete D, tendsto_pure]
    exact (hop (e n) (f x n)).mem_nhds (show x ∈ {y | z (e n) y = f x n} from rfl)
  · apply h
    intro i
    obtain ⟨n, rfl⟩ := he i
    have ht : Tendsto f (comap f (𝓝 (f x))) (𝓝 (f x)) := tendsto_comap
    have hn := tendsto_pi_nhds.mp ht n
    rw [nhds_discrete D, tendsto_pure] at hn
    exact hn

open PiNat in
/-- In a coded space an open set is a countable union of clopen sets.
At stage `n` take the points whose first `n` symbols force membership. -/
theorem exists_gates {X : Type} [TopologicalSpace X] (hx : HasCode X)
    {U : Set X} (ho : IsOpen U) :
    ∃ G : ℕ → Set X, (∀ n, IsClopen (G n)) ∧ ∀ x, x ∈ U ↔ ∃ n, x ∈ G n := by
  obtain ⟨D, _, _, f, hf⟩ := hx
  let B (x : X) (n : ℕ) := f ⁻¹' cylinder (f x) n
  let G (n : ℕ) : Set X := {x | B x n ⊆ U}
  have hoB (x : X) (n : ℕ) : IsOpen (B x n) :=
    (isOpen_cylinder (fun _ ↦ D) (f x) n).preimage hf.continuous
  have hs (x : X) (n : ℕ) : x ∈ B x n := self_mem_cylinder _ _
  have heq {x y : X} {n : ℕ} (h : y ∈ B x n) : y ∈ G n ↔ x ∈ G n := by
    change (f ⁻¹' cylinder (f y) n ⊆ U) ↔ f ⁻¹' cylinder (f x) n ⊆ U
    rw [mem_cylinder_iff_eq.mp (show f y ∈ cylinder (f x) n from h)]
  refine ⟨G, fun n ↦ ⟨isOpen_compl_iff.mp ?_, ?_⟩, fun x ↦ ⟨?_, ?_⟩⟩
  · exact isOpen_iff_forall_mem_open.mpr fun x h ↦
      ⟨B x n, fun _ hy hz ↦ h ((heq hy).mp hz), hoB x n, hs x n⟩
  · exact isOpen_iff_forall_mem_open.mpr fun x h ↦
      ⟨B x n, fun _ hy ↦ (heq hy).mpr h, hoB x n, hs x n⟩
  · intro h
    obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.mp ho
    obtain ⟨_, ⟨y, n, rfl⟩, hy, hsub⟩ :=
      (isTopologicalBasis_cylinders fun _ ↦ D).exists_subset_of_mem_open (mem_preimage.mp h) hV
    rw [← mem_cylinder_iff_eq.mp hy] at hsub
    exact ⟨n, preimage_mono hsub⟩
  · rintro ⟨n, hn⟩
    exact hn (hs x n)

end TopologyByExample.OpenProblems.DimensionGap
