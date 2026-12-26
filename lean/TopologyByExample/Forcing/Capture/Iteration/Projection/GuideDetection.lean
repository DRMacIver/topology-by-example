/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Detection
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Tags
public import TopologyByExample.Forcing.Capture.Iteration.Projection.Guide
public import TopologyByExample.Forcing.Capture.Iteration.Basic.DenseBorel

/-!
# Passing detection through a quotient presentation

Start with a positive interpretation in a full generic extension.
Each presentation of the last forcing gives a generic extension
with the same positive interpretation. An index detecting positivity
there supplies matching witnesses in the original order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureEvents CaptureTraces CapturePatterns
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide}
  {X E m f i j : ZFSet.{u}} {H : Set ZFSet.{u}} {I : C.Iter f i} {J : C.Iter f j}

/-- Positivity is unchanged by identifying the two ambient models. -/
theorem CaptureTraces.Positive.of_eq {V W : Set ZFSet.{u}} [TransitiveModel V]
    [TransitiveModel W] {A : ZFSet.{u}} (h : Positive V X m A) (e : V = W) :
    Positive W X m A := by
  subst W
  exact h

/-- A positive interpretation remains positive when the quotient
generic is mapped to a dense presentation. -/
theorem CaptureIteration.DenseMap.positive_pull (hi : i ⊆ j)
    (hH : IsGeneric J.poset H)
    {Q : ForcingPoset (M.extend _ (J.project_generic I hi hH)).carrier}
    {π : ZFSet.{u} → ZFSet.{u}}
    (d : DenseMap (J.quotient I (J.project_generic I hi hH)) Q π)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hp : Positive (M.extend _ hH).carrier X m (eval (tuples M.carrier X m) E H)) :
    ∃ K, ∃ hk : IsGeneric Q K,
      Positive ((M.extend _ (J.project_generic I hi hH)).extend _ hk).carrier X m
        (eval (tuples (M.extend _ (J.project_generic I hi hH)).carrier X m)
          (d.pull (tuples M.carrier X m) E) K) := by
  have hg := J.project_generic I hi hH
  have hh := J.quotient_generic I hi hH
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hk := d.image_generic hh
  refine ⟨_, hk, ?_⟩
  rw [tuples_ext hv hx hm]
  have he : eval (tuples M.carrier X m) (d.pull (tuples M.carrier X m) E) (d.image H) =
      eval (tuples M.carrier X m) E H := by
    ext t
    rw [eval, eval, ZFSet.mem_sep, ZFSet.mem_sep]
    exact and_congr_right fun ht ↦ by rw [d.happens_pull hk ht, d.inverse_image hh]
  rw [he]
  exact hp.of_eq ((J.quotient_extension I hi hH).trans (d.extension hh))

namespace CaptureProjection

variable {C : Plan M.carrier true} {J : C.Iter f (insert j j)}

/-- Each prefix generic may use a different forcing and cover. -/
theorem Detects.of_guides (hc : HasCCC M.carrier J.poset) (hx : X ∈ M.carrier)
    (h : ∀ G, ∀ hg : IsGeneric J.prev.poset G,
      ∃ Q : ForcingPoset (M.extend _ hg).carrier, ∃ π R,
        DenseMap (J.quotient J.prev hg) Q π ∧ GuideDetection Q X C.indices R ∧
        ∀ k ∈ C.indices, ∀ p ∈ Q.P, R k p → ∃ ξ ∈ aleph1In M.carrier, ∀ u ∈ G,
          π (push j u (ZFSet.pair k ξ)) = p) : Detects J X := by
  intro m hm E he hp
  obtain ⟨H, hH, hpos⟩ := positive_somewhere hc hx hm he.toCode hp
  have hg := J.prev_generic hH
  obtain ⟨Q, π, R, d, hd, tag⟩ := h _ hg
  obtain ⟨k, hk, hpos'⟩ := hd _ hm _ (d.pull_borel (sub_succ _) hx hm he)
    (d.positive_pull (sub_succ _) hH hx hm hpos)
  refine ⟨_, hk, ?_⟩
  rintro ⟨D, hD, hs, ⟨a, ha, hi⟩, ht⟩
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨t, ht', hdis, hav, h⟩ := hpos' _ (hv hD) hs ⟨_, hv ha, hi⟩
  rw [tuples_ext hv hx hm] at ht'
  obtain ⟨_, p, hp, hr, hf⟩ := ZFSet.mem_sep.mp h
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  exact ht _ ht' hdis hav (realizes_of_match hk (d.match_of_tag hk
    (ZFSet.mem_singleton.mpr rfl) hT ht' he.toCode (tag _ hk _ hp hr) hf))

end CaptureProjection

end TopologyByExample.Forcing
