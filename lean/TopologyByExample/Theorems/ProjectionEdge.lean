/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionBandSquare
public import TopologyByExample.Spaces.PuncturedRigidSquareSum
import all TopologyByExample.Theorems.ProjectionBandSquare
import all TopologyByExample.Spaces.PuncturedRigidSquareSum
import TopologyByExample.Theorems.GridProperties

/-!
# Opening the complement of a punctured edge

At one point p of the rigid square, allow neighbourhoods to omit the
rest of its unattached edge. Every such neighbourhood has closure
containing an ordinary neighbourhood of p, so regular open sets fail
to form a base. This failure singles out p topologically. On the
complement of p we recover the usual topology and hence rigidity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.Edge

open PuncturedRigidSquareSum Bands RigidAttachmentsConstruction

attribute [local instance] RigidSquare.t2Space RigidSquare.compactSpace

/-- The distinguished corner of the square. -/
abbrev p := puncture 0

/-- The square with the punctured left edge deleted. -/
@[expose] def good : Set RigidSquare :=
  insert p {x | 0 < ((RigidAttachment.baseRetract x).1 : ℝ)}

/-- The rigid square with a finer topology at a single point on its edge. -/
def Refined := RigidSquare

/-- The identity on the underlying sets. -/
def lift : RigidSquare ≃ Refined := Equiv.refl _

/-- The complement of the corner. -/
abbrev away := ({p}ᶜ : Set RigidSquare)

instance : TopologicalSpace Refined where
  IsOpen U := IsOpen (lift ⁻¹' U ∩ away) ∧
    (lift p ∈ U → lift ⁻¹' U ∈ 𝓝[good] p)
  isOpen_univ := ⟨by rw [preimage_univ, univ_inter]; exact isOpen_compl_singleton,
    fun _ ↦ univ_mem⟩
  isOpen_inter U V hu hv := by
    refine ⟨?_, fun h ↦ inter_mem (hu.2 h.1) (hv.2 h.2)⟩
    rw [preimage_inter, inter_inter_distrib_right]
    exact hu.1.inter hv.1
  isOpen_sUnion S hs := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion, iUnion₂_inter]
      exact isOpen_biUnion fun U hU ↦ (hs U hU).1
    obtain ⟨U, hu, hp⟩ := h
    exact mem_of_superset ((hs U hu).2 hp) (preimage_mono (subset_sUnion_of_mem hu))

theorem continuous_forget : Continuous lift.symm := by
  refine continuous_def.mpr fun U hu ↦ ?_
  have he : lift ⁻¹' (lift.symm ⁻¹' U) = U := by
    ext x
    simp only [mem_preimage, Equiv.symm_apply_apply]
  refine ⟨by rw [he]; exact hu.inter isOpen_compl_singleton, fun h ↦ ?_⟩
  rw [he]
  exact mem_nhdsWithin_of_mem_nhds (hu.mem_nhds (by simpa only [mem_preimage,
    Equiv.symm_apply_apply] using h))

instance : T2Space Refined :=
  T2Space.of_injective_continuous lift.symm.injective continuous_forget

private theorem lift_away : ContinuousOn lift away := by
  refine continuousOn_iff.mpr fun _ hx U hu h ↦ ?_
  exact ⟨_, hu.1, ⟨h, hx⟩, inter_subset_left.trans inter_subset_left⟩

private theorem lift_good : ContinuousOn lift good := by
  intro x hx
  by_cases e : x = p
  · subst x
    exact tendsto_nhds.mpr fun V hv h ↦ hv.2 h
  exact (lift_away.continuousAt (isOpen_compl_singleton.mem_nhds e)).continuousWithinAt

private theorem open_good : IsOpen (lift '' good) := by
  have ho : IsOpen {x : RigidSquare | 0 < ht x} :=
    isOpen_lt continuous_const (continuous_subtypeVal.comp proj.continuous.fst)
  have h : lift ⁻¹' (lift '' good) = good := lift.injective.preimage_image _
  refine ⟨?_, fun _ ↦ by rw [h]; exact self_mem_nhdsWithin⟩
  rw [h, show good ∩ away = {x | 0 < ht x} ∩ away from ?_]
  · exact ho.inter isOpen_compl_singleton
  ext x
  exact ⟨fun hx ↦ ⟨hx.1.resolve_left hx.2, hx.2⟩, fun hx ↦ ⟨.inr hx.1, hx.2⟩⟩

