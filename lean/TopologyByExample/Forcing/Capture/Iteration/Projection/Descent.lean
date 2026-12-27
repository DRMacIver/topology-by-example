/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.Projects
public import TopologyByExample.Forcing.Capture.Iteration.Projection.PositivePattern
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Coverage

/-!
# Descending positivity through a limit of guided orders

One old reading of a projected test must have positive possibilities.
Otherwise the countable family of covering patterns would put every
possible witness into a thin set. A pattern for that one reading then
lifts through the remainder of the iteration by pure realization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureLocate CaptureRank CaptureWide

variable {M : CTM.{u}} {i δ f X m T E F u v w x : ZFSet.{u}}

section

variable {wide : Bool} {C : Plan M.carrier wide} {I : C.Iter f i} {K : C.Iter f δ}

/-- Realization with the prescribed prefix preserves agreement on both intervals. -/
theorem Realizes.lift (h : Realizes I F w x) (hi : i ⊆ δ)
    (hs : C.Sound f δ) (hm : Mixing K) (ht : T ∈ M.carrier)
    (he : Code K.poset T E) (hx : x ∈ T) (hv : v ∈ (C.sys.tail I.mem).P)
    (hr : Reads I.poset (C.sys.tail I.mem) T (projected K i T E) F v)
    (hw : w ∈ CapturePatterns.patterns M.carrier C.κ C.B wide) (ha : Agree (restrict v δ) w) :
    Realizes K E w x := by
  obtain ⟨r, hR, hag, hf⟩ := h
  obtain ⟨p, hp, hpr, hmatch, hE⟩ := hr.realize hi hs hm ht he hx hv hw ha hR hf
  refine ⟨p, hp, ?_, hE⟩
  intro k a b hk hk'
  by_cases hki : k ∈ i
  · rw [← hpr, guide_restrict] at hag
    exact hag k a b (pair_mem_restrict.mpr ⟨hk, hki⟩) hk'
  have hkp : k ∈ dom p := (K.mem_iff.mp hp).dom_eq ▸ mem_dom.mpr ⟨_, hk⟩
  have hd := ZFSet.mem_sdiff.mpr ⟨(K.mem_iff.mp hp).bound hkp, hki⟩
  exact hmatch k a b (pair_mem_restrict.mpr ⟨hk, hd⟩) hk'

/-- Append a suffix cone reading a positive test to the pattern for its prefix. -/
theorem PositiveOn.lift (h : PositiveOn I X m F u) (hi : i ⊆ δ)
    (hs : C.Sound f δ) (hm : Mixing K) (hx : X ∈ M.carrier) (hn : m ∈ M.carrier)
    (he : Code K.poset (tuples M.carrier X m) E) (hu : u ∈ (C.sys.poset I.mem).P)
    (hv : v ∈ (C.sys.tail I.mem).P)
    (hr : Reads I.poset (C.sys.tail I.mem) (tuples M.carrier X m)
      (projected K i (tuples M.carrier X m) E) F v) :
    ∃ y ∈ (C.sys.poset K.mem).P, PositiveOn K X m E y := by
  obtain ⟨hu', hdu⟩ := System.mem_poset.mp hu
  obtain ⟨hv', hdv⟩ := System.mem_poset.mp hv
  have ha : Agree u (restrict v δ) := fun _ _ _ hk hk' ↦
    ((ZFSet.mem_sdiff.mp (hdv (mem_dom.mpr ⟨_, (pair_mem_restrict.mp hk').1⟩))).2
      (hdu (mem_dom.mpr ⟨_, hk⟩))).elim
  refine ⟨u ∪ restrict v δ, System.mem_poset.mpr ⟨C.sys.union hu' (C.sys.cut K.mem hv') ha,
    ?_⟩, ?_⟩
  · intro k hk
    obtain ⟨a, hk⟩ := mem_dom.mp hk
    exact (ZFSet.mem_union.mp hk).elim (fun h ↦ hi (hdu (mem_dom.mpr ⟨_, h⟩)))
      fun h ↦ (pair_mem_restrict.mp h).2
  intro w hw hag hthin
  apply h w hw (fun _ _ _ hk ↦ hag _ _ _ (ZFSet.mem_union.mpr (.inl hk)))
  obtain ⟨D, hd, hsub, hc, hh⟩ := hthin
  refine ⟨_, hd, hsub, hc, fun t ht hdis hav h ↦ hh _ ht hdis hav ?_⟩
  exact h.lift hi hs hm (tuples_mem _ hx _ hn) he ht hv hr hw
    (fun _ _ _ hk ↦ hag _ _ _ (ZFSet.mem_union.mpr (.inr hk)))

end

variable {C : Plan M.carrier true}

/-- At any nonzero limit the descent property follows from the proper prefixes. -/
theorem descends_limit (K : C.Iter f δ) (h₀ : ∅ ∈ δ) (hl : ∀ i ∈ δ, insert i i ∈ δ)
    (hs : C.Sound f δ) (hm : Mixing K) (hx : X ∈ M.carrier) (hb : Below K X)
    (hsafe : ∀ i, ∀ hi : i ∈ δ, Safe (K.stage i hi))
    (ih : ∀ i, ∀ hi : i ∈ δ, Descends (K.stage i hi) X) : Descends K X := by
  intro m hn E he hpos
  by_contra hno
  have hmv := trans (omega_mem (M := M.carrier)) hn
  have ht := tuples_mem _ hx _ hmv
  have hev := he.mem
  have hd : Definable2 M.carrier fun _ v ↦ Thin M.carrier X m (Realizes K E v) := by
    zfdef [def_thin_at K hx hmv]
  obtain ⟨Y, g, hg⟩ := coverage K h₀ hl (hsafe _ h₀).prepared hd (by
    intro i hi H hH
    have hsub := K.ord.isTransitive i hi
    obtain ⟨v, hv, F, hf, hr⟩ := read_borel (hsafe i hi) hx hn
      (hb i (K.stage i hi) hsub m hn _ (plain_borel _ hx hn he)) hH
    refine ⟨v, hv, ?_⟩
    have hthin : Thin M.carrier X m (Realizes (K.stage i hi) F ∅) := by
      by_contra hn'
      obtain ⟨u, hu, hp⟩ := ih i hi m hn F hf hn'
      exact hno (hp.lift hsub hs hm hx hmv he.toCode hu (hH.subset hv) hr)
    obtain ⟨D, hd, hdx, hc, hh⟩ := hthin
    exact ⟨_, hd, hdx, hc, fun _ htx hdis hav h ↦
      hh _ htx hdis hav (h.read ht he.toCode htx (hH.subset hv) hr)⟩)
  have hgv := hg.mem
  have hd' : Definable2 M.carrier fun j x ↦ Realizes K E (apply g j) x := by
    zfdef [def_realizes K, def_app, app_mem]
  obtain ⟨D, hd, hdx, hc, hh⟩ := thin_union hx hmv hg.cuts hg.count hd' hg.good
  refine hpos ⟨_, hd, hdx, hc, fun _ ht hdis hav h ↦ hh _ ht hdis hav ?_⟩
  obtain ⟨p, hp, -, hf⟩ := h
  have hv := K.mem_iff.mp hp
  obtain ⟨j, hj, ha⟩ := hg.cover _ hv.pattern (hv.dom_eq.symm ▸ hv.bound)
  exact ⟨_, hj, p, hp, ha, hf⟩

end TopologyByExample.Forcing.CaptureProjection
