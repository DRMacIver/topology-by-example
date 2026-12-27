/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Germs.Construct
public import TopologyByExample.Forcing.Capture.Signs.Germs.Overlap
public import TopologyByExample.Forcing.Model.Elements

/-!
# Introduction rules for projected labels at a point

The semantic rules use only names, filters and membership in the
resulting graphs. The ground relation supplies all the witnesses
needed to pass from these statements to inductive closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel ForcingPoset CaptureEvents Filter

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {o i j k f δ Y E A H p t : ZFSet.{u}} {K : C.Iter f δ}
  (L : LabelPlan K o Y E)
  {I : C.Iter f i} {J : C.Iter f j} {a : Variable Y J}

private theorem add (h : i ⊆ j) (hj : j ⊆ δ) (ha : a.Realizes A)
    (x : I.augmented.Generics) (hp : p ∈ x.val) (ht : t ∈ apply Y i)
    (hr : (t ∈ apply Y j ∧ C.CanMatch f i j A p t) ∨ L.Single i j A p t ∨
      L.Compose L.facts i j A p t) : Happens (L.result i j A) x.val t := by
  have hp' := x.property.subset hp
  refine (L.happens_layer I x).mpr ⟨ht, p, hp, L.closure.step _ L.closure.mem
    (fun _ h ↦ h) _ (L.fact_mem I J h hj ha.code hp' ht) ?_⟩
  exact ⟨_, I.mem, _, J.mem, _, ha.code.mem, _, trans I.augmented.P_mem hp',
    _, trans (L.alphabet I) ht, rfl, hr⟩

/-- A principal germ always has a generated label. -/
theorem terminal (ho : o ⊆ i) (h : i ⊆ j) (hj : j ⊆ δ) (ha : a.Realizes A)
    (x : I.augmented.Generics) (he : ∀ᶠ y in germFilter (L.hom I J ho h hj) x, a.eval y = t) :
    Happens (L.result i j A) x.val t := by
  obtain ⟨y, hy⟩ := he.exists
  have ht : t ∈ apply Y j := hy ▸ a.mem y
  obtain ⟨p, hp, hpt⟩ := (L.eventually_constant ho h hj ha x ht).mp he
  exact L.add h hj ha x hp (L.shrink I J ho h hj ht)
    (.inl ⟨ht, (pair_mem_pairSep.mp hpt).2.2⟩)

/-- Every one-step label occurs in the generated graph. -/
theorem direct {J : C.Iter f (insert i i)} {a : Variable Y J}
    (ho : o ⊆ i) (hj : insert i i ⊆ δ) (ha : a.Realizes A) (x : J.prev.augmented.Generics) :
    Happens (L.result i (insert i i) A) x.val (((L.one J ho hj).label a).eval x) := by
  obtain ⟨U, V, huv, hu, hv⟩ := (L.table J ho hj).complete a
  obtain ⟨p, hp, hpt⟩ := (hv.iff x _).mpr rfl
  exact L.add (subset_insert_self _) hj ha x hp (((L.one J ho hj).label a).mem x)
    (.inr (.inl ⟨rfl, _, hu.code.mem, _, hv.code.mem, huv,
      (L.agree_iff ha hu).mpr (fun _ ↦ rfl), hpt⟩))

/-- A name at an intermediate cut can be projected whenever it belongs to
the upper graph on the event accepted by the lower pure projection. -/
theorem compose {N : C.Iter f k} {b : Variable Y N} (ho : o ⊆ i)
    (h : i ⊆ k) (hk : k ∈ j) (hj : j ⊆ δ) (ha : a.Realizes A) (hb : b.Realizes H)
    (x : I.augmented.Generics) (ht : Happens (L.result i k H) x.val t)
    (he : ∀ᶠ y in germFilter (L.hom I N ho h (fun _ e ↦ hj (J.ord.isTransitive _ hk e))) x,
      Happens (L.result k j A) y.val (b.eval y)) :
    Happens (L.result i j A) x.val t := by
  have h₁ := L.code I N hb.code.mem
  have h₂ := L.code N J ha.code.mem
  have h₃ := I.rho_code N (singleton_mem (empty_mem _)) (hb.code.inter h₂).presence.mem
  have hh := (L.eventually_overlap ho h _ hb h₂ x).mp he
  obtain ⟨p, hp, hpt⟩ := ht
  obtain ⟨q, hq, hqp, hq'⟩ := h₃.meet x.property.toIsFilter hp hh
  refine L.add (fun _ e ↦ J.ord.isTransitive _ hk (h e)) hj ha x hq (h₁.parts hpt).2
    (.inr (.inr ?_))
  exact ⟨k, hk, h, H, hb.code.mem, (L.valid_iff N hb.code.mem).mpr ⟨_, hb⟩,
    _, h₁.mem, rfl, h₁.down hqp hpt, _, h₂.mem, rfl, (pair_mem_pairSep.mp hq').2.2⟩

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan
