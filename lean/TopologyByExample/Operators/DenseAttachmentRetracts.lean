/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DenseAttachment
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.PairLoops
import TopologyByExample.Theorems.RigidCountableHomotopy
import TopologyByExample.Theorems.TinyBundle013

/-!
# Retractions in a repeated dense attachment

Projection onto the core or onto any one attached copy has a continuous
section. Thus each factor inherits restrictions on homotopy groups and
singular homology from the attachment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Function

namespace TopologyByExample.DenseAttachment

open ArclessAttachment

universe u

variable {X T : Type u} [TopologicalSpace X] [TopologicalSpace T] [Nonempty X] [Nonempty T]

/-- The core and an attached copy both occur as retracts. -/
theorem retracts :
    (∃ (i : C(X, DenseAttachment X T)) (r : C(DenseAttachment X T, X)), LeftInverse r i) ∧
    (∃ (i : C(T, DenseAttachment X T)) (r : C(DenseAttachment X T, T)), LeftInverse r i) := by
  let P (Y : Type u) [TopologicalSpace Y] :=
    (∃ (i : C(X, Y)) (r : C(Y, X)), LeftInverse r i) ∧
    (∃ (i : C(T, Y)) (r : C(Y, T)), LeftInverse r i)
  change @P (bundle X T).1 (bundle X T).2
  by_cases he : (∃ d : ℕ → X, DenseRange d) ∧ Nonempty T
  · rw [bundle, dite_eq_left he]
    let d := twice he.1.choose
    let r := fun _ : ℕ ↦ he.2.some
    change P (Space d r)
    exact ⟨⟨⟨_, continuous_core d r⟩, ⟨_, continuous_subtypeVal.fst⟩, fun _ ↦ rfl⟩,
      ⟨⟨_, continuous_leaf d r 0⟩,
        ⟨_, (continuous_apply 0).comp continuous_subtypeVal.snd⟩, leaf_self d r 0⟩⟩
  rw [bundle, dite_eq_right he]
  change P (X × T)
  let x := Classical.arbitrary X
  let t := Classical.arbitrary T
  exact ⟨⟨⟨_, continuous_id.prodMk (continuous_const (y := t))⟩, ⟨_, continuous_fst⟩,
      fun _ ↦ rfl⟩,
    ⟨⟨_, (continuous_const (y := x)).prodMk continuous_id⟩, ⟨_, continuous_snd⟩,
      fun _ ↦ rfl⟩⟩

/-- A nonempty core gives a nonempty attachment. -/
theorem nonempty : Nonempty (DenseAttachment X T) := by
  obtain ⟨⟨i, _, _⟩, _⟩ := retracts (X := X) (T := T)
  exact ⟨i (Classical.arbitrary X)⟩

omit [Nonempty T] in
/-- A nontrivial leaf gives a nontrivial attachment. -/
theorem nontrivial [Nontrivial T] : Nontrivial (DenseAttachment X T) := by
  obtain ⟨_, ⟨i, _, hi⟩⟩ := retracts (X := X) (T := T)
  exact hi.injective.nontrivial

private theorem reflect (P : ∀ Y : Type u, [TopologicalSpace Y] → Prop)
    (h : ∀ {A B : Type u} [TopologicalSpace A] [TopologicalSpace B],
      ∀ i : C(A, B), ∀ r : C(B, A), LeftInverse r i → P B → P A)
    (hp : P (DenseAttachment X T)) : P X ∧ P T := by
  obtain ⟨⟨i, r, hr⟩, ⟨j, s, hs⟩⟩ := retracts (X := X) (T := T)
  exact ⟨h i r hr hp, h j s hs hp⟩

/-- Both factors inherit commutativity of the fundamental groups. -/
theorem abelian (h : AbelianFundamentalGroupSpace (DenseAttachment X T)) :
    AbelianFundamentalGroupSpace X ∧ AbelianFundamentalGroupSpace T :=
  reflect AbelianFundamentalGroupSpace
    (by intro A B _ _ i r e _; exact abelianFundamentalGroupSpace_of_retract i r e) h

/-- Both factors inherit finiteness of the fundamental groups. -/
theorem finite_pi (h : FiniteFundamentalGroupSpace (DenseAttachment X T)) :
    FiniteFundamentalGroupSpace X ∧ FiniteFundamentalGroupSpace T := by
  refine reflect FiniteFundamentalGroupSpace ?_ h
  intro A B _ _ i r e hB
  refine ⟨fun x ↦ ?_⟩
  have := hB.out (i x)
  exact Finite.of_injective _ (fundamental_leftInverse i r e x).injective

/-- Both factors inherit finite generation of the fundamental groups. -/
theorem fg_pi (h : FinitelyGeneratedFundamentalGroupSpace (DenseAttachment X T)) :
    FinitelyGeneratedFundamentalGroupSpace X ∧ FinitelyGeneratedFundamentalGroupSpace T :=
  reflect FinitelyGeneratedFundamentalGroupSpace
    (by intro A B _ _ i r e _; exact fgFundamentalGroup_of_retract i r e) h

/-- Both factors inherit torsion-freeness of the fundamental groups. -/
theorem torsionFree_pi (h : TorsionFreeFundamentalGroupSpace (DenseAttachment X T)) :
    TorsionFreeFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace T :=
  reflect TorsionFreeFundamentalGroupSpace
    (by intro A B _ _ i r e _; exact torsionFreeFundamentalGroupSpace_of_retract i r e) h

/-- Both factors inherit asphericity. -/
theorem aspherical (h : AsphericalSpace (DenseAttachment X T)) :
    AsphericalSpace X ∧ AsphericalSpace T :=
  reflect AsphericalSpace
    (by intro A B _ _ i r e _; exact asphericalSpace_of_retract i r e) h

/-- Both factors inherit semilocal simple connectivity. -/
theorem semiSimple (h : LocalHomotopy.SemiSimple (DenseAttachment X T)) :
    LocalHomotopy.SemiSimple X ∧ LocalHomotopy.SemiSimple T :=
  reflect LocalHomotopy.SemiSimple (fun i r e h ↦ h.of_retract i r e) h

/-- Both factors inherit vanishing first homology. -/
theorem trivial_h1 (h : TrivialFirstHomologySpace (DenseAttachment X T)) :
    TrivialFirstHomologySpace X ∧ TrivialFirstHomologySpace T :=
  reflect TrivialFirstHomologySpace trivialFirstHomology_of_retract h

/-- Both factors inherit torsion-free homology. -/
theorem torsionFree_homology (h : TorsionFreeHomologySpace (DenseAttachment X T)) :
    TorsionFreeHomologySpace X ∧ TorsionFreeHomologySpace T :=
  reflect TorsionFreeHomologySpace torsionFreeHomology_of_retract h

/-- Both factors inherit finite generation of total homology. -/
theorem fg_homology (h : FinitelyGeneratedHomologySpace (DenseAttachment X T)) :
    FinitelyGeneratedHomologySpace X ∧ FinitelyGeneratedHomologySpace T :=
  reflect FinitelyGeneratedHomologySpace fgHomology_of_retract h

end TopologyByExample.DenseAttachment