private theorem edge_dense {U : Set Refined} (hu : IsOpen U) (hp : lift p ∈ U) :
    ∃ t : I, t ≠ 0 ∧ lift (puncture t) ∈ interior (closure U) := by
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp (mem_inf_principal.mp (hu.2 hp))
  have sub : lift.symm ⁻¹' V ⊆ closure U := by
    intro z hz
    apply mem_closure_iff.mpr
    intro O hO hzo
    by_cases e : z = lift p
    · exact ⟨z, hzo, e ▸ hp⟩
    have hne : lift.symm z ≠ p := fun h ↦ e (lift.symm_apply_eq.mp h)
    obtain ⟨x, ⟨hx, hx'⟩, hg⟩ := dense_pos.inter_open_nonempty _
      (ho.inter hO.1) ⟨lift.symm z, hz, by rwa [mem_preimage, Equiv.apply_symm_apply], hne⟩
    exact ⟨lift x, hx'.1, hv hx (.inr hg)⟩
  have hc : Continuous puncture :=
    RigidAttachment.isClosedEmbedding_baseIncl.continuous.comp
      (continuous_const.prodMk continuous_id)
  obtain ⟨t, ht, hne⟩ := (dense_compl_singleton (0 : I)).inter_open_nonempty _
    (ho.preimage hc) ⟨0, hm⟩
  exact ⟨t, hne, interior_maximal sub (ho.preimage continuous_forget)
    (by rwa [mem_preimage, Equiv.symm_apply_apply])⟩

private theorem bad {U : Set Refined} (hu : IsOpen U) (hp : lift p ∈ U) :
    ¬ interior (closure U) ⊆ lift '' good := by
  intro h
  obtain ⟨t, hne, ht'⟩ := edge_dense hu hp
  have hmem := (lift.injective.mem_set_image).mp (h ht')
  rcases hmem with he | hpos
  · exact hne (puncture_injective he)
  exact lt_irrefl (0 : ℝ) hpos

/-- Every regular open neighbourhood of the corner meets the punctured edge. -/
theorem not_semiregular : ¬ SemiregularSpace Refined := by
  intro h
  obtain ⟨U, hu, hp, hs⟩ := h.isTopologicalBasis.isOpen_iff.mp open_good (lift p)
    (mem_image_of_mem _ (mem_insert _ _))
  change interior (closure U) = U at hu
  exact bad (hu ▸ isOpen_interior) hp (hu.le.trans hs)

private theorem fixes (e : Refined ≃ₜ Refined) : e (lift p) = lift p := by
  by_contra h
  let x := lift.symm (e (lift p))
  have hx : lift x = e (lift p) := lift.apply_symm_apply _
  have hU := e.isOpenMap _ open_good
  have hm : x ∈ lift ⁻¹' (e '' (lift '' good)) ∩ away := by
    refine ⟨?_, fun he ↦ h (hx.symm.trans (congrArg lift he))⟩
    rw [mem_preimage, hx]
    exact mem_image_of_mem _ (mem_image_of_mem _ (mem_insert _ _))
  obtain ⟨V, hv, hc, hs⟩ := exists_mem_nhds_isClosed_subset (hU.1.mem_nhds hm)
  apply bad (((isOpen_interior.preimage continuous_forget).preimage e.continuous) :
    IsOpen (e ⁻¹' (lift.symm ⁻¹' interior V))) (mem_interior_iff_mem_nhds.mpr hv)
  have c := (hc.preimage continuous_forget).preimage e.continuous
  refine interior_subset.trans ((closure_minimal
    (preimage_mono (preimage_mono interior_subset)) c).trans ?_)
  intro z hz
  have hz' := (hs hz).1
  rwa [mem_preimage, Equiv.apply_symm_apply, e.injective.mem_set_image] at hz'

private abbrev outside := ({lift p}ᶜ : Set Refined)

private def punctured : away ≃ₜ outside where
  toFun x := ⟨lift x, fun h ↦ x.property (lift.injective h)⟩
  invFun y := ⟨lift.symm y, fun h ↦ y.property (lift.symm_apply_eq.mp h)⟩
  left_inv _ := Subtype.ext (lift.symm_apply_apply _)
  right_inv _ := Subtype.ext (lift.apply_symm_apply _)
  continuous_toFun := lift_away.domRestrict.subtype_mk _
  continuous_invFun := (continuous_forget.comp continuous_subtypeVal).subtype_mk _

/-- The distinguished corner is fixed, and every homeomorphism of its
complement extends over the original compact rigid square. -/
theorem rigid : RigidSpace Refined := by
  let := RigidSquare.rigidSpace
  constructor
  intro e
  have he := fixes e
  have hi (z : Refined) : z ∈ outside ↔ e z ∈ outside := by
    change z ≠ lift p ↔ e z ≠ lift p
    exact ⟨fun h hz ↦ h (e.injective (hz.trans he.symm)), fun h hz ↦ h (hz ▸ he)⟩
  let f : outside ≃ₜ outside := e.subtype hi
  have fixed := (RigidSpace.puncture_homeomorph
    (punctured.trans (f.trans punctured.symm))).2
  ext z
  by_cases hz : z = lift p
  · exact hz ▸ he
  have h := fixed (punctured.symm ⟨z, hz⟩)
  change lift.symm (e (lift (lift.symm z))) = lift.symm z at h
  rw [Equiv.apply_symm_apply] at h
  exact lift.symm.injective h

