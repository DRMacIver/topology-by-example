/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Resolved.LinkedWords

/-!
# Compact networks from Nagami number and σ-compactness

Intersect all the closed sets of the separating family containing
the image of a point. The intersection is compact and avoids the
remainder. Each of its neighbourhoods in the compactification contains
a finite subintersection.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology Cardinal
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Resolved.WeakPrecaliber

variable {X I : Type} [TopologicalSpace X]

/-- The finite intersections pulled back from the compactification form a network. -/
public theorem of_nagami {τ : Cardinal.{0}} (h : ℵ₀ < #I) (ht : τ < #I)
    (hn : IsNagamiLe X τ) : CompactNetwork X #I := by
  classical
  obtain ⟨inst, F, hf, hc, hs⟩ := hn
  let e : X → StoneCech X := stoneCechUnit
  let D (t : Finset F) := {z : X | ∀ i ∈ t, e z ∈ i.val}
  refine ⟨range D, mk_range_le.trans_lt (smallFinsets h (hf.trans_lt ht)), fun x => ?_⟩
  let A : F → Prop := fun i => e x ∈ i.val
  let K := ⋂ i : Subtype A, i.val.val
  have hk : IsClosed K := isClosed_iInter fun i => hc i.val.val i.val.property
  have hr : K ⊆ range e := by
    intro y hy
    by_contra hny
    obtain ⟨C, hC, hx, hn⟩ := hs x y hny
    exact hn (mem_iInter.mp hy ⟨⟨C, hC⟩, hx⟩)
  have hK : IsCompact (e ⁻¹' K) :=
    isEmbedding_stoneCechUnit.isInducing.isCompact_preimage' hk.isCompact hr
  refine ⟨e ⁻¹' K, hK, mem_iInter.mpr (fun i : Subtype A => i.property), fun U ho hu => ?_⟩
  obtain ⟨W, hw, hW⟩ := isEmbedding_stoneCechUnit.isInducing.isOpen_iff.mp ho
  have hsub : K ⊆ W := by
    intro y hy
    obtain ⟨z, rfl⟩ := hr hy
    change z ∈ e ⁻¹' W
    rw [show e ⁻¹' W = U from hW]
    exact hu hy
  obtain ⟨t, ht⟩ := hw.isClosed_compl.isCompact.elim_finite_subcover
    (fun i : Subtype A => i.val.valᶜ) (fun i => (hc _ i.val.property).isOpen_compl) (by
      intro y hy
      by_contra h
      exact hy (hsub (mem_iInter.mpr fun i => by
        by_contra hni
        exact h (mem_iUnion.mpr ⟨i, hni⟩))))
  let s := t.map (Function.Embedding.subtype A)
  refine ⟨D s, mem_range_self s, fun i hi => Finset.property_of_mem_map_subtype t hi, ?_⟩
  intro z hz
  rw [← hW]
  by_contra hn
  obtain ⟨i, hi, hno⟩ := mem_iUnion₂.mp (ht hn)
  exact hno (hz i.val (Finset.mem_map.mpr ⟨i, hi, rfl⟩))

/-- For a σ-compact space we can use a compact covering itself. -/
public theorem of_sigma_compact [SigmaCompactSpace X] (h : ℵ₀ < #I) :
    CompactNetwork X #I := by
  refine ⟨range (compactCovering X), mk_range_le.trans_lt (by simpa using h), fun x => ?_⟩
  obtain ⟨n, hn⟩ := exists_mem_compactCovering x
  exact ⟨_, isCompact_compactCovering X n, hn, fun _ _ hs => ⟨_, mem_range_self n, hn, hs⟩⟩

end TopologyByExample.OpenProblems.Resolved.WeakPrecaliber
