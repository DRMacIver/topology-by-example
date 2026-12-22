/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Tail
public import TopologyByExample.Forcing.RandomGuess.Extension
import all TopologyByExample.Forcing.PartitionTight.Tail
import TopologyByExample.Forcing.LaverHitting.SuccessorSwap
import TopologyByExample.Forcing.PPoint.LimitOrder

/-!
# The last coordinate of a condition

At a successor stage the conditions whose restrictions lie in a generic set `K` are described by
their last values, which are conditions of the last iterand. We give a name for the relation between
last values and conditions, and show that a generic set for the last iterand, together with `K`,
gives a generic set for the successor stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight
open LaverHitting.Successor (stage steps insert_le)

variable {M : CTM.{u}} {κ γ p q r r' x y Y θ N : ZFSet.{u}} {S : CSIterSpec M κ}
  {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ} {K H : Set ZFSet.{u}}

/-- The set `Y` is a name for the set of pairs of a last value and a condition with restriction in
the generic set. -/
structure IsLast (S : CSIterSpec M κ) (hγ : γ ∈ κ) (hs : insert γ γ ∈ insert κ κ) (Y : ZFSet.{u}) :
    Prop where
  name : IsName (stage S hγ).P Y
  mem : ∀ K, IsGeneric (stage S hγ) K → ∀ z, z ∈ val K Y ↔ ∃ r ∈ (P S hs).P, γ ∈ dom r ∧
    restrict r γ ∈ K ∧ z = ZFSet.pair (val K (apply r γ)) r

private def entry (γ z r : ZFSet.{u}) : Prop :=
  ∃ u σ, z = ZFSet.pair u σ ∧ (∀ x ∈ r, x = ZFSet.pair γ σ ∨ x ∈ u) ∧
    ZFSet.pair γ σ ∈ r ∧ (∀ x ∈ u, x ∈ r)

private theorem pullback_mem {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ZFSet.{u}}
    (h : Model V θ N) (hg : γ ∈ N) (ha : A ∈ N) (hb : B ∈ N) :
    ZFSet.pairSep (entry γ) B A ∈ N := by
  have hf : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ entry (ρ 2) (ρ 1) (ρ 0)) :=
    PureDelta0.bex_pair 1 ((PureDelta0.ball 2 ((PureDelta0.isPair 5 1 0).or
      (PureDelta0.mem 0 2))).and ((PureDelta0.pair_mem 4 0 2).and
        (PureDelta0.ball 1 (PureDelta0.mem 0 3))))
  have hd : Definable2 V (entry γ) := by
    let f : ℕ → ℕ := fun | 0 => 2 | 1 => 1 | _ => 0
    exact (hf.toDefinablePred.reindex f).spec (h.trans hg)
  exact LaverHitting.reflect_relation h.mem h.regular h.omega h.elem.2.2 hb ha hd hf.toPureFormula
    (ρ := fun _ ↦ γ) (fun _ ↦ hg) fun _ _ _ _ ↦ Iff.rfl

/-- The name exists in the submodel. -/
theorem exists_last (hm : Model M.carrier θ N) (hγN : γ ∈ N) (hsN : (steps S hγ).P ∈ N)
    (hP : (P S hs).P ∈ N) (h0 : (stage S hγ).one ∈ N) : ∃ Y ∈ N, IsLast S hγ hs Y := by
  have h1 := (stage S hγ).one_mem_P
  have hent (u σ r : ZFSet.{u}) : ZFSet.pair (ZFSet.pair u σ) r ∈
      ZFSet.pairSep (entry γ) (steps S hγ).P (P S hs).P ↔
      r ∈ (P S hs).P ∧ γ ∈ dom r ∧ u = restrict r γ ∧ σ = apply r γ := by
    constructor
    · intro h
      obtain ⟨_, hz, r', hr', he, a, b, hr, hx, hb', ha'⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he'.trans hr)
      have her : r = insert (ZFSet.pair γ σ) u := by
        ext x
        rw [ZFSet.mem_insert_iff]
        exact ⟨hx x, fun hor ↦ hor.elim (fun heq ↦ heq ▸ hb') (ha' x)⟩
      obtain ⟨-, h2, h3⟩ := csIter_succ_insert S hγ hs (he' ▸ hz)
      subst her
      exact ⟨hr', mem_dom.mpr ⟨σ, ZFSet.mem_insert _ _⟩, h2.symm, h3.symm⟩
    · rintro ⟨hr, hd, rfl, rfl⟩
      obtain ⟨he, hst⟩ := insert_restrict (hγ := hγ) hr hd
      refine ZFSet.mem_pairSep.mpr ⟨_, hst, r, hr, rfl, _, _, rfl, ?_, ?_, ?_⟩
      · intro x hx
        rw [← he] at hx
        exact ZFSet.mem_insert_iff.mp hx
      · exact pair_apply_mem ((mem_csIterP S hs).mp hr).2.1 hd
      · exact fun x hx ↦ (mem_restrict.mp hx).1
  obtain ⟨Y, hY, hYi⟩ := LaverHitting.Successor.swap_mem hm (pullback_mem hm hγN hP hsN) h0
    fun x hx ↦ by
      obtain ⟨z, hz, i, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
      obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset
        (show z ∈ twoStepP M (stage S hγ) (csIterStageQ M S hγ) from hz))
      exact ⟨a, b, i, rfl⟩
  have hname {r : ZFSet.{u}} (hr : r ∈ (P S hs).P) (hd : γ ∈ dom r) :
      IsName (stage S hγ).P (apply r γ) :=
    (csIterStageQ M S hγ).B_names _ (mem_twoStepP.mp (insert_restrict (hγ := hγ) hr hd).2).2.1
  refine ⟨Y, hY, ⟨isName_iff.mpr fun z hz ↦ ?_, fun K hK z ↦ ?_⟩⟩
  · obtain ⟨u, σ, r, h, rfl⟩ := (hYi z).mp hz
    obtain ⟨hr, hd, rfl, rfl⟩ := (hent _ _ _).mp h
    exact ⟨_, _, rfl, res_mem _ hr, isName_opairName h1 (hname hr hd) (isName_check h1 _)⟩
  · rw [mem_val]
    constructor
    · rintro ⟨τ, a, h, haK, rfl⟩
      obtain ⟨u, σ, r, h, he⟩ := (hYi _).mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hr, hd, rfl, rfl⟩ := (hent _ _ _).mp h
      exact ⟨r, hr, hd, haK, by rw [val_opairName hK.one_mem, val_check hK.one_mem]⟩
    · rintro ⟨r, hr, hd, hrK, rfl⟩
      exact ⟨_, _, (hYi _).mpr ⟨_, _, r, (hent _ _ _).mpr ⟨hr, hd, rfl, rfl⟩, rfl⟩,
        hrK, by rw [val_opairName hK.one_mem, val_check hK.one_mem]⟩

