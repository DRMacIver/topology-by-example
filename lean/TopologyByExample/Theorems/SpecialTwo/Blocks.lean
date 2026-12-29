/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SpecialTwo.Contribution
import TopologyByExample.Theorems.SpecialTwo.Rows

/-!
# Homology contributions of the elementary actions

Conjugation on all two-by-two matrices gives four standard blocks on
third homology. For an adjoint summand the trace supplies one fixed
complex direction, which can be reused for every summand in a sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SpecialTwo

open CWGMV Matrix

variable {V W A : Type} [AddCommGroup V] [Module ℂ V] [AddCommGroup W] [Module ℂ W]
  [NormedAddCommGroup A] [NormedSpace ℂ A] [FiniteDimensional ℂ A]
  {m n : ℕ}

namespace Split

theorem columns (s : Split Mat₂ A) :
    s.Contribution (fun g X ↦ g.val * X) 2 := by
  refine s.change byColumns (f := fun g ↦ Prod.map (g.val *ᵥ ·) (g.val *ᵥ ·)) ?_ ?_
  · exact fun g p ↦ defining_columns g p.1 p.2
  · exact pair _ (column _) (column _)

theorem rows (s : Split Mat₂ A) :
    s.Contribution (fun g X ↦ X * g.valᴴ) 2 := by
  refine s.change byDualRows (f := fun g ↦ Prod.map (g.val *ᵥ ·) (g.val *ᵥ ·)) ?_ ?_
  · exact fun g p ↦ defining_dualRows g p.1 p.2
  · exact pair _ (column _) (column _)

theorem matrices (s : Split Mat₂ A) :
    s.Contribution (fun g X ↦ g.val * X * g.valᴴ) 4 :=
  s.rows.comp s.columns

omit [FiniteDimensional ℂ A] in
theorem Separate.left {s : Split (V × W) A} {t : Split ℂ A} (h : s.Separate t) :
    s.leftPart.Separate t :=
  h.trans_left ⟨LinearMap.inl _ _ _, LinearMap.fst _ _ _, fun _ ↦ rfl⟩

omit [FiniteDimensional ℂ A] in
theorem Separate.right {s : Split (V × W) A} {t : Split ℂ A} (h : s.Separate t) :
    s.rightPart.Separate t :=
  h.trans_left ⟨LinearMap.inr _ _ _, LinearMap.snd _ _ _, fun _ ↦ rfl⟩

end Split

theorem Shape.contribution {F : SU → V → V} (hF : Shape F n)
    (s : Split V A) (t : Split ℂ A) (h : s.Separate t) : s.Contribution F n := by
  induction hF with
  | @trivial V _ _ F hh =>
    have he : F = fun _ ↦ id := funext fun g ↦ funext (hh g)
    rw [he]
    exact s.identity
  | vector e he =>
    exact s.change e he (Split.column _)
  | matrix e he =>
    apply s.remove_fixed t h
    apply Split.change _ e (f := fun g X ↦ g.val * X * g.valᴴ)
    · exact fun g X ↦ (he g X).symm
    · exact Split.matrices _
  | @sum V W Z _ _ _ _ _ _ F f k m n e he _ _ ih₁ ih₂ =>
    have ht := h.trans_left (Split.ofEquiv e)
    apply s.change e (f := fun g ↦ Prod.map (f g) (k g))
    · exact fun g p ↦ he g p.1 p.2
    · exact Split.pair _ (ih₁ _ ht.left) (ih₂ _ ht.right)

end TopologyByExample.SpecialTwo
