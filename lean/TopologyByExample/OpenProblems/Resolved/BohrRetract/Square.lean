/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Combinatorics.HalesJewett
public import Mathlib.Algebra.Module.ZMod
import Mathlib.Algebra.Field.ZMod
public import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Monochromatic squares in Boolean groups

Hales–Jewett applied to the four possible pairs of bits gives a square
with equal diagonal sums in each direction. Every infinite Boolean group
contains a cube of the required finite dimension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Resolved.BohrRetract

open Combinatorics

theorem cube (B I : Type) [AddCommGroup B] [Infinite B] [Finite I]
    (h : ∀ b : B, 2 • b = 0) :
    ∃ f : (I → ZMod 2) →+ B, Injective f := by
  classical
  let := Fintype.ofFinite I
  let := AddCommGroup.zmodModule h
  let b := Module.Free.chooseBasis (ZMod 2) B
  let J := Module.Free.ChooseBasisIndex (ZMod 2) B
  have : Infinite J := by
    refine ⟨fun hf ↦ ?_⟩
    have hi : Injective (fun x : B ↦ (b.repr x : J → ZMod 2)) :=
      fun _ _ he ↦ b.repr.injective (DFunLike.coe_injective he)
    exact not_injective_infinite_finite _ hi
  let e := (nonempty_embedding_nat I).some.trans (Infinite.natEmbedding J)
  have he := b.linearIndependent.comp (e : I → J) e.injective
  exact ⟨(Fintype.linearCombination (ZMod 2) (b ∘ e)).toAddMonoidHom,
    he.fintypeLinearCombination_injective⟩

theorem square (A : Type) [Finite A] :
    ∃ (I : Type) (_ : Fintype I), ∀ C : (I → ZMod 2) → (I → ZMod 2) → A,
      ∃ x y u v, x ≠ u ∧ x + y = u + v ∧ x + v = u + y ∧
        C x y = C u v ∧ C x y = C x v ∧ C x y = C u y := by
  obtain ⟨I, hi, h⟩ := Line.exists_mono_in_high_dimension (ZMod 2 × ZMod 2) A
  refine ⟨I, hi, fun C ↦ ?_⟩
  obtain ⟨l, c, hc⟩ := h fun z ↦ C (fun i ↦ (z i).1) (fun i ↦ (z i).2)
  let x (a : ZMod 2) (i : I) := (l.idxFun i).elim a Prod.fst
  let y (b : ZMod 2) (i : I) := (l.idxFun i).elim b Prod.snd
  have he (a b) : C (x a) (y b) = c := by
    have hx : x a = fun i ↦ (l (a, b) i).1 := by
      ext i
      simp only [x, Line.coe_apply]
      cases l.idxFun i <;> rfl
    have hy : y b = fun i ↦ (l (a, b) i).2 := by
      ext i
      simp only [y, Line.coe_apply]
      cases l.idxFun i <;> rfl
    rw [hx, hy]
    exact hc (a, b)
  refine ⟨x 0, y 0, x 1, y 1, ?_, ?_, ?_, (he _ _).trans (he _ _).symm,
    (he _ _).trans (he _ _).symm, (he _ _).trans (he _ _).symm⟩
  · obtain ⟨i, hi⟩ := l.proper
    intro hh
    have hne := congrFun hh i
    simp [x, hi] at hne
  · funext i
    simp only [Pi.add_apply, x, y]
    cases l.idxFun i
    · exact (by decide : (0 : ZMod 2) + 0 = 1 + 1)
    rfl
  funext i
  simp only [Pi.add_apply, x, y]
  cases l.idxFun i
  · exact (by decide : (0 : ZMod 2) + 1 = 1 + 0)
  rfl

end TopologyByExample.OpenProblems.Resolved.BohrRetract
