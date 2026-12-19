/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishNoCircle
public import Mathlib.Topology.Homotopy.Path
import TopologyByExample.Theorems.TinyBundle052
import TopologyByExample.Theorems.TinyBundle020
import TopologyByExample.Theorems.PathToArc
import Mathlib.Topology.Separation.Regular

/-!
# The closed path relation of a closed subspace

In a Hausdorff space containing no circle, a homotopy of two maps provides
a compact test for membership of their values in a common path component
of a closed set. This gives a closed relation on pairs of points when the
ambient space is contractible. No local connectedness is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology unitInterval

namespace TopologyByExample.NoSimpleClosedCurve

variable {X : Type*} [TopologicalSpace X] [T2Space X] {F : Set X} {a b : X}

private theorem in_trace (hX : NoSimpleClosedCurve X) (p : Path a b) (h : JoinedIn F a b) :
    JoinedIn (range p ∩ F) a b := by
  by_cases hab : a = b
  · subst b
    exact JoinedIn.refl ⟨p.source_mem_range, h.source_mem⟩
  obtain ⟨q, hq, hs⟩ := PathLoopErasure.path_contains_injective p hab
  obtain ⟨r, hr, ht⟩ := PathLoopErasure.path_contains_injective h.somePath hab
  rw [← hX.range_eq q r hq hr] at ht
  exact ⟨q, range_subset_iff.mp (subset_inter hs (ht.trans (range_subset_iff.mpr h.somePath_mem)))⟩

private theorem joined_in_component (hX : NoSimpleClosedCurve X) (p : Path a b)
    (ha : a ∈ range p ∩ F) (hb : b ∈ range p ∩ F)
    (h : (⟨b, hb⟩ : (range p ∩ F : Set X)) ∈ connectedComponent ⟨a, ha⟩) : JoinedIn F a b := by
  by_cases hab : a = b
  · subst b
    exact JoinedIn.refl ha.2
  have : LocallyPathConnectedSpace (range p) :=
    TopologyByExample.Path.locallyPathConnectedSpace_range p
  let i : (range p ∩ F : Set X) → range p := fun x ↦ ⟨x, x.property.1⟩
  have hi : Continuous i := continuous_subtypeVal.subtype_mk _
  let A : (range p ∩ F : Set X) := ⟨a, ha⟩
  let B : (range p ∩ F : Set X) := ⟨b, hb⟩
  have hnc : NoSimpleClosedCurve (range p) :=
    fun f hf ↦ hX ((ContinuousMap.subtypeVal _).comp f) (Subtype.val_injective.comp hf)
  let r : Path (i A) (i B) := ⟨⟨rangeFactorization p, p.continuous.subtype_mk _⟩,
    Subtype.ext p.source, Subtype.ext p.target⟩
  obtain ⟨q, hq, -⟩ := PathLoopErasure.path_contains_injective r
    (fun e ↦ hab (congrArg Subtype.val e))
  have hs := hnc.arc_subset_of_isPreconnected
    (isPreconnected_connectedComponent.image i hi.continuousOn)
    (mem_image_of_mem i (mem_connectedComponent (x := A))) (mem_image_of_mem i h) q hq
  refine ⟨q.map continuous_subtypeVal, fun t ↦ ?_⟩
  obtain ⟨x, -, hx⟩ := hs (mem_range_self t)
  change (q t).val ∈ F
  rw [← hx]
  exact x.property.2

private theorem separate_trace (hX : NoSimpleClosedCurve X) (p : Path a b)
    (hF : IsClosed F) (ha : a ∈ F) (hb : b ∈ F) (hn : ¬JoinedIn F a b) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ b ∈ V ∧ Disjoint U V ∧
      range p ∩ F ⊆ U ∪ V := by
  let K := range p ∩ F
  have : CompactSpace K := isCompact_iff_compactSpace.mp
    ((isCompact_range p.continuous).inter_right hF)
  let A : K := ⟨a, p.source_mem_range, ha⟩
  let B : K := ⟨b, p.target_mem_range, hb⟩
  have he : B ∉ connectedComponent A :=
    fun h ↦ hn (joined_in_component hX p A.property B.property h)
  rw [connectedComponent_eq_iInter_isClopen, mem_iInter] at he
  obtain ⟨⟨C, hc, hA⟩, hB⟩ := not_forall.mp he
  have hd : Disjoint (Subtype.val '' C) (Subtype.val '' Cᶜ) :=
    disjoint_image_of_injective Subtype.val_injective disjoint_compl_right
  obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := SeparatedNhds.of_isCompact_isCompact
    (hc.isClosed.isCompact.image continuous_subtypeVal)
    (hc.isOpen.isClosed_compl.isCompact.image continuous_subtypeVal) hd
  refine ⟨U, V, hu, hv, hU (mem_image_of_mem _ hA), hV ⟨B, hB, rfl⟩, huv, ?_⟩
  intro x hx
  by_cases h : (⟨x, hx⟩ : K) ∈ C
  · exact Or.inl (hU (mem_image_of_mem _ h))
  · exact Or.inr (hV ⟨⟨x, hx⟩, h, rfl⟩)

