/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Operator.NNNorm
public import Mathlib.Topology.MetricSpace.Isometry
public import Mathlib.Topology.UniformSpace.Equiv

/-!
# Bi-Lipschitz equivalence and nonlinear splitting

A Lipschitz section of a continuous linear map splits the domain up to
bi-Lipschitz equivalence into the product of the target and the kernel.
The section need not be linear. We also record the product and finite
power rules for bi-Lipschitz equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open scoped NNReal

namespace TopologyByExample.Banach

/-- Existence of an equivalence with Lipschitz bounds in both directions. -/
def BiLipschitzEquivalent (X Y : Type*) [PseudoMetricSpace X] [PseudoMetricSpace Y] : Prop :=
  ∃ e : X ≃ Y, ∃ C D : ℝ≥0, LipschitzWith C e ∧ LipschitzWith D e.symm

namespace BiLipschitzEquivalent

variable {X Y Z W : Type*} [PseudoMetricSpace X] [PseudoMetricSpace Y] [PseudoMetricSpace Z]
  [PseudoMetricSpace W]

/-- Bi-Lipschitz equivalence gives a homeomorphism. -/
theorem nonempty_homeomorph (h : BiLipschitzEquivalent X Y) : Nonempty (X ≃ₜ Y) := by
  obtain ⟨e, _, _, he, hi⟩ := h
  exact ⟨⟨e, he.continuous, hi.continuous⟩⟩

/-- The homeomorphism can be taken uniformly continuous with uniformly continuous inverse. -/
theorem nonempty_uniformEquiv (h : BiLipschitzEquivalent X Y) : Nonempty (X ≃ᵤ Y) := by
  obtain ⟨e, _, _, he, hi⟩ := h
  exact ⟨⟨e, he.uniformContinuous, hi.uniformContinuous⟩⟩

/-- Isometric spaces are bi-Lipschitz equivalent. -/
theorem of_isometry (e : X ≃ᵢ Y) : BiLipschitzEquivalent X Y :=
  ⟨e.toEquiv, 1, 1, e.isometry.lipschitzWith, e.symm.isometry.lipschitzWith⟩

/-- Every space is bi-Lipschitz equivalent to itself. -/
@[refl]
theorem refl (X : Type*) [PseudoMetricSpace X] : BiLipschitzEquivalent X X :=
  of_isometry (IsometryEquiv.refl X)

/-- Invert the equivalence and exchange the two bounds. -/
@[symm]
theorem symm (h : BiLipschitzEquivalent X Y) : BiLipschitzEquivalent Y X := by
  obtain ⟨e, C, D, he, hi⟩ := h
  exact ⟨e.symm, D, C, hi, he⟩

/-- Compose bi-Lipschitz equivalences. -/
theorem trans (h : BiLipschitzEquivalent X Y) (k : BiLipschitzEquivalent Y Z) :
    BiLipschitzEquivalent X Z := by
  obtain ⟨e, _, _, he, hi⟩ := h
  obtain ⟨f, _, _, hf, hj⟩ := k
  exact ⟨e.trans f, _, _, hf.comp he, hi.comp hj⟩

/-- Bi-Lipschitz equivalences on factors pass to products. -/
theorem prodCongr (h : BiLipschitzEquivalent X Y) (k : BiLipschitzEquivalent Z W) :
    BiLipschitzEquivalent (X × Z) (Y × W) := by
  obtain ⟨e, _, _, he, hi⟩ := h
  obtain ⟨f, _, _, hf, hj⟩ := k
  exact ⟨e.prodCongr f, _, _,
    (he.comp LipschitzWith.prod_fst).prodMk (hf.comp LipschitzWith.prod_snd),
    (hi.comp LipschitzWith.prod_fst).prodMk (hj.comp LipschitzWith.prod_snd)⟩

/-- A space bi-Lipschitz equivalent to its square is bi-Lipschitz equivalent
to every nonempty finite power with the supremum metric. -/
theorem finite_power_of_square (h : BiLipschitzEquivalent X (X × X)) (I : Type*) [Fintype I]
    [Nonempty I] : BiLipschitzEquivalent (I → X) X := by
  have h₁ := of_isometry (IsometryEquiv.funUnique (Fin 1) X)
  have hf : ∀ n : ℕ, BiLipschitzEquivalent (Fin (n + 1) → X) X := by
    intro n
    induction n with
    | zero => exact h₁
    | succ n ih =>
      exact (of_isometry (Fin.appendIsometry (n + 1) 1).symm).trans
        ((ih.prodCongr h₁).trans h.symm)
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero (Fintype.card_pos (α := I)).ne'
  exact (of_isometry (IsometryEquiv.piCongrLeft (Y := fun _ ↦ X)
    (Fintype.equivFinOfCardEq hn))).trans (hf n)

variable {𝕜 E F : Type*} [NontriviallyNormedField 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]

/-- A continuous linear equivalence provides global Lipschitz bounds. -/
theorem of_equiv (e : E ≃L[𝕜] F) : BiLipschitzEquivalent E F :=
  ⟨e.toEquiv, _, _, e.lipschitzWith, e.symm.lipschitzWith⟩

/-- A Lipschitz section suffices to split a quotient up to bi-Lipschitz equivalence. -/
theorem of_section (q : E →L[𝕜] F) {s : F → E} {C : ℝ≥0}
    (hs : LipschitzWith C s) (hr : Function.RightInverse s q) :
    BiLipschitzEquivalent E (F × q.ker) := by
  have hk (x : E) : x - s (q x) ∈ q.ker := by
    change q (x - s (q x)) = 0
    rw [map_sub, hr, sub_self]
  let e : E ≃ F × q.ker :=
    { toFun x := (q x, ⟨x - s (q x), hk x⟩)
      invFun y := s y.1 + y.2.val
      left_inv x := add_sub_cancel _ _
      right_inv y := by
        have he : q (s y.1 + y.2.val) = y.1 := by
          rw [map_add, hr, show q y.2.val = 0 from y.2.property, add_zero]
        exact Prod.ext he (Subtype.ext (by simp [he])) }
  exact ⟨e, _, _, q.lipschitzWith.prodMk
    ((LipschitzWith.id.sub (hs.comp q.lipschitzWith)).subtype_mk hk),
    (hs.comp LipschitzWith.prod_fst).add
      ((LipschitzWith.subtypeVal (q.ker : Set E)).comp LipschitzWith.prod_snd)⟩

end BiLipschitzEquivalent

end TopologyByExample.Banach
