/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeanoRecognitionHomology
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.SparseTwin029
import TopologyByExample.Spaces.CWCircleBase
import all TopologyByExample.Theorems.BinaryHomology
import all TopologyByExample.Theorems.TinyBundle013

/-!
# Semilocal simple connectivity and recognition of the circle

A connected quotient covering of a compact Hausdorff space has finitely generated
acting group. Apply this to the covering by based path classes, then recognise
homogeneous Peano curves with finitely generated fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

variable {X E G : Type*} [TopologicalSpace X] [TopologicalSpace E] [Group G]
  [MulAction G E] {p : E → X}

section Covering

variable [CompactSpace X] [T2Space X]

private theorem compact_lifts (hp : IsQuotientCoveringMap p G) :
    ∃ K : Set E, IsCompact K ∧ ∀ e : E, ∃ g : G, ∃ d ∈ interior K, g • d = e := by
  have h (x : X) : ∃ K : Set E, IsCompact K ∧ x ∈ p '' interior K := by
    obtain ⟨e, rfl⟩ := hp.surjective x
    let i := hp.isLocalHomeomorph.localInverseAt e
    obtain ⟨L, hL, he, hl⟩ := exists_compact_subset i.open_source
      hp.isLocalHomeomorph.apply_self_mem_localInverseAt_source
    refine ⟨i '' L, hL.image_of_continuousOn (i.continuousOn.mono hl), i (p e), ?_,
      hp.isLocalHomeomorph.apply_localInverseAt_of_mem (hl (interior_subset he))⟩
    exact interior_maximal (image_mono interior_subset)
      (i.isOpen_image_of_subset_source isOpen_interior (interior_subset.trans hl))
      (mem_image_of_mem i he)
  choose K hk hx using h
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ p '' interior (K x))
    (fun _ ↦ hp.isLocalHomeomorph.isOpenMap _ isOpen_interior)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  refine ⟨⋃ x ∈ t, K x, t.finite_toSet.isCompact_biUnion (fun x _ ↦ hk x), ?_⟩
  intro e
  obtain ⟨x, hxt, d, hd, he⟩ := mem_iUnion₂.mp (ht (mem_univ (p e)))
  obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp he.symm
  exact ⟨g, d, interior_mono (subset_biUnion_of_mem hxt) hd, hg⟩

omit [CompactSpace X] in
private theorem finite_translates (hp : IsQuotientCoveringMap p G) {K : Set E}
    (hk : IsCompact K) : {g : G | ∃ x ∈ K, g • x ∈ K}.Finite := by
  have := hp.toContinuousConstSMul
  have := hp.isCancelSMul
  have h (z : E × E) : ∃ (U : Set (E × E)) (g : G), IsOpen U ∧ z ∈ U ∧
      ∀ (a : E) (b : G), (a, b • a) ∈ U → b = g := by
    obtain ⟨x, y⟩ := z
    by_cases he : p y = p x
    · obtain ⟨g, rfl⟩ := hp.apply_eq_iff_mem_orbit.mp he
      let V := (hp.isLocalHomeomorph.localInverseAt x).target
      have hv : IsOpen V := (hp.isLocalHomeomorph.localInverseAt x).open_target
      have hx : x ∈ V := hp.isLocalHomeomorph.self_mem_localInverseAt_target
      refine ⟨V ×ˢ ((g⁻¹ • ·) ⁻¹' V), g, hv.prod (hv.preimage (continuous_const_smul _)),
        ⟨hx, by simpa only [mem_preimage, inv_smul_smul]⟩, ?_⟩
      rintro a b ⟨ha, hb⟩
      have ha' : g⁻¹ • b • a = a := hp.isLocalHomeomorph.injOn_localInverseAt_target hb ha
        (by rw [hp.map_smul, hp.map_smul])
      exact IsCancelSMul.right_cancel b g a (inv_smul_eq_iff.mp ha')
    · obtain ⟨V, W, hv, hw, hx, hy, hd⟩ := t2_separation (Ne.symm he)
      refine ⟨(p ⁻¹' V) ×ˢ (p ⁻¹' W), 1,
        (hv.preimage hp.continuous).prod (hw.preimage hp.continuous), ⟨hx, hy⟩, ?_⟩
      rintro a b ⟨ha, hb⟩
      exact (disjoint_left.mp hd ha (show p a ∈ W from hp.map_smul b ▸ hb)).elim
  choose U g ho hm hg using h
  obtain ⟨t, ht⟩ := (hk.prod hk).elim_finite_subcover U ho (fun z _ ↦ mem_iUnion.mpr ⟨z, hm z⟩)
  refine (t.finite_toSet.image g).subset ?_
  rintro b ⟨a, ha, hb⟩
  obtain ⟨z, hz, hz'⟩ := mem_iUnion₂.mp (ht (show (a, b • a) ∈ K ×ˢ K from ⟨ha, hb⟩))
  exact ⟨z, hz, (hg z a b hz').symm⟩

/-- The acting group of a connected quotient covering over a compact Hausdorff
space is finitely generated. -/
theorem fg_of_compact_quotient_covering [ConnectedSpace E] (hp : IsQuotientCoveringMap p G) :
    Group.FG G := by
  have := hp.toContinuousConstSMul
  obtain ⟨K, hk, hcover⟩ := compact_lifts hp
  let T := {g : G | ∃ x ∈ K, g • x ∈ K}
  let H := Subgroup.closure T
  let S := {e : E | ∃ g ∈ H, g⁻¹ • e ∈ interior K}
  have mem (e : E) (g : G) (hg : g⁻¹ • e ∈ interior K) : e ∈ S ↔ g ∈ H := by
    refine ⟨?_, fun h ↦ ⟨g, h, hg⟩⟩
    rintro ⟨a, ha, he⟩
    have ht : a⁻¹ * g ∈ H := by
      refine Subgroup.subset_closure ⟨_, interior_subset hg, ?_⟩
      rw [mul_smul, smul_inv_smul]
      exact interior_subset he
    simpa using H.mul_mem ha ht
  have ho (e : E) : {d | d ∈ S ↔ e ∈ S} ∈ 𝓝 e := by
    obtain ⟨g, d, hd, rfl⟩ := hcover e
    have hg : g⁻¹ • g • d ∈ interior K := by rwa [inv_smul_smul]
    exact Filter.mem_of_superset
      ((isOpen_interior.preimage (continuous_const_smul g⁻¹)).mem_nhds hg)
      fun a ha ↦ (mem a g ha).trans (mem _ g hg).symm
  have hc : IsClopen S := by
    constructor
    · rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      exact fun x hx ↦ Filter.mem_of_superset (ho x) fun _ he ↦ he.not.mpr hx
    · exact isOpen_iff_mem_nhds.mpr fun x hx ↦
        Filter.mem_of_superset (ho x) fun _ he ↦ he.mpr hx
  obtain ⟨e⟩ := (inferInstance : Nonempty E)
  obtain ⟨_, d, hd, -⟩ := hcover e
  have hs : S = univ := hc.eq_univ ⟨d, 1, H.one_mem, by simpa using hd⟩
  refine Group.fg_iff.mpr ⟨T, top_unique ?_, finite_translates hp hk⟩
  intro g _
  exact (mem (g • d) g (by rwa [inv_smul_smul])).mp (hs.symm ▸ mem_univ _)

end Covering

open CWComplexes Path.Homotopic.Quotient

private theorem trivial_paths [LocallyPathConnectedSpace X] (h : LocalHomotopy.SemiSimple X) :
    SemilocallySimple X := by
  intro x
  obtain ⟨S, hs, hloop⟩ := h x
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
  let V := pathComponentIn U x
  refine ⟨V, ho.pathComponentIn x, mem_pathComponentIn_self hx, ?_⟩
  intro a b p q hp hq
  have ha : a ∈ V := p.source ▸ hp 0
  have hb : b ∈ V := p.target ▸ hp 1
  obtain ⟨r, hr⟩ := ha
  obtain ⟨s, hs⟩ := hb
  have eq (t : Path a b) (ht : ∀ u, t u ∈ V) :
      ((mk r).trans (mk t)).trans (mk s).symm = .refl x := by
    rw [← mk_trans, ← mk_symm, ← mk_trans, ← mk_refl]
    apply Path.Homotopic.Quotient.eq.mpr
    apply hloop
    intro u
    apply hu
    rw [Path.trans_apply]
    split
    · rw [Path.trans_apply]
      split
      · exact hr _
      · exact pathComponentIn_subset (ht _)
    · exact hs _
  have eq' (t : Path a b) (ht : ∀ u, t u ∈ V) :
      mk t = (mk r).symm.trans (mk s) := by
    have e := congrArg (fun l ↦ (mk r).symm.trans (l.trans (mk s))) (eq t ht)
    rw [trans_assoc _ (mk s).symm, symm_trans, trans_refl, ← trans_assoc,
      symm_trans, refl_trans, refl_trans] at e
    exact e
  exact Path.Homotopic.Quotient.eq.mp ((eq' p hp).trans (eq' q hq).symm)

private theorem fg_connected [CompactSpace X] [T2Space X] [PathConnectedSpace X]
    [LocallyPathConnectedSpace X] (h : LocalHomotopy.SemiSimple X) (x : X) :
    Group.FG (FundamentalGroup X x) := by
  have := fg_of_compact_quotient_covering (PathCover.quotientCover (x := x) (trivial_paths h))
  let i := (MulEquiv.inv' (FundamentalGroup X x)).symm
  exact Group.fg_of_surjective (f := i.toMonoidHom) i.surjective

/-- The fundamental group of a compact Hausdorff space that is locally path connected
and semilocally simply connected is finitely generated at every basepoint. -/
theorem fg_of_compact_semiSimple [CompactSpace X] [T2Space X] [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : FinitelyGeneratedFundamentalGroupSpace X := by
  classical
  constructor
  intro x
  let S := pathComponent x
  have hs : IsClopen S := IsClopen.pathComponent x
  have hx : x ∈ S := mem_pathComponent_self x
  have : CompactSpace S := isCompact_iff_compactSpace.mp hs.1.isCompact
  have : LocallyPathConnectedSpace S := hs.2.locallyPathConnectedSpace
  have : PathConnectedSpace S :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  let f : X → X := fun y ↦ if y ∈ S then y else x
  have hf : Continuous f := by
    refine Continuous.if (fun y hy ↦ ?_) continuous_id continuous_const
    exact (show y ∈ (∅ : Set X) from hs.frontier_eq ▸ (show y ∈ frontier S from hy)).elim
  have hm (y : X) : f y ∈ S := by unfold f; split <;> assumption
  let r : C(X, S) := ⟨_, hf.subtype_mk hm⟩
  let i : C(S, X) := ContinuousMap.subtypeVal S
  have hi : IsClopen (range i) := by
    change IsClopen (range ((↑) : S → X))
    rwa [Subtype.range_val]
  have hr : Function.LeftInverse r i := fun y ↦ Subtype.ext (ite_eq_left y.property)
  have hh : LocalHomotopy.SemiSimple S := by
    intro y
    obtain ⟨U, hu, hu'⟩ := h (i y)
    refine ⟨_, i.continuous.continuousAt.preimage_mem_nhds hu, fun p hp ↦ ?_⟩
    exact LocalHomotopy.loop_map _ _ r (hr y).symm (hu' (p.map i.continuous) hp)
      (fun t ↦ (hr (p t)).symm)
  have := fg_connected hh ⟨x, hx⟩
  let e := fundamentalEquiv i r hi hr ⟨x, hx⟩
  exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

/-- Semilocal simple connectivity recognises the circle among homogeneous Peano curves. -/
theorem circle_of_homogeneous_semiSimple [CompactSpace X] [PreconnectedSpace X]
    [LocallyConnectedSpace X] [MetrizableSpace X] [Nontrivial X] [HomogeneousSpace X]
    [DimAtMostOneSpace X] (h : LocalHomotopy.SemiSimple X) : Nonempty (X ≃ₜ Circle) := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  have := fg_of_compact_semiSimple h
  exact circle_of_homogeneous_fg

universe u

/-- The embedded circle contributes nonzero rational homology in degree one. -/
theorem not_rationally_acyclic_of_no_cutPoint {Y : Type u} [TopologicalSpace Y]
    [T2Space Y] [NormalSpace Y] [Nontrivial Y] [PreconnectedSpace Y]
    [LocallyPathConnectedSpace Y] [DimAtMostOneSpace Y] (hc : ¬HasCutPoint Y) :
    ¬RationallyAcyclicSpace Y := by
  obtain ⟨e, r, hr⟩ := circle_retract_of_no_cutPoint hc
  let a : ULift.{u} Circle ≃ₜ Circle := Homeomorph.ulift
  intro h
  apply CWManifolds.circle_not_rationallyAcyclic
  apply (Homeomorph.rationallyAcyclicSpace_iff a).mp
  apply retract_rat (e.comp a.toContinuousMap) (a.symm.toContinuousMap.comp r) _ h
  exact fun z ↦ (congrArg a.symm (hr (a z))).trans (a.symm_apply_apply z)

end TopologyByExample.PolishSpaces
