/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Wide.Coverage
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Agreement
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Reflection

/-!
# Capturing unboundedly many patterns on a suffix

Given a sequence of patterns indexed by the first uncountable ordinal,
some generic suffix agrees with an unbounded set of them. The cut can
vary, and the family of cuts used by the proof need not be cofinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CapturePatterns CaptureIteration CaptureVertices

variable {M : CTM.{u}} {C : Plan M.carrier true} {H : Set ZFSet.{u}}
  {i j f g β : ZFSet.{u}}

/-- A bound on agreement with a generic suffix holds throughout one cone. -/
theorem bound_agreement (hj : j ∈ M.carrier) (hH : IsGeneric (C.sys.tail hj) H)
    (hg : g ∈ M.carrier)
    (hp : ∀ α ∈ aleph1In M.carrier, apply g α ∈ patterns M.carrier C.κ C.B true)
    (hβ : β ∈ aleph1In M.carrier)
    (hb : ∀ α ∈ aleph1In M.carrier, β ⊆ α → ¬ Agree (apply g α) (System.total hH)) :
    ∃ t ∈ H, ∀ α ∈ aleph1In M.carrier, β ⊆ α → ¬ Agree (apply g α) t := by
  have h₁ := aleph1In_mem (M := M.carrier)
  have he := sdiff_mem C.sys.coords hj
  have hβ' := trans h₁ hβ
  have hd : Definable1 M.carrier fun v ↦ ∀ α ∈ aleph1In M.carrier, β ⊆ α →
      ¬ restrict (apply g α) (C.κ \ j) ⊆ v := by
    zfdef [def_app, app_mem]
  obtain ⟨t, ht, hu⟩ := eventually_below hH hd fun v hv α hα hle hs ↦ hb _ hα hle (by
    intro k a b ha hb
    have hk := (ZFSet.pair_mem_prod.mp
      ((System.total_func hH fun _ h ↦ (ZFSet.mem_sdiff.mp h).1).1 hb)).1
    exact (System.total_function hH).2 k a b
      (System.sub_total hH hv (hs (pair_mem_restrict.mpr ⟨ha, hk⟩))) hb)
  refine ⟨t, ht, fun α hα hle ha ↦ ?_⟩
  have hs : restrict (apply g α) (C.κ \ j) ∈ (C.sys.tail hj).P := by
    refine System.mem_poset.mpr ⟨C.sys.cut he (hp α hα), ?_⟩
    rw [dom_restrict]
    exact fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨v, hv, hvs, hvt⟩ := (System.compat_iff hs (hH.subset ht)).mpr
    (fun _ _ _ hk ↦ ha _ _ _ (pair_mem_restrict.mp hk).1)
  exact hu _ hv hvt _ hα hle (System.le_iff.mp hvs).2.2

/-- Some suffix of a limit agrees with unboundedly many prescribed patterns. -/
theorem unbounded_agreement (I : C.Iter f i) (h₀ : ∅ ∈ i)
    (hl : ∀ k ∈ i, insert k k ∈ i) (hs : Prepared (I.stage _ h₀))
    (hg : g ∈ M.carrier)
    (hp : ∀ α ∈ aleph1In M.carrier, apply g α ∈ (C.sys.poset I.mem).P) :
    ∃ j, ∃ hj : j ∈ i, ∃ H, ∃ hH : IsGeneric (C.sys.tail (trans I.mem hj)) H,
      ∀ β ∈ aleph1In M.carrier, ∃ α ∈ aleph1In M.carrier, β ⊆ α ∧
        Agree (apply g α) (System.total hH) := by
  by_contra! hn
  let R t β := ∀ α ∈ aleph1In M.carrier, β ⊆ α → ¬ Agree (apply g α) t
  have h₁ := aleph1In_mem (M := M.carrier)
  have hr : Definable2 M.carrier R := by
    unfold R
    zfdef [def_app, app_mem, agree_def (V := M.carrier)]
  have hd : Definable2 M.carrier fun _ t ↦ ∃ β ∈ aleph1In M.carrier, R t β := by zfdef [hr]
  obtain ⟨X, F, h⟩ := coverage I h₀ hl hs hd (by
    intro j hj H hH
    obtain ⟨β, hβ, hb⟩ := hn _ hj _ hH
    obtain ⟨t, ht, hh⟩ := bound_agreement (C := C) (trans I.mem hj) hH hg
      (fun _ hα ↦ (System.mem_poset.mp (hp _ hα)).1) hβ hb
    exact ⟨_, ht, _, hβ, hh⟩)
  have hf := h.mem
  have hd' : Definable2 M.carrier fun j β ↦ R (apply F j) β := by
    zfdef [hr, def_app, app_mem]
  obtain ⟨β, hβ, hb⟩ := bound_requests h.cuts h.count hd' h.good
  obtain ⟨hp, hdom⟩ := System.mem_poset.mp (hp _ hβ)
  obtain ⟨j, hj, ha⟩ := h.cover _ hp hdom
  obtain ⟨α, hα, hr⟩ := hb _ hj
  exact hr _ hβ (sub_stage hβ hα) ha

end TopologyByExample.Forcing.CaptureWide
