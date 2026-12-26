/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.BorelReplacement
public import TopologyByExample.Forcing.Capture.Frame.Rank.Thin
public import TopologyByExample.Forcing.Capture.Localize.Transport.Apart

/-!
# Borel projections to a countable cover by linked sets

For each part of the cover, take the tuples forced into a test by some
condition in the part. When this operation preserves Borel measurability,
the order preserves both the trace chain condition and replacement rules.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CaptureRank

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {X S m g : ZFSet.{u}} {L : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A countable cover by linked sets on each of which possible answers to
a Borel test are Borel. The relation `L p s` puts `p` into the part indexed by `s`. -/
structure LinkedProjection (P : ForcingPoset M.carrier) (X S : ZFSet.{u})
    (L : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The index set belongs to the model. -/
  mem : S ∈ M.carrier
  /-- It is countable there. -/
  count : IsCountableIn M.carrier S
  /-- Membership in a part is first order. -/
  definable : Definable2 M.carrier L
  /-- Each condition belongs to a part. -/
  cover : ∀ p ∈ P.P, ∃ s ∈ S, L p s
  /-- Conditions in the same part are compatible. -/
  linked : ∀ ⦃s p q⦄, s ∈ S → p ∈ P.P → q ∈ P.P → L p s → L q s → P.Compat p q
  /-- Borel names give a Borel test in each part. -/
  project : ∀ m ∈ ZFSet.omega.{u}, ∀ E, Borel P X m E → ∀ s ∈ S,
    Test M.carrier X m fun t ↦ ∃ p ∈ P.P, L p s ∧ CaptureEvents.Forces P E p t

namespace LinkedProjection

variable (h : LinkedProjection P X S L)
include h

/-- Choose for each member of an antichain a different part of the cover. -/
theorem ccc : HasCCC M.carrier P := by
  intro A ha hh
  obtain ⟨f, hf, hff, hc⟩ := exists_selector_of_definable ha h.mem h.definable
    fun p hp ↦ h.cover _ (hh.1 hp)
  refine hasInjectionIn_trans ha h.mem omega_mem ⟨_, hf, isInjection_of_apply_inj hff ?_⟩ h.count
  intro p hp q hq he
  by_contra hn
  exact hh.2 _ hp _ hq hn (h.linked (apply_mem_codomain hff hp) (hh.1 hp) (hh.1 hq)
    (hc _ hp) (he.symm ▸ hc _ hq))

/-- Beyond one countable bound the possibilities over all parts are thin. -/
theorem eventually_thin (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hc : TraceCCC M.carrier X) (ha : Apart P X m g) :
    EventuallyThin M.carrier X m fun α t ↦
      ∃ s ∈ S, ∃ p ∈ P.P, L p s ∧ CaptureEvents.Forces P (apply g α) p t := by
  have hg := ha.mem
  have hp := P.P_mem
  have hd : Definable3 M.carrier fun s α t ↦
      ∃ p ∈ P.P, L p s ∧ CaptureEvents.Forces P (apply g α) p t := by
    zfdef [h.definable, def_forces P, def_app, app_mem]
  refine CaptureRank.union hx (trans omega_mem hm) h.mem h.count hd fun s hs ↦ ?_
  have hv := trans h.mem hs
  have hd' : Definable2 M.carrier fun α t ↦
      ∃ p ∈ P.P, L p s ∧ CaptureEvents.Forces P (apply g α) p t := by zfdef [hd]
  refine of_disjoint hx hm hc hd' (fun _ hα ↦ h.project _ hm _ (ha.test _ hα) _ hs) ?_
  rintro α hα β hβ t ht ⟨p, hp, hps, hf⟩ ⟨q, hq, hqs, hf'⟩
  exact ha.unique hα hβ ht (h.linked hs hp hq hps hqs) hf hf'

/-- Borel projection to the linked parts preserves the trace chain condition. -/
theorem traceCCC (hx : X ∈ M.carrier) (hc : TraceCCC M.carrier X) (hG : IsGeneric P G) :
    TraceCCC (M.extend _ hG).carrier X := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  by_contra hn
  obtain ⟨m, hm, f, hf⟩ := separate (hs hx) hn
  obtain ⟨g, hg, he⟩ := hf.name h.ccc hx hm hG
  obtain ⟨α, hα, hh⟩ := h.eventually_thin hx hm hc hg
  obtain ⟨D, hd, hdx, ⟨e, hev, hi⟩, hh⟩ := hh _ hα (fun _ h ↦ h)
  have hα' : α ∈ aleph1In (M.extend _ hG).carrier := by
    rw [ccc_aleph1In_eq M P h.ccc hG]
    exact hα
  obtain ⟨t, ht, hdis, hav, htf⟩ := hf.positive _ hα' _ (hs hd) hdx ⟨_, hs hev, hi⟩
  rw [tuples_ext hs hx hm] at ht
  rw [← he _ hα] at htf
  obtain ⟨-, p, hp, ha⟩ := ZFSet.mem_sep.mp htf
  obtain ⟨s, hs, hl⟩ := h.cover _ (hG.subset hp)
  exact hh _ ht hdis hav ⟨_, hs, _, hG.subset hp, hl, (hg.test _ hα).forces ha⟩

/-- A replacement at any part can be forced by refining the original condition. -/
theorem replacement {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Replacement M.carrier R) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hb : BorelReplacement M.carrier X m R) (hg : IsGeneric P G) :
    BorelReplacement (M.extend _ hg).carrier X m R := by
  suffices ∀ G, ∀ hg : IsGeneric P G, BorelReplacement (M.extend _ hg).carrier X m R
    from this _ hg
  apply (hr.borel_iff_uniform h.ccc hx hm).mpr
  intro E he
  have hp := P.P_mem
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  let U s D := ∀ p ∈ P.P, L p s → Replacement.Replies P X (tuples M.carrier X m) E R D p
  have hu : Definable2 M.carrier U := by
    unfold U
    zfdef [h.definable, hr.def_replies (P := P) hx ht he.mem]
  obtain ⟨D, hd, hh⟩ := Replacement.common hx h.mem h.count hu
    (fun _ _ _ _ hsub h _ hp hl ↦ (h _ hp hl).mono hr hsub) (by
      intro s hs
      obtain ⟨D, hd, hh⟩ := hb _ (h.project _ hm _ he _ hs)
      refine ⟨D, hd, fun p hp hps t ht hf A ha ↦ ?_⟩
      obtain ⟨u, hu, hh⟩ := hh t (ZFSet.mem_sep.mpr ⟨ht, p, hp, hps, hf⟩) A ha
      obtain ⟨hu, q, hq, hqs, hf⟩ := ZFSet.mem_sep.mp hu
      obtain ⟨r, hr, hrp, hrq⟩ := h.linked hs hp hq hps hqs
      exact ⟨_, hr, hrp, _, hu, hf.mono hrq, hh⟩)
  refine ⟨D, hd, fun p hp ↦ ?_⟩
  obtain ⟨s, hs, hl⟩ := h.cover _ hp
  exact hh _ hs _ hp hl

end LinkedProjection

end TopologyByExample.Forcing.CaptureTransport
