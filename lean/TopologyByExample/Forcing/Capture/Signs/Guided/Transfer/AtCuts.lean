/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Later
public import TopologyByExample.Forcing.Capture.Iteration.Pure.PatternGeneric
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.HasValue
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.BoundLimit

/-!
# Terminal events at a sequence of cuts

Read the Boolean value of the event at a pattern covering a deciding
antichain. The ordinary slice is determined by the cuts, so a condition
forcing the slice can be chosen to match the pattern after some cut.
The same condition then supports the original event there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureEvents CaptureIteration CaptureIteration.Plan ForcingPoset Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {i j f x s t E : ZFSet.{u}} {J : C.Iter f j}
  {α : Sort*}

/-- No proper cut containing all entries of the sequence loses information about `v`. -/
def Determines (J : C.Iter f j) (x : ZFSet.{u}) (v : J.poset.Generics → α) :=
  ∀ l ∈ j, (∀ n ∈ ZFSet.omega, apply x n ⊆ l) → ∀ a b : J.poset.Generics,
    C.project l a.val = C.project l b.val → v a = v b

namespace Determines

/-- A true column on the assigned pattern has a matching witness at one of the cuts. -/
theorem witness (H : Cuts M.carrier i j x) (hi : C.Pattern i s) (hs : C.Pattern j s)
    (hc : C.Sound f j) (hm : t ∈ M.carrier) (he : Code J.augmented {t} E)
    (hd : Determines J x fun y ↦ Happens E (hs.point hc y).val t)
    (y : J.poset.Generics) (hy : Happens E (hs.point hc y).val t) :
    ∃ n ∈ ZFSet.omega, J.Witness (apply x n) (C.project (apply x n) y.val) s E t := by
  have hT := singleton_mem hm
  have ht : t ∈ ({t} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  obtain ⟨A, D⟩ := J.decision he.mem hm
  obtain ⟨z, hz, hzs, hspan⟩ := hs.spans D hc
  let F := J.slice z {t} E
  have read {p} : J.Supported s E p t ↔ CaptureEvents.Forces J.poset F p t :=
    D.supported_slice hs.fn hz hzs hspan he ht
  have hF : Code J.poset {t} F := J.slice_code hz hT he
  have e (y : J.poset.Generics) : Happens F y.val t ↔ Happens E (hs.point hc y).val t := by
    refine Iff.trans ?_ (J.seen_joint y.property hs hc hm he)
    constructor
    · rintro ⟨p, hp, ha⟩
      exact ⟨p, hp, read.mpr (hF.forces ha)⟩
    rintro ⟨p, hp, ha⟩
    exact (read.mp ha).truth hF.mem hm y.property hp
  let U := ZFSet.sep (fun k ↦ ∃ n ∈ ZFSet.omega, k ∈ apply x n) j
  have hU : Depends J {t} F U := by
    refine (depends_iff hT hF).mpr ?_
    intro l hl hu G G' hg hg' hgg' u hu'
    have hbound (n) (hn : n ∈ ZFSet.omega) : apply x n ⊆ l :=
      fun k hk ↦ hu (ZFSet.mem_sep.mpr ⟨J.ord.isTransitive _ (H.inside _ hn) hk, n, hn, hk⟩)
    obtain rfl : u = t := ZFSet.mem_singleton.mp hu'
    exact (e ⟨G, hg⟩).trans ((Iff.of_eq (hd l hl hbound ⟨G, hg⟩ ⟨G', hg'⟩ hgg')).trans
      (e ⟨G', hg'⟩).symm)
  obtain ⟨p, hp, hfp, hc⟩ := covered H (fun _ h ↦ (ZFSet.mem_sep.mp h).2) hU ht y.property
    hF ((e y).mpr hy)
  have hm : i ∈ M.carrier := H.first ▸ trans J.mem (H.inside _ (zfNat_mem_omega 0))
  obtain ⟨n, hn, ha⟩ := CaptureBorel.later_match H hi (J.mem_iff.mp (y.property.subset hp)) hm hc
  have hv := H.inside n hn
  exact ⟨n, hn, p, y.property.subset hp, J.cut_mem_project (J.stage _ hv)
    (J.ord.isTransitive _ hv) y.property hp, ha, read.mpr hfp⟩

/-- A represented terminal predicate eventually holds on one of the pure filters. -/
theorem terminal (H : Cuts M.carrier i j x) (hi : C.Pattern i s) (hs : C.Pattern j s)
    (hc : C.Sound f j)
    (tail : ∀ n, ∀ hn : n ∈ ZFSet.omega, Segment (J.stage _ (H.inside n hn)) J s)
    {R : J.augmented.Generics → Prop} (hr : HasValue R)
    (hd : Determines J x fun y ↦ R (hs.point hc y))
    (y : J.poset.Generics) (hy : R (hs.point hc y)) :
    ∃ n, ∃ hn : n ∈ ZFSet.omega,
      ∀ᶠ a in (tail n hn).filter ((tail n hn).prefixPoint y), R a := by
  obtain ⟨b, hb⟩ := hr
  have hm := empty_mem M.carrier
  have ht : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have he := (J.augmented.openRegion b).code (singleton_mem hm)
  have read (a : J.augmented.Generics) := (a.property.happens_openCode b ht).trans (hb a)
  obtain ⟨n, hn, hw⟩ := witness H hi hs hc hm he (by simp_rw [read]; exact hd) y
    ((read _).mpr hy)
  let a := tail n hn
  exact ⟨n, hn, ((a.answers.eventually_pattern a.sub a.pattern (a.sound.cut a.sub)
    (a.prefixPoint y) (singleton_mem hm) ht he).mpr hw).mono fun z ↦ (read z).mp⟩

end Determines

end TopologyByExample.Forcing.CaptureProjection
