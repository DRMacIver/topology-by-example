/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Induction
public import TopologyByExample.Forcing.Capture.Frame.Traces.Represent
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Rules
public import TopologyByExample.Forcing.Capture.Localize.Borel.Dependence

/-!
# Countable supports of Borel names

A single Boolean question has a countable support by the chain
condition. The same holds for a Borel test by induction, collecting
the supports of a countable family in the ground model at a join.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorel

open TransitiveModel CaptureTraces

open CaptureIteration CaptureIteration.Plan CaptureEvents CapturePatterns CaptureRecurrence

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
  {i j k δ f p q r a b u w s t T E F Z d n m A D X Y W L y z v c x U : ZFSet.{u}}
  {G H : Set ZFSet.{u}} {K : C.Iter f δ} {I : C.Iter f i}

/-- If the first coordinates of a deciding antichain are supported
before the cut, a direct positive witness still forces the event
when restricted to that cut. -/
theorem cut_decision (h : K.Decision E t A) (he : Code K.augmented T E)
    (hj : j ∈ δ) (hs : support (dom A) ⊆ j)
    (hp : p ∈ K.poset.P) (ha : At E (ZFSet.pair p b) t) :
    CaptureEvents.Forces K.augmented E (ZFSet.pair (restrict p j) b) t := by
  intro z hz hl
  obtain ⟨r, hr, a, ha', h₁, h₂⟩ := h.max.2 _ hz
  obtain ⟨v, hv, y, hy, rfl⟩ := ZFSet.mem_prod.mp (h.max.1.1 hr)
  obtain ⟨q, hq, w, hw, rfl⟩ := ZFSet.mem_prod.mp ha'
  refine ⟨_, ha', h₁, he.down h₂ ((h.verdict _ hr).resolve_right ?_)⟩
  intro hn
  obtain ⟨u, hu, hu'⟩ := restore K hj hp (h₁.trans hl)
  have hc := cut_comparison K hj h₂
  have hv' : C.Valid j v := { K.mem_iff.mp hv with
    bound := fun _ hk ↦ hs (mem_support.mpr ⟨_, mem_dom.mpr ⟨_, hr⟩, hk⟩) }
  rw [← hu', hv'.cut_eq (fun _ h ↦ h)] at hc
  exact hn _ hu.mem_left ((cut_weaker K hj (ZFSet.pair_mem_prod.mp hu.mem_left).1 hw).trans hc)
    (he.down hu ha)

/-- A countable set of coordinates controlling all the parameters. -/
def Supported (K : C.Iter f δ) (T E : ZFSet.{u}) : Prop :=
  ∃ U ∈ M.carrier, U ⊆ δ ∧ IsCountableIn M.carrier U ∧ Depends K T E U

/-- Countably many supported events have a common support. -/
theorem common_support (ht : T ∈ M.carrier) (hd : D ∈ M.carrier)
    (hc : IsCountableIn M.carrier D) (h : ∀ E ∈ D, Supported K T E) :
    ∃ U ∈ M.carrier, U ⊆ δ ∧ IsCountableIn M.carrier U ∧ ∀ E ∈ D, Depends K T E U := by
  obtain ⟨U, hu, hs, hc, hr⟩ := witness_union hd hc K.mem (def_depends K ht) h
  refine ⟨U, hu, hs, hc, fun E he ↦ ?_⟩
  obtain ⟨_, -, hsub, hd⟩ := hr E he
  exact fun _ hj h ↦ hd _ hj fun _ hk ↦ h (hsub hk)

