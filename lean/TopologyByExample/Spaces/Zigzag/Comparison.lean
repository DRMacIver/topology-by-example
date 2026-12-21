/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Base
public import TopologyByExample.Spaces.CircleTowerHomology
import TopologyByExample.Theorems.CompactBoundary

/-!
# Comparing the chain of circles with the circle tower

Collapse each edge onto its left endpoint. A bounding chain in the tower
pushes into a single circle, and the same push on the original cycle can
be made by a homotopy in the zigzag.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set CategoryTheory

namespace TopologyByExample.Zigzag

open CWManifolds

/-- The chain is path connected even before suspension. -/
theorem pathConnected : PathConnectedSpace (Zigzag sq) := by
  have step (i : ℤ) : Joined (v i 1 : Zigzag sq) (v (i + 1) 1) := by
    have h : (e i 1 : Zigzag sq) ⤳ v (i + 1) 1 := by
      simpa [sq] using right sq i 1
    exact ((left sq i 1).joinedIn (mem_univ _) (mem_univ _)).joined.symm.trans
      (h.joinedIn (mem_univ _) (mem_univ _)).joined
  have hv (i : ℤ) (x : Circle) : Joined (v 0 1 : Zigzag sq) (v i x) := by
    suffices h : Joined (v 0 1 : Zigzag sq) (v i 1) from
      h.trans ((PathConnectedSpace.joined 1 x).map (continuous_v sq i))
    induction i using Int.induction_on with
    | zero => exact Joined.refl _
    | succ n ih => exact ih.trans (step n)
    | pred n ih =>
      have h := step (-(n : ℤ) - 1)
      rw [sub_add_cancel] at h
      exact ih.trans h.symm
  have ha (z : Zigzag sq) : Joined (v 0 1) z := by
    cases z with
    | v i x => exact hv i x
    | e i x => exact (hv i x).trans ((left sq i x).joinedIn (mem_univ _) (mem_univ _)).joined.symm
  exact ⟨⟨v 0 1⟩, fun x y ↦ (ha x).symm.trans (ha y)⟩

/-- The map to the tower sends the point on each link to its left vertex. -/
def collapse : C(Zigzag sq, CircleTower.Space) where
  toFun
    | v i x | e i x => ⟨i, x⟩
  continuous_toFun := continuous_def.mpr fun _ hu ↦ ⟨hu.1, hu.1, fun _ _ h ↦ h, hu.2⟩

private theorem advance (i : ℤ) : (level sq i).Homotopic ((level sq (i + 1)).comp sq) := by
  let j : C(Circle, Zigzag sq) := ⟨e i, continuous_e sq i⟩
  have h : j.Homotopic (level sq i) :=
    SpecializationContractions.homotopic_of_specializes (left sq i)
  exact h.symm.trans (SpecializationContractions.homotopic_of_specializes (right sq i))

private theorem push_homotopic (n : ℕ) (i : ℤ) (hi : i ≤ (n : ℤ))
    (u : C(Circle, Circle)) (hu : ∀ x, u x = CircleTower.push n ⟨i, x⟩) :
    (level sq i).Homotopic ((level sq n).comp u) := by
  induction i, hi using Int.leInductionDown generalizing u with
  | base =>
    rw [show u = ContinuousMap.id Circle from
      ContinuousMap.ext fun x ↦ (hu x).trans (CircleTower.push_top _ _)]
    exact .refl _
  | pred i hi ih =>
    let w : C(Circle, Circle) :=
      ⟨circleSq^[((n : ℤ) - i).toNat], circleSq.continuous.iterate _⟩
    have eq : u = w.comp sq := by
      ext1 x
      rw [hu, CircleTower.push_step (by omega), sub_add_cancel]
      rfl
    rw [eq]
    have h := advance (i - 1)
    rw [sub_add_cancel] at h
    exact h.trans ((ih w (fun _ ↦ rfl)).comp (.refl sq))

variable (R : Type) [CommRing R] (d : ℕ)

/-- Every class in the tower is represented in a vertex circle. -/
theorem collapse_surjective : Function.Surjective (singularHomologyMap R collapse d) := by
  intro x
  obtain ⟨n, hn⟩ := CircleTower.lift R d x
  obtain ⟨y, rfl⟩ := hn n le_rfl
  refine ⟨singularHomologyMap R (level sq n) d y, ?_⟩
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp]
  rfl

/-- A class from a vertex circle killed in the tower already vanishes in the chain. -/
theorem collapse_zero (m : ℕ) (y : SingularHomology R Circle d)
    (h : singularHomologyMap R (CircleTower.level m) d y = 0) :
    singularHomologyMap R (level sq m) d y = 0 := by
  obtain ⟨K, hk, g, hg, hz⟩ := compact_boundary_support _ _ _ h
  obtain ⟨n, hn⟩ := CircleTower.bounded _ hk
  let i : C(K, CircleTower.stage n) := ⟨inclusion hn, continuous_inclusion _⟩
  let u := (CircleTower.retract n).comp (i.comp g)
  have hm : (m : ℤ) ≤ (n : ℤ) := by
    have hmem := hn (g 1).property
    rw [hg] at hmem
    exact hmem
  have ht := push_homotopic n m hm u (fun x ↦ congrArg (CircleTower.push n) (hg x))
  rw [singularHomologyMap_congr_homotopic R ht, singularHomologyMap_comp,
    ConcreteCategory.comp_apply]
  simp only [u, singularHomologyMap_comp, ConcreteCategory.comp_apply, hz, map_zero]

end TopologyByExample.Zigzag
