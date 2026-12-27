/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.BorelReplacement
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Projects
public import TopologyByExample.Forcing.Capture.Iteration.Locate.ReadProjection
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Limit

/-!
# Replacement rules at a limit of guided orders

A reading of a projected test gives one set of constants usable at every
condition agreeing with the reading. Countably many such readings at
possibly different cuts suffice to cover all conditions. The same
argument applies to ordinary and fresh sections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureWide

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {i δ f X m T E F D p v : ZFSet.{u}} {I : C.Iter f i} {K : C.Iter f δ}
  {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Responses at the prefix lift to responses at each matching condition. -/
theorem lift_replies (hi : i ⊆ δ) (hs : C.Sound f δ) (hm : Mixing K)
    (ht : T ∈ M.carrier) (he : Code K.poset T E) (hv : v ∈ (C.sys.tail I.mem).P)
    (hr : Reads I.poset (C.sys.tail I.mem) T (projected K i T E) F v)
    (hp : p ∈ K.poset.P) (ha : Agree (guide p C.indices) v)
    (h : Replacement.Replies I.poset X T F R D (restrict p i)) :
    Replacement.Replies K.poset X T E R D p := by
  intro t ht' hf A hA
  obtain ⟨r, -, hrp, u, hu, hf, hh⟩ := h t ht' (hr.cut ht he ht' hv hp ha hf) A hA
  obtain ⟨q, hqp, -, hq⟩ := hr.extend hi hs hm ht he hu hv hp ha hrp hf
  exact ⟨_, hqp.mem_left, hqp, _, hu, hq, hh⟩

/-- A replacement rule holding in every shorter extension holds at the limit. -/
theorem replacement_limit (K : C.Iter f δ) (h₀ : ∅ ∈ δ) (hl : ∀ i ∈ δ, insert i i ∈ δ)
    (hs : C.Sound f δ) (hm : Mixing K) (hx : X ∈ M.carrier) (hb : Below K X)
    (hsafe : ∀ i, ∀ hi : i ∈ δ, Safe (K.stage i hi))
    (hn : m ∈ ZFSet.omega) (hR : Replacement M.carrier R)
    (ih : ∀ i, ∀ hi : i ∈ δ, ∀ G, ∀ hg : IsGeneric (K.stage i hi).poset G,
      BorelReplacement (M.extend _ hg).carrier X m R) :
    ∀ G, ∀ hg : IsGeneric K.poset G, BorelReplacement (M.extend _ hg).carrier X m R := by
  apply (hR.borel_iff_uniform (limit_ccc K h₀ hl hsafe) hx hn).mpr
  intro E he
  have hp := K.poset.P_mem
  have ht := tuples_mem _ hx _ (trans omega_mem hn)
  have hc := cntSubsetsIn_mem hx
  let S v D := ∀ p ∈ K.poset.P, Agree (guide p C.indices) v →
    Replacement.Replies K.poset X (tuples M.carrier X m) E R D p
  have hd : Definable2 M.carrier S := by
    unfold S
    zfdef [guideOn_def C.indices_mem, guideOn_internal C.indices_mem, agree_def (V := M.carrier),
      hR.def_replies (P := K.poset) hx ht he.mem]
  have defn : Definable2 M.carrier fun _ v ↦ ∃ D ∈ cntSubsetsIn M.carrier X, S v D := by
    zfdef [hd]
  obtain ⟨Y, g, hg⟩ := coverage K h₀ hl (hsafe _ h₀).prepared defn (by
    intro i hi H hH
    have hsub := K.ord.isTransitive i hi
    obtain ⟨v, hv, F, hf, hr⟩ := read_borel (hsafe i hi) hx hn
      (hb i (K.stage i hi) hsub m hn _ (plain_borel _ hx hn he)) hH
    obtain ⟨D, hd, hh⟩ := (hR.borel_iff_uniform (hsafe i hi).ccc hx hn).mp (ih i hi) _ hf
    refine ⟨v, hv, D, hd, fun p hp ha ↦ lift_replies hsub hs hm ht he.toCode (hH.subset hv)
      hr hp ha (hh _ ?_)⟩
    exact (K.stage i hi).mem_iff.mpr ((K.mem_iff.mp hp).cut (trans K.mem hi)))
  have hgv := hg.mem
  have hd' : Definable2 M.carrier fun j D ↦ S (apply g j) D := by zfdef [hd, def_app, app_mem]
  obtain ⟨D, hd, hh⟩ := Replacement.common hx hg.cuts hg.count hd'
    (fun _ _ _ _ hsub h _ hp ha ↦ (h _ hp ha).mono hR hsub) hg.good
  refine ⟨D, hd, fun p hp ↦ ?_⟩
  have hv := K.mem_iff.mp hp
  obtain ⟨j, hj, ha⟩ := hg.cover _ hv.pattern (hv.dom_eq.symm ▸ hv.bound)
  exact hh _ hj p hp ha

end TopologyByExample.Forcing.CaptureProjection
