/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ClosedPass

/-!
# Families of transgressions and closed extensions

Assemble the representative data indexed by a graded family
and identify its base and fibre classes.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {S E B X : SSet.{0}} {f : E ⟶ B} {C : Charts f X} {ρ : S ⊗ X ⟶ E}
  {K : Type} {U : Family X K} {a : K → H B}

namespace Passage

variable (u : ∀ i, Passage C ρ (U.deg i) (a i) (U.val i)) (hp : ∀ i, 0 < U.deg i)

/-- Assemble positive degree passages. -/
def family : Transgressive C K where
  deg := U.deg
  positive := hp
  a i := (u i).a
  b i := (u i).b
  v i := (u i).c
  norm_a i := (u i).base
  norm_b i := (u i).extension
  pure_v i := (u i).fibre.pure
  cycle_a i := (u i).closed
  cycle_v i := (u i).cycle
  trace i := (u i).trace
  differential i := (u i).differential

theorem family_fibre : (family (U := U) u hp).fibre = U :=
  Family.ext (fun _ ↦ rfl) (fun i ↦ (u i).target)

theorem family_base {V : Family B K} (hd : ∀ i, V.deg i = U.deg i + 1)
    (h : ∀ i, a i = V.val i) : (family (U := U) u hp).base = V :=
  Family.ext (fun i ↦ (hd i).symm) (fun i ↦ (u i).source.trans (h i))

end Passage

theorem ClosedPass.lifts_along (u : ∀ i, ClosedPass C ρ (U.deg i) (U.val i)) (i : K) :
    act ρ ((lifts (U := U) u).classes.val i) = act (snd S X) (U.val i) := by
  have he : (lifts (U := U) u).classes.val i = cl (u i).b := rfl
  rw [he]
  exact (u i).along

end TopologyByExample.CellLike
