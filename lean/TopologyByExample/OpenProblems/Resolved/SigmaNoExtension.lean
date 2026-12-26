/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.SigmaBad
public import TopologyByExample.OpenProblems.Resolved.SigmaLarge
public import TopologyByExample.OpenProblems.Resolved.SigmaComplete

/-!
# A function on the square that does not extend

The indicator of the clopen set in `Bad` cannot extend continuously when
the countably supported factors are replaced by their full cubes.
Indeed, the tube lemma then gives a single neighborhood of the identity
controlling right translations along an entire compact cube.

Theorem 6.20 of A. V. Arhangel'skii's chapter in *Recent Progress in General
Topology II* also uses a function on a product with a sigma-product that does
not extend over the full cube, for a product of two different groups.

This file was written by Codex (OpenAI's GPT-6 model) under the direction
of Evgenii Pavlov.
-/

open Set Topology
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Resolved.Amplifier

variable {G I : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- There is a continuous real function on the square that cannot extend
to the square with full binary factors. -/
public theorem Bad.nonextension (h : Bad G I) :
    ∃ f : (G × S I) × (G × S I) → ℝ, Continuous f ∧
      ¬ ∃ F : (G × (I → Bit)) × (G × (I → Bit)) → ℝ,
        Continuous F ∧ ∀ x, F (incl G I x) = f x := by
  obtain ⟨A, ha, hz, hit⟩ := h
  refine ⟨A.indicator (fun _ ↦ 1), ha.continuous_indicator continuous_const, ?_⟩
  rintro ⟨F, hf, he⟩
  let D := (G × S I) × (G × S I)
  let k (t : I → Bit) : (G × (I → Bit)) × (G × (I → Bit)) := ((1, t), (1, 1))
  have hk : Continuous k := (continuous_const.prodMk continuous_id).prodMk continuous_const
  let d (p : (I → Bit) × D) := F (k p.1 * incl G I p.2) - F (k p.1)
  have hd : Continuous d := by
    have hc := hk.comp (continuous_fst (Y := D))
    exact (hf.comp (hc.mul (incl_emb.continuous.comp continuous_snd))).sub (hf.comp hc)
  have hz' : (univ : Set (I → Bit)) ×ˢ ({1} : Set D) ⊆ d ⁻¹' Iio 1 := by
    rintro ⟨t, g⟩ ⟨-, hg⟩
    obtain rfl : g = 1 := hg
    change F (k t * incl G I 1) - F (k t) < 1
    simp
  obtain ⟨_, V, _, hv, ht, h1, huv⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton (isOpen_Iio.preimage hd) hz'
  obtain ⟨g, hg, s, hs⟩ := hit V (hv.mem_nhds (h1 (mem_singleton _)))
  have hlt := huv (show (s.val, g) ∈ _ ×ˢ V from ⟨ht (mem_univ _), hg⟩)
  let a : D := ((1, s), (1, 1))
  change F (incl G I a * incl G I g) - F (incl G I a) < 1 at hlt
  rw [← map_mul, he, he, indicator_of_mem hs, indicator_of_notMem (hz s)] at hlt
  simp at hlt

/-- The countably supported subgroup is Gδ-dense but not C-embedded. -/
public theorem Bad.not_strong [T2Space G] (h : Bad G I) :
    ¬ IsStrongPTGroup ((G × S I) × (G × S I)) := by
  intro ht
  obtain ⟨f, hf, hn⟩ := h.nonextension
  have hC := ht.2.2 _ (incl G I) inferInstance inferInstance incl_emb incl_dense
  let e := (incl_emb (G := G) (I := I)).toHomeomorph
  obtain ⟨g, hg⟩ := hC ⟨f ∘ e.symm, hf.comp e.symm.continuous⟩
  exact hn ⟨g, g.continuous, fun x ↦ (hg (e x)).trans (congrArg f (e.symm_apply_apply x))⟩

/-- The Raĭkov-completion formulation also fails in the abelian case. -/
public theorem not_pt_extension {P : Type} [CommGroup P] [TopologicalSpace P] [IsTopologicalGroup P]
    [T2Space P] (h : Bad P I) : ¬ RecentProgress2.IsPTGroup ((P × S I) × (P × S I)) := by
  intro ht
  obtain ⟨f, hf, hn⟩ := h.nonextension
  exact hn (pt_ext _ _ (incl P I) incl_emb incl_dense ht f hf)

end TopologyByExample.OpenProblems.Resolved.Amplifier
