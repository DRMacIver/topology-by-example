/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# Resolution of `TBE-OP-4780` (`GeorgiouAlexandroffT0LargeIndExactKernelCard`)

Disproves `GeorgiouAlexandroffT0LargeIndExactKernelCard` (Georgiou–Hattori–Megaritis–Sereti,
QAGT 42(1), Question 3.38, p. 20), which asks whether for all positive integers `m, n` there exists
an Alexandroff `T₀`-space `X` with `Ind(X) = m` and exactly `n` closed subsets `F` satisfying
`Ind_F(X) = m`.

## Proof summary

No topological space `X` with `Ind(X) = 1` can have exactly `1` closed subset `F` with
`Ind_F(X) = 1` (the argument in fact shows that for every `m ≥ 1`, the number of closed sets with
`Ind_F(X) = m` is always at least `2`):

Since `Ind(X) = 1`, we have `¬ LargeInductiveDimLe 0 X`, so there exist a closed set `F` and an
open set `U ⊇ F` with no clopen separator `V` (`F ⊆ V ⊆ U`, `frontier V = ∅`). Then `F` belongs to
the maximal-`Ind` kernel. Consider the complementary closed set `F' = Uᶜ` inside the open set
`U' = Fᶜ`. Any clopen separator `V'` with `F' ⊆ V' ⊆ U'` would yield a clopen separator
`V = (V')ᶜ` with `F ⊆ V ⊆ U`, a contradiction; hence `F'` also belongs to the kernel. Moreover
`F ≠ F'` because `F ∩ F' = ∅` and `F ≠ ∅` (otherwise `V = ∅` separates `F` and `U`). Thus the
kernel has cardinality at least `2`, contradicting `n = 1`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4780

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Set

/-- Negative resolution of `TBE-OP-4780`: no topological space with `Ind(X) = 1` has exactly one
closed subset `F` satisfying `Ind_F(X) = 1`. -/
theorem disproved : ¬ GeorgiouAlexandroffT0LargeIndExactKernelCard := by
  intro h
  obtain ⟨X, tX, _, _, ⟨_, hInd1, hnot0⟩, hcard⟩ := h 1 1 Nat.zero_lt_one Nat.zero_lt_one
  have hInd0_not : ¬ LargeInductiveDimLe 0 X := hnot0.resolve_left Nat.one_ne_zero
  unfold LargeInductiveDimLe at hInd0_not
  push Not at hInd0_not
  obtain ⟨F, U, hFc, hUo, hFU, hnoSep⟩ := hInd0_not
  let K : Set (Set X) := {A : Set X | IsClosed A ∧ LargeIndAtClosedLe 1 X A ∧
    ¬ LargeIndAtClosedLe 0 X A}
  have hFK : F ∈ K := by
    refine ⟨hFc, fun W hWo hFW ↦ ?_, fun h0 ↦ ?_⟩
    · obtain ⟨V, hVo, hFV, hVW, hfr⟩ := hInd1 F W hFc hWo hFW
      exact ⟨V, hVo, hFV, hVW, Or.inr ⟨Nat.zero_lt_one, hfr⟩⟩
    · obtain ⟨V, hVo, hFV, hVU, ⟨_, hfr⟩ | ⟨hpos, _⟩⟩ := h0 U hUo hFU
      · exact (hnoSep V hVo hFV hVU).ne_empty hfr
      · exact Nat.lt_irrefl 0 hpos
  let F' : Set X := Uᶜ
  have hF'c : IsClosed F' := hUo.isClosed_compl
  have hF'K : F' ∈ K := by
    refine ⟨hF'c, fun W hWo hF'W ↦ ?_, fun h0 ↦ ?_⟩
    · obtain ⟨V, hVo, hF'V, hVW, hfr⟩ := hInd1 F' W hF'c hWo hF'W
      exact ⟨V, hVo, hF'V, hVW, Or.inr ⟨Nat.zero_lt_one, hfr⟩⟩
    · obtain ⟨V', hV'o, hF'V', hV'Fc, ⟨_, hfr'⟩ | ⟨hpos, _⟩⟩ :=
        h0 Fᶜ hFc.isOpen_compl (compl_subset_compl.mpr hFU)
      · have hV'cl : IsClosed V' := by
          rw [← closure_subset_iff_isClosed]
          intro x hx
          by_contra hxV'
          have hmem : x ∈ frontier V' := ⟨hx, hV'o.interior_eq.symm ▸ hxV'⟩
          rw [hfr'] at hmem
          exact hmem
        have hnefr : (frontier V'ᶜ).Nonempty := hnoSep V'ᶜ hV'cl.isOpen_compl
          (fun x hxF hxV' ↦ hV'Fc hxV' hxF)
          (fun x hxV'c ↦ by by_contra hxU; exact hxV'c (hF'V' hxU))
        exact hnefr.ne_empty (by rw [frontier_compl, hfr'])
      · exact Nat.lt_irrefl 0 hpos
  have hne : F ≠ F' := by
    intro heq
    have hFemp : F = ∅ := by
      ext x
      simp only [mem_empty_iff_false, iff_false]
      intro hxF
      have hxU : x ∈ U := hFU hxF
      have hxF' : x ∈ F' := heq ▸ hxF
      exact hxF' hxU
    exact (hnoSep ∅ isOpen_empty (hFemp ▸ subset_rfl) (empty_subset U)).ne_empty frontier_empty
  let g : Bool → ↥K := fun b ↦ if b then ⟨F', hF'K⟩ else ⟨F, hFK⟩
  have hgInj : Function.Injective g := by
    intro b₁ b₂ hEq
    cases b₁ <;> cases b₂
    · rfl
    · exfalso
      exact hne (congrArg Subtype.val hEq)
    · exfalso
      exact hne (congrArg Subtype.val hEq).symm
    · rfl
  have h2le : (2 : Cardinal.{0}) ≤ Cardinal.mk ↥K := by
    calc (2 : Cardinal.{0}) = Cardinal.mk Bool := by simp
      _ ≤ Cardinal.mk ↥K := Cardinal.mk_le_of_injective hgInj
  have h1 : Cardinal.mk ↥K = (1 : Cardinal.{0}) := by simpa [K] using hcard
  rw [h1] at h2le
  exact not_le_of_gt (show (1 : Cardinal.{0}) < 2 by norm_num) h2le

end TopologyByExample.OpenProblems.Solutions.TbeOp4780
