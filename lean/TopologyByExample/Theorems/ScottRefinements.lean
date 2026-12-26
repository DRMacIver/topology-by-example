/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.ClosedPointCovering
import TopologyByExample.Theorems.QuotientCoverProperties
import TopologyByExample.Theorems.QuotientPointProperties
import TopologyByExample.Operators.KolmogorovQuotient
import Mathlib.Tactic.TypeStar

/-!
# Star-finite refinements from closed points

In a Scott space the closed points form a closed discrete subspace.
After passing to the Kolmogorov quotient, local relative compactness
makes every point specialise to a closed point. The closures of the
principal upper sets of the closed points then allow us to refine any
open cover to a star-finite one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.ScottTopologySpace

variable {X : Type*} [TopologicalSpace X]

/-- Every subset of the set of closed points of a Scott space is closed. -/
public theorem isClosed_of_closedPoints [ScottTopologySpace X] {s : Set X}
    (h : ∀ x ∈ s, IsClosed ({x} : Set X)) : IsClosed s := by
  have eq {x y : X} (hy : y ∈ s) (hle : SpecLE x y) : x = y :=
    mem_singleton_iff.mp ((h y hy).closure_subset hle)
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_isScottOpenSpec]
  refine ⟨isSaturated_iff_forall_specLE.mpr ?_, ?_⟩
  · intro x hx y hxy hy
    exact hx (eq hy hxy ▸ hy)
  intro D hD hd z hz hzs
  by_contra hn
  have hs : D ⊆ s := fun x hx ↦ by_contra fun h ↦ hn ⟨x, hx, h⟩
  obtain ⟨x, hx⟩ := hD
  have hzx : SpecLE z x := hz.2 x fun y hy ↦ by
    obtain ⟨a, ha, hya, hxa⟩ := hd y hy x hx
    exact (eq (hs ha) hxa).symm ▸ hya
  exact hzs (eq (hs hx) hzx ▸ hs hx)

private def points (X : Type*) [TopologicalSpace X] := {x : X | IsClosed ({x} : Set X)}

private theorem finitely_many [ScottTopologySpace X] {K : Set X} (hK : IsCompact K) :
    {d : points X | d.val ∈ K}.Finite := by
  have hd : IsClosed (points X) := isClosed_of_closedPoints fun _ hx ↦ hx
  let V (x : X) := (points X \ {x})ᶜ
  have ho : ∀ x, IsOpen (V x) := fun x ↦
    (isClosed_of_closedPoints (s := points X \ {x}) fun _ h ↦ h.1).isOpen_compl
  have hc : K ∩ points X ⊆ ⋃ x, V x :=
    fun x _ ↦ mem_iUnion.mpr ⟨x, fun h ↦ h.2 rfl⟩
  obtain ⟨F, hF⟩ := (hK.inter_right hd).elim_finite_subcover V ho hc
  refine (F.finite_toSet.preimage Subtype.val_injective.injOn).subset ?_
  intro d hdK
  obtain ⟨x, hx, hdV⟩ := mem_iUnion₂.mp (hF ⟨hdK, d.property⟩)
  have he : d.val = x := by_contra fun h ↦ hdV ⟨d.property, h⟩
  exact show d.val ∈ F from he.symm ▸ hx

private def cone (d : points X) := {x : X | SpecLE d.val x}

variable [ScottTopologySpace X] [LocallyRelativelyCompactSpace X]

private theorem locallyFinite_cone : LocallyFinite (cone (X := X)) := by
  intro x
  obtain ⟨V, ho, hx, hk⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
  refine ⟨V, ho.mem_nhds hx, (finitely_many hk).subset ?_⟩
  rintro d ⟨y, hdy, hy⟩
  exact closure_mono (singleton_subset_iff.mpr hy) hdy

omit [ScottTopologySpace X] in
private theorem isCompact_cone_closure (d : points X) : IsCompact (closure (cone d)) := by
  obtain ⟨V, ho, hd, hk⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure d.val
  exact hk.of_isClosed_subset isClosed_closure
    (closure_mono fun _ h ↦ specLE_iff_forall_isOpen.mp h V ho hd)

private theorem strong [T0Space X] : StronglyParacompactSpace X := by
  have covers (x : X) : ∃ d : points X, x ∈ cone d := by
    obtain ⟨d, hd, hc⟩ := closedPoint_of_compact_closure_singleton x
      (isCompact_closure_singleton_of_locallyRelativelyCompact x)
    exact ⟨⟨d, hc⟩, hd⟩
  let F (d : points X) := closure (cone d)
  have hF : LocallyFinite F := locallyFinite_cone.closure
  refine ⟨fun U ho hc ↦ ?_⟩
  have shrink (d : points X) :
      ∃ V : Set X, IsOpen V ∧ d.val ∈ V ∧ (∃ u ∈ U, V ⊆ u) ∧
        ∀ e, (V ∩ F e).Nonempty → d.val ∈ F e := by
    obtain ⟨u, hu, hdu⟩ := Refinements.member hc d.val
    obtain ⟨V, hV, hop, hd⟩ := mem_nhds_iff.mp
      (hF.iInter_compl_mem_nhds (fun _ ↦ isClosed_closure) d.val)
    refine ⟨V ∩ u, hop.inter (ho u hu), ⟨hd, hdu⟩, ⟨u, hu, inter_subset_right⟩, ?_⟩
    rintro e ⟨y, ⟨hy, -⟩, he⟩
    by_contra hde
    exact mem_iInter₂.mp (hV hy) e hde he
  choose V hV hmem href hmeet using shrink
  refine ⟨fun _ ↦ range V, fun _ ↦ ⟨forall_mem_range.mpr hV, ?_, forall_mem_range.mpr href⟩, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨d, hd⟩ := covers x
    exact mem_sUnion.mpr ⟨V d, mem_range_self d,
      specLE_iff_forall_isOpen.mp hd (V d) (hV d) (hmem d)⟩
  rintro _ ⟨d, rfl⟩
  have hfin := (hF.point_finite d.val).biUnion fun e _ ↦ finitely_many (isCompact_cone_closure e)
  refine (hfin.image V).subset ?_
  rintro _ ⟨⟨z, rfl⟩, y, hz, hd⟩
  obtain ⟨e, hy⟩ := covers y
  have he : y ∈ F e := subset_closure hy
  exact ⟨z, mem_iUnion₂.mpr ⟨e, hmeet d e ⟨y, hd, he⟩, hmeet z e ⟨y, hz, he⟩⟩, rfl⟩

/-- In a locally relatively compact Scott space every open cover admits
a star-finite open refinement. -/
public theorem stronglyParacompact_of_locallyRelativelyCompact : StronglyParacompactSpace X := by
  have : ScottTopologySpace (SeparationQuotient X) :=
    KolmogorovQuotient.scottTopologySpace_iff.mpr inferInstance
  have : LocallyRelativelyCompactSpace (SeparationQuotient X) :=
    KolmogorovQuotient.locallyRelativelyCompactSpace_iff.mpr inferInstance
  exact KolmogorovQuotient.stronglyParacompactSpace_iff.mp strong

end TopologyByExample.ScottTopologySpace
