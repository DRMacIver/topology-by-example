/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.SuccessorModel
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.GoodBook
public import TopologyByExample.Forcing.Layer029

/-!
# The last order in the generic submodel

Let `K` be an elementary submodel containing a successor stage of the iteration and the
names for its guides and entries. The generic submodel for the preceding stage then
contains the last order, and it is an elementary submodel to which the lifting theorem
for this order applies.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-- If the power set of `b` is small and `a` injects into `b`, then the power set of `a`
is small. -/
theorem HThetaSize.powerset_of_injection {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ a b : ZFSet.{u}} (s : HThetaSize V θ) (ha : a ∈ HThetaSpace V θ) (hb : b ∈ V)
    (hi : HasInjectionIn V a b) (hp : powersetIn V b ∈ HThetaSpace V θ) :
    powersetIn V a ∈ HThetaSpace V θ := by
  have haV := s.mem_V ha
  obtain ⟨-, κ, hκ, hc⟩ := (mem_heredCardLtIn s.mem s.regular.1).mp hp
  have hpb := powersetIn_mem hb
  refine s.powerset_of_card ha ⟨κ, hκ, ?_⟩
  exact hasInjectionIn_trans (powersetIn_mem haV) (tc_mem hpb) (trans s.mem hκ)
    (hasInjectionIn_trans (powersetIn_mem haV) hpb (tc_mem hpb)
      (hasInjectionIn_powersetIn_of_hasInjectionIn haV hb hi)
      (hasInjectionIn_of_subset hpb (subset_tc _))) hc

end TopologyByExample.Forcing.Elementary

namespace TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

open TransitiveModel Elementary CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {f j X θ K : ZFSet.{u}}
  {I : C.Iter f (insert j j)} {W : I.prev.poset.Name} (B : GuideLink I W X)
  {G : Set ZFSet.{u}} (hg : IsGeneric I.prev.poset G)
  {Q : ForcingPoset (M.extend _ hg).carrier} (hQ : GuideCover Q C.indices (W.eval hg))
include B hQ

