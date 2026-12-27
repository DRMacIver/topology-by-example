/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinActiveSize
public import TopologyByExample.Spaces.IncidentTwinCounterexample

/-!
# Stars on the set of twin codes

For one source and arbitrary targets, only the two source anchors
can be active, even when there are uncountably many edges.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins

open Set Topology PiNat IsolatedTwins UrysohnSeparators

namespace Graph

variable (G : Graph)

theorem large_edges (ha : ¬G.base.extra.Countable) (a : G.base.extra)
    (h : ∀ b, a ≠ b → G.adj a b) : ¬Countable G.Edge := by
  intro hc
  refine ha (((countable_range (fun e : G.Edge ↦ e.val.2.val)).insert a.val).mono ?_)
  intro x hx
  by_cases he : x = a.val
  · exact Or.inl he
  have hn : a ≠ ⟨x, hx⟩ := fun e ↦ he (congrArg Subtype.val e.symm)
  exact Or.inr ⟨⟨(a, ⟨x, hx⟩), hn, h _ hn⟩, rfl⟩

theorem full_edges (hf : G.Full) (ha : ¬G.base.extra.Countable) : ¬Countable G.Edge := by
  have hh : G.base.extra.Nonempty := ne_empty_iff_nonempty.mp fun he ↦
    ha (he.symm ▸ countable_empty)
  exact G.large_edges ha hh.to_subtype.some (hf _)

theorem small_edges (ha : G.base.extra.Countable) : Countable G.Edge := by
  have := ha.to_subtype
  infer_instance

end Graph

variable (D : Data) (a : D.extra)

/-- An ordered star, each edge going from the fixed centre to a different code. -/
def star : Graph := ⟨D, fun b _ ↦ b = a⟩

theorem star_active {b : D.extra} (hb : (star D a).Active b) : b = a := by
  by_contra h
  obtain ⟨n, hn⟩ := (star D a).exclude (a := a) (b := b) (fun e ↦ h e.symm)
  obtain ⟨e, he, hl⟩ := hb n
  exact hn e he hl (Or.inl e.property.2.symm)

theorem star_closed : IsClosed (star D a).active := by
  have he : (star D a).active ⊆ range ((star D a).anchor a) := by
    rintro _ ⟨b, i, rfl, h⟩
    exact ⟨i, congrArg (fun z : D.extra ↦ (star D a).anchor z i) (star_active D a h).symm⟩
  exact ((finite_range _).subset he).isClosed

theorem star_edges (ha : ¬D.extra.Countable) : ¬Countable (star D a).Edge :=
  (star D a).large_edges ha a (fun _ _ ↦ rfl)

theorem star_cutoffs : (star D a).Cutoffs :=
  (star D a).active_cutoffs ((countable_singleton a).mono fun _ h ↦ star_active D a h)

theorem star_strong : Strong (star D a).Space :=
  (star D a).strong_of_cutoffs (star_cutoffs D a)

end TopologyByExample.IncidentTwins
