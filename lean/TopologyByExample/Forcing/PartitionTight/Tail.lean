/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.SuccFilter
public import TopologyByExample.Forcing.LaverHitting.SuccessorOrder
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionTight.OneStep
public import TopologyByExample.Forcing.PartitionTight.Submodel
import TopologyByExample.Forcing.LaverHitting.SuccessorSwap
import TopologyByExample.Forcing.LaverHitting.SuccessorTable

/-!
# Tables at the last coordinate of a successor stage

A table for the forcing at a successor stage gives, in the generic extension at the previous stage,
a table for the last iterand. It has the same tree, and it is positive if the given table is.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable PartitionForcing
open LaverHitting.Successor (stage steps insert_le)

variable {M : CTM.{u}} {κ γ p q r r' s x T Y y z C Ω θ N : ZFSet.{u}} {S : CSIterSpec M κ}
  {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ} {K G : Set ZFSet.{u}} {ℓ : Line.{u}} {w w₀ : Node}

/-- The set `Y` is a name for the table at the last coordinate given by the restriction of the table
`T` to the conditions below `p`. -/
structure IsTail (S : CSIterSpec M κ) (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ)
    (T p Y : ZFSet.{u}) : Prop where
  name : IsName (stage S hγ).P Y
  mem : ∀ K, IsGeneric (stage S hγ) K → ∀ z, z ∈ val K Y ↔ ∃ r, (P S hs).Le r p ∧ γ ∈ dom r ∧
    restrict r γ ∈ K ∧ ∃ w ∈ ZFSet.omega.{u}, ZFSet.pair r w ∈ T ∧
      z = ZFSet.pair (val K (apply r γ)) w

/-- A condition with `γ` in its domain is determined by its restriction and its last value. -/
theorem insert_restrict (hr : r ∈ (P S hs).P) (hd : γ ∈ dom r) :
    insert (ZFSet.pair γ (apply r γ)) (restrict r γ) = r ∧
      ZFSet.pair (restrict r γ) (apply r γ) ∈ (steps S hγ).P := by
  have hu := (mem_csIterP S hs).mp hr
  refine ⟨?_, mem_twoStepP.mpr ⟨res_mem _ hr, hu.2.2.2.2 γ (ZFSet.mem_insert _ _) hd⟩⟩
  ext x
  rw [ZFSet.mem_insert_iff, mem_restrict]
  constructor
  · rintro (rfl | ⟨hx, -⟩)
    · exact pair_apply_mem hu.2.1 hd
    · exact hx
  · intro hx
    obtain ⟨δ, b, rfl⟩ := hu.2.1.1 x hx
    rcases ZFSet.mem_insert_iff.mp (hu.2.2.1 (mem_dom.mpr ⟨b, hx⟩)) with rfl | hδ
    · exact .inl (by rw [apply_eq_of_mem hu.2.1 hx])
    · exact .inr ⟨hx, δ, hδ, b, rfl⟩

/-- Names for the tables at the last coordinate exist in the submodel. -/
theorem exists_tail (E : Ctx S hs C Ω θ N) (hγN : γ ∈ N) (hsN : (steps S hγ).P ∈ N) (hT : T ∈ N)
    (hp : p ∈ N) : ∃ Y ∈ N, IsTail S hγ hs T p Y := by
  have hm := E.arith.model
  have hne := E.arith.nonempty
  have hω := E.arith.omega
  have hP := E.carrier
  have hL := E.order
  let D := ZFSet.sep (fun z ↦ ∃ r ∈ (P S hs).P, ∃ w ∈ ZFSet.omega.{u}, z = ZFSet.pair r w ∧
    ZFSet.pair r p ∈ (P S hs).le) T
  have hD : D ∈ N := sep_mem_model hm hT (by bdef hne)
  have hF := LaverHitting.Successor.pullback_mem (B := (steps S hγ).P) hm hγN hP hsN hD
  have h0 : (stage S hγ).one ∈ N := E.one
  have h1 := (stage S hγ).one_mem_P
  -- The entries correspond to the conditions at the successor stage.
  have hent (u σ w : ZFSet.{u}) : ZFSet.pair (ZFSet.pair u σ) w ∈
      ZFSet.pairSep (LaverHitting.Successor.entry γ (P S hs).P D) (steps S hγ).P ZFSet.omega ↔
      ∃ r, (P S hs).Le r p ∧ γ ∈ dom r ∧ u = restrict r γ ∧ σ = apply r γ ∧ w ∈ ZFSet.omega ∧
        ZFSet.pair r w ∈ T := by
    constructor
    · intro h
      obtain ⟨_, hz, i, hi, he, a, b, hr, r, hrP, hx, hb', ha', hri⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he'.trans hr)
      have her : r = insert (ZFSet.pair γ σ) u := by
        ext x
        rw [ZFSet.mem_insert_iff]
        exact ⟨hx x, fun hor ↦ hor.elim (fun heq ↦ heq ▸ hb') (ha' x)⟩
      obtain ⟨-, h2, h3⟩ := csIter_succ_insert S hγ hs (he' ▸ hz)
      obtain ⟨hrT, r', -, w', -, he2, hle⟩ := ZFSet.mem_sep.mp hri
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
      subst her
      exact ⟨_, hle, mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩, h2.symm, h3.symm, hi, hrT⟩
    · rintro ⟨r, hle, hd, rfl, rfl, hw, hrT⟩
      obtain ⟨he, hst⟩ := insert_restrict (hγ := hγ) hle.mem_left hd
      refine ZFSet.mem_pairSep.mpr ⟨_, hst, w, hw, rfl, _, _, rfl, r, hle.mem_left, ?_, ?_, ?_,
        ZFSet.mem_sep.mpr ⟨hrT, r, hle.mem_left, w, hw, rfl, hle⟩⟩
      · intro x hx
        rw [← he] at hx
        exact ZFSet.mem_insert_iff.mp hx
      · exact pair_apply_mem ((mem_csIterP S hs).mp hle.mem_left).2.1 hd
      · exact fun x hx ↦ (mem_restrict.mp hx).1
  obtain ⟨Y, hY, hYi⟩ := LaverHitting.Successor.swap_mem hm hF h0 fun x hx ↦ by
    obtain ⟨z, hz, i, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset
      (show z ∈ twoStepP M (stage S hγ) (csIterStageQ M S hγ) from hz))
    exact ⟨a, b, i, rfl⟩
  have hname {r : ZFSet.{u}} (hr : r ∈ (P S hs).P) (hd : γ ∈ dom r) :
      IsName (stage S hγ).P (apply r γ) :=
    (csIterStageQ M S hγ).B_names _ (mem_twoStepP.mp (insert_restrict (hγ := hγ) hr hd).2).2.1
  refine ⟨Y, hY, ⟨isName_iff.mpr fun z hz ↦ ?_, fun K hK z ↦ ?_⟩⟩
  · obtain ⟨u, σ, w, h, rfl⟩ := (hYi z).mp hz
    obtain ⟨r, hle, hd, rfl, rfl, -⟩ := (hent _ _ _).mp h
    exact ⟨_, _, rfl, res_mem _ hle.mem_left,
      isName_opairName h1 (hname hle.mem_left hd) (isName_check h1 _)⟩
  · rw [mem_val]
    constructor
    · rintro ⟨τ, a, h, haK, rfl⟩
      obtain ⟨u, σ, w, h, he⟩ := (hYi _).mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨r, hle, hd, rfl, rfl, hw, hrT⟩ := (hent _ _ _).mp h
      exact ⟨r, hle, hd, haK, w, hw, hrT, by rw [val_opairName hK.one_mem, val_check hK.one_mem]⟩
    · rintro ⟨r, hle, hd, hrK, w, hw, hrT, rfl⟩
      exact ⟨_, _, (hYi _).mpr ⟨_, _, w, (hent _ _ _).mpr ⟨r, hle, hd, rfl, rfl, hw, hrT⟩, rfl⟩,
        hrK, by rw [val_opairName hK.one_mem, val_check hK.one_mem]⟩

/-! ### Realizing conditions of the last iterand -/

/-- A condition of the last iterand is the last value of a condition whose restriction is in the
generic set and extends a given one. -/
theorem realize (hK : IsGeneric (stage S hγ) K) (hx : x ∈ K)
    (hy : y ∈ ((csIterStageQ M S hγ).eval hK).P) : ∃ b ∈ K, (stage S hγ).Le b x ∧ ∃ σ,
      ZFSet.pair b σ ∈ (steps S hγ).P ∧ val K σ = y := by
  let Q := csIterStageQ M S hγ
  obtain ⟨τ, hτ, hτn, hv⟩ : y ∈ (M.extend _ hK).carrier := trans (Q.eval hK).P_mem hy
  obtain ⟨a, ha, haf⟩ := (truth_mem hK hτ Q.Q_P_mem hτn Q.Q_P_name).mp
    (by rw [hv, ← Q.eval_P hK]; exact hy)
  obtain ⟨σ, hσ, hσe⟩ := Q.B_full a (hK.subset ha) τ hτ hτn haf
  have heq : val K σ = y := ((truth_eq hK (trans Q.B_mem hσ) hτ (Q.B_names _ hσ) hτn).mpr
    ⟨a, ha, hσe⟩).trans hv
  obtain ⟨c, hc, hcm⟩ := (truth_mem hK (trans Q.B_mem hσ) Q.Q_P_mem (Q.B_names _ hσ)
    Q.Q_P_name).mp (by rw [heq, ← Q.eval_P hK]; exact hy)
  obtain ⟨b, hb, hbc, hbx⟩ := hK.directed hc hx
  exact ⟨b, hb, hbx, σ, mem_twoStepP.mpr ⟨hK.subset hb, hσ, hcm.mono hbc⟩, heq⟩

/-- A condition of the last iterand below the last value of a condition with restriction in the
generic set is the last value of an extension of this condition. -/
private theorem lift (hK : IsGeneric (stage S hγ) K) (hr : r ∈ (P S hs).P) (hd : γ ∈ dom r)
    (hrK : restrict r γ ∈ K)
    (hy : ((csIterStageQ M S hγ).eval hK).Le y (val K (apply r γ))) :
    ∃ r', (P S hs).Le r' r ∧ γ ∈ dom r' ∧ restrict r' γ ∈ K ∧ val K (apply r' γ) = y := by
  let Q := csIterStageQ M S hγ
  obtain ⟨he, hst⟩ := insert_restrict (hγ := hγ) hr hd
  obtain ⟨b, hb, hbr, σ, hσ, rfl⟩ := realize hK hrK hy.mem_left
  have h1 := (mem_twoStepP.mp hσ).2.1
  have h2 := (mem_twoStepP.mp hst).2.1
  have h0 := (stage S hγ).one_mem
  have h0' := (stage S hγ).one_mem_P
  obtain ⟨c, hc, hcf⟩ := (truth_mem hK (opairName_mem h0 (trans Q.B_mem h1) (trans Q.B_mem h2))
    Q.Q_le_mem (isName_opairName h0' (Q.B_names _ h1) (Q.B_names _ h2)) Q.Q_le_name).mp
      (by rw [val_opairName hK.one_mem, ← Q.eval_le hK]; exact hy)
  obtain ⟨a, ha, hab, hac⟩ := hK.directed hb hc
  have h3 : ZFSet.pair a σ ∈ (steps S hγ).P :=
    mem_twoStepP.mpr ⟨hK.subset ha, h1, (mem_twoStepP.mp hσ).2.2.mono hab⟩
  have h4 := insert_le S hγ hs (twoStepPoset_le_iff.mpr ⟨h3, hst, hab.trans hbr, hcf.mono hac⟩)
  obtain ⟨-, h5, h6⟩ := csIter_succ_insert S hγ hs h3
  rw [he] at h4
  exact ⟨_, h4, mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩, h5.symm ▸ ha, by rw [h6]⟩

/-- Extensions of a condition with `γ` in the domain have `γ` in the domain, and their last values
are smaller. -/
theorem last_le (hK : IsGeneric (stage S hγ) K) (h : (P S hs).Le r' r) (hd : γ ∈ dom r)
    (hrK : restrict r' γ ∈ K) : γ ∈ dom r' ∧
      ((csIterStageQ M S hγ).eval hK).Le (val K (apply r' γ)) (val K (apply r γ)) :=
  eval_le h (ZFSet.mem_insert _ _) hd hK hrK

/-- Each condition has an extension with the same restriction and with `γ` in the domain. -/
private theorem activate (hγ : γ ∈ κ) (hr : r ∈ (P S hs).P) :
    ∃ r', (P S hs).Le r' r ∧ γ ∈ dom r' ∧ restrict r' γ = restrict r γ := by
  by_cases hd : γ ∈ dom r
  · exact ⟨r, (P S hs).le_refl r hr, hd, rfl⟩
  · have hi := ZFSet.mem_insert_of_mem κ hγ
    have h1 := res_mem hi hr
    obtain ⟨h2, h3, -⟩ := csIter_succ_insert S hγ hs
      (pair_one_mem_twoStepP (Q := csIterStageQ M S hγ) h1)
    refine ⟨_, le_of_tail (hk := hi) h2 hr (by rw [h3]; exact (stage S hγ).le_refl _ h1) ?_,
      mem_dom.mpr ⟨_, ZFSet.mem_insert _ _⟩, h3⟩
    intro δ hδ hn hδd
    obtain rfl := (ZFSet.mem_insert_iff.mp hδ).resolve_right hn
    exact (hd hδd).elim

/-! ### Properties of the new table -/

namespace IsTail

variable (hY : IsTail S hγ hs T p Y)

include hY

/-- The pairs in the table are given by conditions with restriction in the generic set. -/
theorem mem_iff (hK : IsGeneric (stage S hγ) K) : ZFSet.pair y (nd w) ∈ val K Y ↔ ∃ r,
    (P S hs).Le r p ∧ γ ∈ dom r ∧ restrict r γ ∈ K ∧ ZFSet.pair r (nd w) ∈ T ∧
      val K (apply r γ) = y := by
  rw [hY.mem K hK]
  constructor
  · rintro ⟨r, h1, h2, h3, w', -, h4, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨r, h1, h2, h3, h4, rfl⟩
  · rintro ⟨r, h1, h2, h3, h4, rfl⟩
    exact ⟨r, h1, h2, h3, _, nd_mem_omega w, h4, rfl⟩

/-- The last values are conditions. -/
theorem le_last (hK : IsGeneric (stage S hγ) K) (h : ZFSet.pair y (nd w) ∈ val K Y)
    (hd : γ ∈ dom p) : ((csIterStageQ M S hγ).eval hK).Le y (val K (apply p γ)) := by
  obtain ⟨r, h1, -, h3, -, rfl⟩ := (hY.mem_iff hK).mp h
  exact (last_le hK h1 hd h3).2

/-- The table is positive. -/
theorem posTable (hK : IsGeneric (stage S hγ) K) (hst : stepSet C Ω ∈ M.carrier)
    (hTM : T ∈ M.carrier) (hp : p ∈ (P S hs).P)
    (hT : PosTable C Ω (P S hs).P (P S hs).le T p w₀) (s : ZFSet.{u}) :
    PosTable C Ω ((csIterStageQ M S hγ).eval hK).P ((csIterStageQ M S hγ).eval hK).le (val K Y) s
      w₀ := by
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  refine ⟨fun y _ y' _ w _ hle h ↦ ?_, fun y _ w x _ hw h ↦ ?_, fun y _ w _ hw h b hb m ↦ ?_⟩
  · obtain ⟨r, h1, h2, h3, h4, rfl⟩ := (hY.mem_iff hK).mp h
    obtain ⟨r', h5, h6, h7, rfl⟩ := lift hK h1.mem_left h2 h3 hle
    exact (hY.mem_iff hK).mpr ⟨r', h5.trans h1, h6, h7,
      hT.down r h1.mem_left r' h5.mem_left w h1 h5 h4, rfl⟩
  · obtain ⟨r, h1, h2, h3, h4, rfl⟩ := (hY.mem_iff hK).mp h
    exact (hY.mem_iff hK).mpr ⟨r, h1, h2, h3, hT.closed r h1.mem_left w x h1 hw h4, rfl⟩
  · obtain ⟨r, h1, h2, h3, h4, rfl⟩ := (hY.mem_iff hK).mp h
    obtain ⟨r', hr', h5, x, hx, h6⟩ := (hT.quot hγs hK hst hTM hp).ext r
      (mem_quot.mpr ⟨h1.mem_left, h3⟩) w h1 hw h4 b hb m
    have h5 : (P S hs).Le r' r := h5
    have h7 := (mem_quot.mp hr').2
    obtain ⟨h8, h9⟩ := last_le hK h5 h2 h7
    exact ⟨_, h9.mem_left, h9, x, hx, (hY.mem_iff hK).mpr ⟨r', h5.trans h1, h8, h7, h6, rfl⟩⟩

/-- The nodes attached to conditions with generic restriction occur in the table. -/
theorem of_treeAt (hK : IsGeneric (stage S hγ) K)
    (hT : PosTable C Ω (P S hs).P (P S hs).le T p w₀)
    (h : w ∈ treeAt (quot S hs γ K) (P S hs).le T p) :
    ∃ y ∈ ((csIterStageQ M S hγ).eval hK).P, ZFSet.pair y (nd w) ∈ val K Y := by
  obtain ⟨r, hr, h1, h2⟩ := h
  obtain ⟨hr, hrK⟩ := mem_quot.mp hr
  have h1 : (P S hs).Le r p := h1
  obtain ⟨r', h3, h4, h5⟩ := activate hγ hr
  have h6 : restrict r' γ ∈ K := h5 ▸ hrK
  exact ⟨_, (last_le hK ((P S hs).le_refl r' h3.mem_left) h4 h6).2.mem_left,
    (hY.mem_iff hK).mpr ⟨r', h3.trans h1, h4, h6, hT.down r hr r' h3.mem_left w h1 h3 h2, rfl⟩⟩

/-- The tables given by full tables are full. -/
theorem fullTable (hK : IsGeneric (stage S hγ) K) (hst : stepSet C Ω ∈ M.carrier)
    (hTM : T ∈ M.carrier) (hp : p = (P S hs).one) (hT : FullTable (P S hs) C Ω T) :
    FullTable ((csIterStageQ M S hγ).eval hK) C Ω (val K Y) := by
  subst hp
  have hγs : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have h00 : nd [] ∈ M.carrier := zfNat_mem _
  refine ⟨hY.posTable hK hst hTM (P S hs).one_mem_P hT.table _, fun y hy ↦ ?_⟩
  obtain ⟨b, hb, -, σ, hσ, rfl⟩ := realize hK hK.one_mem hy
  obtain ⟨h1, h2, h3⟩ := csIter_succ_insert S hγ hs hσ
  have h4 : γ ∈ dom (insert (ZFSet.pair γ σ) b) := mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩
  obtain ⟨r, hr, h5, h6⟩ := quot_dense hγs hK (R := fun r ↦ ZFSet.pair r (nd []) ∈ T)
    (by zfdef) (mem_quot.mpr ⟨h1, h2.symm ▸ hb⟩) fun r hr ↦ hT.root r hr.mem_left
  have h7 := (mem_quot.mp hr).2
  obtain ⟨h8, h9⟩ := last_le hK h5 h4 h7
  rw [h3] at h9
  exact ⟨_, h9, (hY.mem_iff hK).mpr ⟨r, (P S hs).le_one r h5.mem_left, h8, h7, h6, rfl⟩⟩

end IsTail

/-- The table has the same tree in the extension at the successor stage. -/
theorem genTree_tail (s : CSIterSucc.Stage.{u}) (hY : IsTail s.S s.hα s.hi T p Y)
    (hT : PosTable C Ω (P s.S s.hi).P (P s.S s.hi).le T p w₀) :
    genTree s.H (val s.K Y) =
      treeAt (quot s.S s.hi (insert s.α s.α) s.J) (P s.S s.hi).le T p := by
  ext w
  constructor
  · rintro ⟨y, hy, h⟩
    obtain ⟨r, h1, h2, h3, h4, rfl⟩ := (hY.mem_iff s.hK).mp h
    exact ⟨r, mem_quot.mpr ⟨h1.mem_left, (res_self h1.mem_left).symm ▸
      (s.mem_J_iff h1.mem_left).mpr ⟨h3, fun _ ↦ hy⟩⟩, h1, h4⟩
  · rintro ⟨r, hr, h1, h2⟩
    have h1 : (P s.S s.hi).Le r p := h1
    obtain ⟨hr, hrG⟩ := mem_quot.mp hr
    rw [res_self hr] at hrG
    obtain ⟨_, ⟨q, hq, hqd, -⟩, -⟩ := (⟨_, s.hH.one_mem, trivial⟩ : ∃ y ∈ s.H, True)
    obtain ⟨r', hr', h3, h4⟩ := s.hJ.directed hrG hq
    have h5 := s.restrict_mem hr'
    have h6 := (last_le (hγ := s.hα) s.hK h4 hqd h5).1
    exact ⟨_, s.coord_mem hr' h6, (hY.mem_iff s.hK).mpr ⟨r', h3.trans h1, h6, h5,
      hT.down r hr r' h3.mem_left w h1 h3 h2, rfl⟩⟩

end TopologyByExample.Forcing.PartitionTight
