/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Descent
public import TopologyByExample.Forcing.Capture.Frame.Rank.Possible

/-!
# Detecting positivity at one guide

To extend descent across a successor, it suffices that some single
letter at the last coordinate preserve positivity of the possible
witnesses. This criterion does not depend on how the iterand is presented.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRank CaptureWide

variable {M : CTM.{u}} {C : Plan M.carrier true} {H G : Set ZFSet.{u}}
  {j δ f X m E n x p v : ZFSet.{u}} {I : C.Iter f (insert j j)} {K : C.Iter f δ}

/-- A positive set of possible witnesses under a ccc forcing gives a positive
interpretation in some generic extension. -/
theorem positive_somewhere (hc : HasCCC M.carrier K.poset) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) (he : Code K.poset (tuples M.carrier X m) E)
    (hp : ¬ Thin M.carrier X m (Realizes K E ∅)) :
    ∃ G, ∃ hg : IsGeneric K.poset G, Positive (M.extend _ hg).carrier X m
      (eval (tuples M.carrier X m) E G) := by
  by_contra! hn
  obtain ⟨D, hd, hs, hcnt, hh⟩ := thin_of_not_thick hc he hx (trans omega_mem hm) (by
    intro p hP ht
    obtain ⟨G, hg, hpg⟩ := exists_generic M _ hP
    have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
    obtain ⟨q, hq, hcov⟩ := local_cover hc hg he.mem hx hm (thin_iff.mpr (by
      rw [tuples_ext hs hx hm]
      exact hn _ hg))
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hpg hq
    exact ht r (hg.subset hr) hrp (hcov.mono hrq))
  refine hp ⟨_, hd, hs, hcnt, fun t ht hdis hav h ↦ hh _ ht hdis hav ?_⟩
  obtain ⟨p, hP, -, hf⟩ := h
  obtain ⟨q, hq, -, ha⟩ := hf _ hP (.refl hP)
  exact ⟨_, hq, ha⟩

/-- Any one-step matching witness agrees with the indicated singleton pattern. -/
theorem realizes_of_match (hn : n ∈ C.indices)
    (h : ∃ p ∈ I.poset.P, restrict p j ∈ G ∧
      Matches j (insert j j) {ZFSet.pair j n} p C.indices ∧ CaptureEvents.Forces I.poset E p x) :
    Realizes I E {ZFSet.pair j n} x := by
  obtain ⟨p, hp, -, hm, hf⟩ := h
  have hs := C.sys.function (single_pattern I.last_mem hn)
  refine ⟨_, hp, ?_, hf⟩
  intro k a b hk hk'
  have hkj := (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hk')).1
  subst k
  exact hs.2 _ _ _ (hm.entry (ZFSet.mem_insert _ _) (ZFSet.mem_irrefl _) hk) hk'

/-- On a suffix containing the selected letter, every matching condition still works. -/
theorem Realizes.last (h : Realizes I E {ZFSet.pair j n} x)
    (hH : IsGeneric (C.sys.tail I.prev.mem) H) (hn : ({ZFSet.pair j n} : ZFSet.{u}) ∈ H)
    (hv : v ∈ H) : Realizes I E v x := by
  obtain ⟨p, hp, ha, hf⟩ := h
  refine ⟨_, hp, ?_, hf⟩
  intro k a b hk hk'
  have hP := I.mem_iff.mp hp
  have hk₁ : k ∈ insert j j := hP.bound (hP.dom_eq ▸ mem_dom.mpr ⟨_, hk⟩)
  have hk₂ := (ZFSet.mem_sdiff.mp
    ((System.mem_poset.mp (hH.subset hv)).2 (mem_dom.mpr ⟨_, hk'⟩))).2
  have hkj := (ZFSet.mem_insert_iff.mp hk₁).resolve_right hk₂
  subst k
  have hpair : ZFSet.pair j n ∈ ({ZFSet.pair j n} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  exact (ha _ _ _ hk hpair).trans ((System.total_function hH).2 _ _ _
    (System.sub_total hH hn hpair) (System.sub_total hH hv hk'))

/-- Every last letter occurs in some generic suffix. -/
theorem generic_letter (I : C.Iter f (insert j j)) (hn : n ∈ C.indices) :
    ∃ H, IsGeneric (C.sys.tail I.prev.mem) H ∧ ({ZFSet.pair j n} : ZFSet.{u}) ∈ H := by
  apply exists_generic
  refine System.mem_poset.mpr ⟨single_pattern I.last_mem hn, ?_⟩
  intro k hk
  obtain ⟨a, hka⟩ := mem_dom.mp hk
  rw [(ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hka)).1]
  exact ZFSet.mem_sdiff.mpr ⟨I.last_mem, ZFSet.mem_irrefl _⟩

/-- The one-step criterion for descent. -/
def Detects (I : C.Iter f (insert j j)) (X : ZFSet.{u}) : Prop :=
  ∀ m ∈ ZFSet.omega.{u}, ∀ E, Borel I.poset X m E →
    ¬ Thin M.carrier X m (Realizes I E ∅) →
      ∃ n ∈ C.indices, ¬ Thin M.carrier X m (Realizes I E {ZFSet.pair j n})

/-- A single positive letter and descent at the preceding cut imply descent
at a successor. -/
theorem descends_successor (I : C.Iter f (insert j j)) (hs : C.Sound f (insert j j))
    (hm : Mixing I) (hx : X ∈ M.carrier)
    (hb : ∀ m ∈ ZFSet.omega, Projects I.prev I X m) (hprev : Safe I.prev)
    (ih : Descends I.prev X) (hd : Detects I X) : Descends I X := by
  intro m hmem E he hpos
  obtain ⟨n, hn, hgood⟩ := hd m hmem E he hpos
  obtain ⟨H, hH, hletter⟩ := generic_letter I hn
  obtain ⟨v, hv, F, hf, hr⟩ := read_borel hprev hx hmem
    (hb m hmem _ (plain_borel _ hx hmem he)) hH
  have hmv := trans (omega_mem (M := M.carrier)) hmem
  have ht := tuples_mem _ hx _ hmv
  obtain ⟨u, hu, hp⟩ := ih m hmem F hf (by
    rintro ⟨D, hd, hdx, hc, hh⟩
    exact hgood ⟨_, hd, hdx, hc, fun _ htx hdis hav h ↦
      hh _ htx hdis hav ((h.last hH hletter hv).read ht he.toCode htx (hH.subset hv) hr)⟩)
  exact hp.lift (sub_succ j) hs hm hx hmv he.toCode hu (hH.subset hv) hr

end TopologyByExample.Forcing.CaptureProjection
