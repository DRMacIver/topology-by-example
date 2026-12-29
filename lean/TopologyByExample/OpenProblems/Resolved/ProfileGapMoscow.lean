/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileGapOpen
public import TopologyByExample.Theorems.MarkovFree
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A first-countable space with two non-Moscow free groups

The three sequence words force the identity into the closure of the
open region. Every Gδ containing the identity contains a jump word,
which lies outside this closure. The same argument applies to the
free topological group and the free abelian topological group.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FreeMoscow

@[expose] public noncomputable section


open ArhangelskiiTkachenkoGroups2

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {ι : X → G}

/-- Any Gδ through the identity contains a jump word. -/
theorem meets_jumps (hi : Continuous ι) {V : Set G} (hv : IsGδ V) (h : (1 : G) ∈ V) :
    ∃ p, gap ι p ∈ V := by
  obtain ⟨U, hu, rfl⟩ := isGδ_iff_eq_iInter_nat.mp hv
  let f (q : DoubleArrow × DoubleArrow) := ι (core q.1) * (ι (core q.2))⁻¹
  have he : Continuous core := continuous_id.prodMk continuous_const
  have hc : Continuous f :=
    (hi.comp (he.comp continuous_fst)).mul (hi.comp (he.comp continuous_snd)).inv
  have hf (n : ℕ) : {p | gap ι p ∉ U n}.Finite :=
    cofinite_jumps ((hu n).preimage hc) fun x ↦ by
      change ι (core x) * (ι (core x))⁻¹ ∈ U n
      rw [mul_inv_cancel]
      exact mem_iInter.mp h n
  by_contra! hn
  have hs : (univ : Set OmegaOne).Countable := by
    refine (countable_iUnion (fun n ↦ (hf n).countable)).mono ?_
    intro p _
    obtain ⟨n, h⟩ := not_forall.mp (mt mem_iInter.mpr (hn p))
    exact mem_iUnion.mpr ⟨n, h⟩
  exact not_countable (countable_univ_iff.mp hs)

/-- Continuity of the generator map and the abelian part of the universal
property already exclude the Moscow property. -/
theorem not_moscow (hi : Continuous ι) (h : Extends ι) : ¬ IsMoscowSpace G := by
  obtain ⟨T⟩ := tests h
  intro hm
  obtain ⟨V, hv, h₁, hs⟩ := hm _ T.isOpen_region _ (T.one_inside hi)
  obtain ⟨p, hp⟩ := meets_jumps hi hv h₁
  exact T.gap_outside h p (hs hp)

/-- The free topological group of a first-countable Tychonoff space
need not be Moscow. -/
theorem op1939 : ¬ FirstCountableSpaceFreeGroupMoscow := by
  intro hall
  have := tychonoff
  obtain ⟨hg, ht, hi, hu⟩ := FreeTopGroup.markov.{0, 0} (X := X)
  have hm := hall X (FreeTopGroup X) FreeTopGroup.ι tychonoff first_countable
    ⟨hg, ht, hi.isEmbedding, fun H _ _ _ _ ↦ hu H⟩
  exact not_moscow hi.continuous (fun H _ _ _ _ ↦ hu H) hm

/-- The same generating space yields a non-Moscow free abelian
topological group. -/
theorem op2365 : ¬ FirstCountableSpaceFreeAbelianGroupMoscow := by
  intro hall
  have := tychonoff
  obtain ⟨hg, ht, hi, hu⟩ := FreeAbelianTopGroup.markov.{0, 0} (X := X)
  have hm := hall X (FreeAbelianTopGroup X) FreeAbelianTopGroup.ι tychonoff first_countable
    ⟨hg, ht, hi.isEmbedding, fun H _ _ _ _ ↦ hu H⟩
  exact not_moscow hi.continuous (fun H _ _ _ _ ↦ hu H) hm

assert_standard_axioms op1939
assert_standard_axioms op2365

end

end TopologyByExample.OpenProblems.Resolved.FreeMoscow