/-- In a Hausdorff space without a circle, the parameters at which two homotopic maps
take values in the same path component of a given closed set form a closed set. -/
public theorem isClosed_joinedIn_of_homotopic (hX : NoSimpleClosedCurve X)
    {Y : Type*} [TopologicalSpace Y] {f g : C(Y, X)} (h : f.Homotopic g) (hF : IsClosed F) :
    IsClosed {y | JoinedIn F (f y) (g y)} := by
  obtain ⟨H⟩ := h
  apply isClosed_of_closure_subset
  intro y hy
  have hf : f y ∈ F :=
    closure_minimal (fun z hx ↦ (show JoinedIn F (f z) (g z) from hx).source_mem)
      (hF.preimage f.continuous) hy
  have hg : g y ∈ F :=
    closure_minimal (fun z hx ↦ (show JoinedIn F (f z) (g z) from hx).target_mem)
      (hF.preimage g.continuous) hy
  by_contra hn
  obtain ⟨U, V, hu, hv, ha, hb, hd, hs⟩ := separate_trace hX (H.evalAt y) hF hf hg hn
  have hsub : univ ×ˢ {y} ⊆ H ⁻¹' ((U ∪ V) ∪ Fᶜ) := by
    rintro ⟨t, z⟩ ⟨-, hz⟩
    obtain rfl : z = y := hz
    exact or_iff_not_imp_right.mpr fun hf' ↦ hs ⟨⟨t, rfl⟩, not_not.mp hf'⟩
  obtain ⟨S, T, -, ht, hS, hT, hcov⟩ := generalized_tube_lemma isCompact_univ
    isCompact_singleton (((hu.union hv).union hF.isOpen_compl).preimage H.continuous) hsub
  obtain ⟨z, ⟨hz, za, zb⟩, hj⟩ := mem_closure_iff.mp hy _
    (ht.inter ((hu.preimage f.continuous).inter (hv.preimage g.continuous)))
    ⟨hT (mem_singleton _), ha, hb⟩
  have hk := in_trace hX (H.evalAt z) hj
  have hc : range hk.somePath ⊆ U ∪ V := by
    rintro _ ⟨t, rfl⟩
    obtain ⟨⟨s, he⟩, hm⟩ := hk.somePath_mem t
    rw [← he] at hm ⊢
    exact (show H (s, z) ∈ (U ∪ V) ∪ Fᶜ from hcov ⟨hS (mem_univ s), hz⟩).resolve_right
      (fun h' ↦ h' hm)
  obtain ⟨_, -, hx, hx'⟩ := (isPreconnected_range hk.somePath.continuous) U V hu hv hc
    ⟨_, hk.somePath.source_mem_range, za⟩ ⟨_, hk.somePath.target_mem_range, zb⟩
  exact disjoint_left.mp hd hx hx'

/-- The path relation of any closed subset of a contractible Hausdorff space
without a circle is closed in the product of the ambient space with itself. -/
public theorem isClosed_joinedIn [ContractibleSpace X] (hX : NoSimpleClosedCurve X)
    (hF : IsClosed F) : IsClosed {p : X × X | JoinedIn F p.1 p.2} := by
  let f : C(X × X, X) := ⟨Prod.fst, continuous_fst⟩
  let g : C(X × X, X) := ⟨Prod.snd, continuous_snd⟩
  obtain ⟨r, hr⟩ := id_nullhomotopic X
  have h₁ : f.Homotopic (ContinuousMap.const _ r) := hr.comp (.refl f)
  have h₂ : g.Homotopic (ContinuousMap.const _ r) := hr.comp (.refl g)
  exact isClosed_joinedIn_of_homotopic hX (h₁.trans h₂.symm) hF

/-- Each path component of a closed set in a contractible Hausdorff space without
a circle is closed. -/
public theorem isClosed_pathComponentIn [ContractibleSpace X] (hX : NoSimpleClosedCurve X)
    (hF : IsClosed F) (x : X) : IsClosed (pathComponentIn F x) :=
  (isClosed_joinedIn hX hF).preimage (continuous_const.prodMk continuous_id)

end TopologyByExample.NoSimpleClosedCurve
