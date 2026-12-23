/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeIteration.LocalBranches
public import TopologyByExample.Forcing.TreeIteration.MixRange
public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# Souslin trees at the least protected coordinate

Let `S` be a Souslin tree and let `D` be a dense set of pairs consisting of a condition and
a node of `S`. A tree forcing decides `D` purely if a single node `x`, together with a
refinement preserving a given fusion level, has a countable predense family of conditions
paired with `x`. This file transfers the property from one coordinate to the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The iterand decides dense sets of pairs with nodes of a Souslin tree, preserving any
prescribed fusion level. -/
class TreeIteration.SouslinDecides [TreeIteration.{u}] : Prop where
  /-- One node is enough for a countable predense family. -/
  decide {N : Set ZFSet.{u}} [TransitiveModel N] {S p D x₀ : ZFSet.{u}} (n : ℕ)
    (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S) (hp : p ∈ (TreeIteration.poset N).P)
    (hD : D ∈ N)
    (hd : ∀ r, (TreeIteration.poset N).Le r p → ∀ x ∈ S,
      ∃ r' y, (TreeIteration.poset N).Le r' r ∧ y ∈ S ∧ x ⊆ y ∧ ZFSet.pair r' y ∈ D)
    (hm : ∀ r y z, ZFSet.pair r y ∈ D → y ⊆ z → z ∈ S → ZFSet.pair r z ∈ D) (hx : x₀ ∈ S) :
    ∃ x ∈ S, x₀ ⊆ x ∧ ∃ q, TreeIteration.leAt N (zfNat n) q p ∧
      ∃ C ∈ N, IsCountableIn N C ∧ (∀ c ∈ C, ZFSet.pair c x ∈ D) ∧
        IsPredenseBelow (TreeIteration.poset N) C q

namespace TreeIterLocal

variable [TreeIteration.{u}] {M : CTM.{u}} {ξ : ZFSet.{u}} {hξ : ξ ∈ aleph2In M.carrier}
  {G : Set ZFSet.{u}}

/-- If every tree below `T` meets the generic fibre of `C`, then some condition naming `T`
has `C` predense below it. -/
theorem pullback_predense {p C T : ZFSet.{u}} (hG : IsGeneric (prev M hξ) G)
    (hp : p ∈ (succPoset M hξ).P) (hdp : ξ ∈ dom p) (hgp : restrict p ξ ∈ G)
    (hC : C ∈ M.carrier) (hs : C ⊆ (succPoset M hξ).P) (hd : ∀ a ∈ C, ξ ∈ dom a) {n : ℕ}
    (hT : TreeIteration.leAt (M.extend _ hG).carrier (zfNat n) T (val G (apply p ξ)))
    (hc : ∀ v, ((stage M hξ).eval hG).Le v T → ∃ a ∈ C, restrict a ξ ∈ G ∧
      ((stage M hξ).eval hG).Compat v (val G (apply a ξ))) :
    ∃ r, (succPoset M hξ).Le r p ∧ TreeIterKeep M hξ (zfNat n) r p ∧
      IsPredenseBelow (succPoset M hξ) C r := by
  let L := TreeIteration.spec M
  let R := succPoset M hξ
  have hξ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hξ
  have hδ := succ_mem M hξ
  have hle : ((stage M hξ).eval hG).Le T (val G (apply p ξ)) := by
    rw [TreeIteration.eval M hξ hG]
    exact TreeIteration.le hT
  obtain ⟨q, hq, hg, rfl⟩ := lift_tree hG hp hdp hgp hle
  have hdq := ((csIterPoset_le_iff L hδ).mp hq).2.2.1 hdp
  obtain ⟨t, ht, hkeep⟩ := (keep_formula _ (trans omega_mem (zfNat_mem_omega n))
    (last_mem hp hdp)).2 _ (last_mem hq.mem_left hdq) G hG hT
  obtain ⟨s, hsG, hsq, hst⟩ := hG.directed hg ht
  let B := ZFSet.sep (fun b ↦ ∃ w ∈ R.P, b = restrict w ξ ∧ R.Le w q ∧
    ∀ a ∈ C, R.Incompat w a) (prev M hξ).P
  have hB : B ∈ M.carrier := by
    have ht := M.model.trans
    have hn := nonempty (M := M.carrier)
    have h := ((Delta0Pred.bex_const ht R.P_mem
      ((Delta0Pred.isRestrict ht hn 0 2 3).and
        ((R.delta0_le 0 1).and (Delta0Pred.ball_const ht hC (R.delta0_incompat 1 0))))).spec
          (ht R.P_mem hq.mem_left)).spec (ht L.κ_mem hξ)
    exact sep_mem_of_definable (h.toDefinable.of_iff fun _ _ ↦ Iff.rfl) (prev M hξ).P_mem
  have hm : ∀ b ∈ B, b ∉ G := by
    intro b hb hbG
    obtain ⟨-, w, hw, rfl, hwq, hi⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨a, ha, haG, hcomp⟩ := hc _ (eval_order hG hwq hdq hbG)
    exact hi a ha (lift_compat hG hw (((csIterPoset_le_iff L hδ).mp hwq).2.2.1 hdq) hbG
      (hs ha) (hd a ha) haG hcomp)
  obtain ⟨v, hv, hvs, hav⟩ := avoid hG hsG hB hm
  obtain ⟨hr, hres, hrq, -⟩ := csIterConcat_props L hξ' hδ
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) (hG.subset hv) hq.mem_left (hvs.trans hsq)
  have he := concat_apply ((mem_csIterP L hδ).mp hq.mem_left).2.1
    ((mem_csIterP L hδ).mp hr).2.1 hdq (ZFSet.mem_irrefl ξ)
  refine ⟨_, hrq.trans hq, fun H hH hh ↦ ?_, fun d hd' ↦ ?_⟩
  · rw [he]
    rw [hres] at hh
    exact hkeep H hH (hH.upward hh (hG.subset ht) (hvs.trans hst))
  by_contra hno
  have hle := csIter_le_restrict L hξ' hδ hd'
  rw [hres] at hle
  exact hav _ (ZFSet.mem_sep.mpr ⟨hle.mem_left, d, hd'.mem_left, rfl, hd'.trans hrq,
    fun a ha hc ↦ hno ⟨a, ha, hc⟩⟩) (ForcingPoset.Compat.of_le hle).symm

