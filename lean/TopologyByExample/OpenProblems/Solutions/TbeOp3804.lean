/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.SumPowerCdh.Basic

/-!
# TBE-OP-3804: `(S ⊕ ℙ)^ℕ` is not countably dense homogeneous

Let `S` be the Sorgenfrey line and `ℙ = ℕ → ℕ` the Baire space (homeomorphic to the irrationals).
The countable power `(S ⊕ ℙ)^ℕ` is not countably dense homogeneous
(`not_isCountablyDenseHomogeneous_nat`), so the catalogue statement, which asks this for every
index set `ι` with `ℵ₀ ≤ #ι < 𝔠`, is false (`disproved`).

This is an instance of `TopologyByExample.SumPowerCdh.not_isCountablyDenseHomogeneous` with
`L = S`: the open intervals with rational end points are infinite and every nonempty open set of
`S` contains one, and a continuous image of the Cantor space in `S` is compact, hence countable.

V. A. Chatyrko and A. Karassev, *Countable dense homogeneity and Hattori spaces*, Questions and
Answers in General Topology 39 (2021), 73–87, ask in Question 4.17 (read) whether `(S ⊕ ℙ)^τ` is
countably dense homogeneous for `ℵ₀ ≤ τ < 𝔠`. Only the case `τ = ℵ₀` is settled here; the
uncountable powers are not addressed. No published source recording this answer was found. The
argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and was checked by AI agents and by Lean; it has not been checked by a human. It is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3804

open Set Cardinal
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open scoped TopologyByExample.SorgenfreyLine

/-- The countable power `(S ⊕ ℙ)^ℕ` of the sum of the Sorgenfrey line and the Baire space is not
countably dense homogeneous. -/
theorem not_isCountablyDenseHomogeneous_nat :
    ¬ IsCountablyDenseHomogeneous (ℕ → (SorgenfreyLine ⊕ (ℕ → ℕ))) :=
  SumPowerCdh.not_isCountablyDenseHomogeneous (κ := {p : ℚ × ℚ // p.1 < p.2})
    (fun p ↦ Ioo (p.val.1 : ℝₗ) p.val.2) (fun p ↦ Ioo_infinite (by exact_mod_cast p.property))
    (fun U hU ⟨x, hx⟩ ↦ by
      obtain ⟨y, hxy, hU'⟩ := SorgenfreyLine.isOpen_iff.1 hU x hx
      obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hxy
      obtain ⟨r, hqr, hry⟩ := exists_rat_btwn hqy
      exact ⟨⟨(q, r), by exact_mod_cast hqr⟩,
        fun z hz ↦ hU' ⟨hxq.le.trans hz.1.le, hz.2.trans hry⟩⟩)
    (fun g hg ↦ SorgenfreyLine.countable_of_isCompact (isCompact_range hg))

/-- **TBE-OP-3804 is false**: for `ι = ℕ`, which satisfies `ℵ₀ ≤ #ι < 𝔠`, the power
`(S ⊕ ℙ)^ι` is not countably dense homogeneous. -/
theorem disproved : ¬ ChatyrkoKarassevSorgenfreyPlusIrrationalsPowerCdh := fun h ↦
  not_isCountablyDenseHomogeneous_nat (h ℕ (by simp) (by simpa using aleph0_lt_continuum))

end TopologyByExample.OpenProblems.Solutions.TbeOp3804
