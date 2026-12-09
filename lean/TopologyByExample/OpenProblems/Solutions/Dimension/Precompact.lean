/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.SipachevaPair
public import TopologyByExample.OpenProblems.Definitions
public import Mathlib.GroupTheory.Index

/-!
# Precompactness of the Cantor group and of its subgroups

The Cantor group `CantorFreeBoolean` is the Boolean group of the Cantor set with the group
topology whose neighbourhood base at the identity consists of the subgroups `H_n` of the elements
whose support meets every cylinder of length `n` in an even number of points. This is
O. Sipacheva's group `B^τ(C)` (arXiv:2303.08878, Lemma 5), where the base is indexed by the finite
disjoint clopen covers of the Cantor set. Each `H_n` is the kernel of a homomorphism onto the
finite Boolean group of the `2ⁿ` cylinders, so it has finite index; a topological group with a
neighbourhood base at the identity of subgroups of finite index is precompact, and this property
passes to every subgroup. Hence the Cantor group and all its subgroups, in particular Sipacheva's
`H = supportSubgroup S₂`, are precompact (`isPrecompactGroup_supportSubgroup`).

Sipacheva does not use the word "precompact"; the observation that her base consists of subgroups
of finite index is immediate from her Lemma 5.

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025), Lemma 5.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.FreeBoolean TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension

universe u

/-- A group has a *finite-index base* if every neighbourhood of the identity contains a subgroup
of finite index. -/
def HasFiniteIndexBase (G : Type u) [Group G] [TopologicalSpace G] : Prop :=
  ∀ U ∈ 𝓝 (1 : G), ∃ H : Subgroup G, H.FiniteIndex ∧ (H : Set G) ⊆ U

/-- Finitely many left cosets of a subgroup of finite index cover the group. -/
theorem exists_finset_cover_of_finiteIndex {G : Type u} [Group G] (H : Subgroup G)
    [H.FiniteIndex] : ∃ F : Finset G, ⋃ g ∈ F, (fun x => g * x) '' (H : Set G) = univ := by
  classical
  have : Fintype (G ⧸ H) := Fintype.ofFinite _
  refine ⟨Finset.univ.image fun q : G ⧸ H => q.out, eq_univ_of_forall fun x => ?_⟩
  obtain ⟨h, hh⟩ := QuotientGroup.mk_out_eq_mul H x
  refine mem_iUnion₂.2 ⟨(x : G ⧸ H).out, Finset.mem_image_of_mem _ (Finset.mem_univ _),
    h⁻¹, inv_mem h.property, ?_⟩
  simp [hh]

/-- A topological group with a finite-index base is precompact. -/
theorem HasFiniteIndexBase.isPrecompactGroup {G : Type u} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] (h : HasFiniteIndexBase G) : IsPrecompactGroup G := by
  refine ⟨inferInstance, fun U hU h1 => ?_⟩
  obtain ⟨H, hH, hHU⟩ := h U (hU.mem_nhds h1)
  obtain ⟨F, hF⟩ := exists_finset_cover_of_finiteIndex H
  refine ⟨F, eq_univ_of_forall fun x => ?_⟩
  obtain ⟨g, hg, y, hy, rfl⟩ := mem_iUnion₂.1 (hF ▸ mem_univ x)
  exact mem_iUnion₂.2 ⟨g, hg, y, hHU hy, rfl⟩

/-- A finite-index base passes to subgroups. -/
theorem HasFiniteIndexBase.subgroup {G : Type u} [Group G] [TopologicalSpace G]
    (h : HasFiniteIndexBase G) (S : Subgroup G) : HasFiniteIndexBase S := by
  intro U hU
  rw [nhds_subtype, Filter.mem_comap] at hU
  obtain ⟨V, hV, hVU⟩ := hU
  obtain ⟨H, hH, hHV⟩ := h V (by simpa using hV)
  exact ⟨H.subgroupOf S, inferInstance, fun x hx => hVU (hHV hx)⟩

/-- The free Boolean group of a finite type is finite. -/
theorem finite_freeBoolean (Y : Type u) [Finite Y] : Finite (FreeBoolean Y) :=
  Finite.of_injective (fun g : FreeBoolean Y => (toFinsupp g : Y → ZMod 2))
    (fun _ _ h => toFinsupp_injective (DFunLike.coe_injective h))

/-- The quotient of the Cantor set by `levelSetoid n` is finite. -/
theorem finite_quotient_levelSetoid (n : ℕ) : Finite (Quotient (levelSetoid n)) :=
  Finite.of_injective (fun q : Quotient (levelSetoid n) =>
      Quotient.lift (fun (x : ℕ → Bool) (i : Fin n) => x i) (fun _ _ h => h) q)
    (fun p q h => by
      induction p using Quotient.inductionOn
      induction q using Quotient.inductionOn
      exact Quotient.sound h)

/-- The subgroup `H_n` of the Cantor group has finite index. -/
theorem finiteIndex_partitionSubgroup_levelSetoid (n : ℕ) :
    (partitionSubgroup (levelSetoid n)).FiniteIndex := by
  have := finite_quotient_levelSetoid n
  have := finite_freeBoolean (Quotient (levelSetoid n))
  rw [partitionSubgroup, ← MonoidHom.comap_bot]
  infer_instance

/-- The Cantor group has a finite-index base. -/
theorem CantorFreeBoolean.hasFiniteIndexBase : HasFiniteIndexBase CantorFreeBoolean := by
  intro U hU
  rw [CantorFreeBoolean.nhds_one_eq] at hU
  have hdir : Directed (· ≥ ·) fun n : ℕ =>
      𝓟 (partitionSubgroup (levelSetoid n) : Set (FreeBoolean (ℕ → Bool))) := by
    refine Antitone.directed_ge fun m n hmn => principal_mono.2 ?_
    refine partitionSubgroup_mono fun x y hxy => ?_
    rw [levelSetoid_rel_iff] at hxy ⊢
    exact fun i hi => hxy i (lt_of_lt_of_le hi hmn)
  obtain ⟨n, hn⟩ := (mem_iInf_of_directed hdir _).1 hU
  exact ⟨partitionSubgroup (levelSetoid n), finiteIndex_partitionSubgroup_levelSetoid n, hn⟩

/-- The Cantor group is precompact. -/
theorem CantorFreeBoolean.isPrecompactGroup : IsPrecompactGroup CantorFreeBoolean :=
  CantorFreeBoolean.hasFiniteIndexBase.isPrecompactGroup

/-- Every subgroup of the Cantor group is precompact. -/
theorem isPrecompactGroup_subgroup (S : Subgroup CantorFreeBoolean) : IsPrecompactGroup S :=
  (CantorFreeBoolean.hasFiniteIndexBase.subgroup S).isPrecompactGroup

/-- Sipacheva's group `H = supportSubgroup S₂` is precompact. -/
theorem isPrecompactGroup_supportSubgroup (S₂ : Set (ℕ → Bool)) :
    IsPrecompactGroup (supportSubgroup S₂) :=
  isPrecompactGroup_subgroup _

end TopologyByExample.Dimension
