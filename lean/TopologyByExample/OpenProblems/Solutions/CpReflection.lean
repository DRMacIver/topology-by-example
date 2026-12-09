/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Definitions
import Mathlib.Data.Fintype.EquivFin

/-!
# Lindelöf function spaces from countable approximations of finite tuples

Refine an open cover of the function space to cylinders defined by finitely many
point evaluations. For each arity use a countable basis of the corresponding real
power to organize the cylinders. A common continuous self-map approximating the
defining tuples by countable subfamilies then gives a countable subcover.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Function Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.CpReflection

private abbrev R (n : ℕ) := Fin (n + 1) → ℝ

private theorem exists_basis (n : ℕ) :
    ∃ B : ℕ → Set (R n), (∀ j, IsOpen (B j)) ∧ IsTopologicalBasis (range B) := by
  have h := isBasis_countableBasis (R n)
  obtain ⟨U, hU, -, -⟩ := h.exists_subset_of_mem_open (mem_univ (0 : R n)) isOpen_univ
  obtain ⟨B, he⟩ := (countable_countableBasis (R n)).exists_eq_range ⟨U, hU⟩
  exact ⟨B, fun j => h.isOpen (he ▸ mem_range_self j), he ▸ h⟩

private theorem cp_cylinder {X : Type*} [TopologicalSpace X] [Nonempty X]
    (B : (n j : ℕ) → Set (R n)) (hb : ∀ n, IsTopologicalBasis (range (B n)))
    {U : Set (CpSpace X)} (hU : IsOpen U) {f : CpSpace X} (hf : f ∈ U) :
    ∃ (n j : ℕ) (p : Fin (n + 1) → X), f.val ∘ p ∈ B n j ∧
      ∀ g : CpSpace X, g.val ∘ p ∈ B n j → g ∈ U := by
  classical
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨s, W, hW, hs⟩ := isOpen_pi_iff.mp hV f.val hf
  let n := Fintype.card s
  let e := Fintype.equivFin s
  let p : Fin (n + 1) → X := Fin.cons (Classical.arbitrary X) (fun i => (e.symm i).val)
  let O : Set (R n) := ⋂ i : Fin n, (fun z : R n => z i.succ) ⁻¹' W (e.symm i).val
  have hO : IsOpen O := isOpen_iInter_of_finite fun i => ((hW _ (e.symm i).property).1).preimage
    (continuous_apply i.succ)
  have hp : f.val ∘ p ∈ O := mem_iInter.mpr fun i => by
    simpa [p, comp_def] using (hW _ (e.symm i).property).2
  obtain ⟨b, ⟨j, rfl⟩, hj, hbo⟩ := (hb n).exists_subset_of_mem_open hp hO
  refine ⟨n, j, p, hj, fun g hg => hs ?_⟩
  intro x hx
  have h := mem_iInter.mp (hbo hg) (e ⟨x, hx⟩)
  simpa [p, comp_def] using h

/-- If a continuous map can send each member of countably many families of finite tuples
into the closure of a countable subfamily, then the pointwise function space is Lindelöf. -/
theorem lindelof {X : Type*} [TopologicalSpace X] [Nonempty X]
    (H : ∀ F : (n j : ℕ) → Set (Fin (n + 1) → X),
      ∃ r : X → X, Continuous r ∧
        ∃ E : (n j : ℕ) → Set (Fin (n + 1) → X), ∀ n j,
          (E n j).Countable ∧ E n j ⊆ F n j ∧ ∀ p ∈ F n j, r ∘ p ∈ closure (E n j)) :
    LindelofSpace (CpSpace X) := by
  classical
  choose B hBo hB using exists_basis
  refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
  intro ι U hU hcov
  let F (n j : ℕ) : Set (Fin (n + 1) → X) :=
    {p | ∃ i, ∀ f : CpSpace X, f.val ∘ p ∈ B n j → f ∈ U i}
  obtain ⟨r, hr, E, hE⟩ := H F
  choose i hi using fun n j (p : E n j) => (hE n j).2.1 p.property
  let A : Set ι := ⋃ n, ⋃ j, range (i n j)
  have hA : A.Countable := by
    apply countable_iUnion
    intro n
    apply countable_iUnion
    intro j
    have : Countable (E n j) := (hE n j).1.to_subtype
    exact countable_range _
  refine ⟨A, hA, ?_⟩
  intro f _
  let g : CpSpace X := ⟨f.val ∘ r, f.property.comp hr⟩
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hcov (mem_univ g))
  obtain ⟨n, j, p, hp, hpc⟩ := cp_cylinder B hB (hU a) ha
  have hpr := (hE n j).2.2 p ⟨a, hpc⟩
  let W := (fun q : Fin (n + 1) → X => f.val ∘ q) ⁻¹' B n j
  have hWo : IsOpen W := (hBo n j).preimage (continuous_pi fun k =>
    f.property.comp (continuous_apply k))
  obtain ⟨q, hq, hqE⟩ := mem_closure_iff.mp hpr W hWo hp
  let z : E n j := ⟨q, hqE⟩
  exact mem_iUnion₂.mpr ⟨i n j z, mem_iUnion.mpr ⟨n, mem_iUnion.mpr
    ⟨j, mem_range_self z⟩⟩, hi n j z f hq⟩

end TopologyByExample.OpenProblems.Solutions.CpReflection
