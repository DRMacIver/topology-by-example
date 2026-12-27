/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideLink
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Successor
public import TopologyByExample.Forcing.Capture.Signs.Stages.SubsetCodes
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.TestSystems.Submodels

/-!
# The generic submodel at a successor stage

An extension by a successor stage of the iteration is an extension by the preceding
stage followed by an extension by the last order. The generic submodel for the
successor stage has the same subsets of any set `S` as the iterated generic submodel,
provided that the names of the entries of the last order belong to the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

open TransitiveModel Elementary CaptureEvents CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {f j X S θ K : ZFSet.{u}}
  {I : C.Iter f (insert j j)} {W : I.prev.poset.Name} (B : GuideLink I W X)
  {y : Set ZFSet.{u}} (hy : IsGeneric I.poset y)
  {Q : ForcingPoset (M.extend _ (I.prev_generic hy)).carrier}
  (hQ : GuideCover Q C.indices (W.eval (I.prev_generic hy)))

/-- The filter on the last order given by a generic filter for the successor stage. -/
def last : Set ZFSet.{u} := (B.lastMap (I.prev_generic hy) hQ).dense.image y

theorem last_generic : IsGeneric Q (B.last hy hQ) :=
  (B.lastMap (I.prev_generic hy) hQ).dense.image_generic
    (I.quotient_generic I.prev (subset_insert_self j) hy)

/-- The extension by the successor stage is the iterated extension. -/
theorem extension_eq : (M.extend _ hy).carrier =
    ((M.extend _ (I.prev_generic hy)).extend _ (B.last_generic hy hQ)).carrier :=
  (I.quotient_extension I.prev (subset_insert_self j) hy).trans
    ((B.lastMap (I.prev_generic hy) hQ).dense.extension
      (I.quotient_generic I.prev (subset_insert_self j) hy))

include B in
/-- A condition of the successor stage is in the generic filter if and only if both of
its parts are in the two generic filters. -/
theorem mem_iff_parts {p : ZFSet.{u}} (hp : p ∈ I.poset.P) :
    p ∈ y ↔ restrict p j ∈ C.project j y ∧
      ∀ e, ZFSet.pair j e ∈ p → val (C.project j y) (apply X e) ∈ B.last hy hQ := by
  let m := B.lastMap (I.prev_generic hy) hQ
  have hv := I.mem_iff.mp hp
  have hi := m.dense.inverse_image (I.quotient_generic I.prev (subset_insert_self j) hy)
  have h : p ∈ y ↔ restrict p j ∈ C.project j y ∧ m.read p ∈ B.last hy hQ := by
    constructor
    · intro h
      rw [← hi] at h
      exact ⟨((I.mem_quotient I.prev (I.prev_generic hy)).mp h.1).2, h.2⟩
    · intro h
      rw [← hi]
      exact ⟨(I.mem_quotient I.prev (I.prev_generic hy)).mpr ⟨hv, h.1⟩, h.2⟩
  rw [h]
  refine and_congr_right fun _ ↦ ?_
  by_cases hd : j ∈ dom p
  · rw [m.read_of_mem hd]
    refine ⟨fun h e he ↦ apply_eq_of_mem hv.fn he ▸ h, fun h ↦ h _ (pair_apply_mem hv.fn hd)⟩
  rw [m.read_of_notMem hd]
  exact iff_of_true (B.last_generic hy hQ).one_mem
    fun e he ↦ (hd (mem_dom.mpr ⟨e, he⟩)).elim

end TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

namespace TopologyByExample.Forcing.Elementary

open TransitiveModel

/-- A submodel contains the image of each of its elements under each of its functions. -/
theorem ElemModel.image_mem {V : Set ZFSet.{u}} [TransitiveModel V] {θ K f A : ZFSet.{u}}
    (h : CountableElemModel V θ K) (hf : f ∈ K) (hA : A ∈ K) :
    ∃ Y ∈ K, ∀ z, z ∈ Y ↔ ∃ x ∈ A, z = apply f x := by
  have hm : PPointLimit.Model V θ K :=
    ⟨h.mem, h.regular, h.large, h.toIsCountableElemSubmodel⟩
  have hl : ∀ x ∈ [f], x ∈ K := by simp [hf]
  refine NoNewReals.image_mem_model hm (F := apply f) (pure_apply 2 1 0).toPureFormula hl
    (fun x hx ↦ apply_mem (h.inside hf) hx) (fun x hx ↦ ?_) (fun _ _ _ _ ↦ Iff.rfl)
    (fun _ _ _ _ ↦ Iff.rfl) hA
  refine h.subset (apply_mem (h.inside hf) ((mem_heredCardLtIn h.mem h.regular.1).mp hx).1)
    (h.sUnion (h.sUnion (h.sUnion (h.member hf)))) fun z hz ↦ ?_
  obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp hz
  have hpair := (ZFSet.mem_sep.mp hy).2
  exact ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sUnion.mpr ⟨({x, y} : ZFSet.{u}),
    ZFSet.mem_sUnion.mpr ⟨ZFSet.pair x y, hpair, ZFSet.mem_pair.mpr (.inr rfl)⟩,
    ZFSet.mem_pair.mpr (.inr rfl)⟩, hzy⟩

