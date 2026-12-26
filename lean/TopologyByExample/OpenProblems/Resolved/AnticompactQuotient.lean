/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Theorems.SparseTwin008
import TopologyByExample.Theorems.TinyBundle019

/-!
# Clopen separation in fully normal anticompact spaces

Collapse a closed set to a point. The quotient remains fully normal and
anticompact. For the last assertion, a compact subset of the quotient lifts,
away from the collapsed point, to a set with compact closure. Indeed, choose
one point from this set in each member of a locally finite refinement which
meets it. The images of the chosen points form a locally finite family meeting
a compact set, so there are only finitely many choices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved

open FrontierMined

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem locallyFinite_image [T1Space X] {f : X → Y} (hf : IsClosedMap f)
    {S : Set X} (hi : InjOn f S) {ι : Type} {x : ι → X} (hx : ∀ i, x i ∈ S)
    (hl : LocallyFinite fun i ↦ ({x i} : Set X)) :
    LocallyFinite fun i ↦ ({f (x i)} : Set Y) := by
  intro y
  let C : Set X := ⋃ i : {i // f (x i) ≠ y}, {x i.val}
  have hc : IsClosed C :=
    (hl.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_singleton
  have hy : y ∉ f '' C := by
    rintro ⟨z, hz, rfl⟩
    obtain ⟨i, hzi⟩ := mem_iUnion.mp hz
    exact i.prop (congrArg f (mem_singleton_iff.mp hzi).symm)
  refine ⟨(f '' C)ᶜ, (hf _ hc).isOpen_compl.mem_nhds hy, ?_⟩
  have hfin : {i | f (x i) = y}.Finite := by
    rcases {i | f (x i) = y}.eq_empty_or_nonempty with h | ⟨j, hj⟩
    · rw [h]
      exact finite_empty
    · change f (x j) = y at hj
      exact (hl.point_finite (x j)).subset fun i h ↦ hi (hx j) (hx i) (hj.trans (Eq.symm h))
  apply hfin.subset
  rintro i ⟨_, rfl, h⟩
  by_contra hne
  exact h (mem_image_of_mem f (mem_iUnion.mpr ⟨⟨i, hne⟩, rfl⟩))

private theorem compact_closure_of_closedMap [T1Space X] [ParacompactSpace X] {f : X → Y}
    (hf : IsClosedMap f) {S : Set X} (hi : InjOn f S) {K : Set Y} (hk : IsCompact K)
    (hsub : MapsTo f S K) : IsCompact (closure S) := by
  classical
  refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
  obtain ⟨V, hv, hcov, hlf, hsub'⟩ := precise_refinement_set isClosed_closure U ho hc
  let I := {i | (V i ∩ S).Nonempty}
  choose x hx using fun i : I ↦ i.property
  have hl : LocallyFinite fun i : I ↦ ({x i} : Set X) :=
    (hlf.comp_injective Subtype.val_injective).subset fun i ↦ singleton_subset_iff.mpr (hx i).1
  have hfin := (locallyFinite_image hf hi (fun i ↦ (hx i).2) hl).finite_nonempty_inter_compact hk
  have hI : I.Finite := finite_coe_iff.mp (finite_univ_iff.mp
    (hfin.subset fun i _ ↦ ⟨_, rfl, hsub (hx i).2⟩))
  refine ⟨hI.toFinset, fun z hz ↦ ?_⟩
  obtain ⟨i, hzi⟩ := mem_iUnion.mp (hcov hz)
  exact mem_iUnion₂.mpr ⟨i, hI.mem_toFinset.mpr (mem_closure_iff.mp hz _ (hv i) hzi),
    hsub' i hzi⟩

private theorem anticompact_collapse [T1Space X] [ParacompactSpace X] [AnticompactSpace X]
    {A : Set X} (ha : IsClosed A) {a : X} (hm : a ∈ A) : AnticompactSpace (Collapse A) := by
  refine ⟨fun K hk ↦ ?_⟩
  let S := Collapse.mk A ⁻¹' K \ A
  have hi : InjOn (Collapse.mk A) S :=
    fun _ hx _ _ h ↦ Collapse.eq_of_mk_eq_mk_of_notMem h hx.2
  have hc := compact_closure_of_closedMap (Collapse.isClosedMap_mk ha) hi hk fun _ hx ↦ hx.1
  have hfin := AnticompactSpace.finite_of_isCompact _ hc
  apply ((hfin.image (Collapse.mk A)).insert (Collapse.mk A a)).subset
  intro y hy
  obtain ⟨x, rfl⟩ := Collapse.surjective_mk y
  by_cases h : x ∈ A
  · exact Or.inl (Collapse.mk_eq_mk_of_mem h hm)
  · exact Or.inr (mem_image_of_mem _ (subset_closure ⟨hy, h⟩))

/-- There is a fully normal anticompact space which is not zero-dimensional if and only if there
is one which is not totally separated. -/
public theorem op9178_iff_op9177 : Curated100Frontier9178 ↔ Curated100Frontier9177 := by
  constructor
  · rintro ⟨X, t, hac, ⟨hfn, ht⟩, hn⟩
    have : ParacompactSpace X := FullyT4Space.paracompactSpace
    by_contra h
    apply hn
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hu ↦ IsClopen.isOpen hu)
      fun x U hx ho ↦ ?_
    rcases Uᶜ.eq_empty_or_nonempty with hU | ⟨a, ha⟩
    · rw [compl_empty_iff.mp hU]
      exact ⟨univ, isClopen_univ, trivial, subset_rfl⟩
    have : T1Space (Collapse Uᶜ) := Collapse.t1Space ho.isClosed_compl
    have : NormalSpace (Collapse Uᶜ) := Collapse.normalSpace ho.isClosed_compl
    have : ParacompactSpace (Collapse Uᶜ) := Collapse.paracompactSpace ho.isClosed_compl
    have : TotallySeparatedSpace (Collapse Uᶜ) :=
      Classical.byContradiction fun hn' ↦ h
        ⟨Collapse Uᶜ, inferInstance, anticompact_collapse ho.isClosed_compl ha,
          ⟨fullyT4Space_of_normalSpace_of_paracompactSpace, inferInstance⟩, hn'⟩
    have hne : Collapse.mk Uᶜ x ≠ Collapse.mk Uᶜ a := fun he ↦
      Collapse.mem_of_mk_eq_mk_of_mem he ha hx
    obtain ⟨B, hb, hxb, hab⟩ := exists_isClopen_of_totally_separated hne
    refine ⟨Collapse.mk Uᶜ ⁻¹' B, hb.preimage Collapse.continuous_mk, hxb, fun y hy ↦ ?_⟩
    by_contra hy'
    exact hab (Collapse.mk_eq_mk_of_mem hy' ha ▸ (show Collapse.mk Uᶜ y ∈ B from hy))
  · rintro ⟨X, t, hac, ⟨hfn, ht⟩, hn⟩
    exact ⟨X, t, hac, ⟨hfn, ht⟩, fun _ ↦ hn inferInstance⟩

end TopologyByExample.OpenProblems.Resolved