/-- The generic submodel for the preceding stage contains the last order. -/
theorem forcingModel (h : ForcingModel I.poset θ K) (h' : ForcingModel I.prev.poset θ K)
    (hk : IsCountableIn M.carrier K) (hc : HasCCC M.carrier I.prev.poset)
    (hX : X ∈ K) (hN : entries M.carrier true ∈ K) :
    ForcingModel Q θ (genericSubmodel I.prev.poset K G) := by
  have hm : PPointLimit.Model M.carrier θ K :=
    ⟨h.mem, h.regular, h.large, (h.toCountable hk).toIsCountableElemSubmodel⟩
  obtain ⟨A, hA, hAm⟩ := ElemModel.image_mem (h.toCountable hk) hX hN
  have hAn : ∀ x ∈ A, IsName I.prev.poset.P x := fun x hx ↦ by
    obtain ⟨e, he, rfl⟩ := (hAm x).mp hx
    exact (B.table.names.name he).isName
  obtain ⟨Y, hY, hYn, hYm⟩ := NoNewReals.exists_evalName hm h'.one hA hAn
  replace hYm := hYm _ hg
  let N := genericSubmodel I.prev.poset K G
  have el : ElemModel _ θ N := h'.lift hc hg
  have hYN : val G Y ∈ N := (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨Y, hY, hYn, rfl⟩
  have up {x} (hx : x ∈ K) : x ∈ N := RandomGuess.sub_extend hm h'.one hg.one_mem hg hx
  have hAN := up hA
  have hUN := el.sUnion_mem (el.sUnion_mem hYN)
  let m := B.lastMap hg hQ
  have hP : Q.P ∈ N := by
    have he : Q.P = ZFSet.sep (fun t ↦ ∃ a ∈ A, ZFSet.pair a t ∈ val G Y)
        (ZFSet.sUnion (ZFSet.sUnion (val G Y))) := by
      ext t
      rw [ZFSet.mem_sep]
      constructor
      · intro ht
        obtain ⟨e, he, rfl⟩ := m.entry ht
        have ha := (hAm _).mpr ⟨e, he, rfl⟩
        have hp := (hYm _).mpr ⟨_, ha, rfl⟩
        exact ⟨ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_, hp,
          ZFSet.mem_pair.mpr (.inr rfl)⟩, ZFSet.mem_pair.mpr (.inr rfl)⟩, _, ha, hp⟩
      rintro ⟨-, a, ha, hp⟩
      obtain ⟨x, hx, hxa⟩ := (hYm _).mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxa
      obtain ⟨e, he, rfl⟩ := (hAm _).mp hx
      exact m.condition he
    rw [he]
    generalize val G Y = Y' at *
    elem_sep_mem
  have hprod := el.prod_mem hP hP
  have hle : Q.le ∈ N := by
    have he : Q.le = ZFSet.sep (fun z ↦ ∃ p ∈ Q.P, ∃ q ∈ Q.P, z = ZFSet.pair p q ∧
        ∀ x ∈ p, x ∈ q) (ZFSet.prod Q.P Q.P) := by
      ext z
      rw [ZFSet.mem_sep]
      constructor
      · intro hz
        obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hz)
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, p, hp, q, hq, rfl,
          (hQ.order.le_iff hp hq).mp hz⟩
      rintro ⟨-, p, hp, q, hq, rfl, h⟩
      exact (hQ.order.le_iff hp hq).mpr h
    rw [he]
    generalize Q.P = P at *
    elem_sep_mem
  have hone : Q.one ∈ N := by
    have he : Q.one = ZFSet.sUnion Q.P := ZFSet.ext fun z ↦
      ⟨fun h ↦ ZFSet.mem_sUnion.mpr ⟨_, Q.one_mem_P, h⟩, fun h ↦ by
        obtain ⟨p, hp, hz⟩ := ZFSet.mem_sUnion.mp h
        exact (hQ.order.le_iff hp Q.one_mem_P).mp (Q.le_one p hp) hz⟩
    exact he ▸ el.sUnion_mem hP
  refine { el with points := hP, order := hle, one := hone, power := ?_ }
  have hNM := h.inside hN
  have hpush : HasInjectionIn M.carrier (ZFSet.prod (entries M.carrier true) I.prev.poset.P)
      I.poset.P := by
    refine hasInjectionIn_of_uniqueCode (prod_mem hNM I.prev.poset.P_mem) I.poset.P_mem
      (R := fun z q ↦ ∃ e ∈ entries M.carrier true, ∃ p ∈ I.prev.poset.P,
        z = ZFSet.pair e p ∧ (∀ x ∈ p, x ∈ q) ∧ ZFSet.pair j e ∈ q ∧
          ∀ x ∈ q, x ∈ p ∨ x = ZFSet.pair j e) ?_ ?_ ?_
    · have hP := I.prev.poset.P_mem
      have hj : j ∈ M.carrier := trans I.mem (ZFSet.mem_insert j j)
      zfdef
    · intro z hz
      obtain ⟨e, he, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
      exact ⟨_, I.mem_iff.mpr ((I.prev.mem_iff.mp hp).push I.last_mem he), e, he, p, hp, rfl,
        fun _ h ↦ ZFSet.mem_union.mpr (.inl h), push_pair,
        fun _ h ↦ (ZFSet.mem_union.mp h).imp_right ZFSet.mem_singleton.mp⟩
    have key {q e p : ZFSet.{u}} (h₁ : ∀ x ∈ p, x ∈ q) (h₂ : ZFSet.pair j e ∈ q)
        (h₃ : ∀ x ∈ q, x ∈ p ∨ x = ZFSet.pair j e) : q = push j p e := ZFSet.ext fun x ↦
      ⟨fun h ↦ ZFSet.mem_union.mpr ((h₃ x h).imp_right ZFSet.mem_singleton.mpr), fun h ↦
        (ZFSet.mem_union.mp h).elim (h₁ x) fun h ↦ ZFSet.mem_singleton.mp h ▸ h₂⟩
    rintro _ - _ - q - ⟨e, he, p, hp, rfl, a₁, a₂, a₃⟩ ⟨e', he', p', hp', rfl, b₁, b₂, b₃⟩
    have h := (key a₁ a₂ a₃).symm.trans (key b₁ b₂ b₃)
    have h₁ := congrArg (restrict · j) h
    have h₂ := congrArg (apply · j) h
    simp only [push_cut (I.prev.mem_iff.mp hp), push_cut (I.prev.mem_iff.mp hp')] at h₁
    simp only [push_apply (I.prev.mem_iff.mp hp) I.last_mem he,
      push_apply (I.prev.mem_iff.mp hp') I.last_mem he'] at h₂
    rw [h₁, h₂]
  have hpow := h.toHThetaSize.powerset_of_injection
    (h.member ((h.toElemModel).prod_mem hN h'.points)) I.poset.P_mem hpush h.power
  have hext := CaptureSymmetry.powerset_mem_heredCardLtIn_ext M I.prev.poset h.mem h.regular
    h.omega (h.member hN) h'.power hpow hg
  refine el.toHThetaSize.powerset_of_injection (el.member hP) (el.inside (up hN)) ?_ hext
  have hXV := el.inside (up hX)
  have hYV := el.inside hYN
  refine hasInjectionIn_of_uniqueCode (el.inside hP) (el.inside (up hN))
    (R := fun t e ↦ ∃ a ∈ (M.extend _ hg).carrier, a = apply X e ∧ ZFSet.pair a t ∈ val G Y)
    ?_ ?_ ?_
  · zfdef [apply_def (V := (M.extend _ hg).carrier)]
  · intro t ht
    obtain ⟨e, he, rfl⟩ := m.entry ht
    exact ⟨e, he, _, apply_mem hXV (trans (el.inside (up hN)) he), rfl,
      (hYm _).mpr ⟨_, (hAm _).mpr ⟨e, he, rfl⟩, rfl⟩⟩
  rintro t - t' - e - ⟨_, -, rfl, h⟩ ⟨_, -, rfl, h'⟩
  obtain ⟨x, -, hx⟩ := (hYm _).mp h
  obtain ⟨x', -, hx'⟩ := (hYm _).mp h'
  obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp hx
  obtain ⟨h₂, rfl⟩ := ZFSet.pair_inj.mp hx'
  rw [← h₁, h₂]

end TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink
