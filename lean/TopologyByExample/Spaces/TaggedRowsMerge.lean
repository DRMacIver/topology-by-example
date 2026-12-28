/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsSignatures

/-!
# Gluing matrices over an initial rectangle

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Matrix

namespace Condition

variable {T : Template}

theorem below {p q r : Condition T} {R : Set Label} {C : Set Height}
    (hr : p.rows ∩ q.rows ⊆ R) (hc : p.cols ∩ q.cols ⊆ C)
    (h : p.code R C = q.code R C) (hp : p.First C)
    (hrs : r.rows = p.rows ∪ q.rows)
    (hcs : r.cols = p.cols ∪ q.cols) (hbs : r.bits = p.bits ∪ q.bits)
    (hk : p.collapse ⊆ r.collapse) : r ≤ p := by
  have keep (d) (hd : d ∈ p.rows) (i) (hi : i ∈ p.cols) :
      (d, i) ∈ r.bits ↔ (d, i) ∈ p.bits := by
    rw [hbs]
    refine ⟨fun he ↦ he.elim id ?_, Or.inl⟩
    intro he
    have hb : p.bits ∩ (R ×ˢ C) = q.bits ∩ (R ×ˢ C) := congrArg (fun z ↦ z.2.1.val) h
    have hm : (d, i) ∈ q.bits ∩ (R ×ˢ C) :=
      ⟨he, hr ⟨hd, (q.good he).1⟩, hc ⟨hi, (q.good he).2.1⟩⟩
    exact (hb.symm ▸ hm : (d, i) ∈ p.bits ∩ (R ×ˢ C)).1
  refine ⟨hrs.symm ▸ subset_union_left, hcs.symm ▸ subset_union_left, hk, keep, ?_⟩
  intro d hd
  by_cases hd' : d ∈ p.rows
  · exact same hd' (keep _ hd')
  rw [hrs] at hd
  obtain ⟨e, he, hm⟩ := same_trace h.symm (hd.resolve_left hd')
  obtain ⟨a, ha⟩ := cut hp
  refine ⟨e, he, a, fun i hi ↦ ?_⟩
  rw [hbs, ← ha i hi]
  refine ⟨fun h' ↦ ?_, fun ht ↦ Or.inr ((hm i ht.2).mpr ht.1)⟩
  have h' := h'.resolve_left fun h' ↦ hd' (p.good h').1
  have hi' := hc ⟨hi, (q.good h').2.1⟩
  exact ⟨(hm i hi').mp h', hi'⟩

theorem compatible {p q : Condition T} {R : Set Label} {C : Set Height}
    (hr : p.rows ∩ q.rows ⊆ R) (hc : p.cols ∩ q.cols ⊆ C)
    (h : p.code R C = q.code R C) (hp : p.First C) (hq : q.First C) :
    ∃ r, r ≤ p ∧ r ≤ q := by
  let r : Condition T := {
    rows := p.rows ∪ q.rows
    cols := p.cols ∪ q.cols
    bits := p.bits ∪ q.bits
    collapse := p.collapse
    hr := p.hr.union q.hr
    hc := p.hc.union q.hc
    hu := p.hu
    ha := Or.inl p.ha
    good := by
      rintro d i (hi | hi)
      · exact ⟨Or.inl (p.good hi).1, Or.inl (p.good hi).2.1, (p.good hi).2.2⟩
      exact ⟨Or.inr (q.good hi).1, Or.inr (q.good hi).2.1, (q.good hi).2.2⟩
    unique := p.unique }
  have he : p.collapse = q.collapse := congrArg (fun z ↦ z.1.val) h
  exact ⟨r, below hr hc h hp rfl rfl rfl Subset.rfl,
    below (inter_comm _ _ ▸ hr) (inter_comm _ _ ▸ hc) h.symm hq
      (union_comm _ _) (union_comm _ _) (union_comm _ _) he.symm.subset⟩

end Condition

end Matrix

end TopologyByExample.TaggedRows