end TopologyByExample.Forcing.Elementary

namespace TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

open TransitiveModel Elementary CaptureEvents CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {f j X S θ K E : ZFSet.{u}}
  {I : C.Iter f (insert j j)} {W : I.prev.poset.Name} (B : GuideLink I W X)
  {y : Set ZFSet.{u}} (hy : IsGeneric I.poset y)
  {Q : ForcingPoset (M.extend _ (I.prev_generic hy)).carrier}
  (hQ : GuideCover Q C.indices (W.eval (I.prev_generic hy)))

/-- Every subset of `S` in the generic submodel of the successor stage belongs to the
iterated generic submodel. -/
theorem subset_mem_iterated (h : ForcingModel I.poset θ K)
    (h' : ForcingModel I.prev.poset θ K) (hk : IsCountableIn M.carrier K)
    (hc' : HasCCC M.carrier I.prev.poset) (hcQ : HasCCC _ Q)
    (hq : ForcingModel Q θ (genericSubmodel I.prev.poset K (C.project j y)))
    (hj : j ∈ K) (hX : X ∈ K) (hN : entries M.carrier true ∈ K) (hS : S ∈ K)
    (hE : E ∈ genericSubmodel I.poset K y) (hs : E ⊆ S) :
    E ∈ genericSubmodel Q (genericSubmodel I.prev.poset K (C.project j y))
      (B.last hy hQ) := by
  have hg := I.prev_generic hy
  have hh := B.last_generic hy hQ
  obtain ⟨F, hF, hFc, rfl⟩ := h.exists_code hk hy hS hE hs
  have hm : PPointLimit.Model M.carrier θ K :=
    ⟨h.mem, h.regular, h.large, (h.toCountable hk).toIsCountableElemSubmodel⟩
  obtain ⟨A, hA, hAm⟩ := ElemModel.image_mem (h.toCountable hk) hX hN
  have hAn : ∀ x ∈ A, IsName I.prev.poset.P x := fun x hx ↦ by
    obtain ⟨e, he, rfl⟩ := (hAm x).mp hx
    exact (B.table.names.name he).isName
  obtain ⟨Y, hY, hYn, hYm⟩ := NoNewReals.exists_evalName hm h'.one hA hAn
  replace hYm := hYm _ hg
  let N := genericSubmodel I.prev.poset K (C.project j y)
  let L := genericSubmodel Q N (B.last hy hQ)
  have el : ElemModel _ θ L := hq.lift hcQ hh
  have hn := h'.lift_countable hc' hg hk
  have hm' : PPointLimit.Model _ θ N :=
    ⟨hn.mem, hn.regular, hn.large, hn.toIsCountableElemSubmodel⟩
  have up' {x} (hx : x ∈ N) : x ∈ L := RandomGuess.sub_extend hm' hq.one hh.one_mem hh hx
  have up {x} (hx : x ∈ K) : x ∈ L := up' (RandomGuess.sub_extend hm h'.one hg.one_mem hg hx)
  have hYL : val (C.project j y) Y ∈ L :=
    up' ((mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨Y, hY, hYn, rfl⟩)
  have hgL : genericSet I.prev.poset (C.project j y) ∈ L :=
    up' (RandomGuess.genericSet_extend hm h'.one hg.one_mem h'.points hg)
  have hhL : genericSet Q (B.last hy hQ) ∈ L :=
    RandomGuess.genericSet_extend hm' hq.one hh.one_mem hq.points hh
  have hAL := up hA
  have hXL := up hX
  have hNL := up hN
  have hSL := up hS
  have hFL := up hF
  have hjL := up hj
  have hPL := up h.points
  have key (s : ZFSet.{u}) : Happens F y s ↔ ∃ p ∈ I.poset.P, ZFSet.pair p s ∈ F ∧
      (∃ r ∈ genericSet I.prev.poset (C.project j y), (∀ z ∈ r, z ∈ p) ∧
        ∀ z ∈ p, z ∈ r ∨ ∃ e ∈ entries M.carrier true, z = ZFSet.pair j e) ∧
      ∀ e ∈ entries M.carrier true, ZFSet.pair j e ∈ p → ∃ a ∈ A, a = apply X e ∧
        ∃ t ∈ genericSet Q (B.last hy hQ), ZFSet.pair a t ∈ val (C.project j y) Y := by
    have hval {e t} (he : e ∈ entries M.carrier true) :
        ZFSet.pair (apply X e) t ∈ val (C.project j y) Y ↔ t = val (C.project j y) (apply X e) := by
      rw [hYm]
      refine ⟨fun ⟨x, _, h⟩ ↦ ?_, fun h ↦ ⟨_, (hAm _).mpr ⟨e, he, rfl⟩, h ▸ rfl⟩⟩
      obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
      rw [h₂, h₁]
    have hiff {p} (hp : p ∈ I.poset.P) : p ∈ y ↔
        (∃ r ∈ genericSet I.prev.poset (C.project j y), (∀ z ∈ r, z ∈ p) ∧
          ∀ z ∈ p, z ∈ r ∨ ∃ e ∈ entries M.carrier true, z = ZFSet.pair j e) ∧
        ∀ e ∈ entries M.carrier true, ZFSet.pair j e ∈ p → ∃ a ∈ A, a = apply X e ∧
          ∃ t ∈ genericSet Q (B.last hy hQ),
            ZFSet.pair a t ∈ val (C.project j y) Y := by
      have hv := I.mem_iff.mp hp
      have hent {e} (he : ZFSet.pair j e ∈ p) : e ∈ entries M.carrier true :=
        (ZFSet.pair_mem_prod.mp (hv.sub he)).2
      rw [B.mem_iff_parts hy hQ hp]
      refine and_congr ⟨fun hr ↦ ⟨_, (mem_genericSet hg.subset).mpr hr,
        fun z hz ↦ (mem_restrict.mp hz).1, fun z hz ↦ ?_⟩, fun ⟨r, hr, hrp, hpr⟩ ↦ ?_⟩
        ⟨fun h e he hep ↦ ⟨_, (hAm _).mpr ⟨e, he, rfl⟩, rfl, _,
          (mem_genericSet hh.subset).mpr (h e hep), (hval he).mpr rfl⟩, fun h e hep ↦ ?_⟩
      · obtain ⟨a, ha, e, he, rfl⟩ := ZFSet.mem_prod.mp (hv.sub hz)
        rcases ZFSet.mem_insert_iff.mp (hv.bound (mem_dom.mpr ⟨e, hz⟩)) with rfl | haj
        · exact .inr ⟨e, he, rfl⟩
        exact .inl (pair_mem_restrict.mpr ⟨hz, haj⟩)
      · have hr' := (mem_genericSet hg.subset).mp hr
        have hrv := I.prev.mem_iff.mp (hg.subset hr')
        suffices restrict p j = r from this ▸ hr'
        ext z
        refine ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
        · obtain ⟨hz, a, ha, b, rfl⟩ := mem_restrict.mp hz
          refine (hpr _ hz).resolve_right fun ⟨e, _, he⟩ ↦ ?_
          exact ZFSet.mem_irrefl j ((ZFSet.pair_inj.mp he).1 ▸ ha)
        obtain ⟨a, _, e, _, rfl⟩ := ZFSet.mem_prod.mp (hrv.sub hz)
        exact pair_mem_restrict.mpr ⟨hrp _ hz, hrv.bound (mem_dom.mpr ⟨e, hz⟩)⟩
      · obtain ⟨a, _, rfl, t, ht, hat⟩ := h e (hent hep) hep
        exact (hval (hent hep)).mp hat ▸ (mem_genericSet hh.subset).mp ht
    refine ⟨fun ⟨p, hp, hps⟩ ↦ ⟨p, hy.subset hp, hps, (hiff (hy.subset hp)).mp hp⟩,
      fun ⟨p, hp, hps, h⟩ ↦ ⟨p, (hiff hp).mpr h, hps⟩⟩
  have hsep : ZFSet.sep (fun s ↦ ∃ p ∈ I.poset.P, ZFSet.pair p s ∈ F ∧
      (∃ r ∈ genericSet I.prev.poset (C.project j y), (∀ z ∈ r, z ∈ p) ∧
        ∀ z ∈ p, z ∈ r ∨ ∃ e ∈ entries M.carrier true, z = ZFSet.pair j e) ∧
      ∀ e ∈ entries M.carrier true, ZFSet.pair j e ∈ p → ∃ a ∈ A, a = apply X e ∧
        ∃ t ∈ genericSet Q (B.last hy hQ), ZFSet.pair a t ∈ val (C.project j y) Y) S ∈ L := by
    generalize val (C.project j y) Y = Y' at *
    generalize genericSet I.prev.poset (C.project j y) = g at *
    generalize genericSet Q (B.last hy hQ) = t at *
    generalize entries M.carrier true = T at *
    generalize I.poset.P = P at *
    elem_sep_mem [pure_apply]
  convert hsep using 1
  exact ZFSet.ext fun s ↦ by rw [eval, ZFSet.mem_sep, ZFSet.mem_sep, key]

end TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink
