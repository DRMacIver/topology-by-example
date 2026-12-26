/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Patterns
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed

/-!
# Patterns in models with the same countable sets

Assignments and patterns are countable objects over a set of coordinates. Hence two
models with the same countable subsets of the sets of the smaller one have the same
assignments (`same_assignments`) and the same patterns (`same_patterns`) on every old
set of coordinates, and a coherent system remains one in the larger model (`System.lift`).

This file was written by Codex (OpenAI's AI model), Gemini (Google's AI model) and
Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel CaptureStart

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {D B : ZFSet.{u}} {wide : Bool}

/-- Models with the same countable sets have the same assignments. -/
theorem same_assignments (h : FixedCounts V W) (hD : D ∈ V) :
    assignments W D wide = assignments V D wide := by
  have he : letters W wide = letters V wide := by cases wide <;> [rfl; exact h.aleph1]
  ext s
  rw [mem_assignments (h.sub hD), mem_assignments hD, he]
  constructor
  · rintro ⟨hm, hp, hf, hc⟩
    have hc' := assignment_countable (h.sub hD) (wide := wide) (s := s)
      ((mem_assignments (h.sub hD)).mpr ⟨hm, he.symm ▸ hp, hf, hc⟩)
    have hv := h.old _ (prod_mem hD letters_mem) s hm hp hc'
    exact ⟨hv, hp, hf, h.down (dom_mem hv) hc⟩
  · exact fun ⟨hm, hp, hf, hc⟩ ↦ ⟨h.sub hm, hp, hf, h.up hc⟩

/-- Models with the same countable sets have the same patterns. -/
theorem same_patterns (h : FixedCounts V W) (S : System V D B wide) :
    patterns W D B wide = patterns V D B wide := by
  have ha := same_assignments h S.coords (wide := wide)
  ext t
  simp only [patterns, ZFSet.mem_sep, ha]
  refine and_congr_right fun ht ↦ forall₂_congr fun u hu ↦ ?_
  exact (coherentIn_iff (h.sub S.coords) (ha.symm ▸ ht) (ha.symm ▸ S.sub hu)).trans
    (coherentIn_iff S.coords ht (S.sub hu)).symm

/-- A coherent system is one in any larger model with the same countable sets. -/
theorem System.lift (h : FixedCounts V W) (S : System V D B wide) : System W D B wide where
  coords := h.sub S.coords
  mem := h.sub S.mem
  sub := (same_assignments h S.coords (wide := wide)).symm ▸ S.sub
  coh := S.coh
  cover X hX hs hc :=
    have hv := h.old _ S.coords X hX hs hc
    S.cover X hv hs (h.down hv hc)

end TopologyByExample.Forcing.CapturePatterns
