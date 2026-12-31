/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

/-!
# Completing weak refinements on perfectly normal spaces

The union of a layer of a weak refinement is an open Fσ set. For each closed piece,
complete that layer to a cover using the original cover off the piece. This keeps the
order of the layer unchanged at every point of the piece.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.PerfectRefinements

open Opit1MobiOrderedCpMauldin

/-- Weak submetacompactness suffices for submetacompactness on a perfectly normal space. -/
public theorem submetacompact_iff (Y : Type) [TopologicalSpace Y] [PerfectlyNormalSpace Y] :
    IsWeaklySubmetacompact Y ↔ IsSubmetacompact Y := by
  constructor
  · intro h 𝒰 ho hcov
    obtain ⟨V, hv, -, hf⟩ := h 𝒰 ho hcov
    have hopen (n) : IsOpen (⋃₀ V n) := isOpen_sUnion fun _ hB ↦ (hv n _ hB).1
    choose H hH he using fun n ↦
      (PerfectlyNormalSpace.closed_gdelta (hopen n).isClosed_compl).eq_iInter_nat
    let W (p : ℕ × ℕ) := V p.1 ∪ (fun U ↦ U ∩ H p.1 p.2) '' 𝒰
    let e := Nat.pairEquiv
    refine ⟨fun k ↦ W (e.symm k), fun k ↦ ⟨?_, ?_⟩, ?_⟩
    · rintro B (hb | ⟨U, hU, rfl⟩)
      · exact hv _ B hb
      · exact ⟨(ho _ hU).inter (hH _ _), U, hU, inter_subset_left⟩
    · refine eq_univ_of_forall fun y ↦ ?_
      let p := e.symm k
      by_cases hy : y ∈ ⋃₀ V p.1
      · exact sUnion_mono (show V p.1 ⊆ W p from subset_union_left) hy
      obtain ⟨U, hU, hyU⟩ := mem_sUnion.mp (hcov ▸ mem_univ y)
      have hhy : y ∈ ⋂ m, H p.1 m := by rw [← he]; exact hy
      exact mem_sUnion.mpr ⟨U ∩ H p.1 p.2, Or.inr ⟨U, hU, rfl⟩, hyU, mem_iInter.mp hhy _⟩
    · intro y
      obtain ⟨n, ⟨B, hB, hyB⟩, hfin⟩ := hf y
      have hn : y ∉ ⋂ m, H n m := by
        rw [← he]
        exact not_not.mpr (mem_sUnion.mpr ⟨B, hB, hyB⟩)
      simp only [mem_iInter, not_forall] at hn
      obtain ⟨m, hm⟩ := hn
      refine ⟨e (n, m), ?_⟩
      simp only [e.symm_apply_apply]
      refine hfin.subset ?_
      rintro A ⟨hA | ⟨U, -, rfl⟩, hyA⟩
      · exact ⟨hA, hyA⟩
      · exact (hm hyA.2).elim
  · intro h 𝒰 ho hcov
    obtain ⟨V, hv, hf⟩ := h 𝒰 ho hcov
    refine ⟨V, fun n ↦ (hv n).1, ?_, ?_⟩
    · exact eq_univ_of_forall fun y ↦ mem_iUnion.mpr ⟨0, (hv 0).2 ▸ mem_univ y⟩
    · intro y
      obtain ⟨n, hn⟩ := hf y
      exact ⟨n, mem_sUnion.mp ((hv n).2 ▸ mem_univ y), hn⟩

/-- TBE-OP-3459 and TBE-OP-3060 have equivalent conclusions on their common target spaces. -/
public theorem op3459_iff_op3060 :
    MobiOpenCompactPerfectlyNormalMetacompactWeaklySubmetacompact ↔
      MobiOpenCompactPerfectlyNormalMetacompactSubmetacompact := by
  constructor
  · intro h X Y _ _ hx tx hm hy ty f hf
    exact (submetacompact_iff Y).mp (h X Y hx tx hm hy ty f hf)
  · intro h X Y _ _ hx tx hm hy ty f hf
    exact (submetacompact_iff Y).mpr (h X Y hx tx hm hy ty f hf)

end TopologyByExample.OpenProblems.Resolved.PerfectRefinements