/-- The conditions paired with `x`. -/
def row (P W x : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun d ↦ ZFSet.pair d x ∈ W) P

omit [TreeIteration.{u}] in
theorem row_mem {N : Set ZFSet.{u}} [TransitiveModel N] {P W x : ZFSet.{u}} (hP : P ∈ N)
    (hW : W ∈ N) (hx : x ∈ N) : row P W x ∈ N :=
  sep_mem_of_definable (((Delta0Pred.pair_mem_const trans nonempty hW 1 0).spec
    hx).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hP

variable {β p S W x₀ : ZFSet.{u}} {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}

private theorem definable_branch_pair (hξ : ξ ∈ aleph2In M.carrier)
    (hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P)
    (n : ℕ) (F : Finset ZFSet.{u}) (hF : ∀ η ∈ F, η ∈ dom p) (hW : W ∈ M.carrier) :
    Definable2 M.carrier (fun a x ↦ a ∈ branches M hβ (succ_mem M hξ) n F p
      (row (csIterPoset M (TreeIteration.spec M) hβ).P W x)) := by
  let P := csIterPoset M (TreeIteration.spec M) hβ
  let R := succPoset M hξ
  have ht := M.model.trans
  have hn := nonempty (M := M.carrier)
  have hr := (Delta0Pred.isRestrict ht hn 2 0 1).spec
    (csIter_mem_M (TreeIteration.spec M) (succ_mem M hξ))
  have hpred : DefinablePred M.carrier (fun ρ ↦ ∀ r ∈ P.P, P.Le r (ρ 0) →
      ∃ d ∈ P.P, ZFSet.pair d (ρ 2) ∈ W ∧ P.Compat r d) :=
    (Delta0Pred.ball_const ht P.P_mem ((P.delta0_le 0 1).imp
      (Delta0Pred.bex_const ht P.P_mem ((Delta0Pred.pair_mem_const ht hn hW 0 4).and
        (P.delta0_compat 1 0))))).toDefinable
  have h := (Delta0Pred.mem_const (M := M.carrier) R.P_mem 0).toDefinable.and
    (DefinablePred.bex_const ht P.P_mem
      ((hr.toDefinable.reindex (fun | 0 => 1 | _ => 0)).and
        (((definable_protected hp n F hF).reindex (fun _ ↦ 0)).and hpred)))
  refine h.of_iff fun ρ _ ↦ ?_
  change _ ↔ ρ 0 ∈ branches M hβ (succ_mem M hξ) n F p (row P.P W (ρ 1))
  unfold branches
  rw [ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ exists_congr fun q ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  constructor
  · intro h r hr
    obtain ⟨d, hd, hdx, hc⟩ := h r hr.mem_left hr
    exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, hdx⟩, hc⟩
  · intro h r _ hr
    obtain ⟨d, hd, hc⟩ := h r hr
    exact ⟨d, (ZFSet.mem_sep.mp hd).1, (ZFSet.mem_sep.mp hd).2, hc⟩

/-- Decide a dense set of pairs at the least protected coordinate. A single node of the Souslin
tree works for all prefixes below the resulting condition. -/
theorem souslin_step [TreeIteration.SouslinDecides.{u}]
    (hp : p ∈ (csIterPoset M (TreeIteration.spec M) hβ).P) (hdp : ξ ∈ dom p) (n : ℕ)
    (F : Finset ZFSet.{u}) (hF : ∀ η ∈ F, η ∈ dom p ∧ η ∉ insert ξ ξ) (hS : S ∈ M.carrier)
    (hT : ∀ G (hG : IsGeneric (prev M hξ) G), IsBinarySouslinTreeIn (M.extend _ hG).carrier S)
    (hW : W ∈ M.carrier) (hm : ∀ d y z, ZFSet.pair d y ∈ W → y ⊆ z → z ∈ S → ZFSet.pair d z ∈ W)
    (hd : ∀ t, (succPoset M hξ).Le t (restrict p (insert ξ ξ)) → ∀ y ∈ S, ∃ x ∈ S, y ⊆ x ∧
      ∃ b, (succPoset M hξ).Le b t ∧ b ∈ branches M hβ (succ_mem M hξ) n F p
        (row (csIterPoset M (TreeIteration.spec M) hβ).P W x)) (hx₀ : x₀ ∈ S) :
    ∃ x ∈ S, x₀ ⊆ x ∧ ∃ q, Protected M hβ n F p q ∧ TreeIterKeep M hξ (zfNat n) q p ∧
      IsPredenseBelow (csIterPoset M (TreeIteration.spec M) hβ)
        (row (csIterPoset M (TreeIteration.spec M) hβ).P W x) q := by
  let L := TreeIteration.spec M
  let P := csIterPoset M L hβ
  let R := succPoset M hξ
  let δ := insert ξ ξ
  have hξ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hξ
  have hδ := succ_mem M hξ
  have hξδ : ξ ∈ δ := ZFSet.mem_insert _ _
  have hξs : ξ ⊆ δ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  let B (x) := branches M hβ hδ n F p (row P.P W x)
  have hBm {a x} (h : a ∈ B x) : a ∈ R.P ∧ ∃ v ∈ P.P, a = restrict v δ ∧
      Protected M hβ n F p v ∧ IsPredenseBelow P (row P.P W x) v := by
    unfold B branches at h
    exact ZFSet.mem_sep.mp h
  have hpR := (csIter_le_restrict L hδ hβ (.refl hp)).mem_left
  have hdR : ξ ∈ dom (restrict p δ) := by
    rw [dom_restrict]
    exact ZFSet.mem_inter.mpr ⟨hdp, hξδ⟩
  have hBd {a x} (h : a ∈ B x) : ξ ∈ dom a := by
    obtain ⟨_, v, -, rfl, hv, -⟩ := hBm h
    exact ((csIterPoset_le_iff L hδ).mp (csIter_le_restrict L hδ hβ hv.1)).2.2.1 hdR
  let A := ZFSet.sep (fun a ↦ ξ ∈ dom a) R.P
  have hA : A ∈ M.carrier := sep_mem_of_definable
    (((Delta0Pred.mem_dom M.model.trans nonempty 0 1).spec
      (trans L.κ_mem hξ)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) R.P_mem
  have hAs : A ⊆ R.P := ZFSet.sep_subset
  have hAd (a) (h : a ∈ A) : ξ ∈ dom a := (ZFSet.mem_sep.mp h).2
  let U := ZFSet.pairSep (fun a x ↦ a ∈ B x) A S
  have hU : U ∈ M.carrier := pairSep_mem
    (definable_branch_pair hξ hp n F (fun η h ↦ (hF η h).1) hW) hA hS
  have hUi {a x} : ZFSet.pair a x ∈ U ↔ a ∈ A ∧ x ∈ S ∧ a ∈ B x := by
    constructor
    · intro h
      obtain ⟨_, ha, _, hx, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hx, h⟩
    exact fun ⟨ha, hx, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, ha, _, hx, rfl, h⟩
  -- evaluate the successful prefixes at a generic for the initial segment
  obtain ⟨G, hG, hgp⟩ := exists_generic M (prev M hξ)
    (csIter_le_restrict L hξ' hδ (.refl hpR)).mem_left
  let N := (M.extend _ hG).carrier
  have hN : TransitiveModel N := (M.extend _ hG).model
  have hs : M.carrier ⊆ N := subset_genericExtension _ hG.one_mem
  let Q := (stage M hξ).eval hG
  have hQ : Q = TreeIteration.poset N := TreeIteration.eval M hξ hG
  let g := graph G ξ A Q.P
  have hg : g ∈ N := graph_mem hG hA hAs hAd Q.P_mem
  let D := ZFSet.pairSep (fun v x ↦ ∃ a ∈ A, ZFSet.pair a x ∈ U ∧ ZFSet.pair a v ∈ g) Q.P S
  have hD : D ∈ N := pairSep_mem ((Delta0Pred.bex_const hN.trans (hs hA)
    ((Delta0Pred.pair_mem_const hN.trans nonempty (hs hU) 0 2).and
      (Delta0Pred.pair_mem_const hN.trans nonempty hg 0 1))).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
        Q.P_mem (hs hS)
  have hDi {v x} : ZFSet.pair v x ∈ D ↔ x ∈ S ∧
      ∃ a ∈ B x, restrict a ξ ∈ G ∧ v = val G (apply a ξ) := by
    constructor
    · intro h
      obtain ⟨_, _, _, hx, he, a, _, hax, hav⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hx, a, (hUi.mp hax).2.2, (mem_graph.mp hav).2.2⟩
    rintro ⟨hx, a, ha, haG, rfl⟩
    have haA : a ∈ A := ZFSet.mem_sep.mpr ⟨(hBm ha).1, hBd ha⟩
    have hv := eval_last hG (hBm ha).1 (hBd ha) haG
    exact ZFSet.mem_pairSep.mpr ⟨_, hv, _, hx, rfl, a, haA, hUi.mpr ⟨haA, hx, ha⟩,
      mem_graph.mpr ⟨haA, hv, haG, rfl⟩⟩
  have hrow {d y z} (hyz : y ⊆ z) (hz : z ∈ S) (h : d ∈ row P.P W y) : d ∈ row P.P W z :=
    ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp h).1, hm _ _ _ (ZFSet.mem_sep.mp h).2 hyz hz⟩
  have hgR : restrict (restrict p δ) ξ ∈ G := hgp
  have hpQ := eval_last hG hpR hdR hgR
  rw [TreeIteration.eval M hξ hG] at hpQ
  obtain ⟨x, hx, hx0, T, hle, C, hC, hc, hCD, hpred⟩ := TreeIteration.SouslinDecides.decide
    (N := N) (D := D) n (hs hS) (hT G hG) hpQ hD (fun r hr y hy ↦ by
      rw [← hQ] at hr
      obtain ⟨t, htp, htG, rfl⟩ := lift_tree hG hpR hdR hgR hr
      have hdt := ((csIterPoset_le_iff L hδ).mp htp).2.2.1 hdR
      let E := ZFSet.sep (fun b ↦ ∃ w ∈ R.P, b = restrict w ξ ∧ R.Le w t ∧
        ∃ z ∈ S, y ⊆ z ∧ ZFSet.pair w z ∈ U) (prev M hξ).P
      have hE : E ∈ M.carrier := by
        have ht := M.model.trans
        have hn := nonempty (M := M.carrier)
        have h := (((Delta0Pred.bex_const ht R.P_mem ((Delta0Pred.isRestrict ht hn 0 2 4).and
          ((R.delta0_le 0 1).and (Delta0Pred.bex_const ht hS
            ((Delta0Pred.subset ht hn 4 0).and
              (Delta0Pred.pair_mem_const ht hn hU 1 0)))))).spec
          (ht R.P_mem htp.mem_left)).spec (ht L.κ_mem hξ)).spec (ht hS hy)
        exact sep_mem_of_definable (h.toDefinable.of_iff fun _ _ ↦ Iff.rfl) (prev M hξ).P_mem
      obtain ⟨b, hbG, hbE, -⟩ := hG.meets_denseBelow htG hE fun b hb hbt ↦ by
        obtain ⟨-, hres, hle, -⟩ := csIterConcat_props L hξ' hδ hξs hb htp.mem_left hbt
        obtain ⟨z, hz, hyz, w, hw, hwB⟩ := hd _ (hle.trans htp) y hy
        have h := csIter_le_restrict L hξ' hδ hw
        rw [hres] at h
        exact ⟨_, ZFSet.mem_sep.mpr ⟨h.mem_left, w, hw.mem_left, rfl, hw.trans hle, z, hz, hyz,
          hUi.mpr ⟨ZFSet.mem_sep.mpr ⟨(hBm hwB).1, hBd hwB⟩, hz, hwB⟩⟩, h⟩
      obtain ⟨-, w, _, rfl, hwt, z, hz, hyz, hwz⟩ := ZFSet.mem_sep.mp hbE
      exact ⟨_, z, hQ ▸ eval_order hG hwt hdt hbG, hz, hyz,
        hDi.mpr ⟨hz, w, (hUi.mp hwz).2.2, hbG, rfl⟩⟩)
    (fun r y z h hyz hz ↦ by
      obtain ⟨hy, a, ha, h⟩ := hDi.mp h
      refine hDi.mpr ⟨hz, a, ?_, h⟩
      obtain ⟨haR, v, hv, he, hprot, hpr⟩ := hBm ha
      unfold B branches
      refine ZFSet.mem_sep.mpr ⟨haR, v, hv, he, hprot, fun w hw ↦ ?_⟩
      obtain ⟨d, hd, hc⟩ := hpr w hw
      exact ⟨d, hrow hyz hz hd, hc⟩) hx₀
  -- cover the evaluated conditions by a countable set of prefixes in the ground model
  have hxM := trans hS hx
  have hBx : B x ∈ M.carrier := branches_mem hδ hp n F (fun η h ↦ (hF η h).1)
    (row_mem P.P_mem hW hxM)
  obtain ⟨f, hf, hfun, hfs⟩ := Singular.select_rel (M := N) hC (hs hBx)
    (R := fun v a ↦ ZFSet.pair a v ∈ g)
    ((Delta0Pred.pair_mem_const hN.trans nonempty hg 1 0).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
    fun v hv ↦ by
      obtain ⟨-, a, ha, h⟩ := hDi.mp (hCD v hv)
      have haA : a ∈ A := ZFSet.mem_sep.mpr ⟨(hBm ha).1, hBd ha⟩
      exact ⟨a, ha, mem_graph.mpr ⟨haA, h.2 ▸ eval_last hG (hBm ha).1 (hBd ha) h.1, h⟩⟩
  obtain ⟨K₀, hK₀, hKc, hKs⟩ := TreeIteration.countable_cover M hξ hG hBx (ran_mem hf)
    (fun a h ↦ let ⟨_, h⟩ := mem_ran.mp h; (ZFSet.pair_mem_prod.mp (hfun.1 h)).2)
    (countable_ran_of_isFunction hf (isFunction_of_isFunc hfun) ((dom_eq_of_isFunc hfun).symm ▸ hc))
  let K := K₀ ∩ B x
  have hK : K ∈ M.carrier := inter_mem hK₀ hBx
  have hKB {a} (h : a ∈ K) : a ∈ B x := (ZFSet.mem_inter.mp h).2
  obtain ⟨r, hr, hkeep, hrK⟩ := pullback_predense hG hpR hdR hgR hK
    (fun a h ↦ (hBm (hKB h)).1) (fun a h ↦ hBd (hKB h)) hle fun v hv ↦ by
      obtain ⟨c, hc, hcomp⟩ := hpred v (hQ ▸ hv)
      have hfc := pair_apply_mem (isFunction_of_isFunc hfun) ((dom_eq_of_isFunc hfun).symm ▸ hc)
      have hgc := (mem_graph.mp (hfs c _ hfc)).2.2
      exact ⟨_, ZFSet.mem_inter.mpr ⟨hKs (mem_ran.mpr ⟨_, hfc⟩),
        (ZFSet.pair_mem_prod.mp (hfun.1 hfc)).2⟩, hgc.1,
        hgc.2 ▸ (show Q.Compat v c from hQ ▸ hcomp)⟩
  -- mix countably many continuations
  have hdefc : Definable2 M.carrier (fun a c ↦ a = restrict c δ ∧ Protected M hβ n F p c ∧
      IsPredenseBelow P (row P.P W x) c) :=
    ((Delta0Pred.isRestrict M.model.trans nonempty 2 0 1).spec
      (csIter_mem_M L hδ)).toDefinable.and
      (((definable_protected hp n F fun η h ↦ (hF η h).1).and
        (definable1_isPredenseBelow P (row_mem P.P_mem hW hxM))).reindex (fun _ ↦ 1))
  obtain ⟨k, hkm, hkf, hks⟩ := Singular.select_rel hK P.P_mem hdefc
    (fun a h ↦ (hBm (hKB h)).2)
  have hran {c} (h : c ∈ ran k) : ∃ a ∈ K, a = restrict c δ ∧ Protected M hβ n F p c ∧
      IsPredenseBelow P (row P.P W x) c := by
    obtain ⟨a, ha⟩ := mem_ran.mp h
    exact ⟨a, (ZFSet.pair_mem_prod.mp (hkf.1 ha)).1, hks a c ha⟩
  have hξβ := ((mem_csIterP L hβ).mp hp).2.2.1 hdp
  have hδβ : δ ⊆ β := fun η hη ↦ by
    rcases ZFSet.mem_insert_iff.mp hη with rfl | h
    · exact hξβ
    exact (csIter_isOrdinal L hβ).isTransitive _ hξβ h
  obtain ⟨q, hq, hres, hqk, hqp⟩ := treeIter_mix_range M (Good := fun _ _ ↦ True) hδ hβ hδβ n F
    hF hp hr (ran_mem hkm) (countable_ran_of_isFunction hkm (isFunction_of_isFunc hkf)
      ((dom_eq_of_isFunc hkf).symm ▸
        isCountableIn_of_subset hK hK₀ (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hKc))
    (fun c h ↦ let ⟨_, _, _, h, _⟩ := hran h; h.1)
    (fun c h ↦ let ⟨_, _, _, h, _⟩ := hran h; h.2)
    ((Delta0Pred.eq (M := M.carrier) nonempty 0 0).toDefinable.of_iff fun _ _ ↦ by simp)
    fun s hs ↦ by
      obtain ⟨a, ha, w, hw, hws, hwa⟩ := hrK s hs
      have hka := pair_apply_mem (isFunction_of_isFunc hkf) ((dom_eq_of_isFunc hkf).symm ▸ ha)
      exact ⟨w, hws, _, mem_ran.mpr ⟨a, hka⟩, (hks a _ hka).1 ▸ hwa, trivial⟩
  refine ⟨x, hx, hx0, q, ⟨hq, hqk⟩, ?_, fun v hv ↦ ?_⟩
  · have hdq := ((csIterPoset_le_iff L hβ).mp hq).2.2.1 hdp
    rw [← hres] at hkeep
    unfold TreeIterKeep at hkeep
    rw [restrict_restrict_of_subset hξs,
      apply_restrict ((mem_csIterP L hβ).mp hq.mem_left).2.1 hdq hξδ,
      apply_restrict ((mem_csIterP L hβ).mp hp).2.1 hdp hξδ] at hkeep
    exact hkeep
  obtain ⟨w, hwv, -, -, c, hc, hwc, -⟩ := hqp v hv
  obtain ⟨-, -, -, -, hpr⟩ := hran hc
  obtain ⟨d, hd, z, hz, hzw, hzd⟩ := hpr w hwc
  exact ⟨d, hd, z, hz, hzw.trans hwv, hzd⟩

end TreeIterLocal

end TopologyByExample.Forcing
