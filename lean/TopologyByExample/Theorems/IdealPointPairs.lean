/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointInterpolate

/-!
# Two-point homogeneity of products by successive shears

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

namespace GroupProduct

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [AddGroup X] [IsTopologicalAddGroup X] [AddGroup Y] [IsTopologicalAddGroup Y]

omit [AddGroup X] [IsTopologicalAddGroup X] in
/-- Prescribe the second coordinates when the first ones are distinct. -/
theorem set_second [T1Space X] (h : ∀ a b, Separate X Y a b)
    {p q : X × Y} (hp : p.1 ≠ q.1) (a b : Y) :
    ∃ e : X × Y ≃ₜ X × Y, e p = (p.1, a) ∧ e q = (q.1, b) := by
  obtain ⟨f, hf, hg⟩ := h (-p.2 + a) (-q.2 + b) p.1 {q.1} isClosed_singleton hp
  refine ⟨shear f, Prod.ext rfl ?_, Prod.ext rfl ?_⟩
  · change p.2 + f p.1 = a
    rw [hf, add_neg_cancel_left]
  change q.2 + f q.1 = b
  rw [show f q.1 = -q.2 + b from hg rfl, add_neg_cancel_left]

variable [T1Space X] [T1Space Y]

omit [AddGroup Y] [IsTopologicalAddGroup Y] [T1Space X] in
theorem set_first (h : ∀ a b, Separate Y X a b) {p q : X × Y}
    (hp : p.2 ≠ q.2) (a b : X) :
    ∃ e : X × Y ≃ₜ X × Y, e p = (a, p.2) ∧ e q = (b, q.2) := by
  obtain ⟨e, he, hf⟩ := set_second h (p := p.swap) (q := q.swap) hp a b
  exact ⟨(Homeomorph.prodComm _ _).trans (e.trans (Homeomorph.prodComm _ _)),
    congrArg Prod.swap he, congrArg Prod.swap hf⟩

/-- Normalize an ordered pair to prescribed distinct coordinates. -/
theorem normalize (h : ∀ a b, Separate X Y a b) (g : ∀ a b, Separate Y X a b)
    {x : X} {y : Y} (hx : x ≠ 0) (hy : y ≠ 0) {p q : X × Y} (hp : p ≠ q) :
    ∃ e : X × Y ≃ₜ X × Y, e p = (x, y) ∧ e q = (0, 0) := by
  have step : ∃ e : X × Y ≃ₜ X × Y, (e p).2 ≠ (e q).2 := by
    by_cases ht : p.2 ≠ q.2
    · exact ⟨Homeomorph.refl _, ht⟩
    obtain ⟨e, he, hf⟩ := set_second h (p := p) (q := q)
      (fun hh ↦ hp (Prod.ext hh (not_not.mp ht))) y 0
    exact ⟨e, by rw [he, hf]; exact hy⟩
  obtain ⟨e, he⟩ := step
  obtain ⟨f, hf, hf'⟩ := set_first g he x 0
  obtain ⟨l, hl, hl'⟩ := set_second h (p := f (e p)) (q := f (e q))
    (by rw [hf, hf']; exact hx) y 0
  refine ⟨e.trans (f.trans l), ?_, ?_⟩
  · change l (f (e p)) = _
    rw [hl, hf]
  change l (f (e q)) = _
  rw [hl', hf']

/-- In particular, this applies to two path connected Tychonoff groups,
or to two groups with a clopen base. -/
theorem two [Nontrivial X] [Nontrivial Y]
    (h : ∀ a b, Separate X Y a b) (g : ∀ a b, Separate Y X a b) :
    StronglyTwoHomogeneousSpace (X × Y) := by
  obtain ⟨x, hx⟩ := exists_ne (0 : X)
  obtain ⟨y, hy⟩ := exists_ne (0 : Y)
  refine ⟨fun p q r s hp hr ↦ ?_⟩
  obtain ⟨e, he, he'⟩ := normalize h g hx hy hp
  obtain ⟨f, hf, hf'⟩ := normalize h g hx hy hr
  exact ⟨e.trans f.symm, (f.eq_symm_apply.mpr (hf.trans he.symm)).symm,
    (f.eq_symm_apply.mpr (hf'.trans he'.symm)).symm⟩

end GroupProduct

end TopologyByExample
