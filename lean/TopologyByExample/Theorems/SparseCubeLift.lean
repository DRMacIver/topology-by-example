/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeProject

/-!
# Realising countably many prescribed coordinate loop classes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

open scoped unitInterval

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    (M : Model X D Y) {x : X}

/-- A representative of a fundamental group element. -/
theorem representative (a : FundamentalGroup Y 0) :
    ∃ p : Path (0 : Y) 0, FundamentalGroup.fromPath ⟦p⟧ = a := by
  rcases a with ⟨a⟩
  exact Quotient.inductionOn a fun p ↦ ⟨p, rfl⟩

/-- Compress the loops at higher indices. The only simultaneous
starting time is zero, at which every coordinate is the basepoint. -/
theorem lift_projection (hx : M.f x = 0) (a : D → FundamentalGroup Y 0)
    (ha : (mulSupport a).Countable) : ∃ b, M.projection hx b = a := by
  classical
  let S := mulSupport a
  have := ha.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat S
  choose p hp using fun i ↦ representative (a i)
  let g (t : I) (i : D) := if hi : i ∈ S then
      p i (speed (e ⟨i, hi⟩) t) else 0
  have hg : Continuous g := by
    apply continuous_pi
    intro i
    by_cases hi : i ∈ S
    · simp only [g, dite_eq_left hi]
      exact (p i).continuous.comp (continuous_speed _)
    simp only [g, dite_eq_right hi]
    exact continuous_const
  have h0 : g 0 = M.f x := by
    rw [hx]
    funext i
    by_cases hi : i ∈ S <;> simp [g, hi]
  have h1 : g 1 = M.f x := by
    rw [hx]
    funext i
    by_cases hi : i ∈ S <;> simp [g, hi]
  have hm (t : I) : g t ∈ range M.f := by
    by_cases ht : t = 0
    · exact ⟨x, by rw [ht, h0]⟩
    apply M.finite
    have hr := ((speed_finite t ht).preimage he.injOn).image Subtype.val
    refine hr.subset fun i hi ↦ ?_
    by_cases hiS : i ∈ S
    · refine ⟨⟨i, hiS⟩, fun ht ↦ hi ?_, rfl⟩
      simp [g, hiS, show speed (e ⟨i, hiS⟩) t = 1 from ht]
    exact (hi (dite_eq_right hiS)).elim
  choose q hq using hm
  have hc : Continuous q := M.embedding.isInducing.continuous_iff.mpr
    (show Continuous (M.f ∘ q) from (funext hq : M.f ∘ q = g) ▸ hg)
  let r : Path x x := ⟨⟨q, hc⟩, M.embedding.injective ((hq _).trans h0),
    M.embedding.injective ((hq _).trans h1)⟩
  refine ⟨FundamentalGroup.fromPath ⟦r⟧, funext fun i ↦ ?_⟩
  rw [M.projection_path]
  by_cases hi : i ∈ S
  · let k := e ⟨i, hi⟩
    have hr : M.projectLoop hx r i =
        (p i).reparam (speed k) (continuous_speed k) (speed_zero k) (speed_one k) :=
      Path.ext (funext fun t ↦ (congrFun (hq t) i).trans (dite_eq_left hi))
    rw [hr, ← hp i]
    exact congrArg FundamentalGroup.fromPath <| Quotient.sound <|
      Path.Homotopic.symm ⟨Path.Homotopy.reparam (p i) _ _ _ _⟩
  have hr : M.projectLoop hx r i = Path.refl 0 :=
    Path.ext (funext fun t ↦ (congrFun (hq t) i).trans (dite_eq_right hi))
  rw [hr, notMem_mulSupport.mp hi]
  rfl

theorem projection_range [T1Space Y] (hx : M.f x = 0) :
    range (M.projection hx) = {a | (mulSupport a).Countable} :=
  Set.ext fun a ↦ ⟨fun ⟨_, h⟩ ↦ h ▸ M.projection_small hx _, M.lift_projection hx a⟩

end Model

end TopologyByExample.SparseCube
