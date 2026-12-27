/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CircleLoopCodes
public import TopologyByExample.Theorems.LocalArgumentCurves

/-!
# Continuum many loop classes in an arbitrary neighbourhood

In a locally path connected curve, circles inside every neighbourhood
of a point force arbitrarily small loops there which remain distinct
after abelianisation in the whole space. A homomorphism to the integers
can distinguish any two of them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LocallyPathConnectedSpace X]
  [T2Space X] [NormalSpace X] [DimAtMostOneSpace X] {x : X} {U : Set X}

/-- Arbitrarily small circles obstruct simultaneous vanishing of the
homomorphisms induced by circle-valued maps. -/
theorem not_trivialOnLoops_of_small_circles
    (h : ∀ V ∈ 𝓝 x, ¬NoSimpleClosedCurve V) :
    ¬∃ V ∈ 𝓝 x, ∀ f : C(X, Circle), TrivialOnLoops (FundamentalGroup.map f x) V := by
  rintro ⟨V, hv, ht⟩
  obtain ⟨W, hw, hl⟩ := exists_common_local_lifts Circle.isCoveringMap_exp
    Circle.exp_surjective hv ht
  exact h W hw (noSimpleClosedCurve_of_arguments hl)

/-- If every neighbourhood contains a circle, every neighbourhood
contains a loop at the specified point essential in the entire space. -/
theorem exists_essential_loop_of_small_circles
    (h : ∀ V ∈ 𝓝 x, ¬NoSimpleClosedCurve V) (hu : U ∈ 𝓝 x) :
    ∃ p : Path x x, (∀ t, p t ∈ U) ∧ ¬ p.Homotopic (Path.refl x) := by
  by_contra! hn
  apply not_trivialOnLoops_of_small_circles h
  refine ⟨U, hu, fun f p hp ↦ ?_⟩
  exact (fundamentalGroup_map_loopClass_eq_one_iff f p).mpr ((hn p hp).map f)

/-- A neighbourhood containing circles at every scale contains a family
of loops indexed by binary sequences, distinguished even after
abelianisation in the ambient space by integer-valued homomorphisms. -/
theorem exists_integer_separated_loops_in_of_small_circles [FirstCountableTopology X]
    (h : ∀ V ∈ 𝓝 x, ¬NoSimpleClosedCurve V) (hu : U ∈ 𝓝 x) :
    ∃ p : (ℕ → Bool) → Path x x, (∀ a t, p a t ∈ U) ∧
      ∀ a b, a ≠ b → ∃ χ : Group.Abelianization (FundamentalGroup X x) →* Multiplicative ℤ,
        χ (Group.Abelianization.of (loopClass (p a))) ≠
          χ (Group.Abelianization.of (loopClass (p b))) := by
  obtain ⟨p, hp, hi⟩ := exists_injective_loop_codes_in
    (fun f : C(X, Circle) ↦ FundamentalGroup.map f x) (trivialOnLoops_of_semiSimple
      semiSimple_circle x) (not_trivialOnLoops_of_small_circles h) hu
  refine ⟨p, hp, fun a b hab ↦ ?_⟩
  by_contra! hn
  apply hab
  apply hi
  funext f
  obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int (f x)
  exact e.injective (hn (Group.Abelianization.lift
    (e.toMonoidHom.comp (FundamentalGroup.map f x))))

end TopologyByExample
