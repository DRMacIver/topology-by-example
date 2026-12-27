/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RetractionSteps
public import TopologyByExample.OpenProblems.Resolved.FamilyEberlein
public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Compacta whose diagonal has a σ-closure-preserving outer base are Eberlein compact

Let `X` be a compact Hausdorff space. If the diagonal of `X` has a `σ`-closure-preserving outer base
in `X × X`, then `X` is Eberlein compact, and hence Corson compact. This answers Problems 82–85 of
the survey of V. V. Tkachuk in Questions and Answers in General Topology 35 (2017). The proof writes
`X` as the union of a chain of retracts given by functions with finitely many parameters, and builds
a coloured family of functions by induction along such chains.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Resolved.DiagonalOuterBase

open Retractions

/-- A compact Hausdorff space whose diagonal has a `σ`-closure-preserving outer base is Eberlein
compact. -/
theorem eberleinCompactSpace_of_diagonalBase {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (𝓑 : DiagonalBase X) : EberleinCompactSpace X := by
  let 𝒮 := 𝓑.system
  obtain ⟨Φ⟩ := System.nonempty_family (𝒮 := 𝒮) (good := fun _ ↦ True) (fun _ ↦ trivial)
    (fun _ _ _ _ ↦ trivial) (by
      intro A C hA F ε hε
      let g : (Σ β, (F β).Γ) → X → ℝ := fun s ↦ C.diff s.1 ((F s.1).f s.2)
      have hgR (s x) : g s (𝒮.ret (C.R s.1) x) = g s x := by
        simp only [g, System.Chain.diff]
        rw [(F s.1).f_ret, System.ret_ret_of_subset (C.closed_L _) (C.closed_R _) (C.L_subset_R _)]
      have hgL (s x) : g s (𝒮.ret (C.L s.1) x) = 0 := by
        simp only [g, System.Chain.diff]
        rw [System.ret_ret_of_subset (C.closed_L _) (C.closed_L _) Subset.rfl, sub_self, zero_div]
      have hgc (s) : Continuous (g s) :=
        (((F s.1).continuous_f s.2).sub (((F s.1).continuous_f s.2).comp
          (System.continuous_ret (C.closed_L _)))).div_const 2
      have hex (s) : ∃ n k, ∃ i : 𝓑.J n,
          (∀ u v, (u, v) ∈ closure (𝓑.B n i) → |g s u - g s v| < ε) ∧
          ∃ G : Fin k → C.I, ∀ u ∈ closure A, ∀ v ∈ closure A, 𝒮.ret C.Z u = 𝒮.ret C.Z v →
            (∀ r, C.Same (G r) u v) → (u, v) ∈ 𝓑.B n i := by
        obtain ⟨n, i, hi⟩ := 𝓑.exists_small (hgc s) hε
        obtain ⟨k, G, hG⟩ := C.exists_steps (𝓑.isOpen n i) (𝓑.diag_mem n i)
        exact ⟨n, k, i, hi, G, hG⟩
      choose n k hnk using hex
      refine ⟨fun s ↦ Nat.pair (n s) (k s), fun x K ↦ ?_⟩
      let Γ' := {s // n s = (Nat.unpair K).1 ∧ k s = (Nat.unpair K).2}
      have hΓ (s : Γ') : ∃ i : 𝓑.J (Nat.unpair K).1,
          (∀ u v, (u, v) ∈ closure (𝓑.B _ i) → |g s.val u - g s.val v| < ε) ∧
          ∃ G : Fin (Nat.unpair K).2 → C.I, ∀ u ∈ closure A, ∀ v ∈ closure A,
            𝒮.ret C.Z u = 𝒮.ret C.Z v → (∀ r, C.Same (G r) u v) → (u, v) ∈ 𝓑.B _ i := by
        have h := hnk s.val
        rw [s.property.1, s.property.2] at h
        exact h
      choose b hb G hG using hΓ
      refine (C.finite_steps (𝓑.closurePreserving _) (a := fun s : Γ' ↦ s.val.1)
        (g := fun s ↦ g s.val) (fun s ↦ hgR s.val) (fun s ↦ hgL s.val) hb hG x).subset ?_
      rintro β ⟨γ, rfl, h⟩
      exact ⟨⟨⟨β, γ⟩, by simp⟩, h, rfl⟩) univ 𝒮.closed_univ
  exact eberleinCompactSpace_of_family Φ.continuous_f Φ.abs_le
    (fun u v ↦ Φ.separates u (by simp) v (by simp)) Φ.finite

/-- An Eberlein compact space is Corson compact. -/
theorem corsonCompactSpace_of_eberlein {X : Type} [TopologicalSpace X]
    (h : EberleinCompactSpace X) : CorsonCompactSpace X := by
  obtain ⟨h1, h2, Γ, e, he, hfin⟩ := h.out
  refine ⟨h1, h2, Γ, e, he, fun x ↦ ?_⟩
  refine (countable_iUnion fun n : ℕ ↦
    (hfin x (1 / ((n : ℝ) + 1)) (by positivity)).countable).mono fun γ hγ ↦ ?_
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.2 hγ)
  exact mem_iUnion.2 ⟨n, hn.le⟩

/-- A compact Hausdorff space whose diagonal has a `σ`-closure-preserving outer base is Eberlein
compact. -/
theorem op2199 : TkachukCompactDiagonalSigmaCpOuterBaseEberlein := by
  intro X _ _ _ ⟨J, B, h1, h2⟩
  exact eberleinCompactSpace_of_diagonalBase
    { J := J
      B := B
      closurePreserving := fun n ↦ (h1 n).1
      isOpen := fun n i ↦ ((h1 n).2 i).1
      diag_mem := fun n i x ↦ ((h1 n).2 i).2 rfl
      exists_subset := fun U hU hd ↦ h2 U hU (by
        rintro ⟨x, y⟩ (rfl : x = y)
        exact hd x) }

/-- A compact Hausdorff space whose diagonal has a `σ`-closure-preserving outer base is Corson
compact. -/
theorem op2198 : TkachukCompactDiagonalSigmaCpOuterBaseCorson := fun X _ h1 h2 h ↦
  corsonCompactSpace_of_eberlein (op2199 X h1 h2 h)

/-- A compact Hausdorff space whose diagonal has a closure-preserving outer base is Eberlein
compact. -/
theorem op2649 : TkachukCompactDiagonalCpOuterBaseEberlein := by
  intro X _ h1 h2 ⟨J, B, hB, hO, hU⟩
  refine op2199 X h1 h2 ⟨fun _ ↦ J, fun _ ↦ B, fun _ ↦ ⟨hB, hO⟩, fun U hU1 hU2 ↦ ?_⟩
  exact ⟨0, hU U hU1 hU2⟩

/-- A compact Hausdorff space whose diagonal has a closure-preserving outer base is Corson
compact. -/
theorem op2648 : TkachukCompactDiagonalCpOuterBaseCorson := fun X _ h1 h2 h ↦
  corsonCompactSpace_of_eberlein (op2649 X h1 h2 h)

end TopologyByExample.OpenProblems.Resolved.DiagonalOuterBase

end
