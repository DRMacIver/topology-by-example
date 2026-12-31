/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.SilverReal
public import TopologyByExample.OpenProblems.Resolved.BorelSquare.DifferenceTests

/-!
# Reading the free positions from a pair of endpoints

The two endpoints of a pattern differ precisely at its free coordinates.
The real code of their difference is positive and has infinite support,
and its first entries can be forced past any bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SilverSelection

open TopologicalSpace

open GammaPair TranslatedGamma

private def diff (x y : Bits) : Bits := fun i ↦ decide (x i ≠ y i)

private theorem continuous_diff {X : Type} [TopologicalSpace X] {x y : X → Bits}
    (hx : Continuous x) (hy : Continuous y) : Continuous fun z ↦ diff (x z) (y z) := by
  refine continuous_pi fun i ↦ ?_
  let d (p : Bool × Bool) := decide (p.1 ≠ p.2)
  have hd : Continuous d := continuous_of_discreteTopology
  exact hd.comp (((continuous_apply i).comp hx).prodMk ((continuous_apply i).comp hy))

private theorem endpoints (p : Pattern) :
    diff (p.point false) (p.point true) = MichaelTower.bits p.free := by
  classical
  funext i
  by_cases h : i ∈ p.free <;> simp [diff, Pattern.point, MichaelTower.bits, h]

private theorem decode (Y : Set Bits) :
    ∃ v : ↥(mark '' Y) → Bits, Continuous v ∧ ∀ x (h : x ∈ Y),
      v ⟨mark x, mem_image_of_mem _ h⟩ = x := by
  let v (r : ↥(mark '' Y)) := invFun mark r.val
  have hv (x : Bits) (h : x ∈ Y) : v ⟨mark x, mem_image_of_mem _ h⟩ = x :=
    leftInverse_invFun mark_embedding.injective x
  refine ⟨v, mark_embedding.isEmbedding.continuous_iff.mpr ?_, hv⟩
  have he : mark ∘ v = Subtype.val := by
    funext r
    obtain ⟨_, x, hx, rfl⟩ := r
    exact congrArg mark (hv x hx)
  rw [he]
  exact continuous_subtypeVal

/-- Every sequence of thresholds fails on the code of some ordered pair
from the embedded space. -/
theorem difference_square {S : Set Pattern} (h : ∀ f : ℕ → ℕ, ∃ q ∈ S, q.Thin f) :
    ∃ g : (Fin 2 → ↥(mark '' points S)) → ℝ, Continuous g ∧
      ∀ f : ℕ → ℕ, ∃ x, g x ∉ forbidden ∧ ∀ n, g x ∈ test n (f n) := by
  let X := mark '' points S
  obtain ⟨v, hv, hd⟩ := decode (points S)
  let g (z : Fin 2 → X) := mark (diff (v (z 0)) (v (z 1)))
  refine ⟨g, mark_embedding.continuous.comp (continuous_diff (hv.comp (continuous_apply 0))
    (hv.comp (continuous_apply 1))), fun f ↦ ?_⟩
  obtain ⟨p, hp, a, ha, hpa, hb⟩ := h (fun n ↦ f n + 1)
  let z (b : Bool) : X := ⟨_, mem_image_of_mem _ (point_mem hp b)⟩
  have he : g ![z false, z true] = mark (MichaelTower.bits p.free) := by
    change mark (diff (v (z false)) (v (z true))) = _
    rw [show v (z false) = p.point false from hd _ (point_mem hp false),
      show v (z true) = p.point true from hd _ (point_mem hp true), endpoints]
  have hinf : p.free.Infinite := hpa.symm ▸ infinite_range_of_injective ha.injective
  refine ⟨![z false, z true], ?_⟩
  rw [he]
  exact ⟨fun hm ↦ MichaelTower.bits_not_mem hinf
    (mark_embedding.injective.mem_set_image.mp hm), late_test ⟨a, ha, hb, hpa⟩⟩

end TopologyByExample.OpenProblems.Resolved.SilverSelection
