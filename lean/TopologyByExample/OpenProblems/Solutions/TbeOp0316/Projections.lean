/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Arc
public import TopologyByExample.OpenProblems.Solutions.TbeOp0316.Subgroup

/-!
# A countable family of functions separating cosets

The Lindelöf property of the square reduces the family to a sequence. No normality
assumption on the subgroup is needed, since the coordinates need not be homomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0316

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
    [LindelofSpace (G × G)]

private theorem separate_pairs (W : ℕ → Set G) (hW : ∀ i, IsOpen (W i) ∧ 1 ∈ W i) :
    ∃ p : G → (ℕ → unitInterval), Continuous p ∧
      ∀ x y, p x = p y → x⁻¹ * y ∈ ⋂ i, W i := by
  let : LindelofSpace G := LindelofSpace.of_continuous_surjective
    (continuous_fst (Y := G) (X := G)) (fun x ↦ ⟨(x, x), rfl⟩)
  let A (f : C(G, unitInterval)) := {z : G × G | f z.1 ≠ f z.2}
  have hopen (f : C(G, unitInterval)) : IsOpen (A f) :=
    (isClosed_eq (f.continuous.comp continuous_fst) (f.continuous.comp continuous_snd)).isOpen_compl
  let R (i : ℕ) := {z : G × G | z.1⁻¹ * z.2 ∉ W i}
  have hR (i : ℕ) : IsClosed (R i) :=
    (hW i).1.isClosed_compl.preimage (continuous_fst.inv.mul continuous_snd)
  have hcov (i : ℕ) : R i ⊆ ⋃ f, A f := by
    rintro ⟨x, y⟩ hxy
    have hne : x ∉ ({y} : Set G) := by
      rintro (rfl : x = y)
      apply hxy
      simpa using (hW i).2
    obtain ⟨f, hf, h0, h1⟩ :=
      CompletelyRegularSpace.completely_regular x {y} isClosed_singleton hne
    refine mem_iUnion.mpr ⟨⟨f, hf⟩, show f x ≠ f y from ?_⟩
    rw [h0, show f y = 1 from h1 (mem_singleton y)]
    exact zero_ne_one
  choose F hF using fun i ↦ (hR i).isLindelof.indexed_countable_subcover A hopen (hcov i)
  let p (x : G) (k : ℕ) := F (Nat.unpair k).1 (Nat.unpair k).2 x
  refine ⟨p, continuous_pi fun k ↦ (F _ _).continuous, ?_⟩
  intro x y he
  apply mem_iInter.mpr
  intro i
  by_contra h
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hF i (show (x, y) ∈ R i from h))
  exact hj (by simpa [p] using congrFun he (Nat.pair i j))

/-- A continuous map to the countable cube which collapses no nondegenerate continuum. -/
theorem light_map {n : ℕ} (hdim : CoveringDimLe n G) :
    ∃ p : G → (ℕ → unitInterval), Continuous p ∧
      ∀ C : Set G, IsCompact C → IsConnected C →
        (∀ x ∈ C, ∀ y ∈ C, p x = p y) → C.Subsingleton := by
  have paths : CompactSubgroupPaths G := fun H _ _ _ ↦ exists_path H
  obtain ⟨N, W, hW, hN, hC⟩ := subgroup_without_continua hdim paths
  obtain ⟨p, hp, hsep⟩ := separate_pairs W hW
  refine ⟨p, hp, ?_⟩
  intro C hc hconn he x hx y hy
  let f (z : G) := x⁻¹ * z
  have hf : Continuous f := continuous_const.mul continuous_id
  have hs : f '' C ⊆ (N : Set G) := by
    rintro _ ⟨z, hz, rfl⟩
    exact hN (hsep x z (he x hx z hz))
  exact inv_mul_eq_one.mp (hC _ (hc.image hf) (hconn.image f hf.continuousOn)
    ⟨x, hx, inv_mul_cancel x⟩ hs (f y) ⟨y, hy, rfl⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp0316
