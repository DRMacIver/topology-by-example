/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.PatternElements
public import TopologyByExample.Forcing.Capture.Iteration.Pure.PatternTruth
public import TopologyByExample.Forcing.Capture.Iteration.Pure.PureHom
public import TopologyByExample.Forcing.Model.Elements

/-!
# Interpreting a pure projection at the final guide

At a fixed assignment of the tail, interpret the upper event on the
inverse image of a generic of the last forcing. A projected event holds
precisely when a member of the selected guide forces this interpretation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

open TransitiveModel CaptureEvents CapturePatterns

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G H : Set ZFSet.{u}}
  {j f X k s T t E : ZFSet.{u}} {I : C.Iter f (insert j j)} {W : I.prev.poset.Name}
  (B : GuideLink I W X) (hg : IsGeneric I.prev.poset G)
  {Q : ForcingPoset (M.extend _ hg).carrier} (hQ : GuideCover Q C.indices (W.eval hg))

/-- Interpret an assertion with the given suffix, after pulling the last
coordinate back to the iteration. -/
def assigned (s : ZFSet.{u}) (x : Q.Generics) : Set ZFSet.{u} :=
  joint ((B.lastMap hg hQ).dense.inverse x.val) (C.follows (insert j j) s)

theorem assigned_filter (hs : C.Pattern j s) (x : Q.Generics) :
    IsFilter I.augmented (B.assigned hg hQ s x) :=
  joint_filter (I.from_quotient I.prev (subset_insert_self _) hg
    ((B.lastMap hg hQ).dense.inverse_generic x.property)).toIsFilter
    ((hs.tail I.prev.mem I.mem (subset_insert_self _)).follows_filter I.mem)

/-- The assertion represented by an arbitrary decision slice is the original
assertion at the full assignment. -/
private theorem slice_iff {A y : ZFSet.{u}} (hc : C.Sound f (insert j j))
    (hs : C.Pattern (insert j j) s) (hT : T ∈ M.carrier) (ht : t ∈ T)
    (he : Code I.augmented T E) (D : I.Decision E t A)
    (hy : y ∈ C.tails (insert j j)) (hys : y ⊆ s) (hd : Spans (ran A) y)
    (x : Q.Generics) :
    Happens ((B.lastMap hg hQ).dense.pull T (I.slice y T E)) x.val t ↔
      Happens E (B.assigned hg hQ s x) t := by
  have hG := I.from_quotient I.prev (subset_insert_self _) hg
    ((B.lastMap hg hQ).dense.inverse_generic x.property)
  rw [(B.lastMap hg hQ).dense.happens_pull x.property ht]
  refine Iff.trans ?_ (I.seen_joint hG hs hc (trans hT ht) he)
  refine ⟨fun ⟨p, hp, ha⟩ ↦ ⟨_, hp, (D.supported_slice hs.fn hy hys hd he ht).mpr
    ((I.slice_code hy hT he).forces ha)⟩, ?_⟩
  rintro ⟨p, hp, hw⟩
  exact ((D.supported_slice hs.fn hy hys hd he ht).mp hw).truth
    (I.slice_code hy hT he).mem (trans hT ht) hG hp

/-- A matching witness is exactly truth below a guide condition. -/
theorem witness_iff (hc : C.Sound f (insert j j)) (hs : C.Pattern j s)
    (hk : k ∈ C.indices) (hsk : ZFSet.pair j k ∈ s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (he : Code I.augmented T E) :
    I.Witness j G s E t ↔ ∃ p ∈ apply (W.eval hg) k,
      ∀ x : Q.Generics, p ∈ x.val → Happens E (B.assigned hg hQ s x) t := by
  have hs' := hs.tail I.prev.mem I.mem (subset_insert_self _)
  obtain ⟨A, D⟩ := I.decision he.mem (trans hT ht)
  obtain ⟨y, hy, hys, hd⟩ := hs'.spans D hc
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hp := (B.lastMap hg hQ).dense.pull_code (hv hT) (hv (I.slice_code hy hT he).mem)
  have h := B.value_iff hg hQ hs.fn hk hsk hT ht (I.slice_code hy hT he)
  simp only [← D.supported_slice hs.fn hy hys hd he ht] at h
  refine h.symm.trans ?_
  have hr := B.slice_iff hg hQ hc hs' hT ht he D hy hys hd
  constructor
  · rintro ⟨p, -, hu, hf⟩
    exact ⟨p, hu, fun x hx ↦ (hr x).mp
      (hf.truth hp.mem (hv (trans hT ht)) x.property hx)⟩
  rintro ⟨p, hu, hh⟩
  exact ⟨p, hQ.subset hk hu, hu, (CaptureEvents.forces_iff hp (hv (trans hT ht))).mpr
    fun L hL hp ↦ (hr ⟨L, hL⟩).mpr (hh _ hp)⟩

/-- Compute the Boolean projection of any event at the augmented lower generic. -/
theorem point_pure (ha : Answers I.prev I) (hc : C.Sound f (insert j j))
    (hh : IsGeneric (C.sys.tail I.prev.mem) H)
    (hx : IsGeneric I.prev.augmented (joint G H)) (hk : k ∈ C.indices)
    (hsk : ZFSet.pair j k ∈ System.total hh)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (he : Code I.augmented T E) :
    hx.point (ha.pureHom (subset_insert_self _) (he.value (trans hT ht))) ↔
      ∃ p ∈ apply (W.eval hg) k, ∀ x : Q.Generics, p ∈ x.val →
        Happens E (B.assigned hg hQ (System.total hh) x) t := by
  rw [ha.pureHom_value (subset_insert_self _) hT ht he, Code.point_value,
    I.prev.happens_rho I (subset_insert_self _) hg hh ht]
  exact B.witness_iff hg hQ hc (pattern_of_generic hh) hk hsk hT ht he

end TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink
