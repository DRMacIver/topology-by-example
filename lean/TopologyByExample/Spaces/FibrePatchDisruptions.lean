/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchDiscontinuity

/-!
# Discontinuities on the label space

Treat the labels over a code with their original topology. A
continuous map on a closed subspace has continuous restrictions
on all but countably many full fibres.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.System

open Set Filter Topology TopologicalSpace

variable {Y : Type} [TopologicalSpace Y] {Z : Type*} [TopologicalSpace Z]

/-- Codes at which the whole set of labels lies in the chosen subspace. -/
def fullCodes (M : System Y) (R : Set M.Space) : Set Code :=
  {a | ∀ y, M.point (a, y) ∈ R}

variable [FirstCountableTopology Y] [Nontrivial Y] {M : System Y}

theorem Rich.no_alternation (h : M.Rich) {R : Set M.Space} (hr : IsClosed R)
    {f : M.Space → Z} (hf : ContinuousOn f R) {S : Set Code} (hs : ¬S.Countable)
    (he : S ⊆ M.fullCodes R) {y : Y} {F G : Set Z} (hc : IsClosed F) (hg : IsClosed G)
    (hd : Disjoint F G) (ha : ∀ a ∈ S, f (M.point (a, y)) ∈ F)
    (hb : ∀ a ∈ S, ∀ n, ∃ z ∈ base y n, f (M.point (a, z)) ∈ G) : False := by
  let A (n : ℕ) := {x ∈ R | M.label x ∈ base y n ∧
    f x ∈ if n % 2 = 0 then F else G}
  have hh (n : ℕ) : S ⊆ M.code '' A n := by
    intro a hm
    by_cases hn : n % 2 = 0
    · refine ⟨M.point (a, y), ⟨he hm y, base_mem _ _, ?_⟩, rfl⟩
      rw [ite_eq_left hn]
      exact ha a hm
    obtain ⟨z, hz, hz'⟩ := hb a hm n
    refine ⟨M.point (a, z), ⟨he hm z, hz, ?_⟩, rfl⟩
    rw [ite_eq_right hn]
    exact hz'
  have hu : ¬(⋂ n, closure (M.code '' A n)).Countable :=
    fun h' ↦ hs (h'.mono (subset_iInter fun n ↦ (hh n).trans subset_closure))
  obtain ⟨u, a, hm, _, ht⟩ := h.selection (A := A) (y := y) (fun n _ hx ↦ hx.2.1) hu
  have hu' : ∀ᶠ n in atTop, u n ∈ R := Eventually.of_forall fun n ↦ (hm n).1
  have he' := (hf _ (hr.mem_of_tendsto ht hu')).tendsto.comp
    (tendsto_nhdsWithin_iff.mpr ⟨ht, hu'⟩)
  exact alternate hc hg hd he' fun n ↦ (hm n).2.2

variable [Countable Y] [RegularSpace Z] [SecondCountableTopology Z]

theorem Rich.discontinuities (h : M.Rich) {R : Set M.Space} (hr : IsClosed R)
    {f : M.Space → Z} (hf : ContinuousOn f R) :
    {a ∈ M.fullCodes R | ¬Continuous (fun y ↦ f (M.point (a, y)))}.Countable := by
  by_contra hu
  obtain ⟨B, hb⟩ := exists_seq_basis Z
  let P (t : Y × ℕ × ℕ) (a : Code) := f (M.point (a, t.1)) ∈ B t.2.1 ∧
    closure (B t.2.1) ⊆ B t.2.2 ∧
    ∀ n, ∃ z ∈ base t.1 n, f (M.point (a, z)) ∉ B t.2.2
  obtain ⟨⟨y, i, j⟩, hs⟩ := thin hu (P := P) (by
    intro a ha
    obtain ⟨y, i, j, hh⟩ := discontinuity hb ha.2
    exact ⟨(y, i, j), hh⟩)
  obtain ⟨a, ha, _⟩ := outside hs countable_empty
  refine h.no_alternation hr hf hs (fun _ hm ↦ hm.1.1) (y := y) (F := closure (B i))
    (G := (B j)ᶜ) isClosed_closure (hb.isOpen (mem_range_self j)).isClosed_compl
    (disjoint_left.mpr fun _ hx hn ↦ hn (ha.2.2.1 hx))
    (fun _ hm ↦ subset_closure hm.2.1) (fun _ hm ↦ hm.2.2.2)

end TopologyByExample.FibrePatches.System
