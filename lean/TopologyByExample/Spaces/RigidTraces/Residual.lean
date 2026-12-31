/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidTraces.Swap
public import TopologyByExample.Spaces.RigidTraces.Full
import Mathlib.Data.Nat.Pairing

/-!
# Many incompatible strongly Choquet subspaces sharing one dense set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

open BooleanLuzin
open Cardinal hiding univ

/-- The residual set of branches taking the value zero infinitely often. -/
def frequentZeros := {x : Branch | ∀ n, ∃ m ≥ n, x m = 0}

theorem residual_zeros : frequentZeros ∈ residual Branch := by
  let D (n : ℕ) := {x : Branch | ∃ m ≥ n, x m = 0}
  have h (n) : D n ∈ residual Branch := by
    refine residual_of_dense_open ?_ (dense_iff_inter_open.mpr ?_)
    · refine isOpen_iff_forall_mem_open.mpr ?_
      rintro x ⟨m, hm, hx⟩
      exact ⟨cyl x (m + 1),
        fun y hy ↦ ⟨m, hm, (PiNat.mem_cylinder_iff.mp hy m m.lt_succ_self).trans hx⟩,
        (clopen_cyl _ _).2, self_mem_cyl _ _⟩
    rintro U ho ⟨x, hx⟩
    obtain ⟨k, hk⟩ := cyl_basis (ho.mem_nhds hx)
    exact ⟨update x (n + k) 0, hk (cyl_anti x (Nat.le_add_left k n)
      (PiNat.update_mem_cylinder x _ _)), n + k, Nat.le_add_right _ _, update_self _ _ _⟩
  exact mem_of_superset (countable_iInter_mem.mpr h) fun _ hx ↦ mem_iInter.mp hx

theorem gdelta_zeros : IsGδ frequentZeros := by
  have h (n : ℕ) : IsOpen {x : Branch | ∃ m ≥ n, x m = 0} := by
    have he : {x : Branch | ∃ m ≥ n, x m = 0} =
        ⋃ m, ⋃ (_ : m ≥ n), (fun x : Branch ↦ x m) ⁻¹' {0} := by
      ext x
      simp only [mem_ofPred_eq, mem_iUnion, mem_preimage, mem_singleton_iff, exists_prop]
    rw [he]
    exact isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦
      (isOpen_discrete _).preimage (continuous_apply m)
  have he : frequentZeros = ⋂ n, {x : Branch | ∃ m ≥ n, x m = 0} := by
    ext x
    simp only [frequentZeros, mem_iInter, mem_ofPred_eq]
  rw [he]
  exact .iInter_of_isOpen h

/-- A branch repeating each entry infinitely often, shifted to positive values. -/
def repeated (x : Branch) : Branch := fun n ↦ x n.unpair.1 + 1

private theorem repeated_injective : Injective (label ∘ repeated) := by
  intro x y h
  have he : repeated x =ᶠ[atTop] repeated y := Quotient.exact h
  obtain ⟨n, hn⟩ := eventually_atTop.mp he
  funext i
  simpa [repeated] using hn (Nat.pair i n) (Nat.right_le_pair i n)

private theorem disjoint_zeros (x : Branch) :
    Disjoint frequentZeros (fibre (label (repeated x))) := by
  apply disjoint_left.mpr
  intro y hy hm
  have he : y =ᶠ[atTop] repeated x := Quotient.exact hm
  obtain ⟨n, hn⟩ := eventually_atTop.mp he
  obtain ⟨m, hmn, hz⟩ := hy n
  exact Nat.succ_ne_zero _ ((hn m hmn).symm.trans hz)

/-- Add the eventual equality classes indexed by an arbitrary set
of branches to the fixed residual set. -/
def enlarged (A : Set Branch) := frequentZeros ∪ ⋃ x ∈ A, fibre (label (repeated x))

theorem enlarged_residual (A : Set Branch) : enlarged A ∈ residual Branch :=
  mem_of_superset residual_zeros subset_union_left

theorem enlarged_dense (A : Set Branch) : Dense (enlarged A) :=
  dense_of_mem_residual (enlarged_residual A)

private theorem unique_membership {y x : Branch} (hy : y ∈ fibre (label (repeated x)))
    {A : Set Branch} : y ∈ enlarged A ↔ x ∈ A := by
  constructor
  · intro h
    obtain ⟨z, hz, hy'⟩ := mem_iUnion₂.mp
      (h.resolve_left fun h' ↦ disjoint_left.mp (disjoint_zeros x) h' hy)
    have hx : x = z :=
      repeated_injective ((show label y = label (repeated x) from hy).symm.trans hy')
    exact hx.symm ▸ hz
  exact fun h ↦ .inr (mem_iUnion₂.mpr ⟨x, h, hy⟩)

theorem differences_dense : Pairwise fun A B ↦ Dense (difference (enlarged A) (enlarged B)) := by
  intro A B h
  obtain ⟨x, hx⟩ := not_forall.mp (fun h' ↦ h (Set.ext h'))
  exact (dense_fibre (label (repeated x))).mono fun _ hy he ↦ hx
    ((unique_membership hy).symm.trans (he.trans (unique_membership hy)))

theorem enlarged_strong (A : Set Branch) : StronglyChoquetSpace (Lift (enlarged A)) :=
  (strong_space control _).mpr (IsMeagre.mono (s := (enlarged A)ᶜ) (fun _ h ↦ h.2) (by
    simpa only [IsMeagre, compl_compl] using enlarged_residual A))

theorem enlarged_total_rigid : RigidSpace (Σ A : Set Branch, Lift (enlarged A)) :=
  (sum_criterion enlarged_dense).mpr differences_dense

/-- The index set has the maximum cardinality possible for a family of
distinct subspaces of the full refinement. -/
theorem family_card : #(Set Branch) = 2 ^ 𝔠 := by rw [mk_set, mk_branch]

end TopologyByExample.RigidTraces
