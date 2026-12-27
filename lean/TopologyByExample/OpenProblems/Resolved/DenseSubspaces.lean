/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.CpExtraDensity
import TopologyByExample.Theorems.WeaklyLindelof
import TopologyByExample.Cardinals.Operators

/-!
# Hereditary covering properties of `C_p(X)` which imply the hereditary Lindelöf property

If every dense subspace of a space `E` is Lindelöf, then every subspace `Z` of `E` is Lindelöf,
since `Z` is closed in the dense subspace consisting of `Z` and the complement of its closure.
For a Tychonoff space `X` every dense subspace of `C_p(X)` satisfies the countable chain
condition, because `C_p(X)` is dense in a power of the real line. A para-Lindelöf or screenable
space with the countable chain condition is Lindelöf. So `C_p(X)` is hereditarily Lindelöf if
all its subspaces are para-Lindelöf, or if all of them are screenable.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CpDenseSubspaces

open TkachukCpOpenProblems Cardinals

/-- Disjoint families of nonempty open sets are countable. -/
private abbrev Ccc (E : Type) [TopologicalSpace E] : Prop :=
  ∀ S : Set (Set E), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem hereditarilyLindelof_of_dense {E : Type} [TopologicalSpace E]
    (h : ∀ Y : Set E, Dense Y → LindelofSpace Y) : HereditarilyLindelofSpace E := by
  refine ⟨fun Z _ ↦ ?_⟩
  have hd : Dense (Z ∪ (closure Z)ᶜ) := by
    rw [dense_iff_closure_eq, closure_union]
    exact eq_univ_of_subset (union_subset_union_right _ subset_closure) (union_compl_self _)
  have hZ : (Z ∪ (closure Z)ᶜ) ∩ closure Z = Z := by
    rw [union_inter_distrib_right, compl_inter_self, union_empty,
      inter_eq_left.2 subset_closure]
  rw [← hZ]
  exact (isLindelof_iff_lindelofSpace.2 (h _ hd)).inter_right isClosed_closure

private theorem ccc_cp (X : Type) [TopologicalSpace X] [T35Space X] : Ccc (CpSpace X) := by
  have hcont : Continuous fun f : PointwiseFunctionSpace X ℝ ↦
      (⟨f.toContinuousMap, f.toContinuousMap.continuous⟩ : CpSpace X) :=
    PointwiseFunctionSpace.isEmbedding_toFun.continuous.subtype_mk _
  refine ccc_of_continuous_denseRange hcont (Function.Surjective.denseRange fun f ↦
    ⟨⟨⟨f.val, f.property⟩⟩, rfl⟩) ?_
  exact PointwiseFunctionSpace.countableChainCondition inferInstance inferInstance inferInstance
    inferInstance

private theorem ccc_dense {X : Type} [TopologicalSpace X] [T35Space X] {Y : Set (CpSpace X)}
    (hY : Dense Y) : Ccc Y :=
  cellularity_eq_aleph0_iff.1
    ((cellularity_dense_subtype hY).trans (cellularity_eq_aleph0_iff.2 (ccc_cp X)))

/-- An open cover with a countable refinement of the whole space has a countable subcover. -/
private theorem lindelof_of_refinement {E : Type} [TopologicalSpace E]
    (h : ∀ 𝒰 : Set (Set E), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ 𝒱 : Set (Set E), 𝒱.Countable ∧ (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, V ⊆ U) ∧ ⋃₀ 𝒱 = univ) :
    LindelofSpace E := by
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_⟩
  obtain ⟨𝒱, h𝒱c, h𝒱, hcov'⟩ := h (range U) (by rintro _ ⟨i, rfl⟩; exact hU i)
    (by rw [sUnion_range]; exact univ_subset_iff.1 hcov)
  have h𝒱 : ∀ V : 𝒱, ∃ i, V.val ⊆ U i := fun V ↦ by
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := h𝒱 V.val V.property
    exact ⟨i, hi⟩
  choose i hi using h𝒱
  have := h𝒱c.to_subtype
  refine ⟨range i, countable_range i, fun x _ ↦ ?_⟩
  obtain ⟨V, hV, hx⟩ := hcov'.symm ▸ mem_univ x
  exact mem_iUnion₂.2 ⟨_, ⟨⟨V, hV⟩, rfl⟩, hi _ hx⟩

