/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# TBE-OP-2235: points are `G_δ` in regular quotient compact images of locally compact metric spaces

We prove `Opit2Ch01To17.TanakaQuotientCompactImageLocCompactMetricPointsGDelta`. For a point `x`
with fibre `F`, take a compact `K` with `F` in its interior and open sets `W n` with intersection
`F`. The compact sets `f '' (K \ W n)` miss `x`; by regularity there are closed neighbourhoods
`V n` of `x` missing them, and `A = ⋂ n, interior (V n)` is a `G_δ` containing `x`. The preimage
of `closure A \ {x}` is `f ⁻¹' closure A \ interior K`, which is closed, so `closure A \ {x}` is
closed in the quotient and `{x} = A ∩ (closure A \ {x})ᶜ`.

The argument was proposed by OpenAI's Codex; no published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2235

open Set Filter Topology TopologicalSpace Function

noncomputable section

open Opit2Ch01To17

/-- In a quotient the image point of a compact fiber is Gδ if that fiber has a compact
neighborhood in the metrizable domain and the target is regular Hausdorff. -/
theorem proved : TanakaQuotientCompactImageLocCompactMetricPointsGDelta := by
  classical
  rintro X top hreg h1 ⟨M, t, f, hloc, hmet, hq, hfib⟩ x
  let F := f ⁻¹' ({x} : Set X)
  have hf : IsClosed F := isClosed_singleton.preimage hq.continuous
  obtain ⟨K, hk, hFK⟩ := exists_compact_superset (hfib x)
  obtain ⟨W, hw, he⟩ := hf.isGδ.eq_iInter_nat
  let D (n : ℕ) := f '' (K \ W n)
  have hd (n : ℕ) : IsClosed (D n) := ((hk.diff (hw n)).image hq.continuous).isClosed
  have hx (n : ℕ) : x ∉ D n := by
    rintro ⟨z, ⟨_, hn⟩, hz⟩
    have h : z ∈ F := hz
    exact hn (mem_iInter.mp (he ▸ h) n)
  choose V hV hcl hsub using fun n ↦
    exists_mem_nhds_isClosed_subset ((hd n).isOpen_compl.mem_nhds (hx n))
  let A := ⋂ n, interior (V n)
  have ax : x ∈ A := mem_iInter.mpr fun n ↦ mem_interior_iff_mem_nhds.mpr (hV n)
  have safe (n : ℕ) : closure A ⊆ (D n)ᶜ :=
    (closure_minimal ((iInter_subset (fun k ↦ interior (V k)) n).trans interior_subset)
      (hcl n)).trans (hsub n)
  have inside {z : M} (hz : z ∈ K) (ha : f z ∈ closure A) : f z = x := by
    change z ∈ F
    rw [he]
    exact mem_iInter.mpr fun n ↦ by
      by_contra h
      exact safe n ha ⟨z, ⟨hz, h⟩, rfl⟩
  have eq : f ⁻¹' (closure A \ {x}) = (f ⁻¹' closure A) \ interior K := by
    ext z
    constructor
    · rintro ⟨ha, hn⟩
      exact ⟨ha, fun h ↦ hn (inside (interior_subset h) ha)⟩
    · rintro ⟨ha, hk'⟩
      exact ⟨ha, fun h ↦ hk' (hFK h)⟩
  have hc : IsClosed (closure A \ {x}) := by
    apply hq.isCoinducing.isClosed_preimage.mp
    rw [eq]
    exact (isClosed_closure.preimage hq.continuous).sdiff isOpen_interior
  have singleton : A ∩ (closure A \ {x})ᶜ = {x} := by
    ext z
    constructor
    · rintro ⟨ha, hn⟩
      by_contra h
      exact hn ⟨subset_closure ha, h⟩
    · rintro rfl
      exact ⟨ax, fun h ↦ h.2 rfl⟩
  rw [← singleton]
  exact (IsGδ.iInter_of_isOpen (fun _ ↦ isOpen_interior)).inter hc.isOpen_compl.isGδ

end

end TopologyByExample.OpenProblems.Solutions.TbeOp2235

