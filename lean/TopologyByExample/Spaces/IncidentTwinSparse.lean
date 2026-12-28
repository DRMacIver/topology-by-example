/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinActiveSize
public import TopologyByExample.Spaces.IncidentTwinExtent
public import TopologyByExample.Spaces.IncidentTwinKernel

/-!
# Sparse incidence of sequential order two

All ordered edges within a countable sample suffice for a
nonclosed set of active anchors. There are only countably many
vertices, so on a selective base countable extent is preserved.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins

open Set Topology PiNat TwinPatches IsolatedTwins UrysohnSeparators

variable (D : Data) (S : Set Code)

/-- Attach edges only between codes in the sample. -/
def sparse : Graph := ⟨D, fun a b ↦ a.val ∈ S ∧ b.val ∈ S⟩

theorem sparse_countable (h : Sample S) : Countable (sparse D S).Edge := by
  have := h.1.to_subtype
  let f (e : (sparse D S).Edge) : S × S :=
    (⟨e.val.1.val, e.property.2.1⟩, ⟨e.val.2.val, e.property.2.2⟩)
  have hi : Function.Injective f := by
    intro e e' he
    exact Subtype.ext (Prod.ext (Subtype.ext (congrArg (fun p : S × S ↦ p.1.val) he))
      (Subtype.ext (congrArg (fun p : S × S ↦ p.2.val) he)))
  exact hi.countable

theorem sparse_active (hs : S ⊆ D.extra) (h : Sample S)
    (a : D.extra) (ha : a.val ∈ S) : (sparse D S).Active a := by
  intro n
  obtain ⟨b, hb, he, hm⟩ := h.2.2 a.val ha n
  have hn : a ≠ ⟨b, hs hb⟩ := fun e ↦ he (congrArg Subtype.val e.symm)
  refine ⟨⟨(a, ⟨b, hs hb⟩), hn, ha, hb⟩, Or.inl rfl, ?_⟩
  change n ≤ firstDiff a.val b
  rw [firstDiff_comm]
  exact (mem_cylinder_iff_le_firstDiff he _).mp hm

theorem sparse_not_closed (hd : D.Selective) (hs : S ⊆ D.extra) (h : Sample S) :
    ¬IsClosed (sparse D S).active := by
  intro hc
  refine h.2.1 (((sparse D S).small_active hd hc).mono (closure_mono ?_))
  intro x hx
  let a : D.extra := ⟨x, hs hx⟩
  exact ⟨(sparse D S).anchor a false, ⟨a, false, rfl, sparse_active D S hs h a hx⟩, rfl⟩

theorem sparse_strong (h : Sample S) : Strong (sparse D S).Space :=
  (sparse D S).strong_of_cutoffs ((sparse D S).edge_cutoffs (sparse_countable D S h))

end TopologyByExample.IncidentTwins
