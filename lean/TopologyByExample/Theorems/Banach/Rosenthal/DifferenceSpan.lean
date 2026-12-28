/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.Semidirect
import Mathlib.LinearAlgebra.Dual.Lemmas

/-!
# Difference spans and representations of semidirect products

A representation trivial on the acting group kills the translations by
all differences and thus, by continuity, by their closed linear span.
On the other hand, a proper algebraic span supplies a nonzero abstract
homomorphism of the semidirect product into the additive real line.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set SemidirectProduct

namespace TopologyByExample.Banach.StrongLinearAction

open scoped Semidirect

variable {G E V : Type*} [Group G] [TopologicalSpace G]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup V] [NormedSpace ℝ V]
  (π : StrongLinearAction G E)

/-- The subspace spanned by displacements of a group action. Its quotient
is the space of algebraic coinvariants. -/
def differenceSpan : Submodule ℝ E :=
  Submodule.span ℝ (range fun p : G × E ↦ π.act p.1 p.2 - p.2)

/-- Every displacement belongs to the difference span. -/
theorem sub_mem_differenceSpan (g : G) (x : E) : π.act g x - x ∈ π.differenceSpan :=
  Submodule.subset_span ⟨(g, x), rfl⟩

/-- The difference span is killed by any representation of the semidirect
product trivial on the acting group. -/
theorem trivial_translation (ρ : StrongLinearAction π.AffineGroup V)
    (h : ∀ g : G, ∀ v, ρ.act (inr g) v = v) {x : E} (hx : x ∈ π.differenceSpan) (v : V) :
    ρ.act (π.translation x) v = v := by
  have he (g : G) (y : E) (w : V) :
      ρ.act (π.translation (π.act g y)) w = ρ.act (π.translation y) w := by
    have ht := congrArg (fun a ↦ ρ.act a w) (π.inr_translation g y)
    simpa only [ρ.mul_act, h] using ht.symm
  have h₀ (w : V) : ρ.act (π.translation 0) w = w := ρ.one_act w
  suffices ∀ c : ℝ, ρ.act (π.translation (c • x)) v = v by simpa using this 1
  unfold differenceSpan at hx
  induction hx using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨⟨g, y⟩, rfl⟩ := hx
    intro c
    change ρ.act (π.translation (c • (π.act g y - y))) v = v
    rw [smul_sub, ← map_smul, sub_eq_add_neg, π.translation_add, ρ.mul_act, he,
      ← ρ.mul_act, ← π.translation_add, add_neg_cancel, h₀]
  | zero => intro c; rw [smul_zero, h₀]
  | add x y _ _ hx hy =>
    intro c
    rw [smul_add, π.translation_add, ρ.mul_act, hy, hx]
  | smul c x _ hx => intro d; rw [smul_smul, hx]

/-- Density of the difference span makes a continuous representation
trivial as soon as the acting group acts trivially. -/
theorem trivial_of_dense_differenceSpan (hd : Dense (π.differenceSpan : Set E))
    (ρ : StrongLinearAction π.AffineGroup V) (h : ∀ g : G, ∀ v, ρ.act (inr g) v = v)
    (a : π.AffineGroup) (v : V) : ρ.act a v = v := by
  have hc : IsClosed {x : E | ρ.act (π.translation x) v = v} :=
    isClosed_eq ((ρ.continuous_act v).comp π.continuous_translation) continuous_const
  have ht (x : E) : ρ.act (π.translation x) v = v :=
    closure_minimal (fun _ hx ↦ π.trivial_translation ρ h hx v) hc (hd x)
  rw [← inl_left_mul_inr_right a, ρ.mul_act, h]
  exact ht a.left.toAdd

/-- A proper difference span gives an abstract real character taking the
value one. It is discontinuous whenever the difference span is dense. -/
theorem exists_character_of_ne_top (hp : π.differenceSpan ≠ ⊤) :
    ∃ χ : π.AffineGroup → ℝ, (∀ a b, χ (a * b) = χ a + χ b) ∧ ∃ a, χ a = 1 := by
  obtain ⟨x, hx⟩ : ∃ x, x ∉ π.differenceSpan := by
    contrapose! hp
    exact top_unique fun y _ ↦ hp y
  have hne : π.differenceSpan.mkQ x ≠ 0 := by
    rwa [Submodule.mkQ_apply, Ne, Submodule.Quotient.mk_eq_zero]
  obtain ⟨f, hf⟩ := Module.Projective.exists_dual_eq_one ℝ hne
  let L := f.comp π.differenceSpan.mkQ
  have hi (g : G) (y : E) : L (π.act g y) = L y := by
    rw [← sub_eq_zero, ← map_sub]
    change f (π.differenceSpan.mkQ _) = 0
    rw [Submodule.mkQ_apply, (Submodule.Quotient.mk_eq_zero _).mpr
      (π.sub_mem_differenceSpan g y), map_zero]
  refine ⟨fun a ↦ L a.left.toAdd, fun a b ↦ ?_, π.translation x, hf⟩
  change L (a.left.toAdd + π.act a.right b.left.toAdd) = _
  rw [map_add, hi]

end TopologyByExample.Banach.StrongLinearAction
