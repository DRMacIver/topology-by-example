/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoxNormality.Test
public import Mathlib.Topology.Sequences

/-!
# Closed subproducts for nondiscrete sequential spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BoxNormality

open Set Topology TopologicalSpace Filter

variable {S T : Type*} [TopologicalSpace S] [TopologicalSpace T]

/-- Closed embeddings pass to box powers. -/
theorem Power.closed_embedding {f : S → T} (hf : IsClosedEmbedding f) :
    IsClosedEmbedding (fun x : Power S ↦ (⟨f ∘ x.val⟩ : Power T)) := by
  refine ⟨Power.embedding hf.isEmbedding, ?_⟩
  have he : range (fun x : Power S ↦ (⟨f ∘ x.val⟩ : Power T)) =
      ⋂ i, (fun x : Power T ↦ x.val i) ⁻¹' range f := by
    ext x
    constructor
    · rintro ⟨w, rfl⟩
      exact mem_iInter.mpr fun i ↦ ⟨w.val i, rfl⟩
    · intro h
      choose w hw using (show ∀ i, ∃ y, f y = x.val i from mem_iInter.mp h)
      exact ⟨⟨w⟩, Power.ext (funext hw)⟩
  rw [he]
  exact isClosed_iInter fun i ↦ hf.isClosed_range.preimage (Power.continuous_eval i)

/-- If the second factor has a sequence missing its limit, already
the product with ordinary Baire space fails normality. -/
theorem sequence [T2Space T] {p : T} {u : ℕ → T}
    (hu : Tendsto u atTop (𝓝 p)) (hn : ∀ n, u n ≠ p) :
    ¬ NormalSpace ((ℕ → ℕ) × Power T) := by
  let A := insert p (range u)
  let z : A := ⟨p, mem_insert _ _⟩
  let f (n : ℕ) : A := ⟨u n, mem_insert_of_mem _ (mem_range_self _)⟩
  have hf : Tendsto f atTop (𝓝 z) := IsInducing.subtypeVal.tendsto_nhds_iff.mpr hu
  have he : range f = {z}ᶜ := by
    ext x
    constructor
    · rintro ⟨i, rfl⟩ h
      exact hn i (congrArg Subtype.val (show f i = z from h))
    · intro hx
      rcases x.property with h | ⟨i, hi⟩
      · exact (hx (Subtype.ext h)).elim
      exact ⟨i, Subtype.ext hi⟩
  have hp : z ∈ closure (range f) :=
    mem_closure_of_tendsto hf (Eventually.of_forall fun i ↦ mem_range_self i)
  have hc : IsClosed A := hu.isCompact_insert_range.isClosed
  intro h
  have hb := IsClosedEmbedding.id (X := ℕ → ℕ) |>.prodMap
    (Power.closed_embedding hc.isClosedEmbedding_subtypeVal)
  exact not_normal (f := f) continuous_of_discreteTopology
    (he.symm ▸ isClosed_singleton.isOpen_compl) hp (by rw [he]; simp) hb.normalSpace

/-- A sequential Hausdorff space whose box power has normal product
with Baire space must be discrete. -/
theorem discrete [T2Space T] [SequentialSpace T]
    (h : NormalSpace ((ℕ → ℕ) × Power T)) : DiscreteTopology T := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun t ↦
    isClosed_compl_iff.mp (IsSeqClosed.isClosed fun u p hu hp ↦ ?_)
  intro he
  exact sequence hp (fun i hi ↦ hu i (hi.trans he)) h

end TopologyByExample.BoxNormality
