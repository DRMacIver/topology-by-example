/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Transport.Descent
public import TopologyByExample.Forcing.Capture.Localize.Transport.Answers

/-!
# Transporting section witnesses

Take one common countable set of witnesses for the possible projected
answers. Whenever the original event holds at a tuple, conditions
producing a witness in the same section are dense below any witness to
the original event. The only amalgamation required is for conditions
matching two patterns in a single filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTransport

open TransitiveModel CaptureVertices CaptureTraces
open CaptureStart CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {X m n A B C T E F Y a p q r s t u : ZFSet.{u}} {D : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A common choice of section witnesses for a countable family of tests. -/
theorem common_hits (hx : X ∈ V) (hn : n ∈ ZFSet.omega) (hs : CaptureTraces.Sections V X)
    (hc : C ∈ V) (hcnt : IsCountableIn V C) (hsub : C ⊆ borel V X (more n)) :
    ∃ Y ∈ V, Y ⊆ X ∧ IsCountableIn V Y ∧ ∀ A ∈ C, Hits n A Y := by
  have hv := trans (omega_mem (M := V)) hn
  have hd : Definable2 V (Hits n) := by zfdef [def_hits]
  obtain ⟨Y, hy, hy', hcy, hh⟩ := witness_union hc hcnt hx hd
    fun _ ha ↦ hs _ hn _ (hsub ha)
  refine ⟨_, hy, hy', hcy, fun A ha t ht ↦ ?_⟩
  obtain ⟨D, -, hd, hh⟩ := hh _ ha
  exact (hh _ ht).mono hd

namespace Projection

variable (h : Projection P Q X D)
include h

/-- Witnesses for the possible projected answers work in the original forcing. -/
theorem hits (hn : n ∈ ZFSet.omega) (he : Borel P X (more n) E)
    (hs : CaptureTraces.Sections M.carrier X) (hH : IsGeneric P H) :
    ∃ Y ∈ M.carrier, Y ⊆ X ∧ IsCountableIn M.carrier Y ∧
      Hits n (eval (tuples M.carrier X (more n)) E H) Y := by
  have hm := ZFSet.omega_succ hn
  obtain ⟨F, hf, hh⟩ := h.project _ hm _ he
  obtain ⟨C, hc, hcs, hcc, -, ha⟩ := h.answers hm hf
  obtain ⟨Y, hy, hyx, hyc, hs⟩ := common_hits h.mem hn hs hc hcc hcs
  refine ⟨_, hy, hyx, hyc, fun t ht ↦ ?_⟩
  obtain ⟨ht, p, hp, hat⟩ := ZFSet.mem_sep.mp ht
  have htup := tuples_mem _ h.mem _ (trans omega_mem hm)
  have htv := trans htup ht
  have hn' := trans (omega_mem (M := M.carrier)) hn
  have hev := he.mem
  have hd : Definable1 M.carrier fun r ↦ ∃ u ∈ tuples M.carrier X (more n), At E r u ∧
      CaptureTraces.Same n t u ∧ (apply u n ∈ Y ∨ ∃ i ∈ n, apply u n = apply t i) := by
    zfdef [def_at, CaptureTraces.def_same, def_app, app_mem]
  obtain ⟨r, hr, ⟨u, hu, ha, hh'⟩, -⟩ := hH.meets_definable_denseBelow hp hd fun a hac hap ↦ by
    obtain ⟨q, hq, hd⟩ := h.match_exists _ hac
    obtain ⟨G, hG, hqg⟩ := exists_generic M Q hq
    have hft := (hh _ hG _ ht).mpr ⟨_, hac, he.toCode.forces (he.down hap hat), _, hqg, hd⟩
    obtain ⟨u, hu, hs⟩ := hs _ (ha _ hG) t (hf.toCode.eval_iff.mpr hft)
    obtain ⟨hu, hfu⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨b, hb, hbu, hd'⟩ := (hh _ hG _ hu).mp hfu
    obtain ⟨s, hs', hsa, hsb⟩ := h.compatible hG.toIsFilter hac hb ⟨_, hqg, hd⟩ hd'
    obtain ⟨r, hr, hrs, he⟩ := hbu _ hs' hsb
    exact ⟨_, hr, hrs.trans hsa, _, hu, he, hs⟩
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hu, _, hr, ha⟩, hh'⟩

/-- The section property transfers from the pattern extensions. -/
theorem sections
    (hs : ∀ G, ∀ hG : IsGeneric Q G, CaptureTraces.Sections (M.extend _ hG).carrier X)
    (hH : IsGeneric P H) : CaptureTraces.Sections (M.extend _ hH).carrier X := by
  intro n hn A ha
  obtain ⟨E, he, rfl⟩ := borel_name h.pccc hH h.mem (ZFSet.omega_succ hn) ha
  obtain ⟨Y, hy, hyx, ⟨e, hev, hi⟩, hhit⟩ := h.hits hn he (h.ground_sections hs) hH
  have hm : M.carrier ⊆ (M.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  exact ⟨_, hm hy, hyx, ⟨_, hm hev, hi⟩, hhit⟩

end Projection

end TopologyByExample.Forcing.CaptureTransport
