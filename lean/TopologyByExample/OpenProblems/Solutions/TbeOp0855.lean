/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.Solutions.TbeOp0667

/-!
# Dense sequential subspaces of countably compact groups

Arhangel'skii and Tkachenko, Open Problem 4.2.5, ask whether every countably compact
Hausdorff group contains a dense sequential subspace. The negative answer follows from the
Boolean group of Hrušák, van Mill, Ramos-García and Shelah (*Trans. Amer. Math. Soc.* 374,
2021, Theorem 4.1). Here the same deduction uses the Fraga–Rodrigues free Abelian group
(arXiv:2608.17317, Theorem 1.1), as formalized in the Wallace modules.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0855

open Set Filter Topology ArhangelskiiTkachenkoGroups1

/-- If convergent sequences in an infinite countably compact Hausdorff group stabilize,
then no dense subspace can be sequential. -/
theorem not_sequential_of_dense {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] [CountablyCompactSpace G] [Infinite G]
    (h : ∀ (s : ℕ → G) (x : G), Tendsto s atTop (𝓝 x) → ∀ᶠ n in atTop, s n = x)
    {D : Set G} (hd : Dense D) : ¬ SequentialSpace D := by
  intro hseq
  have hdis : IsDiscrete D := by
    refine isDiscrete_iff_discreteTopology.mpr (discreteTopology_iff_forall_isOpen.mpr ?_)
    intro U
    refine isClosed_compl_iff.mp (IsSeqClosed.isClosed ?_)
    intro s x hs hx
    obtain ⟨n, hn⟩ := (h _ _ ((continuous_subtypeVal.tendsto x).comp hx)).exists
    exact (Subtype.ext hn : s n = x) ▸ hs n
  obtain ⟨d, hd'⟩ := hd.nonempty
  obtain ⟨U, hU, he⟩ := isOpen_inter_eq_singleton_of_mem_discrete hdis hd'
  have hsub := hd.open_subset_closure_inter hU
  rw [he, closure_singleton] at hsub
  have hsingle : IsOpen ({d} : Set G) := by
    rw [← Set.Subset.antisymm hsub (he ▸ inter_subset_left)]
    exact hU
  obtain ⟨x, hx⟩ := (isCountablyCompact_univ_iff.mpr ‹CountablyCompactSpace G›)
    |>.exists_accPt_of_infinite (subset_univ univ) infinite_univ
  have ho : IsOpen ({x} : Set G) := by
    simpa using (Homeomorph.mulLeft (x * d⁻¹)).isOpenMap _ hsingle
  obtain ⟨y, hy, hne⟩ := accPt_iff_nhds.mp hx.2 _ (ho.mem_nhds rfl)
  exact hne hy.1

open Wallace Wallace.TriangularPreprocess in
/-- **TBE-OP-0855.** The Fraga–Rodrigues group has no dense sequential subspace. -/
theorem disproved : ¬ At425CountablyCompactGroupDenseSequentialSubspace := by
  obtain ⟨t, _, _, _, htg, ht2, hcc, _, hconv⟩ := continuumFreeAbelianGroup_mainTheorem_explicit
  let : TopologicalSpace (Multiplicative ContinuumFreeGroup) := t
  have := TbeOp0667.isTopologicalGroup_multiplicative t htg
  have : T2Space (Multiplicative ContinuumFreeGroup) := ht2
  have : CountablyCompactSpace (Multiplicative ContinuumFreeGroup) := hcc
  have : Infinite (Multiplicative ContinuumFreeGroup) :=
    Infinite.of_injective
      (fun z : ℤ ↦ Multiplicative.ofAdd (Finsupp.single continuumIndex_infinite.nonempty.some z))
      (Multiplicative.ofAdd.injective.comp <| Finsupp.single_injective _)
  intro hall
  obtain ⟨D, hd, hs⟩ := hall (Multiplicative ContinuumFreeGroup) ‹_› ‹_› ‹_›
  exact not_sequential_of_dense (G := Multiplicative ContinuumFreeGroup) hconv hd hs

end TopologyByExample.OpenProblems.Solutions.TbeOp0855
