/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactTests.DiagonalWeight
public import TopologyByExample.Theorems.CompactTests

/-!
# Diagonal tests on products

The absence of a diagonal probe is exactly the k₂-Hausdorff property. A diagonal
probe on a product gives a probe on at least one factor at the same weight,
since intersections of closed coincidence sets are closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Cardinal

namespace TopologyByExample.CondensedTopology.Weight

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {κ : Cardinal.{u}}

/-- A diagonal witness is precisely a failure of the k₂-Hausdorff property. -/
theorem hasDiagonalProbe_iff :
    HasDiagonalProbe X ↔ ¬ CompactTests.KTwoHausdorff X := by
  constructor
  · rintro ⟨_, K, _, _, _, _, f, g, hn⟩ h
    exact hn (h.out K f g f.continuous g.continuous)
  · intro hn
    by_contra hd
    apply hn
    constructor
    intro K t hc ht f g hf hg
    by_contra h
    exact hd ⟨_, K, t, hc, ht, le_rfl, ⟨f, hf⟩, ⟨g, hg⟩, h⟩

/-- Nonempty binary products take the lower of the two thresholds. -/
theorem hasDiagonalProbeAtMost_prod_iff [Nonempty X] [Nonempty Y] :
    HasDiagonalProbeAtMost (X × Y) κ ↔ HasDiagonalProbeAtMost X κ ∨ HasDiagonalProbeAtMost Y κ := by
  constructor
  · rintro ⟨K, t, hc, ht, hw, f, g, hn⟩
    by_contra! h
    apply hn
    have ha : IsClosed {x | (f x).1 = (g x).1} := by
      by_contra he
      exact h.1 ⟨K, t, hc, ht, hw, ⟨_, f.continuous.fst⟩, ⟨_, g.continuous.fst⟩, he⟩
    have hb : IsClosed {x | (f x).2 = (g x).2} := by
      by_contra he
      exact h.2 ⟨K, t, hc, ht, hw, ⟨_, f.continuous.snd⟩, ⟨_, g.continuous.snd⟩, he⟩
    simpa only [Prod.ext_iff, ofPred_and] using ha.inter hb
  · rintro (hx | hy)
    · obtain ⟨y⟩ := ‹Nonempty Y›
      exact hx.map_of_injective (f := fun x ↦ (x, y)) (continuous_id.prodMk continuous_const)
        (fun _ _ he ↦ congrArg Prod.fst he)
    · obtain ⟨x⟩ := ‹Nonempty X›
      exact hy.map_of_injective (f := fun y ↦ (x, y)) (continuous_const.prodMk continuous_id)
        (fun _ _ he ↦ congrArg Prod.snd he)

/-- A nonempty product admits a diagonal witness iff one of the factors does, even
for infinitely many factors. -/
theorem hasDiagonalProbeAtMost_pi_iff {ι : Type u} {Z : ι → Type u}
    [∀ i, TopologicalSpace (Z i)] [∀ i, Nonempty (Z i)] :
    HasDiagonalProbeAtMost (∀ i, Z i) κ ↔ ∃ i, HasDiagonalProbeAtMost (Z i) κ := by
  classical
  constructor
  · rintro ⟨K, t, hc, ht, hw, f, g, hn⟩
    by_contra! h
    apply hn
    have he : {x | f x = g x} = ⋂ i, {x | f x i = g x i} := by
      ext x
      simp only [mem_ofPred_eq, mem_iInter, funext_iff]
    rw [he]
    refine isClosed_iInter fun i ↦ ?_
    by_contra hi
    exact h i ⟨K, t, hc, ht, hw, ⟨_, (continuous_apply i).comp f.continuous⟩,
      ⟨_, (continuous_apply i).comp g.continuous⟩, hi⟩
  · rintro ⟨i, hi⟩
    let z : ∀ j, Z j := fun j ↦ Classical.arbitrary _
    exact hi.map_of_injective (f := Function.update z i)
      ((continuous_update i).comp (continuous_const.prodMk continuous_id))
      (fun _ _ he ↦ by simpa using congrFun he i)

end TopologyByExample.CondensedTopology.Weight
