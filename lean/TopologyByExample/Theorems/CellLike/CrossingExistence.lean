/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Crossing
public import TopologyByExample.Theorems.CellLike.FiniteClassifier
public import Mathlib.AlgebraicTopology.SimplicialSet.Dimension

/-!
# Existence of the principal extension with a product map

For generators in degrees above the dimension of the designated
subspace, their normalized representatives restrict to zero.
The universal property supplies the product map, as well as its
restriction along the zero section.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

theorem Normal.above {X : SSet.{0}} {p q : ℕ} {a : Co X} (ha : Normal q a)
    [X.HasDimensionLT p] (hq : p ≤ q) : a = 0 := by
  funext x
  by_cases hx : x.dim = q
  · apply ha.nrm
    rw [X.degenerate_eq_univ_of_hasDimensionLT p _ (hq.trans_eq hx.symm)]
    exact Set.mem_univ _
  · exact ha.pure x hx

namespace Generators.Crossing

variable {S B E : SSet.{0}} {P : Generators} {k : S ⟶ B} {f : E ⟶ B}
  {A : P.Values B} {m : ℕ}

theorem of_principal [S.HasDimensionLT m] (hp : P.Starts m) (T : Principal f P.loop.deg)
    (hb : ∀ i, cl (T.a i) = A.gen.val i.val) (k : S ⟶ B) : Nonempty (Crossing f A k) := by
  let z (i : P.loop.I) := pull (snd S P.loop.space) (Classifier.cocycle P.loop.deg i)
  have hn (i : P.loop.I) : Normal (P.loop.deg i) (z i) :=
    (Classifier.normal _ True i).pull _
  have hd (i : P.loop.I) : d (z i) = pull (fst S P.loop.space ≫ k) (T.a i) := by
    have hh : m ≤ raise P.loop.deg i := (hp i.val).trans_eq (loop_deg i).symm
    rw [pull_comp, ((T.closed.normal i).pull k).above hh, map_zero]
    unfold z
    rw [d_pull, Classifier.cycle, map_zero]
  obtain ⟨ρ, ⟨hp, hr⟩, _⟩ := T.property _ z hn hd
  exact ⟨⟨T, hb, ρ, hp, hr⟩⟩

theorem exists_extension [S.HasDimensionLT m] (hp : P.Starts m) (A : P.Values B) (k : S ⟶ B) :
    ∃ (E : SSet.{0}) (f : E ⟶ B), Nonempty (Crossing f A k) := by
  let z (i : P.loop.I) := (A.gen.val i.val).val
  have h : Admissible (raise P.loop.deg) True z := by
    intro i
    rw [raise, loop_deg]
    exact ⟨Normal.from_class (A.gen.pure i.val), fun _ ↦ H.d_val _⟩
  exact ⟨h.space, h.projection, of_principal hp h.adjoin (fun i ↦ H.cl_val_eq _) k⟩

variable (C : Crossing f A k)

/-- The zero section followed by the product map. -/
def nextMap : S ⟶ E :=
  lift (𝟙 S) (Classifier.classify (Admissible.zero S P.loop.deg True)) ≫ C.rho

theorem next_proj : C.nextMap ≫ f = k := by
  rw [nextMap, Category.assoc, C.proj, ← Category.assoc, lift_fst, Category.id_comp]

theorem next_zero (i : P.loop.I) : pull C.nextMap (C.ext.b i) = 0 := by
  rw [nextMap, pull_comp, C.restrict, ← pull_comp, lift_snd]
  exact Classifier.pull_classify _ i

include C in
theorem finite (h : FiniteLevels B) : FiniteLevels E :=
  C.ext.finiteLevels P.loop.finite h

end Generators.Crossing

end TopologyByExample.CellLike