private theorem lindelof_of_paraLindelof {E : Type} [TopologicalSpace E] (hc : Ccc E)
    (h : IsParaLindelof E) : LindelofSpace E := by
  refine lindelof_of_refinement fun 𝒰 h𝒰 hcov ↦ ?_
  obtain ⟨ι, V, hVl, hV, hVcov⟩ := h 𝒰 h𝒰 hcov
  choose W hW hxW hWc using hVl
  have := WeaklyLindelofSpace.of_ccc hc
  obtain ⟨𝒞, h𝒞, h𝒞c, h𝒞d⟩ := this.out (range W) (by rintro _ ⟨x, rfl⟩; exact hW x)
    (eq_univ_of_forall fun x ↦ ⟨_, ⟨x, rfl⟩, hxW x⟩)
  have hJ : {i | (V i).Nonempty}.Countable := by
    refine (h𝒞c.biUnion (t := fun C _ ↦ {i | (C ∩ V i).Nonempty}) fun C hC ↦ ?_).mono
      fun i hi ↦ ?_
    · obtain ⟨x, rfl⟩ := h𝒞 hC
      exact hWc x
    · obtain ⟨x, hx, C, hC, hxC⟩ := h𝒞d.inter_open_nonempty _ (hV i).1 hi
      exact mem_iUnion₂.2 ⟨C, hC, x, hxC, hx⟩
  refine ⟨V '' {i | (V i).Nonempty}, hJ.image V, ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · rintro _ ⟨i, -, rfl⟩
    exact (hV i).2
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hVcov.symm ▸ mem_univ x)
    exact ⟨V i, ⟨i, ⟨x, hi⟩, rfl⟩, hi⟩

private theorem lindelof_of_screenable {E : Type} [TopologicalSpace E] (hc : Ccc E)
    (h : IsScreenable E) : LindelofSpace E := by
  refine lindelof_of_refinement fun 𝒰 h𝒰 hcov ↦ ?_
  obtain ⟨𝒱, h𝒱, h𝒱cov⟩ := h 𝒰 h𝒰 hcov
  refine ⟨⋃ n, {V ∈ 𝒱 n | V.Nonempty}, countable_iUnion fun n ↦ hc _
    (fun V hV ↦ ⟨((h𝒱 n).1 V hV.1).1, hV.2⟩) ((h𝒱 n).2.subset (sep_subset _ _)), ?_,
    eq_univ_of_forall fun x ↦ ?_⟩
  · intro V hV
    obtain ⟨n, hn⟩ := mem_iUnion.1 hV
    exact ((h𝒱 n).1 V hn.1).2
  · obtain ⟨n, V, hV, hx⟩ := mem_iUnion.1 (h𝒱cov.symm ▸ mem_univ x)
    exact ⟨V, mem_iUnion.2 ⟨n, hV, ⟨x, hx⟩⟩, hx⟩

/-- **TBE-OP-2756**: a hereditarily para-Lindelöf `C_p(X)` is hereditarily Lindelöf. -/
theorem op2756 : CpHereditarilyParaLindelofImpliesHereditarilyLindelof := fun _ _ _ h ↦
  hereditarilyLindelof_of_dense fun Y hY ↦ lindelof_of_paraLindelof (ccc_dense hY) (h Y)

/-- **TBE-OP-3524**: a hereditarily para-Lindelöf `C_p(X)` is hereditarily Lindelöf, for
compact `X`. -/
theorem op3524 : CompactCpHereditarilyParaLindelofImpliesHereditarilyLindelof :=
  fun X _ hX _ _ h ↦ op2756 X hX h

/-- **TBE-OP-2757**: a hereditarily screenable `C_p(X)` is hereditarily Lindelöf. -/
theorem op2757 : CpHereditarilyScreenableImpliesHereditarilyLindelof := fun _ _ _ h ↦
  hereditarilyLindelof_of_dense fun Y hY ↦ lindelof_of_screenable (ccc_dense hY) (h Y)

end TopologyByExample.OpenProblems.Resolved.CpDenseSubspaces

end
