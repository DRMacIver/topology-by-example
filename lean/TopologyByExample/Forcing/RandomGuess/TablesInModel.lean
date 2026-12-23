/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.PPoint.LimitCofinal
public import TopologyByExample.Forcing.ProperModels.TraceReflect
public import TopologyByExample.Forcing.RandomGuess.Tables

/-!
# Tables in an elementary submodel

The notions concerning tables of names are given by bounded formulas. Hence a countable elementary
submodel which contains a table and one of its interpretations also contains a division at an
intermediate stage. We also show that the stages of a countable support iteration are projections.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P P' Q : ForcingPoset V}
  {θ N I C W D E F k k' p r s : ZFSet.{u}}

/-- The submodel contains the poset. -/
structure Has (N : ZFSet.{u}) (P : ForcingPoset V) : Prop where
  carrier : P.P ∈ N
  order : P.le ∈ N

/-- The pairs of a condition and its restriction. -/
noncomputable def resSet (P Q : ForcingPoset V) (k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun r u ↦ u = restrict r k) Q.P P.P

/-- Elements of the set of pairs. -/
theorem mem_resSet (h : Proj P Q k) : ZFSet.pair r s ∈ resSet P Q k ↔
    r ∈ Q.P ∧ s = restrict r k := by
  constructor
  · intro hz
    obtain ⟨_, h1, _, -, he, h2⟩ := ZFSet.mem_pairSep.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2⟩
  · rintro ⟨h1, rfl⟩
    exact ZFSet.mem_pairSep.mpr ⟨r, h1, _, h.res h1, rfl, rfl⟩

/-- The set of natural numbers belongs to the submodel. -/
theorem omega_in (hm : Model V θ N) (hP : Has N P) : ZFSet.omega ∈ N :=
  elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP.carrier⟩

/-- Products of members belong to the submodel. -/
theorem prod_in (hm : Model V θ N) {A B : ZFSet.{u}} (hA : A ∈ N) (hB : B ∈ N) :
    ZFSet.prod A B ∈ N :=
  ProperIteration.prod_mem_submodel hm hA hB

/-- The set of pairs of natural numbers belongs to the submodel. -/
theorem grid_in (hm : Model V θ N) (hP : Has N P) : grid ∈ N :=
  prod_in hm (omega_in hm hP) (omega_in hm hP)

/-- The restriction relation belongs to the submodel. -/
theorem resSet_in (hm : Model V θ N) (hP : Has N P) (hQ : Has N Q) (hk : k ∈ N) :
    resSet P Q k ∈ N := by
  have hkV := hm.trans hk
  exact LaverHitting.reflect_relation hm.mem hm.regular hm.omega hm.elem.2.2 hQ.carrier hP.carrier
    (by zfdef) (pureDelta0_isRestrict 0 1 2).toPureFormula (ρ := fun _ ↦ k) (fun _ ↦ hk)
    fun _ _ _ _ ↦ Iff.rfl

/-- Being a table, by a bounded formula. -/
def TableB (P le J I C W D : ZFSet.{u}) : Prop :=
  (∀ z ∈ D, z ∈ J) ∧
  (∀ p ∈ P, ∀ q ∈ P, ∀ x ∈ I, ∀ a ∈ C, ZFSet.pair q p ∈ le →
    ZFSet.pair p (ZFSet.pair x a) ∈ D → ZFSet.pair q (ZFSet.pair x a) ∈ D) ∧
  (∀ p ∈ P, ∀ x ∈ I, ∀ a ∈ C, ∀ b ∈ C, ZFSet.pair p (ZFSet.pair x a) ∈ D →
    ZFSet.pair p (ZFSet.pair x b) ∈ D → a = b) ∧
  (∀ p ∈ P, ∀ x ∈ I, ∀ a ∈ C, ZFSet.pair p (ZFSet.pair x a) ∈ D → ZFSet.pair x a ∈ W) ∧
  ∀ p ∈ P, ∀ x ∈ I, ∃ q ∈ P, ∃ a ∈ C, ZFSet.pair q p ∈ le ∧ ZFSet.pair q (ZFSet.pair x a) ∈ D

/-- The bounded formula describes tables. -/
theorem tableB_iff : TableB Q.P Q.le (ZFSet.prod Q.P (ZFSet.prod I C)) I C W D ↔
    Table Q I C W D := by
  constructor
  · rintro ⟨h1, h2, h3, h4, h5⟩
    have hs {p x a} (h : ZFSet.pair p (ZFSet.pair x a) ∈ D) : p ∈ Q.P ∧ x ∈ I ∧ a ∈ C := by
      obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (h1 _ h)
      exact ⟨h1, ZFSet.pair_mem_prod.mp h2⟩
    refine ⟨fun z hz ↦ h1 z hz, fun {p q x} hle h ↦ ?_, fun h h' ↦ ?_, fun h ↦ ?_,
      fun p hp x hx ↦ ?_⟩
    · obtain ⟨-, hz⟩ := ZFSet.pair_mem_prod.mp (h1 _ h)
      obtain ⟨y, hy, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz
      exact h2 p hle.mem_right q hle.mem_left y hy a ha hle h
    · exact h3 _ (hs h).1 _ (hs h).2.1 _ (hs h).2.2 _ (hs h').2.2 h h'
    · exact h4 _ (hs h).1 _ (hs h).2.1 _ (hs h).2.2 h
    · obtain ⟨q, -, a, -, h⟩ := h5 p hp x hx
      exact ⟨q, a, h⟩
  · intro h
    refine ⟨fun z hz ↦ h.sub hz, fun p _ q _ x _ a _ hle ↦ h.down hle,
      fun p _ x _ a _ b _ ↦ h.unique, fun p _ x _ a _ ↦ h.small, fun p hp x hx ↦ ?_⟩
    obtain ⟨q, a, h1, h2⟩ := h.dense p hp x hx
    exact ⟨q, h1.mem_left, a, (h.mem h2).2.2, h1, h2⟩

/-- Interpretation, by a bounded formula. -/
def ReadsB (O G C PP Pl QP Ql R E D s r : ZFSet.{u}) : Prop :=
  ∀ i ∈ O, ∀ s' ∈ PP, ZFSet.pair s' s ∈ Pl → ∃ r' ∈ QP, ZFSet.pair r' r ∈ Ql ∧
    ∃ t ∈ PP, ZFSet.pair r' t ∈ R ∧ ZFSet.pair t s' ∈ Pl ∧ ∀ e ∈ i, ∀ m ∈ i, ∃ a ∈ C,
      ∃ x ∈ G, x = ZFSet.pair e m ∧ ZFSet.pair t (ZFSet.pair x a) ∈ E ∧
        ZFSet.pair r' (ZFSet.pair x a) ∈ D

/-- The bounded formula describes interpretations. -/
theorem readsB_iff (h : Proj P Q k) : ReadsB ZFSet.omega grid C P.P P.le Q.P Q.le (resSet P Q k)
    E D s r ↔ Reads C P Q k E D s r := by
  refine forall₂_congr fun i hi ↦ forall₂_congr fun s' _ ↦ imp_congr_right fun _ ↦
    exists_congr fun r' ↦ and_congr_right fun hr' ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨t, -, h1, h2, h3⟩
    obtain rfl := ((mem_resSet h).mp h1).2
    refine ⟨h2, fun e he m hm ↦ ?_⟩
    obtain ⟨a, ha, x, -, rfl, h4⟩ := h3 e he m hm
    exact ⟨a, ha, h4⟩
  · rintro ⟨h2, h3⟩
    refine ⟨_, h.res hr', (mem_resSet h).mpr ⟨hr', rfl⟩, h2, fun e he m hm ↦ ?_⟩
    obtain ⟨a, ha, h4⟩ := h3 e he m hm
    have hs {x : ZFSet.{u}} (hx : x ∈ i) : x ∈ ZFSet.omega :=
      isOrdinal_omega.isTransitive _ hi hx
    exact ⟨a, ha, _, ZFSet.pair_mem_prod.mpr ⟨hs he, hs hm⟩, rfl, h4⟩

/-- **Division at an intermediate stage in the submodel.** -/
theorem exists_divide_mem (hm : Model V θ N) (hP : Has N P) (hP' : Has N P') (hQ : Has N Q)
    (hk : k ∈ N) (hk' : k' ∈ N) (hkk : k ⊆ k') (h₁ : Proj P P' k) (h₂ : Proj P' Q k')
    (hC : C ∈ N) (hW : W ∈ N) (hD : Table Q grid C W D) (hDN : D ∈ N) (hE : Table P grid C W E)
    (hEN : E ∈ N) (hp : p ∈ Q.P) (hpN : p ∈ N) (hs : restrict p k ∈ N) (hs' : restrict p k' ∈ N)
    (hr : Reads C P Q k E D (restrict p k) p) :
    ∃ E' ∈ N, Table P' grid C W E' ∧ Reads C P' Q k' E' D (restrict p k') p ∧
      Reads C P P' k E E' (restrict p k) (restrict p k') := by
  obtain ⟨E', hE', h1, h2, h3⟩ := exists_divide (hm.trans hk) (hm.trans hk') hkk h₁ h₂
    (hm.trans hC) hD (hm.trans hDN) hE (hm.trans hEN) hp hr
  have hne : ∃ a, a ∈ N := ⟨_, hk⟩
  have hω := omega_in hm hP
  have hg := grid_in hm hP
  have hR₁ := resSet_in hm hP hP' hk
  have hR₂ := resSet_in hm hP' hQ hk'
  obtain ⟨hPc, hPo⟩ := hP
  obtain ⟨hPc', hPo'⟩ := hP'
  obtain ⟨hQc, hQo⟩ := hQ
  have hJ := prod_in hm hPc' (prod_in hm hg hC)
  obtain ⟨X, hX, h4, h5, h6⟩ := exists_mem_model hm hJ (R := fun X ↦
    TableB P'.P P'.le (ZFSet.prod P'.P (ZFSet.prod grid C)) grid C W X ∧
    ReadsB ZFSet.omega grid C P'.P P'.le Q.P Q.le (resSet P' Q k') X D (restrict p k') p ∧
    ReadsB ZFSet.omega grid C P.P P.le P'.P P'.le (resSet P P' k) E X (restrict p k)
      (restrict p k')) (by unfold TableB ReadsB; bdef hne) hE' h1.sub
    ⟨tableB_iff.mpr h1, (readsB_iff h₂).mpr h2, (readsB_iff h₁).mpr h3⟩
  exact ⟨X, hX, tableB_iff.mp h4, (readsB_iff h₂).mp h5, (readsB_iff h₁).mp h6⟩

/-- The stages of a countable support iteration are projections. -/
theorem proj_stage {M : CTM.{u}} {κ β : ZFSet.{u}} (S : CSIterSpec M κ) (hk : k ∈ insert κ κ)
    (hβ : β ∈ insert κ κ) (hkβ : k ⊆ β) : Proj (csIterPoset M S hk) (csIterPoset M S hβ) k where
  res := res_mem hk
  mono := csIter_le_restrict S hk hβ
  meet {r s} hr hs := by
    obtain ⟨h0, h1, h2, -⟩ := csIterConcat_props S hk hβ hkβ hs.mem_left hr hs
    refine ⟨_, h2, h1, fun x hx hxs ↦ le_of_tail hx.mem_left h0 (h1.symm ▸ hxs) ?_⟩
    intro γ hg hnk hd hi K hK hxK
    have hsk := ((mem_csIterP S hk).mp hs.mem_left).2.2.1
    have hmem {v : ZFSet.{u}} : ZFSet.pair γ v ∈ csIterConcat s k r ↔ ZFSet.pair γ v ∈ r := by
      unfold csIterConcat
      rw [ZFSet.mem_union, ZFSet.mem_sep]
      constructor
      · rintro (h | h)
        · exact (hnk (hsk (mem_dom.mpr ⟨v, h⟩))).elim
        · exact h.1
      · exact fun h ↦ .inr ⟨h, γ, v, rfl, hnk⟩
    have hdr : γ ∈ dom r := by
      obtain ⟨v, hv⟩ := mem_dom.mp hd
      exact mem_dom.mpr ⟨v, hmem.mp hv⟩
    have he : apply (csIterConcat s k r) γ = apply r γ := by
      have hfr := ((mem_csIterP S hβ).mp hr).2.1
      have hfc := ((mem_csIterP S hβ).mp h0).2.1
      exact apply_eq_of_mem hfc (hmem.mpr (pair_apply_mem hfr hdr))
    rw [he]
    exact eval_le hx hg hdr hK hxK
  top {s} hs := by
    have h : restrict (csIterPoset M S hβ).one k = (csIterPoset M S hk).one :=
      (ZFSet.eq_empty _).mpr fun z hz ↦ ZFSet.notMem_empty z (mem_restrict.mp hz).1
    rw [h]
    exact (csIterPoset M S hk).le_one s hs

end TopologyByExample.Forcing.RandomGuess
