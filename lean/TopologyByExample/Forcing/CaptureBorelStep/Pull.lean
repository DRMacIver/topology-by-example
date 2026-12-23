/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.Link
public import TopologyByExample.Forcing.CapturePure.Rules

/-!
# Pulling and reflecting events across a Case 2 Borel step

Mirroring `CaptureBranch/Pull.lean` and `CaptureBranch/Reflect.lean`, we pull
events from the successor iteration `I` over a Case 2 `C_l ↾ B` row down to
the Borel-cone forcing `L.table.cone.poset hg` in the prefix extension, and
reflect forced answers back to a prefix condition pushing the given entry.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureEvents
open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
  {i j k f p q r e e' n ξ η l X B T E F Y t : ZFSet.{u}}

namespace Link

variable {I : C.Iter f (insert j j)} (L : Link I X l B T)

/-- A Borel condition `A` lies below the last set of a quotient condition
witnessing event `E` at `t`. -/
def PullAt (hG : IsGeneric I.prev.poset G) (E A t : ZFSet.{u}) : Prop :=
  ∃ p ∈ (I.quotient I.prev hG).P, At E p t ∧
    (L.table.cone.poset hG).Le A (lastSet G B T j p)

/-- The predicate defining the pulled event is definable in the prefix extension. -/
theorem pullAt_def (hG : IsGeneric I.prev.poset G) (hE : E ∈ M.carrier) :
    Definable2 (M.extend _ hG).carrier (L.PullAt hG E) := by
  let V := (M.extend _ hG).carrier
  have he : E ∈ V := subset_genericExtension _ hG.one_mem hE
  have hp := (I.quotient I.prev hG).P_mem
  have hq := (L.table.cone.poset hG).P_mem
  have h : Definable2 V (fun A t ↦ ∃ p ∈ (I.quotient I.prev hG).P, At E p t ∧
      ∃ C ∈ (L.table.cone.poset hG).P,
        (p ∈ (I.quotient I.prev hG).P ∧ C = lastSet G B T j p) ∧
        (L.table.cone.poset hG).Le A C) := by
    zfdef [L.graph hG, le_def (L.table.cone.poset hG), def_at]
  refine h.of_iff fun _ _ ↦ ?_
  constructor
  · rintro ⟨p, hp, ha, C, -, ⟨-, rfl⟩, hl⟩
    exact ⟨p, hp, ha, hl⟩
  rintro ⟨p, hp, ha, hl⟩
  exact ⟨p, hp, ha, _, hl.mem_right, ⟨hp, rfl⟩, hl⟩

/-- The pulled event on `C_l ↾ B` over a fixed prefix generic `G`. -/
def pull (hG : IsGeneric I.prev.poset G) (D E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (L.PullAt hG E) (L.table.cone.poset hG).P D

/-- Membership in the pulled event. -/
theorem at_pull (hG : IsGeneric I.prev.poset G) {D A : ZFSet.{u}} :
    At (L.pull hG D E) A t ↔
      A ∈ (L.table.cone.poset hG).P ∧ t ∈ D ∧ L.PullAt hG E A t :=
  Filling.pair_mem_pairSep

/-- The pulled event is open (a valid `Code` on `C_l ↾ B`). -/
theorem pull_code (hG : IsGeneric I.prev.poset G) {D : ZFSet.{u}}
    (hD : D ∈ M.carrier) (hE : E ∈ M.carrier) :
    Code (L.table.cone.poset hG) D (L.pull hG D E) := by
  refine Code.of_pred (subset_genericExtension _ hG.one_mem hD) (L.pullAt_def hG hE) ?_
  rintro _ - _ - h _ - ⟨p, hp, ha, hl⟩
  exact ⟨p, hp, ha, h.trans hl⟩

/-- Evaluating the pulled event at a `C_l ↾ B`-generic agrees with evaluating
the original event at the assembled successor generic. -/
theorem happens_pull (hG : IsGeneric I.prev.poset G)
    (hK : IsGeneric (L.table.cone.poset hG) K) {D : ZFSet.{u}} (ht : t ∈ D) :
    Happens (L.pull hG D E) K t ↔ Happens E (L.assemble hG K) t := by
  constructor
  · rintro ⟨A, hA, he⟩
    obtain ⟨-, -, p, hp, h, hl⟩ := (L.at_pull hG).mp he
    exact ⟨p, ⟨hp, hK.upward hA hl.mem_right hl⟩, h⟩
  rintro ⟨p, ⟨hp, h⟩, ha⟩
  have hh := hK.subset h
  exact ⟨_, h, (L.at_pull hG).mpr ⟨hh, ht, p, hp, ha, .refl hh⟩⟩

/-- An answer forced by an entry's Borel set in the prefix extension is
already forced in `I` by `push j u e` for some `u ∈ G`. -/
theorem reflect (hG : IsGeneric I.prev.poset G) (he : e ∈ entries M.carrier true)
    (ht : t ∈ M.carrier) {D : ZFSet.{u}} (hE : Code I.poset D E)
    (h : ∀ K, IsGeneric (L.table.cone.poset hG) K → val G (apply T e) ∈ K →
      Happens E (L.assemble hG K) t) :
    ∃ u ∈ G, CaptureEvents.Forces I.poset E (push j u e) t := by
  let p₀ := push j I.prev.poset.one e
  let Good u := ∀ p ∈ I.poset.P, restrict p j = u → I.poset.Le p p₀ →
    ¬ Refutes I.poset E p t
  have h₀ := I.prev.mem_iff.mp I.prev.poset.one_mem_P
  have hp₀ : p₀ ∈ M.carrier := (h₀.push I.last_mem he).mem
  have hj := I.prev.mem
  have hm := I.poset.P_mem
  have he' := hE.mem
  have hd : Definable1 M.carrier Good := by
    unfold Good
    zfdef [le_def I.poset, def_refutes I.poset]
  have hgood : ∀ u ∈ G, Good u := by
    rintro u hu p hp rfl hl hr
    have hp' := I.mem_iff.mp hp
    obtain ⟨K, hK, hk⟩ := exists_generic (M.extend _ hG) (L.table.cone.poset hG)
      (L.lastSet_mem hG hp')
    have hA := L.assemble_generic hG hK
    have hpa := (L.mem_assemble hG).mpr ⟨hp', hu, hk⟩
    have hp₀a := hA.upward hpa hl.mem_right hl
    have heK := ((L.mem_assemble hG).mp hp₀a).2.2
    rw [show p₀ = push j I.prev.poset.one e from rfl,
      lastSet_push h₀ I.last_mem he] at heK
    exact hr.false hE hA.toIsFilter hpa (h K hK heK)
  obtain ⟨u, hu, hu'⟩ := eventually_below hG hd hgood
  refine ⟨u, hu, ?_⟩
  by_contra hn
  obtain ⟨p, hp, hl, hr⟩ := refute_of_not hn
  have hle := I.cut_le I.prev hl
  rw [push_cut (I.prev.mem_iff.mp (hG.subset hu))] at hle
  exact hu' _ hle.mem_left hle p hp rfl
    (hl.trans (I.push_mono (I.prev.poset.le_one u (hG.subset hu)) he)) hr

/-- Forcing the pulled event at `val G (apply T e)` is equivalent to forcing
the original event at `push j u e` for some `u ∈ G`. -/
theorem forces_pull (hG : IsGeneric I.prev.poset G) (he : e ∈ entries M.carrier true)
    {D : ZFSet.{u}} (hD : D ∈ M.carrier) (ht : t ∈ D) (hE : Code I.poset D E) :
    CaptureEvents.Forces (L.table.cone.poset hG) (L.pull hG D E) (val G (apply T e)) t ↔
      ∃ u ∈ G, CaptureEvents.Forces I.poset E (push j u e) t := by
  have ht' := trans hD ht
  have hv : t ∈ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem ht'
  rw [CaptureEvents.forces_iff (M := M.extend _ hG) (L.pull_code hG hD hE.mem) hv]
  constructor
  · exact fun h ↦ L.reflect hG he ht' hE fun K hK hk ↦
      (L.happens_pull hG hK ht).mp (h K hK hk)
  rintro ⟨u, hu, hf⟩ K hK hk
  have hp := I.prev.mem_iff.mp (hG.subset hu)
  refine (L.happens_pull hG hK ht).mpr
    (hf.truth hE.mem ht' (L.assemble_generic hG hK) ((L.mem_assemble hG).mpr
      ⟨hp.push I.last_mem he, ?_, ?_⟩))
  · rw [push_cut hp]
    exact hu
  rw [lastSet_push hp I.last_mem he]
  exact hk

end Link

end TopologyByExample.Forcing.CaptureBorelStep
