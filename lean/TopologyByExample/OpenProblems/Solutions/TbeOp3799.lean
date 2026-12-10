/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.SumPowerCdh.Basic
public import Mathlib.Topology.ClopenBox

/-!
# TBE-OP-3799: `(A ⊕ C)^ℕ` is not countably dense homogeneous

Let `A` be Alexandroff's double arrow and `C = ℕ → Bool` the Cantor space. The countable power
`(A ⊕ C)^ℕ` is not countably dense homogeneous (`not_isCountablyDenseHomogeneous_nat`), so the
catalogue statement, which asks this for every index set `ι` with `ℵ₀ ≤ #ι < 𝔠`, is false
(`disproved`).

This is an instance of `TopologyByExample.SumPowerCdh.not_isCountablyDenseHomogeneous` with
`L = A`. Two facts about the double arrow are proved here.

* Every nonempty open set of `A` contains all points lying over some nondegenerate interval
  (`exists_proj_preimage_Ioo_subset`): a point `(x, 1)` has neighbourhoods `[(x, 1), b)`, and
  `b` lies over a number greater than `x`; a point `(x, 0)` symmetrically. So the sets of points
  over open intervals with rational end points, those of them that are infinite, form the
  required countable family.
* Every continuous map `f` from the Cantor space to `A` has countable range
  (`countable_range_of_continuous`). For a point `z` of `A` the set `Iic z` (if `z = (x, 0)`) or
  `Ici z` (if `z = (x, 1)`) is clopen, because `(x, 0)` and `(x, 1)` are adjacent. Its preimage
  under `f` is a clopen subset of the Cantor space, and together with the second coordinate of
  `z` it determines `z` when `z` is in the range of `f`. The Cantor space has only countably many
  clopen sets.

V. A. Chatyrko and A. Karassev, *Countable dense homogeneity and Hattori spaces*, Questions and
Answers in General Topology 39 (2021), 73–87, ask in Question 4.22 (read) whether `(A ⊕ C)^τ` is
countably dense homogeneous for `ℵ₀ ≤ τ < 𝔠`. Only the case `τ = ℵ₀` is settled here; the
uncountable powers are not addressed. No published source recording this answer was found. The
argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and was checked by AI agents and by Lean; it has not been checked by a human. The
proof of countable range here replaces the at most two-to-one map of the agents' written
argument by an injective one. It is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3799

open Set Cardinal TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.DoubleArrow

/-- Every nonempty open set of the double arrow contains every point lying over some
nondegenerate open interval of `[0, 1]`. -/
theorem exists_proj_preimage_Ioo_subset {U : Set DoubleArrow} (hU : IsOpen U) {z : DoubleArrow}
    (hz : z ∈ U) : ∃ α β : unitInterval, α < β ∧ proj ⁻¹' Ioo α β ⊆ U := by
  induction z using DoubleArrow.induction with
  | lower x hx =>
    obtain ⟨l, hl, hlU⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hz)
      ⟨upper 0 zero_lt_one, upper_lt_lower.2 hx⟩
    have hlx : proj l < x := by
      refine lt_of_not_ge fun hle ↦ hl.not_ge ?_
      induction l using DoubleArrow.induction with
      | lower y hy => exact lower_le_lower.2 hle
      | upper y hy => exact lower_le_upper.2 hle
    exact ⟨proj l, x, hlx, fun w hw ↦ hlU ⟨lt_of_proj_lt hw.1, (lt_of_proj_lt hw.2).le⟩⟩
  | upper x hx =>
    obtain ⟨u, hu, huU⟩ := exists_Ico_subset_of_mem_nhds (hU.mem_nhds hz)
      ⟨lower 1 zero_lt_one, upper_lt_lower.2 hx⟩
    have hxu : x < proj u := by
      refine lt_of_not_ge fun hle ↦ hu.not_ge ?_
      induction u using DoubleArrow.induction with
      | lower y hy => exact lower_le_upper.2 hle
      | upper y hy => exact upper_le_upper.2 hle
    exact ⟨x, proj u, hxu, fun w hw ↦
      huU ⟨(lt_of_proj_lt (p := upper x hx) hw.1).le, lt_of_proj_lt hw.2⟩⟩

/-- The set of points of the double arrow lying strictly over the real interval `(q, r)`. -/
def overIoo (p : ℚ × ℚ) : Set DoubleArrow := {w | (p.1 : ℝ) < proj w ∧ (proj w : ℝ) < p.2}

/-- Every nonempty open set of the double arrow contains an infinite set `overIoo p`. -/
theorem exists_overIoo_subset {U : Set DoubleArrow} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ p, (overIoo p).Infinite ∧ overIoo p ⊆ U := by
  obtain ⟨z, hz⟩ := hne
  obtain ⟨α, β, hαβ, hsub⟩ := exists_proj_preimage_Ioo_subset hU hz
  obtain ⟨q, hαq, hqβ⟩ := exists_rat_btwn (show (α : ℝ) < β from hαβ)
  obtain ⟨r, hqr, hrβ⟩ := exists_rat_btwn hqβ
  refine ⟨(q, r), ?_, fun w hw ↦ hsub ⟨?_, ?_⟩⟩
  · refine ((Ioo_infinite (show (q : ℝ) < r from hqr)).mono ?_).of_image (fun w ↦ (proj w : ℝ))
    intro s hs
    obtain ⟨w, hw⟩ := surjective_proj ⟨s, (unitInterval.nonneg α).trans (hαq.trans hs.1).le,
      (hs.2.trans hrβ).le.trans (unitInterval.le_one β)⟩
    refine ⟨w, ?_, by simp [hw]⟩
    simpa [overIoo, hw] using hs
  · exact Subtype.coe_lt_coe.1 (hαq.trans hw.1)
  · exact Subtype.coe_lt_coe.1 (hw.2.trans hrβ)

/-- The second coordinate of a point of the double arrow: `false` on the lower arrow and `true`
on the upper arrow. -/
def tag (z : DoubleArrow) : Bool := (ofLex (z : unitInterval ×ₗ Bool)).2

/-- The set `Iic z` for a point `z` of the lower arrow, `Ici z` for a point of the upper arrow. -/
def side (z : DoubleArrow) : Set DoubleArrow := if tag z then Ici z else Iic z

/-- Each set `side z` is clopen. -/
theorem isClopen_side (z : DoubleArrow) : IsClopen (side z) := by
  induction z using DoubleArrow.induction with
  | lower x hx =>
    change IsClopen (Iic (lower x hx))
    refine ⟨isClosed_Iic, ?_⟩
    by_cases hx' : x < 1
    · rw [← (lower_covBy_upper (hx' := hx')).Iio_eq]
      exact isOpen_Iio
    · convert isOpen_univ
      refine eq_univ_of_forall fun p ↦ ?_
      induction p using DoubleArrow.induction with
      | lower y hy => exact lower_le_lower.2 (unitInterval.le_one y |>.trans (not_lt.1 hx'))
      | upper y hy => exact upper_le_lower.2 (hy.trans_le (not_lt.1 hx'))
  | upper x hx =>
    change IsClopen (Ici (upper x hx))
    refine ⟨isClosed_Ici, ?_⟩
    by_cases hx' : 0 < x
    · rw [← (lower_covBy_upper (hx := hx')).Ioi_eq]
      exact isOpen_Ioi
    · convert isOpen_univ
      refine eq_univ_of_forall fun p ↦ ?_
      induction p using DoubleArrow.induction with
      | lower y hy => exact upper_le_lower.2 ((not_lt.1 hx').trans_lt hy)
      | upper y hy => exact upper_le_upper.2 ((not_lt.1 hx').trans (unitInterval.nonneg y))

/-- Every continuous map from the Cantor space to the double arrow has countable range. -/
theorem countable_range_of_continuous (f : (ℕ → Bool) → DoubleArrow) (hf : Continuous f) :
    (range f).Countable := by
  have : Countable (Clopens (ℕ → Bool)) := Clopens.countable_iff_secondCountable.2 inferInstance
  have hcl : {s : Set (ℕ → Bool) | IsClopen s}.Countable := by
    refine (countable_range fun c : Clopens (ℕ → Bool) ↦ (c : Set (ℕ → Bool))).mono ?_
    intro s hs
    exact ⟨⟨s, hs⟩, rfl⟩
  refine MapsTo.countable_of_injOn (f := fun z ↦ (f ⁻¹' side z, tag z))
    (t := {s | IsClopen s} ×ˢ Set.univ) (fun z _ ↦ ⟨(isClopen_side z).preimage hf, trivial⟩) ?_
    (hcl.prod countable_univ)
  rintro _ ⟨x, rfl⟩ _ ⟨x', rfl⟩ hxx'
  simp only [Prod.mk.injEq] at hxx'
  obtain ⟨hs, ht⟩ := hxx'
  have h₁ : x ∈ f ⁻¹' side (f x') ↔ x ∈ f ⁻¹' side (f x) := by rw [hs]
  have h₂ : x' ∈ f ⁻¹' side (f x') ↔ x' ∈ f ⁻¹' side (f x) := by rw [hs]
  simp only [side, mem_preimage, ← ht] at h₁ h₂
  rcases hb : tag (f x) with _ | _ <;> simp only [hb, Bool.false_eq_true, ↓reduceIte, mem_Iic,
    mem_Ici, le_refl, true_iff, iff_true] at h₁ h₂
  · exact le_antisymm h₁ h₂
  · exact le_antisymm h₂ h₁

/-- The countable power `(A ⊕ C)^ℕ` of the sum of the double arrow and the Cantor space is not
countably dense homogeneous. -/
theorem not_isCountablyDenseHomogeneous_nat :
    ¬ IsCountablyDenseHomogeneous (ℕ → (DoubleArrow ⊕ (ℕ → Bool))) := by
  have : Nonempty DoubleArrow := ⟨upper 0 zero_lt_one⟩
  refine SumPowerCdh.not_isCountablyDenseHomogeneous (κ := {p : ℚ × ℚ // (overIoo p).Infinite})
    (fun p ↦ overIoo p.val) (fun p ↦ p.property) (fun U hU hne ↦ ?_)
    countable_range_of_continuous
  obtain ⟨p, hp, hpU⟩ := exists_overIoo_subset hU hne
  exact ⟨⟨p, hp⟩, hpU⟩

/-- **TBE-OP-3799 is false**: for `ι = ℕ`, which satisfies `ℵ₀ ≤ #ι < 𝔠`, the power
`(A ⊕ C)^ι` is not countably dense homogeneous. -/
theorem disproved : ¬ ChatyrkoKarassevDoubleArrowPlusCantorPowerCdh := fun h ↦
  not_isCountablyDenseHomogeneous_nat (h ℕ (by simp) (by simpa using aleph0_lt_continuum))

end TopologyByExample.OpenProblems.Solutions.TbeOp3799
