/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0626

/-!
# TBE-OP-2268: a lattice of closed sets with a non-sober Scott topology

Problem TBE-OP-2268 (Xu and Zhao, *Some open problems on well-filtered spaces and sober spaces*,
Question 3.5) asks whether some complete lattice with enough co-primes, that is, the lattice of all
closed subsets of a topological space, has a non-sober Scott topology. We prove that it does.

Let `L` be a complete lattice with its Scott topology `ΣL`, and let `C` be the lattice of closed
subsets of `ΣL`, ordered by inclusion, with its own Scott topology. The maps `a ↦ Iic a` from `L`
to `C` and `F ↦ sSup F` from `C` to `L` are Scott continuous and the second undoes the first, so
`ΣL` is a retract of `ΣC`. If `ΣC` is sober, so is `ΣL`: the generic point of the closure of the
image of an irreducible closed set of `ΣL` is sent back to a generic point of that set
(`closure_singleton_sSup_eq`). Applied to the countable complete lattice of TBE-OP-0626, whose
Scott topology is not sober, this answers the question.

H. Miao, Q. Li and D. Zhao, *On two problems about sobriety of topological spaces*, Topology Appl.
295 (2021) 107667, answer the question (their Problem 1.2, p. 2): by their Lemma 5.1 (p. 6) every
complete lattice is a Scott retract of its lattice of Scott closed sets, through the same pair of
maps, and their Corollary 5.2 (p. 6) applies this to Isbell's complete lattice. The proof here
follows the same route with the lattice of TBE-OP-0626 in place of Isbell's, and transfers generic
points directly instead of citing the fact that a retract of a sober space is sober. The same pair
of maps is used in the proof of Theorem 4.7 in H. Miao, X. Xi, Q. Li and D. Zhao, *Not every
countable complete lattice is sober*, arXiv:2205.00250v1 (2022), for a lattice of finitely
generated lower sets. Both papers and Question 3.5 in the arXiv version of Xu and Zhao's paper were
read directly. The use of the lattice of closed sets of `ΣL` was proposed by an AI model (OpenAI's
Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
checked by a human. Not claimed as new.

## Main results

* `closure_singleton_sSup_eq`: the retraction transfers generic points.
* `TbeOp2268.proved`: the statement of the problem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2268

open TopologyByExample.OpenProblems SpmAndArxivSurveys

section Retract

variable {L : Type*} [CompleteLattice L] [TopologicalSpace L] [IsScott L univ]

/-- The closed subsets of `L`, ordered by inclusion. -/
abbrev Cl (L : Type*) [TopologicalSpace L] : Type _ := {F : Set L // IsClosed F}

/-- The principal ideal of `a`, as a closed set. -/
def iic (a : L) : Cl L := ⟨Iic a, isClosed_Iic⟩

/-- The supremum of the principal ideal of `a` is `a`. -/
lemma sSup_iic (a : L) : sSup (iic a : Cl L).val = a := csSup_Iic

/-- `a ↦ Iic a` preserves suprema of nonempty directed sets. -/
lemma scottContinuous_iic : ScottContinuous (iic (L := L)) := by
  intro d hd hdir s hs
  refine ⟨?_, fun G hG ↦ ?_⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact Iic_subset_Iic.2 (hs.1 hx)
  · have hdG : d ⊆ G.val := fun x hx ↦ hG ⟨x, hx, rfl⟩ (mem_Iic.2 le_rfl)
    have hsG : s ∈ G.val := IsScott.dirSupClosed_of_isClosed G.property hdG hd hdir hs
    exact fun y hy ↦ IsScott.isLowerSet_of_isClosed G.property (mem_Iic.1 hy) hsG

/-- `F ↦ sSup F` preserves suprema of nonempty directed sets of closed sets. -/
lemma scottContinuous_sSup : ScottContinuous (fun F : Cl L ↦ sSup F.val) := by
  intro d _ _ S hS
  refine ⟨?_, fun y hy ↦ ?_⟩
  · rintro _ ⟨F, hF, rfl⟩
    exact sSup_le_sSup (hS.1 hF)
  · have hle : S ≤ iic y := hS.2 fun F hF ↦ fun x hx ↦
      mem_Iic.2 ((le_sSup hx).trans (hy ⟨F, hF, rfl⟩))
    exact sSup_le fun x hx ↦ mem_Iic.1 (hle hx)

variable [TopologicalSpace (Cl L)] [IsScott (Cl L) univ]

/-- If `G` is a generic point of the closure of the image of a closed set `A` under `a ↦ Iic a`,
then `sSup G` is a generic point of `A`. -/
theorem closure_singleton_sSup_eq {A : Set L} (hA : IsClosed A) {G : Cl L}
    (hG : closure {G} = closure (iic '' A)) : closure {sSup G.val} = A := by
  have hf : Continuous (iic (L := L)) :=
    (IsScott.scottContinuousOn_iff_continuous (D := univ) (by simp)).1
      (scottContinuousOn_univ.2 scottContinuous_iic)
  have hg : Continuous (fun F : Cl L ↦ sSup F.val) :=
    (IsScott.scottContinuousOn_iff_continuous (D := univ) (by simp)).1
      (scottContinuousOn_univ.2 scottContinuous_sSup)
  have hGA : sSup G.val ∈ A := by
    have hmem : G ∈ closure (iic '' A) := hG ▸ subset_closure rfl
    have := map_mem_closure hg hmem (t := A) (by
      rintro _ ⟨a, ha, rfl⟩
      simpa [sSup_iic] using ha)
    exact hA.closure_eq ▸ this
  rw [IsScott.closure_singleton]
  refine Subset.antisymm (fun x hx ↦ ?_) fun a ha ↦ ?_
  · exact IsScott.isLowerSet_of_isClosed hA (mem_Iic.1 hx) hGA
  · have h1 : iic a ∈ closure {G} := hG ▸ subset_closure ⟨a, ha, rfl⟩
    rw [IsScott.closure_singleton] at h1
    exact le_sSup (mem_Iic.1 h1 (mem_Iic.2 le_rfl))

end Retract

/-- **TBE-OP-2268** holds: the lattice of closed sets of the Scott space of the countable complete
lattice of TBE-OP-0626 has a non-sober Scott topology. -/
theorem proved : SpmAndArxivSurveys.XuZhaoClosedSetLatticeNonSoberScott := by
  let t : TopologicalSpace (Cl (DedekindCut TbeOp0626.Pt)) := Topology.scott _ univ
  have : IsScott (Cl (DedekindCut TbeOp0626.Pt)) univ := ⟨rfl⟩
  refine ⟨DedekindCut TbeOp0626.Pt, inferInstance, t, fun U ↦ ?_, fun hsober ↦ ?_⟩
  · rw [IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ)]
    exact ⟨fun h ↦ ⟨fun x hx y hxy ↦ h.1 hxy hx,
        fun D hD hdir s hs hsU ↦ h.2 trivial hD hdir hs hsU⟩,
      fun h ↦ ⟨fun x y hxy hx ↦ h.1 x hx y hxy,
        fun D _ hD hdir s hs hsU ↦ h.2 D hD hdir s hs hsU⟩⟩
  · obtain ⟨G, hG, -⟩ := hsober _ isClosed_closure
      ((TbeOp0626.isIrreducible_A.image _ (by
        exact ((IsScott.scottContinuousOn_iff_continuous (D := univ) (by simp)).1
          (scottContinuousOn_univ.2 scottContinuous_iic)).continuousOn)).closure)
    exact TbeOp0626.not_closure_singleton_eq_A _
      (closure_singleton_sSup_eq TbeOp0626.isClosed_A hG)

end TopologyByExample.OpenProblems.Solutions.TbeOp2268
