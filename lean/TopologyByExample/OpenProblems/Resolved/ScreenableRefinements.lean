/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.Theorems.Paracompactness
import Mathlib.Topology.ShrinkingLemma

/-!
# From a σ-disjoint basis to the Dowker question

A σ-disjoint basis gives a screenable space. In a normal countably paracompact space,
refine the countable cover by the unions of the disjoint families and shrink the refinement.
The closure of each shrunk set lies within a single layer, so that splitting the shrunk set
along that layer preserves local finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ScreenableRefinements

variable {X : Type} [TopologicalSpace X]

/-- A σ-disjoint basis provides a σ-disjoint refinement of each open cover. -/
public theorem screenable_of_basis (h : HasSigmaDisjointBase X) : IsScreenable X := by
  obtain ⟨B, hd, hb⟩ := h
  intro 𝒰 ho hc
  let F (n : ℕ) := {V ∈ B n | ∃ U ∈ 𝒰, V ⊆ U}
  refine ⟨F, fun n ↦ ⟨?_, Set.Pairwise.mono (sep_subset _ _) (hd n)⟩, eq_univ_of_forall fun x ↦ ?_⟩
  · exact fun V hv ↦ ⟨hb.isOpen (mem_iUnion.mpr ⟨n, hv.1⟩), hv.2⟩
  · obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hc ▸ mem_univ x)
    obtain ⟨V, hv, hxv, hsub⟩ := hb.exists_subset_of_mem_open hx (ho U hu)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact mem_iUnion.mpr ⟨n, mem_sUnion.mpr ⟨V, ⟨hn, U, hu, hsub⟩, hxv⟩⟩

private theorem split_locallyFinite {ι : Type} {W : ι → Set X} (hl : LocallyFinite W)
    (F : ι → Set (Set X)) (ho : ∀ i, ∀ U ∈ F i, IsOpen U)
    (hd : ∀ i, (F i).PairwiseDisjoint id) (hc : ∀ i, closure (W i) ⊆ ⋃₀ F i) :
    LocallyFinite (fun p : Σ i, F i ↦ W p.1 ∩ p.2.val) := by
  classical
  intro x
  let I := {i | x ∈ closure (W i)}
  have hi : I.Finite := hl.closure.point_finite x
  have hpiece (i : I) : ∃ U ∈ F i.val, x ∈ U := mem_sUnion.mp (hc i.val i.property)
  choose U hu hx using hpiece
  let A := ⋂ i : I, U i
  have := hi.to_subtype
  have hA : A ∈ 𝓝 x := by
    exact iInter_mem.mpr fun i ↦ (ho _ _ (hu i)).mem_nhds (hx i)
  let f : I → (Σ i, F i) := fun i ↦ ⟨i.val, U i, hu i⟩
  have hb := hl.closure.iInter_compl_mem_nhds (fun _ ↦ isClosed_closure) x
  refine ⟨_, inter_mem hA hb, (finite_range f).subset ?_⟩
  rintro ⟨i, V, hv⟩ ⟨y, ⟨hyw, hyv⟩, hya, hyb⟩
  have hxi : i ∈ I := by
    by_contra hn
    exact mem_iInter₂.mp hyb i hn (subset_closure hyw)
  let j : I := ⟨i, hxi⟩
  have hEq : U j = V := by
    by_contra hne
    exact disjoint_left.mp (hd i (hu j) hv hne) (mem_iInter.mp hya j) hyv
  exact ⟨j, Sigma.ext rfl (heq_of_eq (Subtype.ext hEq))⟩

/-- Normality and countable paracompactness upgrade screenability to paracompactness. -/
public theorem paracompact_of_screenable [NormalSpace X] [CountablyParacompactSpace X]
    (hs : IsScreenable X) : ParacompactSpace X := by
  rw [paracompactSpace_iff_sets]
  intro 𝒰 ho hu
  obtain ⟨B, hb, hcov⟩ := hs 𝒰 ho hu
  let G (n : ℕ) := ⋃₀ B n
  have hg (n) : IsOpen (G n) := isOpen_sUnion fun V hv ↦ ((hb n).1 V hv).1
  obtain ⟨𝒱, hv, hvc, hlf, href⟩ :=
    CountablyParacompactSpace.locallyFinite_refinement (range G) (countable_range G)
      (forall_mem_range.mpr hg) (by rw [sUnion_range]; exact hcov)
  have hex (V : 𝒱) : ∃ n, V.val ⊆ G n := by
    obtain ⟨_, ⟨n, rfl⟩, h⟩ := href _ V.property
    exact ⟨n, h⟩
  choose n hn using hex
  obtain ⟨W, hw, hwo, hwc⟩ := exists_iUnion_eq_closure_subset
    (u := fun V : 𝒱 ↦ V.val) (fun V ↦ hv _ V.property) hlf.point_finite
    (by rwa [← sUnion_eq_iUnion])
  let F (V : 𝒱) := B (n V)
  let R (p : Σ V, F V) := W p.1 ∩ p.2.val
  have hlf' : LocallyFinite W := hlf.subset fun V ↦ subset_closure.trans (hwc V)
  have hR : LocallyFinite R := split_locallyFinite hlf' F
    (fun V U hU ↦ ((hb (n V)).1 U hU).1) (fun V ↦ (hb (n V)).2)
    fun V ↦ (hwc V).trans (hn V)
  refine ⟨range R, forall_mem_range.mpr ?_, eq_univ_of_forall fun x ↦ ?_,
    hR.on_range, forall_mem_range.mpr ?_⟩
  · exact fun p ↦ (hwo _).inter (((hb _).1 _ p.2.property).1)
  · obtain ⟨V, hx⟩ := mem_iUnion.mp (hw ▸ mem_univ x)
    obtain ⟨U, hU, hxu⟩ := mem_sUnion.mp (hn V (hwc V (subset_closure hx)))
    exact mem_sUnion.mpr ⟨R ⟨V, U, hU⟩, mem_range_self _, hx, hxu⟩
  · intro p
    obtain ⟨U, hU, hsub⟩ := ((hb (n p.1)).1 _ p.2.property).2
    exact ⟨U, hU, inter_subset_right.trans hsub⟩

/-- TBE-OP-0527 asks for precisely a counterexample to TBE-OP-0100. -/
public theorem op0527_iff_not_op0100 :
    EncyclopediaAndHandbook.DowkerSpaceWithSigmaDisjointBase ↔
      ¬ SetTheoreticFlagship.RudinSigmaDisjointBaseParacompact := by
  constructor
  · rintro ⟨X, _, ⟨hn, ht, hc⟩, hb⟩ h
    have := h X hn ht hb
    exact hc inferInstance
  · intro h
    by_contra hn
    apply h
    intro X _ hX ht hb
    have : CountablyParacompactSpace X := by
      by_contra hc
      exact hn ⟨X, _, ⟨hX, ht, hc⟩, hb⟩
    exact paracompact_of_screenable (screenable_of_basis hb)

end TopologyByExample.OpenProblems.Resolved.ScreenableRefinements
