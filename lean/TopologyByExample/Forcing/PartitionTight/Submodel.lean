/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.Names
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PPoint.LimitMaster
public import TopologyByExample.Forcing.PPoint.LimitState
public import TopologyByExample.Forcing.PartitionTight.Quotient
public import TopologyByExample.Forcing.PartitionTight.Reading
import TopologyByExample.Forcing.NoNewReals.Eval
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Generic extensions of submodels at the stages of an iteration

We collect the parameters which a countable elementary submodel should contain, and show that its
generic extension at a stage of an iteration is again a suitable submodel. The property that all
positive trees in this extension meet a line is described by tables in the submodel itself.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable ProperIteration PartitionForcing
open LaverHitting (positive pair_positive truth_positive positive_mem positive_submodel)

variable {M : CTM.{u}} {κ β k p q r r' v v' a x T D C Ω : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {θ N : ZFSet.{u}} {K : Set ZFSet.{u}}
  {ℓ : Line.{u}} {w w₀ : Node}

/-- The table of positive decisions about a name decides all nodes. -/
theorem decides_positive (Q : ForcingPoset M.carrier) {τ : ZFSet.{u}} (hτ : τ ∈ M.carrier)
    (hn : IsName Q.P τ) : Decides Q (positive Q τ) := by
  have hc (w : Node) : check Q.one (nd w) ∈ M.carrier := check_mem Q.one_mem (zfNat_mem _)
  have hcn (w : Node) := isName_check Q.one_mem_P (nd w)
  constructor
  · intro r r' w h hr
    obtain ⟨h1, h2, h3⟩ := pair_positive.mp hr
    refine pair_positive.mpr ⟨h.mem_left, h2, ?_⟩
    rw [forcesMem_iff_forall_generic M Q h.mem_left (hc w) hτ (hcn w) hn]
    rw [forcesMem_iff_forall_generic M Q h1 (hc w) hτ (hcn w) hn] at h3
    exact fun G hG hr' ↦ h3 G hG (hG.upward hr' h1 h)
  · intro r hr w hrw
    by_contra! hno
    refine hrw (pair_positive.mpr ⟨hr, nd_mem_omega w, ?_⟩)
    rw [forcesMem_iff_forall_generic M Q hr (hc w) hτ (hcn w) hn]
    intro G hG hrG
    rw [val_check hG.one_mem, truth_positive hG hτ hn (nd_mem_omega w)]
    have hX := positive_mem Q hτ
    have hw : nd w ∈ M.carrier := zfNat_mem _
    obtain ⟨u, hu, h, -⟩ := hG.meets_definable_denseBelow hrG
      (Q := fun u ↦ ZFSet.pair u (nd w) ∈ positive Q τ) (by zfdef) fun u _ hu ↦ by
        obtain ⟨u', h1, h2⟩ := hno u hu
        exact ⟨u', h1.mem_left, h1, h2⟩
    exact ⟨u, hu, h⟩

