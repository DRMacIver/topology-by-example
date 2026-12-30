/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# Multiplicative functors of uncountable weight

In TBE-OP-3777 minimality is tested only among uncountable bounds. To require that the
actual least bound is uncountable, we compare with every smaller cardinal, including `ℵ₀`.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

open Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Opit2Ch57To70

/-- Must a multiplicative `τ`-normal functor of weight exactly `τ > ℵ₀` on compact Hausdorff
spaces be naturally isomorphic to the power functor of exponent `τ`?
[pearl-2007-open-problems-ii, Ch. 60, Question 5.7, p. 665] -/
@[expose] public def MultiplicativeFunctorOfExactUncountableWeightIsPower : Prop :=
  ∀ (τ : Cardinal.{0})
    (FObj : ∀ (X : Type) [TopologicalSpace X], Type)
    (FTop : ∀ (X : Type) [TopologicalSpace X], TopologicalSpace (FObj X))
    (FMap : ∀ {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y],
      (X → Y) → FObj X → FObj Y),
    IsTauNormalCompFunctor τ FObj FTop FMap →
    (∀ κ < τ, ∃ (X : Type) (_ : TopologicalSpace X),
      CompactSpace X ∧ MetrizableSpace X ∧ κ < @topWeight (FObj X) (FTop X)) →
    (∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      CompactSpace X → T2Space X → CompactSpace Y → T2Space Y →
      Bijective (fun z : FObj (X × Y) => (FMap Prod.fst z, FMap Prod.snd z))) →
    ∃ (I : Type), #I = τ ∧
      ∃ η : ∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
        @Homeomorph (FObj X) (I → X) (FTop X) inferInstance,
        ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
          (hX : CompactSpace X) (hX' : T2Space X) (hY : CompactSpace Y) (hY' : T2Space Y),
          ∀ f : X → Y, Continuous f → ∀ (z : FObj X) (i : I),
            η Y hY hY' (FMap f z) i = f (η X hX hX' z i)

end TopologyByExample.OpenProblems.Opit2Ch57To70