/-- The pairs of a last value and a condition. -/
theorem IsLast.mem_iff (hY : IsLast S hγ hs Y) (hK : IsGeneric (stage S hγ) K) :
    ZFSet.pair y r ∈ val K Y ↔ r ∈ (P S hs).P ∧ γ ∈ dom r ∧ restrict r γ ∈ K ∧
      val K (apply r γ) = y := by
  rw [hY.mem K hK]
  constructor
  · rintro ⟨r, h1, h2, h3, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2, h3, rfl⟩
  · rintro ⟨h1, h2, h3, rfl⟩
    exact ⟨r, h1, h2, h3, rfl⟩

/-! ### Comparison of conditions -/

/-- Two conditions with restrictions in the generic set and comparable last values have a common
extension with the smaller last value. -/
theorem exists_common (hK : IsGeneric (stage S hγ) K) (hr : r ∈ (P S hs).P) (hd : γ ∈ dom r)
    (hrK : restrict r γ ∈ K) (hr' : r' ∈ (P S hs).P) (hd' : γ ∈ dom r') (hrK' : restrict r' γ ∈ K)
    (hx : x ∈ K)
    (hy : ((csIterStageQ M S hγ).eval hK).Le (val K (apply r' γ)) (val K (apply r γ))) :
    ∃ v, (P S hs).Le v r ∧ (P S hs).Le v r' ∧ γ ∈ dom v ∧ restrict v γ ∈ K ∧
      (stage S hγ).Le (restrict v γ) x ∧ apply v γ = apply r' γ := by
  let Q := csIterStageQ M S hγ
  obtain ⟨he, hst⟩ := insert_restrict (hγ := hγ) hr hd
  obtain ⟨he', hst'⟩ := insert_restrict (hγ := hγ) hr' hd'
  have h1 := (mem_twoStepP.mp hst').2.1
  have h2 := (mem_twoStepP.mp hst).2.1
  have h0 := (stage S hγ).one_mem
  have h0' := (stage S hγ).one_mem_P
  obtain ⟨c, hc, hcf⟩ := (truth_mem hK (opairName_mem h0 (trans Q.B_mem h1) (trans Q.B_mem h2))
    Q.Q_le_mem (isName_opairName h0' (Q.B_names _ h1) (Q.B_names _ h2)) Q.Q_le_name).mp
      (by rw [val_opairName hK.one_mem, ← Q.eval_le hK]; exact hy)
  obtain ⟨b, hb, hbr, hbr'⟩ := hK.directed hrK hrK'
  obtain ⟨b', hb', hbb, hbx⟩ := hK.directed hb hx
  obtain ⟨a, ha, hab, hac⟩ := hK.directed hb' hc
  have hab := hab.trans hbb
  have h3 : ZFSet.pair a (apply r' γ) ∈ (steps S hγ).P :=
    mem_twoStepP.mpr ⟨hK.subset ha, h1, (mem_twoStepP.mp hst').2.2.mono (hab.trans hbr')⟩
  have h4 := insert_le S hγ hs (twoStepPoset_le_iff.mpr ⟨h3, hst, hab.trans hbr, hcf.mono hac⟩)
  have hrefl : ForcesMem (stage S hγ) a (opairName (stage S hγ).one (apply r' γ) (apply r' γ))
      Q.qLe := by
    refine (forcesMem_iff_forall_generic M _ (hK.subset ha) (opairName_mem h0 (trans Q.B_mem h1)
      (trans Q.B_mem h1)) Q.Q_le_mem (isName_opairName h0' (Q.B_names _ h1) (Q.B_names _ h1))
        Q.Q_le_name).mpr fun G hG haG ↦ ?_
    rw [val_opairName hG.one_mem, ← Q.eval_le hG]
    refine (Q.eval hG).le_refl _ ?_
    rw [Q.eval_P hG]
    exact (truth_mem hG (trans Q.B_mem h1) Q.Q_P_mem (Q.B_names _ h1) Q.Q_P_name).mpr
      ⟨a, haG, (mem_twoStepP.mp h3).2.2⟩
  have h5 := insert_le S hγ hs (twoStepPoset_le_iff.mpr ⟨h3, hst', hab.trans hbr', hrefl⟩)
  obtain ⟨-, h6, h7⟩ := csIter_succ_insert S hγ hs h3
  rw [he] at h4
  rw [he'] at h5
  exact ⟨_, h4, h5, mem_dom.mpr ⟨_, ZFSet.mem_insert _ _⟩, h6.symm ▸ ha,
    h6.symm ▸ (‹(stage S hγ).Le a b'›.trans hbx), h7⟩

end TopologyByExample.Forcing.RandomGuess
