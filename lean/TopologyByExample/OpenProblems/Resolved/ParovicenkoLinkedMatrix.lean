/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
import TopologyByExample.Theorems.TinyBundle047
import TopologyByExample.Theorems.TinyBundle006
import TopologyByExample.Theorems.CozeroComplements

/-!
# Independent clopen matrices on Parovičenko spaces under CH

Use the level-one entries of the linked matrix on a countable ground set.
Two different choices in one column intersect in only finitely many points.
Every finite pattern across columns occurs infinitely often. Passing to the
Stone–Čech remainder gives the required clopen matrix, which transfers to
the given compact space by Parovičenko's theorem.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ParovicenkoLinkedMatrix

open ClopenPatterns LinkedMatrix StoneCechRemainder BetaNatAndUltrafilters

private theorem repr {X : Type} [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] {U : Set X} (ho : IsOpen U) (hg : IsGδ Uᶜ) :
    ∃ f : C(X, ℝ), U = {x | f x ≠ 0} := by
  have hc : IsCozero U := by
    obtain ⟨A, he⟩ := exists_clopen_union ho hg
    rw [he, ← sUnion_range]
    refine isCozero_sUnion (countable_range _) ?_
    rintro _ ⟨n, rfl⟩
    refine ⟨_, (A n).isClopen.continuous_indicator (continuous_const (y := (1 : ℝ))), ?_⟩
    ext x
    by_cases hx : x ∈ A n <;> simp [hx]
  obtain ⟨f, hf, h⟩ := hc
  exact ⟨⟨f, hf⟩, (compl_compl U).symm.trans (congrArg compl h.symm)⟩

/-- Under CH the linked matrix yields the positive side of TBE-OP-2146. -/
public theorem matrix (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ParovicenkoSpaceHasContinuumIndependentMatrix := by
  classical
  intro X t hK hT hz hf hw hp hg
  have : PerfectSpace X := by
    rw [perfectSpace_iff_forall_not_isolated]
    intro x
    constructor
    rw [ne_eq, ← isOpen_singleton_iff_punctured_nhds]
    exact hp x
  have hweight : HasWeight X 𝔠 := by
    rw [← hw]
    obtain ⟨B, hb, he⟩ : ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = topWeight X :=
      csInf_mem (s := {κ | ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B = κ})
        ⟨_, _, isTopologicalBasis_opens, rfl⟩
    exact ⟨⟨B, hb, he.le⟩, fun D hd => csInf_le' ⟨D, hd, rfl⟩⟩
  have hsep : DisjointOpenFsigmaClosures X := by
    intro U V hu hv hgu hgv hd
    obtain ⟨f, rfl⟩ := repr hu hgu
    obtain ⟨g, rfl⟩ := repr hv hgv
    exact FSpace.out f g hd
  obtain ⟨e⟩ := (parovicenko_iff hc).mpr ⟨hweight, hsep, hg⟩
  obtain ⟨b⟩ : Nonempty (Ground ≃ ℕ) :=
    Cardinal.eq.mp ((Cardinal.mk_eq_aleph0 Ground).trans Cardinal.mk_nat.symm)
  let M (i j : Index) := b '' rowEntry j i 1
  refine ⟨Index, fun i j => e ⁻¹' basicSet (M i j), cardinal_index,
    fun i j => (isClopen_basicSet _).preimage e.continuous, ?_, ?_⟩
  · intro i j k hj
    refine (disjoint_basic_of_finite_inter (A := M i j) (B := M i k) ?_).preimage e
    have h := row_finite_excess_intersection i 1 {j, k} (by simp [hj])
    simpa [M, image_inter b.injective] using h.image b
  · intro F g
    have h := row_pattern_infinite 0 F (fun i => {g i}) (fun _ => 1) (by simp)
    have hi := h.image (f := fun z => b (0, z))
      (fun _ _ _ _ he => (Prod.mk.inj (b.injective he)).2)
    obtain ⟨p, hp⟩ := basic_nonempty_of_infinite hi
    refine ⟨e.symm p, mem_iInter₂.mpr fun i hif => ?_⟩
    rw [mem_preimage, e.apply_symm_apply]
    apply Filter.mem_of_superset (show _ ∈ p.val from hp)
    rintro _ ⟨z, hz', rfl⟩
    exact ⟨(0, z), hz' i hif _ (Finset.mem_singleton_self _), rfl⟩

end TopologyByExample.OpenProblems.Resolved.ParovicenkoLinkedMatrix