/-- A submodel with all parameters for the iteration up to `β`. -/
structure Ctx (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (C Ω θ N : ZFSet.{u}) : Prop where
  arith : ArithModel M.carrier θ N
  proper : CSIterAllProper M S
  power : powersetIn M.carrier (P S hβ).P ∈ heredCardLtIn M.carrier θ
  carrier : (P S hβ).P ∈ N
  order : (P S hβ).le ∈ N
  trees : C ∈ N
  index : Ω ∈ N
  ne : ∃ b, b ∈ Ω

namespace Ctx

variable (H : Ctx S hβ C Ω θ N)

include H

/-- Members of the submodel belong to the model. -/
theorem trans (hx : x ∈ N) : x ∈ M.carrier := H.arith.model.trans hx

/-- The weakest condition belongs to the submodel. -/
theorem one : (P S hβ).one ∈ N :=
  elemSubmodel_empty_mem H.arith.model.mem H.arith.model.regular H.arith.model.omega
    H.arith.model.elem.2.2 H.arith.nonempty

/-- Earlier stages in the submodel. -/
theorem stage (hk : k ∈ insert κ κ) (hkb : k ⊆ β) (hkN : k ∈ N) : Ctx S hk C Ω θ N := by
  have hm := H.arith.model
  obtain ⟨h1, h2, h3⟩ := csIter_reflect_stage S hm.mem hm.regular hβ H.power hm.elem H.carrier
    H.order hk hkb hkN
  exact ⟨H.arith, H.proper, h3, h1, h2, H.trees, H.index, H.ne⟩

/-- The set of good steps belongs to the model. -/
theorem stepSet_mem : stepSet C Ω ∈ M.carrier := H.trans (H.arith.stepSet_mem H.trees H.index)

/-- The pairs of a condition and its restriction to `k` form a set in the submodel. -/
theorem res_rel (hkN : k ∈ N) (hP : (P S hk).P ∈ N) :
    ZFSet.pairSep (fun r u ↦ u = restrict r k) (P S hβ).P (P S hk).P ∈ N := by
  have hm := H.arith.model
  have hkM := H.trans hkN
  exact LaverHitting.reflect_relation hm.mem hm.regular hm.omega hm.elem.2.2 H.carrier hP
    (by zfdef) (pureDelta0_isRestrict 0 1 2).toPureFormula (ρ := fun _ ↦ k) (fun _ ↦ hkN)
    fun _ _ _ _ ↦ Iff.rfl

section Extend

variable (hK : IsGeneric (P S hβ) K) (hq : IsNGenericIn M.carrier (P S hβ) N q) (hqK : q ∈ K)

include hK

/-- The submodel is contained in its generic extension. -/
theorem sub (hx : x ∈ N) : x ∈ genericSubmodel (P S hβ) N K :=
  (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨_, H.arith.model.check_mem H.one hx,
    isName_check (P S hβ).one_mem_P x, val_check hK.one_mem x⟩

/-- The generic set belongs to the extension of the submodel. -/
theorem generic_mem : genericSet (P S hβ) K ∈ genericSubmodel (P S hβ) N K :=
  (mem_genericSubmodel_iff _ hK.one_mem).mpr ⟨_,
    NoNewReals.gDot_mem_model H.arith.model H.one H.carrier, isName_gDot (P S hβ).one_mem_P,
      val_gDot hK.toIsFilter⟩

include hq hqK

/-- The generic extension of the submodel is a suitable submodel. -/
theorem extend : ArithModel (M.extend _ hK).carrier θ (genericSubmodel (P S hβ) N K) :=
  ⟨NoNewReals.model_extend hK (proper_preserves_aleph1 M _ (csIter_isProper_of_shelahIH S hβ
    (csIter_shelah_extension S H.proper hβ)) hK) H.arith.model H.carrier H.order H.power hq hqK,
    H.sub hK H.arith.prim⟩

/-- Members of the extension which belong to a set in the submodel belong to the submodel. -/
theorem ground {A : ZFSet.{u}} (hx : x ∈ genericSubmodel (P S hβ) N K) (hA : A ∈ N)
    (hxA : x ∈ A) : x ∈ N := by
  obtain ⟨τ, hτ, hn, rfl⟩ := (mem_genericSubmodel_iff _ hK.one_mem).mp hx
  have hm := H.arith.model
  exact genericSubmodel_val_mem_ground M _ hm.mem hm.regular hm.omega H.power hm.elem H.carrier
    H.order H.one hA hτ hn hq hK hqK hxA

end Extend

/-- The set of conditions with generic restriction belongs to the extension of the submodel. -/
theorem quot_mem (hk : k ∈ insert κ κ) (hkb : k ⊆ β) (hkN : k ∈ N)
    (hq : IsNGenericIn M.carrier (P S hk) N q) (hK : IsGeneric (P S hk) K) (hqK : q ∈ K) :
    quot S hβ k K ∈ genericSubmodel (P S hk) N K := by
  have Hk := H.stage hk hkb hkN
  have hA := Hk.extend hK hq hqK
  have hne := hA.nonempty
  have h1 := Hk.sub hK (H.res_rel hkN Hk.carrier)
  have h2 := Hk.generic_mem hK
  have := sep_mem_model hA.model (Hk.sub hK H.carrier) (R := fun r ↦
    ∃ u ∈ genericSet (P S hk) K, ZFSet.pair r u ∈
      ZFSet.pairSep (fun r u ↦ u = restrict r k) (P S hβ).P (P S hk).P) (by bdef hne)
  convert this using 1
  ext r
  rw [mem_quot, ZFSet.mem_sep]
  refine and_congr_right fun hr ↦ ⟨fun h ↦ ⟨_, (mem_genericSet hK.subset).mpr h,
    ZFSet.mem_pairSep.mpr ⟨r, hr, _, res_mem hk hr, rfl, rfl⟩⟩, ?_⟩
  rintro ⟨u, hu, h⟩
  obtain ⟨r₁, -, u₁, -, he, rfl⟩ := ZFSet.mem_pairSep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact (mem_genericSet hK.subset).mp hu

end Ctx

/-! ### Trees in the extension given by tables -/

/-- The tables in the submodel which are positive below all conditions. -/
def tabs (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (C Ω N : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (FullTable (P S hβ) C Ω) N

/-- The condition `q` at stage `k` forces that the tree of each table meets the line. -/
def FastP (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (O 𝒯 k q : ZFSet.{u}) : Prop :=
  ∀ T ∈ 𝒯, ∀ v ∈ (P S hβ).P, v = restrict v k → (P S hβ).Le v q →
    ∃ u ∈ (P S hβ).P, u = restrict u k ∧ (P S hβ).Le u v ∧ ∃ w ∈ ZFSet.omega.{u},
      MeetP S hβ O k T ∅ w u

/-- The property in terms of the forcing at stage `k`. -/
theorem fastP_iff (hkb : k ⊆ β) {O 𝒯 : ZFSet.{u}} (hq : q ∈ (P S hk).P) :
    FastP S hβ O 𝒯 k q ↔ ∀ T ∈ 𝒯, ∀ v, (P S hk).Le v q →
      ∃ u, (P S hk).Le u v ∧ ∃ w, MeetP S hβ O k T ∅ (nd w) u := by
  unfold FastP
  simp only [exists_node]
  exact forall₂_congr fun T _ ↦ dense_iff hk hkb hq

/-- The table at stage `β` given by a table at stage `k`. -/
def pull (S : CSIterSpec M κ) (hβ : β ∈ insert κ κ) (hk : k ∈ insert κ κ) (T : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ r ∈ (P S hβ).P, ∃ w ∈ ZFSet.omega.{u}, z = ZFSet.pair r w ∧
    ∃ u ∈ (P S hk).P, ZFSet.pair r u ∈ ZFSet.pairSep (fun r u ↦ u = restrict r k)
      (P S hβ).P (P S hk).P ∧ ZFSet.pair u w ∈ T) (ZFSet.prod (P S hβ).P ZFSet.omega)

/-- The pairs in the new table. -/
theorem mem_pull : ZFSet.pair r (nd w) ∈ pull S hβ hk T ↔
    r ∈ (P S hβ).P ∧ ZFSet.pair (restrict r k) (nd w) ∈ T := by
  rw [pull, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_iff_left (nd_mem_omega w)]
  refine and_congr_right fun hr ↦ ⟨?_, fun h ↦ ⟨r, hr, _, nd_mem_omega w, rfl, _, res_mem hk hr,
    ZFSet.mem_pairSep.mpr ⟨r, hr, _, res_mem hk hr, rfl, rfl⟩, h⟩⟩
  rintro ⟨r₁, -, w₁, -, he, u, -, hu, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨r₂, -, u₂, -, he, rfl⟩ := ZFSet.mem_pairSep.mp hu
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

/-- The table given by a table at an earlier stage is positive. -/
theorem fullTable_pull (hkb : k ⊆ β) (hT : FullTable (P S hk) C Ω T) :
    FullTable (P S hβ) C Ω (pull S hβ hk T) := by
  have hone {u : ZFSet.{u}} (hu : u ∈ (P S hk).P) := (P S hk).le_one u hu
  refine ⟨⟨fun r hr r' hr' w _ hle h ↦ ?_, fun r hr w x _ hw h ↦ ?_, fun r hr w _ hw h b hb m ↦ ?_⟩,
    fun r hr ↦ ?_⟩
  · exact mem_pull.mpr ⟨hr', hT.table.down _ (res_mem hk hr) _ (res_mem hk hr') w
      (hone (res_mem hk hr)) (csIter_le_restrict S hk hβ hle) (mem_pull.mp h).2⟩
  · exact mem_pull.mpr ⟨hr, hT.table.closed _ (res_mem hk hr) w x (hone (res_mem hk hr)) hw
      (mem_pull.mp h).2⟩
  · obtain ⟨u, hu, hle, x, hx, h1⟩ := hT.table.ext _ (res_mem hk hr) w (hone (res_mem hk hr)) hw
      (mem_pull.mp h).2 b hb m
    obtain ⟨h2, h3, h4, -⟩ := csIterConcat_props S hk hβ hkb hu hr hle
    exact ⟨_, h2, h4, x, hx, mem_pull.mpr ⟨h2, h3.symm ▸ h1⟩⟩
  · obtain ⟨u, hle, h1⟩ := hT.root _ (res_mem hk hr)
    obtain ⟨h2, h3, h4, -⟩ := csIterConcat_props S hk hβ hkb hle.mem_left hr hle
    exact ⟨_, h4, mem_pull.mpr ⟨h2, h3.symm ▸ h1⟩⟩

/-- The tree of the new table. -/
theorem treeAt_pull (hkb : k ⊆ β) (hK : K ⊆ {p | p ∈ (P S hk).P}) :
    treeAt (quot S hβ k K) (P S hβ).le (pull S hβ hk T) ∅ =
      {w | ∃ u ∈ K, ZFSet.pair u (nd w) ∈ T} := by
  ext w
  constructor
  · rintro ⟨r, hr, -, h⟩
    exact ⟨_, (mem_quot.mp hr).2, (mem_pull.mp h).2⟩
  · rintro ⟨u, hu, h⟩
    have h1 := ((prefix_iff (S := S) (hβ := hβ) hk hkb).mp (hK hu))
    exact ⟨u, mem_quot.mpr ⟨h1.1, h1.2 ▸ hu⟩, (P S hβ).le_one u h1.1,
      mem_pull.mpr ⟨h1.1, h1.2 ▸ h⟩⟩

namespace Ctx

variable (H : Ctx S hβ C Ω θ N)

include H

/-- If all positive trees in the extension of the submodel meet the line, then this is forced by
means of tables. -/
theorem fastP (hk : k ∈ insert κ κ) (hkb : k ⊆ β) (hkN : k ∈ N) (hO : lineRel C ℓ ∈ M.carrier)
    (hq : IsNGenericIn M.carrier (P S hk) N q)
    (hF : ∀ K, IsGeneric (P S hk) K → q ∈ K →
      Fast C Ω ℓ (reals (genericSubmodel (P S hk) N K))) :
    FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) k q := by
  refine (fastP_iff hkb hq.1).mpr fun T hT v hv ↦ ?_
  obtain ⟨hTN, hT⟩ := ZFSet.mem_sep.mp hT
  obtain ⟨K, hK, hvK⟩ := exists_generic M (P S hk) hv.mem_left
  have hqK := hK.upward hvK hq.1 hv
  have Hk := H.stage hk hkb hkN
  have hA := Hk.extend hK hq hqK
  have hne := hA.nonempty
  have hR := H.quot_mem hk hkb hkN hq hK hqK
  have hl := Hk.sub hK H.order
  have hTK := Hk.sub hK hTN
  have h0 := Hk.sub hK H.one
  have hone : (∅ : ZFSet.{u}) ∈ quot S hβ k K := by
    refine mem_quot.mpr ⟨(P S hβ).one_mem_P, ?_⟩
    rw [show restrict (∅ : ZFSet.{u}) k = ∅ from
      (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (mem_restrict.mp hz).1]
    exact hK.one_mem
  have hTM := H.trans hTN
  have h00 : nd [] ∈ M.carrier := zfNat_mem _
  obtain ⟨r, hr, h1, h2⟩ := quot_dense hkb hK (R := fun r ↦ ZFSet.pair r (nd []) ∈ T)
    (by zfdef) hone fun r hr ↦ hT.root r hr.mem_left
  have hpos := (hT.table.quot hkb hK H.stepSet_mem hTM (P S hβ).one_mem_P).positive preord_quot
    hone ⟨r, hr, h1, h2⟩
  obtain ⟨w, -, hm⟩ := hF K hK hqK _ (ar_iff.mp <| hA.ar (R := fun x ↦ ∃ r ∈ quot S hβ k K,
    ZFSet.pair r (P S hβ).one ∈ (P S hβ).le ∧ ZFSet.pair r x ∈ T) (by bdef hne)
      fun _ ↦ Iff.rfl) hpos
  obtain ⟨u, -, huv, hu⟩ := exists_meetP hkb hO hTM (P S hβ).one_mem_P hK hm hvK
  exact ⟨u, huv, w, hu⟩

/-- If a condition forces by means of tables that all trees meet the line, then this holds for all
positive trees in the extension of the submodel. -/
theorem fast (hk : k ∈ insert κ κ) (hkb : k ⊆ β) (hkN : k ∈ N) (hO : lineRel C ℓ ∈ M.carrier)
    (hq : IsNGenericIn M.carrier (P S hk) N q)
    (hF : FastP S hβ (lineRel C ℓ) (tabs S hβ C Ω N) k q)
    (hK : IsGeneric (P S hk) K) (hqK : q ∈ K) :
    Fast C Ω ℓ (reals (genericSubmodel (P S hk) N K)) := by
  intro A hA hpos
  have Hk := H.stage hk hkb hkN
  obtain ⟨τ, hτ, hn, hv⟩ := (mem_genericSubmodel_iff _ hK.one_mem).mp
    (show natSet (encode '' A) ∈ _ from hA)
  have hτM := H.trans hτ
  have hm := H.arith.model
  let X := positive (P S hk) τ
  have hX : X ∈ N := positive_submodel hm.mem hm.regular hm.omega hm.elem.2.2 Hk.power Hk.carrier
    Hk.order Hk.one hτ
  have hread : {w | ∃ r ∈ K, ZFSet.pair r (nd w) ∈ X} = A := by
    ext w
    refine (truth_positive hK hτM hn (nd_mem_omega w)).symm.trans ?_
    rw [hv, nd, zfNat_mem_natSet, encode_injective.mem_set_image]
  have hd : Decides (P S hk) X := decides_positive _ hτM hn
  obtain ⟨a, haK, ha⟩ := exists_mem_posSet hd hK H.stepSet_mem (H.trans H.index) (H.trans hX)
    (hread.symm ▸ hpos)
  let T := pull S hβ hk (filled (P S hk) C Ω X)
  have hTN : T ∈ N := by
    have hne := H.arith.nonempty
    have hω := H.arith.omega
    have h1 := filled_mem H.arith Hk.carrier Hk.order H.trees H.index hX
    have h2 := H.res_rel hkN Hk.carrier
    have h3 := H.carrier
    have h4 := Hk.carrier
    exact sep_mem_model hm (prod_mem_submodel hm h3 hω) (by bdef hne)
  have hTt : T ∈ tabs S hβ C Ω N :=
    ZFSet.mem_sep.mpr ⟨hTN, fullTable_pull hkb (fullTable_filled hd)⟩
  have htree : treeAt (quot S hβ k K) (P S hβ).le T ∅ = A := by
    rw [treeAt_pull hkb hK.subset, ← hread]
    ext w
    exact genTree_filled hd hK haK ha
  have hO' := hO
  have hTM := H.trans hTN
  have hkM := H.trans hkN
  have hP := (P S hβ).P_mem
  have hL := definable_le (P S hβ)
  have hlong : longRel ∈ M.carrier := longRel_mem
  -- A condition in the generic set forces that the tree meets the line above some node.
  obtain ⟨u, hu, ⟨w, hw, h⟩, -⟩ := hK.meets_definable_denseBelow hqK
    (Q := fun u ↦ ∃ w ∈ ZFSet.omega.{u}, MeetP S hβ (lineRel C ℓ) k T ∅ w u)
    (by unfold MeetP Wit; zfdef [hL]) fun v _ hv ↦ by
      obtain ⟨u, hu, w, h⟩ := (fastP_iff hkb hq.1).mp hF T hTt v hv
      exact ⟨u, hu.mem_left, hu, _, nd_mem_omega w, h⟩
  obtain ⟨w, rfl⟩ := exists_node.mp ⟨w, hw, rfl⟩
  have hmeet := h.meets hkb hO hTM (P S hβ).one_mem_P hK hu
  rw [htree] at hmeet
  obtain ⟨w', hw', h1, -⟩ := hmeet 0
  have hcl : w ∈ A := by
    clear hmeet h
    induction w' using List.reverseRecOn with
    | nil => rwa [List.prefix_nil.mp h1]
    | append_singleton w' x ih =>
      rcases List.prefix_concat_iff.mp h1 with rfl | h1
      · exact hw'
      · exact ih (hpos.closed w' x List.nil_prefix hw') h1
  exact ⟨w, hcl, hmeet⟩

end Ctx

end TopologyByExample.Forcing.PartitionTight