/-- A single restriction by an open region adds only the coordinates
of a countable deciding antichain. -/
theorem Supported.restrict (h : Supported K T E) (hc : HasCCC M.carrier
    (C.sys.poset C.sys.coords)) (ht : T ∈ M.carrier) (hd : Region K.augmented D)
    (he : Code K.augmented T E) : Supported K T (mask D T E) := by
  let L := ZFSet.prod D ({∅} : ZFSet.{u})
  have h₀ := empty_mem M.carrier
  have hL : Code K.augmented {∅} L := region_code (singleton_mem h₀) hd
  obtain ⟨A, hA⟩ := K.decision hL.mem h₀
  obtain ⟨U, hu, hs, hcnt, h⟩ := h
  have hv := support_mem (dom_mem hA.mem)
  refine ⟨_, union_mem hu hv, fun _ hk ↦ (ZFSet.mem_union.mp hk).elim (fun h ↦ hs h)
    (fun h ↦ hA.prefix_sub h), isCountableIn_union hu hv hcnt (hA.prefix_countable hc),
    depends_of_at K ?_⟩
  intro j hj hu p hp b hb t ht' ha
  obtain ⟨hd', ha'⟩ := (at_mask he).mp ha
  have hl := cut_decision hA hL hj (fun _ hk ↦ hu (ZFSet.mem_union.mpr (.inr hk))) hp
    (ZFSet.pair_mem_prod.mpr ⟨hd', ZFSet.mem_singleton.mpr rfl⟩)
  have hf := h j hj (fun _ hk ↦ hu (ZFSet.mem_union.mpr (.inl hk))) p hp b hb t ht' (he.forces ha')
  refine (CaptureEvents.forces_iff (mask_code ht hd he) (trans ht ht')).mpr fun G hg hpg ↦ ?_
  obtain ⟨q, hq, ha⟩ := hl.truth hL.mem h₀ hg hpg
  exact (happens_mask hg.toIsFilter hd he).mpr ⟨⟨q, hq, (ZFSet.pair_mem_prod.mp ha).1⟩,
    hf.truth he.mem (trans ht ht') hg hpg⟩

/-- Borel names have countable support uniformly over the parameter space. -/
theorem supported (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (ht : Basis M.carrier T X) (he : Named K.augmented T X E) : Supported K T E := by
  refine he.induction (K.prod_tail_ccc hc) ht ?_ (fun _ hd _ hf h ↦
    h.restrict hc ht.domain hd hf.toCode) ?_ ?_ ?_
  · intro A hA
    refine ⟨_, empty_mem M.carrier, ZFSet.empty_subset _, isCountableIn_empty, depends_of_at K ?_⟩
    intro j hj _ p hp b hb t _ ha q hq hl
    exact ⟨_, hq, .refl hq, ZFSet.pair_mem_prod.mpr ⟨hq, (ZFSet.pair_mem_prod.mp ha).2⟩⟩
  · rintro F hf ⟨U, hu, hs, hcnt, h⟩
    refine ⟨_, hu, hs, hcnt, depends_of_at K ?_⟩
    intro j hj hu p hp b hb t ht' ha
    exact (opposite_code _ ht.domain hf.mem).forces (at_opposite.mpr
      ⟨(cut_weaker K hj hp hb).mem_right, ht', h.refutes hj hu hp ht' hf.toCode
        (at_opposite.mp ha).2.2⟩)
  · intro D hd hcnt hf h
    obtain ⟨U, hu, hs, hcnt, hh⟩ := common_support ht.domain hd hcnt h
    refine ⟨_, hu, hs, hcnt, depends_of_at K ?_⟩
    intro j hj hu p hp b hb t ht ha
    obtain ⟨F, hF, ha⟩ := ZFSet.mem_sUnion.mp ha
    intro q hq hl
    obtain ⟨r, hr, hrq, hr'⟩ := hh F hF _ hj hu p hp b hb t ht ((hf _ hF).forces ha) _ hq hl
    exact ⟨r, hr, hrq, ZFSet.mem_sUnion.mpr ⟨F, hF, hr'⟩⟩
  · rintro F hf heq ⟨U, hu, hs, hcnt, h⟩
    refine ⟨_, hu, hs, hcnt, depends_of_at K ?_⟩
    intro j hj hu p hp b hb t ht' ha
    have hv := trans ht.domain ht'
    have hh := h _ hj hu p hp b hb t ht' (heq.1 _ (he.parts ha).1
      (K.augmented.le_one _ (he.parts ha).1) _ ht' ha)
    refine (CaptureEvents.forces_iff he.toCode hv).mpr fun G hg hp' ↦ he.eval_iff.mp ?_
    rw [(same_iff ht.domain he.toCode hf.toCode).mp heq _ hg]
    exact hf.eval_iff.mpr (hh.truth hf.mem hv hg hp')

end TopologyByExample.Forcing.CaptureBorel
