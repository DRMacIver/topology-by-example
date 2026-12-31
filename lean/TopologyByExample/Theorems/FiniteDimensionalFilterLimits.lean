/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapeExpand
import TopologyByExample.Theorems.SparseTwin083

/-!
# Compact sets of limits in finite dimension

In a finite-dimensional space the closures of the limits of a nontrivial filter
have a finite maximal disjoint subfamily. If point closures are compact, the
entire set of limits is therefore compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.TailDimension

variable {X : Type*} [TopologicalSpace X] [h : FiniteDimensionalSpace X]

/-- A disjoint family of point closures at limits of one proper filter is finite. -/
theorem disjoint_finite {F : Filter X} [F.NeBot] {M : Set (Set X)}
    (hm : ∀ A ∈ M, ∃ x, F ≤ 𝓝 x ∧ A = closure ({x} : Set X))
    (hd : M.PairwiseDisjoint id) : M.Finite := by
  classical
  by_contra hi
  obtain ⟨d, hdim⟩ := h.out
  let e := Set.Infinite.natEmbedding M hi
  let A (i : Fin (d + 2)) := (e i.val).val
  have ha (i) : A i ∈ M := (e _).property
  have hc (i) : IsClosed (A i) := by
    obtain ⟨x, -, hx⟩ := hm _ (ha i)
    rw [hx]
    exact isClosed_closure
  have hj : Function.Injective A :=
    Subtype.val_injective.comp (e.injective.comp Fin.val_injective)
  obtain ⟨U, hu, hs, he⟩ := Escape.expand hdim A hc
    (fun i j hij ↦ hd (ha i) (ha j) (hj.ne hij))
  have hU (i) : U i ∈ F := by
    obtain ⟨x, hx, heq⟩ := hm _ (ha i)
    apply hx
    apply (hu i).mem_nhds
    apply hs i
    rw [heq]
    exact subset_closure rfl
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (iInter_mem.mpr hU)
  exact he x (mem_iInter.mp hx)

/-- In finite dimension the limits of a proper filter form a compact set
if every point has compact closure. -/
theorem compact_limits (hp : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (F : Filter X) [F.NeBot] : IsCompact {x : X | F ≤ 𝓝 x} := by
  let C := {A : Set X | ∃ x, F ≤ 𝓝 x ∧ A = closure ({x} : Set X)}
  obtain ⟨M, hM, hd, hm⟩ := exists_maximal_disjoint_subfamily C
  have hfin := disjoint_finite (F := F) (fun _ ha ↦ hM ha) hd
  have hk : IsCompact (⋃₀ M) := by
    apply hfin.isCompact_sUnion
    intro A ha
    obtain ⟨x, -, rfl⟩ := hM ha
    exact hp x
  have hl : ⋃₀ M ⊆ {x : X | F ≤ 𝓝 x} := by
    rintro y ⟨A, ha, hy⟩
    obtain ⟨x, hx, rfl⟩ := hM ha
    exact hx.trans (specializes_iff_mem_closure.mpr hy)
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho (hl.trans hc)
  refine ⟨s, fun x hx ↦ ?_⟩
  by_contra hn
  have hd' (A) (ha : A ∈ M) : Disjoint (closure ({x} : Set X)) A := by
    refine disjoint_left.mpr fun y hy hyA ↦ hn ?_
    exact (specializes_iff_mem_closure.mpr hy).mem_open
      (isOpen_biUnion fun i _ ↦ ho i) (hs (mem_sUnion.mpr ⟨A, ha, hyA⟩))
  exact hn (hs (mem_sUnion.mpr ⟨_, hm _ ⟨x, hx, rfl⟩ hd', subset_closure rfl⟩))

/-- In a finite-dimensional T₁ space a nontrivial filter has only finitely many limits. -/
theorem finite_limits [T1Space X] (F : Filter X) [F.NeBot] :
    {x : X | F ≤ 𝓝 x}.Finite := by
  let L := {x : X | F ≤ 𝓝 x}
  let M : Set (Set X) := singleton '' L
  have hm : ∀ A ∈ M, ∃ x, F ≤ 𝓝 x ∧ A = closure ({x} : Set X) := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, hx, closure_singleton.symm⟩
  have hd : M.PairwiseDisjoint id := by
    rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ hne
    exact disjoint_singleton.mpr fun hxy ↦ hne (congrArg singleton hxy)
  exact (disjoint_finite hm hd).of_finite_image singleton_injective.injOn

end TopologyByExample.TailDimension
