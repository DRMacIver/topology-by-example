/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiBranchMap
import Mathlib.Topology.Baire.Lemmas

/-!
# Strong selection for the compactified Ψ-space of all binary branches

Strong selection follows from the branch map. Strict selection fails
by a Baire argument with antichains of finite strings.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.PsiPartitions.FullTree

open Ellentuck PsiSpace

/-- The coded family of all infinite branches. -/
abbrev tree := branches (univ : Set Bits)

/-- The points of the corresponding Ψ-space. -/
abbrev Ground := tree.Space

/-- The label of an infinite branch in the family of traces. -/
def tip (x : Bits) : range tree.trace := ⟨range (prefixCode x), ⟨⟨x, trivial⟩, rfl⟩⟩

/-- The one-point compactification of the full binary branch space is strongly Fréchet. -/
theorem compact_stronglyFrechet : StronglyFrechetUrysohn (OnePoint Ground) :=
  branches.compact_strong univ

private def extend (n k : ℕ) : Bits := fun i ↦
  if i < (repr n).2 then (repr n).1 i else decide (i = (repr n).2 + k)

private def node (n k : ℕ) : ℕ := prefixCode (extend n k) ((repr n).2 + k + 1)

private theorem node_injective (n : ℕ) : Injective (node n) :=
  fun _ _ h ↦ Nat.add_left_cancel (Nat.succ.inj (prefixCode_length h))

private theorem nodes_in_branch {x : Bits} {n i j : ℕ}
    (hi : node n i ∈ range (prefixCode x)) (hj : node n j ∈ range (prefixCode x)) : i ≤ j := by
  by_contra! h
  obtain ⟨_, he⟩ := hi
  obtain ⟨_, he'⟩ := hj
  have hm : (repr n).2 + j < (repr n).2 + i + 1 :=
    Nat.lt_succ_of_le (Nat.add_le_add_left h.le _)
  have eq := (prefixCode_agree he.symm hm).trans
    (prefixCode_agree he'.symm (Nat.lt_succ_self _)).symm
  simp [extend, h.ne] at eq

private def row (n : ℕ) : Set Ground := nat '' range (node n)

private theorem closed_row (n : ℕ) : IsClosed (row n) := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff.mpr fun A _ ↦ ?_
  obtain ⟨x, hx⟩ := A.property
  apply Set.Subsingleton.finite
  have aux (k : ℕ) (hk : k ∈ A.val \ nat ⁻¹' (row n)ᶜ) :
      k ∈ range (prefixCode x.val) ∧ k ∈ range (node n) := by
    refine ⟨show k ∈ tree.trace x from hx.symm ▸ hk.1, ?_⟩
    obtain ⟨l, hl, h⟩ := not_not.mp hk.2
    exact nat.inj h ▸ hl
  intro a ha b hb
  obtain ⟨hi, i, rfl⟩ := aux a ha
  obtain ⟨hj, j, rfl⟩ := aux b hb
  exact congrArg (node n) (le_antisymm (nodes_in_branch hi hj) (nodes_in_branch hj hi))

private theorem infty_mem_closure_row (n : ℕ) :
    OnePoint.infty ∈ closure (OnePoint.some '' row n) := by
  rw [mem_closure_iff_nhds]
  intro U hu
  obtain ⟨K, hK, hKU⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp hu
  have hn : ¬ row n ⊆ K := by
    intro h
    have hc := hK.2.of_isClosed_subset (closed_row n) h
    have hd : IsDiscrete (row n) := by
      refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
      rintro _ ⟨a, ha, rfl⟩
      exact ⟨_, isOpen_singleton_nat a, inter_eq_self_of_subset_left
        (singleton_subset_iff.mpr (mem_image_of_mem _ ha))⟩
    exact infinite_range_of_injective (node_injective n)
      (Finite.of_finite_image (hc.finite hd) (fun _ _ _ _ h ↦ nat.inj h))
  obtain ⟨p, hp, hpk⟩ := not_subset.mp hn
  exact ⟨_, hKU (Or.inl ⟨p, hpk, rfl⟩), mem_image_of_mem _ hp⟩

private theorem branch_of_selection (b : ℕ → ℕ) :
    ∃ x : Bits, ∀ k, ∃ n ≥ k, node n (b n) ∈ range (prefixCode x) := by
  let C (n : ℕ) := PiNat.cylinder (extend n (b n)) ((repr n).2 + b n + 1)
  let U (k : ℕ) := ⋃ n ≥ k, C n
  have ho (k : ℕ) : IsOpen (U k) :=
    isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ PiNat.isOpen_cylinder (fun _ ↦ Bool) _ _
  have hd (k : ℕ) : Dense (U k) := by
    intro x
    rw [mem_closure_iff]
    intro V hv hx
    obtain ⟨_, ⟨z, m, rfl⟩, hm, hs⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hx hv
    rw [← PiNat.mem_cylinder_iff_eq.mp hm] at hs
    have ht : Tendsto (prefixCode x) atTop atTop := by
      rw [← Nat.cofinite_eq_atTop]
      exact (prefixCode_injective x).tendsto_cofinite
    obtain ⟨l, hl, hk⟩ := ((eventually_ge_atTop m).and (ht.eventually
      (eventually_ge_atTop k))).exists
    let n := prefixCode x l
    refine ⟨extend n (b n), hs (PiNat.mem_cylinder_iff.mpr fun i hi ↦ ?_),
      mem_iUnion₂.mpr ⟨n, hk, PiNat.self_mem_cylinder _ _⟩⟩
    have hil : i < (repr n).2 := by rw [repr_length x l]; exact hi.trans_le hl
    rw [extend, ite_eq_left hil]
    exact prefixCode_agree (repr_code x l) hil
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat ho hd).nonempty
  refine ⟨x, fun k ↦ ?_⟩
  obtain ⟨n, hn, hc⟩ := mem_iUnion₂.mp (mem_iInter.mp hx k)
  refine ⟨n, hn, (repr n).2 + b n + 1, ?_⟩
  unfold node prefixCode bitPrefix
  congr 2
  exact funext fun i ↦ PiNat.mem_cylinder_iff.mp hc i i.isLt

/-- No strict selection is possible for the antichains above all finite strings. -/
theorem compact_not_strictlyFrechet : ¬ StrictlyFrechetUrysohn (OnePoint Ground) := by
  intro h
  have : T2Space Ground := tree.t2Space
  obtain ⟨a, ha, ht⟩ := h (fun n ↦ OnePoint.some '' row n) _ infty_mem_closure_row
  have aux (n : ℕ) : ∃ k, OnePoint.some (nat (node n k)) = a n := by
    obtain ⟨_, ⟨_, ⟨k, rfl⟩, rfl⟩, he⟩ := ha n
    exact ⟨k, he⟩
  choose b hb using aux
  obtain ⟨x, hx⟩ := branch_of_selection b
  have hc := isCompact_basic (tip x) ∅
  have ho := OnePoint.isOpen_compl_image_coe.mpr ⟨hc.isClosed, hc⟩
  obtain ⟨k, hk⟩ := eventually_atTop.1 (ht.eventually
    (ho.eventually_mem OnePoint.infty_notMem_image_coe))
  obtain ⟨n, hn, hm⟩ := hx k
  exact hk n hn ⟨_, inl_mem_basic_iff.mpr ⟨hm, Finset.notMem_empty _⟩, hb n⟩

end TopologyByExample.PsiPartitions.FullTree