private theorem stays (t : I) {x : RigidSquare} (hx : x ∈ good) :
    hom 0 (t, x) ∈ good := by
  rcases hx with rfl | hx
  · exact .inl ((hom 0).eq_snd t rfl)
  unfold hom
  rw [ContinuousMap.HomotopyRel.trans_apply]
  split
  · suffices ∀ u : I, spread 0 (u, x) ∈ good from this _
    intro u
    by_cases hu : u = 0
    · subst u
      exact .inl ((spread 0).map_zero_left _)
    exact .inr (lt_min (lt_of_le_of_ne u.prop.1 (fun h ↦ hu (Subtype.ext h.symm))) hx)
  exact .inr hx

private theorem join_corner {U : Set Refined} (hu : IsOpen U) (hp : lift p ∈ U) :
    ∀ᶠ y in 𝓝[good] p, JoinedIn U (lift p) (lift y) := by
  obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp (mem_inf_principal.mp (hu.2 hp))
  have sub : (univ : Set I) ×ˢ ({p} : Set RigidSquare) ⊆ (hom 0) ⁻¹' V := by
    rintro ⟨t, x⟩ ⟨_, hx⟩
    change x = p at hx
    subst x
    change hom 0 (t, p) ∈ V
    rwa [show hom 0 (t, p) = p from (hom 0).eq_snd t rfl]
  obtain ⟨A, B, _, hb, ha', hb', hs⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton
      (ho.preimage (hom 0).continuous) sub
  filter_upwards [mem_nhdsWithin_of_mem_nhds (hb.mem_nhds (hb' rfl)),
    self_mem_nhdsWithin] with y hy hyg
  let γ : Path p y := ⟨⟨fun t ↦ hom 0 (t, y), (hom 0).continuous.comp
    (continuous_id.prodMk continuous_const)⟩, (hom 0).map_zero_left y, (hom 0).map_one_left y⟩
  have hj : JoinedIn (good ∩ V) p y :=
    ⟨γ, fun t ↦ ⟨stays t hyg, hs (a := (t, y)) ⟨ha' trivial, hy⟩⟩⟩
  exact (hj.map (lift_good.mono inter_subset_left)).mono
    (image_subset_iff.mpr fun _ hy' ↦ hv hy'.2 hy'.1)

/-- Away from the corner use ordinary path components. At the corner the
square contraction avoids the deleted part of the edge. -/
theorem locallyPathConnected : LocallyPathConnectedSpace Refined := by
  let := square_locallyPathConnected
  rw [locallyPathConnectedSpace_iff_isOpen_pathComponentIn]
  intro x U hu
  constructor
  · refine isOpen_iff_mem_nhds.mpr fun a ha ↦ ?_
    have h : JoinedIn U x (lift a) := ha.1
    refine mem_of_superset (pathComponentIn_mem_nhds
      (hu.1.mem_nhds ⟨h.target_mem, ha.2⟩)) fun b hb ↦ ?_
    have hj : JoinedIn (lift ⁻¹' U ∩ away) a b := hb
    exact ⟨h.trans ((hj.map (lift_away.mono inter_subset_right)).mono
      (image_subset_iff.mpr inter_subset_left)), hj.target_mem.2⟩
  intro hp
  have hj : JoinedIn U x (lift p) := hp
  exact (join_corner hu hj.target_mem).mono fun _ h ↦ hj.trans h

/-- The connected punctured square is dense in the refinement. -/
theorem connected : ConnectedSpace Refined := by
  have h : IsPreconnected away := isPreconnected_iff_preconnectedSpace.mpr
    (connected_fiber 0).toPreconnectedSpace
  have hd : Dense (lift '' away) := by
    refine dense_iff_inter_open.mpr ?_
    rintro U hu ⟨z, hz⟩
    obtain ⟨x, rfl⟩ := lift.surjective z
    by_cases he : x = p
    · subst x
      obtain ⟨V, hv, ho, hm⟩ := mem_nhds_iff.mp (mem_inf_principal.mp (hu.2 hz))
      obtain ⟨y, hy, hy'⟩ := dense_pos.inter_open_nonempty V ho ⟨p, hm⟩
      exact ⟨lift y, hv hy (.inr hy'), mem_image_of_mem _ (fun e ↦
        lt_irrefl (0 : ℝ) (show 0 < ht p from e ▸ hy'))⟩
    exact ⟨lift x, hz, mem_image_of_mem _ he⟩
  have : PreconnectedSpace Refined := ⟨hd.closure_eq ▸ (h.image lift lift_away).closure⟩
  exact ⟨⟨lift p⟩⟩

end TopologyByExample.IndependentProjection.Edge
