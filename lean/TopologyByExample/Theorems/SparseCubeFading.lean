/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubePathTimes

/-!
# Paths from countable tuples to finite tuples

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

open scoped unitInterval

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    (M : Model X D Y)

/-- Join a point to any finitely supported tuple. Only the initial
point of the path may have infinite support. The whole path can
respect arbitrary prescribed coordinate conditions. -/
theorem to_finite {x z : X} (hz : (support (M.f z)).Finite)
    {V : D → Set Y} (h : ∀ i, JoinedIn (V i) (M.f x i) (M.f z i)) :
    JoinedIn {y | ∀ i, M.f y i ∈ V i} x z := by
  classical
  let S := support (M.f x) ∪ support (M.f z)
  have hs : S.Countable := (M.small x).union hz.countable
  have := hs.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat S
  let g (t : I) (i : D) := if hi : i ∈ S then
      (h i).somePath (speed (e ⟨i, hi⟩) t) else M.f x i
  have hg : Continuous g := by
    apply continuous_pi
    intro i
    by_cases hi : i ∈ S
    · simp only [g, dite_eq_left hi]
      exact (h i).somePath.continuous.comp (continuous_speed _)
    simp only [g, dite_eq_right hi]
    exact continuous_const
  have h0 : g 0 = M.f x := by
    funext i
    by_cases hi : i ∈ S <;> simp [g, hi]
  have h1 : g 1 = M.f z := by
    funext i
    by_cases hi : i ∈ S
    · simp [g, hi]
    have ha := not_or.mp hi
    simp [g, hi, notMem_support.mp ha.1, notMem_support.mp ha.2]
  have hm (t : I) : g t ∈ range M.f := by
    by_cases ht : t = 0
    · exact ⟨x, by rw [ht, h0]⟩
    apply M.finite
    have hr := ((speed_finite t ht).preimage he.injOn).image Subtype.val
    refine (hz.union hr).subset fun i hi ↦ or_iff_not_imp_left.mpr fun hzi ↦ ?_
    by_cases hix : i ∈ S
    · refine ⟨⟨i, hix⟩, fun hx ↦ hi ?_, rfl⟩
      simp [g, hix, show speed (e ⟨i, hix⟩) t = 1 from hx, notMem_support.mp hzi]
    exact (hi (by simp [g, hix, notMem_support.mp (not_or.mp hix).1])).elim
  choose p hp using hm
  have hc : Continuous p := M.embedding.isInducing.continuous_iff.mpr
    (show Continuous (M.f ∘ p) from (funext hp : M.f ∘ p = g) ▸ hg)
  refine ⟨⟨⟨p, hc⟩, M.embedding.injective ((hp 0).trans h0),
    M.embedding.injective ((hp 1).trans h1)⟩, fun t i ↦ ?_⟩
  change M.f (p t) i ∈ V i
  rw [hp]
  by_cases hi : i ∈ S
  · simp only [g, dite_eq_left hi]
    exact (h i).somePath_mem _
  simp only [g, dite_eq_right hi]
  exact (h i).source_mem

end Model

end TopologyByExample.SparseCube
