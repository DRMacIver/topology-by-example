/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3062.Space
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import Mathlib.Analysis.Real.Cardinality

/-!
# TBE-OP-3062: a Tychonoff star-Lindelöf `(a)`-space with extent `2^𝔠`

M. Bonanzinga and M. V. Matveev (*Open Problems in Topology II*, Ch. 2, Question 14) ask whether
the extent of every Tychonoff star-Lindelöf space with property `(a)` is at most `𝔠`. The answer
is no. Y.-K. Song (*Spaces with large extent and large star-Lindelöf number*, Houston J. Math.
29 (2003)) answered Matveev's question positively, as recorded by Song in *Spaces with large
relative extent*, Czechoslovak Math. J. 57 (2007), 387–394; Song's 2003 paper was not read, and
the space and proof below are the agents' own.

The space (`Space.lean`) is a variant of Matveev's space `(Dᵏ × ω) ∪ (Z × {ω})` (Matveev,
*How weak is weak extent?*, Topology Appl. 119 (2002), uses `κ + 1` levels; the form with `ω`
levels is the one described by Song in the 2007 paper), with `κ = 2^𝔠` and the Cantor cube
replaced by its Alexandroff duplicate, so that every dense set contains all the isolated points of
the levels. The use of the duplicate, and the arguments for property `(a)`, are the agents' own.
It is Tychonoff as a subspace of a compact Hausdorff space; for every open cover and dense set
`D` there is a countable closed discrete `E ⊆ D` whose star is the whole space
(`exists_closed_discrete_star`), which gives both star-Lindelöfness and property `(a)`; and the
top points form a closed discrete set of cardinality `2^𝔠 > 𝔠`. The step reaching the top points
uses a countable colouring of a finite set mapping, as in Matveev's use of Fodor's theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology Cardinal TopologyByExample.AlexandroffDuplicate OnePoint
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3062

/-- The space is star-Lindelöf. -/
theorem starLindelofSpace : StarLindelofSpace Space := by
  intro 𝒰 hU hcov
  obtain ⟨E, -, hE, -, -, hst⟩ := exists_closed_discrete_star 𝒰 hU hcov univ dense_univ
  exact ⟨E, hE, hst⟩

/-- The space has property `(a)`. -/
theorem hasPropertyA : HasPropertyA Space := by
  intro 𝒰 hU hcov D hD
  obtain ⟨E, hED, -, hcl, hdisc, hst⟩ := exists_closed_discrete_star 𝒰 hU hcov D hD
  exact ⟨E, hED, hcl, hdisc, hst⟩

/-- The set of top points. -/
def tops : Set Space := {p | p.val.2 = ∞}

/-- The top points form a closed set. -/
theorem isClosed_tops : IsClosed tops :=
  isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)

/-- The top points are the points `topPt α`. -/
theorem tops_eq : tops = range topPt := by
  ext ⟨⟨l, k⟩, hp⟩
  constructor
  · intro h
    change k = ∞ at h
    subst h
    rcases hp with h | ⟨α, h⟩
    · exact (h rfl).elim
    · exact ⟨α, Subtype.ext (Prod.ext h.symm rfl)⟩
  · rintro ⟨α, h⟩
    rw [← h]
    rfl

/-- Distinct indices give distinct top points. -/
theorem topPt_injective : Function.Injective topPt := by
  intro α β h
  have := congrFun (congrArg (fun p : Space => fst p.val.1) h) α
  simpa [topPt, z, eq_comm] using this

/-- The top points form a discrete set: `topPt α` is the only top point whose
first coordinate is `true` at `α`. -/
theorem isDiscrete_tops : IsDiscrete tops := by
  rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
  rintro ⟨p, hp⟩
  obtain ⟨α, rfl⟩ := tops_eq ▸ hp
  have : ({⟨topPt α, hp⟩} : Set tops) =
      Subtype.val ⁻¹' {q : Space | fst q.val.1 α = true} := by
    ext ⟨q, hq⟩
    obtain ⟨β, rfl⟩ := tops_eq ▸ hq
    simp only [mem_singleton_iff, Subtype.mk.injEq, mem_preimage, mem_ofPred_eq]
    constructor
    · intro h; rw [h]; simp [topPt, z]
    · intro h
      have : α = β := by simpa [topPt, z, eq_comm] using h
      rw [this]
  rw [this]
  refine IsOpen.preimage continuous_subtypeVal ?_
  have hc : Continuous fun q : Space => fst q.val.1 α :=
    (continuous_apply α).comp (AlexandroffDuplicate.continuous_fst.comp
      (_root_.continuous_fst.comp continuous_subtypeVal))
  exact hc.isOpen_preimage {true} (isOpen_discrete _)

/-- The extent of the space exceeds `𝔠`: the top points form a closed discrete set of
cardinality `2^𝔠`. -/
theorem continuum_lt_topExtent : 𝔠 < topExtent Space := by
  have hmk : #tops = 2 ^ 𝔠 := by
    rw [tops_eq, mk_range_eq _ topPt_injective, Idx, mk_set, mk_real]
  have hbdd : BddAbove {κ : Cardinal.{0} | ∃ D : Set Space, IsClosed D ∧ IsDiscrete D ∧ #D = κ} :=
    ⟨#Space, by rintro κ ⟨D, -, -, rfl⟩; exact mk_set_le D⟩
  calc 𝔠 < 2 ^ 𝔠 := cantor 𝔠
    _ = #tops := hmk.symm
    _ ≤ topExtent Space := le_csSup hbdd ⟨tops, isClosed_tops, isDiscrete_tops, rfl⟩

/-- There is a Tychonoff star-Lindelöf `(a)`-space with extent greater than `𝔠`. -/
theorem disproved : ¬ BonanzingaMatveevStarLindelofPropertyAExtentBound := fun h =>
  (h Space inferInstance starLindelofSpace hasPropertyA).not_gt continuum_lt_topExtent

end TopologyByExample.OpenProblems.Solutions.TbeOp3062
