/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.Representation
public import TopologyByExample.Theorems.SpecialTwo.Multiplicity
public import TopologyByExample.Theorems.SpecialTwo.Cyclic
import TopologyByExample.Theorems.MaltsevCompact.Lie.Detector.RootAction

/-!
# Third homology separates commuting ideals

For every nonzero ideal in the centre-free algebra, a special unitary
map has injective effect in degree three even after composing with
the corresponding representation. Its composite with the conjugation
representation on a commuting ideal is constant. Thus a group with
cyclic third homology cannot have a nontrivial orthogonal splitting.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.MaltsevCompact.Lie

attribute [local instance 100] LieRing.ofAssociativeRing

variable {ι : Type} [Fintype ι] [DecidableEq ι] {S : Closed ι}

open CWGMV SpecialTwo
open scoped InnerProductSpace

attribute [local instance] tracePair

namespace MatrixIdeal

variable {I : Submodule ℂ (Mat ι)} (h : MatrixIdeal S I) (hs : IsPreconnected S.carrier)

theorem detect (hc : CentreFree S) (hn : I ≠ ⊥) :
    ∃ a : C(SU, S.carrier), Function.Injective (push ((h.representation hs).comp a) 3) ∧
      ∀ g Y, (∀ X ∈ I, ⁅X, Y⁆ = (0 : Mat ι)) → (a g).val * Y * (a g).valᴴ = Y := by
  have : Nontrivial I := Submodule.nontrivial_iff_ne_bot.mpr hn
  obtain ⟨a, f, n, hp, hf, _, he, ha⟩ := h.detector hc hn
  let b := (h.representation hs).comp a
  have hb : (fun g x ↦ (b g).val x) = f := by
    funext g x
    exact Subtype.ext (he g x).symm
  refine ⟨a, Shape.injective b ?_ hp, ha⟩
  rw [hb]
  exact hf

include h hs in
theorem dichotomy (hc : CentreFree S) (hp : IsAddCyclic (H S.carrier 3)) :
    I = ⊥ ∨ I = S.cx := by
  by_cases hn : I = ⊥
  · exact Or.inl hn
  right
  by_contra he
  obtain ⟨a, ha, _⟩ := h.detect hs hc hn
  obtain ⟨b, hb, hz⟩ := h.perp.detect hs hc (h.perp_ne_bot he)
  have hb' : Function.Injective (push b 3) := by
    intro x y hxy
    apply hb
    rw [← push_comp, ← push_comp, hxy]
  refine not_cyclic a b (h.representation hs) 1 ha hb' ?_ hp
  refine ContinuousMap.ext fun g ↦ General.ext fun x ↦ Subtype.ext ?_
  change (b g).val * x.val * (b g).valᴴ = x.val
  apply hz
  intro Y hy
  rw [← lie_skew, h.cross x.property hy, neg_zero]

end MatrixIdeal

end TopologyByExample.MaltsevCompact.Lie
